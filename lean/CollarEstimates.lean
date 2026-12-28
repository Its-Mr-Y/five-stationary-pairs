module

public import CollarPlane

@[expose] public section

/-!
# Normalized derivative estimates for the near-opposition collar

A single direction is chosen independently of w. At every zero of the
directional derivative, both estimates hold for every unit test vector.
-/

namespace FivePairs.Collar.Data

variable {P : Data} {w e v : Plane}

private theorem linear (g : P.Good) (w : Plane) :
    ‖T P.D P.B w + P.μ • w‖ ≤ (P.h+P.μ)*‖w‖ := by
  apply le_trans (norm_add_le _ _)
  rw [T_scaled, norm_smul, Real.norm_eq_abs, abs_of_nonneg g.2.mid, add_mul]

private theorem radius (g : P.Good) (he : ‖e‖ = 1)
    (ha : inner ℝ e P.A = ‖P.A‖) (hz : inner ℝ e (P.grad w) = 0) :
    P.n*‖P.A‖ ≤ (1+P.ε)*‖w‖^3 + 1.5*P.n*‖P.Z‖*‖w‖^2 + (P.h+P.μ)*‖w‖ := by
  unfold grad at hz
  rw [inner_sub_right, real_inner_smul_right, ha, sub_eq_zero] at hz
  rw [← hz]
  apply le_trans (real_inner_le_norm _ _)
  rw [he, one_mul]
  apply le_trans (norm_add_le _ _)
  apply add_le_add _ (linear g w)
  apply le_trans (norm_add_le _ _)
  rw [add_mul, one_mul]
  apply add_le_add
  · apply le_trans (norm_sub_le _ _)
    rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg (by positivity), norm_smul,
      Real.norm_eq_abs, abs_of_nonneg (div_nonneg g.2.eps.le (by norm_num))]
    linarith only [mul_le_mul_of_nonneg_left (M_bound w w) g.2.eps.le,
      mul_nonneg g.2.eps.le (pow_nonneg (norm_nonneg w) 3)]
  · rw [norm_smul,Real.norm_eq_abs,abs_of_pos g.2.normal]
    linarith only [mul_le_mul_of_nonneg_left (M_bound w P.Z) g.2.normal.le]

private theorem second_error (g : P.Good) (w : Plane) (he : ‖e‖ = 1) :
    ‖(2*P.n) • cross w e P.Z - P.ε • M w e‖ ≤
      1.5*P.ε*‖w‖^2 + 3*P.n*‖P.Z‖*‖w‖ := by
  apply le_trans (norm_sub_le _ _)
  rw [norm_smul, norm_smul, Real.norm_eq_abs, Real.norm_eq_abs,
    abs_of_pos (mul_pos (by norm_num) g.2.normal), abs_of_pos g.2.eps]
  have hm := M_bound w e
  rw [he] at hm
  linarith only [mul_le_mul_of_nonneg_left hm g.2.eps.le,
    mul_le_mul_of_nonneg_left (cross_bound w e P.Z he) g.2.normal.le]

private theorem third_error (g : P.Good) (w : Plane) (he : ‖e‖ = 1) (hv : ‖v‖ = 1) :
    |P.thirdHalf w e v - (inner ℝ w e + 2*inner ℝ e v*inner ℝ w v)| ≤
      1.5*P.ε*‖w‖ + 1.5*P.n*‖P.Z‖ := by
  rw [thirdHalf,hv, one_pow, mul_one, add_sub_cancel_left]
  apply le_trans (abs_real_inner_le_norm _ _)
  rw [he, one_mul]
  apply le_trans (norm_sub_le _ _)
  rw [norm_smul, norm_smul, Real.norm_eq_abs, Real.norm_eq_abs,
    abs_of_pos g.2.normal, abs_of_pos g.2.eps]
  have hm := M_bound v w
  have hn := M_bound v P.Z
  rw [hv] at hm hn
  linarith only [mul_le_mul_of_nonneg_left hm g.2.eps.le,
    mul_le_mul_of_nonneg_left hn g.2.normal.le]

/-- The two bounds before division by L² and L. -/
theorem direction (g : P.Good) :
    ∃ e : Plane, ‖e‖ = 1 ∧ ∀ w : Plane, inner ℝ e (P.grad w) = 0 →
      ∃ L d b : ℝ, 0 < L ∧ ‖w‖ ≤ L ∧ ErrorBounds d b ∧
        ‖P.hess w e - L^2 • e - (2*inner ℝ w e) • w‖ ≤ d*L^2 ∧
        ∀ v : Plane, ‖v‖ = 1 →
          |P.thirdHalf w e v - (inner ℝ w e + 2*inner ℝ e v*inner ℝ w v)| ≤ b*L := by
  rcases le_or_gt (130*P.n^2) P.h with hh | hh
  · have hh0 : 0 < P.h := lt_of_lt_of_le (by have := g.2.normal; positivity) hh
    obtain ⟨e, he, ht⟩ := eigenvector g.1 hh0 P.h_sq
    refine ⟨e, he, ?_⟩
    intro w _
    let L := Real.sqrt (P.h+P.μ+‖w‖^2)
    have hl : L^2 = P.h+P.μ+‖w‖^2 :=
      Real.sq_sqrt (add_nonneg (add_nonneg hh0.le g.2.mid) (sq_nonneg _))
    obtain ⟨hL, hw, h1, h2⟩ := large_estimates g.2 hh (norm_nonneg w) (Real.sqrt_nonneg _) hl
    refine ⟨L,0.134,0.134,hL,hw,Or.inl (by norm_num), ?_,
      fun v hv => (third_error g w he hv).trans h2⟩
    rw [hess, ht, hl, add_smul, add_smul]
    convert (second_error g w he).trans h1 using 2
    · abel
    · rw [hl]
  · have hA : 0 < ‖P.A‖ := lt_trans (by norm_num) (small_force g.2 hh).1
    let e := ‖P.A‖⁻¹ • P.A
    have he : ‖e‖ = 1 := by
      rw [show e = _ from rfl, norm_smul, Real.norm_eq_abs,
        abs_of_nonneg (by positivity), inv_mul_cancel₀ hA.ne']
    have ha : inner ℝ e P.A = ‖P.A‖ := by
      unfold e
      rw [real_inner_smul_left, real_inner_self_eq_norm_mul_norm, ← mul_assoc,
        inv_mul_cancel₀ hA.ne', one_mul]
    refine ⟨e,he,?_⟩
    intro w hz
    obtain ⟨hR, _, h1, h2⟩ := small_estimates g.2 hh (norm_nonneg w) (radius g he ha hz)
    refine ⟨‖w‖,0.2,0.045,hR,le_rfl,Or.inr (by norm_num), ?_,
      fun v hv => (third_error g w he hv).trans h2⟩
    have hh' := linear g e
    rw [he,mul_one] at hh'
    rw [hess]
    rw [show ∀ a b c d f : Plane, a+b+c+d+f-a-b = f+(c+d) by intros; abel]
    exact le_trans (norm_add_le _ _) ((add_le_add (second_error g w he) hh').trans h1)

private theorem normalize_second {L d : ℝ} (hl : 0 < L)
    (hs : ‖P.hess w e - L^2 • e - (2*inner ℝ w e) • w‖ ≤ d*L^2) :
    ‖(L^2)⁻¹ • P.hess w e - e - (2*inner ℝ (L⁻¹ • w) e) • (L⁻¹ • w)‖ ≤ d := by
  have eq : (L^2)⁻¹ • (P.hess w e - L^2 • e - (2*inner ℝ w e) • w) =
      (L^2)⁻¹ • P.hess w e - e - (2*inner ℝ (L⁻¹ • w) e) • (L⁻¹ • w) := by
    rw [smul_sub, smul_sub, smul_smul, inv_mul_cancel₀ (by positivity), one_smul,
      real_inner_smul_left, smul_smul, smul_smul, ← inv_pow]
    ring_nf
  rw [← eq, norm_smul, Real.norm_eq_abs, abs_of_nonneg (by positivity), inv_mul_le_iff₀
    (by positivity), mul_comm (L^2) d]
  exact hs

private theorem normalize_third {L b : ℝ} (hl : 0 < L)
    (ht : |P.thirdHalf w e v - (inner ℝ w e + 2*inner ℝ e v*inner ℝ w v)| ≤ b*L) :
    |P.thirdHalf w e v / L - (inner ℝ (L⁻¹ • w) e +
      2*inner ℝ e v*inner ℝ (L⁻¹ • w) v)| ≤ b := by
  rw [real_inner_smul_left,real_inner_smul_left]
  have eq : P.thirdHalf w e v / L - (L⁻¹ * inner ℝ w e + 2*inner ℝ e v*(L⁻¹ * inner ℝ w v)) =
      (P.thirdHalf w e v - (inner ℝ w e + 2*inner ℝ e v*inner ℝ w v))/L := by ring
  rw [eq, abs_div, abs_of_pos hl, div_le_iff₀ hl]
  exact ht

/-- The chosen direction has strictly positive second derivative along its
zero set. The fourth derivative bracket is positive in each tangent direction. -/
theorem positive_direction (g : P.Good) :
    ∃ e : Plane, ‖e‖ = 1 ∧ ∀ w : Plane, inner ℝ e (P.grad w) = 0 →
      0 < inner ℝ (P.hess w e) e ∧
      ∀ v : Plane, ‖v‖ = 1 → inner ℝ (P.hess w e) v = 0 →
        0 < P.fourth v - 12*(P.thirdHalf w e v)^2 / inner ℝ (P.hess w e) e := by
  obtain ⟨e,he,hw⟩ := direction g
  refine ⟨e, he, ?_⟩
  intro w hz
  obtain ⟨L,d,b,hL,hR,bounds,hs,ht⟩ := hw w hz
  have hq : ‖L⁻¹ • w‖ ≤ 1 := by
    rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg (by positivity), inv_mul_le_iff₀ hL, mul_one]
    exact hR
  have pos : 0 < inner ℝ (P.hess w e) e := by
    have hadd := (abs_real_inner_le_norm (P.hess w e - L^2 • e - (2*inner ℝ w e) • w) e)
    rw [he, mul_one, inner_sub_left, inner_sub_left, real_inner_smul_left,
      real_inner_smul_left, real_inner_self_eq_norm_sq, he] at hadd
    have hlow := (abs_le.mp (hadd.trans hs)).1
    rcases bounds with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ <;>
      linarith only [hlow, pow_pos hL 2, sq_nonneg (inner ℝ w e)]
  refine ⟨pos, ?_⟩
  intro v hv ho
  have hor : inner ℝ ((L^2)⁻¹ • P.hess w e) v = 0 := by
    rw [real_inner_smul_left,ho,mul_zero]
  have result := (fourth_positive bounds hq he hv (normalize_second hL hs)
    (normalize_third hL (ht v hv)) hor (fourth_lower g hv)).2
  rw [real_inner_smul_left] at result
  have eq : 12*(P.thirdHalf w e v/L)^2 / ((L^2)⁻¹ * inner ℝ (P.hess w e) e) =
      12*(P.thirdHalf w e v)^2 / inner ℝ (P.hess w e) e := by
    field_simp
  rwa [eq] at result

#print axioms FivePairs.Collar.Data.direction
#print axioms FivePairs.Collar.Data.positive_direction

end FivePairs.Collar.Data
