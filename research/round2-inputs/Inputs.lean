import ActualUnconditionalCanonicalTrace
import CanonicalEnvelopeTraceConsequences
import CanonicalEnvelopeUniformCylinderFloor
import MaskedCylinderNoSmallAncestorEnergy
import PeriodicMarkedFirstHitMeanFromSources
import UniformBasinBoundaryFunction

/- Kontrola typů a normalizací vůči konkrétním definicím zdroje.
   Důkazy limit zde používají *původní* cestu přes zdrojové hodiny.
   Nový přenos z PRENOS.md a HLADINY.md je samostatný papírový důkaz. -/

set_option autoImplicit false
open Filter Topology
open CollatzCylinderPacking CollatzCylinderPacking.Arithmetic
open CollatzCanonical.DirichletAbelian CollatzCanonical.GreenKernelScalars
open CollatzCanonical.PeriodicCensusFloor CollatzCanonical.NativeTao
open CollatzCanonical.IntegerStationaryEnvelope
open Erdos1135.Tao

namespace Round2Inputs
noncomputable section

def h (k z : ℕ) : ℝ := canonicalRho k z / (z : ℝ)
def H (K z : ℕ) : ℝ := ∑ k ∈ Finset.range (K + 1), h k z
def firstH (K z : ℕ) : ℝ := firstHitPartialSum K z / (z : ℝ)
def B (K z : ℕ) : ℝ :=
  logarithmicCumulative (oddFirstHitWeight z) ((K : ℝ) * (2 * delta))

def noReturn (z : ℕ) : Prop := ∀ j : ℕ, 0 < j → (syracuse^[j]) z ≠ z

theorem exact_step (x a : ℕ) (hd : 2 ^ a ∣ 3*x+1) (hn : ¬ 2 ^ (a+1) ∣ 3*x+1) :
    syracuse x = (3*x+1) / 2 ^ a := by
  have pos : 3*x+1 ≠ 0 := by omega
  rw [Nat.prime_two.pow_dvd_iff_le_factorization pos] at hd hn
  have val : (3*x+1).factorization 2 = a := by omega
  unfold syracuse Erdos1135.Terras.oddOnly Erdos1135.Terras.twoAdicExponent
  rw [val]

/-- Konkrétní cíle úlohy v původních definicích. -/
theorem five_no_return : noReturn 5 := by
  have one : syracuse 1 = 1 := exact_step 1 2 (by decide) (by decide)
  have five : syracuse 5 = 1 := exact_step 5 4 (by decide) (by decide)
  intro j hj
  obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hj)
  rw [Function.iterate_succ_apply, five, Function.iterate_fixed one]
  decide

theorem parents_no_return : noReturn 13 ∧ noReturn 53 := by
  have aux (x : ℕ) (hx : syracuse x = 5) : noReturn x := by
    intro j hj h
    apply five_no_return j hj
    rw [← hx, ← Function.iterate_succ_apply, Function.iterate_succ_apply', h]
  exact ⟨aux 13 (exact_step 13 3 (by decide) (by decide)),
    aux 53 (exact_step 53 5 (by decide) (by decide))⟩

theorem return_one : greenCycleFactor 1 1 = 4 := by
  classical
  have ret : ∃ r : ℕ, 0 < r ∧ iterate r 1 = 1 := ⟨2, by decide, by decide⟩
  have per : Nat.find ret = 2 := by
    have h := Nat.find_spec ret
    have hu : Nat.find ret ≤ 2 := Nat.find_min' ret ⟨by decide, by decide⟩
    have hn : Nat.find ret ≠ 1 := by
      intro he
      rw [he] at h
      exact (by decide : iterate 1 1 ≠ 1) h.2
    omega
  simp only [greenCycleFactor, dif_pos ret, per, Real.rpow_one, orbitRatio,
    show oddCount 2 1 = 1 by decide]
  norm_num

/-- T14, v plném průměru přes všech 3^n zbytků, bez podmínění na součet. -/
theorem full_mean_mixing :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ n m : ℕ, 1 ≤ m → m ≤ n →
      (∑ y : ZMod (3 ^ n), |canonicalRho n y.val - canonicalRho m y.val|) /
        (3 : ℝ) ^ n ≤ C / (m : ℝ) ^ 3 := by
  obtain ⟨C, hC, hmix⟩ := taoProp114FineScaleMixing 3 (by decide)
  refine ⟨C, hC, ?_⟩
  intro n m hm hmn
  refine le_trans (le_of_eq ?_) (hmix n m hm hmn)
  unfold syracFineScaleOscillation taoZModPowOscillation
  rw [Finset.sum_div]
  apply Finset.sum_congr rfl
  intro y _
  have proj : (y.val : ZMod (3 ^ m)) = taoZModThreeProjection hmn y := by
    simpa only [map_natCast] using
      congrArg (taoZModThreeProjection hmn) (ZMod.natCast_zmod_val y)
  rw [zmodPowFiberSum_syracPMFMassVector_eq_projection hmn y]
  unfold canonicalRho zmodPowFiberAverageScale syracPMFMassVector
  rw [canonical_cylinder_real_eq_syracPMF, canonical_cylinder_real_eq_syracPMF,
    ZMod.natCast_zmod_val, proj]
  push_cast
  have hp : (0 : ℝ) < 3 ^ n := by positivity
  have aux (a b : ℝ) : |(3 : ℝ) ^ n * a - 3 ^ m * b| / 3 ^ n =
      |a - (3 ^ m / 3 ^ n) * b| := by
    have e : ((3 : ℝ) ^ n * a - 3 ^ m * b) / 3 ^ n = a - (3 ^ m / 3 ^ n) * b := by
      field_simp
    rw [← e, abs_div, abs_of_pos hp]
  exact aux _ _

/-- Zvláštní vstup pro JF. Žádné dělení pravděpodobností součtu L. -/
theorem joint_fine :
    ∃ C : ℝ, 0 ≤ C ∧ ∃ N : ℕ, 2 ≤ N ∧
      ∀ n L m : ℕ, N ≤ n → m ≤ n → 9 * n ≤ 10 * m →
        taoZModPowOscillation m n
          (taoGatedSubmass (geom2PNatListPMF n) (fun w => taoTupleWeight w = L)
            (taoSection7OffsetZMod n)) ≤ C / (n : ℝ) ^ 3 := by
  obtain ⟨C, hC, N, hN, hr⟩ := Erdos1135.ND.exists_ndSection6FixedTotalRawOscillation_le 2
  refine ⟨C, hC, N, hN, ?_⟩
  intro n L m hn hmn high
  have he : Erdos1135.ND.ndSection6FixedSplitTailSubmass 0 n 0 L =
      taoGatedSubmass (geom2PNatListPMF n) (fun w => taoTupleWeight w = L)
        (taoSection7OffsetZMod n) :=
    funext (Erdos1135.ND.ndSection6FixedSplitTailSubmass_zero_head_zero_weight_eq_gatedSubmass n L)
  have bound := hr n L m hn hmn high
  rw [he] at bound
  exact bound

/-- Skutečná hmotnost atomu (X_n = y, S_n = L) bez podmínění. -/
def jointMass (n L : ℕ) : ZMod (3 ^ n) → ℝ :=
  taoGatedSubmass (geom2PNatListPMF n) (fun w => taoTupleWeight w = L)
    (taoSection7OffsetZMod n)

/-- (J0) v plném průměru přes 3^n tříd. Součet ve vlákně zachovává
    tentýž celkový exponent L všech n písmen i při hrubší přesnosti m. -/
theorem joint_mean_mixing :
    ∃ C : ℝ, 0 ≤ C ∧ ∃ N : ℕ, 2 ≤ N ∧
      ∀ n L m : ℕ, N ≤ n → m ≤ n → 9 * n ≤ 10 * m →
        (∑ y : ZMod (3 ^ n), |(3 : ℝ) ^ n * jointMass n L y -
           (3 : ℝ) ^ m * zmodPowFiberSum m n (jointMass n L) y|) /
          (3 : ℝ) ^ n ≤ C / (n : ℝ) ^ 3 := by
  obtain ⟨C, hC, N, hN, hr⟩ := joint_fine
  refine ⟨C, hC, N, hN, ?_⟩
  intro n L m hn hmn high
  refine le_trans (le_of_eq ?_) (hr n L m hn hmn high)
  unfold jointMass taoZModPowOscillation zmodPowFiberAverageScale
  rw [Finset.sum_div]
  apply Finset.sum_congr rfl
  intro y _
  push_cast
  have hp : (0 : ℝ) < 3 ^ n := by positivity
  have aux (a b : ℝ) : |(3 : ℝ) ^ n * a - 3 ^ m * b| / 3 ^ n =
      |a - (3 ^ m / 3 ^ n) * b| := by
    have e : ((3 : ℝ) ^ n * a - 3 ^ m * b) / 3 ^ n = a - (3 ^ m / 3 ^ n) * b := by
      field_simp
    rw [← e, abs_div, abs_of_pos hp]
  exact aux _ _

/-- Výškový řez se započtením krajního bodu. -/
theorem height_cut (K z : ℕ) :
    B K z = ∑ i ∈ Finset.range ⌊(4 / 3 : ℝ) ^ K⌋₊,
      (if (i + 1) % 2 = 1 then firstHitWeight z (i + 1) else 0) / (i + 1 : ℕ) := by
  unfold B logarithmicCumulative oddFirstHitWeight
  rw [show 2 * delta = Real.log (4 / 3 : ℝ) by unfold delta; ring,
    Real.exp_nat_mul, Real.exp_log (by norm_num : (0 : ℝ) < 4 / 3)]

open Classical in
/-- Hloubkový řez prvních zásahů přes všechny liché zdroje, i u cyklu. -/
theorem first_cut {z : ℕ} (hz : 0 < z) (K : ℕ) :
    firstH K z = ∑' q : ℕ, if q % 2 = 1 ∧ ∃ A, FirstHit q z A ∧ oddCount A q ≤ K
      then firstHitWeight z q / q else 0 := by
  have hp : (z : ℝ) ≠ 0 := by positivity
  unfold firstH firstHitPartialSum
  rw [← tsum_div_const]
  apply tsum_congr
  intro q
  rw [firstHitPartialTerm_eq_weight]
  split_ifs
  · rw [div_right_comm, mul_div_cancel_left₀ _ hp]
  · exact zero_div _

theorem finite_cut {z : ℕ} (hz : Odd z) (K : ℕ)
    (hn : ∀ j : ℕ, 0 < j → j ≤ K → (syracuse^[j]) z ≠ z) :
    H K z = firstH K z := by
  unfold H h firstH
  rw [← Finset.sum_div, cumulative_cylinder_eq_firstHit_of_finite_no_return hz K hn]

open Classical in
/-- U globálního součtu je řez ostrý. Zákaz návratu zahrnuje i čas K. -/
theorem energy_mask (K : ℕ) :
    maskedCylinderHeadEnergy K =
      ∑ z ∈ (Finset.range (3 ^ K)).filter (fun z => Odd z ∧
        ∀ j : ℕ, 0 < j → j ≤ K → (syracuse^[j]) z ≠ z), (h K z) ^ 2 := rfl

theorem masked_bound :
    ∃ C : ℝ, 0 < C ∧ ∀ z : ℕ, Odd z → ∀ k : ℕ, 0 < k →
      (∀ j : ℕ, 0 < j → j ≤ k → (syracuse^[j]) z ≠ z) →
      h k z ≤ C * actualFirstHitDensity z := by
  obtain ⟨C, hC, hbound⟩ := exists_uniform_odd_masked_cylinder_bound
  refine ⟨C, hC, ?_⟩
  intro z hz k hk hn
  have hp : (0 : ℝ) < z := by exact_mod_cast hz.pos
  exact (div_le_iff₀ hp).mpr (by nlinarith only [hbound z hz k hk hn])

theorem height_slope (z : ℕ) :
    Tendsto (fun K : ℕ => B K z / (K : ℝ)) atTop (𝓝 (delta * actualFirstHitDensity z)) := by
  have hd : 0 < 2 * delta := mul_pos (by norm_num) delta_pos
  have ht : Tendsto (fun K : ℕ => (K : ℝ) * (2 * delta)) atTop atTop :=
    tendsto_natCast_atTop_atTop.atTop_mul_const hd
  have lim := ((actual_firstHitWeight_odd_mean z).comp ht).mul_const (2 * delta)
  rw [show actualFirstHitDensity z / 2 * (2 * delta) = delta * actualFirstHitDensity z
    by ring] at lim
  refine lim.congr' (Eventually.of_forall ?_)
  intro K
  change B K z / ((K : ℝ) * (2 * delta)) * (2 * delta) = B K z / K
  rw [div_mul_eq_div_div, div_mul_cancel₀ _ hd.ne']

theorem first_slope {z : ℕ} (hz : 0 < z) :
    Tendsto (fun K : ℕ => firstH K z / (K : ℝ)) atTop
      (𝓝 (delta * actualFirstHitDensity z)) := by
  have lim := (actual_unconditional_canonical_identification hz).1.div_const (z : ℝ)
  have hp : (z : ℝ) ≠ 0 := by positivity
  rw [show delta * (z : ℝ) * actualFirstHitDensity z / (z : ℝ) =
    delta * actualFirstHitDensity z by field_simp] at lim
  refine lim.congr' (Eventually.of_forall ?_)
  intro K
  exact div_right_comm _ _ _

theorem depth_slope {z : ℕ} (hz : Odd z) (hn : noReturn z) :
    Tendsto (fun K : ℕ => H K z / (K : ℝ)) atTop
      (𝓝 (delta * actualFirstHitDensity z)) := by
  refine (first_slope hz.pos).congr' (Eventually.of_forall ?_)
  intro K
  change firstH K z / (K : ℝ) = H K z / (K : ℝ)
  rw [finite_cut hz K (fun j hj _ => hn j hj)]

theorem gap {z : ℕ} (hz : Odd z) (hn : noReturn z) :
    Tendsto (fun K : ℕ => (B K z - H K z) / (K : ℝ)) atTop (𝓝 0) := by
  simpa only [sub_div, sub_self] using (height_slope z).sub (depth_slope hz hn)

/-- Oba požadavky směru 23 na jednom pevném cíli, včetně času nula. -/
theorem fixed_target {z : ℕ} (hz : Odd z) (hn : noReturn z) :
    (∃ M : ℝ, ∀ k : ℕ, h k z ≤ M) ∧
    Tendsto (fun K : ℕ => (B K z - H K z) / (K : ℝ)) atTop (𝓝 0) := by
  obtain ⟨C, _, hc⟩ := masked_bound
  refine ⟨⟨max (h 0 z) (C * actualFirstHitDensity z), ?_⟩, gap hz hn⟩
  intro k
  rcases Nat.eq_zero_or_pos k with hk | hk
  · subst k
    exact le_max_left _ _
  · exact (hc z hz k hk (fun j hj _ => hn j hj)).trans (le_max_right _ _)

theorem target_five :
    (∃ M : ℝ, ∀ k : ℕ, h k 5 ≤ M) ∧
    Tendsto (fun K : ℕ => (B K 5 - H K 5) / (K : ℝ)) atTop (𝓝 0) :=
  fixed_target (show Odd (5 : ℕ) from ⟨2, rfl⟩) five_no_return

theorem normalized_abs_mean {z : ℕ} (hz : Odd z) (hn : noReturn z) :
    Tendsto (fun K : ℕ => (∑ k ∈ Finset.range K, |h k z - delta * actualFirstHitDensity z|)
      / (K : ℝ)) atTop (𝓝 0) := by
  have ht : ¬ ∃ j : ℕ, 0 < j ∧ iterate j z = z := by
    intro hp
    obtain ⟨j, hj, hjz⟩ := odd_shortcut_periodic_syracuse_periodic hz hp
    exact hn j hj hjz
  have hp : (0 : ℝ) < z := by exact_mod_cast hz.pos
  have e : actualDensityValue actualFirstHitDensity z / (z : ℝ) =
      delta * actualFirstHitDensity z := by
    simp only [actualDensityValue, greenCycleFactor, dif_neg ht, mul_one]
    field_simp
  have lim := (canonicalRho_mean_abs_native_trace hz.pos).div_const (z : ℝ)
  rw [zero_div] at lim
  refine lim.congr' (Eventually.of_forall ?_)
  intro K
  rw [div_right_comm, Finset.sum_div]
  congr 1
  apply Finset.sum_congr rfl
  intro k _
  unfold h
  rw [← abs_of_pos hp, ← abs_div, sub_div, abs_of_pos hp, e]

end
end Round2Inputs

#check Erdos1135.Tao.taoProp114FineScaleMixing
#check geom2PNatListPMF_apply_length_toReal_eq_weight
#check syracPMF_eq_geom2PNatListPMF_map_taoSection7OffsetZMod
#check Erdos1135.ND.ndSection6FixedSplitTailSubmass_zero_head_zero_weight_eq_gatedSubmass
#check Erdos1135.ND.exists_ndSection6FixedTotalRawOscillation_le
#check canonical_cylinder_real_eq_syracPMF
#check firstHitPartialTerm_eq_weight
#check shortcut_firstHit_odd_depth_iff_syrFirstHit
#check syrFirstHit_coefficient
#check actual_firstHitOddDepth_exception_mean_zero
#check actual_firstHitWeight_odd_mean
#check actual_unconditional_canonical_identification
#check actual_basin_natural_density
#check actual_firstHitWeight_natural_mean
#check actual_basin_polynomial_lower_density
#check exists_uniform_firstHit_reciprocal_floor
#check exactFirstHitCoefficient_le_density
#check exists_uniform_odd_masked_cylinder_bound
#check exists_uniform_basin_boundary_function
#check exists_uniform_noSmallAncestor_masked_energy_bound
#check finite_odd_cylinderHead_mass_bound
#check exists_uniform_maskedEnergy_decomposition
#check Round2Inputs.energy_mask
#check periodic_marked_firstHit_mean
#check canonicalRho_mean_abs_native_trace
#check exists_uniform_canonicalRho_unit_floor

#check Round2Inputs.five_no_return
#check Round2Inputs.parents_no_return
#check Round2Inputs.return_one
#check Round2Inputs.target_five
#check Round2Inputs.full_mean_mixing
#check Round2Inputs.joint_fine
#check Round2Inputs.joint_mean_mixing
#check Round2Inputs.height_cut
#check Round2Inputs.first_cut
#check Round2Inputs.finite_cut
#check Round2Inputs.masked_bound
#check Round2Inputs.height_slope
#check Round2Inputs.first_slope
#check Round2Inputs.depth_slope
#check Round2Inputs.fixed_target
#check Round2Inputs.normalized_abs_mean

#print axioms Round2Inputs.five_no_return
#print axioms Round2Inputs.parents_no_return
#print axioms Round2Inputs.return_one
#print axioms Round2Inputs.target_five
#print axioms Round2Inputs.full_mean_mixing
#print axioms Round2Inputs.joint_fine
#print axioms Round2Inputs.joint_mean_mixing
#print axioms Round2Inputs.height_cut
#print axioms Round2Inputs.first_cut
#print axioms Round2Inputs.finite_cut
#print axioms Round2Inputs.masked_bound
#print axioms Round2Inputs.height_slope
#print axioms Round2Inputs.first_slope
#print axioms Round2Inputs.depth_slope
#print axioms Round2Inputs.gap
#print axioms Round2Inputs.fixed_target
#print axioms Round2Inputs.normalized_abs_mean
#print axioms actual_basin_natural_density
#print axioms actual_firstHitWeight_natural_mean
#print axioms actual_basin_polynomial_lower_density
#print axioms exists_uniform_firstHit_reciprocal_floor
#print axioms exists_uniform_basin_boundary_function
#print axioms exists_uniform_noSmallAncestor_masked_energy_bound
#print axioms exists_uniform_maskedEnergy_decomposition
#print axioms periodic_marked_firstHit_mean
#print axioms exists_uniform_canonicalRho_unit_floor
