module

public import Slope
public import Compact

@[expose] public section

/-!
# Exact certificate for the worked 120° orbit pair

A slope of 1/2 suffices. Each half-line uses just one bisection.
The proof computes the degree-nine polynomial from the Bézout matrix,
then checks four sets of rational Bernstein controls by polynomial identities.
-/

noncomputable section
namespace FivePairs.Example120
open Polynomial Compact

def coefficients := projection (-3) (175/64) (39/64) (5817/4096) (351/256)
  (-159831/262144) (-7317/262144) (211167/8388608) (-29403/16777216)

set_option maxHeartbeats 1000000 in
theorem projected {n : ℝ} (hn : n^2 = 3/4) :
    Slope.Q (1/2) n (1/2) 1 0 0 (1/2) = coefficients := by
  have hn4 : n^4 = (3/4)^2 := by rw [← hn]; ring
  apply Polynomial.funext
  intro x
  unfold Slope.Q Slope.elim
  rw [Matrix.det_fin_three]
  simp [Cubic.bez,Cubic.minor,Slope.first,Slope.second,hn,hn4,coefficients,projection]
  ring

def p (s : ℝ) := valueChart (-3) (175/64) (39/64) (5817/4096) (351/256) s
def q (s : ℝ) := slopeChart (-3) (175/64) (39/64) (5817/4096) s

theorem plus : Certified (p 1) (q 1) := by
  apply Certified.split
  · rw [show (fun u : ℝ => p 1 (u/2)) =
        bern5 (351/256) (11433/8192) (10497/8192) (73499/32768) (9029/16384) (120077/131072)
        by funext u; unfold p valueChart bern5; ring]
    apply Certified.positive <;> norm_num
  · rw [show (fun u : ℝ => p 1 ((1+u)/2)) =
        bern5 (120077/131072) (83961/65536) (237/64) (6601/512) 42 126
        by funext u; unfold p valueChart bern5; ring]
    apply Certified.positive <;> norm_num

theorem minus : Certified (p (-1)) (q (-1)) := by
  apply Certified.split
  · rw [show (fun u : ℝ => q (-1) (u/2)) =
        bern4 (29085/4096) (10365/8192) (187645/16384) (1421085/32768) (7151325/65536)
        by funext u; unfold q slopeChart bern4; ring]
    apply Certified.increasing <;> norm_num
  · rw [show (fun u : ℝ => p (-1) ((1+u)/2)) =
        bern5 (1754285/131072) (1430265/65536) (17907/512) (28105/512) 84 126
        by funext u; unfold p valueChart bern5; ring]
    apply Certified.positive <;> norm_num

theorem sign_check {n : ℝ} (hn : n^2 = 3/4) :
    Slope.signTest (Slope.Q (1/2) n (1/2) 1 0 0 (1/2)) := by
  rw [projected hn]
  unfold Slope.signTest coefficients projection
  simp only [coeff_add,coeff_X_pow,coeff_C_mul,coeff_X,coeff_C]
  norm_num
  exact upward_of_certificates (-3) (175/64) (39/64) (5817/4096) (351/256) plus minus

theorem five_roots {n : ℝ} (hn : n^2 = 3/4) :
    (Slope.elim (1/2) n (1/2) 1 0 0 (1/2)).roots.card ≤ 5 :=
  Slope.five_roots (by norm_num) (by norm_num) n _ _ _ _ _ (sign_check hn)

theorem at_most_five {ι : Type} [Fintype ι] {n : ℝ} (hn : 0 < n)
    (hn2 : n^2 = 3/4) (x y : ι → ℝ) (hinj : Function.Injective fun i => (x i,y i))
    (hf : ∀ i, Geometry.F (1/2) n (1/2) 1 0 0 (x i) (y i) = 0)
    (hg : ∀ i, Geometry.G (1/2) n (1/2) 1 0 0 (x i) (y i) = 0) :
    Fintype.card ι ≤ 5 :=
  (Slope.count (by norm_num) hn (1/2) 1 0 0 (1/2) x y hinj hf hg
    (Slope.nonzero (by norm_num) (by norm_num) _ _ _ _ _ _)).trans (five_roots hn2)

#print axioms FivePairs.Example120.five_roots
#print axioms FivePairs.Example120.at_most_five

end FivePairs.Example120
