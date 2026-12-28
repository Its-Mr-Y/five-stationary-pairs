module

public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Analysis.InnerProductSpace.Basic
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.NormNum
public import Mathlib.Tactic.Positivity

@[expose] public section

/-!
A direct proof of inequality (2) in `parabolas.md`.
The three inner products are x = q · e, p = q · v and u = e · v.
The Gram determinant bound is retained instead of bounding p by s − ax.
Three supporting lines reduce the difficult sign to quadratic inequalities.
-/

namespace FivePairs.Collar

def ErrorBounds (d b : ℝ) : Prop :=
  (d = 134 / 1000 ∧ b = 134 / 1000) ∨ (d = 1 / 5 ∧ b = 45 / 1000)

private theorem quadratic (A B C y : ℝ) (hA : 0 < A) (hD : B^2 < 4*A*C) :
    0 < A*y^2 + B*y + C := by
  apply pos_of_mul_pos_right _ hA.le
  linarith only [sq_nonneg (2*A*y+B), hD]

private theorem positive_side {x p u d b : ℝ}
    (bounds : ErrorBounds d b) (hx : 0 ≤ x) (hx1 : x ≤ 1)
    (hp : 0 ≤ p) (hp1 : p ≤ 1) (hu : u + 2*x*p ≤ d)
    (h : 0 ≤ x + 2*u*p + b) :
    (x + 2*u*p + b)^2 < 49/100 * (1 + 2*x^2 - d) := by
  have hd : 0 ≤ d := by rcases bounds with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> norm_num
  have hlin : 2*u*p ≤ 2*d*p - 4*x*p^2 := by
    linarith only [mul_le_mul_of_nonneg_right hu hp]
  by_cases hs : x ≤ 1/6
  · have hup : x + 2*u*p + b ≤ 1/6 + 2*d + b := by
      linarith only [hs, hlin, mul_le_mul_of_nonneg_left hp1 hd,
        mul_nonneg hx (sq_nonneg p)]
    apply lt_of_le_of_lt (pow_le_pow_left₀ h hup 2)
    rcases bounds with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> linarith only [sq_nonneg x]
  · have hup : 2*u*p ≤ 3/2*d^2 := by
      by_contra! hbad
      have ht : 0 ≤ 2*u*p := le_trans (by positivity) hbad.le
      linarith only [mul_le_mul_of_nonneg_left hlin hx, sq_nonneg (d-4*x*p),
        mul_le_mul_of_nonneg_right (le_of_not_ge hs) ht, hbad]
    have hle : x + 2*u*p + b ≤ x + 3/2*d^2 + b := by linarith only [hup]
    apply lt_of_le_of_lt (pow_le_pow_left₀ h hle 2)
    have hx2 : x^2 ≤ 1 := by simpa using pow_le_pow_left₀ hx hx1 2
    rcases bounds with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> linarith only [hx1, hx2]

/-- Constants for the three supporting lines p ≤ A − 9a/10, x ≥ 3a/4 − c
and 2ap − x + b ≤ K + 11x/50. All comparisons are rational. -/
private theorem supports {d b : ℝ} (bounds : ErrorBounds d b) :
    ∃ A c K : ℝ,
      0 < A - 9/10*(d/4) ∧
      281/200*(1 + d^2/8) < (A - 9/10*(d/4))^2 ∧
      (1 - 3/2*A - 9/5*c)^2 < 4*(27/20)*(2*A*c - d) ∧
      (61/50*(3/4) - 2*A)^2 < 4*(9/5)*(K - b - 61/50*c) ∧
      (2*K*(11/50))^2 < 4*(98/100-(11/50)^2)*(49/100*(1-d)-K^2) := by
  rcases bounds with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · exact ⟨1217/1000, 145/1000, 633/1000, by norm_num⟩
  · exact ⟨1234/1000, 187/1000, 609/1000, by norm_num⟩

private theorem negative_side {x p a d b : ℝ}
    (bounds : ErrorBounds d b) (hx : 0 ≤ x) (hp : 0 ≤ p)
    (ha : 0 ≤ a) (hcon : a - d ≤ 2*x*p)
    (gram : p^2 + x^2 + 2*a*x*p + a^2 ≤ 1)
    (h : 0 ≤ 2*a*p - x + b) :
    (2*a*p - x + b)^2 < 49/100 * (1 + 2*x^2 - d) := by
  obtain ⟨A, c, K, hA, hP, hX, hK, hR⟩ := supports bounds
  have ellipse : p^2 + 2*a^2 - d*a ≤ 1 := by
    linarith only [gram, sq_nonneg x, mul_le_mul_of_nonneg_left hcon ha]
  have pbound : p ≤ A - 9/10*a := by
    by_contra! hbad
    have hlarge : A - 9/10*(d/4) ≤ p + 9/10*(a-d/4) := by linarith only [hbad]
    linarith only [ellipse, hP, sq_nonneg (9/10*p-2*(a-d/4)),
      pow_le_pow_left₀ hA.le hlarge 2]
  have xbound : 3/4*a - c ≤ x := by
    by_contra! hbad
    have hs := quadratic (27/20) (1 - 3/2*A - 9/5*c) (2*A*c-d) a (by norm_num) hX
    linarith only [hs, hcon, mul_le_mul_of_nonneg_left pbound hx,
      mul_le_mul_of_nonneg_right hbad.le (hp.trans pbound)]
  have upper : 2*a*p - x + b ≤ K + 11/50*x := by
    have hs := quadratic (9/5) (61/50*(3/4) - 2*A) (K-b-61/50*c) a (by norm_num) hK
    linarith only [hs, xbound, mul_le_mul_of_nonneg_left pbound ha]
  apply lt_of_le_of_lt (pow_le_pow_left₀ h upper 2)
  have hs := quadratic (98/100 - (11/50)^2) (-(2*K*(11/50))) (49/100*(1-d)-K^2) x
    (by norm_num) (by rwa [neg_sq])
  linarith only [hs]

private theorem nonneg_arguments {x p u d b : ℝ} (bounds : ErrorBounds d b)
    (hx : 0 ≤ x) (hx1 : x ≤ 1) (hp : 0 ≤ p) (hp1 : p ≤ 1)
    (gram : p^2 + x^2 - 2*u*x*p + u^2 ≤ 1)
    (hu : |u + 2*x*p| ≤ d) :
    (|x + 2*u*p| + b)^2 < 49/100 * (1 + 2*x^2 - d) := by
  have hb : 0 ≤ b := by rcases bounds with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> norm_num
  rcases le_or_gt 0 (x + 2*u*p) with hs | hs
  · rw [abs_of_nonneg hs]
    exact positive_side bounds hx hx1 hp hp1 (abs_le.mp hu).2 (add_nonneg hs hb)
  · have ha : 0 ≤ -u := by
      by_contra! hg
      have hg' : 0 < u := by linarith
      linarith only [hx, hs, mul_nonneg hg'.le hp]
    rw [abs_of_nonpos hs.le, show -(x + 2*u*p) = 2*(-u)*p - x by ring]
    exact negative_side bounds hx hp ha (by linarith only [(abs_le.mp hu).1])
      (by linarith only [gram]) (by linarith only [hs, hb])

private theorem nonneg_first {x p u d b : ℝ} (bounds : ErrorBounds d b)
    (hx : 0 ≤ x) (hx1 : x ≤ 1) (hp : |p| ≤ 1)
    (gram : p^2 + x^2 - 2*u*x*p + u^2 ≤ 1)
    (hu : |u + 2*x*p| ≤ d) :
    (|x + 2*u*p| + b)^2 < 49/100 * (1 + 2*x^2 - d) := by
  rcases le_total 0 p with h | h
  · exact nonneg_arguments bounds hx hx1 h (abs_le.mp hp).2 gram hu
  · have hu' : |-u + 2*x*(-p)| ≤ d := by
      rw [show -u + 2*x*(-p) = -(u+2*x*p) by ring, abs_neg]
      exact hu
    have h' := nonneg_arguments bounds hx hx1 (neg_nonneg.mpr h)
      (by linarith only [(abs_le.mp hp).1]) (by linarith only [gram]) hu'
    rwa [show x + 2*(-u)*(-p) = x + 2*u*p by ring] at h'

theorem scalar {x p u d b : ℝ} (bounds : ErrorBounds d b)
    (hx : |x| ≤ 1) (hp : |p| ≤ 1)
    (gram : p^2 + x^2 - 2*u*x*p + u^2 ≤ 1)
    (hu : |u + 2*x*p| ≤ d) :
    (|x + 2*u*p| + b)^2 < 49/100 * (1 + 2*x^2 - d) := by
  rcases le_total 0 x with h | h
  · exact nonneg_first bounds h (abs_le.mp hx).2 hp gram hu
  · have hu' : |-u + 2*(-x)*p| ≤ d := by
      rw [show -u + 2*(-x)*p = -(u+2*x*p) by ring, abs_neg]
      exact hu
    have h' := nonneg_first bounds (neg_nonneg.mpr h)
      (by linarith only [(abs_le.mp hx).1]) hp (by linarith only [gram]) hu'
    rwa [show -x + 2*(-u)*p = -(x + 2*u*p) by ring, abs_neg, neg_sq] at h'

section
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- Inequality (2), with no choice of signs or exceptional endpoints. -/
theorem scalar_inner {q e v : E} {d b : ℝ} (bounds : ErrorBounds d b)
    (hq : ‖q‖ ≤ 1) (he : ‖e‖ = 1) (hv : ‖v‖ = 1)
    (hu : |inner ℝ e v + 2*inner ℝ q e*inner ℝ q v| ≤ d) :
    (|inner ℝ q e + 2*inner ℝ e v*inner ℝ q v| + b)^2 <
      49/100 * (1 + 2*(inner ℝ q e)^2 - d) := by
  apply scalar bounds _ _ _ hu
  · simpa [he] using (abs_real_inner_le_norm q e).trans
      (mul_le_mul_of_nonneg_right hq (norm_nonneg e))
  · simpa [hv] using (abs_real_inner_le_norm q v).trans
      (mul_le_mul_of_nonneg_right hq (norm_nonneg v))
  · have cs := real_inner_mul_inner_self_le
      (q - inner ℝ q e • e) (v - inner ℝ e v • e)
    have lt := mul_le_mul_of_nonneg_right
      (show inner ℝ (q - inner ℝ q e • e) (q - inner ℝ q e • e) ≤ 1 - (inner ℝ q e)^2 by
        simp only [inner_sub_right, inner_sub_left, real_inner_smul_left,
          real_inner_smul_right, real_inner_comm q e]
        rw [real_inner_self_eq_norm_sq, real_inner_self_eq_norm_sq, he]
        linarith only [pow_le_pow_left₀ (norm_nonneg q) hq 2])
      (real_inner_self_nonneg (x := v - inner ℝ e v • e))
    have h := cs.trans lt
    simp only [inner_sub_right, inner_sub_left, real_inner_smul_left, real_inner_smul_right,
      real_inner_comm e v] at h
    rw [real_inner_self_eq_norm_sq, real_inner_self_eq_norm_sq, he, hv] at h
    linarith only [h]

/-- In the normalization of (1), H = (∇²V)e/L², c = V'''[e,v,v]/(2L),
and w = V''''[v,v,v,v]. The lower bound 147/25 = 6(1−0.04/2)
also covers the larger sufficient range at the end of the appendix. -/
theorem fourth_positive {q e v H : E} {d b c w : ℝ} (bounds : ErrorBounds d b)
    (hq : ‖q‖ ≤ 1) (he : ‖e‖ = 1) (hv : ‖v‖ = 1)
    (hH : ‖H - e - (2*inner ℝ q e) • q‖ ≤ d)
    (hc : |c - (inner ℝ q e + 2*inner ℝ e v*inner ℝ q v)| ≤ b)
    (ht : inner ℝ H v = 0) (hw : 147/25 ≤ w) :
    0 < inner ℝ H e ∧ 0 < w - 12*c^2 / inner ℝ H e := by
  have proj (r : E) (hr : ‖r‖ = 1) :
      |inner ℝ H r - inner ℝ e r - 2*inner ℝ q e*inner ℝ q r| ≤ d := by
    have h := abs_real_inner_le_norm (H - e - (2*inner ℝ q e) • q) r
    rw [hr, mul_one, inner_sub_left, inner_sub_left, real_inner_smul_left] at h
    exact h.trans hH
  have lower : 1 + 2*(inner ℝ q e)^2 - d ≤ inner ℝ H e := by
    have h := (abs_le.mp (proj e he)).1
    rw [real_inner_self_eq_norm_sq, he] at h
    linarith only [h]
  have pos : 0 < inner ℝ H e := by
    rcases bounds with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;>
      linarith only [lower, sq_nonneg (inner ℝ q e)]
  have ortho : |inner ℝ e v + 2*inner ℝ q e*inner ℝ q v| ≤ d := by
    have h := proj v hv
    rw [ht, zero_sub, sub_eq_add_neg, ← neg_add, abs_neg] at h
    exact h
  have hbound : |c| ≤ |inner ℝ q e + 2*inner ℝ e v*inner ℝ q v| + b := by
    set y := inner ℝ q e + 2*inner ℝ e v*inner ℝ q v
    have h := abs_add_le y (c-y)
    rw [add_sub_cancel] at h
    exact h.trans (add_le_add_right hc _)
  have hsq := pow_le_pow_left₀ (abs_nonneg c) hbound 2
  rw [sq_abs] at hsq
  have small := scalar_inner bounds hq he hv ortho
  refine ⟨pos, sub_pos.mpr ((div_lt_iff₀ pos).mpr ?_)⟩
  linarith only [hsq, small, lower, mul_le_mul_of_nonneg_right hw pos.le]

end

#print axioms FivePairs.Collar.scalar_inner
#print axioms FivePairs.Collar.fourth_positive

end FivePairs.Collar
