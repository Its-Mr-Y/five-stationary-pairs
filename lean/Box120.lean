module

public import Neighborhood

@[expose] public section

/-!
# An explicit six-dimensional box verified with rational error bounds

The inputs are varied independently by up to one millionth about the worked
120° case. Polynomial multiplication is controlled by testing its action on
all coefficient sequences of bounded size, avoiding expansion of the entire
multivariate determinant. Every inequality is over the reals.
-/

noncomputable section
namespace FivePairs.Box120

open Polynomial

def radius : ℝ := 1/1000000

theorem radius_pos : 0 < radius := by norm_num [radius]

/-- Uniform bound on the coefficients of a polynomial. -/
def bounded (p : ℝ[X]) (M : ℝ) := ∀ i : ℕ, |p.coeff i| ≤ M

/-- Bound on the operator of multiplication by p. -/
def majorant (p : ℝ[X]) (M : ℝ) : Prop :=
  0 ≤ M ∧ ∀ (q : ℝ[X]) (r : ℝ), 0 ≤ r → bounded q r → bounded (p*q) (M*r)

namespace majorant
variable {p q : ℝ[X]} {M N : ℝ}

theorem mono (hp : majorant p M) (h : M ≤ N) : majorant p N :=
  ⟨hp.1.trans h,fun r R hR hr i =>
    (hp.2 r R hR hr i).trans (mul_le_mul_of_nonneg_right h hR)⟩

theorem con {a : ℝ} (ha : |a| ≤ M) : majorant (C a) M := by
  refine ⟨(abs_nonneg a).trans ha,?_⟩
  intro p r _ hp i
  rw [coeff_C_mul,abs_mul]
  exact mul_le_mul ha (hp i) (abs_nonneg _) ((abs_nonneg _).trans ha)

theorem var : majorant X 1 := by
  refine ⟨zero_le_one,?_⟩
  intro p r h hp i
  cases i with
  | zero => simpa using h
  | succ i => simpa using hp i

theorem mul (hp : majorant p M) (hq : majorant q N) : majorant (p*q) (M*N) := by
  refine ⟨mul_nonneg hp.1 hq.1,?_⟩
  intro r R h hr
  rw [mul_assoc,mul_assoc]
  exact hp.2 _ _ (mul_nonneg hq.1 h) (hq.2 _ _ h hr)

theorem add (hp : majorant p M) (hq : majorant q N) : majorant (p+q) (M+N) := by
  refine ⟨add_nonneg hp.1 hq.1,?_⟩
  intro r R h hr i
  rw [add_mul,add_mul,coeff_add]
  exact (abs_add_le _ _).trans (add_le_add (hp.2 _ _ h hr i) (hq.2 _ _ h hr i))

theorem neg (hp : majorant p M) : majorant (-p) M := by
  refine ⟨hp.1,?_⟩
  intro r R h hr i
  rw [neg_mul,coeff_neg,abs_neg]
  exact hp.2 _ _ h hr i

theorem sub (hp : majorant p M) (hq : majorant q N) : majorant (p-q) (M+N) := by
  rw [sub_eq_add_neg]
  exact hp.add hq.neg

theorem coeff (hp : majorant p M) : bounded p M := by
  have hu : bounded 1 1 := by intro i; rw [coeff_one]; split <;> norm_num
  simpa using hp.2 1 1 zero_le_one hu

end majorant

/-- A simultaneous magnitude and first-difference estimate for scalar inputs. -/
structure R (a b M E : ℝ) : Prop where
  left : |a| ≤ M
  right : |b| ≤ M
  diff : |a-b| ≤ E*radius

/-- The corresponding estimate for multiplication operators. -/
structure P (p q : ℝ[X]) (M E : ℝ) : Prop where
  left : majorant p M
  right : majorant q M
  diff : majorant (p-q) (E*radius)

namespace R
variable {a b c d M N E D : ℝ}

theorem static (a : ℝ) : R a a |a| 0 := ⟨le_rfl,le_rfl,by simp⟩

theorem neg (p : R a b M E) : R (-a) (-b) M E := by
  exact ⟨by simpa using p.left,by simpa using p.right,by rw [neg_sub_neg,abs_sub_comm]; exact p.diff⟩

theorem add (p : R a b M E) (q : R c d N D) : R (a+c) (b+d) (M+N) (E+D) := by
  refine ⟨(abs_add_le _ _).trans (add_le_add p.left q.left),
    (abs_add_le _ _).trans (add_le_add p.right q.right),?_⟩
  rw [add_sub_add_comm, add_mul]
  exact (abs_add_le _ _).trans (add_le_add p.diff q.diff)

theorem sub (p : R a b M E) (q : R c d N D) : R (a-c) (b-d) (M+N) (E+D) := by
  rw [sub_eq_add_neg,sub_eq_add_neg]
  exact p.add q.neg

theorem mul (p : R a b M E) (q : R c d N D) : R (a*c) (b*d) (M*N) (E*N+M*D) := by
  have hm := (abs_nonneg a).trans p.left
  refine ⟨by rw [abs_mul]; exact mul_le_mul p.left q.left (abs_nonneg _) hm,
    by rw [abs_mul]; exact mul_le_mul p.right q.right (abs_nonneg _) hm,?_⟩
  rw [show a*c-b*d = (a-b)*c+b*(c-d) by ring]
  apply (abs_add_le _ _).trans
  rw [abs_mul,abs_mul,show (E*N+M*D)*radius = E*radius*N+M*(D*radius) by ring]
  exact add_le_add (mul_le_mul p.diff q.left (abs_nonneg _) ((abs_nonneg _).trans p.diff))
    (mul_le_mul p.right q.diff (abs_nonneg _) hm)

theorem sq (p : R a b M E) : R (a^2) (b^2) (M*M) (E*M+M*E) := by
  rw [pow_two,pow_two]
  exact p.mul p

theorem fourth (p : R a b M E) :
    R (a^4) (b^4) (M*M*(M*M)) ((E*M+M*E)*(M*M)+(M*M)*(E*M+M*E)) := by
  rw [show a^4 = (a^2)^2 by ring, show b^4 = (b^2)^2 by ring]
  exact p.sq.sq

theorem poly (p : R a b M E) : P (C a) (C b) M E := by
  exact ⟨majorant.con p.left, majorant.con p.right,by rw [← map_sub]; exact majorant.con p.diff⟩

end R

namespace P
variable {p q u v : ℝ[X]} {M N E D : ℝ}

theorem weaken (p₁ : P p q M E) (hm : M ≤ N) (he : E ≤ D) : P p q N D :=
  ⟨p₁.left.mono hm,p₁.right.mono hm,p₁.diff.mono (mul_le_mul_of_nonneg_right he radius_pos.le)⟩

theorem var : P X X 1 0 :=
  ⟨majorant.var,majorant.var,by simp; simpa using majorant.con (a := 0) (by norm_num : |(0:ℝ)| ≤ 0)⟩

theorem add (p₁ : P p q M E) (p₂ : P u v N D) : P (p+u) (q+v) (M+N) (E+D) := by
  refine ⟨p₁.left.add p₂.left,p₁.right.add p₂.right,?_⟩
  rw [add_sub_add_comm,add_mul]
  exact p₁.diff.add p₂.diff

theorem sub (p₁ : P p q M E) (p₂ : P u v N D) : P (p-u) (q-v) (M+N) (E+D) := by
  refine ⟨p₁.left.sub p₂.left,p₁.right.sub p₂.right,?_⟩
  rw [show p-u-(q-v) = p-q-(u-v) by ring,add_mul]
  exact p₁.diff.sub p₂.diff

theorem mul (p₁ : P p q M E) (p₂ : P u v N D) : P (p*u) (q*v) (M*N) (E*N+M*D) := by
  refine ⟨p₁.left.mul p₂.left,p₁.right.mul p₂.right,?_⟩
  rw [show p*u-q*v = (p-q)*u+q*(u-v) by ring,
      show (E*N+M*D)*radius = E*radius*N+M*(D*radius) by ring]
  exact (p₁.diff.mul p₂.left).add (p₁.right.mul p₂.diff)

theorem X2 : P (X^2) (X^2) 1 0 := by simpa [pow_two] using var.mul var

theorem X3 : P (X^3) (X^3) 1 0 := by simpa [pow_succ] using X2.mul var

end P


def n₀ : ℝ := Real.sqrt 3/2

structure Inside (a n h b d w : ℝ) : Prop where
  angle : |a - 1/2| ≤ radius
  normal : |n - n₀| ≤ radius
  periapsis : |h - 1/2| ≤ radius
  first : |b - 1| ≤ radius
  second : |d| ≤ radius
  transverse : |w| ≤ radius

variable {a n h b d w : ℝ}

private theorem input {x y m : ℝ} (hx : |x-y| ≤ radius) (hy : |y|+radius ≤ m) :
    R x y m 1 := by
  have h₁ := (abs_add_le (x-y) y).trans (add_le_add_left hx |y|)
  rw [sub_add_cancel] at h₁
  exact ⟨by linarith only [h₁,hy], by linarith only [hy,radius_pos],by simpa using hx⟩

theorem inputs (H : Inside a n h b d w) :
    R a (1/2) 0.51 1 ∧ R n n₀ 0.87 1 ∧ R h (1/2) 0.51 1 ∧ R b 1 1.01 1 ∧
    R d 0 0.01 1 ∧ R w 0 0.01 1 := by
  have h₀ : |n₀| + radius ≤ 0.87 := by
    have hh : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
    unfold n₀ radius
    rw [abs_of_pos (by positivity)]
    nlinarith only [hh]
  exact ⟨input H.angle (by norm_num [radius]),input H.normal h₀,
    input H.periapsis (by norm_num [radius]),input H.first (by norm_num [radius]),
    input (by simpa using H.second) (by norm_num [radius]),
    input (by simpa using H.transverse) (by norm_num [radius])⟩

private theorem factor (ha : R a (1/2) 0.51 1) :
    R (-(1-a^2)^2)⁻¹ (-(1-(1/2)^2)^2)⁻¹ 2 12 := by
  let l := -(1-a^2)^2
  let r : ℝ := -(1-(1/2)^2)^2
  have hl : |l⁻¹| ≤ 2 := by
    have hlow : 0.73 ≤ 1-a^2 := by
      have h := abs_le.mp ha.left
      nlinarith [h.1,h.2]
    have hh : (1/2 : ℝ) ≤ (1-a^2)^2 := by nlinarith
    unfold l
    rw [abs_inv,abs_neg,abs_of_nonneg (sq_nonneg _), inv_eq_one_div,
      div_le_iff₀ (by linarith : 0 < (1-a^2)^2)]
    linarith
  have hr : |r⁻¹| ≤ 2 := by norm_num [r]
  have hd : |l-r| ≤ 3*radius := by
    apply ((((R.static 1).sub ha.sq).sq.neg).diff).trans
    norm_num [radius]
  have hx : l ≠ 0 := by
    have h := abs_le.mp ha.left
    have hlow : 0 < 1-a^2 := by nlinarith [h.1,h.2]
    unfold l
    exact neg_ne_zero.mpr (pow_ne_zero 2 hlow.ne')
  have hy : r ≠ 0 := by norm_num [r]
  refine ⟨hl,hr,?_⟩
  change |l⁻¹-r⁻¹| ≤ _
  rw [show l⁻¹-r⁻¹ = (r-l)*(l⁻¹*r⁻¹) by field_simp,
    abs_mul,abs_sub_comm,abs_mul]
  have hh := mul_le_mul hd (mul_le_mul hl hr (abs_nonneg _) (by norm_num))
    (mul_nonneg (abs_nonneg _) (abs_nonneg _)) (by have := radius_pos; positivity)
  linarith only [hh]

set_option maxHeartbeats 1200000 in
private theorem rows (H : Inside a n h b d w) :
    let f := Slope.first a n h b d w (1/2)
    let g := Slope.second a n h b d w (1/2)
    let f' := Slope.first (1/2) n₀ (1/2) 1 0 0 (1/2)
    let g' := Slope.second (1/2) n₀ (1/2) 1 0 0 (1/2)
    P (f 0) (f' 0) 2.01 4 ∧ P (f 1) (f' 1) 1.95 2.9 ∧
    P (f 2) (f' 2) 2.03 3.92 ∧ P (f 3) (f' 3) 0.38 0.5 ∧
    P (g 0) (g' 0) 0.015 1.52 ∧ P (g 1) (g' 1) 2.63 9.71 ∧
    P (g 2) (g' 2) 1.28 3.62 ∧ P (g 3) (g' 3) 1.13 0.25 := by
  obtain ⟨u,v,t,z,j,r⟩ := inputs H
  have k := R.static (1/2)
  have one := R.static 1
  have two := R.static 2
  have three := R.static 3
  have m := one.sub (u.mul t.sq)
  have f₀ := (P.X3.add (((v.sq.mul m).poly).mul P.var)).sub
    (((v.fourth.mul t.sq).mul z).poly)
  have f₁ := ((((three.neg.mul k).poly).mul P.X2).add
    (((((two.mul v.sq).mul t).mul j).poly).mul P.var)).sub
    ((v.sq.mul ((((two.mul t).mul r).add (k.mul m)))).poly)
  have f₂ := (((((three.mul k.sq).add u).poly).mul P.var)).add
    (v.sq.mul (z.sub (((two.mul k).mul t).mul j))).poly
  have f₃ := (k.neg.mul (k.sq.add u)).poly
  have g₀ := (((((v.sq.mul t).mul j).poly).mul P.X2).sub
    (((((two.mul v.sq).mul t).mul r).poly).mul P.var)).sub
    (((v.fourth.mul t).mul j).poly)
  have g₁ := ((u.poly.mul P.X2).add
    (((v.sq.mul ((two.mul z).sub (((two.mul k).mul t).mul j))).poly).mul P.var)).add
    (v.sq.mul ((t.sq.sub u).add (((two.mul t).mul k).mul r))).poly
  have g₂ := (((((two.neg.mul k).mul u).poly).mul P.var)).add
    (v.sq.mul (((t.mul j).mul k.sq).sub ((two.mul k).mul z))).poly
  have g₃ := (one.add (u.mul k.sq)).poly
  refine ⟨f₀.weaken ?_ ?_,f₁.weaken ?_ ?_,f₂.weaken ?_ ?_,f₃.weaken ?_ ?_,
    g₀.weaken ?_ ?_,g₁.weaken ?_ ?_,g₂.weaken ?_ ?_,g₃.weaken ?_ ?_⟩ <;> norm_num


set_option maxHeartbeats 1500000 in
theorem bounds (H : Inside a n h b d w) :
    P (Slope.Q a n h b d w (1/2)) Example120.coefficients 630 12000 := by
  have hn : n₀^2 = 3/4 := by
    unfold n₀
    rw [div_pow,Real.sq_sqrt (by norm_num)]
    norm_num
  rw [← Example120.projected hn]
  obtain ⟨f₀,f₁,f₂,f₃,g₀,g₁,g₂,g₃⟩ := rows H
  have A := (f₀.mul g₁).sub (g₀.mul f₁)
  have B := (f₀.mul g₂).sub (g₀.mul f₂)
  have D := (f₀.mul g₃).sub (g₀.mul f₃)
  have E := ((f₁.mul g₂).sub (g₁.mul f₂)).add D
  have F := (f₁.mul g₃).sub (g₁.mul f₃)
  have G := (f₂.mul g₃).sub (g₂.mul f₃)
  have det := ((((((A.mul E).mul G).sub ((A.mul F).mul F)).sub ((B.mul B).mul G)).add
    ((B.mul F).mul D)).add ((D.mul B).mul F)).sub ((D.mul E).mul D)
  have scaled := (factor (inputs H).1).poly.mul det
  unfold Slope.Q Slope.elim
  rw [Matrix.det_fin_three,Matrix.det_fin_three]
  exact scaled.weaken (by norm_num) (by norm_num)

theorem robust {A B C D E : ℝ} (ha : |A - (-3)| ≤ 3/250)
    (hb : |B - 175/64| ≤ 3/250) (hc : |C - 39/64| ≤ 3/250)
    (hd : |D - 5817/4096| ≤ 3/250) (he : |E - 351/256| ≤ 3/250) :
    Neighborhood.passes A B C D E := by
  simp only [abs_le] at ha hb hc hd he
  unfold Neighborhood.passes Neighborhood.positive5 Neighborhood.positive4
  repeat' first | apply And.intro | linarith

theorem certified (H : Inside a n h b d w) : Slope.signTest (Slope.Q a n h b d w (1/2)) := by
  have h (i : ℕ) :
      |(Slope.Q a n h b d w (1/2)).coeff i - Example120.coefficients.coeff i| ≤ 3/250 := by
    have hh := (bounds H).diff.coeff i
    rw [coeff_sub] at hh
    exact hh.trans (by norm_num [radius])
  apply Neighborhood.sufficient
  apply robust
  · have := h 8
    norm_num [Example120.coefficients,projection,coeff_X_pow,coeff_C_mul,coeff_X,coeff_C] at this
    simpa using this
  · have := h 7
    norm_num [Example120.coefficients,projection,coeff_X_pow,coeff_C_mul,coeff_X,coeff_C] at this
    simpa using this
  · have := h 6
    norm_num [Example120.coefficients,projection,coeff_X_pow,coeff_C_mul,coeff_X,coeff_C] at this
    simpa using this
  · have := h 5
    norm_num [Example120.coefficients,projection,coeff_X_pow,coeff_C_mul,coeff_X,coeff_C] at this
    simpa using this
  · have := h 4
    norm_num [Example120.coefficients,projection,coeff_X_pow,coeff_C_mul,coeff_X,coeff_C] at this
    simpa using this

/-- The sum of the local complex lengths at real points is at most five
throughout this explicit, independently varying six-parameter box. -/
theorem five (H : Inside a n h b d w) {ι : Type} [Fintype ι]
    (x y : ι → ℝ) (hinj : Function.Injective fun i => (x i,y i)) :
    ∑ i, LocalLength.lengthAt ⟨a,n,h,b,d,w⟩ (x i) (y i) ≤ 5 := by
  have ha := abs_le.mp H.angle
  have hn := abs_le.mp H.normal
  have hs : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have hr : 0 < Real.sqrt 3 := by positivity
  unfold radius at ha hn
  unfold n₀ at hn
  have hn' : 0 < n := by nlinarith only [hn.1,hs,hr]
  exact LocalLength.five ⟨a,n,h,b,d,w⟩ (show 0 < a by linarith) (show a < 1 by linarith)
    hn' (1/2) (certified H) x y hinj

#print axioms FivePairs.Box120.certified
#print axioms FivePairs.Box120.five

end FivePairs.Box120
