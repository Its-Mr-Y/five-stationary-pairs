module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP1PB30 := (((((((((Job.root (roots false) 1 true ordinary0).child false).child false).child false).child false).child false).child false).child true).child true).child false
private def xpP1Pz3X0000001100 := xcheckJobP1PB30.child false
private def xpP1Pz3X00000011000 := xpP1Pz3X0000001100.child false
private def xpP1Pz3X000000110000 := xpP1Pz3X00000011000.child false
private theorem pP1Pz3X000000110000 : Done 16 1 xpP1Pz3X000000110000 := ⟨by decide +kernel⟩
private def xpP1Pz3X000000110001 := xpP1Pz3X00000011000.child true
private theorem pP1Pz3X000000110001 : Done 16 1 xpP1Pz3X000000110001 := ⟨by decide +kernel⟩
private theorem pP1Pz3X00000011000 : Done 16 1 xpP1Pz3X00000011000 :=
  Done.join (x := xpP1Pz3X00000011000) (by decide +kernel) pP1Pz3X000000110000 pP1Pz3X000000110001
private def xpP1Pz3X00000011001 := xpP1Pz3X0000001100.child true
private theorem pP1Pz3X00000011001 : Done 16 1 xpP1Pz3X00000011001 := ⟨by decide +kernel⟩
private theorem pP1Pz3X0000001100 : Done 16 1 xpP1Pz3X0000001100 :=
  Done.join (x := xpP1Pz3X0000001100) (by decide +kernel) pP1Pz3X00000011000 pP1Pz3X00000011001
private def xpP1Pz3X0000001101 := xcheckJobP1PB30.child true
private theorem pP1Pz3X0000001101 : Done 16 1 xpP1Pz3X0000001101 := ⟨by decide +kernel⟩
private theorem pP1Pz3X000000110 : Done 16 1 xcheckJobP1PB30 :=
  Done.join (x := xcheckJobP1PB30) (by decide +kernel) pP1Pz3X0000001100 pP1Pz3X0000001101
private def xcheckJobP1PB31 := (((((((((Job.root (roots false) 1 true ordinary0).child false).child false).child false).child false).child false).child false).child true).child true).child true
private theorem pP1Pz3X000000111 : Done 16 1 xcheckJobP1PB31 := ⟨by decide +kernel⟩
theorem checkJobP1PB3 : Done 16 1 (((((((((Job.root (roots false) 1 true ordinary0).child false).child false).child false).child false).child false).child false).child true).child true) :=
  Done.join (x := (((((((((Job.root (roots false) 1 true ordinary0).child false).child false).child false).child false).child false).child false).child true).child true)) (by decide +kernel) pP1Pz3X000000110 pP1Pz3X000000111

#print axioms FivePairs.ChartData.checkJobP1PB3

private def xcheckJobP1PB40 := ((((((Job.root (roots false) 1 true ordinary0).child false).child false).child false).child false).child true).child false
private def xpP1Pz4X0000100 := xcheckJobP1PB40.child false
private def xpP1Pz4X00001000 := xpP1Pz4X0000100.child false
private def xpP1Pz4X000010000 := xpP1Pz4X00001000.child false
private def xpP1Pz4X0000100000 := xpP1Pz4X000010000.child false
private theorem pP1Pz4X0000100000 : Done 16 1 xpP1Pz4X0000100000 := ⟨by decide +kernel⟩
private def xpP1Pz4X0000100001 := xpP1Pz4X000010000.child true
private theorem pP1Pz4X0000100001 : Done 16 1 xpP1Pz4X0000100001 := ⟨by decide +kernel⟩
private theorem pP1Pz4X000010000 : Done 16 1 xpP1Pz4X000010000 :=
  Done.join (x := xpP1Pz4X000010000) (by decide +kernel) pP1Pz4X0000100000 pP1Pz4X0000100001
private def xpP1Pz4X000010001 := xpP1Pz4X00001000.child true
private def xpP1Pz4X0000100010 := xpP1Pz4X000010001.child false
private def xpP1Pz4X00001000100 := xpP1Pz4X0000100010.child false
private theorem pP1Pz4X00001000100 : Done 16 1 xpP1Pz4X00001000100 := ⟨by decide +kernel⟩
private def xpP1Pz4X00001000101 := xpP1Pz4X0000100010.child true
private theorem pP1Pz4X00001000101 : Done 16 1 xpP1Pz4X00001000101 := ⟨by decide +kernel⟩
private theorem pP1Pz4X0000100010 : Done 16 1 xpP1Pz4X0000100010 :=
  Done.join (x := xpP1Pz4X0000100010) (by decide +kernel) pP1Pz4X00001000100 pP1Pz4X00001000101
private def xpP1Pz4X0000100011 := xpP1Pz4X000010001.child true
private theorem pP1Pz4X0000100011 : Done 16 1 xpP1Pz4X0000100011 := ⟨by decide +kernel⟩
private theorem pP1Pz4X000010001 : Done 16 1 xpP1Pz4X000010001 :=
  Done.join (x := xpP1Pz4X000010001) (by decide +kernel) pP1Pz4X0000100010 pP1Pz4X0000100011
private theorem pP1Pz4X00001000 : Done 16 1 xpP1Pz4X00001000 :=
  Done.join (x := xpP1Pz4X00001000) (by decide +kernel) pP1Pz4X000010000 pP1Pz4X000010001
private def xpP1Pz4X00001001 := xpP1Pz4X0000100.child true
private def xpP1Pz4X000010010 := xpP1Pz4X00001001.child false
private theorem pP1Pz4X000010010 : Done 16 1 xpP1Pz4X000010010 := ⟨by decide +kernel⟩
private def xpP1Pz4X000010011 := xpP1Pz4X00001001.child true
private theorem pP1Pz4X000010011 : Done 16 1 xpP1Pz4X000010011 := ⟨by decide +kernel⟩
private theorem pP1Pz4X00001001 : Done 16 1 xpP1Pz4X00001001 :=
  Done.join (x := xpP1Pz4X00001001) (by decide +kernel) pP1Pz4X000010010 pP1Pz4X000010011
private theorem pP1Pz4X0000100 : Done 16 1 xpP1Pz4X0000100 :=
  Done.join (x := xpP1Pz4X0000100) (by decide +kernel) pP1Pz4X00001000 pP1Pz4X00001001
private def xpP1Pz4X0000101 := xcheckJobP1PB40.child true
private def xpP1Pz4X00001010 := xpP1Pz4X0000101.child false
private def xpP1Pz4X000010100 := xpP1Pz4X00001010.child false
private def xpP1Pz4X0000101000 := xpP1Pz4X000010100.child false
private theorem pP1Pz4X0000101000 : Done 16 1 xpP1Pz4X0000101000 := ⟨by decide +kernel⟩
private def xpP1Pz4X0000101001 := xpP1Pz4X000010100.child true
private theorem pP1Pz4X0000101001 : Done 16 1 xpP1Pz4X0000101001 := ⟨by decide +kernel⟩
private theorem pP1Pz4X000010100 : Done 16 1 xpP1Pz4X000010100 :=
  Done.join (x := xpP1Pz4X000010100) (by decide +kernel) pP1Pz4X0000101000 pP1Pz4X0000101001
private def xpP1Pz4X000010101 := xpP1Pz4X00001010.child true
private def xpP1Pz4X0000101010 := xpP1Pz4X000010101.child false
private theorem pP1Pz4X0000101010 : Done 16 1 xpP1Pz4X0000101010 := ⟨by decide +kernel⟩
private def xpP1Pz4X0000101011 := xpP1Pz4X000010101.child true
private theorem pP1Pz4X0000101011 : Done 16 1 xpP1Pz4X0000101011 := ⟨by decide +kernel⟩
private theorem pP1Pz4X000010101 : Done 16 1 xpP1Pz4X000010101 :=
  Done.join (x := xpP1Pz4X000010101) (by decide +kernel) pP1Pz4X0000101010 pP1Pz4X0000101011
private theorem pP1Pz4X00001010 : Done 16 1 xpP1Pz4X00001010 :=
  Done.join (x := xpP1Pz4X00001010) (by decide +kernel) pP1Pz4X000010100 pP1Pz4X000010101
private def xpP1Pz4X00001011 := xpP1Pz4X0000101.child true
private def xpP1Pz4X000010110 := xpP1Pz4X00001011.child false
private theorem pP1Pz4X000010110 : Done 16 1 xpP1Pz4X000010110 := ⟨by decide +kernel⟩
private def xpP1Pz4X000010111 := xpP1Pz4X00001011.child true
private theorem pP1Pz4X000010111 : Done 16 1 xpP1Pz4X000010111 := ⟨by decide +kernel⟩
private theorem pP1Pz4X00001011 : Done 16 1 xpP1Pz4X00001011 :=
  Done.join (x := xpP1Pz4X00001011) (by decide +kernel) pP1Pz4X000010110 pP1Pz4X000010111
private theorem pP1Pz4X0000101 : Done 16 1 xpP1Pz4X0000101 :=
  Done.join (x := xpP1Pz4X0000101) (by decide +kernel) pP1Pz4X00001010 pP1Pz4X00001011
private theorem pP1Pz4X000010 : Done 16 1 xcheckJobP1PB40 :=
  Done.join (x := xcheckJobP1PB40) (by decide +kernel) pP1Pz4X0000100 pP1Pz4X0000101
private def xcheckJobP1PB41 := ((((((Job.root (roots false) 1 true ordinary0).child false).child false).child false).child false).child true).child true
private theorem pP1Pz4X000011 : Done 16 1 xcheckJobP1PB41 := ⟨by decide +kernel⟩
theorem checkJobP1PB4 : Done 16 1 ((((((Job.root (roots false) 1 true ordinary0).child false).child false).child false).child false).child true) :=
  Done.join (x := ((((((Job.root (roots false) 1 true ordinary0).child false).child false).child false).child false).child true)) (by decide +kernel) pP1Pz4X000010 pP1Pz4X000011

#print axioms FivePairs.ChartData.checkJobP1PB4

theorem checkJobP1PB5 : Done 16 1 (((((Job.root (roots false) 1 true ordinary0).child false).child false).child false).child true) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobP1PB5

end FivePairs.ChartData
