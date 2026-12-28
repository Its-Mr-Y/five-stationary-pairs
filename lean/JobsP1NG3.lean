module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP1NB60 := ((((((Job.root (roots false) 1 false ordinary0).child false).child false).child true).child false).child false).child false
private def xpP1Nz6X0010000 := xcheckJobP1NB60.child false
private def xpP1Nz6X00100000 := xpP1Nz6X0010000.child false
private def xpP1Nz6X001000000 := xpP1Nz6X00100000.child false
private def xpP1Nz6X0010000000 := xpP1Nz6X001000000.child false
private theorem pP1Nz6X0010000000 : Done 16 1 xpP1Nz6X0010000000 := ⟨by decide +kernel⟩
private def xpP1Nz6X0010000001 := xpP1Nz6X001000000.child true
private theorem pP1Nz6X0010000001 : Done 16 1 xpP1Nz6X0010000001 := ⟨by decide +kernel⟩
private theorem pP1Nz6X001000000 : Done 16 1 xpP1Nz6X001000000 :=
  Done.join (x := xpP1Nz6X001000000) (by decide +kernel) pP1Nz6X0010000000 pP1Nz6X0010000001
private def xpP1Nz6X001000001 := xpP1Nz6X00100000.child true
private theorem pP1Nz6X001000001 : Done 16 1 xpP1Nz6X001000001 := ⟨by decide +kernel⟩
private theorem pP1Nz6X00100000 : Done 16 1 xpP1Nz6X00100000 :=
  Done.join (x := xpP1Nz6X00100000) (by decide +kernel) pP1Nz6X001000000 pP1Nz6X001000001
private def xpP1Nz6X00100001 := xpP1Nz6X0010000.child true
private def xpP1Nz6X001000010 := xpP1Nz6X00100001.child false
private theorem pP1Nz6X001000010 : Done 16 1 xpP1Nz6X001000010 := ⟨by decide +kernel⟩
private def xpP1Nz6X001000011 := xpP1Nz6X00100001.child true
private theorem pP1Nz6X001000011 : Done 16 1 xpP1Nz6X001000011 := ⟨by decide +kernel⟩
private theorem pP1Nz6X00100001 : Done 16 1 xpP1Nz6X00100001 :=
  Done.join (x := xpP1Nz6X00100001) (by decide +kernel) pP1Nz6X001000010 pP1Nz6X001000011
private theorem pP1Nz6X0010000 : Done 16 1 xpP1Nz6X0010000 :=
  Done.join (x := xpP1Nz6X0010000) (by decide +kernel) pP1Nz6X00100000 pP1Nz6X00100001
private def xpP1Nz6X0010001 := xcheckJobP1NB60.child true
private def xpP1Nz6X00100010 := xpP1Nz6X0010001.child false
private def xpP1Nz6X001000100 := xpP1Nz6X00100010.child false
private def xpP1Nz6X0010001000 := xpP1Nz6X001000100.child false
private def xpP1Nz6X00100010000 := xpP1Nz6X0010001000.child false
private def xpP1Nz6X001000100000 := xpP1Nz6X00100010000.child false
private theorem pP1Nz6X001000100000 : Done 16 1 xpP1Nz6X001000100000 := ⟨by decide +kernel⟩
private def xpP1Nz6X001000100001 := xpP1Nz6X00100010000.child true
private theorem pP1Nz6X001000100001 : Done 16 1 xpP1Nz6X001000100001 := ⟨by decide +kernel⟩
private theorem pP1Nz6X00100010000 : Done 16 1 xpP1Nz6X00100010000 :=
  Done.join (x := xpP1Nz6X00100010000) (by decide +kernel) pP1Nz6X001000100000 pP1Nz6X001000100001
private def xpP1Nz6X00100010001 := xpP1Nz6X0010001000.child true
private theorem pP1Nz6X00100010001 : Done 16 1 xpP1Nz6X00100010001 := ⟨by decide +kernel⟩
private theorem pP1Nz6X0010001000 : Done 16 1 xpP1Nz6X0010001000 :=
  Done.join (x := xpP1Nz6X0010001000) (by decide +kernel) pP1Nz6X00100010000 pP1Nz6X00100010001
private def xpP1Nz6X0010001001 := xpP1Nz6X001000100.child true
private def xpP1Nz6X00100010010 := xpP1Nz6X0010001001.child false
private def xpP1Nz6X001000100100 := xpP1Nz6X00100010010.child false
private theorem pP1Nz6X001000100100 : Done 16 1 xpP1Nz6X001000100100 := ⟨by decide +kernel⟩
private def xpP1Nz6X001000100101 := xpP1Nz6X00100010010.child true
private theorem pP1Nz6X001000100101 : Done 16 1 xpP1Nz6X001000100101 := ⟨by decide +kernel⟩
private theorem pP1Nz6X00100010010 : Done 16 1 xpP1Nz6X00100010010 :=
  Done.join (x := xpP1Nz6X00100010010) (by decide +kernel) pP1Nz6X001000100100 pP1Nz6X001000100101
private def xpP1Nz6X00100010011 := xpP1Nz6X0010001001.child true
private theorem pP1Nz6X00100010011 : Done 16 1 xpP1Nz6X00100010011 := ⟨by decide +kernel⟩
private theorem pP1Nz6X0010001001 : Done 16 1 xpP1Nz6X0010001001 :=
  Done.join (x := xpP1Nz6X0010001001) (by decide +kernel) pP1Nz6X00100010010 pP1Nz6X00100010011
private theorem pP1Nz6X001000100 : Done 16 1 xpP1Nz6X001000100 :=
  Done.join (x := xpP1Nz6X001000100) (by decide +kernel) pP1Nz6X0010001000 pP1Nz6X0010001001
private def xpP1Nz6X001000101 := xpP1Nz6X00100010.child true
private theorem pP1Nz6X001000101 : Done 16 1 xpP1Nz6X001000101 := ⟨by decide +kernel⟩
private theorem pP1Nz6X00100010 : Done 16 1 xpP1Nz6X00100010 :=
  Done.join (x := xpP1Nz6X00100010) (by decide +kernel) pP1Nz6X001000100 pP1Nz6X001000101
private def xpP1Nz6X00100011 := xpP1Nz6X0010001.child true
private theorem pP1Nz6X00100011 : Done 16 1 xpP1Nz6X00100011 := ⟨by decide +kernel⟩
private theorem pP1Nz6X0010001 : Done 16 1 xpP1Nz6X0010001 :=
  Done.join (x := xpP1Nz6X0010001) (by decide +kernel) pP1Nz6X00100010 pP1Nz6X00100011
private theorem pP1Nz6X001000 : Done 16 1 xcheckJobP1NB60 :=
  Done.join (x := xcheckJobP1NB60) (by decide +kernel) pP1Nz6X0010000 pP1Nz6X0010001
private def xcheckJobP1NB61 := ((((((Job.root (roots false) 1 false ordinary0).child false).child false).child true).child false).child false).child true
private theorem pP1Nz6X001001 : Done 16 1 xcheckJobP1NB61 := ⟨by decide +kernel⟩
theorem checkJobP1NB6 : Done 16 1 ((((((Job.root (roots false) 1 false ordinary0).child false).child false).child true).child false).child false) :=
  Done.join (x := ((((((Job.root (roots false) 1 false ordinary0).child false).child false).child true).child false).child false)) (by decide +kernel) pP1Nz6X001000 pP1Nz6X001001

#print axioms FivePairs.ChartData.checkJobP1NB6

end FivePairs.ChartData
