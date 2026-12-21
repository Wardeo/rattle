#!/bin/bash
# Copyright 2026 Wardeo
# SPDX-License-Identifier: Apache-2.0

# Checks that `listing`, which can't check a clearance, refuses each step that reads source and leaves its output.
set -euo pipefail

listing=$(realpath -s "$RATTLE")
mkdir -p "$1"
cd "$1"
echo 'fn main() -> u8 { 7 }' > app.rs

for step in interface codegen-interface shims 'object --baseline' bodies expand contracts theorem test-list \
    'build --unproved'; do
    read -ra words <<< "$step"
    root=app.rs
    [[ $step != build* ]] || root=app=app.rs
    echo earlier > out
    status=0
    "$listing" "${words[@]}" --crate-name app --output out "$root" 2> errors || status=$?
    [[ $status == 1 && $(< out) == earlier ]] &&
        grep -qF "error: rattle refuses to compile: NOT-RUN (this program can't check a clearance)" errors ||
        { echo "$step should be refused"; cat errors; exit 1; }
done
