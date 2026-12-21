#!/bin/bash
# Entry point of the toolchain image of the Wardeo language, wardeo/rattle.
#
#   rattle-entry <bazel args>      run Bazel in /work (your project), e.g. build //...
#   rattle-entry rattle <args>     run the compiler itself
#   rattle-entry shell             a shell
#
# Your project's MODULE.bazel should point the rattle module at the image:
#   bazel_dep(name = "rattle")
#   local_path_override(module_name = "rattle", path = "/opt/rattle/rattle")
set -euo pipefail

case "${1:-}" in
  rattle) shift; exec /opt/rattle/rattle/build/rattle "$@" ;;
  shell)  exec /bin/bash ;;
  --help|"")
    sed -n '2,10p' "$0"; exit 0 ;;
esac

# Bazel's output base must not be shared between checkouts (Rattle's antt cache
# trusts its contents). Key it on the project path inside the container.
out=/home/rattle/.cache/bazel-out/$(printf '%s' "$PWD" | sha256sum | cut -c1-16)
exec bazel --output_base="$out" "$@" --repository_cache=/home/rattle/.cache/bazel-repo
