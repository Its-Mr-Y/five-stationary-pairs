module

public import Presentation
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.FinCases

/-! The cubic Bézout matrix and the projection of a finite algebra. -/

@[expose] public section
noncomputable section
namespace FivePairs.Cubic
open Polynomial Matrix Presentation

abbrev Coeff := Fin 4 → ℝ[X]

def minor (f g : Coeff) (i j : Fin 4) := f i * g j - g i * f j

def bez (f g : Coeff) : Matrix (Fin 3) (Fin 3) ℝ[X] :=
  let m := minor f g
  !![m 0 1, m 0 2, m 0 3;
     m 0 2, m 1 2 + m 0 3, m 1 3;
     m 0 3, m 1 3, m 2 3]

variable {B : Type} [CommRing B] [Algebra ℝ B]

def cubic (t v : B) (f : Coeff) : B :=
  aeval t (f 0) + aeval t (f 1)*v + aeval t (f 2)*v^2 + aeval t (f 3)*v^3

def powers (v : B) : Fin 3 → B := ![1, v, v^2]

/-- Each column of the symmetric Bézout matrix gives a relation among
1, v and v². This version works inside algebras with nilpotents. -/
theorem relations (t v : B) (f g : Coeff) (hf : cubic t v f = 0) (hg : cubic t v g = 0)
    (j : Fin 3) : combine t (powers v) (fun i => bez f g i j) = 0 := by
  let d (r : Coeff) : B := aeval t (r 1) + aeval t (r 2)*v + aeval t (r 3)*v^2
  let e (r : Coeff) : B := aeval t (r 2) + aeval t (r 3)*v
  fin_cases j
  · trans cubic t v f * d g - cubic t v g * d f
    · simp [combine, powers, Fin.sum_univ_succ, bez, minor, cubic, d]
      ring
    · rw [hf, hg]; ring
  · trans cubic t v f * e g - cubic t v g * e f
    · simp [combine, powers, Fin.sum_univ_succ, bez, minor, cubic, e]
      ring
    · rw [hf, hg]; ring
  · trans cubic t v f * aeval t (g 3) - cubic t v g * aeval t (f 3)
    · simp [combine, powers, Fin.sum_univ_succ, bez, minor, cubic]
      ring
    · rw [hf, hg]; ring

/-- t and v generate the algebra, phrased as induction on linear combinations
of their monomials. -/
def Generated (t v : B) : Prop :=
  ∀ P : B → Prop, (∀ r, P (algebraMap ℝ B r)) →
    (∀ x y, P x → P y → P (x+y)) → (∀ x, P x → P (t*x)) →
    (∀ x, P x → P (v*x)) → ∀ x, P x

theorem span (t v : B) (gen : Generated t v) (g : Coeff)
    (hg : cubic t v g = 0) (r : ℝ[X]) (hr : r * g 3 = 1) :
    ∀ x : B, ∃ p, combine t (powers v) p = x := by
  apply gen (fun x => ∃ p, combine t (powers v) p = x)
  · intro c
    refine ⟨![C c,0,0], ?_⟩
    simp [combine, powers, Fin.sum_univ_succ]
  · rintro _ _ ⟨p, rfl⟩ ⟨q, rfl⟩
    refine ⟨p+q, ?_⟩
    simp [combine, add_mul, Finset.sum_add_distrib]
  · rintro _ ⟨p, rfl⟩
    refine ⟨fun j => X * p j, ?_⟩
    simp [combine, mul_assoc, Finset.mul_sum]
  · rintro _ ⟨p, rfl⟩
    refine ⟨![-p 2*r*g 0, p 0-p 2*r*g 1, p 1-p 2*r*g 2], ?_⟩
    have hi : aeval t r * aeval t (g 3) = 1 := by rw [← map_mul, hr, map_one]
    trans v * combine t (powers v) p - aeval t (p 2)*aeval t r*cubic t v g +
      aeval t (p 2)*v^3*(aeval t r * aeval t (g 3) - 1)
    · simp [combine, powers, Fin.sum_univ_succ, cubic]
      ring
    · rw [hg, hi]; ring

theorem projected {n : Type} [Fintype n] [DecidableEq n]
    (b : Module.Basis n ℝ B) (t v : B) (gen : Generated t v)
    (split : (Algebra.leftMulMatrix b t).charpoly.Splits)
    (f g : Coeff) (hf : cubic t v f = 0) (hg : cubic t v g = 0)
    (r : ℝ[X]) (hr : r * g 3 = 1) (hne : (bez f g).det ≠ 0) :
    Module.finrank ℝ B ≤ (bez f g).det.roots.card :=
  dimension_bound b t (powers v) (bez f g) (relations t v f g hf hg)
    (span t v gen g hg r hr) split hne

#print axioms FivePairs.Cubic.projected
end FivePairs.Cubic
