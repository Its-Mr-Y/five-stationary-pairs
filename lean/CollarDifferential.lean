module

public import CollarGraph
public import Mathlib.Analysis.Calculus.Deriv.Inv

@[expose] public section

/-! Derivatives along the implicit graph. -/

noncomputable section
namespace FivePairs.Collar.Data

variable {w v : ℝ → Plane} {u t : Plane} {x : ℝ}

private theorem coords (w v : Plane) : inner ℝ w v = w 0*v 0+w 1*v 1 := by
  simp [PiLp.inner_apply, mul_comm, Fin.sum_univ_succ]

private theorem norm_sq (w : Plane) : ‖w‖^2 = w 0^2 + w 1^2 := by
  rw [← real_inner_self_eq_norm_sq, coords]
  ring

/-- Coordinatewise derivatives along a real path in the parameter plane. -/
def Along (w : ℝ → Plane) (u : Plane) (x : ℝ) :=
  ∀ i, HasDerivAt (fun y => w y i) (u i) x

theorem grad_deriv (P : Data) (e : Plane) (hw : Along w u x) :
    HasDerivAt (fun y => inner ℝ e (P.grad (w y))) (inner ℝ (P.hess (w x) e) u) x := by
  have a := hw 0
  have b := hw 1
  have r := (a.pow 2).add (b.pow 2)
  have c := (a.mul b).const_mul 2
  have m₀ := ((b.pow 2).mul a).add (c.mul b)
  have m₁ := (c.mul a).add ((a.pow 2).mul b)
  have z₀ := ((b.pow 2).mul_const (P.Z 0)).add (c.mul_const (P.Z 1))
  have z₁ := (c.mul_const (P.Z 0)).add ((a.pow 2).mul_const (P.Z 1))
  have t₀ := (a.const_mul P.D).add (b.const_mul P.B)
  have t₁ := (a.const_mul P.B).sub (b.const_mul P.D)
  have g₀ := (((((r.mul a).sub (m₀.const_mul (P.ε / 3))).add (z₀.const_mul P.n)).add
    (t₀.add (a.const_mul P.μ))).sub_const (P.n*P.A 0))
  have g₁ := (((((r.mul b).sub (m₁.const_mul (P.ε / 3))).add (z₁.const_mul P.n)).add
    (t₁.add (b.const_mul P.μ))).sub_const (P.n*P.A 1))
  have h := (g₀.const_mul (e 0)).add (g₁.const_mul (e 1))
  simp only [grad,hess,coords,norm_sq]
  simp [M,cross,T]
  convert h using 1
  · ext y; simp; ring
  · simp; ring

theorem hess_deriv (P : Data) {r : ℝ → Plane}
    (hw : Along w (v x) x) (hv : Along v u x) (hr : Along r t x) :
    HasDerivAt (fun y => inner ℝ (P.hess (w y) (v y)) (r y))
      (2*P.thirdHalf (w x) (r x) (v x) + inner ℝ (P.hess (w x) u) (r x) +
        inner ℝ (P.hess (w x) (v x)) t) x := by
  have a := hw 0
  have b := hw 1
  have xx := ((((a.pow 2).const_mul 3).add ((b.pow 2).const_mul (1-P.ε))).add
    (b.const_mul (2*P.n*P.Z 1))).add_const (P.D+P.μ)
  have yy := ((((b.pow 2).const_mul 3).add ((a.pow 2).const_mul (1-P.ε))).add
    (a.const_mul (2*P.n*P.Z 0))).add_const (-P.D+P.μ)
  have xy := (((a.mul b).const_mul (2*(1-P.ε))).add
    (((a.mul_const (P.Z 1)).add (b.mul_const (P.Z 0))).const_mul (2*P.n))).add_const P.B
  have H₀ := (xx.mul (hv 0)).add (xy.mul (hv 1))
  have H₁ := (xy.mul (hv 0)).add (yy.mul (hv 1))
  have h := (H₀.mul (hr 0)).add (H₁.mul (hr 1))
  simp only [hess,thirdHalf,coords,norm_sq]
  simp [M,cross,T]
  convert h using 1
  · ext y; simp; ring
  · simp; ring

theorem third_deriv (P : Data)
    (hw : Along w (v x) x) (hv : Along v u x) :
    HasDerivAt (fun y => 2*P.thirdHalf (w y) (v y) (v y))
      (P.fourth (v x) + 6*P.thirdHalf (w x) u (v x)) x := by
  have a := hv 0
  have b := hv 1
  have c := (a.mul (hw 0)).add (b.mul (hw 1))
  have d := (a.pow 2).add (b.pow 2)
  have z₀ := ((hw 0).const_mul (-P.ε)).add_const (P.n*P.Z 0)
  have z₁ := ((hw 1).const_mul (-P.ε)).add_const (P.n*P.Z 1)
  have h := (((c.mul d).add (((b.pow 2).mul a).mul z₀)).add
    (((a.pow 2).mul b).mul z₁)).const_mul 6
  simp only [fourth,thirdHalf,coords,norm_sq]
  simp [M]
  convert h using 1
  · ext y; simp; ring
  · simp; ring

theorem hess_symm (P : Data) (w e v : Plane) :
    inner ℝ (P.hess w e) v = inner ℝ (P.hess w v) e := by
  simp only [hess,coords,norm_sq]
  simp [M,T,cross]
  ring

theorem hess_scalar (P : Data) (w e : Plane) (a : ℝ) :
    P.hess w (a • e) = a • P.hess w e := by
  simp only [hess,coords,norm_sq]
  ext i
  fin_cases i <;> simp [M,T,cross] <;> ring

theorem third_scalar (P : Data) (w e v : Plane) (a : ℝ) :
    P.thirdHalf w (a • e) v = a * P.thirdHalf w e v := by
  simp only [thirdHalf,real_inner_smul_left,real_inner_smul_right]
  ring

structure Graph (P : Data) where
  e : Plane
  f : Plane
  u : ℝ → ℝ
  good : P.Good
  regular : P.Regular e
  det : e 0*f 1-e 1*f 0 = 1
  root : ∀ y : ℝ, inner ℝ e (P.grad (y • f + u y • e)) = 0

variable {P : Data}

theorem graph_exists (g : P.Good) : Nonempty P.Graph := by
  obtain ⟨e,hr⟩ : ∃ e : Plane, P.Regular e := by
    obtain ⟨e,he,hp⟩ := positive_direction g
    exact ⟨e,he,hp⟩
  let f : Plane := !₂[-e 1,e 0]
  have det : e 0*f 1-e 1*f 0 = 1 := by
    have hh := norm_sq e
    rw [hr.1] at hh
    simp [f]
    linarith only [hh]
  choose u hu using fun y : ℝ => (unique_line g hr (y • f)).exists
  exact ⟨e,f,u,g,hr,det,hu⟩

namespace Graph

variable (A : P.Graph)

def point (y : ℝ) : Plane := y • A.f + A.u y • A.e

def slope (y : ℝ) : ℝ := P.rate (A.point y) A.e A.f

def tangent (y : ℝ) : Plane := A.f + A.slope y • A.e

theorem orientation (y : ℝ) : A.e 0*A.tangent y 1 - A.e 1*A.tangent y 0 = 1 := by
  simp [tangent]
  linarith only [A.det]

theorem normal_pos (y : ℝ) : 0 < inner ℝ (P.hess (A.point y) A.e) A.e :=
  (A.regular.2 _ (A.root y)).1

theorem orthogonal (y : ℝ) : inner ℝ (P.hess (A.point y) A.e) (A.tangent y) = 0 := by
  rw [tangent, inner_add_right, real_inner_smul_right, slope, rate,
    div_mul_cancel₀ _ (A.normal_pos y).ne', add_neg_cancel]

theorem along_point (y : ℝ) : Along A.point (A.tangent y) y := by
  intro i
  have hx := graph_deriv A.good A.regular A.f A.root y
  have h := ((hasDerivAt_id' y).mul_const (A.f i)).add (hx.mul_const (A.e i))
  simpa [point,tangent,slope] using! h

theorem smooth_slope (y : ℝ) : DifferentiableAt ℝ A.slope y := by
  have h (e v : Plane) :
      DifferentiableAt ℝ (fun r => inner ℝ (P.hess (A.point r) e) v) y := by
    have h₀ := (A.along_point y 0).differentiableAt
    have h₁ := (A.along_point y 1).differentiableAt
    simp only [hess,coords,norm_sq]
    simp [M,T,cross]
    fun_prop
  exact (h A.e A.f).neg.div (h A.e A.e) (A.normal_pos y).ne'

def acceleration (y : ℝ) : ℝ :=
  -2*P.thirdHalf (A.point y) A.e (A.tangent y) / inner ℝ (P.hess (A.point y) A.e) A.e

theorem along_tangent (y : ℝ) : Along A.tangent (A.acceleration y • A.e) y := by
  have hv : Along A.tangent (deriv A.slope y • A.e) y := by
    intro i
    have h := (((A.smooth_slope y).hasDerivAt).mul_const (A.e i)).const_add (A.f i)
    simpa [tangent] using h
  have he : Along (fun _ => A.e) 0 y := by
    intro i
    exact hasDerivAt_const _ _
  have hz := hess_deriv P (A.along_point y) hv he
  have eq : (fun r => inner ℝ (P.hess (A.point r) (A.tangent r)) A.e) =
      fun _ => (0:ℝ) := funext fun r => (P.hess_symm _ _ _).trans (A.orthogonal r)
  rw [eq,hess_scalar,real_inner_smul_left,inner_zero_right] at hz
  have heq := hz.unique (hasDerivAt_const y 0)
  have ha : A.acceleration y = deriv A.slope y := by
    rw [acceleration, div_eq_iff (A.normal_pos y).ne']
    linarith only [heq]
  rwa [ha]

def reduced (y : ℝ) : ℝ := inner ℝ A.f (P.grad (A.point y))

def reduced₁ (y : ℝ) : ℝ := inner ℝ (P.hess (A.point y) (A.tangent y)) (A.tangent y)

def reduced₂ (y : ℝ) : ℝ := 2*P.thirdHalf (A.point y) (A.tangent y) (A.tangent y)

def reduced₃ (y : ℝ) : ℝ :=
  P.fourth (A.tangent y) + 6*P.thirdHalf (A.point y) (A.acceleration y • A.e) (A.tangent y)

theorem first (y : ℝ) : HasDerivAt A.reduced (A.reduced₁ y) y := by
  have h := grad_deriv P A.f (A.along_point y)
  have eq : A.reduced₁ y = inner ℝ (P.hess (A.point y) A.f) (A.tangent y) := by
    rw [reduced₁,hess_symm _ _ A.f]
    have hq := A.orthogonal y
    rw [hess_symm] at hq
    conv_lhs => rhs; rw [tangent]
    rw [inner_add_right, real_inner_smul_right,hq, mul_zero,add_zero]
  rw [eq]
  exact h

theorem second (y : ℝ) : HasDerivAt A.reduced₁ (A.reduced₂ y) y := by
  have h := hess_deriv P (A.along_point y) (A.along_tangent y) (A.along_tangent y)
  have hq := A.orthogonal y
  have hq' := (P.hess_symm _ _ _).trans hq
  rw [hess_scalar,real_inner_smul_left,real_inner_smul_right,hq,hq',
    mul_zero,add_zero,add_zero] at h
  exact h

theorem third (y : ℝ) : HasDerivAt A.reduced₂ (A.reduced₃ y) y :=
  third_deriv P (A.along_point y) (A.along_tangent y)

theorem bracket_pos (y : ℝ) :
    12*(P.thirdHalf (A.point y) A.e (A.tangent y))^2 <
      P.fourth (A.tangent y)*inner ℝ (P.hess (A.point y) A.e) A.e := by
  have hn : 0 < ‖A.tangent y‖ := norm_pos_iff.mpr (by
    intro hz
    have hh := A.orientation y
    simp [hz] at hh)
  let k := ‖A.tangent y‖⁻¹
  have hk : 0 < k := inv_pos.mpr hn
  have hu : ‖k • A.tangent y‖ = 1 := by
    rw [norm_smul,Real.norm_eq_abs,abs_of_pos hk]
    exact inv_mul_cancel₀ hn.ne'
  have hz : inner ℝ (P.hess (A.point y) A.e) (k • A.tangent y) = 0 := by
    rw [real_inner_smul_right, A.orthogonal, mul_zero]
  have h := (A.regular.2 (A.point y) (A.root y)).2 _ hu hz
  have h' := (div_lt_iff₀ (A.normal_pos y)).mp (sub_pos.mp h)
  have f₄ : P.fourth (k • A.tangent y) = k^4 * P.fourth (A.tangent y) := by
    simp only [fourth,norm_sq]
    simp
    ring
  have f₃ : P.thirdHalf (A.point y) A.e (k • A.tangent y) =
      k^2 * P.thirdHalf (A.point y) A.e (A.tangent y) := by
    simp only [thirdHalf,norm_sq,coords]
    simp [M]
    ring
  rw [f₄,f₃] at h'
  apply lt_of_mul_lt_mul_left _ (show 0 ≤ k^4 by positivity)
  linarith only [h']

theorem positive (y : ℝ) : 0 < A.reduced₃ y := by
  rw [reduced₃,third_scalar,acceleration]
  apply pos_of_mul_pos_right _ (A.normal_pos y).le
  have h := A.bracket_pos y
  have hp := A.normal_pos y
  field_simp
  linarith only [h]

end Graph

#print axioms FivePairs.Collar.Data.Graph.first
#print axioms FivePairs.Collar.Data.Graph.second
#print axioms FivePairs.Collar.Data.Graph.third
#print axioms FivePairs.Collar.Data.Graph.positive

end FivePairs.Collar.Data
