module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP0NB30 := (((((((((Job.root (roots false) 0 false ordinary0).child false).child false).child false).child false).child false).child false).child true).child true).child false
private def xpP0Nz3X0000001100 := xcheckJobP0NB30.child false
private theorem pP0Nz3X0000001100 : Done 16 0 xpP0Nz3X0000001100 := ⟨by decide +kernel⟩
private def xpP0Nz3X0000001101 := xcheckJobP0NB30.child true
private def xpP0Nz3X00000011010 := xpP0Nz3X0000001101.child false
private def xpP0Nz3X000000110100 := xpP0Nz3X00000011010.child false
private theorem pP0Nz3X000000110100 : Done 16 0 xpP0Nz3X000000110100 := ⟨by decide +kernel⟩
private def xpP0Nz3X000000110101 := xpP0Nz3X00000011010.child true
private theorem pP0Nz3X000000110101 : Done 16 0 xpP0Nz3X000000110101 := ⟨by decide +kernel⟩
private theorem pP0Nz3X00000011010 : Done 16 0 xpP0Nz3X00000011010 :=
  Done.join (x := xpP0Nz3X00000011010) (by decide +kernel) pP0Nz3X000000110100 pP0Nz3X000000110101
private def xpP0Nz3X00000011011 := xpP0Nz3X0000001101.child true
private theorem pP0Nz3X00000011011 : Done 16 0 xpP0Nz3X00000011011 := ⟨by decide +kernel⟩
private theorem pP0Nz3X0000001101 : Done 16 0 xpP0Nz3X0000001101 :=
  Done.join (x := xpP0Nz3X0000001101) (by decide +kernel) pP0Nz3X00000011010 pP0Nz3X00000011011
private theorem pP0Nz3X000000110 : Done 16 0 xcheckJobP0NB30 :=
  Done.join (x := xcheckJobP0NB30) (by decide +kernel) pP0Nz3X0000001100 pP0Nz3X0000001101
private def xcheckJobP0NB31 := (((((((((Job.root (roots false) 0 false ordinary0).child false).child false).child false).child false).child false).child false).child true).child true).child true
private def xpP0Nz3X0000001110 := xcheckJobP0NB31.child false
private theorem pP0Nz3X0000001110 : Done 16 0 xpP0Nz3X0000001110 := ⟨by decide +kernel⟩
private def xpP0Nz3X0000001111 := xcheckJobP0NB31.child true
private theorem pP0Nz3X0000001111 : Done 16 0 xpP0Nz3X0000001111 := ⟨by decide +kernel⟩
private theorem pP0Nz3X000000111 : Done 16 0 xcheckJobP0NB31 :=
  Done.join (x := xcheckJobP0NB31) (by decide +kernel) pP0Nz3X0000001110 pP0Nz3X0000001111
theorem checkJobP0NB3 : Done 16 0 (((((((((Job.root (roots false) 0 false ordinary0).child false).child false).child false).child false).child false).child false).child true).child true) :=
  Done.join (x := (((((((((Job.root (roots false) 0 false ordinary0).child false).child false).child false).child false).child false).child false).child true).child true)) (by decide +kernel) pP0Nz3X000000110 pP0Nz3X000000111

#print axioms FivePairs.ChartData.checkJobP0NB3

private def xcheckJobP0NB40 := ((((((Job.root (roots false) 0 false ordinary0).child false).child false).child false).child false).child true).child false
private def xpP0Nz4X0000100 := xcheckJobP0NB40.child false
private def xpP0Nz4X00001000 := xpP0Nz4X0000100.child false
private theorem pP0Nz4X00001000 : Done 16 0 xpP0Nz4X00001000 := ⟨by decide +kernel⟩
private def xpP0Nz4X00001001 := xpP0Nz4X0000100.child true
private def xpP0Nz4X000010010 := xpP0Nz4X00001001.child false
private def xpP0Nz4X0000100100 := xpP0Nz4X000010010.child false
private def xpP0Nz4X00001001000 := xpP0Nz4X0000100100.child false
private theorem pP0Nz4X00001001000 : Done 16 0 xpP0Nz4X00001001000 := ⟨by decide +kernel⟩
private def xpP0Nz4X00001001001 := xpP0Nz4X0000100100.child true
private theorem pP0Nz4X00001001001 : Done 16 0 xpP0Nz4X00001001001 := ⟨by decide +kernel⟩
private theorem pP0Nz4X0000100100 : Done 16 0 xpP0Nz4X0000100100 :=
  Done.join (x := xpP0Nz4X0000100100) (by decide +kernel) pP0Nz4X00001001000 pP0Nz4X00001001001
private def xpP0Nz4X0000100101 := xpP0Nz4X000010010.child true
private theorem pP0Nz4X0000100101 : Done 16 0 xpP0Nz4X0000100101 := ⟨by decide +kernel⟩
private theorem pP0Nz4X000010010 : Done 16 0 xpP0Nz4X000010010 :=
  Done.join (x := xpP0Nz4X000010010) (by decide +kernel) pP0Nz4X0000100100 pP0Nz4X0000100101
private def xpP0Nz4X000010011 := xpP0Nz4X00001001.child true
private def xpP0Nz4X0000100110 := xpP0Nz4X000010011.child false
private def xpP0Nz4X00001001100 := xpP0Nz4X0000100110.child false
private theorem pP0Nz4X00001001100 : Done 16 0 xpP0Nz4X00001001100 := ⟨by decide +kernel⟩
private def xpP0Nz4X00001001101 := xpP0Nz4X0000100110.child true
private theorem pP0Nz4X00001001101 : Done 16 0 xpP0Nz4X00001001101 := ⟨by decide +kernel⟩
private theorem pP0Nz4X0000100110 : Done 16 0 xpP0Nz4X0000100110 :=
  Done.join (x := xpP0Nz4X0000100110) (by decide +kernel) pP0Nz4X00001001100 pP0Nz4X00001001101
private def xpP0Nz4X0000100111 := xpP0Nz4X000010011.child true
private theorem pP0Nz4X0000100111 : Done 16 0 xpP0Nz4X0000100111 := ⟨by decide +kernel⟩
private theorem pP0Nz4X000010011 : Done 16 0 xpP0Nz4X000010011 :=
  Done.join (x := xpP0Nz4X000010011) (by decide +kernel) pP0Nz4X0000100110 pP0Nz4X0000100111
private theorem pP0Nz4X00001001 : Done 16 0 xpP0Nz4X00001001 :=
  Done.join (x := xpP0Nz4X00001001) (by decide +kernel) pP0Nz4X000010010 pP0Nz4X000010011
private theorem pP0Nz4X0000100 : Done 16 0 xpP0Nz4X0000100 :=
  Done.join (x := xpP0Nz4X0000100) (by decide +kernel) pP0Nz4X00001000 pP0Nz4X00001001
private def xpP0Nz4X0000101 := xcheckJobP0NB40.child true
private def xpP0Nz4X00001010 := xpP0Nz4X0000101.child false
private theorem pP0Nz4X00001010 : Done 16 0 xpP0Nz4X00001010 := ⟨by decide +kernel⟩
private def xpP0Nz4X00001011 := xpP0Nz4X0000101.child true
private def xpP0Nz4X000010110 := xpP0Nz4X00001011.child false
private def xpP0Nz4X0000101100 := xpP0Nz4X000010110.child false
private def xpP0Nz4X00001011000 := xpP0Nz4X0000101100.child false
private theorem pP0Nz4X00001011000 : Done 16 0 xpP0Nz4X00001011000 := ⟨by decide +kernel⟩
private def xpP0Nz4X00001011001 := xpP0Nz4X0000101100.child true
private theorem pP0Nz4X00001011001 : Done 16 0 xpP0Nz4X00001011001 := ⟨by decide +kernel⟩
private theorem pP0Nz4X0000101100 : Done 16 0 xpP0Nz4X0000101100 :=
  Done.join (x := xpP0Nz4X0000101100) (by decide +kernel) pP0Nz4X00001011000 pP0Nz4X00001011001
private def xpP0Nz4X0000101101 := xpP0Nz4X000010110.child true
private def xpP0Nz4X00001011010 := xpP0Nz4X0000101101.child false
private theorem pP0Nz4X00001011010 : Done 16 0 xpP0Nz4X00001011010 := ⟨by decide +kernel⟩
private def xpP0Nz4X00001011011 := xpP0Nz4X0000101101.child true
private def xpP0Nz4X000010110110 := xpP0Nz4X00001011011.child false
private def xpP0Nz4X0000101101100 := xpP0Nz4X000010110110.child false
private theorem pP0Nz4X0000101101100 : Done 16 0 xpP0Nz4X0000101101100 := ⟨by decide +kernel⟩
private def xpP0Nz4X0000101101101 := xpP0Nz4X000010110110.child true
private theorem pP0Nz4X0000101101101 : Done 16 0 xpP0Nz4X0000101101101 := ⟨by decide +kernel⟩
private theorem pP0Nz4X000010110110 : Done 16 0 xpP0Nz4X000010110110 :=
  Done.join (x := xpP0Nz4X000010110110) (by decide +kernel) pP0Nz4X0000101101100 pP0Nz4X0000101101101
private def xpP0Nz4X000010110111 := xpP0Nz4X00001011011.child true
private theorem pP0Nz4X000010110111 : Done 16 0 xpP0Nz4X000010110111 := ⟨by decide +kernel⟩
private theorem pP0Nz4X00001011011 : Done 16 0 xpP0Nz4X00001011011 :=
  Done.join (x := xpP0Nz4X00001011011) (by decide +kernel) pP0Nz4X000010110110 pP0Nz4X000010110111
private theorem pP0Nz4X0000101101 : Done 16 0 xpP0Nz4X0000101101 :=
  Done.join (x := xpP0Nz4X0000101101) (by decide +kernel) pP0Nz4X00001011010 pP0Nz4X00001011011
private theorem pP0Nz4X000010110 : Done 16 0 xpP0Nz4X000010110 :=
  Done.join (x := xpP0Nz4X000010110) (by decide +kernel) pP0Nz4X0000101100 pP0Nz4X0000101101
private def xpP0Nz4X000010111 := xpP0Nz4X00001011.child true
private def xpP0Nz4X0000101110 := xpP0Nz4X000010111.child false
private def xpP0Nz4X00001011100 := xpP0Nz4X0000101110.child false
private theorem pP0Nz4X00001011100 : Done 16 0 xpP0Nz4X00001011100 := ⟨by decide +kernel⟩
private def xpP0Nz4X00001011101 := xpP0Nz4X0000101110.child true
private theorem pP0Nz4X00001011101 : Done 16 0 xpP0Nz4X00001011101 := ⟨by decide +kernel⟩
private theorem pP0Nz4X0000101110 : Done 16 0 xpP0Nz4X0000101110 :=
  Done.join (x := xpP0Nz4X0000101110) (by decide +kernel) pP0Nz4X00001011100 pP0Nz4X00001011101
private def xpP0Nz4X0000101111 := xpP0Nz4X000010111.child true
private theorem pP0Nz4X0000101111 : Done 16 0 xpP0Nz4X0000101111 := ⟨by decide +kernel⟩
private theorem pP0Nz4X000010111 : Done 16 0 xpP0Nz4X000010111 :=
  Done.join (x := xpP0Nz4X000010111) (by decide +kernel) pP0Nz4X0000101110 pP0Nz4X0000101111
private theorem pP0Nz4X00001011 : Done 16 0 xpP0Nz4X00001011 :=
  Done.join (x := xpP0Nz4X00001011) (by decide +kernel) pP0Nz4X000010110 pP0Nz4X000010111
private theorem pP0Nz4X0000101 : Done 16 0 xpP0Nz4X0000101 :=
  Done.join (x := xpP0Nz4X0000101) (by decide +kernel) pP0Nz4X00001010 pP0Nz4X00001011
private theorem pP0Nz4X000010 : Done 16 0 xcheckJobP0NB40 :=
  Done.join (x := xcheckJobP0NB40) (by decide +kernel) pP0Nz4X0000100 pP0Nz4X0000101
private def xcheckJobP0NB41 := ((((((Job.root (roots false) 0 false ordinary0).child false).child false).child false).child false).child true).child true
private theorem pP0Nz4X000011 : Done 16 0 xcheckJobP0NB41 := ⟨by decide +kernel⟩
theorem checkJobP0NB4 : Done 16 0 ((((((Job.root (roots false) 0 false ordinary0).child false).child false).child false).child false).child true) :=
  Done.join (x := ((((((Job.root (roots false) 0 false ordinary0).child false).child false).child false).child false).child true)) (by decide +kernel) pP0Nz4X000010 pP0Nz4X000011

#print axioms FivePairs.ChartData.checkJobP0NB4

end FivePairs.ChartData
