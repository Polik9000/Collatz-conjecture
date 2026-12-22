import MCycles.PESF.Check
import Mathlib.Tactic.Linarith

/-!
# Arithmetic of PESF: the windows of a violation, Lemma S, the side branch
-/

namespace MCycles.PESF

open Collatz.TwoRise Collatz.ThreeRise MCycles.Join3

/-- The congruence behind Join3's `key` (its proof up to the window step): a violation with
`1 ≤ k₁ < A` gives `U ≡ â + 2^{k₁} Y (mod 2^{P+w})` with `P = A − 1`, `â 2^{ℓ₀} < 2^{P+1}`. -/
theorem keyCore {N B w W k0 l0 k1 l1 k2 a a1 a2 c0 c : Nat}
    (hc0 : 3 ^ k0 * c0 % 2 ^ W = 1) (hc : 3 ^ (k0 + k1) * c % 2 ^ W = 1)
    (h0 : 3 ^ k0 * a + 2 ^ l0 = 2 ^ (l0 + k1) * a1 + 1)
    (h1 : 3 ^ k1 * a1 + 2 ^ l1 = 2 ^ (l1 + k2) * a2 + 1)
    (ha : a < 2 ^ (N - k0)) (hl0 : 1 ≤ l0) (hk1 : 1 ≤ k1) (hk1A : k0 + k1 + 1 ≤ N) (hl1 : 1 ≤ l1)
    (hjW : l0 + (N - k0 - 1 + w) ≤ W) (hw : w + N ≤ B + 3) (hbad : B < k0 + k1 + k2) :
    ∃ ahi, ahi * 2 ^ l0 < 2 ^ (N - k0) ∧
      (2 ^ (N - k0 - 1 + w) + (c0 >>> l0) % 2 ^ (N - k0 - 1 + w) - c0 % 2 ^ (N - k0 - 1 + w)) %
          2 ^ (N - k0 - 1 + w) % 2 ^ (N - k0 - 1 + w) =
        (ahi + (c * (2 ^ min l1 (N + w - 1 - (k0 + k1)) - 1)) % 2 ^ (N + w - 1 - (k0 + k1)) * 2 ^ k1) %
          2 ^ (N - k0 - 1 + w) := by
  obtain ⟨P, hP⟩ : ∃ P, P = N - k0 - 1 := ⟨_, rfl⟩
  obtain ⟨L, hL⟩ : ∃ L, L = N + w - 1 - (k0 + k1) := ⟨_, rfl⟩
  rw [← hP, ← hL]
  have hPk : k1 ≤ P := by omega
  have hML : P + w = k1 + L := by omega
  have hj1 : l0 + (P + w) ≤ W := by omega
  have hj2 : l0 + (P + w) ≤ l0 + k1 + l1 + k2 := by omega
  obtain ⟨e, he⟩ := dvd3 hc0 hc h0 h1 hj1 hj2
  have ea := Nat.div_add_mod a (2 ^ l0)
  have ec := Nat.div_add_mod c0 (2 ^ l0)
  have hlo : a % 2 ^ l0 = c0 % 2 ^ l0 := by
    apply nat_mod_eq_of_int_dvd
    refine ⟨2 ^ (P + w) * e - c0 + c * 2 ^ k1 * (1 - 2 ^ l1), ?_⟩
    push_cast [pow_add] at he ⊢
    linear_combination he
  obtain ⟨ahi, hahi⟩ : ∃ x, x = a / 2 ^ l0 := ⟨_, rfl⟩
  obtain ⟨hi, hhi⟩ : ∃ x, x = c0 / 2 ^ l0 := ⟨_, rfl⟩
  obtain ⟨lo, hlo'⟩ : ∃ x, x = c0 % 2 ^ l0 := ⟨_, rfl⟩
  have ea0 := ea
  rw [← hahi, hlo, ← hlo'] at ea
  rw [← hhi, ← hlo'] at ec
  have ea' : ((2 ^ l0 * ahi + lo : Nat) : Int) = (a : Int) := by rw [ea]
  have ec' : ((2 ^ l0 * hi + lo : Nat) : Int) = (c0 : Int) := by rw [ec]
  push_cast at ea' ec'
  have hX : (ahi : Int) - hi + c0 - c * 2 ^ k1 * (1 - 2 ^ l1) = 2 ^ (P + w) * e := by
    have h2 : (2 : Int) ^ l0 ≠ 0 := pow_ne_zero _ (by norm_num)
    apply mul_left_cancel₀ h2
    push_cast [pow_add] at he ⊢
    linear_combination he + ea' - ec'
  refine ⟨ahi, ?_, ?_⟩
  · have : ahi * 2 ^ l0 ≤ a := by rw [hahi]; exact Nat.div_mul_le_self a _
    omega
  obtain ⟨u, hu⟩ : ∃ u, u = (2 ^ (P + w) + hi % 2 ^ (P + w) - c0 % 2 ^ (P + w)) % 2 ^ (P + w) :=
    ⟨_, rfl⟩
  have hud : ((2 ^ (P + w) : Nat) : Int) ∣ (u : Int) - ((hi : Int) - (c0 : Int)) := by
    rw [hu]; exact mod_sub_dvd _ hi c0 (Nat.two_pow_pos _)
  obtain ⟨l1s, hl1s⟩ : ∃ x, x = min l1 L := ⟨_, rfl⟩
  obtain ⟨Y', hY'⟩ : ∃ x, x = (c * (2 ^ l1s - 1)) % 2 ^ L := ⟨_, rfl⟩
  have hYd : ((2 ^ L : Nat) : Int) ∣ (Y' : Int) - (c : Int) * (2 ^ l1 - 1) := by
    have hd := dvd_mod_sub (c * (2 ^ l1s - 1)) (2 ^ L)
    rw [← hY'] at hd
    have h1s : 1 ≤ 2 ^ l1s := Nat.one_le_two_pow
    have hcast : ((c * (2 ^ l1s - 1) : Nat) : Int) = (c : Int) * (2 ^ l1s - 1) := by
      rw [Nat.cast_mul, Nat.cast_sub h1s]
      norm_num
    rw [hcast] at hd
    obtain ⟨s, hs⟩ := hd
    rcases (Nat.lt_or_ge L l1).symm with hle | hlt
    · have : l1s = l1 := by rw [hl1s]; exact min_eq_left hle
      rw [this] at hs
      exact ⟨s, hs⟩
    · have : l1s = L := by rw [hl1s]; exact min_eq_right hlt.le
      rw [this] at hs
      have hp : (2 : Int) ^ l1 = 2 ^ L * 2 ^ (l1 - L) := by
        rw [← pow_add]; congr 1; omega
      refine ⟨s - (c : Int) * (2 ^ (l1 - L) - 1), ?_⟩
      push_cast at hs ⊢
      linear_combination hs - (c : Int) * hp
  obtain ⟨s1, hs1⟩ := hud
  obtain ⟨s2, hs2⟩ := hYd
  have hpow : (2 : Int) ^ (P + w) = 2 ^ k1 * 2 ^ L := by rw [hML, pow_add]
  have hm : u % 2 ^ (P + w) = (ahi + Y' * 2 ^ k1) % 2 ^ (P + w) := by
    apply nat_mod_eq_of_int_dvd
    refine ⟨s1 - e - s2, ?_⟩
    push_cast at hs1 hs2 ⊢
    linear_combination hs1 - hX - 2 ^ k1 * hs2 + s2 * hpow
  rw [← hl1s, ← hY', hhi, ← Nat.shiftRight_eq_div_pow] at *
  rw [← hu]
  exact hm

/-- **Window step.** Adding `x < 2^Q` moves the window at `Q` by a carry `β ≤ 1`. -/
theorem win {z x y M Q : Nat} (hm : z % 2 ^ M = (x + y) % 2 ^ M) (hx : x < 2 ^ Q) (hQ : Q ≤ M) :
    ∃ β, β ≤ 1 ∧ (z % 2 ^ M) >>> Q = ((y >>> Q) + β) % 2 ^ (M - Q) := by
  have shmod : ∀ n, (n % 2 ^ M) >>> Q = (n >>> Q) % 2 ^ (M - Q) := by
    intro n; apply Nat.eq_of_testBit_eq; intro i
    rw [Nat.testBit_shiftRight, Nat.testBit_mod_two_pow, Nat.testBit_mod_two_pow, Nat.testBit_shiftRight]
    by_cases hi : i < M - Q
    · simp [hi, show Q + i < M by omega]
    · simp [hi, show ¬ Q + i < M by omega]
  refine ⟨(x + y % 2 ^ Q) / 2 ^ Q, ?_, ?_⟩
  · have : x + y % 2 ^ Q < 2 ^ Q * 2 := by have := Nat.mod_lt y (Nat.two_pow_pos Q); omega
    have := (Nat.div_lt_iff_lt_mul (Nat.two_pow_pos Q)).mpr (by rw [Nat.mul_comm]; exact this)
    omega
  · rw [hm, shmod, Nat.shiftRight_eq_div_pow, Nat.shiftRight_eq_div_pow]
    congr 1
    have e := Nat.div_add_mod y (2 ^ Q)
    have : x + y = (x + y % 2 ^ Q) + 2 ^ Q * (y / 2 ^ Q) := by omega
    rw [this, Nat.add_mul_div_left _ _ (Nat.two_pow_pos Q), Nat.add_comm]

theorem shl_shr_eq {Y k e P : Nat} (hk : k ≤ P) : (Y * 2 ^ k * 2 ^ e) >>> P = (Y <<< e) >>> (P - k) := by
  rw [Nat.shiftLeft_eq, Nat.shiftRight_eq_div_pow, Nat.shiftRight_eq_div_pow,
    show P = k + (P - k) by omega, Nat.pow_add, show k + (P - k) - k = P - k by omega]
  rw [show Y * 2 ^ k * 2 ^ e = Y * 2 ^ e * 2 ^ k by ring, ← Nat.div_div_eq_div_mul,
    Nat.mul_div_cancel _ (Nat.two_pow_pos _)]

theorem hqE_eq (w e A c0 l0 : Nat) : hqE w e A c0 l0 =
    (((2 ^ (A - 1 + w) + (c0 >>> l0) % 2 ^ (A - 1 + w) - c0 % 2 ^ (A - 1 + w)) % 2 ^ (A - 1 + w)) <<< e) >>>
      (A - 1) := rfl

theorem yfE_eq (N w e c K l1 : Nat) : yfE N w e c K l1 =
    (((c * (2 ^ l1 - 1)) % 2 ^ (N + w - 1 - K)) <<< e) >>> (N - K - 1) := rfl

/-- **Strict queries** (`ℓ₀ ≥ e + 1`): the wide query value is the wide field value plus `β ≤ 1`. -/
theorem keyStrict {N B w e W k0 l0 k1 l1 k2 a a1 a2 c0 c : Nat}
    (hc0 : 3 ^ k0 * c0 % 2 ^ W = 1) (hc : 3 ^ (k0 + k1) * c % 2 ^ W = 1)
    (h0 : 3 ^ k0 * a + 2 ^ l0 = 2 ^ (l0 + k1) * a1 + 1)
    (h1 : 3 ^ k1 * a1 + 2 ^ l1 = 2 ^ (l1 + k2) * a2 + 1)
    (ha : a < 2 ^ (N - k0)) (hl0 : e + 1 ≤ l0) (hk1 : 1 ≤ k1) (hk1A : k0 + k1 + 1 ≤ N) (hl1 : 1 ≤ l1)
    (hjW : l0 + (N - k0 - 1 + w) ≤ W) (hw : w + N ≤ B + 3) (hbad : B < k0 + k1 + k2) :
    ∃ β, β ≤ 1 ∧ hqE w e (N - k0) c0 l0 =
      (yfE N w e c (k0 + k1) (min l1 (N + w - 1 - (k0 + k1))) + β) % 2 ^ (w + e) := by
  obtain ⟨ahi, hlt, hm⟩ := keyCore (B := B) (k2 := k2) (a2 := a2) hc0 hc h0 h1 ha (by omega) hk1 hk1A hl1
    hjW hw hbad
  obtain ⟨P, hP⟩ : ∃ P, P = N - k0 - 1 := ⟨_, rfl⟩
  rw [← hP] at hm
  set U := (2 ^ (P + w) + (c0 >>> l0) % 2 ^ (P + w) - c0 % 2 ^ (P + w)) % 2 ^ (P + w) with hU
  set Y := (c * (2 ^ min l1 (N + w - 1 - (k0 + k1)) - 1)) % 2 ^ (N + w - 1 - (k0 + k1)) with hY
  have hUlt : U < 2 ^ (P + w) := Nat.mod_lt _ (Nat.two_pow_pos _)
  have hA : N - k0 = P + 1 := by omega
  have hx : ahi * 2 ^ e < 2 ^ P := by
    have h2 : 2 ^ (e + 1) ≤ 2 ^ l0 := Nat.pow_le_pow_right (by norm_num) hl0
    rw [hA, Nat.pow_succ] at hlt
    have : ahi * 2 ^ (e + 1) ≤ ahi * 2 ^ l0 := Nat.mul_le_mul_left _ h2
    rw [Nat.pow_succ] at this
    nlinarith
  have hm' : (U * 2 ^ e) % 2 ^ (P + w + e) = (ahi * 2 ^ e + Y * 2 ^ k1 * 2 ^ e) % 2 ^ (P + w + e) := by
    rw [Nat.pow_add 2 (P + w) e, Nat.mul_mod_mul_right, ← Nat.add_mul, Nat.mul_mod_mul_right, hm]
  obtain ⟨β, hβ, hwin⟩ := win hm' hx (by omega)
  refine ⟨β, hβ, ?_⟩
  have h1 : (U * 2 ^ e) % 2 ^ (P + w + e) = U * 2 ^ e := Nat.mod_eq_of_lt (by
    rw [Nat.pow_add 2 (P + w) e]; exact Nat.mul_lt_mul_of_pos_right hUlt (Nat.two_pow_pos _))
  rw [h1, show P + w + e - P = w + e by omega, shl_shr_eq (by omega)] at hwin
  rw [hqE_eq, yfE_eq, show N - k0 - 1 = P by omega, show N - (k0 + k1) - 1 = P - k1 by omega,
    Nat.shiftLeft_eq, ← hwin]

/-- **Loose queries** (any `ℓ₀ ≥ 1`): the narrow values (top `w` bits). -/
theorem keyLoose {N B w e W k0 l0 k1 l1 k2 a a1 a2 c0 c : Nat}
    (hc0 : 3 ^ k0 * c0 % 2 ^ W = 1) (hc : 3 ^ (k0 + k1) * c % 2 ^ W = 1)
    (h0 : 3 ^ k0 * a + 2 ^ l0 = 2 ^ (l0 + k1) * a1 + 1)
    (h1 : 3 ^ k1 * a1 + 2 ^ l1 = 2 ^ (l1 + k2) * a2 + 1)
    (ha : a < 2 ^ (N - k0)) (hl0 : 1 ≤ l0) (hk1 : 1 ≤ k1) (hk1A : k0 + k1 + 1 ≤ N) (hl1 : 1 ≤ l1)
    (hjW : l0 + (N - k0 - 1 + w) ≤ W) (hw : w + N ≤ B + 3) (hbad : B < k0 + k1 + k2) :
    ∃ β, β ≤ 1 ∧ hqE w e (N - k0) c0 l0 >>> e =
      ((yfE N w e c (k0 + k1) (min l1 (N + w - 1 - (k0 + k1))) >>> e) + β) % 2 ^ w := by
  obtain ⟨ahi, hlt, hm⟩ := keyCore (B := B) (k2 := k2) (a2 := a2) hc0 hc h0 h1 ha hl0 hk1 hk1A hl1
    hjW hw hbad
  obtain ⟨P, hP⟩ : ∃ P, P = N - k0 - 1 := ⟨_, rfl⟩
  rw [← hP] at hm
  set U := (2 ^ (P + w) + (c0 >>> l0) % 2 ^ (P + w) - c0 % 2 ^ (P + w)) % 2 ^ (P + w) with hU
  set Y := (c * (2 ^ min l1 (N + w - 1 - (k0 + k1)) - 1)) % 2 ^ (N + w - 1 - (k0 + k1)) with hY
  have hUlt : U < 2 ^ (P + w) := Nat.mod_lt _ (Nat.two_pow_pos _)
  have hA : N - k0 = P + 1 := by omega
  have hx : ahi < 2 ^ P := by
    have h2 : 2 ≤ 2 ^ l0 := by
      calc 2 = 2 ^ 1 := by norm_num
        _ ≤ 2 ^ l0 := Nat.pow_le_pow_right (by norm_num) hl0
    rw [hA, Nat.pow_succ] at hlt
    nlinarith
  obtain ⟨β, hβ, hwin⟩ := win hm hx (by omega)
  refine ⟨β, hβ, ?_⟩
  rw [Nat.mod_eq_of_lt hUlt, show P + w - P = w by omega] at hwin
  have e1 : hqE w e (N - k0) c0 l0 >>> e = U >>> P := by
    rw [hqE_eq, show N - k0 - 1 = P by omega, ← hU, Nat.shiftLeft_eq, Nat.shiftRight_eq_div_pow,
      Nat.shiftRight_eq_div_pow, Nat.shiftRight_eq_div_pow, Nat.div_div_eq_div_mul, ← Nat.pow_add,
      Nat.add_comm P e, Nat.pow_add, ← Nat.div_div_eq_div_mul, Nat.mul_div_cancel _ (Nat.two_pow_pos _)]
  have e2 : yfE N w e c (k0 + k1) (min l1 (N + w - 1 - (k0 + k1))) >>> e = (Y * 2 ^ k1) >>> P := by
    have := shl_shr_eq (Y := Y) (e := 0) (hk := show k1 ≤ P by omega)
    rw [Nat.pow_zero, Nat.mul_one, Nat.shiftLeft_zero] at this
    rw [this, yfE_eq, ← hY, show N - (k0 + k1) - 1 = P - k1 by omega, Nat.shiftLeft_eq,
      Nat.shiftRight_eq_div_pow, Nat.shiftRight_eq_div_pow, Nat.shiftRight_eq_div_pow,
      Nat.div_div_eq_div_mul, Nat.mul_div_mul_right _ _ (Nat.two_pow_pos _)]
  rw [e1, e2, hwin]

theorem mod_scale {a r E2 W2 : Nat} (hr : r < E2) : (a * E2 + r) % (W2 * E2) = (a % W2) * E2 + r := by
  have hE : 0 < E2 := by omega
  rcases Nat.eq_zero_or_pos W2 with h | hW
  · subst h; simp
  have e := Nat.div_add_mod a W2
  have h1 : a * E2 + r = (a % W2 * E2 + r) + W2 * E2 * (a / W2) := by
    conv_lhs => rw [← e]
    ring
  have h2 : a % W2 * E2 + r < W2 * E2 := by
    have := Nat.mod_lt a hW
    have : (a % W2 + 1) * E2 ≤ W2 * E2 := Nat.mul_le_mul_right _ this
    rw [Nat.add_mul, Nat.one_mul] at this; omega
  rw [h1, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt h2]

theorem pred_back {F β W2 : Nat} (hF : F < W2) (hβ : β ≤ 1) :
    ((((F + β) % W2 + W2 - 1) % W2) + 1 - β) % W2 = F := by
  have hW : 0 < W2 := by omega
  rcases (show β = 0 ∨ β = 1 by omega) with h | h <;> subst h
  · simp only [Nat.add_zero, Nat.sub_zero]
    rw [Nat.mod_eq_of_lt hF]
    rcases Nat.eq_zero_or_pos F with h0 | h0
    · subst h0
      rw [Nat.zero_add, Nat.mod_eq_of_lt (show W2 - 1 < W2 by omega), show W2 - 1 + 1 = W2 by omega,
        Nat.mod_self]
    · rw [show F + W2 - 1 = (F - 1) + W2 by omega, Nat.add_mod_right, Nat.mod_eq_of_lt (show F - 1 < W2 by omega),
        show F - 1 + 1 = F by omega, Nat.mod_eq_of_lt hF]
  · rcases Nat.lt_or_ge (F + 1) W2 with h1 | h1
    · rw [Nat.mod_eq_of_lt h1, show F + 1 + W2 - 1 = F + W2 by omega, Nat.add_mod_right, Nat.mod_eq_of_lt hF,
        Nat.add_sub_cancel, Nat.mod_eq_of_lt hF]
    · have e : F + 1 = W2 := by omega
      rw [e, Nat.mod_self, Nat.zero_add, Nat.mod_eq_of_lt (show W2 - 1 < W2 by omega), Nat.add_sub_cancel,
        Nat.mod_eq_of_lt (show W2 - 1 < W2 by omega)]
      omega

/-- the loose query value `V'` (lower end of the field interval) and a field value `f` with top bits
`q = (f ≫ e) + β`: `f = (V' + d) mod 2^{w+e}` with `d < 2^{e+1}` -/
theorem loose_rel {w e f q β : Nat} (hf : f < 2 ^ (w + e)) (hβ : β ≤ 1) (hq : q = ((f >>> e) + β) % 2 ^ w) :
    ∃ d, d < 2 ^ (e + 1) ∧ f = ((((q + 2 ^ w - 1) % 2 ^ w) <<< e) + d) % 2 ^ (w + e) := by
  have hE := Nat.two_pow_pos e
  have hFlt : f >>> e < 2 ^ w := by
    rw [Nat.shiftRight_eq_div_pow, Nat.div_lt_iff_lt_mul hE, ← Nat.pow_add]; exact hf
  refine ⟨(1 - β) * 2 ^ e + f % 2 ^ e, ?_, ?_⟩
  · have := Nat.mod_lt f hE
    rw [Nat.pow_succ]
    rcases (show β = 0 ∨ β = 1 by omega) with h | h <;> subst h <;> simp <;> omega
  · rw [Nat.shiftLeft_eq, Nat.pow_add, ← Nat.add_assoc, ← Nat.add_mul, mod_scale (Nat.mod_lt _ hE), hq,
      show ((f >>> e + β) % 2 ^ w + 2 ^ w - 1) % 2 ^ w + (1 - β) =
        ((f >>> e + β) % 2 ^ w + 2 ^ w - 1) % 2 ^ w + 1 - β by omega,
      pred_back hFlt hβ, Nat.shiftRight_eq_div_pow, Nat.div_add_mod']

/-! ## Lemma S -/

theorem keepS_viol {N B k0 k1 l0 l1 k2 a a1 a2 : Nat}
    (h0 : 3 ^ k0 * a + 2 ^ l0 = 2 ^ (l0 + k1) * a1 + 1)
    (h1 : 3 ^ k1 * a1 + 2 ^ l1 = 2 ^ (l1 + k2) * a2 + 1)
    (ha : a < 2 ^ (N - k0)) (hk0 : 1 ≤ k0) (hkN : k0 < N) (hl0 : 1 ≤ l0) (hl1 : 1 ≤ l1)
    (hbad : B < k0 + k1 + k2) : keepS N B (k0 + k1) l1 = true := by
  simp only [keepS, Nat.ble_eq]
  simp only [Nat.add_eq, Nat.mul_eq, pow_eq', Nat.sub_eq]
  -- atoms
  obtain ⟨p0, hp0⟩ : ∃ x, x = 2 ^ l0 := ⟨_, rfl⟩
  obtain ⟨q1, hq1⟩ : ∃ x, x = 2 ^ k1 := ⟨_, rfl⟩
  obtain ⟨v0, hv0⟩ : ∃ x, x = 2 ^ (k0 - 1) := ⟨_, rfl⟩
  obtain ⟨u0, hu0⟩ : ∃ x, x = 3 ^ (k0 - 1) := ⟨_, rfl⟩
  obtain ⟨t1, ht1⟩ : ∃ x, x = 3 ^ k1 := ⟨_, rfl⟩
  obtain ⟨s1, hs1⟩ : ∃ x, x = 2 ^ l1 := ⟨_, rfl⟩
  obtain ⟨s2, hs2⟩ : ∃ x, x = 2 ^ k2 := ⟨_, rfl⟩
  obtain ⟨Q, hQ⟩ : ∃ x, x = 2 ^ (N - k0) := ⟨_, rfl⟩
  have e30 : 3 ^ k0 = 3 * u0 := by rw [hu0, ← Nat.pow_succ']; congr 1; omega
  have e20 : 2 ^ k0 = 2 * v0 := by rw [hv0, ← Nat.pow_succ']; congr 1; omega
  have hvu : v0 ≤ u0 := by rw [hv0, hu0]; exact Nat.pow_le_pow_left (by norm_num) _
  have hp2 : 2 ≤ p0 := by
    rw [hp0]; calc 2 = 2 ^ 1 := by norm_num
      _ ≤ 2 ^ l0 := Nat.pow_le_pow_right (by norm_num) hl0
  have ha2 : 1 ≤ a2 := by
    rcases Nat.eq_zero_or_pos a2 with h | h
    · rw [h, Nat.mul_zero, Nat.zero_add] at h1
      have : 2 ≤ 2 ^ l1 := by
        calc 2 = 2 ^ 1 := by norm_num
          _ ≤ 2 ^ l1 := Nat.pow_le_pow_right (by norm_num) hl1
      omega
    · exact h
  rw [Nat.pow_add, ← hp0, ← hq1, e30] at h0
  rw [Nat.pow_add, ← hs1, ← hs2, ← ht1] at h1
  rw [← hQ] at ha
  -- the target with atoms
  have eK : 3 ^ (k0 + k1) = 3 * u0 * t1 := by rw [Nat.pow_add, e30, ht1]
  have eK1 : 3 ^ (k0 + k1 - 1) = u0 * t1 := by
    rw [show k0 + k1 - 1 = (k0 - 1) + k1 by omega, Nat.pow_add, hu0, ht1]
  have eN : 2 ^ (N - 1) = v0 * Q := by
    rw [hv0, hQ, ← Nat.pow_add]; congr 1; omega
  have eKl : 2 ^ (k0 + k1 + l1) = 2 * v0 * q1 * s1 := by rw [Nat.pow_add, Nat.pow_add, e20, hq1, hs1]
  have eB : 2 ^ (B + 1 + l1) ≤ 2 * v0 * q1 * s2 * s1 := by
    calc 2 ^ (B + 1 + l1) ≤ 2 ^ (k0 + k1 + k2 + l1) := Nat.pow_le_pow_right (by norm_num) (by omega)
      _ = 2 * v0 * q1 * s2 * s1 := by rw [Nat.pow_add, Nat.pow_add, Nat.pow_add, e20, hq1, hs1, hs2]
  rw [eK, eK1, eN, eKl]
  apply Nat.le_trans eB
  -- multiply by p0
  refine Nat.le_of_mul_le_mul_left (c := p0) ?_ (by omega)
  have F1 : p0 * (2 * v0 * q1 * s2 * s1) ≤ p0 * (2 * v0 * q1 * s2 * s1) * a2 := Nat.le_mul_of_pos_right _ ha2
  have F2 : (2 * v0) * t1 * (3 * u0) * a ≤ (2 * v0) * t1 * (3 * u0) * Q := Nat.mul_le_mul_left _ ha.le
  have F3 : 2 * (v0 * t1 * (3 * u0) * Q) ≤ p0 * (v0 * t1 * (3 * u0) * Q) := Nat.mul_le_mul_right _ hp2
  have F4 : 2 * v0 * t1 * p0 ≤ 2 * u0 * t1 * p0 :=
    Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ hvu))
  have E1 : ((p0 * (2 * v0 * q1 * s2 * s1) * a2 : Nat) : Int) =
      (2 * v0 * t1 : Int) * (3 * u0 * a + p0 - 1) + 2 * v0 * p0 * q1 * (s1 - 1) := by
    have h0' : ((3 * u0 * a + p0 : Nat) : Int) = ((p0 * q1 * a1 + 1 : Nat) : Int) := by rw [h0]
    have h1' : ((t1 * a1 + s1 : Nat) : Int) = ((s1 * s2 * a2 + 1 : Nat) : Int) := by rw [h1]
    push_cast at h0' h1' ⊢
    linear_combination (-2 * (v0 : Int) * t1) * h0' - (2 * (v0 : Int) * p0 * q1) * h1'
  zify at F1 F2 F3 F4 ⊢
  have P1 : (0 : Int) ≤ (v0 : Int) * t1 := by positivity
  have P2 : (0 : Int) ≤ (v0 : Int) * p0 * q1 := by positivity
  push_cast at E1
  linarith

theorem keepS_mono {N B K l l1 : Nat} (h : keepS N B K l1 = true) (hl : l ≤ l1) : keepS N B K l = true := by
  simp only [keepS, Nat.ble_eq, Nat.add_eq, Nat.mul_eq, pow_eq', Nat.sub_eq] at h ⊢
  obtain ⟨d, rfl⟩ : ∃ d, l1 = l + d := ⟨l1 - l, by omega⟩
  obtain ⟨X, hX⟩ : ∃ x, x = 3 ^ K * 2 ^ (N - 1) + 2 * 3 ^ (K - 1) := ⟨_, rfl⟩
  rw [← hX] at h ⊢
  have e1 : 2 ^ (B + 1 + (l + d)) = 2 ^ (B + 1 + l) * 2 ^ d := by rw [← Nat.pow_add]; congr 1; omega
  have e2 : 2 ^ (K + (l + d)) = 2 ^ (K + l) * 2 ^ d := by rw [← Nat.pow_add]; congr 1; omega
  rw [e1, e2] at h
  have hd : 1 ≤ 2 ^ d := Nat.one_le_two_pow
  by_cases hc : 2 ^ (B + 1 + l) ≤ 2 ^ (K + l)
  · omega
  · have : (2 ^ (B + 1 + l) - 2 ^ (K + l)) * 1 ≤ (2 ^ (B + 1 + l) - 2 ^ (K + l)) * 2 ^ d :=
      Nat.mul_le_mul_left _ hd
    rw [Nat.sub_mul, Nat.sub_mul] at this
    omega

theorem le_fm {N B w K nf l1 : Nat} (hf : fmOK N B w K nf = true) (hk : keepS N B K l1 = true)
    (hl : l1 ≤ bL N w K) : l1 ≤ nf := by
  simp only [fmOK, Bool.and_eq_true, Bool.or_eq_true, Nat.ble_eq, Nat.beq_eq, Bool.not_eq_true'] at hf
  obtain ⟨⟨_, _⟩, h3⟩ := hf
  by_contra hc
  rcases h3 with h3 | h3
  · omega
  · have := keepS_mono hk (show nf + 1 ≤ l1 by omega)
    rw [Nat.add_eq] at h3
    rw [h3] at this
    exact absurd this (by decide)

/-! ## The cap and the side branch -/

/-- beyond the cap `A + t − ℓ₀` (bit `A + t` of `x` set) there is no violation -/
theorem cap_kcond {B A k0 l0 k1 W c0 x t : Nat} (hc0 : 3 ^ k0 * c0 % 2 ^ W = 1)
    (hx : x = c0 * (2 ^ W + 1 - 2 ^ l0) % 2 ^ W) (hz : x.testBit (A + t) = true)
    (hk : A + t - l0 < k1) (hl0 : l0 ≤ A + t) : KCond B A k0 l0 k1 := by
  intro a a1 l1 k2 a2 ha _ _ h0 _
  exfalso
  have hxW : x < 2 ^ W := by rw [hx]; exact Nat.mod_lt _ (Nat.two_pow_pos _)
  have hzW : A + t < W := testBit_lt_of_lt hxW hz
  have hm := mod_eq_of_rel hc0 h0 (j := A + t + 1) (by omega) (by omega) (by omega)
  have hxm := x_mod (c0 := c0) (W := W) (j := A + t + 1) (l0 := l0) (by omega) (by omega)
  rw [← hxm, ← hx] at hm
  have e := congrArg (fun z => Nat.testBit z (A + t)) hm
  simp [Nat.testBit_mod_two_pow, testBit_small ha (Nat.le_add_right A t), hz] at e

theorem testBit_of_and1 {y t : Nat} (h : Nat.beq (Nat.land (Nat.shiftRight y t) 1) 1 = true) :
    y.testBit t = true := testBit_of_land (Nat.eq_of_beq_eq_true h)

/-- **The side test** (`k₁ ≥ A`), as in Join3's `qCore`. -/
theorem side_sound {N B E1 W i3 A k0 c0 l0 cN : Nat} (h : sideBody B E1 W i3 A k0 c0 l0 cN = true)
    (hi : 3 * i3 % 2 ^ W = 1) (hc0 : 3 ^ k0 * c0 % 2 ^ W = 1) (hcN : 3 ^ (N - 1) * cN % 2 ^ W = 1)
    (hA : A = N - k0) (hkN : k0 < N) (hl0W : l0 ≤ W) : ∀ k1, A ≤ k1 → KCond B A k0 l0 k1 := by
  obtain ⟨x, hx⟩ : ∃ x, x = c0 * (2 ^ W + 1 - 2 ^ l0) % 2 ^ W := ⟨_, rfl⟩
  obtain ⟨t, ht⟩ : ∃ t, t = lowScan (x >>> A) W 0 := ⟨_, rfl⟩
  have e : sideBody B E1 W i3 A k0 c0 l0 cN = sideOK B E1 W i3 A k0 x l0 t cN := by subst ht; subst hx; rfl
  rw [e] at h
  simp only [sideOK, Bool.and_eq_true, Nat.ble_eq] at h
  obtain ⟨⟨hbit, hlt⟩, hloop⟩ := h
  have hz : x.testBit (A + t) := by
    have := testBit_of_and1 hbit
    rwa [shiftRight_eq', Nat.testBit_shiftRight] at this
  simp only [Nat.add_eq, Nat.sub_eq] at hlt hloop
  intro k1 hk1
  rcases Nat.lt_or_ge (A + t - l0) k1 with hk | hk
  · exact cap_kcond hc0 hx hz hk hlt
  · have hcap : A ≤ A + t - l0 := by omega
    have hb : Nat.ble A (A + t - l0) = true := by rw [Nat.ble_eq]; exact hcap
    rw [hb, Bool.cond_true] at hloop
    have hcN' : 3 ^ (k0 + A - 1) * cN % 2 ^ W = 1 := by
      rw [show k0 + A - 1 = N - 1 by omega]; exact hcN
    exact k1Loop_sound (B := B) (E1 := E1) (A := A) hi hc0 hx hl0W _ A _ hloop hcN' (by omega) k1 hk1
      (by omega)

theorem shr_mod {n M Q : Nat} (hQ : Q ≤ M) : (n % 2 ^ M) >>> Q = (n >>> Q) % 2 ^ (M - Q) := by
  apply Nat.eq_of_testBit_eq; intro i
  rw [Nat.testBit_shiftRight, Nat.testBit_mod_two_pow, Nat.testBit_mod_two_pow, Nat.testBit_shiftRight]
  by_cases hi : i < M - Q
  · simp [hi, show Q + i < M by omega]
  · simp [hi, show ¬ Q + i < M by omega]

/-- **Side candidates.** A strict query whose low `e + 1` value bits are not all zero has no violation
with `k₁ ≥ A`. -/
theorem strict_noside {N B W w e k0 l0 c0 : Nat} (hc0 : 3 ^ k0 * c0 % 2 ^ W = 1) (hkN : k0 < N)
    (hw : 1 ≤ w) (hl0 : e + 1 ≤ l0) (hW : l0 + (N - k0) ≤ W)
    (hq : hqE w e (N - k0) c0 l0 % 2 ^ (e + 1) ≠ 0) :
    ∀ k1, N - k0 ≤ k1 → KCond B (N - k0) k0 l0 k1 := by
  intro k1 hk1 a a1 l1 k2 a2 ha _ _ h0 _
  exfalso
  apply hq
  obtain ⟨A, hA⟩ : ∃ A, A = N - k0 := ⟨_, rfl⟩
  obtain ⟨P, hP⟩ : ∃ P, P = A - 1 := ⟨_, rfl⟩
  rw [← hA] at ha hk1 hW ⊢
  have hd := dvd_of_rel hc0 h0 (j := l0 + A) hW (by omega)
  obtain ⟨e', he⟩ := hd
  have ea := Nat.div_add_mod a (2 ^ l0)
  have ec := Nat.div_add_mod c0 (2 ^ l0)
  have hlo : a % 2 ^ l0 = c0 % 2 ^ l0 := by
    apply nat_mod_eq_of_int_dvd
    refine ⟨2 ^ A * e' - c0, ?_⟩
    push_cast [pow_add] at he ⊢
    linear_combination he
  obtain ⟨ahi, hahi⟩ : ∃ x, x = a / 2 ^ l0 := ⟨_, rfl⟩
  obtain ⟨hi, hhi⟩ : ∃ x, x = c0 / 2 ^ l0 := ⟨_, rfl⟩
  obtain ⟨lo, hlo'⟩ : ∃ x, x = c0 % 2 ^ l0 := ⟨_, rfl⟩
  rw [← hahi, hlo, ← hlo'] at ea
  rw [← hhi, ← hlo'] at ec
  have ea' : ((2 ^ l0 * ahi + lo : Nat) : Int) = (a : Int) := by rw [ea]
  have ec' : ((2 ^ l0 * hi + lo : Nat) : Int) = (c0 : Int) := by rw [ec]
  push_cast at ea' ec'
  have hX : (ahi : Int) - hi + c0 = 2 ^ A * e' := by
    have h2 : (2 : Int) ^ l0 ≠ 0 := pow_ne_zero _ (by norm_num)
    apply mul_left_cancel₀ h2
    push_cast [pow_add] at he ⊢
    linear_combination he + ea' - ec'
  have hahi2 : ahi * 2 ^ (e + 1) < 2 ^ A := by
    have h1 : ahi * 2 ^ l0 ≤ a := by rw [hahi]; exact Nat.div_mul_le_self a _
    have h2 : ahi * 2 ^ (e + 1) ≤ ahi * 2 ^ l0 := Nat.mul_le_mul_left _ (Nat.pow_le_pow_right (by norm_num) hl0)
    omega
  have hahiA : ahi < 2 ^ A := by
    have : ahi ≤ ahi * 2 ^ (e + 1) := Nat.le_mul_of_pos_right _ (Nat.two_pow_pos _)
    omega
  -- `U ≡ ahi (mod 2^A)`
  set U := (2 ^ (A - 1 + w) + (c0 >>> l0) % 2 ^ (A - 1 + w) - c0 % 2 ^ (A - 1 + w)) % 2 ^ (A - 1 + w) with hU
  have hud : ((2 ^ (A - 1 + w) : Nat) : Int) ∣ (U : Int) - ((hi : Int) - (c0 : Int)) := by
    rw [hU, Nat.shiftRight_eq_div_pow, ← hhi]; exact mod_sub_dvd _ hi c0 (Nat.two_pow_pos _)
  have hUA : U % 2 ^ A = ahi := by
    rw [← Nat.mod_eq_of_lt hahiA]
    apply nat_mod_eq_of_int_dvd
    obtain ⟨s1, hs1⟩ := hud
    have hp : (2 : Int) ^ (A - 1 + w) = 2 ^ A * 2 ^ (A - 1 + w - A) := by rw [← pow_add]; congr 1; omega
    refine ⟨s1 * 2 ^ (A - 1 + w - A) - e', ?_⟩
    push_cast at hs1 ⊢
    rw [hp] at hs1
    linear_combination hs1 - hX
  -- the low bits of the query value
  have hA1 : A = P + 1 := by omega
  rw [hqE_eq, ← hU, Nat.shiftLeft_eq, ← hP]
  rw [show e + 1 = (P + e + 1) - P by omega, ← shr_mod (by omega), show P + e + 1 = (P + 1) + e by omega,
    Nat.pow_add 2 (P + 1) e, Nat.mul_mod_mul_right, ← hA1, hUA, Nat.shiftRight_eq_div_pow]
  apply Nat.div_eq_of_lt
  rw [hA1, Nat.pow_succ, Nat.pow_succ, ← Nat.mul_assoc] at hahi2
  exact Nat.lt_of_mul_lt_mul_right hahi2

/-- **A listed pair**: `tripTest` gives the condition of the triple `(k₀, ℓ₀, K − k₀)`. -/
theorem trip_sound {N B E1 W i3 k0 l0 K : Nat} (h : tripTest N B E1 W i3 k0 l0 K = true) (hk : k0 < K) :
    KCond B (N - k0) k0 l0 (K - k0) := by
  obtain ⟨c0, hc0d⟩ : ∃ c, c = invK W i3 k0 := ⟨_, rfl⟩
  obtain ⟨cK, hcKd⟩ : ∃ c, c = invK W i3 K := ⟨_, rfl⟩
  obtain ⟨A, hA⟩ : ∃ A, A = N - k0 := ⟨_, rfl⟩
  obtain ⟨x, hx⟩ : ∃ x, x = c0 * (2 ^ W + 1 - 2 ^ l0) % 2 ^ W := ⟨_, rfl⟩
  obtain ⟨t, ht⟩ : ∃ t, t = lowScan (x >>> A) W 0 := ⟨_, rfl⟩
  have e : tripTest N B E1 W i3 k0 l0 K =
      (Nat.beq (Nat.mod (Nat.mul (Nat.pow 3 k0) c0) (Nat.pow 2 W)) 1 &&
        Nat.beq (Nat.mod (Nat.mul (Nat.pow 3 K) cK) (Nat.pow 2 W)) 1 &&
        Nat.beq (Nat.land (Nat.shiftRight (Nat.shiftRight x A) t) 1) 1 && Nat.ble l0 (Nat.add A t) &&
        Nat.ble l0 W &&
        cond (Nat.ble (Nat.sub K k0) (Nat.sub (Nat.add A t) l0))
          (tOK B E1 W A (Nat.pow 2 A) (Nat.pow 2 W) k0 x l0 (Nat.sub K k0) cK) true) := by
    subst ht; subst hx; subst hA; subst hc0d; subst hcKd; rfl
  rw [e] at h
  simp only [Bool.and_eq_true, Nat.beq_eq, Nat.ble_eq] at h
  obtain ⟨⟨⟨⟨⟨hc0, hcK⟩, hbit⟩, hlt⟩, hlW⟩, hrest⟩ := h
  simp only [mod_eq', Nat.mul_eq, pow_eq', Nat.add_eq, Nat.sub_eq] at hc0 hcK hlt hrest
  have hz : x.testBit (A + t) := by
    have := testBit_of_and1 (by rw [Nat.beq_eq]; exact hbit)
    rwa [shiftRight_eq', Nat.testBit_shiftRight] at this
  rw [← hA]
  rcases Nat.lt_or_ge (A + t - l0) (K - k0) with hc | hc
  · exact cap_kcond hc0 hx hz hc hlt
  · have hb : Nat.ble (K - k0) (A + t - l0) = true := by rw [Nat.ble_eq]; exact hc
    rw [hb, Bool.cond_true] at hrest
    have hK : 3 ^ (k0 + (K - k0)) * cK % 2 ^ W = 1 := by rw [show k0 + (K - k0) = K by omega]; exact hcK
    exact tOK_sound hrest hc0 hK hx hlW

end MCycles.PESF
