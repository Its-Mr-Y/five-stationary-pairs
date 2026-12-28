module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP1NB30 := (((((((((Job.root (roots false) 1 false ordinary0).child false).child false).child false).child false).child false).child false).child true).child true).child false
private def xpP1Nz3X0000001100 := xcheckJobP1NB30.child false
private def xpP1Nz3X00000011000 := xpP1Nz3X0000001100.child false
private def xpP1Nz3X000000110000 := xpP1Nz3X00000011000.child false
private def xpP1Nz3X0000001100000 := xpP1Nz3X000000110000.child false
private theorem pP1Nz3X0000001100000 : Done 16 1 xpP1Nz3X0000001100000 := ⟨by decide +kernel⟩
private def xpP1Nz3X0000001100001 := xpP1Nz3X000000110000.child true
private theorem pP1Nz3X0000001100001 : Done 16 1 xpP1Nz3X0000001100001 := ⟨by decide +kernel⟩
private theorem pP1Nz3X000000110000 : Done 16 1 xpP1Nz3X000000110000 :=
  Done.join (x := xpP1Nz3X000000110000) (by decide +kernel) pP1Nz3X0000001100000 pP1Nz3X0000001100001
private def xpP1Nz3X000000110001 := xpP1Nz3X00000011000.child true
private def xpP1Nz3X0000001100010 := xpP1Nz3X000000110001.child false
private theorem pP1Nz3X0000001100010 : Done 16 1 xpP1Nz3X0000001100010 := ⟨by decide +kernel⟩
private def xpP1Nz3X0000001100011 := xpP1Nz3X000000110001.child true
private theorem pP1Nz3X0000001100011 : Done 16 1 xpP1Nz3X0000001100011 := ⟨by decide +kernel⟩
private theorem pP1Nz3X000000110001 : Done 16 1 xpP1Nz3X000000110001 :=
  Done.join (x := xpP1Nz3X000000110001) (by decide +kernel) pP1Nz3X0000001100010 pP1Nz3X0000001100011
private theorem pP1Nz3X00000011000 : Done 16 1 xpP1Nz3X00000011000 :=
  Done.join (x := xpP1Nz3X00000011000) (by decide +kernel) pP1Nz3X000000110000 pP1Nz3X000000110001
private def xpP1Nz3X00000011001 := xpP1Nz3X0000001100.child true
private theorem pP1Nz3X00000011001 : Done 16 1 xpP1Nz3X00000011001 := ⟨by decide +kernel⟩
private theorem pP1Nz3X0000001100 : Done 16 1 xpP1Nz3X0000001100 :=
  Done.join (x := xpP1Nz3X0000001100) (by decide +kernel) pP1Nz3X00000011000 pP1Nz3X00000011001
private def xpP1Nz3X0000001101 := xcheckJobP1NB30.child true
private theorem pP1Nz3X0000001101 : Done 16 1 xpP1Nz3X0000001101 := ⟨by decide +kernel⟩
private theorem pP1Nz3X000000110 : Done 16 1 xcheckJobP1NB30 :=
  Done.join (x := xcheckJobP1NB30) (by decide +kernel) pP1Nz3X0000001100 pP1Nz3X0000001101
private def xcheckJobP1NB31 := (((((((((Job.root (roots false) 1 false ordinary0).child false).child false).child false).child false).child false).child false).child true).child true).child true
private theorem pP1Nz3X000000111 : Done 16 1 xcheckJobP1NB31 := ⟨by decide +kernel⟩
theorem checkJobP1NB3 : Done 16 1 (((((((((Job.root (roots false) 1 false ordinary0).child false).child false).child false).child false).child false).child false).child true).child true) :=
  Done.join (x := (((((((((Job.root (roots false) 1 false ordinary0).child false).child false).child false).child false).child false).child false).child true).child true)) (by decide +kernel) pP1Nz3X000000110 pP1Nz3X000000111

#print axioms FivePairs.ChartData.checkJobP1NB3

private def xcheckJobP1NB40 := ((((((Job.root (roots false) 1 false ordinary0).child false).child false).child false).child false).child true).child false
private def xpP1Nz4X0000100 := xcheckJobP1NB40.child false
private def xpP1Nz4X00001000 := xpP1Nz4X0000100.child false
private def xpP1Nz4X000010000 := xpP1Nz4X00001000.child false
private def xpP1Nz4X0000100000 := xpP1Nz4X000010000.child false
private theorem pP1Nz4X0000100000 : Done 16 1 xpP1Nz4X0000100000 := ⟨by decide +kernel⟩
private def xpP1Nz4X0000100001 := xpP1Nz4X000010000.child true
private def xpP1Nz4X00001000010 := xpP1Nz4X0000100001.child false
private theorem pP1Nz4X00001000010 : Done 16 1 xpP1Nz4X00001000010 := ⟨by decide +kernel⟩
private def xpP1Nz4X00001000011 := xpP1Nz4X0000100001.child true
private theorem pP1Nz4X00001000011 : Done 16 1 xpP1Nz4X00001000011 := ⟨by decide +kernel⟩
private theorem pP1Nz4X0000100001 : Done 16 1 xpP1Nz4X0000100001 :=
  Done.join (x := xpP1Nz4X0000100001) (by decide +kernel) pP1Nz4X00001000010 pP1Nz4X00001000011
private theorem pP1Nz4X000010000 : Done 16 1 xpP1Nz4X000010000 :=
  Done.join (x := xpP1Nz4X000010000) (by decide +kernel) pP1Nz4X0000100000 pP1Nz4X0000100001
private def xpP1Nz4X000010001 := xpP1Nz4X00001000.child true
private def xpP1Nz4X0000100010 := xpP1Nz4X000010001.child false
private def xpP1Nz4X00001000100 := xpP1Nz4X0000100010.child false
private theorem pP1Nz4X00001000100 : Done 16 1 xpP1Nz4X00001000100 := ⟨by decide +kernel⟩
private def xpP1Nz4X00001000101 := xpP1Nz4X0000100010.child true
private theorem pP1Nz4X00001000101 : Done 16 1 xpP1Nz4X00001000101 := ⟨by decide +kernel⟩
private theorem pP1Nz4X0000100010 : Done 16 1 xpP1Nz4X0000100010 :=
  Done.join (x := xpP1Nz4X0000100010) (by decide +kernel) pP1Nz4X00001000100 pP1Nz4X00001000101
private def xpP1Nz4X0000100011 := xpP1Nz4X000010001.child true
private theorem pP1Nz4X0000100011 : Done 16 1 xpP1Nz4X0000100011 := ⟨by decide +kernel⟩
private theorem pP1Nz4X000010001 : Done 16 1 xpP1Nz4X000010001 :=
  Done.join (x := xpP1Nz4X000010001) (by decide +kernel) pP1Nz4X0000100010 pP1Nz4X0000100011
private theorem pP1Nz4X00001000 : Done 16 1 xpP1Nz4X00001000 :=
  Done.join (x := xpP1Nz4X00001000) (by decide +kernel) pP1Nz4X000010000 pP1Nz4X000010001
private def xpP1Nz4X00001001 := xpP1Nz4X0000100.child true
private def xpP1Nz4X000010010 := xpP1Nz4X00001001.child false
private theorem pP1Nz4X000010010 : Done 16 1 xpP1Nz4X000010010 := ⟨by decide +kernel⟩
private def xpP1Nz4X000010011 := xpP1Nz4X00001001.child true
private theorem pP1Nz4X000010011 : Done 16 1 xpP1Nz4X000010011 := ⟨by decide +kernel⟩
private theorem pP1Nz4X00001001 : Done 16 1 xpP1Nz4X00001001 :=
  Done.join (x := xpP1Nz4X00001001) (by decide +kernel) pP1Nz4X000010010 pP1Nz4X000010011
private theorem pP1Nz4X0000100 : Done 16 1 xpP1Nz4X0000100 :=
  Done.join (x := xpP1Nz4X0000100) (by decide +kernel) pP1Nz4X00001000 pP1Nz4X00001001
private def xpP1Nz4X0000101 := xcheckJobP1NB40.child true
private def xpP1Nz4X00001010 := xpP1Nz4X0000101.child false
private def xpP1Nz4X000010100 := xpP1Nz4X00001010.child false
private def xpP1Nz4X0000101000 := xpP1Nz4X000010100.child false
private theorem pP1Nz4X0000101000 : Done 16 1 xpP1Nz4X0000101000 := ⟨by decide +kernel⟩
private def xpP1Nz4X0000101001 := xpP1Nz4X000010100.child true
private theorem pP1Nz4X0000101001 : Done 16 1 xpP1Nz4X0000101001 := ⟨by decide +kernel⟩
private theorem pP1Nz4X000010100 : Done 16 1 xpP1Nz4X000010100 :=
  Done.join (x := xpP1Nz4X000010100) (by decide +kernel) pP1Nz4X0000101000 pP1Nz4X0000101001
private def xpP1Nz4X000010101 := xpP1Nz4X00001010.child true
private def xpP1Nz4X0000101010 := xpP1Nz4X000010101.child false
private theorem pP1Nz4X0000101010 : Done 16 1 xpP1Nz4X0000101010 := ⟨by decide +kernel⟩
private def xpP1Nz4X0000101011 := xpP1Nz4X000010101.child true
private theorem pP1Nz4X0000101011 : Done 16 1 xpP1Nz4X0000101011 := ⟨by decide +kernel⟩
private theorem pP1Nz4X000010101 : Done 16 1 xpP1Nz4X000010101 :=
  Done.join (x := xpP1Nz4X000010101) (by decide +kernel) pP1Nz4X0000101010 pP1Nz4X0000101011
private theorem pP1Nz4X00001010 : Done 16 1 xpP1Nz4X00001010 :=
  Done.join (x := xpP1Nz4X00001010) (by decide +kernel) pP1Nz4X000010100 pP1Nz4X000010101
private def xpP1Nz4X00001011 := xpP1Nz4X0000101.child true
private def xpP1Nz4X000010110 := xpP1Nz4X00001011.child false
private def xpP1Nz4X0000101100 := xpP1Nz4X000010110.child false
private def xpP1Nz4X00001011000 := xpP1Nz4X0000101100.child false
private theorem pP1Nz4X00001011000 : Done 16 1 xpP1Nz4X00001011000 := ⟨by decide +kernel⟩
private def xpP1Nz4X00001011001 := xpP1Nz4X0000101100.child true
private theorem pP1Nz4X00001011001 : Done 16 1 xpP1Nz4X00001011001 := ⟨by decide +kernel⟩
private theorem pP1Nz4X0000101100 : Done 16 1 xpP1Nz4X0000101100 :=
  Done.join (x := xpP1Nz4X0000101100) (by decide +kernel) pP1Nz4X00001011000 pP1Nz4X00001011001
private def xpP1Nz4X0000101101 := xpP1Nz4X000010110.child true
private theorem pP1Nz4X0000101101 : Done 16 1 xpP1Nz4X0000101101 := ⟨by decide +kernel⟩
private theorem pP1Nz4X000010110 : Done 16 1 xpP1Nz4X000010110 :=
  Done.join (x := xpP1Nz4X000010110) (by decide +kernel) pP1Nz4X0000101100 pP1Nz4X0000101101
private def xpP1Nz4X000010111 := xpP1Nz4X00001011.child true
private theorem pP1Nz4X000010111 : Done 16 1 xpP1Nz4X000010111 := ⟨by decide +kernel⟩
private theorem pP1Nz4X00001011 : Done 16 1 xpP1Nz4X00001011 :=
  Done.join (x := xpP1Nz4X00001011) (by decide +kernel) pP1Nz4X000010110 pP1Nz4X000010111
private theorem pP1Nz4X0000101 : Done 16 1 xpP1Nz4X0000101 :=
  Done.join (x := xpP1Nz4X0000101) (by decide +kernel) pP1Nz4X00001010 pP1Nz4X00001011
private theorem pP1Nz4X000010 : Done 16 1 xcheckJobP1NB40 :=
  Done.join (x := xcheckJobP1NB40) (by decide +kernel) pP1Nz4X0000100 pP1Nz4X0000101
private def xcheckJobP1NB41 := ((((((Job.root (roots false) 1 false ordinary0).child false).child false).child false).child false).child true).child true
private theorem pP1Nz4X000011 : Done 16 1 xcheckJobP1NB41 := ⟨by decide +kernel⟩
theorem checkJobP1NB4 : Done 16 1 ((((((Job.root (roots false) 1 false ordinary0).child false).child false).child false).child false).child true) :=
  Done.join (x := ((((((Job.root (roots false) 1 false ordinary0).child false).child false).child false).child false).child true)) (by decide +kernel) pP1Nz4X000010 pP1Nz4X000011

#print axioms FivePairs.ChartData.checkJobP1NB4

theorem checkJobP1NB5 : Done 16 1 (((((Job.root (roots false) 1 false ordinary0).child false).child false).child false).child true) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobP1NB5

end FivePairs.ChartData
