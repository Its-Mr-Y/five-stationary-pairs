module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP1PB10 := (((((((((((Job.root (roots false) 1 true ordinary0).child false).child false).child false).child false).child false).child false).child true).child false).child false).child false).child false
private def xpP1Pz1X000000100000 := xcheckJobP1PB10.child false
private def xpP1Pz1X0000001000000 := xpP1Pz1X000000100000.child false
private def xpP1Pz1X00000010000000 := xpP1Pz1X0000001000000.child false
private theorem pP1Pz1X00000010000000 : Done 16 1 xpP1Pz1X00000010000000 := ⟨by decide +kernel⟩
private def xpP1Pz1X00000010000001 := xpP1Pz1X0000001000000.child true
private def xpP1Pz1X000000100000010 := xpP1Pz1X00000010000001.child false
private def xpP1Pz1X0000001000000100 := xpP1Pz1X000000100000010.child false
private theorem pP1Pz1X0000001000000100 : Done 16 1 xpP1Pz1X0000001000000100 := ⟨by decide +kernel⟩
private def xpP1Pz1X0000001000000101 := xpP1Pz1X000000100000010.child true
private theorem pP1Pz1X0000001000000101 : Done 16 1 xpP1Pz1X0000001000000101 := ⟨by decide +kernel⟩
private theorem pP1Pz1X000000100000010 : Done 16 1 xpP1Pz1X000000100000010 :=
  Done.join (x := xpP1Pz1X000000100000010) (by decide +kernel) pP1Pz1X0000001000000100 pP1Pz1X0000001000000101
private def xpP1Pz1X000000100000011 := xpP1Pz1X00000010000001.child true
private theorem pP1Pz1X000000100000011 : Done 16 1 xpP1Pz1X000000100000011 := ⟨by decide +kernel⟩
private theorem pP1Pz1X00000010000001 : Done 16 1 xpP1Pz1X00000010000001 :=
  Done.join (x := xpP1Pz1X00000010000001) (by decide +kernel) pP1Pz1X000000100000010 pP1Pz1X000000100000011
private theorem pP1Pz1X0000001000000 : Done 16 1 xpP1Pz1X0000001000000 :=
  Done.join (x := xpP1Pz1X0000001000000) (by decide +kernel) pP1Pz1X00000010000000 pP1Pz1X00000010000001
private def xpP1Pz1X0000001000001 := xpP1Pz1X000000100000.child true
private theorem pP1Pz1X0000001000001 : Done 16 1 xpP1Pz1X0000001000001 := ⟨by decide +kernel⟩
private theorem pP1Pz1X000000100000 : Done 16 1 xpP1Pz1X000000100000 :=
  Done.join (x := xpP1Pz1X000000100000) (by decide +kernel) pP1Pz1X0000001000000 pP1Pz1X0000001000001
private def xpP1Pz1X000000100001 := xcheckJobP1PB10.child true
private def xpP1Pz1X0000001000010 := xpP1Pz1X000000100001.child false
private def xpP1Pz1X00000010000100 := xpP1Pz1X0000001000010.child false
private theorem pP1Pz1X00000010000100 : Done 16 1 xpP1Pz1X00000010000100 := ⟨by decide +kernel⟩
private def xpP1Pz1X00000010000101 := xpP1Pz1X0000001000010.child true
private theorem pP1Pz1X00000010000101 : Done 16 1 xpP1Pz1X00000010000101 := ⟨by decide +kernel⟩
private theorem pP1Pz1X0000001000010 : Done 16 1 xpP1Pz1X0000001000010 :=
  Done.join (x := xpP1Pz1X0000001000010) (by decide +kernel) pP1Pz1X00000010000100 pP1Pz1X00000010000101
private def xpP1Pz1X0000001000011 := xpP1Pz1X000000100001.child true
private theorem pP1Pz1X0000001000011 : Done 16 1 xpP1Pz1X0000001000011 := ⟨by decide +kernel⟩
private theorem pP1Pz1X000000100001 : Done 16 1 xpP1Pz1X000000100001 :=
  Done.join (x := xpP1Pz1X000000100001) (by decide +kernel) pP1Pz1X0000001000010 pP1Pz1X0000001000011
private theorem pP1Pz1X00000010000 : Done 16 1 xcheckJobP1PB10 :=
  Done.join (x := xcheckJobP1PB10) (by decide +kernel) pP1Pz1X000000100000 pP1Pz1X000000100001
private def xcheckJobP1PB11 := (((((((((((Job.root (roots false) 1 true ordinary0).child false).child false).child false).child false).child false).child false).child true).child false).child false).child false).child true
private def xpP1Pz1X000000100010 := xcheckJobP1PB11.child false
private def xpP1Pz1X0000001000100 := xpP1Pz1X000000100010.child false
private def xpP1Pz1X00000010001000 := xpP1Pz1X0000001000100.child false
private theorem pP1Pz1X00000010001000 : Done 16 1 xpP1Pz1X00000010001000 := ⟨by decide +kernel⟩
private def xpP1Pz1X00000010001001 := xpP1Pz1X0000001000100.child true
private def xpP1Pz1X000000100010010 := xpP1Pz1X00000010001001.child false
private theorem pP1Pz1X000000100010010 : Done 16 1 xpP1Pz1X000000100010010 := ⟨by decide +kernel⟩
private def xpP1Pz1X000000100010011 := xpP1Pz1X00000010001001.child true
private theorem pP1Pz1X000000100010011 : Done 16 1 xpP1Pz1X000000100010011 := ⟨by decide +kernel⟩
private theorem pP1Pz1X00000010001001 : Done 16 1 xpP1Pz1X00000010001001 :=
  Done.join (x := xpP1Pz1X00000010001001) (by decide +kernel) pP1Pz1X000000100010010 pP1Pz1X000000100010011
private theorem pP1Pz1X0000001000100 : Done 16 1 xpP1Pz1X0000001000100 :=
  Done.join (x := xpP1Pz1X0000001000100) (by decide +kernel) pP1Pz1X00000010001000 pP1Pz1X00000010001001
private def xpP1Pz1X0000001000101 := xpP1Pz1X000000100010.child true
private theorem pP1Pz1X0000001000101 : Done 16 1 xpP1Pz1X0000001000101 := ⟨by decide +kernel⟩
private theorem pP1Pz1X000000100010 : Done 16 1 xpP1Pz1X000000100010 :=
  Done.join (x := xpP1Pz1X000000100010) (by decide +kernel) pP1Pz1X0000001000100 pP1Pz1X0000001000101
private def xpP1Pz1X000000100011 := xcheckJobP1PB11.child true
private def xpP1Pz1X0000001000110 := xpP1Pz1X000000100011.child false
private theorem pP1Pz1X0000001000110 : Done 16 1 xpP1Pz1X0000001000110 := ⟨by decide +kernel⟩
private def xpP1Pz1X0000001000111 := xpP1Pz1X000000100011.child true
private theorem pP1Pz1X0000001000111 : Done 16 1 xpP1Pz1X0000001000111 := ⟨by decide +kernel⟩
private theorem pP1Pz1X000000100011 : Done 16 1 xpP1Pz1X000000100011 :=
  Done.join (x := xpP1Pz1X000000100011) (by decide +kernel) pP1Pz1X0000001000110 pP1Pz1X0000001000111
private theorem pP1Pz1X00000010001 : Done 16 1 xcheckJobP1PB11 :=
  Done.join (x := xcheckJobP1PB11) (by decide +kernel) pP1Pz1X000000100010 pP1Pz1X000000100011
theorem checkJobP1PB1 : Done 16 1 (((((((((((Job.root (roots false) 1 true ordinary0).child false).child false).child false).child false).child false).child false).child true).child false).child false).child false) :=
  Done.join (x := (((((((((((Job.root (roots false) 1 true ordinary0).child false).child false).child false).child false).child false).child false).child true).child false).child false).child false)) (by decide +kernel) pP1Pz1X00000010000 pP1Pz1X00000010001

#print axioms FivePairs.ChartData.checkJobP1PB1

private def xcheckJobP1PB20 := (((((((((((Job.root (roots false) 1 true ordinary0).child false).child false).child false).child false).child false).child false).child true).child false).child false).child true).child false
private def xpP1Pz2X000000100100 := xcheckJobP1PB20.child false
private def xpP1Pz2X0000001001000 := xpP1Pz2X000000100100.child false
private def xpP1Pz2X00000010010000 := xpP1Pz2X0000001001000.child false
private def xpP1Pz2X000000100100000 := xpP1Pz2X00000010010000.child false
private theorem pP1Pz2X000000100100000 : Done 16 1 xpP1Pz2X000000100100000 := ⟨by decide +kernel⟩
private def xpP1Pz2X000000100100001 := xpP1Pz2X00000010010000.child true
private def xpP1Pz2X0000001001000010 := xpP1Pz2X000000100100001.child false
private theorem pP1Pz2X0000001001000010 : Done 16 1 xpP1Pz2X0000001001000010 := ⟨by decide +kernel⟩
private def xpP1Pz2X0000001001000011 := xpP1Pz2X000000100100001.child true
private theorem pP1Pz2X0000001001000011 : Done 16 1 xpP1Pz2X0000001001000011 := ⟨by decide +kernel⟩
private theorem pP1Pz2X000000100100001 : Done 16 1 xpP1Pz2X000000100100001 :=
  Done.join (x := xpP1Pz2X000000100100001) (by decide +kernel) pP1Pz2X0000001001000010 pP1Pz2X0000001001000011
private theorem pP1Pz2X00000010010000 : Done 16 1 xpP1Pz2X00000010010000 :=
  Done.join (x := xpP1Pz2X00000010010000) (by decide +kernel) pP1Pz2X000000100100000 pP1Pz2X000000100100001
private def xpP1Pz2X00000010010001 := xpP1Pz2X0000001001000.child true
private theorem pP1Pz2X00000010010001 : Done 16 1 xpP1Pz2X00000010010001 := ⟨by decide +kernel⟩
private theorem pP1Pz2X0000001001000 : Done 16 1 xpP1Pz2X0000001001000 :=
  Done.join (x := xpP1Pz2X0000001001000) (by decide +kernel) pP1Pz2X00000010010000 pP1Pz2X00000010010001
private def xpP1Pz2X0000001001001 := xpP1Pz2X000000100100.child true
private theorem pP1Pz2X0000001001001 : Done 16 1 xpP1Pz2X0000001001001 := ⟨by decide +kernel⟩
private theorem pP1Pz2X000000100100 : Done 16 1 xpP1Pz2X000000100100 :=
  Done.join (x := xpP1Pz2X000000100100) (by decide +kernel) pP1Pz2X0000001001000 pP1Pz2X0000001001001
private def xpP1Pz2X000000100101 := xcheckJobP1PB20.child true
private theorem pP1Pz2X000000100101 : Done 16 1 xpP1Pz2X000000100101 := ⟨by decide +kernel⟩
private theorem pP1Pz2X00000010010 : Done 16 1 xcheckJobP1PB20 :=
  Done.join (x := xcheckJobP1PB20) (by decide +kernel) pP1Pz2X000000100100 pP1Pz2X000000100101
private def xcheckJobP1PB21 := (((((((((((Job.root (roots false) 1 true ordinary0).child false).child false).child false).child false).child false).child false).child true).child false).child false).child true).child true
private theorem pP1Pz2X00000010011 : Done 16 1 xcheckJobP1PB21 := ⟨by decide +kernel⟩
theorem checkJobP1PB2 : Done 16 1 (((((((((((Job.root (roots false) 1 true ordinary0).child false).child false).child false).child false).child false).child false).child true).child false).child false).child true) :=
  Done.join (x := (((((((((((Job.root (roots false) 1 true ordinary0).child false).child false).child false).child false).child false).child false).child true).child false).child false).child true)) (by decide +kernel) pP1Pz2X00000010010 pP1Pz2X00000010011

#print axioms FivePairs.ChartData.checkJobP1PB2

end FivePairs.ChartData
