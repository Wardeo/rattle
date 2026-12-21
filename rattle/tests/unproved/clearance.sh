#!/bin/bash
# Copyright 2026 Wardeo
# SPDX-License-Identifier: Apache-2.0

# Checks that the compiler refuses what the gate hasn't cleared, and that a refusal leaves earlier outputs alone.
# It never runs what it builds.
set -euo pipefail

rattle=$(realpath -s "$RATTLE")
here=$(realpath -s "$(dirname "$0")")
core=$(realpath -s "$here/../../library/core/core")
mkdir -p "$1"
cd "$1"
source "$here/clear.sh"

# refused MESSAGE STEP ARGUMENT..: the error's first line has the message, and the old outputs stay as they were.
refused() {
    echo earlier > out
    echo earlier > out.axioms
    local status=0
    "$rattle" "$2" --crate-name app --output out "${@:3}" 2> errors || status=$?
    [[ $status == 1 && $(head -n 1 errors) == "error: rattle refuses to compile: "*"$1"* ]] &&
        grep -q '^  Next: ' errors ||
        { echo "$2 should be refused with: $1"; cat errors; exit 1; }
    [[ $(< out) == earlier && $(< out.axioms) == earlier && ! -e out.earlier ]] ||
        { echo "the refusal of $2 changed its output"; exit 1; }
    rm out out.axioms
}

given=(--clearance token --clearance-until until)
mkdir app
cat > app/main.rs << 'END'
mod inner;
fn main() -> u8 { assert!(include_str!("../shared.txt") == "shared"); inner::get() }
END
echo 'pub fn get() -> u8 { 7 }' > app/inner.rs
printf shared > shared.txt
sources=(app/main.rs app/inner.rs shared.txt)
clear token 'crate app' "${sources[@]}"

# What each step is given. Most of these files aren't there, since a refusal comes first.
declare -A inputs=(
    [build]='--unproved app=app/main.rs' [interface]=app/main.rs [codegen-interface]=app/main.rs
    [shims]=app/main.rs [mir]=app/main.rs [object]='--baseline app/main.rs' [imports]=app.rto
    [bodies]=app/main.rs [export]=app.rtb [link]='--unproved app.rto' [interpret]=app.rtm
    [expand]=app/main.rs [logic]= [contracts]=app/main.rs [theorem]=app/main.rs [typing]=app.theorem
    [verdict]=app.typing [test-list]=app/main.rs
)
[[ ${#inputs[@]} == 18 ]]

lines=$(wc -l < token)
sed '$d' token > cut
head -c -1 token > no_newline
sed "s/^end .*/end $((lines - 1))/" token > wrong_end
sed 's/^end /finish /' token > no_end
{ sed '$d' token | sed '$p'; echo "end $((lines - 1))"; } > duplicate
{ sed '$d' token; echo 'note x'; echo "end $((lines - 1))"; } > unknown
sed '1s/1$/2/' token > version
sed '2s/ .*/ 0123456789abcdef/' token > compiler
sed 's/^crate app/crate other/' token > other_crate

echo 'RATTLE_GATE_UNTIL 1' > expired
date +'RATTLE_GATE_UNTIL %s' > now
echo 'BUILD_TIMESTAMP 1' > no_key
cat until until > two_keys
echo 'RATTLE_GATE_UNTIL ' > no_value
echo 'RATTLE_GATE_UNTIL 99999999999x' > no_number
echo 'RATTLE_GATE_UNTIL 9999999999999' > too_long

for step in "${!inputs[@]}"; do
    read -ra words <<< "${inputs[$step]}"
    needs='this step needs `--clearance FILE` and `--clearance-until FILE`'
    refused "$needs" "$step" "${words[@]}"
    refused "$needs" "$step" --clearance token "${words[@]}"
    refused "$needs" "$step" --clearance-until until "${words[@]}"

    refused "NOT-RUN (can't read the clearance absent" "$step" --clearance absent --clearance-until until "${words[@]}"
    for file in cut no_newline wrong_end no_end; do
        refused 'is cut off, or its `end` is wrong' "$step" --clearance $file --clearance-until until "${words[@]}"
    done
    for file in duplicate unknown; do
        refused "$file is not a whole clearance" "$step" --clearance $file --clearance-until until "${words[@]}"
    done
    refused 'is not a clearance of a version' "$step" --clearance version --clearance-until until "${words[@]}"
    refused 'was made for another compiler' "$step" --clearance compiler --clearance-until until "${words[@]}"
    # A good one doesn't make up for a bad one.
    refused 'is cut off' "$step" "${given[@]}" --clearance cut "${words[@]}"

    for file in expired now; do
        refused 'the clearance has expired' "$step" --clearance token --clearance-until $file "${words[@]}"
    done
    for file in absent no_key two_keys no_value no_number too_long; do
        refused 'NOT-RUN (the build did not say what time it is)' "$step" --clearance token \
            --clearance-until $file "${words[@]}"
    done

    case $step in
        imports | export | link | interpret | logic | typing | verdict) ;;
        *) refused 'no clearance has a section `crate app`' "$step" --clearance other_crate \
            --clearance-until until "${words[@]}" ;;
    esac
done
refused 'no clearance has a section `logic Absent`' logic "${given[@]}" --logic Absent=folder

# A whole build, whose crate `core` was compiled before.
crates=(--include-file app/shared.txt "core=$core.rti" app=app/main.rs,core)
build() {
    "$rattle" build --unproved --crate-name app --output out "${given[@]}" "${crates[@]}"
}
echo earlier > out
build
[[ -x out && ! -e out.earlier ]]
"$rattle" interface --crate-name app --include-file app/shared.txt "${given[@]}" --output app.rti \
    --interface "$core.rti" --codegen-interface "$core.rtc" app/main.rs
[[ -s app.rti ]]

# The sections may be spread over several clearances, and `./` makes no difference.
clear first 'crate app' ./app/main.rs
clear second 'crate app' app/inner.rs shared.txt
given=(--clearance first --clearance second --clearance-until until)
build
given=(--clearance token --clearance-until until)

# Each source counts, by its bytes, its path and its crate.
source_steps=(
    "build --unproved ${crates[*]}"
    "interface --include-file app/shared.txt --interface $core.rti --codegen-interface $core.rtc app/main.rs"
)
refused_as_source() {
    local step words
    for step in "${source_steps[@]}"; do
        read -ra words <<< "$step"
        refused "$1" "${words[0]}" "${given[@]}" "${words[@]:1}"
    done
}
for file in "${sources[@]}"; do
    cp "$file" saved
    printf ' ' >> "$file"
    refused_as_source "$file is not the file that was cleared"
    cp saved "$file"

    grep -v " $file\$" token | sed '$d' > partial
    echo "end $(($(wc -l < partial) - 1))" >> partial
    given=(--clearance partial --clearance-until until)
    refused_as_source "$file is not among the files that were cleared for the crate \`app\`"
    given=(--clearance token --clearance-until until)
done
clear token 'crate app' 'crate other' "${sources[@]}"
refused_as_source 'is not among the files that were cleared for the crate `app`'

# The compiler can do without an included file that no expanded call names, but not if that was refused.
echo '// include_str!("unlisted.txt")' >> app/inner.rs
printf secret > app/unlisted.txt
clear token 'crate app' "${sources[@]}"
refused_as_source 'app/unlisted.txt is not among the files that were cleared for the crate `app`'
rm app/unlisted.txt
build

# A step that fails for another reason still leaves no output.
echo 'mod inner; fn main() -> u8 { missing() }' > app/main.rs
clear token 'crate app' "${sources[@]}"
if build 2> errors; then exit 1; fi
grep -q missing errors
[[ ! -e out && ! -e out.earlier ]]

# An incremental build checks in each round. An edit is refused until it is cleared, and so is all once time is up.
echo 'mod inner; fn main() -> u8 { inner::get() }' > app/main.rs
clear token 'crate app' "${sources[@]}"
: > rounds
coproc "$rattle" build --unproved --incremental --crate-name app --output out "${given[@]}" "${crates[@]}" 2>> rounds
input=${COPROC[1]} builder=$COPROC_PID

# expect ANSWER [MESSAGE]
expect() {
    local answer
    read -r answer <&"${COPROC[0]}"
    [[ $answer == "$1" ]] && grep -qF "${2:-}" <(cat rounds; echo) ||
        { echo "expected $1 with: ${2:-}"; cat rounds; exit 1; }
    if [[ $1 == ok ]]; then [[ -x out ]]; else [[ ! -e out ]]; fi
    : > rounds
}
again() {
    echo >&"$input"
    expect "$@"
}

expect ok
echo 'pub fn get() -> u8 { 8 }' > app/inner.rs
again failed 'app/inner.rs is not the file that was cleared'
clear token 'crate app' "${sources[@]}"
again ok
cp expired until
again failed 'the clearance has expired'
holds_for 3600
again ok
# The source is as it was, but what is cleared isn't.
sed -i 's/^file [0-9a-f]\{4\}/file 0000/' token
again failed 'is not the file that was cleared'
echo garbage > token
again failed NOT-RUN
clear token 'crate app' "${sources[@]}"
again ok
exec {input}>&-
wait "$builder"

# With nothing but built crates, no round would look at the clearance again.
if "$rattle" build --unproved --incremental --crate-name core --output none "${given[@]}" "core=$core.rti" 2> errors
then exit 1; fi
grep -q "need a crate that isn't already built" errors

# The clearance isn't overwritten, and only the usage needs none.
if "$rattle" interface --crate-name app --output token "${given[@]}" app/main.rs 2> errors; then exit 1; fi
grep -q 'would overwrite an input' errors
"$rattle" --help > usage
grep -q -- '--clearance-until FILE' usage
