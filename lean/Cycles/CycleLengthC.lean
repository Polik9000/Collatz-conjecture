import Cycles.CycleLength

/-!
# T0047: `C`-cycles shorter than `492 531` are trivial, without hypotheses

Marshall's `Collatz.NoNontrivialCycles` (open) says that every positive cycle of
`C n = if n even then n/2 else 3n+1` lies in `{1, 2, 4}`. This file proves the bounded version

`no_short_C_cycle : ∀ x p, 0 < x → 0 < p → p < 492531 → C^[p] x = x → x = 1 ∨ x = 2 ∨ x = 4`

as a closed theorem (the only computation is the kernel-checked `hX33`, T0034). A nontrivial
`C`-cycle through an odd `y` with `u` odd steps and Syracuse exponents `a_0, …, a_{u-1}` has
length `u + (a_0 + ⋯ + a_{u-1})`; `frame33` gives `u ≥ 190 537` and `3^u < 2^{Σ a}` gives
`Σ a ≥ 301 994`.

Test `3x+d`: the bridge (`C_iter_syr`, `Q`, the first-pass argument) holds for every odd `d`;
`d = 1` enters only through `frame33`.
-/

namespace Cycles.CycleLengthC

open Collatz Finset Cycles.MCyc Cycles.RunsOne

/-- Along one Syracuse step of `C`: `C^[j] z = 2^{a+1−j} syr z` for `1 ≤ j ≤ a + 1`,
`a = ν₂(3z+1)`. -/
theorem C_iter_syr {z : ℕ} (hz : z % 2 = 1) :
    ∀ j, 1 ≤ j → j ≤ padicValNat 2 (3 * z + 1) + 1 →
      C^[j] z = 2 ^ (padicValNat 2 (3 * z + 1) + 1 - j) * Collatz.syr z := by
  set a := padicValNat 2 (3 * z + 1) with ha
  have he : 3 * z + 1 = 2 ^ a * Collatz.syr z := three_mul_add_one_eq z
  intro j hj1 hja
  induction j with
  | zero => omega
  | succ j ih =>
    rcases Nat.eq_zero_or_pos j with h0 | hpos
    · subst h0
      show C z = 2 ^ (a + 1 - 1) * Collatz.syr z
      rw [C_odd hz, he, Nat.add_sub_cancel]
    · rw [Function.iterate_succ_apply', ih hpos (by omega)]
      rw [C_even (pow_even (by omega) _)]
      have : 2 ^ (a + 1 - j) = 2 * 2 ^ (a + 1 - (j + 1)) := by
        rw [← pow_succ']; congr 1; omega
      rw [this, mul_assoc, Nat.mul_div_cancel_left _ (by norm_num)]

/-- Position of the `k`-th odd value of the `C`-orbit of `y`. -/
def Q (y k : ℕ) : ℕ := ∑ i ∈ range k, (1 + padicValNat 2 (3 * Collatz.syr^[i] y + 1))

theorem Q_zero (y : ℕ) : Q y 0 = 0 := by simp [Q]

theorem Q_succ (y k : ℕ) :
    Q y (k + 1) = Q y k + (1 + padicValNat 2 (3 * Collatz.syr^[k] y + 1)) := by
  simp [Q, sum_range_succ]

theorem Q_eq (y k : ℕ) : Q y k = k + P y k := by
  rw [Q, P, sum_add_distrib]; simp

theorem C_iter_Q {y : ℕ} (hy : y % 2 = 1) : ∀ k, C^[Q y k] y = Collatz.syr^[k] y := by
  intro k
  induction k with
  | zero => simp [Q_zero]
  | succ k ih =>
    have hk := syr_iter_odd hy k
    rw [Q_succ, add_comm, Function.iterate_add_apply, ih, add_comm 1,
      C_iter_syr hk _ (by omega) le_rfl, Nat.sub_self, pow_zero, one_mul,
      Function.iterate_succ_apply']

/-- **Short `C`-cycles are trivial.** Every positive `C`-cycle of length `p < 492 531` lies in
`{1, 2, 4}`; equivalently, a nontrivial positive `C`-cycle has length at least `492 531`. -/
theorem no_short_C_cycle :
    ∀ x p, 0 < x → 0 < p → p < 492531 → C^[p] x = x → x = 1 ∨ x = 2 ∨ x = 4 := by
  intro x p hx hp hp492 hcyc
  by_contra hnt
  push Not at hnt
  obtain ⟨h1, h2, h4⟩ := hnt
  -- an odd position
  have hodd : ∃ i < p, C^[i] x % 2 = 1 := by
    by_contra hcon
    push Not at hcon
    have key : ∀ j, j ≤ p → C^[j] x * 2 ^ j = x := by
      intro j
      induction j with
      | zero => intro _; simp
      | succ j ih =>
        intro hj
        have hev : C^[j] x % 2 = 0 := by have := hcon j (by omega); omega
        rw [Function.iterate_succ_apply', pow_succ, C_even hev]
        have := Nat.div_mul_cancel (Nat.dvd_of_mod_eq_zero hev)
        calc C^[j] x / 2 * (2 ^ j * 2) = C^[j] x / 2 * 2 * 2 ^ j := by ring
          _ = C^[j] x * 2 ^ j := by rw [this]
          _ = x := ih (by omega)
    have h := key p le_rfl
    rw [hcyc] at h
    have : 1 < 2 ^ p := Nat.one_lt_two_pow hp.ne'
    nlinarith
  obtain ⟨i0, hi0p, hi0⟩ := hodd
  set y := C^[i0] x with hydef
  have hycyc : C^[p] y = y := by
    rw [hydef, ← Function.iterate_add_apply, add_comm, Function.iterate_add_apply, hcyc]
  have hy1 : y ≠ 1 := by
    intro hy1
    have hx' : x = C^[p - i0] y := by
      rw [hydef, ← Function.iterate_add_apply, Nat.sub_add_cancel hi0p.le, hcyc]
    rw [hy1] at hx'
    rcases C_iterate_one_mem (p - i0) with h | h | h
    · exact h1 (hx'.trans h)
    · exact h2 (hx'.trans h)
    · exact h4 (hx'.trans h)
  -- the Syracuse cycle of `y`
  have hQge : ∀ k, k ≤ Q y k := fun k => by rw [Q_eq]; omega
  have hex : ∃ k, p < Q y (k + 1) := ⟨p, by have := hQge (p + 1); omega⟩
  set u := Nat.find hex with hudef
  have hu1 : p < Q y (u + 1) := Nat.find_spec hex
  have hule : Q y u ≤ p := by
    rcases Nat.eq_zero_or_pos u with h | h
    · rw [h, Q_zero]; exact Nat.zero_le _
    · have := Nat.find_min hex (show u - 1 < u by omega)
      push Not at this
      rwa [show u - 1 + 1 = u by omega] at this
  have hQu : Q y u = p := by
    by_contra hne
    have hlt : Q y u < p := lt_of_le_of_ne hule hne
    rw [Q_succ] at hu1
    have hk := syr_iter_odd hi0 u
    have hj := C_iter_syr hk (p - Q y u) (by omega) (by omega)
    have e : C^[p] y = C^[p - Q y u] (Collatz.syr^[u] y) := by
      rw [← C_iter_Q hi0 u, ← Function.iterate_add_apply (f := C) (m := p - Q y u) (n := Q y u),
        Nat.sub_add_cancel hule]
    rw [hycyc, hj] at e
    have := pow_even (e := padicValNat 2 (3 * Collatz.syr^[u] y + 1) + 1 - (p - Q y u))
      (by omega) (Collatz.syr (Collatz.syr^[u] y))
    rw [← e] at this
    omega
  have hu : 0 < u := by
    rcases Nat.eq_zero_or_pos u with h | h
    · rw [h, Q_zero] at hQu; omega
    · exact h
  have hsyr : Collatz.syr^[u] y = y := by rw [← C_iter_Q hi0 u, hQu, hycyc]
  -- the frame: `190537 ≤ v ≤ u`
  obtain ⟨v, hv0, hvu, hvy, hinj⟩ := CycleLength.minimal_period hu hsyr
  have hrec : ∀ k, 3 * Collatz.syr^[k] y + 1 =
      2 ^ padicValNat 2 (3 * Collatz.syr^[k] y + 1) * Collatz.syr^[k + 1] y := by
    intro k
    rw [Function.iterate_succ_apply']
    exact three_mul_add_one_eq _
  have hoddk : ∀ k, Collatz.syr^[k] y % 2 = 1 := syr_iter_odd hi0
  have hfr := NoHX33.frame33 (fun k => Collatz.syr^[k] y)
    (fun k => padicValNat 2 (3 * Collatz.syr^[k] y + 1)) v hv0 hrec
    (fun k => by show Collatz.syr^[k + v] y = Collatz.syr^[k] y
                 rw [Function.iterate_add_apply, hvy])
    hoddk (by simpa using hy1) hinj
  have hv : 190537 ≤ v := hfr.2.1
  -- `3^u < 2^{P y u}`
  have hlt := Cycles.Shift.cyc_three_pow_lt (x := fun k => Collatz.syr^[k] y)
    (a := fun k => padicValNat 2 (3 * Collatz.syr^[k] y + 1)) hu hrec
    (fun k => by show Collatz.syr^[k + u] y = Collatz.syr^[k] y
                 rw [Function.iterate_add_apply, hsyr])
    (fun k => by have := hoddk k; omega) 0
  have hsum : ∑ j ∈ range u, padicValNat 2 (3 * Collatz.syr^[0 + j] y + 1) = P y u := by
    rw [P]; simp only [zero_add]
  rw [hsum] at hlt
  have h3 : 3 ^ 190537 ≤ 3 ^ u := Nat.pow_le_pow_right (by norm_num) (by omega)
  have h5 : 2 ^ 301993 < 2 ^ P y u := lt_of_lt_of_le CycleLength.big_cmp (le_trans h3 hlt.le)
  have h6 := (Nat.pow_lt_pow_iff_right (by norm_num : 1 < 2)).mp h5
  have := Q_eq y u
  omega

/-- The same statement as a length bound. -/
theorem C_cycle_length :
    ∀ x p, 0 < x → 0 < p → C^[p] x = x → x ≠ 1 → x ≠ 2 → x ≠ 4 → 492531 ≤ p := by
  intro x p hx hp hc h1 h2 h4
  by_contra h
  push Not at h
  rcases no_short_C_cycle x p hx hp h hc with e | e | e
  · exact h1 e
  · exact h2 e
  · exact h4 e

end Cycles.CycleLengthC
