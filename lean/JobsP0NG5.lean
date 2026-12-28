module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP0NB140 := (((((((Job.root (roots false) 0 false ordinary0).child false).child true).child false).child true).child false).child true).child false
private def xpP0Nz14X01010100 := xcheckJobP0NB140.child false
private def xpP0Nz14X010101000 := xpP0Nz14X01010100.child false
private def xpP0Nz14X0101010000 := xpP0Nz14X010101000.child false
private theorem pP0Nz14X0101010000 : Done 16 0 xpP0Nz14X0101010000 := ⟨by decide +kernel⟩
private def xpP0Nz14X0101010001 := xpP0Nz14X010101000.child true
private theorem pP0Nz14X0101010001 : Done 16 0 xpP0Nz14X0101010001 := ⟨by decide +kernel⟩
private theorem pP0Nz14X010101000 : Done 16 0 xpP0Nz14X010101000 :=
  Done.join (x := xpP0Nz14X010101000) (by decide +kernel) pP0Nz14X0101010000 pP0Nz14X0101010001
private def xpP0Nz14X010101001 := xpP0Nz14X01010100.child true
private theorem pP0Nz14X010101001 : Done 16 0 xpP0Nz14X010101001 := ⟨by decide +kernel⟩
private theorem pP0Nz14X01010100 : Done 16 0 xpP0Nz14X01010100 :=
  Done.join (x := xpP0Nz14X01010100) (by decide +kernel) pP0Nz14X010101000 pP0Nz14X010101001
private def xpP0Nz14X01010101 := xcheckJobP0NB140.child true
private theorem pP0Nz14X01010101 : Done 16 0 xpP0Nz14X01010101 := ⟨by decide +kernel⟩
private theorem pP0Nz14X0101010 : Done 16 0 xcheckJobP0NB140 :=
  Done.join (x := xcheckJobP0NB140) (by decide +kernel) pP0Nz14X01010100 pP0Nz14X01010101
private def xcheckJobP0NB141 := (((((((Job.root (roots false) 0 false ordinary0).child false).child true).child false).child true).child false).child true).child true
private def xpP0Nz14X01010110 := xcheckJobP0NB141.child false
private def xpP0Nz14X010101100 := xpP0Nz14X01010110.child false
private theorem pP0Nz14X010101100 : Done 16 0 xpP0Nz14X010101100 := ⟨by decide +kernel⟩
private def xpP0Nz14X010101101 := xpP0Nz14X01010110.child true
private def xpP0Nz14X0101011010 := xpP0Nz14X010101101.child false
private theorem pP0Nz14X0101011010 : Done 16 0 xpP0Nz14X0101011010 := ⟨by decide +kernel⟩
private def xpP0Nz14X0101011011 := xpP0Nz14X010101101.child true
private theorem pP0Nz14X0101011011 : Done 16 0 xpP0Nz14X0101011011 := ⟨by decide +kernel⟩
private theorem pP0Nz14X010101101 : Done 16 0 xpP0Nz14X010101101 :=
  Done.join (x := xpP0Nz14X010101101) (by decide +kernel) pP0Nz14X0101011010 pP0Nz14X0101011011
private theorem pP0Nz14X01010110 : Done 16 0 xpP0Nz14X01010110 :=
  Done.join (x := xpP0Nz14X01010110) (by decide +kernel) pP0Nz14X010101100 pP0Nz14X010101101
private def xpP0Nz14X01010111 := xcheckJobP0NB141.child true
private def xpP0Nz14X010101110 := xpP0Nz14X01010111.child false
private def xpP0Nz14X0101011100 := xpP0Nz14X010101110.child false
private def xpP0Nz14X01010111000 := xpP0Nz14X0101011100.child false
private theorem pP0Nz14X01010111000 : Done 16 0 xpP0Nz14X01010111000 := ⟨by decide +kernel⟩
private def xpP0Nz14X01010111001 := xpP0Nz14X0101011100.child true
private theorem pP0Nz14X01010111001 : Done 16 0 xpP0Nz14X01010111001 := ⟨by decide +kernel⟩
private theorem pP0Nz14X0101011100 : Done 16 0 xpP0Nz14X0101011100 :=
  Done.join (x := xpP0Nz14X0101011100) (by decide +kernel) pP0Nz14X01010111000 pP0Nz14X01010111001
private def xpP0Nz14X0101011101 := xpP0Nz14X010101110.child true
private theorem pP0Nz14X0101011101 : Done 16 0 xpP0Nz14X0101011101 := ⟨by decide +kernel⟩
private theorem pP0Nz14X010101110 : Done 16 0 xpP0Nz14X010101110 :=
  Done.join (x := xpP0Nz14X010101110) (by decide +kernel) pP0Nz14X0101011100 pP0Nz14X0101011101
private def xpP0Nz14X010101111 := xpP0Nz14X01010111.child true
private def xpP0Nz14X0101011110 := xpP0Nz14X010101111.child false
private theorem pP0Nz14X0101011110 : Done 16 0 xpP0Nz14X0101011110 := ⟨by decide +kernel⟩
private def xpP0Nz14X0101011111 := xpP0Nz14X010101111.child true
private theorem pP0Nz14X0101011111 : Done 16 0 xpP0Nz14X0101011111 := ⟨by decide +kernel⟩
private theorem pP0Nz14X010101111 : Done 16 0 xpP0Nz14X010101111 :=
  Done.join (x := xpP0Nz14X010101111) (by decide +kernel) pP0Nz14X0101011110 pP0Nz14X0101011111
private theorem pP0Nz14X01010111 : Done 16 0 xpP0Nz14X01010111 :=
  Done.join (x := xpP0Nz14X01010111) (by decide +kernel) pP0Nz14X010101110 pP0Nz14X010101111
private theorem pP0Nz14X0101011 : Done 16 0 xcheckJobP0NB141 :=
  Done.join (x := xcheckJobP0NB141) (by decide +kernel) pP0Nz14X01010110 pP0Nz14X01010111
theorem checkJobP0NB14 : Done 16 0 (((((((Job.root (roots false) 0 false ordinary0).child false).child true).child false).child true).child false).child true) :=
  Done.join (x := (((((((Job.root (roots false) 0 false ordinary0).child false).child true).child false).child true).child false).child true)) (by decide +kernel) pP0Nz14X0101010 pP0Nz14X0101011

#print axioms FivePairs.ChartData.checkJobP0NB14

private def xcheckJobP0NB150 := ((((((Job.root (roots false) 0 false ordinary0).child false).child true).child false).child true).child true).child false
private def xpP0Nz15X0101100 := xcheckJobP0NB150.child false
private theorem pP0Nz15X0101100 : Done 16 0 xpP0Nz15X0101100 := ⟨by decide +kernel⟩
private def xpP0Nz15X0101101 := xcheckJobP0NB150.child true
private theorem pP0Nz15X0101101 : Done 16 0 xpP0Nz15X0101101 := ⟨by decide +kernel⟩
private theorem pP0Nz15X010110 : Done 16 0 xcheckJobP0NB150 :=
  Done.join (x := xcheckJobP0NB150) (by decide +kernel) pP0Nz15X0101100 pP0Nz15X0101101
private def xcheckJobP0NB151 := ((((((Job.root (roots false) 0 false ordinary0).child false).child true).child false).child true).child true).child true
private theorem pP0Nz15X010111 : Done 16 0 xcheckJobP0NB151 := ⟨by decide +kernel⟩
theorem checkJobP0NB15 : Done 16 0 ((((((Job.root (roots false) 0 false ordinary0).child false).child true).child false).child true).child true) :=
  Done.join (x := ((((((Job.root (roots false) 0 false ordinary0).child false).child true).child false).child true).child true)) (by decide +kernel) pP0Nz15X010110 pP0Nz15X010111

#print axioms FivePairs.ChartData.checkJobP0NB15

theorem checkJobP0NB16 : Done 16 0 ((((Job.root (roots false) 0 false ordinary0).child false).child true).child true) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobP0NB16

end FivePairs.ChartData
