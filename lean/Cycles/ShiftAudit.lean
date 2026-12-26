import Cycles.ShiftPowers

/-! Axiom audit and sanity checks for T0029 (`lake env lean Cycles/ShiftAudit.lean`). -/

open Collatz Cycles.RunsOne Cycles.Shift

#check @Cycles.Shift.no_three_powers_syr_cycle
#print axioms Cycles.Shift.no_three_powers_syr_cycle
#check @Cycles.Shift.no_power_product_28_syr_cycle
#print axioms Cycles.Shift.no_power_product_28_syr_cycle
#print axioms Cycles.Shift.no_power_product_syr_cycle
#print axioms Cycles.Shift.brkc_le
#check @Cycles.Shift.no_piecewise_periodic_syr_cycle
#print axioms Cycles.Shift.no_piecewise_periodic_syr_cycle
#check @Cycles.Shift.no_piecewise_periodic_cycle
#print axioms Cycles.Shift.no_piecewise_periodic_cycle
#check @Cycles.Shift.SHyp.shiftV
#print axioms Cycles.Shift.SHyp.shiftV
#check @Cycles.Shift.no_near_periodic_syr_cycle
#print axioms Cycles.Shift.no_near_periodic_syr_cycle
#check @Cycles.Shift.no_near_periodic_cycle
#print axioms Cycles.Shift.no_near_periodic_cycle
#check @Cycles.Shift.SHyp.shift
#print axioms Cycles.Shift.SHyp.shift
#print axioms Cycles.Shift.SHyp.agree
#print axioms Cycles.Shift.SHyp.two_pow_lt
#print axioms Cycles.Shift.SHyp.size
#print axioms Cycles.Shift.SHyp.segment
#print axioms Cycles.Shift.SHyp.inv
#print axioms Cycles.Shift.SHyp.lamM
#print axioms Cycles.Shift.shift_numeric
#print axioms Cycles.Shift.shiftOK_10
#print axioms Cycles.Shift.shiftOK_10000
#print axioms Cycles.Shift.shiftOK_1000000

/-! The three instances, spelled out. -/
example (hX : ∀ n, 0 < n → n ≤ 2 ^ 71 → Reaches T n 1) {x u h : ℕ} (hx : x % 2 = 1) (hx1 : x ≠ 1)
    (hu : 0 < u) (hcyc : Collatz.syr^[u] x = x) (hmin : ∀ i, 0 < i → i < u → Collatz.syr^[i] x ≠ x)
    (hh0 : 0 < h) (hh : h ≤ 10000) :
    29 ≤ misc (fun k => padicValNat 2 (3 * Collatz.syr^[k] x + 1)) h u :=
  no_near_periodic_syr_cycle hX hx hx1 hu hcyc hmin shiftOK_10000 hh0 hh

example (hX : ∀ n, 0 < n → n ≤ 2 ^ 71 → Reaches T n 1) {x u h : ℕ} (hx : x % 2 = 1) (hx1 : x ≠ 1)
    (hu : 0 < u) (hcyc : Collatz.syr^[u] x = x) (hmin : ∀ i, 0 < i → i < u → Collatz.syr^[i] x ≠ x)
    (hh0 : 0 < h) (hh : h ≤ 10) :
    36 ≤ misc (fun k => padicValNat 2 (3 * Collatz.syr^[k] x + 1)) h u :=
  no_near_periodic_syr_cycle hX hx hx1 hu hcyc hmin shiftOK_10 hh0 hh

/-! A piecewise periodic instance: `(1 2)^3 (1 1 3)^3` cut into the pieces `(1 2)^3` (shift `2`)
and `(1 1 3)^3` (shift `3`) has `3` breaks (two at the piece ends, one where the shift changes). -/
example : brkc (fun k => [1, 2, 1, 2, 1, 2, 1, 1, 3, 1, 1, 3, 1, 1, 3].getD (k % 15) 0)
    (fun k => if k % 15 < 6 then 2 else 3) 15 = 3 := by decide

/-! `misc` on a small word: `(1 2)^3 (1 3)^3` against its shift by `2` differs in `2` places. -/
example : misc (fun k => [1, 2, 1, 2, 1, 2, 1, 3, 1, 3, 1, 3].getD (k % 12) 0) 2 12 = 2 := by decide

/-! The bounds are sharp for the kernel check: `N = 37`, `30`, `20` fail. -/
example : shiftOK 10 37 = false := by decide +kernel
example : shiftOK 10000 30 = false := by decide +kernel
example : shiftOK 1000000 20 = false := by decide +kernel

/-! The trivial cycle `1 → 1` (exponent word `2 2 2 …`) has `0` mismatches for every shift, so the
hypothesis `x ≠ 1` cannot be dropped. -/
example : misc (fun _ => 2) 5 7 = 0 := by decide
example : Collatz.syr 1 = 1 := by decide

/-! The block encoding on `(1 2)^3 (1 1 3)^2 (4)^2`: `ℓ = 2, 3, 1`, `e = 3, 2, 2`, `u = 14`.
The block-periodicity hypothesis holds, and `bShift` has `5 ≤ Σ ℓ = 6` breaks (positions 5, 9, 10, 11, 13). -/
def wEx : ℕ → ℕ := fun k => [1, 2, 1, 2, 1, 2, 1, 1, 3, 1, 1, 3, 4, 4].getD (k % 14) 0
def lEx : ℕ → ℕ := fun i => [2, 3, 1].getD i 0
def eEx : ℕ → ℕ := fun i => [3, 2, 2].getD i 0
example : bP lEx eEx 3 = 14 := by decide
example : ∀ i < 3, ∀ t < 14, t + lEx i < lEx i * eEx i →
    wEx (bP lEx eEx i + t) = wEx (bP lEx eEx i + t + lEx i) := by decide
example : brkc wEx (bShift lEx eEx 3 14) 14 = 5 := by decide
