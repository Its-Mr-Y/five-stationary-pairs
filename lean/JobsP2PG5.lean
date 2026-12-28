module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP2PB120 := ((((((((Job.root (roots false) 2 true ordinary0).child false).child false).child true).child false).child false).child false).child false).child false
private def xpP2Pz12X001000000 := xcheckJobP2PB120.child false
private theorem pP2Pz12X001000000 : Done 16 2 xpP2Pz12X001000000 := ⟨by decide +kernel⟩
private def xpP2Pz12X001000001 := xcheckJobP2PB120.child true
private def xpP2Pz12X0010000010 := xpP2Pz12X001000001.child false
private theorem pP2Pz12X0010000010 : Done 16 2 xpP2Pz12X0010000010 := ⟨by decide +kernel⟩
private def xpP2Pz12X0010000011 := xpP2Pz12X001000001.child true
private def xpP2Pz12X00100000110 := xpP2Pz12X0010000011.child false
private theorem pP2Pz12X00100000110 : Done 16 2 xpP2Pz12X00100000110 := ⟨by decide +kernel⟩
private def xpP2Pz12X00100000111 := xpP2Pz12X0010000011.child true
private theorem pP2Pz12X00100000111 : Done 16 2 xpP2Pz12X00100000111 := ⟨by decide +kernel⟩
private theorem pP2Pz12X0010000011 : Done 16 2 xpP2Pz12X0010000011 :=
  Done.join (x := xpP2Pz12X0010000011) (by decide +kernel) pP2Pz12X00100000110 pP2Pz12X00100000111
private theorem pP2Pz12X001000001 : Done 16 2 xpP2Pz12X001000001 :=
  Done.join (x := xpP2Pz12X001000001) (by decide +kernel) pP2Pz12X0010000010 pP2Pz12X0010000011
private theorem pP2Pz12X00100000 : Done 16 2 xcheckJobP2PB120 :=
  Done.join (x := xcheckJobP2PB120) (by decide +kernel) pP2Pz12X001000000 pP2Pz12X001000001
private def xcheckJobP2PB121 := ((((((((Job.root (roots false) 2 true ordinary0).child false).child false).child true).child false).child false).child false).child false).child true
private theorem pP2Pz12X00100001 : Done 16 2 xcheckJobP2PB121 := ⟨by decide +kernel⟩
theorem checkJobP2PB12 : Done 16 2 ((((((((Job.root (roots false) 2 true ordinary0).child false).child false).child true).child false).child false).child false).child false) :=
  Done.join (x := ((((((((Job.root (roots false) 2 true ordinary0).child false).child false).child true).child false).child false).child false).child false)) (by decide +kernel) pP2Pz12X00100000 pP2Pz12X00100001

#print axioms FivePairs.ChartData.checkJobP2PB12

private def xcheckJobP2PB130 := ((((((((((Job.root (roots false) 2 true ordinary0).child false).child false).child true).child false).child false).child false).child true).child false).child false).child false
private def xpP2Pz13X00100010000 := xcheckJobP2PB130.child false
private def xpP2Pz13X001000100000 := xpP2Pz13X00100010000.child false
private def xpP2Pz13X0010001000000 := xpP2Pz13X001000100000.child false
private theorem pP2Pz13X0010001000000 : Done 16 2 xpP2Pz13X0010001000000 := ⟨by decide +kernel⟩
private def xpP2Pz13X0010001000001 := xpP2Pz13X001000100000.child true
private def xpP2Pz13X00100010000010 := xpP2Pz13X0010001000001.child false
private theorem pP2Pz13X00100010000010 : Done 16 2 xpP2Pz13X00100010000010 := ⟨by decide +kernel⟩
private def xpP2Pz13X00100010000011 := xpP2Pz13X0010001000001.child true
private def xpP2Pz13X001000100000110 := xpP2Pz13X00100010000011.child false
private theorem pP2Pz13X001000100000110 : Done 16 2 xpP2Pz13X001000100000110 := ⟨by decide +kernel⟩
private def xpP2Pz13X001000100000111 := xpP2Pz13X00100010000011.child true
private theorem pP2Pz13X001000100000111 : Done 16 2 xpP2Pz13X001000100000111 := ⟨by decide +kernel⟩
private theorem pP2Pz13X00100010000011 : Done 16 2 xpP2Pz13X00100010000011 :=
  Done.join (x := xpP2Pz13X00100010000011) (by decide +kernel) pP2Pz13X001000100000110 pP2Pz13X001000100000111
private theorem pP2Pz13X0010001000001 : Done 16 2 xpP2Pz13X0010001000001 :=
  Done.join (x := xpP2Pz13X0010001000001) (by decide +kernel) pP2Pz13X00100010000010 pP2Pz13X00100010000011
private theorem pP2Pz13X001000100000 : Done 16 2 xpP2Pz13X001000100000 :=
  Done.join (x := xpP2Pz13X001000100000) (by decide +kernel) pP2Pz13X0010001000000 pP2Pz13X0010001000001
private def xpP2Pz13X001000100001 := xpP2Pz13X00100010000.child true
private theorem pP2Pz13X001000100001 : Done 16 2 xpP2Pz13X001000100001 := ⟨by decide +kernel⟩
private theorem pP2Pz13X00100010000 : Done 16 2 xpP2Pz13X00100010000 :=
  Done.join (x := xpP2Pz13X00100010000) (by decide +kernel) pP2Pz13X001000100000 pP2Pz13X001000100001
private def xpP2Pz13X00100010001 := xcheckJobP2PB130.child true
private def xpP2Pz13X001000100010 := xpP2Pz13X00100010001.child false
private def xpP2Pz13X0010001000100 := xpP2Pz13X001000100010.child false
private theorem pP2Pz13X0010001000100 : Done 16 2 xpP2Pz13X0010001000100 := ⟨by decide +kernel⟩
private def xpP2Pz13X0010001000101 := xpP2Pz13X001000100010.child true
private theorem pP2Pz13X0010001000101 : Done 16 2 xpP2Pz13X0010001000101 := ⟨by decide +kernel⟩
private theorem pP2Pz13X001000100010 : Done 16 2 xpP2Pz13X001000100010 :=
  Done.join (x := xpP2Pz13X001000100010) (by decide +kernel) pP2Pz13X0010001000100 pP2Pz13X0010001000101
private def xpP2Pz13X001000100011 := xpP2Pz13X00100010001.child true
private theorem pP2Pz13X001000100011 : Done 16 2 xpP2Pz13X001000100011 := ⟨by decide +kernel⟩
private theorem pP2Pz13X00100010001 : Done 16 2 xpP2Pz13X00100010001 :=
  Done.join (x := xpP2Pz13X00100010001) (by decide +kernel) pP2Pz13X001000100010 pP2Pz13X001000100011
private theorem pP2Pz13X0010001000 : Done 16 2 xcheckJobP2PB130 :=
  Done.join (x := xcheckJobP2PB130) (by decide +kernel) pP2Pz13X00100010000 pP2Pz13X00100010001
private def xcheckJobP2PB131 := ((((((((((Job.root (roots false) 2 true ordinary0).child false).child false).child true).child false).child false).child false).child true).child false).child false).child true
private def xpP2Pz13X00100010010 := xcheckJobP2PB131.child false
private def xpP2Pz13X001000100100 := xpP2Pz13X00100010010.child false
private theorem pP2Pz13X001000100100 : Done 16 2 xpP2Pz13X001000100100 := ⟨by decide +kernel⟩
private def xpP2Pz13X001000100101 := xpP2Pz13X00100010010.child true
private theorem pP2Pz13X001000100101 : Done 16 2 xpP2Pz13X001000100101 := ⟨by decide +kernel⟩
private theorem pP2Pz13X00100010010 : Done 16 2 xpP2Pz13X00100010010 :=
  Done.join (x := xpP2Pz13X00100010010) (by decide +kernel) pP2Pz13X001000100100 pP2Pz13X001000100101
private def xpP2Pz13X00100010011 := xcheckJobP2PB131.child true
private theorem pP2Pz13X00100010011 : Done 16 2 xpP2Pz13X00100010011 := ⟨by decide +kernel⟩
private theorem pP2Pz13X0010001001 : Done 16 2 xcheckJobP2PB131 :=
  Done.join (x := xcheckJobP2PB131) (by decide +kernel) pP2Pz13X00100010010 pP2Pz13X00100010011
theorem checkJobP2PB13 : Done 16 2 ((((((((((Job.root (roots false) 2 true ordinary0).child false).child false).child true).child false).child false).child false).child true).child false).child false) :=
  Done.join (x := ((((((((((Job.root (roots false) 2 true ordinary0).child false).child false).child true).child false).child false).child false).child true).child false).child false)) (by decide +kernel) pP2Pz13X0010001000 pP2Pz13X0010001001

#print axioms FivePairs.ChartData.checkJobP2PB13

end FivePairs.ChartData
