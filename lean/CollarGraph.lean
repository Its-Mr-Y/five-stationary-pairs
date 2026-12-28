module

public import CollarEstimates
public import FivePairs
public import Mathlib.Analysis.Calculus.Deriv.Slope

@[expose] public section

/-!
# Global zero graph of the first directional derivative

Every line parallel to the chosen unit direction meets the first equation
in exactly one simple root. The graph is differentiated via the cubic
divided difference, without using a complex implicit function theorem.
-/

noncomputable section

namespace FivePairs.Collar.Data
open Filter Topology

def order (P : Data) (w t : Plane) : ℕ := by
  classical
  exact if inner ℝ (P.hess w t) t = 0 then (if P.thirdHalf w t t = 0 then 3 else 2) else 1

def OrderBound (P : Data) : Prop :=
  ∀ {ι : Type} [Fintype ι] (w : ι → Plane), Function.Injective w →
    (∀ i, P.grad (w i) = 0) →
    ∃ (e : Plane) (t : ι → Plane), ‖e‖ = 1 ∧
      (∀ i, e 0*t i 1 - e 1*t i 0 = 1 ∧
        0 < inner ℝ (P.hess (w i) e) e ∧
        inner ℝ (P.hess (w i) e) (t i) = 0 ∧
        12*(P.thirdHalf (w i) e (t i))^2 <
          P.fourth (t i) * inner ℝ (P.hess (w i) e) e) ∧
      (∑ i, P.order (w i) (t i)) ≤ 3

def Regular (P : Data) (e : Plane) : Prop :=
  ‖e‖ = 1 ∧ ∀ w : Plane, inner ℝ e (P.grad w) = 0 →
      0 < inner ℝ (P.hess w e) e ∧
      ∀ v : Plane, ‖v‖ = 1 → inner ℝ (P.hess w e) v = 0 →
        0 < P.fourth v - 12*(P.thirdHalf w e v)^2 / inner ℝ (P.hess w e) e

def polynomial (P : Data) (e w : Plane) : Polynomial ℝ :=
  let C := Polynomial.C (R := ℝ)
  let X := Polynomial.X (R := ℝ)
  C (inner ℝ e (P.grad w)) +
  X*C (inner ℝ (P.hess w e) e) +
  X^2*C (P.thirdHalf w e e) +
  X^3*C (P.fourth e/6)

theorem eval_poly (P : Data) (e w : Plane) (x : ℝ) :
    (P.polynomial e w).eval x = inner ℝ e (P.grad (w+x • e)) := by
  rw [expansion, polynomial, fourth_eq]
  simp
  ring

theorem eval_slope (P : Data) (e w : Plane) (x : ℝ) :
    (P.polynomial e w).derivative.eval x = inner ℝ (P.hess (w+x • e) e) e := by
  simp [polynomial, Polynomial.derivative_mul]
  simp only [thirdHalf, fourth, hess, ← real_inner_self_eq_norm_sq]
  simp only [inner_add_left, inner_sub_left, real_inner_smul_left,
    inner_add_right, inner_sub_right, real_inner_smul_right]
  simp only [show ∀ a b : Plane, inner ℝ a b = a 0*b 0 + a 1*b 1 by
    intros; simp [PiLp.inner_apply, mul_comm,Fin.sum_univ_succ]]
  simp [M,cross,T]
  ring

private theorem bracket (P : Data) {e : Plane} (g : P.Good) (he : ‖e‖ = 1)
    (w : Plane) (y : ℝ) :
    ∃ r : ℝ, |y| < r ∧ (P.polynomial e w).eval (-r) < 0 ∧
      0 < (P.polynomial e w).eval r := by
  let A := inner ℝ e (P.grad w)
  let B := inner ℝ (P.hess w e) e
  let C := P.thirdHalf w e e
  let r := |y| + 2 + 2*(|A|+|B|+|C|)
  have hr : 1 ≤ r := by unfold r; linarith [abs_nonneg y, abs_nonneg A, abs_nonneg B, abs_nonneg C]
  have hr0 : 0 < r := by linarith
  have hR : |A| + |B| * r + |C| * r^2 < r^3*(P.fourth e/6) := by
    have h1 : |A|+|B|+|C| < r/2 := by unfold r; linarith [abs_nonneg y]
    have h2 : 1 ≤ r^2 := one_le_pow₀ hr
    have h3 : r ≤ r^2 := by nlinarith
    linarith only [mul_lt_mul_of_pos_right h1 (pow_pos hr0 2),
      mul_le_mul_of_nonneg_left h2 (abs_nonneg A),
      mul_le_mul_of_nonneg_left h3 (abs_nonneg B),
      mul_le_mul_of_nonneg_right (fourth_lower g he) (pow_nonneg hr0.le 3), pow_pos hr0 3]
  refine ⟨r, by unfold r; linarith [abs_nonneg A, abs_nonneg B, abs_nonneg C], ?_, ?_⟩
  · simp [polynomial]
    linarith only [hR, le_abs_self A, mul_le_mul_of_nonneg_right (neg_le_abs B) hr0.le,
      mul_le_mul_of_nonneg_right (le_abs_self C) (sq_nonneg r)]
  · simp [polynomial]
    linarith only [hR, neg_le_abs A, mul_le_mul_of_nonneg_right (neg_le_abs B) hr0.le,
      mul_le_mul_of_nonneg_right (neg_le_abs C) (sq_nonneg r)]

variable {P : Data} {e : Plane}

theorem unique_line (g : P.Good) (hr : P.Regular e) (w : Plane) :
    ∃! x : ℝ, inner ℝ e (P.grad (w+x • e)) = 0 := by
  let p := P.polynomial e w
  obtain ⟨r, hr0, hm, hp⟩ := bracket P g hr.1 w 0
  have hlt : -r ≤ r := by linarith only [hr0, abs_nonneg (0:ℝ)]
  obtain ⟨x, _, hx⟩ := intermediate_value_Ioo hlt p.continuousOn
    (show (0:ℝ) ∈ Set.Ioo (p.eval (-r)) (p.eval r) from ⟨hm,hp⟩)
  have hne : p ≠ 0 := by
    intro heq
    change 0 < p.eval r at hp
    simp [heq] at hp
  have hz : x ∈ p.roots := (Polynomial.mem_roots hne).mpr hx
  have hn := FivePairs.roots_of_upward p (by
    intro z h
    rw [eval_slope]
    exact (hr.2 _ (by rw [← eval_poly]; exact h)).1)
  have hn' : 0 < p.roots.card := Multiset.card_pos.mpr (by intro ht; simp [ht] at hz)
  obtain ⟨a,ha⟩ := Multiset.card_eq_one.mp (show p.roots.card = 1 by omega)
  refine ⟨x, by simpa only [eval_poly, p] using hx, ?_⟩
  intro y hy
  rw [← eval_poly] at hy
  have hy' : y ∈ p.roots := (Polynomial.mem_roots hne).mpr hy
  rw [ha,Multiset.mem_singleton] at hz hy'
  exact hy'.trans hz.symm

theorem signs (g : P.Good) (hr : P.Regular e) (w : Plane) {x : ℝ}
    (hx : inner ℝ e (P.grad (w+x • e)) = 0) (y : ℝ) :
    (inner ℝ e (P.grad (w+y • e)) < 0 ↔ y < x) ∧
    (0 < inner ℝ e (P.grad (w+y • e)) ↔ x < y) := by
  obtain ⟨r,hr0,hm,hp⟩ := bracket P g hr.1 w y
  obtain ⟨hl,hu⟩ := abs_lt.mp hr0
  have uniq := unique_line g hr w
  let p := P.polynomial e w
  have neg : p.eval y < 0 → y < x := by
    intro hy
    obtain ⟨z,hz,hz'⟩ := intermediate_value_Ioo hu.le p.continuousOn
      (show (0:ℝ) ∈ Set.Ioo (p.eval y) (p.eval r) from ⟨hy,hp⟩)
    have hh : z = x := uniq.unique (by simpa only [p,eval_poly] using hz') hx
    exact hh ▸ hz.1
  have pos : 0 < p.eval y → x < y := by
    intro hy
    obtain ⟨z,hz,hz'⟩ := intermediate_value_Ioo hl.le p.continuousOn
      (show (0:ℝ) ∈ Set.Ioo (p.eval (-r)) (p.eval y) from ⟨hm,hy⟩)
    have hh : z = x := uniq.unique (by simpa only [p,eval_poly] using hz') hx
    exact hh ▸ hz.2
  have zero : p.eval y = 0 → y = x := by
    intro hy
    exact uniq.unique (by simpa only [p,eval_poly] using hy) hx
  rw [← eval_poly]
  refine ⟨⟨neg, ?_⟩, ⟨pos, ?_⟩⟩
  · intro hlt
    rcases lt_trichotomy (p.eval y) 0 with h | h | h
    · exact h
    · exact (hlt.ne (zero h)).elim
    · exact (hlt.not_ge (pos h).le).elim
  · intro hlt
    rcases lt_trichotomy (p.eval y) 0 with h | h | h
    · exact (hlt.not_ge (neg h).le).elim
    · exact (hlt.ne' (zero h)).elim
    · exact h

theorem graph_continuous (g : P.Good) (hr : P.Regular e) (f : Plane)
    {u : ℝ → ℝ} (hu : ∀ y, inner ℝ e (P.grad (y • f + u y • e)) = 0) :
    Continuous u := by
  have hc (a : ℝ) : Continuous (fun y : ℝ => inner ℝ e (P.grad (y • f + a • e))) := by
    simp_rw [add_comm (_ • f), expansion]
    fun_prop
  apply continuous_iff_continuousAt.mpr
  intro y
  apply tendsto_order.mpr
  constructor
  · intro a ha
    have hs := (signs g hr _ (hu y) a).1.mpr ha
    have hlt := (hc a).continuousAt.eventually (gt_mem_nhds hs)
    exact hlt.mono fun x hx => (signs g hr _ (hu x) a).1.mp hx
  · intro a ha
    have hs := (signs g hr _ (hu y) a).2.mpr ha
    have hlt := (hc a).continuousAt.eventually (lt_mem_nhds hs)
    exact hlt.mono fun x hx => (signs g hr _ (hu x) a).2.mp hx

def diff (P : Data) (w e v : Plane) (t : ℝ) : ℝ :=
  inner ℝ (P.hess w e) v + t * P.thirdHalf w e v +
    t^2 * inner ℝ e (‖v‖^2 • v - (P.ε/3) • M v v)

theorem diff_eq (P : Data) (w e v : Plane) (t : ℝ) :
    inner ℝ e (P.grad (w+t • v)) = inner ℝ e (P.grad w) + t*P.diff w e v t := by
  rw [expansion,diff]
  ring

/-- Continuity of the divided difference along a line and with variable step. -/
private theorem diff_cont (P : Data) (w e v f : Plane) {u : ℝ → ℝ} (hu : Continuous u) :
    Continuous (fun t => P.diff (w + t • f) e v (u t)) := by
  have line (r : Plane) : Continuous (fun t : ℝ => inner ℝ e (P.grad (r+t • f))) := by
    simp_rw [expansion]
    fun_prop
  have hi (r : Plane) :
      inner ℝ (P.hess r e) v =
        (inner ℝ e (P.grad (r+v)) - inner ℝ e (P.grad (r+(-1:ℝ) • v)))/2 -
          inner ℝ e (‖v‖^2 • v - (P.ε/3) • M v v) := by
    have h := P.expansion r e v 1
    rw [one_smul] at h
    linarith only [h,P.expansion r e v (-1)]
  have hj (r : Plane) :
      P.thirdHalf r e v =
        (inner ℝ e (P.grad (r+v)) + inner ℝ e (P.grad (r+(-1:ℝ) • v)))/2 -
          inner ℝ e (P.grad r) := by
    have h := P.expansion r e v 1
    rw [one_smul] at h
    linarith only [h,P.expansion r e v (-1)]
  simp only [diff,hi,hj, add_right_comm w (_ • f) v, add_right_comm w (_ • f) ((-1:ℝ) • v)]
  have h₁ := line (w+v)
  have h₂ := line (w+(-1:ℝ) • v)
  have h₃ := line w
  fun_prop

def rate (P : Data) (w e f : Plane) : ℝ :=
  - inner ℝ (P.hess w e) f / inner ℝ (P.hess w e) e

theorem graph_deriv (g : P.Good) (hr : P.Regular e) (f : Plane)
    {u : ℝ → ℝ} (hu : ∀ y, inner ℝ e (P.grad (y • f + u y • e)) = 0) (y : ℝ) :
    HasDerivAt u (P.rate (y • f + u y • e) e f) y := by
  let w := y • f + u y • e
  let s := fun t => u (y+t) - u y
  let A := fun t => P.diff w e f t
  let B := fun t => P.diff (w+t • f) e e (s t)
  have hA : Continuous A := by unfold A diff; fun_prop
  have hB : Continuous B := P.diff_cont w e e f (by
    have hc := graph_continuous g hr f hu
    unfold s
    fun_prop)
  have hB0 : B 0 = inner ℝ (P.hess w e) e := by simp [B,diff,s]
  have hb : B 0 ≠ 0 := by rw [hB0]; exact (hr.2 _ (hu y)).1.ne'
  have hf : (fun t => -A t / B t) 0 = P.rate w e f := by
    simp only [hB0, rate]
    simp [A,diff]
  apply hasDerivAt_iff_tendsto_slope_zero.mpr
  have hg := ((hA.neg).continuousAt.div hB.continuousAt hb).tendsto
  change Tendsto (fun t => -A t / B t) _ (𝓝 ((fun t => -A t / B t) 0)) at hg
  rw [hf] at hg
  apply (hg.mono_left (nhdsWithin_le_nhds : 𝓝[≠] (0:ℝ) ≤ _)).congr'
  filter_upwards [self_mem_nhdsWithin, (hB.continuousAt.eventually_ne hb).filter_mono
    (nhdsWithin_le_nhds : 𝓝[≠] (0:ℝ) ≤ _)] with t ht ht'
  have hh := hu (y+t)
  rw [show (y+t) • f + u (y+t) • e = (w+t • f)+s t • e by
        unfold w s; rw [add_smul,sub_smul]; abel,
      diff_eq,diff_eq,show inner ℝ e (P.grad w) = 0 from hu y,zero_add] at hh
  change t*A t + s t*B t = 0 at hh
  change t ≠ 0 at ht
  change -A t / B t = t⁻¹ * s t
  field_simp
  linarith only [hh]

#print axioms FivePairs.Collar.Data.graph_deriv

end FivePairs.Collar.Data
