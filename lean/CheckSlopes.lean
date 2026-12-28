module

public import CornerTables

/-! The kernel checks all remaining occurrences of slopes +1 and ±2.
The outstanding rescaled tests have slopes −1, +1/2 or −1/2. -/

@[expose] public section
namespace FivePairs.CornerTables
open Cover Domain
set_option maxRecDepth 12288
set_option maxHeartbeats 18000000

private theorem last0 :
    (takeSmall unitBox corner0).all (test (-1) 0) = true := by decide +kernel

theorem pass0 : (takeSmall unitBox corner0).all (test (-1) 0) = true := by
  exact last0

private theorem sub1_0 :
    ((takeSmall unitBox corner1).take 4).all (test (-1) 1) = true := by decide +kernel

private theorem sub1_4 :
    (((takeSmall unitBox corner1).drop 4).take 4).all (test (-1) 1) = true := by decide +kernel

private theorem sub1_8 :
    ((((takeSmall unitBox corner1).drop 4).drop 4).take 4).all (test (-1) 1) = true := by decide +kernel

private theorem sub1_12 :
    (((((takeSmall unitBox corner1).drop 4).drop 4).drop 4).take 4).all (test (-1) 1) = true := by decide +kernel

private theorem sub1_16 :
    ((((((takeSmall unitBox corner1).drop 4).drop 4).drop 4).drop 4).take 4).all (test (-1) 1) = true := by decide +kernel

private theorem last1 :
    ((((((takeSmall unitBox corner1).drop 4).drop 4).drop 4).drop 4).drop 4).all (test (-1) 1) = true := by decide +kernel

theorem pass1 : (takeSmall unitBox corner1).all (test (-1) 1) = true := by
  apply batch 4 sub1_0
  apply batch 4 sub1_4
  apply batch 4 sub1_8
  apply batch 4 sub1_12
  apply batch 4 sub1_16
  exact last1

private theorem last2 :
    (takeSmall unitBox corner2).all (test (-1) 2) = true := by decide +kernel

theorem pass2 : (takeSmall unitBox corner2).all (test (-1) 2) = true := by
  exact last2

private theorem last4 :
    (takeSmall unitBox corner4).all (test (1) 0) = true := by decide +kernel

theorem pass4 : (takeSmall unitBox corner4).all (test (1) 0) = true := by
  exact last4

private theorem sub5_0 :
    ((takeSmall unitBox corner5).take 4).all (test (1) 1) = true := by decide +kernel

private theorem last5 :
    ((takeSmall unitBox corner5).drop 4).all (test (1) 1) = true := by decide +kernel

theorem pass5 : (takeSmall unitBox corner5).all (test (1) 1) = true := by
  apply batch 4 sub5_0
  exact last5

private theorem last6 :
    (takeSmall unitBox corner6).all (test (1) 2) = true := by decide +kernel

theorem pass6 : (takeSmall unitBox corner6).all (test (1) 2) = true := by
  exact last6

theorem corner (h : Remaining) : CornerChecks := by
  obtain ⟨h₀,h₁,h₂,h₄,h₅,h₆⟩ := h
  suffices h' : Scan.Nonzero from by
    obtain ⟨p,q,r,s,t,u⟩ := Scan.faces h'
    exact ⟨p,q,r,CornerEval.corner3_verified,s,t,u,CornerEval.corner7_verified⟩
  refine ⟨?_,?_,?_,?_,?_,?_⟩
  · simpa only [Int.cast_neg, Int.cast_one] using restore corner0 unitBox pass0
      (by simpa only [Int.cast_neg, Int.cast_one] using h₀)
  · simpa only [Int.cast_neg, Int.cast_one] using restore corner1 unitBox pass1
      (by simpa only [Int.cast_neg, Int.cast_one] using h₁)
  · simpa only [Int.cast_neg, Int.cast_one] using restore corner2 unitBox pass2
      (by simpa only [Int.cast_neg, Int.cast_one] using h₂)
  · simpa only [Int.cast_neg, Int.cast_one] using restore corner4 unitBox pass4
      (by simpa only [Int.cast_neg, Int.cast_one] using h₄)
  · simpa only [Int.cast_neg, Int.cast_one] using restore corner5 unitBox pass5
      (by simpa only [Int.cast_neg, Int.cast_one] using h₅)
  · simpa only [Int.cast_neg, Int.cast_one] using restore corner6 unitBox pass6
      (by simpa only [Int.cast_neg, Int.cast_one] using h₆)

theorem five_if_remaining (ordinary : Ordinary.Remaining) (rescaled : Remaining) :
    AllLengths 5 ∧ GeometricBound 5 :=
  NearOpposition.five_of_signs (Ordinary.restore ordinary) (corner rescaled)

#print axioms FivePairs.CornerTables.corner
#check FivePairs.CornerTables.five_if_remaining
#print axioms FivePairs.CornerTables.five_if_remaining
end FivePairs.CornerTables
