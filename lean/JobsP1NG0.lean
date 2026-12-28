module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP1NB00 := ((((((((Job.root (roots false) 1 false ordinary0).child false).child false).child false).child false).child false).child false).child false).child false
private def xpP1Nz0X000000000 := xcheckJobP1NB00.child false
private def xpP1Nz0X0000000000 := xpP1Nz0X000000000.child false
private theorem pP1Nz0X0000000000 : Done 16 1 xpP1Nz0X0000000000 := ⟨by decide +kernel⟩
private def xpP1Nz0X0000000001 := xpP1Nz0X000000000.child true
private def xpP1Nz0X00000000010 := xpP1Nz0X0000000001.child false
private theorem pP1Nz0X00000000010 : Done 16 1 xpP1Nz0X00000000010 := ⟨by decide +kernel⟩
private def xpP1Nz0X00000000011 := xpP1Nz0X0000000001.child true
private theorem pP1Nz0X00000000011 : Done 16 1 xpP1Nz0X00000000011 := ⟨by decide +kernel⟩
private theorem pP1Nz0X0000000001 : Done 16 1 xpP1Nz0X0000000001 :=
  Done.join (x := xpP1Nz0X0000000001) (by decide +kernel) pP1Nz0X00000000010 pP1Nz0X00000000011
private theorem pP1Nz0X000000000 : Done 16 1 xpP1Nz0X000000000 :=
  Done.join (x := xpP1Nz0X000000000) (by decide +kernel) pP1Nz0X0000000000 pP1Nz0X0000000001
private def xpP1Nz0X000000001 := xcheckJobP1NB00.child true
private theorem pP1Nz0X000000001 : Done 16 1 xpP1Nz0X000000001 := ⟨by decide +kernel⟩
private theorem pP1Nz0X00000000 : Done 16 1 xcheckJobP1NB00 :=
  Done.join (x := xcheckJobP1NB00) (by decide +kernel) pP1Nz0X000000000 pP1Nz0X000000001
private def xcheckJobP1NB01 := ((((((((Job.root (roots false) 1 false ordinary0).child false).child false).child false).child false).child false).child false).child false).child true
private def xpP1Nz0X000000010 := xcheckJobP1NB01.child false
private def xpP1Nz0X0000000100 := xpP1Nz0X000000010.child false
private theorem pP1Nz0X0000000100 : Done 16 1 xpP1Nz0X0000000100 := ⟨by decide +kernel⟩
private def xpP1Nz0X0000000101 := xpP1Nz0X000000010.child true
private def xpP1Nz0X00000001010 := xpP1Nz0X0000000101.child false
private theorem pP1Nz0X00000001010 : Done 16 1 xpP1Nz0X00000001010 := ⟨by decide +kernel⟩
private def xpP1Nz0X00000001011 := xpP1Nz0X0000000101.child true
private theorem pP1Nz0X00000001011 : Done 16 1 xpP1Nz0X00000001011 := ⟨by decide +kernel⟩
private theorem pP1Nz0X0000000101 : Done 16 1 xpP1Nz0X0000000101 :=
  Done.join (x := xpP1Nz0X0000000101) (by decide +kernel) pP1Nz0X00000001010 pP1Nz0X00000001011
private theorem pP1Nz0X000000010 : Done 16 1 xpP1Nz0X000000010 :=
  Done.join (x := xpP1Nz0X000000010) (by decide +kernel) pP1Nz0X0000000100 pP1Nz0X0000000101
private def xpP1Nz0X000000011 := xcheckJobP1NB01.child true
private theorem pP1Nz0X000000011 : Done 16 1 xpP1Nz0X000000011 := ⟨by decide +kernel⟩
private theorem pP1Nz0X00000001 : Done 16 1 xcheckJobP1NB01 :=
  Done.join (x := xcheckJobP1NB01) (by decide +kernel) pP1Nz0X000000010 pP1Nz0X000000011
theorem checkJobP1NB0 : Done 16 1 ((((((((Job.root (roots false) 1 false ordinary0).child false).child false).child false).child false).child false).child false).child false) :=
  Done.join (x := ((((((((Job.root (roots false) 1 false ordinary0).child false).child false).child false).child false).child false).child false).child false)) (by decide +kernel) pP1Nz0X00000000 pP1Nz0X00000001

#print axioms FivePairs.ChartData.checkJobP1NB0

end FivePairs.ChartData
