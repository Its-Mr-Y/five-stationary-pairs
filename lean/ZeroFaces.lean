module

public import CheckZero

/-! Every slope-zero leaf on the six remaining corner faces is certified.
The mixed-slope theorem retains all obligations at other indices. -/

@[expose] public section
namespace FivePairs.Scan
open Cover Domain

theorem discharge {sg : ℤ} {j : ℕ} {t : Plan}
    (h : check (testZero sg j) (pick 0 unitBox t) = true)
    (rest : t.AtLeaves (other sg j) unitBox) :
    t.AtLeaves (Test (face sg j) true) unitBox :=
  checked (fun _ hc => FaceInputs.test_zero hc) h rest

theorem faces (remaining : Nonzero) : Results.OtherFaces := by
  obtain ⟨h₀,h₁,h₂,h₄,h₅,h₆⟩ := remaining
  refine ⟨?_,?_,?_,?_,?_,?_⟩
  · simpa using discharge face0 (by simpa only [Int.cast_neg,Int.cast_one] using h₀)
  · simpa using discharge face1 (by simpa only [Int.cast_neg,Int.cast_one] using h₁)
  · simpa using discharge face2 (by simpa only [Int.cast_neg,Int.cast_one] using h₂)
  · simpa using discharge face4 (by simpa only [Int.cast_one] using h₄)
  · simpa using discharge face5 (by simpa only [Int.cast_one] using h₅)
  · simpa using discharge face6 (by simpa only [Int.cast_one] using h₆)

theorem five_if_remaining (ordinary : Ordinary.Remaining) (corner : Nonzero) :
    AllLengths 5 ∧ GeometricBound 5 :=
  Results.five_if_remaining ordinary (faces corner)

#print axioms FivePairs.Scan.faces
#check FivePairs.Scan.five_if_remaining
#print axioms FivePairs.Scan.five_if_remaining

end FivePairs.Scan
