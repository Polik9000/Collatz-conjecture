import MCycles.PESF.Sort

/-!
# Slot layout and slot-wise masks (PESF soundness, part 1)

A slot is `mkS V t k ℓ = V·2^{TB} + t·2^{LB+KB} + k·2^{LB} + ℓ` (`TB = LB + KB + 2`, tag `t < 4`).
The masks of pass 1 and 2 (tags, value fields, comparisons) are evaluated slot by slot.
-/

namespace MCycles.PESF

open MCycles.Join3 Collatz.TwoRise

def mkS (LB KB V t k l : Nat) : Nat := V * 2 ^ (LB + KB + 2) + t * 2 ^ (LB + KB) + k * 2 ^ LB + l

theorem low_lt {LB KB t k l : Nat} (ht : t < 4) (hk : k < 2 ^ KB) (hl : l < 2 ^ LB) :
    t * 2 ^ (LB + KB) + k * 2 ^ LB + l < 2 ^ (LB + KB + 2) := by
  have e1 : 2 ^ (LB + KB + 2) = 4 * 2 ^ (LB + KB) := by rw [Nat.pow_add]; ring
  have e2 : 2 ^ (LB + KB) = 2 ^ KB * 2 ^ LB := by rw [Nat.pow_add]; ring
  have h1 : k * 2 ^ LB + l < 2 ^ (LB + KB) := by
    rw [e2]
    calc k * 2 ^ LB + l < k * 2 ^ LB + 2 ^ LB := by omega
      _ = (k + 1) * 2 ^ LB := by ring
      _ ≤ 2 ^ KB * 2 ^ LB := Nat.mul_le_mul_right _ hk
  rw [e1]
  calc t * 2 ^ (LB + KB) + k * 2 ^ LB + l < t * 2 ^ (LB + KB) + 2 ^ (LB + KB) := by omega
    _ = (t + 1) * 2 ^ (LB + KB) := by ring
    _ ≤ 4 * 2 ^ (LB + KB) := Nat.mul_le_mul_right _ ht

theorem mkS_V {LB KB V t k l : Nat} (ht : t < 4) (hk : k < 2 ^ KB) (hl : l < 2 ^ LB) :
    mkS LB KB V t k l >>> (LB + KB + 2) = V := by
  rw [Nat.shiftRight_eq_div_pow, mkS, Nat.add_assoc, Nat.add_assoc, ← Nat.add_assoc (t * _)]
  rw [Nat.add_comm, Nat.add_mul_div_right _ _ (Nat.two_pow_pos _), Nat.div_eq_of_lt (low_lt ht hk hl),
    Nat.zero_add]

theorem mkS_lt {LB KB V t k l : Nat} (ht : t < 4) (hk : k < 2 ^ KB) (hl : l < 2 ^ LB) :
    mkS LB KB V t k l < (V + 1) * 2 ^ (LB + KB + 2) := by
  have := low_lt ht hk hl
  unfold mkS; rw [Nat.add_mul, Nat.one_mul]; omega

theorem mkS_ge (LB KB V t k l : Nat) : V * 2 ^ (LB + KB + 2) ≤ mkS LB KB V t k l := by
  unfold mkS; omega

theorem mkS_l {LB KB V t k l : Nat} (hl : l < 2 ^ LB) : mkS LB KB V t k l % 2 ^ LB = l := by
  have e : mkS LB KB V t k l = l + 2 ^ LB * (V * 2 ^ (KB + 2) + t * 2 ^ KB + k) := by
    unfold mkS
    rw [show LB + KB + 2 = LB + (KB + 2) by omega, Nat.pow_add, Nat.pow_add]; ring
  rw [e, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt hl]

theorem mkS_k {LB KB V t k l : Nat} (hk : k < 2 ^ KB) (hl : l < 2 ^ LB) :
    (mkS LB KB V t k l >>> LB) % 2 ^ KB = k := by
  have e : mkS LB KB V t k l = (k + 2 ^ KB * (V * 4 + t)) * 2 ^ LB + l := by
    unfold mkS
    rw [show LB + KB + 2 = KB + 2 + LB by omega, show LB + KB = KB + LB by omega, Nat.pow_add, Nat.pow_add,
      Nat.pow_add]; ring
  rw [e, Nat.shiftRight_eq_div_pow, Nat.add_comm _ l, Nat.add_mul_div_right _ _ (Nat.two_pow_pos _),
    Nat.div_eq_of_lt hl, Nat.zero_add, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt hk]

theorem mkS_tag {LB KB V t k l : Nat} (hk : k < 2 ^ KB) (hl : l < 2 ^ LB) :
    mkS LB KB V t k l >>> (LB + KB) = V * 4 + t := by
  have e : mkS LB KB V t k l = (V * 4 + t) * 2 ^ (LB + KB) + (k * 2 ^ LB + l) := by
    unfold mkS; rw [Nat.pow_add 2 (LB + KB) 2]; ring
  have h1 : k * 2 ^ LB + l < 2 ^ (LB + KB) := by
    rw [Nat.pow_add, Nat.mul_comm (2 ^ LB)]
    calc k * 2 ^ LB + l < k * 2 ^ LB + 2 ^ LB := by omega
      _ = (k + 1) * 2 ^ LB := by ring
      _ ≤ 2 ^ KB * 2 ^ LB := Nat.mul_le_mul_right _ hk
  rw [e, Nat.shiftRight_eq_div_pow, Nat.add_comm, Nat.add_mul_div_right _ _ (Nat.two_pow_pos _),
    Nat.div_eq_of_lt h1, Nat.zero_add]

theorem mkS_fbit {LB KB V t k l : Nat} (hk : k < 2 ^ KB) (hl : l < 2 ^ LB) :
    (mkS LB KB V t k l).testBit (LB + KB) = decide (t % 2 = 1) := by
  have h : (mkS LB KB V t k l >>> (LB + KB)).testBit 0 = (mkS LB KB V t k l).testBit (LB + KB + 0) :=
    Nat.testBit_shiftRight _
  rw [Nat.add_zero] at h
  rw [← h, mkS_tag hk hl, Nat.testBit_zero, show (V * 4 + t) % 2 = t % 2 by omega]

theorem mkS_sbit {LB KB V t k l : Nat} (ht : t < 4) (hk : k < 2 ^ KB) (hl : l < 2 ^ LB) :
    (mkS LB KB V t k l).testBit (LB + KB + 1) = decide (t / 2 = 1) := by
  have h : (mkS LB KB V t k l >>> (LB + KB)).testBit 1 = (mkS LB KB V t k l).testBit (LB + KB + 1) :=
    Nat.testBit_shiftRight _
  rw [← h, mkS_tag hk hl, Nat.testBit_succ, Nat.testBit_zero, show (V * 4 + t) / 2 % 2 = t / 2 by omega]

theorem mkS_add_V (LB KB V t k l D : Nat) :
    mkS LB KB V t k l + D * 2 ^ (LB + KB + 2) = mkS LB KB (V + D) t k l := by unfold mkS; ring

theorem qSlot_eq (LB KB w e V k0 l0 : Nat) : qSlot LB KB w e V k0 l0 =
    if l0 ≤ e then mkS LB KB (((V >>> e + 2 ^ w - 1) % 2 ^ w) <<< e) 0 k0 l0 else mkS LB KB V 2 k0 l0 := by
  unfold qSlot mkS
  by_cases h : l0 ≤ e
  · have hb : Nat.ble l0 e = true := Nat.ble_eq.mpr h
    rw [hb, if_pos h]
    simp only [cond_true, Nat.add_eq, Nat.sub_eq, mod_eq', pow_eq', shiftRight_eq', shl_eq'', Nat.shiftLeft_eq]
    rw [show LB + KB + 2 = LB + KB + 2 by rfl]; ring
  · have hb : Nat.ble l0 e = false := by
      cases h' : Nat.ble l0 e
      · rfl
      · exact absurd (Nat.ble_eq.mp h') h
    rw [hb, if_neg h]
    simp only [cond_false, Nat.add_eq, pow_eq', shl_eq'', Nat.shiftLeft_eq]
    rw [Nat.pow_succ]; ring

theorem fSlot_eq (LB KB V K : Nat) : fSlot LB KB V K = mkS LB KB V 1 K 0 := by
  unfold fSlot mkS; simp only [Nat.add_eq, pow_eq', shl_eq'', Nat.shiftLeft_eq]; ring

/-! ## Guard-bit masks -/

def gb (S : Nat) (b : Bool) : Nat := if b then 2 ^ (S - 1) else 0

theorem gb_and (S : Nat) (a b : Bool) : gb S a &&& gb S b = gb S (a && b) := by
  cases a <;> cases b <;> simp [gb]

theorem gb_or (S : Nat) (a b : Bool) : gb S a ||| gb S b = gb S (a || b) := by
  cases a <;> cases b <;> simp [gb]

theorem gb_xor (S : Nat) (a b : Bool) : gb S a ^^^ gb S b = gb S (xor a b) := by
  cases a <;> cases b <;> simp [gb]

theorem gb_ne {S : Nat} {b : Bool} (h : gb S b ≠ 0) : b = true := by
  cases b
  · simp [gb] at h
  · rfl

theorem gb_true_ne (S : Nat) : gb S true ≠ 0 := by simp [gb]

theorem fld_guards' {S : Nat} (hS : 1 ≤ S) (n i : Nat) : fld S (guards S n) i = gb S (decide (i < n)) := by
  rw [fld_guards hS]; unfold gb; by_cases h : i < n <;> simp [h]

/-- slot `i` of `(X ≫ s)` has bit `0` = bit `s` of slot `i` of `X` -/
theorem fld_shr_bit {S X s : Nat} (hs : s < S) (i : Nat) :
    (fld S (X >>> s) i).testBit 0 = (fld S X i).testBit s := by
  rw [testBit_fld, testBit_fld, Nat.testBit_shiftRight]
  simp [show 0 < S by omega, hs]
  congr 1; ring

theorem fld_and_onesK {S : Nat} (hS : 1 ≤ S) (Y n i : Nat) :
    fld S (Y &&& onesK S n) i = if i < n ∧ (fld S Y i).testBit 0 then 1 else 0 := by
  rw [fld_and, fld_onesK hS]
  by_cases h : i < n
  · simp only [h, if_true, true_and, Nat.and_one_is_mod]
    by_cases hb : (fld S Y i).testBit 0
    · rw [if_pos hb]; rw [Nat.testBit_zero] at hb; simpa using hb
    · rw [if_neg hb]; rw [Nat.testBit_zero] at hb; simpa using hb
  · simp [h]

/-- `((Y & O) ≪ (S − 1))`: the guard of slot `i` is bit `0` of slot `i` of `Y` -/
theorem fld_gmask {S : Nat} (hS : 1 ≤ S) (Y n i : Nat) :
    fld S ((Y &&& onesK S n) <<< (S - 1)) i = gb S (decide (i < n) && (fld S Y i).testBit 0) := by
  have hS0 : 0 < S := by omega
  have hZ : Y &&& onesK S n < 2 ^ (S * n) := by
    have : onesK S n < 2 ^ (S * n) := by
      rw [onesK_eq hS]; exact pk_lt S _ n (fun _ _ => Nat.one_lt_two_pow (by omega))
    exact Nat.lt_of_le_of_lt Nat.and_le_right this
  have hz1 : ∀ j, fld S (Y &&& onesK S n) j ≤ 1 := by
    intro j; rw [fld_and_onesK hS]; split_ifs <;> omega
  rw [Nat.shiftLeft_eq, ← pk_fld hS0 hZ, pk_mul,
    fld_pk S _ n (fun j _ => by
      have := hz1 j
      calc fld S (Y &&& onesK S n) j * 2 ^ (S - 1) ≤ 1 * 2 ^ (S - 1) := Nat.mul_le_mul_right _ this
        _ < 2 ^ S := by rw [Nat.one_mul]; exact two_pow_pred_lt hS)]
  unfold gb
  by_cases h : i < n
  · rw [if_pos h, fld_and_onesK hS]
    by_cases hb : (fld S Y i).testBit 0 <;> simp [h, hb]
  · simp [h]

/-- a value field masked out of every slot -/
theorem fld_and_const {S : Nat} (hS : 1 ≤ S) {c : Nat} (hc : c < 2 ^ S) (X n i : Nat) :
    fld S (X &&& (c * onesK S n)) i = if i < n then fld S X i &&& c else 0 := by
  have e : c * onesK S n = pk S (fun _ => c) n := by
    rw [onesK_eq hS, Nat.mul_comm, pk_mul]; simp
  rw [fld_and, e, fld_pk S _ n (fun _ _ => hc)]
  split_ifs <;> simp

theorem and_shl_mask {y T m : Nat} (hy : y < 2 ^ (T + m)) : y &&& ((2 ^ m - 1) <<< T) = (y >>> T) <<< T := by
  apply Nat.eq_of_testBit_eq; intro b
  rw [Nat.testBit_and, Nat.testBit_shiftLeft, Nat.testBit_shiftLeft, Nat.testBit_shiftRight]
  by_cases hb : T ≤ b
  · simp only [hb, decide_true, Bool.true_and, testBit_two_pow_sub_one']
    by_cases hm : b - T < m
    · simp [hm, show T + (b - T) = b by omega]
    · have : y.testBit b = false := Nat.testBit_lt_two_pow (Nat.lt_of_lt_of_le hy
        (Nat.pow_le_pow_right (by norm_num) (by omega)))
      simp [hm, this, show T + (b - T) = b by omega]
  · simp [hb]

/-- the low `m` bits of `(slot ≫ s)` in each slot -/
theorem fld_shr_and {S : Nat} (hS : 1 ≤ S) {s m : Nat} (hsm : s + m ≤ S) (X n i : Nat) :
    fld S ((X >>> s) &&& ((2 ^ m - 1) * onesK S n)) i = if i < n then (fld S X i >>> s) % 2 ^ m else 0 := by
  have hc : 2 ^ m - 1 < 2 ^ S := by
    have := Nat.pow_le_pow_right (show 0 < 2 by norm_num) (show m ≤ S by omega)
    have := Nat.two_pow_pos m; omega
  rw [fld_and_const hS hc]
  split_ifs with h
  · rw [Nat.and_two_pow_sub_one_eq_mod]
    apply Nat.eq_of_testBit_eq; intro b
    rw [Nat.testBit_mod_two_pow, Nat.testBit_mod_two_pow, Nat.testBit_shiftRight, testBit_fld, testBit_fld,
      Nat.testBit_shiftRight]
    by_cases hb : b < m
    · simp [hb, show b < S by omega, show s + b < S by omega]; congr 1; ring
    · simp [hb]
  · rfl

end MCycles.PESF
