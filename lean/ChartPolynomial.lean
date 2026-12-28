module
public import Checker
public import LoadControls
public import ChartPacking

/-!
# Ordinary chart source polynomials

An integer power-basis source for each ordinary row. Auxiliary homogeneous
coordinates allow integer substitutions without expanding the term list.

* `terms_fit`, `terms_value` and `initial` give the direct `LoadControls` interface.
* `evaluate_eq` and `sum_nums` compute the entire row by one homogeneous
  substitution, parametrized by the desired radix. `mass_lt` bounds the raw
  numerator in every lane independently of that radix.
* `word_read` and `word_tensor` recover the signed numerators and the exact
  tensor from the generated biased word, without any input certificate.

The per-block degree equalities enforce bihomogeneity in the two half-angle
pairs. The unused a and h degrees are filled with powers of their denominators.
This is why the same factorization works over the reals (denominators 1),
over the integers (denominators 1+q) and for mass (denominators 2).
-/
@[expose] public section
namespace FivePairs.ChartPolynomial
open Bernstein

set_option maxRecDepth 32768
set_option maxHeartbeats 2000000

/-- Powers in the order of `Clear.top1` through `Clear.top5`. -/
structure Block where
  c : ℤ
  a : ℕ
  h : ℕ
  b : ℕ
  d : ℕ
  e : ℕ
  x : ℕ
  y : ℕ
  k : ℕ

def Block.ok (p : Block) : Bool :=
  decide (p.a + p.e ≤ 9 ∧ p.h ≤ 5 ∧ p.b + p.d + 2*p.e + p.x = 5 ∧
    p.d + p.e + p.y = 5 ∧ p.c / 2^p.k * 2^p.k = p.c)

noncomputable def Block.value (a h b d e x y k : ℝ) (p : Block) :=
  (p.c : ℝ) * a^p.a * h^p.h * b^p.b * d^p.d * e^p.e * x^p.x * y^p.y * k^p.k

/-- Lists run backwards so that the sum matches the association of `Clear.top`.
The following reification proofs only erase zero and unit exponents and move signs. -/
noncomputable def values (a h b d e x y k : ℝ) : List Block → ℝ
  | [] => 0
  | p :: ps => values a h b d e x y k ps + p.value a h b d e x y k

def group0 : List Block := [
  ⟨32,0,0,0,0,0,5,5,0⟩]

theorem group0_ok : group0.all Block.ok = true := by decide +kernel

theorem group0_value (a h b d e x y k : ℝ) :
    values a h b d e x y k group0 = 32*x^5*y^5 := by
  simp only [group0,values,Block.value,Int.cast_ofNat,
    pow_zero,mul_one,zero_add]

def group1 : List Block := [
  ⟨-192,1,0,1,0,0,4,5,0⟩, ⟨-192,1,1,0,1,0,4,4,1⟩]

theorem group1_ok : group1.all Block.ok = true := by decide +kernel

theorem group1_value (a h b d e x y k : ℝ) :
    values a h b d e x y k group1 = Clear.top1 a h b d e x y k := by
  simp only [Clear.top1,group1,values,Block.value,Int.cast_neg,Int.cast_ofNat,
    pow_zero,pow_one,mul_one,zero_add,sub_eq_add_neg,neg_mul]

def group2 : List Block := [
  ⟨-32,3,0,2,0,0,3,5,2⟩, ⟨-32,3,2,0,2,0,3,3,0⟩, ⟨32,3,2,0,0,0,5,5,0⟩,
  ⟨32,3,0,0,0,0,5,5,2⟩, ⟨416,2,0,2,0,0,3,5,0⟩, ⟨544,2,1,1,1,0,3,4,1⟩,
  ⟨416,2,2,0,2,0,3,3,2⟩, ⟨32,2,2,0,0,0,5,5,2⟩, ⟨32,2,0,0,0,0,5,5,0⟩,
  ⟨320,1,0,2,0,0,3,5,2⟩, ⟨320,1,2,0,2,0,3,3,0⟩, ⟨-160,1,2,0,0,0,5,5,0⟩,
  ⟨512,1,1,0,0,1,3,4,1⟩, ⟨-160,1,0,0,0,0,5,5,2⟩, ⟨-128,0,0,2,0,0,3,5,0⟩,
  ⟨-544,0,1,1,1,0,3,4,1⟩, ⟨-128,0,2,0,2,0,3,3,2⟩, ⟨96,0,2,0,0,0,5,5,2⟩,
  ⟨96,0,0,0,0,0,5,5,0⟩]

theorem group2_ok : group2.all Block.ok = true := by decide +kernel

theorem group2_value (a h b d e x y k : ℝ) :
    values a h b d e x y k group2 = Clear.top2 a h b d e x y k := by
  simp only [Clear.top2,group2,values,Block.value,Int.cast_neg,Int.cast_ofNat,
    pow_zero,pow_one,mul_one,zero_add,sub_eq_add_neg,neg_mul]

def group3 : List Block := [
  ⟨128,4,0,3,0,0,2,5,2⟩, ⟨160,4,1,2,1,0,2,4,3⟩, ⟨160,4,2,1,2,0,2,3,0⟩,
  ⟨-224,4,2,1,0,0,4,5,0⟩, ⟨-128,4,0,1,0,0,4,5,2⟩, ⟨128,4,3,0,3,0,2,2,1⟩,
  ⟨-128,4,3,0,1,0,4,4,1⟩, ⟨-224,4,1,0,1,0,4,4,3⟩, ⟨-384,3,0,3,0,0,2,5,0⟩,
  ⟨-288,3,1,2,1,0,2,4,1⟩, ⟨-288,3,2,1,2,0,2,3,2⟩, ⟨-128,3,2,1,0,0,4,5,2⟩,
  ⟨64,3,1,1,0,1,2,4,3⟩, ⟨-64,3,0,1,0,0,4,5,0⟩, ⟨-384,3,3,0,3,0,2,2,3⟩,
  ⟨-64,3,3,0,1,0,4,4,3⟩, ⟨64,3,2,0,1,1,2,3,0⟩, ⟨-128,3,1,0,1,0,4,4,1⟩,
  ⟨-640,2,0,3,0,0,2,5,2⟩, ⟨-608,2,1,2,1,0,2,4,3⟩, ⟨-608,2,2,1,2,0,2,3,0⟩,
  ⟨768,2,2,1,0,0,4,5,0⟩, ⟨-1856,2,1,1,0,1,2,4,1⟩, ⟨-640,2,3,0,3,0,2,2,1⟩,
  ⟨-1856,2,2,0,1,1,2,3,2⟩, ⟨768,2,1,0,1,0,4,4,3⟩, ⟨384,1,0,3,0,0,2,5,0⟩,
  ⟨288,1,1,2,1,0,2,4,1⟩, ⟨288,1,2,1,2,0,2,3,2⟩, ⟨512,1,2,1,0,0,4,5,2⟩,
  ⟨-832,1,1,1,0,1,2,4,3⟩, ⟨-320,1,0,1,0,0,4,5,0⟩, ⟨384,1,3,0,3,0,2,2,3⟩,
  ⟨-320,1,3,0,1,0,4,4,3⟩, ⟨-832,1,2,0,1,1,2,3,0⟩, ⟨512,1,1,0,1,0,4,4,1⟩,
  ⟨512,0,0,3,0,0,2,5,2⟩, ⟨448,0,1,2,1,0,2,4,3⟩, ⟨448,0,2,1,2,0,2,3,0⟩,
  ⟨-160,0,2,1,0,0,4,5,0⟩, ⟨1088,0,1,1,0,1,2,4,1⟩, ⟨-256,0,0,1,0,0,4,5,2⟩,
  ⟨512,0,3,0,3,0,2,2,1⟩, ⟨-256,0,3,0,1,0,4,4,1⟩, ⟨1088,0,2,0,1,1,2,3,2⟩,
  ⟨-160,0,1,0,1,0,4,4,3⟩]

theorem group3_ok : group3.all Block.ok = true := by decide +kernel

theorem group3_value (a h b d e x y k : ℝ) :
    values a h b d e x y k group3 = Clear.top3 a h b d e x y k := by
  simp only [Clear.top3,group3,values,Block.value,Int.cast_neg,Int.cast_ofNat,
    pow_zero,pow_one,mul_one,zero_add,sub_eq_add_neg,neg_mul]

def group4 : List Block := [
  ⟨32,6,2,2,2,0,1,3,2⟩, ⟨-32,6,2,2,0,0,3,5,2⟩, ⟨-32,6,2,0,2,0,3,3,2⟩,
  ⟨32,6,2,0,0,0,5,5,2⟩, ⟨-128,5,0,4,0,0,1,5,2⟩, ⟨-192,5,1,3,1,0,1,4,3⟩,
  ⟨-224,5,2,2,2,0,1,3,4⟩, ⟨-224,5,2,2,2,0,1,3,0⟩, ⟨-64,5,2,2,0,0,3,5,4⟩,
  ⟨608,5,2,2,0,0,3,5,0⟩, ⟨96,5,0,2,0,0,3,5,2⟩, ⟨-192,5,3,1,3,0,1,2,1⟩,
  ⟨384,5,3,1,1,0,3,4,1⟩, ⟨384,5,1,1,1,0,3,4,3⟩, ⟨-128,5,4,0,4,0,1,1,2⟩,
  ⟨96,5,4,0,2,0,3,3,2⟩, ⟨608,5,2,0,2,0,3,3,4⟩, ⟨-64,5,2,0,2,0,3,3,0⟩,
  ⟨32,5,4,0,0,0,5,5,2⟩, ⟨64,5,2,0,0,0,5,5,4⟩, ⟨64,5,2,0,0,0,5,5,0⟩,
  ⟨32,5,0,0,0,0,5,5,2⟩, ⟨-256,4,0,4,0,0,1,5,4⟩, ⟨128,4,0,4,0,0,1,5,0⟩,
  ⟨-192,4,1,3,1,0,1,4,1⟩, ⟨-544,4,2,2,2,0,1,3,2⟩, ⟨800,4,2,2,0,0,3,5,2⟩,
  ⟨-576,4,1,2,0,1,1,4,3⟩, ⟨384,4,0,2,0,0,3,5,4⟩, ⟨-96,4,0,2,0,0,3,5,0⟩,
  ⟨-192,4,3,1,3,0,1,2,3⟩, ⟨288,4,3,1,1,0,3,4,3⟩, ⟨-384,4,2,1,1,1,1,3,4⟩,
  ⟨-384,4,2,1,1,1,1,3,0⟩, ⟨288,4,1,1,1,0,3,4,1⟩, ⟨128,4,4,0,4,0,1,1,4⟩,
  ⟨-256,4,4,0,4,0,1,1,0⟩, ⟨-96,4,4,0,2,0,3,3,4⟩, ⟨384,4,4,0,2,0,3,3,0⟩,
  ⟨-576,4,3,0,2,1,1,2,1⟩, ⟨800,4,2,0,2,0,3,3,2⟩, ⟨-32,4,4,0,0,0,5,5,4⟩,
  ⟨-128,4,4,0,0,0,5,5,0⟩, ⟨384,4,3,0,0,1,3,4,1⟩, ⟨-480,4,2,0,0,0,5,5,2⟩,
  ⟨384,4,1,0,0,1,3,4,3⟩, ⟨-128,4,0,0,0,0,5,5,4⟩, ⟨-32,4,0,0,0,0,5,5,0⟩,
  ⟨256,3,0,4,0,0,1,5,2⟩, ⟨384,3,1,3,1,0,1,4,3⟩, ⟨448,3,2,2,2,0,1,3,4⟩,
  ⟨448,3,2,2,2,0,1,3,0⟩, ⟨64,3,2,2,0,0,3,5,4⟩, ⟨-1568,3,2,2,0,0,3,5,0⟩,
  ⟨2112,3,1,2,0,1,1,4,1⟩, ⟨224,3,0,2,0,0,3,5,2⟩, ⟨384,3,3,1,3,0,1,2,1⟩,
  ⟨-384,3,3,1,1,0,3,4,1⟩, ⟨1408,3,2,1,1,1,1,3,2⟩, ⟨-384,3,1,1,1,0,3,4,3⟩,
  ⟨256,3,4,0,4,0,1,1,2⟩, ⟨224,3,4,0,2,0,3,3,2⟩, ⟨2112,3,3,0,2,1,1,2,3⟩,
  ⟨-1568,3,2,0,2,0,3,3,4⟩, ⟨64,3,2,0,2,0,3,3,0⟩, ⟨320,3,4,0,0,0,5,5,2⟩,
  ⟨320,3,0,0,0,0,5,5,2⟩, ⟨512,2,0,4,0,0,1,5,4⟩, ⟨-256,2,0,4,0,0,1,5,0⟩,
  ⟨384,2,1,3,1,0,1,4,1⟩, ⟨992,2,2,2,2,0,1,3,2⟩, ⟨-1920,2,2,2,0,0,3,5,2⟩,
  ⟨3264,2,1,2,0,1,1,4,3⟩, ⟨-512,2,0,2,0,0,3,5,4⟩, ⟨352,2,0,2,0,0,3,5,0⟩,
  ⟨384,2,3,1,3,0,1,2,3⟩, ⟨-192,2,3,1,1,0,3,4,3⟩, ⟨1472,2,2,1,1,1,1,3,4⟩,
  ⟨1472,2,2,1,1,1,1,3,0⟩, ⟨-192,2,1,1,1,0,3,4,1⟩, ⟨-256,2,4,0,4,0,1,1,4⟩,
  ⟨512,2,4,0,4,0,1,1,0⟩, ⟨352,2,4,0,2,0,3,3,4⟩, ⟨-512,2,4,0,2,0,3,3,0⟩,
  ⟨3264,2,3,0,2,1,1,2,1⟩, ⟨-1920,2,2,0,2,0,3,3,2⟩, ⟨64,2,4,0,0,0,5,5,4⟩,
  ⟨256,2,4,0,0,0,5,5,0⟩, ⟨-768,2,3,0,0,1,3,4,1⟩, ⟨2560,2,2,0,0,2,1,3,2⟩,
  ⟨-160,2,2,0,0,0,5,5,2⟩, ⟨-768,2,1,0,0,1,3,4,3⟩, ⟨256,2,0,0,0,0,5,5,4⟩,
  ⟨64,2,0,0,0,0,5,5,0⟩, ⟨-128,1,0,4,0,0,1,5,2⟩, ⟨-192,1,1,3,1,0,1,4,3⟩,
  ⟨-224,1,2,2,2,0,1,3,4⟩, ⟨-224,1,2,2,2,0,1,3,0⟩, ⟨960,1,2,2,0,0,3,5,0⟩,
  ⟨-2112,1,1,2,0,1,1,4,1⟩, ⟨-320,1,0,2,0,0,3,5,2⟩, ⟨-192,1,3,1,3,0,1,2,1⟩,
  ⟨-1408,1,2,1,1,1,1,3,2⟩, ⟨-128,1,4,0,4,0,1,1,2⟩, ⟨-320,1,4,0,2,0,3,3,2⟩,
  ⟨-2112,1,3,0,2,1,1,2,3⟩, ⟨960,1,2,0,2,0,3,3,4⟩, ⟨-96,1,4,0,0,0,5,5,2⟩,
  ⟨512,1,2,0,0,2,1,3,4⟩, ⟨512,1,2,0,0,2,1,3,0⟩, ⟨-320,1,2,0,0,0,5,5,4⟩,
  ⟨-320,1,2,0,0,0,5,5,0⟩, ⟨-96,1,0,0,0,0,5,5,2⟩, ⟨-256,0,0,4,0,0,1,5,4⟩,
  ⟨128,0,0,4,0,0,1,5,0⟩, ⟨-192,0,1,3,1,0,1,4,1⟩, ⟨-480,0,2,2,2,0,1,3,2⟩,
  ⟨1152,0,2,2,0,0,3,5,2⟩, ⟨-2688,0,1,2,0,1,1,4,3⟩, ⟨128,0,0,2,0,0,3,5,4⟩,
  ⟨-256,0,0,2,0,0,3,5,0⟩, ⟨-192,0,3,1,3,0,1,2,3⟩, ⟨-96,0,3,1,1,0,3,4,3⟩,
  ⟨-1088,0,2,1,1,1,1,3,4⟩, ⟨-1088,0,2,1,1,1,1,3,0⟩, ⟨-96,0,1,1,1,0,3,4,1⟩,
  ⟨128,0,4,0,4,0,1,1,4⟩, ⟨-256,0,4,0,4,0,1,1,0⟩, ⟨-256,0,4,0,2,0,3,3,4⟩,
  ⟨128,0,4,0,2,0,3,3,0⟩, ⟨-2688,0,3,0,2,1,1,2,1⟩, ⟨1152,0,2,0,2,0,3,3,2⟩,
  ⟨96,0,4,0,0,0,5,5,4⟩, ⟨384,0,3,0,0,1,3,4,1⟩, ⟨-1536,0,2,0,0,2,1,3,2⟩,
  ⟨96,0,2,0,0,0,5,5,2⟩, ⟨384,0,1,0,0,1,3,4,3⟩, ⟨96,0,0,0,0,0,5,5,0⟩]

theorem group4_ok : group4.all Block.ok = true := by decide +kernel

theorem group4_value (a h b d e x y k : ℝ) :
    values a h b d e x y k group4 = Clear.top4 a h b d e x y k := by
  simp only [Clear.top4,group4,values,Block.value,Int.cast_neg,Int.cast_ofNat,
    pow_zero,pow_one,mul_one,zero_add,sub_eq_add_neg,neg_mul]

def group5 : List Block := [
  ⟨-96,7,2,3,2,0,0,3,2⟩, ⟨160,7,2,3,0,0,2,5,2⟩, ⟨-96,7,3,2,3,0,0,2,3⟩,
  ⟨96,7,3,2,1,0,2,4,3⟩, ⟨96,7,2,1,2,0,2,3,2⟩, ⟨-160,7,2,1,0,0,4,5,2⟩,
  ⟨160,7,3,0,3,0,2,2,3⟩, ⟨-160,7,3,0,1,0,4,4,3⟩, ⟨-192,6,2,3,2,0,0,3,4⟩,
  ⟨96,6,2,3,2,0,0,3,0⟩, ⟨128,6,2,3,0,0,2,5,4⟩, ⟨-800,6,2,3,0,0,2,5,0⟩,
  ⟨96,6,3,2,3,0,0,2,5⟩, ⟨-192,6,3,2,3,0,0,2,1⟩, ⟨192,6,3,2,1,0,2,4,5⟩,
  ⟨-128,6,3,2,1,0,2,4,1⟩, ⟨-64,6,2,2,1,1,0,3,2⟩, ⟨32,6,1,2,1,0,2,4,3⟩,
  ⟨32,6,4,1,2,0,2,3,2⟩, ⟨-64,6,3,1,2,1,0,2,3⟩, ⟨-128,6,2,1,2,0,2,3,4⟩,
  ⟨192,6,2,1,2,0,2,3,0⟩, ⟨-160,6,4,1,0,0,4,5,2⟩, ⟨64,6,3,1,0,1,2,4,3⟩,
  ⟨-128,6,2,1,0,0,4,5,4⟩, ⟨-320,6,2,1,0,0,4,5,0⟩, ⟨-800,6,3,0,3,0,2,2,5⟩,
  ⟨128,6,3,0,3,0,2,2,1⟩, ⟨-320,6,3,0,1,0,4,4,5⟩, ⟨-128,6,3,0,1,0,4,4,1⟩,
  ⟨64,6,2,0,1,1,2,3,2⟩, ⟨-160,6,1,0,1,0,4,4,3⟩, ⟨288,5,2,3,2,0,0,3,2⟩,
  ⟨-1792,5,2,3,0,0,2,5,2⟩, ⟨640,5,1,3,0,1,0,4,3⟩, ⟨256,5,0,3,0,0,2,5,4⟩,
  ⟨256,5,0,3,0,0,2,5,0⟩, ⟨288,5,3,2,3,0,0,2,3⟩, ⟨-352,5,3,2,1,0,2,4,3⟩,
  ⟨1344,5,2,2,1,1,0,3,4⟩, ⟨576,5,2,2,1,1,0,3,0⟩, ⟨-896,5,1,2,1,0,2,4,5⟩,
  ⟨-416,5,1,2,1,0,2,4,1⟩, ⟨-416,5,4,1,2,0,2,3,4⟩, ⟨-896,5,4,1,2,0,2,3,0⟩,
  ⟨576,5,3,1,2,1,0,2,5⟩, ⟨1344,5,3,1,2,1,0,2,1⟩, ⟨-352,5,2,1,2,0,2,3,2⟩,
  ⟨64,5,4,1,0,0,4,5,4⟩, ⟨640,5,4,1,0,0,4,5,0⟩, ⟨128,5,3,1,0,1,2,4,5⟩,
  ⟨-1664,5,3,1,0,1,2,4,1⟩, ⟨992,5,2,1,0,0,4,5,2⟩, ⟨-512,5,1,1,0,1,2,4,3⟩,
  ⟨-256,5,0,1,0,0,4,5,4⟩, ⟨192,5,0,1,0,0,4,5,0⟩, ⟨256,5,5,0,3,0,2,2,5⟩,
  ⟨256,5,5,0,3,0,2,2,1⟩, ⟨640,5,4,0,3,1,0,1,2⟩, ⟨-1792,5,3,0,3,0,2,2,3⟩,
  ⟨192,5,5,0,1,0,4,4,5⟩, ⟨-256,5,5,0,1,0,4,4,1⟩, ⟨-512,5,4,0,1,1,2,3,2⟩,
  ⟨992,5,3,0,1,0,4,4,3⟩, ⟨-1664,5,2,0,1,1,2,3,4⟩, ⟨128,5,2,0,1,1,2,3,0⟩,
  ⟨640,5,1,0,1,0,4,4,5⟩, ⟨64,5,1,0,1,0,4,4,1⟩, ⟨576,4,2,3,2,0,0,3,4⟩,
  ⟨-288,4,2,3,2,0,0,3,0⟩, ⟨-1280,4,2,3,0,0,2,5,4⟩, ⟨1984,4,2,3,0,0,2,5,0⟩,
  ⟨1280,4,1,3,0,1,0,4,5⟩, ⟨-640,4,1,3,0,1,0,4,1⟩, ⟨512,4,0,3,0,0,2,5,2⟩,
  ⟨-288,4,3,2,3,0,0,2,5⟩, ⟨576,4,3,2,3,0,0,2,1⟩, ⟨-128,4,3,2,1,0,2,4,5⟩,
  ⟨-128,4,3,2,1,0,2,4,1⟩, ⟨2112,4,2,2,1,1,0,3,2⟩, ⟨-1408,4,1,2,1,0,2,4,3⟩,
  ⟨-1408,4,4,1,2,0,2,3,2⟩, ⟨2112,4,3,1,2,1,0,2,3⟩, ⟨-128,4,2,1,2,0,2,3,4⟩,
  ⟨-128,4,2,1,2,0,2,3,0⟩, ⟨96,4,4,1,0,0,4,5,2⟩, ⟨-1472,4,3,1,0,1,2,4,3⟩,
  ⟨640,4,2,1,0,2,0,3,4⟩, ⟨128,4,2,1,0,2,0,3,0⟩, ⟨1152,4,2,1,0,0,4,5,4⟩,
  ⟨-64,4,2,1,0,0,4,5,0⟩, ⟨-1024,4,1,1,0,1,2,4,5⟩, ⟨512,4,1,1,0,1,2,4,1⟩,
  ⟨-512,4,0,1,0,0,4,5,2⟩, ⟨512,4,5,0,3,0,2,2,3⟩, ⟨-640,4,4,0,3,1,0,1,4⟩,
  ⟨1280,4,4,0,3,1,0,1,0⟩, ⟨1984,4,3,0,3,0,2,2,5⟩, ⟨-1280,4,3,0,3,0,2,2,1⟩,
  ⟨-512,4,5,0,1,0,4,4,3⟩, ⟨512,4,4,0,1,1,2,3,4⟩, ⟨-1024,4,4,0,1,1,2,3,0⟩,
  ⟨128,4,3,0,1,2,0,2,5⟩, ⟨640,4,3,0,1,2,0,2,1⟩, ⟨-64,4,3,0,1,0,4,4,5⟩,
  ⟨1152,4,3,0,1,0,4,4,1⟩, ⟨-1472,4,2,0,1,1,2,3,2⟩, ⟨96,4,1,0,1,0,4,4,3⟩,
  ⟨-288,3,2,3,2,0,0,3,2⟩, ⟨3104,3,2,3,0,0,2,5,2⟩, ⟨-1280,3,1,3,0,1,0,4,3⟩,
  ⟨-512,3,0,3,0,0,2,5,4⟩, ⟨-512,3,0,3,0,0,2,5,0⟩, ⟨-288,3,3,2,3,0,0,2,3⟩,
  ⟨416,3,3,2,1,0,2,4,3⟩, ⟨-2688,3,2,2,1,1,0,3,4⟩, ⟨-1152,3,2,2,1,1,0,3,0⟩,
  ⟨1792,3,1,2,1,0,2,4,5⟩, ⟨832,3,1,2,1,0,2,4,1⟩, ⟨832,3,4,1,2,0,2,3,4⟩,
  ⟨1792,3,4,1,2,0,2,3,0⟩, ⟨-1152,3,3,1,2,1,0,2,5⟩, ⟨-2688,3,3,1,2,1,0,2,1⟩,
  ⟨416,3,2,1,2,0,2,3,2⟩, ⟨-768,3,4,1,0,0,4,5,4⟩, ⟨-1152,3,4,1,0,0,4,5,0⟩,
  ⟨256,3,3,1,0,1,2,4,5⟩, ⟨3840,3,3,1,0,1,2,4,1⟩, ⟨-4096,3,2,1,0,2,0,3,2⟩,
  ⟨-736,3,2,1,0,0,4,5,2⟩, ⟨-512,3,1,1,0,1,2,4,3⟩, ⟨-128,3,0,1,0,0,4,5,0⟩,
  ⟨-512,3,5,0,3,0,2,2,5⟩, ⟨-512,3,5,0,3,0,2,2,1⟩, ⟨-1280,3,4,0,3,1,0,1,2⟩,
  ⟨3104,3,3,0,3,0,2,2,3⟩, ⟨-128,3,5,0,1,0,4,4,5⟩, ⟨-512,3,4,0,1,1,2,3,2⟩,
  ⟨-4096,3,3,0,1,2,0,2,3⟩, ⟨-736,3,3,0,1,0,4,4,3⟩, ⟨3840,3,2,0,1,1,2,3,4⟩,
  ⟨256,3,2,0,1,1,2,3,0⟩, ⟨-1152,3,1,0,1,0,4,4,5⟩, ⟨-768,3,1,0,1,0,4,4,1⟩,
  ⟨-576,2,2,3,2,0,0,3,4⟩, ⟨288,2,2,3,2,0,0,3,0⟩, ⟨2176,2,2,3,0,0,2,5,4⟩,
  ⟨-1568,2,2,3,0,0,2,5,0⟩, ⟨-2560,2,1,3,0,1,0,4,5⟩, ⟨1280,2,1,3,0,1,0,4,1⟩,
  ⟨-1024,2,0,3,0,0,2,5,2⟩, ⟨288,2,3,2,3,0,0,2,5⟩, ⟨-576,2,3,2,3,0,0,2,1⟩,
  ⟨-320,2,3,2,1,0,2,4,5⟩, ⟨640,2,3,2,1,0,2,4,1⟩, ⟨-4032,2,2,2,1,1,0,3,2⟩,
  ⟨2720,2,1,2,1,0,2,4,3⟩, ⟨2720,2,4,1,2,0,2,3,2⟩, ⟨-4032,2,3,1,2,1,0,2,3⟩,
  ⟨640,2,2,1,2,0,2,3,4⟩, ⟨-320,2,2,1,2,0,2,3,0⟩, ⟨-224,2,4,1,0,0,4,5,2⟩,
  ⟨3776,2,3,1,0,1,2,4,3⟩, ⟨-4864,2,2,1,0,2,0,3,4⟩, ⟨-768,2,2,1,0,2,0,3,0⟩,
  ⟨-768,2,2,1,0,0,4,5,4⟩, ⟨704,2,2,1,0,0,4,5,0⟩, ⟨1280,2,1,1,0,1,2,4,5⟩,
  ⟨-1792,2,1,1,0,1,2,4,1⟩, ⟨768,2,0,1,0,0,4,5,2⟩, ⟨-1024,2,5,0,3,0,2,2,3⟩,
  ⟨1280,2,4,0,3,1,0,1,4⟩, ⟨-2560,2,4,0,3,1,0,1,0⟩, ⟨-1568,2,3,0,3,0,2,2,5⟩,
  ⟨2176,2,3,0,3,0,2,2,1⟩, ⟨768,2,5,0,1,0,4,4,3⟩, ⟨-1792,2,4,0,1,1,2,3,4⟩,
  ⟨1280,2,4,0,1,1,2,3,0⟩, ⟨-768,2,3,0,1,2,0,2,5⟩, ⟨-4864,2,3,0,1,2,0,2,1⟩,
  ⟨704,2,3,0,1,0,4,4,5⟩, ⟨-768,2,3,0,1,0,4,4,1⟩, ⟨3776,2,2,0,1,1,2,3,2⟩,
  ⟨-224,2,1,0,1,0,4,4,3⟩, ⟨96,1,2,3,2,0,0,3,2⟩, ⟨-1472,1,2,3,0,0,2,5,2⟩,
  ⟨640,1,1,3,0,1,0,4,3⟩, ⟨256,1,0,3,0,0,2,5,4⟩, ⟨256,1,0,3,0,0,2,5,0⟩,
  ⟨96,1,3,2,3,0,0,2,3⟩, ⟨-160,1,3,2,1,0,2,4,3⟩, ⟨1344,1,2,2,1,1,0,3,4⟩,
  ⟨576,1,2,2,1,1,0,3,0⟩, ⟨-896,1,1,2,1,0,2,4,5⟩, ⟨-416,1,1,2,1,0,2,4,1⟩,
  ⟨-416,1,4,1,2,0,2,3,4⟩, ⟨-896,1,4,1,2,0,2,3,0⟩, ⟨576,1,3,1,2,1,0,2,5⟩,
  ⟨1344,1,3,1,2,1,0,2,1⟩, ⟨-160,1,2,1,2,0,2,3,2⟩, ⟨704,1,4,1,0,0,4,5,4⟩,
  ⟨512,1,4,1,0,0,4,5,0⟩, ⟨-384,1,3,1,0,1,2,4,5⟩, ⟨-2176,1,3,1,0,1,2,4,1⟩,
  ⟨4096,1,2,1,0,2,0,3,2⟩, ⟨-96,1,2,1,0,0,4,5,2⟩, ⟨1024,1,1,1,0,1,2,4,3⟩,
  ⟨256,1,0,1,0,0,4,5,4⟩, ⟨-64,1,0,1,0,0,4,5,0⟩, ⟨256,1,5,0,3,0,2,2,5⟩,
  ⟨256,1,5,0,3,0,2,2,1⟩, ⟨640,1,4,0,3,1,0,1,2⟩, ⟨-1472,1,3,0,3,0,2,2,3⟩,
  ⟨-64,1,5,0,1,0,4,4,5⟩, ⟨256,1,5,0,1,0,4,4,1⟩, ⟨1024,1,4,0,1,1,2,3,2⟩,
  ⟨4096,1,3,0,1,2,0,2,3⟩, ⟨-96,1,3,0,1,0,4,4,3⟩, ⟨-2176,1,2,0,1,1,2,3,4⟩,
  ⟨-384,1,2,0,1,1,2,3,0⟩, ⟨512,1,1,0,1,0,4,4,5⟩, ⟨704,1,1,0,1,0,4,4,1⟩,
  ⟨192,0,2,3,2,0,0,3,4⟩, ⟨-96,0,2,3,2,0,0,3,0⟩, ⟨-1024,0,2,3,0,0,2,5,4⟩,
  ⟨384,0,2,3,0,0,2,5,0⟩, ⟨1280,0,1,3,0,1,0,4,5⟩, ⟨-640,0,1,3,0,1,0,4,1⟩,
  ⟨512,0,0,3,0,0,2,5,2⟩, ⟨-96,0,3,2,3,0,0,2,5⟩, ⟨192,0,3,2,3,0,0,2,1⟩,
  ⟨256,0,3,2,1,0,2,4,5⟩, ⟨-384,0,3,2,1,0,2,4,1⟩, ⟨1984,0,2,2,1,1,0,3,2⟩,
  ⟨-1344,0,1,2,1,0,2,4,3⟩, ⟨-1344,0,4,1,2,0,2,3,2⟩, ⟨1984,0,3,1,2,1,0,2,3⟩,
  ⟨-384,0,2,1,2,0,2,3,4⟩, ⟨256,0,2,1,2,0,2,3,0⟩, ⟨288,0,4,1,0,0,4,5,2⟩,
  ⟨-2368,0,3,1,0,1,2,4,3⟩, ⟨4224,0,2,1,0,2,0,3,4⟩, ⟨640,0,2,1,0,2,0,3,0⟩,
  ⟨-256,0,2,1,0,0,4,5,4⟩, ⟨-320,0,2,1,0,0,4,5,0⟩, ⟨-256,0,1,1,0,1,2,4,5⟩,
  ⟨1280,0,1,1,0,1,2,4,1⟩, ⟨-256,0,0,1,0,0,4,5,2⟩, ⟨512,0,5,0,3,0,2,2,3⟩,
  ⟨-640,0,4,0,3,1,0,1,4⟩, ⟨1280,0,4,0,3,1,0,1,0⟩, ⟨384,0,3,0,3,0,2,2,5⟩,
  ⟨-1024,0,3,0,3,0,2,2,1⟩, ⟨-256,0,5,0,1,0,4,4,3⟩, ⟨1280,0,4,0,1,1,2,3,4⟩,
  ⟨-256,0,4,0,1,1,2,3,0⟩, ⟨640,0,3,0,1,2,0,2,5⟩, ⟨4224,0,3,0,1,2,0,2,1⟩,
  ⟨-320,0,3,0,1,0,4,4,5⟩, ⟨-256,0,3,0,1,0,4,4,1⟩, ⟨-2368,0,2,0,1,1,2,3,2⟩,
  ⟨288,0,1,0,1,0,4,4,3⟩]

theorem group5_ok : group5.all Block.ok = true := by decide +kernel

theorem group5_value (a h b d e x y k : ℝ) :
    values a h b d e x y k group5 = Clear.top5 a h b d e x y k := by
  dsimp only [group5,values]
  conv_lhs =>
    simp only [Block.value,Int.cast_neg,Int.cast_ofNat,pow_zero,pow_one,mul_one,zero_add,neg_mul,← sub_eq_add_neg]
  rfl

/-- Coordinates for homogenization; the four pairs correspond to a,h,u,v. -/
structure Point (R : Type) [CommSemiring R] where
  χ : ℤ →* R
  a : R
  A : R
  h : R
  H : R
  u : R
  U : R
  v : R
  V : R

abbrev Mon := ℤ × (ℕ → ℕ)
abbrev Deg := ℕ × ℕ × ℕ × ℕ

def four (a h u v : ℕ) : ℕ → ℕ
  | 0 => a | 1 => h | 2 => u | _ => v

def exp4 (f : ℕ → ℕ) : Deg := (f 0,f 1,f 2,f 3)

def singleton (c : ℤ) (a h u v : ℕ) : Terms := [(c,four a h u v)]

def mul (p q : Terms) : Terms :=
  p.flatMap fun m => q.map fun n => (m.1 * n.1, m.2 + n.2)

def power (p : Terms) : ℕ → Terms
  | 0 => singleton 1 0 0 0 0
  | n+1 => mul (power p n) p

variable {R : Type} [CommSemiring R]

def mon (z : Point R) (d : Deg) (m : Mon) : R :=
  z.χ m.1 * (z.a^(m.2 0) * z.A^(d.1 - m.2 0)) * (z.h^(m.2 1) * z.H^(d.2.1 - m.2 1)) *
    (z.u^(m.2 2) * z.U^(d.2.2.1 - m.2 2)) * (z.v^(m.2 3) * z.V^(d.2.2.2 - m.2 3))

def hom (z : Point R) (d : Deg) (ts : Terms) : R := (ts.map (mon z d)).sum

/-- Separate the degree check from the algebra: no evaluation is required
on the expanded term list when we use a factored representative. -/
structure Represents (z : Point R) (p : Terms) (d : Deg) (b : R) : Prop where
  bound : ∀ m ∈ p, exp4 m.2 ≤ d
  eq : hom z d p = b

variable {z : Point R} {p q : Terms} {d e : Deg} {b c : R}

theorem Represents.add (hp : Represents z p d b) (hq : Represents z q d c) :
    Represents z (p ++ q) d (b+c) := by
  constructor
  · intro m hm
    exact (List.mem_append.mp hm).elim (hp.bound m) (hq.bound m)
  · rw [← hp.eq,← hq.eq]; simp [hom]

private theorem axis_mul (x y : R) {i j m n : ℕ} (hi : i ≤ m) (hj : j ≤ n) :
    x^(i+j) * y^(m+n-(i+j)) = x^i * y^(m-i) * (x^j * y^(n-j)) := by
  rw [show m+n-(i+j) = m-i+(n-j) by omega,pow_add,pow_add]
  ac_rfl

private theorem mon_mul (z : Point R) (m n : Mon) (hm : exp4 m.2 ≤ d) (hn : exp4 n.2 ≤ e) :
    mon z (d+e) (m.1*n.1,m.2+n.2) = mon z d m * mon z e n := by
  obtain ⟨ma,mh,mu,mv⟩ := hm
  obtain ⟨na,nh,nu,nv⟩ := hn
  simp only [mon, map_mul,Pi.add_apply,Prod.fst_add,Prod.snd_add]
  simp only [exp4] at ma mh mu mv na nh nu nv
  rw [axis_mul _ _ ma na,axis_mul _ _ mh nh,axis_mul _ _ mu nu,axis_mul _ _ mv nv]
  ac_rfl

private theorem sumFlat {α : Type} (l : List α) (f : α → Terms) (z : Point R) (d : Deg) :
    hom z d (l.flatMap f) = (l.map fun i => hom z d (f i)).sum := by
  induction l <;> simp_all [hom]

theorem Represents.product (hp : Represents z p d b) (hq : Represents z q e c) :
    Represents z (mul p q) (d+e) (b*c) := by
  constructor
  · intro m hm
    obtain ⟨i,hi,h⟩ := List.mem_flatMap.mp hm
    obtain ⟨j,hj,rfl⟩ := List.mem_map.mp h
    obtain ⟨a,b,c,d⟩ := hp.bound i hi
    obtain ⟨e,f,g,h⟩ := hq.bound j hj
    exact ⟨Nat.add_le_add a e,Nat.add_le_add b f,Nat.add_le_add c g,Nat.add_le_add d h⟩
  · rw [← hp.eq,← hq.eq,mul,sumFlat,hom,hom,← List.sum_map_mul_right]
    congr 1
    apply List.map_congr_left
    intro m hm
    rw [hom,List.map_map,← List.sum_map_mul_left]
    congr 1
    apply List.map_congr_left
    exact fun n hn => mon_mul z m n (hp.bound m hm) (hq.bound n hn)

theorem Represents.pow (hp : Represents z p d b) (i : ℕ) :
    Represents z (power p i) (i • d) (b^i) := by
  induction i with
  | zero =>
    rw [zero_smul,pow_zero]
    constructor
    · simp [power,singleton]; rfl
    · simp [power,singleton,hom,mon,four]
  | succ i ih =>
    rw [succ_nsmul,pow_succ]
    exact ih.product hp

/-- Increase the target degree without changing the power polynomial. -/
theorem Represents.pad (hp : Represents z p d b) (he : d ≤ e) :
    Represents z p e (b * (z.A^(e.1-d.1) * z.H^(e.2.1-d.2.1) *
      z.U^(e.2.2.1-d.2.2.1) * z.V^(e.2.2.2-d.2.2.2))) := by
  refine ⟨fun m hm => (hp.bound m hm).trans he, ?_⟩
  rw [← hp.eq, hom, hom, ← List.sum_map_mul_right]
  congr 1
  apply List.map_congr_left
  intro m hm
  have ht := hp.bound m hm
  simp only [Prod.le_def,exp4] at ht he
  simp only [mon, show e.1 - m.2 0 = d.1 - m.2 0 + (e.1 - d.1) by omega,
    show e.2.1 - m.2 1 = d.2.1 - m.2 1 + (e.2.1 - d.2.1) by omega,
    show e.2.2.1 - m.2 2 = d.2.2.1 - m.2 2 + (e.2.2.1 - d.2.2.1) by omega,
    show e.2.2.2 - m.2 3 = d.2.2.2 - m.2 3 + (e.2.2.2 - d.2.2.2) by omega, pow_add]
  ac_rfl

/-- Source ingredients, with the two orientation signs treated as integers. -/
def bu : Terms := singleton 1 0 0 0 0 ++ singleton (-1) 0 0 2 0
def bv : Terms := singleton 1 0 0 0 0 ++ singleton (-1) 0 0 0 2
def xu : Terms := singleton 1 0 0 0 0 ++ singleton 1 0 0 2 0
def xv : Terms := singleton 1 0 0 0 0 ++ singleton 1 0 0 0 2
def delta (σ : ℤ) : Terms := mul bu bv ++ singleton (4*σ) 0 0 1 1
def epsilon (σ : ℤ) : Terms :=
  mul bv (power xu 2) ++ mul (mul (singleton 1 1 0 0 0 ++ singleton (-1) 0 0 0 0) bu) (delta σ)

namespace Point

def B (z : Point R) := z.U^2 + z.χ (-1) * z.u^2
def C (z : Point R) := z.V^2 + z.χ (-1) * z.v^2
def X (z : Point R) := z.U^2 + z.u^2
def Y (z : Point R) := z.V^2 + z.v^2
def D (z : Point R) (σ : ℤ) := z.B * z.C + z.χ (4*σ) * (z.u*z.U) * (z.v*z.V)
def E (z : Point R) (σ : ℤ) :=
  z.A * z.C * z.X^2 + (z.a + z.χ (-1) * z.A) * z.B * z.D σ
end Point

private theorem bu_eq (z : Point R) : Represents z bu (0,0,2,0) z.B := by
  constructor <;> simp [bu,singleton,hom,mon,exp4,four,Prod.le_def,Point.B]

private theorem bv_eq (z : Point R) : Represents z bv (0,0,0,2) z.C := by
  constructor <;> simp [bv,singleton,hom,mon,exp4,four,Prod.le_def,Point.C]

private theorem xu_eq (z : Point R) : Represents z xu (0,0,2,0) z.X := by
  constructor <;> simp [xu,singleton,hom,mon,exp4,four,Prod.le_def,Point.X]

private theorem xv_eq (z : Point R) : Represents z xv (0,0,0,2) z.Y := by
  constructor <;> simp [xv,singleton,hom,mon,exp4,four,Prod.le_def,Point.Y]

private theorem delta_eq (z : Point R) (σ : ℤ) :
    Represents z (delta σ) (0,0,2,2) (z.D σ) := by
  refine ((bu_eq z).product (bv_eq z)).add ?_
  change Represents z _ (0,0,2,2) _
  constructor <;> simp [singleton,hom,mon,exp4,four,Prod.le_def]

private theorem epsilon_eq (z : Point R) (σ : ℤ) :
    Represents z (epsilon σ) (1,0,4,2) (z.E σ) := by
  have h : Represents z bv (1,0,0,2) (z.A*z.C) := by
    simpa [mul_comm] using (bv_eq z).pad (e := (1,0,0,2)) (by decide)
  have g : Represents z (singleton 1 1 0 0 0 ++ singleton (-1) 0 0 0 0)
      (1,0,0,0) (z.a + z.χ (-1)*z.A) := by
    constructor <;> simp [singleton,hom,mon,exp4,four,Prod.le_def]
  exact (h.product ((xu_eq z).pow 2)).add ((g.product (bu_eq z)).product (delta_eq z σ))

/-- `k` is the doubled slope. Divisibility holds separately in each block. -/
def Block.coeff (p : Block) (k : ℤ) : ℤ := p.c / 2^p.k * k^p.k

def Block.expand (σ k : ℤ) (p : Block) : Terms :=
  mul (mul (mul (mul (mul (singleton (p.coeff k) p.a p.h 0 0)
    (power bu p.b)) (power (delta σ) p.d)) (power (epsilon σ) p.e))
    (power xu p.x)) (power xv p.y)

def degrees : Deg := (9,5,10,10)

def Block.factored (z : Point R) (σ k : ℤ) (p : Block) : R :=
  z.χ (p.coeff k) * z.a^p.a * z.h^p.h * z.B^p.b * z.D σ^p.d * z.E σ^p.e *
    z.X^p.x * z.Y^p.y * (z.A^(9-(p.a+p.e)) * z.H^(5-p.h))

theorem Block.correct (z : Point R) (σ k : ℤ) (p : Block) (hp : p.ok = true) :
    Represents z (p.expand σ k) degrees (p.factored z σ k) := by
  have start : Represents z (singleton (p.coeff k) p.a p.h 0 0) (p.a,p.h,0,0)
      (z.χ (p.coeff k) * z.a^p.a * z.h^p.h) := by
    constructor <;> simp [singleton,hom,mon,exp4,four,Prod.le_def]
  have h₁ := (start.product ((bu_eq z).pow p.b)).product ((delta_eq z σ).pow p.d)
  have h₂ := ((h₁.product ((epsilon_eq z σ).pow p.e)).product ((xu_eq z).pow p.x)).product
    ((xv_eq z).pow p.y)
  simp only [Prod.smul_mk, Prod.mk_add_mk, nsmul_eq_mul, Nat.cast_id,
    mul_zero,mul_one,add_zero,zero_add] at h₂
  simp only [Block.ok,decide_eq_true_eq] at hp
  rw [show p.b*2 + p.d*2 + p.e*4 + p.x*2 = 10 by omega,
    show p.d*2 + p.e*2 + p.y*2 = 10 by omega] at h₂
  simpa [degrees,Block.factored,Block.expand] using h₂.pad (e := degrees)
    (by simp only [degrees,Prod.le_def]; omega)

/-- Ordinary (not corner) slope order. -/
def twice : ℕ → ℤ
  | 0 => 0 | 1 => 2 | 2 => -2 | 3 => 4 | 4 => -4 | 5 => 1
  | 6 => -1 | 7 => 6 | 8 => -6 | 9 => 14 | _ => -14

theorem twice_eq (k : ℕ) : (twice k : ℝ) / 2 = Domain.slope false k := by
  rcases k with _|_|_|_|_|_|_|_|_|_|k <;> norm_num [twice,Domain.slope]

def blocks : ℕ → List Block
  | 0 => group5 | 1 => group4 | 2 => group3 | 3 => group2 | 4 => group1 | _ => group0

theorem blocks_ok (j : ℕ) : (blocks j).all Block.ok = true := by
  rcases j with _|_|_|_|_|j
  · exact group5_ok
  · exact group4_ok
  · exact group3_ok
  · exact group2_ok
  · exact group1_ok
  · exact group0_ok

def factor (s : ℤ) : ℕ → ℤ
  | 0 => 2*s | 1 => 2 | 2 => 3*s | 3 => 7 | 4 => 28*s | _ => 252

abbrev dims : List ℕ := [9,5,10,10]

/-- The specification as `Bernstein.Terms`. Use `factored` rather than reducing
this list for actual substitutions. `k` is the slope index, `j` the row. -/
def terms (σ : ℤ) (k : ℕ) (s : ℤ) (j : ℕ) : Terms :=
  mul (singleton (factor s j) 0 0 0 0) ((blocks j).flatMap (Block.expand σ (twice k)))

def factored (z : Point R) (σ : ℤ) (k : ℕ) (s : ℤ) (j : ℕ) : R :=
  z.χ (factor s j) * ((blocks j).map (Block.factored z σ (twice k))).sum

theorem correct (z : Point R) (σ : ℤ) (k : ℕ) (s : ℤ) (j : ℕ) :
    Represents z (terms σ k s j) degrees (factored z σ k s j) := by
  have h : Represents z (singleton (factor s j) 0 0 0 0) (0,0,0,0) (z.χ (factor s j)) := by
    constructor <;> simp [singleton,hom,mon,exp4,four,Prod.le_def]
  have ok := List.all_eq_true.mp (blocks_ok j)
  have hc (p : Block) (hp : p ∈ blocks j) := Block.correct z σ (twice k) p (ok p hp)
  refine h.product (d := (0,0,0,0)) (e := degrees) ?_
  constructor
  · intro m hm
    obtain ⟨p,hp,h⟩ := List.mem_flatMap.mp hm
    exact (hc p hp).bound m h
  · rw [sumFlat]
    exact congrArg List.sum (List.map_congr_left fun p hp => (hc p hp).eq)

def unsigned : Point ℕ :=
  ⟨{toFun := Int.natAbs, map_one' := rfl, map_mul' := Int.natAbs_mul},1,2,1,2,1,2,1,2⟩

theorem terms_fit (σ : ℤ) (k : ℕ) (s : ℤ) (j : ℕ) :
    ∀ t ∈ terms σ k s j, fits dims t.2 := by
  intro t ht
  obtain ⟨a,h,u,v⟩ := (correct unsigned σ k s j).bound t ht
  exact ⟨a,h,u,v,trivial⟩

noncomputable def affine (x : Params) : Point ℝ :=
  ⟨(Int.castRingHom ℝ).toMonoidHom,x 0,1,x 1,1,x 2,1,x 3,1⟩

theorem polyValue_eq (ts : Terms) (x : Params) : polyValue dims ts x = hom (affine x) degrees ts := by
  induction ts with
  | nil => simp [hom,polyValue]
  | cons t ts ih =>
    obtain ⟨c,f⟩ := t
    rw [polyValue,ih]
    simp [hom,mon,affine,term,mul_assoc]

theorem Block.coeff_cast (p : Block) (hp : p.ok = true) (k : ℕ) :
    (p.coeff (twice k) : ℝ) = (p.c : ℝ) * Domain.slope false k ^ p.k := by
  have hc := (of_decide_eq_true hp).2.2.2.2
  have h : (↑(p.c / 2^p.k) : ℝ) * 2^p.k = p.c := by exact_mod_cast hc
  rw [Block.coeff,Int.cast_mul,Int.cast_pow,← twice_eq,div_pow,← h]
  field_simp

theorem affine_value (σ : ℤ) (k : ℕ) (x : Params) (p : Block) (hp : p.ok = true) :
    p.factored (affine x) σ (twice k) = p.value (x 0) (x 1) (Clear.B (x 2))
      (Clear.D (x 2) (x 3) σ) (Clear.E (x 0) (x 2) (x 3) σ)
      (Clear.X (x 2)) (Clear.X (x 3)) (Domain.slope false k) := by
  have hb : (affine x).B = Clear.B (x 2) := by simp [Point.B,affine,Clear.B,sub_eq_add_neg]
  have hc : (affine x).C = Clear.B (x 3) := by simp [Point.C,affine,Clear.B,sub_eq_add_neg]
  have hx : (affine x).X = Clear.X (x 2) := by simp [Point.X,affine,Clear.X]
  have hy : (affine x).Y = Clear.X (x 3) := by simp [Point.Y,affine,Clear.X]
  have hd : (affine x).D σ = Clear.D (x 2) (x 3) σ := by
    rw [Point.D,hb,hc]; simp [affine,Clear.D]
  have he : (affine x).E σ = Clear.E (x 0) (x 2) (x 3) σ := by
    rw [Point.E,hc,hx,hb,hd]; simp [affine,Clear.E]; ring
  rw [Block.factored,hb,hx,hy,hd,he]
  simp [affine,p.coeff_cast hp,Block.value]
  ring

private theorem sum_value (σ : ℤ) (k : ℕ) (x : Params) (ps : List Block)
    (hp : ps.all Block.ok = true) :
    (ps.map (Block.factored (affine x) σ (twice k))).sum =
      values (x 0) (x 1) (Clear.B (x 2)) (Clear.D (x 2) (x 3) σ)
        (Clear.E (x 0) (x 2) (x 3) σ) (Clear.X (x 2)) (Clear.X (x 3))
        (Domain.slope false k) ps := by
  induction ps with
  | nil => rfl
  | cons p ps ih =>
    obtain ⟨h,h'⟩ := Bool.and_eq_true_iff.mp hp
    rw [List.map_cons,List.sum_cons,affine_value σ k x p h,ih h',values,add_comm]

private theorem row_value (a h b d e u v k : ℝ) (s : ℤ) (j : ℕ) :
    (factor s j : ℝ) * values a h b d e u v k (blocks j) = Clear.row a h b d e u v k s j := by
  rcases j with _|_|_|_|_|j <;>
    simp only [factor,blocks,Clear.row,group0_value,group1_value,group2_value,
      group3_value,group4_value,group5_value,Int.cast_mul,Int.cast_ofNat]

/-- Exact integer source for all slopes and signs. No geometric hypotheses. -/
theorem terms_value (σ : ℤ) (k : ℕ) (s : ℤ) (j : ℕ) (x : Params) :
    polyValue dims (terms σ k s j) x =
      Checker.controls (x 0) (x 1) (x 2) (x 3) σ (Domain.slope false k) s j := by
  rw [polyValue_eq,(correct _ _ _ _ _).eq,factored,sum_value σ k x _ (blocks_ok j)]
  exact row_value _ _ _ _ _ _ _ _ _ _

/-- Scaling is performed only after computing the integer numerators; the
same unshifted power source suffices for any desired positive multiplier. -/
def nums (M σ : ℤ) (k : ℕ) (s : ℤ) (j : ℕ) : Controls ℤ :=
  fun js => M * polyTop dims (terms σ k s j) js

noncomputable def table (M σ : ℤ) (k : ℕ) (s : ℤ) (j : ℕ) : Controls ℝ :=
  exactControls dims (nums M σ k s j)

theorem tensor_eq (M σ : ℤ) (k : ℕ) (s : ℤ) (x : Params) (j : ℕ) :
    tensor dims (table M σ k s j) x =
      M * Checker.controls (x 0) (x 1) (x 2) (x 3) σ (Domain.slope false k) s j := by
  rw [← terms_value,← polyTop_exact _ _ (terms_fit σ k s j),← tensor_scale]
  congr 1
  funext js
  simp [table,exactControls,nums,mul_div_assoc]

def loaded (M σ : ℤ) (k : ℕ) (s : ℤ) (offset : ℕ) : Controls ℤ
  | [] => 0
  | j :: js => load dims (nums M σ k s (j + offset)) js

theorem loaded_close (M σ : ℤ) (k : ℕ) (s : ℤ) (offset d : ℕ) :
    close (d::dims) 1 (rows (table M σ k s) offset) (loaded M σ k s offset) := by
  intro j _
  exact close_initial dims (nums M σ k s (j+offset))

/-- This packages the three input obligations in `Checker.Certified`; it
does not assume or assert that the rounded root box passes the sign test. -/
theorem initial (M σ : ℤ) (k : ℕ) (s : ℤ) :
    (∀ x : Params, ∀ j ≤ 5, tensor dims (table M σ k s j) x =
      M * Checker.controls (x 0) (x 1) (x 2) (x 3) σ (Domain.slope false k) s j) ∧
    close (5::dims) 1 (rows (table M σ k s) 0) (loaded M σ k s 0) ∧
    close (4::dims) 1 (rows (table M σ k s) 1) (loaded M σ k s 1) :=
  ⟨fun x j _ => tensor_eq M σ k s x j, loaded_close M σ k s 0 5, loaded_close M σ k s 1 4⟩

#print axioms FivePairs.ChartPolynomial.initial

/-! ### Factored Kronecker substitution

For the generating series the homogeneous coordinate pairs are `(q,1+q)`.
For its unsigned mass, they are `(1,2)` with `natAbs` on coefficients.
Both computations use only the small source lists, not `terms`.
-/
open Bernstein.ChartPacking

def kronecker (r : ℕ) : Point ℤ :=
  let a : ℤ := (r^726 : ℕ)
  let h : ℤ := (r^121 : ℕ)
  let u : ℤ := (r^11 : ℕ)
  ⟨MonoidHom.id ℤ,a,1+a,h,1+h,u,1+u,r,1+r⟩

private theorem evaluate_hom (r : ℕ) (ts : Terms) :
    evaluate r dims ts = hom (kronecker r) degrees ts := by
  induction ts with
  | nil => rfl
  | cons t ts ih =>
    obtain ⟨c,f⟩ := t
    rw [evaluate,ih]
    simp only [hom,List.map_cons,List.sum_cons,mon,kronecker,MonoidHom.id_apply,
      degrees,monomial_chart,axis,Nat.cast_mul,Nat.cast_pow,Nat.cast_add,Nat.cast_one,mul_assoc]

private theorem mass_hom (ts : Terms) : mass dims ts = hom unsigned degrees ts := by
  induction ts with
  | nil => rfl
  | cons t ts ih =>
    obtain ⟨c,f⟩ := t
    rw [mass,ih]
    simp [hom,mon,unsigned,degrees,monomial_chart,axis,mul_assoc]

theorem evaluate_eq (r : ℕ) (σ : ℤ) (k : ℕ) (s : ℤ) (j : ℕ) :
    evaluate r dims (terms σ k s j) = factored (kronecker r) σ k s j := by
  rw [evaluate_hom,(correct _ _ _ _ _).eq]

theorem mass_eq (σ : ℤ) (k : ℕ) (s : ℤ) (j : ℕ) :
    mass dims (terms σ k s j) = factored unsigned σ k s j := by
  rw [mass_hom,(correct _ _ _ _ _).eq]

private theorem twice_le (k : ℕ) : (twice k).natAbs ≤ 14 := by
  rcases k with _|_|_|_|_|_|_|_|_|_|k <;> simp only [twice] <;> decide

private theorem block_le {σ : ℤ} (hσ : σ.natAbs = 1) (k : ℕ) (p : Block) :
    p.factored unsigned σ (twice k) ≤ p.factored unsigned 1 14 := by
  have hc : unsigned.χ (p.coeff (twice k)) ≤ unsigned.χ (p.coeff 14) := by
    change (p.coeff _).natAbs ≤ (p.coeff _).natAbs
    simp only [Block.coeff, Int.natAbs_mul, Int.natAbs_pow]
    exact Nat.mul_le_mul_left _ (Nat.pow_le_pow_left (twice_le k) _)
  have hd : unsigned.D σ = unsigned.D 1 := by
    unfold Point.D
    rw [show unsigned.χ (4*σ) = unsigned.χ (4*1) from
      show (4*σ).natAbs = (4*(1:ℤ)).natAbs by rw [Int.natAbs_mul, hσ]; decide]
  have he : unsigned.E σ = unsigned.E 1 := by rw [Point.E,hd,Point.E]
  rw [Block.factored,Block.factored,hd,he]
  repeat' apply Nat.mul_le_mul_right
  exact hc

private theorem max_mass (j : ℕ) : factored unsigned 1 9 1 j < 2^66 := by
  rcases j with _|_|_|_|_|j
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · change factored unsigned 1 9 1 5 < 2^66
    decide +kernel

/-- 67-bit lanes suffice uniformly, including both half slopes and ±7. -/
theorem mass_lt {σ s : ℤ} (hσ : σ.natAbs = 1) (hs : s.natAbs = 1) (k j : ℕ) :
    mass dims (terms σ k s j) < 2^66 := by
  rw [mass_eq]
  refine lt_of_le_of_lt ?_ (max_mass j)
  have h : unsigned.χ (factor s j) = unsigned.χ (factor 1 j) := by
    change (factor s j).natAbs = (factor 1 j).natAbs
    rcases j with _|_|_|_|_|j <;> simp [factor,Int.natAbs_mul,hs]
  rw [factored,factored,h]
  apply Nat.mul_le_mul_left
  generalize blocks j = ps
  induction ps with
  | nil => exact le_rfl
  | cons p ps ih =>
    rw [List.map_cons,List.map_cons,List.sum_cons,List.sum_cons]
    exact Nat.add_le_add (block_le hσ k p) ih

/-- A loader may multiply the signed *whole* evaluation by a shift factor
before adding its own bias. No word slicing or carry assumption is involved. -/
theorem sum_nums (r : ℕ) (M σ : ℤ) (k : ℕ) (s : ℤ) (j : ℕ) :
    ∑ i ∈ Finset.range 7260, nums M σ k s j (Packed.indices dims i) * (r : ℤ)^i =
      M * factored (kronecker r) σ k s j := by
  rw [← evaluate_eq,← sum_polyTop _ _ _ (terms_fit σ k s j),Packed.parameter_width,
    Finset.mul_sum]
  simp only [nums,mul_assoc]

/-- All shifts allowed by `IntegerReplay.Read` fit within signed 128-bit
lanes with a spare magnitude bit. This is a bound *before* division. -/
theorem nums_bound {M σ s : ℤ} (hm : M.natAbs ≤ 2^60) (hσ : σ.natAbs = 1)
    (hs : s.natAbs = 1) (k j : ℕ) (i : ℕ) (hi : i < 7260) :
    (nums M σ k s j (Packed.indices dims i)).natAbs < 2^126 := by
  rw [nums,Int.natAbs_mul]
  have ht := (polyTop_bound dims _ (terms_fit σ k s j) i hi).trans_lt (mass_lt hσ hs k j)
  exact lt_of_le_of_lt (Nat.mul_le_mul_right _ hm)
    (Nat.mul_lt_mul_of_pos_left ht (by decide : 0 < 2^60))

/-- Generate a whole biased row directly. The shift multiplier is deliberately
not included; apply it *after* reading one signed numerator from this word. -/
def word (bits : ℕ) (σ : ℤ) (k : ℕ) (s : ℤ) (j : ℕ) : ℕ :=
  let r := 2^(bits+1)
  (factored (kronecker r) σ k s j + bias r (2^bits) 7260).toNat

private theorem bias_nonneg (r b : ℕ) (hr : 1 < r) (ts : Terms)
    (hf : ∀ t ∈ ts, fits dims t.2) (hm : mass dims ts < b) :
    0 ≤ evaluate r dims ts + bias r b (Packed.width dims) := by
  rw [← sum_polyTop r dims ts hf,bias_eq _ _ _ hr,← Finset.sum_add_distrib]
  apply Finset.sum_nonneg
  intro i hi
  have ht := polyTop_bound dims ts hf i (Finset.mem_range.mp hi)
  rw [← add_mul]
  exact mul_nonneg (by omega) (by positivity)

/-- The generic Kronecker verifier accepts the generated word; no proposed
external table, no unverified evaluation and no assumption on the word. -/
theorem word_check {bits : ℕ} (hb : 66 ≤ bits) {σ s : ℤ}
    (hσ : σ.natAbs = 1) (hs : s.natAbs = 1) (k j : ℕ) :
    check bits dims (terms σ k s j) (word bits σ k s j) = true := by
  have hf := terms_fit σ k s j
  have hm : mass dims (terms σ k s j) < 2^bits :=
    lt_of_lt_of_le (mass_lt hσ hs k j) (Nat.pow_le_pow_right (by decide) hb)
  simp only [check,Bool.and_eq_true,List.all_eq_true,fitsB_iff,decide_eq_true_eq,beq_iff_eq,
    grouped_eq _ _ _ hf]
  refine ⟨⟨hf,hm⟩,?_⟩
  simp only [word,← evaluate_eq,← Packed.parameter_width]
  exact (Int.toNat_of_nonneg (bias_nonneg _ _ (Nat.one_lt_two_pow (Nat.succ_ne_zero bits))
    _ hf hm)).symm

theorem word_read {bits : ℕ} (hb : 66 ≤ bits) {σ s : ℤ}
    (hσ : σ.natAbs = 1) (hs : s.natAbs = 1) (k j : ℕ) :
    ∀ i < 7260, read bits (word bits σ k s j) i =
      polyTop dims (terms σ k s j) (Packed.indices dims i) :=
  chart_check_sound (word_check hb hσ hs k j)

/-- Exact scaled controls from decoded lanes, without traversing `terms`. -/
def decoded (bits : ℕ) (M : ℤ) (w : ℕ) : Controls ℤ :=
  fun js => M * unpack bits dims w js

theorem word_tensor {bits : ℕ} (hb : 66 ≤ bits) {σ s : ℤ}
    (hσ : σ.natAbs = 1) (hs : s.natAbs = 1) (M : ℤ) (k j : ℕ) (x : Params) :
    tensor dims (exactControls dims (decoded bits M (word bits σ k s j))) x =
      M * Checker.controls (x 0) (x 1) (x 2) (x 3) σ (Domain.slope false k) s j := by
  rw [← terms_value,← check_exact (word_check hb hσ hs k j),← tensor_scale]
  congr 1
  funext js
  simp [exactControls,decoded,mul_div_assoc]

#print axioms FivePairs.ChartPolynomial.word_read
#print axioms FivePairs.ChartPolynomial.word_tensor

/-- Interior control at [4,3,5,6], σ=+1, k=7, compact sign +1.
This example exercises the full 262-block row with 7,260 lanes. -/
example : read 66 (word 66 1 9 1 0) 3328 = 582094224203776 := by decide +kernel

/-- The half-slope, negative orientation and negative compact chart, with
128-bit spacing for the subsequent binomial-weight verification. -/
example : read 127 (word 127 (-1) 5 (-1) 0) 3328 = -201870200832 := by decide +kernel

end FivePairs.ChartPolynomial
