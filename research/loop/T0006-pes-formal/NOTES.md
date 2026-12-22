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

## Proof library so far

* `lean/MCycles/PESF/Pack.lean`: slots (`fld`), sums of slots `pk` (`pk_add`, `pk_sub`, `fld_pk`, `pk_fld`),
  `fld` of and/or/xor/shifts/mod, `guards`, `onesK`, slot comparison `fld_geP`, `fld_maskOf`, `build_spec`,
  `grpCat_spec`, `catL_spec` (membership of concatenations).

## Measurements (local Xeon 2.1 GHz, CPU = user + sys of all generated modules)

| N, B | modules | entries | side candidates | pairs | max T | CPU s |
|---|---|---|---|---|---|---|
| 79, 88 | 4 | 5 196 | 76 | 539 | 63 | (all pass) |
| 79, 87 | 4 | 5 189 | 76 | 1 105 | 67 | rejected (1 pair fails, as predicted) |
| 845, 866 | 12 | 580 334 | 187 | 245 | 633 | 146.0 |

PES at 845 on the same machine: 81.4 CPU s; on the Actions runner 45.9 (factor ≈ 1.77). Join3 at 845:
972 CPU s on the runner. PESF ≈ 146/1.77 ≈ 82 runner-s, i.e. ≈ 11.8× faster than Join3 (estimate; to be
measured on the runner).

Reproduce: `python3 pesf.py MIRROR 845 866 24 10 5 6 16384 OUT && (cd lean && ../research/loop/T0006-pes-formal/build.sh OUT N845B866 4)`
(MIRROR = directory of Marshall's Python mirror `threerise_mirror.py`).
