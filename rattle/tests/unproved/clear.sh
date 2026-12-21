# Copyright 2026 Wardeo
# SPDX-License-Identifier: Apache-2.0

# Writes clearances in the gate's format, for the tests of the compiler's own check. Source it in a scratch
# folder, with $rattle set. It vets nothing, so it has no place outside these tests.

# hash_of FILE: the SHA-256 of the length, as 8 little-endian bytes, and then the bytes.
hash_of() {
    local shift size
    size=$(stat -Lc %s "$1")
    {
        for shift in 0 8 16 24 32 40 48 56; do
            printf "\\x$(printf %02x $((size >> shift & 255)))"
        done
        cat "$1"
    } | sha256sum | cut -c -64
}

# clear FILE ITEM..: an item is a section, such as `crate app`, or the path of a file in the section before it.
clear() {
    local item lines=1
    printf 'rattle-clearance 1\ncompiler %s\n' "$compiler" > "$1"
    for item in "${@:2}"; do
        case $item in
            'crate '* | 'logic '*) echo "$item" ;;
            *) echo "file $(hash_of "$item") $item" ;;
        esac
        lines=$((lines + 1))
    done >> "$1"
    echo "end $lines" >> "$1"
}

# holds_for SECONDS: writes the time file, with another key too, as Bazel does.
holds_for() {
    printf 'BUILD_TIMESTAMP 1\nRATTLE_GATE_UNTIL %s\n' $(($(date +%s) + $1)) > until
}

# The compiler's hash, which it says when it refuses a clearance for another one.
compiler=0000000000000000
holds_for 3600
clear other
"$rattle" logic --crate-name app --output unused --clearance other --clearance-until until 2> errors || true
compiler=$(sed -n 's/.*was made for another compiler, and this one is `\([0-9a-f]\{16\}\)`.*/\1/p' errors)
[[ -n $compiler ]] || { echo "a clearance for another compiler should be refused"; cat errors; exit 1; }
