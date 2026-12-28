module

public import JetBound
public import CollarRolle
public import Bridge
public import Axial

/-! The near-opposition bound, including the complex local counts, without
assuming any subdivision data or interval arithmetic. -/

@[expose] public section
noncomputable section
namespace FivePairs.NearOpposition
open Domain LocalLength Geometry

theorem axis : AxisCheck :=
  Jet.axis_reduction (fun _ g => Collar.Data.order_bound g)

/-- The bound counts complex local lengths at all real stationary pairs.
The angular requirement is 1 + cos(θ) ≤ 1/100000. -/
theorem three_lengths (o : Orbit) (h : Physical o)
    (ha : 99999/100000 ≤ o.a) (hb : o.b^2 ≤ 1) (hd : o.d^2 ≤ 1)
    (hw : (o.W-o.a*o.b*o.d)^2 = (1-o.b^2)*(1-o.d^2)) :
    Bound o 3 := by
  apply Jet.of_graph o h
  apply Collar.Data.order_bound
  apply Collar.fromOrbit_good (by linarith only [ha]) h.2.1 h.2.2.1 h.2.2.2.1
    h.2.2.2.2.1 h.2.2.2.2.2 hb hd hw

theorem ordered {p q : Frame} (ho : Obtuse p q) (ha : dot p.u q.u ≤ -1+1/100000)
    {s t : ℝ} (hs : 0 < s) (ht : 0 < t) (hle : t ≤ s)
    {ι : Type} [Fintype ι] (r z : ι → ℝ) (hi : Function.Injective fun i => (r i,z i))
    (h : ∀ i, stationary p q s t (r i) (z i)) : Fintype.card ι ≤ 3 := by
  obtain ⟨ha₀,ha₁,hn₀,hn₂⟩ := angle_bounds ho
  obtain ⟨hu,hb,hd,hw⟩ := coeffs ho
  obtain ⟨hb',hd',hw'⟩ := orientation hu hb hd hw hn₀ hn₂
  let o : Orbit := ⟨angle p q,normal p q,t/s,bCoeff p q,dCoeff p q,wCoeff p q⟩
  have phys : Physical o :=
    ⟨ha₀,ha₁,hn₀,hn₂,div_pos ht hs,(div_le_one hs).mpr hle⟩
  have hn : 99999/100000 ≤ o.a := by change 99999/100000 ≤ angle p q; linarith
  have he (i : ι) := (stationary_iff ho (t/s) (r i/s) (z i/s)).mp
    (((normalize p q hs ht hle (r i) (z i)).2).mp (h i))
  refine points_of_length phys (three_lengths o phys hn hb' hd' hw')
    (fun i => r i/s) (fun i => z i/s) ?_ (fun i => (he i).1) (fun i => (he i).2)
  intro i j hij
  exact hi (Prod.ext ((div_left_inj₀ hs.ne').mp (Prod.mk.inj hij).1)
    ((div_left_inj₀ hs.ne').mp (Prod.mk.inj hij).2))

/-- Upper bound for distinct pairs of points on two parabolas, arbitrary
positive scales in either order, with no orientation restriction. -/
theorem three_points (p q : Frame) (ho : Obtuse p q) (ha : dot p.u q.u ≤ -1+1/100000)
    (s t : ℝ) (hs : 0 < s) (ht : 0 < t) (ι : Type) [Fintype ι] (u v : ι → Space)
    (hinj : Function.Injective fun i => (u i,v i))
    (real : ∀ i, ∃ x y, point p s x = u i ∧ point q t y = v i ∧ stationary p q s t x y) :
    Fintype.card ι ≤ 3 := by
  choose x y hx hy hxy using real
  have h : Function.Injective fun i => (x i,y i) := by
    intro i j e
    obtain ⟨e₁,e₂⟩ := Prod.mk.inj e
    apply hinj
    dsimp only
    rw [← hx i, ← hx j, ← hy i, ← hy j,e₁,e₂]
  rcases le_total t s with hle | hle
  · exact ordered ho ha hs ht hle x y h hxy
  · have ho' : Obtuse q p := by rwa [Obtuse,Geometry.symm]
    have ha' : dot q.u p.u ≤ -1+1/100000 := by rwa [Geometry.symm]
    exact ordered ho' ha' ht hs hle y x
      (fun _ _ e => h (Prod.ext (Prod.mk.inj e).2 (Prod.mk.inj e).1))
      (fun i => (swap p q s t (x i) (y i)).mp (hxy i))

/-- The only remaining hypotheses in the general upper bound are now
the two sets of polynomial sign tests associated to the recorded trees. -/
theorem five_of_signs (ordinary : NormalChecks) (rescaled : CornerChecks) :
    AllLengths 5 ∧ GeometricBound 5 :=
  five_of_checks ordinary rescaled axis

#print axioms FivePairs.NearOpposition.axis
#print axioms FivePairs.NearOpposition.three_lengths
#print axioms FivePairs.NearOpposition.three_points
#print axioms FivePairs.NearOpposition.five_of_signs
end FivePairs.NearOpposition
