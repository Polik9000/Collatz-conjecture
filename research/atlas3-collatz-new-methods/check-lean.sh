#!/usr/bin/env bash
# Run with the toolchain pinned in ../../lean/lean-toolchain on PATH.
set -euo pipefail
cd "$(dirname "$0")"
out="$(mktemp -d)"
trap 'rm -rf "$out"' EXIT
lean --version
export LEAN_PATH="$out"
for name in Atlas Scales; do
  lean -DwarningAsError=true -o "$out/$name.olean" "$name.lean"
  (cd "$out" && leanchecker "$name")
  echo "leanchecker $name passed"
done
