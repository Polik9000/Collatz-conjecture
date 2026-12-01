# Baseline results

Baseline generated on 2026-12-01 with Python 3.13:

python -m pip install -e .
python -m collatz_research.experiment --max-n 100000 --max-r 15 --pattern-length 3 --out-dir results

The raw trajectory for every starting value is intentionally not checked in; all tables are reproducible from source. The repository README and docs/methodology.md explain the finite-sample limitations.
