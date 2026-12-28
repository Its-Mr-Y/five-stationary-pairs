module

public import GermModel

/-! The stable polynomial cut bounds every local model of the two equations. -/

@[expose] public section
noncomputable section
namespace FivePairs.LocalLength

/-- Once consecutive dimensions agree, the factor map has zero kernel. -/
private theorem reverse_cut {o : Orbit} {r s : ℝ} {N : ℕ}
    (he : Module.finrank ℂ (Cut o r s (N+1) ℂ) = Module.finrank ℂ (Cut o r s N ℂ)) :
    I o r s N ℂ ≤ I o r s (N+1) ℂ := by
  have hi : I o r s (N+1) ℂ ≤ I o r s N ℂ := by
    apply Ideal.span_le.mpr
    simp only [Set.insert_subset_iff, Set.singleton_subset_iff, SetLike.mem_coe]
    refine ⟨Ideal.subset_span (by simp), Ideal.subset_span (by simp), ?_, ?_⟩
    · exact Ideal.mem_of_dvd _ (pow_dvd_pow _ (Nat.le_succ N)) (Ideal.subset_span (by simp))
    · exact Ideal.mem_of_dvd _ (pow_dvd_pow _ (Nat.le_succ N)) (Ideal.subset_span (by simp))
  let := finite_cut o r s (N+1) ℂ
  let := finite_cut o r s N ℂ
  let f := (Ideal.Quotient.factorₐ ℂ hi).toLinearMap
  have hinj : Function.Injective f :=
    (LinearMap.injective_iff_surjective_of_finrank_eq_finrank he).mpr
      (Ideal.Quotient.factor_surjective hi)
  intro p hp
  apply Ideal.Quotient.eq_zero_iff_mem.mp
  apply hinj
  rw [map_zero]
  exact Ideal.Quotient.eq_zero_iff_mem.mpr hp

/-- Evaluation at a solution kills the first two generators of the cut ideal. -/
private theorem map_relation {A : Type} [CommRing A] [Algebra ℝ A]
    {o : Orbit} {r s : ℝ} {N : ℕ} {x y : A} (φ : Plane ℂ →ₐ[ℝ] A)
    (hx : φ (U ℂ) = x) (hy : φ (V ℂ) = y) (hf : F o x y = 0) (hg : G o x y = 0)
    {p : Plane ℂ} (hp : p ∈ I o r s (N+1) ℂ) :
    ∃ a b : A, φ p = a * (x - algebraMap ℝ A r)^(N+1) + b * (y - algebraMap ℝ A s)^(N+1) := by
  obtain ⟨f,z,hz,rfl⟩ := Ideal.mem_span_insert.mp hp
  obtain ⟨g,w,hw,rfl⟩ := Ideal.mem_span_insert.mp hz
  obtain ⟨a,b,rfl⟩ := Ideal.mem_span_pair.mp hw
  refine ⟨φ a, φ b, ?_⟩
  simp only [F, G, map_add, map_mul, map_sub, map_pow, AlgHom.commutes, hx, hy] at hf hg ⊢
  rw [hf, hg, mul_zero, mul_zero, zero_add, zero_add]

section
variable {A : Type} [CommRing A] [Algebra ℂ A] {u v : A} {N : ℕ}

/-- The determinant of the two power relations has constant term one. -/
private theorem model_nilpotent (hm : LocalModel u v)
    (hu : ∃ a b : A, u^N = a * u^(N+1) + b * v^(N+1))
    (hv : ∃ c d : A, v^N = c * u^(N+1) + d * v^(N+1)) : u^N = 0 ∧ v^N = 0 := by
  obtain ⟨a,b,ha⟩ := hu
  obtain ⟨c,d,hc⟩ := hv
  rw [pow_succ u, pow_succ v] at ha hc
  have hdet := hm.unit (-a) (-d + u*(a*d-b*c))
  constructor
  · apply hdet.mul_right_inj.mp
    rw [mul_zero]
    linear_combination (1-v*d)*ha + v*b*hc
  · apply hdet.mul_right_inj.mp
    rw [mul_zero]
    linear_combination u*c*ha + (1-u*a)*hc

/-- Taylor division terminates in the subalgebra containing the two nilpotents:
`m` bounds how many further divisions can contribute a nonzero term. -/
private theorem model_generated (hm : LocalModel u v) (hu : u^N = 0) (hv : v^N = 0)
    (S : Subalgebra ℂ A) (hsu : u ∈ S) (hsv : v ∈ S) : ∀ z : A, z ∈ S := by
  have step (m i j : ℕ) (h : 2*N ≤ m+i+j) (z : A) : u^i * v^j * z ∈ S := by
    induction m generalizing i j z with
    | zero =>
      by_cases hi : N ≤ i
      · rw [pow_eq_zero_of_le hi hu, zero_mul, zero_mul]
        exact S.zero_mem
      · rw [pow_eq_zero_of_le (show N ≤ j by omega) hv, mul_zero, zero_mul]
        exact S.zero_mem
    | succ m ih =>
      obtain ⟨c,p,q,rfl⟩ := hm.split z
      rw [mul_add, mul_add,
        show u^i * v^j * (u*p) = u^(i+1) * v^j * p by rw [pow_succ]; ac_rfl,
        show u^i * v^j * (v*q) = u^i * v^(j+1) * q by rw [pow_succ]; ac_rfl]
      exact S.add_mem (S.add_mem
        (S.mul_mem (S.mul_mem (pow_mem hsu i) (pow_mem hsv j)) (S.algebraMap_mem c))
        (ih (i+1) j (by omega) p)) (ih i (j+1) (by omega) q)
  intro z
  simpa using step (2*N) 0 0 (by omega) z

end

/-- Every local model solving the equations is a quotient of the stable cut. -/
theorem germ_bound {A : Type} [CommRing A] [Algebra ℂ A] [Algebra ℝ A] [IsScalarTower ℝ ℂ A]
    {o : Orbit} (ho : Domain.Physical o) {r s : ℝ} {x y : A}
    (hm : LocalModel (x - algebraMap ℝ A r) (y - algebraMap ℝ A s))
    (hf : F o x y = 0) (hg : G o x y = 0) :
    Module.Finite ℂ A ∧ Module.finrank ℂ A ≤ lengthAt o r s := by
  obtain ⟨N,hN⟩ := stabilizes o ho.1 ho.2.1 ho.2.2.1 r s
  have hi := reverse_cut ((hN (N+1) (Nat.le_succ N)).trans (hN N le_rfl).symm)
  let ρ : Bool → A := fun j => if j then x else y
  let φ : Plane ℂ →ₐ[ℂ] A := MvPolynomial.aeval ρ
  let f := φ.restrictScalars ℝ
  have hx : f (U ℂ) = x := MvPolynomial.aeval_X (R := ℂ) ρ true
  have hy : f (V ℂ) = y := MvPolynomial.aeval_X (R := ℂ) ρ false
  have hu := map_relation f hx hy hf hg (hi (show (U ℂ - algebraMap ℝ _ r)^N ∈ I o r s N ℂ
    from Ideal.subset_span (by simp)))
  have hv := map_relation f hx hy hf hg (hi (show (V ℂ - algebraMap ℝ _ s)^N ∈ I o r s N ℂ
    from Ideal.subset_span (by simp)))
  simp only [map_pow, map_sub, AlgHom.commutes, hx, hy] at hu hv
  obtain ⟨hu0,hv0⟩ := model_nilpotent hm hu hv
  have hk : I o r s N ℂ ≤ RingHom.ker f.toRingHom := by
    rw [ker, hx, hy]
    exact ⟨hf,hg,hu0,hv0⟩
  let ψ := Ideal.Quotient.liftₐ _ φ (fun _ h => hk h)
  have hsu : x - algebraMap ℝ A r ∈ φ.range := by
    rw [IsScalarTower.algebraMap_apply ℝ ℂ A]
    exact φ.range.sub_mem ⟨U ℂ,hx⟩ (φ.range.algebraMap_mem _)
  have hsv : y - algebraMap ℝ A s ∈ φ.range := by
    rw [IsScalarTower.algebraMap_apply ℝ ℂ A]
    exact φ.range.sub_mem ⟨V ℂ,hy⟩ (φ.range.algebraMap_mem _)
  have hsurj : Function.Surjective ψ := by
    intro z
    obtain ⟨p,hp⟩ := model_generated hm hu0 hv0 φ.range hsu hsv z
    exact ⟨Ideal.Quotient.mk _ p,hp⟩
  let := finite_cut o r s N ℂ
  refine ⟨Module.Finite.of_surjective ψ.toLinearMap hsurj, ?_⟩
  rw [← hN N le_rfl]
  exact LinearMap.finrank_le_finrank_of_surjective (f := ψ.toLinearMap) hsurj

#print axioms FivePairs.LocalLength.germ_bound
end FivePairs.LocalLength
