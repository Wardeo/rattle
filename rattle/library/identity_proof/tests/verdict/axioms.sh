#!/bin/bash
# Copyright 2026 Wardeo
# SPDX-License-Identifier: Apache-2.0

# axioms.sh FILE...: checks the one FILE that lists a verdict's axioms (compiler/cli/rattle/src/axioms.rt).
set -euo pipefail

lists=()
for file in "$@"; do
  case $file in *.verdict.axioms) lists+=("$file") ;; esac
done
[ ${#lists[@]} = 1 ] || { echo "FAILED: there should be one list of axioms, and there are ${#lists[@]}"; exit 1; }
cat "${lists[0]}"

axioms=$(grep -E '^ *axiom ' "${lists[0]}") || { echo "FAILED: the list has no axiom, so it hides the outside code"; exit 1; }
[ "$(wc -l <<< "$axioms")" -eq 1 ] || { echo "FAILED: there is more than one axiom"; exit 1; }
[[ $axioms == "axiom sigcheck::verify_strict, "* ]] || { echo "FAILED: the axiom is another one"; exit 1; }

# A clause about the result would claim more than anyone has shown.
! grep -qE '\b(ensures|requires)\b' "${lists[0]}" || { echo "FAILED: the axiom claims more than that it is safe and ends"; exit 1; }
