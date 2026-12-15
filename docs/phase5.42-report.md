# Phase 5.42 — Cheaper three-rise certificates and a machine-checked m > 111

**Verdict.** **Minimum goal reached, main goal not reached; Outcome C for the speed criterion.** There is no Collatz cycle with m ≤ 113 local minima, **machine-checked modulo stated hypotheses**: `hX` (every n ≤ 2^71 reaches 1, Bařina 2025) and `RhinBound` (Simons–de Weger Lemma 12). The Lean theorem `Collatz.no_113_cycle_2_71` was built by our workflow (run [48263243485](https://github.com/Polik9000/Collatz-conjecture/actions/runs/48263243485), "Build completed successfully (8663 jobs)"), and `#print axioms` lists only `propext`, `Classical.choice` and `Quot.sound`. As far as our literature audit of 2026-12-08 found, this is the first machine-checked bound for an m > 111. It is not refereed. Like Marshall's `no_111_cycle_2_71`, it assumes `RhinBound`; Marshall's headline m ≤ 111 does not. The new certificate is 73–134× faster than Marshall's three-rise checker, below the required 100× at N = 845. m ≤ 121 is out of reach with this method (§8).

Labels follow CONTRIBUTING.md: **exact identity**, **finite computation**, **heuristic**, and for Lean **machine-checked modulo stated hypotheses**. The last label is used only for a theorem whose module was built by our GitHub Actions workflow and whose `#print axioms` lists only `propext`, `Classical.choice` and `Quot.sound`.

## 0. Summary

* **Literature (§1).** No machine-checked proof for any m > 111 was public on 2026-12-08. Claims up to m ≤ 133 exist as computations. The largest machine-checked result is Marshall's m ≤ 111 (Lean 4, Apache-2.0, commit `4c5dfaf`).
* **What m = 112 and m = 113 need (§3, finite computation).** Marshall's chain of minima stays as it is. m = 112 needs one more three-rise bound, B3(845) ≤ 866. m = 113 needs six: B3(731) ≤ 747, B3(767) ≤ 785, B3(845) ≤ 866, B3(1185) ≤ 1203, B3(1244) ≤ 1268 and B3(1371) ≤ 1390. Marshall's checker tests about N³/6 triples per bound. On the GitHub runner this is about 34–40 CPU hours for N = 845 alone (extrapolated from measured modules) and about 530 CPU hours for the six m = 113 points.
* **New certificate (§4).** The packed join `MCycles.Join3` (Lean, about 900 lines, soundness proved). A violation of the bound forces an equality between a w-bit "query key" that depends on (k0, l0) only and a "field" that depends on (k0 + k1, l1) only (`key`, exact identity, proved in Lean). All fields are packed into one natural number. The kernel compares a query with all fields at once using a few big-number operations. Only the hits go to Marshall's exact triple test `tOK`.
* **Speed (§5, measured on the same runner type).** N = 325: 94× fewer CPU seconds than Marshall's modules. N = 522: about 134×. N = 845: about 73–85×, estimated from the N = 522 measurement. **The 100× criterion holds at N = 522 but not at N = 845**, the point that m = 112 needs. Under the stop rule of the phase prompt this is **Outcome C for the speed criterion**.
* **Lean result (§6).** `no_112_cycle_2_71` and `no_113_cycle_2_71` are built and audited (only `propext`, `Classical.choice`, `Quot.sound`). With `hX` and `RhinBound`, every Collatz cycle other than (1, 2) has at least 114 local minima. The full build took about 17 hours of stage wall time and 52 CPU hours, at most 13.2 GB per process (§2).
* **Independent check (§7).** `results/phase5.42/verify.py` checks every new bound without Lean and without our generator, by a hash join written from scratch. It also shows that each bound is sharp: B − 1 fails, with an explicit n < 2^N. It takes about 1 minute; `--all` adds the m = 113 points.

## 1. Literature audit (task 1)

See [phase5.42-literature-audit.md](phase5.42-literature-audit.md). In short:

* Machine-checked: m ≤ 101 (Alick, replayed by us in 5.41) and m ≤ 111 (Marshall).
* Computation only: m ≤ 126 (Abd0r), m ≤ 127 and m ≤ 133 (Marshall's README and `computed/`), and m ≤ 130 (Reichelt/Daley).
* Peer reviewed: m ≤ 91 (Hercher 2023).

Marshall's README says the rise bounds for m ≤ 127 "would take more than 10^6 kernel-hours with the present checker". This phase attacks exactly that cost.

## 2. Marshall's m ≤ 111 built in Actions (task 2)

Workflow [`.github/workflows/lean-m-cycles.yml`](../.github/workflows/lean-m-cycles.yml). It runs only on `workflow_dispatch`. It has a grep job for forbidden constructs, then up to 20 build stages, and an audit job. Each stage runs `lake build MCycles` for at most 170 minutes, then stops it with SIGINT and saves `.lake/build` to the Actions cache. The next stage restores it and continues. The script is [`lean/ci/stage.sh`](../lean/ci/stage.sh). It also adds a 16 GB swap file and logs memory every 5 minutes.

Five changes were needed before the m = 113 build fitted in the 16 GB runner. Each was found from a failed or stopped run:

* Run 48149730001 lost the runner in stage 1 ("hosted runner lost communication"). Diagnostic runs in `lean-dev.yml` showed that one field-validation (Y) module took 9.6 GB. The cause was the packed numbers: `pk [p₀, p₁, …]` as one flat `List.rec` keeps every partial sum alive, so memory grows like the square of the number of pieces. The data now packs in two levels (groups of 32 pieces, [`regroup_data.py`](../lean/scripts/regroup_data.py)), and the Y modules are smaller ([`resplit_y.py`](../lean/scripts/resplit_y.py)). After this change a C module needs at most 3.9 GB.
* The kernel then refused `Nat.pow` in `J1371.C0` because the result was larger than its default numeral limit. Both workflows set `LEAN_NAT_MAX_SIZE=268435456`. This is a resource limit of the Lean kernel. It adds no axiom, and the audit job prints the axioms of every theorem.
* Stages are 170 minutes instead of 290, so a stage that is stopped loses less work.
* Run 48188320581 stopped `MCycle113Def` with "maximum recursion depth has been reached". m = 113 has 9,290 listed shapes. Marshall's `maxRecDepth 100000` is enough for his 3,700 (m = 111) and for our 5,896 (m = 112), but not for 9,290. The M113 modules now set `maxRecDepth 400000`. This is a limit of the elaborator only; the kernel check is the same. A dev run built `MCycle113Def` in 43 s and elaborated the full 9,290-pair literal of `w113_0` in 21 s. The run was cancelled after stage 1, and run 48214635812 continued from its cache.
* In run 48214635812, Marshall's own `MCycle111Shapes` took 779 s and about 12 GB. Its theorem `shapes111_split : shapes111 = s₀ ++ s₁ ++ …` is left-nested (`++` is `infixl`), and the kernel copies every prefix again, so the cost grows like (number of chunks) × (number of shapes). For m = 113 that is 1,858 × 9,290, about 6 times the m = 111 work, and would not fit in 16 GB. [`gen_m.py`](../lean/scripts/gen_m.py) now writes the split right-nested, `s₀ ++ (s₁ ++ (…))`, which the kernel checks in linear time. The Data module then joins the chunk certificates with an explicit chain `ok_app certs₀ (ok_app certs₁ (…))`, because Marshall's `simp only [certsOK3D_append, …]` ran out of heartbeats on the right-nested form (dev run 48261769968). The dev test [`lean/dev/ShapesSplit.lean`](../lean/dev/ShapesSplit.lean) runs all three steps on the real m = 113 shape list, with an abstract checker in place of `certsOK3D`, in 27 s and 1.7 GB (dev run 48262571193). Run 48214635812 was cancelled after stage 2, and run 48263243485 continued from its cache.

Marshall's repository is a `lake` dependency pinned at `4c5dfafd793e408578ef41d1608aee876587e40d`. Its sources are not copied into our repository. `lean/LICENSE` is Marshall's Apache-2.0 text, and `lean/NOTICE` contains our statement of changes plus his NOTICE verbatim.

**The build (measured).** One build is a chain of stages. Each stage restores the cache of the stage before it, even across runs. The stages that make up the final build:

| Run | Stage | Wall | CPU (user) | Peak RSS of one process | Modules built | What |
|---|---|---|---|---|---|---|
| [48090555766](https://github.com/Polik9000/Collatz-conjecture/actions/runs/48090555766) | 1 | 4 h 50 min | 63,632 s | 11.5 GB | 770 | Marshall's m ≤ 111 modules (slowest: `TwoRise103` 10,744 s) |
| [48188320581](https://github.com/Polik9000/Collatz-conjecture/actions/runs/48188320581) | 1 | 2 h 50 min | 37,341 s | 5.7 GB | 324 | rest of Marshall, J data; stopped at `MCycle113Def` (recursion depth) |
| [48214635812](https://github.com/Polik9000/Collatz-conjecture/actions/runs/48214635812) | 1 | 2 h 50 min | 35,862 s | 8.2 GB | 1,327 | J certificates, M112/M113 walks |
| | 2 | 2 h 50 min | 26,468 s | 13.2 GB | 1,595 | walks; Marshall's `MCycle111Shapes` (779 s, the 13.2 GB peak) |
| [48263243485](https://github.com/Polik9000/Collatz-conjecture/actions/runs/48263243485) | 1 | 2 h 50 min | 15,838 s | 5.3 GB | 938 | end of M113 walk, M112 complete, M113 certificates |
| | 2 | 43 min | 9,277 s | 5.1 GB | 410 | M113 certificates, `MCycle113Data`, `MCycle113`: "Build completed successfully (8663 jobs)" |
| | 3–20 | about 3 min each | – | – | 0 | nothing left to build |

In total: about 17 hours of wall time in stages and about 188,000 CPU seconds (52 CPU hours). The first stage, with Marshall's modules only, was 17.7 CPU hours; later stages built more of his modules (walks and certificates of m = 105–111) alongside ours. Work lost in stages that were stopped or cancelled is not counted.

Module times by part (sum of the per-module times printed by `lake`):

| Part | Modules | Sum |
|---|---|---|
| J certificates for the six new points (`J731` … `J1371`) | 370 | 23,604 s (6.6 h) |
| of which `J1371` (largest) | 100 | 9,297 s; slowest module 306 s |
| M112 walk / certificates | 794 / 295 | 4.3 h / 2.0 h |
| M113 walk / certificates | 1,307 / 465 | 6.6 h / 3.4 h |
| `MCycle112Shapes`, `MCycle113Shapes` (right-nested split) | 2 | 31 s, 42 s |

The M113 walk is sequential: 1,282 modules on the critical path, about 22 s each when the runner is not busy with other modules.

**Axioms (audit job of run [48263243485](https://github.com/Polik9000/Collatz-conjecture/actions/runs/48263243485)).** The job greps Marshall's sources at the pinned commit for `sorry`, `native_decide`, `ofReduceBool`, `implemented_by`, `axiom` and `unsafe`, then runs [`lean/scripts/Audit.lean`](../lean/scripts/Audit.lean) (output below).

`#print axioms` cannot see `set_option debug.skipKernelTC`, which would skip the kernel check without adding an axiom, nor declarations added by metaprograms. A review after the run checked by hand that neither `lean/` nor the pinned dependency contains `skipKernelTC`, `run_cmd`, `addDecl` or `elab`/`macro` definitions; the grep steps of `lean-m-cycles.yml` and `lean-dev.yml` now include these patterns for later runs.


```
'Collatz.no_111_cycle_2_71' depends on axioms: [propext, Classical.choice, Quot.sound]
'MCycles.Join3.allTriples_845_866' depends on axioms: [propext, Classical.choice, Quot.sound]
'Collatz.grid3_112_ok' depends on axioms: [propext, Classical.choice, Quot.sound]
'Collatz.no_112_cycle_2_71' depends on axioms: [propext, Classical.choice, Quot.sound]
'MCycles.Join3.allTriples_731_747' depends on axioms: [propext, Classical.choice, Quot.sound]
'MCycles.Join3.allTriples_767_785' depends on axioms: [propext, Classical.choice, Quot.sound]
'MCycles.Join3.allTriples_1185_1203' depends on axioms: [propext, Classical.choice, Quot.sound]
'MCycles.Join3.allTriples_1244_1268' depends on axioms: [propext, Classical.choice, Quot.sound]
'MCycles.Join3.allTriples_1371_1390' depends on axioms: [propext, Classical.choice, Quot.sound]
'Collatz.grid3_113_ok' depends on axioms: [propext, Classical.choice, Quot.sound]
'Collatz.no_113_cycle_2_71' depends on axioms: [propext, Classical.choice, Quot.sound]
```

The kernel numeral limit `LEAN_NAT_MAX_SIZE` and the elaborator limits `maxRecDepth` and `maxHeartbeats` are resource settings. They do not appear among the axioms and do not change what the kernel accepts.

## 3. Where the time goes (task 3)

**Marshall's chain (read from his generator; finite computation by his scripts, rerun by us).**

* Marshall's two- and three-rise grids determine, for each m, the "Farey walk" over the candidate cycle shapes. They also determine the certificates `mOK3D`.
* For m = 112 his generator, run with our grid `grid3_112 = grid3_111 ++ [(845, 866)]`, produces:
  - a walk of 794 modules, with a critical path of 782 modules (the walk is sequential);
  - 5,896 shapes in 295 certificate modules.
* For m = 113, with six new points:
  - 1,307 walk modules, critical path 1,282;
  - 9,290 shapes in 465 certificate modules.
* Without the new three-rise points the generator finds no certificate for m = 112 or m = 113: the chain of minima needs the tighter bound near N ≈ 845 (and, for m = 113, at the other five points).

**Old checker (measured; run [48096412804](https://github.com/Polik9000/Collatz-conjecture/actions/runs/48096412804), `ubuntu-latest`, 4 cores, 16 GB).** Marshall's `lRangeOK3` runs `tOK` for all triples (k0, l0, k1), about N³/6 of them.

| Module | Built in |
|---|---|
| `Collatz.MCycleThreeRiseN325_1` | 2094 s |
| `Collatz.MCycleThreeRiseN325_2` | 2017 s |
| `Collatz.MCycleThreeRiseN325_3` | 1998 s |
| `Collatz.MCycleThreeRiseN522_1` | 2226 s |

These are the four modules running in parallel, one per core; peak RSS 3.3 GB. All of N = 325 takes 6,109 s. N = 522 has 12 modules of similar size. Scaling by the number of `decide` blocks (3,535 against 270 in part 1) gives about 29,100 s. This means 1.07 ms per `tOK` at N = 325 and 1.23 ms at N = 522. For N = 845, N³/6 ≈ 1.0·10⁸ triples at 1.2–1.4 ms gives **34–40 CPU hours** (heuristic extrapolation). The six m = 113 points give about 1.3·10⁹ triples, roughly **500 CPU hours**.

## 4. The packed join (task 4)

File [`lean/MCycles/Join3.lean`](../lean/MCycles/Join3.lean). Generators: `lean/scripts/genjoin.py`, `genlean.py` and `genmods.py`. Python prototype: `results/phase5.42/verify.py` (independent version).

**Statement checked.** Marshall's `ThreeRise.AllTriples N B`: for every k0 ≤ N and odd a with 2^k0·a ≤ 2^N, and for all l0, k1, l1, k2 ≥ 1 with
3^k0·a + 2^l0 = 2^(l0+k1)·a1 + 1 and 3^k1·a1 + 2^l1 = 2^(l1+k2)·a2 + 1,
we have k0 + k1 + k2 ≤ B. His `threeRiseBound_of_allTriples` turns this into `ThreeRiseBound N B`, which is what his chain of minima uses.

**The necessary condition (`key`, exact identity, proved in Lean).**

* Notation: A = N − k0, P = A − 1, 1 ≤ w ≤ B + 3 − N, K = k0 + k1 < N, L = N + w − 1 − K. Let c0 = 3^(−k0) and c = 3^(−K), both mod 2^W.
* Suppose a violation has 1 ≤ k1 ≤ P. Then one of the following holds:
  - the w-bit window of c·(2^min(l1,L) − 1) mod 2^L at position N − K − 1 (the *field* `yf N w c K l1`) equals the w-bit window at P of (⌊c0/2^l0⌋ − c0) mod 2^(P+w) (the *query key* `hq w A c0 l0`);
  - or the field is one less than the key, mod 2^w.
* The proof: the two recurrences give one 2-adic congruence (`dvd3`). Splitting a and c0 at bit l0 gives â ≡ key-part + 2^k1·field-part (mod 2^(P+w)) with â < 2^P. A sum with a summand below 2^P can change the window above P only by a borrow of one (`window_borrow_gen`).
* The key depends on (k0, l0) only and the field on (K, l1) only. Fields with l1 ≥ L are all equal, so l1 is capped at L.

**The checker (`chunkOK`, soundness `chunk_sound`).**

* All fields for K = 2 … N − 1 and l1 = 1 … L(K) are packed into one natural number `YS`. Each field has w + 1 bits, and the top bit is zero.
* The certificate states this number. The kernel checks every field once against its definition (`yOK`, `yLoop_sound`; the powers of 3^(−1) are recomputed from i3 with 3·i3 ≡ 1).
* For a query (k0, l0) the kernel computes `zOf`: ((Y xor h·1⃗) + (2^w − 1)·1⃗) and 2^w·1⃗. The guard bit of a field is set iff the field differs from h (`zf`). The kernel does this for h and for h − 1, restricted to the blocks K > k0 (`bmask`).
* The certificate lists the blocks that contain a hit. The kernel checks that every guard bit that is not set lies in a listed block (`msk`, `hitsOK`), and runs Marshall's `tOK` on the listed triples. Triples with k1 above the cap of Marshall's `lBody` are discarded as he does.
* Triples with k1 ≥ A (at most one a), and k0 near N, go to Marshall's `k1Loop` unchanged.
* `chunk_sound` gives Marshall's `LRange3` for a range of k0. His `tripleCond_of_lRange`, `rangeOK3_sound` and `allTriples_of_range` give `AllTriples`. Nothing else of his chain changes.

**Certificate sizes (finite computation, our generator).** "Cost" = fields × queries summed over blocks, the number of field comparisons done in big-number operations.

| (N, B) | w | fields | modules | cost | needed for |
|---|---|---|---|---|---|
| (731, 747) | 19 | 279,207 | 35 | 3.8·10¹⁰ | m = 113 |
| (767, 785) | 21 | 308,295 | 35 | 4.6·10¹⁰ | m = 113 |
| (845, 866) | 24 | 375,135 | 43 | 6.8·10¹⁰ | m = 112, 113 |
| (1185, 1203) | 21 | 723,996 | 59 | 2.6·10¹¹ | m = 113 |
| (1244, 1268) | 27 | 804,195 | 67 | 3.2·10¹¹ | m = 113 |
| (1371, 1390) | 22 | 966,514 | 75 | 4.6·10¹¹ | m = 113 |

The cost grows like N⁴ (N² fields × N² queries), against N³ for the old checker. Each comparison, however, is a fraction of one big-number operation rather than one kernel-evaluated `tOK`. The gain therefore shrinks as N grows.

## 5. Speed against the old checker (the 100× criterion)

All times are from GitHub `ubuntu-latest` runners (4 cores, 16 GB). "Old" is Marshall's `lRangeOK3` modules; "new" is `Join3`.

| N | old, CPU | new, CPU | ratio | source |
|---|---|---|---|---|
| 325 | 6,109 s (3 modules, measured) | 65 s (one file, `lake env lean`, wall ≈ CPU) | **94×** | runs 48096412804, [48087756646](https://github.com/Polik9000/Collatz-conjecture/actions/runs/48087756646) |
| 522 | ≈ 29,100 s (1 of 12 modules measured, scaled) | 217 s (`lake build`, user time) | **≈ 134×** | runs 48096412804, [48090664871](https://github.com/Polik9000/Collatz-conjecture/actions/runs/48090664871) |
| 845 | ≈ 34–40 h (extrapolated, heuristic) | 1,689 s (user time; wall 9 min 4 s, peak 4.6 GB) | **≈ 73–85×** | run [48087768592](https://github.com/Polik9000/Collatz-conjecture/actions/runs/48087768592) |

**Criterion.** The prompt asks for ≥ 100× against the step-3 estimate, otherwise Outcome C. At the point that m = 112 actually needs (N = 845) the measured-based factor is 73–85×. **That is below 100×, so the speed criterion gives Outcome C.** The step-3 estimate made before this measurement (0.8 ms per `tOK`, 22 h for N = 845) would give only 47×. The factor is above 100× at N = 522. For larger N it falls, because the join costs about N⁴ field comparisons and the old checker about N³ triples (§4); at N = 325 the fixed cost of loading the imports (about 8 s) still weighs on the new side.

**What did not help (negative result).** `Join4` buckets the fields by value in Lean lists, so that a query touches only its bucket. It was built and proved sound (commits `955482b`–`dd883f8`, modules `MCycles/J325b`, `J845b`, removed from the tree in the m = 113 commit; `Join4.lean` itself is kept and built by `lean-dev.yml`). It was slower: 512 s CPU at N = 325 against 65 s for Join3. In the kernel every list step (`Nat.casesOn`, `List` cons) costs about 30–75 µs, while one GMP operation on a 10⁶-bit number costs about as much as a few list steps. Bit-parallel packing is the right representation for `decide +kernel`; pointer structures are not.

## 6. Lean project and theorems (task 5)

**Machine-checked modulo `hX` and `RhinBound`.** Both theorems below were built in run [48263243485](https://github.com/Polik9000/Collatz-conjecture/actions/runs/48263243485); the build table and the `#print axioms` output are in §2.

Statements (file [`lean/MCycles/MCycle112.lean`](../lean/MCycles/MCycle112.lean), [`MCycle113.lean`](../lean/MCycles/MCycle113.lean)):

```lean
theorem no_112_cycle_2_71 (hX : ∀ n, 0 < n → n ≤ 2 ^ 71 → Reaches T n 1) (hR : RhinBound) :
    ∀ x p, 0 < x → 0 < p → T^[p] x = x → x ≠ 1 → x ≠ 2 → 113 ≤ numLocalMin x p
theorem no_113_cycle_2_71 (hX : …) (hR : RhinBound) :
    ∀ x p, 0 < x → 0 < p → T^[p] x = x → x ≠ 1 → x ≠ 2 → 114 ≤ numLocalMin x p
```

`T`, `Reaches`, `numLocalMin` and `RhinBound` are Marshall's definitions, unchanged. Phase 5.41 compared them with Simons–de Weger and Hercher.
* `hX` is Bařina's 2025 verification bound.
* `RhinBound` is Simons–de Weger Lemma 12 (from Rhin 1987).

Marshall's headline theorem replaces `RhinBound` by his Lean proof of a Gelfond-type bound (`EffMeasure`). That route uses `mOK3D_sound_eff` and an extra `ceilOK` check per m. We did not extend it, so our theorems keep `RhinBound` as a hypothesis.

Proof of `no_112_cycle_2_71`:
* m ≤ 111 is Marshall's `no_111_cycle_2_71`;
* the elements of a cycle exceed 2^71 (`cycle_gt_of_verified`);
* m = 112 is `no_112_cycle_of_floor`. This is his `mOK3D_sound` applied to `grid111_ok`, our `grid3_112_ok` and the kernel check `data112_ok`.

m = 113 is proved the same way.

## 7. Independent verification (task 6)

`python3 results/phase5.42/verify.py` takes about 57 s. It prints "all checks passed" and runs in the `tests` workflow.

* It does not import Lean output or our generator.
* The join is a hash join on field values, a different algorithm from the packed join.
* The exact triple test is a 2-adic solve for the largest k2.

| § | What | Kind |
|---|---|---|
| 1 | B3(N) by brute force over all odd a for N = 4…20 equals the join's answer; the join fails at B3 − 1 with a witness | finite computation |
| 2 | `key` (the window lemma) on 3,000 random violating instances, N = 40…400 | finite computation (test of an exact identity proved in Lean) |
| 3 | T(N, B) holds and T(N, B − 1) fails, with an explicit odd n < 2^N whose first three rises sum to B. Points: 79, 122, 203, 325, 498, 522, 731, 767, 845; with `--all` also 1185, 1244, 1371 (about 4 min more; run once, passed) | finite computation |
| 4 | the field/query/survivor counts of (845, 866) quoted in §4 | finite computation |

**All new bounds are sharp.** For each point, some n < 2^N has three rises summing to exactly B. A smaller B would be false.

## 8. Why not m ≤ 121 (the main goal)

Marshall's computed table for m ≤ 121 needs three-rise bounds up to N = 38,243 and two-rise bounds up to N ≈ 10⁶. Join3's cost grows like N⁴. Scaling from N = 845 (1,689 s CPU at cost 6.8·10¹⁰), a single point at N = 38,243 would cost about 6.8·10¹⁰ · (38,243/845)⁴ ≈ 2.8·10¹⁷ comparisons, about 220 CPU years at the measured ≈ 25 ns per scanned field, or 180–370 CPU years from the three Join3 kernel baselines (heuristic; corrected in Phase 5.46 after the Phase 5.45 review, [`phase5.45-report.md`](phase5.45-report.md) §5.2: this sentence first said "about 2·10⁵ CPU years", which was too large by about 10³ — 2.8·10¹⁷ × 24.8 ns ≈ 6.9·10⁹ CPU s ≈ 220 CPU years). The conclusion does not change: one such point is far beyond any budget of this project. The six m = 113 points cost 6.6 hours of module time in the build (§2), close to the 7.7 CPU hours estimated from the certificate cost. m = 114 would need bounds near N ≈ 2,000–3,000, still within reach of the method: tens to hundreds of CPU hours. Beyond about m = 116 a different idea is needed, not a constant factor (§10).

## 9. Files

* `lean/`: Lake project; dependency `collatz` = Marshall at `4c5dfaf`.
  - `MCycles/Join3.lean`: checker and soundness.
  - `MCycles/J<N>/`: certificates.
  - `MCycles/Grid3_11{2,3}{Def,}.lean`, `MCycles/M11{2,3}/`: generated chain.
  - `MCycles/MCycle11{2,3}.lean`.
  - `scripts/`: generators and `Audit.lean`.
  - `ci/stage.sh`.
  - `LICENSE`, `NOTICE`.
* `.github/workflows/lean-m-cycles.yml`: full build plus audit.
* `.github/workflows/lean-dev.yml`: development loop and benchmarks.
* `results/phase5.42/verify.py`.
* `docs/phase5.42-literature-audit.md`.

## 10. Proposal for 5.43

Recommended order. The first item is the most useful, the third the most open.

1. **Drop `RhinBound` for m = 112, 113 (engineering, low risk).** Marshall's headline m ≤ 111 uses his Lean proof of a Gelfond-type bound (`EffMeasure`, `mOK3D_sound_eff`) instead of `RhinBound`. Our theorems still assume `RhinBound`. The same walk data should go through his `_eff` route with one more `ceilOK` check per m. Then the result is "machine-checked modulo hX only", like his.
2. **m = 114 with Join3 (computation, medium risk).** Run Marshall's generator with the next grid points to find which three-rise bounds m = 114 needs. §8 estimates N ≈ 2,000–3,000, which costs tens to hundreds of CPU hours with Join3: possible in Actions with this workflow, but only with a smaller w or more stages. The walk has more shapes again, so the `maxRecDepth` and split fixes of §2 matter.
3. **A sub-N⁴ certificate (research, high risk).** Join3 compares every query with every field. A certificate that sorts the fields once and lets the kernel check a sorted merge would cost about N² log N instead of N⁴. But §5 shows that kernel list steps are about 100× more expensive than bit-parallel big-number operations. The open question is a sorting certificate in packed big-number form. Without it, m ≤ 121 stays out of reach (§8).
