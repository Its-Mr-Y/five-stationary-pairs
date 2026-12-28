module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP2NB120 := ((((((((Job.root (roots false) 2 false ordinary0).child false).child false).child true).child false).child false).child false).child false).child false
private def xpP2Nz12X001000000 := xcheckJobP2NB120.child false
private theorem pP2Nz12X001000000 : Done 16 2 xpP2Nz12X001000000 := ⟨by decide +kernel⟩
private def xpP2Nz12X001000001 := xcheckJobP2NB120.child true
private def xpP2Nz12X0010000010 := xpP2Nz12X001000001.child false
private theorem pP2Nz12X0010000010 : Done 16 2 xpP2Nz12X0010000010 := ⟨by decide +kernel⟩
private def xpP2Nz12X0010000011 := xpP2Nz12X001000001.child true
private def xpP2Nz12X00100000110 := xpP2Nz12X0010000011.child false
private theorem pP2Nz12X00100000110 : Done 16 2 xpP2Nz12X00100000110 := ⟨by decide +kernel⟩
private def xpP2Nz12X00100000111 := xpP2Nz12X0010000011.child true
private theorem pP2Nz12X00100000111 : Done 16 2 xpP2Nz12X00100000111 := ⟨by decide +kernel⟩
private theorem pP2Nz12X0010000011 : Done 16 2 xpP2Nz12X0010000011 :=
  Done.join (x := xpP2Nz12X0010000011) (by decide +kernel) pP2Nz12X00100000110 pP2Nz12X00100000111
private theorem pP2Nz12X001000001 : Done 16 2 xpP2Nz12X001000001 :=
  Done.join (x := xpP2Nz12X001000001) (by decide +kernel) pP2Nz12X0010000010 pP2Nz12X0010000011
private theorem pP2Nz12X00100000 : Done 16 2 xcheckJobP2NB120 :=
  Done.join (x := xcheckJobP2NB120) (by decide +kernel) pP2Nz12X001000000 pP2Nz12X001000001
private def xcheckJobP2NB121 := ((((((((Job.root (roots false) 2 false ordinary0).child false).child false).child true).child false).child false).child false).child false).child true
private theorem pP2Nz12X00100001 : Done 16 2 xcheckJobP2NB121 := ⟨by decide +kernel⟩
theorem checkJobP2NB12 : Done 16 2 ((((((((Job.root (roots false) 2 false ordinary0).child false).child false).child true).child false).child false).child false).child false) :=
  Done.join (x := ((((((((Job.root (roots false) 2 false ordinary0).child false).child false).child true).child false).child false).child false).child false)) (by decide +kernel) pP2Nz12X00100000 pP2Nz12X00100001

#print axioms FivePairs.ChartData.checkJobP2NB12

private def xcheckJobP2NB130 := ((((((((((Job.root (roots false) 2 false ordinary0).child false).child false).child true).child false).child false).child false).child true).child false).child false).child false
private def xpP2Nz13X00100010000 := xcheckJobP2NB130.child false
private def xpP2Nz13X001000100000 := xpP2Nz13X00100010000.child false
private def xpP2Nz13X0010001000000 := xpP2Nz13X001000100000.child false
private theorem pP2Nz13X0010001000000 : Done 16 2 xpP2Nz13X0010001000000 := ⟨by decide +kernel⟩
private def xpP2Nz13X0010001000001 := xpP2Nz13X001000100000.child true
private def xpP2Nz13X00100010000010 := xpP2Nz13X0010001000001.child false
private theorem pP2Nz13X00100010000010 : Done 16 2 xpP2Nz13X00100010000010 := ⟨by decide +kernel⟩
private def xpP2Nz13X00100010000011 := xpP2Nz13X0010001000001.child true
private def xpP2Nz13X001000100000110 := xpP2Nz13X00100010000011.child false
private theorem pP2Nz13X001000100000110 : Done 16 2 xpP2Nz13X001000100000110 := ⟨by decide +kernel⟩
private def xpP2Nz13X001000100000111 := xpP2Nz13X00100010000011.child true
private theorem pP2Nz13X001000100000111 : Done 16 2 xpP2Nz13X001000100000111 := ⟨by decide +kernel⟩
private theorem pP2Nz13X00100010000011 : Done 16 2 xpP2Nz13X00100010000011 :=
  Done.join (x := xpP2Nz13X00100010000011) (by decide +kernel) pP2Nz13X001000100000110 pP2Nz13X001000100000111
private theorem pP2Nz13X0010001000001 : Done 16 2 xpP2Nz13X0010001000001 :=
  Done.join (x := xpP2Nz13X0010001000001) (by decide +kernel) pP2Nz13X00100010000010 pP2Nz13X00100010000011
private theorem pP2Nz13X001000100000 : Done 16 2 xpP2Nz13X001000100000 :=
  Done.join (x := xpP2Nz13X001000100000) (by decide +kernel) pP2Nz13X0010001000000 pP2Nz13X0010001000001
private def xpP2Nz13X001000100001 := xpP2Nz13X00100010000.child true
private theorem pP2Nz13X001000100001 : Done 16 2 xpP2Nz13X001000100001 := ⟨by decide +kernel⟩
private theorem pP2Nz13X00100010000 : Done 16 2 xpP2Nz13X00100010000 :=
  Done.join (x := xpP2Nz13X00100010000) (by decide +kernel) pP2Nz13X001000100000 pP2Nz13X001000100001
private def xpP2Nz13X00100010001 := xcheckJobP2NB130.child true
private def xpP2Nz13X001000100010 := xpP2Nz13X00100010001.child false
private def xpP2Nz13X0010001000100 := xpP2Nz13X001000100010.child false
private theorem pP2Nz13X0010001000100 : Done 16 2 xpP2Nz13X0010001000100 := ⟨by decide +kernel⟩
private def xpP2Nz13X0010001000101 := xpP2Nz13X001000100010.child true
private theorem pP2Nz13X0010001000101 : Done 16 2 xpP2Nz13X0010001000101 := ⟨by decide +kernel⟩
private theorem pP2Nz13X001000100010 : Done 16 2 xpP2Nz13X001000100010 :=
  Done.join (x := xpP2Nz13X001000100010) (by decide +kernel) pP2Nz13X0010001000100 pP2Nz13X0010001000101
private def xpP2Nz13X001000100011 := xpP2Nz13X00100010001.child true
private theorem pP2Nz13X001000100011 : Done 16 2 xpP2Nz13X001000100011 := ⟨by decide +kernel⟩
private theorem pP2Nz13X00100010001 : Done 16 2 xpP2Nz13X00100010001 :=
  Done.join (x := xpP2Nz13X00100010001) (by decide +kernel) pP2Nz13X001000100010 pP2Nz13X001000100011
private theorem pP2Nz13X0010001000 : Done 16 2 xcheckJobP2NB130 :=
  Done.join (x := xcheckJobP2NB130) (by decide +kernel) pP2Nz13X00100010000 pP2Nz13X00100010001
private def xcheckJobP2NB131 := ((((((((((Job.root (roots false) 2 false ordinary0).child false).child false).child true).child false).child false).child false).child true).child false).child false).child true
private def xpP2Nz13X00100010010 := xcheckJobP2NB131.child false
private def xpP2Nz13X001000100100 := xpP2Nz13X00100010010.child false
private def xpP2Nz13X0010001001000 := xpP2Nz13X001000100100.child false
private theorem pP2Nz13X0010001001000 : Done 16 2 xpP2Nz13X0010001001000 := ⟨by decide +kernel⟩
private def xpP2Nz13X0010001001001 := xpP2Nz13X001000100100.child true
private theorem pP2Nz13X0010001001001 : Done 16 2 xpP2Nz13X0010001001001 := ⟨by decide +kernel⟩
private theorem pP2Nz13X001000100100 : Done 16 2 xpP2Nz13X001000100100 :=
  Done.join (x := xpP2Nz13X001000100100) (by decide +kernel) pP2Nz13X0010001001000 pP2Nz13X0010001001001
private def xpP2Nz13X001000100101 := xpP2Nz13X00100010010.child true
private theorem pP2Nz13X001000100101 : Done 16 2 xpP2Nz13X001000100101 := ⟨by decide +kernel⟩
private theorem pP2Nz13X00100010010 : Done 16 2 xpP2Nz13X00100010010 :=
  Done.join (x := xpP2Nz13X00100010010) (by decide +kernel) pP2Nz13X001000100100 pP2Nz13X001000100101
private def xpP2Nz13X00100010011 := xcheckJobP2NB131.child true
private def xpP2Nz13X001000100110 := xpP2Nz13X00100010011.child false
private theorem pP2Nz13X001000100110 : Done 16 2 xpP2Nz13X001000100110 := ⟨by decide +kernel⟩
private def xpP2Nz13X001000100111 := xpP2Nz13X00100010011.child true
private theorem pP2Nz13X001000100111 : Done 16 2 xpP2Nz13X001000100111 := ⟨by decide +kernel⟩
private theorem pP2Nz13X00100010011 : Done 16 2 xpP2Nz13X00100010011 :=
  Done.join (x := xpP2Nz13X00100010011) (by decide +kernel) pP2Nz13X001000100110 pP2Nz13X001000100111
private theorem pP2Nz13X0010001001 : Done 16 2 xcheckJobP2NB131 :=
  Done.join (x := xcheckJobP2NB131) (by decide +kernel) pP2Nz13X00100010010 pP2Nz13X00100010011
theorem checkJobP2NB13 : Done 16 2 ((((((((((Job.root (roots false) 2 false ordinary0).child false).child false).child true).child false).child false).child false).child true).child false).child false) :=
  Done.join (x := ((((((((((Job.root (roots false) 2 false ordinary0).child false).child false).child true).child false).child false).child false).child true).child false).child false)) (by decide +kernel) pP2Nz13X0010001000 pP2Nz13X0010001001

#print axioms FivePairs.ChartData.checkJobP2NB13

end FivePairs.ChartData
