module

public import Bridge

/-! An algebra of germs with its two coordinates centered at the point.
The first property is first-order Taylor division with variable remainder.
The second states that an element with constant term one is invertible.
Both properties descend to any quotient. -/
@[expose] public section
noncomputable section
namespace FivePairs

structure LocalModel {A : Type} [CommRing A] [Algebra ℂ A] (u v : A) : Prop where
  split : ∀ z : A, ∃ (c : ℂ) (p q : A), z = algebraMap ℂ A c + u*p + v*q
  unit : ∀ p q : A, IsUnit (1 + u*p + v*q)

end FivePairs
