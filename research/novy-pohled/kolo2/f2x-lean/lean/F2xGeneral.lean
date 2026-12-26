import F2xCollatz

/-!
# Zobecneni: analog `3x + d` nad 𝔽₂[X]

`Td d f = f / X`, kdyz `X ∣ f`, jinak `((X + 1) * f + d) / X`.  Predpoklad: `X ∤ d`
(tj. `d(0) = 1`, analog "d liche"), aby bylo deleni v liche vetvi presne.

Vysledky:
* `Td_one : Td 1 = T` (puvodni zobrazeni je pripad `d = 1`).
* `Td_eventually_trapped`: kazda draha `Td d` od jisteho okamziku navzdy lezi v konecne
  mnozine `{g : deg g ≤ deg d}`. Vsechny cykly `Td d` tedy lezi tam.
* `Td_mul`: `Td d (d * h) = d * T h` (nasobky `d` se chovaji jako puvodni problem), takze
  `Td_mul_reaches`: kazdy nenulovy nasobek `d` dojde do pevneho bodu `d`.
* `collatz_F2X'`: druhy dukaz hlavni vety. Pro `d = 1` je past `{deg g ≤ 0} ∖ {0} = {1}`.
  Tady presne vstupuje `d = 1`: v tom, ze `deg d = 0`.
-/

open Polynomial

namespace F2xCollatz

open Classical in
/-- Analog zobrazeni `3x + d`. -/
noncomputable def Td (d : P) (f : P) : P :=
  if X ∣ f then f /ₘ X else ((X + 1) * f + d) /ₘ X

theorem Td_one : Td 1 = T := rfl

variable {d : P}

theorem X_mul_Td_of_dvd {f : P} (h : X ∣ f) : X * Td d f = f := by
  unfold Td
  simp only [h, ↓reduceIte]
  exact X_mul_divByMonic_X h

theorem Td_of_dvd {f g : P} (h : f = X * g) : Td d f = g :=
  X_mul_cancel (by rw [X_mul_Td_of_dvd ⟨g, h⟩, h])

theorem dvd_add_of_not_dvd {f g : P} (hf : ¬ X ∣ f) (hg : ¬ X ∣ g) : X ∣ f + g := by
  rw [X_dvd_iff] at hf hg ⊢
  rw [coeff_add]
  generalize f.coeff 0 = a at hf ⊢
  generalize g.coeff 0 = b at hg ⊢
  revert a b
  decide

theorem not_dvd_mul_of_not_dvd {f g : P} (hf : ¬ X ∣ f) (hg : ¬ X ∣ g) : ¬ X ∣ f * g := by
  rw [X_dvd_iff] at hf hg ⊢
  rw [mul_coeff_zero]
  exact mul_ne_zero hf hg

theorem X_mul_Td_of_not_dvd (hd : ¬ X ∣ d) {f : P} (h : ¬ X ∣ f) :
    X * Td d f = (X + 1) * f + d := by
  have h' : X ∣ (X + 1) * f + d := by
    have e : (X + 1) * f + d = X * f + (f + d) := by ring
    rw [e]
    exact dvd_add (dvd_mul_right X f) (dvd_add_of_not_dvd h hd)
  unfold Td
  simp only [h, ↓reduceIte]
  exact X_mul_divByMonic_X h'

/-- Lichy krok v posunutych souradnicich: `d + X h ↦ d + (X + 1) h`. -/
theorem Td_d_add_X_mul (hd : ¬ X ∣ d) (h : P) : Td d (d + X * h) = d + (X + 1) * h := by
  have hnd : ¬ X ∣ d + X * h := by
    intro hc
    apply hd
    have := dvd_sub hc (dvd_mul_right X h)
    simpa using this
  apply X_mul_cancel
  rw [X_mul_Td_of_not_dvd hd hnd]
  have h2 : d + d = 0 := CharTwo.add_self_eq_zero d
  linear_combination h2

theorem iterate_odd_d (hd : ¬ X ∣ d) : ∀ (j b : ℕ) (q : P),
    (Td d)^[j] (d + X ^ (j + b) * q) = d + X ^ b * (X + 1) ^ j * q := by
  intro j
  induction j with
  | zero => intro b q; simp
  | succ j ih =>
    intro b q
    rw [Function.iterate_succ_apply,
      show d + X ^ (j + 1 + b) * q = d + X * (X ^ (j + b) * q) by ring,
      Td_d_add_X_mul hd,
      show d + (X + 1) * (X ^ (j + b) * q) = d + X ^ (j + b) * ((X + 1) * q) by ring,
      ih]
    ring

/-- Sestup: kazda draha se dostane do `{deg ≤ deg d}`. -/
theorem Td_reaches_aux (hd : ¬ X ∣ d) : ∀ (n : ℕ) (f : P), f.natDegree = n →
    ∃ k : ℕ, ((Td d)^[k] f).natDegree ≤ d.natDegree := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro f hdeg
  by_cases hn : n ≤ d.natDegree
  · exact ⟨0, by simpa [hdeg] using hn⟩
  push Not at hn
  have hf : f ≠ 0 := by
    rintro rfl
    rw [natDegree_zero] at hdeg
    omega
  by_cases hX : X ∣ f
  · obtain ⟨g, rfl⟩ := hX
    have hg : g ≠ 0 := by
      rintro rfl
      simp at hf
    have hdeg' : (X * g).natDegree = g.natDegree + 1 := by
      rw [natDegree_mul X_ne_zero hg, natDegree_X, add_comm]
    obtain ⟨k, hk⟩ := ih g.natDegree (by omega) g rfl
    exact ⟨k + 1, by rw [Function.iterate_succ_apply, Td_of_dvd rfl]; exact hk⟩
  · have h2 : d + d = 0 := CharTwo.add_self_eq_zero d
    have hfd : f + d ≠ 0 := by
      intro h
      have : f = d := by linear_combination h - h2
      rw [this] at hdeg
      omega
    obtain ⟨a, m, hfm, hm⟩ := exists_X_pow_mul (f + d) hfd
    have hm0 : m ≠ 0 := by
      rintro rfl
      exact hm (dvd_zero X)
    have ha : a ≠ 0 := by
      rintro rfl
      apply hm
      rw [pow_zero, one_mul] at hfm
      rw [← hfm]
      exact dvd_add_of_not_dvd hX hd
    have hf' : f = d + X ^ a * m := by linear_combination hfm - h2
    have hstep : (Td d)^[a] f = d + (X + 1) ^ a * m := by
      rw [hf']
      simpa using iterate_odd_d hd a 0 m
    have hdegf : n = a + m.natDegree := by
      have : (f + d).natDegree = f.natDegree :=
        natDegree_add_eq_left_of_natDegree_lt (by omega)
      rw [hfm, natDegree_X_pow_mul a hm0, hdeg] at this
      omega
    have hdegg : (d + (X + 1) ^ a * m).natDegree = n := by
      rw [natDegree_add_eq_right_of_natDegree_lt] <;>
        rw [natDegree_X_add_one_pow_mul a hm0] <;> omega
    have hgX : X ∣ d + (X + 1) ^ a * m := by
      have e : d + (X + 1) ^ a * m = (d + m) + ((X + 1) ^ a - (1 : P) ^ a) * m := by ring
      have hdv : X ∣ (X + 1) ^ a - (1 : P) ^ a := by
        have h := sub_dvd_pow_sub_pow (X + 1 : P) 1 a
        rwa [add_sub_cancel_right] at h
      rw [e]
      exact dvd_add (dvd_add_of_not_dvd hd hm) (dvd_mul_of_dvd_left hdv _)
    obtain ⟨r, hr⟩ := hgX
    have hr0 : r ≠ 0 := by
      rintro rfl
      rw [mul_zero] at hr
      rw [hr, natDegree_zero] at hdegg
      omega
    have hdegr : r.natDegree + 1 = n := by
      rw [← hdegg, hr, natDegree_mul X_ne_zero hr0, natDegree_X, add_comm]
    obtain ⟨k, hk⟩ := ih r.natDegree (by omega) r rfl
    refine ⟨k + 1 + a, ?_⟩
    rw [Function.iterate_add_apply, hstep, Function.iterate_succ_apply, Td_of_dvd hr]
    exact hk

/-- Mnozina `{deg ≤ deg d}` je invariantni. -/
theorem Td_natDegree_le (hd : ¬ X ∣ d) {f : P} (hf : f.natDegree ≤ d.natDegree) :
    (Td d f).natDegree ≤ d.natDegree := by
  by_cases hX : X ∣ f
  · obtain ⟨g, rfl⟩ := hX
    rw [Td_of_dvd rfl]
    by_cases hg : g = 0
    · simp [hg]
    · rw [natDegree_mul X_ne_zero hg, natDegree_X] at hf
      omega
  · have e := X_mul_Td_of_not_dvd hd hX
    by_cases hr : Td d f = 0
    · rw [hr, natDegree_zero]
      exact Nat.zero_le _
    · have h1 : (X * Td d f).natDegree = (Td d f).natDegree + 1 := by
        rw [natDegree_mul X_ne_zero hr, natDegree_X, add_comm]
      have h3 : ((X + 1) * f).natDegree ≤ d.natDegree + 1 := by
        have := natDegree_mul_le (p := X + 1) (q := f)
        rw [natDegree_X_add_one] at this
        omega
      have h2 : ((X + 1) * f + d).natDegree ≤ d.natDegree + 1 :=
        (natDegree_add_le _ _).trans (max_le h3 (by omega))
      rw [e] at h1
      omega

theorem Td_iterate_natDegree_le (hd : ¬ X ∣ d) {f : P} (hf : f.natDegree ≤ d.natDegree) :
    ∀ k : ℕ, ((Td d)^[k] f).natDegree ≤ d.natDegree := by
  intro k
  induction k with
  | zero => simpa using hf
  | succ k ih =>
    rw [Function.iterate_succ_apply']
    exact Td_natDegree_le hd ih

/-- **Zobecneni**: kazda draha `Td d` od jisteho okamziku lezi v `{deg ≤ deg d}`. -/
theorem Td_eventually_trapped (hd : ¬ X ∣ d) (f : P) :
    ∃ N : ℕ, ∀ k : ℕ, N ≤ k → ((Td d)^[k] f).natDegree ≤ d.natDegree := by
  obtain ⟨N, hN⟩ := Td_reaches_aux hd _ f rfl
  refine ⟨N, fun k hk => ?_⟩
  obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le hk
  rw [add_comm, Function.iterate_add_apply]
  exact Td_iterate_natDegree_le hd hN j

/-- `d` je pevny bod `Td d` (analog: `-d` je pevny bod `3x + d`; nad 𝔽₂ je `-d = d`). -/
theorem Td_self (hd : ¬ X ∣ d) : Td d d = d := by
  apply X_mul_cancel
  rw [X_mul_Td_of_not_dvd hd hd]
  have h2 : d + d = 0 := CharTwo.add_self_eq_zero d
  linear_combination h2

/-- Nasobky `d` se chovaji jako puvodni problem: `Td d (d * h) = d * T h`. -/
theorem Td_mul (hd : ¬ X ∣ d) (h : P) : Td d (d * h) = d * T h := by
  apply X_mul_cancel
  by_cases hX : X ∣ h
  · rw [X_mul_Td_of_dvd (dvd_mul_of_dvd_right hX d),
      show X * (d * T h) = d * (X * T h) by ring, X_mul_T_of_dvd hX]
  · rw [X_mul_Td_of_not_dvd hd (not_dvd_mul_of_not_dvd hd hX),
      show X * (d * T h) = d * (X * T h) by ring, X_mul_T_of_not_dvd hX]
    ring

theorem Td_mul_iterate (hd : ¬ X ∣ d) (h : P) :
    ∀ k : ℕ, (Td d)^[k] (d * h) = d * T^[k] h := by
  intro k
  induction k generalizing h with
  | zero => simp
  | succ k ih =>
    rw [Function.iterate_succ_apply, Td_mul hd, ih, Function.iterate_succ_apply]

/-- Kazdy nenulovy nasobek `d` dojde do pevneho bodu `d`. -/
theorem Td_mul_reaches (hd : ¬ X ∣ d) {h : P} (hh : h ≠ 0) :
    ∃ k : ℕ, (Td d)^[k] (d * h) = d := by
  obtain ⟨k, hk⟩ := collatz_F2X h hh
  exact ⟨k, by rw [Td_mul_iterate hd, hk, mul_one]⟩

theorem T_iterate_ne_zero {f : P} (hf : f ≠ 0) : ∀ k : ℕ, T^[k] f ≠ 0 := by
  intro k
  induction k with
  | zero => simpa using hf
  | succ k ih =>
    rw [Function.iterate_succ_apply']
    exact T_ne_zero ih

/-- Druhy dukaz hlavni vety z obecne pasti: pro `d = 1` je `{deg ≤ 0} ∖ {0} = {1}`. -/
theorem collatz_F2X' (f : Polynomial (ZMod 2)) (hf : f ≠ 0) : ∃ k : ℕ, T^[k] f = 1 := by
  have h1 : ¬ X ∣ (1 : P) := by
    rw [X_dvd_iff, coeff_one_zero]
    exact one_ne_zero
  obtain ⟨N, hN⟩ := Td_eventually_trapped h1 f
  refine ⟨N, ?_⟩
  have hdeg := hN N le_rfl
  rw [Td_one, natDegree_one, Nat.le_zero] at hdeg
  have hne := T_iterate_ne_zero hf N
  rw [eq_C_of_natDegree_eq_zero hdeg] at hne ⊢
  have hc : (T^[N] f).coeff 0 ≠ 0 := fun h => hne (by rw [h, C_0])
  have : (T^[N] f).coeff 0 = 1 := by
    generalize (T^[N] f).coeff 0 = c at hc ⊢
    revert c
    decide
  rw [this, C_1]

end F2xCollatz
