module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP6NB90 := ((((((Job.root (roots false) 6 false ordinary0).child false).child false).child true).child false).child true).child false
private theorem pP6Nz9X001010 : Done 16 6 xcheckJobP6NB90 := ⟨by decide +kernel⟩
private def xcheckJobP6NB91 := ((((((Job.root (roots false) 6 false ordinary0).child false).child false).child true).child false).child true).child true
private def xpP6Nz9X0010110 := xcheckJobP6NB91.child false
private def xpP6Nz9X00101100 := xpP6Nz9X0010110.child false
private def xpP6Nz9X001011000 := xpP6Nz9X00101100.child false
private def xpP6Nz9X0010110000 := xpP6Nz9X001011000.child false
private theorem pP6Nz9X0010110000 : Done 16 6 xpP6Nz9X0010110000 := ⟨by decide +kernel⟩
private def xpP6Nz9X0010110001 := xpP6Nz9X001011000.child true
private theorem pP6Nz9X0010110001 : Done 16 6 xpP6Nz9X0010110001 := ⟨by decide +kernel⟩
private theorem pP6Nz9X001011000 : Done 16 6 xpP6Nz9X001011000 :=
  Done.join (x := xpP6Nz9X001011000) (by decide +kernel) pP6Nz9X0010110000 pP6Nz9X0010110001
private def xpP6Nz9X001011001 := xpP6Nz9X00101100.child true
private theorem pP6Nz9X001011001 : Done 16 6 xpP6Nz9X001011001 := ⟨by decide +kernel⟩
private theorem pP6Nz9X00101100 : Done 16 6 xpP6Nz9X00101100 :=
  Done.join (x := xpP6Nz9X00101100) (by decide +kernel) pP6Nz9X001011000 pP6Nz9X001011001
private def xpP6Nz9X00101101 := xpP6Nz9X0010110.child true
private theorem pP6Nz9X00101101 : Done 16 6 xpP6Nz9X00101101 := ⟨by decide +kernel⟩
private theorem pP6Nz9X0010110 : Done 16 6 xpP6Nz9X0010110 :=
  Done.join (x := xpP6Nz9X0010110) (by decide +kernel) pP6Nz9X00101100 pP6Nz9X00101101
private def xpP6Nz9X0010111 := xcheckJobP6NB91.child true
private def xpP6Nz9X00101110 := xpP6Nz9X0010111.child false
private def xpP6Nz9X001011100 := xpP6Nz9X00101110.child false
private def xpP6Nz9X0010111000 := xpP6Nz9X001011100.child false
private theorem pP6Nz9X0010111000 : Done 16 6 xpP6Nz9X0010111000 := ⟨by decide +kernel⟩
private def xpP6Nz9X0010111001 := xpP6Nz9X001011100.child true
private theorem pP6Nz9X0010111001 : Done 16 6 xpP6Nz9X0010111001 := ⟨by decide +kernel⟩
private theorem pP6Nz9X001011100 : Done 16 6 xpP6Nz9X001011100 :=
  Done.join (x := xpP6Nz9X001011100) (by decide +kernel) pP6Nz9X0010111000 pP6Nz9X0010111001
private def xpP6Nz9X001011101 := xpP6Nz9X00101110.child true
private theorem pP6Nz9X001011101 : Done 16 6 xpP6Nz9X001011101 := ⟨by decide +kernel⟩
private theorem pP6Nz9X00101110 : Done 16 6 xpP6Nz9X00101110 :=
  Done.join (x := xpP6Nz9X00101110) (by decide +kernel) pP6Nz9X001011100 pP6Nz9X001011101
private def xpP6Nz9X00101111 := xpP6Nz9X0010111.child true
private theorem pP6Nz9X00101111 : Done 16 6 xpP6Nz9X00101111 := ⟨by decide +kernel⟩
private theorem pP6Nz9X0010111 : Done 16 6 xpP6Nz9X0010111 :=
  Done.join (x := xpP6Nz9X0010111) (by decide +kernel) pP6Nz9X00101110 pP6Nz9X00101111
private theorem pP6Nz9X001011 : Done 16 6 xcheckJobP6NB91 :=
  Done.join (x := xcheckJobP6NB91) (by decide +kernel) pP6Nz9X0010110 pP6Nz9X0010111
theorem checkJobP6NB9 : Done 16 6 ((((((Job.root (roots false) 6 false ordinary0).child false).child false).child true).child false).child true) :=
  Done.join (x := ((((((Job.root (roots false) 6 false ordinary0).child false).child false).child true).child false).child true)) (by decide +kernel) pP6Nz9X001010 pP6Nz9X001011

#print axioms FivePairs.ChartData.checkJobP6NB9

theorem checkJobP6NB10 : Done 16 6 (((((Job.root (roots false) 6 false ordinary0).child false).child false).child true).child true) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobP6NB10

private def xcheckJobP6NB110 := ((((Job.root (roots false) 6 false ordinary0).child false).child true).child false).child false
private theorem pP6Nz11X0100 : Done 16 6 xcheckJobP6NB110 := ⟨by decide +kernel⟩
private def xcheckJobP6NB111 := ((((Job.root (roots false) 6 false ordinary0).child false).child true).child false).child true
private def xpP6Nz11X01010 := xcheckJobP6NB111.child false
private def xpP6Nz11X010100 := xpP6Nz11X01010.child false
private theorem pP6Nz11X010100 : Done 16 6 xpP6Nz11X010100 := ⟨by decide +kernel⟩
private def xpP6Nz11X010101 := xpP6Nz11X01010.child true
private def xpP6Nz11X0101010 := xpP6Nz11X010101.child false
private theorem pP6Nz11X0101010 : Done 16 6 xpP6Nz11X0101010 := ⟨by decide +kernel⟩
private def xpP6Nz11X0101011 := xpP6Nz11X010101.child true
private def xpP6Nz11X01010110 := xpP6Nz11X0101011.child false
private theorem pP6Nz11X01010110 : Done 16 6 xpP6Nz11X01010110 := ⟨by decide +kernel⟩
private def xpP6Nz11X01010111 := xpP6Nz11X0101011.child true
private theorem pP6Nz11X01010111 : Done 16 6 xpP6Nz11X01010111 := ⟨by decide +kernel⟩
private theorem pP6Nz11X0101011 : Done 16 6 xpP6Nz11X0101011 :=
  Done.join (x := xpP6Nz11X0101011) (by decide +kernel) pP6Nz11X01010110 pP6Nz11X01010111
private theorem pP6Nz11X010101 : Done 16 6 xpP6Nz11X010101 :=
  Done.join (x := xpP6Nz11X010101) (by decide +kernel) pP6Nz11X0101010 pP6Nz11X0101011
private theorem pP6Nz11X01010 : Done 16 6 xpP6Nz11X01010 :=
  Done.join (x := xpP6Nz11X01010) (by decide +kernel) pP6Nz11X010100 pP6Nz11X010101
private def xpP6Nz11X01011 := xcheckJobP6NB111.child true
private theorem pP6Nz11X01011 : Done 16 6 xpP6Nz11X01011 := ⟨by decide +kernel⟩
private theorem pP6Nz11X0101 : Done 16 6 xcheckJobP6NB111 :=
  Done.join (x := xcheckJobP6NB111) (by decide +kernel) pP6Nz11X01010 pP6Nz11X01011
theorem checkJobP6NB11 : Done 16 6 ((((Job.root (roots false) 6 false ordinary0).child false).child true).child false) :=
  Done.join (x := ((((Job.root (roots false) 6 false ordinary0).child false).child true).child false)) (by decide +kernel) pP6Nz11X0100 pP6Nz11X0101

#print axioms FivePairs.ChartData.checkJobP6NB11

end FivePairs.ChartData
