#!/usr/bin/env python3
"""Scan a tree against MagicSword's LOLDrivers YARA rules and LOLRMM catalog.

Usage: intel_scan.py --intel <dir> [--allow <file>] [--json <out>] <path> [<path> ...]

What it flags, in every file under the paths (sources, scripts, Bazel files and
built binaries alike; .git and bazel-* output links are skipped):

  HIGH    a LOLDrivers "malicious driver" YARA rule matches the file
  HIGH    a LOLRMM remote-management domain appears in the file
  MEDIUM  a LOLDrivers "vulnerable driver" YARA rule matches the file
  MEDIUM  a LOLRMM tool's executable name appears in the file

Exit 0: no unallowed HIGH finding and every file scanned. Exit 1: an unallowed HIGH
finding, or a file too large to scan (that is NOT-SCANNED, never a pass). Exit 2: the
scan itself failed. Every finding is printed; nothing is capped. The allow file holds lines of
  <path glob>\t<indicator>\t<reason>
and a finding is allowed only when both the path and the indicator match.
"""
import argparse, fnmatch, json, os, pathlib, re, sys

try:
    import yaml
    import yara_x
except ImportError as e:  # pragma: no cover
    sys.exit(f"intel_scan: missing dependency ({e}); run it from the wardeo/rattle-security image")

MAX_BYTES = 256 * 1024 * 1024
SKIP_DIRS = {".git", "node_modules"}


def _dicts(x):
    """The catalog is hand-written YAML: keep only the mapping entries of a list."""
    return [i for i in (x if isinstance(x, list) else []) if isinstance(i, dict)]


def load_rmm(d: pathlib.Path):
    domains, exes, odd = {}, {}, 0
    for f in sorted(d.glob("*.yaml")):
        doc = yaml.safe_load(f.read_text(errors="replace"))
        if not isinstance(doc, dict):
            odd += 1
            continue
        tool = str(doc.get("Name", f.stem))
        arts = doc.get("Artifacts") if isinstance(doc.get("Artifacts"), dict) else {}
        details = doc.get("Details") if isinstance(doc.get("Details"), dict) else {}
        for net in _dicts(arts.get("Network")):
            for dom in net.get("Domains") or []:
                dom = str(dom).strip().lower().strip("'\"")
                if "." in dom and len(dom.replace("*", "")) >= 6 and " " not in dom:
                    domains.setdefault(dom, tool)
        for pe in _dicts(details.get("PEMetadata")):
            for key in ("Filename", "OriginalFileName"):
                name = str(pe.get(key) or "").strip().lower()
                if "." in name and len(name) >= 6 and "*" not in name and " " not in name:
                    exes.setdefault(name, tool)
    if odd:
        print(f"intel_scan: note: {odd} LOLRMM files were not a mapping and were skipped")
    return domains, exes


def domain_regex(domains):
    parts = []
    for dom in sorted(domains, key=len, reverse=True):
        parts.append(re.escape(dom).replace(r"\*", r"[a-z0-9-]*"))
    return re.compile(rb"(?<![a-z0-9-])(" + "|".join(parts).encode() + rb")(?![a-z0-9-])")


def exe_regex(exes):
    parts = [re.escape(e) for e in sorted(exes, key=len, reverse=True)]
    return re.compile(rb"(?<![a-z0-9_.-])(" + "|".join(parts).encode() + rb")(?![a-z0-9_])")


def yara_rules(d: pathlib.Path):
    c = yara_x.Compiler()
    c.new_namespace("mal")
    c.add_source((d / "mal_drivers.yar").read_text(errors="replace"))
    c.new_namespace("vuln")
    c.add_source((d / "vuln_drivers.yar").read_text(errors="replace"))
    return c.build()


def walk(paths):
    for root in paths:
        root = pathlib.Path(root)
        if root.is_file():
            yield root
            continue
        for dirpath, dirnames, filenames in os.walk(root):
            dirnames[:] = [n for n in dirnames if n not in SKIP_DIRS and not n.startswith("bazel-")]
            for n in filenames:
                p = pathlib.Path(dirpath) / n
                if p.is_file() and not p.is_symlink():
                    yield p


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--intel", required=True)
    ap.add_argument("--allow")
    ap.add_argument("--json")
    ap.add_argument("paths", nargs="+")
    a = ap.parse_args()

    intel = pathlib.Path(a.intel)
    domains, exes = load_rmm(intel / "lolrmm")
    rules = yara_rules(intel / "loldrivers")
    dom_re, exe_re = domain_regex(domains), exe_regex(exes)
    allow = []
    if a.allow and os.path.exists(a.allow):
        for line in pathlib.Path(a.allow).read_text().splitlines():
            if line.strip() and not line.startswith("#"):
                glob, ind, *_ = line.split("\t") + ["", ""]
                allow.append((glob, ind.lower()))

    findings, scanned, too_big = [], 0, []
    for p in walk(a.paths):
        size = p.stat().st_size
        if size > MAX_BYTES:
            too_big.append(str(p))
            continue
        data = p.read_bytes()
        scanned += 1
        low = data.lower()
        hits = []
        for m in rules.scan(data).matching_rules:
            hits.append(("HIGH" if m.namespace == "mal" else "MEDIUM", "loldrivers", m.identifier))
        for m in set(dom_re.findall(low)):
            hits.append(("HIGH", "lolrmm-domain", m.decode(errors="replace")))
        for m in set(exe_re.findall(low)):
            hits.append(("MEDIUM", "lolrmm-exe", m.decode(errors="replace")))
        for sev, kind, ind in hits:
            ok = any(fnmatch.fnmatch(str(p), g) and fnmatch.fnmatch(ind.lower(), i) for g, i in allow)
            findings.append({"severity": sev, "kind": kind, "indicator": ind, "path": str(p), "allowed": ok,
                             "tool": domains.get(ind) or exes.get(ind)})

    for f in sorted(findings, key=lambda f: (f["severity"] != "HIGH", f["path"])):
        print(f"{f['severity']:6} {'allowed ' if f['allowed'] else ''}{f['kind']:13} {f['indicator']}  {f['path']}"
              + (f"  ({f['tool']})" if f["tool"] else ""))
    for t in too_big:
        print(f"NOT-SCANNED (over {MAX_BYTES >> 20} MiB) {t}")
    high = [f for f in findings if f["severity"] == "HIGH" and not f["allowed"]]
    print(f"intel_scan: {scanned} files scanned, {len(too_big)} not scanned, {len(findings)} findings "
          f"({len(high)} unallowed HIGH); {len(domains)} LOLRMM domains, {len(exes)} LOLRMM executables, "
          f"LOLDrivers rules from {intel / 'loldrivers'}; {(intel / 'VERSIONS').read_text().strip()!r}")
    if a.json:
        pathlib.Path(a.json).write_text(json.dumps({"scanned": scanned, "not_scanned": too_big,
                                                     "findings": findings}, indent=1))
    sys.exit(1 if high or too_big else 0)


if __name__ == "__main__":
    try:
        main()
    except SystemExit:
        raise
    except Exception as e:  # a failed scan is never a pass
        print(f"intel_scan: FAILED: {e}", file=sys.stderr)
        sys.exit(2)
