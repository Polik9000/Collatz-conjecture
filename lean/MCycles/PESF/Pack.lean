import MCycles.PESF.Check

/-!
# Packed slots: the facts the PESF soundness proof needs

`fld S X i` (Join3) is slot `i` of width `S`.  Bitwise operations and slot shifts act slot by slot
(`fld_and`, …); arithmetic acts slot by slot on sums `pk S f n = Σ f i 2^{S i}` without carries
(`pk_add`, `pk_sub`); `geP` compares slots (`fld_geP`).
-/

namespace MCycles.PESF

open MCycles.Join3

theorem testBit_fld (S X i b : Nat) : (fld S X i).testBit b = (decide (b < S) && X.testBit (S * i + b)) := by
  unfold fld
  rw [Nat.testBit_mod_two_pow, Nat.testBit_shiftRight]

theorem fld_lt (S X i : Nat) : fld S X i < 2 ^ S := Nat.mod_lt _ (Nat.two_pow_pos _)

theorem fld_eq_iff {S X i v : Nat} (hv : v < 2 ^ S) :
    fld S X i = v ↔ ∀ b, b < S → X.testBit (S * i + b) = v.testBit b := by
  constructor
  · intro h b hb
    have := testBit_fld S X i b
    rw [h] at this
    simp [hb] at this
    exact this.symm
  · intro h
    apply Nat.eq_of_testBit_eq
    intro b
    rw [testBit_fld]
    by_cases hb : b < S
    · simp [hb, h b hb]
    · simp only [hb, decide_false, Bool.false_and]
      exact (Nat.testBit_lt_two_pow (Nat.lt_of_lt_of_le hv (Nat.pow_le_pow_right (by norm_num) (by omega)))).symm

theorem testBit_eq_fld {S : Nat} (hS : 0 < S) (X j : Nat) :
    X.testBit j = (fld S X (j / S)).testBit (j % S) := by
  rw [testBit_fld, Nat.div_add_mod]
  simp [Nat.mod_lt _ hS]

theorem fld_ext {S : Nat} (hS : 0 < S) {X Y : Nat} (h : ∀ i, fld S X i = fld S Y i) : X = Y := by
  apply Nat.eq_of_testBit_eq
  intro j
  rw [testBit_eq_fld hS X j, testBit_eq_fld hS Y j, h]

theorem fld_and (S X Y i : Nat) : fld S (X &&& Y) i = fld S X i &&& fld S Y i := by
  apply Nat.eq_of_testBit_eq; intro b
  simp only [testBit_fld, Nat.testBit_and]
  cases decide (b < S) <;> simp

theorem fld_or (S X Y i : Nat) : fld S (X ||| Y) i = fld S X i ||| fld S Y i := by
  apply Nat.eq_of_testBit_eq; intro b
  simp only [testBit_fld, Nat.testBit_or]
  cases decide (b < S) <;> simp

theorem fld_xor (S X Y i : Nat) : fld S (X ^^^ Y) i = fld S X i ^^^ fld S Y i := by
  apply Nat.eq_of_testBit_eq; intro b
  simp only [testBit_fld, Nat.testBit_xor]
  cases decide (b < S) <;> simp

theorem fld_shr (S X m i : Nat) : fld S (X >>> (S * m)) i = fld S X (m + i) := fld_shift S X m i

theorem fld_shl (S X m i : Nat) :
    fld S (X <<< (S * m)) i = if i < m then 0 else fld S X (i - m) := by
  apply Nat.eq_of_testBit_eq; intro b
  rw [testBit_fld, Nat.testBit_shiftLeft]
  split_ifs with h
  · rw [Nat.zero_testBit]
    by_cases hb : b < S
    · have : ¬ (S * i + b ≥ S * m) := by
        have : S * (i + 1) ≤ S * m := Nat.mul_le_mul_left _ h
        rw [Nat.mul_add, Nat.mul_one] at this; omega
      simp [this]
    · simp [hb]
  · rw [testBit_fld]
    by_cases hb : b < S
    · have e : S * i + b - S * m = S * (i - m) + b := by
        rw [Nat.mul_sub]; have : S * m ≤ S * i := Nat.mul_le_mul_left _ (by omega); omega
      have : S * i + b ≥ S * m := by have : S * m ≤ S * i := Nat.mul_le_mul_left _ (by omega); omega
      simp [hb, this, e]
    · simp [hb]

theorem fld_mod (S X m i : Nat) : fld S (X % 2 ^ (S * m)) i = if i < m then fld S X i else 0 := by
  split_ifs with h
  · exact MCycles.Join3.fld_mod h
  · apply Nat.eq_of_testBit_eq; intro b
    rw [testBit_fld, Nat.testBit_mod_two_pow, Nat.zero_testBit]
    have : ¬ (S * i + b < S * m) := by
      have : S * m ≤ S * i := Nat.mul_le_mul_left _ (by omega); omega
    simp [this]

theorem fld_of_lt {S X n i : Nat} (hX : X < 2 ^ (S * n)) (hi : n ≤ i) : fld S X i = 0 := by
  have := fld_mod S X n i
  rw [Nat.mod_eq_of_lt hX, if_neg (show ¬ i < n by omega)] at this
  exact this

theorem lt_of_fld {S X n : Nat} (hS : 0 < S) (h : ∀ i, n ≤ i → fld S X i = 0) : X < 2 ^ (S * n) := by
  apply Nat.lt_pow_two_of_testBit
  intro j hj
  rw [testBit_eq_fld hS X j]
  have : n ≤ j / S := by
    rw [Nat.le_div_iff_mul_le hS]; rw [Nat.mul_comm]; exact hj
  rw [h _ this, Nat.zero_testBit]

/-! ## Sums of slots -/

/-- `Σ_{i<n} f i 2^{S i}` -/
def pk (S : Nat) (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n + 1 => pk S f n + f n * 2 ^ (S * n)

theorem pk_add (S : Nat) (f g : Nat → Nat) : ∀ n, pk S f n + pk S g n = pk S (fun i => f i + g i) n := by
  intro n; induction n with
  | zero => rfl
  | succ n ih => simp only [pk]; rw [← ih]; ring

theorem pk_mul (S : Nat) (f : Nat → Nat) (c : Nat) : ∀ n, pk S f n * c = pk S (fun i => f i * c) n := by
  intro n; induction n with
  | zero => simp [pk]
  | succ n ih => simp only [pk]; rw [← ih]; ring

theorem pk_sub (S : Nat) (f g : Nat → Nat) : ∀ n, (∀ i, i < n → g i ≤ f i) →
    pk S f n - pk S g n = pk S (fun i => f i - g i) n := by
  intro n h
  have e := pk_add S (fun i => f i - g i) g n
  have e2 : pk S (fun i => f i - g i + g i) n = pk S f n := by
    clear e
    induction n with
    | zero => rfl
    | succ n ih =>
      simp only [pk]
      rw [ih (fun i hi => h i (by omega)), Nat.sub_add_cancel (h n (by omega))]
  rw [e2] at e
  omega

theorem pk_congr (S : Nat) {f g : Nat → Nat} : ∀ n, (∀ i, i < n → f i = g i) → pk S f n = pk S g n := by
  intro n h
  induction n with
  | zero => rfl
  | succ n ih => simp only [pk]; rw [ih (fun i hi => h i (by omega)), h n (by omega)]

theorem pk_lt (S : Nat) (f : Nat → Nat) : ∀ n, (∀ i, i < n → f i < 2 ^ S) → pk S f n < 2 ^ (S * n) := by
  intro n h
  induction n with
  | zero => simp [pk]
  | succ n ih =>
    simp only [pk]
    have h1 := ih (fun i hi => h i (by omega))
    have h2 : f n + 1 ≤ 2 ^ S := h n (by omega)
    have e : 2 ^ (S * (n + 1)) = 2 ^ S * 2 ^ (S * n) := by rw [← Nat.pow_add]; congr 1; ring
    rw [e]
    calc pk S f n + f n * 2 ^ (S * n) < 2 ^ (S * n) + f n * 2 ^ (S * n) := by omega
      _ = (f n + 1) * 2 ^ (S * n) := by ring
      _ ≤ 2 ^ S * 2 ^ (S * n) := Nat.mul_le_mul_right _ h2

/-- slot `i` of `A + 2^{S m} B` (`A < 2^{S m}`) -/
theorem fld_split {S m A B : Nat} (hA : A < 2 ^ (S * m)) (i : Nat) :
    fld S (A + B * 2 ^ (S * m)) i = if i < m then fld S A i else fld S B (i - m) := by
  have e : A + B * 2 ^ (S * m) = 2 ^ (S * m) * B + A := by ring
  rw [e]
  apply Nat.eq_of_testBit_eq; intro b
  split_ifs with h
  · rw [testBit_fld, testBit_fld, Nat.testBit_two_pow_mul_add B hA]
    by_cases hb : b < S
    · have : S * i + b < S * m := by
        have : S * (i + 1) ≤ S * m := Nat.mul_le_mul_left _ h
        rw [Nat.mul_add, Nat.mul_one] at this; omega
      simp [hb, this]
    · simp [hb]
  · rw [testBit_fld, testBit_fld, Nat.testBit_two_pow_mul_add B hA]
    by_cases hb : b < S
    · have h1 : ¬ (S * i + b < S * m) := by
        have : S * m ≤ S * i := Nat.mul_le_mul_left _ (by omega); omega
      have e2 : S * i + b - S * m = S * (i - m) + b := by
        rw [Nat.mul_sub]; have : S * m ≤ S * i := Nat.mul_le_mul_left _ (by omega); omega
      simp [hb, h1, e2]
    · simp [hb]

theorem fld_pk (S : Nat) (f : Nat → Nat) : ∀ n, (∀ i, i < n → f i < 2 ^ S) →
    ∀ i, fld S (pk S f n) i = if i < n then f i else 0 := by
  intro n h
  induction n with
  | zero => intro i; simp only [pk, Nat.not_lt_zero, ite_false]; unfold fld; simp
  | succ n ih =>
    intro i
    simp only [pk]
    rw [fld_split (pk_lt S f n (fun i hi => h i (by omega))), ih (fun i hi => h i (by omega))]
    by_cases hi : i < n
    · simp [hi, show i < n + 1 by omega]
    · have hfn : f n % 2 ^ S = f n := Nat.mod_eq_of_lt (h n (by omega))
      by_cases hin : i = n
      · subst hin; simp [fld, hfn]
      · have : ¬ i < n + 1 := by omega
        simp only [hi, ite_false, this]
        unfold fld
        rw [Nat.shiftRight_eq_div_pow, Nat.div_eq_of_lt]
        · simp
        · calc f n < 2 ^ S := h n (by omega)
            _ ≤ 2 ^ (S * (i - n)) := Nat.pow_le_pow_right (by norm_num) (by
                have : 1 ≤ i - n := by omega
                calc S = S * 1 := by ring
                  _ ≤ S * (i - n) := Nat.mul_le_mul_left _ this)

theorem pk_fld {S X n : Nat} (hS : 0 < S) (hX : X < 2 ^ (S * n)) : pk S (fld S X) n = X := by
  apply fld_ext hS
  intro i
  rw [fld_pk S (fld S X) n (fun i _ => fld_lt S X i)]
  split_ifs with h
  · rfl
  · exact (fld_of_lt hX (by omega)).symm

theorem pk_succ_low (S : Nat) (f : Nat → Nat) : ∀ n,
    pk S f (n + 1) = f 0 + 2 ^ S * pk S (fun i => f (i + 1)) n := by
  intro n; induction n with
  | zero => simp [pk]
  | succ n ih =>
    rw [pk, ih, pk]
    have : 2 ^ (S * (n + 1)) = 2 ^ S * 2 ^ (S * n) := by rw [← Nat.pow_add]; congr 1; ring
    rw [this]; ring

theorem ones_pk (S : Nat) : ∀ n, ones S n = pk S (fun _ => 1) n := by
  intro n; induction n with
  | zero => rfl
  | succ n ih => rw [pk_succ_low, ← ih]; simp only [ones]; ring

theorem onesK_eq {S : Nat} (hS : 1 ≤ S) (n : Nat) : onesK S n = pk S (fun _ => 1) n := by
  rw [← ones_pk, ← ones_eq_div hS]; rfl

theorem guards_eq {S : Nat} (hS : 1 ≤ S) (n : Nat) : guards S n = pk S (fun _ => 2 ^ (S - 1)) n := by
  show 2 ^ (S - 1) * onesK S n = _
  rw [onesK_eq hS, Nat.mul_comm, pk_mul]; simp

theorem two_pow_pred_lt {S : Nat} (hS : 1 ≤ S) : 2 ^ (S - 1) < 2 ^ S :=
  Nat.pow_lt_pow_right (by norm_num) (by omega)

theorem fld_guards {S : Nat} (hS : 1 ≤ S) (n i : Nat) :
    fld S (guards S n) i = if i < n then 2 ^ (S - 1) else 0 := by
  rw [guards_eq hS, fld_pk _ _ _ (fun _ _ => two_pow_pred_lt hS)]

theorem fld_onesK {S : Nat} (hS : 1 ≤ S) (n i : Nat) : fld S (onesK S n) i = if i < n then 1 else 0 := by
  rw [onesK_eq hS, fld_pk _ _ _ (fun _ _ => Nat.one_lt_two_pow (by omega))]

theorem lor_shl_eq {A B k : Nat} (hA : A < 2 ^ k) : A ||| (B <<< k) = A + B * 2 ^ k := by
  apply Nat.eq_of_testBit_eq; intro b
  rw [show A + B * 2 ^ k = 2 ^ k * B + A by ring, Nat.testBit_or, Nat.testBit_shiftLeft,
    Nat.testBit_two_pow_mul_add B hA]
  by_cases hb : b < k
  · simp [hb, show ¬ (b ≥ k) by omega]
  · have : A.testBit b = false := Nat.testBit_lt_two_pow (Nat.lt_of_lt_of_le hA (Nat.pow_le_pow_right (by norm_num) (by omega)))
    simp [hb, this, show b ≥ k by omega]

theorem lor_two_pow {a k : Nat} (ha : a < 2 ^ k) : a ||| 2 ^ k = a + 2 ^ k := by
  have := lor_shl_eq (B := 1) ha
  rw [Nat.one_shiftLeft, Nat.one_mul] at this
  exact this

theorem testBit_of_two_pow_le {z k : Nat} (hz : z < 2 ^ (k + 1)) :
    z.testBit k = decide (2 ^ k ≤ z) := by
  by_cases h : 2 ^ k ≤ z
  · have hr : z - 2 ^ k < 2 ^ k := by rw [Nat.pow_succ] at hz; omega
    have e : z = 2 ^ k * 1 + (z - 2 ^ k) := by omega
    rw [e, Nat.testBit_two_pow_mul_add 1 hr]
    simp [h]
  · rw [Nat.testBit_lt_two_pow (by omega)]; simp [h]

theorem and_two_pow_of_lt {z k : Nat} (hz : z < 2 ^ (k + 1)) :
    z &&& 2 ^ k = if 2 ^ k ≤ z then 2 ^ k else 0 := by
  apply Nat.eq_of_testBit_eq; intro b
  rw [Nat.testBit_and, Nat.testBit_two_pow]
  by_cases hb : k = b
  · subst hb; rw [testBit_of_two_pow_le hz]
    by_cases h : 2 ^ k ≤ z <;> simp [h, Nat.testBit_two_pow]
  · by_cases h : 2 ^ k ≤ z <;> simp [h, hb, Nat.testBit_two_pow]

/-- **Slot comparison.** -/
theorem fld_geP {S n : Nat} (hS : 1 ≤ S) {xs ys : Nat → Nat} (hx : ∀ i, i < n → xs i < 2 ^ (S - 1))
    (hy : ∀ i, i < n → ys i ≤ xs i + 2 ^ (S - 1)) :
    ∀ i, i < n → fld S (geP (guards S n) (pk S xs n) (pk S ys n)) i =
      if ys i ≤ xs i then 2 ^ (S - 1) else 0 := by
  have hSS : 2 ^ S = 2 ^ (S - 1) * 2 := by rw [← Nat.pow_succ]; congr 1; omega
  have hor : pk S xs n ||| guards S n = pk S (fun i => xs i + 2 ^ (S - 1)) n := by
    apply fld_ext (S := S) (by omega); intro i
    rw [fld_or, fld_guards hS, fld_pk S xs n (fun i hi => by have := hx i hi; omega),
      fld_pk S (fun i => xs i + 2 ^ (S - 1)) n (fun i hi => by have := hx i hi; omega)]
    split_ifs with h
    · exact lor_two_pow (hx i h)
    · simp
  intro i hi
  show fld S ((pk S xs n ||| guards S n) - pk S ys n &&& guards S n) i = _
  rw [hor, pk_sub _ _ _ n hy, fld_and, fld_guards hS, if_pos hi,
    fld_pk S (fun i => xs i + 2 ^ (S - 1) - ys i) n (fun i hi => by have := hx i hi; omega), if_pos hi]
  have hz : xs i + 2 ^ (S - 1) - ys i < 2 ^ (S - 1 + 1) := by
    rw [show S - 1 + 1 = S by omega, hSS]; have := hx i hi; omega
  rw [and_two_pow_of_lt hz]
  by_cases h : ys i ≤ xs i
  · simp [h, show 2 ^ (S - 1) ≤ xs i + 2 ^ (S - 1) - ys i by omega]
  · simp [h, show ¬ 2 ^ (S - 1) ≤ xs i + 2 ^ (S - 1) - ys i by omega]

theorem fld_maskOf {S : Nat} (hS : 1 ≤ S) : ∀ (is : List Nat) i, fld S (maskOf S is) i ≠ 0 → i ∈ is := by
  intro is
  induction is with
  | nil => intro i h; exact absurd (show fld S 0 i = 0 by unfold fld; simp) h
  | cons i0 is ih =>
    intro i h
    have e : maskOf S (i0 :: is) = (2 ^ (S - 1) <<< (S * i0)) ||| maskOf S is := rfl
    rw [e, fld_or, fld_shl] at h
    by_cases h1 : fld S (maskOf S is) i = 0
    · rw [h1, Nat.or_zero] at h
      split_ifs at h with hlt
      · exact absurd rfl h
      · by_cases hi : i = i0
        · subst hi; simp
        · have : 1 ≤ i - i0 := by omega
          have hz : fld S (2 ^ (S - 1)) (i - i0) = 0 := fld_of_lt (n := 1)
            (by simpa using two_pow_pred_lt hS) this
          exact absurd hz h
    · exact List.mem_cons_of_mem _ (ih i h1)

/-! ## Membership, building and concatenation -/

/-- `x` is one of the first `n` slots of `X` -/
def Mem (S n X x : Nat) : Prop := ∃ i, i < n ∧ fld S X i = x

theorem concat_lt {S m n A B : Nat} (hA : A < 2 ^ (S * m)) (hB : B < 2 ^ (S * n)) :
    A + B * 2 ^ (S * m) < 2 ^ (S * (m + n)) := by
  have e : 2 ^ (S * (m + n)) = 2 ^ (S * n) * 2 ^ (S * m) := by rw [← Nat.pow_add]; congr 1; ring
  rw [e]
  calc A + B * 2 ^ (S * m) < 2 ^ (S * m) + B * 2 ^ (S * m) := by omega
    _ = (B + 1) * 2 ^ (S * m) := by ring
    _ ≤ 2 ^ (S * n) * 2 ^ (S * m) := Nat.mul_le_mul_right _ hB

theorem build_spec (S : Nat) (g : Nat → Nat) : ∀ d lo, (∀ j, j < 2 ^ d → g (lo + j) < 2 ^ S) →
    build S g d lo < 2 ^ (S * 2 ^ d) ∧ ∀ j, j < 2 ^ d → fld S (build S g d lo) j = g (lo + j) := by
  intro d
  induction d with
  | zero =>
    intro lo h
    have h0 := h 0 (by simp)
    simp only [Nat.add_zero] at h0
    refine ⟨by show g lo < 2 ^ (S * 2 ^ 0); simpa using h0, fun j hj => ?_⟩
    have : j = 0 := by simpa using hj
    subst this
    show fld S (g lo) 0 = g (lo + 0)
    simp [fld, Nat.mod_eq_of_lt h0]
  | succ d ih =>
    intro lo h
    have hp : 2 ^ (d + 1) = 2 ^ d + 2 ^ d := by rw [Nat.pow_succ]; ring
    obtain ⟨h1, f1⟩ := ih lo (fun j hj => h j (by omega))
    obtain ⟨h2, f2⟩ := ih (lo + 2 ^ d) (fun j hj => by rw [Nat.add_assoc]; exact h _ (by omega))
    have e : build S g (d + 1) lo = build S g d lo ||| (build S g d (lo + 2 ^ d) <<< (S * 2 ^ d)) := rfl
    rw [e, lor_shl_eq h1]
    refine ⟨by rw [hp]; exact concat_lt h1 h2, fun j hj => ?_⟩
    rw [fld_split h1]
    split_ifs with hj'
    · exact f1 j hj'
    · rw [f2 (j - 2 ^ d) (by omega)]; congr 1; omega

theorem grpCat_spec (S g : Nat) (F : Nat → Nat) : ∀ cnt lo, (∀ j, j < cnt * 2 ^ g → F (lo + j) < 2 ^ S) →
    grpCat S g F cnt lo < 2 ^ (S * (cnt * 2 ^ g)) ∧
      ∀ j, j < cnt * 2 ^ g → fld S (grpCat S g F cnt lo) j = F (lo + j) := by
  intro cnt
  induction cnt with
  | zero => intro lo _; exact ⟨by simp [grpCat], fun j hj => by simp at hj⟩
  | succ cnt ih =>
    intro lo h
    have hc : (cnt + 1) * 2 ^ g = 2 ^ g + cnt * 2 ^ g := by ring
    obtain ⟨h1, f1⟩ := build_spec S F g lo (fun j hj => h j (by rw [hc]; omega))
    obtain ⟨h2, f2⟩ := ih (lo + 2 ^ g) (fun j hj => by rw [Nat.add_assoc]; exact h _ (by rw [hc]; omega))
    have e : grpCat S g F (cnt + 1) lo = build S F g lo ||| (grpCat S g F cnt (lo + 2 ^ g) <<< (S * 2 ^ g)) := rfl
    rw [e, lor_shl_eq h1]
    refine ⟨by rw [hc]; exact concat_lt h1 h2, fun j hj => ?_⟩
    rw [fld_split h1]
    split_ifs with hj'
    · exact f1 j hj'
    · rw [f2 (j - 2 ^ g) (by rw [hc] at hj; omega)]; congr 1; omega

/-- `x` is a slot of one of the pieces -/
def InPieces (S : Nat) : List Nat → List Nat → Nat → Prop
  | p :: ps, n :: ns, x => Mem S n p x ∨ InPieces S ps ns x
  | _, _, _ => False

theorem catL_spec {S : Nat} : ∀ (ps ns : List Nat), (catL S ps ns).2.2 = true →
    (catL S ps ns).1 < 2 ^ (S * (catL S ps ns).2.1) ∧
      ∀ x, Mem S (catL S ps ns).2.1 (catL S ps ns).1 x ↔ InPieces S ps ns x := by
  intro ps
  induction ps with
  | nil =>
    intro ns h
    cases ns with
    | nil => exact ⟨by simp [catL], fun x => ⟨fun ⟨i, hi, _⟩ => by simp [catL] at hi, fun h => h.elim⟩⟩
    | cons n ns => simp [catL] at h
  | cons p ps ih =>
    intro ns h
    cases ns with
    | nil => simp [catL] at h
    | cons n ns =>
      have e : catL S (p :: ps) (n :: ns) = (p ||| ((catL S ps ns).1 <<< (S * n)),
          n + (catL S ps ns).2.1, Nat.blt p (2 ^ (S * n)) && (catL S ps ns).2.2) := rfl
      rw [e] at h ⊢
      dsimp only at h ⊢
      simp only [Bool.and_eq_true, Nat.blt_eq] at h
      obtain ⟨hp, hr⟩ := h
      obtain ⟨hlt, hmem⟩ := ih ns hr
      rw [lor_shl_eq hp]
      refine ⟨concat_lt hp hlt, fun x => ?_⟩
      show Mem S _ _ x ↔ Mem S n p x ∨ InPieces S ps ns x
      rw [← hmem]
      constructor
      · rintro ⟨i, hi, hx⟩
        rw [fld_split hp] at hx
        split_ifs at hx with h1
        · exact Or.inl ⟨i, h1, hx⟩
        · exact Or.inr ⟨i - n, by omega, hx⟩
      · rintro (⟨i, hi, hx⟩ | ⟨i, hi, hx⟩)
        · exact ⟨i, by omega, by rw [fld_split hp, if_pos hi]; exact hx⟩
        · exact ⟨n + i, by omega, by rw [fld_split hp, if_neg (by omega)]; simpa using hx⟩

end MCycles.PESF
