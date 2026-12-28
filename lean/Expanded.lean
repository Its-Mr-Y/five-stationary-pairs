module

public import Nonzero

@[expose] public section
namespace FivePairs.Expanded
open Nonzero

/-! The sparse coefficients as polynomials in all six variables, including
the projection slope. The identities below check the sparse expressions
against the truncated determinant. -/

set_option maxRecDepth 8192
set_option maxHeartbeats 16000000

attribute [local simp] Jet.add_c0 Jet.add_c1 Jet.add_c2 Jet.add_c3 Jet.add_c4 Jet.add_c5
  Jet.sub_c0 Jet.sub_c1 Jet.sub_c2 Jet.sub_c3 Jet.sub_c4 Jet.sub_c5
  Jet.mul_c0 Jet.mul_c1 Jet.mul_c2 Jet.mul_c3 Jet.mul_c4 Jet.mul_c5

noncomputable def poly1 (a b d h _W k : ℝ) : ℝ :=
  -6*a*d*h*k - 6*a*b

theorem match1 (a b d h W k : ℝ) :
    (numerator a b d h W k).c1 = -(1-a^2)^2 * poly1 a b d h W k := by
  simp [numerator,bezdet,symdet,first,second,poly1]
  grind only

noncomputable def poly2 (a b d h W k : ℝ) : ℝ :=
  3 + 3*h^2*k^2 - 4*d^2*h^2*k^2 - 17*b*d*h*k - 4*b^2 - 5*a*k^2 + 16*a*h*W*k - 5*a*h^2
    + 10*a*d^2*h^2 + 10*a*b^2*k^2 + 1*a^2 + 1*a^2*h^2*k^2 + 13*a^2*d^2*h^2*k^2
    + 17*a^2*b*d*h*k + 13*a^2*b^2 + 1*a^3*k^2 + 1*a^3*h^2 - 1*a^3*d^2*h^2 - 1*a^3*b^2*k^2

theorem match2 (a b d h W k : ℝ) :
    (numerator a b d h W k).c2 = -(1-a^2)^2 * poly2 a b d h W k := by
  simp [numerator,bezdet,symdet,first,second,poly2]
  grind only

noncomputable def poly3 (a b d h W k : ℝ) : ℝ :=
  -5*d*h*k^3 + 34*d*h^2*W*k^2 - 8*d*h^3*k + 16*d^3*h^3*k - 8*b*k^2 + 34*b*h*W*k - 5*b*h^2
    + 14*b*d^2*h^2 + 14*b^2*d*h*k^3 + 16*b^3*k^2 + 16*a*d*h*k - 26*a*d*h^2*W
    - 10*a*d*h^3*k^3 + 12*a*d^3*h^3*k^3 - 10*a*b - 26*a*b*h*W*k^3 + 16*a*b*h^2*k^2
    + 9*a*b*d^2*h^2*k^2 + 9*a*b^2*d*h*k + 12*a*b^3 + 24*a^2*d*h*k^3 - 58*a^2*d*h^2*W*k^2
    - 20*a^2*d^3*h^3*k - 58*a^2*b*h*W*k + 24*a^2*b*h^2 - 19*a^2*b*d^2*h^2
    - 19*a^2*b^2*d*h*k^3 - 20*a^2*b^3*k^2 - 4*a^3*d*h*k + 2*a^3*d*h^2*W - 2*a^3*d*h^3*k^3
    - 12*a^3*d^3*h^3*k^3 - 2*a^3*b + 2*a^3*b*h*W*k^3 - 4*a^3*b*h^2*k^2 - 9*a^3*b*d^2*h^2*k^2
    - 9*a^3*b^2*d*h*k - 12*a^3*b^3 - 7*a^4*d*h*k^3 - 4*a^4*d*h^3*k + 4*a^4*d^3*h^3*k
    - 4*a^4*b*k^2 - 7*a^4*b*h^2 + 5*a^4*b*d^2*h^2 + 5*a^4*b^2*d*h*k^3 + 4*a^4*b^3*k^2

theorem match3 (a b d h W k : ℝ) :
    (numerator a b d h W k).c3 = -(1-a^2)^2 * poly3 a b d h W k := by
  simp [numerator,bezdet,symdet,first,second,poly3]
  grind only

noncomputable def poly4 (a b d h W k : ℝ) : ℝ :=
  3 + 12*h*W*k^3 + 3*h^2*k^2 - 48*h^2*W^2*k^2 + 12*h^3*W*k + 3*h^4*k^4 + 36*d^2*h^2*k^2
    - 84*d^2*h^3*W*k + 4*d^2*h^4 - 8*d^2*h^4*k^4 - 8*d^4*h^4 + 4*d^4*h^4*k^4 - 3*b*d*h*k
    - 34*b*d*h^2*W - 34*b*d*h^2*W*k^4 - 3*b*d*h^3*k^3 - 6*b*d^3*h^3*k^3 - 8*b^2 + 4*b^2*k^4
    - 84*b^2*h*W*k^3 + 36*b^2*h^2*k^2 - 15*b^2*d^2*h^2*k^2 - 6*b^3*d*h*k + 4*b^4 - 8*b^4*k^4
    - 3*a*k^2 - 10*a*h^2 - 10*a*h^2*k^4 + 16*a*h^2*W^2 + 16*a*h^2*W^2*k^4 - 3*a*h^4*k^2
    + 30*a*d^2*h^2*k^4 - 66*a*d^2*h^3*W*k^3 - 10*a*d^2*h^4*k^2 - 4*a*d^4*h^4*k^2
    - 44*a*b*d*h^2*W*k^2 - 6*a*b*d^3*h^3*k - 10*a*b^2*k^2 - 66*a*b^2*h*W*k + 30*a*b^2*h^2
    - 7*a*b^2*d^2*h^2 - 7*a*b^2*d^2*h^2*k^4 - 6*a*b^3*d*h*k^3 - 4*a*b^4*k^2 + 2*a^2
    + 8*a^2*k^4 - 24*a^2*h*W*k^3 - 5*a^2*h^2*k^2 + 80*a^2*h^2*W^2*k^2 - 24*a^2*h^3*W*k
    + 8*a^2*h^4 + 2*a^2*h^4*k^4 - 60*a^2*d^2*h^2*k^2 + 102*a^2*d^2*h^3*W*k - 16*a^2*d^2*h^4
    + 11*a^2*d^2*h^4*k^4 + 16*a^2*d^4*h^4 - 8*a^2*d^4*h^4*k^4 - 6*a^2*b*d*h*k
    + 46*a^2*b*d*h^2*W + 46*a^2*b*d*h^2*W*k^4 - 6*a^2*b*d*h^3*k^3 + 12*a^2*b*d^3*h^3*k^3
    + 11*a^2*b^2 - 16*a^2*b^2*k^4 + 102*a^2*b^2*h*W*k^3 - 60*a^2*b^2*h^2*k^2
    + 31*a^2*b^2*d^2*h^2*k^2 + 12*a^2*b^3*d*h*k - 8*a^2*b^4 + 16*a^2*b^4*k^4 + 10*a^3*k^2
    + 10*a^3*h^4*k^2 + 2*a^3*d^2*h^2 - 49*a^3*d^2*h^2*k^4 + 66*a^3*d^2*h^3*W*k^3
    + 7*a^3*d^2*h^4*k^2 + 8*a^3*d^4*h^4*k^2 - 12*a^3*b*d*h*k^3 + 44*a^3*b*d*h^2*W*k^2
    - 12*a^3*b*d*h^3*k + 12*a^3*b*d^3*h^3*k + 7*a^3*b^2*k^2 + 66*a^3*b^2*h*W*k
    - 49*a^3*b^2*h^2 + 2*a^3*b^2*h^2*k^4 + 14*a^3*b^2*d^2*h^2 + 14*a^3*b^2*d^2*h^2*k^4
    + 12*a^3*b^3*d*h*k^3 + 8*a^3*b^4*k^2 - 1*a^4 - 4*a^4*k^4 + 12*a^4*h*W*k^3
    - 15*a^4*h^2*k^2 + 12*a^4*h^3*W*k - 4*a^4*h^4 - 1*a^4*h^4*k^4 + 25*a^4*d^2*h^2*k^2
    - 18*a^4*d^2*h^3*W*k + 12*a^4*d^2*h^4 - 3*a^4*d^2*h^4*k^4 - 8*a^4*d^4*h^4
    + 4*a^4*d^4*h^4*k^4 + 9*a^4*b*d*h*k - 12*a^4*b*d*h^2*W - 12*a^4*b*d*h^2*W*k^4
    + 9*a^4*b*d*h^3*k^3 - 6*a^4*b*d^3*h^3*k^3 - 3*a^4*b^2 + 12*a^4*b^2*k^4
    - 18*a^4*b^2*h*W*k^3 + 25*a^4*b^2*h^2*k^2 - 17*a^4*b^2*d^2*h^2*k^2 - 6*a^4*b^3*d*h*k
    + 4*a^4*b^4 - 8*a^4*b^4*k^4 + 1*a^5*k^2 + 2*a^5*h^2 + 2*a^5*h^2*k^4 + 1*a^5*h^4*k^2
    - 2*a^5*d^2*h^2 + 19*a^5*d^2*h^2*k^4 + 3*a^5*d^2*h^4*k^2 - 4*a^5*d^4*h^4*k^2
    + 12*a^5*b*d*h*k^3 + 12*a^5*b*d*h^3*k - 6*a^5*b*d^3*h^3*k + 3*a^5*b^2*k^2
    + 19*a^5*b^2*h^2 - 2*a^5*b^2*h^2*k^4 - 7*a^5*b^2*d^2*h^2 - 7*a^5*b^2*d^2*h^2*k^4
    - 6*a^5*b^3*d*h*k^3 - 4*a^5*b^4*k^2 + 1*a^6*h^2*k^2 - 1*a^6*d^2*h^2*k^2
    - 1*a^6*b^2*h^2*k^2 + 1*a^6*b^2*d^2*h^2*k^2

theorem match4 (a b d h W k : ℝ) :
    (numerator a b d h W k).c4 = -(1-a^2)^2 * poly4 a b d h W k := by
  simp [numerator,bezdet,symdet,first,second,poly4]
  grind only

noncomputable def poly5 (a b d h W k : ℝ) : ℝ :=
  9*d*h*k^3 - 74*d*h^2*W*k^2 - 8*d*h^3*k - 10*d*h^3*k^5 + 132*d*h^3*W^2*k
    + 20*d*h^3*W^2*k^5 - 8*d*h^4*W + 40*d*h^4*W*k^4 - 8*d*h^5*k^3 - 32*d^3*h^3*k
    + 12*d^3*h^3*k^5 + 40*d^3*h^4*W - 20*d^3*h^4*W*k^4 + 16*d^3*h^5*k^3 - 8*b*k^2
    + 40*b*h*W*k - 8*b*h*W*k^5 - 10*b*h^2 - 8*b*h^2*k^4 + 20*b*h^2*W^2 + 132*b*h^2*W^2*k^4
    - 74*b*h^3*W*k^3 + 9*b*h^4*k^2 + 8*b*d^2*h^2 - 12*b*d^2*h^2*k^4 + 62*b*d^2*h^3*W*k^3
    - 42*b*d^2*h^4*k^2 - 42*b^2*d*h*k^3 + 62*b^2*d*h^2*W*k^2 - 12*b^2*d*h^3*k
    + 8*b^2*d*h^3*k^5 + 6*b^2*d^3*h^3*k - 3*b^2*d^3*h^3*k^5 + 16*b^3*k^2 - 20*b^3*h*W*k
    + 40*b^3*h*W*k^5 + 12*b^3*h^2 - 32*b^3*h^2*k^4 - 3*b^3*d^2*h^2 + 6*b^3*d^2*h^2*k^4
    + 22*a*d*h*k + 16*a*d*h*k^5 - 12*a*d*h^2*W - 68*a*d*h^2*W*k^4 - 3*a*d*h^3*k^3
    + 128*a*d*h^3*W^2*k^3 + 32*a*d*h^4*W*k^2 + 8*a*d*h^5*k - 2*a*d*h^5*k^5
    - 46*a*d^3*h^3*k^3 + 20*a*d^3*h^4*W*k^2 + 8*a*d^3*h^5*k + 8*a*d^3*h^5*k^5 - 2*a*b
    + 8*a*b*k^4 + 32*a*b*h*W*k^3 - 3*a*b*h^2*k^2 + 128*a*b*h^2*W^2*k^2 - 68*a*b*h^3*W*k
    - 12*a*b*h^3*W*k^5 + 16*a*b*h^4 + 22*a*b*h^4*k^4 - 5*a*b*d^2*h^2*k^2
    + 42*a*b*d^2*h^3*W*k + 18*a*b*d^2*h^3*W*k^5 - 28*a*b*d^2*h^4 - 13*a*b*d^2*h^4*k^4
    - 13*a*b^2*d*h*k - 28*a*b^2*d*h*k^5 + 18*a*b^2*d*h^2*W + 42*a*b^2*d*h^2*W*k^4
    - 5*a*b^2*d*h^3*k^3 + 3*a*b^2*d^3*h^3*k^3 + 8*a*b^3 + 8*a*b^3*k^4 + 20*a*b^3*h*W*k^3
    - 46*a*b^3*h^2*k^2 + 3*a*b^3*d^2*h^2*k^2 - 7*a^2*d*h*k^3 + 118*a^2*d*h^2*W*k^2
    - 24*a^2*d*h^3*k + 22*a^2*d*h^3*k^5 - 152*a^2*d*h^3*W^2*k - 24*a^2*d*h^3*W^2*k^5
    + 40*a^2*d*h^4*W - 56*a^2*d*h^4*W*k^4 + 24*a^2*d*h^5*k^3 + 68*a^2*d^3*h^3*k
    - 49*a^2*d^3*h^3*k^5 - 80*a^2*d^3*h^4*W + 40*a^2*d^3*h^4*W*k^4 - 32*a^2*d^3*h^5*k^3
    + 24*a^2*b*k^2 - 56*a^2*b*h*W*k + 40*a^2*b*h*W*k^5 + 22*a^2*b*h^2 - 24*a^2*b*h^2*k^4
    - 24*a^2*b*h^2*W^2 - 152*a^2*b*h^2*W^2*k^4 + 118*a^2*b*h^3*W*k^3 - 7*a^2*b*h^4*k^2
    - 10*a^2*b*d^2*h^2 + 20*a^2*b*d^2*h^2*k^4 - 126*a^2*b*d^2*h^3*W*k^3
    + 85*a^2*b*d^2*h^4*k^2 + 85*a^2*b^2*d*h*k^3 - 126*a^2*b^2*d*h^2*W*k^2
    + 20*a^2*b^2*d*h^3*k - 10*a^2*b^2*d*h^3*k^5 - 18*a^2*b^2*d^3*h^3*k
    + 9*a^2*b^2*d^3*h^3*k^5 - 32*a^2*b^3*k^2 + 40*a^2*b^3*h*W*k - 80*a^2*b^3*h*W*k^5
    - 49*a^2*b^3*h^2 + 68*a^2*b^3*h^2*k^4 + 9*a^2*b^3*d^2*h^2 - 18*a^2*b^3*d^2*h^2*k^4
    - 24*a^3*d*h*k - 36*a^3*d*h*k^5 + 8*a^3*d*h^2*W + 120*a^3*d*h^2*W*k^4 - 23*a^3*d*h^3*k^3
    - 128*a^3*d*h^3*W^2*k^3 - 16*a^3*d*h^4*W*k^2 - 4*a^3*d*h^5*k^5 + 97*a^3*d^3*h^3*k^3
    - 40*a^3*d^3*h^4*W*k^2 - 16*a^3*d^3*h^5*k - 16*a^3*d^3*h^5*k^5 - 4*a^3*b
    - 16*a^3*b*h*W*k^3 - 23*a^3*b*h^2*k^2 - 128*a^3*b*h^2*W^2*k^2 + 120*a^3*b*h^3*W*k
    + 8*a^3*b*h^3*W*k^5 - 36*a^3*b*h^4 - 24*a^3*b*h^4*k^4 + 13*a^3*b*d^2*h^2*k^2
    - 84*a^3*b*d^2*h^3*W*k - 36*a^3*b*d^2*h^3*W*k^5 + 56*a^3*b*d^2*h^4
    + 26*a^3*b*d^2*h^4*k^4 + 26*a^3*b^2*d*h*k + 56*a^3*b^2*d*h*k^5 - 36*a^3*b^2*d*h^2*W
    - 84*a^3*b^2*d*h^2*W*k^4 + 13*a^3*b^2*d*h^3*k^3 - 9*a^3*b^2*d^3*h^3*k^3 - 16*a^3*b^3
    - 16*a^3*b^3*k^4 - 40*a^3*b^3*h*W*k^3 + 97*a^3*b^3*h^2*k^2 - 9*a^3*b^3*d^2*h^2*k^2
    + 3*a^4*d*h*k^3 - 46*a^4*d*h^2*W*k^2 + 36*a^4*d*h^3*k - 2*a^4*d*h^3*k^5
    + 20*a^4*d*h^3*W^2*k + 4*a^4*d*h^3*W^2*k^5 - 32*a^4*d*h^4*W + 16*a^4*d*h^4*W*k^4
    - 16*a^4*d*h^5*k^3 - 40*a^4*d^3*h^3*k + 62*a^4*d^3*h^3*k^5 + 40*a^4*d^3*h^4*W
    - 20*a^4*d^3*h^4*W*k^4 + 16*a^4*d^3*h^5*k^3 - 16*a^4*b*k^2 + 16*a^4*b*h*W*k
    - 32*a^4*b*h*W*k^5 - 2*a^4*b*h^2 + 36*a^4*b*h^2*k^4 + 4*a^4*b*h^2*W^2
    + 20*a^4*b*h^2*W^2*k^4 - 46*a^4*b*h^3*W*k^3 + 3*a^4*b*h^4*k^2 - 4*a^4*b*d^2*h^2
    - 4*a^4*b*d^2*h^2*k^4 + 66*a^4*b*d^2*h^3*W*k^3 - 44*a^4*b*d^2*h^4*k^2
    - 44*a^4*b^2*d*h*k^3 + 66*a^4*b^2*d*h^2*W*k^2 - 4*a^4*b^2*d*h^3*k - 4*a^4*b^2*d*h^3*k^5
    + 18*a^4*b^2*d^3*h^3*k - 9*a^4*b^2*d^3*h^3*k^5 + 16*a^4*b^3*k^2 - 20*a^4*b^3*h*W*k
    + 40*a^4*b^3*h*W*k^5 + 62*a^4*b^3*h^2 - 40*a^4*b^3*h^2*k^4 - 9*a^4*b^3*d^2*h^2
    + 18*a^4*b^3*d^2*h^2*k^4 + 2*a^5*d*h*k + 20*a^5*d*h*k^5 + 4*a^5*d*h^2*W
    - 52*a^5*d*h^2*W*k^4 + 31*a^5*d*h^3*k^3 - 16*a^5*d*h^4*W*k^2 - 8*a^5*d*h^5*k
    + 6*a^5*d*h^5*k^5 - 56*a^5*d^3*h^3*k^3 + 20*a^5*d^3*h^4*W*k^2 + 8*a^5*d^3*h^5*k
    + 8*a^5*d^3*h^5*k^5 + 6*a^5*b - 8*a^5*b*k^4 - 16*a^5*b*h*W*k^3 + 31*a^5*b*h^2*k^2
    - 52*a^5*b*h^3*W*k + 4*a^5*b*h^3*W*k^5 + 20*a^5*b*h^4 + 2*a^5*b*h^4*k^4
    - 11*a^5*b*d^2*h^2*k^2 + 42*a^5*b*d^2*h^3*W*k + 18*a^5*b*d^2*h^3*W*k^5
    - 28*a^5*b*d^2*h^4 - 13*a^5*b*d^2*h^4*k^4 - 13*a^5*b^2*d*h*k - 28*a^5*b^2*d*h*k^5
    + 18*a^5*b^2*d*h^2*W + 42*a^5*b^2*d*h^2*W*k^4 - 11*a^5*b^2*d*h^3*k^3
    + 9*a^5*b^2*d^3*h^3*k^3 + 8*a^5*b^3 + 8*a^5*b^3*k^4 + 20*a^5*b^3*h*W*k^3
    - 56*a^5*b^3*h^2*k^2 + 9*a^5*b^3*d^2*h^2*k^2 - 5*a^6*d*h*k^3 + 2*a^6*d*h^2*W*k^2
    - 4*a^6*d*h^3*k - 10*a^6*d*h^3*k^5 + 4*a^6*d^3*h^3*k - 25*a^6*d^3*h^3*k^5 - 10*a^6*b*h^2
    - 4*a^6*b*h^2*k^4 + 2*a^6*b*h^3*W*k^3 - 5*a^6*b*h^4*k^2 + 6*a^6*b*d^2*h^2
    - 4*a^6*b*d^2*h^2*k^4 - 2*a^6*b*d^2*h^3*W*k^3 + 1*a^6*b*d^2*h^4*k^2 + 1*a^6*b^2*d*h*k^3
    - 2*a^6*b^2*d*h^2*W*k^2 - 4*a^6*b^2*d*h^3*k + 6*a^6*b^2*d*h^3*k^5 - 6*a^6*b^2*d^3*h^3*k
    + 3*a^6*b^2*d^3*h^3*k^5 - 25*a^6*b^3*h^2 + 4*a^6*b^3*h^2*k^4 + 3*a^6*b^3*d^2*h^2
    - 6*a^6*b^3*d^2*h^2*k^4 - 5*a^7*d*h^3*k^3 + 5*a^7*d^3*h^3*k^3 - 5*a^7*b*h^2*k^2
    + 3*a^7*b*d^2*h^2*k^2 + 3*a^7*b^2*d*h^3*k^3 - 3*a^7*b^2*d^3*h^3*k^3 + 5*a^7*b^3*h^2*k^2
    - 3*a^7*b^3*d^2*h^2*k^2

theorem match5 (a b d h W k : ℝ) :
    (numerator a b d h W k).c5 = -(1-a^2)^2 * poly5 a b d h W k := by
  simp [numerator,bezdet,symdet,first,second,poly5]
  grind only

/-- The same five polynomials cover all real slopes. -/
theorem coefficients (a n h b d W k : ℝ) (hn : n^2 = 1-a^2) (ha : a < 1) (hp : 0 < a) :
    let q := Slope.Q a n h b d W k
    q.coeff 8 = poly1 a b d h W k ∧ q.coeff 7 = poly2 a b d h W k ∧
    q.coeff 6 = poly3 a b d h W k ∧ q.coeff 5 = poly4 a b d h W k ∧
    q.coeff 4 = poly5 a b d h W k :=
  coefficients_of_numerator a n h b d W k _ _ _ _ _ hn ha hp
    ⟨match1 ..,match2 ..,match3 ..,match4 ..,match5 ..⟩

#print axioms FivePairs.Expanded.coefficients
end FivePairs.Expanded
