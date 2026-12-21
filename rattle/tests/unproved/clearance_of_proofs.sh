#!/bin/bash
# Copyright 2026 Wardeo
# SPDX-License-Identifier: Apache-2.0

# Checks that the proving steps refuse a file of the specs, the proofs or the logic that the gate hasn't cleared.
set -euo pipefail

rattle=$(realpath -s "$RATTLE")
hashes=$(realpath -s "$LOGIC_HASHES")
here=$(realpath -s "$(dirname "$0")")
work=$1
shift
libraries=() listed=()
while (($#)); do
    folder=$(realpath -s "$2")
    libraries+=(--logic "$1=$folder")
    while read -r name _ paths; do
        [[ $name == "$1" ]] || continue
        listed+=("logic $name")
        for path in $paths; do listed+=("$folder/$path"); done
    done < "$hashes"
    shift 2
done
mkdir -p "$work"
cd "$work"
source "$here/clear.sh"

# step STEP ARGUMENT..
step() {
    "$rattle" "$1" --crate-name app --library-crates app --threads 8 --output "app.$1" --untracked \
        --logic-hashes "$hashes" "${libraries[@]}" --clearance token --clearance-until until "${@:2}"
}

# refused MESSAGE STEP ARGUMENT..
refused() {
    echo earlier > "app.$2"
    if step "${@:2}" 2> errors || [[ $(head -n 1 errors) != "error: rattle refuses to compile: "*"$1"* ]]; then
        echo "$2 should be refused with: $1"
        cat errors
        exit 1
    fi
    [[ $(< "app.$2") == earlier ]]
}

mkdir specs proofs
echo 'fn main() -> u8 ensures { specs.IsSeven result } { 7 }' > main.rt
cat > specs/Lib.antt << 'END'
from Prim.Native.Nat use ℕ
from std.Path use ◌≡◌
abbrev pub IsSeven : ℕ → Type 0
IsSeven it = it ≡ 7
END
echo '-- The default tactic is enough.' > proofs/Lib.antt
own=('crate app' main.rt specs/Lib.antt proofs/Lib.antt)
specs=(--antt Lib.antt=specs/Lib.antt)
proofs=(--antt Lib.antt=proofs/Lib.antt)

clear token "${listed[@]}" "${own[@]}"
step contracts "${specs[@]}" main.rt
cp app.contracts good.contracts

# edited FILE STEP ARGUMENT..
edited() {
    cp "$1" saved
    echo '-- edited' >> "$1"
    refused "$1 is not the file that was cleared" "${@:2}"
    cp saved "$1"
}
edited specs/Lib.antt contracts "${specs[@]}" main.rt
edited specs/Lib.antt theorem --spec Lib.antt=specs/Lib.antt main.rt
edited proofs/Lib.antt theorem "${proofs[@]}" --contracts good.contracts main.rt

# A file counts as one of the specs whatever it is called.
cp specs/Lib.antt specs/Lib.txt
refused 'specs/Lib.txt is not among the files that were cleared' contracts --antt Lib.antt=specs/Lib.txt main.rt

# Each step that is given the logic checks its files. A wrong hash is the same to it as an edit.
number=$(grep -n -m 1 '^file ' token | cut -d: -f1)
path=$(sed -n "${number}s/^file [^ ]* //p" token)
sed -i "${number}s/^file [0-9a-f]\{4\}/file 0000/" token
refused "$path is not the file that was cleared" contracts "${specs[@]}" main.rt
refused "$path is not the file that was cleared" theorem "${proofs[@]}" --contracts good.contracts main.rt
refused "$path is not the file that was cleared" typing good.contracts
refused "$path is not the file that was cleared" verdict good.contracts
refused "$path is not the file that was cleared" logic

# With no section for a library, nothing starts.
clear token "${own[@]}"
refused 'no clearance has a section `logic ' contracts "${specs[@]}" main.rt
