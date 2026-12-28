module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP4NB00 := ((((Job.root (roots false) 4 false ordinary0).child false).child false).child false).child false
private def xpP4Nz0X00000 := xcheckJobP4NB00.child false
private def xpP4Nz0X000000 := xpP4Nz0X00000.child false
private def xpP4Nz0X0000000 := xpP4Nz0X000000.child false
private def xpP4Nz0X00000000 := xpP4Nz0X0000000.child false
private def xpP4Nz0X000000000 := xpP4Nz0X00000000.child false
private theorem pP4Nz0X000000000 : Done 16 4 xpP4Nz0X000000000 := ⟨by decide +kernel⟩
private def xpP4Nz0X000000001 := xpP4Nz0X00000000.child true
private def xpP4Nz0X0000000010 := xpP4Nz0X000000001.child false
private theorem pP4Nz0X0000000010 : Done 16 4 xpP4Nz0X0000000010 := ⟨by decide +kernel⟩
private def xpP4Nz0X0000000011 := xpP4Nz0X000000001.child true
private def xpP4Nz0X00000000110 := xpP4Nz0X0000000011.child false
private theorem pP4Nz0X00000000110 : Done 16 4 xpP4Nz0X00000000110 := ⟨by decide +kernel⟩
private def xpP4Nz0X00000000111 := xpP4Nz0X0000000011.child true
private theorem pP4Nz0X00000000111 : Done 16 4 xpP4Nz0X00000000111 := ⟨by decide +kernel⟩
private theorem pP4Nz0X0000000011 : Done 16 4 xpP4Nz0X0000000011 :=
  Done.join (x := xpP4Nz0X0000000011) (by decide +kernel) pP4Nz0X00000000110 pP4Nz0X00000000111
private theorem pP4Nz0X000000001 : Done 16 4 xpP4Nz0X000000001 :=
  Done.join (x := xpP4Nz0X000000001) (by decide +kernel) pP4Nz0X0000000010 pP4Nz0X0000000011
private theorem pP4Nz0X00000000 : Done 16 4 xpP4Nz0X00000000 :=
  Done.join (x := xpP4Nz0X00000000) (by decide +kernel) pP4Nz0X000000000 pP4Nz0X000000001
private def xpP4Nz0X00000001 := xpP4Nz0X0000000.child true
private theorem pP4Nz0X00000001 : Done 16 4 xpP4Nz0X00000001 := ⟨by decide +kernel⟩
private theorem pP4Nz0X0000000 : Done 16 4 xpP4Nz0X0000000 :=
  Done.join (x := xpP4Nz0X0000000) (by decide +kernel) pP4Nz0X00000000 pP4Nz0X00000001
private def xpP4Nz0X0000001 := xpP4Nz0X000000.child true
private def xpP4Nz0X00000010 := xpP4Nz0X0000001.child false
private def xpP4Nz0X000000100 := xpP4Nz0X00000010.child false
private def xpP4Nz0X0000001000 := xpP4Nz0X000000100.child false
private theorem pP4Nz0X0000001000 : Done 16 4 xpP4Nz0X0000001000 := ⟨by decide +kernel⟩
private def xpP4Nz0X0000001001 := xpP4Nz0X000000100.child true
private theorem pP4Nz0X0000001001 : Done 16 4 xpP4Nz0X0000001001 := ⟨by decide +kernel⟩
private theorem pP4Nz0X000000100 : Done 16 4 xpP4Nz0X000000100 :=
  Done.join (x := xpP4Nz0X000000100) (by decide +kernel) pP4Nz0X0000001000 pP4Nz0X0000001001
private def xpP4Nz0X000000101 := xpP4Nz0X00000010.child true
private theorem pP4Nz0X000000101 : Done 16 4 xpP4Nz0X000000101 := ⟨by decide +kernel⟩
private theorem pP4Nz0X00000010 : Done 16 4 xpP4Nz0X00000010 :=
  Done.join (x := xpP4Nz0X00000010) (by decide +kernel) pP4Nz0X000000100 pP4Nz0X000000101
private def xpP4Nz0X00000011 := xpP4Nz0X0000001.child true
private theorem pP4Nz0X00000011 : Done 16 4 xpP4Nz0X00000011 := ⟨by decide +kernel⟩
private theorem pP4Nz0X0000001 : Done 16 4 xpP4Nz0X0000001 :=
  Done.join (x := xpP4Nz0X0000001) (by decide +kernel) pP4Nz0X00000010 pP4Nz0X00000011
private theorem pP4Nz0X000000 : Done 16 4 xpP4Nz0X000000 :=
  Done.join (x := xpP4Nz0X000000) (by decide +kernel) pP4Nz0X0000000 pP4Nz0X0000001
private def xpP4Nz0X000001 := xpP4Nz0X00000.child true
private theorem pP4Nz0X000001 : Done 16 4 xpP4Nz0X000001 := ⟨by decide +kernel⟩
private theorem pP4Nz0X00000 : Done 16 4 xpP4Nz0X00000 :=
  Done.join (x := xpP4Nz0X00000) (by decide +kernel) pP4Nz0X000000 pP4Nz0X000001
private def xpP4Nz0X00001 := xcheckJobP4NB00.child true
private theorem pP4Nz0X00001 : Done 16 4 xpP4Nz0X00001 := ⟨by decide +kernel⟩
private theorem pP4Nz0X0000 : Done 16 4 xcheckJobP4NB00 :=
  Done.join (x := xcheckJobP4NB00) (by decide +kernel) pP4Nz0X00000 pP4Nz0X00001
private def xcheckJobP4NB01 := ((((Job.root (roots false) 4 false ordinary0).child false).child false).child false).child true
private def xpP4Nz0X00010 := xcheckJobP4NB01.child false
private theorem pP4Nz0X00010 : Done 16 4 xpP4Nz0X00010 := ⟨by decide +kernel⟩
private def xpP4Nz0X00011 := xcheckJobP4NB01.child true
private def xpP4Nz0X000110 := xpP4Nz0X00011.child false
private theorem pP4Nz0X000110 : Done 16 4 xpP4Nz0X000110 := ⟨by decide +kernel⟩
private def xpP4Nz0X000111 := xpP4Nz0X00011.child true
private def xpP4Nz0X0001110 := xpP4Nz0X000111.child false
private theorem pP4Nz0X0001110 : Done 16 4 xpP4Nz0X0001110 := ⟨by decide +kernel⟩
private def xpP4Nz0X0001111 := xpP4Nz0X000111.child true
private theorem pP4Nz0X0001111 : Done 16 4 xpP4Nz0X0001111 := ⟨by decide +kernel⟩
private theorem pP4Nz0X000111 : Done 16 4 xpP4Nz0X000111 :=
  Done.join (x := xpP4Nz0X000111) (by decide +kernel) pP4Nz0X0001110 pP4Nz0X0001111
private theorem pP4Nz0X00011 : Done 16 4 xpP4Nz0X00011 :=
  Done.join (x := xpP4Nz0X00011) (by decide +kernel) pP4Nz0X000110 pP4Nz0X000111
private theorem pP4Nz0X0001 : Done 16 4 xcheckJobP4NB01 :=
  Done.join (x := xcheckJobP4NB01) (by decide +kernel) pP4Nz0X00010 pP4Nz0X00011
theorem checkJobP4NB0 : Done 16 4 ((((Job.root (roots false) 4 false ordinary0).child false).child false).child false) :=
  Done.join (x := ((((Job.root (roots false) 4 false ordinary0).child false).child false).child false)) (by decide +kernel) pP4Nz0X0000 pP4Nz0X0001

#print axioms FivePairs.ChartData.checkJobP4NB0

private def xcheckJobP4NB10 := ((((((Job.root (roots false) 4 false ordinary0).child false).child false).child true).child false).child false).child false
private def xpP4Nz1X0010000 := xcheckJobP4NB10.child false
private def xpP4Nz1X00100000 := xpP4Nz1X0010000.child false
private theorem pP4Nz1X00100000 : Done 16 4 xpP4Nz1X00100000 := ⟨by decide +kernel⟩
private def xpP4Nz1X00100001 := xpP4Nz1X0010000.child true
private def xpP4Nz1X001000010 := xpP4Nz1X00100001.child false
private theorem pP4Nz1X001000010 : Done 16 4 xpP4Nz1X001000010 := ⟨by decide +kernel⟩
private def xpP4Nz1X001000011 := xpP4Nz1X00100001.child true
private theorem pP4Nz1X001000011 : Done 16 4 xpP4Nz1X001000011 := ⟨by decide +kernel⟩
private theorem pP4Nz1X00100001 : Done 16 4 xpP4Nz1X00100001 :=
  Done.join (x := xpP4Nz1X00100001) (by decide +kernel) pP4Nz1X001000010 pP4Nz1X001000011
private theorem pP4Nz1X0010000 : Done 16 4 xpP4Nz1X0010000 :=
  Done.join (x := xpP4Nz1X0010000) (by decide +kernel) pP4Nz1X00100000 pP4Nz1X00100001
private def xpP4Nz1X0010001 := xcheckJobP4NB10.child true
private def xpP4Nz1X00100010 := xpP4Nz1X0010001.child false
private def xpP4Nz1X001000100 := xpP4Nz1X00100010.child false
private def xpP4Nz1X0010001000 := xpP4Nz1X001000100.child false
private def xpP4Nz1X00100010000 := xpP4Nz1X0010001000.child false
private def xpP4Nz1X001000100000 := xpP4Nz1X00100010000.child false
private theorem pP4Nz1X001000100000 : Done 16 4 xpP4Nz1X001000100000 := ⟨by decide +kernel⟩
private def xpP4Nz1X001000100001 := xpP4Nz1X00100010000.child true
private theorem pP4Nz1X001000100001 : Done 16 4 xpP4Nz1X001000100001 := ⟨by decide +kernel⟩
private theorem pP4Nz1X00100010000 : Done 16 4 xpP4Nz1X00100010000 :=
  Done.join (x := xpP4Nz1X00100010000) (by decide +kernel) pP4Nz1X001000100000 pP4Nz1X001000100001
private def xpP4Nz1X00100010001 := xpP4Nz1X0010001000.child true
private theorem pP4Nz1X00100010001 : Done 16 4 xpP4Nz1X00100010001 := ⟨by decide +kernel⟩
private theorem pP4Nz1X0010001000 : Done 16 4 xpP4Nz1X0010001000 :=
  Done.join (x := xpP4Nz1X0010001000) (by decide +kernel) pP4Nz1X00100010000 pP4Nz1X00100010001
private def xpP4Nz1X0010001001 := xpP4Nz1X001000100.child true
private theorem pP4Nz1X0010001001 : Done 16 4 xpP4Nz1X0010001001 := ⟨by decide +kernel⟩
private theorem pP4Nz1X001000100 : Done 16 4 xpP4Nz1X001000100 :=
  Done.join (x := xpP4Nz1X001000100) (by decide +kernel) pP4Nz1X0010001000 pP4Nz1X0010001001
private def xpP4Nz1X001000101 := xpP4Nz1X00100010.child true
private def xpP4Nz1X0010001010 := xpP4Nz1X001000101.child false
private def xpP4Nz1X00100010100 := xpP4Nz1X0010001010.child false
private theorem pP4Nz1X00100010100 : Done 16 4 xpP4Nz1X00100010100 := ⟨by decide +kernel⟩
private def xpP4Nz1X00100010101 := xpP4Nz1X0010001010.child true
private theorem pP4Nz1X00100010101 : Done 16 4 xpP4Nz1X00100010101 := ⟨by decide +kernel⟩
private theorem pP4Nz1X0010001010 : Done 16 4 xpP4Nz1X0010001010 :=
  Done.join (x := xpP4Nz1X0010001010) (by decide +kernel) pP4Nz1X00100010100 pP4Nz1X00100010101
private def xpP4Nz1X0010001011 := xpP4Nz1X001000101.child true
private theorem pP4Nz1X0010001011 : Done 16 4 xpP4Nz1X0010001011 := ⟨by decide +kernel⟩
private theorem pP4Nz1X001000101 : Done 16 4 xpP4Nz1X001000101 :=
  Done.join (x := xpP4Nz1X001000101) (by decide +kernel) pP4Nz1X0010001010 pP4Nz1X0010001011
private theorem pP4Nz1X00100010 : Done 16 4 xpP4Nz1X00100010 :=
  Done.join (x := xpP4Nz1X00100010) (by decide +kernel) pP4Nz1X001000100 pP4Nz1X001000101
private def xpP4Nz1X00100011 := xpP4Nz1X0010001.child true
private theorem pP4Nz1X00100011 : Done 16 4 xpP4Nz1X00100011 := ⟨by decide +kernel⟩
private theorem pP4Nz1X0010001 : Done 16 4 xpP4Nz1X0010001 :=
  Done.join (x := xpP4Nz1X0010001) (by decide +kernel) pP4Nz1X00100010 pP4Nz1X00100011
private theorem pP4Nz1X001000 : Done 16 4 xcheckJobP4NB10 :=
  Done.join (x := xcheckJobP4NB10) (by decide +kernel) pP4Nz1X0010000 pP4Nz1X0010001
private def xcheckJobP4NB11 := ((((((Job.root (roots false) 4 false ordinary0).child false).child false).child true).child false).child false).child true
private def xpP4Nz1X0010010 := xcheckJobP4NB11.child false
private def xpP4Nz1X00100100 := xpP4Nz1X0010010.child false
private theorem pP4Nz1X00100100 : Done 16 4 xpP4Nz1X00100100 := ⟨by decide +kernel⟩
private def xpP4Nz1X00100101 := xpP4Nz1X0010010.child true
private theorem pP4Nz1X00100101 : Done 16 4 xpP4Nz1X00100101 := ⟨by decide +kernel⟩
private theorem pP4Nz1X0010010 : Done 16 4 xpP4Nz1X0010010 :=
  Done.join (x := xpP4Nz1X0010010) (by decide +kernel) pP4Nz1X00100100 pP4Nz1X00100101
private def xpP4Nz1X0010011 := xcheckJobP4NB11.child true
private theorem pP4Nz1X0010011 : Done 16 4 xpP4Nz1X0010011 := ⟨by decide +kernel⟩
private theorem pP4Nz1X001001 : Done 16 4 xcheckJobP4NB11 :=
  Done.join (x := xcheckJobP4NB11) (by decide +kernel) pP4Nz1X0010010 pP4Nz1X0010011
theorem checkJobP4NB1 : Done 16 4 ((((((Job.root (roots false) 4 false ordinary0).child false).child false).child true).child false).child false) :=
  Done.join (x := ((((((Job.root (roots false) 4 false ordinary0).child false).child false).child true).child false).child false)) (by decide +kernel) pP4Nz1X001000 pP4Nz1X001001

#print axioms FivePairs.ChartData.checkJobP4NB1

end FivePairs.ChartData
