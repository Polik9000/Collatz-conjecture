import Cycles.TwoRuns

/-!
# The case `a = b` of the two-run theorem (T0051 follow-up)

`no_two_run_cycle` (T0019) assumes `a ≠ b`. Here the remaining case, a constant exponent word
`a^u`, is closed: `3 y_i + 1 = 2^a y_{i+1}` along a cycle forces `y ≡ 1`, `a = 2`. For `a = 1` the
sequence increases strictly; for `a ≥ 2` it is non-increasing (`4 y' ≤ 3 y + 1`), so it is constant
on a cycle, and then `y ≤ 1`.

`no_le_two_run_syr_cycle`: every Syracuse cycle whose exponent word has at most two runs
(`a^p b^q`, `p + q ≥ 1`) is the trivial cycle `x = 1`.

Test `3x+d`: for `3 y + d = 2^a y'` a constant-run cycle is a fixed point `y = d/(2^a − 3)`. For
`d = 5` there are two: `y = 5` (`a = 2`, `3·5 + 5 = 4·5`) and `y = 1` (`a = 3`, `3 + 5 = 8`), so the
conclusion `y = 1 ∧ a = 2` uses `d = 1` (in `4 y' ≤ 3 y + 1`, i.e. `y' ≤ y`).
-/

namespace Cycles.TwoRuns

/-- **Constant exponent word.** `3 y_i + 1 = 2^a y_{i+1}` for `i < u` and `y_u = y_0 > 0` force
`y_0 = 1` and `a = 2`. -/
theorem no_const_run_cycle {a u : ℕ} (y : ℕ → ℕ) (hy0 : 0 < y 0) (ha : 1 ≤ a) (hu : 1 ≤ u)
    (hw : ∀ i < u, 3 * y i + 1 = 2 ^ a * y (i + 1)) (hcyc : y u = y 0) : y 0 = 1 ∧ a = 2 := by
  rcases Nat.lt_or_ge a 2 with ha1 | ha2
  · -- `a = 1`: strictly increasing
    have hae : a = 1 := by omega
    subst hae
    have hinc : ∀ i, i ≤ u → 1 ≤ i → y 0 < y i := by
      intro i
      induction i with
      | zero => intro _ h; omega
      | succ i ih =>
        intro hi _
        have h := hw i (by omega)
        rw [pow_one] at h
        rcases Nat.eq_zero_or_pos i with h0 | h0
        · subst h0; omega
        · have := ih (by omega) h0; omega
    have := hinc u le_rfl hu
    omega
  · -- `a ≥ 2`: non-increasing
    have h4 : 4 ≤ 2 ^ a := by
      calc 4 = 2 ^ 2 := by norm_num
        _ ≤ 2 ^ a := Nat.pow_le_pow_right (by norm_num) ha2
    have hdec : ∀ i < u, y (i + 1) ≤ y i := by
      intro i hi
      have h := hw i hi
      have : 4 * y (i + 1) ≤ 2 ^ a * y (i + 1) := Nat.mul_le_mul_right _ h4
      omega
    have hmono : ∀ i, i ≤ u → 1 ≤ i → y i ≤ y 1 := by
      intro i
      induction i with
      | zero => intro _ h; omega
      | succ i ih =>
        intro hi _
        rcases Nat.eq_zero_or_pos i with h0 | h0
        · subst h0; exact le_rfl
        · exact le_trans (hdec i (by omega)) (ih (by omega) h0)
    have h1 : y 1 = y 0 := le_antisymm (hdec 0 hu) (hcyc ▸ hmono u le_rfl hu)
    have h := hw 0 hu
    rw [h1] at h
    have : 4 * y 0 ≤ 2 ^ a * y 0 := Nat.mul_le_mul_right _ h4
    have hy1 : y 0 = 1 := by omega
    refine ⟨hy1, ?_⟩
    rw [hy1] at h
    have h2a : 2 ^ a = 2 ^ 2 := by omega
    exact Nat.pow_right_injective (le_refl 2) h2a

/-- **At most two runs (Syracuse form).** If the Syracuse orbit of `x > 0` returns to `x` after
`p + q ≥ 1` steps and the exponents `ν₂(3y + 1)` along it are `a` (`p` times) then `b` (`q` times),
then `x = 1`. -/
theorem no_le_two_run_syr_cycle {x a b p q : ℕ} (hx : 0 < x) (ha : 1 ≤ a) (hb : 1 ≤ b)
    (hpq : 1 ≤ p + q)
    (hw : ∀ i < p + q, 3 * Collatz.syr^[i] x + 1 =
      2 ^ (if i < p then a else b) * Collatz.syr^[i + 1] x)
    (hcyc : Collatz.syr^[p + q] x = x) : x = 1 := by
  -- the exponent word is constant unless `p, q ≥ 1` and `a ≠ b`
  have hconst : ∃ c, 1 ≤ c ∧ ∀ i < p + q,
      3 * Collatz.syr^[i] x + 1 = 2 ^ c * Collatz.syr^[i + 1] x := by
    rcases Nat.eq_zero_or_pos p with hp0 | hp0
    · refine ⟨b, hb, fun i hi => ?_⟩
      have := hw i hi
      simpa [hp0] using this
    rcases Nat.eq_zero_or_pos q with hq0 | hq0
    · refine ⟨a, ha, fun i hi => ?_⟩
      have := hw i hi
      simpa [hq0, show i < p by omega] using this
    have hab : a = b := no_two_run_syr_cycle hx ha hb hp0 hq0 hw hcyc
    subst hab
    refine ⟨a, ha, fun i hi => ?_⟩
    have := hw i hi
    split_ifs at this <;> exact this
  obtain ⟨c, hc, hwc⟩ := hconst
  have := no_const_run_cycle (fun i => Collatz.syr^[i] x) hx hc hpq hwc (by simpa using hcyc)
  simpa using this.1

end Cycles.TwoRuns
