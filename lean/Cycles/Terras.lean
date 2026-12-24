import Collatz.Statements
import Collatz.ParityVector

/-!
# T0042: Terras's density theorem (`Collatz.TerrasTheorem`)

Marshall's library states `TerrasTheorem := HasNatDensityOne {n | ∃ k, T^[k] n < n}` and proves
the parity-vector bijection and the affine form, but not the density statement. Here:

* `two_pow_mul_iterate_lt`: `2^k T^k(n) < 3^{a_k} (n + 2^k)`;
* `descent`: `n > 4^k` and `3^{a_k} < 2^k` give `T^k(n) < n`;
* `sum_two_pow_oddCount`: `∑_{r < 2^k} 2^{a_k(r)} = 3^k` (pairing `r`, `2^k + r`);
* `bad_card`: the residues with `2^k ≤ 3^{a_k}` number `B` with `B^5 · 8^k ≤ 243^k`
  (an integer Chernoff bound: `2^k ≤ 3^a` forces `5a ≥ 3k`);
* `compl_card`: `#{n < x | no descent} ≤ 4^k + 1 + (x / 2^k + 1) · B`;
* `terras : Collatz.TerrasTheorem`.

No hypothesis: this is a statement about densities, not about cycles.
-/

namespace Cycles.TerrasDensity

open Collatz Finset

/-- The first `k` odd counts of `n` and of `n % 2^k` agree. -/
theorem oddCount_mod (n k : ℕ) : ∀ j ≤ k, oddCount T n j = oddCount T (n % 2 ^ k) j := by
  intro j hj
  induction j with
  | zero => rfl
  | succ j ih =>
    rw [oddCount_succ, oddCount_succ, ih (by omega),
      parity_iterate_mod (n := n) (k := k) (by omega)]

/-- `ρ_k < 3^{a_k} 2^k`. -/
theorem rho_lt (n : ℕ) : ∀ k, rho (fun j => T^[j] n % 2) k < 3 ^ oddCount T n k * 2 ^ k := by
  intro k
  induction k with
  | zero => simp [rho, oddCount]
  | succ k ih =>
    rw [oddCount_succ]
    rcases Nat.mod_two_eq_zero_or_one (T^[k] n) with h | h
    · have e : rho (fun j => T^[j] n % 2) (k + 1) = rho (fun j => T^[j] n % 2) k := by
        simp [rho, h]
      rw [e, h, Nat.add_zero, pow_succ]
      have : 0 < 3 ^ oddCount T n k * 2 ^ k := by positivity
      nlinarith
    · have e : rho (fun j => T^[j] n % 2) (k + 1) = 3 * rho (fun j => T^[j] n % 2) k + 2 ^ k := by
        simp [rho, h]
      rw [e, h, pow_succ, pow_succ]
      have h2k : 2 ^ k ≤ 3 ^ oddCount T n k * 2 ^ k := Nat.le_mul_of_pos_left _ (by positivity)
      nlinarith

/-- The upper affine bound `2^k T^k(n) < 3^{a_k} (n + 2^k)`. -/
theorem two_pow_mul_iterate_lt (n k : ℕ) :
    2 ^ k * T^[k] n < 3 ^ oddCount T n k * (n + 2 ^ k) := by
  rw [affine_form, Nat.mul_add]
  have := rho_lt n k
  omega

/-- Descent: if `n > 4^k` and `3^{a_k} < 2^k` then `T^k(n) < n`. -/
theorem descent {n k : ℕ} (hn : 4 ^ k < n) (ha : 3 ^ oddCount T n k < 2 ^ k) : T^[k] n < n := by
  have h1 := two_pow_mul_iterate_lt n k
  have h4 : (4 : ℕ) ^ k = 2 ^ k * 2 ^ k := by rw [← mul_pow]; norm_num
  have h2 : 3 ^ oddCount T n k * 2 ^ k < 2 ^ k * 2 ^ k :=
    Nat.mul_lt_mul_of_pos_right ha (by positivity)
  have h3 : (3 ^ oddCount T n k + 1) * n ≤ 2 ^ k * n := Nat.mul_le_mul_right n ha
  by_contra hcon
  push Not at hcon
  have h5 : 2 ^ k * n ≤ 2 ^ k * T^[k] n := Nat.mul_le_mul_left _ hcon
  rw [h4] at hn
  nlinarith

/-- `T^j (2^k q + r) = 2^{k-j} 3^{a_j(r)} q + T^j r` for `j ≤ k`. -/
theorem iterate_two_pow_mul_add' (k q r : ℕ) :
    ∀ j ≤ k, T^[j] (2 ^ k * q + r) = 2 ^ (k - j) * (3 ^ oddCount T r j * q) + T^[j] r := by
  intro j hj
  induction j with
  | zero => simp [oddCount]
  | succ j ih =>
    obtain ⟨e, he⟩ : ∃ e, k - j = e + 1 := ⟨k - j - 1, by omega⟩
    rw [Function.iterate_succ_apply', Function.iterate_succ_apply', ih (by omega), he,
      T_two_pow_mul_add, show k - (j + 1) = e by omega, oddCount_succ]
    rcases Nat.mod_two_eq_zero_or_one (T^[j] r) with h | h
    · rw [if_pos h, h, Nat.add_zero]
    · rw [if_neg (by omega), h, pow_succ]
      ring_nf

/-- `∑_{r < 2^k} 2^{a_k(r)} = 3^k`. -/
theorem sum_two_pow_oddCount (k : ℕ) : ∑ r ∈ range (2 ^ k), 2 ^ oddCount T r k = 3 ^ k := by
  induction k with
  | zero => simp [oddCount]
  | succ k ih =>
    rw [pow_succ 2 k, mul_two, Finset.sum_range_add, ← Finset.sum_add_distrib, pow_succ 3 k,
      ← ih, Finset.sum_mul]
    apply Finset.sum_congr rfl
    intro r hr
    have hr' : r < 2 ^ k := Finset.mem_range.mp hr
    have hm : (2 ^ k + r) % 2 ^ k = r := by
      rw [Nat.add_mod_left]; exact Nat.mod_eq_of_lt hr'
    have ha : oddCount T (2 ^ k + r) k = oddCount T r k := by
      rw [oddCount_mod (2 ^ k + r) k k le_rfl, hm]
    have hT : T^[k] (2 ^ k + r) = 3 ^ oddCount T r k + T^[k] r := by
      have := iterate_two_pow_mul_add' k 1 r k le_rfl
      rw [Nat.sub_self, pow_zero, one_mul, mul_one, mul_one] at this
      exact this
    have h3 : 3 ^ oddCount T r k % 2 = 1 := Nat.odd_iff.mp (Odd.pow (by decide))
    rw [oddCount_succ, oddCount_succ, ha, hT]
    rcases Nat.mod_two_eq_zero_or_one (T^[k] r) with h | h
    · have h' : (3 ^ oddCount T r k + T^[k] r) % 2 = 1 := by omega
      rw [h, h', pow_succ]; ring
    · have h' : (3 ^ oddCount T r k + T^[k] r) % 2 = 0 := by omega
      rw [h, h', pow_succ]; ring

/-- The bad residues mod `2^k`: those whose first `k` parities do not force a descent. -/
def bad (k : ℕ) : Finset ℕ := (range (2 ^ k)).filter (fun r => 2 ^ k ≤ 3 ^ oddCount T r k)

/-- `2^k ≤ 3^a` forces `3k ≤ 5a`. -/
theorem three_k_le {k a : ℕ} (h : 2 ^ k ≤ 3 ^ a) : 3 * k ≤ 5 * a := by
  have h1 : (2 ^ k) ^ 5 ≤ (3 ^ a) ^ 5 := Nat.pow_le_pow_left h 5
  have h2 : (27 : ℕ) ^ k ≤ 32 ^ k := Nat.pow_le_pow_left (by norm_num) k
  have h3 : (3 : ℕ) ^ (3 * k) ≤ 3 ^ (5 * a) := by
    calc (3 : ℕ) ^ (3 * k) = 27 ^ k := by rw [pow_mul]; norm_num
      _ ≤ 32 ^ k := h2
      _ = (2 ^ k) ^ 5 := by rw [← pow_mul, mul_comm, pow_mul]; norm_num
      _ ≤ (3 ^ a) ^ 5 := h1
      _ = 3 ^ (5 * a) := by rw [← pow_mul, mul_comm]
  exact (Nat.pow_le_pow_iff_right (by norm_num)).mp h3

/-- Integer Chernoff bound: `|bad k|^5 · 8^k ≤ 243^k`. -/
theorem bad_card (k : ℕ) : (bad k).card ^ 5 * 8 ^ k ≤ 243 ^ k := by
  set m := (3 * k + 4) / 5 with hm
  have hlow : ∀ r ∈ bad k, 2 ^ m ≤ 2 ^ oddCount T r k := by
    intro r hr
    have := three_k_le (Finset.mem_filter.mp hr).2
    exact Nat.pow_le_pow_right (by norm_num) (by omega)
  have h1 : (bad k).card * 2 ^ m ≤ 3 ^ k := by
    calc (bad k).card * 2 ^ m = (bad k).card • 2 ^ m := by rw [smul_eq_mul]
      _ ≤ ∑ r ∈ bad k, 2 ^ oddCount T r k := Finset.card_nsmul_le_sum _ _ _ hlow
      _ ≤ ∑ r ∈ range (2 ^ k), 2 ^ oddCount T r k :=
          Finset.sum_le_sum_of_subset (Finset.filter_subset _ _)
      _ = 3 ^ k := sum_two_pow_oddCount k
  have h2 : (8 : ℕ) ^ k ≤ (2 ^ m) ^ 5 := by
    rw [← pow_mul, show (8 : ℕ) ^ k = 2 ^ (3 * k) by rw [pow_mul]; norm_num]
    exact Nat.pow_le_pow_right (by norm_num) (by omega)
  calc (bad k).card ^ 5 * 8 ^ k ≤ (bad k).card ^ 5 * (2 ^ m) ^ 5 := Nat.mul_le_mul_left _ h2
    _ = ((bad k).card * 2 ^ m) ^ 5 := by rw [mul_pow]
    _ ≤ (3 ^ k) ^ 5 := Nat.pow_le_pow_left h1 5
    _ = 243 ^ k := by rw [← pow_mul, mul_comm, pow_mul]; norm_num

open Classical in
/-- The numbers below `x` without descent: at most `4^k + 1 + (x / 2^k + 1) |bad k|`. -/
theorem compl_card (k x : ℕ) :
    ((range x).filter (fun n => ¬ ∃ j, T^[j] n < n)).card ≤
      4 ^ k + 1 + (x / 2 ^ k + 1) * (bad k).card := by
  classical
  have hsub : (range x).filter (fun n => ¬ ∃ j, T^[j] n < n) ⊆
      range (4 ^ k + 1) ∪ ((range (x / 2 ^ k + 1)) ×ˢ (bad k)).image
        (fun p : ℕ × ℕ => 2 ^ k * p.1 + p.2) := by
    intro n hn
    obtain ⟨hnx, hnd⟩ := Finset.mem_filter.mp hn
    rw [Finset.mem_range] at hnx
    rw [Finset.mem_union]
    by_cases h4 : n ≤ 4 ^ k
    · exact Or.inl (Finset.mem_range.mpr (by omega))
    · right
      rw [Finset.mem_image]
      refine ⟨(n / 2 ^ k, n % 2 ^ k), ?_, Nat.div_add_mod n (2 ^ k)⟩
      rw [Finset.mem_product, Finset.mem_range]
      refine ⟨Nat.lt_succ_of_le (Nat.div_le_div_right hnx.le), ?_⟩
      unfold bad
      rw [Finset.mem_filter, Finset.mem_range]
      refine ⟨Nat.mod_lt _ (by positivity), ?_⟩
      by_contra hb
      push Not at hb
      rw [← oddCount_mod n k k le_rfl] at hb
      exact hnd ⟨k, descent (by omega) hb⟩
  calc _ ≤ (range (4 ^ k + 1) ∪ ((range (x / 2 ^ k + 1)) ×ˢ (bad k)).image
        (fun p : ℕ × ℕ => 2 ^ k * p.1 + p.2)).card := Finset.card_le_card hsub
    _ ≤ (range (4 ^ k + 1)).card + (((range (x / 2 ^ k + 1)) ×ˢ (bad k)).image
        (fun p : ℕ × ℕ => 2 ^ k * p.1 + p.2)).card := Finset.card_union_le _ _
    _ ≤ (range (4 ^ k + 1)).card + ((range (x / 2 ^ k + 1)) ×ˢ (bad k)).card :=
        Nat.add_le_add_left Finset.card_image_le _
    _ = 4 ^ k + 1 + (x / 2 ^ k + 1) * (bad k).card := by
        rw [Finset.card_product, Finset.card_range, Finset.card_range]

/-- The fraction of bad residues tends to `0`: `(|bad k| / 2^k)^5 ≤ (243/256)^k`. -/
theorem bad_frac (k : ℕ) : (((bad k).card : ℝ) / 2 ^ k) ^ 5 ≤ (243 / 256 : ℝ) ^ k := by
  have h := bad_card k
  have h' : ((bad k).card : ℝ) ^ 5 * 8 ^ k ≤ 243 ^ k := by exact_mod_cast h
  have e256 : (256 : ℝ) ^ k = 8 ^ k * ((2 : ℝ) ^ k) ^ 5 := by
    rw [← pow_mul, mul_comm k 5, pow_mul, ← mul_pow]; norm_num
  have e1 : (((bad k).card : ℝ) / 2 ^ k) ^ 5 = ((bad k).card : ℝ) ^ 5 * 8 ^ k / 256 ^ k := by
    rw [div_pow, e256]
    field_simp
  rw [e1, div_pow, div_le_div_iff_of_pos_right (by positivity)]
  exact h'

/-- **Terras's theorem** (Terras 1976, Everett 1977): almost every `n` (natural density) has
finite stopping time. -/
theorem terras : Collatz.TerrasTheorem := by
  classical
  unfold Collatz.TerrasTheorem Collatz.HasNatDensityOne
  rw [Metric.tendsto_atTop]
  intro ε hε
  obtain ⟨k, hk⟩ := exists_pow_lt_of_lt_one (by positivity : (0 : ℝ) < (ε / 3) ^ 5)
    (by norm_num : (243 / 256 : ℝ) < 1)
  set B := (bad k).card with hB
  have hBk : (B : ℝ) / 2 ^ k < ε / 3 := by
    by_contra hcon
    push Not at hcon
    have := pow_le_pow_left₀ (by positivity) hcon 5
    linarith [bad_frac k]
  set A : ℝ := 4 ^ k + 1 + B with hA
  have hApos : 0 < A := by positivity
  obtain ⟨N, hN⟩ := exists_nat_gt (3 * A / ε)
  refine ⟨N + 1, fun x hx => ?_⟩
  have hx0 : (0 : ℝ) < x := by
    have : (1 : ℝ) ≤ x := by exact_mod_cast (show 1 ≤ x by omega)
    linarith
  have hxN : (N : ℝ) + 1 ≤ x := by exact_mod_cast hx
  -- counts
  set g := ((range x).filter (· ∈ {n | ∃ k, T^[k] n < n})).card with hg
  set c := ((range x).filter (fun n => ¬ ∃ j, T^[j] n < n)).card with hc
  have hsum : g + c = x := by
    rw [hg, hc, ← Finset.card_range x]
    have := Finset.card_filter_add_card_filter_not (s := range x)
      (fun n => n ∈ {n | ∃ k, T^[k] n < n})
    simpa using this
  have hcb : (c : ℝ) ≤ 4 ^ k + 1 + ((x / 2 ^ k : ℕ) + 1) * B := by
    have := compl_card k x
    exact_mod_cast this
  have hdiv : ((x / 2 ^ k : ℕ) : ℝ) ≤ (x : ℝ) / 2 ^ k := by
    have := Nat.cast_div_le (m := x) (n := 2 ^ k) (α := ℝ)
    simpa using this
  have hc' : (c : ℝ) ≤ A + x * (B / 2 ^ k) := by
    have hB0 : (0 : ℝ) ≤ B := by positivity
    have : ((x / 2 ^ k : ℕ) : ℝ) * B ≤ (x : ℝ) / 2 ^ k * B := mul_le_mul_of_nonneg_right hdiv hB0
    rw [hA]
    have e : (x : ℝ) * (B / 2 ^ k) = (x : ℝ) / 2 ^ k * B := by ring
    rw [e]
    nlinarith
  have hgx : (g : ℝ) / x - 1 = -((c : ℝ) / x) := by
    have : (g : ℝ) + c = x := by exact_mod_cast hsum
    field_simp
    linarith
  rw [Real.dist_eq, hgx, abs_neg, abs_of_nonneg (by positivity)]
  have hAx : A / x < ε / 3 := by
    rw [div_lt_iff₀ hx0]
    have : 3 * A / ε < x := by linarith
    rw [div_lt_iff₀ hε] at this
    linarith
  calc (c : ℝ) / x ≤ (A + x * (B / 2 ^ k)) / x := div_le_div_of_nonneg_right hc' hx0.le
    _ = A / x + B / 2 ^ k := by field_simp
    _ < ε / 3 + ε / 3 := by linarith
    _ < ε := by linarith

end Cycles.TerrasDensity
