module

public import Angles

/-! The exact pair of inputs in the simulation. All decimals denote rationals. -/
@[expose] public section
noncomputable section
namespace FivePairs.Exact164

open Construction
def angle := 164.2 * Real.pi / 180
def ratio : ℝ := 0.6494095520738123
def a := Real.cos (79*Real.pi/900)
def n := Real.sqrt (1-a^2)

set_option maxHeartbeats 2000000 in
theorem a_bounds : 0.96221799352928534 < a ∧ a < 0.96221799352928535 := by
  have hu : 79*Real.pi/900 < 0.275762021815104074 := by linarith only [Real.pi_lt_d20]
  have hl : 0.275762021815104073 < 79*Real.pi/900 := by linarith only [Real.pi_gt_d20]
  constructor
  · refine lt_trans ?_ (Real.cos_lt_cos_of_nonneg_of_le_pi (by linarith)
      (by linarith only [Real.pi_gt_three]) hu)
    refine lt_trans ?_ (Real.sum_lt_cos (by norm_num) (n := 8) (by decide) (by decide))
    norm_num [Finset.sum_range_succ, Nat.factorial]
  · refine lt_trans (Real.cos_lt_cos_of_nonneg_of_le_pi (by norm_num)
      (by linarith only [Real.pi_pos]) hl) ?_
    refine lt_trans (Real.cos_lt_sum (by norm_num) (n := 9) (by decide) (by decide)) ?_
    norm_num [Finset.sum_range_succ, Nat.factorial]

theorem n_sq : n^2 = 1-a^2 := by
  unfold n
  exact Real.sq_sqrt (by nlinarith [a_bounds.1,a_bounds.2])

theorem n_bounds : 0.27228024704057430 < n ∧ n < 0.27228024704057437 := by
  have hn : 0 ≤ n := Real.sqrt_nonneg _
  have ha : 0 < a := by linarith [a_bounds.1]
  constructor <;> nlinarith only [a_bounds.1,a_bounds.2,n_sq,hn,ha]

theorem brackets :
    E a n ratio 0.35341034 < 0 ∧ 0 < E a n ratio 0.35341035 ∧
    0 < E a n ratio 0.35351761 ∧ E a n ratio 0.35351762 < 0 ∧
    0 < S a n ratio 0.35351762 ∧ S a n ratio 0.35355338 < 0 ∧
    C a n ratio 0.35355338 < 0 ∧ 0 < C a n ratio 0.35355339 := by
  obtain ⟨al,au⟩ := a_bounds
  obtain ⟨nl,nu⟩ := n_bounds
  have a₀ : 0 ≤ a := by linarith
  have n₀ : 0 ≤ n := by linarith
  have aa := mul_le_mul al.le al.le (by norm_num) a₀
  have ab := mul_le_mul au.le au.le a₀ (by norm_num)
  have nn := mul_le_mul nl.le nl.le (by norm_num) n₀
  have nm := mul_le_mul nu.le nu.le n₀ (by norm_num)
  have an := mul_le_mul al.le nl.le (by norm_num) a₀
  have am := mul_le_mul au.le nu.le n₀ (by norm_num)
  unfold E S C ratio
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> linarith

#print axioms FivePairs.Exact164.brackets

theorem witness : ∃ w : Witness a n, w.l = ratio := by
  obtain ⟨h₁,h₂,h₃,h₄,h₅,h₆,h₇,h₈⟩ := brackets
  have hE : Continuous (E a n ratio) := by unfold E C S; fun_prop
  have hC : Continuous (C a n ratio) := by unfold C; fun_prop
  obtain ⟨u,hu,heu⟩ := intermediate_value_Ioo (show (0.35341034:ℝ) ≤ 0.35341035 by norm_num)
    hE.continuousOn (show (0:ℝ) ∈ Set.Ioo (E a n ratio 0.35341034) (E a n ratio 0.35341035) from
      ⟨h₁,h₂⟩)
  obtain ⟨v,hv,hev⟩ := intermediate_value_Ioo (show (0.35351761:ℝ) ≤ 0.35351762 by norm_num)
    hE.neg.continuousOn (show (0:ℝ) ∈ Set.Ioo (-E a n ratio 0.35351761) (-E a n ratio 0.35351762) from
      ⟨neg_neg_of_pos h₃,neg_pos.mpr h₄⟩)
  obtain ⟨z,hz,hcz⟩ := intermediate_value_Ioo (show (0.35355338:ℝ) ≤ 0.35355339 by norm_num)
    hC.continuousOn (show (0:ℝ) ∈ Set.Ioo (C a n ratio 0.35355338) (C a n ratio 0.35355339) from
      ⟨h₇,h₈⟩)
  have ha : 0 < a := by linarith [a_bounds.1]
  have hn : 0 < n := by linarith [n_bounds.1]
  have hpos (x : ℝ) (hx : 0 < x) (hy : x < 0.35351762) : 0 < S a n ratio x := by
    unfold S at h₅ ⊢
    have hs := pow_lt_pow_left₀ hy hx.le (by decide : (2 : ℕ) ≠ 0)
    linarith only [h₅, mul_lt_mul_of_pos_left hs ha, mul_lt_mul_of_pos_left hy hn]
  have hneg : E a n ratio 0.35355338 < 0 :=
    add_neg h₇ (mul_neg_of_pos_of_neg (by positivity) h₆)
  refine ⟨⟨ratio,u,v,0.35355338,z,by norm_num [ratio],by unfold ratio; linarith [a_bounds.1],
    by linarith [hu.2,hv.1], by linarith [hv.2], hz.1, by norm_num, heu,
    neg_eq_zero.mp hev, hneg,hcz,hpos _ (by linarith [hu.1]) (by linarith [hu.2]),
    hpos _ (by linarith [hv.1]) hv.2,h₆⟩,rfl⟩

/-- Complete existence, exact count and nondegeneracy at the two decimal inputs. -/
theorem simulation :
    ∃ (p q : Geometry.Frame) (h : ℝ), Geometry.Obtuse p q ∧
      Real.arccos (Geometry.dot p.u q.u) = 164.2 * Real.pi / 180 ∧
      0 < h ∧ h^2 = 0.6494095520738123 ∧
      (∃ pairs : Finset (Geometry.Space × Geometry.Space), pairs.card = 5 ∧
        ∀ u v, (u,v) ∈ pairs ↔ Geometry.stationaryPair p q h u v) ∧
      ∀ x y : ℝ, Geometry.stationary p q 1 h x y → Geometry.hessianDet p q h x y ≠ 0 := by
  obtain ⟨w,hw⟩ := witness
  have ha : 0 < a := by linarith [a_bounds.1]
  have ha' : a < 1 := by linarith [a_bounds.2]
  have hn : 0 < n := by linarith [n_bounds.1]
  obtain ⟨pts,hp,hm,hj⟩ := w.five_points ha hn n_sq
  obtain ⟨p,q,h,ho,hd,hh,_,hr,hpt,hdet⟩ := Geometry.five_at_ratio ha ha' hn n_sq
    w.hl (w.hla.trans ha') pts hp hm hj
  refine ⟨p,q,h,ho,?_,hh,hr.trans hw,hpt,hdet⟩
  rw [hd, a, ← Real.cos_pi_sub,
      Real.arccos_cos (by linarith [Real.pi_pos]) (by linarith [Real.pi_pos])]
  ring

#print axioms FivePairs.Exact164.simulation

end FivePairs.Exact164
