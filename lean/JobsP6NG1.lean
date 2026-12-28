module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP6NB10 := ((((((((Job.root (roots false) 6 false ordinary0).child false).child false).child false).child false).child false).child false).child true).child false
private def xpP6Nz1X000000100 := xcheckJobP6NB10.child false
private def xpP6Nz1X0000001000 := xpP6Nz1X000000100.child false
private def xpP6Nz1X00000010000 := xpP6Nz1X0000001000.child false
private def xpP6Nz1X000000100000 := xpP6Nz1X00000010000.child false
private theorem pP6Nz1X000000100000 : Done 16 6 xpP6Nz1X000000100000 := ⟨by decide +kernel⟩
private def xpP6Nz1X000000100001 := xpP6Nz1X00000010000.child true
private def xpP6Nz1X0000001000010 := xpP6Nz1X000000100001.child false
private theorem pP6Nz1X0000001000010 : Done 16 6 xpP6Nz1X0000001000010 := ⟨by decide +kernel⟩
private def xpP6Nz1X0000001000011 := xpP6Nz1X000000100001.child true
private theorem pP6Nz1X0000001000011 : Done 16 6 xpP6Nz1X0000001000011 := ⟨by decide +kernel⟩
private theorem pP6Nz1X000000100001 : Done 16 6 xpP6Nz1X000000100001 :=
  Done.join (x := xpP6Nz1X000000100001) (by decide +kernel) pP6Nz1X0000001000010 pP6Nz1X0000001000011
private theorem pP6Nz1X00000010000 : Done 16 6 xpP6Nz1X00000010000 :=
  Done.join (x := xpP6Nz1X00000010000) (by decide +kernel) pP6Nz1X000000100000 pP6Nz1X000000100001
private def xpP6Nz1X00000010001 := xpP6Nz1X0000001000.child true
private theorem pP6Nz1X00000010001 : Done 16 6 xpP6Nz1X00000010001 := ⟨by decide +kernel⟩
private theorem pP6Nz1X0000001000 : Done 16 6 xpP6Nz1X0000001000 :=
  Done.join (x := xpP6Nz1X0000001000) (by decide +kernel) pP6Nz1X00000010000 pP6Nz1X00000010001
private def xpP6Nz1X0000001001 := xpP6Nz1X000000100.child true
private theorem pP6Nz1X0000001001 : Done 16 6 xpP6Nz1X0000001001 := ⟨by decide +kernel⟩
private theorem pP6Nz1X000000100 : Done 16 6 xpP6Nz1X000000100 :=
  Done.join (x := xpP6Nz1X000000100) (by decide +kernel) pP6Nz1X0000001000 pP6Nz1X0000001001
private def xpP6Nz1X000000101 := xcheckJobP6NB10.child true
private def xpP6Nz1X0000001010 := xpP6Nz1X000000101.child false
private def xpP6Nz1X00000010100 := xpP6Nz1X0000001010.child false
private def xpP6Nz1X000000101000 := xpP6Nz1X00000010100.child false
private theorem pP6Nz1X000000101000 : Done 16 6 xpP6Nz1X000000101000 := ⟨by decide +kernel⟩
private def xpP6Nz1X000000101001 := xpP6Nz1X00000010100.child true
private def xpP6Nz1X0000001010010 := xpP6Nz1X000000101001.child false
private theorem pP6Nz1X0000001010010 : Done 16 6 xpP6Nz1X0000001010010 := ⟨by decide +kernel⟩
private def xpP6Nz1X0000001010011 := xpP6Nz1X000000101001.child true
private theorem pP6Nz1X0000001010011 : Done 16 6 xpP6Nz1X0000001010011 := ⟨by decide +kernel⟩
private theorem pP6Nz1X000000101001 : Done 16 6 xpP6Nz1X000000101001 :=
  Done.join (x := xpP6Nz1X000000101001) (by decide +kernel) pP6Nz1X0000001010010 pP6Nz1X0000001010011
private theorem pP6Nz1X00000010100 : Done 16 6 xpP6Nz1X00000010100 :=
  Done.join (x := xpP6Nz1X00000010100) (by decide +kernel) pP6Nz1X000000101000 pP6Nz1X000000101001
private def xpP6Nz1X00000010101 := xpP6Nz1X0000001010.child true
private def xpP6Nz1X000000101010 := xpP6Nz1X00000010101.child false
private theorem pP6Nz1X000000101010 : Done 16 6 xpP6Nz1X000000101010 := ⟨by decide +kernel⟩
private def xpP6Nz1X000000101011 := xpP6Nz1X00000010101.child true
private def xpP6Nz1X0000001010110 := xpP6Nz1X000000101011.child false
private theorem pP6Nz1X0000001010110 : Done 16 6 xpP6Nz1X0000001010110 := ⟨by decide +kernel⟩
private def xpP6Nz1X0000001010111 := xpP6Nz1X000000101011.child true
private theorem pP6Nz1X0000001010111 : Done 16 6 xpP6Nz1X0000001010111 := ⟨by decide +kernel⟩
private theorem pP6Nz1X000000101011 : Done 16 6 xpP6Nz1X000000101011 :=
  Done.join (x := xpP6Nz1X000000101011) (by decide +kernel) pP6Nz1X0000001010110 pP6Nz1X0000001010111
private theorem pP6Nz1X00000010101 : Done 16 6 xpP6Nz1X00000010101 :=
  Done.join (x := xpP6Nz1X00000010101) (by decide +kernel) pP6Nz1X000000101010 pP6Nz1X000000101011
private theorem pP6Nz1X0000001010 : Done 16 6 xpP6Nz1X0000001010 :=
  Done.join (x := xpP6Nz1X0000001010) (by decide +kernel) pP6Nz1X00000010100 pP6Nz1X00000010101
private def xpP6Nz1X0000001011 := xpP6Nz1X000000101.child true
private theorem pP6Nz1X0000001011 : Done 16 6 xpP6Nz1X0000001011 := ⟨by decide +kernel⟩
private theorem pP6Nz1X000000101 : Done 16 6 xpP6Nz1X000000101 :=
  Done.join (x := xpP6Nz1X000000101) (by decide +kernel) pP6Nz1X0000001010 pP6Nz1X0000001011
private theorem pP6Nz1X00000010 : Done 16 6 xcheckJobP6NB10 :=
  Done.join (x := xcheckJobP6NB10) (by decide +kernel) pP6Nz1X000000100 pP6Nz1X000000101
private def xcheckJobP6NB11 := ((((((((Job.root (roots false) 6 false ordinary0).child false).child false).child false).child false).child false).child false).child true).child true
private def xpP6Nz1X000000110 := xcheckJobP6NB11.child false
private theorem pP6Nz1X000000110 : Done 16 6 xpP6Nz1X000000110 := ⟨by decide +kernel⟩
private def xpP6Nz1X000000111 := xcheckJobP6NB11.child true
private def xpP6Nz1X0000001110 := xpP6Nz1X000000111.child false
private def xpP6Nz1X00000011100 := xpP6Nz1X0000001110.child false
private def xpP6Nz1X000000111000 := xpP6Nz1X00000011100.child false
private theorem pP6Nz1X000000111000 : Done 16 6 xpP6Nz1X000000111000 := ⟨by decide +kernel⟩
private def xpP6Nz1X000000111001 := xpP6Nz1X00000011100.child true
private theorem pP6Nz1X000000111001 : Done 16 6 xpP6Nz1X000000111001 := ⟨by decide +kernel⟩
private theorem pP6Nz1X00000011100 : Done 16 6 xpP6Nz1X00000011100 :=
  Done.join (x := xpP6Nz1X00000011100) (by decide +kernel) pP6Nz1X000000111000 pP6Nz1X000000111001
private def xpP6Nz1X00000011101 := xpP6Nz1X0000001110.child true
private theorem pP6Nz1X00000011101 : Done 16 6 xpP6Nz1X00000011101 := ⟨by decide +kernel⟩
private theorem pP6Nz1X0000001110 : Done 16 6 xpP6Nz1X0000001110 :=
  Done.join (x := xpP6Nz1X0000001110) (by decide +kernel) pP6Nz1X00000011100 pP6Nz1X00000011101
private def xpP6Nz1X0000001111 := xpP6Nz1X000000111.child true
private theorem pP6Nz1X0000001111 : Done 16 6 xpP6Nz1X0000001111 := ⟨by decide +kernel⟩
private theorem pP6Nz1X000000111 : Done 16 6 xpP6Nz1X000000111 :=
  Done.join (x := xpP6Nz1X000000111) (by decide +kernel) pP6Nz1X0000001110 pP6Nz1X0000001111
private theorem pP6Nz1X00000011 : Done 16 6 xcheckJobP6NB11 :=
  Done.join (x := xcheckJobP6NB11) (by decide +kernel) pP6Nz1X000000110 pP6Nz1X000000111
theorem checkJobP6NB1 : Done 16 6 ((((((((Job.root (roots false) 6 false ordinary0).child false).child false).child false).child false).child false).child false).child true) :=
  Done.join (x := ((((((((Job.root (roots false) 6 false ordinary0).child false).child false).child false).child false).child false).child false).child true)) (by decide +kernel) pP6Nz1X00000010 pP6Nz1X00000011

#print axioms FivePairs.ChartData.checkJobP6NB1

private def xcheckJobP6NB20 := (((((((Job.root (roots false) 6 false ordinary0).child false).child false).child false).child false).child false).child true).child false
private def xpP6Nz2X00000100 := xcheckJobP6NB20.child false
private def xpP6Nz2X000001000 := xpP6Nz2X00000100.child false
private def xpP6Nz2X0000010000 := xpP6Nz2X000001000.child false
private theorem pP6Nz2X0000010000 : Done 16 6 xpP6Nz2X0000010000 := ⟨by decide +kernel⟩
private def xpP6Nz2X0000010001 := xpP6Nz2X000001000.child true
private def xpP6Nz2X00000100010 := xpP6Nz2X0000010001.child false
private def xpP6Nz2X000001000100 := xpP6Nz2X00000100010.child false
private theorem pP6Nz2X000001000100 : Done 16 6 xpP6Nz2X000001000100 := ⟨by decide +kernel⟩
private def xpP6Nz2X000001000101 := xpP6Nz2X00000100010.child true
private theorem pP6Nz2X000001000101 : Done 16 6 xpP6Nz2X000001000101 := ⟨by decide +kernel⟩
private theorem pP6Nz2X00000100010 : Done 16 6 xpP6Nz2X00000100010 :=
  Done.join (x := xpP6Nz2X00000100010) (by decide +kernel) pP6Nz2X000001000100 pP6Nz2X000001000101
private def xpP6Nz2X00000100011 := xpP6Nz2X0000010001.child true
private theorem pP6Nz2X00000100011 : Done 16 6 xpP6Nz2X00000100011 := ⟨by decide +kernel⟩
private theorem pP6Nz2X0000010001 : Done 16 6 xpP6Nz2X0000010001 :=
  Done.join (x := xpP6Nz2X0000010001) (by decide +kernel) pP6Nz2X00000100010 pP6Nz2X00000100011
private theorem pP6Nz2X000001000 : Done 16 6 xpP6Nz2X000001000 :=
  Done.join (x := xpP6Nz2X000001000) (by decide +kernel) pP6Nz2X0000010000 pP6Nz2X0000010001
private def xpP6Nz2X000001001 := xpP6Nz2X00000100.child true
private theorem pP6Nz2X000001001 : Done 16 6 xpP6Nz2X000001001 := ⟨by decide +kernel⟩
private theorem pP6Nz2X00000100 : Done 16 6 xpP6Nz2X00000100 :=
  Done.join (x := xpP6Nz2X00000100) (by decide +kernel) pP6Nz2X000001000 pP6Nz2X000001001
private def xpP6Nz2X00000101 := xcheckJobP6NB20.child true
private def xpP6Nz2X000001010 := xpP6Nz2X00000101.child false
private def xpP6Nz2X0000010100 := xpP6Nz2X000001010.child false
private theorem pP6Nz2X0000010100 : Done 16 6 xpP6Nz2X0000010100 := ⟨by decide +kernel⟩
private def xpP6Nz2X0000010101 := xpP6Nz2X000001010.child true
private theorem pP6Nz2X0000010101 : Done 16 6 xpP6Nz2X0000010101 := ⟨by decide +kernel⟩
private theorem pP6Nz2X000001010 : Done 16 6 xpP6Nz2X000001010 :=
  Done.join (x := xpP6Nz2X000001010) (by decide +kernel) pP6Nz2X0000010100 pP6Nz2X0000010101
private def xpP6Nz2X000001011 := xpP6Nz2X00000101.child true
private theorem pP6Nz2X000001011 : Done 16 6 xpP6Nz2X000001011 := ⟨by decide +kernel⟩
private theorem pP6Nz2X00000101 : Done 16 6 xpP6Nz2X00000101 :=
  Done.join (x := xpP6Nz2X00000101) (by decide +kernel) pP6Nz2X000001010 pP6Nz2X000001011
private theorem pP6Nz2X0000010 : Done 16 6 xcheckJobP6NB20 :=
  Done.join (x := xcheckJobP6NB20) (by decide +kernel) pP6Nz2X00000100 pP6Nz2X00000101
private def xcheckJobP6NB21 := (((((((Job.root (roots false) 6 false ordinary0).child false).child false).child false).child false).child false).child true).child true
private theorem pP6Nz2X0000011 : Done 16 6 xcheckJobP6NB21 := ⟨by decide +kernel⟩
theorem checkJobP6NB2 : Done 16 6 (((((((Job.root (roots false) 6 false ordinary0).child false).child false).child false).child false).child false).child true) :=
  Done.join (x := (((((((Job.root (roots false) 6 false ordinary0).child false).child false).child false).child false).child false).child true)) (by decide +kernel) pP6Nz2X0000010 pP6Nz2X0000011

#print axioms FivePairs.ChartData.checkJobP6NB2

end FivePairs.ChartData
