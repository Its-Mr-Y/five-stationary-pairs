module

public import Scan
public import FaceInputs

@[expose] public section
namespace FivePairs.Scan
open Cover Domain FaceInputs

def testZero (sg : ℤ) (j : ℕ) (b : Box) : Bool :=
  (CornerEval.enclose (vars sg j b) (sqrtRadius j b)).check

set_option maxRecDepth 8192
set_option maxHeartbeats 15000000

/- Split long arithmetic evaluations into small independent kernel proofs. -/

private theorem face0_0 : check (testZero (-1) 0)
    ((pick 0 unitBox corner0).take 8) = true := by decide +kernel

private theorem face0_8 : check (testZero (-1) 0)
    (((pick 0 unitBox corner0).drop 8).take 8) = true := by decide +kernel

private theorem face0_16 : check (testZero (-1) 0)
    ((((pick 0 unitBox corner0).drop 8).drop 8).take 8) = true := by decide +kernel

private theorem face0_24 : check (testZero (-1) 0)
    (((((pick 0 unitBox corner0).drop 8).drop 8).drop 8).take 8) = true := by decide +kernel

private theorem face0_32 : check (testZero (-1) 0)
    ((((((pick 0 unitBox corner0).drop 8).drop 8).drop 8).drop 8).take 8) = true := by decide +kernel

private theorem face0_last : check (testZero (-1) 0)
    ((((((pick 0 unitBox corner0).drop 8).drop 8).drop 8).drop 8).drop 8) = true := by decide +kernel

theorem face0 : check (testZero (-1) 0) (pick 0 unitBox corner0) = true := by
  apply batch 8 face0_0
  apply batch 8 face0_8
  apply batch 8 face0_16
  apply batch 8 face0_24
  apply batch 8 face0_32
  exact face0_last

private theorem face1_0 : check (testZero (-1) 1)
    ((pick 0 unitBox corner1).take 8) = true := by decide +kernel

private theorem face1_8 : check (testZero (-1) 1)
    (((pick 0 unitBox corner1).drop 8).take 8) = true := by decide +kernel

private theorem face1_16 : check (testZero (-1) 1)
    ((((pick 0 unitBox corner1).drop 8).drop 8).take 8) = true := by decide +kernel

private theorem face1_24 : check (testZero (-1) 1)
    (((((pick 0 unitBox corner1).drop 8).drop 8).drop 8).take 8) = true := by decide +kernel

private theorem face1_last : check (testZero (-1) 1)
    (((((pick 0 unitBox corner1).drop 8).drop 8).drop 8).drop 8) = true := by decide +kernel

theorem face1 : check (testZero (-1) 1) (pick 0 unitBox corner1) = true := by
  apply batch 8 face1_0
  apply batch 8 face1_8
  apply batch 8 face1_16
  apply batch 8 face1_24
  exact face1_last

private theorem face2_last : check (testZero (-1) 2)
    (pick 0 unitBox corner2) = true := by decide +kernel

theorem face2 : check (testZero (-1) 2) (pick 0 unitBox corner2) = true := by
  exact face2_last

private theorem face4_0 : check (testZero (1) 0)
    ((pick 0 unitBox corner4).take 8) = true := by decide +kernel

private theorem face4_8 : check (testZero (1) 0)
    (((pick 0 unitBox corner4).drop 8).take 8) = true := by decide +kernel

private theorem face4_16 : check (testZero (1) 0)
    ((((pick 0 unitBox corner4).drop 8).drop 8).take 8) = true := by decide +kernel

private theorem face4_24 : check (testZero (1) 0)
    (((((pick 0 unitBox corner4).drop 8).drop 8).drop 8).take 8) = true := by decide +kernel

private theorem face4_32 : check (testZero (1) 0)
    ((((((pick 0 unitBox corner4).drop 8).drop 8).drop 8).drop 8).take 8) = true := by decide +kernel

private theorem face4_40 : check (testZero (1) 0)
    (((((((pick 0 unitBox corner4).drop 8).drop 8).drop 8).drop 8).drop 8).take 8) = true := by decide +kernel

private theorem face4_last : check (testZero (1) 0)
    (((((((pick 0 unitBox corner4).drop 8).drop 8).drop 8).drop 8).drop 8).drop 8) = true := by decide +kernel

theorem face4 : check (testZero (1) 0) (pick 0 unitBox corner4) = true := by
  apply batch 8 face4_0
  apply batch 8 face4_8
  apply batch 8 face4_16
  apply batch 8 face4_24
  apply batch 8 face4_32
  apply batch 8 face4_40
  exact face4_last

private theorem face5_0 : check (testZero (1) 1)
    ((pick 0 unitBox corner5).take 8) = true := by decide +kernel

private theorem face5_8 : check (testZero (1) 1)
    (((pick 0 unitBox corner5).drop 8).take 8) = true := by decide +kernel

private theorem face5_16 : check (testZero (1) 1)
    ((((pick 0 unitBox corner5).drop 8).drop 8).take 8) = true := by decide +kernel

private theorem face5_24 : check (testZero (1) 1)
    (((((pick 0 unitBox corner5).drop 8).drop 8).drop 8).take 8) = true := by decide +kernel

private theorem face5_32 : check (testZero (1) 1)
    ((((((pick 0 unitBox corner5).drop 8).drop 8).drop 8).drop 8).take 8) = true := by decide +kernel

private theorem face5_40 : check (testZero (1) 1)
    (((((((pick 0 unitBox corner5).drop 8).drop 8).drop 8).drop 8).drop 8).take 8) = true := by decide +kernel

private theorem face5_48 : check (testZero (1) 1)
    ((((((((pick 0 unitBox corner5).drop 8).drop 8).drop 8).drop 8).drop 8).drop 8).take 8) = true := by decide +kernel

private theorem face5_56 : check (testZero (1) 1)
    (((((((((pick 0 unitBox corner5).drop 8).drop 8).drop 8).drop 8).drop 8).drop 8).drop 8).take 8) = true := by decide +kernel

private theorem face5_64 : check (testZero (1) 1)
    ((((((((((pick 0 unitBox corner5).drop 8).drop 8).drop 8).drop 8).drop 8).drop 8).drop 8).drop 8).take 8) = true := by decide +kernel

private theorem face5_72 : check (testZero (1) 1)
    (((((((((((pick 0 unitBox corner5).drop 8).drop 8).drop 8).drop 8).drop 8).drop 8).drop 8).drop 8).drop 8).take 8) = true := by decide +kernel

private theorem face5_80 : check (testZero (1) 1)
    ((((((((((((pick 0 unitBox corner5).drop 8).drop 8).drop 8).drop 8).drop 8).drop 8).drop 8).drop 8).drop 8).drop 8).take 8) = true := by decide +kernel

private theorem face5_88 : check (testZero (1) 1)
    (((((((((((((pick 0 unitBox corner5).drop 8).drop 8).drop 8).drop 8).drop 8).drop 8).drop 8).drop 8).drop 8).drop 8).drop 8).take 8) = true := by decide +kernel

private theorem face5_96 : check (testZero (1) 1)
    ((((((((((((((pick 0 unitBox corner5).drop 8).drop 8).drop 8).drop 8).drop 8).drop 8).drop 8).drop 8).drop 8).drop 8).drop 8).drop 8).take 8) = true := by decide +kernel

private theorem face5_last : check (testZero (1) 1)
    ((((((((((((((pick 0 unitBox corner5).drop 8).drop 8).drop 8).drop 8).drop 8).drop 8).drop 8).drop 8).drop 8).drop 8).drop 8).drop 8).drop 8) = true := by decide +kernel

theorem face5 : check (testZero (1) 1) (pick 0 unitBox corner5) = true := by
  apply batch 8 face5_0
  apply batch 8 face5_8
  apply batch 8 face5_16
  apply batch 8 face5_24
  apply batch 8 face5_32
  apply batch 8 face5_40
  apply batch 8 face5_48
  apply batch 8 face5_56
  apply batch 8 face5_64
  apply batch 8 face5_72
  apply batch 8 face5_80
  apply batch 8 face5_88
  apply batch 8 face5_96
  exact face5_last

private theorem face6_last : check (testZero (1) 2)
    (pick 0 unitBox corner6) = true := by decide +kernel

theorem face6 : check (testZero (1) 2) (pick 0 unitBox corner6) = true := by
  exact face6_last

end FivePairs.Scan
