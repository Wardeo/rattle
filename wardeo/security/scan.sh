#!/usr/bin/env bash
# Run every Wardeo security check on this repository, each in its own container.
#
#   wardeo/security/scan.sh [--baseline <upstream build/rattle>]
#
#   1. intel     MagicSword LOLDrivers YARA + LOLRMM domains/executables over the whole tree
#   2. malware   Chainguard malcontent `scan` over third_party/ and the built compiler
#   3. diff      Chainguard malcontent `diff` of the upstream compiler against ours, failing
#                on any file whose risk goes up (needs --baseline)
#
# Every check runs with --network=none, read-only, non-root, all capabilities dropped.
# A check whose input is missing is reported NOT-RUN and the script exits non-zero:
# NOT-RUN is never a pass.
set -uo pipefail
here=$(cd "$(dirname "$0")" && pwd)
repo=$(cd "$here/../.." && pwd)
# shellcheck source=pins.env
source "$here/pins.env"
baseline=""
[ "${1:-}" = "--baseline" ] && baseline=$(realpath "$2")

run() { docker run --rm --network=none --read-only --cap-drop=ALL --security-opt=no-new-privileges:true \
          --user 65532:65532 --tmpfs /tmp:rw,size=1g "$@"; }
declare -A result

echo "== 1. intel (LOLDrivers + LOLRMM)"
docker build -q -f "$here/Containerfile" -t wardeo/rattle-security:dev "$repo" >/dev/null \
  && run -v "$repo":/scan:ro wardeo/rattle-security:dev --allow /scan/wardeo/security/allow.tsv /scan
case $? in 0) result[intel]=PASS ;; 1) result[intel]=FAIL ;; *) result[intel]=ERROR ;; esac

echo "== 2. malware (malcontent scan)"
targets=(/scan/rattle/third_party)
[ -f "$repo/rattle/build/rattle" ] && targets+=(/scan/rattle/build/rattle)
run -v "$repo":/scan:ro "$MALCONTENT_IMAGE" --format simple scan "${targets[@]}"
case $? in 0) result[malware]=PASS ;; *) result[malware]=FAIL ;; esac
[ -f "$repo/rattle/build/rattle" ] || echo "note: no rattle/build/rattle yet; the compiler itself was NOT scanned"

echo "== 3. diff (malcontent diff, upstream compiler -> ours)"
if [ -n "$baseline" ] && [ -f "$repo/rattle/build/rattle" ]; then
  run -v "$baseline":/old/rattle:ro -v "$repo/rattle/build/rattle":/new/rattle:ro "$MALCONTENT_IMAGE" \
    --format simple diff --file-risk-increase /old/rattle /new/rattle
  case $? in 0) result[diff]=PASS ;; *) result[diff]=FAIL ;; esac
else
  result[diff]=NOT-RUN
fi

echo "== summary"
rc=0
for k in intel malware diff; do
  echo "$k: ${result[$k]}"
  [ "${result[$k]}" = PASS ] || rc=1
done
exit $rc
