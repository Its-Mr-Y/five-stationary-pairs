module

public import Realization
public import Mathlib.Analysis.Real.Pi.Bounds
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.SeriesBounds
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse

@[expose] public section

/-!
# Angle range for the five-pair construction

The numerical example below proves existence of some periapsis ratio at the
exact angle 164.2°. It does not prescribe the simulation's decimal ratio.
-/

noncomputable section
namespace FivePairs.Geometry

def threshold : ℝ := 5/(3*Real.sqrt 3)
def criticalAngle : ℝ := Real.arccos (-threshold)

def FiveAt (θ : ℝ) : Prop :=
  ∃ (p q : Frame) (h : ℝ), Obtuse p q ∧ Real.arccos (dot p.u q.u) = θ ∧
    0 < h ∧ h < 1 ∧
    (∃ pairs : Finset (Space × Space), pairs.card = 5 ∧
      ∀ u v : Space, (u,v) ∈ pairs ↔ stationaryPair p q h u v) ∧
    ∀ x y : ℝ, stationary p q 1 h x y → hessianDet p q h x y ≠ 0

theorem threshold_bounds : 0.96223 < threshold ∧ threshold < 1 := by
  have hs : 0 < Real.sqrt 3 := by positivity
  have hs2 : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  unfold threshold
  rw [lt_div_iff₀ (by positivity), div_lt_iff₀ (by positivity)]
  constructor <;> nlinarith only [hs,hs2]

theorem five_at_angle {θ : ℝ} (hl : Real.pi / 2 < θ) (hu : θ < criticalAngle) :
    FiveAt θ := by
  have hθ : θ < Real.pi := hu.trans_le (Real.arccos_le_pi _)
  have h₀ : 0 < θ := lt_trans (by positivity) hl
  have hc := Real.cos_lt_cos_of_nonneg_of_le_pi (by positivity) hθ.le hl
  rw [Real.cos_pi_div_two] at hc
  have hd := Real.cos_lt_cos_of_nonneg_of_le_pi h₀.le (Real.arccos_le_pi _) hu
  rw [Real.cos_arccos (by linarith [threshold_bounds.2]) (by linarith [threshold_bounds.1])] at hd
  have hlt : -Real.cos θ < threshold := by linarith
  obtain ⟨p,q,h,ho,hdot,hh,hh',hp,hd'⟩ :=
    five_stationary_pairs (neg_pos.mpr hc) hlt
  exact ⟨p,q,h,ho,by rw [hdot,neg_neg,Real.arccos_cos h₀.le hθ.le],hh,hh',hp,hd'⟩

theorem example_angle_lt : 164.2 * Real.pi / 180 < criticalAngle := by
  let u := 79*Real.pi/900
  have hlo : 0.27576 < u := by unfold u; linarith only [Real.pi_gt_d6]
  have hhi : u < 0.27577 := by unfold u; linarith only [Real.pi_lt_d6]
  have h2 : 0.27576^2 < u^2 ∧ u^2 < 0.27577^2 := by constructor <;> nlinarith
  have h4 : u^4 < 0.27577^4 := by nlinarith only [h2.2, sq_nonneg u]
  have hc : Real.cos u < threshold := by
    linarith only [threshold_bounds.1, h2.1, h4, Real.cos_le_one_sub_sq_div_two_add_pow_four u]
  rw [show 164.2 * Real.pi / 180 = Real.pi-u by unfold u; ring]
  by_contra! h
  have h₀ : 0 ≤ criticalAngle := Real.arccos_nonneg _
  have hπ : Real.pi-u ≤ Real.pi := by linarith
  have hd := Real.cos_le_cos_of_nonneg_of_le_pi h₀ hπ h
  rw [Real.cos_pi_sub, criticalAngle,
    Real.cos_arccos (by linarith [threshold_bounds.2]) (by linarith [threshold_bounds.1])] at hd
  linarith only [hd,hc]

/-- Existence at exactly 164.2 degrees. -/
theorem five_at_164_2 : FiveAt (164.2 * Real.pi / 180) :=
  five_at_angle (by linarith only [Real.pi_pos]) example_angle_lt

#print axioms FivePairs.Geometry.five_at_angle
#print axioms FivePairs.Geometry.five_at_164_2

end FivePairs.Geometry
