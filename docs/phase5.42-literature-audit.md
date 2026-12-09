# Phase 5.42 — Literature audit

Base: main at the start of Phase 5.42 (branch `research/phase-5-42-rise-certificates`). Date: 2026-12-08. Time budget about one hour (task 1 of the phase prompt). External repositories were cloned read-only outside this repository. Nothing was pushed to them, no issue was opened, nothing was commented.

**Question.** Does a machine-checked proof that there is no Collatz m-cycle for some m > 111 exist (published or public after November 2026)? If yes, the goal of this phase becomes independent verification of it.

**Answer.** We found none. The largest machine-checked value is still m ≤ 111 (Marshall, Lean 4, modulo `hX` and `RhinBound`, or `hX` alone with his Lean proof of an effective Gelfond bound). Larger values (m ≤ 126, m ≤ 127, m ≤ 130, m ≤ 133) are claimed as computations, with Lean used only for lemmas. The goal of the phase therefore stays as stated: a first machine-checked m > 111.

## Searched

GitHub code and repository search (REST, `search/repositories`, `search/code`) for "collatz m-cycle", "m-cycles lean", "numLocalMin", "no_111_cycle", "AllTriples", "three rise"; web search for "Collatz m-cycle Lean 2026", "no Collatz m-cycles m ≤", "Collatz cycles local minima formal proof"; Zenodo search for "Collatz m-cycles". Commit dates were read from the repositories themselves.

## Findings

| Claim | Where | Commit / date | Kind of evidence | Machine-checked? |
|---|---|---|---|---|
| m ≤ 111 | [LeeMarshall1113/collatz-m-cycles](https://github.com/LeeMarshall1113/collatz-m-cycles) (Apache-2.0, NOTICE) | `4c5dfafd793e408578ef41d1608aee876587e40d` (2026-11-07), still the head on 2026-12-08 | Lean 4 + Mathlib, `decide +kernel` certificates | **yes**, modulo `hX` (+ `RhinBound`, or Lean-proved Gelfond bound); built by us in this phase, see the report §2 |
| m ≤ 127, m ≤ 133 | same repository, README and `computed/` | same | Python/C computation of rise bounds; README: "not in Lean: the rise bounds needed for m ≤ 127 would take more than 10^6 kernel-hours with the present checker" | no |
| m ≤ 126 | [Abd0r/collatz-m-cycles-launch-gate](https://github.com/Abd0r/collatz-m-cycles-launch-gate) (MIT), Zenodo 10.5281/zenodo.24637571 | `ecdc295` (2026-11-29) | C / Metal GPU search, mpmath, Bugeaud–Laurent linear-form bound; the Lean folder has 7 modules of lemmas only | no |
| m ≤ 130 | [Chris-Reichelt/collatz-m130-k23-records](https://github.com/Chris-Reichelt/collatz-m130-k23-records) (MIT; author named in the files: Brian Daley) | `805ba3e` (2026-12-01) | FLINT/Arb C programs; Lean files cover Terras-type lemmas only | no |
| m ≤ 104 | [dpalmqvist/kollatz](https://github.com/dpalmqvist/kollatz) | not re-read | Lean (two-rise method) | claimed; superseded by m ≤ 111 |
| m ≤ 101 | [justinalick/collatz-m-cycles-101-lean](https://github.com/justinalick/collatz-m-cycles-101-lean) (Apache-2.0) | `d18959450f9a…` | Lean 4 | yes, replayed in Phase 5.41 |
| m ≤ 96, m ≤ 82, m ≥ 92 conditional | MaskoMys/Collatz-m-96-Lean-Formalization, PhilNorfleet/Hercher2023_lean, ericmerle3789, azadveersingh | — | Lean, partial or conditional | below the m ≤ 111 level |

The peer-reviewed bound is still m ≤ 91 (Hercher, JIS 26 (2023), with the 2026 corrigendum).

## What this means for the phase

* No independent verification of a machine-checked m > 111 is possible, because none exists. The task stays: produce one.
* The computed values (m ≤ 126, 127, 130, 133) show what the rise-bound tables must contain. Marshall's computed table for m ≤ 121 (three-rise grid up to N = 38,243, two-rise grid up to N = 1,039,710) is what the report §3 uses for the cost estimates.
* We reuse only Marshall's Lean code (Apache-2.0), as a `lake` dependency pinned at `4c5dfaf…`. No code from the MIT repositories is used.
