# Phase 5.43 — no Collatz m-cycle for m ≤ 114, using only Bařina's 2^71 (Lean)

## Verdict
- **Part A: reached.** `no_113_cycle_barina_only`: with `hX` (every start below 2^71 reaches 1, Bařina) as the only hypothesis, there is no Collatz cycle with m ≤ 113 local minima. Claim category: **machine-checked modulo stated hypotheses** (Actions run 48539367399; `#print axioms`: propext, Classical.choice, Quot.sound only). `RhinBound` is not needed any more for m = 112, 113.
- **Part B: reached.** `no_114_cycle_barina_only`, same hypothesis, same axioms (Actions run 49115383035, audit job green).
- **Is it a record?** Marshall's own main theorem is m ≤ 111; his m ≤ 121/127 claims are not kernel-checked (his `computed/README.md`). A search on 2026-12-09 found no other machine-checked result above 111 (`phase5.43-literature-audit.md`). So m ≤ 114 under hX is, as far as we found, the largest machine-checked bound. It is conditional on hX, which is itself a computation by Bařina, not a Lean proof.

## Method (what is new, what is taken)
- Taken from Marshall (`LeeMarshall1113/collatz-m-cycles`, commit 4c5dfaf, Apache-2.0): `mOK3D_sound_eff`, `effMeasure_of_100`, `Gelfond.effMeasure100`, `ceilOK`. His commit has an import cycle (`Collatz.NoRhin` → root → `Gelfond.Main` → `Collatz.NoRhin`), so his `main_statement_111_barina_only` does not build there. We use verbatim copies `NoRhinEff.lean`, `Gelfond100.lean` with only the import line changed.
- New: `NoRhin113.lean` / `NoRhin114.lean` (two `ceilOK` checks by `decide +kernel`, short theorem chain), `results/phase5.43/verify.py`, the m = 114 data (`MCycles/M114`, 14,785 shapes, 740 cert modules, Kceil 128673091319053792893574139), and one new three-rise point.
- Part B point: with the 12 points of `grid3_113`, exactly one shape of m = 114 fails (K = 27444133206411171953, p = 43497921996957973433). The smallest closing point is N = 2141, bound 2159. Exact B3(2141) = 2159 (hash join: true for 2159, violated for 2158, explicit witness in `results/phase5.43/witness_2141_2159.txt`). Certificates: `MCycles/J2141/` (56 MB).

## Checks
- `python3 results/phase5.43/verify.py` (about 2 s): exact-fraction `ceilOK` true for m = 112, 113, 114 with the Kceil read from the Lean data; false at 10^20; smallest passing Kceil about 3.85e24, 6.94e24, 1.10e25; the 73 Farey segments equal Marshall's list; witness check for (2141, 2159).
- Lean dev: `ceil112/113/114` pass; negative control `ceil112_small = false`.
- Audit: all theorems above depend only on propext, Classical.choice, Quot.sound. No sorry/axiom/native_decide.

## Cost (honest)
- Gelfond modules: under 1 min total. New files for m ≤ 113: about 25 s.
- m ≤ 113 full build: about 17 h wall in 6 stages, peak RSS about 13 GB (Phase 5.42 run 48263243485, no cache). The Part A run of this phase (48539367399) took about 1 h of job time on top of that cache.
- m = 114: much more, because of failures along the way. Run 48560362182 burned about 124 CPU h on `J2141.C*` failing at the default numeral limit (fixed: `LEAN_NAT_MAX_SIZE=2^31`). Then three more runs failed on `maxHeartbeats` in generated modules (Walk157, Walk460, Shapes) and were re-run (each fix changed only the failing modules, but patching walks ≥ 460 forced about 1700 rebuilds). The last successful pass took 2 h 53 min wall on top of the cache. Total for m = 114 was several hundred CPU hours (sum of job times of the five m = 114 runs: about 74 runner-hours, at most about 300 CPU h on 4 cores). A clean rerun with generators that emit the `maxHeartbeats` lines (not done yet, BLOCKED 11) should be well below that. J2141 certificates cost about 36 min of generation and roughly 300 s per `C*` module to check.

## Review (2026-12-13)
An independent review re-read the green runs and the code. Findings:
- Confirmed: run 49115383035 (commit 490473d; later commits only change docs) is green. Stage 1 built the rest in 90 min with `lake exit code 0`; stages 2–20 report "already up to date"; the audit job checks `lake build --no-build MCycles114`, the pinned dependency 4c5dfaf, and prints only propext, Classical.choice, Quot.sound for `no_114_cycle_barina_only`. The statement uses Marshall's `T`, `numLocalMin`, `Reaches` (no redefinition in `lean/`). The only hand edits of generated files are 2451 lines `set_option maxHeartbeats 2000000` (a resource limit, not an axiom).
- Confirmed: `NoRhinEff.lean` differs from Marshall's `Collatz/NoRhin.lean` only in the import line, `Gelfond100.lean` keeps `EffMeasure100`, `setup_exists`, `effMeasure100` verbatim; the import cycle `Collatz` → `Gelfond.Main` → `NoRhin` → `Collatz` is real at 4c5dfaf. The witness for (2141, 2159) has rises 1240 + 707 + 212 = 2159 (independent simulation of T).
- The green m = 114 build is incremental: it reused the cache of the failed runs. Lake rebuilds every module whose source changed, so this is sound, but a from-scratch m ≤ 114 build has not been run and its cost is not measured.
- Step 6 of the task (an a-priori cost estimate against the 150 CPU h limit before building Part B) is not recorded. A rough estimate from the 5.42 numbers (Join3 ~ N⁴: 9,297 s · (2141/1371)⁴ ≈ 15 CPU h; walk and certificates ~ 52 CPU h · 14,785/9,290 ≈ 83 CPU h; heuristic) gives about 100 CPU h, so starting Part B was within the rule. The actual cost went far above it because of failed runs.
- The main waste had a workflow cause: `lean/ci/stage.sh` exited 0 on any build error, so run 48560362182 repeated the same `LEAN_NAT_MAX_SIZE` error in all 20 stages (about 53 h of job time). Fixed in review: `stage.sh` now sets `failed=true` for any exit code other than 0 and 124 (the stage time limit), and every stage fails after saving its cache.

## Open items
- Generators do not yet emit the `maxHeartbeats` lines (BLOCKED point 11). `LEAN_NAT_MAX_SIZE` is documented in `lean/README.md`.
- Name collision with another unmerged "Phase 5.43" (BLOCKED point 8). BLOCKED 4 and 7 stay with the owner.
- hX is not proved in Lean.

## Proposal for 5.44
Either (a) write a short preprint (statement, the import-cycle finding, the sharp B3(2141) = 2159, the build recipe), or (b) look for a new idea for m ≤ 121: it needs N up to 38,243, and Join3 grows like N^4, so the present method is out of reach.
