module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobM2NB00 := ((((Job.root (roots true) 2 false ordinary1).child false).child false).child false).child false
private def xpM2Nz0X00000 := xcheckJobM2NB00.child false
private def xpM2Nz0X000000 := xpM2Nz0X00000.child false
private def xpM2Nz0X0000000 := xpM2Nz0X000000.child false
private def xpM2Nz0X00000000 := xpM2Nz0X0000000.child false
private def xpM2Nz0X000000000 := xpM2Nz0X00000000.child false
private theorem pM2Nz0X000000000 : Done 16 2 xpM2Nz0X000000000 := ⟨by decide +kernel⟩
private def xpM2Nz0X000000001 := xpM2Nz0X00000000.child true
private def xpM2Nz0X0000000010 := xpM2Nz0X000000001.child false
private theorem pM2Nz0X0000000010 : Done 16 2 xpM2Nz0X0000000010 := ⟨by decide +kernel⟩
private def xpM2Nz0X0000000011 := xpM2Nz0X000000001.child true
private theorem pM2Nz0X0000000011 : Done 16 2 xpM2Nz0X0000000011 := ⟨by decide +kernel⟩
private theorem pM2Nz0X000000001 : Done 16 2 xpM2Nz0X000000001 :=
  Done.join (x := xpM2Nz0X000000001) (by decide +kernel) pM2Nz0X0000000010 pM2Nz0X0000000011
private theorem pM2Nz0X00000000 : Done 16 2 xpM2Nz0X00000000 :=
  Done.join (x := xpM2Nz0X00000000) (by decide +kernel) pM2Nz0X000000000 pM2Nz0X000000001
private def xpM2Nz0X00000001 := xpM2Nz0X0000000.child true
private theorem pM2Nz0X00000001 : Done 16 2 xpM2Nz0X00000001 := ⟨by decide +kernel⟩
private theorem pM2Nz0X0000000 : Done 16 2 xpM2Nz0X0000000 :=
  Done.join (x := xpM2Nz0X0000000) (by decide +kernel) pM2Nz0X00000000 pM2Nz0X00000001
private def xpM2Nz0X0000001 := xpM2Nz0X000000.child true
private def xpM2Nz0X00000010 := xpM2Nz0X0000001.child false
private def xpM2Nz0X000000100 := xpM2Nz0X00000010.child false
private theorem pM2Nz0X000000100 : Done 16 2 xpM2Nz0X000000100 := ⟨by decide +kernel⟩
private def xpM2Nz0X000000101 := xpM2Nz0X00000010.child true
private theorem pM2Nz0X000000101 : Done 16 2 xpM2Nz0X000000101 := ⟨by decide +kernel⟩
private theorem pM2Nz0X00000010 : Done 16 2 xpM2Nz0X00000010 :=
  Done.join (x := xpM2Nz0X00000010) (by decide +kernel) pM2Nz0X000000100 pM2Nz0X000000101
private def xpM2Nz0X00000011 := xpM2Nz0X0000001.child true
private theorem pM2Nz0X00000011 : Done 16 2 xpM2Nz0X00000011 := ⟨by decide +kernel⟩
private theorem pM2Nz0X0000001 : Done 16 2 xpM2Nz0X0000001 :=
  Done.join (x := xpM2Nz0X0000001) (by decide +kernel) pM2Nz0X00000010 pM2Nz0X00000011
private theorem pM2Nz0X000000 : Done 16 2 xpM2Nz0X000000 :=
  Done.join (x := xpM2Nz0X000000) (by decide +kernel) pM2Nz0X0000000 pM2Nz0X0000001
private def xpM2Nz0X000001 := xpM2Nz0X00000.child true
private def xpM2Nz0X0000010 := xpM2Nz0X000001.child false
private def xpM2Nz0X00000100 := xpM2Nz0X0000010.child false
private theorem pM2Nz0X00000100 : Done 16 2 xpM2Nz0X00000100 := ⟨by decide +kernel⟩
private def xpM2Nz0X00000101 := xpM2Nz0X0000010.child true
private theorem pM2Nz0X00000101 : Done 16 2 xpM2Nz0X00000101 := ⟨by decide +kernel⟩
private theorem pM2Nz0X0000010 : Done 16 2 xpM2Nz0X0000010 :=
  Done.join (x := xpM2Nz0X0000010) (by decide +kernel) pM2Nz0X00000100 pM2Nz0X00000101
private def xpM2Nz0X0000011 := xpM2Nz0X000001.child true
private theorem pM2Nz0X0000011 : Done 16 2 xpM2Nz0X0000011 := ⟨by decide +kernel⟩
private theorem pM2Nz0X000001 : Done 16 2 xpM2Nz0X000001 :=
  Done.join (x := xpM2Nz0X000001) (by decide +kernel) pM2Nz0X0000010 pM2Nz0X0000011
private theorem pM2Nz0X00000 : Done 16 2 xpM2Nz0X00000 :=
  Done.join (x := xpM2Nz0X00000) (by decide +kernel) pM2Nz0X000000 pM2Nz0X000001
private def xpM2Nz0X00001 := xcheckJobM2NB00.child true
private def xpM2Nz0X000010 := xpM2Nz0X00001.child false
private def xpM2Nz0X0000100 := xpM2Nz0X000010.child false
private def xpM2Nz0X00001000 := xpM2Nz0X0000100.child false
private theorem pM2Nz0X00001000 : Done 16 2 xpM2Nz0X00001000 := ⟨by decide +kernel⟩
private def xpM2Nz0X00001001 := xpM2Nz0X0000100.child true
private def xpM2Nz0X000010010 := xpM2Nz0X00001001.child false
private theorem pM2Nz0X000010010 : Done 16 2 xpM2Nz0X000010010 := ⟨by decide +kernel⟩
private def xpM2Nz0X000010011 := xpM2Nz0X00001001.child true
private theorem pM2Nz0X000010011 : Done 16 2 xpM2Nz0X000010011 := ⟨by decide +kernel⟩
private theorem pM2Nz0X00001001 : Done 16 2 xpM2Nz0X00001001 :=
  Done.join (x := xpM2Nz0X00001001) (by decide +kernel) pM2Nz0X000010010 pM2Nz0X000010011
private theorem pM2Nz0X0000100 : Done 16 2 xpM2Nz0X0000100 :=
  Done.join (x := xpM2Nz0X0000100) (by decide +kernel) pM2Nz0X00001000 pM2Nz0X00001001
private def xpM2Nz0X0000101 := xpM2Nz0X000010.child true
private theorem pM2Nz0X0000101 : Done 16 2 xpM2Nz0X0000101 := ⟨by decide +kernel⟩
private theorem pM2Nz0X000010 : Done 16 2 xpM2Nz0X000010 :=
  Done.join (x := xpM2Nz0X000010) (by decide +kernel) pM2Nz0X0000100 pM2Nz0X0000101
private def xpM2Nz0X000011 := xpM2Nz0X00001.child true
private theorem pM2Nz0X000011 : Done 16 2 xpM2Nz0X000011 := ⟨by decide +kernel⟩
private theorem pM2Nz0X00001 : Done 16 2 xpM2Nz0X00001 :=
  Done.join (x := xpM2Nz0X00001) (by decide +kernel) pM2Nz0X000010 pM2Nz0X000011
private theorem pM2Nz0X0000 : Done 16 2 xcheckJobM2NB00 :=
  Done.join (x := xcheckJobM2NB00) (by decide +kernel) pM2Nz0X00000 pM2Nz0X00001
private def xcheckJobM2NB01 := ((((Job.root (roots true) 2 false ordinary1).child false).child false).child false).child true
private theorem pM2Nz0X0001 : Done 16 2 xcheckJobM2NB01 := ⟨by decide +kernel⟩
theorem checkJobM2NB0 : Done 16 2 ((((Job.root (roots true) 2 false ordinary1).child false).child false).child false) :=
  Done.join (x := ((((Job.root (roots true) 2 false ordinary1).child false).child false).child false)) (by decide +kernel) pM2Nz0X0000 pM2Nz0X0001

#print axioms FivePairs.ChartData.checkJobM2NB0

private def xcheckJobM2NB10 := ((((Job.root (roots true) 2 false ordinary1).child false).child false).child true).child false
private def xpM2Nz1X00100 := xcheckJobM2NB10.child false
private def xpM2Nz1X001000 := xpM2Nz1X00100.child false
private theorem pM2Nz1X001000 : Done 16 2 xpM2Nz1X001000 := ⟨by decide +kernel⟩
private def xpM2Nz1X001001 := xpM2Nz1X00100.child true
private def xpM2Nz1X0010010 := xpM2Nz1X001001.child false
private def xpM2Nz1X00100100 := xpM2Nz1X0010010.child false
private theorem pM2Nz1X00100100 : Done 16 2 xpM2Nz1X00100100 := ⟨by decide +kernel⟩
private def xpM2Nz1X00100101 := xpM2Nz1X0010010.child true
private theorem pM2Nz1X00100101 : Done 16 2 xpM2Nz1X00100101 := ⟨by decide +kernel⟩
private theorem pM2Nz1X0010010 : Done 16 2 xpM2Nz1X0010010 :=
  Done.join (x := xpM2Nz1X0010010) (by decide +kernel) pM2Nz1X00100100 pM2Nz1X00100101
private def xpM2Nz1X0010011 := xpM2Nz1X001001.child true
private theorem pM2Nz1X0010011 : Done 16 2 xpM2Nz1X0010011 := ⟨by decide +kernel⟩
private theorem pM2Nz1X001001 : Done 16 2 xpM2Nz1X001001 :=
  Done.join (x := xpM2Nz1X001001) (by decide +kernel) pM2Nz1X0010010 pM2Nz1X0010011
private theorem pM2Nz1X00100 : Done 16 2 xpM2Nz1X00100 :=
  Done.join (x := xpM2Nz1X00100) (by decide +kernel) pM2Nz1X001000 pM2Nz1X001001
private def xpM2Nz1X00101 := xcheckJobM2NB10.child true
private theorem pM2Nz1X00101 : Done 16 2 xpM2Nz1X00101 := ⟨by decide +kernel⟩
private theorem pM2Nz1X0010 : Done 16 2 xcheckJobM2NB10 :=
  Done.join (x := xcheckJobM2NB10) (by decide +kernel) pM2Nz1X00100 pM2Nz1X00101
private def xcheckJobM2NB11 := ((((Job.root (roots true) 2 false ordinary1).child false).child false).child true).child true
private theorem pM2Nz1X0011 : Done 16 2 xcheckJobM2NB11 := ⟨by decide +kernel⟩
theorem checkJobM2NB1 : Done 16 2 ((((Job.root (roots true) 2 false ordinary1).child false).child false).child true) :=
  Done.join (x := ((((Job.root (roots true) 2 false ordinary1).child false).child false).child true)) (by decide +kernel) pM2Nz1X0010 pM2Nz1X0011

#print axioms FivePairs.ChartData.checkJobM2NB1

end FivePairs.ChartData
