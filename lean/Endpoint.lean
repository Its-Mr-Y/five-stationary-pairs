module

public import Construction
public import Mathlib.RingTheory.AdjoinRoot
public import Mathlib.Algebra.MvPolynomial.Eval
public import Mathlib.RingTheory.Ideal.Quotient.Operations
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Real.Sqrt
import Mathlib.RingTheory.Nilpotent.Basic
import Mathlib.Tactic.LinearCombination

@[expose] public section

/-!
# The local algebra at the endpoint

Over a field of characteristic zero, translate and scale X by writing
X = t/4 + t q with t² = 2. Write k = s/3 with s² = 3. At the endpoint
the cubic equations on every commutative algebra with nilpotent q
reduce exactly to Y⁵ = 0 and 9 q = −9k Y² + 2k² Y⁴. Thus the ring
K[Y]/(Y⁵) represents the local solutions. Its dimension is five.
-/

noncomputable section
namespace FivePairs.Endpoint

open Polynomial
variable {K : Type*} [Field K] [CharZero K] {B : Type*} [CommRing B]

private theorem nil_mul {q : B} (hq : IsNilpotent q) (a : B) : IsNilpotent (a*q) := by
  obtain ⟨m, hm⟩ := hq
  exact ⟨m, by rw [mul_pow, hm, mul_zero]⟩

private theorem cancel_zero {u x : B} (hu : IsUnit u) (h : u*x = 0) : x = 0 :=
  hu.mul_left_cancel (h.trans (mul_zero u).symm)

private theorem unit_iff_zero {u : B} (hu : IsUnit u) (x : B) : u*x = 0 ↔ x = 0 :=
  ⟨cancel_zero hu, by rintro rfl; rw [mul_zero]⟩

/-- First equation after scaling by 12/t. -/
def f (k q y : B) : B := 9*q + 18*q^2 + 24*q^3 + (9+20*q)*k*y^2
/-- Second equation after scaling by 9/s. -/
def g (k q y : B) : B := y*(9*k*y^2 + 9*q + 10*q^2)

/-- Eliminate q. Only its nilpotence and invertibility of the indicated constants
are used in this calculation. -/
theorem normalized {k q y : B} (hu : IsUnit (9 : B)) (hv : IsUnit (-108 : B))
    (hk : IsUnit k) (hq : IsNilpotent q) :
    f k q y = 0 ∧ g k q y = 0 ↔ y^5 = 0 ∧ 9*q = -9*k*y^2 + 2*k^2*y^4 := by
  unfold f g
  constructor
  · rintro ⟨hf,hg⟩
    have h1 : q^2*y = 0 := by
      apply cancel_zero ((nil_mul hq 16).isUnit_add_left_of_commute hv (Commute.all _ _))
      linear_combination 9*y*hf - (9+20*q)*hg
    have h2 : q*y^3 = 0 := by
      apply cancel_zero (hu.mul hk)
      linear_combination q*hg - (9+10*q)*h1
    have h3 : y^5 = 0 := by
      apply cancel_zero (hu.mul hk)
      linear_combination y^2*hg - (9+10*q)*h2
    have h4 : q^3 = 0 := by
      apply cancel_zero ((nil_mul hq (18+24*q)).isUnit_add_left_of_commute hu (Commute.all _ _))
      linear_combination q^2*hf - (9+20*q)*k*y*h1
    have h5 : q^2+k*q*y^2 = 0 := by
      apply cancel_zero hu
      linear_combination q*hf - (18+24*q)*h4 - 20*k*y*h1
    have h6 : q*y^2+k*y^4 = 0 := by
      apply cancel_zero hu
      linear_combination y*hg - 10*y*h1
    exact ⟨h3, by linear_combination hf - 24*h4 - 18*h5 - 2*k*h6⟩
  · rintro ⟨hy,hq'⟩
    have h1 : q*y^2 + k*y^4 = 0 := by
      apply cancel_zero hu
      linear_combination y^2*hq' + 2*k^2*y*hy
    have h2 : q*y^4 = 0 := by linear_combination y^2*h1 - k*y*hy
    have h3 : q^2 + k*q*y^2 = 0 := by
      apply cancel_zero hu
      linear_combination q*hq' + 2*k^2*h2
    have h4 : q^3 = 0 := by linear_combination q*h3 - k*y^2*h3 + k^2*h2
    constructor
    · linear_combination hq' + 24*h4 + 18*h3 + 2*k*h1
    · linear_combination y*hq' + 10*y*h3 - 10*k*y*h1 + 12*k^2*hy

/-- The symmetric family over an arbitrary commutative ring. -/
def F (a n l x y : B) : B :=
  x^3 + (1-a*l)*x - n*l + (a*x+n)*y^2

def G (a n l x y : B) : B :=
  y*(y^2-(a-l-a*x^2-2*n*x))

theorem real_equations (a n l x y : ℝ) :
    F a n l x y = Construction.F a n l x y ∧
    G a n l x y = Construction.G a n l x y := ⟨rfl,rfl⟩

private theorem change_first {a n l s t k q x : B} (y : B)
    (hs : s^2 = 3) (ht : t^2 = 2) (hk : 3*k = s)
    (ha : 9*a = 5*s) (hn : 9*n = s*t) (hl : 8*l = 3*s) (hx : 4*x = t*(1+4*q)) :
    576*F a n l x y = 48*t*f k q y := by
  calc
    _ = 9*(4*x)^3 + 144*(4*x) - 2*(8*l)*((9*a)*(4*x)+4*(9*n))
        + 16*((9*a)*(4*x)+4*(9*n))*y^2 := by unfold F; ring
    _ = _ := by
      rw [ha, hn, hl, hx]
      unfold f
      linear_combination 9*t*(1+4*q)^3*ht - 6*t*(9+20*q)*hs - 16*t*(9+20*q)*y^2*hk

private theorem change_second {a n l s t k q x : B} (y : B)
    (ht : t^2 = 2) (hk : s*k = 1)
    (ha : 9*a = 5*s) (hn : 9*n = s*t) (hl : 8*l = 3*s) (hx : 4*x = t*(1+4*q)) :
    144*G a n l x y = 16*s*g k q y := by
  calc
    _ = y*(144*y^2 - 16*(9*a) + 18*(8*l) + (9*a)*(4*x)^2 +
          8*(9*n)*(4*x)) := by unfold G; ring
    _ = _ := by
      rw [ha, hn, hl, hx]
      unfold g
      linear_combination y*s*(5*(1+4*q)^2+8*(1+4*q))*ht - 144*y^3*hk

section Algebra

variable [Algebra K B]

local notation "ι" => algebraMap K B

def equations (s t : K) (x y : B) : Prop :=
  F (ι (5*s/9)) (ι (s*t/9)) (ι (3*s/8)) x y = 0 ∧
  G (ι (5*s/9)) (ι (s*t/9)) (ι (3*s/8)) x y = 0

private theorem scaled (s t : K) (hs : s^2 = 3) (ht : t^2 = 2)
    {x y q : B} (hx : 4*x = ι t*(1+4*q)) (hq : IsNilpotent q) :
    equations s t x y ↔ y^5 = 0 ∧
      9*q = -9*(ι (s/3))*y^2 + 2*(ι (s/3))^2*y^4 := by
  have hs' : (ι s)^2 = 3 := by rw [← map_pow, hs, map_ofNat]
  have ht' : (ι t)^2 = 2 := by rw [← map_pow, ht, map_ofNat]
  have hs0 : s ≠ 0 := by intro h; rw [h] at hs; norm_num at hs
  have ht0 : t ≠ 0 := by intro h; rw [h] at ht; norm_num at ht
  have hk : 3 * (ι (s/3)) = ι s := by
    rw [← map_ofNat ι 3, ← map_mul, mul_div_cancel₀ _ (by norm_num : (3:K) ≠ 0)]
  have hsk : ι s * ι (s/3) = 1 := by
    rw [← map_mul, ← mul_div_assoc, ← sq, hs, div_self (by norm_num : (3:K) ≠ 0), map_one]
  have ha : 9 * ι (5*s/9) = 5 * ι s := by
    rw [← map_ofNat ι 9, ← map_mul, mul_div_cancel₀ _ (by norm_num : (9:K) ≠ 0),
      map_mul, map_ofNat]
  have hn : 9 * ι (s*t/9) = ι s * ι t := by
    rw [← map_ofNat ι 9, ← map_mul, mul_div_cancel₀ _ (by norm_num : (9:K) ≠ 0), map_mul]
  have hl : 8 * ι (3*s/8) = 3 * ι s := by
    rw [← map_ofNat ι 8, ← map_mul, mul_div_cancel₀ _ (by norm_num : (8:K) ≠ 0),
      map_mul, map_ofNat]
  have hu : IsUnit (9 : B) := by
    simpa [map_ofNat] using (isUnit_iff_ne_zero.mpr (by norm_num : (9:K) ≠ 0)).map ι
  have hv : IsUnit (-108 : B) := by
    simpa [map_ofNat] using (isUnit_iff_ne_zero.mpr (by norm_num : (-108:K) ≠ 0)).map ι
  have hk' : IsUnit (ι (s/3)) :=
    (isUnit_iff_ne_zero.mpr (div_ne_zero hs0 (by norm_num : (3:K) ≠ 0))).map ι
  have h576 : IsUnit (576 : B) := by
    simpa [map_ofNat] using (isUnit_iff_ne_zero.mpr (by norm_num : (576:K) ≠ 0)).map ι
  have h144 : IsUnit (144 : B) := by
    simpa [map_ofNat] using (isUnit_iff_ne_zero.mpr (by norm_num : (144:K) ≠ 0)).map ι
  have h48 : IsUnit (48*ι t) := by
    simpa [map_ofNat] using (isUnit_iff_ne_zero.mpr (mul_ne_zero (by norm_num : (48:K) ≠ 0) ht0)).map ι
  have h16 : IsUnit (16*ι s) := by
    simpa [map_ofNat] using (isUnit_iff_ne_zero.mpr (mul_ne_zero (by norm_num : (16:K) ≠ 0) hs0)).map ι
  unfold equations
  rw [← unit_iff_zero h576, ← unit_iff_zero h144 (G _ _ _ _ _),
    change_first y hs' ht' hk ha hn hl hx, change_second y ht' hsk ha hn hl hx,
    unit_iff_zero h48, unit_iff_zero h16]
  exact normalized hu hv hk' hq



/-- First coordinate in the local solution, expressed as a polynomial in Y. -/
def first (s t : K) (y : B) : B :=
  ι (t/4) + ι t * (-(ι (s/3))*y^2 + ι (2*(s/3)^2/9)*y^4)

omit [CharZero K] in
theorem first_nilpotent (s t : K) {y : B} (hy : y^5 = 0) :
    IsNilpotent (first s t y - ι (t/4)) := by
  have h : first s t y - ι (t/4) =
      (ι t * (-(ι (s/3))*y + ι (2*(s/3)^2/9)*y^3))*y := by unfold first; ring
  rw [h]
  exact nil_mul ⟨5,hy⟩ _

/-- Normal form for every solution supported at the contact. -/
theorem equations_iff (s t : K) (hs : s^2 = 3) (ht : t^2 = 2)
    (x y : B) (hd : IsNilpotent (x - ι (t/4))) :
    equations s t x y ↔ y^5 = 0 ∧ x = first s t y := by
  have ht0 : t ≠ 0 := by intro h; rw [h] at ht; norm_num at ht
  let q := ι t⁻¹ * (x - ι (t/4))
  have hq : IsNilpotent q := nil_mul hd _
  have hx : x = ι (t/4) + ι t*q := by
    unfold q
    rw [← mul_assoc, ← map_mul, mul_inv_cancel₀ ht0, map_one, one_mul, add_sub_cancel]
  have h4 : 4*ι (t/4) = ι t := by
    rw [← map_ofNat ι 4, ← map_mul, mul_div_cancel₀ _ (by norm_num : (4:K) ≠ 0)]
  have hh : 4*x = ι t*(1+4*q) := by linear_combination 4*hx + h4
  rw [scaled s t hs ht hh hq, hx]
  have h9 : 9*ι (2*(s/3)^2/9) = 2*(ι (s/3))^2 := by
    rw [← map_ofNat ι 9, ← map_mul, mul_div_cancel₀ _ (by norm_num : (9:K) ≠ 0),
      map_mul, map_ofNat, map_pow]
  have hu : IsUnit (9:B) := by
    simpa [map_ofNat] using (isUnit_iff_ne_zero.mpr (by norm_num : (9:K) ≠ 0)).map ι
  have huv : IsUnit (ι t) := (isUnit_iff_ne_zero.mpr ht0).map ι
  unfold first
  rw [add_right_inj, huv.mul_right_inj, ← hu.mul_right_inj (b := q)
    (c := -(ι (s/3))*y^2 + ι (2*(s/3)^2/9)*y^4)]
  have heq : 9 * (-(ι (s/3))*y^2 + ι (2*(s/3)^2/9)*y^4) =
      -9*ι (s/3)*y^2 + 2*(ι (s/3))^2*y^4 := by linear_combination y^4*h9
  rw [heq]

/-- The candidate local algebra K[Y]/Y⁵ with its distinguished second coordinate. -/
abbrev LocalAlgebra (K : Type*) [Field K] := AdjoinRoot ((X : K[X])^5)

def second (K : Type*) [Field K] : LocalAlgebra K :=
  AdjoinRoot.root ((X : K[X])^5)

theorem second_pow (K : Type*) [Field K] : second K ^ 5 = 0 := by
  have h := AdjoinRoot.eval₂_root ((X : K[X])^5)
  rw [eval₂_pow, eval₂_X] at h
  exact h

/-- The distinguished coordinates solve the equations and both deviations are nilpotent. -/
theorem solution (s t : K) (hs : s^2 = 3) (ht : t^2 = 2) :
    equations s t (first s t (second K)) (second K) ∧
      IsNilpotent (first s t (second K) - algebraMap K (LocalAlgebra K) (t/4)) ∧
      IsNilpotent (second K) := by
  have h := second_pow K
  have hd := first_nilpotent s t h
  exact ⟨(equations_iff s t hs ht _ _ hd).mpr ⟨h,rfl⟩, hd, ⟨5,h⟩⟩

/-- Every solution in a K-algebra with nilpotent deviations factors uniquely
through this algebra. Nilpotence of the first deviation already suffices. -/
theorem universal (s t : K) (hs : s^2 = 3) (ht : t^2 = 2) (x y : B)
    (hd : IsNilpotent (x - ι (t/4))) (he : equations s t x y) :
    ∃! φ : LocalAlgebra K →ₐ[K] B, φ (first s t (second K)) = x ∧ φ (second K) = y := by
  obtain ⟨hy,hx⟩ := (equations_iff s t hs ht x y hd).mp he
  have h₀ : eval₂ (Algebra.ofId K B : K →+* B) y ((X : K[X])^5) = 0 := by
    rw [eval₂_pow, eval₂_X, hy]
  let φ := AdjoinRoot.liftAlgHom ((X : K[X])^5) (Algebra.ofId K B) y h₀
  have hφ : φ (second K) = y := AdjoinRoot.liftAlgHom_root _ _ _ _
  refine ⟨φ, ⟨?_,hφ⟩, ?_⟩
  · rw [hx]
    unfold first
    simp only [map_add, map_mul, map_neg, map_pow, AlgHom.commutes, hφ]
  · intro ψ hψ
    exact AdjoinRoot.algHom_ext (hψ.2.trans hφ.symm)

/-- The local algebra representing the endpoint has vector-space dimension five. -/
theorem length_five (K : Type*) [Field K] :
    Module.finrank K (LocalAlgebra K) = 5 := by
  have h : (X : K[X])^5 ≠ 0 := pow_ne_zero 5 X_ne_zero
  rw [(AdjoinRoot.powerBasis h).finrank, AdjoinRoot.powerBasis_dim]
  simp

end Algebra

#print axioms FivePairs.Endpoint.solution
#print axioms FivePairs.Endpoint.universal
#print axioms FivePairs.Endpoint.length_five

/-! A concrete bivariate quotient. The two variables are indexed by true and
false. The cutoff N kills powers of both deviations. The quotient already
stabilizes for N ≥ 5. -/

abbrev Plane (K : Type*) [Field K] := MvPolynomial Bool K
abbrev U (K : Type*) [Field K] : Plane K := MvPolynomial.X true
abbrev V (K : Type*) [Field K] : Plane K := MvPolynomial.X false

def supportIdeal (s t : K) (N : ℕ) : Ideal (Plane K) :=
  let i := algebraMap K (Plane K)
  Ideal.span {F (i (5*s/9)) (i (s*t/9)) (i (3*s/8)) (U K) (V K),
    G (i (5*s/9)) (i (s*t/9)) (i (3*s/8)) (U K) (V K),
    (U K-i (t/4))^N, (V K)^N}

abbrev Trunc (s t : K) (N : ℕ) := Plane K ⧸ supportIdeal s t N

section Quotient

variable [Algebra K B]

omit [CharZero K] in
private theorem ideal_le_ker (s t : K) (N : ℕ) (φ : Plane K →ₐ[K] B) :
    supportIdeal s t N ≤ RingHom.ker φ.toRingHom ↔
      equations s t (φ (U K)) (φ (V K)) ∧
      (φ (U K) - algebraMap K B (t/4))^N = 0 ∧ (φ (V K))^N = 0 := by
  simp only [supportIdeal, Ideal.span_le, Set.insert_subset_iff, Set.singleton_subset_iff,
    SetLike.mem_coe, RingHom.mem_ker, AlgHom.toRingHom_eq_coe, AlgHom.coe_toRingHom,
    equations, F, G, map_add, map_mul, map_sub, map_pow, map_one, map_ofNat, AlgHom.commutes, and_assoc]

omit [CharZero K] in
theorem trunc_solution (s t : K) (N : ℕ) :
    let φ := Ideal.Quotient.mkₐ K (supportIdeal s t N)
    equations s t (φ (U K)) (φ (V K)) ∧
      (φ (U K) - algebraMap K (Trunc s t N) (t/4))^N = 0 ∧ (φ (V K))^N = 0 := by
  apply (ideal_le_ker s t N _).mp
  intro p hp
  exact Ideal.Quotient.eq_zero_iff_mem.mpr hp

omit [CharZero K] in
theorem trunc_universal (s t : K) (N : ℕ) (x y : B) (he : equations s t x y)
    (hx : (x-algebraMap K B (t/4))^N = 0) (hy : y^N = 0) :
    let π := Ideal.Quotient.mkₐ K (supportIdeal s t N)
    ∃! φ : Trunc s t N →ₐ[K] B, φ (π (U K)) = x ∧ φ (π (V K)) = y := by
  let ρ : Bool → B := fun b => if b then x else y
  let ψ : Plane K →ₐ[K] B := MvPolynomial.aeval ρ
  have hu : ψ (U K) = x := MvPolynomial.aeval_X ρ true
  have hv : ψ (V K) = y := MvPolynomial.aeval_X ρ false
  have hker : supportIdeal s t N ≤ RingHom.ker ψ.toRingHom := by
    apply (ideal_le_ker s t N ψ).mpr
    rw [hu, hv]
    exact ⟨he,hx,hy⟩
  let φ := Ideal.Quotient.liftₐ (supportIdeal s t N) ψ (fun _ h => hker h)
  refine ⟨φ,⟨hu,hv⟩,?_⟩
  intro f hf
  apply Ideal.Quotient.algHom_ext K
  apply MvPolynomial.algHom_ext
  intro b
  cases b
  · exact hf.2.trans hv.symm
  · exact hf.1.trans hu.symm

end Quotient

omit [CharZero K] in
private theorem first_pow (s t : K) :
    (first s t (second K) - algebraMap K (LocalAlgebra K) (t/4))^5 = 0 := by
  let ι := algebraMap K (LocalAlgebra K)
  have h : first s t (second K) - ι (t/4) =
      (ι t * (-(ι (s/3))*(second K) + ι (2*(s/3)^2/9)*(second K)^3))*second K := by
    unfold first ι
    ring
  rw [h, mul_pow, second_pow, mul_zero]

/-- The explicit bivariate quotient at every cutoff ≥ 5 is isomorphic
as a K-algebra to the truncated polynomial algebra K[Y]/Y⁵. -/
theorem trunc_equiv (s t : K) (hs : s^2 = 3) (ht : t^2 = 2) {N : ℕ} (hN : 5 ≤ N) :
    Nonempty (Trunc s t N ≃ₐ[K] LocalAlgebra K) := by
  let π := Ideal.Quotient.mkₐ K (supportIdeal s t N)
  obtain ⟨he, hx, _⟩ := trunc_solution s t N
  obtain ⟨f, ⟨hfx,hfy⟩, _⟩ := universal s t hs ht (π (U K)) (π (V K)) ⟨N,hx⟩ he
  obtain ⟨g, ⟨hgx,hgy⟩, _⟩ := trunc_universal s t N _ _ (solution s t hs ht).1
    (pow_eq_zero_of_le hN (first_pow s t)) (pow_eq_zero_of_le hN (second_pow K))
  refine ⟨AlgEquiv.ofAlgHom g f ?_ ?_⟩
  · apply AdjoinRoot.algHom_ext
    exact (congrArg g hfy).trans hgy
  · apply Ideal.Quotient.algHom_ext K
    apply MvPolynomial.algHom_ext
    intro b
    cases b
    · exact (congrArg f hgy).trans hfy
    · exact (congrArg f hgx).trans hfx

theorem trunc_length (s t : K) (hs : s^2 = 3) (ht : t^2 = 2) {N : ℕ} (hN : 5 ≤ N) :
    Module.finrank K (Trunc s t N) = 5 := by
  obtain ⟨e⟩ := trunc_equiv s t hs ht hN
  exact e.toLinearEquiv.finrank_eq.trans (length_five K)

/-- Complex intersection multiplicity computed by the stable dimension of
the quotient by F, G, (X−√2/4)ᴺ and Yᴺ. -/
theorem complex_multiplicity {N : ℕ} (hN : 5 ≤ N) :
    Module.finrank ℂ (Trunc (↑(Real.sqrt 3) : ℂ) (↑(Real.sqrt 2) : ℂ) N) = 5 := by
  apply trunc_length _ _ _ _ hN
  · rw [← Complex.ofReal_pow, Real.sq_sqrt (by norm_num)]
    norm_num
  · rw [← Complex.ofReal_pow, Real.sq_sqrt (by norm_num)]
    norm_num

#print axioms FivePairs.Endpoint.complex_multiplicity

end FivePairs.Endpoint
