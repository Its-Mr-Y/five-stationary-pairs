module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobM2NB20 := (((Job.root (roots true) 2 false ordinary1).child false).child true).child false
private def xpM2Nz2X0100 := xcheckJobM2NB20.child false
private def xpM2Nz2X01000 := xpM2Nz2X0100.child false
private theorem pM2Nz2X01000 : Done 16 2 xpM2Nz2X01000 := ⟨by decide +kernel⟩
private def xpM2Nz2X01001 := xpM2Nz2X0100.child true
private def xpM2Nz2X010010 := xpM2Nz2X01001.child false
private theorem pM2Nz2X010010 : Done 16 2 xpM2Nz2X010010 := ⟨by decide +kernel⟩
private def xpM2Nz2X010011 := xpM2Nz2X01001.child true
private def xpM2Nz2X0100110 := xpM2Nz2X010011.child false
private theorem pM2Nz2X0100110 : Done 16 2 xpM2Nz2X0100110 := ⟨by decide +kernel⟩
private def xpM2Nz2X0100111 := xpM2Nz2X010011.child true
private theorem pM2Nz2X0100111 : Done 16 2 xpM2Nz2X0100111 := ⟨by decide +kernel⟩
private theorem pM2Nz2X010011 : Done 16 2 xpM2Nz2X010011 :=
  Done.join (x := xpM2Nz2X010011) (by decide +kernel) pM2Nz2X0100110 pM2Nz2X0100111
private theorem pM2Nz2X01001 : Done 16 2 xpM2Nz2X01001 :=
  Done.join (x := xpM2Nz2X01001) (by decide +kernel) pM2Nz2X010010 pM2Nz2X010011
private theorem pM2Nz2X0100 : Done 16 2 xpM2Nz2X0100 :=
  Done.join (x := xpM2Nz2X0100) (by decide +kernel) pM2Nz2X01000 pM2Nz2X01001
private def xpM2Nz2X0101 := xcheckJobM2NB20.child true
private theorem pM2Nz2X0101 : Done 16 2 xpM2Nz2X0101 := ⟨by decide +kernel⟩
private theorem pM2Nz2X010 : Done 16 2 xcheckJobM2NB20 :=
  Done.join (x := xcheckJobM2NB20) (by decide +kernel) pM2Nz2X0100 pM2Nz2X0101
private def xcheckJobM2NB21 := (((Job.root (roots true) 2 false ordinary1).child false).child true).child true
private def xpM2Nz2X0110 := xcheckJobM2NB21.child false
private def xpM2Nz2X01100 := xpM2Nz2X0110.child false
private def xpM2Nz2X011000 := xpM2Nz2X01100.child false
private def xpM2Nz2X0110000 := xpM2Nz2X011000.child false
private def xpM2Nz2X01100000 := xpM2Nz2X0110000.child false
private theorem pM2Nz2X01100000 : Done 16 2 xpM2Nz2X01100000 := ⟨by decide +kernel⟩
private def xpM2Nz2X01100001 := xpM2Nz2X0110000.child true
private theorem pM2Nz2X01100001 : Done 16 2 xpM2Nz2X01100001 := ⟨by decide +kernel⟩
private theorem pM2Nz2X0110000 : Done 16 2 xpM2Nz2X0110000 :=
  Done.join (x := xpM2Nz2X0110000) (by decide +kernel) pM2Nz2X01100000 pM2Nz2X01100001
private def xpM2Nz2X0110001 := xpM2Nz2X011000.child true
private theorem pM2Nz2X0110001 : Done 16 2 xpM2Nz2X0110001 := ⟨by decide +kernel⟩
private theorem pM2Nz2X011000 : Done 16 2 xpM2Nz2X011000 :=
  Done.join (x := xpM2Nz2X011000) (by decide +kernel) pM2Nz2X0110000 pM2Nz2X0110001
private def xpM2Nz2X011001 := xpM2Nz2X01100.child true
private theorem pM2Nz2X011001 : Done 16 2 xpM2Nz2X011001 := ⟨by decide +kernel⟩
private theorem pM2Nz2X01100 : Done 16 2 xpM2Nz2X01100 :=
  Done.join (x := xpM2Nz2X01100) (by decide +kernel) pM2Nz2X011000 pM2Nz2X011001
private def xpM2Nz2X01101 := xpM2Nz2X0110.child true
private def xpM2Nz2X011010 := xpM2Nz2X01101.child false
private def xpM2Nz2X0110100 := xpM2Nz2X011010.child false
private theorem pM2Nz2X0110100 : Done 16 2 xpM2Nz2X0110100 := ⟨by decide +kernel⟩
private def xpM2Nz2X0110101 := xpM2Nz2X011010.child true
private def xpM2Nz2X01101010 := xpM2Nz2X0110101.child false
private def xpM2Nz2X011010100 := xpM2Nz2X01101010.child false
private theorem pM2Nz2X011010100 : Done 16 2 xpM2Nz2X011010100 := ⟨by decide +kernel⟩
private def xpM2Nz2X011010101 := xpM2Nz2X01101010.child true
private theorem pM2Nz2X011010101 : Done 16 2 xpM2Nz2X011010101 := ⟨by decide +kernel⟩
private theorem pM2Nz2X01101010 : Done 16 2 xpM2Nz2X01101010 :=
  Done.join (x := xpM2Nz2X01101010) (by decide +kernel) pM2Nz2X011010100 pM2Nz2X011010101
private def xpM2Nz2X01101011 := xpM2Nz2X0110101.child true
private theorem pM2Nz2X01101011 : Done 16 2 xpM2Nz2X01101011 := ⟨by decide +kernel⟩
private theorem pM2Nz2X0110101 : Done 16 2 xpM2Nz2X0110101 :=
  Done.join (x := xpM2Nz2X0110101) (by decide +kernel) pM2Nz2X01101010 pM2Nz2X01101011
private theorem pM2Nz2X011010 : Done 16 2 xpM2Nz2X011010 :=
  Done.join (x := xpM2Nz2X011010) (by decide +kernel) pM2Nz2X0110100 pM2Nz2X0110101
private def xpM2Nz2X011011 := xpM2Nz2X01101.child true
private theorem pM2Nz2X011011 : Done 16 2 xpM2Nz2X011011 := ⟨by decide +kernel⟩
private theorem pM2Nz2X01101 : Done 16 2 xpM2Nz2X01101 :=
  Done.join (x := xpM2Nz2X01101) (by decide +kernel) pM2Nz2X011010 pM2Nz2X011011
private theorem pM2Nz2X0110 : Done 16 2 xpM2Nz2X0110 :=
  Done.join (x := xpM2Nz2X0110) (by decide +kernel) pM2Nz2X01100 pM2Nz2X01101
private def xpM2Nz2X0111 := xcheckJobM2NB21.child true
private theorem pM2Nz2X0111 : Done 16 2 xpM2Nz2X0111 := ⟨by decide +kernel⟩
private theorem pM2Nz2X011 : Done 16 2 xcheckJobM2NB21 :=
  Done.join (x := xcheckJobM2NB21) (by decide +kernel) pM2Nz2X0110 pM2Nz2X0111
theorem checkJobM2NB2 : Done 16 2 (((Job.root (roots true) 2 false ordinary1).child false).child true) :=
  Done.join (x := (((Job.root (roots true) 2 false ordinary1).child false).child true)) (by decide +kernel) pM2Nz2X010 pM2Nz2X011

#print axioms FivePairs.ChartData.checkJobM2NB2

private def xcheckJobM2NB30 := (((Job.root (roots true) 2 false ordinary1).child true).child false).child false
private theorem pM2Nz3X100 : Done 16 2 xcheckJobM2NB30 := ⟨by decide +kernel⟩
private def xcheckJobM2NB31 := (((Job.root (roots true) 2 false ordinary1).child true).child false).child true
private def xpM2Nz3X1010 := xcheckJobM2NB31.child false
private def xpM2Nz3X10100 := xpM2Nz3X1010.child false
private def xpM2Nz3X101000 := xpM2Nz3X10100.child false
private theorem pM2Nz3X101000 : Done 16 2 xpM2Nz3X101000 := ⟨by decide +kernel⟩
private def xpM2Nz3X101001 := xpM2Nz3X10100.child true
private def xpM2Nz3X1010010 := xpM2Nz3X101001.child false
private theorem pM2Nz3X1010010 : Done 16 2 xpM2Nz3X1010010 := ⟨by decide +kernel⟩
private def xpM2Nz3X1010011 := xpM2Nz3X101001.child true
private theorem pM2Nz3X1010011 : Done 16 2 xpM2Nz3X1010011 := ⟨by decide +kernel⟩
private theorem pM2Nz3X101001 : Done 16 2 xpM2Nz3X101001 :=
  Done.join (x := xpM2Nz3X101001) (by decide +kernel) pM2Nz3X1010010 pM2Nz3X1010011
private theorem pM2Nz3X10100 : Done 16 2 xpM2Nz3X10100 :=
  Done.join (x := xpM2Nz3X10100) (by decide +kernel) pM2Nz3X101000 pM2Nz3X101001
private def xpM2Nz3X10101 := xpM2Nz3X1010.child true
private theorem pM2Nz3X10101 : Done 16 2 xpM2Nz3X10101 := ⟨by decide +kernel⟩
private theorem pM2Nz3X1010 : Done 16 2 xpM2Nz3X1010 :=
  Done.join (x := xpM2Nz3X1010) (by decide +kernel) pM2Nz3X10100 pM2Nz3X10101
private def xpM2Nz3X1011 := xcheckJobM2NB31.child true
private theorem pM2Nz3X1011 : Done 16 2 xpM2Nz3X1011 := ⟨by decide +kernel⟩
private theorem pM2Nz3X101 : Done 16 2 xcheckJobM2NB31 :=
  Done.join (x := xcheckJobM2NB31) (by decide +kernel) pM2Nz3X1010 pM2Nz3X1011
theorem checkJobM2NB3 : Done 16 2 (((Job.root (roots true) 2 false ordinary1).child true).child false) :=
  Done.join (x := (((Job.root (roots true) 2 false ordinary1).child true).child false)) (by decide +kernel) pM2Nz3X100 pM2Nz3X101

#print axioms FivePairs.ChartData.checkJobM2NB3

end FivePairs.ChartData
