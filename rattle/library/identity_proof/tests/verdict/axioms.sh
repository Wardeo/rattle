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

# Its declaration has to say only that it is safe, that it ends and that it may panic. Any other clause or mark, or a
# type that means something else, claims more than anyone has shown. So this compares all of its lines.
text=$(sed -nE '/^axiom /,/^$/p' "${lists[0]}" | sed 1d)
type=$(sed -nE "s|^ *// Its type is ||p" <<< "$text" | sed -E "s/'[0-9]+ //g")
[ "$type" = '`fn(&[u8], &[u8], &[u8]) -> bool`.' ] || { echo "FAILED: the axiom's type is another one: $type"; exit 1; }

declared=$(sed -E -e '\,^ *// (Its type is|Calls|A clause can assume more) ,d' \
  -e '/^ *#\[rust_name = "ed25519_verify_strict"\] *$/d' <<< "$text" | tr -s ' \n' ' ' | sed -E 's/^ //; s/;? ?$//')
expected='safe fn verify_strict(key: &[u8], message: &[u8], signature: &[u8]) -> bool total_if { ⊤ } panics_only_if { WrapperMayPanic }'
[ "$declared" = "$expected" ] || { printf 'FAILED: the axiom should say\n%s\nand it says\n%s\n' "$expected" "$declared"; exit 1; }

! grep -qF 'its proofs may use these axioms' "${lists[0]}" || { echo "FAILED: the proofs use axioms of the logic too"; exit 1; }
