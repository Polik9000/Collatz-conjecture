#!/usr/bin/env bash
# One build stage of the lean-m-cycles workflow. Builds the `MCycles` library (and with it the
# pinned dependency `collatz`) for at most $BUILD_MINUTES minutes. Lake keeps every finished
# module, so the next stage continues where this one stopped. Writes `built=true|false` and
# `changed=true|false` to $GITHUB_OUTPUT.
set -uo pipefail
# The packed numbers of the N = 1185, 1244, 1371 certificates exceed the kernel's default numeral
# size limit (run 48185464478: "the kernel refused to evaluate `Nat.pow` ... increase the
# LEAN_NAT_MAX_SIZE environment variable"). This is a resource limit only; it adds no axiom.
export LEAN_NAT_MAX_SIZE="${LEAN_NAT_MAX_SIZE:-2147483648}"
cd "$(dirname "$0")/.."
if lake build --no-build "${TARGET:-MCycles}" >/dev/null 2>&1; then
  echo "already up to date"
  echo "built=true" >> "$GITHUB_OUTPUT"; echo "changed=false" >> "$GITHUB_OUTPUT"
  exit 0
fi
# Run 48149730001 lost its runner after 2.5 h of stage 1 (memory). Add swap so that a peak of
# several large modules at once slows the build down instead of killing the runner.
if [ -n "${CI:-}" ] && ! swapon --show | grep -q swap5p42; then
  for f in /mnt/swap5p42 /swap5p42; do
    if sudo fallocate -l 16G "$f" 2>/dev/null && sudo chmod 600 "$f" && sudo mkswap "$f" >/dev/null && sudo swapon "$f"; then
      break
    fi
    sudo rm -f "$f"
  done
  swapon --show; free -m; df -h / /mnt 2>/dev/null || true
fi
( while true; do
    echo "[mem] $(date -u +%H:%M:%S) $(free -m | awk 'NR==2{printf "used %d MB, available %d MB", $3, $7}')"
    sleep 300
  done ) &
MON=$!
start=$(date +%s)
/usr/bin/time -v timeout -s INT "${BUILD_MINUTES}m" lake build "${TARGET:-MCycles}" 2>&1 | tee build.log
rc=${PIPESTATUS[0]}
kill "$MON" 2>/dev/null || true
echo "stage wall time: $(( $(date +%s) - start )) s, lake exit code $rc"
grep -E "Built Collatz\.|Built MCycles" build.log | sed -E 's/.*Built ([^ ]+) \(([0-9.]+)(m?s)\).*/\2\3 \1/' | sort -h | tail -40 || true
echo "changed=true" >> "$GITHUB_OUTPUT"
if [ "$rc" -eq 0 ]; then echo "built=true" >> "$GITHUB_OUTPUT"; else echo "built=false" >> "$GITHUB_OUTPUT"; fi
# Exit code 124 is `timeout` stopping lake at the stage limit: the next stage continues the build.
# Any other non-zero code is a real build error (kernel limit, heartbeats, ...). The workflow saves the
# cache and then fails the job on `failed=true`, so that the remaining stages do not repeat the same
# error for hours (run 48560362182 repeated a LEAN_NAT_MAX_SIZE error in all 20 stages, about 53 h).
if [ "$rc" -ne 0 ] && [ "$rc" -ne 124 ]; then
  echo "lake build failed with exit code $rc (not the stage time limit)" >&2
  echo "failed=true" >> "$GITHUB_OUTPUT"
else
  echo "failed=false" >> "$GITHUB_OUTPUT"
fi
exit 0
