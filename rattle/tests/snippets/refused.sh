#!/bin/bash
# Copyright 2026 Wardeo
# SPDX-License-Identifier: Apache-2.0

# refused.sh [TEST MESSAGE]...: each test has to fail, and to say its message.
set -uo pipefail

failed=0
while [ $# -gt 0 ]; do
  status=0
  output=$("$1" 2>&1) || status=$?
  if [ $status = 0 ] || ! grep -qF -- "$2" <<< "$output"; then
    printf '%s exited with %s, and should fail with: %s\n%s\n' "$1" $status "$2" "$output"
    failed=1
  fi
  shift 2
done
exit $failed
