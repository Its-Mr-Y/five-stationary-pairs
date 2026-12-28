module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP6NB150 := (((((((((Job.root (roots false) 6 false ordinary0).child false).child true).child true).child false).child false).child false).child false).child true).child false
private def xpP6Nz15X0110000100 := xcheckJobP6NB150.child false
private def xpP6Nz15X01100001000 := xpP6Nz15X0110000100.child false
private def xpP6Nz15X011000010000 := xpP6Nz15X01100001000.child false
private theorem pP6Nz15X011000010000 : Done 16 6 xpP6Nz15X011000010000 := ⟨by decide +kernel⟩
private def xpP6Nz15X011000010001 := xpP6Nz15X01100001000.child true
private def xpP6Nz15X0110000100010 := xpP6Nz15X011000010001.child false
private def xpP6Nz15X01100001000100 := xpP6Nz15X0110000100010.child false
private theorem pP6Nz15X01100001000100 : Done 16 6 xpP6Nz15X01100001000100 := ⟨by decide +kernel⟩
private def xpP6Nz15X01100001000101 := xpP6Nz15X0110000100010.child true
private theorem pP6Nz15X01100001000101 : Done 16 6 xpP6Nz15X01100001000101 := ⟨by decide +kernel⟩
private theorem pP6Nz15X0110000100010 : Done 16 6 xpP6Nz15X0110000100010 :=
  Done.join (x := xpP6Nz15X0110000100010) (by decide +kernel) pP6Nz15X01100001000100 pP6Nz15X01100001000101
private def xpP6Nz15X0110000100011 := xpP6Nz15X011000010001.child true
private theorem pP6Nz15X0110000100011 : Done 16 6 xpP6Nz15X0110000100011 := ⟨by decide +kernel⟩
private theorem pP6Nz15X011000010001 : Done 16 6 xpP6Nz15X011000010001 :=
  Done.join (x := xpP6Nz15X011000010001) (by decide +kernel) pP6Nz15X0110000100010 pP6Nz15X0110000100011
private theorem pP6Nz15X01100001000 : Done 16 6 xpP6Nz15X01100001000 :=
  Done.join (x := xpP6Nz15X01100001000) (by decide +kernel) pP6Nz15X011000010000 pP6Nz15X011000010001
private def xpP6Nz15X01100001001 := xpP6Nz15X0110000100.child true
private theorem pP6Nz15X01100001001 : Done 16 6 xpP6Nz15X01100001001 := ⟨by decide +kernel⟩
private theorem pP6Nz15X0110000100 : Done 16 6 xpP6Nz15X0110000100 :=
  Done.join (x := xpP6Nz15X0110000100) (by decide +kernel) pP6Nz15X01100001000 pP6Nz15X01100001001
private def xpP6Nz15X0110000101 := xcheckJobP6NB150.child true
private theorem pP6Nz15X0110000101 : Done 16 6 xpP6Nz15X0110000101 := ⟨by decide +kernel⟩
private theorem pP6Nz15X011000010 : Done 16 6 xcheckJobP6NB150 :=
  Done.join (x := xcheckJobP6NB150) (by decide +kernel) pP6Nz15X0110000100 pP6Nz15X0110000101
private def xcheckJobP6NB151 := (((((((((Job.root (roots false) 6 false ordinary0).child false).child true).child true).child false).child false).child false).child false).child true).child true
private theorem pP6Nz15X011000011 : Done 16 6 xcheckJobP6NB151 := ⟨by decide +kernel⟩
theorem checkJobP6NB15 : Done 16 6 (((((((((Job.root (roots false) 6 false ordinary0).child false).child true).child true).child false).child false).child false).child false).child true) :=
  Done.join (x := (((((((((Job.root (roots false) 6 false ordinary0).child false).child true).child true).child false).child false).child false).child false).child true)) (by decide +kernel) pP6Nz15X011000010 pP6Nz15X011000011

#print axioms FivePairs.ChartData.checkJobP6NB15

theorem checkJobP6NB16 : Done 16 6 ((((((((Job.root (roots false) 6 false ordinary0).child false).child true).child true).child false).child false).child false).child true) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobP6NB16

theorem checkJobP6NB17 : Done 16 6 (((((((Job.root (roots false) 6 false ordinary0).child false).child true).child true).child false).child false).child true) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobP6NB17

theorem checkJobP6NB18 : Done 16 6 ((((((Job.root (roots false) 6 false ordinary0).child false).child true).child true).child false).child true) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobP6NB18

theorem checkJobP6NB19 : Done 16 6 (((((Job.root (roots false) 6 false ordinary0).child false).child true).child true).child true) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobP6NB19

private def xcheckJobP6NB200 := ((Job.root (roots false) 6 false ordinary0).child true).child false
private theorem pP6Nz20X10 : Done 16 6 xcheckJobP6NB200 := ⟨by decide +kernel⟩
private def xcheckJobP6NB201 := ((Job.root (roots false) 6 false ordinary0).child true).child true
private def xpP6Nz20X110 := xcheckJobP6NB201.child false
private theorem pP6Nz20X110 : Done 16 6 xpP6Nz20X110 := ⟨by decide +kernel⟩
private def xpP6Nz20X111 := xcheckJobP6NB201.child true
private def xpP6Nz20X1110 := xpP6Nz20X111.child false
private theorem pP6Nz20X1110 : Done 16 6 xpP6Nz20X1110 := ⟨by decide +kernel⟩
private def xpP6Nz20X1111 := xpP6Nz20X111.child true
private def xpP6Nz20X11110 := xpP6Nz20X1111.child false
private def xpP6Nz20X111100 := xpP6Nz20X11110.child false
private theorem pP6Nz20X111100 : Done 16 6 xpP6Nz20X111100 := ⟨by decide +kernel⟩
private def xpP6Nz20X111101 := xpP6Nz20X11110.child true
private def xpP6Nz20X1111010 := xpP6Nz20X111101.child false
private theorem pP6Nz20X1111010 : Done 16 6 xpP6Nz20X1111010 := ⟨by decide +kernel⟩
private def xpP6Nz20X1111011 := xpP6Nz20X111101.child true
private def xpP6Nz20X11110110 := xpP6Nz20X1111011.child false
private theorem pP6Nz20X11110110 : Done 16 6 xpP6Nz20X11110110 := ⟨by decide +kernel⟩
private def xpP6Nz20X11110111 := xpP6Nz20X1111011.child true
private def xpP6Nz20X111101110 := xpP6Nz20X11110111.child false
private theorem pP6Nz20X111101110 : Done 16 6 xpP6Nz20X111101110 := ⟨by decide +kernel⟩
private def xpP6Nz20X111101111 := xpP6Nz20X11110111.child true
private def xpP6Nz20X1111011110 := xpP6Nz20X111101111.child false
private def xpP6Nz20X11110111100 := xpP6Nz20X1111011110.child false
private theorem pP6Nz20X11110111100 : Done 16 6 xpP6Nz20X11110111100 := ⟨by decide +kernel⟩
private def xpP6Nz20X11110111101 := xpP6Nz20X1111011110.child true
private def xpP6Nz20X111101111010 := xpP6Nz20X11110111101.child false
private def xpP6Nz20X1111011110100 := xpP6Nz20X111101111010.child false
private theorem pP6Nz20X1111011110100 : Done 16 6 xpP6Nz20X1111011110100 := ⟨by decide +kernel⟩
private def xpP6Nz20X1111011110101 := xpP6Nz20X111101111010.child true
private def xpP6Nz20X11110111101010 := xpP6Nz20X1111011110101.child false
private def xpP6Nz20X111101111010100 := xpP6Nz20X11110111101010.child false
private theorem pP6Nz20X111101111010100 : Done 16 6 xpP6Nz20X111101111010100 := ⟨by decide +kernel⟩
private def xpP6Nz20X111101111010101 := xpP6Nz20X11110111101010.child true
private theorem pP6Nz20X111101111010101 : Done 16 6 xpP6Nz20X111101111010101 := ⟨by decide +kernel⟩
private theorem pP6Nz20X11110111101010 : Done 16 6 xpP6Nz20X11110111101010 :=
  Done.join (x := xpP6Nz20X11110111101010) (by decide +kernel) pP6Nz20X111101111010100 pP6Nz20X111101111010101
private def xpP6Nz20X11110111101011 := xpP6Nz20X1111011110101.child true
private theorem pP6Nz20X11110111101011 : Done 16 6 xpP6Nz20X11110111101011 := ⟨by decide +kernel⟩
private theorem pP6Nz20X1111011110101 : Done 16 6 xpP6Nz20X1111011110101 :=
  Done.join (x := xpP6Nz20X1111011110101) (by decide +kernel) pP6Nz20X11110111101010 pP6Nz20X11110111101011
private theorem pP6Nz20X111101111010 : Done 16 6 xpP6Nz20X111101111010 :=
  Done.join (x := xpP6Nz20X111101111010) (by decide +kernel) pP6Nz20X1111011110100 pP6Nz20X1111011110101
private def xpP6Nz20X111101111011 := xpP6Nz20X11110111101.child true
private def xpP6Nz20X1111011110110 := xpP6Nz20X111101111011.child false
private theorem pP6Nz20X1111011110110 : Done 16 6 xpP6Nz20X1111011110110 := ⟨by decide +kernel⟩
private def xpP6Nz20X1111011110111 := xpP6Nz20X111101111011.child true
private def xpP6Nz20X11110111101110 := xpP6Nz20X1111011110111.child false
private theorem pP6Nz20X11110111101110 : Done 16 6 xpP6Nz20X11110111101110 := ⟨by decide +kernel⟩
private def xpP6Nz20X11110111101111 := xpP6Nz20X1111011110111.child true
private def xpP6Nz20X111101111011110 := xpP6Nz20X11110111101111.child false
private def xpP6Nz20X1111011110111100 := xpP6Nz20X111101111011110.child false
private theorem pP6Nz20X1111011110111100 : Done 16 6 xpP6Nz20X1111011110111100 := ⟨by decide +kernel⟩
private def xpP6Nz20X1111011110111101 := xpP6Nz20X111101111011110.child true
private def xpP6Nz20X11110111101111010 := xpP6Nz20X1111011110111101.child false
private theorem pP6Nz20X11110111101111010 : Done 16 6 xpP6Nz20X11110111101111010 := ⟨by decide +kernel⟩
private def xpP6Nz20X11110111101111011 := xpP6Nz20X1111011110111101.child true
private def xpP6Nz20X111101111011110110 := xpP6Nz20X11110111101111011.child false
private theorem pP6Nz20X111101111011110110 : Done 16 6 xpP6Nz20X111101111011110110 := ⟨by decide +kernel⟩
private def xpP6Nz20X111101111011110111 := xpP6Nz20X11110111101111011.child true
private def xpP6Nz20X1111011110111101110 := xpP6Nz20X111101111011110111.child false
private theorem pP6Nz20X1111011110111101110 : Done 16 6 xpP6Nz20X1111011110111101110 := ⟨by decide +kernel⟩
private def xpP6Nz20X1111011110111101111 := xpP6Nz20X111101111011110111.child true
private def xpP6Nz20X11110111101111011110 := xpP6Nz20X1111011110111101111.child false
private def xpP6Nz20X111101111011110111100 := xpP6Nz20X11110111101111011110.child false
private theorem pP6Nz20X111101111011110111100 : Done 16 6 xpP6Nz20X111101111011110111100 := ⟨by decide +kernel⟩
private def xpP6Nz20X111101111011110111101 := xpP6Nz20X11110111101111011110.child true
private def xpP6Nz20X1111011110111101111010 := xpP6Nz20X111101111011110111101.child false
private theorem pP6Nz20X1111011110111101111010 : Done 16 6 xpP6Nz20X1111011110111101111010 := ⟨by decide +kernel⟩
private def xpP6Nz20X1111011110111101111011 := xpP6Nz20X111101111011110111101.child true
private def xpP6Nz20X11110111101111011110110 := xpP6Nz20X1111011110111101111011.child false
private theorem pP6Nz20X11110111101111011110110 : Done 16 6 xpP6Nz20X11110111101111011110110 := ⟨by decide +kernel⟩
private def xpP6Nz20X11110111101111011110111 := xpP6Nz20X1111011110111101111011.child true
private def xpP6Nz20X111101111011110111101110 := xpP6Nz20X11110111101111011110111.child false
private theorem pP6Nz20X111101111011110111101110 : Done 16 6 xpP6Nz20X111101111011110111101110 := ⟨by decide +kernel⟩
private def xpP6Nz20X111101111011110111101111 := xpP6Nz20X11110111101111011110111.child true
private def xpP6Nz20X1111011110111101111011110 := xpP6Nz20X111101111011110111101111.child false
private theorem pP6Nz20X1111011110111101111011110 : Done 16 6 xpP6Nz20X1111011110111101111011110 := ⟨by decide +kernel⟩
private def xpP6Nz20X1111011110111101111011111 := xpP6Nz20X111101111011110111101111.child true
private theorem pP6Nz20X1111011110111101111011111 : Done 16 6 xpP6Nz20X1111011110111101111011111 := ⟨by decide +kernel⟩
private theorem pP6Nz20X111101111011110111101111 : Done 16 6 xpP6Nz20X111101111011110111101111 :=
  Done.join (x := xpP6Nz20X111101111011110111101111) (by decide +kernel) pP6Nz20X1111011110111101111011110 pP6Nz20X1111011110111101111011111
private theorem pP6Nz20X11110111101111011110111 : Done 16 6 xpP6Nz20X11110111101111011110111 :=
  Done.join (x := xpP6Nz20X11110111101111011110111) (by decide +kernel) pP6Nz20X111101111011110111101110 pP6Nz20X111101111011110111101111
private theorem pP6Nz20X1111011110111101111011 : Done 16 6 xpP6Nz20X1111011110111101111011 :=
  Done.join (x := xpP6Nz20X1111011110111101111011) (by decide +kernel) pP6Nz20X11110111101111011110110 pP6Nz20X11110111101111011110111
private theorem pP6Nz20X111101111011110111101 : Done 16 6 xpP6Nz20X111101111011110111101 :=
  Done.join (x := xpP6Nz20X111101111011110111101) (by decide +kernel) pP6Nz20X1111011110111101111010 pP6Nz20X1111011110111101111011
private theorem pP6Nz20X11110111101111011110 : Done 16 6 xpP6Nz20X11110111101111011110 :=
  Done.join (x := xpP6Nz20X11110111101111011110) (by decide +kernel) pP6Nz20X111101111011110111100 pP6Nz20X111101111011110111101
private def xpP6Nz20X11110111101111011111 := xpP6Nz20X1111011110111101111.child true
private theorem pP6Nz20X11110111101111011111 : Done 16 6 xpP6Nz20X11110111101111011111 := ⟨by decide +kernel⟩
private theorem pP6Nz20X1111011110111101111 : Done 16 6 xpP6Nz20X1111011110111101111 :=
  Done.join (x := xpP6Nz20X1111011110111101111) (by decide +kernel) pP6Nz20X11110111101111011110 pP6Nz20X11110111101111011111
private theorem pP6Nz20X111101111011110111 : Done 16 6 xpP6Nz20X111101111011110111 :=
  Done.join (x := xpP6Nz20X111101111011110111) (by decide +kernel) pP6Nz20X1111011110111101110 pP6Nz20X1111011110111101111
private theorem pP6Nz20X11110111101111011 : Done 16 6 xpP6Nz20X11110111101111011 :=
  Done.join (x := xpP6Nz20X11110111101111011) (by decide +kernel) pP6Nz20X111101111011110110 pP6Nz20X111101111011110111
private theorem pP6Nz20X1111011110111101 : Done 16 6 xpP6Nz20X1111011110111101 :=
  Done.join (x := xpP6Nz20X1111011110111101) (by decide +kernel) pP6Nz20X11110111101111010 pP6Nz20X11110111101111011
private theorem pP6Nz20X111101111011110 : Done 16 6 xpP6Nz20X111101111011110 :=
  Done.join (x := xpP6Nz20X111101111011110) (by decide +kernel) pP6Nz20X1111011110111100 pP6Nz20X1111011110111101
private def xpP6Nz20X111101111011111 := xpP6Nz20X11110111101111.child true
private theorem pP6Nz20X111101111011111 : Done 16 6 xpP6Nz20X111101111011111 := ⟨by decide +kernel⟩
private theorem pP6Nz20X11110111101111 : Done 16 6 xpP6Nz20X11110111101111 :=
  Done.join (x := xpP6Nz20X11110111101111) (by decide +kernel) pP6Nz20X111101111011110 pP6Nz20X111101111011111
private theorem pP6Nz20X1111011110111 : Done 16 6 xpP6Nz20X1111011110111 :=
  Done.join (x := xpP6Nz20X1111011110111) (by decide +kernel) pP6Nz20X11110111101110 pP6Nz20X11110111101111
private theorem pP6Nz20X111101111011 : Done 16 6 xpP6Nz20X111101111011 :=
  Done.join (x := xpP6Nz20X111101111011) (by decide +kernel) pP6Nz20X1111011110110 pP6Nz20X1111011110111
private theorem pP6Nz20X11110111101 : Done 16 6 xpP6Nz20X11110111101 :=
  Done.join (x := xpP6Nz20X11110111101) (by decide +kernel) pP6Nz20X111101111010 pP6Nz20X111101111011
private theorem pP6Nz20X1111011110 : Done 16 6 xpP6Nz20X1111011110 :=
  Done.join (x := xpP6Nz20X1111011110) (by decide +kernel) pP6Nz20X11110111100 pP6Nz20X11110111101
private def xpP6Nz20X1111011111 := xpP6Nz20X111101111.child true
private theorem pP6Nz20X1111011111 : Done 16 6 xpP6Nz20X1111011111 := ⟨by decide +kernel⟩
private theorem pP6Nz20X111101111 : Done 16 6 xpP6Nz20X111101111 :=
  Done.join (x := xpP6Nz20X111101111) (by decide +kernel) pP6Nz20X1111011110 pP6Nz20X1111011111
private theorem pP6Nz20X11110111 : Done 16 6 xpP6Nz20X11110111 :=
  Done.join (x := xpP6Nz20X11110111) (by decide +kernel) pP6Nz20X111101110 pP6Nz20X111101111
private theorem pP6Nz20X1111011 : Done 16 6 xpP6Nz20X1111011 :=
  Done.join (x := xpP6Nz20X1111011) (by decide +kernel) pP6Nz20X11110110 pP6Nz20X11110111
private theorem pP6Nz20X111101 : Done 16 6 xpP6Nz20X111101 :=
  Done.join (x := xpP6Nz20X111101) (by decide +kernel) pP6Nz20X1111010 pP6Nz20X1111011
private theorem pP6Nz20X11110 : Done 16 6 xpP6Nz20X11110 :=
  Done.join (x := xpP6Nz20X11110) (by decide +kernel) pP6Nz20X111100 pP6Nz20X111101
private def xpP6Nz20X11111 := xpP6Nz20X1111.child true
private theorem pP6Nz20X11111 : Done 16 6 xpP6Nz20X11111 := ⟨by decide +kernel⟩
private theorem pP6Nz20X1111 : Done 16 6 xpP6Nz20X1111 :=
  Done.join (x := xpP6Nz20X1111) (by decide +kernel) pP6Nz20X11110 pP6Nz20X11111
private theorem pP6Nz20X111 : Done 16 6 xpP6Nz20X111 :=
  Done.join (x := xpP6Nz20X111) (by decide +kernel) pP6Nz20X1110 pP6Nz20X1111
private theorem pP6Nz20X11 : Done 16 6 xcheckJobP6NB201 :=
  Done.join (x := xcheckJobP6NB201) (by decide +kernel) pP6Nz20X110 pP6Nz20X111
theorem checkJobP6NB20 : Done 16 6 ((Job.root (roots false) 6 false ordinary0).child true) :=
  Done.join (x := ((Job.root (roots false) 6 false ordinary0).child true)) (by decide +kernel) pP6Nz20X10 pP6Nz20X11

#print axioms FivePairs.ChartData.checkJobP6NB20

end FivePairs.ChartData
