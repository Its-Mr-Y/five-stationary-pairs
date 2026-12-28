module

public import CollarScale

@[expose] public section

/-!
# The two elimination directions

Exact planar operators for the directional derivatives of the quartic
potential in the near-opposition appendix. The estimates use the
orthogonality of the columns of any symmetric trace-free 2 × 2 matrix.
-/

noncomputable section

namespace FivePairs.Collar

abbrev Plane := EuclideanSpace ℝ (Fin 2)

private theorem coords (w v : Plane) : inner ℝ w v = w 0*v 0+w 1*v 1 := by
  simp [PiLp.inner_apply, mul_comm, Fin.sum_univ_succ]

private theorem norm_sq (w : Plane) : ‖w‖^2 = w 0^2 + w 1^2 := by
  rw [← real_inner_self_eq_norm_sq, coords]
  ring

def T (D B : ℝ) (v : Plane) : Plane :=
  !₂[D*v 0+B*v 1, B*v 0-D*v 1]

def M (w z : Plane) : Plane :=
  !₂[w 1^2*z 0 + 2*w 0*w 1*z 1, 2*w 0*w 1*z 0 + w 0^2*z 1]

def cross (w e z : Plane) : Plane :=
  !₂[w 1*e 1*z 0 + (w 0*e 1+w 1*e 0)*z 1,
     (w 0*e 1+w 1*e 0)*z 0 + w 0*e 0*z 1]

theorem T_norm (D B : ℝ) (v : Plane) : ‖T D B v‖^2 = (D^2+B^2)*‖v‖^2 := by
  rw [norm_sq, norm_sq]
  simp [T]
  ring

theorem M_bound (w z : Plane) : ‖M w z‖ ≤ 1.5*‖w‖^2*‖z‖ := by
  let D := (w 1^2-w 0^2)/2
  let B := 2*w 0*w 1
  have split : M w z = (‖w‖^2/2) • z + T D B z := by
    rw [norm_sq]
    ext i
    fin_cases i <;> simp [D,B,M,T] <;> ring
  have h : D^2+B^2 ≤ (‖w‖^2)^2 := by
    rw [norm_sq]
    unfold D B
    linarith only [sq_nonneg (w 1^2 - w 0^2)]
  have ht : ‖T D B z‖ ≤ ‖w‖^2*‖z‖ := by
    apply le_of_sq_le_sq _ (by positivity)
    rw [T_norm, mul_pow (‖w‖^2) ‖z‖]
    exact mul_le_mul_of_nonneg_right h (sq_nonneg _)
  rw [split]
  apply le_trans (norm_add_le _ _)
  rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg (by positivity)]
  linarith only [ht]

/-- Polarization with balanced norms yields the same sharp coefficient. -/
theorem cross_bound (w e z : Plane) (he : ‖e‖ = 1) :
    ‖cross w e z‖ ≤ 1.5*‖w‖*‖z‖ := by
  by_cases hw : w = 0
  · subst w
    simp [cross]
  have hr := norm_pos_iff.mpr hw
  have eq : (4*‖w‖) • cross w e z =
      M (w + ‖w‖ • e) z - M (w - ‖w‖ • e) z := by
    ext i
    fin_cases i <;> simp [M,cross] <;> ring
  have pp : ‖w + ‖w‖ • e‖^2 + ‖w - ‖w‖ • e‖^2 = 4*‖w‖^2 := by
    rw [← real_inner_self_eq_norm_sq, ← real_inner_self_eq_norm_sq (w-‖w‖ • e)]
    simp only [inner_add_left,inner_add_right,inner_sub_left,inner_sub_right,
      real_inner_smul_left,real_inner_smul_right]
    rw [real_inner_self_eq_norm_sq, real_inner_self_eq_norm_sq, he]
    ring
  apply le_of_mul_le_mul_left _ (show 0 < 4*‖w‖ by positivity)
  rw [← abs_of_pos (show 0 < 4*‖w‖ by positivity), ← Real.norm_eq_abs, ← norm_smul, eq]
  apply le_trans (norm_sub_le _ _)
  rw [Real.norm_eq_abs, abs_of_pos (by positivity)]
  linarith only [M_bound (w + ‖w‖ • e) z, M_bound (w - ‖w‖ • e) z,
    congrArg (fun x : ℝ => x*‖z‖) pp]

/-- An explicit unit vector for eigenvalue h. -/
theorem eigenvector {D B h : ℝ} (hd : 0 ≤ D) (hh : 0 < h) (h2 : h^2 = D^2+B^2) :
    ∃ e : Plane, ‖e‖ = 1 ∧ T D B e = h • e := by
  let u : Plane := !₂[D+h,B]
  have hn : u ≠ 0 := by
    intro hy
    have hz := congrArg (fun w : Plane => w 0) hy
    simp [u] at hz
    linarith
  refine ⟨‖u‖⁻¹ • u, ?_, ?_⟩
  · rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg (by positivity),
      inv_mul_cancel₀ (norm_pos_iff.mpr hn).ne']
  · ext i
    fin_cases i <;> simp [T,u] <;>
      linarith only [congrArg (fun x : ℝ => x*‖u‖⁻¹) h2]

structure Data where
  ε : ℝ
  n : ℝ
  μ : ℝ
  D : ℝ
  B : ℝ
  Z : Plane
  A : Plane

namespace Data

def h (P : Data) := Real.sqrt (P.D^2 + P.B^2)

def Good (P : Data) : Prop := 0 ≤ P.D ∧ Scales P.ε P.n P.μ P.h ‖P.Z‖ ‖P.A‖

def grad (P : Data) (w : Plane) : Plane :=
  (‖w‖^2) • w - (P.ε / 3) • M w w + P.n • M w P.Z +
    (T P.D P.B w + P.μ • w) - P.n • P.A

def hess (P : Data) (w e : Plane) : Plane :=
  (‖w‖^2) • e + (2*inner ℝ w e) • w + T P.D P.B e + P.μ • e +
    ((2*P.n) • cross w e P.Z - P.ε • M w e)

def thirdHalf (P : Data) (w e v : Plane) : ℝ :=
  inner ℝ w e*‖v‖^2 + 2*inner ℝ e v*inner ℝ w v +
    inner ℝ e (P.n • M v P.Z - P.ε • M v w)

def fourth (P : Data) (v : Plane) : ℝ :=
  6*(‖v‖^2)^2 - 12*P.ε*(v 0)^2*(v 1)^2

theorem h_sq (P : Data) : P.h^2 = P.D^2+P.B^2 :=
  Real.sq_sqrt (by positivity)

theorem T_scaled (P : Data) (w : Plane) : ‖T P.D P.B w‖ = P.h * ‖w‖ := by
  apply (sq_eq_sq₀ (norm_nonneg _) (by unfold h; positivity)).mp
  rw [T_norm,mul_pow,h_sq]

/-- Exact Taylor identities for the cubic gradient. -/
theorem expansion (P : Data) (w e v : Plane) (t : ℝ) :
    inner ℝ e (P.grad (w + t • v)) =
      inner ℝ e (P.grad w) + t*inner ℝ (P.hess w e) v + t^2*P.thirdHalf w e v +
      t^3*inner ℝ e (‖v‖^2 • v - (P.ε/3) • M v v) := by
  simp only [grad,hess,thirdHalf,coords,norm_sq]
  simp [M,T,cross]
  ring

theorem fourth_eq (P : Data) (v : Plane) :
    P.fourth v = 6*inner ℝ v (‖v‖^2 • v - (P.ε/3) • M v v) := by
  simp only [fourth,coords,norm_sq]
  simp [M]
  ring

theorem fourth_lower {P : Data} (g : P.Good) {v : Plane} (hv : ‖v‖ = 1) :
    147/25 ≤ P.fourth v := by
  have hs : v 0^2 * v 1^2 ≤ 1/4 := by
    have h := norm_sq v
    rw [hv] at h
    linarith only [congrArg (fun x : ℝ => x^2) h, sq_nonneg (v 0^2-v 1^2)]
  rw [fourth,hv]
  linarith only [mul_le_mul_of_nonneg_left hs g.2.eps.le, g.2.eps_le]

end Data

def fromOrbit (a n l z k W : ℝ) : Data :=
  ⟨1-a, n, (1-a)*(1+l^2)/2, (1+a)*(1-l^2)/2, -2*l*W,
    !₂[z,l*k], !₂[l^2*z,l*k]⟩

theorem fromOrbit_grad (a n l z k W x y : ℝ) :
    (fromOrbit a n l z k W).grad !₂[x,y] =
      !₂[Geometry.F a n l z k W x y, Geometry.G a n l z k W x y] := by
  simp only [Data.grad,norm_sq]
  ext i
  fin_cases i <;> simp [fromOrbit,M,T,Geometry.F,Geometry.G] <;> ring

theorem fromOrbit_good {a n l z k W : ℝ}
    (ha : 1-0.00001 ≤ a) (ha' : a < 1) (hn : 0 < n) (hn2 : n^2 = 1-a^2)
    (hl : 0 < l) (hl' : l ≤ 1) (hz : z^2 ≤ 1) (hk : k^2 ≤ 1)
    (ho : (W-a*z*k)^2 = (1-z^2)*(1-k^2)) :
    (fromOrbit a n l z k W).Good := by
  have hl2 : l^2 ≤ 1 := by simpa using pow_le_pow_left₀ hl.le hl' 2
  constructor
  · simp only [fromOrbit]
    have ha0 : 0 < a := by linarith only [ha]
    exact div_nonneg (mul_nonneg (by positivity) (sub_nonneg.mpr hl2)) (by norm_num)
  · refine scales ha ha' hn hn2 hl hl' hz hk ho rfl (Real.sqrt_nonneg _) ?_
      (norm_nonneg _) ?_ (norm_nonneg _) ?_
    · rw [Data.h_sq]
      simp only [fromOrbit]
      ring
    · rw [norm_sq]
      simp [fromOrbit]
    · rw [norm_sq]
      simp [fromOrbit]

#print axioms FivePairs.Collar.cross_bound
#print axioms FivePairs.Collar.Data.expansion
#print axioms FivePairs.Collar.fromOrbit_good

end FivePairs.Collar
