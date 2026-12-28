module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP3PB20 := (((Job.root (roots false) 3 true ordinary0).child true).child false).child false
private def xpP3Pz2X1000 := xcheckJobP3PB20.child false
private def xpP3Pz2X10000 := xpP3Pz2X1000.child false
private def xpP3Pz2X100000 := xpP3Pz2X10000.child false
private def xpP3Pz2X1000000 := xpP3Pz2X100000.child false
private theorem pP3Pz2X1000000 : Done 16 3 xpP3Pz2X1000000 := ⟨by decide +kernel⟩
private def xpP3Pz2X1000001 := xpP3Pz2X100000.child true
private theorem pP3Pz2X1000001 : Done 16 3 xpP3Pz2X1000001 := ⟨by decide +kernel⟩
private theorem pP3Pz2X100000 : Done 16 3 xpP3Pz2X100000 :=
  Done.join (x := xpP3Pz2X100000) (by decide +kernel) pP3Pz2X1000000 pP3Pz2X1000001
private def xpP3Pz2X100001 := xpP3Pz2X10000.child true
private theorem pP3Pz2X100001 : Done 16 3 xpP3Pz2X100001 := ⟨by decide +kernel⟩
private theorem pP3Pz2X10000 : Done 16 3 xpP3Pz2X10000 :=
  Done.join (x := xpP3Pz2X10000) (by decide +kernel) pP3Pz2X100000 pP3Pz2X100001
private def xpP3Pz2X10001 := xpP3Pz2X1000.child true
private theorem pP3Pz2X10001 : Done 16 3 xpP3Pz2X10001 := ⟨by decide +kernel⟩
private theorem pP3Pz2X1000 : Done 16 3 xpP3Pz2X1000 :=
  Done.join (x := xpP3Pz2X1000) (by decide +kernel) pP3Pz2X10000 pP3Pz2X10001
private def xpP3Pz2X1001 := xcheckJobP3PB20.child true
private theorem pP3Pz2X1001 : Done 16 3 xpP3Pz2X1001 := ⟨by decide +kernel⟩
private theorem pP3Pz2X100 : Done 16 3 xcheckJobP3PB20 :=
  Done.join (x := xcheckJobP3PB20) (by decide +kernel) pP3Pz2X1000 pP3Pz2X1001
private def xcheckJobP3PB21 := (((Job.root (roots false) 3 true ordinary0).child true).child false).child true
private theorem pP3Pz2X101 : Done 16 3 xcheckJobP3PB21 := ⟨by decide +kernel⟩
theorem checkJobP3PB2 : Done 16 3 (((Job.root (roots false) 3 true ordinary0).child true).child false) :=
  Done.join (x := (((Job.root (roots false) 3 true ordinary0).child true).child false)) (by decide +kernel) pP3Pz2X100 pP3Pz2X101

#print axioms FivePairs.ChartData.checkJobP3PB2

private def xcheckJobP3PB30 := ((((Job.root (roots false) 3 true ordinary0).child true).child true).child false).child false
private theorem pP3Pz3X1100 : Done 16 3 xcheckJobP3PB30 := ⟨by decide +kernel⟩
private def xcheckJobP3PB31 := ((((Job.root (roots false) 3 true ordinary0).child true).child true).child false).child true
private def xpP3Pz3X11010 := xcheckJobP3PB31.child false
private theorem pP3Pz3X11010 : Done 16 3 xpP3Pz3X11010 := ⟨by decide +kernel⟩
private def xpP3Pz3X11011 := xcheckJobP3PB31.child true
private def xpP3Pz3X110110 := xpP3Pz3X11011.child false
private theorem pP3Pz3X110110 : Done 16 3 xpP3Pz3X110110 := ⟨by decide +kernel⟩
private def xpP3Pz3X110111 := xpP3Pz3X11011.child true
private theorem pP3Pz3X110111 : Done 16 3 xpP3Pz3X110111 := ⟨by decide +kernel⟩
private theorem pP3Pz3X11011 : Done 16 3 xpP3Pz3X11011 :=
  Done.join (x := xpP3Pz3X11011) (by decide +kernel) pP3Pz3X110110 pP3Pz3X110111
private theorem pP3Pz3X1101 : Done 16 3 xcheckJobP3PB31 :=
  Done.join (x := xcheckJobP3PB31) (by decide +kernel) pP3Pz3X11010 pP3Pz3X11011
theorem checkJobP3PB3 : Done 16 3 ((((Job.root (roots false) 3 true ordinary0).child true).child true).child false) :=
  Done.join (x := ((((Job.root (roots false) 3 true ordinary0).child true).child true).child false)) (by decide +kernel) pP3Pz3X1100 pP3Pz3X1101

#print axioms FivePairs.ChartData.checkJobP3PB3

theorem checkJobP3PB4 : Done 16 3 (((((Job.root (roots false) 3 true ordinary0).child true).child true).child true).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobP3PB4

private def xcheckJobP3PB50 := ((((((Job.root (roots false) 3 true ordinary0).child true).child true).child true).child true).child false).child false
private theorem pP3Pz5X111100 : Done 16 3 xcheckJobP3PB50 := ⟨by decide +kernel⟩
private def xcheckJobP3PB51 := ((((((Job.root (roots false) 3 true ordinary0).child true).child true).child true).child true).child false).child true
private def xpP3Pz5X1111010 := xcheckJobP3PB51.child false
private theorem pP3Pz5X1111010 : Done 16 3 xpP3Pz5X1111010 := ⟨by decide +kernel⟩
private def xpP3Pz5X1111011 := xcheckJobP3PB51.child true
private def xpP3Pz5X11110110 := xpP3Pz5X1111011.child false
private theorem pP3Pz5X11110110 : Done 16 3 xpP3Pz5X11110110 := ⟨by decide +kernel⟩
private def xpP3Pz5X11110111 := xpP3Pz5X1111011.child true
private def xpP3Pz5X111101110 := xpP3Pz5X11110111.child false
private theorem pP3Pz5X111101110 : Done 16 3 xpP3Pz5X111101110 := ⟨by decide +kernel⟩
private def xpP3Pz5X111101111 := xpP3Pz5X11110111.child true
private def xpP3Pz5X1111011110 := xpP3Pz5X111101111.child false
private def xpP3Pz5X11110111100 := xpP3Pz5X1111011110.child false
private theorem pP3Pz5X11110111100 : Done 16 3 xpP3Pz5X11110111100 := ⟨by decide +kernel⟩
private def xpP3Pz5X11110111101 := xpP3Pz5X1111011110.child true
private def xpP3Pz5X111101111010 := xpP3Pz5X11110111101.child false
private theorem pP3Pz5X111101111010 : Done 16 3 xpP3Pz5X111101111010 := ⟨by decide +kernel⟩
private def xpP3Pz5X111101111011 := xpP3Pz5X11110111101.child true
private def xpP3Pz5X1111011110110 := xpP3Pz5X111101111011.child false
private theorem pP3Pz5X1111011110110 : Done 16 3 xpP3Pz5X1111011110110 := ⟨by decide +kernel⟩
private def xpP3Pz5X1111011110111 := xpP3Pz5X111101111011.child true
private def xpP3Pz5X11110111101110 := xpP3Pz5X1111011110111.child false
private theorem pP3Pz5X11110111101110 : Done 16 3 xpP3Pz5X11110111101110 := ⟨by decide +kernel⟩
private def xpP3Pz5X11110111101111 := xpP3Pz5X1111011110111.child true
private def xpP3Pz5X111101111011110 := xpP3Pz5X11110111101111.child false
private theorem pP3Pz5X111101111011110 : Done 16 3 xpP3Pz5X111101111011110 := ⟨by decide +kernel⟩
private def xpP3Pz5X111101111011111 := xpP3Pz5X11110111101111.child true
private def xpP3Pz5X1111011110111110 := xpP3Pz5X111101111011111.child false
private theorem pP3Pz5X1111011110111110 : Done 16 3 xpP3Pz5X1111011110111110 := ⟨by decide +kernel⟩
private def xpP3Pz5X1111011110111111 := xpP3Pz5X111101111011111.child true
private def xpP3Pz5X11110111101111110 := xpP3Pz5X1111011110111111.child false
private theorem pP3Pz5X11110111101111110 : Done 16 3 xpP3Pz5X11110111101111110 := ⟨by decide +kernel⟩
private def xpP3Pz5X11110111101111111 := xpP3Pz5X1111011110111111.child true
private theorem pP3Pz5X11110111101111111 : Done 16 3 xpP3Pz5X11110111101111111 := ⟨by decide +kernel⟩
private theorem pP3Pz5X1111011110111111 : Done 16 3 xpP3Pz5X1111011110111111 :=
  Done.join (x := xpP3Pz5X1111011110111111) (by decide +kernel) pP3Pz5X11110111101111110 pP3Pz5X11110111101111111
private theorem pP3Pz5X111101111011111 : Done 16 3 xpP3Pz5X111101111011111 :=
  Done.join (x := xpP3Pz5X111101111011111) (by decide +kernel) pP3Pz5X1111011110111110 pP3Pz5X1111011110111111
private theorem pP3Pz5X11110111101111 : Done 16 3 xpP3Pz5X11110111101111 :=
  Done.join (x := xpP3Pz5X11110111101111) (by decide +kernel) pP3Pz5X111101111011110 pP3Pz5X111101111011111
private theorem pP3Pz5X1111011110111 : Done 16 3 xpP3Pz5X1111011110111 :=
  Done.join (x := xpP3Pz5X1111011110111) (by decide +kernel) pP3Pz5X11110111101110 pP3Pz5X11110111101111
private theorem pP3Pz5X111101111011 : Done 16 3 xpP3Pz5X111101111011 :=
  Done.join (x := xpP3Pz5X111101111011) (by decide +kernel) pP3Pz5X1111011110110 pP3Pz5X1111011110111
private theorem pP3Pz5X11110111101 : Done 16 3 xpP3Pz5X11110111101 :=
  Done.join (x := xpP3Pz5X11110111101) (by decide +kernel) pP3Pz5X111101111010 pP3Pz5X111101111011
private theorem pP3Pz5X1111011110 : Done 16 3 xpP3Pz5X1111011110 :=
  Done.join (x := xpP3Pz5X1111011110) (by decide +kernel) pP3Pz5X11110111100 pP3Pz5X11110111101
private def xpP3Pz5X1111011111 := xpP3Pz5X111101111.child true
private def xpP3Pz5X11110111110 := xpP3Pz5X1111011111.child false
private theorem pP3Pz5X11110111110 : Done 16 3 xpP3Pz5X11110111110 := ⟨by decide +kernel⟩
private def xpP3Pz5X11110111111 := xpP3Pz5X1111011111.child true
private def xpP3Pz5X111101111110 := xpP3Pz5X11110111111.child false
private theorem pP3Pz5X111101111110 : Done 16 3 xpP3Pz5X111101111110 := ⟨by decide +kernel⟩
private def xpP3Pz5X111101111111 := xpP3Pz5X11110111111.child true
private def xpP3Pz5X1111011111110 := xpP3Pz5X111101111111.child false
private theorem pP3Pz5X1111011111110 : Done 16 3 xpP3Pz5X1111011111110 := ⟨by decide +kernel⟩
private def xpP3Pz5X1111011111111 := xpP3Pz5X111101111111.child true
private def xpP3Pz5X11110111111110 := xpP3Pz5X1111011111111.child false
private theorem pP3Pz5X11110111111110 : Done 16 3 xpP3Pz5X11110111111110 := ⟨by decide +kernel⟩
private def xpP3Pz5X11110111111111 := xpP3Pz5X1111011111111.child true
private def xpP3Pz5X111101111111110 := xpP3Pz5X11110111111111.child false
private def xpP3Pz5X1111011111111100 := xpP3Pz5X111101111111110.child false
private theorem pP3Pz5X1111011111111100 : Done 16 3 xpP3Pz5X1111011111111100 := ⟨by decide +kernel⟩
private def xpP3Pz5X1111011111111101 := xpP3Pz5X111101111111110.child true
private def xpP3Pz5X11110111111111010 := xpP3Pz5X1111011111111101.child false
private def xpP3Pz5X111101111111110100 := xpP3Pz5X11110111111111010.child false
private theorem pP3Pz5X111101111111110100 : Done 16 3 xpP3Pz5X111101111111110100 := ⟨by decide +kernel⟩
private def xpP3Pz5X111101111111110101 := xpP3Pz5X11110111111111010.child true
private def xpP3Pz5X1111011111111101010 := xpP3Pz5X111101111111110101.child false
private theorem pP3Pz5X1111011111111101010 : Done 16 3 xpP3Pz5X1111011111111101010 := ⟨by decide +kernel⟩
private def xpP3Pz5X1111011111111101011 := xpP3Pz5X111101111111110101.child true
private theorem pP3Pz5X1111011111111101011 : Done 16 3 xpP3Pz5X1111011111111101011 := ⟨by decide +kernel⟩
private theorem pP3Pz5X111101111111110101 : Done 16 3 xpP3Pz5X111101111111110101 :=
  Done.join (x := xpP3Pz5X111101111111110101) (by decide +kernel) pP3Pz5X1111011111111101010 pP3Pz5X1111011111111101011
private theorem pP3Pz5X11110111111111010 : Done 16 3 xpP3Pz5X11110111111111010 :=
  Done.join (x := xpP3Pz5X11110111111111010) (by decide +kernel) pP3Pz5X111101111111110100 pP3Pz5X111101111111110101
private def xpP3Pz5X11110111111111011 := xpP3Pz5X1111011111111101.child true
private def xpP3Pz5X111101111111110110 := xpP3Pz5X11110111111111011.child false
private theorem pP3Pz5X111101111111110110 : Done 16 3 xpP3Pz5X111101111111110110 := ⟨by decide +kernel⟩
private def xpP3Pz5X111101111111110111 := xpP3Pz5X11110111111111011.child true
private def xpP3Pz5X1111011111111101110 := xpP3Pz5X111101111111110111.child false
private theorem pP3Pz5X1111011111111101110 : Done 16 3 xpP3Pz5X1111011111111101110 := ⟨by decide +kernel⟩
private def xpP3Pz5X1111011111111101111 := xpP3Pz5X111101111111110111.child true
private def xpP3Pz5X11110111111111011110 := xpP3Pz5X1111011111111101111.child false
private def xpP3Pz5X111101111111110111100 := xpP3Pz5X11110111111111011110.child false
private theorem pP3Pz5X111101111111110111100 : Done 16 3 xpP3Pz5X111101111111110111100 := ⟨by decide +kernel⟩
private def xpP3Pz5X111101111111110111101 := xpP3Pz5X11110111111111011110.child true
private def xpP3Pz5X1111011111111101111010 := xpP3Pz5X111101111111110111101.child false
private theorem pP3Pz5X1111011111111101111010 : Done 16 3 xpP3Pz5X1111011111111101111010 := ⟨by decide +kernel⟩
private def xpP3Pz5X1111011111111101111011 := xpP3Pz5X111101111111110111101.child true
private def xpP3Pz5X11110111111111011110110 := xpP3Pz5X1111011111111101111011.child false
private theorem pP3Pz5X11110111111111011110110 : Done 16 3 xpP3Pz5X11110111111111011110110 := ⟨by decide +kernel⟩
private def xpP3Pz5X11110111111111011110111 := xpP3Pz5X1111011111111101111011.child true
private def xpP3Pz5X111101111111110111101110 := xpP3Pz5X11110111111111011110111.child false
private theorem pP3Pz5X111101111111110111101110 : Done 16 3 xpP3Pz5X111101111111110111101110 := ⟨by decide +kernel⟩
private def xpP3Pz5X111101111111110111101111 := xpP3Pz5X11110111111111011110111.child true
private def xpP3Pz5X1111011111111101111011110 := xpP3Pz5X111101111111110111101111.child false
private theorem pP3Pz5X1111011111111101111011110 : Done 16 3 xpP3Pz5X1111011111111101111011110 := ⟨by decide +kernel⟩
private def xpP3Pz5X1111011111111101111011111 := xpP3Pz5X111101111111110111101111.child true
private def xpP3Pz5X11110111111111011110111110 := xpP3Pz5X1111011111111101111011111.child false
private theorem pP3Pz5X11110111111111011110111110 : Done 16 3 xpP3Pz5X11110111111111011110111110 := ⟨by decide +kernel⟩
private def xpP3Pz5X11110111111111011110111111 := xpP3Pz5X1111011111111101111011111.child true
private theorem pP3Pz5X11110111111111011110111111 : Done 16 3 xpP3Pz5X11110111111111011110111111 := ⟨by decide +kernel⟩
private theorem pP3Pz5X1111011111111101111011111 : Done 16 3 xpP3Pz5X1111011111111101111011111 :=
  Done.join (x := xpP3Pz5X1111011111111101111011111) (by decide +kernel) pP3Pz5X11110111111111011110111110 pP3Pz5X11110111111111011110111111
private theorem pP3Pz5X111101111111110111101111 : Done 16 3 xpP3Pz5X111101111111110111101111 :=
  Done.join (x := xpP3Pz5X111101111111110111101111) (by decide +kernel) pP3Pz5X1111011111111101111011110 pP3Pz5X1111011111111101111011111
private theorem pP3Pz5X11110111111111011110111 : Done 16 3 xpP3Pz5X11110111111111011110111 :=
  Done.join (x := xpP3Pz5X11110111111111011110111) (by decide +kernel) pP3Pz5X111101111111110111101110 pP3Pz5X111101111111110111101111
private theorem pP3Pz5X1111011111111101111011 : Done 16 3 xpP3Pz5X1111011111111101111011 :=
  Done.join (x := xpP3Pz5X1111011111111101111011) (by decide +kernel) pP3Pz5X11110111111111011110110 pP3Pz5X11110111111111011110111
private theorem pP3Pz5X111101111111110111101 : Done 16 3 xpP3Pz5X111101111111110111101 :=
  Done.join (x := xpP3Pz5X111101111111110111101) (by decide +kernel) pP3Pz5X1111011111111101111010 pP3Pz5X1111011111111101111011
private theorem pP3Pz5X11110111111111011110 : Done 16 3 xpP3Pz5X11110111111111011110 :=
  Done.join (x := xpP3Pz5X11110111111111011110) (by decide +kernel) pP3Pz5X111101111111110111100 pP3Pz5X111101111111110111101
private def xpP3Pz5X11110111111111011111 := xpP3Pz5X1111011111111101111.child true
private def xpP3Pz5X111101111111110111110 := xpP3Pz5X11110111111111011111.child false
private theorem pP3Pz5X111101111111110111110 : Done 16 3 xpP3Pz5X111101111111110111110 := ⟨by decide +kernel⟩
private def xpP3Pz5X111101111111110111111 := xpP3Pz5X11110111111111011111.child true
private def xpP3Pz5X1111011111111101111110 := xpP3Pz5X111101111111110111111.child false
private theorem pP3Pz5X1111011111111101111110 : Done 16 3 xpP3Pz5X1111011111111101111110 := ⟨by decide +kernel⟩
private def xpP3Pz5X1111011111111101111111 := xpP3Pz5X111101111111110111111.child true
private theorem pP3Pz5X1111011111111101111111 : Done 16 3 xpP3Pz5X1111011111111101111111 := ⟨by decide +kernel⟩
private theorem pP3Pz5X111101111111110111111 : Done 16 3 xpP3Pz5X111101111111110111111 :=
  Done.join (x := xpP3Pz5X111101111111110111111) (by decide +kernel) pP3Pz5X1111011111111101111110 pP3Pz5X1111011111111101111111
private theorem pP3Pz5X11110111111111011111 : Done 16 3 xpP3Pz5X11110111111111011111 :=
  Done.join (x := xpP3Pz5X11110111111111011111) (by decide +kernel) pP3Pz5X111101111111110111110 pP3Pz5X111101111111110111111
private theorem pP3Pz5X1111011111111101111 : Done 16 3 xpP3Pz5X1111011111111101111 :=
  Done.join (x := xpP3Pz5X1111011111111101111) (by decide +kernel) pP3Pz5X11110111111111011110 pP3Pz5X11110111111111011111
private theorem pP3Pz5X111101111111110111 : Done 16 3 xpP3Pz5X111101111111110111 :=
  Done.join (x := xpP3Pz5X111101111111110111) (by decide +kernel) pP3Pz5X1111011111111101110 pP3Pz5X1111011111111101111
private theorem pP3Pz5X11110111111111011 : Done 16 3 xpP3Pz5X11110111111111011 :=
  Done.join (x := xpP3Pz5X11110111111111011) (by decide +kernel) pP3Pz5X111101111111110110 pP3Pz5X111101111111110111
private theorem pP3Pz5X1111011111111101 : Done 16 3 xpP3Pz5X1111011111111101 :=
  Done.join (x := xpP3Pz5X1111011111111101) (by decide +kernel) pP3Pz5X11110111111111010 pP3Pz5X11110111111111011
private theorem pP3Pz5X111101111111110 : Done 16 3 xpP3Pz5X111101111111110 :=
  Done.join (x := xpP3Pz5X111101111111110) (by decide +kernel) pP3Pz5X1111011111111100 pP3Pz5X1111011111111101
private def xpP3Pz5X111101111111111 := xpP3Pz5X11110111111111.child true
private theorem pP3Pz5X111101111111111 : Done 16 3 xpP3Pz5X111101111111111 := ⟨by decide +kernel⟩
private theorem pP3Pz5X11110111111111 : Done 16 3 xpP3Pz5X11110111111111 :=
  Done.join (x := xpP3Pz5X11110111111111) (by decide +kernel) pP3Pz5X111101111111110 pP3Pz5X111101111111111
private theorem pP3Pz5X1111011111111 : Done 16 3 xpP3Pz5X1111011111111 :=
  Done.join (x := xpP3Pz5X1111011111111) (by decide +kernel) pP3Pz5X11110111111110 pP3Pz5X11110111111111
private theorem pP3Pz5X111101111111 : Done 16 3 xpP3Pz5X111101111111 :=
  Done.join (x := xpP3Pz5X111101111111) (by decide +kernel) pP3Pz5X1111011111110 pP3Pz5X1111011111111
private theorem pP3Pz5X11110111111 : Done 16 3 xpP3Pz5X11110111111 :=
  Done.join (x := xpP3Pz5X11110111111) (by decide +kernel) pP3Pz5X111101111110 pP3Pz5X111101111111
private theorem pP3Pz5X1111011111 : Done 16 3 xpP3Pz5X1111011111 :=
  Done.join (x := xpP3Pz5X1111011111) (by decide +kernel) pP3Pz5X11110111110 pP3Pz5X11110111111
private theorem pP3Pz5X111101111 : Done 16 3 xpP3Pz5X111101111 :=
  Done.join (x := xpP3Pz5X111101111) (by decide +kernel) pP3Pz5X1111011110 pP3Pz5X1111011111
private theorem pP3Pz5X11110111 : Done 16 3 xpP3Pz5X11110111 :=
  Done.join (x := xpP3Pz5X11110111) (by decide +kernel) pP3Pz5X111101110 pP3Pz5X111101111
private theorem pP3Pz5X1111011 : Done 16 3 xpP3Pz5X1111011 :=
  Done.join (x := xpP3Pz5X1111011) (by decide +kernel) pP3Pz5X11110110 pP3Pz5X11110111
private theorem pP3Pz5X111101 : Done 16 3 xcheckJobP3PB51 :=
  Done.join (x := xcheckJobP3PB51) (by decide +kernel) pP3Pz5X1111010 pP3Pz5X1111011
theorem checkJobP3PB5 : Done 16 3 ((((((Job.root (roots false) 3 true ordinary0).child true).child true).child true).child true).child false) :=
  Done.join (x := ((((((Job.root (roots false) 3 true ordinary0).child true).child true).child true).child true).child false)) (by decide +kernel) pP3Pz5X111100 pP3Pz5X111101

#print axioms FivePairs.ChartData.checkJobP3PB5

end FivePairs.ChartData
