module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP5NB00 := ((((((Job.root (roots false) 5 false ordinary0).child false).child false).child false).child false).child false).child false
private def xpP5Nz0X0000000 := xcheckJobP5NB00.child false
private theorem pP5Nz0X0000000 : Done 16 5 xpP5Nz0X0000000 := ⟨by decide +kernel⟩
private def xpP5Nz0X0000001 := xcheckJobP5NB00.child true
private def xpP5Nz0X00000010 := xpP5Nz0X0000001.child false
private def xpP5Nz0X000000100 := xpP5Nz0X00000010.child false
private def xpP5Nz0X0000001000 := xpP5Nz0X000000100.child false
private def xpP5Nz0X00000010000 := xpP5Nz0X0000001000.child false
private def xpP5Nz0X000000100000 := xpP5Nz0X00000010000.child false
private def xpP5Nz0X0000001000000 := xpP5Nz0X000000100000.child false
private theorem pP5Nz0X0000001000000 : Done 16 5 xpP5Nz0X0000001000000 := ⟨by decide +kernel⟩
private def xpP5Nz0X0000001000001 := xpP5Nz0X000000100000.child true
private def xpP5Nz0X00000010000010 := xpP5Nz0X0000001000001.child false
private theorem pP5Nz0X00000010000010 : Done 16 5 xpP5Nz0X00000010000010 := ⟨by decide +kernel⟩
private def xpP5Nz0X00000010000011 := xpP5Nz0X0000001000001.child true
private def xpP5Nz0X000000100000110 := xpP5Nz0X00000010000011.child false
private theorem pP5Nz0X000000100000110 : Done 16 5 xpP5Nz0X000000100000110 := ⟨by decide +kernel⟩
private def xpP5Nz0X000000100000111 := xpP5Nz0X00000010000011.child true
private theorem pP5Nz0X000000100000111 : Done 16 5 xpP5Nz0X000000100000111 := ⟨by decide +kernel⟩
private theorem pP5Nz0X00000010000011 : Done 16 5 xpP5Nz0X00000010000011 :=
  Done.join (x := xpP5Nz0X00000010000011) (by decide +kernel) pP5Nz0X000000100000110 pP5Nz0X000000100000111
private theorem pP5Nz0X0000001000001 : Done 16 5 xpP5Nz0X0000001000001 :=
  Done.join (x := xpP5Nz0X0000001000001) (by decide +kernel) pP5Nz0X00000010000010 pP5Nz0X00000010000011
private theorem pP5Nz0X000000100000 : Done 16 5 xpP5Nz0X000000100000 :=
  Done.join (x := xpP5Nz0X000000100000) (by decide +kernel) pP5Nz0X0000001000000 pP5Nz0X0000001000001
private def xpP5Nz0X000000100001 := xpP5Nz0X00000010000.child true
private theorem pP5Nz0X000000100001 : Done 16 5 xpP5Nz0X000000100001 := ⟨by decide +kernel⟩
private theorem pP5Nz0X00000010000 : Done 16 5 xpP5Nz0X00000010000 :=
  Done.join (x := xpP5Nz0X00000010000) (by decide +kernel) pP5Nz0X000000100000 pP5Nz0X000000100001
private def xpP5Nz0X00000010001 := xpP5Nz0X0000001000.child true
private def xpP5Nz0X000000100010 := xpP5Nz0X00000010001.child false
private def xpP5Nz0X0000001000100 := xpP5Nz0X000000100010.child false
private theorem pP5Nz0X0000001000100 : Done 16 5 xpP5Nz0X0000001000100 := ⟨by decide +kernel⟩
private def xpP5Nz0X0000001000101 := xpP5Nz0X000000100010.child true
private theorem pP5Nz0X0000001000101 : Done 16 5 xpP5Nz0X0000001000101 := ⟨by decide +kernel⟩
private theorem pP5Nz0X000000100010 : Done 16 5 xpP5Nz0X000000100010 :=
  Done.join (x := xpP5Nz0X000000100010) (by decide +kernel) pP5Nz0X0000001000100 pP5Nz0X0000001000101
private def xpP5Nz0X000000100011 := xpP5Nz0X00000010001.child true
private theorem pP5Nz0X000000100011 : Done 16 5 xpP5Nz0X000000100011 := ⟨by decide +kernel⟩
private theorem pP5Nz0X00000010001 : Done 16 5 xpP5Nz0X00000010001 :=
  Done.join (x := xpP5Nz0X00000010001) (by decide +kernel) pP5Nz0X000000100010 pP5Nz0X000000100011
private theorem pP5Nz0X0000001000 : Done 16 5 xpP5Nz0X0000001000 :=
  Done.join (x := xpP5Nz0X0000001000) (by decide +kernel) pP5Nz0X00000010000 pP5Nz0X00000010001
private def xpP5Nz0X0000001001 := xpP5Nz0X000000100.child true
private def xpP5Nz0X00000010010 := xpP5Nz0X0000001001.child false
private def xpP5Nz0X000000100100 := xpP5Nz0X00000010010.child false
private def xpP5Nz0X0000001001000 := xpP5Nz0X000000100100.child false
private def xpP5Nz0X00000010010000 := xpP5Nz0X0000001001000.child false
private def xpP5Nz0X000000100100000 := xpP5Nz0X00000010010000.child false
private def xpP5Nz0X0000001001000000 := xpP5Nz0X000000100100000.child false
private theorem pP5Nz0X0000001001000000 : Done 16 5 xpP5Nz0X0000001001000000 := ⟨by decide +kernel⟩
private def xpP5Nz0X0000001001000001 := xpP5Nz0X000000100100000.child true
private theorem pP5Nz0X0000001001000001 : Done 16 5 xpP5Nz0X0000001001000001 := ⟨by decide +kernel⟩
private theorem pP5Nz0X000000100100000 : Done 16 5 xpP5Nz0X000000100100000 :=
  Done.join (x := xpP5Nz0X000000100100000) (by decide +kernel) pP5Nz0X0000001001000000 pP5Nz0X0000001001000001
private def xpP5Nz0X000000100100001 := xpP5Nz0X00000010010000.child true
private def xpP5Nz0X0000001001000010 := xpP5Nz0X000000100100001.child false
private theorem pP5Nz0X0000001001000010 : Done 16 5 xpP5Nz0X0000001001000010 := ⟨by decide +kernel⟩
private def xpP5Nz0X0000001001000011 := xpP5Nz0X000000100100001.child true
private def xpP5Nz0X00000010010000110 := xpP5Nz0X0000001001000011.child false
private theorem pP5Nz0X00000010010000110 : Done 16 5 xpP5Nz0X00000010010000110 := ⟨by decide +kernel⟩
private def xpP5Nz0X00000010010000111 := xpP5Nz0X0000001001000011.child true
private theorem pP5Nz0X00000010010000111 : Done 16 5 xpP5Nz0X00000010010000111 := ⟨by decide +kernel⟩
private theorem pP5Nz0X0000001001000011 : Done 16 5 xpP5Nz0X0000001001000011 :=
  Done.join (x := xpP5Nz0X0000001001000011) (by decide +kernel) pP5Nz0X00000010010000110 pP5Nz0X00000010010000111
private theorem pP5Nz0X000000100100001 : Done 16 5 xpP5Nz0X000000100100001 :=
  Done.join (x := xpP5Nz0X000000100100001) (by decide +kernel) pP5Nz0X0000001001000010 pP5Nz0X0000001001000011
private theorem pP5Nz0X00000010010000 : Done 16 5 xpP5Nz0X00000010010000 :=
  Done.join (x := xpP5Nz0X00000010010000) (by decide +kernel) pP5Nz0X000000100100000 pP5Nz0X000000100100001
private def xpP5Nz0X00000010010001 := xpP5Nz0X0000001001000.child true
private theorem pP5Nz0X00000010010001 : Done 16 5 xpP5Nz0X00000010010001 := ⟨by decide +kernel⟩
private theorem pP5Nz0X0000001001000 : Done 16 5 xpP5Nz0X0000001001000 :=
  Done.join (x := xpP5Nz0X0000001001000) (by decide +kernel) pP5Nz0X00000010010000 pP5Nz0X00000010010001
private def xpP5Nz0X0000001001001 := xpP5Nz0X000000100100.child true
private theorem pP5Nz0X0000001001001 : Done 16 5 xpP5Nz0X0000001001001 := ⟨by decide +kernel⟩
private theorem pP5Nz0X000000100100 : Done 16 5 xpP5Nz0X000000100100 :=
  Done.join (x := xpP5Nz0X000000100100) (by decide +kernel) pP5Nz0X0000001001000 pP5Nz0X0000001001001
private def xpP5Nz0X000000100101 := xpP5Nz0X00000010010.child true
private theorem pP5Nz0X000000100101 : Done 16 5 xpP5Nz0X000000100101 := ⟨by decide +kernel⟩
private theorem pP5Nz0X00000010010 : Done 16 5 xpP5Nz0X00000010010 :=
  Done.join (x := xpP5Nz0X00000010010) (by decide +kernel) pP5Nz0X000000100100 pP5Nz0X000000100101
private def xpP5Nz0X00000010011 := xpP5Nz0X0000001001.child true
private def xpP5Nz0X000000100110 := xpP5Nz0X00000010011.child false
private theorem pP5Nz0X000000100110 : Done 16 5 xpP5Nz0X000000100110 := ⟨by decide +kernel⟩
private def xpP5Nz0X000000100111 := xpP5Nz0X00000010011.child true
private theorem pP5Nz0X000000100111 : Done 16 5 xpP5Nz0X000000100111 := ⟨by decide +kernel⟩
private theorem pP5Nz0X00000010011 : Done 16 5 xpP5Nz0X00000010011 :=
  Done.join (x := xpP5Nz0X00000010011) (by decide +kernel) pP5Nz0X000000100110 pP5Nz0X000000100111
private theorem pP5Nz0X0000001001 : Done 16 5 xpP5Nz0X0000001001 :=
  Done.join (x := xpP5Nz0X0000001001) (by decide +kernel) pP5Nz0X00000010010 pP5Nz0X00000010011
private theorem pP5Nz0X000000100 : Done 16 5 xpP5Nz0X000000100 :=
  Done.join (x := xpP5Nz0X000000100) (by decide +kernel) pP5Nz0X0000001000 pP5Nz0X0000001001
private def xpP5Nz0X000000101 := xpP5Nz0X00000010.child true
private theorem pP5Nz0X000000101 : Done 16 5 xpP5Nz0X000000101 := ⟨by decide +kernel⟩
private theorem pP5Nz0X00000010 : Done 16 5 xpP5Nz0X00000010 :=
  Done.join (x := xpP5Nz0X00000010) (by decide +kernel) pP5Nz0X000000100 pP5Nz0X000000101
private def xpP5Nz0X00000011 := xpP5Nz0X0000001.child true
private def xpP5Nz0X000000110 := xpP5Nz0X00000011.child false
private theorem pP5Nz0X000000110 : Done 16 5 xpP5Nz0X000000110 := ⟨by decide +kernel⟩
private def xpP5Nz0X000000111 := xpP5Nz0X00000011.child true
private theorem pP5Nz0X000000111 : Done 16 5 xpP5Nz0X000000111 := ⟨by decide +kernel⟩
private theorem pP5Nz0X00000011 : Done 16 5 xpP5Nz0X00000011 :=
  Done.join (x := xpP5Nz0X00000011) (by decide +kernel) pP5Nz0X000000110 pP5Nz0X000000111
private theorem pP5Nz0X0000001 : Done 16 5 xpP5Nz0X0000001 :=
  Done.join (x := xpP5Nz0X0000001) (by decide +kernel) pP5Nz0X00000010 pP5Nz0X00000011
private theorem pP5Nz0X000000 : Done 16 5 xcheckJobP5NB00 :=
  Done.join (x := xcheckJobP5NB00) (by decide +kernel) pP5Nz0X0000000 pP5Nz0X0000001
private def xcheckJobP5NB01 := ((((((Job.root (roots false) 5 false ordinary0).child false).child false).child false).child false).child false).child true
private theorem pP5Nz0X000001 : Done 16 5 xcheckJobP5NB01 := ⟨by decide +kernel⟩
theorem checkJobP5NB0 : Done 16 5 ((((((Job.root (roots false) 5 false ordinary0).child false).child false).child false).child false).child false) :=
  Done.join (x := ((((((Job.root (roots false) 5 false ordinary0).child false).child false).child false).child false).child false)) (by decide +kernel) pP5Nz0X000000 pP5Nz0X000001

#print axioms FivePairs.ChartData.checkJobP5NB0

theorem checkJobP5NB1 : Done 16 5 ((((((Job.root (roots false) 5 false ordinary0).child false).child false).child false).child false).child true) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobP5NB1

theorem checkJobP5NB2 : Done 16 5 (((((Job.root (roots false) 5 false ordinary0).child false).child false).child false).child true) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobP5NB2

theorem checkJobP5NB3 : Done 16 5 ((((Job.root (roots false) 5 false ordinary0).child false).child false).child true) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobP5NB3

private def xcheckJobP5NB40 := (((Job.root (roots false) 5 false ordinary0).child false).child true).child false
private def xpP5Nz4X0100 := xcheckJobP5NB40.child false
private theorem pP5Nz4X0100 : Done 16 5 xpP5Nz4X0100 := ⟨by decide +kernel⟩
private def xpP5Nz4X0101 := xcheckJobP5NB40.child true
private def xpP5Nz4X01010 := xpP5Nz4X0101.child false
private def xpP5Nz4X010100 := xpP5Nz4X01010.child false
private def xpP5Nz4X0101000 := xpP5Nz4X010100.child false
private def xpP5Nz4X01010000 := xpP5Nz4X0101000.child false
private theorem pP5Nz4X01010000 : Done 16 5 xpP5Nz4X01010000 := ⟨by decide +kernel⟩
private def xpP5Nz4X01010001 := xpP5Nz4X0101000.child true
private theorem pP5Nz4X01010001 : Done 16 5 xpP5Nz4X01010001 := ⟨by decide +kernel⟩
private theorem pP5Nz4X0101000 : Done 16 5 xpP5Nz4X0101000 :=
  Done.join (x := xpP5Nz4X0101000) (by decide +kernel) pP5Nz4X01010000 pP5Nz4X01010001
private def xpP5Nz4X0101001 := xpP5Nz4X010100.child true
private theorem pP5Nz4X0101001 : Done 16 5 xpP5Nz4X0101001 := ⟨by decide +kernel⟩
private theorem pP5Nz4X010100 : Done 16 5 xpP5Nz4X010100 :=
  Done.join (x := xpP5Nz4X010100) (by decide +kernel) pP5Nz4X0101000 pP5Nz4X0101001
private def xpP5Nz4X010101 := xpP5Nz4X01010.child true
private theorem pP5Nz4X010101 : Done 16 5 xpP5Nz4X010101 := ⟨by decide +kernel⟩
private theorem pP5Nz4X01010 : Done 16 5 xpP5Nz4X01010 :=
  Done.join (x := xpP5Nz4X01010) (by decide +kernel) pP5Nz4X010100 pP5Nz4X010101
private def xpP5Nz4X01011 := xpP5Nz4X0101.child true
private theorem pP5Nz4X01011 : Done 16 5 xpP5Nz4X01011 := ⟨by decide +kernel⟩
private theorem pP5Nz4X0101 : Done 16 5 xpP5Nz4X0101 :=
  Done.join (x := xpP5Nz4X0101) (by decide +kernel) pP5Nz4X01010 pP5Nz4X01011
private theorem pP5Nz4X010 : Done 16 5 xcheckJobP5NB40 :=
  Done.join (x := xcheckJobP5NB40) (by decide +kernel) pP5Nz4X0100 pP5Nz4X0101
private def xcheckJobP5NB41 := (((Job.root (roots false) 5 false ordinary0).child false).child true).child true
private theorem pP5Nz4X011 : Done 16 5 xcheckJobP5NB41 := ⟨by decide +kernel⟩
theorem checkJobP5NB4 : Done 16 5 (((Job.root (roots false) 5 false ordinary0).child false).child true) :=
  Done.join (x := (((Job.root (roots false) 5 false ordinary0).child false).child true)) (by decide +kernel) pP5Nz4X010 pP5Nz4X011

#print axioms FivePairs.ChartData.checkJobP5NB4

end FivePairs.ChartData
