import ChristoffelCycles.Basic

/-!
# Společní dělitelé `S(W)` a `D(W)`: strom, rotace, Christoffelův případ

* `dvd_E_of_dvd` (**cíl 4**): je-li `m` nesoudělné s 6, `SB X₀ Y₀ A B` a `m` dělí `S(AB)`
  i `D(AB)`, pak `m ∣ E X₀ Y₀`. Speciálně každé prvočíslo `p ≥ 5` (`prime_dvd_E_of_dvd`).
* `D_odd`, `D_not_three_dvd`, `D_isCoprime_six`: `D W` je liché (`k ≥ 1`) a nedělitelné 3
  (`u ≥ 1`). Pozor: bez `u ≥ 1` to neplatí, `D [false, false] = 3`.
* `rotate_iff` (**cíl 5**): pro `m` nesoudělné s 6 je „`m ∣ S` a `m ∣ D`“ invariantní vůči rotaci.
  Jádro: `S (false :: w) = 2 * S (w ++ [false])` a `3 * S (true :: w) - 2 * S (w ++ [true]) = -D`.
* `gcd_rotate`: když `IsCoprime (D W) 6`, je `gcd(S(rot W), D W) = gcd(S W, D W)`, a
  `gcd_dvd_E`: `gcd(S(AB), D(AB)) ∣ E X₀ Y₀`.
* `E_seed : E [false] [true] = -1` a `christoffel_gcd` (**cíl 6**):
  `Int.gcd (S ((A ++ B).rotate r)) (D ((A ++ B).rotate r)) = 1` pro každou dvojici
  `SB [false] [true] A B` a každou rotaci.
-/

namespace ChristoffelCycles

theorem isCoprime_two_of_six {m : ℤ} (h : IsCoprime m 6) : IsCoprime m 2 :=
  IsCoprime.of_mul_right_left (z := 3) (by norm_num; exact h)

theorem isCoprime_three_of_six {m : ℤ} (h : IsCoprime m 6) : IsCoprime m 3 :=
  IsCoprime.of_mul_right_right (y := 2) (by norm_num; exact h)

/-- Prvočíslo `p ≥ 5` je nesoudělné s 6. -/
theorem prime_isCoprime_six {p : ℕ} (hp : p.Prime) (h5 : 5 ≤ p) : IsCoprime (p : ℤ) 6 := by
  rw [Int.isCoprime_iff_gcd_eq_one]
  have : Nat.Coprime p 6 := by
    rw [Nat.Prime.coprime_iff_not_dvd hp]
    intro h
    have := Nat.le_of_dvd (by norm_num) h
    interval_cases p
    · norm_num at h
    · norm_num at hp
  exact this

/-- **Cíl 4.** -/
theorem dvd_E_of_dvd {m : ℤ} (hm : IsCoprime m 6) {X₀ Y₀ A B : List Bool}
    (h : SB X₀ Y₀ A B) (hS : m ∣ S (A ++ B)) (hD : m ∣ D (A ++ B)) : m ∣ E X₀ Y₀ := by
  have h2 := isCoprime_two_of_six hm
  have h3 := isCoprime_three_of_six hm
  have hE : m ∣ 2 ^ A.length * E A B := by
    rw [← E_left]
    unfold E
    exact dvd_sub (dvd_mul_of_dvd_right hD _) (dvd_mul_of_dvd_left hS _)
  have hE' : m ∣ E A B := h2.pow_right.dvd_of_dvd_mul_left hE
  obtain ⟨a, b, hab⟩ := h.E_eq
  rw [hab, mul_assoc] at hE'
  exact h3.pow_right.dvd_of_dvd_mul_left (h2.pow_right.dvd_of_dvd_mul_left hE')

/-- **Cíl 4, prvočíselné znění.** -/
theorem prime_dvd_E_of_dvd {p : ℕ} (hp : p.Prime) (h5 : 5 ≤ p) {X₀ Y₀ A B : List Bool}
    (h : SB X₀ Y₀ A B) (hS : (p : ℤ) ∣ S (A ++ B)) (hD : (p : ℤ) ∣ D (A ++ B)) :
    (p : ℤ) ∣ E X₀ Y₀ :=
  dvd_E_of_dvd (prime_isCoprime_six hp h5) h hS hD

/-! ### `D` je liché a nedělitelné třemi -/

theorem two_pow_mod_three (k : ℕ) : (2 : ℤ) ^ k % 3 = 1 ∨ (2 : ℤ) ^ k % 3 = 2 := by
  induction k with
  | zero => left; norm_num
  | succ k ih => rw [pow_succ]; omega

theorem three_pow_mod_two (u : ℕ) : (3 : ℤ) ^ u % 2 = 1 := by
  induction u with
  | zero => norm_num
  | succ u ih => rw [pow_succ]; omega

theorem D_odd {w : List Bool} (hk : 1 ≤ w.length) : D w % 2 = 1 := by
  unfold D
  obtain ⟨j, hj⟩ : ∃ j, w.length = j + 1 := ⟨w.length - 1, by omega⟩
  have h3 := three_pow_mod_two (ones w)
  rw [hj, pow_succ]
  omega

theorem D_not_three_dvd {w : List Bool} (hu : 1 ≤ ones w) : D w % 3 = 1 ∨ D w % 3 = 2 := by
  unfold D
  obtain ⟨j, hj⟩ : ∃ j, ones w = j + 1 := ⟨ones w - 1, by omega⟩
  have h2 := two_pow_mod_three w.length
  rw [hj, pow_succ]
  omega

/-- `D w` je nesoudělné s 6, když `k ≥ 1` a `u ≥ 1`. -/
theorem D_isCoprime_six {w : List Bool} (hk : 1 ≤ w.length) (hu : 1 ≤ ones w) :
    IsCoprime (D w) 6 := by
  have h2 : IsCoprime (D w) 2 := by
    have := D_odd hk
    exact ⟨1, -(D w / 2), by omega⟩
  have h3 : IsCoprime (D w) 3 := by
    rcases D_not_three_dvd hu with h | h
    · exact ⟨1, -(D w / 3), by omega⟩
    · exact ⟨-1, (D w + 1) / 3, by omega⟩
  have := h2.mul_right h3
  norm_num at this
  exact this

/-! ### Rotace (**cíl 5**) -/

theorem D_rotate (W : List Bool) (n : ℕ) : D (W.rotate n) = D W := by
  simp [D, ones, (List.rotate_perm W n).count_eq]

theorem S_cons_false (w : List Bool) : S (false :: w) = 2 * S (w ++ [false]) := by
  simp [S_append]

theorem S_cons_true (w : List Bool) :
    3 * S (true :: w) - 2 * S (w ++ [true]) = - D (true :: w) := by
  simp [S_append, D, pow_succ]
  ring

theorem D_rot1 (b : Bool) (w : List Bool) : D (w ++ [b]) = D (b :: w) := by
  unfold D; simp; ring

/-- Rotace o jedno písmeno: `m` (nesoudělné s 6) dělí `S` i `D` před rotací, právě když po ní. -/
theorem rot1_iff {m : ℤ} (hm : IsCoprime m 6) (b : Bool) (w : List Bool) :
    (m ∣ S (w ++ [b]) ∧ m ∣ D (w ++ [b])) ↔ (m ∣ S (b :: w) ∧ m ∣ D (b :: w)) := by
  rw [D_rot1]
  have h2 := isCoprime_two_of_six hm
  have h3 := isCoprime_three_of_six hm
  cases b
  · rw [S_cons_false]
    constructor
    · rintro ⟨hS, hD⟩; exact ⟨dvd_mul_of_dvd_right hS _, hD⟩
    · rintro ⟨hS, hD⟩; exact ⟨h2.dvd_of_dvd_mul_left hS, hD⟩
  · have key := S_cons_true w
    constructor
    · rintro ⟨hS, hD⟩
      refine ⟨h3.dvd_of_dvd_mul_left ?_, hD⟩
      have : 3 * S (true :: w) = 2 * S (w ++ [true]) - D (true :: w) := by linarith
      rw [this]
      exact dvd_sub (dvd_mul_of_dvd_right hS _) hD
    · rintro ⟨hS, hD⟩
      refine ⟨h2.dvd_of_dvd_mul_left ?_, hD⟩
      have : 2 * S (w ++ [true]) = 3 * S (true :: w) + D (true :: w) := by linarith
      rw [this]
      exact dvd_add (dvd_mul_of_dvd_right hS _) hD

/-- **Cíl 5.** Libovolná rotace zachová společné dělitele nesoudělné s 6 (např. prvočísla `≥ 5`). -/
theorem rotate_iff {m : ℤ} (hm : IsCoprime m 6) (W : List Bool) (n : ℕ) :
    (m ∣ S (W.rotate n) ∧ m ∣ D (W.rotate n)) ↔ (m ∣ S W ∧ m ∣ D W) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [← ih, ← List.rotate_rotate]
    generalize W.rotate n = V
    cases V with
    | nil => simp
    | cons b w => rw [List.rotate_cons_succ, List.rotate_zero]; exact rot1_iff hm b w

theorem prime_rotate_iff {p : ℕ} (hp : p.Prime) (h5 : 5 ≤ p) (W : List Bool) (n : ℕ) :
    ((p : ℤ) ∣ S (W.rotate n) ∧ (p : ℤ) ∣ D (W.rotate n)) ↔ ((p : ℤ) ∣ S W ∧ (p : ℤ) ∣ D W) :=
  rotate_iff (prime_isCoprime_six hp h5) W n

/-- Když `D W` je nesoudělné s 6, rotace nemění `gcd(S, D)`. -/
theorem gcd_rotate {W : List Bool} (hD : IsCoprime (D W) 6) (n : ℕ) :
    Int.gcd (S (W.rotate n)) (D (W.rotate n)) = Int.gcd (S W) (D W) := by
  apply Nat.dvd_antisymm
  · set g := Int.gcd (S (W.rotate n)) (D (W.rotate n)) with hg
    have hg1 : (g : ℤ) ∣ S (W.rotate n) := Int.gcd_dvd_left _ _
    have hg2 : (g : ℤ) ∣ D (W.rotate n) := Int.gcd_dvd_right _ _
    have hg2' : (g : ℤ) ∣ D W := by rw [← D_rotate W n]; exact hg2
    have hc := hD.of_isCoprime_of_dvd_left hg2'
    obtain ⟨h1, h2⟩ := (rotate_iff hc W n).1 ⟨hg1, hg2⟩
    exact Int.dvd_gcd h1 h2
  · have hg1 := Int.gcd_dvd_left (S W) (D W)
    have hg2 := Int.gcd_dvd_right (S W) (D W)
    have hc := hD.of_isCoprime_of_dvd_left hg2
    obtain ⟨h1, h2⟩ := (rotate_iff hc W n).2 ⟨hg1, hg2⟩
    exact Int.dvd_gcd h1 h2

/-- `gcd(S(W), D(W)) ∣ E(X₀, Y₀)` pro `W = A ++ B` ze stromu, když `D W` je nesoudělné s 6. -/
theorem gcd_dvd_E {X₀ Y₀ A B : List Bool} (h : SB X₀ Y₀ A B) (hD : IsCoprime (D (A ++ B)) 6) :
    (Int.gcd (S (A ++ B)) (D (A ++ B)) : ℤ) ∣ E X₀ Y₀ := by
  have hg2 := Int.gcd_dvd_right (S (A ++ B)) (D (A ++ B))
  exact dvd_E_of_dvd (hD.of_isCoprime_of_dvd_left hg2) h
    (Int.gcd_dvd_left _ _) hg2

/-- Totéž pro libovolnou rotaci `W = A ++ B`. -/
theorem gcd_rotate_dvd_E {X₀ Y₀ A B : List Bool} (h : SB X₀ Y₀ A B)
    (hD : IsCoprime (D (A ++ B)) 6) (n : ℕ) :
    (Int.gcd (S ((A ++ B).rotate n)) (D ((A ++ B).rotate n)) : ℤ) ∣ E X₀ Y₀ := by
  rw [gcd_rotate hD n]
  exact gcd_dvd_E h hD

/-- Obecné semeno: když `W = A ++ B` je neprázdné a obsahuje `true`, pak pro každou rotaci
`g = gcd(S(rot W), D(rot W))` je nesoudělné s 6 a dělí `E X₀ Y₀`; tedy `g ∣ E*(X₀, Y₀)`,
kde `E*` je `E` bez mocnin 2 a 3. -/
theorem gcd_rotate_dvd_E_of_ones {X₀ Y₀ A B : List Bool} (h : SB X₀ Y₀ A B)
    (hk : 1 ≤ (A ++ B).length) (hu : 1 ≤ ones (A ++ B)) (n : ℕ) :
    (Int.gcd (S ((A ++ B).rotate n)) (D ((A ++ B).rotate n)) : ℤ) ∣ E X₀ Y₀ ∧
      IsCoprime (Int.gcd (S ((A ++ B).rotate n)) (D ((A ++ B).rotate n)) : ℤ) 6 := by
  have hD := D_isCoprime_six hk hu
  refine ⟨gcd_rotate_dvd_E h hD n, ?_⟩
  rw [gcd_rotate hD n]
  exact hD.of_isCoprime_of_dvd_left (Int.gcd_dvd_right _ _)

/-! ### Christoffelův případ (**cíl 6**) -/

theorem E_seed : E [false] [true] = -1 := by
  norm_num [E, D]

/-- Ve stromu se semenem `([false], [true])` je `A` neprázdné a `B` obsahuje `true`. -/
theorem SB.christoffel_pos {A B : List Bool} (h : SB [false] [true] A B) :
    1 ≤ A.length ∧ 1 ≤ ones B := by
  induction h with
  | base => simp
  | @left A B _ ih => simp only [ones_append]; omega
  | @right A B _ ih => simp only [List.length_append]; omega

theorem SB.christoffel_D_isCoprime_six {A B : List Bool} (h : SB [false] [true] A B) :
    IsCoprime (D (A ++ B)) 6 := by
  obtain ⟨h1, h2⟩ := h.christoffel_pos
  exact D_isCoprime_six (by simp; omega) (by simp; omega)

/-- **Cíl 6.** Pro Christoffelovo slovo `W = A ++ B` a každou jeho rotaci je `gcd(S, D) = 1`. -/
theorem christoffel_gcd {A B : List Bool} (h : SB [false] [true] A B) (n : ℕ) :
    Int.gcd (S ((A ++ B).rotate n)) (D ((A ++ B).rotate n)) = 1 := by
  have hdvd := gcd_rotate_dvd_E h h.christoffel_D_isCoprime_six n
  rw [E_seed, dvd_neg] at hdvd
  exact Nat.dvd_one.mp (Int.natCast_dvd_natCast.mp hdvd)

end ChristoffelCycles
