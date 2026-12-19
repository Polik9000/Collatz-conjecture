import MCycles.R2.Main117
import MCycles.R2.Data122
import MCycles.R2.Ceil200

/-!
# Round 2 · K · `m ≤ 119` and `m ≤ 122` reduced to new rise bounds, with a formal tail

The implication E2 of the peer review E ("under X, at least 123 minima") with the infinite tail
**proved in Lean**: E and X used Simons–de Weger's Lemma 12 (Rhin's measure) for `K ≥ 10¹⁰⁰`; here
`K ≥ 10²⁷` is excluded by `ceilOK2` (Marshall's Farey segments to past `10¹⁰⁰`, the 215-digit enclosure
of `δ`, and `Gelfond.effMeasure100_200`). Only `hX` and the rise bounds of the rows remain as
hypotheses; the new rows are computations of B/E/X, **not proved** here.

* `no_119_cycle_of_rises`: `G` and the loose `H119 = B₃(3499) ≤ 3539, B₃(5582) ≤ 5622` ⇒ `≥ 120` minima;
* `no_122_cycle_of_rises`: the 22 rows of E2 ⇒ `≥ 123` minima. Of these rows, 14 are already
  kernel-checked lemmas of the repository (in `grid111`, `grid3_114`); 8 are new
  (`E122_3new`, `E122_4`).
-/

namespace MCycles.R2

open Collatz

set_option maxRecDepth 100000

theorem cuts122_cover : coverOK 1 (10 ^ 27) cuts122 = true := by decide +kernel

theorem cuts122_ok : cuts122.all (cutOK 122 grid122) = true := by decide +kernel

theorem cuts119_ok : cuts122.all (cutOK 119 (grid117 ++ H119.map (fun e => (3, e.1, e.2)))) = true := by
  decide +kernel

/-- The tail: `K < 10²⁷` for every `1 ≤ m ≤ 122`, from `effMeasure100_200`. -/
theorem ceil122 : ∀ m, 1 ≤ m → m ≤ 122 → ceilOK2 1024 m (10 ^ 27) = true := by decide +kernel

/-- Negative controls: the same data do not reach `123` (resp. `120`). -/
theorem neg_123 : cuts122.all (cutOK 123 grid122) = false := by decide +kernel
theorem neg_120 :
    cuts122.all (cutOK 120 (grid117 ++ H119.map (fun e => (3, e.1, e.2)))) = false := by
  decide +kernel

theorem no_cycle_tail27 {M : ℕ} {grid : List (ℕ × ℕ × ℕ)} (hM : M ≤ 122)
    (hX : ∀ n, 0 < n → n ≤ 2 ^ 71 → Reaches T n 1)
    (hgrid : ∀ row ∈ grid, RiseBound row.1 row.2.1 row.2.2)
    (hcuts : cuts122.all (cutOK M grid) = true) :
    ∀ x p, 0 < x → 0 < p → T^[p] x = x → x ≠ 1 → x ≠ 2 → M + 1 ≤ numLocalMin x p := by
  intro x p hx hp hcyc hx1 hx2
  by_contra hm
  push Not at hm
  have hKf : oddCount T x p < 10 ^ 27 :=
    K_lt_of_ceilOK2 1024 Gelfond.effMeasure100_200 hx hp hcyc rfl
      (ceil122 _ (numLocalMin_pos hx hp hcyc) (by omega))
  exact no_cycle_of_cuts_core hgrid cuts122_cover hcuts hx hp hcyc (by omega)
    (cycle_gt_of_hX hX hx hp hcyc hx1 hx2) hKf

/-- **`m ≤ 119`** from `G` and the two loose three-rise bounds `H119` (conditional on `H119`). -/
theorem no_119_cycle_of_rises (hX : ∀ n, 0 < n → n ≤ 2 ^ 71 → Reaches T n 1)
    (h2 : ∀ e ∈ G2_117, TwoRiseBound e.1 e.2) (h3 : ∀ e ∈ G3_117, ThreeRiseBound e.1 e.2)
    (hH : ∀ e ∈ H119, ThreeRiseBound e.1 e.2) :
    ∀ x p, 0 < x → 0 < p → T^[p] x = x → x ≠ 1 → x ≠ 2 → 120 ≤ numLocalMin x p := by
  refine no_cycle_tail27 (M := 119) (by norm_num) hX ?_ cuts119_ok
  intro row hrow
  rcases List.mem_append.mp hrow with h | h
  · exact grid117_rises h2 h3 row h
  · obtain ⟨e, he, rfl⟩ := List.mem_map.mp h
    exact riseBound_three (hH e he)

/-- **`m ≤ 122`** from the 22 rows of E2 (conditional on the 8 new rows). -/
theorem no_122_cycle_of_rises (hX : ∀ n, 0 < n → n ≤ 2 ^ 71 → Reaches T n 1)
    (h2 : ∀ e ∈ E122_2, TwoRiseBound e.1 e.2)
    (h3 : ∀ e ∈ E122_3old ++ E122_3new, ThreeRiseBound e.1 e.2)
    (h4 : ∀ e ∈ E122_4, RiseBound 4 e.1 e.2) :
    ∀ x p, 0 < x → 0 < p → T^[p] x = x → x ≠ 1 → x ≠ 2 → 123 ≤ numLocalMin x p := by
  refine no_cycle_tail27 (M := 122) (by norm_num) hX ?_ cuts122_ok
  intro row hrow
  rcases List.mem_append.mp hrow with h | h
  · rcases List.mem_append.mp h with h | h
    · obtain ⟨e, he, rfl⟩ := List.mem_map.mp h
      exact riseBound_two (h2 e he)
    · obtain ⟨e, he, rfl⟩ := List.mem_map.mp h
      exact riseBound_three (h3 e he)
  · obtain ⟨e, he, rfl⟩ := List.mem_map.mp h
    exact h4 e he

/-- The 14 old rows of E2 are rows of `G` (so their bounds are the kernel-checked grid lemmas). -/
theorem E122_old_sub_G : (∀ e ∈ E122_2, e ∈ G2_117) ∧ (∀ e ∈ E122_3old, e ∈ G3_117) := by
  constructor <;> decide +kernel

end MCycles.R2
