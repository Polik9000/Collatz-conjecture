import Cycles.TerrasDist

/-!
# T0045: the coefficient stopping time equals the stopping time for almost every `n`

The library states the open `CoefficientStoppingTimeConjecture` (`κ(n) = σ(n)` for all `n ≥ 2`,
Terras). Here the almost-everywhere form (Terras 1976): the set of `n` whose stopping time `k`
exists and is also the coefficient stopping time (`IsFirst T (· < n) n k ∧ IsFirstCoeff n k`) has
natural density `1`.

* `sigma_eq_kappa`: for `n > 4^k` and `κ(n) = j ≤ k`, also `σ(n) = j`;
* `kappa_eq_sigma_ae`: the density statement, from `F_tendsto_one` (T0044).
-/

namespace Cycles.KappaSigma

open Collatz Finset Filter Topology Cycles.TerrasDensity Cycles.Korec Cycles.TerrasDist

theorem coeff_unique {n j j' : ℕ} (h : IsFirstCoeff n j) (h' : IsFirstCoeff n j') : j = j' := by
  rcases lt_trichotomy j j' with hlt | heq | hgt
  · exact absurd h.1 (h'.2 j hlt)
  · exact heq
  · exact absurd h'.1 (h.2 j' hgt)

/-- For `n > 4^k` whose coefficient stopping time is `j ≤ k`, the stopping time is `j` too. -/
theorem sigma_eq_kappa {n k j : ℕ} (hn : 4 ^ k < n) (hj : j ≤ k) (hc : IsFirstCoeff n j) :
    IsFirst T (· < n) n j := by
  classical
  have hd : T^[j] n < n :=
    descent (lt_of_le_of_lt (Nat.pow_le_pow_right (by norm_num) hj) hn) hc.1
  have hex : ∃ i, T^[i] n < n := ⟨j, hd⟩
  have hσ : IsFirst T (· < n) n (Nat.find hex) :=
    ⟨Nat.find_spec hex, fun i hi => Nat.find_min hex hi⟩
  obtain ⟨j', hj'σ, hc'⟩ := coeff_le_stoppingTime hσ
  have h1 := coeff_unique hc hc'
  have h2 : Nat.find hex ≤ j := Nat.find_min' hex hd
  have h3 : Nat.find hex = j := by omega
  rw [← h3]; exact hσ

/-- **Terras**: for almost every `n` (natural density), the stopping time exists and equals the
coefficient stopping time. -/
theorem kappa_eq_sigma_ae :
    HasNatDensityOne {n | ∃ k, IsFirst T (· < n) n k ∧ IsFirstCoeff n k} := by
  classical
  unfold HasNatDensityOne
  rw [Metric.tendsto_atTop]
  intro ε hε
  obtain ⟨k0, hk0⟩ := (Metric.tendsto_atTop.mp F_tendsto_one) (ε / 3) (by positivity)
  set k := k0 with hkdef
  have hFk := hk0 k le_rfl
  have hF : ((F k : ℚ) : ℝ) = (FCount k : ℝ) / 2 ^ k := by
    unfold F; push_cast; ring
  rw [hF, Real.dist_eq, abs_lt] at hFk
  set P : ℕ → Prop := fun r => ∃ j ≤ k, 3 ^ oddCount T r j < 2 ^ j with hP
  have hFc : FCount k = ((range (2 ^ k)).filter P).card := FCount_eq k
  have hsplit := card_filter_add_card_filter_not (s := range (2 ^ k)) P
  rw [card_range] at hsplit
  set G := ((range (2 ^ k)).filter (fun r => ¬ P r)).card with hG
  have h2k : (0 : ℝ) < 2 ^ k := by positivity
  have hGfrac : (G : ℝ) / 2 ^ k < ε / 3 := by
    have e : (G : ℝ) = 2 ^ k - FCount k := by
      have : G + FCount k = 2 ^ k := by omega
      have : (G : ℝ) + FCount k = 2 ^ k := by exact_mod_cast this
      linarith
    rw [e, sub_div, div_self h2k.ne']
    linarith
  set W : ℝ := 4 ^ k + 1 + G with hW
  obtain ⟨N, hN⟩ := exists_nat_gt (3 * W / ε)
  refine ⟨N + 1, fun x hx => ?_⟩
  have hxR : (0 : ℝ) < x := by exact_mod_cast (show 0 < x by omega)
  have hxN : (N : ℝ) + 1 ≤ x := by exact_mod_cast hx
  set A : Set ℕ := {n | ∃ k, IsFirst T (· < n) n k ∧ IsFirstCoeff n k} with hA
  set g := ((range x).filter (· ∈ A)).card with hg
  set c := ((range x).filter (fun n => n ∉ A)).card with hc
  have hsum : g + c = x := by
    have := card_filter_add_card_filter_not (s := range x) (fun n => n ∈ A)
    rw [card_range] at this
    exact this
  have hsub : (range x).filter (fun n => n ∉ A) ⊆
      range (4 ^ k + 1) ∪ (range x).filter (fun n => ¬ P (n % 2 ^ k)) := by
    intro n hn
    obtain ⟨hnx, hnA⟩ := mem_filter.mp hn
    rw [mem_union]
    by_cases h4 : 4 ^ k < n
    · right
      rw [mem_filter]
      refine ⟨hnx, fun hPn => hnA ?_⟩
      obtain ⟨j, hj, hjc⟩ := hPn
      rw [← oddCount_mod n k j hj] at hjc
      have hex : ∃ i, 3 ^ oddCount T n i < 2 ^ i := ⟨j, hjc⟩
      have hκ : IsFirstCoeff n (Nat.find hex) :=
        ⟨Nat.find_spec hex, fun i hi => Nat.find_min hex hi⟩
      have hκk : Nat.find hex ≤ k := le_trans (Nat.find_min' hex hjc) hj
      exact ⟨Nat.find hex, sigma_eq_kappa h4 hκk hκ, hκ⟩
    · exact Or.inl (mem_range.mpr (by omega))
  have hcb : c ≤ 4 ^ k + 1 + (x / 2 ^ k + 1) * G := by
    have h1 := (card_le_card hsub).trans (card_union_le _ _)
    rw [card_range] at h1
    have h2 : ((range x).filter (fun n => ¬ P (n % 2 ^ k))).card ≤ (x / 2 ^ k + 1) * G := by
      rw [hG]; convert count_mod_le k x (fun r => ¬ P r)
    omega
  have hq1 : ((x / 2 ^ k : ℕ) : ℝ) ≤ (x : ℝ) / 2 ^ k := by
    have := Nat.cast_div_le (m := x) (n := 2 ^ k) (α := ℝ); simpa using this
  have hG0 : (0 : ℝ) ≤ G := by positivity
  have hcR : (c : ℝ) ≤ W + x * (G / 2 ^ k) := by
    have h1 : (c : ℝ) ≤ 4 ^ k + 1 + ((x / 2 ^ k : ℕ) + 1) * G := by exact_mod_cast hcb
    have h2 := mul_le_mul_of_nonneg_right hq1 hG0
    have e : (x : ℝ) * (G / 2 ^ k) = (x : ℝ) / 2 ^ k * G := by ring
    rw [hW, e]
    nlinarith
  have hgx : (g : ℝ) / x - 1 = -((c : ℝ) / x) := by
    have : (g : ℝ) + c = x := by exact_mod_cast hsum
    field_simp
    linarith
  rw [Real.dist_eq, hgx, abs_neg, abs_of_nonneg (by positivity)]
  have hWx : W / x < ε / 3 := by
    rw [div_lt_iff₀ hxR]
    have := (div_lt_iff₀ hε).mp hN
    nlinarith
  calc (c : ℝ) / x ≤ (W + x * (G / 2 ^ k)) / x := div_le_div_of_nonneg_right hcR hxR.le
    _ = W / x + G / 2 ^ k := by field_simp
    _ < ε / 3 + ε / 3 := by linarith
    _ < ε := by linarith

end Cycles.KappaSigma
