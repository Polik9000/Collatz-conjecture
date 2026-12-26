# T0006 · PESF: PES in a form whose soundness is proved in Lean

Goal (task T0006): a Lean proof of `(all generated kernel theorems) → ThreeRiseBound N B` with Marshall's
definitions, no `sorry`/`native_decide`/new axioms; checker at least 10× faster than Join3 at N = 845.

## Design (lean/MCycles/PESF/Check.lean)

Same two passes as PES (T0002). What changed so that every step is provable:

* **Entries are exact per-entry formulas** (`hqE`, `yfE`): the windows `hq`/`yf` of Join3, widened by `e`
  low bits. The narrow top `w` bits are Join3's values, so loose queries (`ℓ₀ ≤ e`) use Join3's `key`
  as is; strict queries (`ℓ₀ ≥ e + 1`) need the widened form (to prove: same proof with `w + e`).
* **Slot** (low → high): `ℓ` | `k` | field bit | strict bit | value `V` (`w + e + 1` bits) | guard.
  Kinds: loose query 00, field 01, strict query 10, pad 11. Loose queries store the lower end
  `((hq − 1) mod 2^w)·2^e` of their field interval, so that sorting puts them before their fields.
* **Pairs** are refuted by Marshall's `tOK` (proved sound), beyond the cap `A + t − ℓ₀` by the bit argument
  of Join3's `qCore`.
* **Side branch `k₁ ≥ A`**: a violation needs bits `[A, A + ℓ₀)` of `x = c₀(1 − 2^ℓ₀)` to be zero; for a strict
  query these contain the low `e + 1` bits of its value. Pass 1 computes (packed) the strict slots with
  zero low `e + 1` value bits and requires them to be among the listed candidates `sc`; each candidate,
  and each loose query, runs the scalar side test (`sideBody`: cap + Marshall's `k1Loop`).
* **Sorting network** is only trusted to permute slots (any mask); sortedness is checked (`sortedP`).
* **Lemma S** (`fmOK`) bounds the fields of each block.

## Proof library (complete: no sorry, no native_decide, no new axioms)

* `Pack.lean`: slots (`fld`), sums of slots `pk` (`pk_add`, `pk_sub`, `fld_pk`, `pk_fld`), `fld` of
  and/or/xor/shifts/mod, `guards`, `onesK`, slot comparison `fld_geP`, `fld_maskOf`, `build_spec`,
  `grpCat_spec`, `catL_spec` (membership of concatenations).
* `Sort.lean`: every step of the bitonic network only permutes slots (`sortP_spec`); `sortedP` ⇒ sorted.
* `Arith.lean`: widened `key` (`keyStrict`, `keyLoose`, `loose_rel`), Lemma S (`keepS_viol`, `keepS_mono`,
  `le_fm`), side branch (`side_sound`, `strict_noside`), `trip_sound`.
* `Slot.lean`: slot layout `mkS` (value, tag, k, ℓ) and its decoding; packed masks.
* `P2.lean`: `pass2_sound` — every close field/query pair of a bucket array passes `pairOK`.
* `P1.lean`: `pass1_sound` — blocks, chunk array, sorted pieces inside their bucket ranges, side candidates
  ⇒ `BlkOK` for every first rise of the chunk.
* `Glue.lean`: `pair_glue` (the two slots of a violation meet in the pass-2 array of the earlier one's
  bucket, also across the wrap from the last bucket to bucket 0), `pesf_sound`, and
  **`pesf_final`**: pass 1 for all chunks + pass 2 for all buckets + `rangeOK3` at k₀ = N ⇒
  `Collatz.ThreeRiseBound N B` (Marshall's definition, via `threeRiseBound_of_allTriples`).

The generator also writes the assembly module `All.lean` (chains the chunk and bucket theorems, ends with
`#print axioms`).

## End-to-end checks (kernel, local)

* `ThreeRiseBound 79 88`, `203 216`, `845 866`: accepted, axioms `[propext, Classical.choice, Quot.sound]`.
  (79, 87) and (203, 215) rejected (one pass-2 module each), (845, 865) see T0002.
* `sweep_small.sh` for N = 2…20, B ∈ {B3(N), B3(N) − 1} (B3 by brute force, `b3.py`, equal to Marshall's
  `brute`), two parameter sets each ((w, e, b) = (B+3−N, 3, 1 or 2) and (3, 1, 1)), chunks of 64 slots:
  76 runs, all as expected (`sweep_small.txt`): every B = B3(N) accepted with the standard axioms, every
  B3(N) − 1 rejected (in pass 1, pass 2 or the k₀ = N check).

## Measurements (local Xeon 2.1 GHz, CPU = user + sys of all generated modules)

| N, B | modules | entries | side candidates | pairs | max T | CPU s |
|---|---|---|---|---|---|---|
| 79, 88 | 4 | 5 196 | 76 | 539 | 63 | (all pass) |
| 79, 87 | 4 | 5 189 | 76 | 1 105 | 67 | rejected (1 pair fails, as predicted) |
| 845, 866 | 12 | 580 334 | 187 | 245 | 633 | 146.0 (13 modules with All: 146.3) |
| 203, 216 | 7+All | 33 908 | 7 | 877 | 154 | 27.7 |

PES at 845 on the same machine: 81.4 CPU s; on the Actions runner 45.9 (factor ≈ 1.77). Join3 at 845:
972 CPU s on the runner. PESF ≈ 146/1.77 ≈ 82 runner-s, i.e. ≈ 11.8× faster than Join3 (estimate; to be
measured on the runner).

Reproduce (from `lean/`, after `lake build MCycles.PESF.Glue`):
`python3 ../research/loop/T0006-pes-formal/pesf.py .lake/packages/collatz/research/scripts/mcycle105 845 866 24 10 5 6 16384 OUT && ../research/loop/T0006-pes-formal/build.sh OUT N845B866 4`
(the first argument is the directory of Marshall's Python mirror `threerise_mirror.py`; arguments
`N B w e g b CHUNK OUT`). Small-N sweep: `awk '{print $1, $2; print $1, $2-1}' ../research/loop/T0006-pes-formal/b3.txt | xargs -P 3 -L 1 bash ../research/loop/T0006-pes-formal/sweep_small.sh`.
In Actions: workflow `.github/workflows/t0006-pesf.yml` (845/866 and 3499/3519).
