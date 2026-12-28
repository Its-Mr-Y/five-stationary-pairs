module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP4NB20 := ((((((Job.root (roots false) 4 false ordinary0).child false).child false).child true).child false).child true).child false
private def xpP4Nz2X0010100 := xcheckJobP4NB20.child false
private theorem pP4Nz2X0010100 : Done 16 4 xpP4Nz2X0010100 := ⟨by decide +kernel⟩
private def xpP4Nz2X0010101 := xcheckJobP4NB20.child true
private def xpP4Nz2X00101010 := xpP4Nz2X0010101.child false
private theorem pP4Nz2X00101010 : Done 16 4 xpP4Nz2X00101010 := ⟨by decide +kernel⟩
private def xpP4Nz2X00101011 := xpP4Nz2X0010101.child true
private def xpP4Nz2X001010110 := xpP4Nz2X00101011.child false
private def xpP4Nz2X0010101100 := xpP4Nz2X001010110.child false
private theorem pP4Nz2X0010101100 : Done 16 4 xpP4Nz2X0010101100 := ⟨by decide +kernel⟩
private def xpP4Nz2X0010101101 := xpP4Nz2X001010110.child true
private theorem pP4Nz2X0010101101 : Done 16 4 xpP4Nz2X0010101101 := ⟨by decide +kernel⟩
private theorem pP4Nz2X001010110 : Done 16 4 xpP4Nz2X001010110 :=
  Done.join (x := xpP4Nz2X001010110) (by decide +kernel) pP4Nz2X0010101100 pP4Nz2X0010101101
private def xpP4Nz2X001010111 := xpP4Nz2X00101011.child true
private theorem pP4Nz2X001010111 : Done 16 4 xpP4Nz2X001010111 := ⟨by decide +kernel⟩
private theorem pP4Nz2X00101011 : Done 16 4 xpP4Nz2X00101011 :=
  Done.join (x := xpP4Nz2X00101011) (by decide +kernel) pP4Nz2X001010110 pP4Nz2X001010111
private theorem pP4Nz2X0010101 : Done 16 4 xpP4Nz2X0010101 :=
  Done.join (x := xpP4Nz2X0010101) (by decide +kernel) pP4Nz2X00101010 pP4Nz2X00101011
private theorem pP4Nz2X001010 : Done 16 4 xcheckJobP4NB20 :=
  Done.join (x := xcheckJobP4NB20) (by decide +kernel) pP4Nz2X0010100 pP4Nz2X0010101
private def xcheckJobP4NB21 := ((((((Job.root (roots false) 4 false ordinary0).child false).child false).child true).child false).child true).child true
private theorem pP4Nz2X001011 : Done 16 4 xcheckJobP4NB21 := ⟨by decide +kernel⟩
theorem checkJobP4NB2 : Done 16 4 ((((((Job.root (roots false) 4 false ordinary0).child false).child false).child true).child false).child true) :=
  Done.join (x := ((((((Job.root (roots false) 4 false ordinary0).child false).child false).child true).child false).child true)) (by decide +kernel) pP4Nz2X001010 pP4Nz2X001011

#print axioms FivePairs.ChartData.checkJobP4NB2

private def xcheckJobP4NB30 := (((Job.root (roots false) 4 false ordinary0).child false).child true).child false
private def xpP4Nz3X0100 := xcheckJobP4NB30.child false
private theorem pP4Nz3X0100 : Done 16 4 xpP4Nz3X0100 := ⟨by decide +kernel⟩
private def xpP4Nz3X0101 := xcheckJobP4NB30.child true
private def xpP4Nz3X01010 := xpP4Nz3X0101.child false
private def xpP4Nz3X010100 := xpP4Nz3X01010.child false
private theorem pP4Nz3X010100 : Done 16 4 xpP4Nz3X010100 := ⟨by decide +kernel⟩
private def xpP4Nz3X010101 := xpP4Nz3X01010.child true
private theorem pP4Nz3X010101 : Done 16 4 xpP4Nz3X010101 := ⟨by decide +kernel⟩
private theorem pP4Nz3X01010 : Done 16 4 xpP4Nz3X01010 :=
  Done.join (x := xpP4Nz3X01010) (by decide +kernel) pP4Nz3X010100 pP4Nz3X010101
private def xpP4Nz3X01011 := xpP4Nz3X0101.child true
private theorem pP4Nz3X01011 : Done 16 4 xpP4Nz3X01011 := ⟨by decide +kernel⟩
private theorem pP4Nz3X0101 : Done 16 4 xpP4Nz3X0101 :=
  Done.join (x := xpP4Nz3X0101) (by decide +kernel) pP4Nz3X01010 pP4Nz3X01011
private theorem pP4Nz3X010 : Done 16 4 xcheckJobP4NB30 :=
  Done.join (x := xcheckJobP4NB30) (by decide +kernel) pP4Nz3X0100 pP4Nz3X0101
private def xcheckJobP4NB31 := (((Job.root (roots false) 4 false ordinary0).child false).child true).child true
private theorem pP4Nz3X011 : Done 16 4 xcheckJobP4NB31 := ⟨by decide +kernel⟩
theorem checkJobP4NB3 : Done 16 4 (((Job.root (roots false) 4 false ordinary0).child false).child true) :=
  Done.join (x := (((Job.root (roots false) 4 false ordinary0).child false).child true)) (by decide +kernel) pP4Nz3X010 pP4Nz3X011

#print axioms FivePairs.ChartData.checkJobP4NB3

private def xcheckJobP4NB40 := (((Job.root (roots false) 4 false ordinary0).child true).child false).child false
private def xpP4Nz4X1000 := xcheckJobP4NB40.child false
private theorem pP4Nz4X1000 : Done 16 4 xpP4Nz4X1000 := ⟨by decide +kernel⟩
private def xpP4Nz4X1001 := xcheckJobP4NB40.child true
private theorem pP4Nz4X1001 : Done 16 4 xpP4Nz4X1001 := ⟨by decide +kernel⟩
private theorem pP4Nz4X100 : Done 16 4 xcheckJobP4NB40 :=
  Done.join (x := xcheckJobP4NB40) (by decide +kernel) pP4Nz4X1000 pP4Nz4X1001
private def xcheckJobP4NB41 := (((Job.root (roots false) 4 false ordinary0).child true).child false).child true
private def xpP4Nz4X1010 := xcheckJobP4NB41.child false
private def xpP4Nz4X10100 := xpP4Nz4X1010.child false
private def xpP4Nz4X101000 := xpP4Nz4X10100.child false
private theorem pP4Nz4X101000 : Done 16 4 xpP4Nz4X101000 := ⟨by decide +kernel⟩
private def xpP4Nz4X101001 := xpP4Nz4X10100.child true
private theorem pP4Nz4X101001 : Done 16 4 xpP4Nz4X101001 := ⟨by decide +kernel⟩
private theorem pP4Nz4X10100 : Done 16 4 xpP4Nz4X10100 :=
  Done.join (x := xpP4Nz4X10100) (by decide +kernel) pP4Nz4X101000 pP4Nz4X101001
private def xpP4Nz4X10101 := xpP4Nz4X1010.child true
private theorem pP4Nz4X10101 : Done 16 4 xpP4Nz4X10101 := ⟨by decide +kernel⟩
private theorem pP4Nz4X1010 : Done 16 4 xpP4Nz4X1010 :=
  Done.join (x := xpP4Nz4X1010) (by decide +kernel) pP4Nz4X10100 pP4Nz4X10101
private def xpP4Nz4X1011 := xcheckJobP4NB41.child true
private theorem pP4Nz4X1011 : Done 16 4 xpP4Nz4X1011 := ⟨by decide +kernel⟩
private theorem pP4Nz4X101 : Done 16 4 xcheckJobP4NB41 :=
  Done.join (x := xcheckJobP4NB41) (by decide +kernel) pP4Nz4X1010 pP4Nz4X1011
theorem checkJobP4NB4 : Done 16 4 (((Job.root (roots false) 4 false ordinary0).child true).child false) :=
  Done.join (x := (((Job.root (roots false) 4 false ordinary0).child true).child false)) (by decide +kernel) pP4Nz4X100 pP4Nz4X101

#print axioms FivePairs.ChartData.checkJobP4NB4

private def xcheckJobP4NB50 := ((((Job.root (roots false) 4 false ordinary0).child true).child true).child false).child false
private theorem pP4Nz5X1100 : Done 16 4 xcheckJobP4NB50 := ⟨by decide +kernel⟩
private def xcheckJobP4NB51 := ((((Job.root (roots false) 4 false ordinary0).child true).child true).child false).child true
private def xpP4Nz5X11010 := xcheckJobP4NB51.child false
private theorem pP4Nz5X11010 : Done 16 4 xpP4Nz5X11010 := ⟨by decide +kernel⟩
private def xpP4Nz5X11011 := xcheckJobP4NB51.child true
private def xpP4Nz5X110110 := xpP4Nz5X11011.child false
private theorem pP4Nz5X110110 : Done 16 4 xpP4Nz5X110110 := ⟨by decide +kernel⟩
private def xpP4Nz5X110111 := xpP4Nz5X11011.child true
private theorem pP4Nz5X110111 : Done 16 4 xpP4Nz5X110111 := ⟨by decide +kernel⟩
private theorem pP4Nz5X11011 : Done 16 4 xpP4Nz5X11011 :=
  Done.join (x := xpP4Nz5X11011) (by decide +kernel) pP4Nz5X110110 pP4Nz5X110111
private theorem pP4Nz5X1101 : Done 16 4 xcheckJobP4NB51 :=
  Done.join (x := xcheckJobP4NB51) (by decide +kernel) pP4Nz5X11010 pP4Nz5X11011
theorem checkJobP4NB5 : Done 16 4 ((((Job.root (roots false) 4 false ordinary0).child true).child true).child false) :=
  Done.join (x := ((((Job.root (roots false) 4 false ordinary0).child true).child true).child false)) (by decide +kernel) pP4Nz5X1100 pP4Nz5X1101

#print axioms FivePairs.ChartData.checkJobP4NB5

theorem checkJobP4NB6 : Done 16 4 (((((Job.root (roots false) 4 false ordinary0).child true).child true).child true).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobP4NB6

theorem checkJobP4NB7 : Done 16 4 (((((((Job.root (roots false) 4 false ordinary0).child true).child true).child true).child true).child false).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobP4NB7

theorem checkJobP4NB8 : Done 16 4 ((((((((Job.root (roots false) 4 false ordinary0).child true).child true).child true).child true).child false).child true).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobP4NB8

theorem checkJobP4NB9 : Done 16 4 ((((((((((((Job.root (roots false) 4 false ordinary0).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobP4NB9

end FivePairs.ChartData
