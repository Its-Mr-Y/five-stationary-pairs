module

public import GermModel
public import Mathlib.Analysis.Analytic.Constructions
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.RingTheory.Ideal.Quotient.Operations

/-! Holomorphic germs in two variables. We quotient functions analytic at the
specified point by the ideal of functions vanishing on a neighborhood. The
linear remainder is obtained by currying the last argument of each positive
order term of a convergent multilinear series. -/

@[expose] public section
noncomputable section
namespace FivePairs.AnalyticGerm
open Filter Topology

local notation "E" => (ℂ × ℂ)

/-- Peel off the constant term, retaining a convergent series of linear maps. -/
private theorem linear_remainder {x : E} {f : E → ℂ} (hf : AnalyticAt ℂ f x) :
    ∃ (c : ℂ) (L : E → E →L[ℂ] ℂ), AnalyticAt ℂ L x ∧
      ∀ᶠ y in 𝓝 x, f y = c + L y (y - x) := by
  obtain ⟨p, ρ, hp⟩ := hf
  let c := (continuousMultilinearCurryFin0 ℂ E ℂ) (p 0)
  let L := fun y : E => p.shift.sum (y - x)
  have hρ : 0 < p.shift.radius := by rw [p.radius_shift]; exact hp.radius_pos
  have hL : HasFPowerSeriesOnBall L p.shift x ρ := by
    have h := (p.shift.hasFPowerSeriesOnBall hρ).comp_sub x
    rw [zero_add] at h
    exact h.mono hp.r_pos (by rw [p.radius_shift]; exact hp.r_le)
  have hseries : p.shift.unshift c = p := by
    funext n
    cases n with
    | zero => exact (continuousMultilinearCurryFin0 ℂ E ℂ).symm_apply_apply (p 0)
    | succ n =>
      exact (continuousMultilinearCurryRightEquiv' ℂ n E ℂ).symm_apply_apply (p (n + 1))
  have hu := hL.unshift (z := c)
  rw [hseries] at hu
  exact ⟨c, L, hL.analyticAt, eventually_of_mem (Metric.eball_mem_nhds x hp.r_pos)
    (fun _ hy => hp.unique hu hy)⟩

private theorem coordinates (l : E →L[ℂ] ℂ) (z : E) :
    l z = z.1 * l (1, 0) + z.2 * l (0, 1) := by
  have h : z.1 • ((1, 0) : E) + z.2 • ((0, 1) : E) = z := by
    ext <;> simp
  calc
    l z = l (z.1 • ((1, 0) : E) + z.2 • ((0, 1) : E)) := congrArg l h.symm
    _ = _ := by rw [map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul]

variable (r s : ℝ)

/-- Representatives need only be analytic at the base point. -/
def representatives : Subalgebra ℂ (E → ℂ) where
  carrier := {f | AnalyticAt ℂ f (r, s)}
  add_mem' := fun hf hg => AnalyticAt.add hf hg
  mul_mem' := fun hf hg => AnalyticAt.mul hf hg
  algebraMap_mem' := fun c => analyticAt_const (v := c)
  zero_mem' := analyticAt_const (v := 0)
  one_mem' := analyticAt_const (v := 1)

/-- The ideal of representatives of the zero germ. -/
def vanishing : Ideal (representatives r s) where
  carrier := {f | ∀ᶠ y in 𝓝 ((r, s) : E), f.val y = 0}
  zero_mem' := Eventually.of_forall fun _ => rfl
  add_mem' := by
    intro f g hf hg
    change ∀ᶠ y in 𝓝 ((r, s) : E), f.val y + g.val y = 0
    filter_upwards [hf, hg] with y h k using add_eq_zero_iff_eq_neg.mpr (by simp [h, k])
  smul_mem' := by
    intro a f hf
    change ∀ᶠ y in 𝓝 ((r, s) : E), a.val y * f.val y = 0
    filter_upwards [hf] with y h using mul_eq_zero_of_right _ h

/-- The ring of holomorphic function germs at the complex point `(r, s)`. -/
def Ring : Type := (representatives r s) ⧸ vanishing r s

instance : CommRing (Ring r s) := by unfold Ring; infer_instance
instance : Algebra ℂ (Ring r s) := by unfold Ring; infer_instance
instance : Algebra ℝ (Ring r s) := by unfold Ring; infer_instance
instance : IsScalarTower ℝ ℂ (Ring r s) := by unfold Ring; infer_instance

/-- Send an analytic representative to its germ. -/
def germ : representatives r s →ₐ[ℂ] Ring r s := Ideal.Quotient.mkₐ ℂ (vanishing r s)

theorem germ_surjective : Function.Surjective (germ r s) :=
  Ideal.Quotient.mkₐ_surjective ℂ (vanishing r s)

theorem germ_eq_iff (f g : representatives r s) :
    germ r s f = germ r s g ↔ f.val =ᶠ[𝓝 ((r, s) : E)] g.val := by
  change Ideal.Quotient.mk (vanishing r s) f = Ideal.Quotient.mk (vanishing r s) g ↔ _
  rw [Ideal.Quotient.eq]
  change (∀ᶠ y in 𝓝 ((r, s) : E), f.val y - g.val y = 0) ↔ _
  simp only [sub_eq_zero, EventuallyEq]

theorem germ_real (a : ℝ) :
    germ r s (algebraMap ℝ (representatives r s) a) = algebraMap ℝ (Ring r s) a := rfl

def X : Ring r s := germ r s ⟨Prod.fst, analyticAt_fst⟩
def Y : Ring r s := germ r s ⟨Prod.snd, analyticAt_snd⟩

theorem isUnit_germ (f : representatives r s) (h : f.val (r, s) ≠ 0) :
    IsUnit (germ r s f) := by
  have hf : AnalyticAt ℂ f.val (r, s) := f.property
  refine isUnit_iff_exists_inv.mpr ⟨germ r s ⟨fun y => (f.val y)⁻¹, hf.inv h⟩, ?_⟩
  rw [← map_mul, ← map_one (germ r s), germ_eq_iff]
  filter_upwards [hf.continuousAt.eventually_ne h] with y hy using mul_inv_cancel₀ hy

/-- Taylor splitting and invertibility in the actual local analytic ring. -/
theorem model : LocalModel (X r s - algebraMap ℝ _ r) (Y r s - algebraMap ℝ _ s) where
  split := by
    intro z
    obtain ⟨f, rfl⟩ := germ_surjective r s z
    obtain ⟨c, L, hL, h⟩ := linear_remainder (x := (r, s)) (f := f.val) f.property
    have eval (v : E) : AnalyticAt ℂ (fun y => L y v) (r, s) :=
      ((ContinuousLinearMap.apply ℂ ℂ v).analyticAt _).comp hL
    refine ⟨c, germ r s ⟨_, eval (1, 0)⟩, germ r s ⟨_, eval (0, 1)⟩, ?_⟩
    rw [X, Y, ← (germ r s).commutes, ← germ_real, ← germ_real, ← map_sub, ← map_sub,
      ← map_mul, ← map_mul, ← map_add, ← map_add, germ_eq_iff]
    filter_upwards [h] with y hy
    change f.val y = c + (y.1 - r) * L y (1, 0) + (y.2 - s) * L y (0, 1)
    rw [hy, coordinates, add_assoc]
    rfl
  unit := by
    intro p q
    obtain ⟨f, rfl⟩ := germ_surjective r s p
    obtain ⟨g, rfl⟩ := germ_surjective r s q
    rw [X, Y, ← germ_real, ← germ_real, ← map_sub, ← map_sub, ← map_mul, ← map_mul,
      ← map_one (germ r s), ← map_add, ← map_add]
    apply isUnit_germ
    change (1 : ℂ) + ((r : ℂ) - r) * f.val (r, s) + ((s : ℂ) - s) * g.val (r, s) ≠ 0
    simp

end FivePairs.AnalyticGerm
