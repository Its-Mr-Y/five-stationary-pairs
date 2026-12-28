module

public import PointCount
public import Geometry

/-! The actual two cubic equations after the change
t = n(x+ky) and v = ny, with n² = 1 − a². -/

@[expose] public section
noncomputable section
namespace FivePairs.Slope
open Polynomial Cubic

def first (a n h b d W k : ℝ) : Coeff :=
  ![X^3 + C (n^2*(1-a*h^2))*X - C (n^4*h^2*b),
    C (-3*k)*X^2 + C (2*n^2*h*d)*X - C (n^2*(2*h*W+k*(1-a*h^2))),
    C (3*k^2+a)*X + C (n^2*(b-2*k*h*d)),
    C (-k*(k^2+a))]

def second (a n h b d W k : ℝ) : Coeff :=
  ![C (n^2*h*d)*X^2 - C (2*n^2*h*W)*X - C (n^4*h*d),
    C a*X^2 + C (n^2*(2*b-2*k*h*d))*X + C (n^2*(h^2-a+2*h*k*W)),
    C (-2*k*a)*X + C (n^2*(h*d*k^2-2*k*b)),
    C (1+a*k^2)]

def elim (a n h b d W k : ℝ) :=
  (bez (first a n h b d W k) (second a n h b d W k)).det

theorem unit_lead {a : ℝ} (ha : 0 < a) (n h b d W k : ℝ) :
    C (1+a*k^2)⁻¹ * second a n h b d W k 3 = 1 := by
  have hne : 1+a*k^2 ≠ 0 := by positivity
  change C _ * C (1+a*k^2) = 1
  rw [← map_mul, inv_mul_cancel₀ hne, map_one]

variable {ι : Type}
def t (n k : ℝ) (x y : ι → ℝ) : ι → ℝ := fun i => n*(x i+k*y i)
def v (n : ℝ) (y : ι → ℝ) : ι → ℝ := fun i => n*y i

theorem eq_first (a n h b d W k : ℝ) (x y : ι → ℝ) (i : ι) :
    cubic (t n k x y) (v n y) (first a n h b d W k) i =
      n^3 * Geometry.F a n h b d W (x i) (y i) := by
  simp [cubic, first, t, v, Geometry.F]
  ring

theorem eq_second (a n h b d W k : ℝ) (x y : ι → ℝ) (i : ι) :
    cubic (t n k x y) (v n y) (second a n h b d W k) i =
      n^3 * Geometry.G a n h b d W (x i) (y i) := by
  simp [cubic, second, t, v, Geometry.G]
  ring

/-- Projection need not be injective on the real stationary pairs. -/
theorem count [Fintype ι] {a n : ℝ} (ha : 0 < a) (hn : 0 < n)
    (h b d W k : ℝ) (x y : ι → ℝ) (hinj : Function.Injective fun i => (x i, y i))
    (hf : ∀ i, Geometry.F a n h b d W (x i) (y i) = 0)
    (hg : ∀ i, Geometry.G a n h b d W (x i) (y i) = 0)
    (hne : elim a n h b d W k ≠ 0) :
    Fintype.card ι ≤ (elim a n h b d W k).roots.card := by
  apply points_le (t n k x y) (v n y) _ (first a n h b d W k) (second a n h b d W k)
    _ _ _ (unit_lead ha n h b d W k) hne
  · intro i j e
    apply hinj
    have e' := Prod.mk.inj e
    have hy := mul_left_cancel₀ hn.ne' e'.2
    have hx := mul_left_cancel₀ hn.ne' e'.1
    simp only [hy, add_left_inj] at hx
    exact Prod.ext hx hy
  · ext i
    rw [eq_first, hf, mul_zero]
    rfl
  · ext i
    rw [eq_second, hg, mul_zero]
    rfl

structure Top (p : ℝ[X]) (m : ℕ) (c : ℝ) : Prop where
  bound : p.natDegree ≤ m
  coeff : p.coeff m = c

namespace Top
variable {p q : ℝ[X]} {m l : ℕ} {c e : ℝ}

theorem mul (h : Top p m c) (g : Top q l e) : Top (p*q) (m+l) (c*e) :=
  ⟨natDegree_mul_le.trans (Nat.add_le_add h.bound g.bound),
    by rw [coeff_mul_add_eq_of_natDegree_le h.bound g.bound, h.coeff, g.coeff]⟩

theorem sub (h : Top p m c) (g : Top q m e) : Top (p-q) m (c-e) :=
  ⟨natDegree_sub_le _ _ |>.trans (max_le h.bound g.bound),
    by rw [coeff_sub, h.coeff, g.coeff]⟩

theorem add (h : Top p m c) (g : Top q m e) : Top (p+q) m (c+e) :=
  ⟨natDegree_add_le _ _ |>.trans (max_le h.bound g.bound),
    by rw [coeff_add, h.coeff, g.coeff]⟩

theorem raise (h : Top p m c) (hl : m < l) : Top p l 0 :=
  ⟨h.bound.trans hl.le, coeff_eq_zero_of_natDegree_lt (h.bound.trans_lt hl)⟩

theorem con (a : ℝ) : Top (C a) 0 a := ⟨by simp, by simp⟩

theorem powX (k : ℕ) : Top ((X : ℝ[X])^k) k 1 := ⟨by simp, by simp⟩

theorem cx (a : ℝ) : Top (C a * X) 1 a := by
  simpa using (con a).mul (powX 1)

theorem cx₂ (a : ℝ) : Top (C a * X^2) 2 a := by
  simpa using (con a).mul (powX 2)
end Top

set_option maxHeartbeats 1000000 in
theorem leading (a n h b d W k : ℝ) :
    Top (elim a n h b d W k) 9 (-(1-a^2)^2) := by
  let f := first a n h b d W k
  let g := second a n h b d W k
  have f0 : Top (f 0) 3 1 := by
    simpa only [add_zero, sub_zero] using! ((Top.powX 3).add ((Top.cx (n^2*(1-a*h^2))).raise (by decide : 1 < 3))).sub
      ((Top.con (n^4*h^2*b)).raise (by decide : 0 < 3))
  have f1 : Top (f 1) 2 (-3*k) := by
    simpa only [add_zero, sub_zero] using! ((Top.cx₂ (-3*k)).add ((Top.cx (2*n^2*h*d)).raise (by decide : 1 < 2))).sub
      ((Top.con (n^2*(2*h*W+k*(1-a*h^2)))).raise (by decide : 0 < 2))
  have f2 : Top (f 2) 1 (3*k^2+a) := by
    simpa only [add_zero, sub_zero] using! (Top.cx (3*k^2+a)).add
      ((Top.con (n^2*(b-2*k*h*d))).raise (by decide : 0 < 1))
  have f3 : Top (f 3) 0 (-k*(k^2+a)) := Top.con _
  have g0 : Top (g 0) 3 0 := by
    exact (((Top.cx₂ (n^2*h*d)).sub ((Top.cx (2*n^2*h*W)).raise (by decide : 1 < 2))).sub
      ((Top.con (n^4*h*d)).raise (by decide : 0 < 2))).raise (by decide : 2 < 3)
  have g1 : Top (g 1) 2 a := by
    simpa only [add_zero, sub_zero] using! ((Top.cx₂ a).add ((Top.cx (n^2*(2*b-2*k*h*d))).raise (by decide : 1 < 2))).add
      ((Top.con (n^2*(h^2-a+2*h*k*W))).raise (by decide : 0 < 2))
  have g2 : Top (g 2) 1 (-2*k*a) := by
    simpa only [add_zero, sub_zero] using! (Top.cx (-2*k*a)).add
      ((Top.con (n^2*(h*d*k^2-2*k*b))).raise (by decide : 0 < 1))
  have g3 : Top (g 3) 0 (1+a*k^2) := Top.con _
  have A := (f0.mul g1).sub (g0.mul f1)
  have B := (f0.mul g2).sub (g0.mul f2)
  have D := (f0.mul g3).sub (g0.mul f3)
  have E := ((f1.mul g2).sub (g1.mul f2)).add D
  have F := (f1.mul g3).sub (g1.mul f3)
  have G := (f2.mul g3).sub (g2.mul f3)
  have H := ((((((A.mul E).mul G).sub ((A.mul F).mul F)).sub ((B.mul B).mul G)).add
    ((B.mul F).mul D)).add ((D.mul B).mul F)).sub ((D.mul E).mul D)
  unfold elim
  rw [Matrix.det_fin_three]
  convert! H using 1
  ring

theorem nonzero {a : ℝ} (ha : 0 < a) (ha' : a < 1) (n h b d W k : ℝ) :
    elim a n h b d W k ≠ 0 := by
  intro he
  have hc := (leading a n h b d W k).coeff
  rw [he, coeff_zero] at hc
  have hh : 0 < 1-a^2 := by nlinarith
  exact (neg_neg_of_pos (pow_pos hh 2)).ne hc.symm


def Q (a n h b d W k : ℝ) : ℝ[X] :=
  C (-(1-a^2)^2)⁻¹ * elim a n h b d W k

theorem scale_ne {a : ℝ} (ha : 0 < a) (ha' : a < 1) : -(1-a^2)^2 ≠ 0 := by
  have hh : 0 < 1-a^2 := by nlinarith
  exact (neg_neg_of_pos (pow_pos hh 2)).ne

theorem monic_top {a : ℝ} (ha : 0 < a) (ha' : a < 1) (n h b d W k : ℝ) :
    Top (Q a n h b d W k) 9 1 := by
  have H := (Top.con (-(1-a^2)^2)⁻¹).mul (leading a n h b d W k)
  rw [inv_mul_cancel₀ (scale_ne ha ha')] at H
  exact H

theorem expand {p : ℝ[X]} (hp : Top p 9 1) :
    p = projection (p.coeff 8) (p.coeff 7) (p.coeff 6) (p.coeff 5) (p.coeff 4)
      (p.coeff 3) (p.coeff 2) (p.coeff 1) (p.coeff 0) := by
  have he := p.as_sum_range_C_mul_X_pow' (show p.natDegree < 10 from Nat.lt_succ_of_le hp.bound)
  refine he.trans ?_
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, hp.coeff, projection]
  simp
  ring

def signTest (p : ℝ[X]) : Prop :=
  let P := quintic (p.coeff 8) (p.coeff 7) (p.coeff 6) (p.coeff 5) (p.coeff 4)
  ∀ x : ℝ, P.IsRoot x → 0 < P.derivative.eval x

theorem five_roots {a : ℝ} (ha : 0 < a) (ha' : a < 1) (n h b d W k : ℝ)
    (sign : signTest (Q a n h b d W k)) : (elim a n h b d W k).roots.card ≤ 5 := by
  let p := Q a n h b d W k
  have hx : p.roots = (elim a n h b d W k).roots := by
    exact roots_C_mul _ (inv_ne_zero (scale_ne ha ha'))
  rw [← hx]
  unfold p
  rw [expand (monic_top ha ha' n h b d W k)]
  exact five_of_quintic _ _ _ _ _ _ _ _ _ sign

#print axioms FivePairs.Slope.leading
#print axioms FivePairs.Slope.five_roots
end FivePairs.Slope
