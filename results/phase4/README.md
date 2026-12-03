# Phase 4 results: run-realizer arithmetic

Produced by:

    PYTHONPATH=src python -m collatz_research.run_realizers --out-dir results/phase4

See `docs/phase4-report.md` §4 for interpretation, and `manifest.json` for
parameters, runtimes and SHA-256 hashes. Orbit and witness integers are exact. E2 uses floating-point logarithms
to rank defects. The `_float` values are numerical summaries.

| File | Content |
|---|---|
| `e1_identities.json` | counts for the exact checks of Theorems 1.1 and 2.1 (593 known sequences; all nonzero words with `j ≤ 16`) |
| `e2_storage_maxima.json` | observed maxima with witnesses (known sequences; transitions into complete runs for `1 ≤ n < 10^6`, `j = 200`; the orbit scan omits transitions into a truncated final run) |
| `e3_min_floor3.csv` | least 3-adic realizer floor per run length `β ≤ 40` (`α ≤ 20`, `β' ≤ bitlength(3^β)+1`) |
| `e4_relaxed_chains.csv` | size-only chain vs storage-saturating chain, exact integers |
| `e5_run_percentiles.csv` | exact run-count percentiles of the 593 known words among words with the same `(j, q)` |
