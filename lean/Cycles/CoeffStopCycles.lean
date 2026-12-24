import Cycles.CoeffStop

/-!
# T0050: the coefficient stopping time conjecture and cycles

Marshall's `Collatz.CoefficientStoppingTimeConjecture` reads
`∀ n k, 2 ≤ n → IsFirst T (· < n) n k → IsFirstCoeff n k`: it assumes that the stopping time
`σ(n) = k` exists, so it says nothing about integers with `σ(n) = ∞`, such as the minimum of a cycle.
Terras's conjecture is `κ(n) = σ(n)` for all `n ≥ 2`, including the value `∞`; in the direction not
covered by Marshall's form it reads `IsFirstCoeff n j → IsFirst T (· < n) n j` (`TerrasForm`).

* `coeff_exists_of_cycle`: the minimum `m` of a periodic orbit of `T` other than `{1, 2}` satisfies
  `m ≥ 2` and has a coefficient stopping time `κ(m) ≤ p` (the period), since `2^p m = 3^a m + ρ`
  with `ρ > 0`;
* `no_cycle_of_terrasForm`: Terras's form (for all `κ`) implies that `T` has no periodic orbit other
  than `{1, 2}` (known since Terras 1976; Marshall's form is not used and does not obviously suffice);
* `cycle_min_kappa_gt_3646`: from T0049, the minimum of every periodic orbit other than `{1, 2}`
  has `κ(m) > 3646`: `3^{a_j} ≥ 2^j` for every prefix `j ≤ 3646` of its parity word.

Test `3x+d`: `coeff_exists_of_cycle` holds for `3x+d` (the cycles `5 → 10 → 5` of `3x+5` have
`κ(5) = 2`); `d = 1` enters only through T0049's finite check.
-/

namespace Cycles.CoeffStopCycles

open Collatz

theorem T_one : T 1 = 2 := by decide

theorem T_two : T 2 = 1 := by decide

theorem iter_one_mem : ∀ i, T^[i] 1 = 1 ∨ T^[i] 1 = 2 := by
  intro i
  induction i with
  | zero => left; rfl
  | succ i ih =>
    rw [Function.iterate_succ_apply']
    rcases ih with h | h <;> rw [h]
    · right; exact T_one
    · left; exact T_two

theorem T_pos' {y : ℕ} (hy : 0 < y) : 0 < T y := by
  unfold T; split_ifs <;> omega

theorem iter_pos' {y : ℕ} (hy : 0 < y) : ∀ n, 0 < T^[n] y := by
  intro n
  induction n with
  | zero => exact hy
  | succ n ih => rw [Function.iterate_succ_apply']; exact T_pos' ih

/-- `ρ_k > 0` as soon as one of the first `k` steps is odd. -/
theorem rho_pos (v : ℕ → ℕ) : ∀ k, (∃ j < k, v j = 1) → 0 < rho v k := by
  intro k
  induction k with
  | zero => rintro ⟨j, hj, -⟩; omega
  | succ k ih =>
    rintro ⟨j, hj, hv⟩
    rw [rho]
    split_ifs with h
    · positivity
    · have : j ≠ k := by rintro rfl; exact h hv
      exact ih ⟨j, by omega, hv⟩

/-- **Terras's form** of the conjecture, for `κ(n) ≤ J` (`J = ⊤` is encoded by `∀ J`). -/
def TerrasForm (J : ℕ) : Prop :=
  ∀ n j, 2 ≤ n → j ≤ J → IsFirstCoeff n j → IsFirst T (· < n) n j

/-- **The minimum of a nontrivial periodic orbit has a coefficient stopping time.** -/
theorem coeff_exists_of_cycle {x p : ℕ} (hx : 0 < x) (hp : 0 < p) (hcyc : T^[p] x = x)
    (h1 : x ≠ 1) (h2 : x ≠ 2) :
    ∃ i0 < p, ∃ m, m = T^[i0] x ∧ (∀ i, m ≤ T^[i] x) ∧ 2 ≤ m ∧ (∀ i, m ≤ T^[i] m) ∧
      ∃ j, 1 ≤ j ∧ j ≤ p ∧ IsFirstCoeff m j := by
  have hper : Function.IsPeriodicPt T p x := hcyc
  obtain ⟨i0, hi0, hmin⟩ := Finset.exists_min_image (Finset.range p) (fun i => T^[i] x)
    (Finset.nonempty_range_iff.mpr hp.ne')
  set m := T^[i0] x with hm
  have hall : ∀ i, m ≤ T^[i] x := fun i => by
    rw [← hper.iterate_mod_apply i]
    exact hmin _ (Finset.mem_range.mpr (Nat.mod_lt _ hp))
  have hmi : ∀ i, T^[i] m = T^[i + i0] x := fun i => by
    rw [hm, ← Function.iterate_add_apply]
  have hback : T^[p - i0 % p] m = T^[p * (i0 / p + 1)] x := by
    rw [hmi]
    congr 1
    have h1' := Nat.div_add_mod i0 p
    have h2' := Nat.mod_lt i0 hp
    rw [Nat.mul_add, Nat.mul_one]
    omega
  have hxback : T^[p - i0 % p] m = x := by
    rw [hback]
    exact (hper.mul_const (i0 / p + 1)).eq
  have hm0 : 0 < m := iter_pos' hx i0
  have hm2 : 2 ≤ m := by
    by_contra hlt
    have hm1 : m = 1 := by omega
    rw [hm1] at hxback
    rcases iter_one_mem (p - i0 % p) with h | h <;> rw [h] at hxback
    · exact h1 hxback.symm
    · exact h2 hxback.symm
  refine ⟨i0, Finset.mem_range.mp hi0, m, rfl, hall, hm2, fun i => by rw [hmi]; exact hall _, ?_⟩
  -- `2^p m = 3^a m + ρ` with `ρ > 0`
  have hmp : T^[p] m = m := by
    rw [hmi, Nat.add_comm, Function.iterate_add_apply, hcyc]
  have haff := affine_form m p
  rw [hmp] at haff
  have hodd : ∃ j < p, T^[j] m % 2 = 1 := by
    by_contra hno
    push Not at hno
    -- all steps even: `T^[j] m = m / 2^j`, so `T^[p] m < m`
    have hhalf : ∀ j, j ≤ p → 2 ^ j * T^[j] m ≤ m := by
      intro j
      induction j with
      | zero => intro _; simp
      | succ j ih =>
        intro hj
        have ih' := ih (by omega)
        have hev : T^[j] m % 2 = 0 := by have := hno j (by omega); omega
        have hy : 2 * (T^[j] m / 2) = T^[j] m := Nat.mul_div_cancel' (Nat.dvd_of_mod_eq_zero hev)
        rw [Function.iterate_succ_apply', T_even hev, pow_succ, mul_assoc, hy]
        exact ih'
    have := hhalf p le_rfl
    rw [hmp] at this
    have : 2 ^ 1 ≤ 2 ^ p := Nat.pow_le_pow_right (by norm_num) hp
    nlinarith
  have hρ := rho_pos (fun j => T^[j] m % 2) p hodd
  have hlt : 3 ^ oddCount T m p < 2 ^ p := by
    by_contra hge
    push Not at hge
    have : 2 ^ p * m ≤ 3 ^ oddCount T m p * m := Nat.mul_le_mul_right m hge
    omega
  classical
  have hex : ∃ j, 3 ^ oddCount T m j < 2 ^ j := ⟨p, hlt⟩
  refine ⟨Nat.find hex, ?_, Nat.find_min' hex hlt, Nat.find_spec hex,
    fun j hj => Nat.find_min hex hj⟩
  by_contra h0
  have e : Nat.find hex = 0 := by omega
  have := Nat.find_spec hex
  rw [e] at this
  simp [oddCount] at this

/-- **Terras's form excludes cycles.** If `κ(n) = j ≤ J` always forces `σ(n) = j`, then every
periodic orbit of `T` other than `{1, 2}` has period `> J`; with `J` unbounded there are none. -/
theorem no_cycle_of_terrasForm {J : ℕ} (hT : TerrasForm J) {x p : ℕ} (hx : 0 < x) (hp : 0 < p)
    (hcyc : T^[p] x = x) (hpJ : p ≤ J) : x = 1 ∨ x = 2 := by
  by_contra hne
  push Not at hne
  obtain ⟨-, -, m, -, -, hm2, hmin, j, -, hjp, hj⟩ := coeff_exists_of_cycle hx hp hcyc hne.1 hne.2
  have := (hT m j hm2 (by omega) hj).1
  exact absurd (hmin j) (by simp only at this; omega)

theorem no_cycle_of_terrasForm_all (hT : ∀ J, TerrasForm J) :
    ∀ x p, 0 < x → 0 < p → T^[p] x = x → x = 1 ∨ x = 2 :=
  fun _ p hx hp hcyc => no_cycle_of_terrasForm (hT p) hx hp hcyc le_rfl

theorem terrasForm_3646 : TerrasForm 3646 := Cycles.CoeffStop.coeff_stop_kappa_3646

/-- **The minimum of every nontrivial cycle has `κ > 3646`** (from T0049): every prefix of length
`j ≤ 3646` of its parity word has `3^{a_j} ≥ 2^j`. -/
theorem cycle_min_kappa_gt_3646 {x p : ℕ} (hx : 0 < x) (hp : 0 < p) (hcyc : T^[p] x = x)
    (h1 : x ≠ 1) (h2 : x ≠ 2) :
    ∃ i0 < p, ∃ m, m = T^[i0] x ∧ (∀ i, m ≤ T^[i] x) ∧ 2 ≤ m ∧
      ∀ j ≤ 3646, 2 ^ j ≤ 3 ^ oddCount T m j := by
  obtain ⟨i0, hi0, m, hmx, hallx, hm2, hmin, -⟩ := coeff_exists_of_cycle hx hp hcyc h1 h2
  refine ⟨i0, hi0, m, hmx, hallx, hm2, fun j hj => ?_⟩
  by_contra hlt
  push Not at hlt
  classical
  have hex : ∃ j, 3 ^ oddCount T m j < 2 ^ j := ⟨j, hlt⟩
  have hf : IsFirstCoeff m (Nat.find hex) :=
    ⟨Nat.find_spec hex, fun i hi => Nat.find_min hex hi⟩
  have h3 := (terrasForm_3646 m (Nat.find hex) hm2
    (le_trans (Nat.find_min' hex hlt) hj) hf).1
  have h4 := hmin (Nat.find hex)
  simp only at h3
  omega

end Cycles.CoeffStopCycles
