module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP4PB30 := (((Job.root (roots false) 4 true ordinary0).child true).child false).child false
private def xpP4Pz3X1000 := xcheckJobP4PB30.child false
private theorem pP4Pz3X1000 : Done 16 4 xpP4Pz3X1000 := ⟨by decide +kernel⟩
private def xpP4Pz3X1001 := xcheckJobP4PB30.child true
private def xpP4Pz3X10010 := xpP4Pz3X1001.child false
private theorem pP4Pz3X10010 : Done 16 4 xpP4Pz3X10010 := ⟨by decide +kernel⟩
private def xpP4Pz3X10011 := xpP4Pz3X1001.child true
private theorem pP4Pz3X10011 : Done 16 4 xpP4Pz3X10011 := ⟨by decide +kernel⟩
private theorem pP4Pz3X1001 : Done 16 4 xpP4Pz3X1001 :=
  Done.join (x := xpP4Pz3X1001) (by decide +kernel) pP4Pz3X10010 pP4Pz3X10011
private theorem pP4Pz3X100 : Done 16 4 xcheckJobP4PB30 :=
  Done.join (x := xcheckJobP4PB30) (by decide +kernel) pP4Pz3X1000 pP4Pz3X1001
private def xcheckJobP4PB31 := (((Job.root (roots false) 4 true ordinary0).child true).child false).child true
private def xpP4Pz3X1010 := xcheckJobP4PB31.child false
private def xpP4Pz3X10100 := xpP4Pz3X1010.child false
private def xpP4Pz3X101000 := xpP4Pz3X10100.child false
private theorem pP4Pz3X101000 : Done 16 4 xpP4Pz3X101000 := ⟨by decide +kernel⟩
private def xpP4Pz3X101001 := xpP4Pz3X10100.child true
private theorem pP4Pz3X101001 : Done 16 4 xpP4Pz3X101001 := ⟨by decide +kernel⟩
private theorem pP4Pz3X10100 : Done 16 4 xpP4Pz3X10100 :=
  Done.join (x := xpP4Pz3X10100) (by decide +kernel) pP4Pz3X101000 pP4Pz3X101001
private def xpP4Pz3X10101 := xpP4Pz3X1010.child true
private theorem pP4Pz3X10101 : Done 16 4 xpP4Pz3X10101 := ⟨by decide +kernel⟩
private theorem pP4Pz3X1010 : Done 16 4 xpP4Pz3X1010 :=
  Done.join (x := xpP4Pz3X1010) (by decide +kernel) pP4Pz3X10100 pP4Pz3X10101
private def xpP4Pz3X1011 := xcheckJobP4PB31.child true
private theorem pP4Pz3X1011 : Done 16 4 xpP4Pz3X1011 := ⟨by decide +kernel⟩
private theorem pP4Pz3X101 : Done 16 4 xcheckJobP4PB31 :=
  Done.join (x := xcheckJobP4PB31) (by decide +kernel) pP4Pz3X1010 pP4Pz3X1011
theorem checkJobP4PB3 : Done 16 4 (((Job.root (roots false) 4 true ordinary0).child true).child false) :=
  Done.join (x := (((Job.root (roots false) 4 true ordinary0).child true).child false)) (by decide +kernel) pP4Pz3X100 pP4Pz3X101

#print axioms FivePairs.ChartData.checkJobP4PB3

private def xcheckJobP4PB40 := ((((Job.root (roots false) 4 true ordinary0).child true).child true).child false).child false
private theorem pP4Pz4X1100 : Done 16 4 xcheckJobP4PB40 := ⟨by decide +kernel⟩
private def xcheckJobP4PB41 := ((((Job.root (roots false) 4 true ordinary0).child true).child true).child false).child true
private def xpP4Pz4X11010 := xcheckJobP4PB41.child false
private theorem pP4Pz4X11010 : Done 16 4 xpP4Pz4X11010 := ⟨by decide +kernel⟩
private def xpP4Pz4X11011 := xcheckJobP4PB41.child true
private def xpP4Pz4X110110 := xpP4Pz4X11011.child false
private theorem pP4Pz4X110110 : Done 16 4 xpP4Pz4X110110 := ⟨by decide +kernel⟩
private def xpP4Pz4X110111 := xpP4Pz4X11011.child true
private theorem pP4Pz4X110111 : Done 16 4 xpP4Pz4X110111 := ⟨by decide +kernel⟩
private theorem pP4Pz4X11011 : Done 16 4 xpP4Pz4X11011 :=
  Done.join (x := xpP4Pz4X11011) (by decide +kernel) pP4Pz4X110110 pP4Pz4X110111
private theorem pP4Pz4X1101 : Done 16 4 xcheckJobP4PB41 :=
  Done.join (x := xcheckJobP4PB41) (by decide +kernel) pP4Pz4X11010 pP4Pz4X11011
theorem checkJobP4PB4 : Done 16 4 ((((Job.root (roots false) 4 true ordinary0).child true).child true).child false) :=
  Done.join (x := ((((Job.root (roots false) 4 true ordinary0).child true).child true).child false)) (by decide +kernel) pP4Pz4X1100 pP4Pz4X1101

#print axioms FivePairs.ChartData.checkJobP4PB4

theorem checkJobP4PB5 : Done 16 4 (((((Job.root (roots false) 4 true ordinary0).child true).child true).child true).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobP4PB5

theorem checkJobP4PB6 : Done 16 4 (((((((Job.root (roots false) 4 true ordinary0).child true).child true).child true).child true).child false).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobP4PB6

theorem checkJobP4PB7 : Done 16 4 ((((((((Job.root (roots false) 4 true ordinary0).child true).child true).child true).child true).child false).child true).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobP4PB7

theorem checkJobP4PB8 : Done 16 4 ((((((((((((Job.root (roots false) 4 true ordinary0).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobP4PB8

private def xcheckJobP4PB90 := (((((((((((((Job.root (roots false) 4 true ordinary0).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child false).child false
private theorem pP4Pz9X1111011110100 : Done 16 4 xcheckJobP4PB90 := ⟨by decide +kernel⟩
private def xcheckJobP4PB91 := (((((((((((((Job.root (roots false) 4 true ordinary0).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child false).child true
private def xpP4Pz9X11110111101010 := xcheckJobP4PB91.child false
private def xpP4Pz9X111101111010100 := xpP4Pz9X11110111101010.child false
private theorem pP4Pz9X111101111010100 : Done 16 4 xpP4Pz9X111101111010100 := ⟨by decide +kernel⟩
private def xpP4Pz9X111101111010101 := xpP4Pz9X11110111101010.child true
private def xpP4Pz9X1111011110101010 := xpP4Pz9X111101111010101.child false
private theorem pP4Pz9X1111011110101010 : Done 16 4 xpP4Pz9X1111011110101010 := ⟨by decide +kernel⟩
private def xpP4Pz9X1111011110101011 := xpP4Pz9X111101111010101.child true
private def xpP4Pz9X11110111101010110 := xpP4Pz9X1111011110101011.child false
private theorem pP4Pz9X11110111101010110 : Done 16 4 xpP4Pz9X11110111101010110 := ⟨by decide +kernel⟩
private def xpP4Pz9X11110111101010111 := xpP4Pz9X1111011110101011.child true
private def xpP4Pz9X111101111010101110 := xpP4Pz9X11110111101010111.child false
private theorem pP4Pz9X111101111010101110 : Done 16 4 xpP4Pz9X111101111010101110 := ⟨by decide +kernel⟩
private def xpP4Pz9X111101111010101111 := xpP4Pz9X11110111101010111.child true
private theorem pP4Pz9X111101111010101111 : Done 16 4 xpP4Pz9X111101111010101111 := ⟨by decide +kernel⟩
private theorem pP4Pz9X11110111101010111 : Done 16 4 xpP4Pz9X11110111101010111 :=
  Done.join (x := xpP4Pz9X11110111101010111) (by decide +kernel) pP4Pz9X111101111010101110 pP4Pz9X111101111010101111
private theorem pP4Pz9X1111011110101011 : Done 16 4 xpP4Pz9X1111011110101011 :=
  Done.join (x := xpP4Pz9X1111011110101011) (by decide +kernel) pP4Pz9X11110111101010110 pP4Pz9X11110111101010111
private theorem pP4Pz9X111101111010101 : Done 16 4 xpP4Pz9X111101111010101 :=
  Done.join (x := xpP4Pz9X111101111010101) (by decide +kernel) pP4Pz9X1111011110101010 pP4Pz9X1111011110101011
private theorem pP4Pz9X11110111101010 : Done 16 4 xpP4Pz9X11110111101010 :=
  Done.join (x := xpP4Pz9X11110111101010) (by decide +kernel) pP4Pz9X111101111010100 pP4Pz9X111101111010101
private def xpP4Pz9X11110111101011 := xcheckJobP4PB91.child true
private theorem pP4Pz9X11110111101011 : Done 16 4 xpP4Pz9X11110111101011 := ⟨by decide +kernel⟩
private theorem pP4Pz9X1111011110101 : Done 16 4 xcheckJobP4PB91 :=
  Done.join (x := xcheckJobP4PB91) (by decide +kernel) pP4Pz9X11110111101010 pP4Pz9X11110111101011
theorem checkJobP4PB9 : Done 16 4 (((((((((((((Job.root (roots false) 4 true ordinary0).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child false) :=
  Done.join (x := (((((((((((((Job.root (roots false) 4 true ordinary0).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child false)) (by decide +kernel) pP4Pz9X1111011110100 pP4Pz9X1111011110101

#print axioms FivePairs.ChartData.checkJobP4PB9

end FivePairs.ChartData
