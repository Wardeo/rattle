#!/bin/bash
# Copyright 2026 Wardeo
# SPDX-License-Identifier: Apache-2.0

# refusals.sh: checks that Bazel itself refuses what it has to. Run it by hand on x86-64 Linux, from any folder.
#
# It starts Bazel, so it can't be a Bazel test. It exits with 0 only if every check ran and held, with 1 if one
# failed, and with 2 if one was NOT RUN.
set -uo pipefail

bazel=${BAZEL:-bazel}
command -v "$bazel" > /dev/null || { echo "NOT-RUN: there is no $bazel"; exit 2; }
cd "$(dirname "${BASH_SOURCE[0]}")/../.." || { echo "NOT-RUN: no workspace"; exit 2; }

failed=0 not_run=0

# refused MESSAGE TARGET: building it fails with this message, and not for another reason.
refused() {
  local output status=0
  output=$("$bazel" build "$2" 2>&1) || status=$?
  if [ "$status" = 0 ]; then
    echo "FAILED: $2 was built"
    failed=1
  elif grep -qF -- "$1" <<< "$output"; then
    echo "refused, as expected: $2"
  elif grep -qF "NOT APPROVED" <<< "$output"; then
    echo "NOT-RUN: $2 stops at a crate that isn't approved, before this check"
    not_run=1
  else
    printf 'FAILED: %s should be refused with: %s\n%s\n' "$2" "$1" "$output"
    failed=1
  fi
}

# sees COUNT FROM TO: how many of TO's rules the target FROM may depend on.
sees() {
  local output status=0 count
  output=$("$bazel" query --noshow_progress "visible($2, kind(rule, $3))" 2> /dev/null) || status=$?
  if [ "$status" != 0 ]; then
    echo "NOT-RUN: the query for $3 exited with $status"
    not_run=1
    return
  fi
  count=$(grep -c . <<< "$output")
  if [ "$count" = "$1" ]; then
    echo "as expected, $2 sees $count of $3"
  else
    printf 'FAILED: %s sees %s of %s, and should see %s\n%s\n' "$2" "$count" "$3" "$1" "$output"
    failed=1
  fi
}

refused "Checksum was" @outside_wrong_checksum//:canary
refused "is NOT APPROVED" @outside_unapproved//:canary
refused "has a build file of its own" @outside_own_build_file//:canary

# The wrapper sees one outside crate, and nobody else sees any. Only sigcheck sees the wrapper.
wrapper=//library/sigcheck/wrapper:sigcheck_wrapper
sees 1 "$wrapper" @outside//...
sees 0 //outside/tests:direct_dependency @outside//...
sees 0 //library/sigcheck:sigcheck @outside//...
sees 0 //library/identity_proof:identity_proof @outside//...
sees 1 //library/sigcheck:sigcheck "$wrapper"
sees 0 //outside/tests:wrapper_dependency "$wrapper"
sees 0 //library/identity_proof:identity_proof "$wrapper"

refused "is not visible" //outside/tests:direct_dependency
refused "is not visible" //outside/tests:wrapper_dependency

# A program can't leave the foreign code out of its axioms.
refused 'so `axioms` needs a path in it' //library/identity_proof/tests/verdict:hides_axioms

[ $failed = 0 ] || exit 1
[ $not_run = 0 ] || { echo "NOT-RUN: at least one check didn't run, so this is not a pass"; exit 2; }
echo "every refusal held"
