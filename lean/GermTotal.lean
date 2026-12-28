module

public import GermGeometry
public import GermBound
public import AnalyticGerm

/-!
# Count all real stationary pairs with their holomorphic multiplicities

The curves use the regular parabolic parameters in Geometry.point. The
two partials of squared distance divided by four are dx in each order.
Changing the energy to half squared distance multiplies each by two, a
unit of the complex algebra, and leaves their ideal unchanged.
-/
@[expose] public section
noncomputable section
namespace FivePairs.StationaryLength
open Geometry Domain AnalyticGerm

def ideal (p q : Frame) (s t r u : ℝ) : Ideal (AnalyticGerm.Ring r u) :=
  gradientIdeal p q s t (X r u) (Y r u)

abbrev Local (p q : Frame) (s t r u : ℝ) := (AnalyticGerm.Ring r u) ⧸ ideal p q s t r u

def multiplicity (p q : Frame) (s t r u : ℝ) := Module.finrank ℂ (Local p q s t r u)

theorem double_ideal (p q : Frame) (s t r u : ℝ) :
    Ideal.span ({2 * dx p q s t (X r u) (Y r u),
      2 * dx q p t s (Y r u) (X r u)} : Set (AnalyticGerm.Ring r u)) = ideal p q s t r u := by
  let a := dx p q s t (X r u) (Y r u)
  let b := dx q p t s (Y r u) (X r u)
  have h (I : Ideal (AnalyticGerm.Ring r u)) (x : AnalyticGerm.Ring r u) : 2*x ∈ I ↔ x ∈ I := by
    refine ⟨fun h => ?_,fun h => I.mul_mem_left 2 h⟩
    have h' := I.mul_mem_left (algebraMap ℂ (AnalyticGerm.Ring r u) (1/2)) h
    have he : algebraMap ℂ (AnalyticGerm.Ring r u) (1/2)*2 = 1 := by
      rw [← map_ofNat (algebraMap ℂ (AnalyticGerm.Ring r u)) 2,← map_mul,one_div,
        inv_mul_cancel₀ (by norm_num : (2:ℂ) ≠ 0),map_one]
    rwa [← mul_assoc,he,one_mul] at h'
  change Ideal.span ({2*a,2*b} : Set (AnalyticGerm.Ring r u)) = Ideal.span ({a,b} : Set (AnalyticGerm.Ring r u))
  apply le_antisymm <;> rw [Ideal.span_le] <;>
    simp only [Set.insert_subset_iff, Set.singleton_subset_iff, SetLike.mem_coe]
  · rw [h,h]
    exact ⟨Ideal.subset_span (by simp),Ideal.subset_span (by simp)⟩
  · exact ⟨(h _ _).mp (Ideal.subset_span (by simp)),(h _ _).mp (Ideal.subset_span (by simp))⟩

theorem comparison : Comparison := by
  intro A _ _ _ _ o ho r u x y hm hf hg
  exact LocalLength.germ_bound ho hm hf hg

theorem holomorphic {d : ℕ} (bound : AllLengths d) {p q : Frame} (ho : Obtuse p q)
    {s t : ℝ} (hs : 0 < s) (ht : 0 < t) {ι : Type} [Fintype ι] (r u : ι → ℝ)
    (hi : Function.Injective (fun i => (r i,u i))) (h : ∀ i, stationary p q s t (r i) (u i)) :
    (∀ i, Module.Finite ℂ (Local p q s t (r i) (u i))) ∧
    ∑ i, multiplicity p q s t (r i) (u i) ≤ d := by
  let I i := ideal p q s t (r i) (u i)
  let B i := Local p q s t (r i) (u i)
  let x (i : ι) : B i := Ideal.Quotient.mk (I i) (X (r i) (u i))
  let y (i : ι) : B i := Ideal.Quotient.mk (I i) (Y (r i) (u i))
  apply transfer bound comparison p q ho s t hs ht ι r u hi h B x y
  · intro i
    have hm := descend (model (r i) (u i)) (I i)
    rw [map_sub,map_sub] at hm
    exact hm
  · intro i
    exact (grad_zero p q s t (X (r i) (u i)) (Y (r i) (u i))).1
  · intro i
    exact (grad_zero p q s t (X (r i) (u i)) (Y (r i) (u i))).2

abbrev Pairs (p q : Frame) (s t : ℝ) := {z : ℝ × ℝ // stationary p q s t z.1 z.2}

theorem finite_pairs {d : ℕ} (bound : GeometricBound d) {p q : Frame} (ho : Obtuse p q)
    {s t : ℝ} (hs : 0 < s) (ht : 0 < t) : Finite (Pairs p q s t) := by
  by_contra h
  let : Infinite (Pairs p q s t) := ⟨h⟩
  let f := Infinite.natEmbedding (Pairs p q s t)
  let g := fun i : Fin (d+1) => f i.val
  have bad : Fintype.card (Fin (d+1)) ≤ d := by
    apply bound p q ho s t hs ht _ (fun i => point p s (g i).val.1)
      (fun i => point q t (g i).val.2)
    · intro i j h
      apply Fin.ext
      apply f.injective
      apply Subtype.ext
      exact Prod.ext (point_injective p hs (Prod.mk.inj h).1)
        (point_injective q ht (Prod.mk.inj h).2)
    · exact fun i => ⟨_,_,rfl,rfl,(g i).property⟩
  rw [Fintype.card_fin] at bad
  omega

def M (p q : Frame) (s t : ℝ) [Fintype (Pairs p q s t)] : ℕ :=
  ∑ z : Pairs p q s t, multiplicity p q s t z.val.1 z.val.2

/-- This formulation provides finiteness before forming the sum M.
Each summand is finite-dimensional, including at degenerate points. -/
def TotalBound (d : ℕ) :=
  ∀ (p q : Frame), Obtuse p q → ∀ s t : ℝ, 0 < s → 0 < t →
    ∃ inst : Fintype (Pairs p q s t), letI := inst;
      (∀ z : Pairs p q s t, Module.Finite ℂ (Local p q s t z.val.1 z.val.2)) ∧
      M p q s t ≤ d

theorem of_lengths {d : ℕ} (bound : AllLengths d) : TotalBound d := by
  intro p q ho s t hs ht
  let := finite_pairs (geometric bound) ho hs ht
  let := Fintype.ofFinite (Pairs p q s t)
  refine ⟨inferInstance,?_⟩
  exact holomorphic bound ho hs ht (fun z : Pairs p q s t => z.val.1) (fun z => z.val.2)
    (fun _ _ h => Subtype.ext h) (fun z => z.property)

#print axioms FivePairs.AnalyticGerm.model
#print axioms FivePairs.StationaryLength.holomorphic
#print axioms FivePairs.StationaryLength.of_lengths
end FivePairs.StationaryLength
