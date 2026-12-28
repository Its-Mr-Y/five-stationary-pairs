module

public import Mathlib.LinearAlgebra.Charpoly.Basic
public import Mathlib.LinearAlgebra.Matrix.Charpoly.Coeff
public import Mathlib.Algebra.Polynomial.Splits
public import Mathlib.Analysis.Calculus.LocalExtr.Polynomial
public import Mathlib.Algebra.Polynomial.FieldDivision

/-!
A determinant bound for a finite algebra presented by generators and relations.
The determinant argument does not require the projection to separate the points.
-/

@[expose] public section
noncomputable section
namespace FivePairs.Presentation
open Polynomial Matrix

variable {m n : Type} [Fintype m] [Fintype n] [DecidableEq m] [DecidableEq n]

/-- If the cokernel of A surjects onto that of D, a lift of the map gives
this block factorization. No assumption on distinct eigenvalues is needed. -/
theorem det_dvd {R : Type} [CommRing R] (A : Matrix m m R) (D : Matrix n n R)
    (L : Matrix n m R) (W : Matrix n m R) (P : Matrix m n R) (U : Matrix n n R)
    (hw : L * A = D * W) (hu : 1 - L * P = D * U) : D.det ∣ A.det := by
  have h : fromBlocks (1 : Matrix m m R) 0 L (1 : Matrix n n R) *
      fromBlocks A (-P) 0 1 =
      fromBlocks (1 : Matrix m m R) 0 0 D * fromBlocks A (-P) W U := by
    simp [fromBlocks_multiply, hw, neg_add_eq_sub, hu]
  have hd := congrArg Matrix.det h
  rw [det_mul, det_mul, det_fromBlocks_zero₁₂, det_fromBlocks_zero₂₁,
    det_fromBlocks_zero₁₂, det_one, det_one, mul_one, mul_one, one_mul, one_mul] at hd
  exact ⟨_, hd⟩

variable {B : Type} [CommRing B] [Algebra ℝ B]
variable (b : Module.Basis n ℝ B) (t : B)

def coords (x : B) : n → ℝ[X] := fun i => C (b.repr x i)

def D : Matrix n n ℝ[X] := (Algebra.leftMulMatrix b t).charmatrix

theorem X_relation (x : B) :
    D b t *ᵥ coords b x = (X : ℝ[X]) • coords b x - coords b (t*x) := by
  unfold D charmatrix
  rw [sub_mulVec, scalar_apply, diagonal_const_mulVec]
  congr 1
  ext i : 1
  unfold coords
  rw [← Algebra.leftMulMatrix_mulVec_repr b t x]
  simp [mulVec, dotProduct, map_sum]

theorem lift_poly (x : B) (p : ℝ[X]) :
    ∃ w : n → ℝ[X], p • coords b x - coords b (aeval t p * x) = D b t *ᵥ w := by
  induction p using Polynomial.induction_on with
  | C a =>
    refine ⟨0, ?_⟩
    rw [mulVec_zero, sub_eq_zero, aeval_C, ← Algebra.smul_def]
    ext i : 1
    simp [coords]
  | add p q hp hq =>
    obtain ⟨u, hu⟩ := hp
    obtain ⟨v, hv⟩ := hq
    refine ⟨u+v, ?_⟩
    rw [mulVec_add, ← hu, ← hv, map_add, add_mul, add_smul]
    have hadd (y z : B) : coords b (y+z) = coords b y + coords b z := by
      ext i : 1
      simp [coords]
    rw [hadd, add_sub_add_comm]
  | monomial k a hp =>
    obtain ⟨u, hu⟩ := hp
    let p : ℝ[X] := C a * X^k
    refine ⟨(X : ℝ[X]) • u + coords b (aeval t p * x), ?_⟩
    rw [mulVec_add, mulVec_smul, ← hu, X_relation, pow_succ', mul_left_comm,
        mul_smul, map_mul, aeval_X, mul_assoc, smul_sub, sub_add_sub_cancel]

def L (a : m → B) : Matrix n m ℝ[X] := Matrix.of fun i j => coords b (a j) i

def combine (a : m → B) (p : m → ℝ[X]) : B := ∑ j, aeval t (p j) * a j

omit [DecidableEq m] in
theorem lift_sum (a : m → B) (p : m → ℝ[X]) :
    ∃ w : n → ℝ[X], L b a *ᵥ p - coords b (combine t a p) = D b t *ᵥ w := by
  choose w hw using fun j => lift_poly b t (a j) (p j)
  refine ⟨∑ j, w j, ?_⟩
  have h : D b t *ᵥ (∑ j, w j) = ∑ j, D b t *ᵥ w j := by
    exact map_sum (D b t).mulVecLin w _
  rw [h]
  simp_rw [← hw]
  ext i : 1
  simp [mulVec, dotProduct, L, combine, coords, Finset.sum_sub_distrib,
    Finset.sum_apply, mul_comm]

/-- The generators a span B under multiplication by t, and the columns of A
give relations on them. Thus the characteristic polynomial divides det A. -/
theorem char_dvd (a : m → B) (A : Matrix m m ℝ[X])
    (rels : ∀ j, combine t a (fun i => A i j) = 0)
    (gen : ∀ x : B, ∃ p, combine t a p = x) :
    (Algebra.leftMulMatrix b t).charpoly ∣ A.det := by
  choose w hw using fun j => lift_sum b t a (fun i => A i j)
  choose p hp using fun j => gen (b j)
  choose u hu using fun j => lift_sum b t a (p j)
  apply det_dvd A (D b t) (L b a) (Matrix.of fun i j => w j i)
    (Matrix.of fun i j => p j i) (Matrix.of fun i j => -u j i)
  · apply Matrix.ext
    intro i j
    have h := hw j
    rw [rels] at h
    simpa [coords, Matrix.mul_apply, mulVec, dotProduct] using congrFun h i
  · apply Matrix.ext
    intro i j
    have h := hu j
    rw [hp] at h
    have hc : coords b (b j) i = (1 : Matrix n n ℝ[X]) i j := by
      by_cases hij : i = j
      · subst i; simp [coords]
      · simp [coords, hij]
    have hx := congrFun h i
    rw [Pi.sub_apply, hc] at hx
    simpa [Matrix.mul_apply, mulVec, dotProduct, Finset.sum_neg_distrib] using
      (show (1 : Matrix n n ℝ[X]) i j - (L b a *ᵥ p j) i = -(D b t *ᵥ u j) i by
        rw [← hx, neg_sub])

/-- A real-split quotient, including nilpotents, cannot have dimension
larger than the number of real roots of the determinant with multiplicity. -/
theorem dimension_bound (a : m → B) (A : Matrix m m ℝ[X])
    (rels : ∀ j, combine t a (fun i => A i j) = 0)
    (gen : ∀ x : B, ∃ p, combine t a p = x)
    (split : (Algebra.leftMulMatrix b t).charpoly.Splits)
    (hne : A.det ≠ 0) :
    Module.finrank ℝ B ≤ A.det.roots.card := by
  rw [Module.finrank_eq_card_basis b, ← Matrix.charpoly_natDegree_eq_dim
    (Algebra.leftMulMatrix b t), split.natDegree_eq_card_roots]
  exact Multiset.card_le_card (Polynomial.roots.le_of_dvd hne (char_dvd b t a A rels gen))

#print axioms FivePairs.Presentation.dimension_bound

end FivePairs.Presentation
