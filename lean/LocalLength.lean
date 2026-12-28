module

public import Slope
public import Mathlib.Algebra.MvPolynomial.Eval
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.RingTheory.Ideal.Quotient.Operations
public import Mathlib.RingTheory.IntegralClosure.IsIntegral.Basic
public import Mathlib.LinearAlgebra.Dimension.DivisionRing

/-! Local intersection lengths at a real point. Both truncating powers
are allowed to grow, so the resulting bound applies to the stable length. -/

@[expose] public section
noncomputable section
namespace FivePairs.LocalLength

structure Orbit where
  a : ℝ
  n : ℝ
  h : ℝ
  b : ℝ
  d : ℝ
  W : ℝ

variable (o : Orbit)

section Equations
variable {A : Type} [CommRing A] [Algebra ℝ A]
def F (x y : A) :=
  let c := algebraMap ℝ A
  x^3 + c o.a*x*y^2 + c (2*o.h*o.n*o.d)*x*y + c (o.n*o.b)*y^2 +
  c (1-o.a*o.h^2)*x - c (2*o.h*o.W)*y - c (o.h^2*o.n*o.b)

def G (x y : A) :=
  let c := algebraMap ℝ A
  y^3 + c o.a*x^2*y + c (2*o.n*o.b)*x*y + c (o.h*o.n*o.d)*x^2 +
  c (o.h^2-o.a)*y - c (2*o.h*o.W)*x - c (o.h*o.n*o.d)

theorem realF (x y : ℝ) : F o x y = Geometry.F o.a o.n o.h o.b o.d o.W x y := rfl
theorem realG (x y : ℝ) : G o x y = Geometry.G o.a o.n o.h o.b o.d o.W x y := rfl

def proj (k : ℝ) (x y : A) := algebraMap ℝ A o.n*(x + algebraMap ℝ A k*y)
def vert (y : A) := algebraMap ℝ A o.n*y

theorem first_eq (k : ℝ) (x y : A) :
    Cubic.cubic (proj o k x y) (vert o y) (Slope.first o.a o.n o.h o.b o.d o.W k) =
      algebraMap ℝ A o.n ^ 3 * F o x y := by
  simp [Cubic.cubic, Slope.first, proj, vert, F, map_ofNat]
  ring

theorem second_eq (k : ℝ) (x y : A) :
    Cubic.cubic (proj o k x y) (vert o y) (Slope.second o.a o.n o.h o.b o.d o.W k) =
      algebraMap ℝ A o.n ^ 3 * G o x y := by
  simp [Cubic.cubic, Slope.second, proj, vert, G, map_ofNat]
  ring

end Equations

variable (r s : ℝ) (N : ℕ) (K : Type) [Field K] [Algebra ℝ K]
abbrev Plane := MvPolynomial Bool K
abbrev U : Plane K := MvPolynomial.X true
abbrev V : Plane K := MvPolynomial.X false

def I : Ideal (Plane K) :=
  Ideal.span {F o (U K) (V K), G o (U K) (V K),
    (U K - algebraMap ℝ _ r)^N, (V K - algebraMap ℝ _ s)^N}

abbrev Cut := Plane K ⧸ I o r s N K

def x : Cut o r s N K := Ideal.Quotient.mk _ (U K)
def y : Cut o r s N K := Ideal.Quotient.mk _ (V K)

section
variable {A : Type} [CommRing A] [Algebra ℝ A]

theorem ker (φ : Plane K →ₐ[ℝ] A) :
    I o r s N K ≤ RingHom.ker φ.toRingHom ↔
      F o (φ (U K)) (φ (V K)) = 0 ∧ G o (φ (U K)) (φ (V K)) = 0 ∧
      (φ (U K)-algebraMap ℝ A r)^N = 0 ∧ (φ (V K)-algebraMap ℝ A s)^N = 0 := by
  simp only [I, Ideal.span_le, Set.insert_subset_iff, Set.singleton_subset_iff,
    SetLike.mem_coe, RingHom.mem_ker, AlgHom.toRingHom_eq_coe, AlgHom.coe_toRingHom,
    F, G, map_add, map_mul, map_sub, map_pow, AlgHom.commutes]
end

theorem cut_solution :
    F o (x o r s N K) (y o r s N K) = 0 ∧ G o (x o r s N K) (y o r s N K) = 0 ∧
    (x o r s N K - algebraMap ℝ _ r)^N = 0 ∧ (y o r s N K - algebraMap ℝ _ s)^N = 0 := by
  apply (ker o r s N K (Ideal.Quotient.mkₐ ℝ _)).mp
  intro p hp
  exact Ideal.Quotient.eq_zero_iff_mem.mpr hp

theorem induction_cut (P : Cut o r s N K → Prop)
    (hc : ∀ a : K, P (algebraMap K _ a))
    (ha : ∀ u v, P u → P v → P (u+v))
    (hx : ∀ u, P u → P (x o r s N K*u))
    (hy : ∀ u, P u → P (y o r s N K*u)) : ∀ z, P z := by
  intro z
  obtain ⟨p,rfl⟩ := Ideal.Quotient.mk_surjective z
  induction p using MvPolynomial.induction_on with
  | C a => exact hc a
  | add p q hp hq => rw [map_add]; exact ha _ _ hp hq
  | mul_X p i hp =>
    rw [map_mul, mul_comm]
    cases i
    · exact hy _ hp
    · exact hx _ hp

theorem finite_cut : Module.Finite K (Cut o r s N K) := by
  let u := x o r s N K
  let v := y o r s N K
  have ht : Algebra.adjoin K ({u,v} : Set (Cut o r s N K)) = ⊤ := by
    apply top_unique
    intro w _
    exact induction_cut o r s N K (fun z => z ∈ Algebra.adjoin K ({u,v} : Set (Cut o r s N K)))
      (fun c => Subalgebra.algebraMap_mem _ c) (fun _ _ => add_mem)
      (fun _ => mul_mem (Algebra.subset_adjoin (by simp [u])))
      (fun _ => mul_mem (Algebra.subset_adjoin (by simp [v]))) w
  have hint (z : Cut o r s N K) (w : ℝ) (hz : (z - algebraMap ℝ _ w)^N = 0) :
      IsIntegral K z := by
    refine ⟨(Polynomial.X - Polynomial.C (algebraMap ℝ K w))^N,
      (Polynomial.monic_X_sub_C _).pow _, ?_⟩
    simpa only [Polynomial.eval₂_pow, Polynomial.eval₂_sub, Polynomial.eval₂_X, Polynomial.eval₂_C,
      ← IsScalarTower.algebraMap_apply ℝ K (Cut o r s N K)] using hz
  obtain ⟨_,_,hu,hv⟩ := cut_solution o r s N K
  have hfin : Module.Finite K (Algebra.adjoin K ({u,v} : Set (Cut o r s N K))) := by
    apply Algebra.finite_adjoin_of_finite_of_isIntegral (Set.toFinite _)
    intro z hz
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hz
    rcases hz with rfl | rfl
    · exact hint _ r hu
    · exact hint _ s hv
  rw [ht] at hfin
  let e : (⊤ : Subalgebra K (Cut o r s N K)) ≃ₐ[K] Cut o r s N K := Subalgebra.topEquiv
  exact Module.Finite.of_surjective e.toLinearMap e.surjective

theorem generated : Cubic.Generated (x o r s N ℝ) (y o r s N ℝ) :=
  induction_cut o r s N ℝ

theorem turn {A : Type} [CommRing A] [Algebra ℝ A] (hn : 0 < o.n)
    (k : ℝ) (u v : A) (gen : Cubic.Generated u v) :
    Cubic.Generated (proj o k u v) (vert o v) := by
  intro P hc ha ht hv z
  let L := algebraMap ℝ A
  have hL : L o.n⁻¹ * L o.n = 1 := by rw [← map_mul, inv_mul_cancel₀ hn.ne', map_one]
  have hv' (w : A) (hw : ∀ a, P (L a * w)) (a : ℝ) : P (L a * (v*w)) := by
    convert hv _ (hw (a * o.n⁻¹)) using 1
    unfold vert
    rw [map_mul]
    change _ = L o.n * v * (L a * L o.n⁻¹ * w)
    linear_combination -L a*v*w*hL
  suffices h : ∀ d, P (L d * z) by simpa [L] using h 1
  apply gen (fun w => ∀ a, P (L a * w))
  · intro a d
    exact (show P (L d * L a) from by rw [← map_mul]; exact hc _)
  · intro w u hw hu a
    rw [mul_add]; exact ha _ _ (hw a) (hu a)
  · intro w hw a
    convert ha _ _ (ht _ (hw (a * o.n⁻¹))) (hv' _ hw (-(a*k))) using 1
    unfold proj
    rw [map_mul, map_neg, map_mul]
    change _ = L o.n * (u + L k * v) * (L a * L o.n⁻¹ * w) + -(L a * L k) * (v*w)
    linear_combination -L a*(u+L k*v)*w*hL
  · exact hv'

theorem complex_map :
    ∃ f : Cut o r s N ℝ →ₐ[ℝ] Cut o r s N ℂ,
      f (x o r s N ℝ) = x o r s N ℂ ∧ f (y o r s N ℝ) = y o r s N ℂ := by
  let ρ : Bool → Cut o r s N ℂ := fun j => if j then x o r s N ℂ else y o r s N ℂ
  let φ : Plane ℝ →ₐ[ℝ] Cut o r s N ℂ := MvPolynomial.aeval ρ
  have hu : φ (U ℝ) = x o r s N ℂ := MvPolynomial.aeval_X ρ true
  have hv : φ (V ℝ) = y o r s N ℂ := MvPolynomial.aeval_X ρ false
  have hk : I o r s N ℝ ≤ RingHom.ker φ.toRingHom := by
    apply (ker o r s N ℝ φ).mpr
    rw [hu,hv]
    exact cut_solution o r s N ℂ
  exact ⟨Ideal.Quotient.liftₐ _ φ (fun _ h => hk h), hu, hv⟩

theorem complex_le_real :
    Module.finrank ℂ (Cut o r s N ℂ) ≤ Module.finrank ℝ (Cut o r s N ℝ) := by
  let := finite_cut o r s N ℝ
  let := finite_cut o r s N ℂ
  obtain ⟨f, hx, hy⟩ := complex_map o r s N
  let M := LinearMap.range f.toLinearMap
  let S := Submodule.span ℂ (M : Set (Cut o r s N ℂ))
  have hmem (w : Cut o r s N ℝ) : f w ∈ S := Submodule.subset_span ⟨w,rfl⟩
  have hmul (c : Cut o r s N ℝ) (w : Cut o r s N ℂ) (hw : w ∈ S) : f c * w ∈ S := by
    induction hw using Submodule.span_induction with
    | mem z hz =>
      obtain ⟨z,rfl⟩ := hz
      exact (map_mul f c z) ▸ hmem (c*z)
    | zero => simp
    | add u v _ _ h₁ h₂ => rw [mul_add]; exact S.add_mem h₁ h₂
    | smul a v _ h => rw [mul_smul_comm]; exact S.smul_mem a h
  have ht : S = ⊤ := by
    apply top_unique
    intro w _
    apply induction_cut o r s N ℂ (fun z => z ∈ S) _ _ _ _ w
    · intro a
      rw [Algebra.algebraMap_eq_smul_one]
      exact S.smul_mem a (by simpa using hmem 1)
    · exact fun _ _ => S.add_mem
    · intro u hu
      rw [← hx]; exact hmul _ u hu
    · intro u hu
      rw [← hy]; exact hmul _ u hu
  have hbound : Module.finrank ℂ S ≤ Module.finrank ℝ M :=
    Submodule.finrank_span_le_finrank M (Module.Finite.iff_fg.mp inferInstance)
  rw [ht, finrank_top] at hbound
  exact hbound.trans (LinearMap.finrank_range_le _)

#print axioms FivePairs.LocalLength.complex_le_real
