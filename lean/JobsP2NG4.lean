module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP2NB100 := ((((((Job.root (roots false) 2 false ordinary0).child false).child false).child false).child false).child true).child false
private def xpP2Nz10X0000100 := xcheckJobP2NB100.child false
private def xpP2Nz10X00001000 := xpP2Nz10X0000100.child false
private def xpP2Nz10X000010000 := xpP2Nz10X00001000.child false
private theorem pP2Nz10X000010000 : Done 16 2 xpP2Nz10X000010000 := ⟨by decide +kernel⟩
private def xpP2Nz10X000010001 := xpP2Nz10X00001000.child true
private theorem pP2Nz10X000010001 : Done 16 2 xpP2Nz10X000010001 := ⟨by decide +kernel⟩
private theorem pP2Nz10X00001000 : Done 16 2 xpP2Nz10X00001000 :=
  Done.join (x := xpP2Nz10X00001000) (by decide +kernel) pP2Nz10X000010000 pP2Nz10X000010001
private def xpP2Nz10X00001001 := xpP2Nz10X0000100.child true
private def xpP2Nz10X000010010 := xpP2Nz10X00001001.child false
private def xpP2Nz10X0000100100 := xpP2Nz10X000010010.child false
private theorem pP2Nz10X0000100100 : Done 16 2 xpP2Nz10X0000100100 := ⟨by decide +kernel⟩
private def xpP2Nz10X0000100101 := xpP2Nz10X000010010.child true
private def xpP2Nz10X00001001010 := xpP2Nz10X0000100101.child false
private theorem pP2Nz10X00001001010 : Done 16 2 xpP2Nz10X00001001010 := ⟨by decide +kernel⟩
private def xpP2Nz10X00001001011 := xpP2Nz10X0000100101.child true
private theorem pP2Nz10X00001001011 : Done 16 2 xpP2Nz10X00001001011 := ⟨by decide +kernel⟩
private theorem pP2Nz10X0000100101 : Done 16 2 xpP2Nz10X0000100101 :=
  Done.join (x := xpP2Nz10X0000100101) (by decide +kernel) pP2Nz10X00001001010 pP2Nz10X00001001011
private theorem pP2Nz10X000010010 : Done 16 2 xpP2Nz10X000010010 :=
  Done.join (x := xpP2Nz10X000010010) (by decide +kernel) pP2Nz10X0000100100 pP2Nz10X0000100101
private def xpP2Nz10X000010011 := xpP2Nz10X00001001.child true
private def xpP2Nz10X0000100110 := xpP2Nz10X000010011.child false
private theorem pP2Nz10X0000100110 : Done 16 2 xpP2Nz10X0000100110 := ⟨by decide +kernel⟩
private def xpP2Nz10X0000100111 := xpP2Nz10X000010011.child true
private theorem pP2Nz10X0000100111 : Done 16 2 xpP2Nz10X0000100111 := ⟨by decide +kernel⟩
private theorem pP2Nz10X000010011 : Done 16 2 xpP2Nz10X000010011 :=
  Done.join (x := xpP2Nz10X000010011) (by decide +kernel) pP2Nz10X0000100110 pP2Nz10X0000100111
private theorem pP2Nz10X00001001 : Done 16 2 xpP2Nz10X00001001 :=
  Done.join (x := xpP2Nz10X00001001) (by decide +kernel) pP2Nz10X000010010 pP2Nz10X000010011
private theorem pP2Nz10X0000100 : Done 16 2 xpP2Nz10X0000100 :=
  Done.join (x := xpP2Nz10X0000100) (by decide +kernel) pP2Nz10X00001000 pP2Nz10X00001001
private def xpP2Nz10X0000101 := xcheckJobP2NB100.child true
private def xpP2Nz10X00001010 := xpP2Nz10X0000101.child false
private theorem pP2Nz10X00001010 : Done 16 2 xpP2Nz10X00001010 := ⟨by decide +kernel⟩
private def xpP2Nz10X00001011 := xpP2Nz10X0000101.child true
private def xpP2Nz10X000010110 := xpP2Nz10X00001011.child false
private def xpP2Nz10X0000101100 := xpP2Nz10X000010110.child false
private def xpP2Nz10X00001011000 := xpP2Nz10X0000101100.child false
private theorem pP2Nz10X00001011000 : Done 16 2 xpP2Nz10X00001011000 := ⟨by decide +kernel⟩
private def xpP2Nz10X00001011001 := xpP2Nz10X0000101100.child true
private theorem pP2Nz10X00001011001 : Done 16 2 xpP2Nz10X00001011001 := ⟨by decide +kernel⟩
private theorem pP2Nz10X0000101100 : Done 16 2 xpP2Nz10X0000101100 :=
  Done.join (x := xpP2Nz10X0000101100) (by decide +kernel) pP2Nz10X00001011000 pP2Nz10X00001011001
private def xpP2Nz10X0000101101 := xpP2Nz10X000010110.child true
private def xpP2Nz10X00001011010 := xpP2Nz10X0000101101.child false
private theorem pP2Nz10X00001011010 : Done 16 2 xpP2Nz10X00001011010 := ⟨by decide +kernel⟩
private def xpP2Nz10X00001011011 := xpP2Nz10X0000101101.child true
private theorem pP2Nz10X00001011011 : Done 16 2 xpP2Nz10X00001011011 := ⟨by decide +kernel⟩
private theorem pP2Nz10X0000101101 : Done 16 2 xpP2Nz10X0000101101 :=
  Done.join (x := xpP2Nz10X0000101101) (by decide +kernel) pP2Nz10X00001011010 pP2Nz10X00001011011
private theorem pP2Nz10X000010110 : Done 16 2 xpP2Nz10X000010110 :=
  Done.join (x := xpP2Nz10X000010110) (by decide +kernel) pP2Nz10X0000101100 pP2Nz10X0000101101
private def xpP2Nz10X000010111 := xpP2Nz10X00001011.child true
private def xpP2Nz10X0000101110 := xpP2Nz10X000010111.child false
private def xpP2Nz10X00001011100 := xpP2Nz10X0000101110.child false
private theorem pP2Nz10X00001011100 : Done 16 2 xpP2Nz10X00001011100 := ⟨by decide +kernel⟩
private def xpP2Nz10X00001011101 := xpP2Nz10X0000101110.child true
private theorem pP2Nz10X00001011101 : Done 16 2 xpP2Nz10X00001011101 := ⟨by decide +kernel⟩
private theorem pP2Nz10X0000101110 : Done 16 2 xpP2Nz10X0000101110 :=
  Done.join (x := xpP2Nz10X0000101110) (by decide +kernel) pP2Nz10X00001011100 pP2Nz10X00001011101
private def xpP2Nz10X0000101111 := xpP2Nz10X000010111.child true
private theorem pP2Nz10X0000101111 : Done 16 2 xpP2Nz10X0000101111 := ⟨by decide +kernel⟩
private theorem pP2Nz10X000010111 : Done 16 2 xpP2Nz10X000010111 :=
  Done.join (x := xpP2Nz10X000010111) (by decide +kernel) pP2Nz10X0000101110 pP2Nz10X0000101111
private theorem pP2Nz10X00001011 : Done 16 2 xpP2Nz10X00001011 :=
  Done.join (x := xpP2Nz10X00001011) (by decide +kernel) pP2Nz10X000010110 pP2Nz10X000010111
private theorem pP2Nz10X0000101 : Done 16 2 xpP2Nz10X0000101 :=
  Done.join (x := xpP2Nz10X0000101) (by decide +kernel) pP2Nz10X00001010 pP2Nz10X00001011
private theorem pP2Nz10X000010 : Done 16 2 xcheckJobP2NB100 :=
  Done.join (x := xcheckJobP2NB100) (by decide +kernel) pP2Nz10X0000100 pP2Nz10X0000101
private def xcheckJobP2NB101 := ((((((Job.root (roots false) 2 false ordinary0).child false).child false).child false).child false).child true).child true
private theorem pP2Nz10X000011 : Done 16 2 xcheckJobP2NB101 := ⟨by decide +kernel⟩
theorem checkJobP2NB10 : Done 16 2 ((((((Job.root (roots false) 2 false ordinary0).child false).child false).child false).child false).child true) :=
  Done.join (x := ((((((Job.root (roots false) 2 false ordinary0).child false).child false).child false).child false).child true)) (by decide +kernel) pP2Nz10X000010 pP2Nz10X000011

#print axioms FivePairs.ChartData.checkJobP2NB10

private def xcheckJobP2NB110 := (((((Job.root (roots false) 2 false ordinary0).child false).child false).child false).child true).child false
private def xpP2Nz11X000100 := xcheckJobP2NB110.child false
private theorem pP2Nz11X000100 : Done 16 2 xpP2Nz11X000100 := ⟨by decide +kernel⟩
private def xpP2Nz11X000101 := xcheckJobP2NB110.child true
private def xpP2Nz11X0001010 := xpP2Nz11X000101.child false
private def xpP2Nz11X00010100 := xpP2Nz11X0001010.child false
private def xpP2Nz11X000101000 := xpP2Nz11X00010100.child false
private theorem pP2Nz11X000101000 : Done 16 2 xpP2Nz11X000101000 := ⟨by decide +kernel⟩
private def xpP2Nz11X000101001 := xpP2Nz11X00010100.child true
private def xpP2Nz11X0001010010 := xpP2Nz11X000101001.child false
private theorem pP2Nz11X0001010010 : Done 16 2 xpP2Nz11X0001010010 := ⟨by decide +kernel⟩
private def xpP2Nz11X0001010011 := xpP2Nz11X000101001.child true
private theorem pP2Nz11X0001010011 : Done 16 2 xpP2Nz11X0001010011 := ⟨by decide +kernel⟩
private theorem pP2Nz11X000101001 : Done 16 2 xpP2Nz11X000101001 :=
  Done.join (x := xpP2Nz11X000101001) (by decide +kernel) pP2Nz11X0001010010 pP2Nz11X0001010011
private theorem pP2Nz11X00010100 : Done 16 2 xpP2Nz11X00010100 :=
  Done.join (x := xpP2Nz11X00010100) (by decide +kernel) pP2Nz11X000101000 pP2Nz11X000101001
private def xpP2Nz11X00010101 := xpP2Nz11X0001010.child true
private theorem pP2Nz11X00010101 : Done 16 2 xpP2Nz11X00010101 := ⟨by decide +kernel⟩
private theorem pP2Nz11X0001010 : Done 16 2 xpP2Nz11X0001010 :=
  Done.join (x := xpP2Nz11X0001010) (by decide +kernel) pP2Nz11X00010100 pP2Nz11X00010101
private def xpP2Nz11X0001011 := xpP2Nz11X000101.child true
private theorem pP2Nz11X0001011 : Done 16 2 xpP2Nz11X0001011 := ⟨by decide +kernel⟩
private theorem pP2Nz11X000101 : Done 16 2 xpP2Nz11X000101 :=
  Done.join (x := xpP2Nz11X000101) (by decide +kernel) pP2Nz11X0001010 pP2Nz11X0001011
private theorem pP2Nz11X00010 : Done 16 2 xcheckJobP2NB110 :=
  Done.join (x := xcheckJobP2NB110) (by decide +kernel) pP2Nz11X000100 pP2Nz11X000101
private def xcheckJobP2NB111 := (((((Job.root (roots false) 2 false ordinary0).child false).child false).child false).child true).child true
private theorem pP2Nz11X00011 : Done 16 2 xcheckJobP2NB111 := ⟨by decide +kernel⟩
theorem checkJobP2NB11 : Done 16 2 (((((Job.root (roots false) 2 false ordinary0).child false).child false).child false).child true) :=
  Done.join (x := (((((Job.root (roots false) 2 false ordinary0).child false).child false).child false).child true)) (by decide +kernel) pP2Nz11X00010 pP2Nz11X00011

#print axioms FivePairs.ChartData.checkJobP2NB11

end FivePairs.ChartData
