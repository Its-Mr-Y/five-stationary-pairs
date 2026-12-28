module

public import Jet

/-! Exact Taylor expansion at a real root, evaluated in any commutative
real algebra, including the truncated complex intersection algebras. -/
@[expose] public section
noncomputable section

namespace FivePairs.Jet
open Collar
open LocalLength (Orbit F G)

def data (o : Orbit) := fromOrbit o.a o.n o.h o.b o.d o.W

def lin (o : Orbit) (w e t : Plane) :=
  (3*w 0^2 + o.a*w 1^2 + 2*o.h*o.n*o.d*w 1 + (1-o.a*o.h^2))*e 0*t 0 +
  (3*w 1^2 + o.a*w 0^2 + 2*o.n*o.b*w 0 + (o.h^2-o.a))*e 1*t 1 +
  (2*o.a*w 0*w 1 + 2*o.h*o.n*o.d*w 0 + 2*o.n*o.b*w 1 - 2*o.h*o.W)*(e 0*t 1+e 1*t 0)

def quad (o : Orbit) (w e t : Plane) :=
  3*w 0*e 0*t 0^2 + 3*w 1*e 1*t 1^2 +
  (o.a*w 0 + o.n*o.b)*(e 0*t 1^2 + 2*e 1*t 0*t 1) +
  (o.a*w 1 + o.h*o.n*o.d)*(e 1*t 0^2 + 2*e 0*t 0*t 1)

def lead (o : Orbit) (e t : Plane) :=
  e 0*(t 0^3 + o.a*t 0*t 1^2) + e 1*(t 1^3 + o.a*t 1*t 0^2)

def mixed (o : Orbit) (e t : Plane) :=
  3*(e 0^2*t 0^2 + e 1^2*t 1^2) +
  o.a*(e 0^2*t 1^2 + e 1^2*t 0^2 + 4*e 0*e 1*t 0*t 1)

private theorem dot (u v : Plane) : inner ℝ u v = u 0*v 0+u 1*v 1 := by
  simp [PiLp.inner_apply, mul_comm, Fin.sum_univ_succ]

private theorem norm_sq (w : Plane) : ‖w‖^2 = w 0^2 + w 1^2 := by
  rw [← real_inner_self_eq_norm_sq, dot]
  ring

theorem lin_eq (o : Orbit) (w e t : Plane) :
    lin o w e t = inner ℝ ((data o).hess w e) t := by
  simp only [Data.hess, dot, norm_sq]
  simp [lin,data,fromOrbit,T,M,cross]
  ring

theorem quad_eq (o : Orbit) (w e t : Plane) :
    quad o w e t = (data o).thirdHalf w e t := by
  simp only [Data.thirdHalf, dot, norm_sq]
  simp [quad,data,fromOrbit,M]
  ring

theorem lead_eq (o : Orbit) (t : Plane) : 6 * lead o t t = (data o).fourth t := by
  simp only [Data.fourth, norm_sq, lead, data, fromOrbit]
  ring

variable {B : Type} [CommRing B] [Algebra ℝ B]
local notation "ι" => algebraMap ℝ B

def shift (w e t : Plane) (u v : B) (i : Fin 2) :=
  ι (w i) + ι (e i)*u + ι (t i)*v

def jetP (o : Orbit) (w e t : Plane) (u v : B) :=
  u*ι (lin o w e e) + v*ι (lin o w e t) +
    u^2*ι (quad o w e e) + u*v*ι (2*quad o w t e) + v^2*ι (quad o w e t) +
    u^3*ι (lead o e e) + u^2*v*ι (3*lead o t e) + u*v^2*ι (mixed o e t) + v^3*ι (lead o e t)

set_option maxHeartbeats 1600000 in
theorem jetP_eq (o : Orbit) (w e t : Plane) (u v : B) :
    ι (e 0)*F o (shift w e t u v 0) (shift w e t u v 1) +
      ι (e 1)*G o (shift w e t u v 0) (shift w e t u v 1) =
    ι (e 0)*ι (F o (w 0) (w 1)) + ι (e 1)*ι (G o (w 0) (w 1)) + jetP o w e t u v := by
  simp [shift,F,G,jetP,lin,quad,lead,mixed,map_ofNat]
  ring

theorem jetP_zero (o : Orbit) (w e t : Plane) (u v : B)
    (hf : F o (w 0) (w 1) = 0) (hg : G o (w 0) (w 1) = 0)
    (hf' : F o (shift w e t u v 0) (shift w e t u v 1) = 0)
    (hg' : G o (shift w e t u v 0) (shift w e t u v 1) = 0) :
    jetP o w e t u v = 0 ∧ jetP o w t e v u = 0 := by
  have sw : shift w t e v u = shift w e t u v := by
    funext i
    simp [shift,add_right_comm]
  have h₁ := jetP_eq o w e t u v
  have h₂ := jetP_eq o w t e v u
  rw [sw] at h₂
  simp [hf,hg,hf',hg'] at h₁ h₂
  exact ⟨h₁.symm,h₂.symm⟩

theorem jet_order (o : Orbit) (w e t : Plane) {u v : B}
    (hu : IsNilpotent u) (hv : IsNilpotent v)
    (he : jetP o w e t u v = 0) (ht : jetP o w t e v u = 0)
    (ha : 0 < inner ℝ ((data o).hess w e) e)
    (ho : inner ℝ ((data o).hess w e) t = 0)
    (h4 : 12*((data o).thirdHalf w e t)^2 <
      (data o).fourth t * inner ℝ ((data o).hess w e) e) :
    u = ι (-quad o w e t / lin o w e e)*v^2 ∧ v^((data o).order w t) = 0 := by
  rw [← lin_eq] at ha ho
  rw [← quad_eq, ← lead_eq, ← lin_eq] at h4
  have hz : lin o w t e = 0 := by
    unfold lin at ho ⊢
    linear_combination ho
  have hh : 2*quad o w e t ^ 2 < lead o t t * lin o w e e := by linarith only [h4]
  unfold jetP at he ht
  rw [ho,map_zero] at he
  rw [hz,map_zero] at ht
  obtain ⟨hu',h1,h2,h3⟩ := jet (l := lin o w t t) (m := quad o w t t) ha hh hu hv
    (ι (quad o w e e) + u*ι (lead o e e) + v*ι (3*lead o t e))
    (ι (2*quad o w t e) + v*ι (mixed o e t)) (ι (lead o e t))
    (ι (quad o w t e) + v*ι (mixed o t e) + u*ι (lead o t e))
    (ι (3*lead o e t)) (by linear_combination he) (by linear_combination ht)
  refine ⟨hu',?_⟩
  unfold Data.order
  rw [← lin_eq,← quad_eq]
  split
  · split
    · exact h3
    · apply h2 <;> assumption
  · rw [pow_one]; apply h1; assumption

#print axioms FivePairs.Jet.jet_order
end FivePairs.Jet
