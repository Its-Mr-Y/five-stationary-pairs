module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP4PB00 := ((((Job.root (roots false) 4 true ordinary0).child false).child false).child false).child false
private def xpP4Pz0X00000 := xcheckJobP4PB00.child false
private def xpP4Pz0X000000 := xpP4Pz0X00000.child false
private def xpP4Pz0X0000000 := xpP4Pz0X000000.child false
private def xpP4Pz0X00000000 := xpP4Pz0X0000000.child false
private def xpP4Pz0X000000000 := xpP4Pz0X00000000.child false
private theorem pP4Pz0X000000000 : Done 16 4 xpP4Pz0X000000000 := ⟨by decide +kernel⟩
private def xpP4Pz0X000000001 := xpP4Pz0X00000000.child true
private def xpP4Pz0X0000000010 := xpP4Pz0X000000001.child false
private theorem pP4Pz0X0000000010 : Done 16 4 xpP4Pz0X0000000010 := ⟨by decide +kernel⟩
private def xpP4Pz0X0000000011 := xpP4Pz0X000000001.child true
private def xpP4Pz0X00000000110 := xpP4Pz0X0000000011.child false
private theorem pP4Pz0X00000000110 : Done 16 4 xpP4Pz0X00000000110 := ⟨by decide +kernel⟩
private def xpP4Pz0X00000000111 := xpP4Pz0X0000000011.child true
private theorem pP4Pz0X00000000111 : Done 16 4 xpP4Pz0X00000000111 := ⟨by decide +kernel⟩
private theorem pP4Pz0X0000000011 : Done 16 4 xpP4Pz0X0000000011 :=
  Done.join (x := xpP4Pz0X0000000011) (by decide +kernel) pP4Pz0X00000000110 pP4Pz0X00000000111
private theorem pP4Pz0X000000001 : Done 16 4 xpP4Pz0X000000001 :=
  Done.join (x := xpP4Pz0X000000001) (by decide +kernel) pP4Pz0X0000000010 pP4Pz0X0000000011
private theorem pP4Pz0X00000000 : Done 16 4 xpP4Pz0X00000000 :=
  Done.join (x := xpP4Pz0X00000000) (by decide +kernel) pP4Pz0X000000000 pP4Pz0X000000001
private def xpP4Pz0X00000001 := xpP4Pz0X0000000.child true
private theorem pP4Pz0X00000001 : Done 16 4 xpP4Pz0X00000001 := ⟨by decide +kernel⟩
private theorem pP4Pz0X0000000 : Done 16 4 xpP4Pz0X0000000 :=
  Done.join (x := xpP4Pz0X0000000) (by decide +kernel) pP4Pz0X00000000 pP4Pz0X00000001
private def xpP4Pz0X0000001 := xpP4Pz0X000000.child true
private def xpP4Pz0X00000010 := xpP4Pz0X0000001.child false
private def xpP4Pz0X000000100 := xpP4Pz0X00000010.child false
private theorem pP4Pz0X000000100 : Done 16 4 xpP4Pz0X000000100 := ⟨by decide +kernel⟩
private def xpP4Pz0X000000101 := xpP4Pz0X00000010.child true
private theorem pP4Pz0X000000101 : Done 16 4 xpP4Pz0X000000101 := ⟨by decide +kernel⟩
private theorem pP4Pz0X00000010 : Done 16 4 xpP4Pz0X00000010 :=
  Done.join (x := xpP4Pz0X00000010) (by decide +kernel) pP4Pz0X000000100 pP4Pz0X000000101
private def xpP4Pz0X00000011 := xpP4Pz0X0000001.child true
private theorem pP4Pz0X00000011 : Done 16 4 xpP4Pz0X00000011 := ⟨by decide +kernel⟩
private theorem pP4Pz0X0000001 : Done 16 4 xpP4Pz0X0000001 :=
  Done.join (x := xpP4Pz0X0000001) (by decide +kernel) pP4Pz0X00000010 pP4Pz0X00000011
private theorem pP4Pz0X000000 : Done 16 4 xpP4Pz0X000000 :=
  Done.join (x := xpP4Pz0X000000) (by decide +kernel) pP4Pz0X0000000 pP4Pz0X0000001
private def xpP4Pz0X000001 := xpP4Pz0X00000.child true
private theorem pP4Pz0X000001 : Done 16 4 xpP4Pz0X000001 := ⟨by decide +kernel⟩
private theorem pP4Pz0X00000 : Done 16 4 xpP4Pz0X00000 :=
  Done.join (x := xpP4Pz0X00000) (by decide +kernel) pP4Pz0X000000 pP4Pz0X000001
private def xpP4Pz0X00001 := xcheckJobP4PB00.child true
private theorem pP4Pz0X00001 : Done 16 4 xpP4Pz0X00001 := ⟨by decide +kernel⟩
private theorem pP4Pz0X0000 : Done 16 4 xcheckJobP4PB00 :=
  Done.join (x := xcheckJobP4PB00) (by decide +kernel) pP4Pz0X00000 pP4Pz0X00001
private def xcheckJobP4PB01 := ((((Job.root (roots false) 4 true ordinary0).child false).child false).child false).child true
private def xpP4Pz0X00010 := xcheckJobP4PB01.child false
private theorem pP4Pz0X00010 : Done 16 4 xpP4Pz0X00010 := ⟨by decide +kernel⟩
private def xpP4Pz0X00011 := xcheckJobP4PB01.child true
private def xpP4Pz0X000110 := xpP4Pz0X00011.child false
private theorem pP4Pz0X000110 : Done 16 4 xpP4Pz0X000110 := ⟨by decide +kernel⟩
private def xpP4Pz0X000111 := xpP4Pz0X00011.child true
private def xpP4Pz0X0001110 := xpP4Pz0X000111.child false
private theorem pP4Pz0X0001110 : Done 16 4 xpP4Pz0X0001110 := ⟨by decide +kernel⟩
private def xpP4Pz0X0001111 := xpP4Pz0X000111.child true
private theorem pP4Pz0X0001111 : Done 16 4 xpP4Pz0X0001111 := ⟨by decide +kernel⟩
private theorem pP4Pz0X000111 : Done 16 4 xpP4Pz0X000111 :=
  Done.join (x := xpP4Pz0X000111) (by decide +kernel) pP4Pz0X0001110 pP4Pz0X0001111
private theorem pP4Pz0X00011 : Done 16 4 xpP4Pz0X00011 :=
  Done.join (x := xpP4Pz0X00011) (by decide +kernel) pP4Pz0X000110 pP4Pz0X000111
private theorem pP4Pz0X0001 : Done 16 4 xcheckJobP4PB01 :=
  Done.join (x := xcheckJobP4PB01) (by decide +kernel) pP4Pz0X00010 pP4Pz0X00011
theorem checkJobP4PB0 : Done 16 4 ((((Job.root (roots false) 4 true ordinary0).child false).child false).child false) :=
  Done.join (x := ((((Job.root (roots false) 4 true ordinary0).child false).child false).child false)) (by decide +kernel) pP4Pz0X0000 pP4Pz0X0001

#print axioms FivePairs.ChartData.checkJobP4PB0

end FivePairs.ChartData
