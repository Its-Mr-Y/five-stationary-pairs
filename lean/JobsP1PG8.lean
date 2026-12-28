module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP1PB140 := ((((((Job.root (roots false) 1 true ordinary0).child true).child true).child true).child true).child false).child false
private theorem pP1Pz14X111100 : Done 16 1 xcheckJobP1PB140 := ⟨by decide +kernel⟩
private def xcheckJobP1PB141 := ((((((Job.root (roots false) 1 true ordinary0).child true).child true).child true).child true).child false).child true
private def xpP1Pz14X1111010 := xcheckJobP1PB141.child false
private theorem pP1Pz14X1111010 : Done 16 1 xpP1Pz14X1111010 := ⟨by decide +kernel⟩
private def xpP1Pz14X1111011 := xcheckJobP1PB141.child true
private def xpP1Pz14X11110110 := xpP1Pz14X1111011.child false
private theorem pP1Pz14X11110110 : Done 16 1 xpP1Pz14X11110110 := ⟨by decide +kernel⟩
private def xpP1Pz14X11110111 := xpP1Pz14X1111011.child true
private def xpP1Pz14X111101110 := xpP1Pz14X11110111.child false
private theorem pP1Pz14X111101110 : Done 16 1 xpP1Pz14X111101110 := ⟨by decide +kernel⟩
private def xpP1Pz14X111101111 := xpP1Pz14X11110111.child true
private def xpP1Pz14X1111011110 := xpP1Pz14X111101111.child false
private def xpP1Pz14X11110111100 := xpP1Pz14X1111011110.child false
private theorem pP1Pz14X11110111100 : Done 16 1 xpP1Pz14X11110111100 := ⟨by decide +kernel⟩
private def xpP1Pz14X11110111101 := xpP1Pz14X1111011110.child true
private def xpP1Pz14X111101111010 := xpP1Pz14X11110111101.child false
private theorem pP1Pz14X111101111010 : Done 16 1 xpP1Pz14X111101111010 := ⟨by decide +kernel⟩
private def xpP1Pz14X111101111011 := xpP1Pz14X11110111101.child true
private theorem pP1Pz14X111101111011 : Done 16 1 xpP1Pz14X111101111011 := ⟨by decide +kernel⟩
private theorem pP1Pz14X11110111101 : Done 16 1 xpP1Pz14X11110111101 :=
  Done.join (x := xpP1Pz14X11110111101) (by decide +kernel) pP1Pz14X111101111010 pP1Pz14X111101111011
private theorem pP1Pz14X1111011110 : Done 16 1 xpP1Pz14X1111011110 :=
  Done.join (x := xpP1Pz14X1111011110) (by decide +kernel) pP1Pz14X11110111100 pP1Pz14X11110111101
private def xpP1Pz14X1111011111 := xpP1Pz14X111101111.child true
private theorem pP1Pz14X1111011111 : Done 16 1 xpP1Pz14X1111011111 := ⟨by decide +kernel⟩
private theorem pP1Pz14X111101111 : Done 16 1 xpP1Pz14X111101111 :=
  Done.join (x := xpP1Pz14X111101111) (by decide +kernel) pP1Pz14X1111011110 pP1Pz14X1111011111
private theorem pP1Pz14X11110111 : Done 16 1 xpP1Pz14X11110111 :=
  Done.join (x := xpP1Pz14X11110111) (by decide +kernel) pP1Pz14X111101110 pP1Pz14X111101111
private theorem pP1Pz14X1111011 : Done 16 1 xpP1Pz14X1111011 :=
  Done.join (x := xpP1Pz14X1111011) (by decide +kernel) pP1Pz14X11110110 pP1Pz14X11110111
private theorem pP1Pz14X111101 : Done 16 1 xcheckJobP1PB141 :=
  Done.join (x := xcheckJobP1PB141) (by decide +kernel) pP1Pz14X1111010 pP1Pz14X1111011
theorem checkJobP1PB14 : Done 16 1 ((((((Job.root (roots false) 1 true ordinary0).child true).child true).child true).child true).child false) :=
  Done.join (x := ((((((Job.root (roots false) 1 true ordinary0).child true).child true).child true).child true).child false)) (by decide +kernel) pP1Pz14X111100 pP1Pz14X111101

#print axioms FivePairs.ChartData.checkJobP1PB14

theorem checkJobP1PB15 : Done 16 1 (((((((Job.root (roots false) 1 true ordinary0).child true).child true).child true).child true).child true).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobP1PB15

theorem checkJobP1PB16 : Done 16 1 ((((((((Job.root (roots false) 1 true ordinary0).child true).child true).child true).child true).child true).child true).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobP1PB16

theorem checkJobP1PB17 : Done 16 1 (((((((((Job.root (roots false) 1 true ordinary0).child true).child true).child true).child true).child true).child true).child true).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobP1PB17

theorem checkJobP1PB18 : Done 16 1 ((((((((((Job.root (roots false) 1 true ordinary0).child true).child true).child true).child true).child true).child true).child true).child true).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobP1PB18

theorem checkJobP1PB19 : Done 16 1 ((((((((((((Job.root (roots false) 1 true ordinary0).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobP1PB19

theorem checkJobP1PB20 : Done 16 1 (((((((((((((Job.root (roots false) 1 true ordinary0).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child true).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobP1PB20

theorem checkJobP1PB21 : Done 16 1 (((((((((((((((((Job.root (roots false) 1 true ordinary0).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobP1PB21

private def xcheckJobP1PB220 := ((((((((((((((((((Job.root (roots false) 1 true ordinary0).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child false).child false
private theorem pP1Pz22X111111111011111100 : Done 16 1 xcheckJobP1PB220 := ⟨by decide +kernel⟩
private def xcheckJobP1PB221 := ((((((((((((((((((Job.root (roots false) 1 true ordinary0).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child false).child true
private def xpP1Pz22X1111111110111111010 := xcheckJobP1PB221.child false
private theorem pP1Pz22X1111111110111111010 : Done 16 1 xpP1Pz22X1111111110111111010 := ⟨by decide +kernel⟩
private def xpP1Pz22X1111111110111111011 := xcheckJobP1PB221.child true
private theorem pP1Pz22X1111111110111111011 : Done 16 1 xpP1Pz22X1111111110111111011 := ⟨by decide +kernel⟩
private theorem pP1Pz22X111111111011111101 : Done 16 1 xcheckJobP1PB221 :=
  Done.join (x := xcheckJobP1PB221) (by decide +kernel) pP1Pz22X1111111110111111010 pP1Pz22X1111111110111111011
theorem checkJobP1PB22 : Done 16 1 ((((((((((((((((((Job.root (roots false) 1 true ordinary0).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child false) :=
  Done.join (x := ((((((((((((((((((Job.root (roots false) 1 true ordinary0).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child false)) (by decide +kernel) pP1Pz22X111111111011111100 pP1Pz22X111111111011111101

#print axioms FivePairs.ChartData.checkJobP1PB22

private def xcheckJobP1PB230 := (((((((((((((((((((((Job.root (roots false) 1 true ordinary0).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child false
private theorem pP1Pz23X111111111011111111100 : Done 16 1 xcheckJobP1PB230 := ⟨by decide +kernel⟩
private def xcheckJobP1PB231 := (((((((((((((((((((((Job.root (roots false) 1 true ordinary0).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child true
private def xpP1Pz23X1111111110111111111010 := xcheckJobP1PB231.child false
private def xpP1Pz23X11111111101111111110100 := xpP1Pz23X1111111110111111111010.child false
private theorem pP1Pz23X11111111101111111110100 : Done 16 1 xpP1Pz23X11111111101111111110100 := ⟨by decide +kernel⟩
private def xpP1Pz23X11111111101111111110101 := xpP1Pz23X1111111110111111111010.child true
private def xpP1Pz23X111111111011111111101010 := xpP1Pz23X11111111101111111110101.child false
private def xpP1Pz23X1111111110111111111010100 := xpP1Pz23X111111111011111111101010.child false
private theorem pP1Pz23X1111111110111111111010100 : Done 16 1 xpP1Pz23X1111111110111111111010100 := ⟨by decide +kernel⟩
private def xpP1Pz23X1111111110111111111010101 := xpP1Pz23X111111111011111111101010.child true
private theorem pP1Pz23X1111111110111111111010101 : Done 16 1 xpP1Pz23X1111111110111111111010101 := ⟨by decide +kernel⟩
private theorem pP1Pz23X111111111011111111101010 : Done 16 1 xpP1Pz23X111111111011111111101010 :=
  Done.join (x := xpP1Pz23X111111111011111111101010) (by decide +kernel) pP1Pz23X1111111110111111111010100 pP1Pz23X1111111110111111111010101
private def xpP1Pz23X111111111011111111101011 := xpP1Pz23X11111111101111111110101.child true
private theorem pP1Pz23X111111111011111111101011 : Done 16 1 xpP1Pz23X111111111011111111101011 := ⟨by decide +kernel⟩
private theorem pP1Pz23X11111111101111111110101 : Done 16 1 xpP1Pz23X11111111101111111110101 :=
  Done.join (x := xpP1Pz23X11111111101111111110101) (by decide +kernel) pP1Pz23X111111111011111111101010 pP1Pz23X111111111011111111101011
private theorem pP1Pz23X1111111110111111111010 : Done 16 1 xpP1Pz23X1111111110111111111010 :=
  Done.join (x := xpP1Pz23X1111111110111111111010) (by decide +kernel) pP1Pz23X11111111101111111110100 pP1Pz23X11111111101111111110101
private def xpP1Pz23X1111111110111111111011 := xcheckJobP1PB231.child true
private def xpP1Pz23X11111111101111111110110 := xpP1Pz23X1111111110111111111011.child false
private theorem pP1Pz23X11111111101111111110110 : Done 16 1 xpP1Pz23X11111111101111111110110 := ⟨by decide +kernel⟩
private def xpP1Pz23X11111111101111111110111 := xpP1Pz23X1111111110111111111011.child true
private def xpP1Pz23X111111111011111111101110 := xpP1Pz23X11111111101111111110111.child false
private theorem pP1Pz23X111111111011111111101110 : Done 16 1 xpP1Pz23X111111111011111111101110 := ⟨by decide +kernel⟩
private def xpP1Pz23X111111111011111111101111 := xpP1Pz23X11111111101111111110111.child true
private def xpP1Pz23X1111111110111111111011110 := xpP1Pz23X111111111011111111101111.child false
private theorem pP1Pz23X1111111110111111111011110 : Done 16 1 xpP1Pz23X1111111110111111111011110 := ⟨by decide +kernel⟩
private def xpP1Pz23X1111111110111111111011111 := xpP1Pz23X111111111011111111101111.child true
private def xpP1Pz23X11111111101111111110111110 := xpP1Pz23X1111111110111111111011111.child false
private theorem pP1Pz23X11111111101111111110111110 : Done 16 1 xpP1Pz23X11111111101111111110111110 := ⟨by decide +kernel⟩
private def xpP1Pz23X11111111101111111110111111 := xpP1Pz23X1111111110111111111011111.child true
private def xpP1Pz23X111111111011111111101111110 := xpP1Pz23X11111111101111111110111111.child false
private theorem pP1Pz23X111111111011111111101111110 : Done 16 1 xpP1Pz23X111111111011111111101111110 := ⟨by decide +kernel⟩
private def xpP1Pz23X111111111011111111101111111 := xpP1Pz23X11111111101111111110111111.child true
private def xpP1Pz23X1111111110111111111011111110 := xpP1Pz23X111111111011111111101111111.child false
private theorem pP1Pz23X1111111110111111111011111110 : Done 16 1 xpP1Pz23X1111111110111111111011111110 := ⟨by decide +kernel⟩
private def xpP1Pz23X1111111110111111111011111111 := xpP1Pz23X111111111011111111101111111.child true
private def xpP1Pz23X11111111101111111110111111110 := xpP1Pz23X1111111110111111111011111111.child false
private theorem pP1Pz23X11111111101111111110111111110 : Done 16 1 xpP1Pz23X11111111101111111110111111110 := ⟨by decide +kernel⟩
private def xpP1Pz23X11111111101111111110111111111 := xpP1Pz23X1111111110111111111011111111.child true
private def xpP1Pz23X111111111011111111101111111110 := xpP1Pz23X11111111101111111110111111111.child false
private def xpP1Pz23X1111111110111111111011111111100 := xpP1Pz23X111111111011111111101111111110.child false
private theorem pP1Pz23X1111111110111111111011111111100 : Done 16 1 xpP1Pz23X1111111110111111111011111111100 := ⟨by decide +kernel⟩
private def xpP1Pz23X1111111110111111111011111111101 := xpP1Pz23X111111111011111111101111111110.child true
private theorem pP1Pz23X1111111110111111111011111111101 : Done 16 1 xpP1Pz23X1111111110111111111011111111101 := ⟨by decide +kernel⟩
private theorem pP1Pz23X111111111011111111101111111110 : Done 16 1 xpP1Pz23X111111111011111111101111111110 :=
  Done.join (x := xpP1Pz23X111111111011111111101111111110) (by decide +kernel) pP1Pz23X1111111110111111111011111111100 pP1Pz23X1111111110111111111011111111101
private def xpP1Pz23X111111111011111111101111111111 := xpP1Pz23X11111111101111111110111111111.child true
private def xpP1Pz23X1111111110111111111011111111110 := xpP1Pz23X111111111011111111101111111111.child false
private theorem pP1Pz23X1111111110111111111011111111110 : Done 16 1 xpP1Pz23X1111111110111111111011111111110 := ⟨by decide +kernel⟩
private def xpP1Pz23X1111111110111111111011111111111 := xpP1Pz23X111111111011111111101111111111.child true
private def xpP1Pz23X11111111101111111110111111111110 := xpP1Pz23X1111111110111111111011111111111.child false
private theorem pP1Pz23X11111111101111111110111111111110 : Done 16 1 xpP1Pz23X11111111101111111110111111111110 := ⟨by decide +kernel⟩
private def xpP1Pz23X11111111101111111110111111111111 := xpP1Pz23X1111111110111111111011111111111.child true
private def xpP1Pz23X111111111011111111101111111111110 := xpP1Pz23X11111111101111111110111111111111.child false
private theorem pP1Pz23X111111111011111111101111111111110 : Done 16 1 xpP1Pz23X111111111011111111101111111111110 := ⟨by decide +kernel⟩
private def xpP1Pz23X111111111011111111101111111111111 := xpP1Pz23X11111111101111111110111111111111.child true
private def xpP1Pz23X1111111110111111111011111111111110 := xpP1Pz23X111111111011111111101111111111111.child false
private def xpP1Pz23X11111111101111111110111111111111100 := xpP1Pz23X1111111110111111111011111111111110.child false
private theorem pP1Pz23X11111111101111111110111111111111100 : Done 16 1 xpP1Pz23X11111111101111111110111111111111100 := ⟨by decide +kernel⟩
private def xpP1Pz23X11111111101111111110111111111111101 := xpP1Pz23X1111111110111111111011111111111110.child true
private def xpP1Pz23X111111111011111111101111111111111010 := xpP1Pz23X11111111101111111110111111111111101.child false
private def xpP1Pz23X1111111110111111111011111111111110100 := xpP1Pz23X111111111011111111101111111111111010.child false
private theorem pP1Pz23X1111111110111111111011111111111110100 : Done 16 1 xpP1Pz23X1111111110111111111011111111111110100 := ⟨by decide +kernel⟩
private def xpP1Pz23X1111111110111111111011111111111110101 := xpP1Pz23X111111111011111111101111111111111010.child true
private def xpP1Pz23X11111111101111111110111111111111101010 := xpP1Pz23X1111111110111111111011111111111110101.child false
private theorem pP1Pz23X11111111101111111110111111111111101010 : Done 16 1 xpP1Pz23X11111111101111111110111111111111101010 := ⟨by decide +kernel⟩
private def xpP1Pz23X11111111101111111110111111111111101011 := xpP1Pz23X1111111110111111111011111111111110101.child true
private def xpP1Pz23X111111111011111111101111111111111010110 := xpP1Pz23X11111111101111111110111111111111101011.child false
private theorem pP1Pz23X111111111011111111101111111111111010110 : Done 16 1 xpP1Pz23X111111111011111111101111111111111010110 := ⟨by decide +kernel⟩
private def xpP1Pz23X111111111011111111101111111111111010111 := xpP1Pz23X11111111101111111110111111111111101011.child true
private theorem pP1Pz23X111111111011111111101111111111111010111 : Done 16 1 xpP1Pz23X111111111011111111101111111111111010111 := ⟨by decide +kernel⟩
private theorem pP1Pz23X11111111101111111110111111111111101011 : Done 16 1 xpP1Pz23X11111111101111111110111111111111101011 :=
  Done.join (x := xpP1Pz23X11111111101111111110111111111111101011) (by decide +kernel) pP1Pz23X111111111011111111101111111111111010110 pP1Pz23X111111111011111111101111111111111010111
private theorem pP1Pz23X1111111110111111111011111111111110101 : Done 16 1 xpP1Pz23X1111111110111111111011111111111110101 :=
  Done.join (x := xpP1Pz23X1111111110111111111011111111111110101) (by decide +kernel) pP1Pz23X11111111101111111110111111111111101010 pP1Pz23X11111111101111111110111111111111101011
private theorem pP1Pz23X111111111011111111101111111111111010 : Done 16 1 xpP1Pz23X111111111011111111101111111111111010 :=
  Done.join (x := xpP1Pz23X111111111011111111101111111111111010) (by decide +kernel) pP1Pz23X1111111110111111111011111111111110100 pP1Pz23X1111111110111111111011111111111110101
private def xpP1Pz23X111111111011111111101111111111111011 := xpP1Pz23X11111111101111111110111111111111101.child true
private theorem pP1Pz23X111111111011111111101111111111111011 : Done 16 1 xpP1Pz23X111111111011111111101111111111111011 := ⟨by decide +kernel⟩
private theorem pP1Pz23X11111111101111111110111111111111101 : Done 16 1 xpP1Pz23X11111111101111111110111111111111101 :=
  Done.join (x := xpP1Pz23X11111111101111111110111111111111101) (by decide +kernel) pP1Pz23X111111111011111111101111111111111010 pP1Pz23X111111111011111111101111111111111011
private theorem pP1Pz23X1111111110111111111011111111111110 : Done 16 1 xpP1Pz23X1111111110111111111011111111111110 :=
  Done.join (x := xpP1Pz23X1111111110111111111011111111111110) (by decide +kernel) pP1Pz23X11111111101111111110111111111111100 pP1Pz23X11111111101111111110111111111111101
private def xpP1Pz23X1111111110111111111011111111111111 := xpP1Pz23X111111111011111111101111111111111.child true
private theorem pP1Pz23X1111111110111111111011111111111111 : Done 16 1 xpP1Pz23X1111111110111111111011111111111111 := ⟨by decide +kernel⟩
private theorem pP1Pz23X111111111011111111101111111111111 : Done 16 1 xpP1Pz23X111111111011111111101111111111111 :=
  Done.join (x := xpP1Pz23X111111111011111111101111111111111) (by decide +kernel) pP1Pz23X1111111110111111111011111111111110 pP1Pz23X1111111110111111111011111111111111
private theorem pP1Pz23X11111111101111111110111111111111 : Done 16 1 xpP1Pz23X11111111101111111110111111111111 :=
  Done.join (x := xpP1Pz23X11111111101111111110111111111111) (by decide +kernel) pP1Pz23X111111111011111111101111111111110 pP1Pz23X111111111011111111101111111111111
private theorem pP1Pz23X1111111110111111111011111111111 : Done 16 1 xpP1Pz23X1111111110111111111011111111111 :=
  Done.join (x := xpP1Pz23X1111111110111111111011111111111) (by decide +kernel) pP1Pz23X11111111101111111110111111111110 pP1Pz23X11111111101111111110111111111111
private theorem pP1Pz23X111111111011111111101111111111 : Done 16 1 xpP1Pz23X111111111011111111101111111111 :=
  Done.join (x := xpP1Pz23X111111111011111111101111111111) (by decide +kernel) pP1Pz23X1111111110111111111011111111110 pP1Pz23X1111111110111111111011111111111
private theorem pP1Pz23X11111111101111111110111111111 : Done 16 1 xpP1Pz23X11111111101111111110111111111 :=
  Done.join (x := xpP1Pz23X11111111101111111110111111111) (by decide +kernel) pP1Pz23X111111111011111111101111111110 pP1Pz23X111111111011111111101111111111
private theorem pP1Pz23X1111111110111111111011111111 : Done 16 1 xpP1Pz23X1111111110111111111011111111 :=
  Done.join (x := xpP1Pz23X1111111110111111111011111111) (by decide +kernel) pP1Pz23X11111111101111111110111111110 pP1Pz23X11111111101111111110111111111
private theorem pP1Pz23X111111111011111111101111111 : Done 16 1 xpP1Pz23X111111111011111111101111111 :=
  Done.join (x := xpP1Pz23X111111111011111111101111111) (by decide +kernel) pP1Pz23X1111111110111111111011111110 pP1Pz23X1111111110111111111011111111
private theorem pP1Pz23X11111111101111111110111111 : Done 16 1 xpP1Pz23X11111111101111111110111111 :=
  Done.join (x := xpP1Pz23X11111111101111111110111111) (by decide +kernel) pP1Pz23X111111111011111111101111110 pP1Pz23X111111111011111111101111111
private theorem pP1Pz23X1111111110111111111011111 : Done 16 1 xpP1Pz23X1111111110111111111011111 :=
  Done.join (x := xpP1Pz23X1111111110111111111011111) (by decide +kernel) pP1Pz23X11111111101111111110111110 pP1Pz23X11111111101111111110111111
private theorem pP1Pz23X111111111011111111101111 : Done 16 1 xpP1Pz23X111111111011111111101111 :=
  Done.join (x := xpP1Pz23X111111111011111111101111) (by decide +kernel) pP1Pz23X1111111110111111111011110 pP1Pz23X1111111110111111111011111
private theorem pP1Pz23X11111111101111111110111 : Done 16 1 xpP1Pz23X11111111101111111110111 :=
  Done.join (x := xpP1Pz23X11111111101111111110111) (by decide +kernel) pP1Pz23X111111111011111111101110 pP1Pz23X111111111011111111101111
private theorem pP1Pz23X1111111110111111111011 : Done 16 1 xpP1Pz23X1111111110111111111011 :=
  Done.join (x := xpP1Pz23X1111111110111111111011) (by decide +kernel) pP1Pz23X11111111101111111110110 pP1Pz23X11111111101111111110111
private theorem pP1Pz23X111111111011111111101 : Done 16 1 xcheckJobP1PB231 :=
  Done.join (x := xcheckJobP1PB231) (by decide +kernel) pP1Pz23X1111111110111111111010 pP1Pz23X1111111110111111111011
theorem checkJobP1PB23 : Done 16 1 (((((((((((((((((((((Job.root (roots false) 1 true ordinary0).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false) :=
  Done.join (x := (((((((((((((((((((((Job.root (roots false) 1 true ordinary0).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false)) (by decide +kernel) pP1Pz23X111111111011111111100 pP1Pz23X111111111011111111101

#print axioms FivePairs.ChartData.checkJobP1PB23

end FivePairs.ChartData
