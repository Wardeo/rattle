#!/usr/bin/env bash
# Run every Wardeo security check on this repository, each in its own container.
#
#   wardeo/security/scan.sh [--baseline <upstream build/rattle>]
#
#   1. intel     MagicSword LOLDrivers YARA + LOLRMM domains/executables over the whole tree
#   2. malware   Chainguard malcontent `scan` over third_party/ and the built compiler;
#                fails on any file of HIGH or CRITICAL risk
#   3. diff      Chainguard malcontent `diff` of the upstream compiler against ours; fails if a
#                file's risk goes up or it gains a HIGH or CRITICAL behavior (needs --baseline)
#
# Every check runs with --network=none, read-only, non-root, all capabilities dropped.
# The exit status is 0 only if every check says PASS. A check whose input is missing, that
# looked at no file, or whose output cannot be read is NOT-RUN: NOT-RUN is never a pass.
# intel says REVIEW when MEDIUM findings wait to be fixed or accepted in allow.tsv; that is
# not a pass either. The malcontent reports are judged on this host by malcontent_verdict.py
# (python3, standard library only).
set -uo pipefail
here=$(cd "$(dirname "$0")" && pwd)
repo=$(cd "$here/../.." && pwd)
# shellcheck source=pins.env
source "$here/pins.env"
usage() { echo "usage: scan.sh [--baseline <file>]" >&2; exit 2; }
baseline=""
case "${1:-}" in
  "") [ $# -eq 0 ] || usage ;;
  --baseline) { [ $# -eq 2 ] && [ -n "$2" ]; } || usage
              baseline=$2 ;;
  *) usage ;;
esac
tmp=$(mktemp -d) || exit 2
trap 'rm -rf "$tmp"' EXIT

run() { docker run --rm --network=none --read-only --cap-drop=ALL --security-opt=no-new-privileges:true \
          --user 65532:65532 --tmpfs /tmp:rw,size=1g "$@"; }
declare -A result note

# $1 = scan|diff, $2 = status of the run, $3 = files expected (scan only).
# Sets `verdict` from the report in $tmp/out and $tmp/err.
judge() {
  python3 -I -S "$here/malcontent_verdict.py" "$1" "$2" "$tmp/out" "$tmp/err" ${3:+"$3"}
  case $? in 0) verdict=PASS ;; 1) verdict=FAIL ;; *) verdict=NOT-RUN ;; esac
}

# $1 = a file or folder under $repo. Sets `verdict`.
malware_scan() {
  local target=$1 expected status
  verdict=NOT-RUN
  if [ -d "$repo/$target" ]; then
    # Counted here, so that files the container cannot read show up as missing.
    expected=$(find "$repo/$target" -type f | wc -l) || { echo "NOT-RUN: cannot list $target"; return; }
    expected=$((expected))
  elif [ -f "$repo/$target" ] && [ -s "$repo/$target" ]; then
    expected=1
  else
    echo "NOT-RUN: $target is missing or empty"
    return
  fi
  if [ "$expected" -eq 0 ]; then
    echo "NOT-RUN: $target holds no file"
    return
  fi
  run -v "$repo":/scan:ro "$MALCONTENT_IMAGE" --format=json --stats --min-file-risk=any \
    --include-data-files --exit-extraction scan "/scan/$target" >"$tmp/out" 2>"$tmp/err"
  status=$?
  judge scan "$status" "$expected"
}

echo "== 1. intel (LOLDrivers + LOLRMM)"
result[intel]=NOT-RUN
if docker build -q -f "$here/Containerfile" -t wardeo/rattle-security:dev "$repo" >/dev/null; then
  run -v "$repo":/scan:ro wardeo/rattle-security:dev --allow /scan/wardeo/security/allow.tsv /scan >"$tmp/intel"
  status=$?
  cat "$tmp/intel"
  # The status and the scanner's own last line must agree.
  last=$(tail -n 1 "$tmp/intel")
  case "$status:$last" in
    "0:intel_scan: result PASS "*) result[intel]=PASS ;;
    "1:intel_scan: result FAIL "*) result[intel]=FAIL ;;
    "3:intel_scan: result REVIEW "*) result[intel]=REVIEW ;;
  esac
  [ "${result[intel]}" = NOT-RUN ] || note[intel]=${last#intel_scan: result * }
else
  echo "NOT-RUN: the scanner image did not build"
fi

echo "== 2. malware (malcontent scan)"
result[malware]=PASS
for target in rattle/third_party rattle/build/rattle; do
  echo "-- $target"
  malware_scan "$target"
  echo "$target: $verdict"
  # FAIL outranks NOT-RUN, which outranks PASS.
  case $verdict in
    FAIL) result[malware]=FAIL ;;
    NOT-RUN) [ "${result[malware]}" = FAIL ] || result[malware]=NOT-RUN ;;
  esac
done

echo "== 3. diff (malcontent diff, upstream compiler -> ours)"
ours="$repo/rattle/build/rattle"
result[diff]=NOT-RUN
if [ -z "$baseline" ]; then
  echo "NOT-RUN: no --baseline"
elif [ ! -f "$baseline" ] || [ ! -s "$baseline" ]; then
  # Checked first: docker would create a folder for a missing mount source.
  echo "NOT-RUN: the baseline is missing or empty"
elif [ ! -f "$ours" ] || [ ! -s "$ours" ]; then
  echo "NOT-RUN: rattle/build/rattle is missing or empty"
else
  baseline=$(realpath "$baseline")
  run -v "$baseline":/old/rattle:ro -v "$ours":/new/rattle:ro "$MALCONTENT_IMAGE" \
    --format=json --min-file-risk=any --include-data-files --exit-extraction \
    diff /old/rattle /new/rattle >"$tmp/out" 2>"$tmp/err"
  status=$?
  judge diff "$status"
  result[diff]=$verdict
fi

echo "== summary"
rc=0
for k in intel malware diff; do
  echo "$k: ${result[$k]}${note[$k]:+ ${note[$k]}}"
  [ "${result[$k]}" = PASS ] || rc=1
done
exit $rc
