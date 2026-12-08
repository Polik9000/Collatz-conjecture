# Phase 5.41 — Literature audit

Base: main `e716de9` (merge of PR #44). Date: 2026-12-07. The external repositories were cloned read-only outside this repository (`~/audit/`). Nothing was pushed to them and nothing was commented. No code from them was copied into this repository.

## Audited repositories

| Claim | Repository | Commit audited | Toolchain | Audit depth |
|---|---|---|---|---|
| m ≤ 101 (`hX`, `RhinBound`) | [justinalick/collatz-m-cycles-101-lean](https://github.com/justinalick/collatz-m-cycles-101-lean) | `d18959450f9acb5c0fa8c54310bc799a636d7db4` (2026-09-28) | Lean `v4.35.0-rc3`, Mathlib `c55e6e786f49471c72fbddbec5415808896aec1e` | static audit of tasks 2–5; new step re-computed for m = 92–96 |
| m ≤ 111 (`hX`, `RhinBound` or Gelfond) | [LeeMarshall1113/collatz-m-cycles](https://github.com/LeeMarshall1113/collatz-m-cycles), Zenodo [10.5281/zenodo.23748154](https://doi.org/10.5281/zenodo.23748154) | `4c5dfafd793e408578ef41d1608aee876587e40d` (2026-11-07) | the same | static audit of tasks 1–4; Alick's files byte-identical |

Neither Lean build was run, because installing elan was refused by this session's permission policy (see the [report](phase5.41-report.md) §1 and [BLOCKED.md](../BLOCKED.md)).

## Sources compared against

| Source | Used for |
|---|---|
| J. Simons, B. de Weger, Acta Arith. 117 (2005) 51–70; v1.44 (2010), [PDF](https://deweger.net/papers/%5B35a%5DSidW-3n+1-v1.44%5B2010%5D.pdf), §1.1–1.2, Lemmas 7, 8, 12 (read again in this phase) | definition of an m-cycle; `RhinBound` = Lemma 12 with the constants 13.3 and 0.46057; its proof from Rhin and Lemma 8 |
| G. Rhin, Progr. Math. 71 (1987) 155–164, Proposition p. 160 | imported through SW Lemma 12, **not re-read** |
| D. Barina, J. Supercomput. 81 (2025) 810, Sect. 6, Table 10 | `hX` (every n < 2^71 converges; read in Phase 5.40) |
| C. Hercher, JIS 26 (2023) Art. 23.3.5, and the corrigendum of 14 June 2026 | Lemmas 8 and 20, Theorems 16 and 21 (read in Phase 5.40) |

## Other claims (not audited)

* `dpalmqvist/kollatz`, `notes/mcycles_extension.md`: m ≤ 104 (Lean, two-rise method, replayed with `leanchecker` and `nanoda` according to the m ≤ 111 README). Not read.
* Zenodo 20755034: m ≤ 95 (June 2026). Not read beyond Phase 5.40.
* The m ≤ 111 repository also reports m ≤ 127 and m ≤ 133 as *computed, not formally verified*. Not audited.

## Conclusion

The best peer-reviewed bound is still m ≤ 91 (Hercher 2023 and the 2026 corrigendum). The Lean claim m ≤ 101 passes our static audit with no error found. Its key new step is confirmed by independent exact computation for m = 92–96. It is not machine-verified by us.
