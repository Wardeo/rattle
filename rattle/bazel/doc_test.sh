# Copyright 2026 Wardeo
# SPDX-License-Identifier: Apache-2.0

# Compiles and runs the code blocks of doc comments. `rattle_doc_test` writes a script that sets these and
# then reads this one:
#   rattle, extractor, refuser   the compiler, doc_blocks.awk and compile_fail.sh
#   sources                      the files to read
#   compile, link                options of the object and link steps
#   objects                      the objects of every crate below a block
#   edition                      the crate's, or empty
#   allow_no_tests               1 if it is fine to find nothing to test

work=$(mktemp -d "${TEST_TMPDIR:-${TMPDIR:-/tmp}}/doc.XXXXXX") || exit 1
passed=0 failed=0 ignored=0 other=0 next=0
deadline=$((SECONDS + ${TEST_TIMEOUT:-60} * 9 / 10))

report_failure() {
  echo "FAILED  $1: $2"
  failed=$((failed + 1))
}

# Sets `left` to the seconds that the next command may take.
time_left() {
  left=$((deadline - SECONDS))
  [ $left -gt 0 ] || left=1
}

# step LOG WHAT COMMAND...: runs a step of the compiler, and says how it failed.
step() {
  local log=$1 what=$2 status=0
  shift 2
  time_left
  timeout "$left" "$@" > "$log" 2>&1 || status=$?
  cat "$log"
  case $status in
    0) why= ;;
    1) why="didn't $what" ;;
    124) why="the compiler timed out" ;;
    132) why="the compiler panicked (SIGILL)" ;;
    133) why="the compiler ran out of stack or memory (SIGTRAP)" ;;
    *) why="the compiler died with status $status" ;;
  esac
  [ -z "$why" ]
}

# run_block ID WHERE INFO SHOWN
run_block() {
  local id=$1 where=$2 info=$3 shown=$4
  local word unknown= rust= flag= skip= build_only= panics= refused= block_edition=$edition
  local words
  read -r -a words <<< "${info//,/ }"
  for word in ${words[@]+"${words[@]}"}; do
    case $word in
      rust | rattle) rust=1 ;;
      ignore | ignore-*) skip=1 ;;
      no_run) build_only=1 flag=1 ;;
      should_panic) panics=1 flag=1 ;;
      compile_fail) refused=1 flag=1 ;;
      edition2015 | edition2018 | edition2021 | edition2024) block_edition=${word#edition} ;;
      *) unknown="$unknown $word" ;;
    esac
  done

  # A misspelled attribute mustn't turn a test into prose, or change what it checks.
  if [ -n "$unknown" ]; then
    if [ -n "$rust$flag" ]; then
      report_failure "$where" "unknown attribute:$unknown"
    else
      echo "not Rust $where ($info)"
      other=$((other + 1))
    fi
    return
  fi
  if [ -n "$skip" ]; then
    echo "ignored $where"
    ignored=$((ignored + 1))
    return
  fi
  if [ -n "$refused" ] && [ -n "$panics$build_only" ]; then
    report_failure "$where" "compile_fail goes with neither should_panic nor no_run"
    return
  fi

  # The block lies under the source's own path, so that an error names the file and line that it is from.
  local folder="$work/$id.block" options=(${compile[@]+"${compile[@]}"})
  mkdir -p "$folder/$(dirname "$shown")" "$folder/scratch"
  mv "$work/$id" "$folder/$shown"
  [ -z "$block_edition" ] || options+=(--edition "doctest/$block_edition")
  local object=(object --baseline --crate-name doctest --output "$folder/doctest.rto" ${options[@]+"${options[@]}"} "$shown")

  if [ -n "$refused" ]; then
    time_left
    if (cd "$folder" && RATTLE_SECONDS=$left bash "$refuser" --any -- "$rattle" "${object[@]}"); then
      echo "ok      $where (refused)"
      passed=$((passed + 1))
    else
      report_failure "$where" "compile_fail"
    fi
    return
  fi

  cd "$folder" || exit 1
  if ! step "$folder/errors" compile "$rattle" "${object[@]}" ||
    ! step "$folder/errors" link "$rattle" link --crate-name doctest --output "$folder/program" --unproved \
      ${link[@]+"${link[@]}"} ${objects[@]+"${objects[@]}"} "$folder/doctest.rto"; then
    report_failure "$where" "$why"
  elif [ -n "$build_only" ]; then
    echo "ok      $where (compiled only)"
    passed=$((passed + 1))
  else
    local status=0 expected=0
    [ -z "$panics" ] || expected=132
    cd scratch || exit 1
    time_left
    { timeout "$left" "$folder/program" < /dev/null; } || status=$?
    if [ $status = $expected ]; then
      echo "ok      $where"
      passed=$((passed + 1))
    else
      case $status in
        0) report_failure "$where" "didn't panic" ;;
        124) report_failure "$where" "timed out" ;;
        132) report_failure "$where" "panicked" ;;
        133) report_failure "$where" "ran out of room" ;;
        *) report_failure "$where" "exited with $status" ;;
      esac
    fi
  fi
  cd "$start" || exit 1
}

start=$PWD
for source in "${sources[@]}"; do
  # A file of another module lies under "../" here.
  shown=${source/#..\//external\/}
  if [ ! -f "$source" ]; then
    report_failure "$shown" "missing file"
    continue
  fi
  found=$(LC_ALL=C awk -v out="$work" -v id="$next" -f "$extractor" "$source") || {
    report_failure "$shown" "can't read its blocks"
    continue
  }
  while IFS=$'\t' read -r kind id line info <&3; do
    case $kind in
      block)
        next=$((id + 1))
        run_block "$id" "$shown:$line" "$info" "$shown"
        ;;
      error) report_failure "$shown:$line" "$info" ;;
    esac
  done 3<<< "$found"
done

echo "$passed passed, $failed failed, $ignored ignored, $other not Rust"
if [ $failed != 0 ]; then
  exit 1
elif [ $passed = 0 ] && [ "$allow_no_tests" != 1 ]; then
  echo "FAILED: no block was tested. If that is meant, set \`allow_no_tests\`."
  exit 1
fi
