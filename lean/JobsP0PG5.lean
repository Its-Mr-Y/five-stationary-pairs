module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP0PB140 := (((((((Job.root (roots false) 0 true ordinary0).child false).child true).child false).child true).child false).child true).child false
private def xpP0Pz14X01010100 := xcheckJobP0PB140.child false
private def xpP0Pz14X010101000 := xpP0Pz14X01010100.child false
private theorem pP0Pz14X010101000 : Done 16 0 xpP0Pz14X010101000 := ⟨by decide +kernel⟩
private def xpP0Pz14X010101001 := xpP0Pz14X01010100.child true
private theorem pP0Pz14X010101001 : Done 16 0 xpP0Pz14X010101001 := ⟨by decide +kernel⟩
private theorem pP0Pz14X01010100 : Done 16 0 xpP0Pz14X01010100 :=
  Done.join (x := xpP0Pz14X01010100) (by decide +kernel) pP0Pz14X010101000 pP0Pz14X010101001
private def xpP0Pz14X01010101 := xcheckJobP0PB140.child true
private theorem pP0Pz14X01010101 : Done 16 0 xpP0Pz14X01010101 := ⟨by decide +kernel⟩
private theorem pP0Pz14X0101010 : Done 16 0 xcheckJobP0PB140 :=
  Done.join (x := xcheckJobP0PB140) (by decide +kernel) pP0Pz14X01010100 pP0Pz14X01010101
private def xcheckJobP0PB141 := (((((((Job.root (roots false) 0 true ordinary0).child false).child true).child false).child true).child false).child true).child true
private def xpP0Pz14X01010110 := xcheckJobP0PB141.child false
private def xpP0Pz14X010101100 := xpP0Pz14X01010110.child false
private theorem pP0Pz14X010101100 : Done 16 0 xpP0Pz14X010101100 := ⟨by decide +kernel⟩
private def xpP0Pz14X010101101 := xpP0Pz14X01010110.child true
private def xpP0Pz14X0101011010 := xpP0Pz14X010101101.child false
private theorem pP0Pz14X0101011010 : Done 16 0 xpP0Pz14X0101011010 := ⟨by decide +kernel⟩
private def xpP0Pz14X0101011011 := xpP0Pz14X010101101.child true
private theorem pP0Pz14X0101011011 : Done 16 0 xpP0Pz14X0101011011 := ⟨by decide +kernel⟩
private theorem pP0Pz14X010101101 : Done 16 0 xpP0Pz14X010101101 :=
  Done.join (x := xpP0Pz14X010101101) (by decide +kernel) pP0Pz14X0101011010 pP0Pz14X0101011011
private theorem pP0Pz14X01010110 : Done 16 0 xpP0Pz14X01010110 :=
  Done.join (x := xpP0Pz14X01010110) (by decide +kernel) pP0Pz14X010101100 pP0Pz14X010101101
private def xpP0Pz14X01010111 := xcheckJobP0PB141.child true
private def xpP0Pz14X010101110 := xpP0Pz14X01010111.child false
private def xpP0Pz14X0101011100 := xpP0Pz14X010101110.child false
private def xpP0Pz14X01010111000 := xpP0Pz14X0101011100.child false
private theorem pP0Pz14X01010111000 : Done 16 0 xpP0Pz14X01010111000 := ⟨by decide +kernel⟩
private def xpP0Pz14X01010111001 := xpP0Pz14X0101011100.child true
private theorem pP0Pz14X01010111001 : Done 16 0 xpP0Pz14X01010111001 := ⟨by decide +kernel⟩
private theorem pP0Pz14X0101011100 : Done 16 0 xpP0Pz14X0101011100 :=
  Done.join (x := xpP0Pz14X0101011100) (by decide +kernel) pP0Pz14X01010111000 pP0Pz14X01010111001
private def xpP0Pz14X0101011101 := xpP0Pz14X010101110.child true
private theorem pP0Pz14X0101011101 : Done 16 0 xpP0Pz14X0101011101 := ⟨by decide +kernel⟩
private theorem pP0Pz14X010101110 : Done 16 0 xpP0Pz14X010101110 :=
  Done.join (x := xpP0Pz14X010101110) (by decide +kernel) pP0Pz14X0101011100 pP0Pz14X0101011101
private def xpP0Pz14X010101111 := xpP0Pz14X01010111.child true
private def xpP0Pz14X0101011110 := xpP0Pz14X010101111.child false
private theorem pP0Pz14X0101011110 : Done 16 0 xpP0Pz14X0101011110 := ⟨by decide +kernel⟩
private def xpP0Pz14X0101011111 := xpP0Pz14X010101111.child true
private theorem pP0Pz14X0101011111 : Done 16 0 xpP0Pz14X0101011111 := ⟨by decide +kernel⟩
private theorem pP0Pz14X010101111 : Done 16 0 xpP0Pz14X010101111 :=
  Done.join (x := xpP0Pz14X010101111) (by decide +kernel) pP0Pz14X0101011110 pP0Pz14X0101011111
private theorem pP0Pz14X01010111 : Done 16 0 xpP0Pz14X01010111 :=
  Done.join (x := xpP0Pz14X01010111) (by decide +kernel) pP0Pz14X010101110 pP0Pz14X010101111
private theorem pP0Pz14X0101011 : Done 16 0 xcheckJobP0PB141 :=
  Done.join (x := xcheckJobP0PB141) (by decide +kernel) pP0Pz14X01010110 pP0Pz14X01010111
theorem checkJobP0PB14 : Done 16 0 (((((((Job.root (roots false) 0 true ordinary0).child false).child true).child false).child true).child false).child true) :=
  Done.join (x := (((((((Job.root (roots false) 0 true ordinary0).child false).child true).child false).child true).child false).child true)) (by decide +kernel) pP0Pz14X0101010 pP0Pz14X0101011

#print axioms FivePairs.ChartData.checkJobP0PB14

private def xcheckJobP0PB150 := ((((((Job.root (roots false) 0 true ordinary0).child false).child true).child false).child true).child true).child false
private def xpP0Pz15X0101100 := xcheckJobP0PB150.child false
private theorem pP0Pz15X0101100 : Done 16 0 xpP0Pz15X0101100 := ⟨by decide +kernel⟩
private def xpP0Pz15X0101101 := xcheckJobP0PB150.child true
private theorem pP0Pz15X0101101 : Done 16 0 xpP0Pz15X0101101 := ⟨by decide +kernel⟩
private theorem pP0Pz15X010110 : Done 16 0 xcheckJobP0PB150 :=
  Done.join (x := xcheckJobP0PB150) (by decide +kernel) pP0Pz15X0101100 pP0Pz15X0101101
private def xcheckJobP0PB151 := ((((((Job.root (roots false) 0 true ordinary0).child false).child true).child false).child true).child true).child true
private theorem pP0Pz15X010111 : Done 16 0 xcheckJobP0PB151 := ⟨by decide +kernel⟩
theorem checkJobP0PB15 : Done 16 0 ((((((Job.root (roots false) 0 true ordinary0).child false).child true).child false).child true).child true) :=
  Done.join (x := ((((((Job.root (roots false) 0 true ordinary0).child false).child true).child false).child true).child true)) (by decide +kernel) pP0Pz15X010110 pP0Pz15X010111

#print axioms FivePairs.ChartData.checkJobP0PB15

theorem checkJobP0PB16 : Done 16 0 ((((Job.root (roots false) 0 true ordinary0).child false).child true).child true) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobP0PB16

end FivePairs.ChartData
