#!/usr/bin/env bash
# One build stage of t0007-m118.yml (copy of lean/ci/stage.sh for the target MCycles118Base): lake build for at
# most $BUILD_MINUTES minutes; lake keeps every finished module, the next stage continues. Writes
# built/changed/failed to $GITHUB_OUTPUT. Exit code 124 (timeout) is the stage limit, not an error.
set -uo pipefail
export LEAN_NAT_MAX_SIZE="${LEAN_NAT_MAX_SIZE:-2147483648}"
cd "$(dirname "$0")/../../../lean"
T=MCycles118Base
if lake build --no-build $T >/dev/null 2>&1; then
  echo "already up to date"; echo "built=true" >> "$GITHUB_OUTPUT"; echo "changed=false" >> "$GITHUB_OUTPUT"
  echo "failed=false" >> "$GITHUB_OUTPUT"; exit 0
fi
if [ -n "${CI:-}" ] && ! swapon --show | grep -q swapt7; then
  for f in /mnt/swapt7 /swapt7; do
    if sudo fallocate -l 16G "$f" 2>/dev/null && sudo chmod 600 "$f" && sudo mkswap "$f" >/dev/null && sudo swapon "$f"; then break; fi
    sudo rm -f "$f"
  done
fi
start=$(date +%s)
/usr/bin/time -v timeout -s INT "${BUILD_MINUTES}m" lake build $T 2>&1 | tee build.log
rc=${PIPESTATUS[0]}
echo "stage wall time: $(( $(date +%s) - start )) s, lake exit code $rc"
grep -E "Built Collatz\.|Built MCycles" build.log | sed -E 's/.*Built ([^ ]+) \(([0-9.]+)(m?s)\).*/\2\3 \1/' | sort -h | tail -30 || true
echo "changed=true" >> "$GITHUB_OUTPUT"
if [ "$rc" -eq 0 ]; then echo "built=true" >> "$GITHUB_OUTPUT"; else echo "built=false" >> "$GITHUB_OUTPUT"; fi
if [ "$rc" -ne 0 ] && [ "$rc" -ne 124 ]; then echo "failed=true" >> "$GITHUB_OUTPUT"; else echo "failed=false" >> "$GITHUB_OUTPUT"; fi
exit 0
