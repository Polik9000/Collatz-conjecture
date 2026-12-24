import Cycles.MCycle29
import Cycles.BlockUCore

/-!
# T0046: cycle length without hypotheses

A nontrivial positive `T`-cycle has length `p ≥ 301 994` and contains at least `190 537`
distinct odd numbers. The only computation is `hX33` (all `n ≤ 2^33` reach `1`, checked by the
kernel, T0034); the bound on the number of odd steps is the frame `frame33` (Lemma M and a Farey
chain), the length bound is `3^u < 2^p` for a cycle with `u` odd steps.

For comparison: Eliahou (1993) has length `≥ 17 087 915` (Collatz steps) from the computational
bound `x_min > 2^40`; this is weaker but uses no external computation.
-/

namespace Cycles.CycleLength

open Collatz Finset Cycles.MCyc Cycles.RunsOne

/-- From a `T`-cycle to its Syracuse cycle (the first part of `MCyc.no_29_cycle`). -/
theorem syr_cycle_of_T_cycle {x p : ℕ} (hx : 0 < x) (hp : 0 < p) (hcyc : T^[p] x = x) (h1 : x ≠ 1)
    (h2 : x ≠ 2) : ∃ i0 < p, T^[i0] x % 2 = 1 ∧ T^[i0] x ≠ 1 ∧
      ∃ u, 0 < u ∧ P (T^[i0] x) u = p ∧ Collatz.syr^[u] (T^[i0] x) = T^[i0] x := by
  have hodd : ∃ i < p, T^[i] x % 2 = 1 := by
    by_contra hcon
    push Not at hcon
    have key : ∀ j, j ≤ p → T^[j] x * 2 ^ j = x := by
      intro j
      induction j with
      | zero => intro _; simp
      | succ j ih =>
        intro hj
        have hev : T^[j] x % 2 = 0 := by have := hcon j (by omega); omega
        rw [Function.iterate_succ_apply', pow_succ]
        have hT : T (T^[j] x) = T^[j] x / 2 := by
          generalize T^[j] x = m at hev
          unfold T; rw [if_pos hev]
        rw [hT]
        have := Nat.div_mul_cancel (Nat.dvd_of_mod_eq_zero hev)
        calc T^[j] x / 2 * (2 ^ j * 2) = T^[j] x / 2 * 2 * 2 ^ j := by ring
          _ = T^[j] x * 2 ^ j := by rw [this]
          _ = x := ih (by omega)
    have h := key p le_rfl
    rw [hcyc] at h
    have : 1 < 2 ^ p := Nat.one_lt_two_pow hp.ne'
    nlinarith
  obtain ⟨i0, hi0p, hi0⟩ := hodd
  set y := T^[i0] x with hydef
  have hycyc : T^[p] y = y := by
    rw [hydef, ← Function.iterate_add_apply, add_comm, Function.iterate_add_apply, hcyc]
  have hy1 : y ≠ 1 := by
    intro hy1
    have hx' : x = T^[p - i0] y := by
      rw [hydef, ← Function.iterate_add_apply, Nat.sub_add_cancel hi0p.le, hcyc]
    have h12 : ∀ j, T^[j] 1 = 1 ∨ T^[j] 1 = 2 := by
      intro j
      induction j with
      | zero => left; rfl
      | succ j ih =>
        rw [Function.iterate_succ_apply']
        rcases ih with h | h <;> rw [h] <;> decide
    rw [hy1] at hx'
    rcases h12 (p - i0) with h | h
    · exact h1 (hx'.trans h)
    · exact h2 (hx'.trans h)
  have hPge : ∀ k, k ≤ P y k := by
    intro k
    induction k with
    | zero => simp [P_zero]
    | succ k ih => rw [P_succ]; have := nu_pos (syr_iter_odd hi0 k); omega
  have hex : ∃ k, p < P y (k + 1) := ⟨p, by have := hPge (p + 1); omega⟩
  set u := Nat.find hex with hudef
  have hu1 : p < P y (u + 1) := Nat.find_spec hex
  have hule : P y u ≤ p := by
    rcases Nat.eq_zero_or_pos u with h | h
    · rw [h, P_zero]; exact Nat.zero_le _
    · have := Nat.find_min hex (show u - 1 < u by omega)
      push Not at this
      rwa [show u - 1 + 1 = u by omega] at this
  have hPu : P y u = p := by
    by_contra hne
    have hlt : P y u < p := lt_of_le_of_ne hule hne
    rw [P_succ] at hu1
    have hk := syr_iter_odd hi0 u
    have hj := T_iter_syr hk (p - P y u) (by omega) (by omega)
    have e : T^[p] y = T^[p - P y u] (Collatz.syr^[u] y) := by
      rw [← T_iter_P hi0 u, ← Function.iterate_add_apply (f := T) (m := p - P y u) (n := P y u),
        Nat.sub_add_cancel hule]
    rw [hycyc, hj] at e
    have := pow_even (e := padicValNat 2 (3 * Collatz.syr^[u] y + 1) - (p - P y u)) (by omega)
      (Collatz.syr (Collatz.syr^[u] y))
    rw [← e] at this
    omega
  have hu : 0 < u := by
    rcases Nat.eq_zero_or_pos u with h | h
    · rw [h, P_zero] at hPu; omega
    · exact h
  have hsyr : Collatz.syr^[u] y = y := by rw [← T_iter_P hi0 u, hPu, hycyc]
  exact ⟨i0, hi0p, hi0, hy1, u, hu, hPu, hsyr⟩

/-- The minimal Syracuse period of a Syracuse-periodic odd `y` gives distinct values. -/
theorem minimal_period {y u : ℕ} (hu : 0 < u) (hsyr : Collatz.syr^[u] y = y) :
    ∃ v, 0 < v ∧ v ≤ u ∧ Collatz.syr^[v] y = y ∧
      ∀ i j, i < v → j < v → Collatz.syr^[i] y = Collatz.syr^[j] y → i = j := by
  classical
  have hex : ∃ v, 0 < v ∧ Collatz.syr^[v] y = y := ⟨u, hu, hsyr⟩
  set v := Nat.find hex with hv
  obtain ⟨hv0, hvy⟩ := Nat.find_spec hex
  refine ⟨v, hv0, Nat.find_min' hex ⟨hu, hsyr⟩, hvy, ?_⟩
  have key : ∀ i j, i < j → j < v → Collatz.syr^[i] y = Collatz.syr^[j] y → False := by
    intro i j hij hjv he
    have hmin := Nat.find_min hex (show v - j + i < v by omega)
    apply hmin
    refine ⟨by omega, ?_⟩
    calc Collatz.syr^[v - j + i] y = Collatz.syr^[v - j] (Collatz.syr^[i] y) := by
          rw [← Function.iterate_add_apply]
      _ = Collatz.syr^[v - j] (Collatz.syr^[j] y) := by rw [he]
      _ = Collatz.syr^[v] y := by rw [← Function.iterate_add_apply, Nat.sub_add_cancel hjv.le]
      _ = y := hvy
  intro i j hi hj he
  rcases lt_trichotomy i j with h | h | h
  · exact (key i j h hj he).elim
  · exact h
  · exact (key j i h hi he.symm).elim

/-- `2^301993 < 3^190537`. -/
theorem big_cmp : 2 ^ 301993 < 3 ^ 190537 := by decide +kernel

/-- **Cycle length without hypotheses.** A nontrivial positive `T`-cycle has length at least
`301 994` and contains at least `190 537` distinct odd numbers. -/
theorem cycle_length :
    ∀ x p, 0 < x → 0 < p → T^[p] x = x → x ≠ 1 → x ≠ 2 →
      301994 ≤ p ∧
        190537 ≤ (((range p).image (fun i => T^[i] x)).filter (fun m => m % 2 = 1)).card := by
  intro x p hx hp hcyc h1 h2
  obtain ⟨i0, hi0p, hi0, hy1, u, hu, hPu, hsyr⟩ := syr_cycle_of_T_cycle hx hp hcyc h1 h2
  set y := T^[i0] x with hydef
  obtain ⟨v, hv0, hvu, hvy, hinj⟩ := minimal_period hu hsyr
  -- the frame: `190537 ≤ v`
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
  refine ⟨?_, ?_⟩
  · -- `3^u < 2^p`
    have hlt := Cycles.Shift.cyc_three_pow_lt (x := fun k => Collatz.syr^[k] y)
      (a := fun k => padicValNat 2 (3 * Collatz.syr^[k] y + 1)) hu hrec
      (fun k => by show Collatz.syr^[k + u] y = Collatz.syr^[k] y
                   rw [Function.iterate_add_apply, hsyr])
      (fun k => by have := hoddk k; omega) 0
    have hsum : ∑ j ∈ range u, padicValNat 2 (3 * Collatz.syr^[0 + j] y + 1) = p := by
      rw [← hPu, P]; simp only [zero_add]
    rw [hsum] at hlt
    have h3 : 3 ^ 190537 ≤ 3 ^ u := Nat.pow_le_pow_right (by norm_num) (by omega)
    have h4 : 2 ^ 301993 < 2 ^ p := lt_of_lt_of_le big_cmp (le_trans h3 hlt.le)
    have := (Nat.pow_lt_pow_iff_right (by norm_num : 1 < 2)).mp h4
    omega
  · -- the values `syr^[k] y`, `k < v`, are distinct odd elements of the cycle
    have hmem : ∀ k < v, Collatz.syr^[k] y ∈
        ((range p).image (fun i => T^[i] x)).filter (fun m => m % 2 = 1) := by
      intro k hk
      rw [mem_filter, mem_image]
      refine ⟨⟨(i0 + P y k) % p, mem_range.mpr (Nat.mod_lt _ hp), ?_⟩, hoddk k⟩
      have hper : ∀ n, T^[n] x = T^[n % p] x := by
        intro n
        conv_lhs => rw [← Nat.mod_add_div n p]
        rw [Function.iterate_add_apply]
        congr 1
        induction n / p with
        | zero => simp
        | succ q ih => rw [Nat.mul_succ, Function.iterate_add_apply, hcyc, ih]
      rw [← hper, add_comm, Function.iterate_add_apply, ← hydef, T_iter_P hi0]
    calc 190537 ≤ v := hv
      _ = ((range v).image (fun k => Collatz.syr^[k] y)).card := by
          rw [card_image_of_injOn (fun i hi j hj he => hinj i j (mem_range.mp hi)
            (mem_range.mp hj) he), card_range]
      _ ≤ _ := card_le_card (fun m hm => by
          obtain ⟨k, hk, rfl⟩ := mem_image.mp hm
          exact hmem k (mem_range.mp hk))

end Cycles.CycleLength
