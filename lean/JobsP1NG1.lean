module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP1NB10 := (((((((((((Job.root (roots false) 1 false ordinary0).child false).child false).child false).child false).child false).child false).child true).child false).child false).child false).child false
private def xpP1Nz1X000000100000 := xcheckJobP1NB10.child false
private def xpP1Nz1X0000001000000 := xpP1Nz1X000000100000.child false
private def xpP1Nz1X00000010000000 := xpP1Nz1X0000001000000.child false
private theorem pP1Nz1X00000010000000 : Done 16 1 xpP1Nz1X00000010000000 := ⟨by decide +kernel⟩
private def xpP1Nz1X00000010000001 := xpP1Nz1X0000001000000.child true
private def xpP1Nz1X000000100000010 := xpP1Nz1X00000010000001.child false
private def xpP1Nz1X0000001000000100 := xpP1Nz1X000000100000010.child false
private theorem pP1Nz1X0000001000000100 : Done 16 1 xpP1Nz1X0000001000000100 := ⟨by decide +kernel⟩
private def xpP1Nz1X0000001000000101 := xpP1Nz1X000000100000010.child true
private theorem pP1Nz1X0000001000000101 : Done 16 1 xpP1Nz1X0000001000000101 := ⟨by decide +kernel⟩
private theorem pP1Nz1X000000100000010 : Done 16 1 xpP1Nz1X000000100000010 :=
  Done.join (x := xpP1Nz1X000000100000010) (by decide +kernel) pP1Nz1X0000001000000100 pP1Nz1X0000001000000101
private def xpP1Nz1X000000100000011 := xpP1Nz1X00000010000001.child true
private theorem pP1Nz1X000000100000011 : Done 16 1 xpP1Nz1X000000100000011 := ⟨by decide +kernel⟩
private theorem pP1Nz1X00000010000001 : Done 16 1 xpP1Nz1X00000010000001 :=
  Done.join (x := xpP1Nz1X00000010000001) (by decide +kernel) pP1Nz1X000000100000010 pP1Nz1X000000100000011
private theorem pP1Nz1X0000001000000 : Done 16 1 xpP1Nz1X0000001000000 :=
  Done.join (x := xpP1Nz1X0000001000000) (by decide +kernel) pP1Nz1X00000010000000 pP1Nz1X00000010000001
private def xpP1Nz1X0000001000001 := xpP1Nz1X000000100000.child true
private theorem pP1Nz1X0000001000001 : Done 16 1 xpP1Nz1X0000001000001 := ⟨by decide +kernel⟩
private theorem pP1Nz1X000000100000 : Done 16 1 xpP1Nz1X000000100000 :=
  Done.join (x := xpP1Nz1X000000100000) (by decide +kernel) pP1Nz1X0000001000000 pP1Nz1X0000001000001
private def xpP1Nz1X000000100001 := xcheckJobP1NB10.child true
private def xpP1Nz1X0000001000010 := xpP1Nz1X000000100001.child false
private def xpP1Nz1X00000010000100 := xpP1Nz1X0000001000010.child false
private theorem pP1Nz1X00000010000100 : Done 16 1 xpP1Nz1X00000010000100 := ⟨by decide +kernel⟩
private def xpP1Nz1X00000010000101 := xpP1Nz1X0000001000010.child true
private theorem pP1Nz1X00000010000101 : Done 16 1 xpP1Nz1X00000010000101 := ⟨by decide +kernel⟩
private theorem pP1Nz1X0000001000010 : Done 16 1 xpP1Nz1X0000001000010 :=
  Done.join (x := xpP1Nz1X0000001000010) (by decide +kernel) pP1Nz1X00000010000100 pP1Nz1X00000010000101
private def xpP1Nz1X0000001000011 := xpP1Nz1X000000100001.child true
private theorem pP1Nz1X0000001000011 : Done 16 1 xpP1Nz1X0000001000011 := ⟨by decide +kernel⟩
private theorem pP1Nz1X000000100001 : Done 16 1 xpP1Nz1X000000100001 :=
  Done.join (x := xpP1Nz1X000000100001) (by decide +kernel) pP1Nz1X0000001000010 pP1Nz1X0000001000011
private theorem pP1Nz1X00000010000 : Done 16 1 xcheckJobP1NB10 :=
  Done.join (x := xcheckJobP1NB10) (by decide +kernel) pP1Nz1X000000100000 pP1Nz1X000000100001
private def xcheckJobP1NB11 := (((((((((((Job.root (roots false) 1 false ordinary0).child false).child false).child false).child false).child false).child false).child true).child false).child false).child false).child true
private def xpP1Nz1X000000100010 := xcheckJobP1NB11.child false
private def xpP1Nz1X0000001000100 := xpP1Nz1X000000100010.child false
private def xpP1Nz1X00000010001000 := xpP1Nz1X0000001000100.child false
private theorem pP1Nz1X00000010001000 : Done 16 1 xpP1Nz1X00000010001000 := ⟨by decide +kernel⟩
private def xpP1Nz1X00000010001001 := xpP1Nz1X0000001000100.child true
private def xpP1Nz1X000000100010010 := xpP1Nz1X00000010001001.child false
private theorem pP1Nz1X000000100010010 : Done 16 1 xpP1Nz1X000000100010010 := ⟨by decide +kernel⟩
private def xpP1Nz1X000000100010011 := xpP1Nz1X00000010001001.child true
private theorem pP1Nz1X000000100010011 : Done 16 1 xpP1Nz1X000000100010011 := ⟨by decide +kernel⟩
private theorem pP1Nz1X00000010001001 : Done 16 1 xpP1Nz1X00000010001001 :=
  Done.join (x := xpP1Nz1X00000010001001) (by decide +kernel) pP1Nz1X000000100010010 pP1Nz1X000000100010011
private theorem pP1Nz1X0000001000100 : Done 16 1 xpP1Nz1X0000001000100 :=
  Done.join (x := xpP1Nz1X0000001000100) (by decide +kernel) pP1Nz1X00000010001000 pP1Nz1X00000010001001
private def xpP1Nz1X0000001000101 := xpP1Nz1X000000100010.child true
private theorem pP1Nz1X0000001000101 : Done 16 1 xpP1Nz1X0000001000101 := ⟨by decide +kernel⟩
private theorem pP1Nz1X000000100010 : Done 16 1 xpP1Nz1X000000100010 :=
  Done.join (x := xpP1Nz1X000000100010) (by decide +kernel) pP1Nz1X0000001000100 pP1Nz1X0000001000101
private def xpP1Nz1X000000100011 := xcheckJobP1NB11.child true
private def xpP1Nz1X0000001000110 := xpP1Nz1X000000100011.child false
private def xpP1Nz1X00000010001100 := xpP1Nz1X0000001000110.child false
private theorem pP1Nz1X00000010001100 : Done 16 1 xpP1Nz1X00000010001100 := ⟨by decide +kernel⟩
private def xpP1Nz1X00000010001101 := xpP1Nz1X0000001000110.child true
private theorem pP1Nz1X00000010001101 : Done 16 1 xpP1Nz1X00000010001101 := ⟨by decide +kernel⟩
private theorem pP1Nz1X0000001000110 : Done 16 1 xpP1Nz1X0000001000110 :=
  Done.join (x := xpP1Nz1X0000001000110) (by decide +kernel) pP1Nz1X00000010001100 pP1Nz1X00000010001101
private def xpP1Nz1X0000001000111 := xpP1Nz1X000000100011.child true
private theorem pP1Nz1X0000001000111 : Done 16 1 xpP1Nz1X0000001000111 := ⟨by decide +kernel⟩
private theorem pP1Nz1X000000100011 : Done 16 1 xpP1Nz1X000000100011 :=
  Done.join (x := xpP1Nz1X000000100011) (by decide +kernel) pP1Nz1X0000001000110 pP1Nz1X0000001000111
private theorem pP1Nz1X00000010001 : Done 16 1 xcheckJobP1NB11 :=
  Done.join (x := xcheckJobP1NB11) (by decide +kernel) pP1Nz1X000000100010 pP1Nz1X000000100011
theorem checkJobP1NB1 : Done 16 1 (((((((((((Job.root (roots false) 1 false ordinary0).child false).child false).child false).child false).child false).child false).child true).child false).child false).child false) :=
  Done.join (x := (((((((((((Job.root (roots false) 1 false ordinary0).child false).child false).child false).child false).child false).child false).child true).child false).child false).child false)) (by decide +kernel) pP1Nz1X00000010000 pP1Nz1X00000010001

#print axioms FivePairs.ChartData.checkJobP1NB1

private def xcheckJobP1NB20 := (((((((((((Job.root (roots false) 1 false ordinary0).child false).child false).child false).child false).child false).child false).child true).child false).child false).child true).child false
private def xpP1Nz2X000000100100 := xcheckJobP1NB20.child false
private def xpP1Nz2X0000001001000 := xpP1Nz2X000000100100.child false
private def xpP1Nz2X00000010010000 := xpP1Nz2X0000001001000.child false
private def xpP1Nz2X000000100100000 := xpP1Nz2X00000010010000.child false
private theorem pP1Nz2X000000100100000 : Done 16 1 xpP1Nz2X000000100100000 := ⟨by decide +kernel⟩
private def xpP1Nz2X000000100100001 := xpP1Nz2X00000010010000.child true
private def xpP1Nz2X0000001001000010 := xpP1Nz2X000000100100001.child false
private theorem pP1Nz2X0000001001000010 : Done 16 1 xpP1Nz2X0000001001000010 := ⟨by decide +kernel⟩
private def xpP1Nz2X0000001001000011 := xpP1Nz2X000000100100001.child true
private theorem pP1Nz2X0000001001000011 : Done 16 1 xpP1Nz2X0000001001000011 := ⟨by decide +kernel⟩
private theorem pP1Nz2X000000100100001 : Done 16 1 xpP1Nz2X000000100100001 :=
  Done.join (x := xpP1Nz2X000000100100001) (by decide +kernel) pP1Nz2X0000001001000010 pP1Nz2X0000001001000011
private theorem pP1Nz2X00000010010000 : Done 16 1 xpP1Nz2X00000010010000 :=
  Done.join (x := xpP1Nz2X00000010010000) (by decide +kernel) pP1Nz2X000000100100000 pP1Nz2X000000100100001
private def xpP1Nz2X00000010010001 := xpP1Nz2X0000001001000.child true
private theorem pP1Nz2X00000010010001 : Done 16 1 xpP1Nz2X00000010010001 := ⟨by decide +kernel⟩
private theorem pP1Nz2X0000001001000 : Done 16 1 xpP1Nz2X0000001001000 :=
  Done.join (x := xpP1Nz2X0000001001000) (by decide +kernel) pP1Nz2X00000010010000 pP1Nz2X00000010010001
private def xpP1Nz2X0000001001001 := xpP1Nz2X000000100100.child true
private theorem pP1Nz2X0000001001001 : Done 16 1 xpP1Nz2X0000001001001 := ⟨by decide +kernel⟩
private theorem pP1Nz2X000000100100 : Done 16 1 xpP1Nz2X000000100100 :=
  Done.join (x := xpP1Nz2X000000100100) (by decide +kernel) pP1Nz2X0000001001000 pP1Nz2X0000001001001
private def xpP1Nz2X000000100101 := xcheckJobP1NB20.child true
private theorem pP1Nz2X000000100101 : Done 16 1 xpP1Nz2X000000100101 := ⟨by decide +kernel⟩
private theorem pP1Nz2X00000010010 : Done 16 1 xcheckJobP1NB20 :=
  Done.join (x := xcheckJobP1NB20) (by decide +kernel) pP1Nz2X000000100100 pP1Nz2X000000100101
private def xcheckJobP1NB21 := (((((((((((Job.root (roots false) 1 false ordinary0).child false).child false).child false).child false).child false).child false).child true).child false).child false).child true).child true
private def xpP1Nz2X000000100110 := xcheckJobP1NB21.child false
private theorem pP1Nz2X000000100110 : Done 16 1 xpP1Nz2X000000100110 := ⟨by decide +kernel⟩
private def xpP1Nz2X000000100111 := xcheckJobP1NB21.child true
private theorem pP1Nz2X000000100111 : Done 16 1 xpP1Nz2X000000100111 := ⟨by decide +kernel⟩
private theorem pP1Nz2X00000010011 : Done 16 1 xcheckJobP1NB21 :=
  Done.join (x := xcheckJobP1NB21) (by decide +kernel) pP1Nz2X000000100110 pP1Nz2X000000100111
theorem checkJobP1NB2 : Done 16 1 (((((((((((Job.root (roots false) 1 false ordinary0).child false).child false).child false).child false).child false).child false).child true).child false).child false).child true) :=
  Done.join (x := (((((((((((Job.root (roots false) 1 false ordinary0).child false).child false).child false).child false).child false).child false).child true).child false).child false).child true)) (by decide +kernel) pP1Nz2X00000010010 pP1Nz2X00000010011

#print axioms FivePairs.ChartData.checkJobP1NB2

end FivePairs.ChartData
