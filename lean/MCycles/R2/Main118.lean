import MCycles.R2.Main117
import MCycles.R2.Ceil

/-!
# Round 2 · K · `m ≤ 118` reduced to new rise bounds (step 3 of the task)

Two conditional theorems, kernel-checked, that differ only in the new, **unproved** rows:

* `no_118_cycle_of_rises_J`: `hX`, the 21 rows of `G`, and the three four-rise bounds
  `J = (74, 89), (76, 91), (123, 144)` stated as `RiseBound 4 N B` ("the first four rises from every
  odd `n < 2^N` have total length at most `B`");
* `no_118_cycle_of_rises_H`: `hX`, `G` and the three-rise bound `ThreeRiseBound 3499 3539` (`H₁`).

The cuts are those of `m ≤ 117` unchanged. The tail `K ≥ 10²⁶` uses Marshall's ceiling with the cap of
the exponent raised from 1024 to 2048 (`Ceil.lean`); with cap 1024 it fails for `m = 118`
(`neg_ceil118_cap1024`). The numbers `J` and `H₁` were computed in E/X, not proved; neither theorem
below is a proof of `m ≤ 118`.
-/

namespace MCycles.R2

open Collatz

set_option maxRecDepth 100000

/-- The three four-rise rows `J` of E. -/
def J118 : List (ℕ × ℕ) := [(74, 89), (76, 91), (123, 144)]

def grid118J : List (ℕ × ℕ × ℕ) := grid117 ++ J118.map (fun e => (4, e.1, e.2))

def grid118H : List (ℕ × ℕ × ℕ) := grid117 ++ [(3, 3499, 3539)]

theorem cuts118J_ok : cuts117.all (cutOK 118 grid118J) = true := by decide +kernel

theorem cuts118H_ok : cuts117.all (cutOK 118 grid118H) = true := by decide +kernel

/-- Marshall's ceiling with cap 2048 for every `1 ≤ m ≤ 118`. -/
theorem ceil118 : ∀ m, 1 ≤ m → m ≤ 118 → ceilOKc 2048 m (10 ^ 26) = true := by decide +kernel

/-- With Marshall's cap 1024 the ceiling fails for `m = 118` (so the cap is the only obstacle). -/
theorem neg_ceil118_cap1024 : ceilOK 118 (10 ^ 30) = false ∧ ceilOK 118 (10 ^ 26) = false := by
  constructor <;> decide +kernel

/-- The rows of `G` alone do not give `m ≤ 118` with these cuts. -/
theorem neg_118_G_only : cuts117.all (cutOK 118 grid117) = false := by decide +kernel

theorem no_118_core {grid : List (ℕ × ℕ × ℕ)} (hX : ∀ n, 0 < n → n ≤ 2 ^ 71 → Reaches T n 1)
    (hgrid : ∀ row ∈ grid, RiseBound row.1 row.2.1 row.2.2)
    (hcuts : cuts117.all (cutOK 118 grid) = true) :
    ∀ x p, 0 < x → 0 < p → T^[p] x = x → x ≠ 1 → x ≠ 2 → 119 ≤ numLocalMin x p := by
  intro x p hx hp hcyc hx1 hx2
  by_contra hm
  push Not at hm
  have hE := effMeasure_of_100 Gelfond.effMeasure100
  have hKf : oddCount T x p < 10 ^ 26 :=
    K_lt_of_ceilOKc 2048 hE hx hp hcyc rfl
      (ceil118 _ (numLocalMin_pos hx hp hcyc) (by omega))
  exact no_cycle_of_cuts_core hgrid cuts117_cover hcuts hx hp hcyc (by omega)
    (cycle_gt_of_hX hX hx hp hcyc hx1 hx2) hKf

/-- **`m ≤ 118` from G and the three four-rise bounds `J`** (conditional on `J`). -/
theorem no_118_cycle_of_rises_J (hX : ∀ n, 0 < n → n ≤ 2 ^ 71 → Reaches T n 1)
    (h2 : ∀ e ∈ G2_117, TwoRiseBound e.1 e.2) (h3 : ∀ e ∈ G3_117, ThreeRiseBound e.1 e.2)
    (h4 : ∀ e ∈ J118, RiseBound 4 e.1 e.2) :
    ∀ x p, 0 < x → 0 < p → T^[p] x = x → x ≠ 1 → x ≠ 2 → 119 ≤ numLocalMin x p := by
  refine no_118_core hX ?_ cuts118J_ok
  intro row hrow
  rcases List.mem_append.mp hrow with h | h
  · exact grid117_rises h2 h3 row h
  · obtain ⟨e, he, rfl⟩ := List.mem_map.mp h
    exact h4 e he

/-- **`m ≤ 118` from G and the three-rise bound `H₁ = B₃(3499) ≤ 3539`** (conditional on `H₁`). -/
theorem no_118_cycle_of_rises_H (hX : ∀ n, 0 < n → n ≤ 2 ^ 71 → Reaches T n 1)
    (h2 : ∀ e ∈ G2_117, TwoRiseBound e.1 e.2) (h3 : ∀ e ∈ G3_117, ThreeRiseBound e.1 e.2)
    (hH : ThreeRiseBound 3499 3539) :
    ∀ x p, 0 < x → 0 < p → T^[p] x = x → x ≠ 1 → x ≠ 2 → 119 ≤ numLocalMin x p := by
  refine no_118_core hX ?_ cuts118H_ok
  intro row hrow
  rcases List.mem_append.mp hrow with h | h
  · exact grid117_rises h2 h3 row h
  · rw [List.mem_singleton] at h
    subst h
    exact riseBound_three hH

end MCycles.R2
