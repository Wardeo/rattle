# Copyright 2026 Wardeo
# SPDX-License-Identifier: Apache-2.0

# awk -v out=FOLDER -v id=N -f doc_blocks.awk SOURCE: finds the fenced blocks of its `///` and `//!` comments.
# It prints "block ID LINE INFO" for each, or "error 0 LINE MESSAGE", with tabs between. FOLDER/ID gets the
# block's program. Each of its lines has the number that it has in SOURCE. ID counts up from N.

BEGIN { OFS = "\t"; open = 0 }

# The characters of `mark` that `text` starts with.
function run_of(text, mark,    n) {
  n = 0
  while (substr(text, n + 1, 1) == mark) n++
  return n
}

# A line of a Rust block that starts with "# " is compiled but not shown, and "##" stands for "#".
function unhidden(text,    indent, rest) {
  match(text, /^[ \t]*/)
  indent = substr(text, 1, RLENGTH)
  rest = substr(text, RLENGTH + 1)
  if (rest == "#") return ""
  if (substr(rest, 1, 2) == "# ") return indent substr(rest, 3)
  if (substr(rest, 1, 2) == "##") return indent substr(rest, 2)
  return text
}

function emit(end,    i, file, code, has_main, depth, start, opens, shuts, at) {
  has_main = 0
  for (i = 1; i <= count; i++) {
    lines[i] = unhidden(lines[i])
    code = lines[i]
    sub(/\/\/.*/, "", code)
    if (code ~ /(^|[^A-Za-z0-9_])fn[ \t]+main[ \t]*[(<]/) has_main = 1
  }
  if (!has_main) {
    # `main` opens after the inner attributes, which have to stay outside it.
    depth = 0
    start = 0
    for (i = 1; i <= count && !start; i++) {
      code = lines[i]
      if (depth == 0 && code !~ /^[ \t]*#!\[/ && code !~ /^[ \t]*$/) start = i
      else if (depth > 0 || code ~ /^[ \t]*#!\[/) {
        opens = gsub(/\[/, "[", code)
        shuts = gsub(/\]/, "]", code)
        depth += opens - shuts
      }
    }
    if (start) lines[start] = "fn main() { " lines[start]
  }

  file = out "/" id
  printf "" > file
  at = 1
  for (i = 1; i <= count; i++) {
    while (at < numbers[i]) { print "" > file; at++ }
    print lines[i] > file
    at++
  }
  if (!has_main) {
    while (at < end) { print "" > file; at++ }
    print (start ? "}" : "fn main() {}") > file
  }
  close(file)
  print "block", id, fence_line, info
  id++
  open = 0
}

function unterminated() {
  print "error", 0, fence_line, "this block is never closed"
  open = 0
}

{
  sub(/\r$/, "")
  is_doc = $0 ~ /^[ \t]*\/\/!/ || $0 ~ /^[ \t]*\/\/\/([^\/]|$)/
  if (!is_doc) {
    # A comment or a blank line doesn't end a doc comment, but code does.
    if (open && $0 !~ /^[ \t]*(\/\/.*)?$/) unterminated()
    next
  }
  text = $0
  sub(/^[ \t]*\/\/[\/!]/, "", text)
  sub(/^ /, "", text)

  indent = run_of(text, " ")
  rest = substr(text, indent + 1)
  mark = substr(rest, 1, 1)
  size = (mark == "`" || mark == "~") && indent <= 3 ? run_of(rest, mark) : 0
  after = substr(rest, size + 1)

  if (!open) {
    # Backticks after backticks are code within a line.
    if (size < 3 || (mark == "`" && index(after, "`"))) next
    open = 1
    fence = mark
    length_of_fence = size
    fence_indent = indent
    fence_line = NR
    count = 0
    info = after
    gsub(/\t/, " ", info)
    gsub(/^ +| +$/, "", info)
  } else if (mark == fence && size >= length_of_fence && after ~ /^[ \t]*$/) {
    emit(NR)
  } else {
    strip = indent < fence_indent ? indent : fence_indent
    lines[++count] = substr(text, strip + 1)
    numbers[count] = NR
  }
}

END { if (open) unterminated() }
