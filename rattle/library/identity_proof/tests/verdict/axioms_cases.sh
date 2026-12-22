#!/bin/bash
# Copyright 2026 Wardeo
# SPDX-License-Identifier: Apache-2.0

# axioms_cases.sh SCRIPT: checks that axioms.sh takes the list that it should, and refuses each edit of it. The lists
# are made up from compiler/cli/rattle/src/axioms.rt, so this needs no verdict and no outside crate.
set -euo pipefail

script=$1
list=$TEST_TMPDIR/made_up.verdict.axioms
failed=0

cat > "$list" << 'EOF'
this verdict is conditional: the program's MIR keeps `main`'s contract if these axioms hold

axiom sigcheck::verify_strict, of the symbol `made_up`
    // Its type is `fn(&'0 [u8], &'1 [u8], &'2 [u8]) -> bool`.
    // Calls `sigcheck_wrapper::ed25519_verify_strict`.
    // A clause can assume more than it reads. See "With foreign code" in docs/THREAT_MODEL.md.
    #[rust_name = "ed25519_verify_strict"]
    safe fn verify_strict(key: &[u8], message: &[u8], signature: &[u8]) -> bool
        total_if { ⊤ }
        panics_only_if { WrapperMayPanic };

No theorem covers the executable.
EOF
good=$(< "$list")

bash "$script" "$list" > /dev/null || { echo "FAILED: the good list is refused"; failed=1; }

# refuses OLD NEW: the list with NEW in place of OLD is refused.
refuses() {
  local edited=${good/"$1"/"$2"}
  if [ "$edited" = "$good" ]; then
    echo "FAILED: the list has no $1"
    failed=1
    return
  fi
  printf '%s\n' "$edited" > "$list"
  if bash "$script" "$list" > /dev/null; then
    echo "FAILED: accepted $2 in place of $1"
    failed=1
  fi
}

refuses 'panics_only_if { WrapperMayPanic }' 'panics_only_if { ⊥ }'
refuses 'panics_only_if { WrapperMayPanic }' 'panics_only_if { WrapperMayPanic } ensures { result ≡ true }'
refuses 'panics_only_if { WrapperMayPanic }' 'panics_only_if { WrapperMayPanic } spec { ⊤ }'
refuses '    safe fn' $'    #[never_panics]\n    safe fn'
refuses '    safe fn' '    #[total] safe fn'
refuses 'signature: &[u8])' 'signature: &mut [u8])'
refuses "&'2 [u8]) -> bool" "&'2 [u8]) -> types::Odd"
refuses '    // Calls' $'    // It relies on `enum types::Odd { It = 1 }`.\n    // Calls'
refuses 'axiom sigcheck::verify_strict' 'axiom sigcheck::another'
refuses 'axiom sigcheck::verify_strict, ' 'sigcheck::verify_strict, '
refuses 'No theorem' $'axiom other::function, of the symbol `made_up`\n    safe fn function();\n\nNo theorem'
refuses 'No theorem covers the executable.' 'this verdict is conditional: its proofs may use these axioms'

[ $failed = 0 ] && echo "every made-up list got the right answer"
