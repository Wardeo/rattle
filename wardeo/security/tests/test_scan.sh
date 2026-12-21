#!/usr/bin/env bash
# scan.sh and malcontent_verdict.py with a stand-in `docker`: no container runs.
# Needs bash 4+, python3, realpath. Run: bash wardeo/security/tests/test_scan.sh
set -uo pipefail
src=$(cd "$(dirname "$0")/.." && pwd)
work=$(mktemp -d) || exit 2
trap 'rm -rf "$work"' EXIT
failed=0

mkdir -p "$work/bin"
cat >"$work/bin/docker" <<'STUB'
#!/usr/bin/env bash
# Plays back the files in $STUB: <what>.out, <what>.err, <what>.rc.
[ "$1" = build ] && exit "$(cat "$STUB/build.rc")"
args="$*"
case "$args" in
  *wardeo/rattle-security:dev*) what=intel ;;
  *" diff "*"/old/rattle /new/rattle") what=diff ;;
  # One call naming both targets is answered like the third_party one.
  *" scan /scan/rattle/third_party"*) what=third_party ;;
  *" scan /scan/rattle/build/rattle") what=compiler ;;
  *) echo "stub docker: unexpected: $args" >&2; exit 99 ;;
esac
cat "$STUB/$what.out"
cat "$STUB/$what.err" >&2
exit "$(cat "$STUB/$what.rc")"
STUB
chmod +x "$work/bin/docker"

# A clean tree and clean answers; each case then breaks one thing.
fresh() {
  repo="$work/$1/repo"
  STUB="$work/$1/stub"
  export STUB
  mkdir -p "$repo/wardeo/security" "$repo/rattle/third_party/a" "$repo/rattle/build" "$STUB"
  cp "$src/scan.sh" "$repo/wardeo/security/"
  [ -f "$src/malcontent_verdict.py" ] && cp "$src/malcontent_verdict.py" "$repo/wardeo/security/"
  echo 'MALCONTENT_IMAGE=stub/malcontent' >"$repo/wardeo/security/pins.env"
  echo one >"$repo/rattle/third_party/a/one.rt"
  echo two >"$repo/rattle/third_party/a/two.antt"
  echo compiler >"$repo/rattle/build/rattle"
  echo upstream >"$work/$1/upstream"
  for what in intel third_party compiler diff; do : >"$STUB/$what.err"; echo 0 >"$STUB/$what.rc"; done
  echo 0 >"$STUB/build.rc"
  echo 'intel_scan: result PASS (scanned=3 medium=0 accepted=0)' >"$STUB/intel.out"
  echo '{"Stats": {"ProcessedFiles": 2}}' >"$STUB/third_party.out"
  echo '{"Stats": {"ProcessedFiles": 1}}' >"$STUB/compiler.out"
  echo '{"Diff": {"Modified": {"/new/rattle": {"RiskScore": 2, "PreviousRiskScore": 2}}}}' >"$STUB/diff.out"
  base="$work/$1/upstream"
}

# check <case name> <expected exit status> <line the output must hold>...
check() {
  local name=$1 want=$2 out got line
  shift 2
  out=$(PATH="$work/bin:$PATH" bash "$repo/wardeo/security/scan.sh" --baseline "$base" 2>&1)
  got=$?
  for line in "$@"; do
    if ! grep -qxF -- "$line" <<<"$out"; then
      echo "FAIL $name: no line '$line'"; printf '%s\n' "$out" | sed 's/^/    /'; failed=1; return
    fi
  done
  if [ "$got" -ne "$want" ]; then
    echo "FAIL $name: exit $got, wanted $want"; printf '%s\n' "$out" | sed 's/^/    /'; failed=1; return
  fi
  echo "ok   $name"
}

high='{"Files": {"/scan/rattle/third_party/a/one.rt": {"RiskScore": 3, "RiskLevel": "HIGH",
  "Behaviors": [{"ID": "test/planted", "RiskScore": 3}]}}, "Stats": {"ProcessedFiles": 2}}'

fresh clean
check "a clean tree passes, with counted files" 0 "  2 files processed, 0 at HIGH or CRITICAL" \
  "intel: PASS (scanned=3 medium=0 accepted=0)" "malware: PASS" "diff: PASS"

fresh planted
echo "$high" >"$STUB/third_party.out"
check "a planted finding fails although malcontent exits 0" 1 "malware: FAIL"

fresh empty
rm -r "$repo/rattle/third_party/a"
check "an empty folder is NOT-RUN" 1 "NOT-RUN: rattle/third_party holds no file" "malware: NOT-RUN"

fresh missing_path
rm -r "$repo/rattle/third_party"
check "a missing folder is NOT-RUN" 1 "malware: NOT-RUN"

fresh no_compiler
rm "$repo/rattle/build/rattle"
check "a missing compiler is NOT-RUN" 1 "rattle/build/rattle: NOT-RUN" "malware: NOT-RUN" "diff: NOT-RUN"

fresh malformed
echo '{"Stats": {"ProcessedFiles": 2' >"$STUB/third_party.out"
check "malformed JSON is NOT-RUN" 1 "malware: NOT-RUN"

fresh no_output
: >"$STUB/third_party.out"
check "empty output is NOT-RUN" 1 "NOT-RUN: empty report" "malware: NOT-RUN"

fresh nothing_looked_at
echo '{}' >"$STUB/third_party.out"
check "a report that counts no file is NOT-RUN" 1 "malware: NOT-RUN"

fresh short
echo '{"Stats": {"ProcessedFiles": 1}}' >"$STUB/third_party.out"
check "fewer files processed than present is NOT-RUN" 1 "malware: NOT-RUN"

fresh unreadable
echo 'time=x level=ERROR msg="unable to scan /scan/x: permission denied"' >"$STUB/third_party.err"
check "a logged scan error is NOT-RUN although malcontent exits 0" 1 "malware: NOT-RUN"

fresh scanner_status
echo 2 >"$STUB/third_party.rc"
check "a failed malcontent run is NOT-RUN" 1 "malware: NOT-RUN"

fresh diff_rise
echo '{"Diff": {"Modified": {"/new/rattle": {"RiskScore": 3, "PreviousRiskScore": 2}}}}' >"$STUB/diff.out"
check "a rise in risk fails although malcontent exits 0" 1 "diff: FAIL"

fresh diff_new_behavior
echo '{"Diff": {"Modified": {"/new/rattle": {"RiskScore": 3, "PreviousRiskScore": 3,
  "Behaviors": [{"ID": "test/new", "RiskScore": 3, "DiffAdded": true}]}}}}' >"$STUB/diff.out"
check "a new HIGH behavior fails at an unchanged file risk" 1 "diff: FAIL"

fresh diff_nothing
echo '{"Diff": {}}' >"$STUB/diff.out"
check "a diff that compared nothing is NOT-RUN" 1 "diff: NOT-RUN"

fresh no_baseline_file
base="$work/no_baseline_file/nowhere/rattle"
check "a missing baseline is NOT-RUN" 1 "NOT-RUN: the baseline is missing or empty" "diff: NOT-RUN"

fresh medium
echo 'intel_scan: result REVIEW (scanned=3 medium=1 accepted=0)' >"$STUB/intel.out"
echo 3 >"$STUB/intel.rc"
check "a MEDIUM is reported in the summary" 1 "intel: REVIEW (scanned=3 medium=1 accepted=0)"

fresh intel_silent
: >"$STUB/intel.out"
check "an intel run that says nothing is NOT-RUN" 1 "intel: NOT-RUN"

fresh build_broken
echo 1 >"$STUB/build.rc"
check "a failed image build is NOT-RUN, not a finding" 1 "intel: NOT-RUN"

[ "$failed" -eq 0 ] && echo "all cases passed"
exit "$failed"
