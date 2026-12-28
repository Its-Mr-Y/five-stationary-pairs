module

public import Expanded
public import OrdinaryPlan

/-!
# Polynomial numerators for both ordinary charts

B, D and E are the numerators of b, d and W with denominators X, XY and
X²Y respectively. All five projected coefficients share the denominator
X⁵Y⁵. Multiplying by 32 additionally clears the possible slope halves.
The proofs compare the expressions directly over the reals.
-/

@[expose] public section
noncomputable section
namespace FivePairs.Clear
open Expanded Geometry Domain

set_option maxRecDepth 16384
set_option maxHeartbeats 16000000

def top1 (a h B D _E X Y k : ℝ) : ℝ :=
  -192*a*h*D*X^4*Y^4*k - 192*a*B*X^4*Y^5

theorem clear1 (a h b d W X Y k : ℝ) :
    top1 a h (b*X) (d*(X*Y)) (W*(X^2*Y)) X Y k =
      32*X^5*Y^5 * poly1 a b d h W k := by
  unfold top1 poly1
  grind (ringSteps := 1500000) only

def top2 (a h B D E X Y k : ℝ) : ℝ :=
  96*X^5*Y^5 + 96*h^2*X^5*Y^5*k^2 - 128*h^2*D^2*X^3*Y^3*k^2 - 544*h*B*D*X^3*Y^4*k
    - 128*B^2*X^3*Y^5 - 160*a*X^5*Y^5*k^2 + 512*a*h*E*X^3*Y^4*k - 160*a*h^2*X^5*Y^5
    + 320*a*h^2*D^2*X^3*Y^3 + 320*a*B^2*X^3*Y^5*k^2 + 32*a^2*X^5*Y^5 + 32*a^2*h^2*X^5*Y^5*k^2
    + 416*a^2*h^2*D^2*X^3*Y^3*k^2 + 544*a^2*h*B*D*X^3*Y^4*k + 416*a^2*B^2*X^3*Y^5
    + 32*a^3*X^5*Y^5*k^2 + 32*a^3*h^2*X^5*Y^5 - 32*a^3*h^2*D^2*X^3*Y^3 - 32*a^3*B^2*X^3*Y^5*k^2

theorem clear2 (a h b d W X Y k : ℝ) :
    top2 a h (b*X) (d*(X*Y)) (W*(X^2*Y)) X Y k =
      32*X^5*Y^5 * poly2 a b d h W k := by
  unfold top2 poly2
  grind (ringSteps := 1500000) only

def top3 (a h B D E X Y k : ℝ) : ℝ :=
  -160*h*D*X^4*Y^4*k^3 + 1088*h^2*D*E*X^2*Y^3*k^2 - 256*h^3*D*X^4*Y^4*k
    + 512*h^3*D^3*X^2*Y^2*k - 256*B*X^4*Y^5*k^2 + 1088*h*B*E*X^2*Y^4*k - 160*h^2*B*X^4*Y^5
    + 448*h^2*B*D^2*X^2*Y^3 + 448*h*B^2*D*X^2*Y^4*k^3 + 512*B^3*X^2*Y^5*k^2
    + 512*a*h*D*X^4*Y^4*k - 832*a*h^2*D*E*X^2*Y^3 - 320*a*h^3*D*X^4*Y^4*k^3
    + 384*a*h^3*D^3*X^2*Y^2*k^3 - 320*a*B*X^4*Y^5 - 832*a*h*B*E*X^2*Y^4*k^3
    + 512*a*h^2*B*X^4*Y^5*k^2 + 288*a*h^2*B*D^2*X^2*Y^3*k^2 + 288*a*h*B^2*D*X^2*Y^4*k
    + 384*a*B^3*X^2*Y^5 + 768*a^2*h*D*X^4*Y^4*k^3 - 1856*a^2*h^2*D*E*X^2*Y^3*k^2
    - 640*a^2*h^3*D^3*X^2*Y^2*k - 1856*a^2*h*B*E*X^2*Y^4*k + 768*a^2*h^2*B*X^4*Y^5
    - 608*a^2*h^2*B*D^2*X^2*Y^3 - 608*a^2*h*B^2*D*X^2*Y^4*k^3 - 640*a^2*B^3*X^2*Y^5*k^2
    - 128*a^3*h*D*X^4*Y^4*k + 64*a^3*h^2*D*E*X^2*Y^3 - 64*a^3*h^3*D*X^4*Y^4*k^3
    - 384*a^3*h^3*D^3*X^2*Y^2*k^3 - 64*a^3*B*X^4*Y^5 + 64*a^3*h*B*E*X^2*Y^4*k^3
    - 128*a^3*h^2*B*X^4*Y^5*k^2 - 288*a^3*h^2*B*D^2*X^2*Y^3*k^2 - 288*a^3*h*B^2*D*X^2*Y^4*k
    - 384*a^3*B^3*X^2*Y^5 - 224*a^4*h*D*X^4*Y^4*k^3 - 128*a^4*h^3*D*X^4*Y^4*k
    + 128*a^4*h^3*D^3*X^2*Y^2*k - 128*a^4*B*X^4*Y^5*k^2 - 224*a^4*h^2*B*X^4*Y^5
    + 160*a^4*h^2*B*D^2*X^2*Y^3 + 160*a^4*h*B^2*D*X^2*Y^4*k^3 + 128*a^4*B^3*X^2*Y^5*k^2

theorem clear3 (a h b d W X Y k : ℝ) :
    top3 a h (b*X) (d*(X*Y)) (W*(X^2*Y)) X Y k =
      32*X^5*Y^5 * poly3 a b d h W k := by
  unfold top3 poly3
  grind (ringSteps := 1500000) only

def top4 (a h B D E X Y k : ℝ) : ℝ :=
  96*X^5*Y^5 + 384*h*E*X^3*Y^4*k^3 + 96*h^2*X^5*Y^5*k^2 - 1536*h^2*E^2*X*Y^3*k^2
    + 384*h^3*E*X^3*Y^4*k + 96*h^4*X^5*Y^5*k^4 + 1152*h^2*D^2*X^3*Y^3*k^2
    - 2688*h^3*D^2*E*X*Y^2*k + 128*h^4*D^2*X^3*Y^3 - 256*h^4*D^2*X^3*Y^3*k^4 - 256*h^4*D^4*X*Y
    + 128*h^4*D^4*X*Y*k^4 - 96*h*B*D*X^3*Y^4*k - 1088*h^2*B*D*E*X*Y^3 - 1088*h^2*B*D*E*X*Y^3*k^4
    - 96*h^3*B*D*X^3*Y^4*k^3 - 192*h^3*B*D^3*X*Y^2*k^3 - 256*B^2*X^3*Y^5 + 128*B^2*X^3*Y^5*k^4
    - 2688*h*B^2*E*X*Y^4*k^3 + 1152*h^2*B^2*X^3*Y^5*k^2 - 480*h^2*B^2*D^2*X*Y^3*k^2
    - 192*h*B^3*D*X*Y^4*k + 128*B^4*X*Y^5 - 256*B^4*X*Y^5*k^4 - 96*a*X^5*Y^5*k^2
    - 320*a*h^2*X^5*Y^5 - 320*a*h^2*X^5*Y^5*k^4 + 512*a*h^2*E^2*X*Y^3 + 512*a*h^2*E^2*X*Y^3*k^4
    - 96*a*h^4*X^5*Y^5*k^2 + 960*a*h^2*D^2*X^3*Y^3*k^4 - 2112*a*h^3*D^2*E*X*Y^2*k^3
    - 320*a*h^4*D^2*X^3*Y^3*k^2 - 128*a*h^4*D^4*X*Y*k^2 - 1408*a*h^2*B*D*E*X*Y^3*k^2
    - 192*a*h^3*B*D^3*X*Y^2*k - 320*a*B^2*X^3*Y^5*k^2 - 2112*a*h*B^2*E*X*Y^4*k
    + 960*a*h^2*B^2*X^3*Y^5 - 224*a*h^2*B^2*D^2*X*Y^3 - 224*a*h^2*B^2*D^2*X*Y^3*k^4
    - 192*a*h*B^3*D*X*Y^4*k^3 - 128*a*B^4*X*Y^5*k^2 + 64*a^2*X^5*Y^5 + 256*a^2*X^5*Y^5*k^4
    - 768*a^2*h*E*X^3*Y^4*k^3 - 160*a^2*h^2*X^5*Y^5*k^2 + 2560*a^2*h^2*E^2*X*Y^3*k^2
    - 768*a^2*h^3*E*X^3*Y^4*k + 256*a^2*h^4*X^5*Y^5 + 64*a^2*h^4*X^5*Y^5*k^4
    - 1920*a^2*h^2*D^2*X^3*Y^3*k^2 + 3264*a^2*h^3*D^2*E*X*Y^2*k - 512*a^2*h^4*D^2*X^3*Y^3
    + 352*a^2*h^4*D^2*X^3*Y^3*k^4 + 512*a^2*h^4*D^4*X*Y - 256*a^2*h^4*D^4*X*Y*k^4
    - 192*a^2*h*B*D*X^3*Y^4*k + 1472*a^2*h^2*B*D*E*X*Y^3 + 1472*a^2*h^2*B*D*E*X*Y^3*k^4
    - 192*a^2*h^3*B*D*X^3*Y^4*k^3 + 384*a^2*h^3*B*D^3*X*Y^2*k^3 + 352*a^2*B^2*X^3*Y^5
    - 512*a^2*B^2*X^3*Y^5*k^4 + 3264*a^2*h*B^2*E*X*Y^4*k^3 - 1920*a^2*h^2*B^2*X^3*Y^5*k^2
    + 992*a^2*h^2*B^2*D^2*X*Y^3*k^2 + 384*a^2*h*B^3*D*X*Y^4*k - 256*a^2*B^4*X*Y^5
    + 512*a^2*B^4*X*Y^5*k^4 + 320*a^3*X^5*Y^5*k^2 + 320*a^3*h^4*X^5*Y^5*k^2
    + 64*a^3*h^2*D^2*X^3*Y^3 - 1568*a^3*h^2*D^2*X^3*Y^3*k^4 + 2112*a^3*h^3*D^2*E*X*Y^2*k^3
    + 224*a^3*h^4*D^2*X^3*Y^3*k^2 + 256*a^3*h^4*D^4*X*Y*k^2 - 384*a^3*h*B*D*X^3*Y^4*k^3
    + 1408*a^3*h^2*B*D*E*X*Y^3*k^2 - 384*a^3*h^3*B*D*X^3*Y^4*k + 384*a^3*h^3*B*D^3*X*Y^2*k
    + 224*a^3*B^2*X^3*Y^5*k^2 + 2112*a^3*h*B^2*E*X*Y^4*k - 1568*a^3*h^2*B^2*X^3*Y^5
    + 64*a^3*h^2*B^2*X^3*Y^5*k^4 + 448*a^3*h^2*B^2*D^2*X*Y^3 + 448*a^3*h^2*B^2*D^2*X*Y^3*k^4
    + 384*a^3*h*B^3*D*X*Y^4*k^3 + 256*a^3*B^4*X*Y^5*k^2 - 32*a^4*X^5*Y^5 - 128*a^4*X^5*Y^5*k^4
    + 384*a^4*h*E*X^3*Y^4*k^3 - 480*a^4*h^2*X^5*Y^5*k^2 + 384*a^4*h^3*E*X^3*Y^4*k
    - 128*a^4*h^4*X^5*Y^5 - 32*a^4*h^4*X^5*Y^5*k^4 + 800*a^4*h^2*D^2*X^3*Y^3*k^2
    - 576*a^4*h^3*D^2*E*X*Y^2*k + 384*a^4*h^4*D^2*X^3*Y^3 - 96*a^4*h^4*D^2*X^3*Y^3*k^4
    - 256*a^4*h^4*D^4*X*Y + 128*a^4*h^4*D^4*X*Y*k^4 + 288*a^4*h*B*D*X^3*Y^4*k
    - 384*a^4*h^2*B*D*E*X*Y^3 - 384*a^4*h^2*B*D*E*X*Y^3*k^4 + 288*a^4*h^3*B*D*X^3*Y^4*k^3
    - 192*a^4*h^3*B*D^3*X*Y^2*k^3 - 96*a^4*B^2*X^3*Y^5 + 384*a^4*B^2*X^3*Y^5*k^4
    - 576*a^4*h*B^2*E*X*Y^4*k^3 + 800*a^4*h^2*B^2*X^3*Y^5*k^2 - 544*a^4*h^2*B^2*D^2*X*Y^3*k^2
    - 192*a^4*h*B^3*D*X*Y^4*k + 128*a^4*B^4*X*Y^5 - 256*a^4*B^4*X*Y^5*k^4 + 32*a^5*X^5*Y^5*k^2
    + 64*a^5*h^2*X^5*Y^5 + 64*a^5*h^2*X^5*Y^5*k^4 + 32*a^5*h^4*X^5*Y^5*k^2
    - 64*a^5*h^2*D^2*X^3*Y^3 + 608*a^5*h^2*D^2*X^3*Y^3*k^4 + 96*a^5*h^4*D^2*X^3*Y^3*k^2
    - 128*a^5*h^4*D^4*X*Y*k^2 + 384*a^5*h*B*D*X^3*Y^4*k^3 + 384*a^5*h^3*B*D*X^3*Y^4*k
    - 192*a^5*h^3*B*D^3*X*Y^2*k + 96*a^5*B^2*X^3*Y^5*k^2 + 608*a^5*h^2*B^2*X^3*Y^5
    - 64*a^5*h^2*B^2*X^3*Y^5*k^4 - 224*a^5*h^2*B^2*D^2*X*Y^3 - 224*a^5*h^2*B^2*D^2*X*Y^3*k^4
    - 192*a^5*h*B^3*D*X*Y^4*k^3 - 128*a^5*B^4*X*Y^5*k^2 + 32*a^6*h^2*X^5*Y^5*k^2
    - 32*a^6*h^2*D^2*X^3*Y^3*k^2 - 32*a^6*h^2*B^2*X^3*Y^5*k^2 + 32*a^6*h^2*B^2*D^2*X*Y^3*k^2

theorem clear4 (a h b d W X Y k : ℝ) :
    top4 a h (b*X) (d*(X*Y)) (W*(X^2*Y)) X Y k =
      32*X^5*Y^5 * poly4 a b d h W k := by
  unfold top4 poly4
  grind (ringSteps := 1500000) only

def top5 (a h B D E X Y k : ℝ) : ℝ :=
  288*h*D*X^4*Y^4*k^3 - 2368*h^2*D*E*X^2*Y^3*k^2 - 256*h^3*D*X^4*Y^4*k
    - 320*h^3*D*X^4*Y^4*k^5 + 4224*h^3*D*E^2*Y^2*k + 640*h^3*D*E^2*Y^2*k^5 - 256*h^4*D*E*X^2*Y^3
    + 1280*h^4*D*E*X^2*Y^3*k^4 - 256*h^5*D*X^4*Y^4*k^3 - 1024*h^3*D^3*X^2*Y^2*k
    + 384*h^3*D^3*X^2*Y^2*k^5 + 1280*h^4*D^3*E*Y - 640*h^4*D^3*E*Y*k^4 + 512*h^5*D^3*X^2*Y^2*k^3
    - 256*B*X^4*Y^5*k^2 + 1280*h*B*E*X^2*Y^4*k - 256*h*B*E*X^2*Y^4*k^5 - 320*h^2*B*X^4*Y^5
    - 256*h^2*B*X^4*Y^5*k^4 + 640*h^2*B*E^2*Y^3 + 4224*h^2*B*E^2*Y^3*k^4
    - 2368*h^3*B*E*X^2*Y^4*k^3 + 288*h^4*B*X^4*Y^5*k^2 + 256*h^2*B*D^2*X^2*Y^3
    - 384*h^2*B*D^2*X^2*Y^3*k^4 + 1984*h^3*B*D^2*E*Y^2*k^3 - 1344*h^4*B*D^2*X^2*Y^3*k^2
    - 1344*h*B^2*D*X^2*Y^4*k^3 + 1984*h^2*B^2*D*E*Y^3*k^2 - 384*h^3*B^2*D*X^2*Y^4*k
    + 256*h^3*B^2*D*X^2*Y^4*k^5 + 192*h^3*B^2*D^3*Y^2*k - 96*h^3*B^2*D^3*Y^2*k^5
    + 512*B^3*X^2*Y^5*k^2 - 640*h*B^3*E*Y^4*k + 1280*h*B^3*E*Y^4*k^5 + 384*h^2*B^3*X^2*Y^5
    - 1024*h^2*B^3*X^2*Y^5*k^4 - 96*h^2*B^3*D^2*Y^3 + 192*h^2*B^3*D^2*Y^3*k^4
    + 704*a*h*D*X^4*Y^4*k + 512*a*h*D*X^4*Y^4*k^5 - 384*a*h^2*D*E*X^2*Y^3
    - 2176*a*h^2*D*E*X^2*Y^3*k^4 - 96*a*h^3*D*X^4*Y^4*k^3 + 4096*a*h^3*D*E^2*Y^2*k^3
    + 1024*a*h^4*D*E*X^2*Y^3*k^2 + 256*a*h^5*D*X^4*Y^4*k - 64*a*h^5*D*X^4*Y^4*k^5
    - 1472*a*h^3*D^3*X^2*Y^2*k^3 + 640*a*h^4*D^3*E*Y*k^2 + 256*a*h^5*D^3*X^2*Y^2*k
    + 256*a*h^5*D^3*X^2*Y^2*k^5 - 64*a*B*X^4*Y^5 + 256*a*B*X^4*Y^5*k^4
    + 1024*a*h*B*E*X^2*Y^4*k^3 - 96*a*h^2*B*X^4*Y^5*k^2 + 4096*a*h^2*B*E^2*Y^3*k^2
    - 2176*a*h^3*B*E*X^2*Y^4*k - 384*a*h^3*B*E*X^2*Y^4*k^5 + 512*a*h^4*B*X^4*Y^5
    + 704*a*h^4*B*X^4*Y^5*k^4 - 160*a*h^2*B*D^2*X^2*Y^3*k^2 + 1344*a*h^3*B*D^2*E*Y^2*k
    + 576*a*h^3*B*D^2*E*Y^2*k^5 - 896*a*h^4*B*D^2*X^2*Y^3 - 416*a*h^4*B*D^2*X^2*Y^3*k^4
    - 416*a*h*B^2*D*X^2*Y^4*k - 896*a*h*B^2*D*X^2*Y^4*k^5 + 576*a*h^2*B^2*D*E*Y^3
    + 1344*a*h^2*B^2*D*E*Y^3*k^4 - 160*a*h^3*B^2*D*X^2*Y^4*k^3 + 96*a*h^3*B^2*D^3*Y^2*k^3
    + 256*a*B^3*X^2*Y^5 + 256*a*B^3*X^2*Y^5*k^4 + 640*a*h*B^3*E*Y^4*k^3
    - 1472*a*h^2*B^3*X^2*Y^5*k^2 + 96*a*h^2*B^3*D^2*Y^3*k^2 - 224*a^2*h*D*X^4*Y^4*k^3
    + 3776*a^2*h^2*D*E*X^2*Y^3*k^2 - 768*a^2*h^3*D*X^4*Y^4*k + 704*a^2*h^3*D*X^4*Y^4*k^5
    - 4864*a^2*h^3*D*E^2*Y^2*k - 768*a^2*h^3*D*E^2*Y^2*k^5 + 1280*a^2*h^4*D*E*X^2*Y^3
    - 1792*a^2*h^4*D*E*X^2*Y^3*k^4 + 768*a^2*h^5*D*X^4*Y^4*k^3 + 2176*a^2*h^3*D^3*X^2*Y^2*k
    - 1568*a^2*h^3*D^3*X^2*Y^2*k^5 - 2560*a^2*h^4*D^3*E*Y + 1280*a^2*h^4*D^3*E*Y*k^4
    - 1024*a^2*h^5*D^3*X^2*Y^2*k^3 + 768*a^2*B*X^4*Y^5*k^2 - 1792*a^2*h*B*E*X^2*Y^4*k
    + 1280*a^2*h*B*E*X^2*Y^4*k^5 + 704*a^2*h^2*B*X^4*Y^5 - 768*a^2*h^2*B*X^4*Y^5*k^4
    - 768*a^2*h^2*B*E^2*Y^3 - 4864*a^2*h^2*B*E^2*Y^3*k^4 + 3776*a^2*h^3*B*E*X^2*Y^4*k^3
    - 224*a^2*h^4*B*X^4*Y^5*k^2 - 320*a^2*h^2*B*D^2*X^2*Y^3 + 640*a^2*h^2*B*D^2*X^2*Y^3*k^4
    - 4032*a^2*h^3*B*D^2*E*Y^2*k^3 + 2720*a^2*h^4*B*D^2*X^2*Y^3*k^2
    + 2720*a^2*h*B^2*D*X^2*Y^4*k^3 - 4032*a^2*h^2*B^2*D*E*Y^3*k^2 + 640*a^2*h^3*B^2*D*X^2*Y^4*k
    - 320*a^2*h^3*B^2*D*X^2*Y^4*k^5 - 576*a^2*h^3*B^2*D^3*Y^2*k + 288*a^2*h^3*B^2*D^3*Y^2*k^5
    - 1024*a^2*B^3*X^2*Y^5*k^2 + 1280*a^2*h*B^3*E*Y^4*k - 2560*a^2*h*B^3*E*Y^4*k^5
    - 1568*a^2*h^2*B^3*X^2*Y^5 + 2176*a^2*h^2*B^3*X^2*Y^5*k^4 + 288*a^2*h^2*B^3*D^2*Y^3
    - 576*a^2*h^2*B^3*D^2*Y^3*k^4 - 768*a^3*h*D*X^4*Y^4*k - 1152*a^3*h*D*X^4*Y^4*k^5
    + 256*a^3*h^2*D*E*X^2*Y^3 + 3840*a^3*h^2*D*E*X^2*Y^3*k^4 - 736*a^3*h^3*D*X^4*Y^4*k^3
    - 4096*a^3*h^3*D*E^2*Y^2*k^3 - 512*a^3*h^4*D*E*X^2*Y^3*k^2 - 128*a^3*h^5*D*X^4*Y^4*k^5
    + 3104*a^3*h^3*D^3*X^2*Y^2*k^3 - 1280*a^3*h^4*D^3*E*Y*k^2 - 512*a^3*h^5*D^3*X^2*Y^2*k
    - 512*a^3*h^5*D^3*X^2*Y^2*k^5 - 128*a^3*B*X^4*Y^5 - 512*a^3*h*B*E*X^2*Y^4*k^3
    - 736*a^3*h^2*B*X^4*Y^5*k^2 - 4096*a^3*h^2*B*E^2*Y^3*k^2 + 3840*a^3*h^3*B*E*X^2*Y^4*k
    + 256*a^3*h^3*B*E*X^2*Y^4*k^5 - 1152*a^3*h^4*B*X^4*Y^5 - 768*a^3*h^4*B*X^4*Y^5*k^4
    + 416*a^3*h^2*B*D^2*X^2*Y^3*k^2 - 2688*a^3*h^3*B*D^2*E*Y^2*k - 1152*a^3*h^3*B*D^2*E*Y^2*k^5
    + 1792*a^3*h^4*B*D^2*X^2*Y^3 + 832*a^3*h^4*B*D^2*X^2*Y^3*k^4 + 832*a^3*h*B^2*D*X^2*Y^4*k
    + 1792*a^3*h*B^2*D*X^2*Y^4*k^5 - 1152*a^3*h^2*B^2*D*E*Y^3 - 2688*a^3*h^2*B^2*D*E*Y^3*k^4
    + 416*a^3*h^3*B^2*D*X^2*Y^4*k^3 - 288*a^3*h^3*B^2*D^3*Y^2*k^3 - 512*a^3*B^3*X^2*Y^5
    - 512*a^3*B^3*X^2*Y^5*k^4 - 1280*a^3*h*B^3*E*Y^4*k^3 + 3104*a^3*h^2*B^3*X^2*Y^5*k^2
    - 288*a^3*h^2*B^3*D^2*Y^3*k^2 + 96*a^4*h*D*X^4*Y^4*k^3 - 1472*a^4*h^2*D*E*X^2*Y^3*k^2
    + 1152*a^4*h^3*D*X^4*Y^4*k - 64*a^4*h^3*D*X^4*Y^4*k^5 + 640*a^4*h^3*D*E^2*Y^2*k
    + 128*a^4*h^3*D*E^2*Y^2*k^5 - 1024*a^4*h^4*D*E*X^2*Y^3 + 512*a^4*h^4*D*E*X^2*Y^3*k^4
    - 512*a^4*h^5*D*X^4*Y^4*k^3 - 1280*a^4*h^3*D^3*X^2*Y^2*k + 1984*a^4*h^3*D^3*X^2*Y^2*k^5
    + 1280*a^4*h^4*D^3*E*Y - 640*a^4*h^4*D^3*E*Y*k^4 + 512*a^4*h^5*D^3*X^2*Y^2*k^3
    - 512*a^4*B*X^4*Y^5*k^2 + 512*a^4*h*B*E*X^2*Y^4*k - 1024*a^4*h*B*E*X^2*Y^4*k^5
    - 64*a^4*h^2*B*X^4*Y^5 + 1152*a^4*h^2*B*X^4*Y^5*k^4 + 128*a^4*h^2*B*E^2*Y^3
    + 640*a^4*h^2*B*E^2*Y^3*k^4 - 1472*a^4*h^3*B*E*X^2*Y^4*k^3 + 96*a^4*h^4*B*X^4*Y^5*k^2
    - 128*a^4*h^2*B*D^2*X^2*Y^3 - 128*a^4*h^2*B*D^2*X^2*Y^3*k^4 + 2112*a^4*h^3*B*D^2*E*Y^2*k^3
    - 1408*a^4*h^4*B*D^2*X^2*Y^3*k^2 - 1408*a^4*h*B^2*D*X^2*Y^4*k^3
    + 2112*a^4*h^2*B^2*D*E*Y^3*k^2 - 128*a^4*h^3*B^2*D*X^2*Y^4*k - 128*a^4*h^3*B^2*D*X^2*Y^4*k^5
    + 576*a^4*h^3*B^2*D^3*Y^2*k - 288*a^4*h^3*B^2*D^3*Y^2*k^5 + 512*a^4*B^3*X^2*Y^5*k^2
    - 640*a^4*h*B^3*E*Y^4*k + 1280*a^4*h*B^3*E*Y^4*k^5 + 1984*a^4*h^2*B^3*X^2*Y^5
    - 1280*a^4*h^2*B^3*X^2*Y^5*k^4 - 288*a^4*h^2*B^3*D^2*Y^3 + 576*a^4*h^2*B^3*D^2*Y^3*k^4
    + 64*a^5*h*D*X^4*Y^4*k + 640*a^5*h*D*X^4*Y^4*k^5 + 128*a^5*h^2*D*E*X^2*Y^3
    - 1664*a^5*h^2*D*E*X^2*Y^3*k^4 + 992*a^5*h^3*D*X^4*Y^4*k^3 - 512*a^5*h^4*D*E*X^2*Y^3*k^2
    - 256*a^5*h^5*D*X^4*Y^4*k + 192*a^5*h^5*D*X^4*Y^4*k^5 - 1792*a^5*h^3*D^3*X^2*Y^2*k^3
    + 640*a^5*h^4*D^3*E*Y*k^2 + 256*a^5*h^5*D^3*X^2*Y^2*k + 256*a^5*h^5*D^3*X^2*Y^2*k^5
    + 192*a^5*B*X^4*Y^5 - 256*a^5*B*X^4*Y^5*k^4 - 512*a^5*h*B*E*X^2*Y^4*k^3
    + 992*a^5*h^2*B*X^4*Y^5*k^2 - 1664*a^5*h^3*B*E*X^2*Y^4*k + 128*a^5*h^3*B*E*X^2*Y^4*k^5
    + 640*a^5*h^4*B*X^4*Y^5 + 64*a^5*h^4*B*X^4*Y^5*k^4 - 352*a^5*h^2*B*D^2*X^2*Y^3*k^2
    + 1344*a^5*h^3*B*D^2*E*Y^2*k + 576*a^5*h^3*B*D^2*E*Y^2*k^5 - 896*a^5*h^4*B*D^2*X^2*Y^3
    - 416*a^5*h^4*B*D^2*X^2*Y^3*k^4 - 416*a^5*h*B^2*D*X^2*Y^4*k - 896*a^5*h*B^2*D*X^2*Y^4*k^5
    + 576*a^5*h^2*B^2*D*E*Y^3 + 1344*a^5*h^2*B^2*D*E*Y^3*k^4 - 352*a^5*h^3*B^2*D*X^2*Y^4*k^3
    + 288*a^5*h^3*B^2*D^3*Y^2*k^3 + 256*a^5*B^3*X^2*Y^5 + 256*a^5*B^3*X^2*Y^5*k^4
    + 640*a^5*h*B^3*E*Y^4*k^3 - 1792*a^5*h^2*B^3*X^2*Y^5*k^2 + 288*a^5*h^2*B^3*D^2*Y^3*k^2
    - 160*a^6*h*D*X^4*Y^4*k^3 + 64*a^6*h^2*D*E*X^2*Y^3*k^2 - 128*a^6*h^3*D*X^4*Y^4*k
    - 320*a^6*h^3*D*X^4*Y^4*k^5 + 128*a^6*h^3*D^3*X^2*Y^2*k - 800*a^6*h^3*D^3*X^2*Y^2*k^5
    - 320*a^6*h^2*B*X^4*Y^5 - 128*a^6*h^2*B*X^4*Y^5*k^4 + 64*a^6*h^3*B*E*X^2*Y^4*k^3
    - 160*a^6*h^4*B*X^4*Y^5*k^2 + 192*a^6*h^2*B*D^2*X^2*Y^3 - 128*a^6*h^2*B*D^2*X^2*Y^3*k^4
    - 64*a^6*h^3*B*D^2*E*Y^2*k^3 + 32*a^6*h^4*B*D^2*X^2*Y^3*k^2 + 32*a^6*h*B^2*D*X^2*Y^4*k^3
    - 64*a^6*h^2*B^2*D*E*Y^3*k^2 - 128*a^6*h^3*B^2*D*X^2*Y^4*k + 192*a^6*h^3*B^2*D*X^2*Y^4*k^5
    - 192*a^6*h^3*B^2*D^3*Y^2*k + 96*a^6*h^3*B^2*D^3*Y^2*k^5 - 800*a^6*h^2*B^3*X^2*Y^5
    + 128*a^6*h^2*B^3*X^2*Y^5*k^4 + 96*a^6*h^2*B^3*D^2*Y^3 - 192*a^6*h^2*B^3*D^2*Y^3*k^4
    - 160*a^7*h^3*D*X^4*Y^4*k^3 + 160*a^7*h^3*D^3*X^2*Y^2*k^3 - 160*a^7*h^2*B*X^4*Y^5*k^2
    + 96*a^7*h^2*B*D^2*X^2*Y^3*k^2 + 96*a^7*h^3*B^2*D*X^2*Y^4*k^3 - 96*a^7*h^3*B^2*D^3*Y^2*k^3
    + 160*a^7*h^2*B^3*X^2*Y^5*k^2 - 96*a^7*h^2*B^3*D^2*Y^3*k^2

theorem clear5 (a h b d W X Y k : ℝ) :
    top5 a h (b*X) (d*(X*Y)) (W*(X^2*Y)) X Y k =
      32*X^5*Y^5 * poly5 a b d h W k := by
  unfold top5 poly5
  grind (ringSteps := 1500000) only

def X (u : ℝ) := 1+u^2
def B (u : ℝ) := 1-u^2
def D (u v σ : ℝ) := B u * B v + 4*σ*u*v
def E (a u v σ : ℝ) := B v * X u ^ 2 - (1-a) * B u * D u v σ

theorem chart (a u v σ : ℝ) (hu : 0 ≤ u) :
    let b := C u
    let d := b*C v + σ*Real.sqrt (1-b^2)*S v
    let W := C v-(1-a)*b*d
    B u = b*X u ∧ D u v σ = d*(X u*X v) ∧ E a u v σ = W*(X u^2*X v) := by
  have h : Real.sqrt (1-C u^2) = S u := by
    rw [← circle, Real.sqrt_sq (by unfold S; positivity : 0 ≤ S u)]
  dsimp only
  rw [h]
  unfold E D B X C S
  constructor
  · field_simp
  constructor <;> field_simp <;> ring

def weight (u v : ℝ) := 32*X u^5*X v^5

theorem weight_pos (u v : ℝ) : 0 < weight u v := by
  unfold weight X
  positivity

def row (a h B D E X Y k s : ℝ) : ℕ → ℝ
  | 0 => 2*s*top5 a h B D E X Y k
  | 1 => 2*top4 a h B D E X Y k
  | 2 => 3*s*top3 a h B D E X Y k
  | 3 => 7*top2 a h B D E X Y k
  | 4 => 28*s*top1 a h B D E X Y k
  | _ => 252*(32*X^5*Y^5)

theorem identity (a h u v σ n k s : ℝ) (hu : 0 ≤ u)
    (ha : 0 < a) (ha' : a < 1) (hn : n^2 = 1-a^2) :
    let b := C u
    let d := b*C v + σ*Real.sqrt (1-b^2)*S v
    let W := C v-(1-a)*b*d
    let q := Slope.Q a n h b d W k
    row a h (B u) (D u v σ) (E a u v σ) (X u) (X v) k s =
      Bernstein.signed (weight u v) (q.coeff 8) (q.coeff 7) (q.coeff 6)
        (q.coeff 5) (q.coeff 4) s := by
  let b := C u
  let d := b*C v + σ*Real.sqrt (1-b^2)*S v
  let W := C v-(1-a)*b*d
  obtain ⟨hb,hd,hw⟩ := chart a u v σ hu
  obtain ⟨h₁,h₂,h₃,h₄,h₅⟩ := Expanded.coefficients a n h b d W k hn ha' ha
  dsimp only
  rw [hb,hd,hw,h₁,h₂,h₃,h₄,h₅]
  funext i
  rcases i with _|_|_|_|_|i <;>
    simp only [row,Bernstein.signed,clear1,clear2,clear3,clear4,clear5,weight,b,d,W] <;> ring

#print axioms FivePairs.Clear.identity
end FivePairs.Clear
