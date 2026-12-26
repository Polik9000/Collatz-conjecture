import ChristoffelCycles.Main

/-!
# Stromová definice = definice přes floor (volitelný **cíl 10**)

Repo (`lean/Cycles/BlockChristoffelCore.lean`, větev `research/loop`) definuje písmena
otočeného dolního mechanického slova sklonu `A/m`:
`Nm A m r j = ⌊(j + r) A / m⌋`, `cl A m r j = Nm A m r (j + 1) - Nm A m r j ∈ {0, 1}`.
Zde stejné definice (zkopírované, ne importované) a slovo `cw a m r` délky `m`
s písmenem `true` tam, kde `cl a m r j = 1`.

* `cw_append`: pro `a₂ m₁ = a₁ m₂ + 1` je `cw (a₁ + a₂) (m₁ + m₂) 0 = cw a₁ m₁ 0 ++ cw a₂ m₂ 0`
  (Fareyovi sousedé; jádro jsou čtyři celočíselné nerovnosti `floor_left`, `floor_right`).
* `SB.floor`: každý uzel `(A, B)` stromu `SB [false] [true]` má `A = cw (u A) |A| 0`,
  `B = cw (u B) |B| 0` a `u(B)|A| = u(A)|B| + 1`.
* `cw_rotate`: `(cw a m 0).rotate r = cw a m r` (periodicita `cl`).
* `cw_isChristoffel`: obráceně, pro `gcd(a, m) = 1`, `a ≤ m`, `m ≥ 1` je `cw a m 0`
  Christoffelovo slovo ve smyslu `IsChristoffel` (Bézout + indukce na `m₁ + m₂`).
* `isChristoffel_iff_cw`: `IsChristoffel W ↔ ∃ a m, 1 ≤ m ∧ a ≤ m ∧ gcd(a, m) = 1 ∧ W = cw a m 0`.
* `main_plus_cw`, `main_minus_cw`: hlavní věta ve znění s `cl` z repa:
  paritní slovo `j ↦ (cl a m r j = 1)` s `gcd(a, m) = 1`.
-/

namespace ChristoffelCycles

/-- `⌊(j + r) A / m⌋` (stejně jako `Cycles.BlockChristoffel.Nm` v repu). -/
def Nm (A m r j : ℕ) : ℕ := (j + r) * A / m

/-- Písmeno `j` otočeného dolního mechanického slova (stejně jako `Cycles.BlockChristoffel.cl`). -/
def cl (A m r j : ℕ) : ℕ := Nm A m r (j + 1) - Nm A m r j

/-- Slovo `cl a m r 0, …, cl a m r (m-1)` jako `List Bool`. -/
def cw (a m r : ℕ) : List Bool := (List.range m).map (fun j => decide (cl a m r j = 1))

@[simp] theorem cw_length (a m r : ℕ) : (cw a m r).length = m := by simp [cw]

/-! ### Fareyovy nerovnosti -/

theorem farey_aux {a₁ a₂ m₁ m₂ p q : ℤ} (hm₁ : 0 ≤ m₁) (hm₂ : 0 ≤ m₂)
    (det : a₂ * m₁ = a₁ * m₂ + 1) (hX : 1 ≤ p * m₁ - q * a₁) (hY : 1 ≤ q * a₂ - p * m₂) :
    m₁ + m₂ ≤ q := by
  have key : m₁ * (q * a₂ - p * m₂) + m₂ * (p * m₁ - q * a₁) = q := by
    linear_combination q * det
  have e1 : m₁ * 1 ≤ m₁ * (q * a₂ - p * m₂) := mul_le_mul_of_nonneg_left hY hm₁
  have e2 : m₂ * 1 ≤ m₂ * (p * m₁ - q * a₁) := mul_le_mul_of_nonneg_left hX hm₂
  linarith

/-- Levá část: pro `0 ≤ j ≤ m₁` je `⌊j (a₁+a₂)/(m₁+m₂)⌋ = ⌊j a₁/m₁⌋`. -/
theorem floor_left {a₁ a₂ m₁ m₂ j : ℕ} (hm₁ : 1 ≤ m₁) (hm₂ : 1 ≤ m₂)
    (det : a₂ * m₁ = a₁ * m₂ + 1) (hj : j ≤ m₁) :
    j * (a₁ + a₂) / (m₁ + m₂) = j * a₁ / m₁ := by
  set f := j * a₁ / m₁ with hf
  have hf1 : f * m₁ ≤ j * a₁ := Nat.div_mul_le_self _ _
  have hf2 : j * a₁ < (f + 1) * m₁ := by
    have := Nat.lt_mul_div_succ (j * a₁) (show 0 < m₁ by omega)
    rw [← hf] at this; linarith
  apply Nat.div_eq_of_lt_le
  · have h1 : f * m₂ * m₁ ≤ j * a₂ * m₁ := by
      have : j * (a₂ * m₁) = j * (a₁ * m₂ + 1) := by rw [det]
      nlinarith
    have h2 : f * m₂ ≤ j * a₂ := Nat.le_of_mul_le_mul_right h1 (by omega)
    nlinarith
  · by_contra h
    push Not at h
    have det' : (a₂ : ℤ) * m₁ = a₁ * m₂ + 1 := by exact_mod_cast det
    have hX : (1 : ℤ) ≤ ((f : ℤ) + 1) * m₁ - j * a₁ := by
      have : (j : ℤ) * a₁ < ((f : ℤ) + 1) * m₁ := by exact_mod_cast hf2
      linarith
    have hY : (1 : ℤ) ≤ j * a₂ - ((f : ℤ) + 1) * m₂ := by
      have : ((f : ℤ) + 1) * (m₁ + m₂) ≤ j * (a₁ + a₂) := by exact_mod_cast h
      nlinarith
    have := farey_aux (by positivity) (by positivity) det' hX hY
    have : (j : ℤ) ≤ m₁ := by exact_mod_cast hj
    have : (1 : ℤ) ≤ m₂ := by exact_mod_cast hm₂
    linarith

/-- Pravá část: pro `0 ≤ i ≤ m₂` je `⌊(m₁+i)(a₁+a₂)/(m₁+m₂)⌋ = a₁ + ⌊i a₂/m₂⌋`. -/
theorem floor_right {a₁ a₂ m₁ m₂ i : ℕ} (hm₁ : 1 ≤ m₁) (hm₂ : 1 ≤ m₂)
    (det : a₂ * m₁ = a₁ * m₂ + 1) (hi : i ≤ m₂) :
    (m₁ + i) * (a₁ + a₂) / (m₁ + m₂) = a₁ + i * a₂ / m₂ := by
  set g := i * a₂ / m₂ with hg
  have hg1 : g * m₂ ≤ i * a₂ := Nat.div_mul_le_self _ _
  have hg2 : i * a₂ < (g + 1) * m₂ := by
    have := Nat.lt_mul_div_succ (i * a₂) (show 0 < m₂ by omega)
    rw [← hg] at this; linarith
  have det' : (a₂ : ℤ) * m₁ = a₁ * m₂ + 1 := by exact_mod_cast det
  apply Nat.div_eq_of_lt_le
  · -- `g m₁ ≤ i a₁ + 1`
    have h1 : g * m₁ * m₂ ≤ (i * a₁ + 1) * m₂ := by
      have : i * (a₂ * m₁) = i * (a₁ * m₂ + 1) := by rw [det]
      nlinarith
    have h2 : g * m₁ ≤ i * a₁ + 1 := Nat.le_of_mul_le_mul_right h1 (by omega)
    zify at h2 hg1 ⊢
    nlinarith
  · by_contra h
    push Not at h
    zify at h hg2 hm₁ hm₂
    -- `X = p m₁ - q a₁`, `Y = p m₂ - q a₂` s `p = g + 1`, `q = i`
    have hY : (1 : ℤ) ≤ ((g : ℤ) + 1) * m₂ - i * a₂ := by linarith
    have hXY : ((g : ℤ) + 1) * m₁ - i * a₁ + (((g : ℤ) + 1) * m₂ - i * a₂) ≤ 1 := by nlinarith
    have key : (m₂ : ℤ) * (((g : ℤ) + 1) * m₁ - i * a₁) - m₁ * (((g : ℤ) + 1) * m₂ - i * a₂) = i := by
      linear_combination (i : ℤ) * det'
    have e1 : (m₁ : ℤ) * 1 ≤ m₁ * (((g : ℤ) + 1) * m₂ - i * a₂) :=
      mul_le_mul_of_nonneg_left hY (by positivity)
    have e2 : (m₂ : ℤ) * (((g : ℤ) + 1) * m₁ - i * a₁) ≤ m₂ * 0 :=
      mul_le_mul_of_nonneg_left (by linarith) (by positivity)
    have : (0 : ℤ) ≤ i := by positivity
    linarith

/-- **Fareyův rozklad.** -/
theorem cw_append {a₁ a₂ m₁ m₂ : ℕ} (hm₁ : 1 ≤ m₁) (hm₂ : 1 ≤ m₂)
    (det : a₂ * m₁ = a₁ * m₂ + 1) :
    cw (a₁ + a₂) (m₁ + m₂) 0 = cw a₁ m₁ 0 ++ cw a₂ m₂ 0 := by
  unfold cw
  rw [List.range_add, List.map_append, List.map_map]
  congr 1
  · apply List.map_congr_left
    intro j hj
    rw [List.mem_range] at hj
    simp only [cl, Nm, add_zero]
    rw [floor_left hm₁ hm₂ det (by omega), floor_left hm₁ hm₂ det (by omega)]
  · apply List.map_congr_left
    intro i hi
    rw [List.mem_range] at hi
    simp only [Function.comp, cl, Nm, add_zero]
    rw [show m₁ + i + 1 = m₁ + (i + 1) by omega, floor_right hm₁ hm₂ det (by omega),
      floor_right hm₁ hm₂ det (by omega)]
    congr 2
    omega

/-! ### Strom ⊆ mechanická slova -/

theorem SB.floor {A B : List Bool} (h : SB [false] [true] A B) :
    A = cw (ones A) A.length 0 ∧ B = cw (ones B) B.length 0 ∧
      ones B * A.length = ones A * B.length + 1 ∧ 1 ≤ A.length ∧ 1 ≤ B.length := by
  induction h with
  | base => refine ⟨by decide, by decide, by simp, by simp, by simp⟩
  | @left A B _ ih =>
    obtain ⟨hA, hB, det, h1, h2⟩ := ih
    refine ⟨hA, ?_, ?_, h1, by simp; omega⟩
    · rw [ones_append, List.length_append, cw_append h1 h2 det]
      exact congrArg₂ _ hA hB
    · rw [ones_append, List.length_append]; nlinarith
  | @right A B _ ih =>
    obtain ⟨hA, hB, det, h1, h2⟩ := ih
    refine ⟨?_, hB, ?_, by simp; omega, h2⟩
    · rw [ones_append, List.length_append, cw_append h1 h2 det]
      exact congrArg₂ _ hA hB
    · rw [ones_append, List.length_append]; nlinarith

theorem SB.append_eq_cw {A B : List Bool} (h : SB [false] [true] A B) :
    A ++ B = cw (ones (A ++ B)) (A ++ B).length 0 := by
  obtain ⟨hA, hB, det, h1, h2⟩ := h.floor
  rw [ones_append, List.length_append, cw_append h1 h2 det]
  exact congrArg₂ _ hA hB

theorem SB.coprime {A B : List Bool} (h : SB [false] [true] A B) :
    Nat.Coprime (ones (A ++ B)) (A ++ B).length := by
  obtain ⟨-, -, det, -, -⟩ := h.floor
  rw [← Nat.isCoprime_iff_coprime]
  refine ⟨A.length, -(ones A : ℤ), ?_⟩
  have det' : (ones B : ℤ) * A.length = ones A * B.length + 1 := by exact_mod_cast det
  push_cast [ones_append, List.length_append]
  linear_combination det'

/-! ### Rotace = posun `r` v `cl` -/

theorem cl_shift (a m r j : ℕ) : cl a m r j = cl a m 0 (j + r) := by
  simp only [cl, Nm, add_zero]
  rw [show j + 1 + r = j + r + 1 by omega]

theorem cl_mod {a m : ℕ} (hm : 0 < m) (x : ℕ) : cl a m 0 (x % m) = cl a m 0 x := by
  simp only [cl, Nm, add_zero]
  conv_rhs => rw [← Nat.mod_add_div x m]
  have e1 : (x % m + m * (x / m) + 1) * a = ((x % m + 1) * a) + m * (x / m * a) := by ring
  have e2 : (x % m + m * (x / m)) * a = (x % m * a) + m * (x / m * a) := by ring
  rw [e1, e2, Nat.add_mul_div_left _ _ hm, Nat.add_mul_div_left _ _ hm]
  omega

theorem cw_rotate (a m r : ℕ) : (cw a m 0).rotate r = cw a m r := by
  apply List.ext_getElem
  · simp
  · intro i h₁ h₂
    simp only [List.length_rotate, cw_length] at h₁
    rw [List.getElem_rotate]
    simp only [cw, List.getElem_map, List.getElem_range, List.length_map, List.length_range]
    rw [cl_mod (by omega), cl_shift a m r i]

/-! ### Mechanická slova ⊆ strom -/

/-- Každá dvojice parametrů s determinantem 1 je uzlem stromu. -/
theorem SB.exists_of_det (s : ℕ) : ∀ a₁ m₁ a₂ m₂ : ℕ, m₁ + m₂ = s → 1 ≤ m₁ → 1 ≤ m₂ →
    a₁ ≤ m₁ → a₂ ≤ m₂ → a₂ * m₁ = a₁ * m₂ + 1 →
    ∃ A B, SB [false] [true] A B ∧ ones A = a₁ ∧ A.length = m₁ ∧ ones B = a₂ ∧ B.length = m₂ := by
  induction s using Nat.strong_induction_on with
  | _ s ih =>
  intro a₁ m₁ a₂ m₂ hs hm₁ hm₂ ha₁ ha₂ det
  rcases lt_trichotomy m₁ m₂ with hlt | heq | hgt
  · -- rodič `((a₁, m₁), (a₂ - a₁, m₂ - m₁))`, krok `(A, B') ↦ (A, A ++ B')`
    obtain ⟨e, rfl⟩ : ∃ e, m₂ = m₁ + e := ⟨m₂ - m₁, by omega⟩
    have ha : a₁ ≤ a₂ := by
      by_contra hc; push Not at hc
      have : a₂ * m₁ < a₁ * m₁ := Nat.mul_lt_mul_of_pos_right hc (by omega)
      nlinarith
    obtain ⟨c, rfl⟩ : ∃ c, a₂ = a₁ + c := ⟨a₂ - a₁, by omega⟩
    have det' : c * m₁ = a₁ * e + 1 := by nlinarith
    have hce : c ≤ e := by
      by_contra hc; push Not at hc
      have hm1 : m₁ = 1 := by nlinarith
      subst hm1
      have : a₁ = 0 := by nlinarith
      subst this
      omega
    obtain ⟨A, B, hAB, h1, h2, h3, h4⟩ :=
      ih (m₁ + e) (by omega) a₁ m₁ c e rfl hm₁ (by omega) ha₁ hce det'
    exact ⟨A, A ++ B, hAB.left, h1, h2, by simp [h1, h3], by simp [h2, h4]⟩
  · -- `m₁ = m₂ = 1`, kořen
    subst heq
    have hm : m₁ = 1 := by
      have h' : (a₂ - a₁) * m₁ = 1 := by rw [Nat.sub_mul]; omega
      exact Nat.eq_one_of_mul_eq_one_left h'
    subst hm
    have : a₁ = 0 ∧ a₂ = 1 := by omega
    obtain ⟨rfl, rfl⟩ := this
    exact ⟨[false], [true], SB.base, rfl, rfl, rfl, rfl⟩
  · -- rodič `((a₁ - a₂, m₁ - m₂), (a₂, m₂))`, krok `(A', B) ↦ (A' ++ B, B)`
    obtain ⟨e, rfl⟩ : ∃ e, m₁ = m₂ + e := ⟨m₁ - m₂, by omega⟩
    have ha : a₂ ≤ a₁ := by
      by_contra hc; push Not at hc
      have e1 : a₂ * (m₂ + 1) ≤ a₂ * (m₂ + e) := Nat.mul_le_mul_left _ (by omega)
      have e2 : (a₁ + 1) * m₂ ≤ a₂ * m₂ := Nat.mul_le_mul_right _ (by omega)
      nlinarith
    obtain ⟨c, rfl⟩ : ∃ c, a₁ = a₂ + c := ⟨a₁ - a₂, by omega⟩
    have det' : a₂ * e = c * m₂ + 1 := by nlinarith
    have hce : c ≤ e := by
      by_contra hc; push Not at hc
      have e1 : (e + 1) * m₂ ≤ c * m₂ := Nat.mul_le_mul_right _ (by omega)
      have e2 : a₂ * e ≤ m₂ * e := Nat.mul_le_mul_right _ ha₂
      nlinarith
    obtain ⟨A, B, hAB, h1, h2, h3, h4⟩ :=
      ih (e + m₂) (by omega) c e a₂ m₂ rfl (by omega) hm₂ hce ha₂ det'
    refine ⟨A ++ B, B, hAB.right, by simp [h1, h3]; omega, by simp [h2, h4]; omega, h3, h4⟩

/-- Bézout: Fareyovi rodiče zlomku `a/m`. -/
theorem exists_parents {a m : ℕ} (ha : 1 ≤ a) (ham : a < m) (hc : Nat.Coprime a m) :
    ∃ a₁ m₁ a₂ m₂ : ℕ, a₁ + a₂ = a ∧ m₁ + m₂ = m ∧ 1 ≤ m₁ ∧ 1 ≤ m₂ ∧ a₁ ≤ m₁ ∧ a₂ ≤ m₂ ∧
      a₂ * m₁ = a₁ * m₂ + 1 := by
  obtain ⟨m₁, hm₁m, hmod⟩ := Nat.exists_mul_mod_eq_one_of_coprime hc (by omega)
  have hm₁ : 1 ≤ m₁ := by
    rcases Nat.eq_zero_or_pos m₁ with h | h
    · subst h; simp at hmod
    · exact h
  set a₁ := a * m₁ / m with ha₁
  have hdiv : a * m₁ = a₁ * m + 1 := by
    have := Nat.div_add_mod (a * m₁) m
    rw [hmod, ← ha₁] at this
    linarith
  have h1 : a₁ < a := by
    have : a₁ * m < a * m := by
      have : a * m₁ < a * m := Nat.mul_lt_mul_of_pos_left hm₁m (by omega)
      omega
    exact Nat.lt_of_mul_lt_mul_right this
  have h2 : a₁ < m₁ := by
    have : a₁ * m < m₁ * m := by
      have : a * m₁ ≤ m * m₁ := Nat.mul_le_mul_right _ ham.le
      nlinarith
    exact Nat.lt_of_mul_lt_mul_right this
  clear_value a₁
  obtain ⟨m₂, rfl⟩ : ∃ m₂, m = m₁ + m₂ := ⟨m - m₁, by omega⟩
  obtain ⟨a₂, rfl⟩ : ∃ a₂, a = a₁ + a₂ := ⟨a - a₁, by omega⟩
  have det : a₂ * m₁ = a₁ * m₂ + 1 := by nlinarith
  refine ⟨a₁, m₁, a₂, m₂, rfl, rfl, hm₁, by omega, h2.le, ?_, det⟩
  by_contra hc'; push Not at hc'
  have e1 : (m₂ + 1) * m₁ ≤ a₂ * m₁ := Nat.mul_le_mul_right _ hc'
  have e2 : a₁ * m₂ + m₂ ≤ m₁ * m₂ := by
    have := Nat.mul_le_mul_right m₂ (show a₁ + 1 ≤ m₁ by omega)
    linarith
  nlinarith

/-- **Obrácený směr.** Pro `gcd(a, m) = 1`, `a ≤ m`, `m ≥ 1` je `cw a m 0` Christoffelovo slovo. -/
theorem cw_isChristoffel {a m : ℕ} (hm : 1 ≤ m) (ham : a ≤ m) (hc : Nat.Coprime a m) :
    IsChristoffel (cw a m 0) := by
  rcases Nat.eq_zero_or_pos a with rfl | ha
  · rw [Nat.coprime_zero_left] at hc
    subst hc
    left; decide
  rcases ham.lt_or_eq with ham | heq
  · obtain ⟨a₁, m₁, a₂, m₂, rfl, rfl, h1, h2, h3, h4, det⟩ := exists_parents ha ham hc
    obtain ⟨A, B, hAB, e1, e2, e3, e4⟩ := SB.exists_of_det _ a₁ m₁ a₂ m₂ rfl h1 h2 h3 h4 det
    right; right
    refine ⟨A, B, hAB, ?_⟩
    rw [hAB.append_eq_cw, ones_append, List.length_append, e1, e2, e3, e4]
  · rw [heq, Nat.coprime_self] at hc
    subst hc
    rw [heq]
    right; left; decide

/-- **Cíl 10 (důkazem).** Christoffelova slova jsou přesně `cw a m 0` s `gcd(a, m) = 1`. -/
theorem isChristoffel_iff_cw (W : List Bool) :
    IsChristoffel W ↔ ∃ a m : ℕ, 1 ≤ m ∧ a ≤ m ∧ Nat.Coprime a m ∧ W = cw a m 0 := by
  constructor
  · rintro (rfl | rfl | ⟨A, B, h, rfl⟩)
    · exact ⟨0, 1, le_rfl, by norm_num, by norm_num, by decide⟩
    · exact ⟨1, 1, le_rfl, le_rfl, by norm_num, by decide⟩
    · obtain ⟨-, -, -, h1, -⟩ := h.floor
      exact ⟨_, _, by simp; omega, ones_le_length _, h.coprime, h.append_eq_cw⟩
  · rintro ⟨a, m, hm, ham, hc, rfl⟩
    exact cw_isChristoffel hm ham hc

/-- **Hlavní věta ve znění s `cl` z repa, `d = +1`.** -/
theorem main_plus_cw {n : ℤ} (hn : 0 < n) {k : ℕ} (hcyc : (Td 1)^[k] n = n)
    {a m r : ℕ} (hm : 1 ≤ m) (ham : a ≤ m) (hc : Nat.Coprime a m) (hw : pw 1 n k = cw a m r) :
    n = 1 ∨ n = 2 := by
  rw [← cw_rotate] at hw
  exact main_plus hn hcyc (cw_isChristoffel hm ham hc) hw

/-- **Totéž, `d = -1`:** jen `{1}` a `{5, 7, 10}`. -/
theorem main_minus_cw {n : ℤ} (hn : 0 < n) {k : ℕ} (hcyc : (Td (-1))^[k] n = n)
    {a m r : ℕ} (hm : 1 ≤ m) (ham : a ≤ m) (hc : Nat.Coprime a m) (hw : pw (-1) n k = cw a m r) :
    n = 1 ∨ n = 5 ∨ n = 7 ∨ n = 10 := by
  rw [← cw_rotate] at hw
  exact main_minus hn hcyc (cw_isChristoffel hm ham hc) hw

end ChristoffelCycles
