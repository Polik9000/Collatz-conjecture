# Changelog

## Unreleased — Phase 2: parity words and conditional remainders

- Added `parity_words.py`, an exact parity-word enumerator with three methods: a streaming exhaustive tree, a pruned tree with a proven-safe rule and node counts, and a direct scan. It also provides the start bound `n < 2^j` and the near-cycle residue criterion.
- Added `remainder_stats.py`: conditional sums, generating functions, exact moments and tail counts.
- Added `investigation_c.py`, a reproducible driver, with results in `results/phase2/`.
- Complete enumeration of paradoxical sequences with `j <= 80` (588) for all `n`, matching the published census.
- Added an independent brute-force oracle and tests from the implementation reviewer.
- New docs: `phase2-report.md`, `parity-word-enumerator.md`, `remainder-generating-function.md` and `literature-audit-phase2.md`. The roadmap is updated.
- Existing functions and CLIs are unchanged.

## Unreleased — direct Collatz research track

- Added an exact-integer enumerator for paradoxical prefixes in the shortcut Collatz map.
- Independently reproduced the 593-prefix census and seven (j,q) groups reported by Rozier and Terracol for starts through 5,000.
- Directly scanned starts through 1,000,000 with no additional paradoxical prefixes; this is a finite reproducibility check only.
- Reframed the project roadmap around the proved implication: finiteness of paradoxical prefixes implies the Collatz conjecture.
- Corrected the literature review to identify Rozier and Terracol's paper as peer-reviewed Discrete Mathematics (2026), and to distinguish their paradoxical-prefix finiteness route from Terras's coefficient stopping time conjecture.
- Added exact remainder numerators and denominators to paradoxical-prefix records.

## 0.1.0 — 2026-12-01

- Initial research scaffold.
- Exact Collatz and accelerated Syracuse arithmetic.
- Affine formula and residue classes for finite exponent prefixes.
- Unit tests for binary suffix identities and residue classes.
- Reproducible baseline experiment up to 100,000.
- Documentation distinguishing 2-adic typicality, coefficient contraction, and deterministic convergence.
