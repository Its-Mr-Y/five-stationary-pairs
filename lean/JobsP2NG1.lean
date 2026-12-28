module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP2NB20 := (((((((((((((Job.root (roots false) 2 false ordinary0).child false).child false).child false).child false).child false).child false).child true).child false).child false).child true).child false).child false).child false
private def xpP2Nz2X00000010010000 := xcheckJobP2NB20.child false
private def xpP2Nz2X000000100100000 := xpP2Nz2X00000010010000.child false
private def xpP2Nz2X0000001001000000 := xpP2Nz2X000000100100000.child false
private theorem pP2Nz2X0000001001000000 : Done 16 2 xpP2Nz2X0000001001000000 := ⟨by decide +kernel⟩
private def xpP2Nz2X0000001001000001 := xpP2Nz2X000000100100000.child true
private theorem pP2Nz2X0000001001000001 : Done 16 2 xpP2Nz2X0000001001000001 := ⟨by decide +kernel⟩
private theorem pP2Nz2X000000100100000 : Done 16 2 xpP2Nz2X000000100100000 :=
  Done.join (x := xpP2Nz2X000000100100000) (by decide +kernel) pP2Nz2X0000001001000000 pP2Nz2X0000001001000001
private def xpP2Nz2X000000100100001 := xpP2Nz2X00000010010000.child true
private theorem pP2Nz2X000000100100001 : Done 16 2 xpP2Nz2X000000100100001 := ⟨by decide +kernel⟩
private theorem pP2Nz2X00000010010000 : Done 16 2 xpP2Nz2X00000010010000 :=
  Done.join (x := xpP2Nz2X00000010010000) (by decide +kernel) pP2Nz2X000000100100000 pP2Nz2X000000100100001
private def xpP2Nz2X00000010010001 := xcheckJobP2NB20.child true
private theorem pP2Nz2X00000010010001 : Done 16 2 xpP2Nz2X00000010010001 := ⟨by decide +kernel⟩
private theorem pP2Nz2X0000001001000 : Done 16 2 xcheckJobP2NB20 :=
  Done.join (x := xcheckJobP2NB20) (by decide +kernel) pP2Nz2X00000010010000 pP2Nz2X00000010010001
private def xcheckJobP2NB21 := (((((((((((((Job.root (roots false) 2 false ordinary0).child false).child false).child false).child false).child false).child false).child true).child false).child false).child true).child false).child false).child true
private def xpP2Nz2X00000010010010 := xcheckJobP2NB21.child false
private def xpP2Nz2X000000100100100 := xpP2Nz2X00000010010010.child false
private theorem pP2Nz2X000000100100100 : Done 16 2 xpP2Nz2X000000100100100 := ⟨by decide +kernel⟩
private def xpP2Nz2X000000100100101 := xpP2Nz2X00000010010010.child true
private theorem pP2Nz2X000000100100101 : Done 16 2 xpP2Nz2X000000100100101 := ⟨by decide +kernel⟩
private theorem pP2Nz2X00000010010010 : Done 16 2 xpP2Nz2X00000010010010 :=
  Done.join (x := xpP2Nz2X00000010010010) (by decide +kernel) pP2Nz2X000000100100100 pP2Nz2X000000100100101
private def xpP2Nz2X00000010010011 := xcheckJobP2NB21.child true
private theorem pP2Nz2X00000010010011 : Done 16 2 xpP2Nz2X00000010010011 := ⟨by decide +kernel⟩
private theorem pP2Nz2X0000001001001 : Done 16 2 xcheckJobP2NB21 :=
  Done.join (x := xcheckJobP2NB21) (by decide +kernel) pP2Nz2X00000010010010 pP2Nz2X00000010010011
theorem checkJobP2NB2 : Done 16 2 (((((((((((((Job.root (roots false) 2 false ordinary0).child false).child false).child false).child false).child false).child false).child true).child false).child false).child true).child false).child false) :=
  Done.join (x := (((((((((((((Job.root (roots false) 2 false ordinary0).child false).child false).child false).child false).child false).child false).child true).child false).child false).child true).child false).child false)) (by decide +kernel) pP2Nz2X0000001001000 pP2Nz2X0000001001001

#print axioms FivePairs.ChartData.checkJobP2NB2

private def xcheckJobP2NB30 := (((((((((((((Job.root (roots false) 2 false ordinary0).child false).child false).child false).child false).child false).child false).child true).child false).child false).child true).child false).child true).child false
private def xpP2Nz3X00000010010100 := xcheckJobP2NB30.child false
private def xpP2Nz3X000000100101000 := xpP2Nz3X00000010010100.child false
private def xpP2Nz3X0000001001010000 := xpP2Nz3X000000100101000.child false
private def xpP2Nz3X00000010010100000 := xpP2Nz3X0000001001010000.child false
private theorem pP2Nz3X00000010010100000 : Done 16 2 xpP2Nz3X00000010010100000 := ⟨by decide +kernel⟩
private def xpP2Nz3X00000010010100001 := xpP2Nz3X0000001001010000.child true
private def xpP2Nz3X000000100101000010 := xpP2Nz3X00000010010100001.child false
private def xpP2Nz3X0000001001010000100 := xpP2Nz3X000000100101000010.child false
private theorem pP2Nz3X0000001001010000100 : Done 16 2 xpP2Nz3X0000001001010000100 := ⟨by decide +kernel⟩
private def xpP2Nz3X0000001001010000101 := xpP2Nz3X000000100101000010.child true
private theorem pP2Nz3X0000001001010000101 : Done 16 2 xpP2Nz3X0000001001010000101 := ⟨by decide +kernel⟩
private theorem pP2Nz3X000000100101000010 : Done 16 2 xpP2Nz3X000000100101000010 :=
  Done.join (x := xpP2Nz3X000000100101000010) (by decide +kernel) pP2Nz3X0000001001010000100 pP2Nz3X0000001001010000101
private def xpP2Nz3X000000100101000011 := xpP2Nz3X00000010010100001.child true
private theorem pP2Nz3X000000100101000011 : Done 16 2 xpP2Nz3X000000100101000011 := ⟨by decide +kernel⟩
private theorem pP2Nz3X00000010010100001 : Done 16 2 xpP2Nz3X00000010010100001 :=
  Done.join (x := xpP2Nz3X00000010010100001) (by decide +kernel) pP2Nz3X000000100101000010 pP2Nz3X000000100101000011
private theorem pP2Nz3X0000001001010000 : Done 16 2 xpP2Nz3X0000001001010000 :=
  Done.join (x := xpP2Nz3X0000001001010000) (by decide +kernel) pP2Nz3X00000010010100000 pP2Nz3X00000010010100001
private def xpP2Nz3X0000001001010001 := xpP2Nz3X000000100101000.child true
private def xpP2Nz3X00000010010100010 := xpP2Nz3X0000001001010001.child false
private theorem pP2Nz3X00000010010100010 : Done 16 2 xpP2Nz3X00000010010100010 := ⟨by decide +kernel⟩
private def xpP2Nz3X00000010010100011 := xpP2Nz3X0000001001010001.child true
private def xpP2Nz3X000000100101000110 := xpP2Nz3X00000010010100011.child false
private theorem pP2Nz3X000000100101000110 : Done 16 2 xpP2Nz3X000000100101000110 := ⟨by decide +kernel⟩
private def xpP2Nz3X000000100101000111 := xpP2Nz3X00000010010100011.child true
private theorem pP2Nz3X000000100101000111 : Done 16 2 xpP2Nz3X000000100101000111 := ⟨by decide +kernel⟩
private theorem pP2Nz3X00000010010100011 : Done 16 2 xpP2Nz3X00000010010100011 :=
  Done.join (x := xpP2Nz3X00000010010100011) (by decide +kernel) pP2Nz3X000000100101000110 pP2Nz3X000000100101000111
private theorem pP2Nz3X0000001001010001 : Done 16 2 xpP2Nz3X0000001001010001 :=
  Done.join (x := xpP2Nz3X0000001001010001) (by decide +kernel) pP2Nz3X00000010010100010 pP2Nz3X00000010010100011
private theorem pP2Nz3X000000100101000 : Done 16 2 xpP2Nz3X000000100101000 :=
  Done.join (x := xpP2Nz3X000000100101000) (by decide +kernel) pP2Nz3X0000001001010000 pP2Nz3X0000001001010001
private def xpP2Nz3X000000100101001 := xpP2Nz3X00000010010100.child true
private def xpP2Nz3X0000001001010010 := xpP2Nz3X000000100101001.child false
private def xpP2Nz3X00000010010100100 := xpP2Nz3X0000001001010010.child false
private theorem pP2Nz3X00000010010100100 : Done 16 2 xpP2Nz3X00000010010100100 := ⟨by decide +kernel⟩
private def xpP2Nz3X00000010010100101 := xpP2Nz3X0000001001010010.child true
private theorem pP2Nz3X00000010010100101 : Done 16 2 xpP2Nz3X00000010010100101 := ⟨by decide +kernel⟩
private theorem pP2Nz3X0000001001010010 : Done 16 2 xpP2Nz3X0000001001010010 :=
  Done.join (x := xpP2Nz3X0000001001010010) (by decide +kernel) pP2Nz3X00000010010100100 pP2Nz3X00000010010100101
private def xpP2Nz3X0000001001010011 := xpP2Nz3X000000100101001.child true
private theorem pP2Nz3X0000001001010011 : Done 16 2 xpP2Nz3X0000001001010011 := ⟨by decide +kernel⟩
private theorem pP2Nz3X000000100101001 : Done 16 2 xpP2Nz3X000000100101001 :=
  Done.join (x := xpP2Nz3X000000100101001) (by decide +kernel) pP2Nz3X0000001001010010 pP2Nz3X0000001001010011
private theorem pP2Nz3X00000010010100 : Done 16 2 xpP2Nz3X00000010010100 :=
  Done.join (x := xpP2Nz3X00000010010100) (by decide +kernel) pP2Nz3X000000100101000 pP2Nz3X000000100101001
private def xpP2Nz3X00000010010101 := xcheckJobP2NB30.child true
private theorem pP2Nz3X00000010010101 : Done 16 2 xpP2Nz3X00000010010101 := ⟨by decide +kernel⟩
private theorem pP2Nz3X0000001001010 : Done 16 2 xcheckJobP2NB30 :=
  Done.join (x := xcheckJobP2NB30) (by decide +kernel) pP2Nz3X00000010010100 pP2Nz3X00000010010101
private def xcheckJobP2NB31 := (((((((((((((Job.root (roots false) 2 false ordinary0).child false).child false).child false).child false).child false).child false).child true).child false).child false).child true).child false).child true).child true
private def xpP2Nz3X00000010010110 := xcheckJobP2NB31.child false
private def xpP2Nz3X000000100101100 := xpP2Nz3X00000010010110.child false
private def xpP2Nz3X0000001001011000 := xpP2Nz3X000000100101100.child false
private def xpP2Nz3X00000010010110000 := xpP2Nz3X0000001001011000.child false
private theorem pP2Nz3X00000010010110000 : Done 16 2 xpP2Nz3X00000010010110000 := ⟨by decide +kernel⟩
private def xpP2Nz3X00000010010110001 := xpP2Nz3X0000001001011000.child true
private theorem pP2Nz3X00000010010110001 : Done 16 2 xpP2Nz3X00000010010110001 := ⟨by decide +kernel⟩
private theorem pP2Nz3X0000001001011000 : Done 16 2 xpP2Nz3X0000001001011000 :=
  Done.join (x := xpP2Nz3X0000001001011000) (by decide +kernel) pP2Nz3X00000010010110000 pP2Nz3X00000010010110001
private def xpP2Nz3X0000001001011001 := xpP2Nz3X000000100101100.child true
private theorem pP2Nz3X0000001001011001 : Done 16 2 xpP2Nz3X0000001001011001 := ⟨by decide +kernel⟩
private theorem pP2Nz3X000000100101100 : Done 16 2 xpP2Nz3X000000100101100 :=
  Done.join (x := xpP2Nz3X000000100101100) (by decide +kernel) pP2Nz3X0000001001011000 pP2Nz3X0000001001011001
private def xpP2Nz3X000000100101101 := xpP2Nz3X00000010010110.child true
private def xpP2Nz3X0000001001011010 := xpP2Nz3X000000100101101.child false
private theorem pP2Nz3X0000001001011010 : Done 16 2 xpP2Nz3X0000001001011010 := ⟨by decide +kernel⟩
private def xpP2Nz3X0000001001011011 := xpP2Nz3X000000100101101.child true
private theorem pP2Nz3X0000001001011011 : Done 16 2 xpP2Nz3X0000001001011011 := ⟨by decide +kernel⟩
private theorem pP2Nz3X000000100101101 : Done 16 2 xpP2Nz3X000000100101101 :=
  Done.join (x := xpP2Nz3X000000100101101) (by decide +kernel) pP2Nz3X0000001001011010 pP2Nz3X0000001001011011
private theorem pP2Nz3X00000010010110 : Done 16 2 xpP2Nz3X00000010010110 :=
  Done.join (x := xpP2Nz3X00000010010110) (by decide +kernel) pP2Nz3X000000100101100 pP2Nz3X000000100101101
private def xpP2Nz3X00000010010111 := xcheckJobP2NB31.child true
private theorem pP2Nz3X00000010010111 : Done 16 2 xpP2Nz3X00000010010111 := ⟨by decide +kernel⟩
private theorem pP2Nz3X0000001001011 : Done 16 2 xcheckJobP2NB31 :=
  Done.join (x := xcheckJobP2NB31) (by decide +kernel) pP2Nz3X00000010010110 pP2Nz3X00000010010111
theorem checkJobP2NB3 : Done 16 2 (((((((((((((Job.root (roots false) 2 false ordinary0).child false).child false).child false).child false).child false).child false).child true).child false).child false).child true).child false).child true) :=
  Done.join (x := (((((((((((((Job.root (roots false) 2 false ordinary0).child false).child false).child false).child false).child false).child false).child true).child false).child false).child true).child false).child true)) (by decide +kernel) pP2Nz3X0000001001010 pP2Nz3X0000001001011

#print axioms FivePairs.ChartData.checkJobP2NB3

end FivePairs.ChartData
