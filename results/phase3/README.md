# Phase 3 results

Regenerate with:

    python -m pip install -e .
    python -m collatz_research.run_bounds --max-runs 7 --out-dir results/phase3

`manifest.json` records:
- the command, the commit at run time, the Python version and the parameters;
- the scan budget;
- predicted and actual scan steps, timings and status;
- a SHA-256 hash of every output file.

Output files contain no timings, so a rerun reproduces them byte for byte.
Every decision uses exact integers or certified rational enclosures. Columns
ending in `_float` are descriptive only. Proofs: `docs/run-growth-bounds.md`.

| File | Content | Label |
|---|---|---|
| `rhin_thresholds.csv` | Certified `J(k)`, `k ≤ 7`: every paradoxical sequence with at most `k` runs has `j < J(k)`. Columns `certificate_*` hold the exact rationals `jm⁺` and `F⁻(J,k) > 0` | PROVEN given Rhin; certificate exact |
| `certified_constants.json` | Rational enclosures of `ln 2` and `ln 3`; `θ` interval with integer convergent checks; the constant `C < 9.4454` of the run lower bound with its side conditions | certified |
| `run_lower_bounds.csv` | Certified minimum number of runs of any paradoxical sequence of length `j = 10^2, …, 10^12` (e.g. ≥ 16 at `j = 10^6`, ≥ 45 at `j = 10^12`) | PROVEN given Rhin |
| `surviving_cells.csv` | The 1539 cells `(j, q)` not excluded by the exact chain bound at `K = 7`, each with `X`, `Q`, `N`, `completed` and `found` | exact; all `completed = True` |
| `classification_summary.csv` | Per `K ≤ 7`: `J(K)`, cells checked, surviving cells, number of sequences, status | COMPLETE for every `K ≤ 7` |
| `paradoxical_at_most_7_runs.csv` | **All** paradoxical sequences with at most 7 runs of ones: 38 sequences, namely the 5 with `(j,q) = (8,5)` (3 runs each) and 33 with `(27,17)` (4 with 6 runs, 29 with 7 runs) | PROVEN given Rhin + COMPUTATIONALLY VERIFIED (status COMPLETE) |
| `scan_92_58.json` | Exhaustive scan of the whole cell `(92, 58)` (every word there has at most 35 runs): exactly the starts 3567, 4491, 4513, 4521, 4551, each with at least 22 runs | COMPUTATIONALLY VERIFIED; agrees with R–T Appendix C |
| `known_sequences_diagnostics.csv` | For all 593 known sequences (Phase 2 census `j ≤ 80` plus `(92,58)`): run count, small time `s`, `x_s ≤ X`, `q ≤ Q`, bit length of the start bound, and the integer form of `Λ < k+1` | exact checks; all pass |

Not claimed: no classification for `K = 8`. Its predicted scan work
(6.87·10^9 steps) exceeds the budget of 5·10^9 steps, so the scan was not
run.
