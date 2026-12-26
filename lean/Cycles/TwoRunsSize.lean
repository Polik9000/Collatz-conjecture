import Mathlib

/-!
# Two-run cycles: size lemmas (T0019)

* `big_b`: `a > b ≥ 2` is impossible by size.
* `b_one`: for `b = 1 < a`, `N² 2^{p+q} < 32 (3^{p+q})²`.
-/

namespace Cycles.TwoRuns

theorem two_mul_three_pow_le_eight_pow {p : ℕ} (hp : 1 ≤ p) : 2 * (3 : ℤ) ^ p ≤ 8 ^ p := by
  induction p with
  | zero => omega
  | succ k ih =>
    rcases Nat.eq_zero_or_pos k with rfl | hk
    · norm_num
    · have := ih hk
      rw [pow_succ, pow_succ]; nlinarith [pow_pos (by norm_num : (0:ℤ) < 3) k]

/-- Case `a > b ≥ 2`: impossible by size alone. -/
theorem big_b {a b p q : ℕ} (hb : 2 ≤ b) (hba : b < a) (hp : 1 ≤ p) (hq : 1 ≤ q) {N : ℤ}
    (hN : N = 2 ^ (a * p) * 2 ^ (b * q) - 3 ^ p * 3 ^ q)
    (hT : (2 ^ a - 3) * N ≤ (2 ^ a - 2 ^ b) * (2 ^ (a * p) - 3 ^ p))
    (hS : (2 ^ b - 3) * N ≤ (2 ^ a - 2 ^ b) * (2 ^ (b * q) - 3 ^ q)) : False := by
  have hW : (8 : ℤ) ≤ 2 ^ a := by
    have := pow_le_pow_right₀ (by norm_num : (1 : ℤ) ≤ 2) (show 3 ≤ a by omega); norm_num at this ⊢; linarith
  have hV : (4 : ℤ) ≤ 2 ^ b := by
    have := pow_le_pow_right₀ (by norm_num : (1 : ℤ) ≤ 2) hb; norm_num at this ⊢; linarith
  have hP8 : (8 : ℤ) ^ p ≤ 2 ^ (a * p) := by rw [pow_mul]; exact pow_le_pow_left₀ (by norm_num) hW p
  have hQ4 : (4 : ℤ) ^ q ≤ 2 ^ (b * q) := by rw [pow_mul]; exact pow_le_pow_left₀ (by norm_num) hV q
  have h34 : (3 : ℤ) ^ q ≤ 4 ^ q := pow_le_pow_left₀ (by norm_num) (by norm_num) q
  have h4q : (4 : ℤ) ≤ 4 ^ q := by
    have := pow_le_pow_right₀ (by norm_num : (1 : ℤ) ≤ 4) hq; simpa using this
  have h38 := two_mul_three_pow_le_eight_pow hp
  have h3p : (0 : ℤ) < 3 ^ p := by positivity
  have h3q : (0 : ℤ) < 3 ^ q := by positivity
  set P : ℤ := 2 ^ (a * p)
  set Q : ℤ := 2 ^ (b * q)
  set W : ℤ := 2 ^ a
  set V : ℤ := 2 ^ b
  have hVW : V < W := pow_lt_pow_right₀ (by norm_num) hba
  -- `2N ≥ PQ`
  have h2N : P * Q ≤ 2 * N := by
    rw [hN]
    have : 2 * (3 ^ p * 3 ^ q) ≤ P * Q := by
      calc 2 * ((3 : ℤ) ^ p * 3 ^ q) = (2 * 3 ^ p) * 3 ^ q := by ring
        _ ≤ 8 ^ p * 4 ^ q := mul_le_mul h38 h34 h3q.le (by positivity)
        _ ≤ P * Q := mul_le_mul hP8 hQ4 (by positivity) (by positivity)
    linarith
  rcases Nat.lt_or_ge p 2 with hp1 | hp2
  · -- `p = 1`: `N ≤ W − V < P`, but `N ≥ PQ/2 ≥ 2P`
    have hp1 : p = 1 := by omega
    subst hp1
    have hP : P = W := by simp [P, W]
    rw [hP, pow_one] at hT
    have hA : (0 : ℤ) < W - 3 := by linarith
    have hNle : N ≤ W - V := by
      by_contra hc; push Not at hc
      have : (W - 3) * (W - V) < (W - 3) * N := mul_lt_mul_of_pos_left hc hA
      nlinarith
    rw [hP] at h2N
    nlinarith
  · -- `p ≥ 2`: `N < 4P`, `V N < 4 W Q`, so `V P Q < 64 W`, i.e. `a(p−1) + b(q+1) < 6`
    have hRp : (0 : ℤ) < 3 ^ p := h3p
    have hN0 : 0 < N := by nlinarith [mul_pos (by positivity : (0:ℤ) < P) (by positivity : (0:ℤ) < Q)]
    have h1 : N < 4 * P := by nlinarith
    have h2 : V * N < 4 * W * Q := by nlinarith
    have hP0 : (0 : ℤ) < P := by positivity
    have hQ0 : (0 : ℤ) < Q := by positivity
    have h5 : V * N * N < 16 * W * (P * Q) := by
      have := mul_lt_mul'' h2 h1 (by positivity) hN0.le
      nlinarith
    have h6 : V * N * N < 32 * W * N := by nlinarith
    have h7 : V * N < 32 * W := by
      by_contra hc; push Not at hc
      nlinarith
    have h3 : V * (P * Q) < 64 * W := by nlinarith
    -- exponents
    have e : V * (P * Q) = 2 ^ (b + a * p + b * q) := by simp only [V, P, Q]; rw [pow_add, pow_add]; ring
    have e2 : (64 : ℤ) * W = 2 ^ (a + 6) := by simp only [W]; rw [pow_add]; norm_num; ring
    rw [e, e2] at h3
    have h4 := (pow_lt_pow_iff_right₀ (by norm_num : (1 : ℤ) < 2)).mp h3
    nlinarith

set_option maxHeartbeats 1000000 in
/-- Case `b = 1 < a`: `N² 2^{p+q} < 32 (3^{p+q})²`. -/
theorem b_one {a p q : ℕ} (ha : 2 ≤ a) (hp : 1 ≤ p) (hq : 1 ≤ q) {N : ℤ}
    (hN : N = 2 ^ (a * p) * 2 ^ q - 3 ^ p * 3 ^ q) (hN0 : 0 < N)
    (hT : (2 ^ a - 3) * N ≤ (2 ^ a - 2) * (2 ^ (a * p) - 3 ^ p))
    (hS : N ≤ (2 ^ a - 2) * (3 ^ q - 2 ^ q)) :
    N ^ 2 * (2 ^ p * 2 ^ q) < 32 * (3 ^ p * 3 ^ q) ^ 2 := by
  have hW4 : (4 : ℤ) ≤ 2 ^ a := by
    have := pow_le_pow_right₀ (by norm_num : (1 : ℤ) ≤ 2) ha; norm_num at this ⊢; linarith
  have hPW : (2 : ℤ) ^ (a * p) = (2 ^ a) ^ p := pow_mul 2 a p
  have hR2 : (2 : ℤ) ^ p ≤ 3 ^ p := pow_le_pow_left₀ (by norm_num) (by norm_num) p
  have hSQ : (3 : ℤ) ^ q ≤ (2 ^ q) ^ 2 := by
    rw [← pow_mul, mul_comm, pow_mul]; exact pow_le_pow_left₀ (by norm_num) (by norm_num) q
  have hQ2 : (2 : ℤ) ≤ 2 ^ q := by
    have := pow_le_pow_right₀ (by norm_num : (1 : ℤ) ≤ 2) hq; simpa using this
  set W : ℤ := 2 ^ a
  set P : ℤ := 2 ^ (a * p)
  set R : ℤ := 3 ^ p
  set Q : ℤ := 2 ^ q
  set S : ℤ := 3 ^ q
  set M : ℤ := R * S with hM
  set E : ℤ := 2 ^ p
  have hP0 : 0 < P := by positivity
  have hR0 : 0 < R := by positivity
  have hS0 : 0 < S := by positivity
  have hM0 : 0 < M := by positivity
  have hE0 : 0 < E := by positivity
  have hNdef : N + M = P * Q := by rw [hN]; ring
  -- `N < 2P` and `N < W S`
  have hT2 : N < 2 * P := by nlinarith
  have hS2 : N < W * S := by nlinarith
  -- `N < M`
  have hNM : N < M := by
    rcases Nat.lt_or_ge q 2 with hq1 | hq2
    · have hq1 : q = 1 := by omega
      have hQ : Q = 2 := by simp [Q, hq1]
      have hS3 : S = 3 := by simp [S, hq1]
      by_contra hc; push Not at hc
      have hP3 : P < 3 * W := by rw [hQ] at hNdef; rw [hS3] at hS2; nlinarith
      rcases Nat.lt_or_ge p 2 with hp1 | hp2
      · have hp1 : p = 1 := by omega
        have hPW' : P = W := by rw [hPW, hp1, pow_one]
        have hR3 : R = 3 := by simp [R, hp1]
        rw [hPW', hR3] at hT
        have hNW : N ≤ W - 2 := by
          by_contra hc'; push Not at hc'
          have : (W - 3) * (W - 2) < (W - 3) * N := mul_lt_mul_of_pos_left hc' (by linarith)
          nlinarith
        have hW7 : W ≤ 7 := by
          rw [hQ, hPW', hM, hR3, hS3] at hNdef; linarith
        have ha2 : a = 2 := by
          by_contra hne
          have : (8 : ℤ) ≤ W := by
            have := pow_le_pow_right₀ (by norm_num : (1 : ℤ) ≤ 2) (show 3 ≤ a by omega)
            norm_num at this ⊢; linarith
          linarith
        have hW : W = 4 := by simp [W, ha2]
        rw [hQ, hPW', hM, hR3, hS3, hW] at hNdef; linarith
      · have : W * W ≤ P := by
          rw [hPW]
          calc W * W = W ^ 2 := by ring
            _ ≤ W ^ p := pow_le_pow_right₀ (by linarith) hp2
        nlinarith
    · have hQ4 : (4 : ℤ) ≤ Q := by
        have := pow_le_pow_right₀ (by norm_num : (1 : ℤ) ≤ 2) hq2; simpa using this
      nlinarith
  by_contra hc; push Not at hc
  -- (1) `N Q < 4 M`
  have hQ0 : 0 < Q := by positivity
  have h1 : N * Q < 4 * M := by
    have := mul_lt_mul_of_pos_right hT2 hQ0
    have e : 2 * P * Q = 2 * (P * Q) := by ring
    linarith
  -- (2) `8 M < N 2^p`
  have h2 : 8 * M < N * E := by
    have hNE : 0 < N * E := mul_pos hN0 hE0
    have e : N ^ 2 * (E * Q) = (N * E) * (N * Q) := by ring
    have h' : (N * E) * (N * Q) < (N * E) * (4 * M) := mul_lt_mul_of_pos_left h1 hNE
    have h'' : M * (8 * M) < M * (N * E) := by nlinarith
    exact lt_of_mul_lt_mul_left h'' hM0.le
  -- (3) `N^p R^p N < 8 R M^{p+1}`
  have h3a : (N * R) ^ p < P * M ^ p := by
    have : N * R < W * M := by rw [hM]; nlinarith
    calc (N * R) ^ p < (W * M) ^ p := pow_lt_pow_left₀ this (by positivity) (by omega)
      _ = P * M ^ p := by rw [mul_pow, ← hPW]
  have hMp : 0 < M ^ p := by positivity
  have h3b : (N * R) ^ p < 2 * R * Q * M ^ p := by
    have hA : (N * R) ^ p * Q < P * Q * M ^ p := by nlinarith
    have hB : P * Q * M ^ p < 2 * M * M ^ p := by rw [← hNdef]; nlinarith
    have hC : 2 * M * M ^ p ≤ 2 * R * Q ^ 2 * M ^ p := by
      rw [hM]; have := mul_le_mul_of_nonneg_left hSQ hR0.le; nlinarith
    have : (N * R) ^ p * Q < (2 * R * Q * M ^ p) * Q := by nlinarith
    exact lt_of_mul_lt_mul_right this hQ0.le
  have h3 : (N * R) ^ p * N < 8 * R * M ^ (p + 1) := by
    have : (N * R) ^ p * N < 2 * R * M ^ p * (N * Q) := by nlinarith
    have h' := mul_lt_mul_of_pos_left h1 (show 0 < 2 * R * M ^ p by positivity)
    have e : 2 * R * M ^ p * (4 * M) = 8 * R * M ^ (p + 1) := by ring
    linarith
  -- (4) `(8M)^{p+1} < (N E)^{p+1}`
  have h4 : (8 * M) ^ (p + 1) < (N * E) ^ (p + 1) := pow_lt_pow_left₀ h2 (by positivity) (by omega)
  -- (5) `8^p R^p < R E^{p+1}`
  have hRp : 0 < R ^ p := by positivity
  have h5 : 8 ^ p * R ^ p < R * E ^ (p + 1) := by
    have hk : (N * E) ^ (p + 1) * R ^ p = ((N * R) ^ p * N) * E ^ (p + 1) := by ring
    have hX : (8 * M) ^ (p + 1) * R ^ p < 8 * R * M ^ (p + 1) * E ^ (p + 1) := by
      calc (8 * M) ^ (p + 1) * R ^ p < (N * E) ^ (p + 1) * R ^ p := mul_lt_mul_of_pos_right h4 hRp
        _ = ((N * R) ^ p * N) * E ^ (p + 1) := hk
        _ < 8 * R * M ^ (p + 1) * E ^ (p + 1) := mul_lt_mul_of_pos_right h3 (by positivity)
    have hX' : (8 * M ^ (p + 1)) * (8 ^ p * R ^ p) < (8 * M ^ (p + 1)) * (R * E ^ (p + 1)) := by
      have e1 : (8 * M) ^ (p + 1) * R ^ p = (8 * M ^ (p + 1)) * (8 ^ p * R ^ p) := by ring
      have e2 : 8 * R * M ^ (p + 1) * E ^ (p + 1) = (8 * M ^ (p + 1)) * (R * E ^ (p + 1)) := by ring
      rw [e1, e2] at hX; exact hX
    exact lt_of_mul_lt_mul_left hX' (by positivity)
  -- (6) but `R E^{p+1} ≤ 8^p R^p`
  obtain ⟨k, rfl⟩ : ∃ k, p = k + 1 := ⟨p - 1, by omega⟩
  have hER : E ≤ R := hR2
  have h6 : R * E ^ (k + 1 + 1) ≤ 8 ^ (k + 1) * R ^ (k + 1) := by
    have hEk : E ^ k ≤ R ^ k := pow_le_pow_left₀ hE0.le hER k
    have hE2 : E ^ 2 ≤ 8 ^ (k + 1) := by
      have : E ^ 2 = 4 ^ (k + 1) := by simp only [E]; rw [← pow_mul, mul_comm, pow_mul]; norm_num
      rw [this]; exact pow_le_pow_left₀ (by norm_num) (by norm_num) _
    calc R * E ^ (k + 1 + 1) = R * E ^ k * E ^ 2 := by ring
      _ ≤ R * R ^ k * 8 ^ (k + 1) := by
        apply mul_le_mul _ hE2 (by positivity) (by positivity)
        exact mul_le_mul_of_nonneg_left hEk hR0.le
      _ = 8 ^ (k + 1) * R ^ (k + 1) := by ring
  linarith


end Cycles.TwoRuns
