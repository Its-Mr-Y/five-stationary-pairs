module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP5PB00 := (((Job.root (roots false) 5 true ordinary0).child false).child false).child false
private def xpP5Pz0X0000 := xcheckJobP5PB00.child false
private def xpP5Pz0X00000 := xpP5Pz0X0000.child false
private def xpP5Pz0X000000 := xpP5Pz0X00000.child false
private def xpP5Pz0X0000000 := xpP5Pz0X000000.child false
private theorem pP5Pz0X0000000 : Done 16 5 xpP5Pz0X0000000 := ⟨by decide +kernel⟩
private def xpP5Pz0X0000001 := xpP5Pz0X000000.child true
private def xpP5Pz0X00000010 := xpP5Pz0X0000001.child false
private def xpP5Pz0X000000100 := xpP5Pz0X00000010.child false
private def xpP5Pz0X0000001000 := xpP5Pz0X000000100.child false
private def xpP5Pz0X00000010000 := xpP5Pz0X0000001000.child false
private def xpP5Pz0X000000100000 := xpP5Pz0X00000010000.child false
private def xpP5Pz0X0000001000000 := xpP5Pz0X000000100000.child false
private theorem pP5Pz0X0000001000000 : Done 16 5 xpP5Pz0X0000001000000 := ⟨by decide +kernel⟩
private def xpP5Pz0X0000001000001 := xpP5Pz0X000000100000.child true
private def xpP5Pz0X00000010000010 := xpP5Pz0X0000001000001.child false
private theorem pP5Pz0X00000010000010 : Done 16 5 xpP5Pz0X00000010000010 := ⟨by decide +kernel⟩
private def xpP5Pz0X00000010000011 := xpP5Pz0X0000001000001.child true
private def xpP5Pz0X000000100000110 := xpP5Pz0X00000010000011.child false
private theorem pP5Pz0X000000100000110 : Done 16 5 xpP5Pz0X000000100000110 := ⟨by decide +kernel⟩
private def xpP5Pz0X000000100000111 := xpP5Pz0X00000010000011.child true
private theorem pP5Pz0X000000100000111 : Done 16 5 xpP5Pz0X000000100000111 := ⟨by decide +kernel⟩
private theorem pP5Pz0X00000010000011 : Done 16 5 xpP5Pz0X00000010000011 :=
  Done.join (x := xpP5Pz0X00000010000011) (by decide +kernel) pP5Pz0X000000100000110 pP5Pz0X000000100000111
private theorem pP5Pz0X0000001000001 : Done 16 5 xpP5Pz0X0000001000001 :=
  Done.join (x := xpP5Pz0X0000001000001) (by decide +kernel) pP5Pz0X00000010000010 pP5Pz0X00000010000011
private theorem pP5Pz0X000000100000 : Done 16 5 xpP5Pz0X000000100000 :=
  Done.join (x := xpP5Pz0X000000100000) (by decide +kernel) pP5Pz0X0000001000000 pP5Pz0X0000001000001
private def xpP5Pz0X000000100001 := xpP5Pz0X00000010000.child true
private theorem pP5Pz0X000000100001 : Done 16 5 xpP5Pz0X000000100001 := ⟨by decide +kernel⟩
private theorem pP5Pz0X00000010000 : Done 16 5 xpP5Pz0X00000010000 :=
  Done.join (x := xpP5Pz0X00000010000) (by decide +kernel) pP5Pz0X000000100000 pP5Pz0X000000100001
private def xpP5Pz0X00000010001 := xpP5Pz0X0000001000.child true
private theorem pP5Pz0X00000010001 : Done 16 5 xpP5Pz0X00000010001 := ⟨by decide +kernel⟩
private theorem pP5Pz0X0000001000 : Done 16 5 xpP5Pz0X0000001000 :=
  Done.join (x := xpP5Pz0X0000001000) (by decide +kernel) pP5Pz0X00000010000 pP5Pz0X00000010001
private def xpP5Pz0X0000001001 := xpP5Pz0X000000100.child true
private def xpP5Pz0X00000010010 := xpP5Pz0X0000001001.child false
private def xpP5Pz0X000000100100 := xpP5Pz0X00000010010.child false
private def xpP5Pz0X0000001001000 := xpP5Pz0X000000100100.child false
private def xpP5Pz0X00000010010000 := xpP5Pz0X0000001001000.child false
private def xpP5Pz0X000000100100000 := xpP5Pz0X00000010010000.child false
private theorem pP5Pz0X000000100100000 : Done 16 5 xpP5Pz0X000000100100000 := ⟨by decide +kernel⟩
private def xpP5Pz0X000000100100001 := xpP5Pz0X00000010010000.child true
private def xpP5Pz0X0000001001000010 := xpP5Pz0X000000100100001.child false
private theorem pP5Pz0X0000001001000010 : Done 16 5 xpP5Pz0X0000001001000010 := ⟨by decide +kernel⟩
private def xpP5Pz0X0000001001000011 := xpP5Pz0X000000100100001.child true
private theorem pP5Pz0X0000001001000011 : Done 16 5 xpP5Pz0X0000001001000011 := ⟨by decide +kernel⟩
private theorem pP5Pz0X000000100100001 : Done 16 5 xpP5Pz0X000000100100001 :=
  Done.join (x := xpP5Pz0X000000100100001) (by decide +kernel) pP5Pz0X0000001001000010 pP5Pz0X0000001001000011
private theorem pP5Pz0X00000010010000 : Done 16 5 xpP5Pz0X00000010010000 :=
  Done.join (x := xpP5Pz0X00000010010000) (by decide +kernel) pP5Pz0X000000100100000 pP5Pz0X000000100100001
private def xpP5Pz0X00000010010001 := xpP5Pz0X0000001001000.child true
private theorem pP5Pz0X00000010010001 : Done 16 5 xpP5Pz0X00000010010001 := ⟨by decide +kernel⟩
private theorem pP5Pz0X0000001001000 : Done 16 5 xpP5Pz0X0000001001000 :=
  Done.join (x := xpP5Pz0X0000001001000) (by decide +kernel) pP5Pz0X00000010010000 pP5Pz0X00000010010001
private def xpP5Pz0X0000001001001 := xpP5Pz0X000000100100.child true
private theorem pP5Pz0X0000001001001 : Done 16 5 xpP5Pz0X0000001001001 := ⟨by decide +kernel⟩
private theorem pP5Pz0X000000100100 : Done 16 5 xpP5Pz0X000000100100 :=
  Done.join (x := xpP5Pz0X000000100100) (by decide +kernel) pP5Pz0X0000001001000 pP5Pz0X0000001001001
private def xpP5Pz0X000000100101 := xpP5Pz0X00000010010.child true
private theorem pP5Pz0X000000100101 : Done 16 5 xpP5Pz0X000000100101 := ⟨by decide +kernel⟩
private theorem pP5Pz0X00000010010 : Done 16 5 xpP5Pz0X00000010010 :=
  Done.join (x := xpP5Pz0X00000010010) (by decide +kernel) pP5Pz0X000000100100 pP5Pz0X000000100101
private def xpP5Pz0X00000010011 := xpP5Pz0X0000001001.child true
private theorem pP5Pz0X00000010011 : Done 16 5 xpP5Pz0X00000010011 := ⟨by decide +kernel⟩
private theorem pP5Pz0X0000001001 : Done 16 5 xpP5Pz0X0000001001 :=
  Done.join (x := xpP5Pz0X0000001001) (by decide +kernel) pP5Pz0X00000010010 pP5Pz0X00000010011
private theorem pP5Pz0X000000100 : Done 16 5 xpP5Pz0X000000100 :=
  Done.join (x := xpP5Pz0X000000100) (by decide +kernel) pP5Pz0X0000001000 pP5Pz0X0000001001
private def xpP5Pz0X000000101 := xpP5Pz0X00000010.child true
private theorem pP5Pz0X000000101 : Done 16 5 xpP5Pz0X000000101 := ⟨by decide +kernel⟩
private theorem pP5Pz0X00000010 : Done 16 5 xpP5Pz0X00000010 :=
  Done.join (x := xpP5Pz0X00000010) (by decide +kernel) pP5Pz0X000000100 pP5Pz0X000000101
private def xpP5Pz0X00000011 := xpP5Pz0X0000001.child true
private theorem pP5Pz0X00000011 : Done 16 5 xpP5Pz0X00000011 := ⟨by decide +kernel⟩
private theorem pP5Pz0X0000001 : Done 16 5 xpP5Pz0X0000001 :=
  Done.join (x := xpP5Pz0X0000001) (by decide +kernel) pP5Pz0X00000010 pP5Pz0X00000011
private theorem pP5Pz0X000000 : Done 16 5 xpP5Pz0X000000 :=
  Done.join (x := xpP5Pz0X000000) (by decide +kernel) pP5Pz0X0000000 pP5Pz0X0000001
private def xpP5Pz0X000001 := xpP5Pz0X00000.child true
private theorem pP5Pz0X000001 : Done 16 5 xpP5Pz0X000001 := ⟨by decide +kernel⟩
private theorem pP5Pz0X00000 : Done 16 5 xpP5Pz0X00000 :=
  Done.join (x := xpP5Pz0X00000) (by decide +kernel) pP5Pz0X000000 pP5Pz0X000001
private def xpP5Pz0X00001 := xpP5Pz0X0000.child true
private theorem pP5Pz0X00001 : Done 16 5 xpP5Pz0X00001 := ⟨by decide +kernel⟩
private theorem pP5Pz0X0000 : Done 16 5 xpP5Pz0X0000 :=
  Done.join (x := xpP5Pz0X0000) (by decide +kernel) pP5Pz0X00000 pP5Pz0X00001
private def xpP5Pz0X0001 := xcheckJobP5PB00.child true
private theorem pP5Pz0X0001 : Done 16 5 xpP5Pz0X0001 := ⟨by decide +kernel⟩
private theorem pP5Pz0X000 : Done 16 5 xcheckJobP5PB00 :=
  Done.join (x := xcheckJobP5PB00) (by decide +kernel) pP5Pz0X0000 pP5Pz0X0001
private def xcheckJobP5PB01 := (((Job.root (roots false) 5 true ordinary0).child false).child false).child true
private theorem pP5Pz0X001 : Done 16 5 xcheckJobP5PB01 := ⟨by decide +kernel⟩
theorem checkJobP5PB0 : Done 16 5 (((Job.root (roots false) 5 true ordinary0).child false).child false) :=
  Done.join (x := (((Job.root (roots false) 5 true ordinary0).child false).child false)) (by decide +kernel) pP5Pz0X000 pP5Pz0X001

#print axioms FivePairs.ChartData.checkJobP5PB0

private def xcheckJobP5PB10 := (((Job.root (roots false) 5 true ordinary0).child false).child true).child false
private def xpP5Pz1X0100 := xcheckJobP5PB10.child false
private theorem pP5Pz1X0100 : Done 16 5 xpP5Pz1X0100 := ⟨by decide +kernel⟩
private def xpP5Pz1X0101 := xcheckJobP5PB10.child true
private def xpP5Pz1X01010 := xpP5Pz1X0101.child false
private def xpP5Pz1X010100 := xpP5Pz1X01010.child false
private def xpP5Pz1X0101000 := xpP5Pz1X010100.child false
private def xpP5Pz1X01010000 := xpP5Pz1X0101000.child false
private theorem pP5Pz1X01010000 : Done 16 5 xpP5Pz1X01010000 := ⟨by decide +kernel⟩
private def xpP5Pz1X01010001 := xpP5Pz1X0101000.child true
private theorem pP5Pz1X01010001 : Done 16 5 xpP5Pz1X01010001 := ⟨by decide +kernel⟩
private theorem pP5Pz1X0101000 : Done 16 5 xpP5Pz1X0101000 :=
  Done.join (x := xpP5Pz1X0101000) (by decide +kernel) pP5Pz1X01010000 pP5Pz1X01010001
private def xpP5Pz1X0101001 := xpP5Pz1X010100.child true
private theorem pP5Pz1X0101001 : Done 16 5 xpP5Pz1X0101001 := ⟨by decide +kernel⟩
private theorem pP5Pz1X010100 : Done 16 5 xpP5Pz1X010100 :=
  Done.join (x := xpP5Pz1X010100) (by decide +kernel) pP5Pz1X0101000 pP5Pz1X0101001
private def xpP5Pz1X010101 := xpP5Pz1X01010.child true
private theorem pP5Pz1X010101 : Done 16 5 xpP5Pz1X010101 := ⟨by decide +kernel⟩
private theorem pP5Pz1X01010 : Done 16 5 xpP5Pz1X01010 :=
  Done.join (x := xpP5Pz1X01010) (by decide +kernel) pP5Pz1X010100 pP5Pz1X010101
private def xpP5Pz1X01011 := xpP5Pz1X0101.child true
private theorem pP5Pz1X01011 : Done 16 5 xpP5Pz1X01011 := ⟨by decide +kernel⟩
private theorem pP5Pz1X0101 : Done 16 5 xpP5Pz1X0101 :=
  Done.join (x := xpP5Pz1X0101) (by decide +kernel) pP5Pz1X01010 pP5Pz1X01011
private theorem pP5Pz1X010 : Done 16 5 xcheckJobP5PB10 :=
  Done.join (x := xcheckJobP5PB10) (by decide +kernel) pP5Pz1X0100 pP5Pz1X0101
private def xcheckJobP5PB11 := (((Job.root (roots false) 5 true ordinary0).child false).child true).child true
private theorem pP5Pz1X011 : Done 16 5 xcheckJobP5PB11 := ⟨by decide +kernel⟩
theorem checkJobP5PB1 : Done 16 5 (((Job.root (roots false) 5 true ordinary0).child false).child true) :=
  Done.join (x := (((Job.root (roots false) 5 true ordinary0).child false).child true)) (by decide +kernel) pP5Pz1X010 pP5Pz1X011

#print axioms FivePairs.ChartData.checkJobP5PB1

theorem checkJobP5PB2 : Done 16 5 (((Job.root (roots false) 5 true ordinary0).child true).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobP5PB2

theorem checkJobP5PB3 : Done 16 5 ((((Job.root (roots false) 5 true ordinary0).child true).child true).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobP5PB3

theorem checkJobP5PB4 : Done 16 5 ((((((((Job.root (roots false) 5 true ordinary0).child true).child true).child true).child true).child true).child true).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobP5PB4

end FivePairs.ChartData
