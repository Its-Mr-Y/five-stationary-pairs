module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP1PB70 := ((((((Job.root (roots false) 1 true ordinary0).child false).child false).child true).child false).child true).child false
private def xpP1Pz7X0010100 := xcheckJobP1PB70.child false
private def xpP1Pz7X00101000 := xpP1Pz7X0010100.child false
private def xpP1Pz7X001010000 := xpP1Pz7X00101000.child false
private theorem pP1Pz7X001010000 : Done 16 1 xpP1Pz7X001010000 := ⟨by decide +kernel⟩
private def xpP1Pz7X001010001 := xpP1Pz7X00101000.child true
private theorem pP1Pz7X001010001 : Done 16 1 xpP1Pz7X001010001 := ⟨by decide +kernel⟩
private theorem pP1Pz7X00101000 : Done 16 1 xpP1Pz7X00101000 :=
  Done.join (x := xpP1Pz7X00101000) (by decide +kernel) pP1Pz7X001010000 pP1Pz7X001010001
private def xpP1Pz7X00101001 := xpP1Pz7X0010100.child true
private def xpP1Pz7X001010010 := xpP1Pz7X00101001.child false
private def xpP1Pz7X0010100100 := xpP1Pz7X001010010.child false
private def xpP1Pz7X00101001000 := xpP1Pz7X0010100100.child false
private theorem pP1Pz7X00101001000 : Done 16 1 xpP1Pz7X00101001000 := ⟨by decide +kernel⟩
private def xpP1Pz7X00101001001 := xpP1Pz7X0010100100.child true
private theorem pP1Pz7X00101001001 : Done 16 1 xpP1Pz7X00101001001 := ⟨by decide +kernel⟩
private theorem pP1Pz7X0010100100 : Done 16 1 xpP1Pz7X0010100100 :=
  Done.join (x := xpP1Pz7X0010100100) (by decide +kernel) pP1Pz7X00101001000 pP1Pz7X00101001001
private def xpP1Pz7X0010100101 := xpP1Pz7X001010010.child true
private theorem pP1Pz7X0010100101 : Done 16 1 xpP1Pz7X0010100101 := ⟨by decide +kernel⟩
private theorem pP1Pz7X001010010 : Done 16 1 xpP1Pz7X001010010 :=
  Done.join (x := xpP1Pz7X001010010) (by decide +kernel) pP1Pz7X0010100100 pP1Pz7X0010100101
private def xpP1Pz7X001010011 := xpP1Pz7X00101001.child true
private theorem pP1Pz7X001010011 : Done 16 1 xpP1Pz7X001010011 := ⟨by decide +kernel⟩
private theorem pP1Pz7X00101001 : Done 16 1 xpP1Pz7X00101001 :=
  Done.join (x := xpP1Pz7X00101001) (by decide +kernel) pP1Pz7X001010010 pP1Pz7X001010011
private theorem pP1Pz7X0010100 : Done 16 1 xpP1Pz7X0010100 :=
  Done.join (x := xpP1Pz7X0010100) (by decide +kernel) pP1Pz7X00101000 pP1Pz7X00101001
private def xpP1Pz7X0010101 := xcheckJobP1PB70.child true
private def xpP1Pz7X00101010 := xpP1Pz7X0010101.child false
private def xpP1Pz7X001010100 := xpP1Pz7X00101010.child false
private theorem pP1Pz7X001010100 : Done 16 1 xpP1Pz7X001010100 := ⟨by decide +kernel⟩
private def xpP1Pz7X001010101 := xpP1Pz7X00101010.child true
private theorem pP1Pz7X001010101 : Done 16 1 xpP1Pz7X001010101 := ⟨by decide +kernel⟩
private theorem pP1Pz7X00101010 : Done 16 1 xpP1Pz7X00101010 :=
  Done.join (x := xpP1Pz7X00101010) (by decide +kernel) pP1Pz7X001010100 pP1Pz7X001010101
private def xpP1Pz7X00101011 := xpP1Pz7X0010101.child true
private theorem pP1Pz7X00101011 : Done 16 1 xpP1Pz7X00101011 := ⟨by decide +kernel⟩
private theorem pP1Pz7X0010101 : Done 16 1 xpP1Pz7X0010101 :=
  Done.join (x := xpP1Pz7X0010101) (by decide +kernel) pP1Pz7X00101010 pP1Pz7X00101011
private theorem pP1Pz7X001010 : Done 16 1 xcheckJobP1PB70 :=
  Done.join (x := xcheckJobP1PB70) (by decide +kernel) pP1Pz7X0010100 pP1Pz7X0010101
private def xcheckJobP1PB71 := ((((((Job.root (roots false) 1 true ordinary0).child false).child false).child true).child false).child true).child true
private theorem pP1Pz7X001011 : Done 16 1 xcheckJobP1PB71 := ⟨by decide +kernel⟩
theorem checkJobP1PB7 : Done 16 1 ((((((Job.root (roots false) 1 true ordinary0).child false).child false).child true).child false).child true) :=
  Done.join (x := ((((((Job.root (roots false) 1 true ordinary0).child false).child false).child true).child false).child true)) (by decide +kernel) pP1Pz7X001010 pP1Pz7X001011

#print axioms FivePairs.ChartData.checkJobP1PB7

private def xcheckJobP1PB80 := (((((((Job.root (roots false) 1 true ordinary0).child false).child true).child false).child true).child false).child false).child false
private def xpP1Pz8X01010000 := xcheckJobP1PB80.child false
private def xpP1Pz8X010100000 := xpP1Pz8X01010000.child false
private theorem pP1Pz8X010100000 : Done 16 1 xpP1Pz8X010100000 := ⟨by decide +kernel⟩
private def xpP1Pz8X010100001 := xpP1Pz8X01010000.child true
private def xpP1Pz8X0101000010 := xpP1Pz8X010100001.child false
private theorem pP1Pz8X0101000010 : Done 16 1 xpP1Pz8X0101000010 := ⟨by decide +kernel⟩
private def xpP1Pz8X0101000011 := xpP1Pz8X010100001.child true
private theorem pP1Pz8X0101000011 : Done 16 1 xpP1Pz8X0101000011 := ⟨by decide +kernel⟩
private theorem pP1Pz8X010100001 : Done 16 1 xpP1Pz8X010100001 :=
  Done.join (x := xpP1Pz8X010100001) (by decide +kernel) pP1Pz8X0101000010 pP1Pz8X0101000011
private theorem pP1Pz8X01010000 : Done 16 1 xpP1Pz8X01010000 :=
  Done.join (x := xpP1Pz8X01010000) (by decide +kernel) pP1Pz8X010100000 pP1Pz8X010100001
private def xpP1Pz8X01010001 := xcheckJobP1PB80.child true
private def xpP1Pz8X010100010 := xpP1Pz8X01010001.child false
private theorem pP1Pz8X010100010 : Done 16 1 xpP1Pz8X010100010 := ⟨by decide +kernel⟩
private def xpP1Pz8X010100011 := xpP1Pz8X01010001.child true
private def xpP1Pz8X0101000110 := xpP1Pz8X010100011.child false
private theorem pP1Pz8X0101000110 : Done 16 1 xpP1Pz8X0101000110 := ⟨by decide +kernel⟩
private def xpP1Pz8X0101000111 := xpP1Pz8X010100011.child true
private def xpP1Pz8X01010001110 := xpP1Pz8X0101000111.child false
private theorem pP1Pz8X01010001110 : Done 16 1 xpP1Pz8X01010001110 := ⟨by decide +kernel⟩
private def xpP1Pz8X01010001111 := xpP1Pz8X0101000111.child true
private theorem pP1Pz8X01010001111 : Done 16 1 xpP1Pz8X01010001111 := ⟨by decide +kernel⟩
private theorem pP1Pz8X0101000111 : Done 16 1 xpP1Pz8X0101000111 :=
  Done.join (x := xpP1Pz8X0101000111) (by decide +kernel) pP1Pz8X01010001110 pP1Pz8X01010001111
private theorem pP1Pz8X010100011 : Done 16 1 xpP1Pz8X010100011 :=
  Done.join (x := xpP1Pz8X010100011) (by decide +kernel) pP1Pz8X0101000110 pP1Pz8X0101000111
private theorem pP1Pz8X01010001 : Done 16 1 xpP1Pz8X01010001 :=
  Done.join (x := xpP1Pz8X01010001) (by decide +kernel) pP1Pz8X010100010 pP1Pz8X010100011
private theorem pP1Pz8X0101000 : Done 16 1 xcheckJobP1PB80 :=
  Done.join (x := xcheckJobP1PB80) (by decide +kernel) pP1Pz8X01010000 pP1Pz8X01010001
private def xcheckJobP1PB81 := (((((((Job.root (roots false) 1 true ordinary0).child false).child true).child false).child true).child false).child false).child true
private theorem pP1Pz8X0101001 : Done 16 1 xcheckJobP1PB81 := ⟨by decide +kernel⟩
theorem checkJobP1PB8 : Done 16 1 (((((((Job.root (roots false) 1 true ordinary0).child false).child true).child false).child true).child false).child false) :=
  Done.join (x := (((((((Job.root (roots false) 1 true ordinary0).child false).child true).child false).child true).child false).child false)) (by decide +kernel) pP1Pz8X0101000 pP1Pz8X0101001

#print axioms FivePairs.ChartData.checkJobP1PB8

end FivePairs.ChartData
