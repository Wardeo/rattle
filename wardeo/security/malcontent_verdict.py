#!/usr/bin/env python3
"""Judge one malcontent run by its JSON report, never by its exit status alone.

Usage: malcontent_verdict.py scan <status> <stdout> <stderr> <files expected>
       malcontent_verdict.py diff <status> <stdout> <stderr>

Exit 0 PASS, 1 FAIL, 2 NOT-RUN. The last line printed says which.

malcontent exits 0 whether or not it found anything, and also when it could not
read or unpack a file (it logs that on stderr and leaves the file out of the
report). So a non-zero status, an error on stderr, or a report that does not show
what was looked at is NOT-RUN.

scan  must run with --stats --min-file-risk=any --include-data-files.
      FAIL: any file of HIGH or CRITICAL risk.
      NOT-RUN: fewer files processed than the target holds (or none).
diff  must run without --file-risk-increase, so the compared pair is always listed.
      FAIL: a file's risk goes up, a file gains a HIGH or CRITICAL behavior, or a
      file is added at HIGH or CRITICAL.
      NOT-RUN: no pair was compared.
"""
import json, pathlib, re, sys

HIGH = 3  # malcontent: 0 harmless, 1 low, 2 medium, 3 high, 4 critical
ERRORS = re.compile(r"level=ERROR|unable to (scan|process|extract)|^panic:", re.M)


class NotRun(Exception):
    pass


def clean(x):
    """Paths and descriptions come from scanned content: no control characters."""
    return "".join(c if c.isprintable() else "?" for c in str(x))


def need(value, kind, what):
    if not isinstance(value, kind) or (kind is int and isinstance(value, bool)):
        raise NotRun(f"report has no usable {what}")
    return value


def section(doc, name):
    """A map that the report omits, or writes as null, when it is empty."""
    value = doc.get(name)
    return {} if value is None else need(value, dict, name)


def behaviors(fr):
    value = fr.get("Behaviors")
    value = [] if value is None else need(value, list, "Behaviors")
    for b in value:
        need(need(b, dict, "behavior").get("RiskScore"), int, "behavior RiskScore")
    return value


def show(path, fr, note, wanted):
    print(f"  {note} {clean(fr.get('RiskLevel', fr.get('RiskScore')))} {clean(path)}")
    for b in wanted:
        print(f"    {clean(b.get('RiskLevel', b['RiskScore']))} {clean(b.get('ID', '?'))}: "
              f"{clean(b.get('Description', ''))}")


def judge_scan(doc, expected):
    processed = need(need(doc.get("Stats"), dict, "Stats").get("ProcessedFiles", 0), int, "ProcessedFiles")
    if expected < 1 or processed < expected:
        raise NotRun(f"malcontent processed {processed} files, the target holds {expected}")
    bad = 0
    for path, fr in section(doc, "Files").items():
        risk = need(need(fr, dict, "file entry").get("RiskScore"), int, "RiskScore")
        if risk >= HIGH:
            bad += 1
            show(path, fr, "FINDING", [b for b in behaviors(fr) if b["RiskScore"] >= HIGH])
    print(f"  {processed} files processed, {bad} at HIGH or CRITICAL")
    return bad


def judge_diff(doc):
    diff = need(doc.get("Diff"), dict, "Diff")
    modified, added = section(diff, "Modified"), section(diff, "Added")
    if not modified:
        raise NotRun("no pair of files was compared")
    bad = 0
    for path, fr in modified.items():
        risk = need(need(fr, dict, "file entry").get("RiskScore"), int, "RiskScore")
        before = need(fr.get("PreviousRiskScore", 0), int, "PreviousRiskScore")
        new = [b for b in behaviors(fr) if b.get("DiffAdded") and b["RiskScore"] >= HIGH]
        if risk > before or new:
            bad += 1
            show(path, fr, f"RISK {before} -> {risk}", new)
    for path, fr in added.items():
        risk = need(need(fr, dict, "file entry").get("RiskScore"), int, "RiskScore")
        if risk >= HIGH:
            bad += 1
            show(path, fr, "ADDED", behaviors(fr))
    print(f"  {len(modified)} compared, {len(added)} added, {bad} with more risk")
    return bad


def main(argv):
    mode, status, out, err = argv[:4]
    stderr = pathlib.Path(err).read_text(errors="replace")
    sys.stderr.write(stderr)
    if status != "0":
        raise NotRun(f"malcontent or docker exited {status}")
    if ERRORS.search(stderr):
        raise NotRun("malcontent reported an error, so part of the target may be unscanned")
    text = pathlib.Path(out).read_text(errors="replace")
    if not text.strip():
        raise NotRun("empty report")
    try:
        doc = json.loads(text)
    except ValueError as e:
        raise NotRun(f"report is not JSON: {e}")
    need(doc, dict, "report")
    if mode == "scan":
        return judge_scan(doc, int(argv[4]))
    if mode == "diff":
        return judge_diff(doc)
    raise NotRun(f"unknown mode {mode}")


if __name__ == "__main__":
    try:
        bad = main(sys.argv[1:])
    except NotRun as e:
        print(f"NOT-RUN: {clean(e)}")
        sys.exit(2)
    except Exception as e:  # a failed judgement is never a pass
        print(f"NOT-RUN: could not judge the report: {clean(e)}")
        sys.exit(2)
    print("FAIL" if bad else "PASS")
    sys.exit(1 if bad else 0)
