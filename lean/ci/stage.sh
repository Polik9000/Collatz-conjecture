#!/usr/bin/env bash
# One build stage of the lean-m-cycles workflow. Builds the `MCycles` library (and with it the
# pinned dependency `collatz`) for at most $BUILD_MINUTES minutes. Lake keeps every finished
# module, so the next stage continues where this one stopped. Writes `built=true|false` and
# `changed=true|false` to $GITHUB_OUTPUT.
set -uo pipefail
cd "$(dirname "$0")/.."
if lake build --no-build MCycles >/dev/null 2>&1; then
  echo "already up to date"
  echo "built=true" >> "$GITHUB_OUTPUT"; echo "changed=false" >> "$GITHUB_OUTPUT"
  exit 0
fi
( while true; do
    echo "[mem] $(date -u +%H:%M:%S) $(free -m | awk 'NR==2{printf "used %d MB, available %d MB", $3, $7}')"
    sleep 300
  done ) &
MON=$!
start=$(date +%s)
/usr/bin/time -v timeout -s INT "${BUILD_MINUTES}m" lake build MCycles 2>&1 | tee build.log
rc=${PIPESTATUS[0]}
kill "$MON" 2>/dev/null || true
echo "stage wall time: $(( $(date +%s) - start )) s, lake exit code $rc"
grep -E "Built Collatz\.|Built MCycles" build.log | sed -E 's/.*Built ([^ ]+) \(([0-9.]+)(m?s)\).*/\2\3 \1/' | sort -h | tail -40 || true
echo "changed=true" >> "$GITHUB_OUTPUT"
if [ "$rc" -eq 0 ]; then echo "built=true" >> "$GITHUB_OUTPUT"; else echo "built=false" >> "$GITHUB_OUTPUT"; fi
exit 0
