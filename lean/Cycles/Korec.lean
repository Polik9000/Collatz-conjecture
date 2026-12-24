import Cycles.Terras

/-!
# T0043: Korec's theorem (`Collatz.KorecTheorem`)

For every `θ > log 3 / log 4`, almost every `n` (natural density) has a `C`-iterate below `n^θ`
(Korec 1994). Marshall's library states it (`Statements.lean`) and proves nothing about it.

The proof replaces Korec's large deviations by Chebyshev's inequality:

* `variance`: `∑_{r < 2^k} (2 a_k(r) - k)^2 = k 2^k` (pairing `r`, `2^k + r`);
* `many_card`: at most `2^k / (4 δ^2 k)` residues have `a_k(r) ≥ (1/2 + δ) k`;
* `good_lt`: if `2^k ≤ n < 2^(k+s+1)` and `a_k(n) < β k` with `β log 3 < θ log 2`, then
  `T^k(n) < n^θ` once `k` is large;
* `T_iter_eq_C_iter`: every `T`-iterate is a `C`-iterate;
* `korec : Collatz.KorecTheorem`, with `k = log₂ x - s` chosen from `x`.
-/

namespace Cycles.Korec

open Collatz Finset Cycles.TerrasDensity

/-- The pair `r`, `2^k + r`: same first `k` parities, opposite `k`-th parity. -/
theorem pair (k r : ℕ) (hr : r < 2 ^ k) :
    oddCount T (2 ^ k + r) k = oddCount T r k ∧ T^[k] (2 ^ k + r) % 2 + T^[k] r % 2 = 1 := by
  have hm : (2 ^ k + r) % 2 ^ k = r := by
    rw [Nat.add_mod_left]; exact Nat.mod_eq_of_lt hr
  refine ⟨by rw [oddCount_mod (2 ^ k + r) k k le_rfl, hm], ?_⟩
  have hT : T^[k] (2 ^ k + r) = 3 ^ oddCount T r k + T^[k] r := by
    have := iterate_two_pow_mul_add' k 1 r k le_rfl
    rw [Nat.sub_self, pow_zero, one_mul, mul_one, mul_one] at this
    exact this
  have h3 : 3 ^ oddCount T r k % 2 = 1 := Nat.odd_iff.mp (Odd.pow (by decide))
  rw [hT]
  omega

/-- `∑_{r < 2^k} (2 a_k(r) - k)^2 = k 2^k`. -/
theorem variance (k : ℕ) :
    ∑ r ∈ range (2 ^ k), (2 * (oddCount T r k : ℤ) - k) ^ 2 = (k : ℤ) * 2 ^ k := by
  induction k with
  | zero => simp [oddCount]
  | succ k ih =>
    have hstep : ∀ r ∈ range (2 ^ k),
        (2 * (oddCount T r (k + 1) : ℤ) - ((k + 1 : ℕ) : ℤ)) ^ 2 +
          (2 * (oddCount T (2 ^ k + r) (k + 1) : ℤ) - ((k + 1 : ℕ) : ℤ)) ^ 2 =
        2 * (2 * (oddCount T r k : ℤ) - k) ^ 2 + 2 := by
      intro r hr
      obtain ⟨h1, h2⟩ := pair k r (mem_range.mp hr)
      rw [oddCount_succ, oddCount_succ, h1]
      rcases Nat.mod_two_eq_zero_or_one (T^[k] r) with h | h
      · have h' : T^[k] (2 ^ k + r) % 2 = 1 := by omega
        rw [h, h']; push_cast; ring
      · have h' : T^[k] (2 ^ k + r) % 2 = 0 := by omega
        rw [h, h']; push_cast; ring
    rw [show (2 : ℕ) ^ (k + 1) = 2 ^ k + 2 ^ k by ring, Finset.sum_range_add,
      ← Finset.sum_add_distrib, Finset.sum_congr rfl hstep, Finset.sum_add_distrib,
      ← Finset.mul_sum, ih]
    simp only [sum_const, card_range, nsmul_eq_mul]
    push_cast
    ring

/-- Chebyshev: few residues have `a_k(r) ≥ (1/2 + δ) k`. -/
theorem many_card (k : ℕ) (δ : ℝ) (hδ : 0 < δ) (hk : 0 < k) :
    (((range (2 ^ k)).filter (fun r => ((1 : ℝ) / 2 + δ) * k ≤ oddCount T r k)).card : ℝ) ≤
      2 ^ k / (4 * δ ^ 2 * k) := by
  classical
  set S := (range (2 ^ k)).filter (fun r => ((1 : ℝ) / 2 + δ) * k ≤ oddCount T r k)
  have hk' : (0 : ℝ) < k := by exact_mod_cast hk
  have hV : ∑ r ∈ range (2 ^ k), (2 * (oddCount T r k : ℝ) - k) ^ 2 = (k : ℝ) * 2 ^ k := by
    have := congrArg (Int.cast : ℤ → ℝ) (variance k)
    push_cast at this
    exact this
  have h1 : ∀ r ∈ S, 4 * δ ^ 2 * k ^ 2 ≤ (2 * (oddCount T r k : ℝ) - k) ^ 2 := by
    intro r hr
    have := (mem_filter.mp hr).2
    have h2 : 2 * δ * k ≤ 2 * (oddCount T r k : ℝ) - k := by nlinarith
    have h3 : 0 ≤ 2 * δ * k := by positivity
    nlinarith [pow_le_pow_left₀ h3 h2 2]
  have h2 : (S.card : ℝ) * (4 * δ ^ 2 * k ^ 2) ≤ (k : ℝ) * 2 ^ k := by
    calc (S.card : ℝ) * (4 * δ ^ 2 * k ^ 2) = ∑ r ∈ S, 4 * δ ^ 2 * (k : ℝ) ^ 2 := by
          rw [sum_const, nsmul_eq_mul]
      _ ≤ ∑ r ∈ S, (2 * (oddCount T r k : ℝ) - k) ^ 2 := sum_le_sum h1
      _ ≤ ∑ r ∈ range (2 ^ k), (2 * (oddCount T r k : ℝ) - k) ^ 2 :=
          sum_le_sum_of_subset_of_nonneg (filter_subset _ _) (fun _ _ _ => sq_nonneg _)
      _ = (k : ℝ) * 2 ^ k := hV
  rw [le_div_iff₀ (by positivity)]
  by_contra hc
  push Not at hc
  have := mul_lt_mul_of_pos_right hc hk'
  nlinarith

open Classical in
/-- `#{n < x | P (n % 2^k)} ≤ (x / 2^k + 1) · #{r < 2^k | P r}`. -/
theorem count_mod_le (k x : ℕ) (P : ℕ → Prop) :
    ((range x).filter (fun n => P (n % 2 ^ k))).card ≤
      (x / 2 ^ k + 1) * ((range (2 ^ k)).filter P).card := by
  have hsub : (range x).filter (fun n => P (n % 2 ^ k)) ⊆
      ((range (x / 2 ^ k + 1)) ×ˢ ((range (2 ^ k)).filter P)).image
        (fun p : ℕ × ℕ => 2 ^ k * p.1 + p.2) := by
    intro n hn
    obtain ⟨hnx, hP⟩ := mem_filter.mp hn
    rw [mem_range] at hnx
    rw [mem_image]
    refine ⟨(n / 2 ^ k, n % 2 ^ k), ?_, Nat.div_add_mod n (2 ^ k)⟩
    rw [mem_product, mem_range, mem_filter, mem_range]
    exact ⟨Nat.lt_succ_of_le (Nat.div_le_div_right hnx.le), Nat.mod_lt _ (by positivity), hP⟩
  calc _ ≤ _ := card_le_card hsub
    _ ≤ _ := card_image_le
    _ = _ := by rw [card_product, card_range]

/-- Every `T`-iterate is a `C`-iterate. -/
theorem T_iter_eq_C_iter (n : ℕ) : ∀ k, ∃ k', C^[k'] n = T^[k] n := by
  intro k
  induction k with
  | zero => exact ⟨0, rfl⟩
  | succ k ih =>
    obtain ⟨k', hk'⟩ := ih
    rcases Nat.mod_two_eq_zero_or_one (T^[k] n) with h | h
    · refine ⟨k' + 1, ?_⟩
      rw [Function.iterate_succ_apply', hk', Function.iterate_succ_apply', C_even h, T_even h]
    · refine ⟨(k' + 1) + 1, ?_⟩
      rw [Function.iterate_succ_apply', Function.iterate_succ_apply', hk',
        Function.iterate_succ_apply', C_odd h, T_odd h, C_even (by omega)]

/-- The size estimate for a good `n`. -/
theorem good_lt {n k s a t : ℕ} {θ β : ℝ} (hn : 2 ^ k ≤ n) (hnx : n < 2 ^ (k + s + 1))
    (hθ1 : θ < 1) (ha : (a : ℝ) < β * k)
    (hk : Real.log 2 * (1 + (1 - θ) * (s + 1)) ≤ k * (θ * Real.log 2 - β * Real.log 3))
    (ht : 2 ^ k * t < 3 ^ a * (n + 2 ^ k)) : (t : ℝ) < (n : ℝ) ^ θ := by
  have h2k : (1 : ℝ) ≤ 2 ^ k := one_le_pow₀ (by norm_num)
  have hnR : (2 : ℝ) ^ k ≤ n := by exact_mod_cast hn
  have hn0 : (0 : ℝ) < n := by linarith
  have htR : (2 : ℝ) ^ k * t < 3 ^ a * (n + 2 ^ k) := by exact_mod_cast ht
  have h3a : (0 : ℝ) < 3 ^ a := by positivity
  set R : ℝ := 2 * 3 ^ a * n / 2 ^ k with hR
  have hR0 : 0 < R := by positivity
  have htR' : (t : ℝ) < R := by
    rw [hR, lt_div_iff₀ (by positivity)]
    nlinarith
  have hlogR : Real.log R = Real.log 2 + a * Real.log 3 + Real.log n - k * Real.log 2 := by
    rw [hR, Real.log_div (by positivity) (by positivity), Real.log_mul (by positivity)
      (by positivity), Real.log_mul (by positivity) (by positivity), Real.log_pow,
      Real.log_pow]
  have hlogn : Real.log n < (k + s + 1) * Real.log 2 := by
    have : (n : ℝ) < 2 ^ (k + s + 1) := by exact_mod_cast hnx
    have := Real.log_lt_log hn0 this
    rw [Real.log_pow] at this
    push_cast at this
    linarith
  have hl2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hl3 : 0 < Real.log 3 := Real.log_pos (by norm_num)
  have hA : (a : ℝ) * Real.log 3 ≤ β * k * Real.log 3 :=
    mul_le_mul_of_nonneg_right ha.le hl3.le
  have hB : (1 - θ) * Real.log n ≤ (1 - θ) * ((k + s + 1) * Real.log 2) :=
    mul_le_mul_of_nonneg_left hlogn.le (by linarith)
  have hle : Real.log R ≤ Real.log n * θ := by
    rw [hlogR]
    nlinarith
  calc (t : ℝ) < R := htR'
    _ = Real.exp (Real.log R) := (Real.exp_log hR0).symm
    _ ≤ Real.exp (Real.log n * θ) := Real.exp_le_exp.mpr hle
    _ = (n : ℝ) ^ θ := (Real.rpow_def_of_pos hn0 θ).symm

/-- `log 3 / log 4 < 9/10`. -/
theorem log34_lt : Real.log 3 / Real.log 4 < 9 / 10 := by
  have hl4 : 0 < Real.log 4 := Real.log_pos (by norm_num)
  rw [div_lt_iff₀ hl4]
  have h4 : Real.log 4 = 2 * Real.log 2 := by
    rw [show (4 : ℝ) = 2 ^ 2 by norm_num, Real.log_pow]; norm_num
  have h : Real.log ((3 : ℝ) ^ 10) < Real.log ((2 : ℝ) ^ 18) :=
    Real.log_lt_log (by norm_num) (by norm_num)
  rw [Real.log_pow, Real.log_pow] at h
  rw [h4]
  push_cast at h
  linarith

set_option maxHeartbeats 4000000 in
/-- **Korec's theorem** (Korec 1994): for `θ > log 3 / log 4`, almost every `n` (natural
density) has a `C`-iterate below `n^θ`. -/
theorem korec : Collatz.KorecTheorem := by
  classical
  intro θ hθ
  unfold Collatz.HasNatDensityOne
  set θ' : ℝ := min θ (9 / 10) with hθ'
  have hθ'1 : θ' < 1 := lt_of_le_of_lt (min_le_right _ _) (by norm_num)
  have hθ'θ : θ' ≤ θ := min_le_left _ _
  have hθ'lo : Real.log 3 / Real.log 4 < θ' := lt_min hθ log34_lt
  have hl2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hl3 : 0 < Real.log 3 := Real.log_pos (by norm_num)
  have h4 : Real.log 4 = 2 * Real.log 2 := by
    rw [show (4 : ℝ) = 2 ^ 2 by norm_num, Real.log_pow]; norm_num
  -- the exponent `β` and the margin `δ = β - 1/2`, `γ = θ' log 2 - β log 3 > 0`
  have hq : (1 : ℝ) / 2 < θ' * Real.log 2 / Real.log 3 := by
    rw [h4, div_lt_iff₀ (by positivity)] at hθ'lo
    rw [lt_div_iff₀ hl3]
    linarith
  set β : ℝ := (1 / 2 + θ' * Real.log 2 / Real.log 3) / 2 with hβ
  set δ : ℝ := β - 1 / 2 with hδ
  have hδ0 : 0 < δ := by rw [hδ, hβ]; linarith
  have hγ : 0 < θ' * Real.log 2 - β * Real.log 3 := by
    have : β < θ' * Real.log 2 / Real.log 3 := by rw [hβ]; linarith
    rw [lt_div_iff₀ hl3] at this
    linarith
  rw [Metric.tendsto_atTop]
  intro ε hε
  obtain ⟨s, hs⟩ := exists_pow_lt_of_lt_one (by positivity : (0 : ℝ) < ε / 3)
    (by norm_num : (1 / 2 : ℝ) < 1)
  obtain ⟨K1, hK1⟩ := exists_nat_gt (3 / (2 * δ ^ 2 * ε))
  obtain ⟨K2, hK2⟩ := exists_nat_gt
    (Real.log 2 * (1 + (1 - θ') * (s + 1)) / (θ' * Real.log 2 - β * Real.log 3))
  set K0 := K1 + K2 + 1 with hK0
  refine ⟨2 ^ (K0 + s), fun x hx => ?_⟩
  have hx0 : 0 < x := lt_of_lt_of_le (by positivity) hx
  -- `k = log₂ x - s`
  set k := Nat.log 2 x - s with hkdef
  have hlog : K0 + s ≤ Nat.log 2 x := Nat.le_log_of_pow_le (by norm_num) hx
  have hkK : K0 ≤ k := by omega
  have hk0 : 0 < k := by omega
  have hxlo : 2 ^ (k + s) ≤ x := by
    rw [show k + s = Nat.log 2 x by omega]; exact Nat.pow_log_le_self 2 hx0.ne'
  have hxhi : x < 2 ^ (k + s + 1) := by
    rw [show k + s + 1 = Nat.log 2 x + 1 by omega]; exact Nat.lt_pow_succ_log_self (by norm_num) x
  have hxR : (0 : ℝ) < x := by exact_mod_cast hx0
  -- the set
  set A : Set ℕ := {n | ∃ j, (C^[j] n : ℝ) < (n : ℝ) ^ θ} with hA
  set g := ((range x).filter (· ∈ A)).card with hg
  set c := ((range x).filter (fun n => n ∉ A)).card with hc
  have hsum : g + c = x := by
    have := card_filter_add_card_filter_not (s := range x) (fun n => n ∈ A)
    rw [card_range] at this
    exact this
  -- complement ⊆ small ∪ many odd steps
  set Sm := (range (2 ^ k)).filter (fun r => ((1 : ℝ) / 2 + δ) * k ≤ oddCount T r k) with hSm
  have hsub : (range x).filter (fun n => n ∉ A) ⊆
      range (2 ^ k) ∪ (range x).filter (fun n => ((1 : ℝ) / 2 + δ) * k ≤ oddCount T (n % 2 ^ k) k) := by
    intro n hn
    obtain ⟨hnx, hnA⟩ := mem_filter.mp hn
    rw [mem_range] at hnx
    rw [mem_union]
    by_cases hsmall : n < 2 ^ k
    · exact Or.inl (mem_range.mpr hsmall)
    · right
      rw [mem_filter, mem_range]
      refine ⟨hnx, ?_⟩
      by_contra hmany
      push Not at hmany
      rw [← oddCount_mod n k k le_rfl] at hmany
      apply hnA
      obtain ⟨k', hk'⟩ := T_iter_eq_C_iter n k
      refine ⟨k', ?_⟩
      rw [hk']
      have hθ'n : (n : ℝ) ^ θ' ≤ (n : ℝ) ^ θ := by
        apply Real.rpow_le_rpow_of_exponent_le _ hθ'θ
        have : 1 ≤ n := le_trans Nat.one_le_two_pow (not_lt.mp hsmall)
        exact_mod_cast this
      have hβeq : (1 : ℝ) / 2 + δ = β := by rw [hδ]; ring
      rw [hβeq] at hmany
      have hkγ : Real.log 2 * (1 + (1 - θ') * (s + 1)) ≤
          k * (θ' * Real.log 2 - β * Real.log 3) := by
        have h1 := (div_lt_iff₀ hγ).mp hK2
        have h2 : (K2 : ℝ) ≤ k := by exact_mod_cast (show K2 ≤ k by omega)
        nlinarith
      have := good_lt (not_lt.mp hsmall) (lt_trans hnx hxhi) hθ'1 hmany hkγ
        (two_pow_mul_iterate_lt n k)
      linarith
  have hcb : (c : ℝ) ≤ 2 ^ k + (x / 2 ^ k + 1 : ℕ) * (Sm.card : ℝ) := by
    have h1 := card_le_card hsub
    have h2 := card_union_le (range (2 ^ k))
      ((range x).filter (fun n => ((1 : ℝ) / 2 + δ) * k ≤ oddCount T (n % 2 ^ k) k))
    have h3 := count_mod_le k x (fun r => ((1 : ℝ) / 2 + δ) * k ≤ oddCount T r k)
    rw [card_range] at h2
    have : c ≤ 2 ^ k + (x / 2 ^ k + 1) * Sm.card := by
      rw [hc, hSm]; omega
    exact_mod_cast this
  -- the two error terms
  have hk2 : (2 : ℝ) ^ k ≤ x * (1 / 2) ^ s := by
    have : (2 : ℝ) ^ k * 2 ^ s ≤ x := by
      rw [← pow_add]; exact_mod_cast hxlo
    rw [one_div_pow, mul_one_div, le_div_iff₀ (by positivity)]
    exact this
  have hSmb : (Sm.card : ℝ) ≤ 2 ^ k / (4 * δ ^ 2 * k) := many_card k δ hδ0 hk0
  have hkR : (K1 : ℝ) < k := by exact_mod_cast (show K1 < k by omega)
  have hkpos : (0 : ℝ) < k := by exact_mod_cast hk0
  have hxk : ((x / 2 ^ k + 1 : ℕ) : ℝ) * 2 ^ k ≤ 2 * x := by
    have h1 : (x / 2 ^ k) * 2 ^ k ≤ x := Nat.div_mul_le_self x (2 ^ k)
    have h2 : 2 ^ k ≤ x := le_trans (Nat.pow_le_pow_right (by norm_num) (by omega)) hxlo
    have : (x / 2 ^ k + 1) * 2 ^ k ≤ 2 * x := by nlinarith
    exact_mod_cast this
  have hmany : ((x / 2 ^ k + 1 : ℕ) : ℝ) * (Sm.card : ℝ) < x * (ε / 3) := by
    calc ((x / 2 ^ k + 1 : ℕ) : ℝ) * (Sm.card : ℝ)
        ≤ ((x / 2 ^ k + 1 : ℕ) : ℝ) * (2 ^ k / (4 * δ ^ 2 * k)) :=
          mul_le_mul_of_nonneg_left hSmb (by positivity)
      _ = ((x / 2 ^ k + 1 : ℕ) : ℝ) * 2 ^ k / (4 * δ ^ 2 * k) := by ring
      _ ≤ 2 * x / (4 * δ ^ 2 * k) := div_le_div_of_nonneg_right hxk (by positivity)
      _ = x * (1 / (2 * δ ^ 2 * k)) := by field_simp; ring
      _ < x * (ε / 3) := by
          apply mul_lt_mul_of_pos_left _ hxR
          rw [div_lt_div_iff₀ (by positivity) (by norm_num)]
          have := (div_lt_iff₀ (by positivity : (0 : ℝ) < 2 * δ ^ 2 * ε)).mp hK1
          nlinarith
  have hcx : (c : ℝ) < x * (2 * ε / 3) := by
    have : x * (1 / 2 : ℝ) ^ s < x * (ε / 3) := mul_lt_mul_of_pos_left hs hxR
    nlinarith
  have hgx : (g : ℝ) / x - 1 = -((c : ℝ) / x) := by
    have : (g : ℝ) + c = x := by exact_mod_cast hsum
    field_simp
    linarith
  rw [Real.dist_eq, hgx, abs_neg, abs_of_nonneg (by positivity), div_lt_iff₀ hxR]
  nlinarith

end Cycles.Korec
