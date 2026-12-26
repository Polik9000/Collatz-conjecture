import Mathlib

/-!
# Polynomialni analog problemu 3x+1 nad 𝔽₂[X]

Zobrazeni `T : 𝔽₂[X] → 𝔽₂[X]`:

* `T f = f / X`,              kdyz `X ∣ f`  (analog sudeho kroku `n ↦ n/2`),
* `T f = ((X + 1) * f + 1) / X`, jinak     (analog licheho kroku `n ↦ (3n+1)/2`).

Hlavni veta `F2xCollatz.collatz_F2X`: kazdy nenulovy polynom `f` dojde iteraci `T` do `1`.
Navic `F2xCollatz.collatz_F2X_bound`: staci `k` kroku, kde `2k ≤ d(d+3)`, `d = deg f`.

Veta je znama (Hicks, Mullen, Yucas, Zavislak, Amer. Math. Monthly 115 (2008)); tady je
formalni dukaz v Lean 4 + Mathlib. Odhad `2k ≤ d(d+3)` pro zkracene zobrazeni odpovida
odhadu `d^2 + 2d` pro nezkracene zobrazeni (lichy krok `f ↦ (X+1)f + 1` bez deleni),
ktery jim pripisuji Alon, Behajaina a Paran (arXiv:2401.03210).

Myslenka dukazu (indukce podle stupne):
* `X ∣ f`: `f = X g`, `T f = g`, stupen klesne o 1.
* `f = 1`: hotovo.
* jinak `f + 1 = X^a m`, `a ≥ 1`, `X ∤ m`. Lichy krok posle `1 + X h` na `1 + (X+1) h`,
  takze po `a` lichych krocich `T^[a] f = 1 + (X+1)^a m`. Ten ma stejny stupen jako `f`
  (`deg (X+1) = deg X = 1`, zadne prenosy) a absolutni clen `1 + m(0) = 0`, takze dalsi
  krok je sudy a stupen klesne o 1.
-/

open Polynomial

namespace F2xCollatz

/-- Okruh polynomu nad `𝔽₂ = ZMod 2`. -/
abbrev P := Polynomial (ZMod 2)

open Classical in
/-- Polynomialni Collatzovo zobrazeni. Deleni je `/ₘ` (deleni monickym polynomem `X`);
v obou vetvich je deleni beze zbytku (viz `X_mul_T_of_dvd`, `X_mul_T_of_not_dvd`). -/
noncomputable def T (f : P) : P :=
  if X ∣ f then f /ₘ X else ((X + 1) * f + 1) /ₘ X

/-! ## Zakladni pomocne vety -/

theorem one_add_one : (1 : P) + 1 = 0 := CharTwo.add_self_eq_zero 1

/-- Pokud `X ∣ g`, je deleni `g /ₘ X` presne. -/
theorem X_mul_divByMonic_X {g : P} (h : X ∣ g) : X * (g /ₘ X) = g := by
  have e := modByMonic_add_div g (X : P)
  rwa [(modByMonic_eq_zero_iff_dvd monic_X).2 h, zero_add] at e

/-- V `𝔽₂[X]`: `X ∤ f` prave kdyz `X ∣ f + 1` (absolutni clen je 0 nebo 1). -/
theorem not_dvd_iff_dvd_add_one {f : P} : ¬ X ∣ f ↔ X ∣ f + 1 := by
  rw [X_dvd_iff, X_dvd_iff, coeff_add, coeff_one_zero]
  generalize f.coeff 0 = c
  revert c
  decide

theorem X_mul_cancel {a b : P} (h : X * a = X * b) : a = b :=
  mul_left_cancel₀ X_ne_zero h

/-- Specifikace sudeho kroku: `X * T f = f`. -/
theorem X_mul_T_of_dvd {f : P} (h : X ∣ f) : X * T f = f := by
  unfold T
  simp only [h, ↓reduceIte]
  exact X_mul_divByMonic_X h

/-- Specifikace licheho kroku: `X * T f = (X + 1) * f + 1`. -/
theorem X_mul_T_of_not_dvd {f : P} (h : ¬ X ∣ f) : X * T f = (X + 1) * f + 1 := by
  have h' : X ∣ (X + 1) * f + 1 := by
    have e : (X + 1) * f + 1 = X * f + (f + 1) := by ring
    rw [e]
    exact dvd_add (dvd_mul_right X f) (not_dvd_iff_dvd_add_one.1 h)
  unfold T
  simp only [h, ↓reduceIte]
  exact X_mul_divByMonic_X h'

/-- `T` je jednoznacne urceno temito dvema rovnostmi (zde jako `T f = f / X`). -/
theorem T_of_dvd {f g : P} (h : f = X * g) : T f = g :=
  X_mul_cancel (by rw [X_mul_T_of_dvd ⟨g, h⟩, h])

/-! ## Lichy krok v posunutych souradnicich: `1 + X h ↦ 1 + (X + 1) h` -/

theorem T_one_add_X_mul (h : P) : T (1 + X * h) = 1 + (X + 1) * h := by
  have hnd : ¬ X ∣ 1 + X * h := by
    rw [X_dvd_iff]
    simp
  apply X_mul_cancel
  rw [X_mul_T_of_not_dvd hnd]
  linear_combination one_add_one

/-- `a` lichych kroku za sebou: `T^[j] (1 + X^(j+b) q) = 1 + X^b (X+1)^j q`. -/
theorem iterate_odd : ∀ (j b : ℕ) (q : P),
    T^[j] (1 + X ^ (j + b) * q) = 1 + X ^ b * (X + 1) ^ j * q := by
  intro j
  induction j with
  | zero => intro b q; simp
  | succ j ih =>
    intro b q
    rw [Function.iterate_succ_apply,
      show (1 : P) + X ^ (j + 1 + b) * q = 1 + X * (X ^ (j + b) * q) by ring,
      T_one_add_X_mul,
      show (1 : P) + (X + 1) * (X ^ (j + b) * q) = 1 + X ^ (j + b) * ((X + 1) * q) by ring,
      ih]
    ring

/-! ## Rozklad `p = X^a m`, `X ∤ m` -/

theorem exists_X_pow_mul (p : P) (hp : p ≠ 0) : ∃ (a : ℕ) (m : P), p = X ^ a * m ∧ ¬ X ∣ m := by
  obtain ⟨q, h1, h2⟩ := exists_eq_pow_rootMultiplicity_mul_and_not_dvd p hp 0
  exact ⟨_, q, by simpa using h1, by simpa using h2⟩

/-! ## Stupne -/

theorem natDegree_X_pow_mul (a : ℕ) {m : P} (hm : m ≠ 0) :
    (X ^ a * m).natDegree = a + m.natDegree := by
  rw [natDegree_mul (pow_ne_zero _ X_ne_zero) hm, natDegree_X_pow]

theorem natDegree_X_add_one : ((X : P) + 1).natDegree = 1 := by
  compute_degree!

theorem X_add_one_ne_zero : (X : P) + 1 ≠ 0 := X_add_C_ne_zero 1

theorem natDegree_X_add_one_pow_mul (a : ℕ) {m : P} (hm : m ≠ 0) :
    ((X + 1) ^ a * m).natDegree = a + m.natDegree := by
  rw [natDegree_mul (pow_ne_zero _ X_add_one_ne_zero) hm, natDegree_pow,
    natDegree_X_add_one, mul_one]

/-! ## Hlavni indukce (s odhadem poctu kroku) -/

theorem reaches_one_aux : ∀ (n : ℕ) (f : P), f ≠ 0 → f.natDegree = n →
    ∃ k : ℕ, 2 * k ≤ n * (n + 3) ∧ T^[k] f = 1 := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro f hf hdeg
  by_cases hX : X ∣ f
  · -- sudy krok: f = X g
    obtain ⟨g, rfl⟩ := hX
    have hg : g ≠ 0 := by
      rintro rfl
      simp at hf
    have hdeg' : (X * g).natDegree = g.natDegree + 1 := by
      rw [natDegree_mul X_ne_zero hg, natDegree_X, add_comm]
    obtain ⟨k, hk2, hk⟩ := ih g.natDegree (by omega) g hg rfl
    refine ⟨k + 1, ?_, ?_⟩
    · subst hdeg
      rw [hdeg']
      nlinarith
    · rw [Function.iterate_succ_apply, T_of_dvd rfl, hk]
  · by_cases h1 : f = 1
    · exact ⟨0, by simp, by simp [h1]⟩
    · -- f(0) = 1, f ≠ 1: f + 1 = X^a m, a ≥ 1, X ∤ m
      have hf1 : f + 1 ≠ 0 := by
        intro h
        apply h1
        linear_combination h - one_add_one
      obtain ⟨a, m, hfm, hm⟩ := exists_X_pow_mul (f + 1) hf1
      have hm0 : m ≠ 0 := by
        rintro rfl
        exact hm (dvd_zero X)
      have ha : a ≠ 0 := by
        rintro rfl
        apply hm
        rw [pow_zero, one_mul] at hfm
        rw [← hfm]
        exact not_dvd_iff_dvd_add_one.1 hX
      have hf' : f = 1 + X ^ a * m := by
        linear_combination hfm - one_add_one
      -- a lichych kroku
      have hstep : T^[a] f = 1 + (X + 1) ^ a * m := by
        rw [hf']
        simpa using iterate_odd a 0 m
      -- stupne
      have hdegf : f.natDegree = a + m.natDegree := by
        rw [hf', natDegree_add_eq_right_of_natDegree_lt] <;>
          rw [natDegree_X_pow_mul a hm0]
        rw [natDegree_one]
        omega
      have hdegg : (1 + (X + 1) ^ a * m).natDegree = a + m.natDegree := by
        rw [natDegree_add_eq_right_of_natDegree_lt] <;>
          rw [natDegree_X_add_one_pow_mul a hm0]
        rw [natDegree_one]
        omega
      -- absolutni clen 1 + (X+1)^a m je 0
      have hgX : X ∣ 1 + (X + 1) ^ a * m := by
        have e : (1 : P) + (X + 1) ^ a * m = (m + 1) + ((X + 1) ^ a - (1 : P) ^ a) * m := by ring
        have hd : X ∣ (X + 1) ^ a - (1 : P) ^ a := by
          have h := sub_dvd_pow_sub_pow (X + 1 : P) 1 a
          rwa [add_sub_cancel_right] at h
        rw [e]
        exact dvd_add (not_dvd_iff_dvd_add_one.1 hm) (dvd_mul_of_dvd_left hd _)
      obtain ⟨r, hr⟩ := hgX
      have hr0 : r ≠ 0 := by
        rintro rfl
        rw [mul_zero] at hr
        rw [hr, natDegree_zero] at hdegg
        omega
      have hdegr : r.natDegree + 1 = a + m.natDegree := by
        rw [← hdegg, hr, natDegree_mul X_ne_zero hr0, natDegree_X, add_comm]
      -- jeden sudy krok
      obtain ⟨k, hk2, hk⟩ := ih r.natDegree (by omega) r hr0 rfl
      refine ⟨k + 1 + a, ?_, ?_⟩
      · have ha' : a ≤ r.natDegree + 1 := by omega
        have hn : n = r.natDegree + 1 := by omega
        subst hn
        nlinarith
      · rw [Function.iterate_add_apply, hstep, Function.iterate_succ_apply, T_of_dvd hr, hk]

/-! ## Hlavni vety -/

/-- **Collatz nad 𝔽₂[X]**: kazdy nenulovy polynom dojde iteraci `T` do `1`. -/
theorem collatz_F2X (f : Polynomial (ZMod 2)) (hf : f ≠ 0) : ∃ k : ℕ, T^[k] f = 1 := by
  obtain ⟨k, -, hk⟩ := reaches_one_aux _ f hf rfl
  exact ⟨k, hk⟩

/-- Totez s odhadem: staci `k` kroku, kde `2k ≤ d(d+3)`, `d = deg f`. -/
theorem collatz_F2X_bound (f : Polynomial (ZMod 2)) (hf : f ≠ 0) :
    ∃ k : ℕ, 2 * k ≤ f.natDegree * (f.natDegree + 3) ∧ T^[k] f = 1 :=
  reaches_one_aux _ f hf rfl

/-- `T` nikdy nevyrobi nulu z nenuloveho polynomu (drahy zustavaji v `𝔽₂[X] ∖ {0}`). -/
theorem T_ne_zero {f : P} (hf : f ≠ 0) : T f ≠ 0 := by
  intro h0
  by_cases hX : X ∣ f
  · have := X_mul_T_of_dvd hX
    rw [h0, mul_zero] at this
    exact hf this.symm
  · have h := X_mul_T_of_not_dvd hX
    rw [h0, mul_zero] at h
    -- (X + 1) f + 1 = 0 by znamenalo (X + 1) f = 1, ale stupen leve strany je ≥ 1
    have hu : (X + 1) * f = 1 := by linear_combination -h - one_add_one
    have hd := congrArg natDegree hu
    rw [natDegree_mul X_add_one_ne_zero hf, natDegree_X_add_one, natDegree_one] at hd
    omega

end F2xCollatz
