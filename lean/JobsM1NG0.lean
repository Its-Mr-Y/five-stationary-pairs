module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobM1NB00 := ((((((((Job.root (roots true) 1 false ordinary1).child false).child false).child false).child false).child false).child false).child false).child false
private def xpM1Nz0X000000000 := xcheckJobM1NB00.child false
private def xpM1Nz0X0000000000 := xpM1Nz0X000000000.child false
private theorem pM1Nz0X0000000000 : Done 16 1 xpM1Nz0X0000000000 := ⟨by decide +kernel⟩
private def xpM1Nz0X0000000001 := xpM1Nz0X000000000.child true
private def xpM1Nz0X00000000010 := xpM1Nz0X0000000001.child false
private theorem pM1Nz0X00000000010 : Done 16 1 xpM1Nz0X00000000010 := ⟨by decide +kernel⟩
private def xpM1Nz0X00000000011 := xpM1Nz0X0000000001.child true
private theorem pM1Nz0X00000000011 : Done 16 1 xpM1Nz0X00000000011 := ⟨by decide +kernel⟩
private theorem pM1Nz0X0000000001 : Done 16 1 xpM1Nz0X0000000001 :=
  Done.join (x := xpM1Nz0X0000000001) (by decide +kernel) pM1Nz0X00000000010 pM1Nz0X00000000011
private theorem pM1Nz0X000000000 : Done 16 1 xpM1Nz0X000000000 :=
  Done.join (x := xpM1Nz0X000000000) (by decide +kernel) pM1Nz0X0000000000 pM1Nz0X0000000001
private def xpM1Nz0X000000001 := xcheckJobM1NB00.child true
private def xpM1Nz0X0000000010 := xpM1Nz0X000000001.child false
private theorem pM1Nz0X0000000010 : Done 16 1 xpM1Nz0X0000000010 := ⟨by decide +kernel⟩
private def xpM1Nz0X0000000011 := xpM1Nz0X000000001.child true
private theorem pM1Nz0X0000000011 : Done 16 1 xpM1Nz0X0000000011 := ⟨by decide +kernel⟩
private theorem pM1Nz0X000000001 : Done 16 1 xpM1Nz0X000000001 :=
  Done.join (x := xpM1Nz0X000000001) (by decide +kernel) pM1Nz0X0000000010 pM1Nz0X0000000011
private theorem pM1Nz0X00000000 : Done 16 1 xcheckJobM1NB00 :=
  Done.join (x := xcheckJobM1NB00) (by decide +kernel) pM1Nz0X000000000 pM1Nz0X000000001
private def xcheckJobM1NB01 := ((((((((Job.root (roots true) 1 false ordinary1).child false).child false).child false).child false).child false).child false).child false).child true
private def xpM1Nz0X000000010 := xcheckJobM1NB01.child false
private def xpM1Nz0X0000000100 := xpM1Nz0X000000010.child false
private theorem pM1Nz0X0000000100 : Done 16 1 xpM1Nz0X0000000100 := ⟨by decide +kernel⟩
private def xpM1Nz0X0000000101 := xpM1Nz0X000000010.child true
private def xpM1Nz0X00000001010 := xpM1Nz0X0000000101.child false
private theorem pM1Nz0X00000001010 : Done 16 1 xpM1Nz0X00000001010 := ⟨by decide +kernel⟩
private def xpM1Nz0X00000001011 := xpM1Nz0X0000000101.child true
private theorem pM1Nz0X00000001011 : Done 16 1 xpM1Nz0X00000001011 := ⟨by decide +kernel⟩
private theorem pM1Nz0X0000000101 : Done 16 1 xpM1Nz0X0000000101 :=
  Done.join (x := xpM1Nz0X0000000101) (by decide +kernel) pM1Nz0X00000001010 pM1Nz0X00000001011
private theorem pM1Nz0X000000010 : Done 16 1 xpM1Nz0X000000010 :=
  Done.join (x := xpM1Nz0X000000010) (by decide +kernel) pM1Nz0X0000000100 pM1Nz0X0000000101
private def xpM1Nz0X000000011 := xcheckJobM1NB01.child true
private def xpM1Nz0X0000000110 := xpM1Nz0X000000011.child false
private theorem pM1Nz0X0000000110 : Done 16 1 xpM1Nz0X0000000110 := ⟨by decide +kernel⟩
private def xpM1Nz0X0000000111 := xpM1Nz0X000000011.child true
private theorem pM1Nz0X0000000111 : Done 16 1 xpM1Nz0X0000000111 := ⟨by decide +kernel⟩
private theorem pM1Nz0X000000011 : Done 16 1 xpM1Nz0X000000011 :=
  Done.join (x := xpM1Nz0X000000011) (by decide +kernel) pM1Nz0X0000000110 pM1Nz0X0000000111
private theorem pM1Nz0X00000001 : Done 16 1 xcheckJobM1NB01 :=
  Done.join (x := xcheckJobM1NB01) (by decide +kernel) pM1Nz0X000000010 pM1Nz0X000000011
theorem checkJobM1NB0 : Done 16 1 ((((((((Job.root (roots true) 1 false ordinary1).child false).child false).child false).child false).child false).child false).child false) :=
  Done.join (x := ((((((((Job.root (roots true) 1 false ordinary1).child false).child false).child false).child false).child false).child false).child false)) (by decide +kernel) pM1Nz0X00000000 pM1Nz0X00000001

#print axioms FivePairs.ChartData.checkJobM1NB0

end FivePairs.ChartData
