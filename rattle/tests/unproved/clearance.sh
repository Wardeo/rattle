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
    local file status=0 outputs=(out out.axioms app.rtc app.rtg)
    for file in "${outputs[@]}"; do echo earlier > "$file"; done
    "$rattle" "$2" --crate-name app --output out "${@:3}" < /dev/null > answers 2> errors || status=$?
    [[ $status == 1 && $(head -n 1 errors) == "error: rattle refuses to compile: "*"$1"* ]] &&
        grep -q '^  Next: ' errors ||
        { echo "$2 should be refused with: $1"; cat errors; exit 1; }
    for file in "${outputs[@]}"; do
        [[ $(< "$file") == earlier ]] || { echo "the refusal of $2 changed $file"; exit 1; }
    done
    ! compgen -G '*.earlier' && ! compgen -G '*.partial' || { echo "the refusal of $2 left a file"; exit 1; }
    rm "${outputs[@]}"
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
sed 's/^file [0-9a-f]\{4\}/file 0000/' token > other_hashes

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
    # Neither of two good ones wins over the other.
    disagree='NOT-RUN (two clearances disagree about a file'
    refused "$disagree" "$step" "${given[@]}" --clearance other_hashes "${words[@]}"
    refused "$disagree" "$step" --clearance other_hashes "${given[@]}" "${words[@]}"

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
below="--include-file app/shared.txt --interface $core.rti --codegen-interface $core.rtc"
source_steps=(
    "build --unproved ${crates[*]}"
    "build --unproved --incremental ${crates[*]}"
    "interface $below --codegen-output app.rtc app/main.rs"
    "bodies $below --export-output app.rtg app/main.rs"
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

# A step that was killed may have left its good output under the other name, beside one that is cut off.
echo good > out.earlier
echo 'cut off' > out
printf ' ' >> app/inner.rs
if build 2> errors; then exit 1; fi
grep -q 'app/inner.rs is not the file that was cleared' errors
[[ $(< out.earlier) == good && $(< out) == 'cut off' && ! -e out.1.earlier ]]
clear token 'crate app' "${sources[@]}"
build
[[ -x out && $(< out.earlier) == good && ! -e out.1.earlier ]]
rm out.earlier

# The same goes for an incremental build, which uses a third name.
rm out
echo good > out.partial
printf ' ' >> app/inner.rs
if "$rattle" build --unproved --incremental --crate-name app --output out "${given[@]}" "${crates[@]}" \
    < /dev/null > answers 2> errors
then exit 1; fi
[[ $(< out.partial) == good && ! -e out ]]
rm out.partial
clear token 'crate app' "${sources[@]}"

# If there was no output, a refusal leaves one that another run has written meanwhile. The step waits at a pipe.
mkdir piped
echo 'fn main() -> u8 { 7 }' > piped/main.rs
clear piped_token 'crate app' piped/main.rs
rm piped/main.rs
mkfifo piped/main.rs
timeout 60 "$rattle" interface --crate-name app --output other.rti --clearance piped_token \
    --clearance-until until --interface "$core.rti" piped/main.rs 2> errors &
step=$!
timeout 60 sh -c 'exec 3> piped/main.rs; echo other > other.rti; echo edited >&3'
if wait "$step"; then exit 1; fi
grep -q 'piped/main.rs is not the file that was cleared' errors
[[ $(< other.rti) == other ]]

# A step that fails for another reason still leaves no output.
echo 'mod inner; fn main() -> u8 { missing() }' > app/main.rs
clear token 'crate app' "${sources[@]}"
if build 2> errors; then exit 1; fi
grep -q missing errors
[[ ! -e out && ! -e out.earlier ]]

# An incremental build checks in each round. An edit is refused until it is cleared, and so is all once time is up.
echo 'mod inner; fn main() -> u8 { inner::get() }' > app/main.rs
clear token 'crate app' "${sources[@]}"

begin() {
    : > rounds
    coproc "$rattle" build --unproved --incremental --crate-name app --output out "${given[@]}" "${crates[@]}" 2>> rounds
    input=${COPROC[1]} builder=$COPROC_PID
}

# expect ok|failed|refused [MESSAGE]: a refused round leaves the last good executable, and a failed one leaves none.
expect() {
    local answer wanted=$1
    [[ $1 != refused ]] || wanted=failed
    read -r answer <&"${COPROC[0]}"
    [[ $answer == "$wanted" ]] && grep -qF "${2:-}" <(cat rounds; echo) ||
        { echo "expected $1 with: ${2:-}"; cat rounds; exit 1; }
    case $1 in
        ok) [[ -x out ]] && cp out good ;;
        failed) [[ ! -e out ]] && rm -f good ;;
        refused) if [[ -e good ]]; then cmp out good; else [[ ! -e out ]]; fi ;;
    esac || { echo "wrong executable after: $1 ${2:-}"; exit 1; }
    : > rounds
}
again() {
    echo >&"$input"
    expect "$@"
}
# end STATUS
end() {
    local status=0
    exec {input}>&-
    wait "$builder" || status=$?
    [[ $status == "$1" && ! -e out.partial && ! -e out.earlier ]]
}

echo earlier > out
begin
expect ok
echo 'pub fn get() -> u8 { 8 }' > app/inner.rs
again refused 'app/inner.rs is not the file that was cleared'
clear token 'crate app' "${sources[@]}"
again ok
cp expired until
again refused 'the clearance has expired'
holds_for 3600
again ok
# The source is as it was, but what is cleared isn't.
sed -i 's/^file [0-9a-f]\{4\}/file 0000/' token
again refused 'is not the file that was cleared'
echo garbage > token
again refused NOT-RUN
clear token 'crate app' "${sources[@]}"
again ok

# A refusal brings nothing back that a failure took away.
echo 'pub fn get() -> u8 { missing() }' > app/inner.rs
clear token 'crate app' "${sources[@]}"
again failed missing
echo 'pub fn get() -> u8 { 9 }' > app/inner.rs
again refused 'app/inner.rs is not the file that was cleared'
clear token 'crate app' "${sources[@]}"
again ok

# If the last round is refused, the executable of the last good one stays.
echo 'pub fn get() -> u8 { 10 }' > app/inner.rs
again refused 'app/inner.rs is not the file that was cleared'
end 1
cmp out good

# A round is refused for a new file that only a comment names, though nothing else has changed.
mkdir alone low
printf '// include_str!("later.txt")\nfn main() -> u8 { 7 }\n' > alone/main.rs
crates=("core=$core.rti" app=alone/main.rs,core)
clear token 'crate app' alone/main.rs
begin
expect ok
printf secret > alone/later.txt
again refused 'alone/later.txt is not among the files that were cleared for the crate `app`'
rm alone/later.txt
again ok
end 0

# A round reads the clearance once, so all crates go by the same one. With a pipe, a second read would hang. This
# also sees that a file is refused, though no file has changed and only its own crate's section has.
echo 'pub fn get() -> u8 { 7 }' > low/lib.rs
crates=("core=$core.rti" low=low/lib.rs,core app=alone/main.rs,core,low)
clear both 'crate low' low/lib.rs 'crate app' alone/main.rs
clear less 'crate low' 'crate app' alone/main.rs
mkfifo pipe
given=(--clearance pipe --clearance-until until)
feed() {
    timeout 60 sh -c 'cat "$1" > pipe' sh "$1"
}
begin
feed both
# The first read has to see the end before the next writer comes.
sleep 2
feed both
expect ok
echo >&"$input"
feed less
expect refused 'low/lib.rs is not among the files that were cleared for the crate `low`'
echo >&"$input"
feed both
expect ok
end 0
given=(--clearance token --clearance-until until)

# With nothing but built crates, no round would look at the clearance again.
if "$rattle" build --unproved --incremental --crate-name core --output none "${given[@]}" "core=$core.rti" 2> errors
then exit 1; fi
grep -q "need a crate that isn't already built" errors

# The clearance isn't overwritten, and only the usage needs none.
if "$rattle" interface --crate-name app --output token "${given[@]}" app/main.rs 2> errors; then exit 1; fi
grep -q 'would overwrite an input' errors
"$rattle" --help > usage
grep -q -- '--clearance-until FILE' usage
