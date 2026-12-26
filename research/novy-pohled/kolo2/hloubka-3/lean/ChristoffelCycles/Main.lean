import ChristoffelCycles.Cycle
import ChristoffelCycles.Gersonides

/-!
# Hlavní věta (**cíl 9**)

`IsChristoffel W`: `W` je jedno z písmen `[false]`, `[true]` (Christoffelova slova sklonu 0 a ∞),
nebo `W = A ++ B` pro dvojici `(A, B)` ze stromu `SB [false] [true]`.

* `classification` (symetrické znění, platí pro `d = +1` i `d = -1`): když `T_d^k(n) = n`
  a paritní slovo `pw d n k` je rotací Christoffelova slova, pak
  `d · n ∈ {0, 1, 2, -1, -5, -7, -10}`.
* `main_plus` (`d = +1`, `n > 0`): `n = 1 ∨ n = 2`, tedy jen cyklus `{1, 2}`.
* `main_minus` (`d = -1`, `n > 0`): `n ∈ {1, 5, 7, 10}`, tedy jen cykly `{1}` a `{5, 7, 10}`.
* `main_plus_realized`, `main_minus_realized`: tato čísla opravdu jsou takové cykly.

Kde vstupuje `d = +1`: jen v posledním kroku. Ze symetrické klasifikace se kladná `n` dostanou
pro `d = +1` z `d · n ∈ {1, 2}` (strana `2^k > 3^u`, Gersonides: jediné řešení s `u ≥ 1`)
a pro `d = -1` z `d · n ∈ {-1, -5, -7, -10}` (strana `3^u > 2^k`, Gersonides: dvě řešení).
-/

namespace ChristoffelCycles

/-- Christoffelova slova: dvě písmena a součiny `A ++ B` dvojic ze stromu `SB [false] [true]`. -/
def IsChristoffel (W : List Bool) : Prop :=
  W = [false] ∨ W = [true] ∨ ∃ A B, SB [false] [true] A B ∧ W = A ++ B

theorem IsChristoffel.gcd_rotate {W : List Bool} (hW : IsChristoffel W) (r : ℕ) :
    Int.gcd (S (W.rotate r)) (D (W.rotate r)) = 1 := by
  rcases hW with rfl | rfl | ⟨A, B, h, rfl⟩
  · simp [List.rotate_singleton, D]
  · simp [List.rotate_singleton, D]
  · exact christoffel_gcd h r

theorem word_1_0 {w : List Bool} (hl : w.length = 1) (hu : ones w = 0) : w = [false] := by
  match w, hl with
  | [a], _ => cases a <;> simp_all

theorem word_1_1 {w : List Bool} (hl : w.length = 1) (hu : ones w = 1) : w = [true] := by
  match w, hl with
  | [a], _ => cases a <;> simp_all

theorem word_2_1 {w : List Bool} (hl : w.length = 2) (hu : ones w = 1) :
    w = [true, false] ∨ w = [false, true] := by
  match w, hl with
  | [a, b], _ => cases a <;> cases b <;> simp_all

theorem word_3_2 {w : List Bool} (hl : w.length = 3) (hu : ones w = 2) :
    w = [true, true, false] ∨ w = [true, false, true] ∨ w = [false, true, true] := by
  match w, hl with
  | [a, b, c], _ => cases a <;> cases b <;> cases c <;> simp_all

/-- **Symetrická klasifikace** pro `d = ±1` (bez předpokladu na znaménko `n`). -/
theorem classification {d : ℤ} (hd : d = 1 ∨ d = -1) {n : ℤ} {k : ℕ}
    (hcyc : (Td d)^[k] n = n) {W : List Bool} (hW : IsChristoffel W) {r : ℕ}
    (hw : pw d n k = W.rotate r) :
    d * n = 0 ∨ d * n = 1 ∨ d * n = 2 ∨ d * n = -1 ∨ d * n = -5 ∨ d * n = -7 ∨ d * n = -10 := by
  have heq := cycle_eq (odd_of_pm_one hd) hcyc
  have hg : Int.gcd (S (pw d n k)) (D (pw d n k)) = 1 := by rw [hw]; exact hW.gcd_rotate r
  have hD := D_eq_pm_one_of_cycle hd hcyc hg
  generalize pw d n k = w at heq hD
  rcases hD with hD | hD
  · have hD' := hD
    unfold D at hD'
    rcases gersonides_int_plus hD' with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · obtain rfl := word_1_0 h1 h2
      rcases hd with rfl | rfl <;> norm_num [D] at heq ⊢ <;> omega
    · rcases word_2_1 h1 h2 with rfl | rfl <;>
        rcases hd with rfl | rfl <;> norm_num [D] at heq ⊢ <;> omega
  · have hD' := hD
    unfold D at hD'
    rcases gersonides_int_minus hD' with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · obtain rfl := word_1_1 h1 h2
      rcases hd with rfl | rfl <;> norm_num [D] at heq ⊢ <;> omega
    · rcases word_3_2 h1 h2 with rfl | rfl | rfl <;>
        rcases hd with rfl | rfl <;> norm_num [D] at heq ⊢ <;> omega

/-- **Hlavní věta, `d = +1`.** Žádný kladný cyklus `3n + 1` (tj. `T_1^k(n) = n`, `n > 0`),
jehož paritní slovo je rotací Christoffelova slova, kromě cyklu `{1, 2}`. -/
theorem main_plus {n : ℤ} (hn : 0 < n) {k : ℕ} (hcyc : (Td 1)^[k] n = n)
    {W : List Bool} (hW : IsChristoffel W) {r : ℕ} (hw : pw 1 n k = W.rotate r) :
    n = 1 ∨ n = 2 := by
  have := classification (Or.inl rfl) hcyc hW hw
  omega

/-- **Filtrová kontrola, `d = -1`.** Pro `3n - 1` věta připustí přesně cykly `{1}` a `{5, 7, 10}`. -/
theorem main_minus {n : ℤ} (hn : 0 < n) {k : ℕ} (hcyc : (Td (-1))^[k] n = n)
    {W : List Bool} (hW : IsChristoffel W) {r : ℕ} (hw : pw (-1) n k = W.rotate r) :
    n = 1 ∨ n = 5 ∨ n = 7 ∨ n = 10 := by
  have := classification (Or.inr rfl) hcyc hW hw
  omega

/-- Obecné liché `d` (bonus `3n + 5`): pro rotaci Christoffelova slova je `D(w) ∣ d`. -/
theorem christoffel_D_dvd {d : ℤ} (hd : d % 2 = 1) {n : ℤ} {k : ℕ} (hcyc : (Td d)^[k] n = n)
    {W : List Bool} (hW : IsChristoffel W) {r : ℕ} (hw : pw d n k = W.rotate r) :
    D (pw d n k) ∣ d := by
  apply D_dvd_d_of_cycle hd hcyc
  rw [hw]; exact hW.gcd_rotate r

theorem isChristoffel_FT : IsChristoffel [false, true] :=
  Or.inr (Or.inr ⟨[false], [true], SB.base, rfl⟩)

theorem isChristoffel_FTT : IsChristoffel [false, true, true] :=
  Or.inr (Or.inr ⟨[false, true], [true], SB.right SB.base, rfl⟩)

/-- Cyklus `{1, 2}` opravdu má Christoffelovo paritní slovo (`d = +1`). -/
theorem main_plus_realized (n : ℤ) (hn : n = 1 ∨ n = 2) :
    ∃ k W r, (Td 1)^[k] n = n ∧ IsChristoffel W ∧ pw 1 n k = W.rotate r := by
  rcases hn with rfl | rfl
  · exact ⟨2, [false, true], 1, by decide, isChristoffel_FT, by decide⟩
  · exact ⟨2, [false, true], 0, by decide, isChristoffel_FT, by decide⟩

/-- Cykly `{1}` a `{5, 7, 10}` opravdu mají Christoffelova paritní slova (`d = -1`). -/
theorem main_minus_realized (n : ℤ) (hn : n = 1 ∨ n = 5 ∨ n = 7 ∨ n = 10) :
    ∃ k W r, (Td (-1))^[k] n = n ∧ IsChristoffel W ∧ pw (-1) n k = W.rotate r := by
  rcases hn with rfl | rfl | rfl | rfl
  · exact ⟨1, [true], 0, by decide, Or.inr (Or.inl rfl), by decide⟩
  · exact ⟨3, [false, true, true], 1, by decide, isChristoffel_FTT, by decide⟩
  · exact ⟨3, [false, true, true], 2, by decide, isChristoffel_FTT, by decide⟩
  · exact ⟨3, [false, true, true], 0, by decide, isChristoffel_FTT, by decide⟩

theorem isChristoffel_F : IsChristoffel [false] := Or.inl rfl
theorem isChristoffel_T : IsChristoffel [true] := Or.inr (Or.inl rfl)

/-- Ostrost symetrické klasifikace pro `d = +1`: všech sedm hodnot `n` nastane
(`0`, cyklus `{1, 2}`, záporné cykly `{-1}` a `{-5, -7, -10}`). Kladnost `n` je tedy potřeba. -/
theorem classification_sharp_plus (n : ℤ)
    (hn : n = 0 ∨ n = 1 ∨ n = 2 ∨ n = -1 ∨ n = -5 ∨ n = -7 ∨ n = -10) :
    ∃ k W r, (Td 1)^[k] n = n ∧ IsChristoffel W ∧ pw 1 n k = W.rotate r := by
  rcases hn with rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact ⟨1, [false], 0, by decide, isChristoffel_F, by decide⟩
  · exact ⟨2, [false, true], 1, by decide, isChristoffel_FT, by decide⟩
  · exact ⟨2, [false, true], 0, by decide, isChristoffel_FT, by decide⟩
  · exact ⟨1, [true], 0, by decide, isChristoffel_T, by decide⟩
  · exact ⟨3, [false, true, true], 1, by decide, isChristoffel_FTT, by decide⟩
  · exact ⟨3, [false, true, true], 2, by decide, isChristoffel_FTT, by decide⟩
  · exact ⟨3, [false, true, true], 0, by decide, isChristoffel_FTT, by decide⟩

/-- Totéž pro `d = -1` (zrcadlově `n ↦ -n`). -/
theorem classification_sharp_minus (n : ℤ)
    (hn : n = 0 ∨ n = -1 ∨ n = -2 ∨ n = 1 ∨ n = 5 ∨ n = 7 ∨ n = 10) :
    ∃ k W r, (Td (-1))^[k] n = n ∧ IsChristoffel W ∧ pw (-1) n k = W.rotate r := by
  rcases hn with rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact ⟨1, [false], 0, by decide, isChristoffel_F, by decide⟩
  · exact ⟨2, [false, true], 1, by decide, isChristoffel_FT, by decide⟩
  · exact ⟨2, [false, true], 0, by decide, isChristoffel_FT, by decide⟩
  · exact ⟨1, [true], 0, by decide, isChristoffel_T, by decide⟩
  · exact ⟨3, [false, true, true], 1, by decide, isChristoffel_FTT, by decide⟩
  · exact ⟨3, [false, true, true], 2, by decide, isChristoffel_FTT, by decide⟩
  · exact ⟨3, [false, true, true], 0, by decide, isChristoffel_FTT, by decide⟩

end ChristoffelCycles
