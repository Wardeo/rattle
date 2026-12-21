#!/bin/bash
# Copyright 2026 Wardeo
# SPDX-License-Identifier: Apache-2.0

# direct.sh COMPILE_FAIL RATTLE: the failures that no rule can set up. Scripts stand in for a broken compiler.
set -uo pipefail

check=$(realpath -s "$1")
rattle=$(realpath -s "$2")
cd "$TEST_TMPDIR"
echo 'fn main() {}' > fine.rt
failed=0

# fails MESSAGE ARGUMENT...
fails() {
  local status=0 output
  output=$(bash "$check" "${@:2}" 2>&1) || status=$?
  if [ $status = 0 ] || ! grep -qF -- "$1" <<< "$output"; then
    printf 'with status %s, this should fail with: %s\n%s\n' $status "$1" "$output"
    failed=1
  fi
}

# stub NAME COMMANDS: a compiler that does only that.
stub() {
  printf '#!/bin/bash\n%s\n' "$2" > "$1"
  chmod +x "$1"
}

stub panics 'kill -ILL $$'
stub overflows 'kill -TRAP $$'
stub killed 'kill -KILL $$'
stub odd 'exit 101'
stub hangs 'sleep 30'
stub bug 'printf "error: compiler bug: a step wrote ill-formed code\\nfound 1 error\\n" >&2; exit 1'
stub refuses 'printf "error: no\\nfound 1 error\\n" >&2; exit 1'

fails "panicked (SIGILL)" --any -- ./panics
fails "ran out of stack or memory" --any -- ./overflows
fails "died with status 137" --any -- ./killed
fails "died with status 101" --any -- ./odd
RATTLE_SECONDS=1 fails "timed out" --any -- ./hangs
fails "reported its own bug" --any -- ./bug
fails "missing file" --any -- ./absent
fails "missing file" --expected "$PWD/absent.stderr" -- ./refuses
fails "no expected error" -- ./refuses
fails "an empty expected message" --contains "" -- ./refuses

# The real compiler refuses these with status 1 too.
fails "stopped before it checked" --any -- "$rattle" object --baseline --crate-name app --output /dev/null --no-such-option x fine.rt
fails "stopped before it checked" --any -- "$rattle" object --baseline --crate-name app --library-crates app --output /dev/null absent.rt

bash "$check" --contains "error: no" -- ./refuses > /dev/null || { echo "a refusal should pass"; failed=1; }
exit $failed
