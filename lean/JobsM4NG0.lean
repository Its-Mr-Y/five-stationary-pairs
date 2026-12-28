module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobM4NB00 := (((Job.root (roots true) 4 false ordinary1).child false).child false).child false
private def xpM4Nz0X0000 := xcheckJobM4NB00.child false
private def xpM4Nz0X00000 := xpM4Nz0X0000.child false
private def xpM4Nz0X000000 := xpM4Nz0X00000.child false
private def xpM4Nz0X0000000 := xpM4Nz0X000000.child false
private theorem pM4Nz0X0000000 : Done 16 4 xpM4Nz0X0000000 := ⟨by decide +kernel⟩
private def xpM4Nz0X0000001 := xpM4Nz0X000000.child true
private def xpM4Nz0X00000010 := xpM4Nz0X0000001.child false
private theorem pM4Nz0X00000010 : Done 16 4 xpM4Nz0X00000010 := ⟨by decide +kernel⟩
private def xpM4Nz0X00000011 := xpM4Nz0X0000001.child true
private theorem pM4Nz0X00000011 : Done 16 4 xpM4Nz0X00000011 := ⟨by decide +kernel⟩
private theorem pM4Nz0X0000001 : Done 16 4 xpM4Nz0X0000001 :=
  Done.join (x := xpM4Nz0X0000001) (by decide +kernel) pM4Nz0X00000010 pM4Nz0X00000011
private theorem pM4Nz0X000000 : Done 16 4 xpM4Nz0X000000 :=
  Done.join (x := xpM4Nz0X000000) (by decide +kernel) pM4Nz0X0000000 pM4Nz0X0000001
private def xpM4Nz0X000001 := xpM4Nz0X00000.child true
private theorem pM4Nz0X000001 : Done 16 4 xpM4Nz0X000001 := ⟨by decide +kernel⟩
private theorem pM4Nz0X00000 : Done 16 4 xpM4Nz0X00000 :=
  Done.join (x := xpM4Nz0X00000) (by decide +kernel) pM4Nz0X000000 pM4Nz0X000001
private def xpM4Nz0X00001 := xpM4Nz0X0000.child true
private theorem pM4Nz0X00001 : Done 16 4 xpM4Nz0X00001 := ⟨by decide +kernel⟩
private theorem pM4Nz0X0000 : Done 16 4 xpM4Nz0X0000 :=
  Done.join (x := xpM4Nz0X0000) (by decide +kernel) pM4Nz0X00000 pM4Nz0X00001
private def xpM4Nz0X0001 := xcheckJobM4NB00.child true
private def xpM4Nz0X00010 := xpM4Nz0X0001.child false
private theorem pM4Nz0X00010 : Done 16 4 xpM4Nz0X00010 := ⟨by decide +kernel⟩
private def xpM4Nz0X00011 := xpM4Nz0X0001.child true
private theorem pM4Nz0X00011 : Done 16 4 xpM4Nz0X00011 := ⟨by decide +kernel⟩
private theorem pM4Nz0X0001 : Done 16 4 xpM4Nz0X0001 :=
  Done.join (x := xpM4Nz0X0001) (by decide +kernel) pM4Nz0X00010 pM4Nz0X00011
private theorem pM4Nz0X000 : Done 16 4 xcheckJobM4NB00 :=
  Done.join (x := xcheckJobM4NB00) (by decide +kernel) pM4Nz0X0000 pM4Nz0X0001
private def xcheckJobM4NB01 := (((Job.root (roots true) 4 false ordinary1).child false).child false).child true
private def xpM4Nz0X0010 := xcheckJobM4NB01.child false
private def xpM4Nz0X00100 := xpM4Nz0X0010.child false
private theorem pM4Nz0X00100 : Done 16 4 xpM4Nz0X00100 := ⟨by decide +kernel⟩
private def xpM4Nz0X00101 := xpM4Nz0X0010.child true
private theorem pM4Nz0X00101 : Done 16 4 xpM4Nz0X00101 := ⟨by decide +kernel⟩
private theorem pM4Nz0X0010 : Done 16 4 xpM4Nz0X0010 :=
  Done.join (x := xpM4Nz0X0010) (by decide +kernel) pM4Nz0X00100 pM4Nz0X00101
private def xpM4Nz0X0011 := xcheckJobM4NB01.child true
private theorem pM4Nz0X0011 : Done 16 4 xpM4Nz0X0011 := ⟨by decide +kernel⟩
private theorem pM4Nz0X001 : Done 16 4 xcheckJobM4NB01 :=
  Done.join (x := xcheckJobM4NB01) (by decide +kernel) pM4Nz0X0010 pM4Nz0X0011
theorem checkJobM4NB0 : Done 16 4 (((Job.root (roots true) 4 false ordinary1).child false).child false) :=
  Done.join (x := (((Job.root (roots true) 4 false ordinary1).child false).child false)) (by decide +kernel) pM4Nz0X000 pM4Nz0X001

#print axioms FivePairs.ChartData.checkJobM4NB0

private def xcheckJobM4NB10 := (((((Job.root (roots true) 4 false ordinary1).child false).child true).child false).child false).child false
private theorem pM4Nz1X01000 : Done 16 4 xcheckJobM4NB10 := ⟨by decide +kernel⟩
private def xcheckJobM4NB11 := (((((Job.root (roots true) 4 false ordinary1).child false).child true).child false).child false).child true
private theorem pM4Nz1X01001 : Done 16 4 xcheckJobM4NB11 := ⟨by decide +kernel⟩
theorem checkJobM4NB1 : Done 16 4 (((((Job.root (roots true) 4 false ordinary1).child false).child true).child false).child false) :=
  Done.join (x := (((((Job.root (roots true) 4 false ordinary1).child false).child true).child false).child false)) (by decide +kernel) pM4Nz1X01000 pM4Nz1X01001

#print axioms FivePairs.ChartData.checkJobM4NB1

end FivePairs.ChartData
