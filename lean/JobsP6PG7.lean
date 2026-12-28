module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP6PB150 := (((((((((Job.root (roots false) 6 true ordinary0).child false).child true).child true).child false).child false).child false).child false).child true).child false
private def xpP6Pz15X0110000100 := xcheckJobP6PB150.child false
private def xpP6Pz15X01100001000 := xpP6Pz15X0110000100.child false
private def xpP6Pz15X011000010000 := xpP6Pz15X01100001000.child false
private theorem pP6Pz15X011000010000 : Done 16 6 xpP6Pz15X011000010000 := ⟨by decide +kernel⟩
private def xpP6Pz15X011000010001 := xpP6Pz15X01100001000.child true
private def xpP6Pz15X0110000100010 := xpP6Pz15X011000010001.child false
private def xpP6Pz15X01100001000100 := xpP6Pz15X0110000100010.child false
private theorem pP6Pz15X01100001000100 : Done 16 6 xpP6Pz15X01100001000100 := ⟨by decide +kernel⟩
private def xpP6Pz15X01100001000101 := xpP6Pz15X0110000100010.child true
private theorem pP6Pz15X01100001000101 : Done 16 6 xpP6Pz15X01100001000101 := ⟨by decide +kernel⟩
private theorem pP6Pz15X0110000100010 : Done 16 6 xpP6Pz15X0110000100010 :=
  Done.join (x := xpP6Pz15X0110000100010) (by decide +kernel) pP6Pz15X01100001000100 pP6Pz15X01100001000101
private def xpP6Pz15X0110000100011 := xpP6Pz15X011000010001.child true
private theorem pP6Pz15X0110000100011 : Done 16 6 xpP6Pz15X0110000100011 := ⟨by decide +kernel⟩
private theorem pP6Pz15X011000010001 : Done 16 6 xpP6Pz15X011000010001 :=
  Done.join (x := xpP6Pz15X011000010001) (by decide +kernel) pP6Pz15X0110000100010 pP6Pz15X0110000100011
private theorem pP6Pz15X01100001000 : Done 16 6 xpP6Pz15X01100001000 :=
  Done.join (x := xpP6Pz15X01100001000) (by decide +kernel) pP6Pz15X011000010000 pP6Pz15X011000010001
private def xpP6Pz15X01100001001 := xpP6Pz15X0110000100.child true
private theorem pP6Pz15X01100001001 : Done 16 6 xpP6Pz15X01100001001 := ⟨by decide +kernel⟩
private theorem pP6Pz15X0110000100 : Done 16 6 xpP6Pz15X0110000100 :=
  Done.join (x := xpP6Pz15X0110000100) (by decide +kernel) pP6Pz15X01100001000 pP6Pz15X01100001001
private def xpP6Pz15X0110000101 := xcheckJobP6PB150.child true
private theorem pP6Pz15X0110000101 : Done 16 6 xpP6Pz15X0110000101 := ⟨by decide +kernel⟩
private theorem pP6Pz15X011000010 : Done 16 6 xcheckJobP6PB150 :=
  Done.join (x := xcheckJobP6PB150) (by decide +kernel) pP6Pz15X0110000100 pP6Pz15X0110000101
private def xcheckJobP6PB151 := (((((((((Job.root (roots false) 6 true ordinary0).child false).child true).child true).child false).child false).child false).child false).child true).child true
private theorem pP6Pz15X011000011 : Done 16 6 xcheckJobP6PB151 := ⟨by decide +kernel⟩
theorem checkJobP6PB15 : Done 16 6 (((((((((Job.root (roots false) 6 true ordinary0).child false).child true).child true).child false).child false).child false).child false).child true) :=
  Done.join (x := (((((((((Job.root (roots false) 6 true ordinary0).child false).child true).child true).child false).child false).child false).child false).child true)) (by decide +kernel) pP6Pz15X011000010 pP6Pz15X011000011

#print axioms FivePairs.ChartData.checkJobP6PB15

theorem checkJobP6PB16 : Done 16 6 ((((((((Job.root (roots false) 6 true ordinary0).child false).child true).child true).child false).child false).child false).child true) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobP6PB16

theorem checkJobP6PB17 : Done 16 6 (((((((Job.root (roots false) 6 true ordinary0).child false).child true).child true).child false).child false).child true) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobP6PB17

theorem checkJobP6PB18 : Done 16 6 ((((((Job.root (roots false) 6 true ordinary0).child false).child true).child true).child false).child true) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobP6PB18

theorem checkJobP6PB19 : Done 16 6 (((((Job.root (roots false) 6 true ordinary0).child false).child true).child true).child true) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobP6PB19

private def xcheckJobP6PB200 := ((Job.root (roots false) 6 true ordinary0).child true).child false
private def xpP6Pz20X100 := xcheckJobP6PB200.child false
private theorem pP6Pz20X100 : Done 16 6 xpP6Pz20X100 := ⟨by decide +kernel⟩
private def xpP6Pz20X101 := xcheckJobP6PB200.child true
private theorem pP6Pz20X101 : Done 16 6 xpP6Pz20X101 := ⟨by decide +kernel⟩
private theorem pP6Pz20X10 : Done 16 6 xcheckJobP6PB200 :=
  Done.join (x := xcheckJobP6PB200) (by decide +kernel) pP6Pz20X100 pP6Pz20X101
private def xcheckJobP6PB201 := ((Job.root (roots false) 6 true ordinary0).child true).child true
private def xpP6Pz20X110 := xcheckJobP6PB201.child false
private theorem pP6Pz20X110 : Done 16 6 xpP6Pz20X110 := ⟨by decide +kernel⟩
private def xpP6Pz20X111 := xcheckJobP6PB201.child true
private def xpP6Pz20X1110 := xpP6Pz20X111.child false
private theorem pP6Pz20X1110 : Done 16 6 xpP6Pz20X1110 := ⟨by decide +kernel⟩
private def xpP6Pz20X1111 := xpP6Pz20X111.child true
private def xpP6Pz20X11110 := xpP6Pz20X1111.child false
private def xpP6Pz20X111100 := xpP6Pz20X11110.child false
private theorem pP6Pz20X111100 : Done 16 6 xpP6Pz20X111100 := ⟨by decide +kernel⟩
private def xpP6Pz20X111101 := xpP6Pz20X11110.child true
private def xpP6Pz20X1111010 := xpP6Pz20X111101.child false
private theorem pP6Pz20X1111010 : Done 16 6 xpP6Pz20X1111010 := ⟨by decide +kernel⟩
private def xpP6Pz20X1111011 := xpP6Pz20X111101.child true
private def xpP6Pz20X11110110 := xpP6Pz20X1111011.child false
private theorem pP6Pz20X11110110 : Done 16 6 xpP6Pz20X11110110 := ⟨by decide +kernel⟩
private def xpP6Pz20X11110111 := xpP6Pz20X1111011.child true
private def xpP6Pz20X111101110 := xpP6Pz20X11110111.child false
private theorem pP6Pz20X111101110 : Done 16 6 xpP6Pz20X111101110 := ⟨by decide +kernel⟩
private def xpP6Pz20X111101111 := xpP6Pz20X11110111.child true
private def xpP6Pz20X1111011110 := xpP6Pz20X111101111.child false
private def xpP6Pz20X11110111100 := xpP6Pz20X1111011110.child false
private theorem pP6Pz20X11110111100 : Done 16 6 xpP6Pz20X11110111100 := ⟨by decide +kernel⟩
private def xpP6Pz20X11110111101 := xpP6Pz20X1111011110.child true
private def xpP6Pz20X111101111010 := xpP6Pz20X11110111101.child false
private def xpP6Pz20X1111011110100 := xpP6Pz20X111101111010.child false
private theorem pP6Pz20X1111011110100 : Done 16 6 xpP6Pz20X1111011110100 := ⟨by decide +kernel⟩
private def xpP6Pz20X1111011110101 := xpP6Pz20X111101111010.child true
private def xpP6Pz20X11110111101010 := xpP6Pz20X1111011110101.child false
private def xpP6Pz20X111101111010100 := xpP6Pz20X11110111101010.child false
private theorem pP6Pz20X111101111010100 : Done 16 6 xpP6Pz20X111101111010100 := ⟨by decide +kernel⟩
private def xpP6Pz20X111101111010101 := xpP6Pz20X11110111101010.child true
private def xpP6Pz20X1111011110101010 := xpP6Pz20X111101111010101.child false
private theorem pP6Pz20X1111011110101010 : Done 16 6 xpP6Pz20X1111011110101010 := ⟨by decide +kernel⟩
private def xpP6Pz20X1111011110101011 := xpP6Pz20X111101111010101.child true
private def xpP6Pz20X11110111101010110 := xpP6Pz20X1111011110101011.child false
private theorem pP6Pz20X11110111101010110 : Done 16 6 xpP6Pz20X11110111101010110 := ⟨by decide +kernel⟩
private def xpP6Pz20X11110111101010111 := xpP6Pz20X1111011110101011.child true
private def xpP6Pz20X111101111010101110 := xpP6Pz20X11110111101010111.child false
private theorem pP6Pz20X111101111010101110 : Done 16 6 xpP6Pz20X111101111010101110 := ⟨by decide +kernel⟩
private def xpP6Pz20X111101111010101111 := xpP6Pz20X11110111101010111.child true
private theorem pP6Pz20X111101111010101111 : Done 16 6 xpP6Pz20X111101111010101111 := ⟨by decide +kernel⟩
private theorem pP6Pz20X11110111101010111 : Done 16 6 xpP6Pz20X11110111101010111 :=
  Done.join (x := xpP6Pz20X11110111101010111) (by decide +kernel) pP6Pz20X111101111010101110 pP6Pz20X111101111010101111
private theorem pP6Pz20X1111011110101011 : Done 16 6 xpP6Pz20X1111011110101011 :=
  Done.join (x := xpP6Pz20X1111011110101011) (by decide +kernel) pP6Pz20X11110111101010110 pP6Pz20X11110111101010111
private theorem pP6Pz20X111101111010101 : Done 16 6 xpP6Pz20X111101111010101 :=
  Done.join (x := xpP6Pz20X111101111010101) (by decide +kernel) pP6Pz20X1111011110101010 pP6Pz20X1111011110101011
private theorem pP6Pz20X11110111101010 : Done 16 6 xpP6Pz20X11110111101010 :=
  Done.join (x := xpP6Pz20X11110111101010) (by decide +kernel) pP6Pz20X111101111010100 pP6Pz20X111101111010101
private def xpP6Pz20X11110111101011 := xpP6Pz20X1111011110101.child true
private theorem pP6Pz20X11110111101011 : Done 16 6 xpP6Pz20X11110111101011 := ⟨by decide +kernel⟩
private theorem pP6Pz20X1111011110101 : Done 16 6 xpP6Pz20X1111011110101 :=
  Done.join (x := xpP6Pz20X1111011110101) (by decide +kernel) pP6Pz20X11110111101010 pP6Pz20X11110111101011
private theorem pP6Pz20X111101111010 : Done 16 6 xpP6Pz20X111101111010 :=
  Done.join (x := xpP6Pz20X111101111010) (by decide +kernel) pP6Pz20X1111011110100 pP6Pz20X1111011110101
private def xpP6Pz20X111101111011 := xpP6Pz20X11110111101.child true
private def xpP6Pz20X1111011110110 := xpP6Pz20X111101111011.child false
private theorem pP6Pz20X1111011110110 : Done 16 6 xpP6Pz20X1111011110110 := ⟨by decide +kernel⟩
private def xpP6Pz20X1111011110111 := xpP6Pz20X111101111011.child true
private def xpP6Pz20X11110111101110 := xpP6Pz20X1111011110111.child false
private theorem pP6Pz20X11110111101110 : Done 16 6 xpP6Pz20X11110111101110 := ⟨by decide +kernel⟩
private def xpP6Pz20X11110111101111 := xpP6Pz20X1111011110111.child true
private def xpP6Pz20X111101111011110 := xpP6Pz20X11110111101111.child false
private def xpP6Pz20X1111011110111100 := xpP6Pz20X111101111011110.child false
private theorem pP6Pz20X1111011110111100 : Done 16 6 xpP6Pz20X1111011110111100 := ⟨by decide +kernel⟩
private def xpP6Pz20X1111011110111101 := xpP6Pz20X111101111011110.child true
private def xpP6Pz20X11110111101111010 := xpP6Pz20X1111011110111101.child false
private theorem pP6Pz20X11110111101111010 : Done 16 6 xpP6Pz20X11110111101111010 := ⟨by decide +kernel⟩
private def xpP6Pz20X11110111101111011 := xpP6Pz20X1111011110111101.child true
private def xpP6Pz20X111101111011110110 := xpP6Pz20X11110111101111011.child false
private theorem pP6Pz20X111101111011110110 : Done 16 6 xpP6Pz20X111101111011110110 := ⟨by decide +kernel⟩
private def xpP6Pz20X111101111011110111 := xpP6Pz20X11110111101111011.child true
private def xpP6Pz20X1111011110111101110 := xpP6Pz20X111101111011110111.child false
private theorem pP6Pz20X1111011110111101110 : Done 16 6 xpP6Pz20X1111011110111101110 := ⟨by decide +kernel⟩
private def xpP6Pz20X1111011110111101111 := xpP6Pz20X111101111011110111.child true
private def xpP6Pz20X11110111101111011110 := xpP6Pz20X1111011110111101111.child false
private def xpP6Pz20X111101111011110111100 := xpP6Pz20X11110111101111011110.child false
private theorem pP6Pz20X111101111011110111100 : Done 16 6 xpP6Pz20X111101111011110111100 := ⟨by decide +kernel⟩
private def xpP6Pz20X111101111011110111101 := xpP6Pz20X11110111101111011110.child true
private def xpP6Pz20X1111011110111101111010 := xpP6Pz20X111101111011110111101.child false
private theorem pP6Pz20X1111011110111101111010 : Done 16 6 xpP6Pz20X1111011110111101111010 := ⟨by decide +kernel⟩
private def xpP6Pz20X1111011110111101111011 := xpP6Pz20X111101111011110111101.child true
private def xpP6Pz20X11110111101111011110110 := xpP6Pz20X1111011110111101111011.child false
private theorem pP6Pz20X11110111101111011110110 : Done 16 6 xpP6Pz20X11110111101111011110110 := ⟨by decide +kernel⟩
private def xpP6Pz20X11110111101111011110111 := xpP6Pz20X1111011110111101111011.child true
private def xpP6Pz20X111101111011110111101110 := xpP6Pz20X11110111101111011110111.child false
private theorem pP6Pz20X111101111011110111101110 : Done 16 6 xpP6Pz20X111101111011110111101110 := ⟨by decide +kernel⟩
private def xpP6Pz20X111101111011110111101111 := xpP6Pz20X11110111101111011110111.child true
private def xpP6Pz20X1111011110111101111011110 := xpP6Pz20X111101111011110111101111.child false
private theorem pP6Pz20X1111011110111101111011110 : Done 16 6 xpP6Pz20X1111011110111101111011110 := ⟨by decide +kernel⟩
private def xpP6Pz20X1111011110111101111011111 := xpP6Pz20X111101111011110111101111.child true
private def xpP6Pz20X11110111101111011110111110 := xpP6Pz20X1111011110111101111011111.child false
private theorem pP6Pz20X11110111101111011110111110 : Done 16 6 xpP6Pz20X11110111101111011110111110 := ⟨by decide +kernel⟩
private def xpP6Pz20X11110111101111011110111111 := xpP6Pz20X1111011110111101111011111.child true
private def xpP6Pz20X111101111011110111101111110 := xpP6Pz20X11110111101111011110111111.child false
private theorem pP6Pz20X111101111011110111101111110 : Done 16 6 xpP6Pz20X111101111011110111101111110 := ⟨by decide +kernel⟩
private def xpP6Pz20X111101111011110111101111111 := xpP6Pz20X11110111101111011110111111.child true
private def xpP6Pz20X1111011110111101111011111110 := xpP6Pz20X111101111011110111101111111.child false
private theorem pP6Pz20X1111011110111101111011111110 : Done 16 6 xpP6Pz20X1111011110111101111011111110 := ⟨by decide +kernel⟩
private def xpP6Pz20X1111011110111101111011111111 := xpP6Pz20X111101111011110111101111111.child true
private def xpP6Pz20X11110111101111011110111111110 := xpP6Pz20X1111011110111101111011111111.child false
private theorem pP6Pz20X11110111101111011110111111110 : Done 16 6 xpP6Pz20X11110111101111011110111111110 := ⟨by decide +kernel⟩
private def xpP6Pz20X11110111101111011110111111111 := xpP6Pz20X1111011110111101111011111111.child true
private theorem pP6Pz20X11110111101111011110111111111 : Done 16 6 xpP6Pz20X11110111101111011110111111111 := ⟨by decide +kernel⟩
private theorem pP6Pz20X1111011110111101111011111111 : Done 16 6 xpP6Pz20X1111011110111101111011111111 :=
  Done.join (x := xpP6Pz20X1111011110111101111011111111) (by decide +kernel) pP6Pz20X11110111101111011110111111110 pP6Pz20X11110111101111011110111111111
private theorem pP6Pz20X111101111011110111101111111 : Done 16 6 xpP6Pz20X111101111011110111101111111 :=
  Done.join (x := xpP6Pz20X111101111011110111101111111) (by decide +kernel) pP6Pz20X1111011110111101111011111110 pP6Pz20X1111011110111101111011111111
private theorem pP6Pz20X11110111101111011110111111 : Done 16 6 xpP6Pz20X11110111101111011110111111 :=
  Done.join (x := xpP6Pz20X11110111101111011110111111) (by decide +kernel) pP6Pz20X111101111011110111101111110 pP6Pz20X111101111011110111101111111
private theorem pP6Pz20X1111011110111101111011111 : Done 16 6 xpP6Pz20X1111011110111101111011111 :=
  Done.join (x := xpP6Pz20X1111011110111101111011111) (by decide +kernel) pP6Pz20X11110111101111011110111110 pP6Pz20X11110111101111011110111111
private theorem pP6Pz20X111101111011110111101111 : Done 16 6 xpP6Pz20X111101111011110111101111 :=
  Done.join (x := xpP6Pz20X111101111011110111101111) (by decide +kernel) pP6Pz20X1111011110111101111011110 pP6Pz20X1111011110111101111011111
private theorem pP6Pz20X11110111101111011110111 : Done 16 6 xpP6Pz20X11110111101111011110111 :=
  Done.join (x := xpP6Pz20X11110111101111011110111) (by decide +kernel) pP6Pz20X111101111011110111101110 pP6Pz20X111101111011110111101111
private theorem pP6Pz20X1111011110111101111011 : Done 16 6 xpP6Pz20X1111011110111101111011 :=
  Done.join (x := xpP6Pz20X1111011110111101111011) (by decide +kernel) pP6Pz20X11110111101111011110110 pP6Pz20X11110111101111011110111
private theorem pP6Pz20X111101111011110111101 : Done 16 6 xpP6Pz20X111101111011110111101 :=
  Done.join (x := xpP6Pz20X111101111011110111101) (by decide +kernel) pP6Pz20X1111011110111101111010 pP6Pz20X1111011110111101111011
private theorem pP6Pz20X11110111101111011110 : Done 16 6 xpP6Pz20X11110111101111011110 :=
  Done.join (x := xpP6Pz20X11110111101111011110) (by decide +kernel) pP6Pz20X111101111011110111100 pP6Pz20X111101111011110111101
private def xpP6Pz20X11110111101111011111 := xpP6Pz20X1111011110111101111.child true
private theorem pP6Pz20X11110111101111011111 : Done 16 6 xpP6Pz20X11110111101111011111 := ⟨by decide +kernel⟩
private theorem pP6Pz20X1111011110111101111 : Done 16 6 xpP6Pz20X1111011110111101111 :=
  Done.join (x := xpP6Pz20X1111011110111101111) (by decide +kernel) pP6Pz20X11110111101111011110 pP6Pz20X11110111101111011111
private theorem pP6Pz20X111101111011110111 : Done 16 6 xpP6Pz20X111101111011110111 :=
  Done.join (x := xpP6Pz20X111101111011110111) (by decide +kernel) pP6Pz20X1111011110111101110 pP6Pz20X1111011110111101111
private theorem pP6Pz20X11110111101111011 : Done 16 6 xpP6Pz20X11110111101111011 :=
  Done.join (x := xpP6Pz20X11110111101111011) (by decide +kernel) pP6Pz20X111101111011110110 pP6Pz20X111101111011110111
private theorem pP6Pz20X1111011110111101 : Done 16 6 xpP6Pz20X1111011110111101 :=
  Done.join (x := xpP6Pz20X1111011110111101) (by decide +kernel) pP6Pz20X11110111101111010 pP6Pz20X11110111101111011
private theorem pP6Pz20X111101111011110 : Done 16 6 xpP6Pz20X111101111011110 :=
  Done.join (x := xpP6Pz20X111101111011110) (by decide +kernel) pP6Pz20X1111011110111100 pP6Pz20X1111011110111101
private def xpP6Pz20X111101111011111 := xpP6Pz20X11110111101111.child true
private def xpP6Pz20X1111011110111110 := xpP6Pz20X111101111011111.child false
private theorem pP6Pz20X1111011110111110 : Done 16 6 xpP6Pz20X1111011110111110 := ⟨by decide +kernel⟩
private def xpP6Pz20X1111011110111111 := xpP6Pz20X111101111011111.child true
private theorem pP6Pz20X1111011110111111 : Done 16 6 xpP6Pz20X1111011110111111 := ⟨by decide +kernel⟩
private theorem pP6Pz20X111101111011111 : Done 16 6 xpP6Pz20X111101111011111 :=
  Done.join (x := xpP6Pz20X111101111011111) (by decide +kernel) pP6Pz20X1111011110111110 pP6Pz20X1111011110111111
private theorem pP6Pz20X11110111101111 : Done 16 6 xpP6Pz20X11110111101111 :=
  Done.join (x := xpP6Pz20X11110111101111) (by decide +kernel) pP6Pz20X111101111011110 pP6Pz20X111101111011111
private theorem pP6Pz20X1111011110111 : Done 16 6 xpP6Pz20X1111011110111 :=
  Done.join (x := xpP6Pz20X1111011110111) (by decide +kernel) pP6Pz20X11110111101110 pP6Pz20X11110111101111
private theorem pP6Pz20X111101111011 : Done 16 6 xpP6Pz20X111101111011 :=
  Done.join (x := xpP6Pz20X111101111011) (by decide +kernel) pP6Pz20X1111011110110 pP6Pz20X1111011110111
private theorem pP6Pz20X11110111101 : Done 16 6 xpP6Pz20X11110111101 :=
  Done.join (x := xpP6Pz20X11110111101) (by decide +kernel) pP6Pz20X111101111010 pP6Pz20X111101111011
private theorem pP6Pz20X1111011110 : Done 16 6 xpP6Pz20X1111011110 :=
  Done.join (x := xpP6Pz20X1111011110) (by decide +kernel) pP6Pz20X11110111100 pP6Pz20X11110111101
private def xpP6Pz20X1111011111 := xpP6Pz20X111101111.child true
private theorem pP6Pz20X1111011111 : Done 16 6 xpP6Pz20X1111011111 := ⟨by decide +kernel⟩
private theorem pP6Pz20X111101111 : Done 16 6 xpP6Pz20X111101111 :=
  Done.join (x := xpP6Pz20X111101111) (by decide +kernel) pP6Pz20X1111011110 pP6Pz20X1111011111
private theorem pP6Pz20X11110111 : Done 16 6 xpP6Pz20X11110111 :=
  Done.join (x := xpP6Pz20X11110111) (by decide +kernel) pP6Pz20X111101110 pP6Pz20X111101111
private theorem pP6Pz20X1111011 : Done 16 6 xpP6Pz20X1111011 :=
  Done.join (x := xpP6Pz20X1111011) (by decide +kernel) pP6Pz20X11110110 pP6Pz20X11110111
private theorem pP6Pz20X111101 : Done 16 6 xpP6Pz20X111101 :=
  Done.join (x := xpP6Pz20X111101) (by decide +kernel) pP6Pz20X1111010 pP6Pz20X1111011
private theorem pP6Pz20X11110 : Done 16 6 xpP6Pz20X11110 :=
  Done.join (x := xpP6Pz20X11110) (by decide +kernel) pP6Pz20X111100 pP6Pz20X111101
private def xpP6Pz20X11111 := xpP6Pz20X1111.child true
private theorem pP6Pz20X11111 : Done 16 6 xpP6Pz20X11111 := ⟨by decide +kernel⟩
private theorem pP6Pz20X1111 : Done 16 6 xpP6Pz20X1111 :=
  Done.join (x := xpP6Pz20X1111) (by decide +kernel) pP6Pz20X11110 pP6Pz20X11111
private theorem pP6Pz20X111 : Done 16 6 xpP6Pz20X111 :=
  Done.join (x := xpP6Pz20X111) (by decide +kernel) pP6Pz20X1110 pP6Pz20X1111
private theorem pP6Pz20X11 : Done 16 6 xcheckJobP6PB201 :=
  Done.join (x := xcheckJobP6PB201) (by decide +kernel) pP6Pz20X110 pP6Pz20X111
theorem checkJobP6PB20 : Done 16 6 ((Job.root (roots false) 6 true ordinary0).child true) :=
  Done.join (x := ((Job.root (roots false) 6 true ordinary0).child true)) (by decide +kernel) pP6Pz20X10 pP6Pz20X11

#print axioms FivePairs.ChartData.checkJobP6PB20

end FivePairs.ChartData
