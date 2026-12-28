module

public import Realization

@[expose] public section

/-!
# A complete three-pair case at all obtuse angles

Suppose both transverse directions lie on the common normal to the axes.
Thus b = d = 0 and W = ±1. Away from the origin write the two equations
as Ax = 2hWy and By = 2hWx. Then AB = 4h². A strict increase in A
would require a simultaneous increase in x² and decrease in y², contrary
to the first equation. Existence follows from a single polynomial sign change.
-/

noncomputable section
namespace FivePairs.Axial
open FivePairs.Geometry

def A (a h x y : ℝ) := x^2 + a*y^2 + 1 - a*h^2
def B (a h x y : ℝ) := y^2 + a*x^2 + h^2 - a

def Root (a h W x y : ℝ) : Prop :=
  A a h x y*x = 2*h*W*y ∧ B a h x y*y = 2*h*W*x

theorem root_iff (a h W x y : ℝ) :
    Root a h W x y ↔ F a 1 h 0 0 W x y = 0 ∧ G a 1 h 0 0 W x y = 0 := by
  have hf : F a 1 h 0 0 W x y = A a h x y*x - 2*h*W*y := by unfold A F; ring
  have hg : G a 1 h 0 0 W x y = B a h x y*y - 2*h*W*x := by unfold B G; ring
  rw [hf,hg,sub_eq_zero,sub_eq_zero]
  rfl

structure Domain (a h W : ℝ) : Prop where
  ha : 0 < a
  ha' : a < 1
  hh : 0 < h
  hh' : h ≤ 1
  hw : W^2 = 1

variable {a h W x y u v : ℝ} (H : Domain a h W)

include H

theorem coupling : 2*h*W ≠ 0 :=
  mul_ne_zero (mul_ne_zero (by norm_num) H.hh.ne') (by
    intro hw
    have h₁ := H.hw
    rw [hw] at h₁
    norm_num at h₁)

theorem offset_pos : 0 < 1-a*h^2 := by
  have hh : h^2 ≤ 1 := by nlinarith only [H.hh,H.hh']
  linarith only [H.ha', mul_le_mul_of_nonneg_left hh H.ha.le]

theorem positive (x y : ℝ) : 0 < A a h x y := by
  unfold A
  linarith only [offset_pos H, sq_nonneg x, mul_nonneg H.ha.le (sq_nonneg y)]

theorem fixed_product (hr : Root a h W x y) (hx : x ≠ 0) :
    A a h x y * B a h x y = 4*h^2 := by
  apply mul_right_cancel₀ hx
  calc
    _ = B a h x y * (A a h x y*x) := by ring
    _ = 2*h*W * (B a h x y*y) := by rw [hr.1]; ring
    _ = _ := by rw [hr.2]; linarith only [congrArg (fun s : ℝ => 4*h^2*x*s) H.hw]

theorem sq_relation (hr : Root a h W x y) : (A a h x y)^2*x^2 = 4*h^2*y^2 := by
  rw [← mul_pow, hr.1, mul_pow, mul_pow (2*h) W, H.hw]
  ring

private theorem no_increase (hr : Root a h W x y) (hx : x ≠ 0)
    (hs : Root a h W u v) (hu : u ≠ 0) : ¬A a h x y < A a h u v := by
  intro ha
  have hp := fixed_product H hr hx
  have hq := fixed_product H hs hu
  have hh := H.hh
  have hb : 0 < B a h x y := pos_of_mul_pos_right (by rw [hp]; positivity) (positive H x y).le
  have hb' : B a h u v < B a h x y := by
    apply lt_of_mul_lt_mul_left _ (positive H u v).le
    rw [hq, ← hp]
    exact mul_lt_mul_of_pos_right ha hb
  have h1 := mul_pos H.ha (sub_pos.mpr hb')
  have h2 := mul_pos H.ha (sub_pos.mpr ha)
  have h3 : 0 < 1-a^2 := by nlinarith only [H.ha,H.ha']
  have hx' : x^2 < u^2 := by
    apply sub_pos.mp
    apply pos_of_mul_pos_right _ h3.le
    simp only [A,B] at ha h1
    linarith only [ha,h1]
  have hy' : v^2 < y^2 := by
    apply sub_pos.mp
    apply pos_of_mul_pos_right _ h3.le
    simp only [A,B] at hb' h2
    linarith only [hb',h2]
  have h4 := mul_lt_mul_of_pos_left hy' (show 0 < 4*h^2 by positivity)
  rw [← sq_relation H hs, ← sq_relation H hr] at h4
  have h5 : A a h x y ^ 2 ≤ A a h u v ^ 2 := by nlinarith only [ha,positive H x y]
  exact h4.not_ge (mul_le_mul h5 hx'.le (sq_nonneg _) (sq_nonneg _))

theorem unique_up_to_sign (hr : Root a h W x y) (hx : x ≠ 0)
    (hs : Root a h W u v) (hu : u ≠ 0) :
    (u=x ∧ v=y) ∨ (u= -x ∧ v= -y) := by
  have he : A a h x y = A a h u v := le_antisymm
    (le_of_not_gt (no_increase H hs hu hr hx)) (le_of_not_gt (no_increase H hr hx hs hu))
  have hb : B a h x y = B a h u v := by
    apply mul_left_cancel₀ (positive H x y).ne'
    rw [fixed_product H hr hx, he, fixed_product H hs hu]
  have hu2 : u^2 = x^2 := by
    apply mul_left_cancel₀ (show 1-a^2 ≠ 0 from
      (show 0 < 1-a^2 by nlinarith only [H.ha,H.ha']).ne')
    have hb' := congrArg (fun z : ℝ => a*z) hb
    simp only [A,B] at he hb'
    linarith only [he,hb']
  have hs' := hs.1
  rw [← he] at hs'
  rcases sq_eq_sq_iff_eq_or_eq_neg.mp hu2 with h | h
  · refine Or.inl ⟨h,mul_left_cancel₀ (coupling H) ?_⟩
    rw [← hs',h,hr.1]
  · refine Or.inr ⟨h,mul_left_cancel₀ (coupling H) ?_⟩
    rw [← hs',h,mul_neg,hr.1,mul_neg]

theorem center_sign : (1-a*h^2)*(h^2-a)-4*h^2 < 0 := by
  have hc : 1-a*h^2 ≤ 1 := by linarith only [mul_nonneg H.ha.le (sq_nonneg h)]
  have h₁ := mul_lt_mul_of_pos_left (show h^2-a < h^2 by linarith only [H.ha]) (offset_pos H)
  linarith only [h₁, mul_le_mul_of_nonneg_right hc (sq_nonneg h),sq_nonneg h]

omit H in
def eliminant (a h r : ℝ) :=
  r*((r^2+4*a*h^2)*(r-(1-a*h^2)) + (4*h^2+a*r^2)*(h^2-a)) - 4*h^2*(4*h^2+a*r^2)

private theorem sign_change :
    eliminant a h (1-a*h^2) < 0 ∧ 0 < eliminant a h 8 := by
  have hh := H.hh
  have ha := H.ha
  constructor
  · unfold eliminant
    have h : 0 < 4*h^2 + a*(1-a*h^2)^2 := by positivity
    linarith only [mul_neg_of_pos_of_neg h (center_sign H)]
  · have h1 : 1-a*h^2 ≤ 1 := by linarith only [mul_nonneg ha.le (sq_nonneg h)]
    have h2 : h^2 ≤ 1 := by nlinarith only [hh,H.hh']
    have h3 : 0 < 4*h^2 + a*8^2 := by positivity
    have h4 : 4*h^2 + a*8^2 ≤ 68 := by linarith only [h2,H.ha']
    have h5 : 64*7 ≤ (8^2+4*a*h^2)*(8-(1-a*h^2)) :=
      mul_le_mul (by linarith only [mul_nonneg ha.le (sq_nonneg h)])
        (by linarith only [h1]) (by norm_num) (by positivity)
    have h6 := mul_le_mul_of_nonneg_left
      (show -1 ≤ h^2-a by linarith only [H.ha',sq_nonneg h]) h3.le
    have h7 := mul_le_mul_of_nonneg_right h2 h3.le
    unfold eliminant
    linarith only [h4,h5,h6,h7]

theorem off_axis_exists : ∃ x y : ℝ, x ≠ 0 ∧ Root a h W x y := by
  have hf : Continuous (eliminant a h) := by unfold eliminant; fun_prop
  obtain ⟨r,hr,he⟩ := intermediate_value_Ioo
    (show 1-a*h^2 ≤ 8 by linarith only [mul_nonneg H.ha.le (sq_nonneg h)])
    hf.continuousOn (show 0 ∈ Set.Ioo (eliminant a h (1-a*h^2)) (eliminant a h 8)
      from sign_change H)
  have hh := H.hh
  have ha := H.ha
  let z := Real.sqrt ((r-(1-a*h^2))/(4*h^2+a*r^2))
  have h₀ : 0 < r-(1-a*h^2) := sub_pos.mpr hr.1
  have hd : 0 < 4*h^2+a*r^2 := by positivity
  have hz : 0 < z := Real.sqrt_pos.mpr (div_pos h₀ hd)
  have hz2 : z^2 * (4*h^2+a*r^2) = r-(1-a*h^2) :=
    (eq_div_iff hd.ne').mp (Real.sq_sqrt (div_pos h₀ hd).le)
  let x := 2*h*z
  let y := W*r*z
  have hx : x ≠ 0 := by unfold x; positivity
  have hx2 : x^2 = 4*h^2*z^2 := by unfold x; ring
  have hy2 : y^2 = r^2*z^2 := by unfold y; rw [mul_pow, mul_pow W, H.hw]; ring
  have hA : A a h x y = r := by
    rw [A,hx2,hy2]
    linarith only [hz2]
  have hB : r*B a h x y = 4*h^2 := by
    rw [B,hx2,hy2]
    apply mul_right_cancel₀ hd.ne'
    unfold eliminant at he
    linarith only [he,congrArg (fun w : ℝ => r*(r^2+4*a*h^2)*w) hz2]
  refine ⟨x,y,hx,?_,?_⟩
  · rw [hA]
    unfold x y
    linarith only [congrArg (fun w : ℝ => 2*h*r*z*w) H.hw]
  · calc
      _ = (r*B a h x y)*W*z := by unfold y; ring
      _ = _ := by rw [hB]; unfold x; ring


omit H in
def det (a h W x y : ℝ) :=
  (A a h x y + 2*x^2)*(B a h x y + 2*y^2) - (2*a*x*y-2*h*W)^2

theorem nonzero_det (hr : Root a h W x y) : det a h W x y ≠ 0 := by
  by_cases hx : x = 0
  · have hy : y = 0 := by
      apply mul_left_cancel₀ (coupling H)
      rw [←hr.1,hx,mul_zero,mul_zero]
    rw [hx,hy]
    have hd : det a h W 0 0 = (1-a*h^2)*(h^2-a)-4*h^2 := by
      unfold det A B
      linarith only [congrArg (fun w : ℝ => 4*h^2*w) H.hw]
    exact hd.trans_ne (center_sign H).ne
  have ha := H.ha
  have hh := H.hh
  have hA := positive H x y
  have hprod := fixed_product H hr hx
  have hB : 0 < B a h x y := pos_of_mul_pos_right (by rw [hprod]; positivity) hA.le
  have hp := mul_pos ha (mul_pos hA (sq_pos_of_ne_zero hx))
  have h1 : 0 < 1-a^2 := by nlinarith only [ha,H.ha']
  apply ne_of_gt
  unfold det
  linarith only [hprod, mul_pos hB (sq_pos_of_ne_zero hx),
    mul_nonneg hA.le (sq_nonneg y), mul_nonneg h1.le (mul_nonneg (sq_nonneg x) (sq_nonneg y)),
    hp, congrArg (fun w : ℝ => a*x*w) hr.1, congrArg (fun w : ℝ => 4*h^2*w) H.hw]

theorem three_roots :
    ∃ pts : Finset (ℝ × ℝ), pts.card = 3 ∧
      (∀ x y, (x,y) ∈ pts ↔ Root a h W x y) ∧
      ∀ z ∈ pts, det a h W z.1 z.2 ≠ 0 := by
  classical
  obtain ⟨x,y,hx,hr⟩ := off_axis_exists H
  let pts : Finset (ℝ × ℝ) := {(0,0),(x,y),(-x,-y)}
  have hm (u v : ℝ) : (u,v) ∈ pts ↔ Root a h W u v := by
    simp only [pts,Finset.mem_insert,Finset.mem_singleton,Prod.mk.injEq]
    constructor
    · rintro (⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩)
      · simp [Root]
      · exact hr
      · simpa [Root,A,B] using hr
    · intro hs
      by_cases hu : u = 0
      · refine Or.inl ⟨hu,mul_left_cancel₀ (coupling H) ?_⟩
        rw [←hs.1,hu,mul_zero,mul_zero]
      exact Or.inr (unique_up_to_sign H hr hx hs hu)
  refine ⟨pts,?_,hm,?_⟩
  · have hne : x ≠ -x := fun h => hx (by linarith)
    simp [pts,Finset.card_insert_of_notMem,hne,hx,hx.symm]
  · rintro ⟨u,v⟩ h
    exact nonzero_det H ((hm u v).mp h)

omit H in
private theorem weighted_derivatives {p q : Frame} (ho : Obtuse p q)
    (ha : angle p q = a) (hw : wCoeff p q = W)
    (hb : bCoeff p q = 0) (hd : dCoeff p q = 0) (h x y : ℝ) :
    firstPartial p q h x y = A a h x y*x - 2*h*W*y ∧
    secondPartial p q h x y = B a h x y*y - 2*h*W*x := by
  obtain ⟨hu,hm,hm',hn⟩ := coeffs ho
  obtain ⟨hf,hg⟩ := derivatives hu hm hm' hn h x y
  rw [firstPartial,secondPartial,hf.deriv,hg.deriv,ha,hb,hd,hw]
  unfold A B F G
  constructor <;> ring

omit H in
theorem actual_det {p q : Frame} (ho : Obtuse p q)
    (ha : angle p q = a) (hw : wCoeff p q = W)
    (hb : bCoeff p q = 0) (hd : dCoeff p q = 0) (h x y : ℝ) :
    hessianDet p q h x y = det a h W x y := by
  have hf (t r : ℝ) := (weighted_derivatives ho ha hw hb hd h t r).1
  have hg (t r : ℝ) := (weighted_derivatives ho ha hw hb hd h t r).2
  have dx := hasDerivAt_id' x
  have dy := hasDerivAt_id' y
  have hfx : HasDerivAt (fun z => A a h z y*z - 2*h*W*y) _ x :=
    (((((dx.pow 2).add_const (a*y^2)).add_const 1).sub_const (a*h^2)).mul dx).sub_const _
  have hfy : HasDerivAt (fun z => A a h x z*x - 2*h*W*z) _ y :=
    ((((((dy.pow 2).const_mul a).const_add (x^2)).add_const 1).sub_const (a*h^2)).mul_const x).sub
      (dy.const_mul (2*h*W))
  have hgx : HasDerivAt (fun z => B a h z y*y - 2*h*W*z) _ x :=
    ((((((dx.pow 2).const_mul a).const_add (y^2)).add_const (h^2)).sub_const a).mul_const y).sub
      (dx.const_mul (2*h*W))
  have hgy : HasDerivAt (fun z => B a h x z*z - 2*h*W*x) _ y :=
    (((((dy.pow 2).add_const (a*x^2)).add_const (h^2)).sub_const a).mul dy).sub_const _
  simp only [hessianDet,hf,hg]
  rw [hfx.deriv,hgy.deriv,hfy.deriv,hgx.deriv]
  simp only [Nat.cast_ofNat,Nat.reduceSub,pow_one,Pi.pow_apply,det,A,B]
  ring

omit H in
/-- For both transverse directions on the common normal, the full obtuse
range has exactly three real stationary pairs, each nondegenerate. -/
theorem three_stationary {p q : Frame} (ho : Obtuse p q) (hb : bCoeff p q = 0)
    (hd : dCoeff p q = 0) (hh : 0 < h) (hh' : h ≤ 1) :
    (∃ pts : Finset (ℝ × ℝ), pts.card = 3 ∧ ∀ x y, (x,y) ∈ pts ↔ stationary p q 1 h x y) ∧
    ∀ x y, stationary p q 1 h x y → hessianDet p q h x y ≠ 0 := by
  obtain ⟨ha,ha',hn,hn'⟩ := angle_bounds ho
  obtain ⟨hu,hm,hm',hw⟩ := coeffs ho
  have he := (orientation hu hm hm' hw hn hn').2.2
  have H : Domain (angle p q) h (wCoeff p q) :=
    ⟨ha,ha',hh,hh',by simpa [hb,hd] using he⟩
  have sh (x y : ℝ) : stationary p q 1 h x y ↔ Root (angle p q) h (wCoeff p q) x y := by
    rw [stationary_iff ho,root_iff]
    simp [hb,hd,F,G]
  obtain ⟨pts,hc,hm,_⟩ := three_roots H
  refine ⟨⟨pts,hc,fun x y => (hm x y).trans (sh x y).symm⟩,?_⟩
  intro x y hstat
  rw [actual_det ho rfl rfl hb hd]
  exact nonzero_det H ((sh x y).mp hstat)


def pairAt (p q : Frame) (s t : ℝ) (u v : Space) : Prop :=
  ∃ x y : ℝ, point p s x = u ∧ point q t y = v ∧ stationary p q s t x y

omit H in
private theorem ordered_three {p q : Frame} (ho : Obtuse p q)
    (hb : bCoeff p q = 0) (hd : dCoeff p q = 0)
    {s t : ℝ} (hs : 0 < s) (ht : 0 < t) (hle : t ≤ s) :
    ∃ pts : Finset (Space × Space), pts.card = 3 ∧
      ∀ u v, (u,v) ∈ pts ↔ pairAt p q s t u v := by
  obtain ⟨pts,hc,hm⟩ := (three_stationary ho hb hd (div_pos ht hs)
    ((div_le_one hs).mpr hle)).1
  let φ : (ℝ × ℝ) ↪ Space × Space :=
    ⟨fun z => (point p s (s*z.1), point q t (s*z.2)), by
      intro w z hw
      apply Prod.ext
      · exact mul_left_cancel₀ hs.ne' (point_injective p hs (congrArg Prod.fst hw))
      · exact mul_left_cancel₀ hs.ne' (point_injective q ht (congrArg Prod.snd hw))⟩
  refine ⟨pts.map φ, by rw [Finset.card_map,hc],?_⟩
  intro u v
  rw [Finset.mem_map]
  constructor
  · rintro ⟨⟨x,y⟩,hmem,he⟩
    refine ⟨s*x,s*y,congrArg Prod.fst he,congrArg Prod.snd he,?_⟩
    simpa only [mul_div_cancel₀ _ hs.ne'] using
      (stationary_rescale p q hs (t/s) x y).mpr ((hm x y).mp hmem)
  · rintro ⟨x,y,rfl,rfl,hstat⟩
    refine ⟨(x/s,y/s),(hm _ _).mpr ((normalize p q hs ht hle x y).2.mp hstat),?_⟩
    change (point p s (s*(x/s)),point q t (s*(y/s))) = _
    rw [mul_div_cancel₀ _ hs.ne',mul_div_cancel₀ _ hs.ne']

omit H in
/-- Exactly three ordered point pairs, allowing arbitrary positive scales
and both orderings of the periapsis distances. -/
theorem three_pairs {p q : Frame} (ho : Obtuse p q)
    (hb : dot p.m q.u = 0) (hd : dot p.u q.m = 0)
    {s t : ℝ} (hs : 0 < s) (ht : 0 < t) :
    ∃ pts : Finset (Space × Space), pts.card = 3 ∧
      ∀ u v, (u,v) ∈ pts ↔ pairAt p q s t u v := by
  rcases le_total t s with h | h
  · exact ordered_three ho (by simp [bCoeff,hb]) (by simp [dCoeff,hd]) hs ht h
  have ho' : Obtuse q p := by unfold Obtuse; rw [symm]; exact ho
  have hb' : bCoeff q p = 0 := by rw [bCoeff,symm,hd,zero_div]
  have hd' : dCoeff q p = 0 := by rw [dCoeff,symm,hb,zero_div]
  obtain ⟨pts,hc,hm⟩ := ordered_three ho' hb' hd' ht hs h
  refine ⟨pts.map (Equiv.prodComm Space Space).toEmbedding,by rw [Finset.card_map,hc],?_⟩
  intro u v
  rw [Finset.mem_map]
  constructor
  · rintro ⟨⟨w,z⟩,hmem,he⟩
    obtain ⟨y,x,rfl,rfl,hstat⟩ := (hm w z).mp hmem
    exact ⟨x,y,congrArg Prod.fst he,congrArg Prod.snd he,(swap p q s t x y).mpr hstat⟩
  · rintro ⟨x,y,rfl,rfl,hstat⟩
    exact ⟨(point q t y,point p s x),(hm _ _).mpr
      ⟨y,x,rfl,rfl,(swap p q s t x y).mp hstat⟩,rfl⟩

#print axioms FivePairs.Axial.three_pairs
#print axioms FivePairs.Axial.three_stationary

end FivePairs.Axial
