import Cycles.NoHX33
import Cycles.BlockChristoffelSize
import Collatz.HercherMinima

/-!
# No `m`-cycle with `m ≤ 29`, without any hypothesis (T0040)

`Collatz.numLocalMin x p` (Marshall's `Statements.lean`) counts the local minima of the `T`-cycle
through `x` of length `p`: odd elements whose cyclic predecessor is even. This file proves

`no_29_cycle : ∀ x p, 0 < x → 0 < p → T^[p] x = x → x ≠ 1 → x ≠ 2 → 30 ≤ numLocalMin x p`,

the statement of `Collatz.HercherTheorem` with `30` in place of `92`, as a closed theorem: the only
computation is the kernel-checked `hX33` (T0034). It closes the step `c ≤ m` of the manuscript
(runs of the letter `1` versus local minima), which was not formalised before.

Proof. Rotate the cycle to an odd element `y`. Along a Syracuse step `z ↦ syr z` with exponent
`a = ν₂(3z+1)`, the `T`-orbit is `z, 2^{a-1} syr z, …, 2 syr z, syr z` (`T_iter_syr`), so the odd
positions of the `T`-cycle are the partial sums `P k = a_0 + … + a_{k-1}`, and `P u = p` for some
`u` (`syr^[u] y = y`). A run of the letter `1` starting at `k` has `a_{k-1} ≥ 2`, so the position
`P k − 1` is even and `P k` is a local minimum: `runsOfOne a u ≤ numLocalMin y p`. Then
`NoHX33.no_syr_cycle_le_29_runs` gives `30 ≤ runsOfOne a u`.

Test `3x+d`: `d = 1` enters only through `hX33` (via `no_syr_cycle_le_29_runs`); the bridge between
`T`-cycles and Syracuse cycles holds for every odd `d`. For `d = 5` the cycle `19 → 31 → 49 → 76 →
38 → 19` of `T_5` has one local minimum.
-/

namespace Cycles.MCyc

open Collatz Finset Cycles.RunsOne Cycles.BlockChristoffel

theorem nu_pos {z : ℕ} (hz : z % 2 = 1) : 1 ≤ padicValNat 2 (3 * z + 1) :=
  one_le_padicValNat_of_dvd (by omega) (by omega)

theorem pow_even {e : ℕ} (he : 1 ≤ e) (s : ℕ) : (2 ^ e * s) % 2 = 0 := by
  have : 2 ^ e = 2 * 2 ^ (e - 1) := by rw [← pow_succ']; congr 1; omega
  rw [this, mul_assoc]; exact Nat.mul_mod_right 2 _

/-- Along one Syracuse step: `T^[j] z = 2^{a−j} syr z` for `1 ≤ j ≤ a = ν₂(3z+1)`. -/
theorem T_iter_syr {z : ℕ} (hz : z % 2 = 1) :
    ∀ j, 1 ≤ j → j ≤ padicValNat 2 (3 * z + 1) →
      T^[j] z = 2 ^ (padicValNat 2 (3 * z + 1) - j) * Collatz.syr z := by
  set a := padicValNat 2 (3 * z + 1) with ha
  have he : 3 * z + 1 = 2 ^ a * Collatz.syr z := three_mul_add_one_eq z
  intro j hj1 hja
  induction j with
  | zero => omega
  | succ j ih =>
    rcases Nat.eq_zero_or_pos j with h0 | hpos
    · subst h0
      show T z = 2 ^ (a - 1) * Collatz.syr z
      unfold T
      rw [if_neg (by omega), he]
      have : 2 ^ a = 2 * 2 ^ (a - 1) := by rw [← pow_succ']; congr 1; omega
      rw [this, mul_assoc, Nat.mul_div_cancel_left _ (by norm_num)]
    · rw [Function.iterate_succ_apply', ih hpos (by omega)]
      unfold T
      rw [if_pos (pow_even (by omega) _)]
      have : 2 ^ (a - j) = 2 * 2 ^ (a - (j + 1)) := by rw [← pow_succ']; congr 1; omega
      rw [this, mul_assoc, Nat.mul_div_cancel_left _ (by norm_num)]

theorem syr_iter_odd {y : ℕ} (hy : y % 2 = 1) (k : ℕ) : Collatz.syr^[k] y % 2 = 1 := by
  rcases k with _ | k
  · simpa using hy
  · rw [Function.iterate_succ_apply']; exact Cycles.TwoRuns.syr_odd _

/-- Position of the `k`-th odd value of the `T`-orbit of `y`. -/
def P (y k : ℕ) : ℕ := ∑ i ∈ range k, padicValNat 2 (3 * Collatz.syr^[i] y + 1)

theorem P_zero (y : ℕ) : P y 0 = 0 := by simp [P]

theorem P_succ (y k : ℕ) : P y (k + 1) = P y k + padicValNat 2 (3 * Collatz.syr^[k] y + 1) := by
  simp [P, sum_range_succ]

theorem T_iter_P {y : ℕ} (hy : y % 2 = 1) : ∀ k, T^[P y k] y = Collatz.syr^[k] y := by
  intro k
  induction k with
  | zero => simp [P_zero]
  | succ k ih =>
    have hk := syr_iter_odd hy k
    rw [P_succ, add_comm, Function.iterate_add_apply, ih,
      T_iter_syr hk _ (nu_pos hk) le_rfl, Nat.sub_self, pow_zero, one_mul,
      Function.iterate_succ_apply']

theorem P_strict {y : ℕ} (hy : y % 2 = 1) : StrictMono (P y) := by
  apply strictMono_nat_of_lt_succ
  intro k
  rw [P_succ]
  have := nu_pos (syr_iter_odd hy k)
  omega

/-- **No `m`-cycle with `m ≤ 29`.** Every nontrivial positive `T`-cycle has at least 30 local
minima. No hypothesis: the verification of `n ≤ 2^33` is checked in the kernel (T0034). -/
theorem no_29_cycle :
    ∀ x p, 0 < x → 0 < p → T^[p] x = x → x ≠ 1 → x ≠ 2 → 30 ≤ numLocalMin x p := by
  intro x p hx hp hcyc h1 h2
  -- an odd position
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
  -- the Syracuse cycle of `y`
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
  have hruns := NoHX33.no_syr_cycle_le_29_runs hi0 hy1 hu hsyr
  -- runs of the letter `1` inject into the local minima
  set a : ℕ → ℕ := fun k => padicValNat 2 (3 * Collatz.syr^[k] y + 1) with hadef
  have hPadd : ∀ j, P y (j + u) = P y j + p := by
    intro j
    rw [← hPu, P, P, P, add_comm j u, sum_range_add, add_comm (∑ i ∈ range u, _)]
    congr 1
    apply sum_congr rfl
    intro i _
    rw [add_comm u i, Function.iterate_add_apply, hsyr]
  have hle : runsOfOne a u ≤ numLocalMin y p := by
    unfold runsOfOne numLocalMin
    apply card_le_card_of_injOn (P y)
    · intro j hj
      simp only [coe_filter, Set.mem_ofPred_eq, mem_range] at hj ⊢
      obtain ⟨hju, -, ha2⟩ := hj
      refine ⟨by rw [← hPu]; exact P_strict hi0 hju, by rw [T_iter_P hi0]; exact syr_iter_odd hi0 j,
        ?_⟩
      set k' := j + u - 1 with hk'
      have hk'1 : k' + 1 = j + u := by omega
      have hP1 := P_succ y k'
      rw [hk'1, hPadd] at hP1
      have hak : 2 ≤ a k' := ha2
      have hpos : P y j + p - 1 = (a k' - 1) + P y k' := by
        simp only [hadef] at hak ⊢; omega
      rw [hpos, Function.iterate_add_apply, T_iter_P hi0,
        T_iter_syr (syr_iter_odd hi0 k') _ (by simp only [hadef] at hak; omega) (by omega)]
      exact pow_even (by simp only [hadef] at hak; omega) _
    · intro i _ j _ hij
      exact (P_strict hi0).injective hij
  have hrot := numLocalMin_rotate hp hcyc i0
  rw [← hydef] at hrot
  omega

/-- **Steiner's theorem (1977), all `k, l`, without any hypothesis.** The only circuit (`k` odd
steps followed by `l` even steps) is the trivial one. A circuit has one local minimum, and
`no_29_cycle` gives at least 30 for a nontrivial cycle. Marshall's `Steiner.lean` proves the case
`k, l < 80` and states the full theorem as `Collatz.SteinerTheorem`. -/
theorem steiner : SteinerTheorem := by
  intro x k l hc
  obtain ⟨hk, hl, hodd, hev, hcyc⟩ := hc
  have hx1 : x % 2 = 1 := by simpa using hodd 0 hk
  by_contra hne
  have h30 := no_29_cycle x (l + k) (by omega) (by omega) hcyc hne (by omega)
  have hle : numLocalMin x (l + k) ≤ 1 := by
    unfold numLocalMin
    calc ((range (l + k)).filter
          (fun i => T^[i] x % 2 = 1 ∧ T^[i + (l + k) - 1] x % 2 = 0)).card
        ≤ ({0} : Finset ℕ).card := by
          apply card_le_card
          intro i hi
          simp only [mem_filter, mem_range] at hi
          simp only [mem_singleton]
          obtain ⟨hil, hio, hpe⟩ := hi
          by_contra hi0
          rcases Nat.lt_or_ge i k with hik | hik
          · have e : T^[i + (l + k) - 1] x = T^[i - 1] x := by
              rw [show i + (l + k) - 1 = (i - 1) + (l + k) by omega, Function.iterate_add_apply,
                hcyc]
            rw [e] at hpe
            have := hodd (i - 1) (by omega)
            omega
          · have := hev (i - k) (by omega)
            rw [Nat.sub_add_cancel hik] at this
            omega
      _ = 1 := by simp
  omega

end Cycles.MCyc
