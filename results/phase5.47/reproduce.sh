#!/bin/bash
# reproduce.sh: re-derive every table of the Phase 5.47 report from the saved evidence (no Lean, about 15 s).
# Extracts logs.tgz (raw profiler logs) into results/phase5.47/logs, then collect -> model -> verify.
set -e
ROOT=$(cd "$(dirname "$0")/../.." && pwd); P=$ROOT/results/phase5.47
[ -d "$P/logs" ] || tar xzf "$P/logs.tgz" -C "$P"
cd "$P"
python3 collect.py     # exits 1 and lists the problems if any log, return code, profile or axioms line is missing
python3 model.py
python3 verify.py
