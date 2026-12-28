module

public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.Calculus.Deriv.Add
public import Mathlib.Analysis.Calculus.Deriv.Comp
public import Mathlib.Analysis.Calculus.Deriv.Mul
public import Mathlib.Analysis.Calculus.Deriv.Pow
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Ring

@[expose] public section

/-!
Euclidean geometry of the confocal parabolas (§§1 and 3). The frame fixes the
plane and its periapsis direction. The positive parameter s is the square root
of the periapsis distance. Both foci are the origin.
-/

noncomputable section

namespace FivePairs.Geometry

abbrev Space := EuclideanSpace ℝ (Fin 3)

def dot (u v : Space) : ℝ := inner ℝ u v

theorem symm (u v : Space) : dot u v = dot v u := real_inner_comm _ _

theorem sq_norm (u : Space) : ‖u‖ ^ 2 = dot u u := (real_inner_self_eq_norm_sq _).symm

theorem dot_lin (u v w : Space) (x y : ℝ) :
    dot (x • u + y • v) w = x * dot u w + y * dot v w := by
  simp only [dot, inner_add_left, real_inner_smul_left]

theorem dot_lin' (u v w : Space) (x y : ℝ) :
    dot w (x • u + y • v) = x * dot w u + y * dot w v := by
  simp only [dot, inner_add_right, real_inner_smul_right]

structure Frame where
  u : Space
  m : Space
  uu : dot u u = 1
  mm : dot m m = 1
  um : dot u m = 0

theorem Frame.mu (p : Frame) : dot p.m p.u = 0 := (symm _ _).trans p.um

def point (p : Frame) (s x : ℝ) : Space :=
  (s^2 - x^2) • p.u + (2*s*x) • p.m

theorem point_coord (p : Frame) (s x : ℝ) :
    dot (point p s x) p.u = s^2 - x^2 ∧ dot (point p s x) p.m = 2*s*x := by
  simp [point, dot_lin, p.uu, p.mu, p.um, p.mm]

theorem point_injective (p : Frame) {s : ℝ} (hs : 0 < s) :
    Function.Injective (point p s) := by
  intro x y h
  have he := congrArg (fun z => dot z p.m) h
  simp only [(point_coord p s x).2, (point_coord p s y).2] at he
  exact mul_left_cancel₀ (show 2*s ≠ 0 by positivity) he

theorem radius (p : Frame) (s x : ℝ) : ‖point p s x‖ = s^2+x^2 := by
  have h : ‖point p s x‖^2 = (s^2+x^2)^2 := by
    rw [sq_norm]
    conv_lhs => rhs; unfold point
    rw [dot_lin', (point_coord p s x).1, (point_coord p s x).2]
    ring
  exact (sq_eq_sq₀ (norm_nonneg _) (by positivity)).mp h

/-- In the frame plane, distance to the focus equals distance to the
directrix at axial coordinate 2s². -/
def onParabola (p : Frame) (s : ℝ) (z : Space) : Prop :=
  (∃ u v : ℝ, z = u • p.u + v • p.m) ∧ ‖z‖ = |2*s^2 - dot z p.u|

theorem parametrization (p : Frame) {s : ℝ} (hs : 0 < s) (z : Space) :
    onParabola p s z ↔ ∃! x, point p s x = z := by
  constructor
  · rintro ⟨⟨u,v,rfl⟩, h⟩
    have hsq := congrArg (fun a : ℝ => a^2) h
    simp only [sq_norm, dot_lin, dot_lin', p.um, p.mu, p.uu, p.mm, sq_abs] at hsq
    let x := v / (2*s)
    have hv : 2*s*x = v := mul_div_cancel₀ _ (by positivity)
    have hu : s^2-x^2 = u := by
      apply mul_left_cancel₀ (show 4*s^2 ≠ 0 by positivity)
      linarith only [hsq, congrArg (fun r : ℝ => r^2) hv]
    have hx : point p s x = u • p.u + v • p.m := by rw [point, hu, hv]
    exact ⟨x, hx, fun _ hy => point_injective p hs (hy.trans hx.symm)⟩
  · rintro ⟨x,rfl,_⟩
    refine ⟨⟨_,_,rfl⟩, ?_⟩
    rw [radius, (point_coord p s x).1, show 2*s^2 - (s^2-x^2) = s^2+x^2 by ring,
      abs_of_nonneg (by positivity)]

def angle (p q : Frame) := - dot p.u q.u
def normal (p q : Frame) := Real.sqrt (1 - angle p q ^ 2)
def bCoeff (p q : Frame) := dot p.m q.u / normal p q
def dCoeff (p q : Frame) := dot p.u q.m / normal p q
def wCoeff (p q : Frame) := dot p.m q.m

def Obtuse (p q : Frame) : Prop := -1 < dot p.u q.u ∧ dot p.u q.u < 0

theorem angle_bounds {p q : Frame} (ho : Obtuse p q) :
    0 < angle p q ∧ angle p q < 1 ∧ 0 < normal p q ∧
    normal p q ^ 2 = 1 - angle p q ^ 2 := by
  have hp : 0 < angle p q := neg_pos.mpr ho.2
  have h1 : angle p q < 1 := by unfold angle; linarith only [ho.1]
  have hr : 0 < 1 - angle p q ^ 2 := by nlinarith
  exact ⟨hp, h1, Real.sqrt_pos.mpr hr, Real.sq_sqrt hr.le⟩

theorem coeffs {p q : Frame} (ho : Obtuse p q) :
    dot p.u q.u = -angle p q ∧ dot p.m q.u = normal p q*bCoeff p q ∧
    dot p.u q.m = normal p q*dCoeff p q ∧ dot p.m q.m = wCoeff p q := by
  have hn := (angle_bounds ho).2.2.1.ne'
  exact ⟨(neg_neg _).symm, (mul_div_cancel₀ _ hn).symm, (mul_div_cancel₀ _ hn).symm, rfl⟩

def F (a n h b d W x y : ℝ) : ℝ :=
  x^3 + a*x*y^2 + 2*h*n*d*x*y + n*b*y^2 + (1-a*h^2)*x - 2*h*W*y - h^2*n*b

def G (a n h b d W x y : ℝ) : ℝ :=
  y^3 + a*x^2*y + 2*n*b*x*y + h*n*d*x^2 + (h^2-a)*y - 2*h*W*x - h*n*d

def energy (p q : Frame) (s t x y : ℝ) : ℝ :=
  ‖point p s x - point q t y‖^2 / 4

def stationary (p q : Frame) (s t x y : ℝ) : Prop :=
  HasDerivAt (fun z => energy p q s t z y) 0 x ∧
  HasDerivAt (fun z => energy p q s t x z) 0 y

theorem energy_expansion (p q : Frame) (s t x y : ℝ) :
    energy p q s t x y = ((s^2+x^2)^2 + (t^2+y^2)^2 -
      2*((s^2-x^2)*((t^2-y^2)*dot p.u q.u + (2*t*y)*dot p.u q.m) +
          (2*s*x)*((t^2-y^2)*dot p.m q.u + (2*t*y)*dot p.m q.m)))/4 := by
  have hh (z w : Space) : ‖z-w‖^2 = ‖z‖^2 + ‖w‖^2 - 2 * dot z w := by
    rw [sq_norm, sq_norm, sq_norm]
    simp only [dot, inner_sub_left, inner_sub_right]
    rw [real_inner_comm w z]
    ring
  rw [energy, hh, radius, radius, point, point, dot_lin, dot_lin', dot_lin']

private theorem quartic_deriv (a b c x : ℝ) :
    HasDerivAt (fun z : ℝ => z^4/4 + a*z^2/2 + b*z + c) (x^3+a*x+b) x := by
  have hx := hasDerivAt_id' x
  have hd := ((((hx.pow 4).div_const 4).add (((hx.pow 2).const_mul a).div_const 2)).add
    (hx.const_mul b)).add_const c
  convert hd using 1
  norm_num
  ring

/-- Exact partial derivatives of the squared physical distance divided by four. -/
theorem derivatives {p q : Frame} {a n b d W : ℝ}
    (ha : dot p.u q.u = -a) (hb : dot p.m q.u = n*b)
    (hd : dot p.u q.m = n*d) (hw : dot p.m q.m = W) (h x y : ℝ) :
    HasDerivAt (fun z => energy p q 1 h z y) (F a n h b d W x y) x ∧
    HasDerivAt (fun z => energy p q 1 h x z) (G a n h b d W x y) y := by
  constructor
  · convert quartic_deriv (a*y^2+2*h*n*d*y+1-a*h^2) (n*b*y^2-2*h*W*y-h^2*n*b)
        (energy p q 1 h 0 y) x using 1
    · funext z
      rw [energy_expansion, energy_expansion, ha, hb, hd, hw]
      ring
    · unfold F
      ring
  · convert quartic_deriv (a*x^2+2*n*b*x+h^2-a) (h*n*d*x^2-2*h*W*x-h*n*d)
        (energy p q 1 h x 0) y using 1
    · funext z
      rw [energy_expansion, energy_expansion, ha, hb, hd, hw]
      ring
    · unfold G
      ring

theorem stationary_iff {p q : Frame} (ho : Obtuse p q) (h x y : ℝ) :
    stationary p q 1 h x y ↔
      F (angle p q) (normal p q) h (bCoeff p q) (dCoeff p q) (wCoeff p q) x y = 0 ∧
      G (angle p q) (normal p q) h (bCoeff p q) (dCoeff p q) (wCoeff p q) x y = 0 := by
  obtain ⟨ha,hb,hd,hw⟩ := coeffs ho
  obtain ⟨hx,hy⟩ := derivatives ha hb hd hw h x y
  constructor
  · exact fun ⟨h₁,h₂⟩ => ⟨hx.unique h₁, hy.unique h₂⟩
  · rintro ⟨hf,hg⟩
    rw [hf] at hx
    rw [hg] at hy
    exact ⟨hx,hy⟩

theorem swap (p q : Frame) (s t x y : ℝ) :
    stationary p q s t x y ↔ stationary q p t s y x := by
  have he (u v : ℝ) : energy p q s t u v = energy q p t s v u := by
    rw [energy, energy, norm_sub_rev]
  unfold stationary
  simp only [he, and_comm]

theorem rescale (p q : Frame) (s h x y : ℝ) :
    energy p q s (s*h) (s*x) (s*y) = s^4 * energy p q 1 h x y := by
  rw [energy_expansion, energy_expansion]
  ring


private theorem scaling_deriv {f g : ℝ → ℝ} {s : ℝ} (hs : 0 < s)
    (he : ∀ x, f (s*x) = s^4*g x) (z : ℝ) :
    HasDerivAt f 0 (s*z) ↔ HasDerivAt g 0 z := by
  constructor
  · intro hf
    have hm : HasDerivAt (fun x : ℝ => s*x) (s*1) z := (hasDerivAt_id' z).const_mul _
    have h := (hf.comp z hm).div_const (s^4)
    have h₀ : (fun x => (f ∘ fun v => s*v) x / s^4) = g := by
      funext x
      simp only [Function.comp_apply, he]
      field_simp
    simpa only [h₀, zero_mul, zero_div] using h
  · intro hg
    have hm : HasDerivAt (fun x : ℝ => x/s) (1/s) (s*z) :=
      (hasDerivAt_id' (s*z)).div_const _
    have h := (hg.comp_of_eq (s*z) hm (by exact (mul_div_cancel_left₀ _ hs.ne').symm)).const_mul (s^4)
    have h₀ : (fun x => s^4*(g ∘ fun v => v/s) x) = f := by
      funext x
      simp only [Function.comp_apply, ← he, mul_div_cancel₀ _ hs.ne']
    simpa only [h₀, zero_mul, mul_zero] using h

theorem stationary_rescale (p q : Frame) {s : ℝ} (hs : 0 < s) (h x y : ℝ) :
    stationary p q s (s*h) (s*x) (s*y) ↔ stationary p q 1 h x y :=
  and_congr
    (scaling_deriv (f := fun z => energy p q s (s*h) z (s*y))
      (g := fun z => energy p q 1 h z y) hs (fun z => rescale p q s h z y) x)
    (scaling_deriv (f := fun z => energy p q s (s*h) (s*x) z)
      (g := fun z => energy p q 1 h x z) hs (fun z => rescale p q s h x z) y)

theorem normalize (p q : Frame) {s t : ℝ} (hs : 0 < s) (ht : 0 < t)
    (hle : t ≤ s) (x y : ℝ) :
    t/s ∈ Set.Ioc (0 : ℝ) 1 ∧
    (stationary p q s t x y ↔ stationary p q 1 (t/s) (x/s) (y/s)) := by
  refine ⟨⟨div_pos ht hs, (div_le_one hs).mpr hle⟩, ?_⟩
  simpa only [mul_div_cancel₀ _ hs.ne'] using stationary_rescale p q hs (t/s) (x/s) (y/s)

/-! Three-dimensional geometry of the orientation controls. -/

private theorem dot_coords (u v : Space) :
    dot u v = u 0*v 0 + u 1*v 1 + u 2*v 2 := by
  simp [dot, PiLp.inner_apply, mul_comm, Fin.sum_univ_succ, add_assoc]

private def volume (u v x : Space) : ℝ :=
  u 0*(v 1*x 2-v 2*x 1) - u 1*(v 0*x 2-v 2*x 0) + u 2*(v 0*x 1-v 1*x 0)

set_option maxHeartbeats 800000 in
private theorem volumes (u v x y : Space) :
    volume u v x * volume u v y =
    (dot u u * dot v v - dot u v ^ 2)*dot x y -
      dot u u * dot x v * dot y v - dot v v * dot x u * dot y u +
      dot u v * (dot x v * dot y u + dot x u * dot y v) := by
  simp only [volume, dot_coords]
  ring

/-- Algebraic orientation constraint in 3-space. -/
theorem orientation {p q : Frame} {a n b d W : ℝ}
    (ha : dot p.u q.u = -a) (hb : dot p.m q.u = n*b)
    (hd : dot p.u q.m = n*d) (hw : dot p.m q.m = W)
    (hn : 0 < n) (hn2 : n^2 = 1-a^2) :
    b^2 ≤ 1 ∧ d^2 ≤ 1 ∧ (W - a*b*d)^2 = (1-b^2)*(1-d^2) := by
  have hd' := (symm q.m p.u).trans hd
  let r := volume p.u q.u p.m
  let s := volume p.u q.u q.m
  have hr : r^2 = n^2*(1-b^2) := by
    unfold r
    rw [sq, volumes, p.uu, q.uu, p.mm, p.mu, ha, hb]
    linarith only [hn2]
  have hs : s^2 = n^2*(1-d^2) := by
    unfold s
    rw [sq, volumes, p.uu, q.uu, q.mm, q.mu, ha, hd']
    linarith only [hn2]
  have hrs : r*s = n^2*(W-a*b*d) := by
    unfold r s
    rw [volumes, p.uu, q.uu, hw, p.mu, q.mu, ha, hb, hd']
    linarith only [congrArg (fun t : ℝ => t*W) hn2]
  have hc {v u : ℝ} (h : v^2 = n^2*(1-u^2)) : u^2 ≤ 1 := by
    apply sub_nonneg.mp
    exact nonneg_of_mul_nonneg_right ((sq_nonneg v).trans_eq h) (by positivity)
  refine ⟨hc hr, hc hs, ?_⟩
  have eq := congrArg (fun t : ℝ => t^2) hrs
  simp only [mul_pow, hr, hs] at eq
  apply mul_left_cancel₀ (show n^4 ≠ 0 by positivity)
  linarith only [eq]

/-! Rational charts of Section 3. -/

def C (t : ℝ) := (1-t^2)/(1+t^2)
def S (t : ℝ) := 2*t/(1+t^2)

theorem circle (t : ℝ) : S t ^ 2 = 1 - C t ^ 2 := by
  unfold S C
  field_simp
  ring

theorem half_angle {b : ℝ} (hb : 0 ≤ b) (h1 : b ≤ 1) :
    ∃ x ∈ Set.Icc (0 : ℝ) 1, C x = b := by
  have h2 : 0 ≤ 1-b^2 := by nlinarith
  let x := Real.sqrt (1-b^2)/(1+b)
  have hd : 0 < 1+b := by positivity
  have hx : 0 ≤ x := by unfold x; positivity
  have hx1 : x ≤ 1 := by
    apply (div_le_one hd).mpr
    nlinarith [Real.sq_sqrt h2]
  refine ⟨x, ⟨hx,hx1⟩, ?_⟩
  have hs : x^2*(1+b) = 1-b := by
    unfold x
    rw [div_pow, Real.sq_sqrt h2]
    field_simp
    ring
  apply (div_eq_iff (by positivity : 1+x^2 ≠ 0)).mpr
  linarith only [hs]

private theorem oriented_chart {a b d W : ℝ}
    (hb : 0 ≤ b) (hb1 : b^2 ≤ 1) (hd1 : d^2 ≤ 1)
    (ho : (W-a*b*d)^2 = (1-b^2)*(1-d^2))
    (hr : 0 ≤ W + (1-a)*b*d) :
    ∃ x ∈ Set.Icc (0 : ℝ) 1, ∃ y ∈ Set.Icc (0 : ℝ) 1, ∃ σ : ℝ,
      (σ = 1 ∨ σ = -1) ∧ b = C x ∧ d = C x*C y + σ*S x*S y ∧
      W = C y - (1-a)*b*d := by
  let r := W + (1-a)*b*d
  have he : (r-b*d)^2 = (1-b^2)*(1-d^2) := by unfold r; linarith only [ho]
  have hle : 2*(r-b*d) ≤ 2-b^2-d^2 := by
    have hsq : (2*(r-b*d))^2 ≤ (2-b^2-d^2)^2 := by
      linarith only [sq_nonneg (b^2-d^2), he]
    nlinarith only [hsq, hb1, hd1, show 0 ≤ 2-b^2-d^2 by linarith]
  have hr1 : r ≤ 1 := by linarith only [hle, sq_nonneg (b-d)]
  obtain ⟨x,hx,hcx⟩ := half_angle hb (by nlinarith)
  obtain ⟨y,hy,hcy⟩ := half_angle (b := r) hr hr1
  have hsq : (d-b*r)^2 = (S x*S y)^2 := by
    rw [mul_pow, circle, circle, hcx, hcy]
    linarith only [he]
  have hw : W = C y - (1-a)*b*d := by rw [hcy]; unfold r; ring
  refine ⟨x,hx,y,hy,?_⟩
  rcases sq_eq_sq_iff_eq_or_eq_neg.mp hsq with h | h
  · exact ⟨1, Or.inl rfl, hcx.symm, by rw [hcx,hcy]; linarith, hw⟩
  · exact ⟨-1, Or.inr rfl, hcx.symm, by rw [hcx,hcy]; linarith, hw⟩

private theorem choose_sign (x : ℝ) : ∃ s : ℝ, (s=1 ∨ s= -1) ∧ 0 ≤ s*x := by
  rcases le_total 0 x with h | h
  · exact ⟨1, Or.inl rfl, by simpa using h⟩
  · exact ⟨-1, Or.inr rfl, by simpa using h⟩

theorem chart_exists {a b d W : ℝ} (hb : b^2 ≤ 1) (hd : d^2 ≤ 1)
    (ho : (W-a*b*d)^2 = (1-b^2)*(1-d^2)) :
    ∃ ε δ : ℝ, (ε=1 ∨ ε= -1) ∧ (δ=1 ∨ δ= -1) ∧
    ∃ x ∈ Set.Icc (0 : ℝ) 1, ∃ y ∈ Set.Icc (0 : ℝ) 1, ∃ σ : ℝ,
      (σ = 1 ∨ σ = -1) ∧ ε*b = C x ∧ δ*d = C x*C y + σ*S x*S y ∧
      ε*δ*W = C y - (1-a)*(ε*b)*(δ*d) := by
  obtain ⟨ε,he,hb₀⟩ := choose_sign b
  obtain ⟨δ,hf,hr⟩ := choose_sign (ε*W + (1-a)*(ε*b)*d)
  refine ⟨ε,δ,he,hf,?_⟩
  apply oriented_chart hb₀
  · rcases he with rfl | rfl <;> simpa using hb
  · rcases hf with rfl | rfl <;> simpa using hd
  · rcases he with rfl | rfl <;> rcases hf with rfl | rfl <;> linarith only [ho]
  · linarith only [hr]

/-- Reversing either transverse axis carries solutions bijectively to solutions
of the reoriented equations. The coordinate change is its own inverse. -/
theorem reverse_axes {ε δ : ℝ} (he : ε=1 ∨ ε= -1) (hf : δ=1 ∨ δ= -1)
    (a n h b d W x y : ℝ) :
    F a n h (ε*b) (δ*d) (ε*δ*W) (ε*x) (δ*y) = ε * F a n h b d W x y ∧
    G a n h (ε*b) (δ*d) (ε*δ*W) (ε*x) (δ*y) = δ * G a n h b d W x y := by
  unfold F G
  rcases he with rfl | rfl <;> rcases hf with rfl | rfl <;> constructor <;> ring


/-- Realization of the symmetric family from the supplement. -/
theorem symmetric_frames {a n : ℝ} (ha : 0 < a) (ha' : a < 1)
    (hn : 0 < n) (he : n^2 = 1-a^2) :
    ∃ p q : Frame, Obtuse p q ∧ angle p q = a ∧ normal p q = n ∧
      bCoeff p q = 1 ∧ dCoeff p q = 0 ∧ wCoeff p q = 0 := by
  let p : Frame := ⟨!₂[1,0,0], !₂[0,1,0], by simp [dot_coords],
    by simp [dot_coords], by simp [dot_coords]⟩
  let q : Frame := ⟨!₂[-a,n,0], !₂[0,0,1], by simp [dot_coords]; linarith only [he],
    by simp [dot_coords], by simp [dot_coords]⟩
  have h : dot p.u q.u = -a := by simp [p,q,dot_coords]
  have h' : angle p q = a := by rw [angle, h, neg_neg]
  have hn' : normal p q = n := by
    rw [normal, h', ← he, Real.sqrt_sq hn.le]
  refine ⟨p,q,⟨by rw [h]; linarith, by rw [h]; linarith⟩,h',hn',?_,?_,?_⟩
  · rw [bCoeff,hn']
    simp [p,q,dot_coords,hn.ne']
  · simp [dCoeff,p,q,dot_coords]
  · simp [wCoeff,p,q,dot_coords]

theorem symmetric_stationary {a n : ℝ} (ha : 0 < a) (ha' : a < 1)
    (hn : 0 < n) (he : n^2 = 1-a^2) :
    ∃ p q : Frame, Obtuse p q ∧ angle p q = a ∧
      ∀ h x y : ℝ, stationary p q 1 h x y ↔
      F a n h 1 0 0 x y = 0 ∧ G a n h 1 0 0 x y = 0 := by
  obtain ⟨p,q,ho,u,v,b,d,w⟩ := symmetric_frames ha ha' hn he
  refine ⟨p,q,ho,u,?_⟩
  intro h x y
  rw [stationary_iff ho, u,v,b,d,w]

private def coordinateChange {s ε δ : ℝ} (hs : 0 < s)
    (he : ε=1 ∨ ε= -1) (hf : δ=1 ∨ δ= -1) : (ℝ × ℝ) ≃ₗ[ℝ] (ℝ × ℝ) where
  toFun z := (ε*(z.1/s), δ*(z.2/s))
  invFun z := (s*(ε*z.1), s*(δ*z.2))
  left_inv z := by
    rcases he with rfl | rfl <;> rcases hf with rfl | rfl <;>
      simp [mul_div_cancel₀ _ hs.ne']
  right_inv z := by
    rcases he with rfl | rfl <;> rcases hf with rfl | rfl <;>
      simp [neg_div, mul_div_cancel_left₀ _ hs.ne']
  map_add' z w := by simp [add_div, mul_add]
  map_smul' t z := by
    ext <;> simp <;> ring

/-- Coverage of every ordered physical configuration by the rational charts.
The same linear equivalence works simultaneously for all parameter pairs. -/
theorem to_cubics {p q : Frame} (ho : Obtuse p q) {s t : ℝ}
    (hs : 0 < s) (ht : 0 < t) (hle : t ≤ s) :
    ∃ a n h b d W : ℝ, a = angle p q ∧ n = normal p q ∧ h = t/s ∧
      0 < a ∧ a < 1 ∧ 0 < n ∧ n^2 = 1-a^2 ∧ h ∈ Set.Ioc (0 : ℝ) 1 ∧
      (∃ u ∈ Set.Icc (0 : ℝ) 1, ∃ v ∈ Set.Icc (0 : ℝ) 1, ∃ σ : ℝ,
        (σ=1 ∨ σ= -1) ∧ b = C u ∧ d = C u*C v + σ*S u*S v ∧ W = C v - (1-a)*b*d) ∧
      ∃ T : (ℝ × ℝ) ≃ₗ[ℝ] (ℝ × ℝ), ∀ z : ℝ × ℝ,
        stationary p q s t z.1 z.2 ↔
          F a n h b d W (T z).1 (T z).2 = 0 ∧ G a n h b d W (T z).1 (T z).2 = 0 := by
  obtain ⟨ha,ha',hn,hn'⟩ := angle_bounds ho
  obtain ⟨hu,hb,hd,hw⟩ := coeffs ho
  obtain ⟨hb₁,hd₁,hrel⟩ := orientation hu hb hd hw hn hn'
  obtain ⟨ε,δ,he,hf,hchart⟩ := chart_exists hb₁ hd₁ hrel
  refine ⟨angle p q, normal p q, t/s, ε*bCoeff p q, δ*dCoeff p q, ε*δ*wCoeff p q,
    rfl,rfl,rfl,ha,ha',hn,hn',⟨div_pos ht hs,(div_le_one hs).mpr hle⟩,hchart,
    coordinateChange hs he hf,?_⟩
  intro z
  rw [(normalize p q hs ht hle z.1 z.2).2, stationary_iff ho]
  obtain ⟨h₁,h₂⟩ := reverse_axes he hf (angle p q) (normal p q) (t/s)
    (bCoeff p q) (dCoeff p q) (wCoeff p q) (z.1/s) (z.2/s)
  have he' : ε ≠ 0 := by rcases he with rfl | rfl <;> norm_num
  have hf' : δ ≠ 0 := by rcases hf with rfl | rfl <;> norm_num
  simp [coordinateChange,h₁,h₂,he',hf']

#print axioms FivePairs.Geometry.parametrization
#print axioms FivePairs.Geometry.to_cubics
#print axioms FivePairs.Geometry.symmetric_stationary

/-! Coverage of the rescaled corner of Section 5. -/

def B₀ : ℝ := 1 / Real.sqrt 2

theorem B₀_props : 0 < B₀ ∧ B₀^2 = 1/2 := by
  unfold B₀
  exact ⟨by positivity, by rw [div_pow, one_pow, Real.sq_sqrt (by norm_num)]⟩

theorem C_antitone {u v : ℝ} (hu : 0 ≤ u) (hv : u ≤ v) : C v ≤ C u := by
  apply (div_le_div_iff₀ (by positivity : 0 < 1+v^2) (by positivity : 0 < 1+u^2)).mpr
  nlinarith [mul_nonneg hu (sub_nonneg.mpr hv)]

theorem corner_width {u : ℝ} (hu : u ∈ Set.Icc (3/8 : ℝ) (7/16)) :
    |C u - B₀| ≤ 1/16 := by
  have hb := B₀_props
  have lo : 0.70 ≤ B₀ := by nlinarith [hb.1, hb.2]
  have hi : B₀ ≤ 0.71 := by nlinarith [hb.2]
  have h1 := C_antitone (by norm_num) hu.1
  have h2 := C_antitone (by linarith only [hu.1]) hu.2
  norm_num [C] at h1 h2
  unfold C
  exact abs_le.mpr ⟨by linarith, by linarith⟩

def Rescaled (a h b : ℝ) : Prop :=
  ∃ R A H E : ℝ, 0 < R ∧ A ∈ Set.Icc (0 : ℝ) 1 ∧ H ∈ Set.Icc (0 : ℝ) 1 ∧
    E ∈ Set.Icc (-1 : ℝ) 1 ∧ a = R*A ∧ h = R*H ∧ b = B₀+R*E ∧
    (((A = 1 ∨ H = 1) ∧ R ≤ 1/32) ∨ ((E = 1 ∨ E = -1) ∧ R ≤ 1/16))

/-- Every physical point of the exceptional box lands on at least one
of the four rescaled faces, including intersections of the faces. -/
theorem corner_faces {a h u : ℝ} (ha : a ∈ Set.Ioc (0 : ℝ) (1/32))
    (hh : h ∈ Set.Ioc (0 : ℝ) (1/32)) (hu : u ∈ Set.Icc (3/8 : ℝ) (7/16)) :
    Rescaled a h (C u) := by
  let q := C u-B₀
  let R := max (max a h) |q|
  have ha' : a ≤ R := (le_max_left a h).trans (le_max_left _ _)
  have hh' : h ≤ R := (le_max_right a h).trans (le_max_left _ _)
  have hq : |q| ≤ R := le_max_right _ _
  have hr := lt_of_lt_of_le ha.1 ha'
  have hE : q/R ∈ Set.Icc (-1 : ℝ) 1 := by
    change -1 ≤ q/R ∧ q/R ≤ 1
    rw [le_div_iff₀ hr, div_le_iff₀ hr]
    constructor <;> linarith only [(abs_le.mp hq).1, (abs_le.mp hq).2]
  refine ⟨R,a/R,h/R,q/R,hr,⟨div_nonneg ha.1.le hr.le,(div_le_one hr).mpr ha'⟩,
    ⟨div_nonneg hh.1.le hr.le,(div_le_one hr).mpr hh'⟩, hE,
    (mul_div_cancel₀ _ hr.ne').symm,(mul_div_cancel₀ _ hr.ne').symm,?_,?_⟩
  · rw [mul_div_cancel₀ _ hr.ne']
    unfold q
    ring
  rcases le_total |q| (max a h) with h₁ | h₁
  · have he : R = max a h := max_eq_left h₁
    refine Or.inl ⟨?_, he.trans_le (max_le ha.2 hh.2)⟩
    rcases le_total h a with h₂ | h₂
    · exact Or.inl ((div_eq_one_iff_eq hr.ne').mpr (he.trans (max_eq_left h₂)).symm)
    · exact Or.inr ((div_eq_one_iff_eq hr.ne').mpr (he.trans (max_eq_right h₂)).symm)
  · have he : R = |q| := max_eq_right h₁
    refine Or.inr ⟨?_, he.trans_le (corner_width hu)⟩
    rcases le_total 0 q with h₂ | h₂
    · exact Or.inl ((div_eq_one_iff_eq hr.ne').mpr (he.trans (abs_of_nonneg h₂)).symm)
    · exact Or.inr ((div_eq_iff hr.ne').mpr (by linarith only [he.trans (abs_of_nonpos h₂)]))

/-! Bounds on the angular variables used in the near-opposition argument. -/

private theorem abs_overlap {b d r : ℝ} (hb : b^2 ≤ 1) (hd : d^2 ≤ 1)
    (he : (r-b*d)^2 = (1-b^2)*(1-d^2)) : |r| ≤ 1 := by
  have hk : 2 * |r-b*d| ≤ 2-b^2-d^2 := by
    have hsq : (2 * |r-b*d|)^2 ≤ (2-b^2-d^2)^2 := by
      rw [mul_pow, sq_abs]
      linarith only [sq_nonneg (b^2-d^2), he]
    nlinarith only [hsq, show 0 ≤ 2-b^2-d^2 by linarith]
  exact abs_le.mpr ⟨by linarith only [hk, neg_abs_le (r-b*d), sq_nonneg (b+d)],
    by linarith only [hk, le_abs_self (r-b*d), sq_nonneg (b-d)]⟩

theorem axis_bounds {a b d W : ℝ} (ha : a < 1) (hb : b^2 ≤ 1) (hd : d^2 ≤ 1)
    (ho : (W-a*b*d)^2 = (1-b^2)*(1-d^2)) :
    1 - |W| - (1-a) ≤ b^2+d^2 ∧ b^2+d^2 ≤ 1 + |W| + (1-a) := by
  let r := W + (1-a)*b*d
  have he : (r-b*d)^2 = (1-b^2)*(1-d^2) := by unfold r; linarith only [ho]
  have h1 := abs_overlap hb hd (r := 2*b*d-r) (by linarith only [he])
  have h2 : b^2+d^2-1 = r*(2*b*d-r) := by linarith only [he]
  have h3 : |b^2+d^2-1| ≤ |r| := by
    rw [h2, abs_mul]
    exact mul_le_of_le_one_right (abs_nonneg r) h1
  have h4 : |b*d| ≤ 1 :=
    abs_le.mpr ⟨by linarith only [hb, hd, sq_nonneg (b+d)],
      by linarith only [hb, hd, sq_nonneg (b-d)]⟩
  have h5 : |r| ≤ |W| + (1-a) := by
    unfold r
    apply (abs_add_le _ _).trans
    apply add_le_add_right
    rw [mul_assoc, abs_mul, abs_of_nonneg (sub_nonneg.mpr ha.le)]
    exact mul_le_of_le_one_right (sub_nonneg.mpr ha.le) h4
  have h6 := abs_le.mp (h3.trans h5)
  exact ⟨by linarith only [h6.1], by linarith only [h6.2]⟩

#print axioms FivePairs.Geometry.corner_faces
#print axioms FivePairs.Geometry.axis_bounds

end FivePairs.Geometry
