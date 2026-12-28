module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP1NB90 := (((((((Job.root (roots false) 1 false ordinary0).child false).child true).child false).child true).child false).child true).child false
private def xpP1Nz9X01010100 := xcheckJobP1NB90.child false
private def xpP1Nz9X010101000 := xpP1Nz9X01010100.child false
private def xpP1Nz9X0101010000 := xpP1Nz9X010101000.child false
private theorem pP1Nz9X0101010000 : Done 16 1 xpP1Nz9X0101010000 := ⟨by decide +kernel⟩
private def xpP1Nz9X0101010001 := xpP1Nz9X010101000.child true
private theorem pP1Nz9X0101010001 : Done 16 1 xpP1Nz9X0101010001 := ⟨by decide +kernel⟩
private theorem pP1Nz9X010101000 : Done 16 1 xpP1Nz9X010101000 :=
  Done.join (x := xpP1Nz9X010101000) (by decide +kernel) pP1Nz9X0101010000 pP1Nz9X0101010001
private def xpP1Nz9X010101001 := xpP1Nz9X01010100.child true
private theorem pP1Nz9X010101001 : Done 16 1 xpP1Nz9X010101001 := ⟨by decide +kernel⟩
private theorem pP1Nz9X01010100 : Done 16 1 xpP1Nz9X01010100 :=
  Done.join (x := xpP1Nz9X01010100) (by decide +kernel) pP1Nz9X010101000 pP1Nz9X010101001
private def xpP1Nz9X01010101 := xcheckJobP1NB90.child true
private def xpP1Nz9X010101010 := xpP1Nz9X01010101.child false
private def xpP1Nz9X0101010100 := xpP1Nz9X010101010.child false
private theorem pP1Nz9X0101010100 : Done 16 1 xpP1Nz9X0101010100 := ⟨by decide +kernel⟩
private def xpP1Nz9X0101010101 := xpP1Nz9X010101010.child true
private def xpP1Nz9X01010101010 := xpP1Nz9X0101010101.child false
private theorem pP1Nz9X01010101010 : Done 16 1 xpP1Nz9X01010101010 := ⟨by decide +kernel⟩
private def xpP1Nz9X01010101011 := xpP1Nz9X0101010101.child true
private theorem pP1Nz9X01010101011 : Done 16 1 xpP1Nz9X01010101011 := ⟨by decide +kernel⟩
private theorem pP1Nz9X0101010101 : Done 16 1 xpP1Nz9X0101010101 :=
  Done.join (x := xpP1Nz9X0101010101) (by decide +kernel) pP1Nz9X01010101010 pP1Nz9X01010101011
private theorem pP1Nz9X010101010 : Done 16 1 xpP1Nz9X010101010 :=
  Done.join (x := xpP1Nz9X010101010) (by decide +kernel) pP1Nz9X0101010100 pP1Nz9X0101010101
private def xpP1Nz9X010101011 := xpP1Nz9X01010101.child true
private def xpP1Nz9X0101010110 := xpP1Nz9X010101011.child false
private theorem pP1Nz9X0101010110 : Done 16 1 xpP1Nz9X0101010110 := ⟨by decide +kernel⟩
private def xpP1Nz9X0101010111 := xpP1Nz9X010101011.child true
private def xpP1Nz9X01010101110 := xpP1Nz9X0101010111.child false
private theorem pP1Nz9X01010101110 : Done 16 1 xpP1Nz9X01010101110 := ⟨by decide +kernel⟩
private def xpP1Nz9X01010101111 := xpP1Nz9X0101010111.child true
private def xpP1Nz9X010101011110 := xpP1Nz9X01010101111.child false
private def xpP1Nz9X0101010111100 := xpP1Nz9X010101011110.child false
private theorem pP1Nz9X0101010111100 : Done 16 1 xpP1Nz9X0101010111100 := ⟨by decide +kernel⟩
private def xpP1Nz9X0101010111101 := xpP1Nz9X010101011110.child true
private theorem pP1Nz9X0101010111101 : Done 16 1 xpP1Nz9X0101010111101 := ⟨by decide +kernel⟩
private theorem pP1Nz9X010101011110 : Done 16 1 xpP1Nz9X010101011110 :=
  Done.join (x := xpP1Nz9X010101011110) (by decide +kernel) pP1Nz9X0101010111100 pP1Nz9X0101010111101
private def xpP1Nz9X010101011111 := xpP1Nz9X01010101111.child true
private theorem pP1Nz9X010101011111 : Done 16 1 xpP1Nz9X010101011111 := ⟨by decide +kernel⟩
private theorem pP1Nz9X01010101111 : Done 16 1 xpP1Nz9X01010101111 :=
  Done.join (x := xpP1Nz9X01010101111) (by decide +kernel) pP1Nz9X010101011110 pP1Nz9X010101011111
private theorem pP1Nz9X0101010111 : Done 16 1 xpP1Nz9X0101010111 :=
  Done.join (x := xpP1Nz9X0101010111) (by decide +kernel) pP1Nz9X01010101110 pP1Nz9X01010101111
private theorem pP1Nz9X010101011 : Done 16 1 xpP1Nz9X010101011 :=
  Done.join (x := xpP1Nz9X010101011) (by decide +kernel) pP1Nz9X0101010110 pP1Nz9X0101010111
private theorem pP1Nz9X01010101 : Done 16 1 xpP1Nz9X01010101 :=
  Done.join (x := xpP1Nz9X01010101) (by decide +kernel) pP1Nz9X010101010 pP1Nz9X010101011
private theorem pP1Nz9X0101010 : Done 16 1 xcheckJobP1NB90 :=
  Done.join (x := xcheckJobP1NB90) (by decide +kernel) pP1Nz9X01010100 pP1Nz9X01010101
private def xcheckJobP1NB91 := (((((((Job.root (roots false) 1 false ordinary0).child false).child true).child false).child true).child false).child true).child true
private def xpP1Nz9X01010110 := xcheckJobP1NB91.child false
private def xpP1Nz9X010101100 := xpP1Nz9X01010110.child false
private theorem pP1Nz9X010101100 : Done 16 1 xpP1Nz9X010101100 := ⟨by decide +kernel⟩
private def xpP1Nz9X010101101 := xpP1Nz9X01010110.child true
private theorem pP1Nz9X010101101 : Done 16 1 xpP1Nz9X010101101 := ⟨by decide +kernel⟩
private theorem pP1Nz9X01010110 : Done 16 1 xpP1Nz9X01010110 :=
  Done.join (x := xpP1Nz9X01010110) (by decide +kernel) pP1Nz9X010101100 pP1Nz9X010101101
private def xpP1Nz9X01010111 := xcheckJobP1NB91.child true
private def xpP1Nz9X010101110 := xpP1Nz9X01010111.child false
private theorem pP1Nz9X010101110 : Done 16 1 xpP1Nz9X010101110 := ⟨by decide +kernel⟩
private def xpP1Nz9X010101111 := xpP1Nz9X01010111.child true
private theorem pP1Nz9X010101111 : Done 16 1 xpP1Nz9X010101111 := ⟨by decide +kernel⟩
private theorem pP1Nz9X01010111 : Done 16 1 xpP1Nz9X01010111 :=
  Done.join (x := xpP1Nz9X01010111) (by decide +kernel) pP1Nz9X010101110 pP1Nz9X010101111
private theorem pP1Nz9X0101011 : Done 16 1 xcheckJobP1NB91 :=
  Done.join (x := xcheckJobP1NB91) (by decide +kernel) pP1Nz9X01010110 pP1Nz9X01010111
theorem checkJobP1NB9 : Done 16 1 (((((((Job.root (roots false) 1 false ordinary0).child false).child true).child false).child true).child false).child true) :=
  Done.join (x := (((((((Job.root (roots false) 1 false ordinary0).child false).child true).child false).child true).child false).child true)) (by decide +kernel) pP1Nz9X0101010 pP1Nz9X0101011

#print axioms FivePairs.ChartData.checkJobP1NB9

end FivePairs.ChartData
