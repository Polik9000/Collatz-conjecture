import MCycles.PESF.Pack

/-!
# The bitonic network only permutes slots; `sortedP` means sorted
-/

namespace MCycles.PESF

open MCycles.Join3

theorem divmod_slot {S q i b : Nat} (hS : 0 < S) (hq : 0 < q) (hb : b < S) :
    (S * i + b) / (S * q) = i / q ∧ (S * i + b) % (S * q) = S * (i % q) + b := by
  have h1 : S * (i % q) + b < S * q := by
    have := Nat.mod_lt i hq
    have : S * (i % q + 1) ≤ S * q := Nat.mul_le_mul_left _ this
    rw [Nat.mul_add, Nat.mul_one] at this; omega
  have h2 : S * i + b = S * q * (i / q) + (S * (i % q) + b) := by
    have := Nat.div_add_mod i q
    calc S * i + b = S * (q * (i / q) + i % q) + b := by rw [this]
      _ = _ := by ring
  have hpos : 0 < S * q := Nat.mul_pos hS hq
  constructor
  · rw [h2, Nat.add_comm, Nat.add_mul_div_left _ _ hpos, Nat.div_eq_of_lt h1, Nat.zero_add]
  · rw [h2, Nat.add_comm, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt h1]

/-- slots of width `S` inside blocks of width `S q` -/
theorem fld_regroup {S q : Nat} (hS : 0 < S) (hq : 0 < q) (f : Nat → Nat) (c : Nat)
    (hf : ∀ a, a < c → f a < 2 ^ (S * q)) (i : Nat) (hi : i / q < c) :
    fld S (pk (S * q) f c) i = fld S (f (i / q)) (i % q) := by
  apply Nat.eq_of_testBit_eq; intro b
  rw [testBit_fld, testBit_fld]
  by_cases hb : b < S
  · obtain ⟨e1, e2⟩ := divmod_slot (i := i) hS hq hb
    rw [testBit_eq_fld (Nat.mul_pos hS hq) _ (S * i + b), e1, e2, fld_pk _ _ _ hf, if_pos hi]
  · simp [hb]

theorem testBit_two_pow_sub_one' (k p : Nat) : (2 ^ k - 1).testBit p = decide (p < k) :=
  Nat.testBit_two_pow_sub_one k p

theorem fld_blockOnes {S h r : Nat} (hS : 0 < S) :
    fld S (2 ^ (S * h) - 1) r = if r < h then 2 ^ S - 1 else 0 := by
  apply Nat.eq_of_testBit_eq; intro b
  rw [testBit_fld, testBit_two_pow_sub_one']
  split_ifs with hr
  · rw [testBit_two_pow_sub_one']
    by_cases hb : b < S
    · have : S * r + b < S * h := by
        have : S * (r + 1) ≤ S * h := Nat.mul_le_mul_left _ hr
        rw [Nat.mul_add, Nat.mul_one] at this; omega
      simp [hb, this]
    · simp [hb]
  · rw [Nat.zero_testBit]
    by_cases hb : b < S
    · have : ¬ S * r + b < S * h := by
        have : S * h ≤ S * r := Nat.mul_le_mul_left _ (by omega)
        omega
      simp [hb, this]
    · simp [hb]

/-- `i` is the lower element of a compare-exchange pair at distance `h` -/
def low (h i : Nat) : Prop := i % (2 * h) < h

instance (h i : Nat) : Decidable (low h i) := inferInstanceAs (Decidable (_ < _))

theorem fld_mlo {S n j : Nat} (hS : 1 ≤ S) (i : Nat) :
    fld S (mlo S n j) i = if i < n ∧ low (2 ^ j) i then 2 ^ S - 1 else 0 := by
  have hS0 : 0 < S := hS
  have h2 : 2 ^ (j + 1) = 2 * 2 ^ j := by rw [Nat.pow_succ]; ring
  have hq : 0 < 2 * 2 ^ j := by positivity
  show fld S ((onesK (S * 2 ^ (j + 1)) (n / 2 ^ (j + 1) + 1) * (2 ^ (S * 2 ^ j) - 1)) % 2 ^ (S * n)) i = _
  rw [fld_mod]
  by_cases hin : i < n
  · rw [if_pos hin, onesK_eq (by rw [h2]; exact Nat.mul_pos hS0 hq), pk_mul, h2,
      fld_regroup hS0 hq _ _ (fun a _ => by
        simp only [Nat.one_mul]
        calc 2 ^ (S * 2 ^ j) - 1 < 2 ^ (S * 2 ^ j) := by have := Nat.one_le_two_pow (n := S * 2 ^ j); omega
          _ ≤ 2 ^ (S * (2 * 2 ^ j)) := Nat.pow_le_pow_right (by norm_num) (Nat.mul_le_mul_left _ (by omega))) i
      (by rw [← h2]; exact Nat.lt_succ_of_le (Nat.div_le_div_right hin.le)),
      Nat.one_mul, fld_blockOnes hS0]
    unfold low
    by_cases hl : i % (2 * 2 ^ j) < 2 ^ j <;> simp [hl, hin]
  · rw [if_neg hin]; simp [hin]

theorem mlo_lt (S n j : Nat) : mlo S n j < 2 ^ (S * n) := Nat.mod_lt _ (Nat.two_pow_pos _)

/-! ## Index arithmetic for pairs `(i, i + h)` in blocks of `2h` -/

theorem mod_add_small {K P x : Nat} (hP : P % K = 0) (hx : x < K) : (P + x) % K = x := by
  rw [Nat.add_mod, hP, Nat.zero_add, Nat.mod_mod, Nat.mod_eq_of_lt hx]

theorem low_add {h i : Nat} (hh : 0 < h) (hl : low h i) : (i + h) % (2 * h) = i % (2 * h) + h := by
  unfold low at hl
  have e := Nat.div_add_mod i (2 * h)
  have hP : (2 * h * (i / (2 * h))) % (2 * h) = 0 := Nat.mul_mod_right _ _
  have : i + h = 2 * h * (i / (2 * h)) + (i % (2 * h) + h) := by omega
  rw [this, mod_add_small hP (by omega)]

theorem not_low_add {h i : Nat} (hh : 0 < h) (hl : low h i) : ¬ low h (i + h) := by
  unfold low; rw [low_add hh hl]; omega

theorem not_low_sub {h i : Nat} (hh : 0 < h) (hl : ¬ low h i) : h ≤ i ∧ low h (i - h) ∧ i - h + h = i := by
  unfold low at hl ⊢
  have e := Nat.div_add_mod i (2 * h)
  have hm := Nat.mod_lt i (show 0 < 2 * h by omega)
  have hP : (2 * h * (i / (2 * h))) % (2 * h) = 0 := Nat.mul_mod_right _ _
  have hi : h ≤ i := by omega
  have : i - h = 2 * h * (i / (2 * h)) + (i % (2 * h) - h) := by omega
  refine ⟨hi, ?_, by omega⟩
  rw [this, mod_add_small hP (by omega)]; omega

theorem low_sub_not {h i : Nat} (hh : 0 < h) (hl : low h i) (hi : h ≤ i) : ¬ low h (i - h) := by
  intro h2
  have := not_low_add hh h2
  rw [Nat.sub_add_cancel hi] at this
  exact this hl

theorem low_add_lt {h i n : Nat} (hh : 0 < h) (hn : n % (2 * h) = 0) (hl : low h i) (hi : i < n) :
    i + h < n := by
  unfold low at hl
  have e := Nat.div_add_mod i (2 * h)
  have en := Nat.div_add_mod n (2 * h)
  rw [hn, Nat.add_zero] at en
  have hq : i / (2 * h) < n / (2 * h) := by
    apply Nat.lt_of_mul_lt_mul_left (a := 2 * h)
    omega
  have : 2 * h * (i / (2 * h) + 1) ≤ 2 * h * (n / (2 * h)) := Nat.mul_le_mul_left _ hq
  rw [Nat.mul_add, Nat.mul_one] at this
  omega

theorem not_low_top {h i n : Nat} (hh : 0 < h) (hn : n % (2 * h) = 0) (h1 : n ≤ i + h) (h2 : i < n) :
    ¬ low h i := by
  intro hl
  have := low_add_lt hh hn hl h2
  omega

/-! ## One compare-exchange step -/

theorem fld_and_ones {S x : Nat} (hx : x < 2 ^ S) : x &&& (2 ^ S - 1) = x := by
  apply Nat.eq_of_testBit_eq; intro b
  rw [Nat.testBit_and, Nat.testBit_two_pow_sub_one]
  by_cases hb : b < S
  · simp [hb]
  · have : x < 2 ^ b := Nat.lt_of_lt_of_le hx (Nat.pow_le_pow_right (by norm_num) (by omega))
    simp [hb, Nat.testBit_lt_two_pow this]

theorem xor_lt {S a b : Nat} (ha : a < 2 ^ S) (hb : b < 2 ^ S) : a ^^^ b < 2 ^ S := Nat.xor_lt_two_pow ha hb

theorem cx_spec {S m j X Dd : Nat} (hS : 1 ≤ S) (hj : j < m) (hX : X < 2 ^ (S * 2 ^ m)) :
    cx S j X (mlo S (2 ^ m) j) (guards S (2 ^ m) &&& mlo S (2 ^ m) j) Dd < 2 ^ (S * 2 ^ m) ∧
    ∀ x, Mem S (2 ^ m) X x → Mem S (2 ^ m) (cx S j X (mlo S (2 ^ m) j) (guards S (2 ^ m) &&& mlo S (2 ^ m) j) Dd) x := by
  -- names
  obtain ⟨n, hn⟩ : ∃ n, n = 2 ^ m := ⟨_, rfl⟩
  obtain ⟨h, hh⟩ : ∃ h, h = 2 ^ j := ⟨_, rfl⟩
  rw [← hn] at hX ⊢
  have hh0 : 0 < h := by rw [hh]; exact Nat.two_pow_pos _
  have hn2 : n % (2 * h) = 0 := by
    rw [hn, hh, show 2 * 2 ^ j = 2 ^ (j + 1) by rw [Nat.pow_succ]; ring]
    exact Nat.mod_eq_zero_of_dvd (Nat.pow_dvd_pow 2 (by omega))
  have hS0 : 0 < S := hS
  have hSS : 2 ^ S = 2 ^ (S - 1) * 2 := by rw [← Nat.pow_succ]; congr 1; omega
  have hXi : ∀ i, fld S X i < 2 ^ S := fun i => fld_lt S X i
  -- the pieces
  set Ml := mlo S n j with hMl
  set Hl := guards S n &&& Ml with hHl
  set A := X &&& Ml with hA
  set Bv := (X >>> (S * 2 ^ j)) &&& Ml with hBv
  set Gm := (Hl ^^^ (((Bv ||| Hl) - A) &&& Hl) ^^^ Dd) &&& Hl with hGm
  set Mx := (Gm >>> (S - 1)) * (2 ^ S - 1) with hMx
  set T := (A ^^^ Bv) &&& Mx with hT
  have eY : cx S j X Ml Hl Dd = (A ^^^ T) ||| ((Bv ^^^ T) <<< (S * 2 ^ j)) := rfl
  rw [eY]
  have fM : ∀ i, fld S Ml i = if i < n ∧ low h i then 2 ^ S - 1 else 0 := by
    intro i; rw [hMl, fld_mlo hS, hh]
  have fA : ∀ i, fld S A i = if i < n ∧ low h i then fld S X i else 0 := by
    intro i; rw [hA, fld_and, fM]; split_ifs
    · exact fld_and_ones (hXi i)
    · simp
  have fB : ∀ i, fld S Bv i = if i < n ∧ low h i then fld S X (h + i) else 0 := by
    intro i; rw [hBv, fld_and, ← hh, fld_shr, fM]; split_ifs
    · exact fld_and_ones (hXi _)
    · simp
  have fH : ∀ i, fld S Hl i = if i < n ∧ low h i then 2 ^ (S - 1) else 0 := by
    intro i; rw [hHl, fld_and, fM, fld_guards hS]
    by_cases h1 : i < n
    · by_cases h2 : low h i
      · simp only [h1, h2, and_self, if_true]; exact fld_and_ones (two_pow_pred_lt hS)
      · simp [h1, h2]
    · simp [h1]
  -- the swap bits
  have fG : ∀ i, fld S Gm i = 0 ∨ (fld S Gm i = 2 ^ (S - 1) ∧ i < n ∧ low h i) := by
    intro i; rw [hGm, fld_and, fH]
    split_ifs with hc
    · have hz := fld_lt S (Hl ^^^ (Bv ||| Hl) - A &&& Hl ^^^ Dd) i
      have hz' := Nat.lt_of_lt_of_eq hz (show 2 ^ S = 2 ^ (S - 1 + 1) by congr 1; omega)
      rw [and_two_pow_of_lt hz']
      split_ifs
      · exact Or.inr ⟨rfl, hc⟩
      · exact Or.inl rfl
    · exact Or.inl (Nat.and_zero _)
  have hGlt : Gm < 2 ^ (S * n) := Nat.lt_of_le_of_lt Nat.and_le_right
    (Nat.lt_of_le_of_lt Nat.and_le_right (mlo_lt S n j))
  set b : Nat → Nat := fun i => if fld S Gm i = 0 then 0 else 1 with hb
  have eG : Gm = pk S b n * 2 ^ (S - 1) := by
    rw [pk_mul]
    conv_lhs => rw [← pk_fld hS0 hGlt]
    apply pk_congr; intro i _
    rcases fG i with e | ⟨e, _⟩ <;> simp [hb, e]
  have hblt : ∀ i, i < n → b i < 2 ^ S := fun i _ => by
    simp only [hb]; split_ifs
    · exact Nat.two_pow_pos _
    · exact Nat.one_lt_two_pow (by omega)
  have eMx : Mx = pk S (fun i => b i * (2 ^ S - 1)) n := by
    rw [hMx, Nat.shiftRight_eq_div_pow, eG, Nat.mul_div_cancel _ (Nat.two_pow_pos _), pk_mul]
  have fMx : ∀ i, fld S Mx i = if i < n ∧ fld S Gm i ≠ 0 then 2 ^ S - 1 else 0 := by
    intro i
    rw [eMx, fld_pk S _ n (fun i hi => by
      have := Nat.one_le_two_pow (n := S)
      simp only [hb]; split_ifs <;> simp <;> omega)]
    by_cases h1 : i < n
    · by_cases h2 : fld S Gm i = 0 <;> simp [h1, h2, hb]
    · simp [h1]
  -- swap predicate
  have swlow : ∀ i, fld S Gm i ≠ 0 → i < n ∧ low h i := by
    intro i hne; rcases fG i with e | ⟨_, h1, h2⟩
    · exact absurd e hne
    · exact ⟨h1, h2⟩
  have fT : ∀ i, fld S T i = if fld S Gm i ≠ 0 then fld S A i ^^^ fld S Bv i else 0 := by
    intro i; rw [hT, fld_and, fld_xor, fMx]
    by_cases hs : fld S Gm i ≠ 0
    · have := swlow i hs
      simp only [hs, this, and_self, if_true, ne_eq, not_false_eq_true]
      exact fld_and_ones (xor_lt (fld_lt _ _ _) (fld_lt _ _ _))
    · simp [hs]
  have f1 : ∀ i, fld S (A ^^^ T) i = if fld S Gm i ≠ 0 then fld S Bv i else fld S A i := by
    intro i; rw [fld_xor, fT]; split_ifs
    · rw [← Nat.xor_assoc, Nat.xor_self, Nat.zero_xor]
    · exact Nat.xor_zero _
  have f2 : ∀ i, fld S (Bv ^^^ T) i = if fld S Gm i ≠ 0 then fld S A i else fld S Bv i := by
    intro i; rw [fld_xor, fT]; split_ifs
    · rw [Nat.xor_comm (fld S A i), ← Nat.xor_assoc, Nat.xor_self, Nat.zero_xor]
    · exact Nat.xor_zero _
  have fY : ∀ i, fld S ((A ^^^ T) ||| ((Bv ^^^ T) <<< (S * 2 ^ j))) i =
      fld S (A ^^^ T) i ||| (if i < h then 0 else fld S (Bv ^^^ T) (i - h)) := by
    intro i; rw [fld_or, fld_shl, ← hh]
  -- slots that are not low and their values
  have nl1 : ∀ i, ¬ (i < n ∧ low h i) → fld S (A ^^^ T) i = 0 := by
    intro i hc
    have hs : ¬ fld S Gm i ≠ 0 := fun hne => hc (swlow i hne)
    rw [f1]; simp only [hs, if_false, fA, hc]
  have nl2 : ∀ i, ¬ (i < n ∧ low h i) → fld S (Bv ^^^ T) i = 0 := by
    intro i hc
    have hs : ¬ fld S Gm i ≠ 0 := fun hne => hc (swlow i hne)
    rw [f2]; simp only [hs, if_false, fB, hc]
  constructor
  · -- bound
    apply lt_of_fld hS0
    intro i hi
    rw [fY, nl1 i (by omega), Nat.zero_or]
    split_ifs with h1
    · rfl
    · by_cases h3 : i - h < n
      · exact nl2 _ (fun hc => not_low_top hh0 hn2 (by omega) h3 hc.2)
      · exact nl2 _ (by omega)
  · rintro x ⟨i, hi, rfl⟩
    by_cases hl : low h i
    · by_cases hs : fld S Gm i ≠ 0
      · refine ⟨i + h, low_add_lt hh0 hn2 hl hi, ?_⟩
        rw [fY, nl1 (i + h) (fun hc => not_low_add hh0 hl hc.2), Nat.zero_or, if_neg (by omega),
          Nat.add_sub_cancel, f2, if_pos hs, fA, if_pos ⟨hi, hl⟩]
      · refine ⟨i, hi, ?_⟩
        rw [fY, f1, if_neg hs, fA, if_pos ⟨hi, hl⟩]
        split_ifs with h1
        · exact Nat.or_zero _
        · rw [nl2 _ (fun hc => low_sub_not hh0 hl (by omega) hc.2), Nat.or_zero]
    · obtain ⟨hhi, hl', he⟩ := not_low_sub hh0 hl
      have hi' : i - h < n := by omega
      by_cases hs : fld S Gm (i - h) ≠ 0
      · refine ⟨i - h, hi', ?_⟩
        rw [fY, f1, if_pos hs, fB, if_pos ⟨hi', hl'⟩, show h + (i - h) = i by omega]
        split_ifs with h1
        · exact Nat.or_zero _
        · rw [nl2 _ (fun hc => low_sub_not hh0 hl' (by omega) hc.2), Nat.or_zero]
      · refine ⟨i, hi, ?_⟩
        rw [fY, nl1 i (fun hc => hl hc.2), Nat.zero_or, if_neg (by omega), f2, if_neg hs, fB,
          if_pos ⟨hi', hl'⟩, show h + (i - h) = i by omega]

theorem Mem.trans {S n X Y : Nat} (h : ∀ x, Mem S n X x → Mem S n Y x) {Z : Nat}
    (h2 : ∀ x, Mem S n Y x → Mem S n Z x) : ∀ x, Mem S n X x → Mem S n Z x := fun x hx => h2 x (h x hx)

theorem jloop_spec {S d k : Nat} (hS : 1 ≤ S) : ∀ m X, m ≤ d → X < 2 ^ (S * 2 ^ d) →
    jloop S (2 ^ d) k m X < 2 ^ (S * 2 ^ d) ∧ ∀ x, Mem S (2 ^ d) X x → Mem S (2 ^ d) (jloop S (2 ^ d) k m X) x := by
  intro m
  induction m with
  | zero => intro X _ hX; exact ⟨hX, fun x hx => hx⟩
  | succ m ih =>
    intro X hm hX
    have e : jloop S (2 ^ d) k (m + 1) X = jloop S (2 ^ d) k m
        (cx S m X (mlo S (2 ^ d) m) (guards S (2 ^ d) &&& mlo S (2 ^ d) m) (descMask S (2 ^ d) k &&& mlo S (2 ^ d) m)) := rfl
    obtain ⟨h1, h2⟩ := cx_spec (m := d) (j := m) (Dd := descMask S (2 ^ d) k &&& mlo S (2 ^ d) m) hS (by omega) hX
    obtain ⟨h3, h4⟩ := ih _ (by omega) h1
    rw [e]
    exact ⟨h3, Mem.trans h2 h4⟩

theorem sortP_spec {S d : Nat} (hS : 1 ≤ S) (X : Nat) (hX : X < 2 ^ (S * 2 ^ d)) : ∀ d', d' ≤ d →
    sortP S (2 ^ d) X d' < 2 ^ (S * 2 ^ d) ∧ ∀ x, Mem S (2 ^ d) X x → Mem S (2 ^ d) (sortP S (2 ^ d) X d') x := by
  intro d'
  induction d' with
  | zero => intro _; exact ⟨hX, fun x hx => hx⟩
  | succ k ih =>
    intro hk
    have e : sortP S (2 ^ d) X (k + 1) = jloop S (2 ^ d) k (k + 1) (sortP S (2 ^ d) X k) := rfl
    obtain ⟨h1, h2⟩ := ih (by omega)
    obtain ⟨h3, h4⟩ := jloop_spec (k := k) hS (k + 1) _ hk h1
    rw [e]
    exact ⟨h3, Mem.trans h2 h4⟩

theorem fld_zero (S i : Nat) : fld S 0 i = 0 := by unfold fld; simp

/-- **`sortedP`**: neighbouring slots are ordered (slots below `2^{S−1}`) -/
theorem sortedP_spec {S n X : Nat} (hS : 1 ≤ S) (hX : X < 2 ^ (S * n))
    (hG : X &&& guards S n = 0) (h : sortedP S n X = true) :
    ∀ i, i + 1 < n → fld S X i ≤ fld S X (i + 1) := by
  have hS0 : 0 < S := hS
  have hsmall : ∀ i, fld S X i < 2 ^ (S - 1) := by
    intro i
    have h0 := congrArg (fun z => fld S z i) hG
    simp only [fld_and, fld_guards hS, fld_zero] at h0
    have hxi := fld_lt S X i
    by_cases hi : i < n
    · rw [if_pos hi] at h0
      have hz := Nat.lt_of_lt_of_eq hxi (show 2 ^ S = 2 ^ (S - 1 + 1) by congr 1; omega)
      rw [and_two_pow_of_lt hz] at h0
      split_ifs at h0 with hc
      · exact absurd h0 (Nat.pos_iff_ne_zero.mp (Nat.two_pow_pos _))
      · omega
    · rw [fld_of_lt hX (by omega)]; exact Nat.two_pow_pos _
  intro i hi
  obtain ⟨n', hn'⟩ : ∃ n', n' = n - 1 := ⟨_, rfl⟩
  have hsh : X >>> S = pk S (fun i => fld S X (i + 1)) n' := by
    have hlt : X >>> S < 2 ^ (S * n') := by
      rw [Nat.shiftRight_eq_div_pow, Nat.div_lt_iff_lt_mul (Nat.two_pow_pos _), ← Nat.pow_add]
      exact Nat.lt_of_lt_of_le hX (Nat.pow_le_pow_right (by norm_num) (by
        rw [hn']; cases n with
        | zero => omega
        | succ n => rw [Nat.add_sub_cancel, Nat.mul_succ]))
    rw [← pk_fld hS0 hlt]
    apply pk_congr; intro a _
    have := fld_shr S X 1 a
    rw [Nat.mul_one] at this
    rw [this, Nat.add_comm]
  have hmd : X % 2 ^ (S * n') = pk S (fun i => fld S X i) n' := by
    rw [← pk_fld hS0 (Nat.mod_lt _ (Nat.two_pow_pos _))]
    apply pk_congr; intro a ha
    rw [fld_mod, if_pos ha]
  have e : sortedP S n X = Nat.beq (geP (guards S n') (X >>> S) (X % 2 ^ (S * n'))) (guards S n') := by
    rw [hn']; rfl
  rw [e, Nat.beq_eq, hsh, hmd] at h
  have hin' : i < n' := by omega
  have := congrArg (fun z => fld S z i) h
  rw [fld_geP hS (fun a _ => hsmall (a + 1)) (fun a _ => by have := hsmall a; omega) i hin',
    fld_guards hS, if_pos hin'] at this
  split_ifs at this with hc
  · exact hc
  · exact absurd this (Nat.two_pow_pos _).ne

/-- in a sorted array, slot order follows index order -/
theorem sorted_mono {S n X : Nat} (h : ∀ i, i + 1 < n → fld S X i ≤ fld S X (i + 1)) :
    ∀ i j, i ≤ j → j < n → fld S X i ≤ fld S X j := by
  intro i j hij hj
  induction j with
  | zero => have : i = 0 := by omega
            subst this; exact le_rfl
  | succ j ih =>
    rcases Nat.lt_or_ge i (j + 1) with h1 | h1
    · exact Nat.le_trans (ih (by omega) (by omega)) (h j hj)
    · have : i = j + 1 := by omega
      subst this; exact le_rfl

end MCycles.PESF
