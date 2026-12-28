module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP3PB00 := (((Job.root (roots false) 3 true ordinary0).child false).child false).child false
private def xpP3Pz0X0000 := xcheckJobP3PB00.child false
private def xpP3Pz0X00000 := xpP3Pz0X0000.child false
private def xpP3Pz0X000000 := xpP3Pz0X00000.child false
private def xpP3Pz0X0000000 := xpP3Pz0X000000.child false
private theorem pP3Pz0X0000000 : Done 16 3 xpP3Pz0X0000000 := ⟨by decide +kernel⟩
private def xpP3Pz0X0000001 := xpP3Pz0X000000.child true
private def xpP3Pz0X00000010 := xpP3Pz0X0000001.child false
private def xpP3Pz0X000000100 := xpP3Pz0X00000010.child false
private def xpP3Pz0X0000001000 := xpP3Pz0X000000100.child false
private theorem pP3Pz0X0000001000 : Done 16 3 xpP3Pz0X0000001000 := ⟨by decide +kernel⟩
private def xpP3Pz0X0000001001 := xpP3Pz0X000000100.child true
private theorem pP3Pz0X0000001001 : Done 16 3 xpP3Pz0X0000001001 := ⟨by decide +kernel⟩
private theorem pP3Pz0X000000100 : Done 16 3 xpP3Pz0X000000100 :=
  Done.join (x := xpP3Pz0X000000100) (by decide +kernel) pP3Pz0X0000001000 pP3Pz0X0000001001
private def xpP3Pz0X000000101 := xpP3Pz0X00000010.child true
private theorem pP3Pz0X000000101 : Done 16 3 xpP3Pz0X000000101 := ⟨by decide +kernel⟩
private theorem pP3Pz0X00000010 : Done 16 3 xpP3Pz0X00000010 :=
  Done.join (x := xpP3Pz0X00000010) (by decide +kernel) pP3Pz0X000000100 pP3Pz0X000000101
private def xpP3Pz0X00000011 := xpP3Pz0X0000001.child true
private def xpP3Pz0X000000110 := xpP3Pz0X00000011.child false
private def xpP3Pz0X0000001100 := xpP3Pz0X000000110.child false
private def xpP3Pz0X00000011000 := xpP3Pz0X0000001100.child false
private theorem pP3Pz0X00000011000 : Done 16 3 xpP3Pz0X00000011000 := ⟨by decide +kernel⟩
private def xpP3Pz0X00000011001 := xpP3Pz0X0000001100.child true
private theorem pP3Pz0X00000011001 : Done 16 3 xpP3Pz0X00000011001 := ⟨by decide +kernel⟩
private theorem pP3Pz0X0000001100 : Done 16 3 xpP3Pz0X0000001100 :=
  Done.join (x := xpP3Pz0X0000001100) (by decide +kernel) pP3Pz0X00000011000 pP3Pz0X00000011001
private def xpP3Pz0X0000001101 := xpP3Pz0X000000110.child true
private theorem pP3Pz0X0000001101 : Done 16 3 xpP3Pz0X0000001101 := ⟨by decide +kernel⟩
private theorem pP3Pz0X000000110 : Done 16 3 xpP3Pz0X000000110 :=
  Done.join (x := xpP3Pz0X000000110) (by decide +kernel) pP3Pz0X0000001100 pP3Pz0X0000001101
private def xpP3Pz0X000000111 := xpP3Pz0X00000011.child true
private theorem pP3Pz0X000000111 : Done 16 3 xpP3Pz0X000000111 := ⟨by decide +kernel⟩
private theorem pP3Pz0X00000011 : Done 16 3 xpP3Pz0X00000011 :=
  Done.join (x := xpP3Pz0X00000011) (by decide +kernel) pP3Pz0X000000110 pP3Pz0X000000111
private theorem pP3Pz0X0000001 : Done 16 3 xpP3Pz0X0000001 :=
  Done.join (x := xpP3Pz0X0000001) (by decide +kernel) pP3Pz0X00000010 pP3Pz0X00000011
private theorem pP3Pz0X000000 : Done 16 3 xpP3Pz0X000000 :=
  Done.join (x := xpP3Pz0X000000) (by decide +kernel) pP3Pz0X0000000 pP3Pz0X0000001
private def xpP3Pz0X000001 := xpP3Pz0X00000.child true
private theorem pP3Pz0X000001 : Done 16 3 xpP3Pz0X000001 := ⟨by decide +kernel⟩
private theorem pP3Pz0X00000 : Done 16 3 xpP3Pz0X00000 :=
  Done.join (x := xpP3Pz0X00000) (by decide +kernel) pP3Pz0X000000 pP3Pz0X000001
private def xpP3Pz0X00001 := xpP3Pz0X0000.child true
private def xpP3Pz0X000010 := xpP3Pz0X00001.child false
private def xpP3Pz0X0000100 := xpP3Pz0X000010.child false
private def xpP3Pz0X00001000 := xpP3Pz0X0000100.child false
private theorem pP3Pz0X00001000 : Done 16 3 xpP3Pz0X00001000 := ⟨by decide +kernel⟩
private def xpP3Pz0X00001001 := xpP3Pz0X0000100.child true
private def xpP3Pz0X000010010 := xpP3Pz0X00001001.child false
private def xpP3Pz0X0000100100 := xpP3Pz0X000010010.child false
private def xpP3Pz0X00001001000 := xpP3Pz0X0000100100.child false
private theorem pP3Pz0X00001001000 : Done 16 3 xpP3Pz0X00001001000 := ⟨by decide +kernel⟩
private def xpP3Pz0X00001001001 := xpP3Pz0X0000100100.child true
private theorem pP3Pz0X00001001001 : Done 16 3 xpP3Pz0X00001001001 := ⟨by decide +kernel⟩
private theorem pP3Pz0X0000100100 : Done 16 3 xpP3Pz0X0000100100 :=
  Done.join (x := xpP3Pz0X0000100100) (by decide +kernel) pP3Pz0X00001001000 pP3Pz0X00001001001
private def xpP3Pz0X0000100101 := xpP3Pz0X000010010.child true
private theorem pP3Pz0X0000100101 : Done 16 3 xpP3Pz0X0000100101 := ⟨by decide +kernel⟩
private theorem pP3Pz0X000010010 : Done 16 3 xpP3Pz0X000010010 :=
  Done.join (x := xpP3Pz0X000010010) (by decide +kernel) pP3Pz0X0000100100 pP3Pz0X0000100101
private def xpP3Pz0X000010011 := xpP3Pz0X00001001.child true
private theorem pP3Pz0X000010011 : Done 16 3 xpP3Pz0X000010011 := ⟨by decide +kernel⟩
private theorem pP3Pz0X00001001 : Done 16 3 xpP3Pz0X00001001 :=
  Done.join (x := xpP3Pz0X00001001) (by decide +kernel) pP3Pz0X000010010 pP3Pz0X000010011
private theorem pP3Pz0X0000100 : Done 16 3 xpP3Pz0X0000100 :=
  Done.join (x := xpP3Pz0X0000100) (by decide +kernel) pP3Pz0X00001000 pP3Pz0X00001001
private def xpP3Pz0X0000101 := xpP3Pz0X000010.child true
private def xpP3Pz0X00001010 := xpP3Pz0X0000101.child false
private theorem pP3Pz0X00001010 : Done 16 3 xpP3Pz0X00001010 := ⟨by decide +kernel⟩
private def xpP3Pz0X00001011 := xpP3Pz0X0000101.child true
private theorem pP3Pz0X00001011 : Done 16 3 xpP3Pz0X00001011 := ⟨by decide +kernel⟩
private theorem pP3Pz0X0000101 : Done 16 3 xpP3Pz0X0000101 :=
  Done.join (x := xpP3Pz0X0000101) (by decide +kernel) pP3Pz0X00001010 pP3Pz0X00001011
private theorem pP3Pz0X000010 : Done 16 3 xpP3Pz0X000010 :=
  Done.join (x := xpP3Pz0X000010) (by decide +kernel) pP3Pz0X0000100 pP3Pz0X0000101
private def xpP3Pz0X000011 := xpP3Pz0X00001.child true
private theorem pP3Pz0X000011 : Done 16 3 xpP3Pz0X000011 := ⟨by decide +kernel⟩
private theorem pP3Pz0X00001 : Done 16 3 xpP3Pz0X00001 :=
  Done.join (x := xpP3Pz0X00001) (by decide +kernel) pP3Pz0X000010 pP3Pz0X000011
private theorem pP3Pz0X0000 : Done 16 3 xpP3Pz0X0000 :=
  Done.join (x := xpP3Pz0X0000) (by decide +kernel) pP3Pz0X00000 pP3Pz0X00001
private def xpP3Pz0X0001 := xcheckJobP3PB00.child true
private theorem pP3Pz0X0001 : Done 16 3 xpP3Pz0X0001 := ⟨by decide +kernel⟩
private theorem pP3Pz0X000 : Done 16 3 xcheckJobP3PB00 :=
  Done.join (x := xcheckJobP3PB00) (by decide +kernel) pP3Pz0X0000 pP3Pz0X0001
private def xcheckJobP3PB01 := (((Job.root (roots false) 3 true ordinary0).child false).child false).child true
private def xpP3Pz0X0010 := xcheckJobP3PB01.child false
private def xpP3Pz0X00100 := xpP3Pz0X0010.child false
private def xpP3Pz0X001000 := xpP3Pz0X00100.child false
private theorem pP3Pz0X001000 : Done 16 3 xpP3Pz0X001000 := ⟨by decide +kernel⟩
private def xpP3Pz0X001001 := xpP3Pz0X00100.child true
private theorem pP3Pz0X001001 : Done 16 3 xpP3Pz0X001001 := ⟨by decide +kernel⟩
private theorem pP3Pz0X00100 : Done 16 3 xpP3Pz0X00100 :=
  Done.join (x := xpP3Pz0X00100) (by decide +kernel) pP3Pz0X001000 pP3Pz0X001001
private def xpP3Pz0X00101 := xpP3Pz0X0010.child true
private def xpP3Pz0X001010 := xpP3Pz0X00101.child false
private def xpP3Pz0X0010100 := xpP3Pz0X001010.child false
private theorem pP3Pz0X0010100 : Done 16 3 xpP3Pz0X0010100 := ⟨by decide +kernel⟩
private def xpP3Pz0X0010101 := xpP3Pz0X001010.child true
private theorem pP3Pz0X0010101 : Done 16 3 xpP3Pz0X0010101 := ⟨by decide +kernel⟩
private theorem pP3Pz0X001010 : Done 16 3 xpP3Pz0X001010 :=
  Done.join (x := xpP3Pz0X001010) (by decide +kernel) pP3Pz0X0010100 pP3Pz0X0010101
private def xpP3Pz0X001011 := xpP3Pz0X00101.child true
private theorem pP3Pz0X001011 : Done 16 3 xpP3Pz0X001011 := ⟨by decide +kernel⟩
private theorem pP3Pz0X00101 : Done 16 3 xpP3Pz0X00101 :=
  Done.join (x := xpP3Pz0X00101) (by decide +kernel) pP3Pz0X001010 pP3Pz0X001011
private theorem pP3Pz0X0010 : Done 16 3 xpP3Pz0X0010 :=
  Done.join (x := xpP3Pz0X0010) (by decide +kernel) pP3Pz0X00100 pP3Pz0X00101
private def xpP3Pz0X0011 := xcheckJobP3PB01.child true
private theorem pP3Pz0X0011 : Done 16 3 xpP3Pz0X0011 := ⟨by decide +kernel⟩
private theorem pP3Pz0X001 : Done 16 3 xcheckJobP3PB01 :=
  Done.join (x := xcheckJobP3PB01) (by decide +kernel) pP3Pz0X0010 pP3Pz0X0011
theorem checkJobP3PB0 : Done 16 3 (((Job.root (roots false) 3 true ordinary0).child false).child false) :=
  Done.join (x := (((Job.root (roots false) 3 true ordinary0).child false).child false)) (by decide +kernel) pP3Pz0X000 pP3Pz0X001

#print axioms FivePairs.ChartData.checkJobP3PB0

private def xcheckJobP3PB10 := (((Job.root (roots false) 3 true ordinary0).child false).child true).child false
private def xpP3Pz1X0100 := xcheckJobP3PB10.child false
private theorem pP3Pz1X0100 : Done 16 3 xpP3Pz1X0100 := ⟨by decide +kernel⟩
private def xpP3Pz1X0101 := xcheckJobP3PB10.child true
private def xpP3Pz1X01010 := xpP3Pz1X0101.child false
private def xpP3Pz1X010100 := xpP3Pz1X01010.child false
private theorem pP3Pz1X010100 : Done 16 3 xpP3Pz1X010100 := ⟨by decide +kernel⟩
private def xpP3Pz1X010101 := xpP3Pz1X01010.child true
private def xpP3Pz1X0101010 := xpP3Pz1X010101.child false
private def xpP3Pz1X01010100 := xpP3Pz1X0101010.child false
private theorem pP3Pz1X01010100 : Done 16 3 xpP3Pz1X01010100 := ⟨by decide +kernel⟩
private def xpP3Pz1X01010101 := xpP3Pz1X0101010.child true
private theorem pP3Pz1X01010101 : Done 16 3 xpP3Pz1X01010101 := ⟨by decide +kernel⟩
private theorem pP3Pz1X0101010 : Done 16 3 xpP3Pz1X0101010 :=
  Done.join (x := xpP3Pz1X0101010) (by decide +kernel) pP3Pz1X01010100 pP3Pz1X01010101
private def xpP3Pz1X0101011 := xpP3Pz1X010101.child true
private theorem pP3Pz1X0101011 : Done 16 3 xpP3Pz1X0101011 := ⟨by decide +kernel⟩
private theorem pP3Pz1X010101 : Done 16 3 xpP3Pz1X010101 :=
  Done.join (x := xpP3Pz1X010101) (by decide +kernel) pP3Pz1X0101010 pP3Pz1X0101011
private theorem pP3Pz1X01010 : Done 16 3 xpP3Pz1X01010 :=
  Done.join (x := xpP3Pz1X01010) (by decide +kernel) pP3Pz1X010100 pP3Pz1X010101
private def xpP3Pz1X01011 := xpP3Pz1X0101.child true
private theorem pP3Pz1X01011 : Done 16 3 xpP3Pz1X01011 := ⟨by decide +kernel⟩
private theorem pP3Pz1X0101 : Done 16 3 xpP3Pz1X0101 :=
  Done.join (x := xpP3Pz1X0101) (by decide +kernel) pP3Pz1X01010 pP3Pz1X01011
private theorem pP3Pz1X010 : Done 16 3 xcheckJobP3PB10 :=
  Done.join (x := xcheckJobP3PB10) (by decide +kernel) pP3Pz1X0100 pP3Pz1X0101
private def xcheckJobP3PB11 := (((Job.root (roots false) 3 true ordinary0).child false).child true).child true
private theorem pP3Pz1X011 : Done 16 3 xcheckJobP3PB11 := ⟨by decide +kernel⟩
theorem checkJobP3PB1 : Done 16 3 (((Job.root (roots false) 3 true ordinary0).child false).child true) :=
  Done.join (x := (((Job.root (roots false) 3 true ordinary0).child false).child true)) (by decide +kernel) pP3Pz1X010 pP3Pz1X011

#print axioms FivePairs.ChartData.checkJobP3PB1

end FivePairs.ChartData
