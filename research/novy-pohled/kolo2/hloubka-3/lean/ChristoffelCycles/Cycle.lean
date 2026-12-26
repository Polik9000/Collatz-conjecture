import ChristoffelCycles.Gcd

/-!
# Rovnice cyklu (**cíl 7**)

`Td d : ℤ → ℤ`, `Td d n = n / 2` pro sudé `n` a `(3n + d) / 2` pro liché `n`.
`pw d n k` je paritní slovo prvních `k` kroků dráhy z `n` (`true` = liché číslo).

* `iterate_formula`: pro liché `d` je `2^k · T^k(n) = 3^u · n + d · S(w)`, kde `w = pw d n k`.
* `cycle_eq`: je-li `T^k(n) = n`, pak `n · D(w) = d · S(w)`.
* `D_dvd_S_of_cycle`: pro `d = ±1` je `D(w) ∣ S(w)`; když navíc `gcd(S(w), D(w)) = 1`, je `D(w) = ±1`.

Tady se znaménko `d` ani kladnost `n` ještě nepoužívají: vše platí pro `d = +1` i `d = -1`.
-/

namespace ChristoffelCycles

/-- Collatzovo zobrazení `T_d` na `ℤ`. -/
def Td (d n : ℤ) : ℤ := if n % 2 = 0 then n / 2 else (3 * n + d) / 2

/-- Paritní slovo délky `k` dráhy z `n` (`true` = liché). -/
def pw (d : ℤ) : ℤ → ℕ → List Bool
  | _, 0 => []
  | n, k + 1 => decide (n % 2 = 1) :: pw d (Td d n) k

@[simp] theorem pw_zero (d n : ℤ) : pw d n 0 = [] := rfl

@[simp] theorem pw_succ (d n : ℤ) (k : ℕ) :
    pw d n (k + 1) = decide (n % 2 = 1) :: pw d (Td d n) k := rfl

@[simp] theorem pw_length (d n : ℤ) (k : ℕ) : (pw d n k).length = k := by
  induction k generalizing n with
  | zero => rfl
  | succ k ih => simp [ih]

/-- Jeden krok: `2 · T(n) = 3^b n + b d`. Potřebuje liché `d`. -/
theorem two_mul_Td {d : ℤ} (hd : d % 2 = 1) (n : ℤ) :
    2 * Td d n = if n % 2 = 1 then 3 * n + d else n := by
  unfold Td
  split_ifs <;> omega

/-- `2^k · T^k(n) = 3^u n + d S(w)`. -/
theorem iterate_formula {d : ℤ} (hd : d % 2 = 1) (k : ℕ) (n : ℤ) :
    2 ^ k * (Td d)^[k] n = 3 ^ ones (pw d n k) * n + d * S (pw d n k) := by
  induction k generalizing n with
  | zero => simp
  | succ k ih =>
    rw [Function.iterate_succ_apply, pw_succ, pow_succ, mul_comm (2 ^ k) 2, mul_assoc, ih,
      ones_cons, S_cons]
    have h1 := two_mul_Td hd n
    by_cases hn : n % 2 = 1
    · simp only [hn, decide_true, ite_true] at h1 ⊢
      rw [pow_add]
      linear_combination (3 ^ ones (pw d (Td d n) k)) * h1
    · simp only [hn, decide_false, ite_false, Bool.false_eq_true] at h1 ⊢
      simp only [zero_add]
      linear_combination (3 ^ ones (pw d (Td d n) k)) * h1

/-- **Cíl 7.** Rovnice cyklu `n · D(w) = d · S(w)`. -/
theorem cycle_eq {d : ℤ} (hd : d % 2 = 1) {n : ℤ} {k : ℕ} (hcyc : (Td d)^[k] n = n) :
    n * D (pw d n k) = d * S (pw d n k) := by
  have h := iterate_formula hd k n
  rw [hcyc] at h
  unfold D
  rw [pw_length]
  linear_combination h

theorem odd_of_pm_one {d : ℤ} (hd : d = 1 ∨ d = -1) : d % 2 = 1 := by
  rcases hd with rfl | rfl <;> decide

/-- Pro `d = ±1`: `D(w) ∣ S(w)`. -/
theorem D_dvd_S_of_cycle {d : ℤ} (hd : d = 1 ∨ d = -1) {n : ℤ} {k : ℕ}
    (hcyc : (Td d)^[k] n = n) : D (pw d n k) ∣ S (pw d n k) := by
  have h := cycle_eq (odd_of_pm_one hd) hcyc
  rcases hd with rfl | rfl
  · exact ⟨n, by linarith⟩
  · exact ⟨-n, by linarith⟩

/-- **Cíl 7 (důsledek).** Pro `d = ±1` a paritní slovo s `gcd(S, D) = 1` je `D = ±1`. -/
theorem D_eq_pm_one_of_cycle {d : ℤ} (hd : d = 1 ∨ d = -1) {n : ℤ} {k : ℕ}
    (hcyc : (Td d)^[k] n = n) (hg : Int.gcd (S (pw d n k)) (D (pw d n k)) = 1) :
    D (pw d n k) = 1 ∨ D (pw d n k) = -1 := by
  have h1 : D (pw d n k) ∣ (Int.gcd (S (pw d n k)) (D (pw d n k)) : ℤ) :=
    Int.dvd_coe_gcd (D_dvd_S_of_cycle hd hcyc) dvd_rfl
  rw [hg, Nat.cast_one] at h1
  exact Int.isUnit_iff.mp (isUnit_of_dvd_one h1)

/-- Obecné liché `d` (např. `3n + 5`): když `gcd(S(w), D(w)) = 1`, pak `D(w) ∣ d`.
Pro `d = ±1` je to `D = ±1`, pro `d = 5` zbývá `|D| ∈ {1, 5}`. -/
theorem D_dvd_d_of_cycle {d : ℤ} (hd : d % 2 = 1) {n : ℤ} {k : ℕ}
    (hcyc : (Td d)^[k] n = n) (hg : Int.gcd (S (pw d n k)) (D (pw d n k)) = 1) :
    D (pw d n k) ∣ d := by
  have h := cycle_eq hd hcyc
  have hc : IsCoprime (D (pw d n k)) (S (pw d n k)) := by
    rw [Int.isCoprime_iff_gcd_eq_one, Int.gcd_comm]; exact hg
  exact hc.dvd_of_dvd_mul_right ⟨n, by linarith⟩

end ChristoffelCycles
