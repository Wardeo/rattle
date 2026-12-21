#!/usr/bin/env python3
"""Scan a tree against MagicSword's LOLDrivers YARA rules and LOLRMM catalog.

Usage: intel_scan.py --intel <dir> [--allow <file>] [--json <out>] <path> [<path> ...]

What it flags, in every file under the paths (sources, scripts, Bazel files and
built binaries alike):

  HIGH    a LOLDrivers "malicious driver" YARA rule matches the file
  HIGH    a LOLRMM remote-management domain appears in the file
  MEDIUM  a LOLDrivers "vulnerable driver" YARA rule matches the file
  MEDIUM  a LOLRMM tool's executable name appears in the file

Exit status and the last line, "intel_scan: result ...", always agree:

  0  PASS     nothing unaccepted; every file scanned
  1  FAIL     an unaccepted HIGH finding, or something in the tree was NOT-SCANNED
              (too large, unreadable, not a regular file, or a symlink to content
              the scan did not cover)
  2  NOT-RUN  the scan failed, a path is missing, or a path held no file to scan
  3  REVIEW   unaccepted MEDIUM findings: not a pass until fixed or accepted

Symlinks are never followed; each one is printed. One that resolves to a file or
folder this run scanned anyway is fine. One that leaves the tree, or points at
something inside it that was not scanned, is NOT-SCANNED, because the tree then
refers to content nobody looked at. A dangling link that stays inside the tree
refers to no content and is only listed. A bazel-* symlink is a Bazel output link
(build output outside the tree): listed and set aside. A real folder with such a
name is scanned. .git folders are listed and set aside.

Every finding is printed; nothing is capped. The allow file holds lines of
  <path glob>\t<indicator>\t<reason>
and a finding is accepted only when both the path and the indicator match.
Accepted findings are still printed, marked "accepted", and counted.
"""
import argparse, fnmatch, json, os, pathlib, re, stat, sys

try:
    import yaml
    import yara_x
except ImportError as e:  # pragma: no cover
    print(f"intel_scan: missing dependency ({e}); run it from the wardeo/rattle-security image", file=sys.stderr)
    print("intel_scan: result NOT-RUN")
    sys.exit(2)

MAX_BYTES = 256 * 1024 * 1024
# General-purpose hosting that LOLRMM lists only because some tool is hosted there
# (e.g. GLPI Agent and Komari on GitHub). Matching them flags every license file, so
# they are set aside and named in the summary, never silently dropped. Subdomains
# that belong to one tool (e.g. a vendor's own relay) are still checked.
SHARED_PLATFORMS = {
    "github.com", "raw.githubusercontent.com", "objects.githubusercontent.com", "gist.github.com",
    "gitlab.com", "bitbucket.org", "sourceforge.net", "amazonaws.com", "s3.amazonaws.com",
    "cloudfront.net", "azureedge.net", "blob.core.windows.net", "storage.googleapis.com",
    "googleusercontent.com", "drive.google.com", "dropbox.com", "microsoft.com", "google.com",
}
SKIP_DIRS = {".git"}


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


def walk(root, out):
    """Sort everything under root into out: files to scan, folders walked, symlinks,
    entries set aside on purpose, and entries that could not be scanned."""
    def lost(path, why):
        out["not_scanned"].append((str(path), why))

    def entry(p):
        try:
            mode = os.lstat(p).st_mode
        except OSError as e:
            return lost(p, f"unreadable: {e.strerror}")
        if stat.S_ISLNK(mode):
            out["links"].append(p)
        elif stat.S_ISREG(mode):
            out["files"].append(p)
        elif not stat.S_ISDIR(mode):
            lost(p, "not a regular file")

    if not root.is_dir():
        if root.is_file():
            out["files"].append(root)
        else:
            lost(root, "not a regular file or folder")
        return
    for dirpath, dirnames, filenames in os.walk(root, onerror=lambda e: lost(e.filename, f"unreadable: {e.strerror}")):
        out["dirs"].add(os.path.realpath(dirpath))
        keep = []
        for n in sorted(dirnames):
            p = pathlib.Path(dirpath) / n
            if p.is_symlink():
                out["links"].append(p)
            elif n in SKIP_DIRS:
                out["set_aside"].append((str(p), "version-control metadata"))
            else:
                keep.append(n)
        dirnames[:] = keep
        for n in sorted(filenames):
            entry(pathlib.Path(dirpath) / n)


def check_links(links, roots, covered, out):
    """covered holds the real paths of every file scanned and folder walked."""
    for p in links:
        target = os.path.realpath(p)
        inside = any(target == r or target.startswith(r + os.sep) for r in roots)
        shown = f"{p} -> {os.readlink(p)}"
        if p.name.startswith("bazel-"):
            out["set_aside"].append((shown, "Bazel output link"))
        elif target in covered:
            print(f"SYMLINK (target scanned) {shown}")
        elif not inside:
            out["not_scanned"].append((shown, "symlink leaves the tree"))
        elif not os.path.exists(p):
            print(f"SYMLINK (dangling, inside the tree) {shown}")
        else:
            out["not_scanned"].append((shown, "symlink to content that was not scanned"))


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--intel", required=True)
    ap.add_argument("--allow")
    ap.add_argument("--json")
    ap.add_argument("paths", nargs="+")
    a = ap.parse_args()

    intel = pathlib.Path(a.intel)
    domains, exes = load_rmm(intel / "lolrmm")
    if not domains or not exes:
        raise ValueError(f"no indicators loaded from {intel / 'lolrmm'}")
    shared = sorted(d for d in domains if d in SHARED_PLATFORMS)
    for d in shared:
        del domains[d]
    rules = yara_rules(intel / "loldrivers")
    dom_re, exe_re = domain_regex(domains), exe_regex(exes)
    allow = []
    if a.allow and os.path.exists(a.allow):
        for line in pathlib.Path(a.allow).read_text().splitlines():
            if line.strip() and not line.startswith("#"):
                glob, ind, *_ = line.split("\t") + ["", ""]
                allow.append((glob, ind.lower()))

    findings, scanned, empty = [], 0, []
    out = {"files": [], "dirs": set(), "links": [], "set_aside": [], "not_scanned": []}
    covered, roots, seen = set(), [], set()

    def scan(p):
        try:
            size = p.stat().st_size
            if size > MAX_BYTES:
                out["not_scanned"].append((str(p), f"over {MAX_BYTES >> 20} MiB"))
                return 0
            data = p.read_bytes()
        except OSError as e:
            out["not_scanned"].append((str(p), f"unreadable: {e.strerror}"))
            return 0
        covered.add(os.path.realpath(p))
        low = data.lower()
        hits = []
        for m in rules.scan(data).matching_rules:
            hits.append(("HIGH" if m.namespace == "mal" else "MEDIUM", "loldrivers", m.identifier))
        for m in set(dom_re.findall(low)):
            hits.append(("HIGH", "lolrmm-domain", m.decode(errors="replace")))
        for m in set(exe_re.findall(low)):
            hits.append(("MEDIUM", "lolrmm-exe", m.decode(errors="replace")))
        for sev, kind, ind in sorted(hits):
            ok = any(fnmatch.fnmatch(str(p), g) and fnmatch.fnmatch(ind.lower(), i) for g, i in allow)
            findings.append({"severity": sev, "kind": kind, "indicator": ind, "path": str(p), "allowed": ok,
                             "tool": domains.get(ind) or exes.get(ind)})
        return 1

    for name in a.paths:
        root = pathlib.Path(name)
        if not root.exists():
            empty.append(f"{name}: does not exist")
            continue
        roots.append(os.path.realpath(root))
        out["files"] = []
        walk(root, out)
        here = 0
        for p in out["files"]:
            if p not in seen:
                seen.add(p)
                scanned += scan(p)
            here += os.path.realpath(p) in covered
        if not here:
            empty.append(f"{name}: no file was scanned")
    covered |= out["dirs"]
    check_links(out["links"], roots, covered, out)

    for path, why in sorted(out["set_aside"]):
        print(f"SET-ASIDE ({why}) {path}")
    for f in sorted(findings, key=lambda f: (f["severity"] != "HIGH", f["path"])):
        print(f"{f['severity']:6} {'accepted ' if f['allowed'] else ''}{f['kind']:13} {f['indicator']}  {f['path']}"
              + (f"  ({f['tool']})" if f["tool"] else ""))
    for path, why in sorted(out["not_scanned"]):
        print(f"NOT-SCANNED ({why}) {path}")
    for e in empty:
        print(f"NOT-RUN {e}")
    high = sum(f["severity"] == "HIGH" and not f["allowed"] for f in findings)
    medium = sum(f["severity"] == "MEDIUM" and not f["allowed"] for f in findings)
    accepted = sum(f["allowed"] for f in findings)
    print(f"intel_scan: {scanned} files scanned, {len(out['not_scanned'])} not scanned, {len(findings)} findings "
          f"({high} unaccepted HIGH, {medium} unaccepted MEDIUM, {accepted} accepted); "
          f"{len(domains)} LOLRMM domains, {len(exes)} LOLRMM executables, "
          f"LOLDrivers rules from {intel / 'loldrivers'}; {(intel / 'VERSIONS').read_text().strip()!r}")
    if shared:
        print(f"intel_scan: set aside as shared hosting (not indicators): {', '.join(shared)}")
    if high:
        result, code = "FAIL", 1
    elif empty:
        result, code = "NOT-RUN", 2
    elif out["not_scanned"]:
        result, code = "FAIL", 1
    elif medium:
        result, code = "REVIEW", 3
    else:
        result, code = "PASS", 0
    if a.json:
        pathlib.Path(a.json).write_text(json.dumps({"result": result, "scanned": scanned,
                                                     "not_scanned": out["not_scanned"],
                                                     "findings": findings}, indent=1))
    print(f"intel_scan: result {result} (scanned={scanned} medium={medium} accepted={accepted})")
    sys.exit(code)


if __name__ == "__main__":
    try:
        main()
    except SystemExit:
        raise
    except Exception as e:  # a failed scan is never a pass
        print(f"intel_scan: FAILED: {e}", file=sys.stderr)
        print("intel_scan: result NOT-RUN")
        sys.exit(2)
