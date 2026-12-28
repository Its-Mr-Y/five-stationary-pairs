module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP1NB120 := (((Job.root (roots false) 1 false ordinary0).child true).child false).child false
private def xpP1Nz12X1000 := xcheckJobP1NB120.child false
private def xpP1Nz12X10000 := xpP1Nz12X1000.child false
private def xpP1Nz12X100000 := xpP1Nz12X10000.child false
private def xpP1Nz12X1000000 := xpP1Nz12X100000.child false
private theorem pP1Nz12X1000000 : Done 16 1 xpP1Nz12X1000000 := ⟨by decide +kernel⟩
private def xpP1Nz12X1000001 := xpP1Nz12X100000.child true
private theorem pP1Nz12X1000001 : Done 16 1 xpP1Nz12X1000001 := ⟨by decide +kernel⟩
private theorem pP1Nz12X100000 : Done 16 1 xpP1Nz12X100000 :=
  Done.join (x := xpP1Nz12X100000) (by decide +kernel) pP1Nz12X1000000 pP1Nz12X1000001
private def xpP1Nz12X100001 := xpP1Nz12X10000.child true
private theorem pP1Nz12X100001 : Done 16 1 xpP1Nz12X100001 := ⟨by decide +kernel⟩
private theorem pP1Nz12X10000 : Done 16 1 xpP1Nz12X10000 :=
  Done.join (x := xpP1Nz12X10000) (by decide +kernel) pP1Nz12X100000 pP1Nz12X100001
private def xpP1Nz12X10001 := xpP1Nz12X1000.child true
private theorem pP1Nz12X10001 : Done 16 1 xpP1Nz12X10001 := ⟨by decide +kernel⟩
private theorem pP1Nz12X1000 : Done 16 1 xpP1Nz12X1000 :=
  Done.join (x := xpP1Nz12X1000) (by decide +kernel) pP1Nz12X10000 pP1Nz12X10001
private def xpP1Nz12X1001 := xcheckJobP1NB120.child true
private theorem pP1Nz12X1001 : Done 16 1 xpP1Nz12X1001 := ⟨by decide +kernel⟩
private theorem pP1Nz12X100 : Done 16 1 xcheckJobP1NB120 :=
  Done.join (x := xcheckJobP1NB120) (by decide +kernel) pP1Nz12X1000 pP1Nz12X1001
private def xcheckJobP1NB121 := (((Job.root (roots false) 1 false ordinary0).child true).child false).child true
private def xpP1Nz12X1010 := xcheckJobP1NB121.child false
private def xpP1Nz12X10100 := xpP1Nz12X1010.child false
private def xpP1Nz12X101000 := xpP1Nz12X10100.child false
private def xpP1Nz12X1010000 := xpP1Nz12X101000.child false
private theorem pP1Nz12X1010000 : Done 16 1 xpP1Nz12X1010000 := ⟨by decide +kernel⟩
private def xpP1Nz12X1010001 := xpP1Nz12X101000.child true
private def xpP1Nz12X10100010 := xpP1Nz12X1010001.child false
private def xpP1Nz12X101000100 := xpP1Nz12X10100010.child false
private theorem pP1Nz12X101000100 : Done 16 1 xpP1Nz12X101000100 := ⟨by decide +kernel⟩
private def xpP1Nz12X101000101 := xpP1Nz12X10100010.child true
private theorem pP1Nz12X101000101 : Done 16 1 xpP1Nz12X101000101 := ⟨by decide +kernel⟩
private theorem pP1Nz12X10100010 : Done 16 1 xpP1Nz12X10100010 :=
  Done.join (x := xpP1Nz12X10100010) (by decide +kernel) pP1Nz12X101000100 pP1Nz12X101000101
private def xpP1Nz12X10100011 := xpP1Nz12X1010001.child true
private theorem pP1Nz12X10100011 : Done 16 1 xpP1Nz12X10100011 := ⟨by decide +kernel⟩
private theorem pP1Nz12X1010001 : Done 16 1 xpP1Nz12X1010001 :=
  Done.join (x := xpP1Nz12X1010001) (by decide +kernel) pP1Nz12X10100010 pP1Nz12X10100011
private theorem pP1Nz12X101000 : Done 16 1 xpP1Nz12X101000 :=
  Done.join (x := xpP1Nz12X101000) (by decide +kernel) pP1Nz12X1010000 pP1Nz12X1010001
private def xpP1Nz12X101001 := xpP1Nz12X10100.child true
private theorem pP1Nz12X101001 : Done 16 1 xpP1Nz12X101001 := ⟨by decide +kernel⟩
private theorem pP1Nz12X10100 : Done 16 1 xpP1Nz12X10100 :=
  Done.join (x := xpP1Nz12X10100) (by decide +kernel) pP1Nz12X101000 pP1Nz12X101001
private def xpP1Nz12X10101 := xpP1Nz12X1010.child true
private theorem pP1Nz12X10101 : Done 16 1 xpP1Nz12X10101 := ⟨by decide +kernel⟩
private theorem pP1Nz12X1010 : Done 16 1 xpP1Nz12X1010 :=
  Done.join (x := xpP1Nz12X1010) (by decide +kernel) pP1Nz12X10100 pP1Nz12X10101
private def xpP1Nz12X1011 := xcheckJobP1NB121.child true
private theorem pP1Nz12X1011 : Done 16 1 xpP1Nz12X1011 := ⟨by decide +kernel⟩
private theorem pP1Nz12X101 : Done 16 1 xcheckJobP1NB121 :=
  Done.join (x := xcheckJobP1NB121) (by decide +kernel) pP1Nz12X1010 pP1Nz12X1011
theorem checkJobP1NB12 : Done 16 1 (((Job.root (roots false) 1 false ordinary0).child true).child false) :=
  Done.join (x := (((Job.root (roots false) 1 false ordinary0).child true).child false)) (by decide +kernel) pP1Nz12X100 pP1Nz12X101

#print axioms FivePairs.ChartData.checkJobP1NB12

private def xcheckJobP1NB130 := ((((Job.root (roots false) 1 false ordinary0).child true).child true).child false).child false
private theorem pP1Nz13X1100 : Done 16 1 xcheckJobP1NB130 := ⟨by decide +kernel⟩
private def xcheckJobP1NB131 := ((((Job.root (roots false) 1 false ordinary0).child true).child true).child false).child true
private def xpP1Nz13X11010 := xcheckJobP1NB131.child false
private def xpP1Nz13X110100 := xpP1Nz13X11010.child false
private def xpP1Nz13X1101000 := xpP1Nz13X110100.child false
private def xpP1Nz13X11010000 := xpP1Nz13X1101000.child false
private def xpP1Nz13X110100000 := xpP1Nz13X11010000.child false
private def xpP1Nz13X1101000000 := xpP1Nz13X110100000.child false
private theorem pP1Nz13X1101000000 : Done 16 1 xpP1Nz13X1101000000 := ⟨by decide +kernel⟩
private def xpP1Nz13X1101000001 := xpP1Nz13X110100000.child true
private theorem pP1Nz13X1101000001 : Done 16 1 xpP1Nz13X1101000001 := ⟨by decide +kernel⟩
private theorem pP1Nz13X110100000 : Done 16 1 xpP1Nz13X110100000 :=
  Done.join (x := xpP1Nz13X110100000) (by decide +kernel) pP1Nz13X1101000000 pP1Nz13X1101000001
private def xpP1Nz13X110100001 := xpP1Nz13X11010000.child true
private theorem pP1Nz13X110100001 : Done 16 1 xpP1Nz13X110100001 := ⟨by decide +kernel⟩
private theorem pP1Nz13X11010000 : Done 16 1 xpP1Nz13X11010000 :=
  Done.join (x := xpP1Nz13X11010000) (by decide +kernel) pP1Nz13X110100000 pP1Nz13X110100001
private def xpP1Nz13X11010001 := xpP1Nz13X1101000.child true
private theorem pP1Nz13X11010001 : Done 16 1 xpP1Nz13X11010001 := ⟨by decide +kernel⟩
private theorem pP1Nz13X1101000 : Done 16 1 xpP1Nz13X1101000 :=
  Done.join (x := xpP1Nz13X1101000) (by decide +kernel) pP1Nz13X11010000 pP1Nz13X11010001
private def xpP1Nz13X1101001 := xpP1Nz13X110100.child true
private def xpP1Nz13X11010010 := xpP1Nz13X1101001.child false
private theorem pP1Nz13X11010010 : Done 16 1 xpP1Nz13X11010010 := ⟨by decide +kernel⟩
private def xpP1Nz13X11010011 := xpP1Nz13X1101001.child true
private theorem pP1Nz13X11010011 : Done 16 1 xpP1Nz13X11010011 := ⟨by decide +kernel⟩
private theorem pP1Nz13X1101001 : Done 16 1 xpP1Nz13X1101001 :=
  Done.join (x := xpP1Nz13X1101001) (by decide +kernel) pP1Nz13X11010010 pP1Nz13X11010011
private theorem pP1Nz13X110100 : Done 16 1 xpP1Nz13X110100 :=
  Done.join (x := xpP1Nz13X110100) (by decide +kernel) pP1Nz13X1101000 pP1Nz13X1101001
private def xpP1Nz13X110101 := xpP1Nz13X11010.child true
private def xpP1Nz13X1101010 := xpP1Nz13X110101.child false
private def xpP1Nz13X11010100 := xpP1Nz13X1101010.child false
private def xpP1Nz13X110101000 := xpP1Nz13X11010100.child false
private theorem pP1Nz13X110101000 : Done 16 1 xpP1Nz13X110101000 := ⟨by decide +kernel⟩
private def xpP1Nz13X110101001 := xpP1Nz13X11010100.child true
private theorem pP1Nz13X110101001 : Done 16 1 xpP1Nz13X110101001 := ⟨by decide +kernel⟩
private theorem pP1Nz13X11010100 : Done 16 1 xpP1Nz13X11010100 :=
  Done.join (x := xpP1Nz13X11010100) (by decide +kernel) pP1Nz13X110101000 pP1Nz13X110101001
private def xpP1Nz13X11010101 := xpP1Nz13X1101010.child true
private theorem pP1Nz13X11010101 : Done 16 1 xpP1Nz13X11010101 := ⟨by decide +kernel⟩
private theorem pP1Nz13X1101010 : Done 16 1 xpP1Nz13X1101010 :=
  Done.join (x := xpP1Nz13X1101010) (by decide +kernel) pP1Nz13X11010100 pP1Nz13X11010101
private def xpP1Nz13X1101011 := xpP1Nz13X110101.child true
private theorem pP1Nz13X1101011 : Done 16 1 xpP1Nz13X1101011 := ⟨by decide +kernel⟩
private theorem pP1Nz13X110101 : Done 16 1 xpP1Nz13X110101 :=
  Done.join (x := xpP1Nz13X110101) (by decide +kernel) pP1Nz13X1101010 pP1Nz13X1101011
private theorem pP1Nz13X11010 : Done 16 1 xpP1Nz13X11010 :=
  Done.join (x := xpP1Nz13X11010) (by decide +kernel) pP1Nz13X110100 pP1Nz13X110101
private def xpP1Nz13X11011 := xcheckJobP1NB131.child true
private def xpP1Nz13X110110 := xpP1Nz13X11011.child false
private def xpP1Nz13X1101100 := xpP1Nz13X110110.child false
private theorem pP1Nz13X1101100 : Done 16 1 xpP1Nz13X1101100 := ⟨by decide +kernel⟩
private def xpP1Nz13X1101101 := xpP1Nz13X110110.child true
private theorem pP1Nz13X1101101 : Done 16 1 xpP1Nz13X1101101 := ⟨by decide +kernel⟩
private theorem pP1Nz13X110110 : Done 16 1 xpP1Nz13X110110 :=
  Done.join (x := xpP1Nz13X110110) (by decide +kernel) pP1Nz13X1101100 pP1Nz13X1101101
private def xpP1Nz13X110111 := xpP1Nz13X11011.child true
private def xpP1Nz13X1101110 := xpP1Nz13X110111.child false
private theorem pP1Nz13X1101110 : Done 16 1 xpP1Nz13X1101110 := ⟨by decide +kernel⟩
private def xpP1Nz13X1101111 := xpP1Nz13X110111.child true
private theorem pP1Nz13X1101111 : Done 16 1 xpP1Nz13X1101111 := ⟨by decide +kernel⟩
private theorem pP1Nz13X110111 : Done 16 1 xpP1Nz13X110111 :=
  Done.join (x := xpP1Nz13X110111) (by decide +kernel) pP1Nz13X1101110 pP1Nz13X1101111
private theorem pP1Nz13X11011 : Done 16 1 xpP1Nz13X11011 :=
  Done.join (x := xpP1Nz13X11011) (by decide +kernel) pP1Nz13X110110 pP1Nz13X110111
private theorem pP1Nz13X1101 : Done 16 1 xcheckJobP1NB131 :=
  Done.join (x := xcheckJobP1NB131) (by decide +kernel) pP1Nz13X11010 pP1Nz13X11011
theorem checkJobP1NB13 : Done 16 1 ((((Job.root (roots false) 1 false ordinary0).child true).child true).child false) :=
  Done.join (x := ((((Job.root (roots false) 1 false ordinary0).child true).child true).child false)) (by decide +kernel) pP1Nz13X1100 pP1Nz13X1101

#print axioms FivePairs.ChartData.checkJobP1NB13

end FivePairs.ChartData
