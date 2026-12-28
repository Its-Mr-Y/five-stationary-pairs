module

public import Mathlib.Analysis.Calculus.LocalExtr.Polynomial
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Ring

@[expose] public section

/-!
Section 4 of `five-pairs.md`, for one fixed configuration and slope.
The variables a through e stand for C₁ through C₅. Both charts use the
same coefficients. This file proves the change of variables, the initial
Bernstein formulas and the sign test. Coverage by accepted subintervals
and the parameter boxes supplying the coefficients remain separate inputs.
-/

noncomputable section
open Polynomial

namespace FivePairs.Compact

/-- Definitionally equal to the quintic of FivePairs.lean. -/
def poly (a b c d e : ℝ) : ℝ[X] :=
  126*X^5 + 70*C a*X^4 + 35*C b*X^3 + 15*C c*X^2 + 5*C d*X + C e

/-- Degree five Bernstein evaluation, with controls in ascending order. -/
def bern5 (a b c d e f u : ℝ) : ℝ :=
  a*(1-u)^5 + 5*b*u*(1-u)^4 + 10*c*u^2*(1-u)^3 +
    10*d*u^3*(1-u)^2 + 5*e*u^4*(1-u) + f*u^5

/-- Degree four Bernstein evaluation, with controls in ascending order. -/
def bern4 (a b c d e u : ℝ) : ℝ :=
  a*(1-u)^4 + 4*b*u*(1-u)^3 + 6*c*u^2*(1-u)^2 + 4*d*u^3*(1-u) + e*u^4

def valueChart (a b c d e s u : ℝ) : ℝ :=
  bern5 (s*e) d (3/2*s*c) (7/2*b) (14*s*a) 126 u

def slopeChart (a b c d s u : ℝ) : ℝ :=
  bern4 (5*d) (15/2*s*c) (35/2*b) (70*s*a) 630 u

theorem value_formula (a b c d e : ℝ) {s u : ℝ}
    (hs : s = 1 ∨ s = -1) (hu : u < 1) :
    valueChart a b c d e s u =
      s * (1-u)^5 * (poly a b c d e).eval (s*u/(1-u)) := by
  have h : 1-u ≠ 0 := (sub_pos.mpr hu).ne'
  unfold valueChart bern5 poly
  simp only [eval_add, eval_mul, eval_pow, eval_C, eval_X, eval_ofNat]
  rcases hs with rfl | rfl <;> field_simp <;> ring

theorem slope_formula (a b c d e : ℝ) {s u : ℝ}
    (hs : s = 1 ∨ s = -1) (hu : u < 1) :
    slopeChart a b c d s u =
      (1-u)^4 * (poly a b c d e).derivative.eval (s*u/(1-u)) := by
  have h : 1-u ≠ 0 := (sub_pos.mpr hu).ne'
  unfold slopeChart bern4 poly
  simp only [derivative_add, derivative_mul, derivative_ofNat, derivative_X_pow,
    derivative_X, derivative_C, Nat.reduceSub, eval_add, eval_mul,
    eval_pow, eval_C, eval_X, eval_ofNat, eval_zero, eval_one]
  rcases hs with rfl | rfl <;> field_simp <;> ring

theorem bern4_pos {a b c d e u : ℝ}
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d) (he : 0 < e)
    (hu : u ∈ Set.Icc (0 : ℝ) 1) : 0 < bern4 a b c d e u := by
  obtain ⟨hlo, hhi⟩ := hu
  rcases hhi.eq_or_lt with rfl | h
  · simpa [bern4] using he
  have : 0 < 1-u := sub_pos.mpr h
  unfold bern4
  positivity

theorem bern5_pos {a b c d e f u : ℝ}
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d) (he : 0 < e) (hf : 0 < f)
    (hu : u ∈ Set.Icc (0 : ℝ) 1) : 0 < bern5 a b c d e f u := by
  obtain ⟨hlo, hhi⟩ := hu
  rcases hhi.eq_or_lt with rfl | h
  · simpa [bern5] using hf
  have : 0 < 1-u := sub_pos.mpr h
  unfold bern5
  positivity

theorem bern5_neg {a b c d e f u : ℝ}
    (ha : a < 0) (hb : b < 0) (hc : c < 0) (hd : d < 0) (he : e < 0) (hf : f < 0)
    (hu : u ∈ Set.Icc (0 : ℝ) 1) : bern5 a b c d e f u < 0 := by
  have h := bern5_pos (neg_pos.mpr ha) (neg_pos.mpr hb) (neg_pos.mpr hc)
    (neg_pos.mpr hd) (neg_pos.mpr he) (neg_pos.mpr hf) hu
  unfold bern5 at h ⊢
  linarith only [h]

private theorem nonneg_chart (x : ℝ) (hx : 0 ≤ x) :
    ∃ u ∈ Set.Ico (0 : ℝ) 1, u/(1-u) = x := by
  have h : 0 < 1+x := by linarith
  have hu : x/(1+x) < 1 := (div_lt_iff₀ h).mpr (by linarith)
  refine ⟨x/(1+x), ⟨by positivity, hu⟩, ?_⟩
  rw [div_eq_iff (sub_pos.mpr hu).ne']
  field_simp
  ring

/-- Every finite real parameter occurs in at least one chart. -/
theorem chart_cover (x : ℝ) :
    ∃ s : ℝ, (s = 1 ∨ s = -1) ∧ ∃ u ∈ Set.Ico (0 : ℝ) 1, s*u/(1-u) = x := by
  rcases le_total 0 x with hx | hx
  · obtain ⟨u, hu, h⟩ := nonneg_chart x hx
    exact ⟨1, Or.inl rfl, u, hu, by simpa using h⟩
  · obtain ⟨u, hu, h⟩ := nonneg_chart (-x) (neg_nonneg.mpr hx)
    exact ⟨-1, Or.inr rfl, u, hu, by rw [neg_one_mul, neg_div, h, neg_neg]⟩

/-- The two sign tests imply the hypothesis of FivePairs.five_of_quintic. -/
theorem upward_of_charts (a b c d e : ℝ)
    (test : ∀ s : ℝ, (s = 1 ∨ s = -1) → ∀ u ∈ Set.Ico (0 : ℝ) 1,
      valueChart a b c d e s u ≠ 0 ∨ 0 < slopeChart a b c d s u) :
    ∀ x : ℝ, (poly a b c d e).IsRoot x → 0 < (poly a b c d e).derivative.eval x := by
  intro x hx
  obtain ⟨s, hs, u, hu, rfl⟩ := chart_cover x
  have ht := test s hs u hu
  rw [value_formula a b c d e hs hu.2, slope_formula a b c d e hs hu.2] at ht
  have hd := ht.resolve_left (by rw [not_ne_iff, show (poly a b c d e).eval _ = 0 from hx, mul_zero])
  exact pos_of_mul_pos_right hd (by positivity)

/-- A finite proof of the sign test on a closed interval parametrized by [0,1].
At a leaf only the polynomial used in the sign test needs a Bernstein expansion.
A split requires proofs for *both* halves, including their common midpoint. -/
inductive Certified : (ℝ → ℝ) → (ℝ → ℝ) → Prop where
  | positive {a b c d e f : ℝ} {q : ℝ → ℝ} :
      0 < a → 0 < b → 0 < c → 0 < d → 0 < e → 0 < f →
      Certified (bern5 a b c d e f) q
  | negative {a b c d e f : ℝ} {q : ℝ → ℝ} :
      a < 0 → b < 0 → c < 0 → d < 0 → e < 0 → f < 0 →
      Certified (bern5 a b c d e f) q
  | increasing {a b c d e : ℝ} {p : ℝ → ℝ} :
      0 < a → 0 < b → 0 < c → 0 < d → 0 < e →
      Certified p (bern4 a b c d e)
  | split {p q : ℝ → ℝ} :
      Certified (fun v => p (v/2)) (fun v => q (v/2)) →
      Certified (fun v => p ((1+v)/2)) (fun v => q ((1+v)/2)) →
      Certified p q

theorem Certified.sound {p q : ℝ → ℝ} (cert : Certified p q) :
    ∀ u ∈ Set.Icc (0 : ℝ) 1, p u ≠ 0 ∨ 0 < q u := by
  induction cert with
  | positive ha hb hc hd he hf =>
    exact fun _ hu => Or.inl (bern5_pos ha hb hc hd he hf hu).ne'
  | negative ha hb hc hd he hf =>
    exact fun _ hu => Or.inl (bern5_neg ha hb hc hd he hf hu).ne
  | increasing ha hb hc hd he =>
    exact fun _ hu => Or.inr (bern4_pos ha hb hc hd he hu)
  | split _ _ left right =>
    rintro u ⟨hlo, hhi⟩
    rcases le_total u (1/2) with h | h
    · have hl := left (2*u) ⟨by linarith, by linarith⟩
      simpa only [show 2*u/2 = u by ring] using hl
    · have hr := right (2*u-1) ⟨by linarith, by linarith⟩
      simpa only [show (1+(2*u-1))/2 = u by ring] using hr

/-- Two finite interval certificates at the same slope suffice. -/
theorem upward_of_certificates (a b c d e : ℝ)
    (plus : Certified (valueChart a b c d e 1) (slopeChart a b c d 1))
    (minus : Certified (valueChart a b c d e (-1)) (slopeChart a b c d (-1))) :
    ∀ x : ℝ, (poly a b c d e).IsRoot x → 0 < (poly a b c d e).derivative.eval x := by
  apply upward_of_charts
  intro s hs u hu
  have hu' : u ∈ Set.Icc (0 : ℝ) 1 := ⟨hu.1, hu.2.le⟩
  rcases hs with rfl | rfl
  · exact plus.sound u hu'
  · exact minus.sound u hu'

#print axioms FivePairs.Compact.upward_of_charts
#print axioms FivePairs.Compact.Certified.sound
#print axioms FivePairs.Compact.upward_of_certificates

end FivePairs.Compact
