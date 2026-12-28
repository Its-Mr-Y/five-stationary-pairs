module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP2PB250 := (((Job.root (roots false) 2 true ordinary0).child true).child false).child false
private def xpP2Pz25X1000 := xcheckJobP2PB250.child false
private def xpP2Pz25X10000 := xpP2Pz25X1000.child false
private def xpP2Pz25X100000 := xpP2Pz25X10000.child false
private theorem pP2Pz25X100000 : Done 16 2 xpP2Pz25X100000 := ⟨by decide +kernel⟩
private def xpP2Pz25X100001 := xpP2Pz25X10000.child true
private theorem pP2Pz25X100001 : Done 16 2 xpP2Pz25X100001 := ⟨by decide +kernel⟩
private theorem pP2Pz25X10000 : Done 16 2 xpP2Pz25X10000 :=
  Done.join (x := xpP2Pz25X10000) (by decide +kernel) pP2Pz25X100000 pP2Pz25X100001
private def xpP2Pz25X10001 := xpP2Pz25X1000.child true
private theorem pP2Pz25X10001 : Done 16 2 xpP2Pz25X10001 := ⟨by decide +kernel⟩
private theorem pP2Pz25X1000 : Done 16 2 xpP2Pz25X1000 :=
  Done.join (x := xpP2Pz25X1000) (by decide +kernel) pP2Pz25X10000 pP2Pz25X10001
private def xpP2Pz25X1001 := xcheckJobP2PB250.child true
private theorem pP2Pz25X1001 : Done 16 2 xpP2Pz25X1001 := ⟨by decide +kernel⟩
private theorem pP2Pz25X100 : Done 16 2 xcheckJobP2PB250 :=
  Done.join (x := xcheckJobP2PB250) (by decide +kernel) pP2Pz25X1000 pP2Pz25X1001
private def xcheckJobP2PB251 := (((Job.root (roots false) 2 true ordinary0).child true).child false).child true
private def xpP2Pz25X1010 := xcheckJobP2PB251.child false
private def xpP2Pz25X10100 := xpP2Pz25X1010.child false
private def xpP2Pz25X101000 := xpP2Pz25X10100.child false
private theorem pP2Pz25X101000 : Done 16 2 xpP2Pz25X101000 := ⟨by decide +kernel⟩
private def xpP2Pz25X101001 := xpP2Pz25X10100.child true
private theorem pP2Pz25X101001 : Done 16 2 xpP2Pz25X101001 := ⟨by decide +kernel⟩
private theorem pP2Pz25X10100 : Done 16 2 xpP2Pz25X10100 :=
  Done.join (x := xpP2Pz25X10100) (by decide +kernel) pP2Pz25X101000 pP2Pz25X101001
private def xpP2Pz25X10101 := xpP2Pz25X1010.child true
private theorem pP2Pz25X10101 : Done 16 2 xpP2Pz25X10101 := ⟨by decide +kernel⟩
private theorem pP2Pz25X1010 : Done 16 2 xpP2Pz25X1010 :=
  Done.join (x := xpP2Pz25X1010) (by decide +kernel) pP2Pz25X10100 pP2Pz25X10101
private def xpP2Pz25X1011 := xcheckJobP2PB251.child true
private theorem pP2Pz25X1011 : Done 16 2 xpP2Pz25X1011 := ⟨by decide +kernel⟩
private theorem pP2Pz25X101 : Done 16 2 xcheckJobP2PB251 :=
  Done.join (x := xcheckJobP2PB251) (by decide +kernel) pP2Pz25X1010 pP2Pz25X1011
theorem checkJobP2PB25 : Done 16 2 (((Job.root (roots false) 2 true ordinary0).child true).child false) :=
  Done.join (x := (((Job.root (roots false) 2 true ordinary0).child true).child false)) (by decide +kernel) pP2Pz25X100 pP2Pz25X101

#print axioms FivePairs.ChartData.checkJobP2PB25

private def xcheckJobP2PB260 := ((((Job.root (roots false) 2 true ordinary0).child true).child true).child false).child false
private theorem pP2Pz26X1100 : Done 16 2 xcheckJobP2PB260 := ⟨by decide +kernel⟩
private def xcheckJobP2PB261 := ((((Job.root (roots false) 2 true ordinary0).child true).child true).child false).child true
private def xpP2Pz26X11010 := xcheckJobP2PB261.child false
private def xpP2Pz26X110100 := xpP2Pz26X11010.child false
private theorem pP2Pz26X110100 : Done 16 2 xpP2Pz26X110100 := ⟨by decide +kernel⟩
private def xpP2Pz26X110101 := xpP2Pz26X11010.child true
private def xpP2Pz26X1101010 := xpP2Pz26X110101.child false
private theorem pP2Pz26X1101010 : Done 16 2 xpP2Pz26X1101010 := ⟨by decide +kernel⟩
private def xpP2Pz26X1101011 := xpP2Pz26X110101.child true
private theorem pP2Pz26X1101011 : Done 16 2 xpP2Pz26X1101011 := ⟨by decide +kernel⟩
private theorem pP2Pz26X110101 : Done 16 2 xpP2Pz26X110101 :=
  Done.join (x := xpP2Pz26X110101) (by decide +kernel) pP2Pz26X1101010 pP2Pz26X1101011
private theorem pP2Pz26X11010 : Done 16 2 xpP2Pz26X11010 :=
  Done.join (x := xpP2Pz26X11010) (by decide +kernel) pP2Pz26X110100 pP2Pz26X110101
private def xpP2Pz26X11011 := xcheckJobP2PB261.child true
private theorem pP2Pz26X11011 : Done 16 2 xpP2Pz26X11011 := ⟨by decide +kernel⟩
private theorem pP2Pz26X1101 : Done 16 2 xcheckJobP2PB261 :=
  Done.join (x := xcheckJobP2PB261) (by decide +kernel) pP2Pz26X11010 pP2Pz26X11011
theorem checkJobP2PB26 : Done 16 2 ((((Job.root (roots false) 2 true ordinary0).child true).child true).child false) :=
  Done.join (x := ((((Job.root (roots false) 2 true ordinary0).child true).child true).child false)) (by decide +kernel) pP2Pz26X1100 pP2Pz26X1101

#print axioms FivePairs.ChartData.checkJobP2PB26

theorem checkJobP2PB27 : Done 16 2 (((((Job.root (roots false) 2 true ordinary0).child true).child true).child true).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobP2PB27

theorem checkJobP2PB28 : Done 16 2 (((((((Job.root (roots false) 2 true ordinary0).child true).child true).child true).child true).child false).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobP2PB28

private def xcheckJobP2PB290 := ((((((((Job.root (roots false) 2 true ordinary0).child true).child true).child true).child true).child false).child true).child false).child false
private theorem pP2Pz29X11110100 : Done 16 2 xcheckJobP2PB290 := ⟨by decide +kernel⟩
private def xcheckJobP2PB291 := ((((((((Job.root (roots false) 2 true ordinary0).child true).child true).child true).child true).child false).child true).child false).child true
private def xpP2Pz29X111101010 := xcheckJobP2PB291.child false
private def xpP2Pz29X1111010100 := xpP2Pz29X111101010.child false
private theorem pP2Pz29X1111010100 : Done 16 2 xpP2Pz29X1111010100 := ⟨by decide +kernel⟩
private def xpP2Pz29X1111010101 := xpP2Pz29X111101010.child true
private def xpP2Pz29X11110101010 := xpP2Pz29X1111010101.child false
private theorem pP2Pz29X11110101010 : Done 16 2 xpP2Pz29X11110101010 := ⟨by decide +kernel⟩
private def xpP2Pz29X11110101011 := xpP2Pz29X1111010101.child true
private def xpP2Pz29X111101010110 := xpP2Pz29X11110101011.child false
private def xpP2Pz29X1111010101100 := xpP2Pz29X111101010110.child false
private theorem pP2Pz29X1111010101100 : Done 16 2 xpP2Pz29X1111010101100 := ⟨by decide +kernel⟩
private def xpP2Pz29X1111010101101 := xpP2Pz29X111101010110.child true
private theorem pP2Pz29X1111010101101 : Done 16 2 xpP2Pz29X1111010101101 := ⟨by decide +kernel⟩
private theorem pP2Pz29X111101010110 : Done 16 2 xpP2Pz29X111101010110 :=
  Done.join (x := xpP2Pz29X111101010110) (by decide +kernel) pP2Pz29X1111010101100 pP2Pz29X1111010101101
private def xpP2Pz29X111101010111 := xpP2Pz29X11110101011.child true
private theorem pP2Pz29X111101010111 : Done 16 2 xpP2Pz29X111101010111 := ⟨by decide +kernel⟩
private theorem pP2Pz29X11110101011 : Done 16 2 xpP2Pz29X11110101011 :=
  Done.join (x := xpP2Pz29X11110101011) (by decide +kernel) pP2Pz29X111101010110 pP2Pz29X111101010111
private theorem pP2Pz29X1111010101 : Done 16 2 xpP2Pz29X1111010101 :=
  Done.join (x := xpP2Pz29X1111010101) (by decide +kernel) pP2Pz29X11110101010 pP2Pz29X11110101011
private theorem pP2Pz29X111101010 : Done 16 2 xpP2Pz29X111101010 :=
  Done.join (x := xpP2Pz29X111101010) (by decide +kernel) pP2Pz29X1111010100 pP2Pz29X1111010101
private def xpP2Pz29X111101011 := xcheckJobP2PB291.child true
private theorem pP2Pz29X111101011 : Done 16 2 xpP2Pz29X111101011 := ⟨by decide +kernel⟩
private theorem pP2Pz29X11110101 : Done 16 2 xcheckJobP2PB291 :=
  Done.join (x := xcheckJobP2PB291) (by decide +kernel) pP2Pz29X111101010 pP2Pz29X111101011
theorem checkJobP2PB29 : Done 16 2 ((((((((Job.root (roots false) 2 true ordinary0).child true).child true).child true).child true).child false).child true).child false) :=
  Done.join (x := ((((((((Job.root (roots false) 2 true ordinary0).child true).child true).child true).child true).child false).child true).child false)) (by decide +kernel) pP2Pz29X11110100 pP2Pz29X11110101

#print axioms FivePairs.ChartData.checkJobP2PB29

theorem checkJobP2PB30 : Done 16 2 (((((((((Job.root (roots false) 2 true ordinary0).child true).child true).child true).child true).child false).child true).child true).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobP2PB30

theorem checkJobP2PB31 : Done 16 2 ((((((((((Job.root (roots false) 2 true ordinary0).child true).child true).child true).child true).child false).child true).child true).child true).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobP2PB31

private def xcheckJobP2PB320 := ((((((((((((Job.root (roots false) 2 true ordinary0).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child false).child false
private def xpP2Pz32X1111011110000 := xcheckJobP2PB320.child false
private theorem pP2Pz32X1111011110000 : Done 16 2 xpP2Pz32X1111011110000 := ⟨by decide +kernel⟩
private def xpP2Pz32X1111011110001 := xcheckJobP2PB320.child true
private def xpP2Pz32X11110111100010 := xpP2Pz32X1111011110001.child false
private theorem pP2Pz32X11110111100010 : Done 16 2 xpP2Pz32X11110111100010 := ⟨by decide +kernel⟩
private def xpP2Pz32X11110111100011 := xpP2Pz32X1111011110001.child true
private theorem pP2Pz32X11110111100011 : Done 16 2 xpP2Pz32X11110111100011 := ⟨by decide +kernel⟩
private theorem pP2Pz32X1111011110001 : Done 16 2 xpP2Pz32X1111011110001 :=
  Done.join (x := xpP2Pz32X1111011110001) (by decide +kernel) pP2Pz32X11110111100010 pP2Pz32X11110111100011
private theorem pP2Pz32X111101111000 : Done 16 2 xcheckJobP2PB320 :=
  Done.join (x := xcheckJobP2PB320) (by decide +kernel) pP2Pz32X1111011110000 pP2Pz32X1111011110001
private def xcheckJobP2PB321 := ((((((((((((Job.root (roots false) 2 true ordinary0).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child false).child true
private theorem pP2Pz32X111101111001 : Done 16 2 xcheckJobP2PB321 := ⟨by decide +kernel⟩
theorem checkJobP2PB32 : Done 16 2 ((((((((((((Job.root (roots false) 2 true ordinary0).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child false) :=
  Done.join (x := ((((((((((((Job.root (roots false) 2 true ordinary0).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child false)) (by decide +kernel) pP2Pz32X111101111000 pP2Pz32X111101111001

#print axioms FivePairs.ChartData.checkJobP2PB32

end FivePairs.ChartData
