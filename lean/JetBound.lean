module

public import JetExpansion
public import JetDimension
public import Domain

/-! Connect the complex local length to the real directional derivative test. -/

@[expose] public section
noncomputable section
namespace FivePairs.Jet
open Collar
open LocalLength (Orbit F G Cut x y)

theorem length_order (o : Orbit) (ho : Domain.Physical o) (w e t : Plane)
    (hf : F o (w 0) (w 1) = 0) (hg : G o (w 0) (w 1) = 0)
    (det : e 0*t 1-e 1*t 0 = 1) (ha : 0 < inner ℝ ((data o).hess w e) e)
    (hz : inner ℝ ((data o).hess w e) t = 0)
    (hp : 12*((data o).thirdHalf w e t)^2 <
      (data o).fourth t * inner ℝ ((data o).hess w e) e) :
    LocalLength.lengthAt o (w 0) (w 1) ≤ (data o).order w t := by
  apply LocalLength.length_le ho.1 ho.2.1 ho.2.2.1
  · unfold Data.order
    split_ifs <;> decide
  intro N
  let R := Cut o (w 0) (w 1) N ℂ
  let φ := algebraMap ℝ R
  let X := x o (w 0) (w 1) N ℂ
  let Y := y o (w 0) (w 1) N ℂ
  let U := X - φ (w 0)
  let V := Y - φ (w 1)
  let u := φ (t 1)*U - φ (t 0)*V
  let v := φ (e 0)*V - φ (e 1)*U
  obtain ⟨hF,hG,hX,hY⟩ := LocalLength.cut_solution o (w 0) (w 1) N ℂ
  have hU : IsNilpotent U := ⟨N,hX⟩
  have hV : IsNilpotent V := ⟨N,hY⟩
  have hu : IsNilpotent u := (Commute.all _ _).isNilpotent_sub
    ((Commute.all _ _).isNilpotent_mul_left hU) ((Commute.all _ _).isNilpotent_mul_left hV)
  have hv : IsNilpotent v := (Commute.all _ _).isNilpotent_sub
    ((Commute.all _ _).isNilpotent_mul_left hV) ((Commute.all _ _).isNilpotent_mul_left hU)
  have hdet := congrArg φ det
  rw [map_sub,map_mul,map_mul,map_one] at hdet
  have ex : shift w e t u v 0 = X := by
    change φ (w 0) + φ (e 0)*u + φ (t 0)*v = X
    unfold u v U V
    linear_combination (X-φ (w 0))*hdet
  have ey : shift w e t u v 1 = Y := by
    change φ (w 1) + φ (e 1)*u + φ (t 1)*v = Y
    unfold u v U V
    linear_combination (Y-φ (w 1))*hdet
  obtain ⟨he,ht⟩ := jetP_zero o w e t u v hf hg (by rw [ex,ey]; exact hF)
    (by rw [ex,ey]; exact hG)
  obtain ⟨heq,hm⟩ := jet_order o w e t hu hv he ht ha hz hp
  let c := -quad o w e t / lin o w e e
  refine ⟨v,hm,t 0,e 0*c,t 1,e 1*c,?_,?_⟩
  · change X = _
    rw [← ex, shift, heq, map_mul]
    unfold c
    ring
  · change Y = _
    rw [← ey, shift, heq, map_mul]
    unfold c
    ring

theorem of_graph (o : Orbit) (ho : Domain.Physical o)
    (bound : (data o).OrderBound) : Domain.Bound o 3 := by
  intro ι _ r s inj hf hg
  let w : ι → Plane := fun i => !₂[r i,s i]
  have hi : Function.Injective w := by
    intro i j he
    exact inj (Prod.ext (congrArg (fun u : Plane => u 0) he)
      (congrArg (fun u : Plane => u 1) he))
  have hgrad (i : ι) : (data o).grad (w i) = 0 := by
    unfold data w
    rw [fromOrbit_grad, ← LocalLength.realF o, ← LocalLength.realG o, hf i, hg i]
    ext j
    fin_cases j <;> simp
  obtain ⟨e,t,_,hh,hsum⟩ := bound w hi hgrad
  refine le_trans (Finset.sum_le_sum ?_) hsum
  intro i _
  obtain ⟨hd,ha,hz,hp⟩ := hh i
  exact length_order o ho (w i) e (t i) (hf i) (hg i) hd ha hz hp

theorem axis_reduction (all_graphs : ∀ P : Data, P.Good → P.OrderBound) :
    Domain.AxisCheck := by
  intro σ hs p hp phys near
  apply of_graph _ phys
  apply all_graphs
  apply fromOrbit_good
  · change 1-0.00001 ≤ p 0
    linarith only [near]
  · exact phys.2.1
  · exact phys.2.2.1
  · exact phys.2.2.2.1
  · exact phys.2.2.2.2.1
  · exact phys.2.2.2.2.2
  · exact sub_nonneg.mp ((Geometry.circle (p 2)) ▸ sq_nonneg (Geometry.S (p 2)))
  · have hpos : 0 ≤ Geometry.S (p 2) := by
      have h := (hp 2).1
      norm_num [Cover.unitBox, Cover.scale] at h
      unfold Geometry.S
      positivity
    have hh : Real.sqrt (1-Geometry.C (p 2)^2) = Geometry.S (p 2) := by
      rw [← Geometry.circle, Real.sqrt_sq hpos]
    simp only [Domain.regular,Domain.chart,hh]
    have h1 := Geometry.circle (p 2)
    have h2 := Geometry.circle (p 3)
    have hs2 : σ^2=1 := by rcases hs with rfl | rfl <;> norm_num
    have he : (Geometry.C (p 2)*Geometry.C (p 3)+σ*Geometry.S (p 2)*Geometry.S (p 3))^2+
        (Geometry.S (p 2)*Geometry.C (p 3)-σ*Geometry.C (p 2)*Geometry.S (p 3))^2 =
        (Geometry.C (p 2)^2+Geometry.S (p 2)^2)*(Geometry.C (p 3)^2+σ^2*Geometry.S (p 3)^2) := by ring
    rw [hs2,h1,h2] at he
    linarith only [he,sq_nonneg (Geometry.S (p 2)*Geometry.C (p 3)-σ*Geometry.C (p 2)*Geometry.S (p 3))]
  · simp only [Domain.regular,Domain.chart]
    have h1 := Geometry.circle (p 2)
    have h2 := Geometry.circle (p 3)
    have hsqrt := Real.sq_sqrt (show 0 ≤ 1-Geometry.C (p 2)^2 by rw [← h1]; positivity)
    let x := Geometry.C (p 2)
    let y := Geometry.C (p 3)
    have hs2 : σ^2=1 := by rcases hs with rfl | rfl <;> norm_num
    let z := σ*Real.sqrt (1-x^2)*Geometry.S (p 3)
    have he : z^2 = (1-x^2)*(1-y^2) := by
      unfold z x y
      rw [mul_pow, mul_pow, hs2, one_mul, hsqrt, h2]
    change (y-(1-p 0)*x*(x*y+z)-p 0*x*(x*y+z))^2 =
      (1-x^2)*(1-(x*y+z)^2)
    linear_combination he

#print axioms FivePairs.Jet.of_graph
#print axioms FivePairs.Jet.axis_reduction
end FivePairs.Jet
