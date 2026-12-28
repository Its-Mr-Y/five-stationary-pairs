module

public import Slope

@[expose] public section

/-!
# The first five exact coefficients at projection slope zero

The second cubic has no quadratic term. Compute a generic determinant
of that shape and match the top coefficients to the sparse formulas
from `orbit-checks/sym.py`. No generated expressions are trusted.
-/

noncomputable section
namespace FivePairs.CornerEval
open Polynomial

private def det (a t r s u v m n p w z : ℝ) : ℝ[X] :=
  (Cubic.bez ![X^3+C u*X+C v, C r*X+C s, C a*X+C t, 0]
    ![C m*X^2+C n*X+C p, C a*X^2+C w*X+C z, 0,1]).det

private def c0 (a : ℝ) :=
  1 - 2*a^2 + a^4

private def c1 (a t w : ℝ) :=
  -2*a*w - 2*a*t + 2*a^3*w + 2*a^3*t

private def c2 (a t r u m w z : ℝ) :=
  3*u - 2*a*z - 2*t*w - 4*a^2*u + 2*a^3*z + 4*a^2*t*w + a^2*w^2 + a^2*t^2 + a^4*u + a^3*m^2
    - a^3*m*r + 3*a*m*r + a*r^2

private def c3 (a t r s u v m n w z : ℝ) :=
  3*v - 2*t*z - 4*a*u*w - 4*a*t*u - 4*a^2*v + 4*a^2*t*z + 2*a^2*w*z + 2*a*t*w^2 + 2*a*t^2*w
    + 2*a^3*u*w + 2*a^3*t*u + a^4*v + 2*a^3*m*n + 3*a^2*m^2*t - a^2*m*r*w - a^3*m*s
    - 2*a^2*m*r*t + 3*a*m*s - a^3*n*r + 3*a*n*r + 3*m*r*t + r^2*w + 2*a*r*s

private def c4 (a t r s u v m n p w z : ℝ) :=
  3*u^2 - 4*a*u*z - 4*t*u*w - 4*a*v*w - 4*a*t*v + 4*a*t*w*z + a^2*z^2 + 2*a*t^2*z + t^2*w^2
    - 2*a^2*u^2 + 2*a^3*u*z + 4*a^2*t*u*w + a^2*u*w^2 + a^2*t^2*u + 2*a^3*v*w + 2*a^3*t*v
    + 2*a^3*m*p + 6*a^2*m*n*t + 3*a*m^2*t^2 - a^2*m*r*z - a^2*m*s*w - 2*a*m*r*t*w
    - 2*a^2*m*s*t + 3*a*m*r*u + a^3*n^2 - a^2*n*r*w - a^3*n*s - 2*a^2*n*r*t + 3*a*n*s
    - a^3*p*r + 3*a*p*r - a*m*r*t^2 + 3*m*s*t + 3*n*r*t + r^2*z + a*r^2*u - m*r^3 + 2*r*s*w
    + a*s^2

private def c5 (a t r s u v m n p w z : ℝ) :=
  6*u*v - 4*t*u*z - 4*a*v*z - 4*t*v*w + 2*a*t*z^2 + 2*t^2*w*z - 2*a*u^2*w - 2*a*t*u^2
    - 4*a^2*u*v + 4*a^2*t*u*z + 2*a^2*u*w*z + 2*a*t*u*w^2 + 2*a*t^2*u*w + 2*a^3*v*z
    + 4*a^2*t*v*w + a^2*v*w^2 + a^2*t^2*v + 6*a^2*m*p*t + 6*a*m*n*t^2 - a^2*m*s*z
    - 2*a*m*r*t*z - 2*a*m*s*t*w + 3*a*m*r*v + 3*a*m*s*u + 2*a^3*n*p + 3*a^2*n^2*t - a^2*n*r*z
    - a^2*n*s*w - 2*a*n*r*t*w - 2*a^2*n*s*t + 3*a*n*r*u - a^2*p*r*w - a^3*p*s - 2*a^2*p*r*t
    + 3*a*p*s + m^2*t^3 - m*r*t^2*w - a*m*s*t^2 + 3*m*r*t*u - a*n*r*t^2 + 3*n*s*t + 3*p*r*t
    + r^2*u*w + a*r^2*v - n*r^3 - 3*m*r^2*s + 2*r*s*z + 2*a*r*s*u + s^2*w

private def c6 (a t r s u v m n p w z : ℝ) :=
  3*v^2 - 4*t*v*z + t^2*z^2 + u^3 - 2*a*u^2*z - 2*t*u^2*w - 4*a*u*v*w - 4*a*t*u*v
    + 4*a*t*u*w*z + a^2*u*z^2 + 2*a*t^2*u*z + t^2*u*w^2 - 2*a^2*v^2 + 4*a^2*t*v*z
    + 2*a^2*v*w*z + 2*a*t*v*w^2 + 2*a*t^2*v*w + 6*a*m*p*t^2 - 2*a*m*s*t*z + 3*a*m*s*v
    + 6*a^2*n*p*t + 3*a*n^2*t^2 - a^2*n*s*z - 2*a*n*r*t*z - 2*a*n*s*t*w + 3*a*n*r*v
    + 3*a*n*s*u + a^3*p^2 - a^2*p*r*z - a^2*p*s*w - 2*a*p*r*t*w - 2*a^2*p*s*t + 3*a*p*r*u
    + 2*m*n*t^3 - m*r*t^2*z - m*s*t^2*w + 3*m*r*t*v + 3*m*s*t*u - n*r*t^2*w - a*n*s*t^2
    + 3*n*r*t*u - a*p*r*t^2 + 3*p*s*t + r^2*u*z + r^2*v*w - p*r^3 - 3*n*r^2*s + 2*r*s*u*w
    + 2*a*r*s*v - 3*m*r*s^2 + s^2*z + a*s^2*u

private def c7 (a t r s u v m n p w z : ℝ) :=
  3*u^2*v - 2*t*u^2*z - 4*a*u*v*z - 4*t*u*v*w + 2*a*t*u*z^2 + 2*t^2*u*w*z - 2*a*v^2*w
    - 2*a*t*v^2 + 4*a*t*v*w*z + a^2*v*z^2 + 2*a*t^2*v*z + t^2*v*w^2 + 6*a*n*p*t^2
    - 2*a*n*s*t*z + 3*a*n*s*v + 3*a^2*p^2*t - a^2*p*s*z - 2*a*p*r*t*z - 2*a*p*s*t*w
    + 3*a*p*r*v + 3*a*p*s*u + 2*m*p*t^3 - m*s*t^2*z + 3*m*s*t*v + n^2*t^3 - n*r*t^2*z
    - n*s*t^2*w + 3*n*r*t*v + 3*n*s*t*u - p*r*t^2*w - a*p*s*t^2 + 3*p*r*t*u + r^2*v*z
    - 3*p*r^2*s + 2*r*s*u*z + 2*r*s*v*w - 3*n*r*s^2 + s^2*u*w + a*s^2*v - m*s^3

private def c8 (a t r s u v n p w z : ℝ) :=
  3*u*v^2 - 4*t*u*v*z + t^2*u*z^2 - 2*a*v^2*z - 2*t*v^2*w + 2*a*t*v*z^2 + 2*t^2*v*w*z
    + 3*a*p^2*t^2 - 2*a*p*s*t*z + 3*a*p*s*v + 2*n*p*t^3 - n*s*t^2*z + 3*n*s*t*v - p*r*t^2*z
    - p*s*t^2*w + 3*p*r*t*v + 3*p*s*t*u + 2*r*s*v*z - 3*p*r*s^2 + s^2*u*z + s^2*v*w - n*s^3

private def c9 (t s v p z : ℝ) :=
  v^3 - 2*t*v^2*z + t^2*v*z^2 + p^2*t^3 - p*s*t^2*z + 3*p*s*t*v + s^2*v*z - p*s^3

set_option maxHeartbeats 2600000 in
private theorem det_eq (a t r s u v m n p w z : ℝ) :
    det a t r s u v m n p w z = -(
      C (c0 a) * X^9 +
      C (c1 a t w) * X^8 +
      C (c2 a t r u m w z) * X^7 +
      C (c3 a t r s u v m n w z) * X^6 +
      C (c4 a t r s u v m n p w z) * X^5 +
      C (c5 a t r s u v m n p w z) * X^4 +
      C (c6 a t r s u v m n p w z) * X^3 +
      C (c7 a t r s u v m n p w z) * X^2 +
      C (c8 a t r s u v n p w z) * X^1 +
      C (c9 t s v p z) * X^0) := by
  apply Polynomial.funext
  intro x
  unfold det
  rw [Matrix.det_fin_three]
  simp [Cubic.bez, Cubic.minor, c0, c1, c2, c3, c4, c5, c6, c7, c8, c9]
  ring


private theorem actual (a n h b d W : ℝ) (hn : n^2 = 1-a^2) :
    Slope.elim a n h b d W 0 =
      det a ((1-a^2)*b) (2*(1-a^2)*h*d) (-(1-a^2)*2*h*W)
        ((1-a^2)*(1-a*h^2)) (-((1-a^2)^2)*h^2*b)
        ((1-a^2)*h*d) (-(2*(1-a^2)*h*W)) (-((1-a^2)^2)*h*d)
        ((1-a^2)*(2*b)) ((1-a^2)*(h^2-a)) := by
  have hn4 : n^4 = (1-a^2)^2 := by rw [← hn]; ring
  unfold Slope.elim det
  congr 2
  · funext i
    fin_cases i <;> simp [Slope.first,hn,hn4] <;> ring
  · funext i
    fin_cases i <;> simp [Slope.second,hn,hn4]; ring

def raw1 (a b _d _h _W : ℝ) : ℝ :=
  -6*a*b

def raw2 (a b d h _W : ℝ) : ℝ :=
  -1*a^3*d^2*h^2 + 10*a*d^2*h^2 + 1*a^3*h^2 - 5*a*h^2
    + 13*a^2*b^2 - 4*b^2 + 1*a^2 + 3

def raw3 (a b d h W : ℝ) : ℝ :=
  2*a^3*d*h^2*W - 26*a*d*h^2*W + 5*a^4*b*d^2*h^2 - 19*a^2*b*d^2*h^2
    + 14*b*d^2*h^2 - 7*a^4*b*h^2 + 24*a^2*b*h^2 - 5*b*h^2
    - 12*a^3*b^3 + 12*a*b^3 - 2*a^3*b - 10*a*b

def raw4 (a b d h W : ℝ) : ℝ :=
  16*a*h^2*W^2 - 12*a^4*b*d*h^2*W + 46*a^2*b*d*h^2*W - 34*b*d*h^2*W
    - 8*a^4*d^4*h^4 + 16*a^2*d^4*h^4 - 8*d^4*h^4 + 12*a^4*d^2*h^4
    - 16*a^2*d^2*h^4 + 4*d^2*h^4 - 4*a^4*h^4 + 8*a^2*h^4
    - 7*a^5*b^2*d^2*h^2 + 14*a^3*b^2*d^2*h^2 - 7*a*b^2*d^2*h^2 - 2*a^5*d^2*h^2
    + 2*a^3*d^2*h^2 + 19*a^5*b^2*h^2 - 49*a^3*b^2*h^2 + 30*a*b^2*h^2
    + 2*a^5*h^2 - 10*a*h^2 + 4*a^4*b^4 - 8*a^2*b^4
    + 4*b^4 - 3*a^4*b^2 + 11*a^2*b^2 - 8*b^2
    - 1*a^4 + 2*a^2 + 3

def raw5 (a b d h W : ℝ) : ℝ :=
  4*a^4*b*h^2*W^2 - 24*a^2*b*h^2*W^2 + 20*b*h^2*W^2 + 40*a^4*d^3*h^4*W
    - 80*a^2*d^3*h^4*W + 40*d^3*h^4*W - 32*a^4*d*h^4*W + 40*a^2*d*h^4*W
    - 8*d*h^4*W + 18*a^5*b^2*d*h^2*W - 36*a^3*b^2*d*h^2*W + 18*a*b^2*d*h^2*W
    + 4*a^5*d*h^2*W + 8*a^3*d*h^2*W - 12*a*d*h^2*W - 28*a^5*b*d^2*h^4
    + 56*a^3*b*d^2*h^4 - 28*a*b*d^2*h^4 + 20*a^5*b*h^4 - 36*a^3*b*h^4
    + 16*a*b*h^4 + 3*a^6*b^3*d^2*h^2 - 9*a^4*b^3*d^2*h^2 + 9*a^2*b^3*d^2*h^2
    - 3*b^3*d^2*h^2 + 6*a^6*b*d^2*h^2 - 4*a^4*b*d^2*h^2 - 10*a^2*b*d^2*h^2
    + 8*b*d^2*h^2 - 25*a^6*b^3*h^2 + 62*a^4*b^3*h^2 - 49*a^2*b^3*h^2
    + 12*b^3*h^2 - 10*a^6*b*h^2 - 2*a^4*b*h^2 + 22*a^2*b*h^2
    - 10*b*h^2 + 8*a^5*b^3 - 16*a^3*b^3 + 8*a*b^3
    + 6*a^5*b - 4*a^3*b - 2*a*b

set_option maxHeartbeats 3200000 in
theorem coefficients (a n h b d W : ℝ) (hn : n^2 = 1-a^2) (ha : a < 1) (hp : 0 < a) :
    let q := Slope.Q a n h b d W 0
    q.coeff 8 = raw1 a b d h W ∧ q.coeff 7 = raw2 a b d h W ∧
    q.coeff 6 = raw3 a b d h W ∧ q.coeff 5 = raw4 a b d h W ∧
    q.coeff 4 = raw5 a b d h W := by
  have hnz : 1-a^2 ≠ 0 := by nlinarith
  dsimp only
  unfold Slope.Q
  rw [actual a n h b d W hn, det_eq]
  simp only [coeff_C_mul,coeff_neg,coeff_X_pow,coeff_add]
  norm_num
  refine ⟨?_,?_,?_,?_,?_⟩
  · unfold c1 raw1
    field_simp
    ring
  · unfold c2 raw2
    field_simp
    ring
  · unfold c3 raw3
    field_simp
    ring
  · unfold c4 raw4
    field_simp
    ring
  · unfold c5 raw5
    field_simp
    ring

#print axioms FivePairs.CornerEval.coefficients

end FivePairs.CornerEval
