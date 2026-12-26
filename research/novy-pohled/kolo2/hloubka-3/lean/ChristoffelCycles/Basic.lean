import Mathlib

/-!
# Algebraické jádro: `S`, `D`, `E` a Sternův–Brocotův (Christoffelův) strom

Slovo je `List Bool`; `true` znamená lichý krok `T(n) = (3n + d)/2`, `false` sudý krok `n/2`.

* `ones w` = počet písmen `true` (v textu `u`), `w.length` = délka (v textu `k`).
* `S [] = 0`, `S (b :: w) = (if b then 3 ^ ones w else 0) + 2 * S w`.
  Rozepsáno: `S w = ∑ 2^i · 3^(počet true za pozicí i)` přes pozice `i` s `w[i] = true`
  (věta `S_eq_sum`), tj. `∑ 3^(u-1-j) 2^(a_j)`, kde `a_j` je pozice `j`-té jedničky.
* `D w = 2^k - 3^u ∈ ℤ`, `E X Y = S X * D Y - S Y * D X`.

Hlavní výsledky tohoto souboru:
* `S_append : S (X ++ Y) = 3 ^ ones Y * S X + 2 ^ X.length * S Y`,
* `E_left : E X (X ++ Y) = 2 ^ X.length * E X Y`, `E_right : E (X ++ Y) Y = 3 ^ ones Y * E X Y`,
* `SB X₀ Y₀ A B` (induktivní strom) a `SB.E_eq : ∃ a b, E A B = 2^a * 3^b * E X₀ Y₀`.
-/

namespace ChristoffelCycles

/-- Počet lichých kroků (`true`) ve slově. -/
def ones (w : List Bool) : ℕ := w.count true

@[simp] theorem ones_nil : ones [] = 0 := rfl

@[simp] theorem ones_cons (b : Bool) (w : List Bool) :
    ones (b :: w) = (if b then 1 else 0) + ones w := by
  cases b
  · simp [ones]
  · simp [ones]; omega

@[simp] theorem ones_append (X Y : List Bool) : ones (X ++ Y) = ones X + ones Y :=
  List.count_append

theorem ones_le_length (w : List Bool) : ones w ≤ w.length := List.count_le_length

/-- `S(w) = ∑ 3^{u-1-i} 2^{a_i}` zadaná rekurzí zepředu. -/
def S : List Bool → ℤ
  | [] => 0
  | b :: w => (if b then (3 : ℤ) ^ ones w else 0) + 2 * S w

@[simp] theorem S_nil : S [] = 0 := rfl

@[simp] theorem S_cons (b : Bool) (w : List Bool) :
    S (b :: w) = (if b then (3 : ℤ) ^ ones w else 0) + 2 * S w := rfl

/-- `D(w) = 2^k - 3^u`. -/
def D (w : List Bool) : ℤ := 2 ^ w.length - 3 ^ ones w

/-- `E(X, Y) = S(X) D(Y) - S(Y) D(X)`. -/
def E (X Y : List Bool) : ℤ := S X * D Y - S Y * D X

/-- Rozepsaný tvar: součet přes pozice `i` písmen `true`, člen `2^i · 3^(ones (drop (i+1) w))`. -/
theorem S_eq_sum (w : List Bool) :
    S w = ∑ i ∈ Finset.range w.length,
      if w.getD i false then (2 : ℤ) ^ i * 3 ^ ones (w.drop (i + 1)) else 0 := by
  induction w with
  | nil => simp
  | cons b w ih =>
    rw [List.length_cons, Finset.sum_range_succ', S_cons, ih, Finset.mul_sum]
    simp only [List.getD_cons_succ, List.getD_cons_zero, List.drop_succ_cons, List.drop_zero,
      pow_zero, one_mul, pow_succ]
    rw [add_comm]
    congr 1
    refine Finset.sum_congr rfl fun i _ => ?_
    split <;> ring

theorem S_nonneg (w : List Bool) : 0 ≤ S w := by
  induction w with
  | nil => simp
  | cons b w ih => cases b <;> simp <;> positivity

theorem S_pos_of_ones_pos {w : List Bool} (h : 1 ≤ ones w) : 0 < S w := by
  induction w with
  | nil => simp at h
  | cons b w ih =>
    cases b
    · simp at h; have := ih h; simp; omega
    · simp; have := S_nonneg w; positivity

/-- **Cíl 1.** -/
theorem S_append (X Y : List Bool) :
    S (X ++ Y) = 3 ^ ones Y * S X + 2 ^ X.length * S Y := by
  induction X with
  | nil => simp
  | cons b X ih =>
    simp only [List.cons_append, S_cons, ih, ones_append, List.length_cons, pow_add, pow_succ]
    split <;> ring

theorem D_append (X Y : List Bool) :
    D (X ++ Y) = 2 ^ X.length * 2 ^ Y.length - 3 ^ ones X * 3 ^ ones Y := by
  simp [D, pow_add]

/-- **Cíl 2a.** `E(X, XY) = 2^{|X|} E(X, Y)`. -/
theorem E_left (X Y : List Bool) : E X (X ++ Y) = 2 ^ X.length * E X Y := by
  unfold E
  rw [D_append, S_append]
  unfold D
  ring

/-- **Cíl 2b.** `E(XY, Y) = 3^{u(Y)} E(X, Y)`. -/
theorem E_right (X Y : List Bool) : E (X ++ Y) Y = 3 ^ ones Y * E X Y := by
  unfold E
  rw [D_append, S_append]
  unfold D
  ring

/-- **Cíl 3.** Sternův–Brocotův strom dvojic slov se semenem `(X₀, Y₀)`:
z `(A, B)` vedou kroky do `(A, A ++ B)` a do `(A ++ B, B)`. -/
inductive SB (X₀ Y₀ : List Bool) : List Bool → List Bool → Prop
  | base : SB X₀ Y₀ X₀ Y₀
  | left {A B : List Bool} : SB X₀ Y₀ A B → SB X₀ Y₀ A (A ++ B)
  | right {A B : List Bool} : SB X₀ Y₀ A B → SB X₀ Y₀ (A ++ B) B

/-- **Cíl 3 (věta).** Na stromu se `E` mění jen o mocniny 2 a 3. -/
theorem SB.E_eq {X₀ Y₀ A B : List Bool} (h : SB X₀ Y₀ A B) :
    ∃ a b : ℕ, E A B = 2 ^ a * 3 ^ b * E X₀ Y₀ := by
  induction h with
  | base => exact ⟨0, 0, by simp⟩
  | @left A B _ ih =>
    obtain ⟨a, b, hab⟩ := ih
    exact ⟨A.length + a, b, by rw [E_left, hab, pow_add]; ring⟩
  | @right A B _ ih =>
    obtain ⟨a, b, hab⟩ := ih
    exact ⟨a, ones B + b, by rw [E_right, hab, pow_add]; ring⟩

end ChristoffelCycles
