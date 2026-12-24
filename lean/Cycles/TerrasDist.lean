import Cycles.Korec

/-!
# T0044: Terras's distribution theorem

Terras (1976), Theorem 1.1 in its usual form: for each `k` the set `{n | σ(n) ≤ k}` has a natural
density, namely the library's `Collatz.F k = FCount k / 2^k`, and `F k → 1`.

* `desc_iff`: for `n > 4^k`, `(∃ j ≤ k, T^j(n) < n)` iff the residue `n % 2^k` is counted by
  `FCount k` (the library's coefficient criterion `3^{a_j} < 2^j`);
* `count_mod_ge`: `⌊x / 2^k⌋ · #{r < 2^k | P r} ≤ #{n < x | P (n % 2^k)}`;
* `terras_distribution`: the density of `{n | ∃ j ≤ k, T^j(n) < n}` is `F k`;
* `F_tendsto_one`: `F k → 1`;
* `drop_within_7`: exactly `115/128` of all `n` drop below themselves within 7 steps (from the
  library's kernel-checked value `F 7 = 115/128`).
-/

namespace Cycles.TerrasDist

open Collatz Finset Filter Topology Cycles.TerrasDensity Cycles.Korec

/-- For `n > 4^k`: a drop within `k` steps iff the coefficient criterion holds for `n % 2^k`. -/
theorem desc_iff {n k : ℕ} (hn : 4 ^ k < n) :
    (∃ j ≤ k, T^[j] n < n) ↔ ∃ j ≤ k, 3 ^ oddCount T (n % 2 ^ k) j < 2 ^ j := by
  constructor
  · rintro ⟨j, hj, hd⟩
    refine ⟨j, hj, ?_⟩
    rw [← oddCount_mod n k j hj]
    have h1 := three_pow_mul_le n j
    have h2 : 2 ^ j * T^[j] n < 2 ^ j * n := Nat.mul_lt_mul_of_pos_left hd (by positivity)
    have hn0 : 0 < n := by omega
    exact Nat.lt_of_mul_lt_mul_right (a := n) (by linarith)
  · rintro ⟨j, hj, h⟩
    rw [← oddCount_mod n k j hj] at h
    refine ⟨j, hj, descent ?_ h⟩
    exact lt_of_le_of_lt (Nat.pow_le_pow_right (by norm_num) hj) hn

open Classical in
/-- `⌊x / 2^k⌋ · #{r < 2^k | P r} ≤ #{n < x | P (n % 2^k)}`. -/
theorem count_mod_ge (k x : ℕ) (P : ℕ → Prop) :
    (x / 2 ^ k) * ((range (2 ^ k)).filter P).card ≤
      ((range x).filter (fun n => P (n % 2 ^ k))).card := by
  have hinj : Set.InjOn (fun p : ℕ × ℕ => 2 ^ k * p.1 + p.2)
      ↑((range (x / 2 ^ k)) ×ˢ ((range (2 ^ k)).filter P)) := by
    rintro ⟨q, r⟩ hp ⟨q', r'⟩ hp' he
    simp only [Finset.mem_coe, mem_product, mem_filter, mem_range] at hp hp'
    simp only at he
    have hr : r < 2 ^ k := hp.2.1
    have hr' : r' < 2 ^ k := hp'.2.1
    have h1 : (2 ^ k * q + r) / 2 ^ k = q := by
      rw [Nat.add_comm, Nat.add_mul_div_left _ _ (by positivity), Nat.div_eq_of_lt hr, zero_add]
    have h2 : (2 ^ k * q' + r') / 2 ^ k = q' := by
      rw [Nat.add_comm, Nat.add_mul_div_left _ _ (by positivity), Nat.div_eq_of_lt hr', zero_add]
    have hq : q = q' := by rw [← h1, ← h2, he]
    subst hq
    have : r = r' := by omega
    rw [this]
  have hsub : ((range (x / 2 ^ k)) ×ˢ ((range (2 ^ k)).filter P)).image
      (fun p : ℕ × ℕ => 2 ^ k * p.1 + p.2) ⊆ (range x).filter (fun n => P (n % 2 ^ k)) := by
    intro n hn
    obtain ⟨⟨q, r⟩, hp, rfl⟩ := mem_image.mp hn
    rw [mem_product, mem_range, mem_filter, mem_range] at hp
    obtain ⟨hq, hr, hP⟩ := hp
    rw [mem_filter, mem_range]
    have hmod : (2 ^ k * q + r) % 2 ^ k = r := by
      rw [Nat.mul_add_mod]; exact Nat.mod_eq_of_lt hr
    refine ⟨?_, by simp only; rw [hmod]; exact hP⟩
    have h1 : 2 ^ k * (q + 1) ≤ 2 ^ k * (x / 2 ^ k) := Nat.mul_le_mul_left _ hq
    have h2 : 2 ^ k * (x / 2 ^ k) ≤ x := Nat.mul_div_le x (2 ^ k)
    simp only
    nlinarith
  calc (x / 2 ^ k) * ((range (2 ^ k)).filter P).card
      = ((range (x / 2 ^ k)) ×ˢ ((range (2 ^ k)).filter P)).card := by
        rw [card_product, card_range]
    _ = (((range (x / 2 ^ k)) ×ˢ ((range (2 ^ k)).filter P)).image
        (fun p : ℕ × ℕ => 2 ^ k * p.1 + p.2)).card := (card_image_of_injOn hinj).symm
    _ ≤ _ := card_le_card hsub

open Classical in
/-- `FCount k` as a filter with the classical decision procedure. -/
theorem FCount_eq (k : ℕ) :
    FCount k = ((range (2 ^ k)).filter (fun r => ∃ j ≤ k, 3 ^ oddCount T r j < 2 ^ j)).card := by
  unfold FCount
  congr 1

/-- **Terras's distribution theorem**: the set `{n | ∃ j ≤ k, T^j(n) < n}` has natural density
`F k` (the library's `FCount k / 2^k`). -/
theorem terras_distribution (k : ℕ) :
    Tendsto (fun x : ℕ =>
        (((range x).filter (fun n => ∃ j ≤ k, T^[j] n < n)).card : ℝ) / x)
      atTop (𝓝 ((F k : ℚ) : ℝ)) := by
  classical
  have hF : ((F k : ℚ) : ℝ) = (FCount k : ℝ) / 2 ^ k := by
    unfold F; push_cast; ring
  rw [hF, Metric.tendsto_atTop]
  intro ε hε
  set P : ℕ → Prop := fun r => ∃ j ≤ k, 3 ^ oddCount T r j < 2 ^ j with hP
  set Fc := FCount k with hFc
  have hFc' : Fc = ((range (2 ^ k)).filter P).card := FCount_eq k
  set W : ℝ := 2 * Fc + 4 ^ k + 1 with hW
  obtain ⟨N, hN⟩ := exists_nat_gt (W / ε)
  refine ⟨N + 1, fun x hx => ?_⟩
  have hxR : (0 : ℝ) < x := by exact_mod_cast (show 0 < x by omega)
  have hxN : (N : ℝ) + 1 ≤ x := by exact_mod_cast hx
  set D := ((range x).filter (fun n => ∃ j ≤ k, T^[j] n < n)).card with hD
  set E := ((range x).filter (fun n => P (n % 2 ^ k))).card with hE
  -- `D` and `E` agree up to the numbers `≤ 4^k`
  have hDE : D ≤ E + (4 ^ k + 1) := by
    have hsub : (range x).filter (fun n => ∃ j ≤ k, T^[j] n < n) ⊆
        (range x).filter (fun n => P (n % 2 ^ k)) ∪ range (4 ^ k + 1) := by
      intro n hn
      obtain ⟨hnx, hd⟩ := mem_filter.mp hn
      rw [mem_union]
      by_cases h4 : 4 ^ k < n
      · exact Or.inl (mem_filter.mpr ⟨hnx, (desc_iff h4).mp hd⟩)
      · exact Or.inr (mem_range.mpr (by omega))
    have := (card_le_card hsub).trans (card_union_le _ _)
    rwa [card_range] at this
  have hED : E ≤ D + (4 ^ k + 1) := by
    have hsub : (range x).filter (fun n => P (n % 2 ^ k)) ⊆
        (range x).filter (fun n => ∃ j ≤ k, T^[j] n < n) ∪ range (4 ^ k + 1) := by
      intro n hn
      obtain ⟨hnx, hd⟩ := mem_filter.mp hn
      rw [mem_union]
      by_cases h4 : 4 ^ k < n
      · exact Or.inl (mem_filter.mpr ⟨hnx, (desc_iff h4).mpr hd⟩)
      · exact Or.inr (mem_range.mpr (by omega))
    have := (card_le_card hsub).trans (card_union_le _ _)
    rwa [card_range] at this
  have hEhi : E ≤ (x / 2 ^ k + 1) * Fc := by rw [hFc', hE]; convert count_mod_le k x P
  have hElo : (x / 2 ^ k) * Fc ≤ E := by rw [hFc', hE]; convert count_mod_ge k x P
  -- real bounds
  have hq1 : ((x / 2 ^ k : ℕ) : ℝ) ≤ (x : ℝ) / 2 ^ k := by
    have := Nat.cast_div_le (m := x) (n := 2 ^ k) (α := ℝ); simpa using this
  have hq2 : (x : ℝ) / 2 ^ k - 1 ≤ ((x / 2 ^ k : ℕ) : ℝ) := by
    have h := Nat.lt_div_mul_add (a := x) (b := 2 ^ k) (by positivity)
    have h' : (x : ℝ) < ((x / 2 ^ k : ℕ) : ℝ) * 2 ^ k + 2 ^ k := by exact_mod_cast h
    rw [div_sub_one (by positivity), div_le_iff₀ (by positivity)]
    linarith
  have hF0 : (0 : ℝ) ≤ Fc := by positivity
  have hDR1 : (D : ℝ) ≤ ((x / 2 ^ k : ℕ) + 1) * Fc + (4 ^ k + 1) := by
    have : D ≤ (x / 2 ^ k + 1) * Fc + (4 ^ k + 1) := by omega
    exact_mod_cast this
  have hDR2 : ((x / 2 ^ k : ℕ) : ℝ) * Fc ≤ D + (4 ^ k + 1) := by
    have : (x / 2 ^ k) * Fc ≤ D + (4 ^ k + 1) := by omega
    exact_mod_cast this
  have e1 : (x : ℝ) * Fc / 2 ^ k = (x : ℝ) / 2 ^ k * Fc := by ring
  have hD1 : (D : ℝ) ≤ x * Fc / 2 ^ k + W := by
    have := mul_le_mul_of_nonneg_right hq1 hF0
    rw [e1, hW]
    nlinarith
  have hD2 : (x : ℝ) * Fc / 2 ^ k ≤ D + W := by
    have := mul_le_mul_of_nonneg_right hq2 hF0
    rw [e1, hW]
    nlinarith
  have e2 : (D : ℝ) / x - Fc / 2 ^ k = (D - x * Fc / 2 ^ k) / x := by field_simp
  have e3 : Fc / 2 ^ k - (D : ℝ) / x = (x * Fc / 2 ^ k - D) / x := by field_simp
  have hup : (D : ℝ) / x - Fc / 2 ^ k ≤ W / x := by
    rw [e2]; exact div_le_div_of_nonneg_right (by linarith) hxR.le
  have hlo : Fc / 2 ^ k - (D : ℝ) / x ≤ W / x := by
    rw [e3]; exact div_le_div_of_nonneg_right (by linarith) hxR.le
  have hWx : W / x < ε := by
    rw [div_lt_iff₀ hxR]
    have := (div_lt_iff₀ hε).mp hN
    nlinarith
  rw [Real.dist_eq, abs_lt]
  constructor <;> linarith

/-- `F k → 1`. -/
theorem F_tendsto_one : Tendsto (fun k => ((F k : ℚ) : ℝ)) atTop (𝓝 1) := by
  classical
  rw [Metric.tendsto_atTop]
  intro ε hε
  obtain ⟨k0, hk0⟩ := exists_pow_lt_of_lt_one (by positivity : (0 : ℝ) < ε ^ 5)
    (by norm_num : (243 / 256 : ℝ) < 1)
  refine ⟨k0, fun k hk => ?_⟩
  have hF : ((F k : ℚ) : ℝ) = (FCount k : ℝ) / 2 ^ k := by
    unfold F; push_cast; ring
  rw [hF]
  set P : ℕ → Prop := fun r => ∃ j ≤ k, 3 ^ oddCount T r j < 2 ^ j with hP
  have hsplit := card_filter_add_card_filter_not (s := range (2 ^ k)) P
  rw [card_range] at hsplit
  have hnot : ((range (2 ^ k)).filter (fun r => ¬ P r)).card ≤ (bad k).card := by
    apply card_le_card
    intro r hr
    obtain ⟨hr1, hr2⟩ := mem_filter.mp hr
    unfold bad
    rw [mem_filter]
    refine ⟨hr1, ?_⟩
    by_contra h
    exact hr2 ⟨k, le_rfl, by omega⟩
  have hFc : FCount k = ((range (2 ^ k)).filter P).card := FCount_eq k
  have h2k : (0 : ℝ) < 2 ^ k := by positivity
  have hle1 : (FCount k : ℝ) / 2 ^ k ≤ 1 := by
    rw [div_le_one h2k]
    have : FCount k ≤ 2 ^ k := by omega
    exact_mod_cast this
  have hgap : 1 - (FCount k : ℝ) / 2 ^ k ≤ (bad k).card / 2 ^ k := by
    rw [one_sub_div h2k.ne', div_le_div_iff_of_pos_right h2k]
    have : 2 ^ k ≤ FCount k + (bad k).card := by omega
    have : (2 : ℝ) ^ k ≤ FCount k + (bad k).card := by exact_mod_cast this
    linarith
  have hbad : ((bad k).card : ℝ) / 2 ^ k < ε := by
    by_contra hcon
    push Not at hcon
    have h1 := pow_le_pow_left₀ hε.le hcon 5
    have h2 := bad_frac k
    have h3 : (243 / 256 : ℝ) ^ k ≤ (243 / 256) ^ k0 :=
      pow_le_pow_of_le_one (by norm_num) (by norm_num) hk
    linarith
  rw [Real.dist_eq, abs_lt]
  constructor <;> linarith

/-- Exactly `115/128` of all `n` drop below themselves within 7 steps. -/
theorem drop_within_7 :
    Tendsto (fun x : ℕ =>
        (((range x).filter (fun n => ∃ j ≤ (7 : ℕ), T^[j] n < n)).card : ℝ) / x)
      atTop (𝓝 (115 / 128)) := by
  have h := terras_distribution 7
  rw [F_values.2.2.2.2.2.2.1] at h
  have e : ((115 / 128 : ℚ) : ℝ) = 115 / 128 := by norm_num
  rw [e] at h
  exact h

end Cycles.TerrasDist
