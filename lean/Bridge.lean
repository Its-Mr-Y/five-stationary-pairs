module

public import Domain
public import Realization

/-! Passage from local complex counts to pairs of geometric points. -/

@[expose] public section
noncomputable section
namespace FivePairs.Domain
open LocalLength

theorem positive_at {o : Orbit} (ho : Physical o) {r s : ℝ} (hf : F o r s = 0)
    (hg : G o r s = 0) : 1 ≤ lengthAt o r s := by
  let φ : Plane ℂ →ₐ[ℝ] ℂ :=
    (MvPolynomial.aeval (R := ℂ) (fun j : Bool => if j then (r : ℂ) else (s : ℂ))).restrictScalars ℝ
  have hu : φ (U ℂ) = (r : ℂ) := MvPolynomial.aeval_X (R := ℂ)
    (fun j : Bool => if j then (r : ℂ) else (s : ℂ)) true
  have hv : φ (V ℂ) = (s : ℂ) := MvPolynomial.aeval_X (R := ℂ)
    (fun j : Bool => if j then (r : ℂ) else (s : ℂ)) false
  have hker : I o r s 1 ℂ ≤ RingHom.ker φ.toRingHom := by
    rw [ker,hu,hv]
    refine ⟨?_,?_,by simp, by simp⟩
    · simpa only [F, Algebra.algebraMap_self_apply, map_sub, map_add, map_mul, map_pow,
        map_zero] using! congrArg (algebraMap ℝ ℂ) hf
    · simpa only [G, Algebra.algebraMap_self_apply, map_sub, map_add, map_mul, map_pow,
        map_zero] using! congrArg (algebraMap ℝ ℂ) hg
  let ψ := Ideal.Quotient.liftₐ _ φ (fun _ h => hker h)
  have : Nontrivial (Cut o r s 1 ℂ) :=
    ⟨0,1,fun e => zero_ne_one (by simpa using congrArg ψ e : (0:ℂ) = 1)⟩
  let := finite_cut o r s 1 ℂ
  obtain ⟨M,hM⟩ := stabilizes o ho.1 ho.2.1 ho.2.2.1 r s
  rw [← hM (M+1) (by omega)]
  exact le_trans (show 1 ≤ Module.finrank ℂ (Cut o r s 1 ℂ) from Module.finrank_pos)
    (monotone_length o r s (by omega))

theorem points_of_length {o : Orbit} (ho : Physical o) {d : ℕ} (bound : Bound o d)
    {ι : Type} [Fintype ι] (r s : ι → ℝ) (hi : Function.Injective fun i => (r i,s i))
    (hf : ∀ i, F o (r i) (s i) = 0) (hg : ∀ i, G o (r i) (s i) = 0) :
    Fintype.card ι ≤ d := by
  have h := Finset.sum_le_sum (s := Finset.univ)
    (fun i _ => positive_at ho (hf i) (hg i))
  simpa using h.trans (bound ι r s hi hf hg)

def Chart (o : Orbit) : Prop :=
  ∃ u ∈ Set.Icc (0 : ℝ) 1, ∃ v ∈ Set.Icc (0 : ℝ) 1, ∃ σ : ℝ,
    (σ=1 ∨ σ= -1) ∧ o.b = Geometry.C u ∧
    o.d = Geometry.C u*Geometry.C v + σ*Geometry.S u*Geometry.S v ∧
    o.W = Geometry.C v - (1-o.a)*o.b*o.d

def AllLengths (d : ℕ) : Prop := ∀ o : Orbit, Physical o → Chart o → Bound o d

/-- Count distinct stationary pairs of points on the two actual parabolas. -/
def GeometricBound (d : ℕ) : Prop :=
  ∀ (p q : Geometry.Frame), Geometry.Obtuse p q → ∀ s t : ℝ, 0 < s → 0 < t →
    ∀ (ι : Type) [Fintype ι] (u v : ι → Geometry.Space),
    Function.Injective (fun i => (u i,v i)) →
    (∀ i, ∃ x y, Geometry.point p s x = u i ∧ Geometry.point q t y = v i ∧
      Geometry.stationary p q s t x y) → Fintype.card ι ≤ d

set_option maxHeartbeats 1500000 in
private theorem ordered {d : ℕ} (bound : AllLengths d)
    (p q : Geometry.Frame) (ho : Geometry.Obtuse p q) {s t : ℝ}
    (hs : 0 < s) (ht : 0 < t) (hle : t ≤ s)
    {ι : Type} [Fintype ι] (x y : ι → ℝ) (hi : Function.Injective fun i => (x i,y i))
    (h : ∀ i, Geometry.stationary p q s t (x i) (y i)) : Fintype.card ι ≤ d := by
  obtain ⟨a,n,j,b,z,W,_,_,_,ha,ha',hn,hn',hj,chart,T,iff⟩ :=
    Geometry.to_cubics ho hs ht hle
  let o : Orbit := ⟨a,n,j,b,z,W⟩
  have phys : Physical o := ⟨ha,ha',hn,hn',hj.1,hj.2⟩
  exact points_of_length phys (bound o phys chart)
    (fun i => (T (x i,y i)).1) (fun i => (T (x i,y i)).2)
    (fun _ _ he => hi (T.injective he))
    (fun i => ((iff (x i,y i)).mp (h i)).1) (fun i => ((iff (x i,y i)).mp (h i)).2)

theorem geometric {d : ℕ} (bound : AllLengths d) : GeometricBound d := by
  intro p q ho s t hs ht ι _ u v inj real
  choose x y hx hy hxy using real
  have h : Function.Injective fun i => (x i,y i) := by
    intro i j e
    obtain ⟨e₁,e₂⟩ := Prod.mk.inj e
    apply inj
    dsimp only
    rw [← hx i, ← hx j, ← hy i, ← hy j,e₁,e₂]
  rcases le_total t s with hle | hle
  · exact ordered bound p q ho hs ht hle x y h hxy
  · have ho' : Geometry.Obtuse q p := by rwa [Geometry.Obtuse,Geometry.symm]
    exact ordered bound q p ho' ht hs hle y x
      (fun _ _ e => h (Prod.ext (Prod.mk.inj e).2 (Prod.mk.inj e).1))
      (fun i => (Geometry.swap p q s t (x i) (y i)).mp (hxy i))

theorem nine_lengths : AllLengths 9 := by
  intro o phys _ ι _ r s inj _ _
  exact (sum_le o phys.1 phys.2.1 phys.2.2.1 0 r s inj).trans
    ((Polynomial.card_roots' _).trans (Slope.leading _ _ _ _ _ _ _).bound)

theorem nine_points : GeometricBound 9 := geometric nine_lengths

theorem five_of_checks (normal : NormalChecks) (corner : CornerChecks) (axis : AxisCheck) :
    AllLengths 5 ∧ GeometricBound 5 := by
  suffices h : AllLengths 5 from ⟨h,geometric h⟩
  rintro ⟨a,n,h,b,d,W⟩ phys ⟨u,hu,v,hv,σ,hs,hb,hd,hw⟩
  exact for_chart normal corner axis phys hu hv hs hb hd hw

#print axioms FivePairs.Domain.nine_points
#print axioms FivePairs.Domain.five_of_checks
end FivePairs.Domain
