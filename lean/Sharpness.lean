module

public import Construction

@[expose] public section

/-!
# Five distinct simple solutions in the symmetric family

This proof starts at the contact supplied by `initial_contact`. A positive
value of the off-axis cubic persists after increasing the periapsis ratio.
Testing at −n/a and the old contact gives two disjoint intervals with roots.
Factoring the cubic then rules out any further real pairs and proves that
the Jacobian determinant is nonzero at all five solutions.
-/

noncomputable section
namespace FivePairs.Construction

/-- The divided difference of the off-axis cubic, extended to equal inputs. -/
def secant (a n l u v : ℝ) : ℝ :=
  (1-a^2)*(u^2 + u*v + v^2) - 3*a*n*(u+v) + 1 + a^2 - 2*a*l - 2*n^2

theorem secant_eq (a n l u v : ℝ) :
    E a n l u - E a n l v = (u-v)*secant a n l u v := by
  unfold E C S secant
  ring

/-- A point to the left of the contact where the cubic is strictly positive.
Apply the intermediate value theorem to the divided difference in case
its value at 0 does not already give a suitable test point. -/
theorem positive_test {a n l c : ℝ} (hn2 : n^2 = 1-a^2) (hc : 0 < c)
    (hS : S a n l c = 0) (hE : E a n l c = 0) (hd : deriv (E a n l) c < 0) :
    ∃ t : ℝ, 0 ≤ t ∧ t < c ∧ 0 < E a n l t := by
  have hl : l = L a n c := by
    unfold S at hS
    unfold L
    linarith
  rw [hl, slope hn2] at hd
  have hcc : secant a n l c c < 0 := by
    unfold secant
    unfold S at hS
    linarith only [hd, hn2, congrArg (fun z : ℝ => a*z) hS]
  suffices ∃ t : ℝ, 0 ≤ t ∧ t < c ∧ secant a n l t c < 0 by
    obtain ⟨t, ht, htc, hp⟩ := this
    refine ⟨t, ht, htc, ?_⟩
    have he := secant_eq a n l t c
    rw [hE, sub_zero] at he
    rw [he]
    exact mul_pos_of_neg_of_neg (sub_neg.mpr htc) hp
  rcases lt_or_ge (secant a n l 0 c) 0 with h | h
  · exact ⟨0, le_rfl, hc, h⟩
  let f := fun t : ℝ => -secant a n l t c
  have hf : Continuous f := by unfold f secant; fun_prop
  have hi : -secant a n l c c / 2 ∈ Set.Ioo (f 0) (f c) := by
    unfold f
    constructor <;> linarith
  obtain ⟨t, ht, he⟩ := intermediate_value_Ioo hc.le hf.continuousOn hi
  unfold f at he
  exact ⟨t, ht.1.le, ht.2, by linarith⟩

theorem axis_strict {a l : ℝ} (n : ℝ) (hal : a*l < 1) : StrictMono (C a n l) := by
  intro x y h
  have hi : 0 < y^2 + y*x + x^2 + (1-a*l) := by
    linarith only [sq_nonneg (x+y), sq_nonneg x, sq_nonneg y, hal]
  unfold C
  linarith only [mul_pos (sub_pos.mpr h) hi]

/-- Two admissible roots x, y of E, the old contact c, and an axis root z. -/
structure Witness (a n : ℝ) where
  l : ℝ
  x : ℝ
  y : ℝ
  c : ℝ
  z : ℝ
  hl : 0 < l
  hla : l < a
  hxy : x < y
  hyc : y < c
  hcz : c < z
  hc : 0 < c
  hx : E a n l x = 0
  hy : E a n l y = 0
  he : E a n l c < 0
  hz : C a n l z = 0
  hsx : 0 < S a n l x
  hsy : 0 < S a n l y
  hsc : S a n l c < 0

theorem perturb {a n s : ℝ} (ha : 0 < a) (hn : 0 < n) (hn2 : n^2 = 1-a^2)
    (hs : 0 < s) (hs2 : s^2 = 3) (hlt : 3*s*a < 5) :
    Nonempty (Witness a n) := by
  obtain ⟨c, l₀, hc, hl₀, hla₀, hs₀, hc₀, he₀, hd⟩ :=
    initial_contact ha hn hn2 hs hs2 hlt
  obtain ⟨t, ht, htc, het⟩ := positive_test hn2 hc hs₀ he₀ hd
  have ha1 : a < 1 := by nlinarith [sq_pos_of_pos hn]
  have hn1 : n < 1 := by nlinarith [sq_pos_of_pos ha]
  have hp : 0 < 2 * (a*t+n) := by positivity
  obtain ⟨δ, hδ, hδ'⟩ := exists_between
    (lt_min (sub_pos.mpr hla₀) (div_pos het hp))
  obtain ⟨hδa, hδt⟩ := lt_min_iff.mp hδ'
  have hsmall := (lt_div_iff₀ hp).mp hδt
  let l := l₀ + δ
  have hl : 0 < l := add_pos hl₀ hδ
  have hla : l < a := by unfold l; linarith
  have hal : a*l < 1 := (mul_lt_of_lt_one_right ha (hla.trans ha1)).trans ha1
  have hnl : n*l < 1 := (mul_lt_of_lt_one_right hn (hla.trans ha1)).trans hn1
  have hmono := axis_strict n hal
  have het' : 0 < E a n l t := by
    unfold E C S at hsmall
    unfold l E C S
    linarith only [hsmall]
  have hs' : S a n l c < 0 := by
    unfold S at hs₀
    unfold l S
    linarith only [hδ, hs₀]
  have hc' : C a n l c < 0 := by
    unfold C at hc₀
    unfold l C
    linarith only [hc₀, mul_pos hδ (show 0 < a*c+n by positivity)]
  have he' : E a n l c < 0 := add_neg_of_neg_of_nonpos hc'
    (mul_nonpos_of_nonneg_of_nonpos (by positivity) hs'.le)
  let b := -n/a
  have hb : a*b+n = 0 := by unfold b; field_simp; ring
  have hbt : b < t := lt_of_lt_of_le (div_neg_of_neg_of_pos (neg_neg_of_pos hn) ha) ht
  have heb : E a n l b < 0 := by
    simpa [E, hb] using (hmono (hbt.trans htc)).trans hc'
  have hEcont : Continuous (E a n l) := by unfold E C S; fun_prop
  have hCcont : Continuous (C a n l) := by unfold C; fun_prop
  obtain ⟨x, ⟨hbx, hxt⟩, hex⟩ := intermediate_value_Ioo hbt.le hEcont.continuousOn
    (show (0 : ℝ) ∈ Set.Ioo (E a n l b) (E a n l t) from ⟨heb, het'⟩)
  obtain ⟨y, ⟨hty, hyc⟩, hey'⟩ := intermediate_value_Ioo' htc.le hEcont.continuousOn
    (show (0 : ℝ) ∈ Set.Ioo (E a n l c) (E a n l t) from ⟨he', het'⟩)
  have hC1 : 0 < C a n l 1 := by unfold C; linarith only [hal, hnl]
  have hc1 : c < 1 := hmono.lt_iff_lt.mp (hc'.trans hC1)
  obtain ⟨z, ⟨hcz, _⟩, hczero⟩ := intermediate_value_Ioo hc1.le hCcont.continuousOn
    (show (0 : ℝ) ∈ Set.Ioo (C a n l c) (C a n l 1) from ⟨hc', hC1⟩)
  have height : ∀ u : ℝ, b < u → u < c → E a n l u = 0 → 0 < S a n l u := by
    intro u hbu huc heu
    have hau : 0 < a*u+n := by linarith only [hb, mul_lt_mul_of_pos_left hbu ha]
    unfold E at heu
    apply pos_of_mul_pos_right _ hau.le
    linarith only [heu, (hmono huc).trans hc']
  exact ⟨⟨l, x, y, c, z, hl, hla, hxt.trans hty, hyc, hcz, hc, hex, hey', he',
    hczero, height x hbx (hxt.trans htc) hex, height y (hbt.trans hty) hyc hey', hs'⟩⟩

/-- The remaining linear factor after the two interior roots. -/
def lastFactor (a n u v t : ℝ) : ℝ := (1-a^2)*(t+u+v) - 3*a*n

theorem zero_secant {a n l u v : ℝ} (hu : E a n l u = 0) (hv : E a n l v = 0)
    (hne : u ≠ v) : secant a n l u v = 0 := by
  have h := secant_eq a n l u v
  rw [hu, hv, sub_zero] at h
  exact (mul_eq_zero.mp h.symm).resolve_left (sub_ne_zero.mpr hne)

theorem factor {a n l u v : ℝ} (hu : E a n l u = 0) (hv : E a n l v = 0)
    (hne : u ≠ v) (t : ℝ) :
    E a n l t = (t-u)*(t-v)*lastFactor a n u v t := by
  calc
    _ = E a n l u + (t-u)*secant a n l u v + (t-u)*(t-v)*lastFactor a n u v t := by
      unfold E C S secant lastFactor
      ring
    _ = _ := by rw [hu, zero_secant hu hv hne]; ring

namespace Witness

variable {a n : ℝ} (w : Witness a n)

theorem last_neg (hn : 0 < n) (hn2 : n^2 = 1-a^2) {t : ℝ} (ht : t ≤ w.c) :
    lastFactor a n w.x w.y t < 0 := by
  have he := w.he
  rw [factor w.hx w.hy w.hxy.ne] at he
  have hc : lastFactor a n w.x w.y w.c < 0 := by
    by_contra! h
    exact he.not_ge (mul_nonneg (mul_nonneg (sub_nonneg.mpr (w.hxy.trans w.hyc).le)
      (sub_nonneg.mpr w.hyc.le)) h)
  unfold lastFactor at hc ⊢
  have hpos : 0 < 1-a^2 := hn2 ▸ sq_pos_of_pos hn
  linarith only [hc, mul_le_mul_of_nonneg_left ht hpos.le]

theorem right_height (ha : 0 < a) (hn : 0 < n) {t : ℝ} (ht : w.c ≤ t) :
    S a n w.l t < 0 := by
  have hc := w.hsc
  have hc₀ := w.hc
  have ht₀ := hc₀.trans_le ht
  have hp : 0 ≤ (t-w.c)*(a*(t+w.c)+2*n) :=
    mul_nonneg (sub_nonneg.mpr ht) (by positivity)
  unfold S at hc ⊢
  linarith only [hc, hp]

theorem classify (ha : 0 < a) (hn : 0 < n) (hn2 : n^2 = 1-a^2) (t r : ℝ) :
    F a n w.l t r = 0 ∧ G a n w.l t r = 0 ↔
      (t = w.z ∧ r = 0) ∨ (t = w.x ∧ r^2 = S a n w.l w.x) ∨
      (t = w.y ∧ r^2 = S a n w.l w.y) := by
  rw [branches]
  constructor
  · rintro (⟨hr, hc⟩ | ⟨hr, he⟩)
    · have ha1 : a < 1 := by nlinarith [sq_pos_of_pos hn]
      have hal := (mul_lt_of_lt_one_right ha (w.hla.trans ha1)).trans ha1
      exact Or.inl ⟨(axis_strict n hal).injective (hc.trans w.hz.symm), hr⟩
    · have ht : t < w.c := by
        by_contra! h
        exact (sq_nonneg r).not_gt (hr.trans_lt (w.right_height ha hn h))
      rw [factor w.hx w.hy w.hxy.ne] at he
      have h := (mul_eq_zero.mp he).resolve_right (w.last_neg hn hn2 ht.le).ne
      right
      rcases mul_eq_zero.mp h with h | h
      · rw [sub_eq_zero.mp h] at hr ⊢
        exact Or.inl ⟨rfl, hr⟩
      · rw [sub_eq_zero.mp h] at hr ⊢
        exact Or.inr ⟨rfl, hr⟩
  · rintro (⟨rfl, hr⟩ | ⟨rfl, hr⟩ | ⟨rfl, hr⟩)
    · exact Or.inl ⟨hr, w.hz⟩
    · exact Or.inr ⟨hr, w.hx⟩
    · exact Or.inr ⟨hr, w.hy⟩

end Witness

/-- The two-by-two determinant of partial derivatives of the stationarity equations. -/
def jacobian (a n l t r : ℝ) : ℝ :=
  (3*t^2 + 1-a*l + a*r^2)*(3*r^2-S a n l t) - (2*(a*t+n)*r)^2

theorem jacobian_eq_deriv (a n l t r : ℝ) :
    jacobian a n l t r =
      deriv (fun x => F a n l x r) t * deriv (fun y => G a n l t y) r -
      deriv (fun y => F a n l t y) r * deriv (fun x => G a n l x r) t := by
  have dx := hasDerivAt_id' t
  have dy := hasDerivAt_id' r
  have dc := (((dx.pow 3).add (dx.const_mul (1-a*l))).sub_const (n*l))
  have ds := (((dx.pow 2).const_mul a).const_sub (a-l)).sub (dx.const_mul (2*n))
  have hfx : HasDerivAt (fun x => F a n l x r) _ t :=
    dc.add (((dx.const_mul a).add_const n).mul_const (r^2))
  have hfy : HasDerivAt (fun y => F a n l t y) _ r :=
    ((dy.pow 2).const_mul (a*t+n)).const_add (C a n l t)
  have hgx : HasDerivAt (fun x => G a n l x r) _ t := (ds.const_sub (r^2)).const_mul r
  have hgy : HasDerivAt (fun y => G a n l t y) _ r := dy.mul ((dy.pow 2).sub_const (S a n l t))
  rw [hfx.deriv, hfy.deriv, hgx.deriv, hgy.deriv]
  simp only [Nat.cast_ofNat, Nat.reduceSub, pow_one]
  unfold jacobian
  ring

theorem off_axis_det {a n l t u r : ℝ} (ht : E a n l t = 0) (hu : E a n l u = 0)
    (hne : t ≠ u) (hr : r^2 = S a n l t) :
    jacobian a n l t r = 2*S a n l t*(t-u)*lastFactor a n t u t := by
  calc
    _ = 2*S a n l t*(secant a n l t u + (t-u)*lastFactor a n t u t) := by
      unfold jacobian
      rw [mul_pow (2*(a*t+n)) r, hr]
      unfold S secant lastFactor
      ring
    _ = _ := by rw [zero_secant ht hu hne]; ring

theorem Witness.simple {a n : ℝ} (w : Witness a n) (ha : 0 < a) (hn : 0 < n)
    (hn2 : n^2 = 1-a^2) {t r : ℝ} (h : F a n w.l t r = 0 ∧ G a n w.l t r = 0) :
    jacobian a n w.l t r ≠ 0 := by
  rcases (w.classify ha hn hn2 t r).mp h with ⟨rfl, rfl⟩ | ⟨rfl, hr⟩ | ⟨rfl, hr⟩
  · have ha1 : a < 1 := by nlinarith [sq_pos_of_pos hn]
    have hal := (mul_lt_of_lt_one_right ha (w.hla.trans ha1)).trans ha1
    have hp : 0 < 3*w.z^2+1-a*w.l := by linarith only [hal, sq_nonneg w.z]
    have hs := w.right_height ha hn w.hcz.le
    simpa [jacobian] using (mul_pos hp (neg_pos.mpr hs)).ne'
  · rw [off_axis_det w.hx w.hy w.hxy.ne hr]
    exact mul_ne_zero (mul_ne_zero (mul_ne_zero (by norm_num) w.hsx.ne')
      (sub_ne_zero.mpr w.hxy.ne)) (w.last_neg hn hn2 (w.hxy.trans w.hyc).le).ne
  · rw [off_axis_det w.hy w.hx w.hxy.ne' hr]
    have hf : lastFactor a n w.y w.x w.y = lastFactor a n w.x w.y w.y := by
      unfold lastFactor
      ring
    rw [hf]
    exact mul_ne_zero (mul_ne_zero (mul_ne_zero (by norm_num) w.hsy.ne')
      (sub_ne_zero.mpr w.hxy.ne')) (w.last_neg hn hn2 w.hyc.le).ne

private theorem positive_sqrt {x : ℝ} (h : 0 < x) : ∃ t : ℝ, 0 < t ∧ t^2 = x := by
  have hf : Continuous (fun t : ℝ => t^2) := by fun_prop
  obtain ⟨t, ht, hh⟩ := intermediate_value_Ioo (show 0 ≤ x+1 by positivity)
    hf.continuousOn (show x ∈ Set.Ioo ((0 : ℝ)^2) ((x+1)^2) from
      ⟨by simpa using h, by nlinarith [sq_nonneg x]⟩)
  exact ⟨t, ht.1, hh⟩

theorem Witness.five_points {a n : ℝ} (w : Witness a n)
    (ha : 0 < a) (hn : 0 < n) (hn2 : n^2 = 1-a^2) :
    ∃ pts : Finset (ℝ × ℝ), pts.card = 5 ∧
      (∀ t r, (t,r) ∈ pts ↔ F a n w.l t r = 0 ∧ G a n w.l t r = 0) ∧
      (∀ p ∈ pts, jacobian a n w.l p.1 p.2 ≠ 0) := by
  classical
  obtain ⟨u, hu, hu2⟩ := positive_sqrt w.hsx
  obtain ⟨v, hv, hv2⟩ := positive_sqrt w.hsy
  let pts : Finset (ℝ × ℝ) := {(w.z,0), (w.x,u), (w.x,-u), (w.y,v), (w.y,-v)}
  have hmem : ∀ t r, (t,r) ∈ pts ↔ F a n w.l t r = 0 ∧ G a n w.l t r = 0 := by
    intro t r
    rw [w.classify ha hn hn2 t r, ← hu2, ← hv2, sq_eq_sq_iff_eq_or_eq_neg,
      sq_eq_sq_iff_eq_or_eq_neg]
    simp only [pts, Finset.mem_insert, Finset.mem_singleton, Prod.mk.injEq, and_or_left,
      or_assoc]
  refine ⟨pts, ?_, hmem, ?_⟩
  · have hzx := (w.hxy.trans (w.hyc.trans w.hcz)).ne'
    have hzy := (w.hyc.trans w.hcz).ne'
    have hu' : u ≠ -u := by linarith
    have hv' : v ≠ -v := by linarith
    simp [pts, Finset.card_insert_of_notMem, hzx, hzy, w.hxy.ne, hu', hv']
  · rintro ⟨t,r⟩ hm
    exact w.simple ha hn hn2 ((hmem t r).mp hm)

/-- For s = √3 and 0 < a < 5/(3s), some ratio l in (0,1) gives exactly
five real solutions of the two cubics. Each is simple. -/
theorem five_simple {a n s : ℝ} (ha : 0 < a) (hn : 0 < n) (hn2 : n^2 = 1-a^2)
    (hs : 0 < s) (hs2 : s^2 = 3) (hlt : 3*s*a < 5) :
    ∃ l : ℝ, 0 < l ∧ l < 1 ∧ ∃ pts : Finset (ℝ × ℝ), pts.card = 5 ∧
      (∀ t r, (t,r) ∈ pts ↔ F a n l t r = 0 ∧ G a n l t r = 0) ∧
      (∀ p ∈ pts, jacobian a n l p.1 p.2 ≠ 0) := by
  classical
  obtain ⟨w⟩ := perturb ha hn hn2 hs hs2 hlt
  have ha1 : a < 1 := by nlinarith [sq_pos_of_pos hn]
  exact ⟨w.l, w.hl, w.hla.trans ha1, w.five_points ha hn hn2⟩

#print axioms FivePairs.Construction.jacobian_eq_deriv
#print axioms FivePairs.Construction.five_simple

end FivePairs.Construction
