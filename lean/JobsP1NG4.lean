module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP1NB70 := ((((((Job.root (roots false) 1 false ordinary0).child false).child false).child true).child false).child true).child false
private def xpP1Nz7X0010100 := xcheckJobP1NB70.child false
private def xpP1Nz7X00101000 := xpP1Nz7X0010100.child false
private def xpP1Nz7X001010000 := xpP1Nz7X00101000.child false
private def xpP1Nz7X0010100000 := xpP1Nz7X001010000.child false
private theorem pP1Nz7X0010100000 : Done 16 1 xpP1Nz7X0010100000 := ⟨by decide +kernel⟩
private def xpP1Nz7X0010100001 := xpP1Nz7X001010000.child true
private theorem pP1Nz7X0010100001 : Done 16 1 xpP1Nz7X0010100001 := ⟨by decide +kernel⟩
private theorem pP1Nz7X001010000 : Done 16 1 xpP1Nz7X001010000 :=
  Done.join (x := xpP1Nz7X001010000) (by decide +kernel) pP1Nz7X0010100000 pP1Nz7X0010100001
private def xpP1Nz7X001010001 := xpP1Nz7X00101000.child true
private theorem pP1Nz7X001010001 : Done 16 1 xpP1Nz7X001010001 := ⟨by decide +kernel⟩
private theorem pP1Nz7X00101000 : Done 16 1 xpP1Nz7X00101000 :=
  Done.join (x := xpP1Nz7X00101000) (by decide +kernel) pP1Nz7X001010000 pP1Nz7X001010001
private def xpP1Nz7X00101001 := xpP1Nz7X0010100.child true
private def xpP1Nz7X001010010 := xpP1Nz7X00101001.child false
private def xpP1Nz7X0010100100 := xpP1Nz7X001010010.child false
private def xpP1Nz7X00101001000 := xpP1Nz7X0010100100.child false
private theorem pP1Nz7X00101001000 : Done 16 1 xpP1Nz7X00101001000 := ⟨by decide +kernel⟩
private def xpP1Nz7X00101001001 := xpP1Nz7X0010100100.child true
private theorem pP1Nz7X00101001001 : Done 16 1 xpP1Nz7X00101001001 := ⟨by decide +kernel⟩
private theorem pP1Nz7X0010100100 : Done 16 1 xpP1Nz7X0010100100 :=
  Done.join (x := xpP1Nz7X0010100100) (by decide +kernel) pP1Nz7X00101001000 pP1Nz7X00101001001
private def xpP1Nz7X0010100101 := xpP1Nz7X001010010.child true
private theorem pP1Nz7X0010100101 : Done 16 1 xpP1Nz7X0010100101 := ⟨by decide +kernel⟩
private theorem pP1Nz7X001010010 : Done 16 1 xpP1Nz7X001010010 :=
  Done.join (x := xpP1Nz7X001010010) (by decide +kernel) pP1Nz7X0010100100 pP1Nz7X0010100101
private def xpP1Nz7X001010011 := xpP1Nz7X00101001.child true
private theorem pP1Nz7X001010011 : Done 16 1 xpP1Nz7X001010011 := ⟨by decide +kernel⟩
private theorem pP1Nz7X00101001 : Done 16 1 xpP1Nz7X00101001 :=
  Done.join (x := xpP1Nz7X00101001) (by decide +kernel) pP1Nz7X001010010 pP1Nz7X001010011
private theorem pP1Nz7X0010100 : Done 16 1 xpP1Nz7X0010100 :=
  Done.join (x := xpP1Nz7X0010100) (by decide +kernel) pP1Nz7X00101000 pP1Nz7X00101001
private def xpP1Nz7X0010101 := xcheckJobP1NB70.child true
private def xpP1Nz7X00101010 := xpP1Nz7X0010101.child false
private def xpP1Nz7X001010100 := xpP1Nz7X00101010.child false
private theorem pP1Nz7X001010100 : Done 16 1 xpP1Nz7X001010100 := ⟨by decide +kernel⟩
private def xpP1Nz7X001010101 := xpP1Nz7X00101010.child true
private theorem pP1Nz7X001010101 : Done 16 1 xpP1Nz7X001010101 := ⟨by decide +kernel⟩
private theorem pP1Nz7X00101010 : Done 16 1 xpP1Nz7X00101010 :=
  Done.join (x := xpP1Nz7X00101010) (by decide +kernel) pP1Nz7X001010100 pP1Nz7X001010101
private def xpP1Nz7X00101011 := xpP1Nz7X0010101.child true
private def xpP1Nz7X001010110 := xpP1Nz7X00101011.child false
private def xpP1Nz7X0010101100 := xpP1Nz7X001010110.child false
private theorem pP1Nz7X0010101100 : Done 16 1 xpP1Nz7X0010101100 := ⟨by decide +kernel⟩
private def xpP1Nz7X0010101101 := xpP1Nz7X001010110.child true
private theorem pP1Nz7X0010101101 : Done 16 1 xpP1Nz7X0010101101 := ⟨by decide +kernel⟩
private theorem pP1Nz7X001010110 : Done 16 1 xpP1Nz7X001010110 :=
  Done.join (x := xpP1Nz7X001010110) (by decide +kernel) pP1Nz7X0010101100 pP1Nz7X0010101101
private def xpP1Nz7X001010111 := xpP1Nz7X00101011.child true
private theorem pP1Nz7X001010111 : Done 16 1 xpP1Nz7X001010111 := ⟨by decide +kernel⟩
private theorem pP1Nz7X00101011 : Done 16 1 xpP1Nz7X00101011 :=
  Done.join (x := xpP1Nz7X00101011) (by decide +kernel) pP1Nz7X001010110 pP1Nz7X001010111
private theorem pP1Nz7X0010101 : Done 16 1 xpP1Nz7X0010101 :=
  Done.join (x := xpP1Nz7X0010101) (by decide +kernel) pP1Nz7X00101010 pP1Nz7X00101011
private theorem pP1Nz7X001010 : Done 16 1 xcheckJobP1NB70 :=
  Done.join (x := xcheckJobP1NB70) (by decide +kernel) pP1Nz7X0010100 pP1Nz7X0010101
private def xcheckJobP1NB71 := ((((((Job.root (roots false) 1 false ordinary0).child false).child false).child true).child false).child true).child true
private theorem pP1Nz7X001011 : Done 16 1 xcheckJobP1NB71 := ⟨by decide +kernel⟩
theorem checkJobP1NB7 : Done 16 1 ((((((Job.root (roots false) 1 false ordinary0).child false).child false).child true).child false).child true) :=
  Done.join (x := ((((((Job.root (roots false) 1 false ordinary0).child false).child false).child true).child false).child true)) (by decide +kernel) pP1Nz7X001010 pP1Nz7X001011

#print axioms FivePairs.ChartData.checkJobP1NB7

private def xcheckJobP1NB80 := (((((((Job.root (roots false) 1 false ordinary0).child false).child true).child false).child true).child false).child false).child false
private def xpP1Nz8X01010000 := xcheckJobP1NB80.child false
private def xpP1Nz8X010100000 := xpP1Nz8X01010000.child false
private def xpP1Nz8X0101000000 := xpP1Nz8X010100000.child false
private theorem pP1Nz8X0101000000 : Done 16 1 xpP1Nz8X0101000000 := ⟨by decide +kernel⟩
private def xpP1Nz8X0101000001 := xpP1Nz8X010100000.child true
private theorem pP1Nz8X0101000001 : Done 16 1 xpP1Nz8X0101000001 := ⟨by decide +kernel⟩
private theorem pP1Nz8X010100000 : Done 16 1 xpP1Nz8X010100000 :=
  Done.join (x := xpP1Nz8X010100000) (by decide +kernel) pP1Nz8X0101000000 pP1Nz8X0101000001
private def xpP1Nz8X010100001 := xpP1Nz8X01010000.child true
private def xpP1Nz8X0101000010 := xpP1Nz8X010100001.child false
private theorem pP1Nz8X0101000010 : Done 16 1 xpP1Nz8X0101000010 := ⟨by decide +kernel⟩
private def xpP1Nz8X0101000011 := xpP1Nz8X010100001.child true
private def xpP1Nz8X01010000110 := xpP1Nz8X0101000011.child false
private theorem pP1Nz8X01010000110 : Done 16 1 xpP1Nz8X01010000110 := ⟨by decide +kernel⟩
private def xpP1Nz8X01010000111 := xpP1Nz8X0101000011.child true
private theorem pP1Nz8X01010000111 : Done 16 1 xpP1Nz8X01010000111 := ⟨by decide +kernel⟩
private theorem pP1Nz8X0101000011 : Done 16 1 xpP1Nz8X0101000011 :=
  Done.join (x := xpP1Nz8X0101000011) (by decide +kernel) pP1Nz8X01010000110 pP1Nz8X01010000111
private theorem pP1Nz8X010100001 : Done 16 1 xpP1Nz8X010100001 :=
  Done.join (x := xpP1Nz8X010100001) (by decide +kernel) pP1Nz8X0101000010 pP1Nz8X0101000011
private theorem pP1Nz8X01010000 : Done 16 1 xpP1Nz8X01010000 :=
  Done.join (x := xpP1Nz8X01010000) (by decide +kernel) pP1Nz8X010100000 pP1Nz8X010100001
private def xpP1Nz8X01010001 := xcheckJobP1NB80.child true
private def xpP1Nz8X010100010 := xpP1Nz8X01010001.child false
private theorem pP1Nz8X010100010 : Done 16 1 xpP1Nz8X010100010 := ⟨by decide +kernel⟩
private def xpP1Nz8X010100011 := xpP1Nz8X01010001.child true
private def xpP1Nz8X0101000110 := xpP1Nz8X010100011.child false
private theorem pP1Nz8X0101000110 : Done 16 1 xpP1Nz8X0101000110 := ⟨by decide +kernel⟩
private def xpP1Nz8X0101000111 := xpP1Nz8X010100011.child true
private def xpP1Nz8X01010001110 := xpP1Nz8X0101000111.child false
private theorem pP1Nz8X01010001110 : Done 16 1 xpP1Nz8X01010001110 := ⟨by decide +kernel⟩
private def xpP1Nz8X01010001111 := xpP1Nz8X0101000111.child true
private theorem pP1Nz8X01010001111 : Done 16 1 xpP1Nz8X01010001111 := ⟨by decide +kernel⟩
private theorem pP1Nz8X0101000111 : Done 16 1 xpP1Nz8X0101000111 :=
  Done.join (x := xpP1Nz8X0101000111) (by decide +kernel) pP1Nz8X01010001110 pP1Nz8X01010001111
private theorem pP1Nz8X010100011 : Done 16 1 xpP1Nz8X010100011 :=
  Done.join (x := xpP1Nz8X010100011) (by decide +kernel) pP1Nz8X0101000110 pP1Nz8X0101000111
private theorem pP1Nz8X01010001 : Done 16 1 xpP1Nz8X01010001 :=
  Done.join (x := xpP1Nz8X01010001) (by decide +kernel) pP1Nz8X010100010 pP1Nz8X010100011
private theorem pP1Nz8X0101000 : Done 16 1 xcheckJobP1NB80 :=
  Done.join (x := xcheckJobP1NB80) (by decide +kernel) pP1Nz8X01010000 pP1Nz8X01010001
private def xcheckJobP1NB81 := (((((((Job.root (roots false) 1 false ordinary0).child false).child true).child false).child true).child false).child false).child true
private theorem pP1Nz8X0101001 : Done 16 1 xcheckJobP1NB81 := ⟨by decide +kernel⟩
theorem checkJobP1NB8 : Done 16 1 (((((((Job.root (roots false) 1 false ordinary0).child false).child true).child false).child true).child false).child false) :=
  Done.join (x := (((((((Job.root (roots false) 1 false ordinary0).child false).child true).child false).child true).child false).child false)) (by decide +kernel) pP1Nz8X0101000 pP1Nz8X0101001

#print axioms FivePairs.ChartData.checkJobP1NB8

end FivePairs.ChartData
