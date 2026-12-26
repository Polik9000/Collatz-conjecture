import Mathlib

/-!
# T0005: the separation theorem behind M1 (Theorem 1 of `m1.tex`)

`U x = (3x+1) / 2^{a x}` with `a x = v₂(3x+1)` (the Syracuse map, defined on all of ℕ; on odd
inputs it is the usual one). For odd `q r`, if the trajectories first meet at time `t ≥ 1`
(`U^[m] q ≠ U^[m] r` for `m < t`, `U^[t] q = U^[t] r`) and `d` is the number of times `i < t`
with `a (U^[i] q) ≠ a (U^[i] r)`, then

  `t * (logb 2 3 - 1) < logb 2 (max q r + 1) * ((logb 2 3)^d - 1)`.

Nothing is assumed about the Collatz conjecture.
-/

namespace T0005

/-- the exponent `a x = v₂(3x+1)` -/
def a (x : ℕ) : ℕ := (3 * x + 1).factorization 2

/-- the Syracuse map -/
def U (x : ℕ) : ℕ := (3 * x + 1) / 2 ^ a x

lemma pow_a_mul_U (x : ℕ) : 2 ^ a x * U x = 3 * x + 1 :=
  Nat.ordProj_mul_ordCompl_eq_self (3 * x + 1) 2

lemma U_odd (x : ℕ) : U x % 2 = 1 := by
  have h := Nat.coprime_ordCompl (n := 3 * x + 1) Nat.prime_two (by omega)
  have : ¬ 2 ∣ U x := by
    intro hd
    have := Nat.Coprime.eq_one_of_dvd h hd
    omega
  omega

lemma a_pos {x : ℕ} (hx : x % 2 = 1) : 1 ≤ a x := by
  unfold a
  rw [← Nat.Prime.dvd_iff_one_le_factorization Nat.prime_two (by omega)]
  omega

lemma iter_odd {x : ℕ} (hx : x % 2 = 1) : ∀ i, (U^[i] x) % 2 = 1
  | 0 => by simpa using hx
  | i + 1 => by rw [Function.iterate_succ_apply']; exact U_odd _

/-- growth: `2 (U x + 1) ≤ 3 (x + 1)` for odd `x` -/
lemma growth {x : ℕ} (hx : x % 2 = 1) : 2 * (U x + 1) ≤ 3 * (x + 1) := by
  have h1 := pow_a_mul_U x
  have h2 : 2 ≤ 2 ^ a x := by
    calc 2 = 2 ^ 1 := by norm_num
      _ ≤ 2 ^ a x := Nat.pow_le_pow_right (by norm_num) (a_pos hx)
  have : 2 * U x ≤ 2 ^ a x * U x := Nat.mul_le_mul_right _ h2
  omega

lemma growth_iter {x : ℕ} (hx : x % 2 = 1) : ∀ i, 2 ^ i * (U^[i] x + 1) ≤ 3 ^ i * (x + 1)
  | 0 => by simp
  | i + 1 => by
    rw [Function.iterate_succ_apply']
    have h := growth (iter_odd hx i)
    have ih := growth_iter hx i
    calc 2 ^ (i + 1) * (U (U^[i] x) + 1) = 2 ^ i * (2 * (U (U^[i] x) + 1)) := by ring
      _ ≤ 2 ^ i * (3 * (U^[i] x + 1)) := Nat.mul_le_mul_left _ h
      _ = 3 * (2 ^ i * (U^[i] x + 1)) := by ring
      _ ≤ 3 * (3 ^ i * (x + 1)) := Nat.mul_le_mul_left _ ih
      _ = 3 ^ (i + 1) * (x + 1) := by ring

/-- one branch: equal exponents give `2^e (U x - U y) = 3 (x - y)` -/
lemma branch {x y : ℕ} (h : a x = a y) :
    (2 : ℤ) ^ a x * ((U x : ℤ) - U y) = 3 * ((x : ℤ) - y) := by
  have hx := pow_a_mul_U x
  have hy := pow_a_mul_U y
  rw [h] at hx ⊢
  have hx' : ((2 : ℤ) ^ a y * (U x : ℤ)) = 3 * (x : ℤ) + 1 := by exact_mod_cast hx
  have hy' : ((2 : ℤ) ^ a y * (U y : ℤ)) = 3 * (y : ℤ) + 1 := by exact_mod_cast hy
  linear_combination hx' - hy'

/-- an agreement run of length `l` from time `i` -/
lemma run (q r i : ℕ) (hq : q % 2 = 1) :
    ∀ l, (∀ m, i ≤ m → m < i + l → a (U^[m] q) = a (U^[m] r)) →
    ∃ A, l ≤ A ∧
      (2 : ℤ) ^ A * ((U^[i + l] q : ℤ) - U^[i + l] r) = 3 ^ l * ((U^[i] q : ℤ) - U^[i] r)
  | 0, _ => ⟨0, le_refl 0, by simp⟩
  | l + 1, h => by
    obtain ⟨A, hlA, hA⟩ := run q r i hq l (fun m hm1 hm2 => h m hm1 (by omega))
    have hb := branch (h (i + l) (by omega) (by omega))
    have ha1 := a_pos (iter_odd hq (i + l))
    refine ⟨a (U^[i + l] q) + A, by omega, ?_⟩
    rw [show i + (l + 1) = (i + l) + 1 by omega, Function.iterate_succ_apply',
      Function.iterate_succ_apply']
    calc (2 : ℤ) ^ (a (U^[i + l] q) + A) * ((U (U^[i + l] q) : ℤ) - U (U^[i + l] r))
        = 2 ^ A * (2 ^ a (U^[i + l] q) * ((U (U^[i + l] q) : ℤ) - U (U^[i + l] r))) := by ring
      _ = 2 ^ A * (3 * ((U^[i + l] q : ℤ) - U^[i + l] r)) := by rw [hb]
      _ = 3 * (2 ^ A * ((U^[i + l] q : ℤ) - U^[i + l] r)) := by ring
      _ = 3 * (3 ^ l * ((U^[i] q : ℤ) - U^[i] r)) := by rw [hA]
      _ = 3 ^ (l + 1) * ((U^[i] q : ℤ) - U^[i] r) := by ring

/-- 2-adic separation: if the exponents agree on `[i, c)` and `U^[c] q ≠ U^[c] r`, then
`2^(c+1) < 3^i (max q r + 1)`. -/
lemma sep (q r i c : ℕ) (hq : q % 2 = 1) (hr : r % 2 = 1) (hic : i ≤ c)
    (hne : U^[c] q ≠ U^[c] r) (hag : ∀ m, i ≤ m → m < c → a (U^[m] q) = a (U^[m] r)) :
    2 ^ (c + 1) < 3 ^ i * (max q r + 1) := by
  obtain ⟨l, rfl⟩ : ∃ l, c = i + l := ⟨c - i, by omega⟩
  obtain ⟨A, hlA, hA⟩ := run q r i hq l hag
  set X := U^[i + l] q
  set Y := U^[i + l] r
  set x := U^[i] q
  set y := U^[i] r
  have hXo := iter_odd hq (i + l)
  have hYo := iter_odd hr (i + l)
  have hxo := iter_odd hq i
  have hyo := iter_odd hr i
  -- the end difference is nonzero and even
  obtain ⟨w, hw⟩ : (2 : ℤ) ∣ ((X : ℤ) - Y) := by
    have : (X : ℤ) % 2 = 1 := by exact_mod_cast hXo
    have : (Y : ℤ) % 2 = 1 := by exact_mod_cast hYo
    omega
  have hw0 : w ≠ 0 := by
    intro h0
    apply hne
    have : (X : ℤ) = Y := by rw [h0] at hw; linarith
    exact_mod_cast this
  -- so 2^(A+1) divides x - y
  have hdvd : (2 : ℤ) ^ (A + 1) ∣ 3 ^ l * ((x : ℤ) - y) := by
    rw [← hA, hw]; exact ⟨w, by ring⟩
  have hcop : IsCoprime ((2 : ℤ) ^ (A + 1)) ((3 : ℤ) ^ l) :=
    IsCoprime.pow (by exact ⟨-1, 1, by norm_num⟩)
  have hdvd' : (2 : ℤ) ^ (A + 1) ∣ ((x : ℤ) - y) := hcop.dvd_of_dvd_mul_left hdvd
  have hxy0 : (x : ℤ) - y ≠ 0 := by
    intro h0
    rw [h0, mul_zero, hw] at hA
    have : (2 : ℤ) ^ A * (2 * w) ≠ 0 := by positivity
    exact this hA
  have hAl : (2 : ℤ) ^ (l + 1) ≤ |(x : ℤ) - y| := by
    have h1 : (2 : ℤ) ^ (A + 1) ≤ |(x : ℤ) - y| := by
      have := Int.natAbs_dvd_natAbs.mpr hdvd'
      have h2 : ((2 : ℤ) ^ (A + 1)).natAbs ≤ ((x : ℤ) - y).natAbs :=
        Nat.le_of_dvd (Int.natAbs_pos.mpr hxy0) this
      have h3 : ((2 : ℤ) ^ (A + 1)).natAbs = 2 ^ (A + 1) := by
        rw [Int.natAbs_pow]; rfl
      rw [h3] at h2
      rw [Int.abs_eq_natAbs]
      exact_mod_cast h2
    -- `run` gives `l ≤ A` because every exponent is at least 1
    calc (2 : ℤ) ^ (l + 1) ≤ 2 ^ (A + 1) := pow_le_pow_right₀ (by norm_num) (by omega)
      _ ≤ |(x : ℤ) - y| := h1
  -- |x - y| < max(x, y) + 1 and the growth bound
  have hgx := growth_iter hq i
  have hgy := growth_iter hr i
  have habs : |(x : ℤ) - y| < (max x y : ℕ) + 1 := by
    rw [abs_lt]; constructor <;> push_cast <;> omega
  have hM : 2 ^ i * (max x y + 1) ≤ 3 ^ i * (max q r + 1) := by
    rcases le_total x y with h | h
    · rw [max_eq_right h]
      calc 2 ^ i * (y + 1) ≤ 3 ^ i * (r + 1) := hgy
        _ ≤ 3 ^ i * (max q r + 1) := Nat.mul_le_mul_left _ (by omega)
    · rw [max_eq_left h]
      calc 2 ^ i * (x + 1) ≤ 3 ^ i * (q + 1) := hgx
        _ ≤ 3 ^ i * (max q r + 1) := Nat.mul_le_mul_left _ (by omega)
  have key : (2 : ℤ) ^ (i + l + 1) < 2 ^ i * ((max x y : ℕ) + 1) := by
    calc (2 : ℤ) ^ (i + l + 1) = 2 ^ i * 2 ^ (l + 1) := by ring
      _ ≤ 2 ^ i * |(x : ℤ) - y| := by gcongr
      _ < 2 ^ i * ((max x y : ℕ) + 1) := by gcongr
  have : (2 : ℤ) ^ (i + l + 1) < 3 ^ i * ((max q r : ℕ) + 1) := by
    calc (2 : ℤ) ^ (i + l + 1) < 2 ^ i * ((max x y : ℕ) + 1) := key
      _ ≤ 3 ^ i * ((max q r : ℕ) + 1) := by exact_mod_cast hM
  exact_mod_cast this

/-- number of exponent changes in `[0, s)` -/
def changes (q r s : ℕ) : ℕ :=
  ((Finset.range s).filter (fun i => a (U^[i] q) ≠ a (U^[i] r))).card

lemma changes_succ_same (q r s : ℕ) (h : a (U^[s] q) = a (U^[s] r)) :
    changes q r (s + 1) = changes q r s := by
  unfold changes
  rw [Finset.range_add_one, Finset.filter_insert, if_neg (by simpa using h)]

lemma changes_succ_change (q r s : ℕ) (h : a (U^[s] q) ≠ a (U^[s] r)) :
    changes q r (s + 1) = changes q r s + 1 := by
  unfold changes
  rw [Finset.range_add_one, Finset.filter_insert, if_pos h]
  apply Finset.card_insert_of_notMem
  simp

/-- the real step: from `2^(s+1) < 3^b (M+1)` and the induction hypothesis -/
lemma step_real (s b c M : ℕ) (h : 2 ^ (s + 1) < 3 ^ b * (M + 1))
    (ih : (b : ℝ) * (Real.logb 2 3 - 1) ≤ Real.logb 2 (M + 1) * (Real.logb 2 3 ^ c - 1)) :
    ((s + 1 : ℕ) : ℝ) * (Real.logb 2 3 - 1) <
      Real.logb 2 (M + 1) * (Real.logb 2 3 ^ (c + 1) - 1) := by
  set α := Real.logb 2 3
  set H := Real.logb 2 ((M : ℝ) + 1)
  have hα : 1 < α := by
    have := Real.logb_lt_logb (b := 2) (by norm_num) (by norm_num : (0 : ℝ) < 2)
      (by norm_num : (2 : ℝ) < 3)
    rwa [Real.logb_self_eq_one (by norm_num)] at this
  have hR : (2 : ℝ) ^ (s + 1) < 3 ^ b * ((M : ℝ) + 1) := by exact_mod_cast h
  have hlog := Real.logb_lt_logb (b := 2) (by norm_num) (by positivity) hR
  rw [Real.logb_pow, Real.logb_self_eq_one (by norm_num), Real.logb_mul (by positivity)
    (by positivity), Real.logb_pow] at hlog
  change ((s + 1 : ℕ) : ℝ) * 1 < (b : ℝ) * α + H at hlog
  have h1 : ((s + 1 : ℕ) : ℝ) < (b : ℝ) * α + H := by linarith
  calc ((s + 1 : ℕ) : ℝ) * (α - 1) < ((b : ℝ) * α + H) * (α - 1) :=
        mul_lt_mul_of_pos_right h1 (by linarith)
    _ = α * ((b : ℝ) * (α - 1)) + H * (α - 1) := by ring
    _ ≤ α * (H * (α ^ c - 1)) + H * (α - 1) := by gcongr
    _ = H * (α ^ (c + 1) - 1) := by ring

/-- the invariant: before time `s ≤ t`, the current agreement run starts at some `b` with
`b (α - 1) ≤ H (α^{changes} - 1)` -/
lemma invariant (q r t : ℕ) (hq : q % 2 = 1) (hr : r % 2 = 1)
    (hne : ∀ m < t, U^[m] q ≠ U^[m] r) :
    ∀ s ≤ t, ∃ b ≤ s, (∀ m, b ≤ m → m < s → a (U^[m] q) = a (U^[m] r)) ∧
      (b : ℝ) * (Real.logb 2 3 - 1) ≤
        Real.logb 2 (max q r + 1) * (Real.logb 2 3 ^ changes q r s - 1)
  | 0, _ => ⟨0, le_refl 0, fun m h1 h2 => by omega, by simp [changes]⟩
  | s + 1, hs => by
    obtain ⟨b, hb, hag, hineq⟩ := invariant q r t hq hr hne s (by omega)
    by_cases hc : a (U^[s] q) = a (U^[s] r)
    · refine ⟨b, by omega, fun m h1 h2 => ?_, by rw [changes_succ_same q r s hc]; exact hineq⟩
      rcases Nat.lt_succ_iff_lt_or_eq.mp h2 with h | h
      · exact hag m h1 h
      · rw [h]; exact hc
    · refine ⟨s + 1, le_refl _, fun m h1 h2 => by omega, ?_⟩
      have h2 := sep q r b s hq hr hb (hne s (by omega)) hag
      rw [changes_succ_change q r s hc]
      exact le_of_lt (by exact_mod_cast step_real s b (changes q r s) (max q r) h2 (by
        exact_mod_cast hineq))

/-- **Theorem 1 (separation).** If the trajectories of odd `q, r` first meet at time `t ≥ 1`,
then there is at least one exponent change, and
`t (log₂3 - 1) < log₂(max q r + 1) ((log₂3)^d - 1)` with `d` the number of changes. -/
theorem separation (q r t : ℕ) (hq : q % 2 = 1) (hr : r % 2 = 1) (ht : 1 ≤ t)
    (hne : ∀ m < t, U^[m] q ≠ U^[m] r) (heq : U^[t] q = U^[t] r) :
    1 ≤ changes q r t ∧
      (t : ℝ) * (Real.logb 2 3 - 1) <
        Real.logb 2 (max q r + 1) * (Real.logb 2 3 ^ changes q r t - 1) := by
  obtain ⟨s, rfl⟩ : ∃ s, t = s + 1 := ⟨t - 1, by omega⟩
  -- the last step is a change
  have hc : a (U^[s] q) ≠ a (U^[s] r) := by
    intro h
    have hb := branch h
    rw [Function.iterate_succ_apply', Function.iterate_succ_apply'] at heq
    rw [heq, sub_self, mul_zero] at hb
    apply hne s (by omega)
    have : ((U^[s] q : ℕ) : ℤ) = U^[s] r := by linarith
    exact_mod_cast this
  obtain ⟨b, hb, hag, hineq⟩ := invariant q r (s + 1) hq hr hne s (by omega)
  have h2 := sep q r b s hq hr hb (hne s (by omega)) hag
  rw [changes_succ_change q r s hc]
  refine ⟨by omega, ?_⟩
  have := step_real s b (changes q r s) (max q r) h2 (by exact_mod_cast hineq)
  exact_mod_cast this

end T0005

#print axioms T0005.separation
