#!/bin/bash
# Copyright 2026 Wardeo
# SPDX-License-Identifier: Apache-2.0

# compile_fail.sh [OPTION]... -- RATTLE STEP ARGUMENT...: passes only if the compiler refuses the source.
#
#   --in DIR          run the compiler there
#   --expected FILE   its stderr has to be exactly this file
#   --contains TEXT   a message has to have this text; may repeat
#   --any             any refusal will do; without it, one of the two above is needed
#
# The compiler exits with 1 for every error (compiler/cli/src/lib.rt, `finish`), even a bad option. Only an
# error about the source ends with "found N errors" (compiler/cli/src/render.rt, `with_count`).
set -euo pipefail

fail() {
  echo "FAILED: $*"
  exit 1
}

directory=. expected= any= wanted=()
while [ $# -gt 0 ]; do
  case $1 in
    --in) directory=$2; shift 2 ;;
    --expected) expected=$2; shift 2 ;;
    --contains) [ -n "$2" ] || fail "an empty expected message"; wanted+=("$2"); shift 2 ;;
    --any) any=1; shift ;;
    --) shift; break ;;
    *) fail "compile_fail.sh: unknown option $1" ;;
  esac
done
[ -n "$any$expected${wanted[*]-}" ] || fail "no expected error was given"
[ $# -gt 0 ] || fail "no compiler was given"
[ -z "$expected" ] || [ -f "$expected" ] || fail "missing file: $expected"
[ -x "$1" ] || fail "missing file: $1"
cd "$directory" || fail "missing folder: $directory"

errors=$(mktemp "${TEST_TMPDIR:-${TMPDIR:-/tmp}}/errors.XXXXXX")
trap 'rm -f "$errors"' EXIT

# Stop a compiler that hangs before Bazel stops the test, so that the log says what happened.
seconds=${RATTLE_SECONDS:-$((${TEST_TIMEOUT:-60} * 9 / 10))}
status=0
timeout "$seconds" "$@" 2> "$errors" || status=$?
cat "$errors"

case $status in
  1) ;;
  0) fail "the source compiled, but it should be refused" ;;
  124) fail "the compiler timed out after $seconds seconds" ;;
  126 | 127) fail "the compiler couldn't be run" ;;
  132) fail "the compiler panicked (SIGILL)" ;;
  133) fail "the compiler ran out of stack or memory (SIGTRAP)" ;;
  *) fail "the compiler died with status $status" ;;
esac

# Without the lines of source that errors quote, so that no message is found in the source itself.
messages=$(grep -vE '^ *[0-9]* \|' "$errors" || true)
! grep -qE 'compiler bug|internal error|^error: internal:' <<< "$messages" ||
  fail "the compiler reported its own bug, and didn't just refuse the source"
tail -n 1 "$errors" | grep -qxE 'found [0-9]+ errors?' ||
  fail "the compiler stopped before it checked the source: a bad option, or a file that it can't read or use"

[ -z "$expected" ] || diff -u "$expected" "$errors" || fail "wrong error: stderr isn't $expected"
for text in ${wanted[@]+"${wanted[@]}"}; do
  grep -qF -- "$text" <<< "$messages" || fail "wrong error: no message has: $text"
done
echo "refused, as expected"
