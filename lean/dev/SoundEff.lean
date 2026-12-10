import MCycles.NoRhinEff

/-! Phase 5.43 dev check: the call shape of `mOK3D_sound_eff` used in `MCycles/NoRhin113.lean`,
with the data as hypotheses; the two ceiling facts are taken from `dev/CeilOK.lean` (restated). -/

namespace Collatz

theorem ceil112 : ceilOK 112 50660226781917416279566755 = true := by decide +kernel
theorem ceil113 : ceilOK 113 80294559741495009681921412 = true := by decide +kernel

example (hE : EffMeasure) {g2 g3 : List (ℕ × ℕ)}
    (h2 : ∀ e ∈ g2, TwoRiseBound e.1 e.2) (h3 : ∀ e ∈ g3, ThreeRiseBound e.1 e.2) {D : MData}
    (hD : mOK3D 112 20 g2 g3 D = true) (hK : D.Kceil = 50660226781917416279566755)
    {x p : ℕ} (hx : 0 < x) (hp : 0 < p) (hcyc : T^[p] x = x) (hx1 : x ≠ 1) (hx2 : x ≠ 2)
    (hlow : ∀ j, 2 ^ 71 < T^[j] x) : numLocalMin x p ≠ 112 := fun hm =>
  mOK3D_sound_eff hE h2 h3 (by norm_num) hD (by rw [hK]; exact ceil112) hx hp hcyc hx1 hx2 hm hlow

example (hE : EffMeasure) {g2 g3 : List (ℕ × ℕ)}
    (h2 : ∀ e ∈ g2, TwoRiseBound e.1 e.2) (h3 : ∀ e ∈ g3, ThreeRiseBound e.1 e.2) {D : MData}
    (hD : mOK3D 113 20 g2 g3 D = true) (hK : D.Kceil = 80294559741495009681921412)
    {x p : ℕ} (hx : 0 < x) (hp : 0 < p) (hcyc : T^[p] x = x) (hx1 : x ≠ 1) (hx2 : x ≠ 2)
    (hlow : ∀ j, 2 ^ 71 < T^[j] x) : numLocalMin x p ≠ 113 := fun hm =>
  mOK3D_sound_eff hE h2 h3 (by norm_num) hD (by rw [hK]; exact ceil113) hx hp hcyc hx1 hx2 hm hlow

end Collatz
