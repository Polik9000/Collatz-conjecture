# T0053: repo consistency review and clean audit of m ≤ 118

Requested by Tobias on 25 Dec 2026 after a full review of all phases ("what would a counterexample look like").

## 1. Clean rebuild and leanchecker of `Collatz.no_118_cycle_barina_only`

T0007 proved m ≤ 118 (only `hX`) in run 51276276504. Its final job restored the base oleans built earlier by
t0007-base.yml, and no leanchecker replay of `MCycles118` was run. The other loop results (`lean/Cycles`) have
both. `.github/workflows/t0053-m118-clean.yml` closes that gap:

- it uses a new cache prefix on a new branch, so no olean of T0007 is reused;
- it rebuilds the base, the PESF certificates (generator `T0006-pes-formal/pesf.py`, whitelist
  `T0007-m118/check_generated.py`) and `NoRhin118`;
- it prints the axioms;
- it replays `MCycles118` with `leanchecker`.

Pushing `run.txt` starts it. The result is recorded below.

Run 1 (51751795601, 25 Dec 2026, green):
- no cache hit for the base or the PESF certificates (`Cache not found` in stage 1, pesf3499 and pesfrows);
- clean build of `MCycles118Base` with 9 325 modules took 8 009 s wall time (Mathlib from its cache);
- the PESF certificates were regenerated and kernel-checked (18 and 28 min), and the whitelist check passed;
- `NoRhin118` compiled in 15.6 s;
- `Collatz.no_118_cycle_barina_only` depends on axioms: [propext, Classical.choice, Quot.sound].

**The leanchecker step proved too weak.** `lake env leanchecker MCycles118` finished in 10 s with 2.6 CPU s.
`leanchecker M` replays only the declarations of M itself and loads its imports without checking them, so
this run checked only the facade. The comment in t0032-audit.yml says that it replays "M and every module
below M", which looks wrong: that audit replays only the modules it names. Run 2 checks every built module
of this repository and of Marshall's package one by one.

Run 2 (51770848421, 25 Dec 2026): leanchecker was run module by module (4 in parallel, at most 120 min each)
on all 744 modules built for MCycles118, that is 408 own and 336 of Marshall's package. Wall time was 7 295 s.
**743 of 744 passed**, including `MCycles.NoRhin118`, all PESF certificates and the R2 modules. The one failure,
`Collatz.MCycleTwoRise103` (Marshall's grid, imported by `MCycleGrid111`), ended at about the 120 min limit,
so it is most likely a timeout rather than a rejection. The artifact with its log is not readable from here.

Run 3 (51986937367) was cancelled because the module had already been checked elsewhere. Run 51917516764
(workflow t0054-tworise103-leanchecker, branch claude/wonderful-edison-ub1bi3, 26 Dec 2026) built the module from
source in 8 780 s and checked it with `leanchecker Collatz.MCycleTwoRise103`: exit code 0 after 6 737 s. The
pinned revisions are the same as here: collatz 4c5dfafd, Mathlib c55e6e78, Lean v4.35.0-rc3. Both job logs were read on 26 Dec 2026.

**Result: all 744 modules behind `Collatz.no_118_cycle_barina_only` pass leanchecker** (743 in run 2, 1 in
51917516764). With the clean rebuild of run 1 this closes the audit gap left by T0007.

## 2. Text fixes (inconsistencies found in the review)

| # | issue | fix |
|---|---|---|
| 1 | m record differs by document (114 / 117 / 118 / 122) | `lean/README.md` header and `docs/external-review-readiness.md` update note: m ≤ 118 with hX only; 119 and 122 conditional. The 5.44 preprint (`docs/preprint`) is a frozen historical version and is left unchanged. |
| 2 | Simons–de Weger cited as m ≤ 68 and as m ≥ 76 | both are correct for different versions (2005 paper: m ≤ 68; v1.44 of 2010: m ≤ 75); stated in SUMMARY and in external-review-readiness |
| 3 | "local minima" used for two quantities | SUMMARY gets a subsection on m = `numLocalMin` versus c = `runsOfOne`, c ≤ m |
| 4 | SUMMARY T0019 row says parity word | it is the Syracuse exponent word |
| 5 | Theorem L corollary "31 minima" | c ≥ 31 uses minbound.c (2^34, outside Lean); Lean gives 30 |
| 6 | phases 5.6–5.9 missing on this branch (cited by 5.10, 5.13, 5.14) | reports and verifiers copied verbatim from the closed PR #8 head `806e30c`; all four verifiers pass (exit 0, 25 Dec 2026) |
| 7 | 5.39 constant 3.77 versus 3.778 | report states c < 3.778 = 69/ln 85387433 |
| 8 | Phase 4 "CONDITIONAL (Matveev)" | Matveev's theorem is published; relabelled PROVEN, with the note that the statement was checked only in Bugeaud–Mignotte–Siksek |
