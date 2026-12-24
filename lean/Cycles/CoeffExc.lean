import Cycles.CoeffStopCycles

/-!
# T0052: Marshall's form versus Terras's form of the coefficient stopping time conjecture

Call `n` an **exception** (`Exc n`) if `n ≥ 2` has a coefficient stopping time `κ(n) = k`
(`IsFirstCoeff n k`) but `T^k n ≥ n`. This file proves, with no hypothesis:

* `terras_iff`: Terras's form (`κ(n) = j ⇒ σ(n) = j`, for every `j`) holds **iff there is no
  exception**;
* `marshall_iff`: Marshall's `Collatz.CoefficientStoppingTimeConjecture` (`σ(n) = k < ∞ ⇒
  κ(n) = k`) holds **iff every exception has `σ = ∞`**, i.e. its orbit never drops below it;
* `exc_bound`: an exception with `κ(n) = k`, `a = a_k` satisfies `3 n (2^k − 3^a) ≤ a 3^a`
  (the Terras bound of T0049);
* `cycle_min_exc`: the minimum of every nontrivial cycle is an exception;
* `marshall_cycle_unique_exc`: under Marshall's form, the minimum is the **only** exception on the
  cycle.

So the gap between the two forms is exactly the question whether an exception can have `σ = ∞`, and
Marshall's form alone constrains a hypothetical cycle only through its non-minimal elements.
Nothing here excludes a cycle. Test `3x+d`: every statement holds verbatim for `3x+d` (pure
logic on `κ`, `σ` and the affine form); `d = 1` enters only through the finite checks of T0049.
-/

namespace Cycles.CoeffExc

open Collatz Cycles.CoeffStopCycles

/-- `n ≥ 2` has a coefficient stopping time `k` but does not drop at time `k`. -/
def Exc (n : ℕ) : Prop := 2 ≤ n ∧ ∃ k, IsFirstCoeff n k ∧ n ≤ T^[k] n

/-- `σ(n) = ∞`: the orbit of `n` never drops below `n`. -/
def NoDrop (n : ℕ) : Prop := ∀ k, n ≤ T^[k] n

theorem coeff_unique {n j k : ℕ} (hj : IsFirstCoeff n j) (hk : IsFirstCoeff n k) : j = k := by
  rcases lt_trichotomy j k with h | h | h
  · exact absurd hj.1 (hk.2 j h)
  · exact h
  · exact absurd hk.1 (hj.2 k h)

/-- A drop at the coefficient stopping time is the first drop. -/
theorem first_of_drop {n j : ℕ} (hj : IsFirstCoeff n j) (hlt : T^[j] n < n) :
    IsFirst T (· < n) n j := by
  refine ⟨hlt, fun i hi hlt' => ?_⟩
  have h1 := three_pow_mul_le n i
  have h2 : 2 ^ i * T^[i] n < 2 ^ i * n := Nat.mul_lt_mul_of_pos_left hlt' (by positivity)
  exact hj.2 i hi (Nat.lt_of_mul_lt_mul_right (a := n) (by linarith))

/-- **Terras's form ⟺ no exception.** -/
theorem terras_iff : (∀ J, TerrasForm J) ↔ ∀ n, ¬ Exc n := by
  constructor
  · rintro hT n ⟨hn, k, hk, hge⟩
    exact absurd (hT k n k hn le_rfl hk).1 (Nat.not_lt.mpr hge)
  · intro hV J n j hn _ hj
    have hlt : T^[j] n < n := by
      by_contra h
      push Not at h
      exact hV n ⟨hn, j, hj, h⟩
    exact first_of_drop hj hlt

/-- **Marshall's form ⟺ every exception has `σ = ∞`.** -/
theorem marshall_iff : CoefficientStoppingTimeConjecture ↔ ∀ n, Exc n → NoDrop n := by
  constructor
  · rintro hM n ⟨hn, k, hk, hge⟩ i
    by_contra hlt
    push Not at hlt
    classical
    have hex : ∃ i, T^[i] n < n := ⟨i, hlt⟩
    have hs : IsFirst T (· < n) n (Nat.find hex) :=
      ⟨Nat.find_spec hex, fun j hj => Nat.find_min hex hj⟩
    have he := coeff_unique (hM n _ hn hs) hk
    have := hs.1
    rw [he] at this
    exact absurd this (Nat.not_lt.mpr hge)
  · intro hV n k hn hs
    obtain ⟨j, hjk, hj⟩ := coeff_le_stoppingTime hs
    rcases Nat.eq_or_lt_of_le hjk with h | h
    · rw [← h]; exact hj
    · have hge : n ≤ T^[j] n := Nat.le_of_not_lt (hs.2 j h)
      exact absurd hs.1 (Nat.not_lt.mpr (hV n ⟨hn, j, hj, hge⟩ k))

/-- **Exceptions are small** (Terras's bound, T0049): `3 n (2^k − 3^a) ≤ a 3^a`. -/
theorem exc_bound {n k : ℕ} (hk : IsFirstCoeff n k) (hge : n ≤ T^[k] n) :
    3 * n * (2 ^ k - 3 ^ oddCount T n k) ≤ oddCount T n k * 3 ^ oddCount T n k := by
  by_contra h
  push Not at h
  have := Cycles.CoeffStop.descent_of_large hk h
  omega

/-- **The minimum of a nontrivial cycle is an exception** (no hypothesis). -/
theorem cycle_min_exc {x p : ℕ} (hx : 0 < x) (hp : 0 < p) (hcyc : T^[p] x = x)
    (h1 : x ≠ 1) (h2 : x ≠ 2) :
    ∃ i0 < p, ∃ m, m = T^[i0] x ∧ (∀ i, m ≤ T^[i] x) ∧ Exc m := by
  obtain ⟨i0, hi0, m, hmx, hall, hm2, hmin, j, -, -, hj⟩ := coeff_exists_of_cycle hx hp hcyc h1 h2
  exact ⟨i0, hi0, m, hmx, hall, hm2, j, hj, hmin j⟩

/-- Every point of a periodic orbit reaches every other point. -/
theorem cycle_reaches {x p : ℕ} (hp : 0 < p) (hcyc : T^[p] x = x) (i i0 : ℕ) :
    ∃ k, T^[k] (T^[i] x) = T^[i0] x := by
  have hper : Function.IsPeriodicPt T p x := hcyc
  refine ⟨p - i % p + i0, ?_⟩
  rw [← Function.iterate_add_apply]
  have he : p - i % p + i0 + i = i0 + p * (i / p + 1) := by
    have h1 := Nat.div_add_mod i p
    have h2 := Nat.mod_lt i hp
    rw [Nat.mul_add, Nat.mul_one]
    omega
  rw [he, Function.iterate_add_apply, (hper.mul_const (i / p + 1)).eq]

/-- **Under Marshall's form the minimum is the only exception on a nontrivial cycle.** -/
theorem marshall_cycle_unique_exc (hM : CoefficientStoppingTimeConjecture) {x p : ℕ} (hx : 0 < x)
    (hp : 0 < p) (hcyc : T^[p] x = x) (h1 : x ≠ 1) (h2 : x ≠ 2) :
    ∃ i0 < p, ∃ m, m = T^[i0] x ∧ (∀ i, m ≤ T^[i] x) ∧ Exc m ∧
      ∀ i, Exc (T^[i] x) → T^[i] x = m := by
  obtain ⟨i0, hi0, m, hmx, hall, hexc⟩ := cycle_min_exc hx hp hcyc h1 h2
  refine ⟨i0, hi0, m, hmx, hall, hexc, fun i hi => ?_⟩
  have hnd := marshall_iff.mp hM _ hi
  obtain ⟨k, hk⟩ := cycle_reaches hp hcyc i i0
  have := hnd k
  rw [hk, ← hmx] at this
  exact le_antisymm (hall i) this |>.symm

end Cycles.CoeffExc
