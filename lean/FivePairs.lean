module

public import Mathlib.Analysis.Calculus.LocalExtr.Polynomial
public import Mathlib.Algebra.Polynomial.FieldDivision
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.NormNum
import Mathlib.Analysis.Calculus.LocalExtr.Rolle
import Mathlib.Analysis.Calculus.Deriv.Polynomial

@[expose] public section

/-!
The univariate step of §2 and the rescaling inequalities of §5 of `five-pairs.md`.
The hypotheses explicitly separate this argument from the geometric
projection, its multiplicities, and the parameter-space sign certificates.
-/

open Polynomial

namespace FivePairs

/-- Two different upward crossings force another root strictly between them. -/
theorem between_upward (p : ℝ[X]) {x y : ℝ}
    (hx : p.IsRoot x) (hy : p.IsRoot y) (hxy : x < y)
    (dx : 0 < p.derivative.eval x) (dy : 0 < p.derivative.eval y) :
    ∃ z ∈ Set.Ioo x y, p.IsRoot z := by
  obtain ⟨q, hq⟩ := dvd_iff_isRoot.mpr hx
  have hyq : q.IsRoot y := by
    simpa [IsRoot, hq, sub_ne_zero.mpr hxy.ne'] using hy
  obtain ⟨r, hr⟩ := dvd_iff_isRoot.mpr hyq
  have hu : 0 < (x - y) * r.eval x := by
    simpa [hq, hr, derivative_mul, derivative_X_sub_C] using dx
  have hv : 0 < (y - x) * r.eval y := by
    simpa [hq, hr, derivative_mul, derivative_X_sub_C] using dy
  have ha := neg_of_mul_pos_right hu (sub_nonpos.mpr hxy.le)
  have hb := pos_of_mul_pos_right hv (sub_nonneg.mpr hxy.le)
  obtain ⟨z, hz, hz0⟩ := intermediate_value_Ioo hxy.le r.continuousOn
    (show (0 : ℝ) ∈ Set.Ioo (r.eval x) (r.eval y) from ⟨ha, hb⟩)
  exact ⟨z, hz, by simp [IsRoot, hq, hr, hz0]⟩

/-- Count real roots with multiplicity. No degree assumption is needed. -/
theorem roots_of_upward (p : ℝ[X])
    (up : ∀ x : ℝ, p.IsRoot x → 0 < p.derivative.eval x) :
    p.roots.card ≤ 1 := by
  classical
  by_cases hp : p = 0
  · simp [hp]
  have simple : p.roots.Nodup := by
    apply Multiset.nodup_iff_count_le_one.mpr
    intro x
    rw [count_roots]
    apply le_of_not_gt
    intro h
    obtain ⟨hx, hd⟩ := (one_lt_rootMultiplicity_iff_isRoot hp).mp h
    exact (up x hx).ne' hd
  rw [← Multiset.toFinset_card_of_nodup simple]
  suffices bound : p.roots.toFinset.card ≤ (∅ : Finset ℝ).card + 1 by
    simpa using bound
  apply Finset.card_le_of_interleaved
  intro x hx y hy hxy gap
  rw [Multiset.mem_toFinset, mem_roots hp] at hx hy
  obtain ⟨z, hz, hz0⟩ := between_upward p hx hy hxy (up x hx) (up y hy)
  exact (gap z (by rwa [Multiset.mem_toFinset, mem_roots hp]) hz).elim

/-- Four applications of Rolle's inequality, including repeated roots. -/
theorem fourth_bound (q : ℝ[X])
    (up : ∀ x : ℝ, q.derivative.derivative.derivative.derivative.IsRoot x →
        0 < q.derivative.derivative.derivative.derivative.derivative.eval x) :
    q.roots.card ≤ 5 := by
  have h0 := q.card_roots_le_derivative
  have h1 := q.derivative.card_roots_le_derivative
  have h2 := q.derivative.derivative.card_roots_le_derivative
  have h3 := q.derivative.derivative.derivative.card_roots_le_derivative
  have h4 := roots_of_upward _ up
  omega

/-- The degree-nine polynomial after projection. -/
noncomputable def projection (a b c d e f g h i : ℝ) : ℝ[X] :=
  X^9 + C a*X^8 + C b*X^7 + C c*X^6 + C d*X^5 + C e*X^4 +
    C f*X^3 + C g*X^2 + C h*X + C i

/-- The quintic used in the sign tests, in descending degree. -/
noncomputable def quintic (a b c d e : ℝ) : ℝ[X] :=
  126*X^5 + 70*C a*X^4 + 35*C b*X^3 + 15*C c*X^2 + 5*C d*X + C e

theorem normalization (a b c d e f g h i : ℝ) :
    (projection a b c d e f g h i).derivative.derivative.derivative.derivative =
      C (24 : ℝ) * quintic a b c d e := by
  unfold projection quintic
  simp only [derivative_add, derivative_C_mul, derivative_X_pow, derivative_X,
    derivative_C, derivative_natCast_mul,
    Nat.reduceSub, pow_one, mul_one, add_zero, C_eq_natCast, map_ofNat]
  norm_num
  ring

/-- The paper's conditional five-root bound for every choice of coefficients. -/
theorem five_of_quintic (a b c d e f g h i : ℝ)
    (sign : ∀ x : ℝ, (quintic a b c d e).IsRoot x →
      0 < (quintic a b c d e).derivative.eval x) :
    (projection a b c d e f g h i).roots.card ≤ 5 := by
  apply fourth_bound
  intro x hx
  rw [normalization] at hx ⊢
  have hp : (quintic a b c d e).IsRoot x := by
    simpa [IsRoot] using hx
  rw [derivative_C_mul, eval_mul, eval_C]
  exact mul_pos (by norm_num) (sign x hp)

#print axioms FivePairs.five_of_quintic

/-! Section 5. Here R = s² and (a,b,c,d,e) = (D₁,D₂,D₃,D₄,D₅). -/
namespace Rescaling

noncomputable def scaled (s a b c d e v : ℝ) : ℝ :=
  e + 5*s*d*v + 15*s^2*c*v^2 + 35*s*b*v^3 + 70*s^4*a*v^4 + 126*s^3*v^5

noncomputable def T (s a b : ℝ) : ℝ := 105*b - 32*(s^2*a)^2
noncomputable def J (s c : ℝ) : ℝ := 30*s*c
noncomputable def quad (t j l v : ℝ) : ℝ := t*v^2 + j*v + l

theorem scaled_eq (s a b c d e v : ℝ) :
    (quintic (s^2*a) b (s^2*c) (s^2*d) (s^2*e)).eval (s*v) =
    s^2 * scaled s a b c d e v := by
  unfold quintic scaled
  simp
  ring

/-- The slack in the lower bound is the sum of two squares with positive weights. -/
theorem derivative_bound (s a b c d e v : ℝ) :
    s^2 * quad (T s a b) (J s c) (5*d) v ≤
    (quintic (s^2*a) b (s^2*c) (s^2*d) (s^2*e)).derivative.eval (s*v) := by
  unfold quintic T J quad
  simp only [derivative_add, derivative_mul, derivative_C, derivative_X_pow]
  simp
  linarith only [sq_nonneg (3*s^2*v^2 + 2/3*s^3*a*v), sq_nonneg (s^3*a*v)]

theorem everywhere {t j l : ℝ} (ht : 0 < t) (hd : j^2 < 4*t*l) (v : ℝ) :
    0 < quad t j l v := by
  apply pos_of_mul_pos_right _ ht.le
  unfold quad
  linarith only [sq_nonneg (2*t*v + j), hd]

theorem tails {t j l m v : ℝ} (ht : 0 < t) (hs : |j| < 2*t*m)
    (hm : 0 < t*m^2 - |j| * m + l) (hv : m ≤ |v|) :
    0 < quad t j l v := by
  have hpos := mul_nonneg (sub_nonneg.mpr hv) (sub_nonneg.mpr hs.le)
  have hsq := mul_nonneg ht.le (sq_nonneg (|v| - m))
  have hj := neg_abs_le (j*v)
  rw [abs_mul] at hj
  have hq : 0 < t*|v|^2 - |j| * |v| + l := by linarith only [hpos, hsq, hm]
  rw [sq_abs] at hq
  unfold quad
  linarith only [hj, hq]

/-- Given a certificate for the rescaled domain, the projection has ≤ 5 real
roots with multiplicity. The second alternative still needs the finite-interval check. -/
theorem five_of_rescaled (s a b c d e f g h i : ℝ) (hs : 0 < s)
    (ht : 0 < T s a b)
    (cert : (J s c)^2 < 4*T s a b*(5*d) ∨
      ∃ m : ℝ, |J s c| < 2*T s a b*m ∧ 0 < T s a b*m^2 - |J s c| * m + 5*d ∧
        ∀ v : ℝ, |v| < m → scaled s a b c d e v = 0 →
          0 < quad (T s a b) (J s c) (5*d) v) :
    (projection (s^2*a) b (s^2*c) (s^2*d) (s^2*e) f g h i).roots.card ≤ 5 := by
  apply five_of_quintic
  intro x hx
  let v := x / s
  have heq : x = s * v := (mul_div_cancel₀ x hs.ne').symm
  rw [heq] at hx ⊢
  apply lt_of_lt_of_le _ (derivative_bound s a b c d e v)
  apply mul_pos (pow_pos hs 2)
  rcases cert with hall | ⟨m, hj, hm, hfinite⟩
  · exact everywhere ht hall v
  rcases lt_or_ge |v| m with hv | hv
  · apply hfinite v hv
    rw [IsRoot, scaled_eq] at hx
    exact (mul_eq_zero.mp hx).resolve_left (pow_ne_zero 2 hs.ne')
  · exact tails ht hj hm hv

#print axioms FivePairs.Rescaling.five_of_rescaled

end Rescaling

end FivePairs
