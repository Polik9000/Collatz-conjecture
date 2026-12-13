# Phase 5.44 — preprint on `no_114_cycle_barina_only`, reproducible generators, clean build

Branch `research/phase-5-44-preprint` (from `main` at `94aaef6`, PR #47 merged). Claim categories as in the task:
exact identity, finite computation, heuristic, machine-checked modulo stated hypotheses.

## Verdict

STATUS-PLACEHOLDER

## 1. Literature and state (task 1)

Details in [`phase5.44-literature-audit.md`](phase5.44-literature-audit.md). Marshall's repository is unchanged: `main` is still
`4c5dfafd793e408578ef41d1608aee876587e40d` (tag `v1.1`), the import cycle `Collatz` → `Collatz.Gelfond.Main` → `Collatz.NoRhin` →
`Collatz` is still there (root line 5, `Gelfond/Main.lean` line 3, `NoRhin.lean` line 1). No machine-checked result for m > 111 other
than ours was found (two web searches, limited). The stop condition "somebody already has m ≥ 114 machine-checked" is not met; the
preprint says "as far as we found", not "record". Branch `claude/new-session-vbi3gn` read only (1 commit ahead of `main`, 17 behind;
it touches `docs/phase5.43-report.md`, `docs/research-roadmap.md`, `results/phase5.43/verify.py`).

## 2. Generators (task 2, BLOCKED 11) — Part A: reached

* `lean/scripts/gen_m.py` now emits `set_option maxHeartbeats 2000000` itself. Rule (in the code, `needs_heartbeats`, and in `lean/README.md`):
  for m ≥ 114, on its own line right after the first `set_option maxRecDepth 400000`, in every `Shapes`, `Certs*` and `Data` module and in
  `Walk157` and every `Walk n` with n ≥ 460. These are exactly the 2,451 files patched by hand in 5.43; `results/phase5.44/verify.py`
  checks the rule against the tree.
* A second defect: Marshall's `gen_mcycle.py` calls `sys.setrecursionlimit(100000)` when it is first imported (inside `plan_m`), which overrides
  the limit that `gen_m.py` sets, and the recursive Farey walk of m = 114 is deeper: `RecursionError`. `gen_m.py` now makes
  `setrecursionlimit` only raise the limit (`RECLIMIT`, 20,000,000 for m = 114). I do not know how this was avoided in 5.43 (the generation
  command is not in the repository); it may have run with an older limit trick.
* New `lean/scripts/regen.sh M [marshall]`: runs `gen_m.py` + `par_imports.py` into a temporary directory and `diff -r`s with `lean/MCycles/M<m>`.
* Result (Marshall checkout at the pinned commit, Python 3.13, one core, standard library only):

| m | files | `diff -r` with the tree | time (1 core) |
|---|---|---|---|
| 112 | 1,092 | identical | about 5 min |
| 113 | 1,775 | identical | about 8 min |
| 114 | 2,910 | **identical** (the grid is `NEW3="731:747,767:785,845:866,1185:1203,1244:1268,1371:1390,2141:2159"`) | about 25 min |

The J2141 certificates (502 files: 380 `C*`, 119 `Y*`, Data, YAll, All) were regenerated with `python3 lean/scripts/genmods.py 2141 2159 50000000 0 380 OUTDIR` (about 40 min on one core): `diff -rq` against `lean/MCycles/J2141` is empty, so they are byte-identical (BUDGET 50,000,000 and CMODS 380 were inferred from the tree and are now confirmed).

`LEAN_NAT_MAX_SIZE=2^31` for `J2141.C*` is now in `lean/README.md` (with the earlier value 2^28 for m ≤ 113).
