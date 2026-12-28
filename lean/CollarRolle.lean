module

public import CollarDifferential
public import Mathlib.Analysis.Calculus.LocalExtr.Rolle

@[expose] public section

/-!
# Rolle counting on the reduced gradient

At a zero of a function the first two derivatives contribute additional
units to the count if they vanish successively. Three Rolle steps control
this count when the third derivative is everywhere positive.
-/

noncomputable section

namespace FivePairs.Collar.Data

/-- Collect derivative roots between consecutive points of S and at the
points of S where the derivative vanishes. The two sets are disjoint. -/
private theorem step {f v : ℝ → ℝ} (hd : ∀ y, HasDerivAt f (v y) y)
    (S : Finset ℝ) (hs : ∀ y ∈ S, f y = 0) :
    ∃ T : Finset ℝ, (∀ y ∈ T, v y = 0) ∧ (S.filter fun y => v y = 0) ⊆ T ∧
      S.card + (S.filter fun y => v y = 0).card ≤ T.card + 1 := by
  classical
  have hc : Continuous f := continuous_iff_continuousAt.mpr fun y => (hd y).continuousAt
  have hpair (p : ℝ × ℝ) : ∃ z, p.1 ∈ S → p.2 ∈ S → p.1 < p.2 →
      z ∈ Set.Ioo p.1 p.2 ∧ v z = 0 := by
    by_cases h : p.1 ∈ S ∧ p.2 ∈ S ∧ p.1 < p.2
    · obtain ⟨z,hz,hv⟩ := exists_hasDerivAt_eq_zero h.2.2 hc.continuousOn
        ((hs p.1 h.1).trans (hs p.2 h.2.1).symm) (fun y _ => hd y)
      exact ⟨z,fun _ _ _ => ⟨hz,hv⟩⟩
    · exact ⟨0,fun ha hb hab => (h ⟨ha,hb,hab⟩).elim⟩
  choose r hr using hpair
  let W := ((S ×ˢ S).image r).filter (fun y => y ∉ S ∧ v y = 0)
  let Z := S.filter (fun y => v y = 0)
  have count : S.card ≤ W.card + 1 := by
    apply Finset.card_le_of_interleaved
    intro x hx y hy hxy gap
    obtain ⟨hh,hz⟩ := hr (x,y) hx hy hxy
    refine ⟨r (x,y), Finset.mem_filter.mpr ⟨?_,?_,hz⟩, hh.1, hh.2⟩
    · exact Finset.mem_image.mpr ⟨(x,y), Finset.mem_product.mpr ⟨hx,hy⟩, rfl⟩
    · exact fun he => gap _ he hh
  have hd : Disjoint W Z := by
    apply Finset.disjoint_left.mpr
    exact fun _ hy hz => (Finset.mem_filter.mp hy).2.1 (Finset.mem_filter.mp hz).1
  refine ⟨W ∪ Z, ?_, Finset.subset_union_right, ?_⟩
  · intro y hy
    rcases Finset.mem_union.mp hy with hw | hz
    · exact (Finset.mem_filter.mp hw).2.2
    · exact (Finset.mem_filter.mp hz).2
  · rw [Finset.card_union_of_disjoint hd]
    change S.card + Z.card ≤ W.card + Z.card + 1
    omega

theorem rolle_three {f g h j : ℝ → ℝ}
    (hd : ∀ y, HasDerivAt f (g y) y) (he : ∀ y, HasDerivAt g (h y) y)
    (hf : ∀ y, HasDerivAt h (j y) y) (hp : ∀ y, 0 < j y)
    (S : Finset ℝ) (hs : ∀ y ∈ S, f y = 0) :
    S.card + (S.filter fun y => g y = 0).card +
      ((S.filter fun y => g y = 0).filter fun y => h y = 0).card ≤ 3 := by
  obtain ⟨T,ht,hsub,h₁⟩ := step hd S hs
  obtain ⟨U,hu,_,h₂⟩ := step he T ht
  obtain ⟨V,hv,_,h₃⟩ := step hf U hu
  have hV : V = ∅ := Finset.eq_empty_of_forall_notMem fun y hy => (hp y).ne' (hv y hy)
  rw [hV, Finset.card_empty] at h₃
  have h₄ := Finset.card_le_card (Finset.filter_subset_filter (fun y => h y = 0) hsub)
  omega

namespace Graph
variable {P : Data} (A : P.Graph)

theorem sum_bound (S : Finset ℝ) (hs : ∀ y ∈ S, A.reduced y = 0) :
    (∑ y ∈ S, P.order (A.point y) (A.tangent y)) ≤ 3 := by
  classical
  let T := S.filter fun y => A.reduced₁ y = 0
  let U := T.filter fun y => A.reduced₂ y = 0
  have count : S.card + T.card + U.card ≤ 3 :=
    rolle_three A.first A.second A.third A.positive S hs
  have eq : (∑ y ∈ S, P.order (A.point y) (A.tangent y)) =
      S.card + T.card + U.card := by
    have card (V : Finset ℝ) : V.card = ∑ _ ∈ V, (1:ℕ) := by simp
    rw [card S,card T,card U]
    unfold U T
    simp only [Finset.sum_filter, ← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro y _
    by_cases h₁ : inner ℝ (P.hess (A.point y) (A.tangent y)) (A.tangent y) = 0
    · by_cases h₂ : P.thirdHalf (A.point y) (A.tangent y) (A.tangent y) = 0
      · simp [order,reduced₁,h₁,reduced₂,h₂]
      · simp [order,reduced₁,h₁,reduced₂,h₂]
    · simp [order,reduced₁,h₁]
  exact eq.le.trans count

def coordinate (w : Plane) : ℝ := A.e 0*w 1 - A.e 1*w 0

theorem recover (w : Plane) (hz : P.grad w = 0) : A.point (A.coordinate w) = w := by
  let x := w 0*A.f 1 - w 1*A.f 0
  let y := A.coordinate w
  have eq : y • A.f + x • A.e = w := by
    ext i
    fin_cases i <;> simp [x,y,coordinate]
    · linarith only [congrArg (fun r : ℝ => r*w 0) A.det]
    · linarith only [congrArg (fun r : ℝ => r*w 1) A.det]
  have h : A.u y = x := (unique_line A.good A.regular (y • A.f)).unique
    (A.root y) (by simp [eq,hz])
  change y • A.f + A.u y • A.e = w
  rwa [h]

end Graph

theorem order_bound {P : Data} (g : P.Good) : P.OrderBound := by
  classical
  intro ι _ w hi hz
  obtain ⟨A⟩ := graph_exists g
  let y (i : ι) := A.coordinate (w i)
  have heq (i : ι) : A.point (y i) = w i := A.recover _ (hz i)
  have hy : Function.Injective y := by
    intro i j hij
    apply hi
    rw [← heq i, ← heq j, hij]
  let S := Finset.univ.image y
  have hS : ∀ z ∈ S, A.reduced z = 0 := by
    intro z hz'
    obtain ⟨i,_,rfl⟩ := Finset.mem_image.mp hz'
    rw [Graph.reduced, heq, hz, inner_zero_right]
  refine ⟨A.e, fun i => A.tangent (y i), A.regular.1, ?_, ?_⟩
  · intro i
    exact ⟨A.orientation (y i), by rw [← heq i]; exact A.normal_pos (y i),
      by rw [← heq i]; exact A.orthogonal (y i),
      by rw [← heq i]; exact A.bracket_pos (y i)⟩
  · have count := A.sum_bound S hS
    unfold S at count
    rw [Finset.sum_image hy.injOn] at count
    simpa only [heq] using count

#print axioms FivePairs.Collar.Data.order_bound

end FivePairs.Collar.Data
