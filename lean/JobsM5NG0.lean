module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobM5NB00 := ((((Job.root (roots true) 5 false ordinary1).child false).child false).child false).child false
private def xpM5Nz0X00000 := xcheckJobM5NB00.child false
private def xpM5Nz0X000000 := xpM5Nz0X00000.child false
private def xpM5Nz0X0000000 := xpM5Nz0X000000.child false
private def xpM5Nz0X00000000 := xpM5Nz0X0000000.child false
private def xpM5Nz0X000000000 := xpM5Nz0X00000000.child false
private theorem pM5Nz0X000000000 : Done 16 5 xpM5Nz0X000000000 := ⟨by decide +kernel⟩
private def xpM5Nz0X000000001 := xpM5Nz0X00000000.child true
private def xpM5Nz0X0000000010 := xpM5Nz0X000000001.child false
private theorem pM5Nz0X0000000010 : Done 16 5 xpM5Nz0X0000000010 := ⟨by decide +kernel⟩
private def xpM5Nz0X0000000011 := xpM5Nz0X000000001.child true
private def xpM5Nz0X00000000110 := xpM5Nz0X0000000011.child false
private theorem pM5Nz0X00000000110 : Done 16 5 xpM5Nz0X00000000110 := ⟨by decide +kernel⟩
private def xpM5Nz0X00000000111 := xpM5Nz0X0000000011.child true
private theorem pM5Nz0X00000000111 : Done 16 5 xpM5Nz0X00000000111 := ⟨by decide +kernel⟩
private theorem pM5Nz0X0000000011 : Done 16 5 xpM5Nz0X0000000011 :=
  Done.join (x := xpM5Nz0X0000000011) (by decide +kernel) pM5Nz0X00000000110 pM5Nz0X00000000111
private theorem pM5Nz0X000000001 : Done 16 5 xpM5Nz0X000000001 :=
  Done.join (x := xpM5Nz0X000000001) (by decide +kernel) pM5Nz0X0000000010 pM5Nz0X0000000011
private theorem pM5Nz0X00000000 : Done 16 5 xpM5Nz0X00000000 :=
  Done.join (x := xpM5Nz0X00000000) (by decide +kernel) pM5Nz0X000000000 pM5Nz0X000000001
private def xpM5Nz0X00000001 := xpM5Nz0X0000000.child true
private theorem pM5Nz0X00000001 : Done 16 5 xpM5Nz0X00000001 := ⟨by decide +kernel⟩
private theorem pM5Nz0X0000000 : Done 16 5 xpM5Nz0X0000000 :=
  Done.join (x := xpM5Nz0X0000000) (by decide +kernel) pM5Nz0X00000000 pM5Nz0X00000001
private def xpM5Nz0X0000001 := xpM5Nz0X000000.child true
private def xpM5Nz0X00000010 := xpM5Nz0X0000001.child false
private def xpM5Nz0X000000100 := xpM5Nz0X00000010.child false
private def xpM5Nz0X0000001000 := xpM5Nz0X000000100.child false
private def xpM5Nz0X00000010000 := xpM5Nz0X0000001000.child false
private def xpM5Nz0X000000100000 := xpM5Nz0X00000010000.child false
private theorem pM5Nz0X000000100000 : Done 16 5 xpM5Nz0X000000100000 := ⟨by decide +kernel⟩
private def xpM5Nz0X000000100001 := xpM5Nz0X00000010000.child true
private theorem pM5Nz0X000000100001 : Done 16 5 xpM5Nz0X000000100001 := ⟨by decide +kernel⟩
private theorem pM5Nz0X00000010000 : Done 16 5 xpM5Nz0X00000010000 :=
  Done.join (x := xpM5Nz0X00000010000) (by decide +kernel) pM5Nz0X000000100000 pM5Nz0X000000100001
private def xpM5Nz0X00000010001 := xpM5Nz0X0000001000.child true
private theorem pM5Nz0X00000010001 : Done 16 5 xpM5Nz0X00000010001 := ⟨by decide +kernel⟩
private theorem pM5Nz0X0000001000 : Done 16 5 xpM5Nz0X0000001000 :=
  Done.join (x := xpM5Nz0X0000001000) (by decide +kernel) pM5Nz0X00000010000 pM5Nz0X00000010001
private def xpM5Nz0X0000001001 := xpM5Nz0X000000100.child true
private def xpM5Nz0X00000010010 := xpM5Nz0X0000001001.child false
private def xpM5Nz0X000000100100 := xpM5Nz0X00000010010.child false
private theorem pM5Nz0X000000100100 : Done 16 5 xpM5Nz0X000000100100 := ⟨by decide +kernel⟩
private def xpM5Nz0X000000100101 := xpM5Nz0X00000010010.child true
private theorem pM5Nz0X000000100101 : Done 16 5 xpM5Nz0X000000100101 := ⟨by decide +kernel⟩
private theorem pM5Nz0X00000010010 : Done 16 5 xpM5Nz0X00000010010 :=
  Done.join (x := xpM5Nz0X00000010010) (by decide +kernel) pM5Nz0X000000100100 pM5Nz0X000000100101
private def xpM5Nz0X00000010011 := xpM5Nz0X0000001001.child true
private theorem pM5Nz0X00000010011 : Done 16 5 xpM5Nz0X00000010011 := ⟨by decide +kernel⟩
private theorem pM5Nz0X0000001001 : Done 16 5 xpM5Nz0X0000001001 :=
  Done.join (x := xpM5Nz0X0000001001) (by decide +kernel) pM5Nz0X00000010010 pM5Nz0X00000010011
private theorem pM5Nz0X000000100 : Done 16 5 xpM5Nz0X000000100 :=
  Done.join (x := xpM5Nz0X000000100) (by decide +kernel) pM5Nz0X0000001000 pM5Nz0X0000001001
private def xpM5Nz0X000000101 := xpM5Nz0X00000010.child true
private theorem pM5Nz0X000000101 : Done 16 5 xpM5Nz0X000000101 := ⟨by decide +kernel⟩
private theorem pM5Nz0X00000010 : Done 16 5 xpM5Nz0X00000010 :=
  Done.join (x := xpM5Nz0X00000010) (by decide +kernel) pM5Nz0X000000100 pM5Nz0X000000101
private def xpM5Nz0X00000011 := xpM5Nz0X0000001.child true
private theorem pM5Nz0X00000011 : Done 16 5 xpM5Nz0X00000011 := ⟨by decide +kernel⟩
private theorem pM5Nz0X0000001 : Done 16 5 xpM5Nz0X0000001 :=
  Done.join (x := xpM5Nz0X0000001) (by decide +kernel) pM5Nz0X00000010 pM5Nz0X00000011
private theorem pM5Nz0X000000 : Done 16 5 xpM5Nz0X000000 :=
  Done.join (x := xpM5Nz0X000000) (by decide +kernel) pM5Nz0X0000000 pM5Nz0X0000001
private def xpM5Nz0X000001 := xpM5Nz0X00000.child true
private def xpM5Nz0X0000010 := xpM5Nz0X000001.child false
private def xpM5Nz0X00000100 := xpM5Nz0X0000010.child false
private theorem pM5Nz0X00000100 : Done 16 5 xpM5Nz0X00000100 := ⟨by decide +kernel⟩
private def xpM5Nz0X00000101 := xpM5Nz0X0000010.child true
private theorem pM5Nz0X00000101 : Done 16 5 xpM5Nz0X00000101 := ⟨by decide +kernel⟩
private theorem pM5Nz0X0000010 : Done 16 5 xpM5Nz0X0000010 :=
  Done.join (x := xpM5Nz0X0000010) (by decide +kernel) pM5Nz0X00000100 pM5Nz0X00000101
private def xpM5Nz0X0000011 := xpM5Nz0X000001.child true
private theorem pM5Nz0X0000011 : Done 16 5 xpM5Nz0X0000011 := ⟨by decide +kernel⟩
private theorem pM5Nz0X000001 : Done 16 5 xpM5Nz0X000001 :=
  Done.join (x := xpM5Nz0X000001) (by decide +kernel) pM5Nz0X0000010 pM5Nz0X0000011
private theorem pM5Nz0X00000 : Done 16 5 xpM5Nz0X00000 :=
  Done.join (x := xpM5Nz0X00000) (by decide +kernel) pM5Nz0X000000 pM5Nz0X000001
private def xpM5Nz0X00001 := xcheckJobM5NB00.child true
private def xpM5Nz0X000010 := xpM5Nz0X00001.child false
private def xpM5Nz0X0000100 := xpM5Nz0X000010.child false
private theorem pM5Nz0X0000100 : Done 16 5 xpM5Nz0X0000100 := ⟨by decide +kernel⟩
private def xpM5Nz0X0000101 := xpM5Nz0X000010.child true
private theorem pM5Nz0X0000101 : Done 16 5 xpM5Nz0X0000101 := ⟨by decide +kernel⟩
private theorem pM5Nz0X000010 : Done 16 5 xpM5Nz0X000010 :=
  Done.join (x := xpM5Nz0X000010) (by decide +kernel) pM5Nz0X0000100 pM5Nz0X0000101
private def xpM5Nz0X000011 := xpM5Nz0X00001.child true
private theorem pM5Nz0X000011 : Done 16 5 xpM5Nz0X000011 := ⟨by decide +kernel⟩
private theorem pM5Nz0X00001 : Done 16 5 xpM5Nz0X00001 :=
  Done.join (x := xpM5Nz0X00001) (by decide +kernel) pM5Nz0X000010 pM5Nz0X000011
private theorem pM5Nz0X0000 : Done 16 5 xcheckJobM5NB00 :=
  Done.join (x := xcheckJobM5NB00) (by decide +kernel) pM5Nz0X00000 pM5Nz0X00001
private def xcheckJobM5NB01 := ((((Job.root (roots true) 5 false ordinary1).child false).child false).child false).child true
private theorem pM5Nz0X0001 : Done 16 5 xcheckJobM5NB01 := ⟨by decide +kernel⟩
theorem checkJobM5NB0 : Done 16 5 ((((Job.root (roots true) 5 false ordinary1).child false).child false).child false) :=
  Done.join (x := ((((Job.root (roots true) 5 false ordinary1).child false).child false).child false)) (by decide +kernel) pM5Nz0X0000 pM5Nz0X0001

#print axioms FivePairs.ChartData.checkJobM5NB0

end FivePairs.ChartData
