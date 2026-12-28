module

public import Multiplicity

@[expose] public section

/-!
# Bounding local intersection length using one nilpotent generator

If both coordinate classes in each truncation are quadratic polynomials
in v and v^m vanishes, the first m powers of v span that entire quotient.
The element v and its scalar coefficients may vary with the truncation.
-/

noncomputable section
namespace FivePairs.LocalLength

theorem length_le {o : Orbit} (ha : 0 < o.a) (ha' : o.a < 1) (hn : 0 < o.n)
    (r s : ℝ) {m : ℕ} (hm : 1 ≤ m)
    (jets : ∀ N : ℕ, ∃ v : Cut o r s N ℂ, v^m = 0 ∧ ∃ a b c d : ℝ,
      x o r s N ℂ = algebraMap ℝ _ r + algebraMap ℝ _ a * v + algebraMap ℝ _ b * v^2 ∧
      y o r s N ℂ = algebraMap ℝ _ s + algebraMap ℝ _ c * v + algebraMap ℝ _ d * v^2) :
    lengthAt o r s ≤ m := by
  obtain ⟨N,hN⟩ := stabilizes o ha ha' hn r s
  rw [← hN N le_rfl]
  obtain ⟨v,hv,a,b,c,d,hx,hy⟩ := jets N
  let basisList : Fin m → Cut o r s N ℂ := fun i => v^(i.val)
  let L := Submodule.span ℂ (Set.range basisList)
  have hp (i : ℕ) : v^i ∈ L := by
    rcases lt_or_ge i m with hi | hi
    · exact Submodule.subset_span ⟨⟨i,hi⟩,rfl⟩
    · rw [pow_eq_zero_of_le hi hv]
      exact L.zero_mem
  have one : (1 : Cut o r s N ℂ) ∈ L := by
    exact Submodule.subset_span ⟨⟨0,hm⟩,pow_zero v⟩
  have mul (u : Cut o r s N ℂ) (hu : u ∈ L) : v*u ∈ L := by
    induction hu using Submodule.span_induction with
    | mem z hz =>
      obtain ⟨i,rfl⟩ := hz
      exact (pow_succ' v i.val) ▸ hp (i.val+1)
    | zero => simp
    | add u w _ _ h₁ h₂ => rw [mul_add]; exact L.add_mem h₁ h₂
    | smul z w _ h => rw [mul_smul_comm]; exact L.smul_mem z h
  have scalar (z : ℝ) (u : Cut o r s N ℂ) (hu : u ∈ L) :
      algebraMap ℝ _ z * u ∈ L := by
    rw [IsScalarTower.algebraMap_apply ℝ ℂ (Cut o r s N ℂ), ← Algebra.smul_def]
    exact L.smul_mem _ hu
  have quadratic (i j k : ℝ) (u : Cut o r s N ℂ) (hu : u ∈ L) :
      (algebraMap ℝ _ i + algebraMap ℝ _ j*v + algebraMap ℝ _ k*v^2)*u ∈ L := by
    rw [add_mul,add_mul,mul_assoc,mul_assoc, sq, mul_assoc]
    exact L.add_mem (L.add_mem (scalar i u hu) (scalar j _ (mul u hu)))
      (scalar k _ (mul _ (mul u hu)))
  have ht : L = ⊤ := by
    apply top_unique
    intro z _
    apply induction_cut o r s N ℂ (fun u => u ∈ L) _ _ _ _ z
    · intro w
      rw [Algebra.algebraMap_eq_smul_one]
      exact L.smul_mem w one
    · exact fun _ _ => L.add_mem
    · rw [hx]
      exact quadratic r a b
    · rw [hy]
      exact quadratic s c d
  simpa only [Fintype.card_fin] using
    (finrank_le_of_span_eq_top (v := basisList) (R := ℂ) ht)

#print axioms FivePairs.LocalLength.length_le

end FivePairs.LocalLength
