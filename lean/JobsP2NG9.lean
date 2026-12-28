module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP2NB220 := (((((((Job.root (roots false) 2 false ordinary0).child false).child true).child false).child true).child false).child true).child false
private def xpP2Nz22X01010100 := xcheckJobP2NB220.child false
private def xpP2Nz22X010101000 := xpP2Nz22X01010100.child false
private def xpP2Nz22X0101010000 := xpP2Nz22X010101000.child false
private theorem pP2Nz22X0101010000 : Done 16 2 xpP2Nz22X0101010000 := ⟨by decide +kernel⟩
private def xpP2Nz22X0101010001 := xpP2Nz22X010101000.child true
private theorem pP2Nz22X0101010001 : Done 16 2 xpP2Nz22X0101010001 := ⟨by decide +kernel⟩
private theorem pP2Nz22X010101000 : Done 16 2 xpP2Nz22X010101000 :=
  Done.join (x := xpP2Nz22X010101000) (by decide +kernel) pP2Nz22X0101010000 pP2Nz22X0101010001
private def xpP2Nz22X010101001 := xpP2Nz22X01010100.child true
private def xpP2Nz22X0101010010 := xpP2Nz22X010101001.child false
private theorem pP2Nz22X0101010010 : Done 16 2 xpP2Nz22X0101010010 := ⟨by decide +kernel⟩
private def xpP2Nz22X0101010011 := xpP2Nz22X010101001.child true
private theorem pP2Nz22X0101010011 : Done 16 2 xpP2Nz22X0101010011 := ⟨by decide +kernel⟩
private theorem pP2Nz22X010101001 : Done 16 2 xpP2Nz22X010101001 :=
  Done.join (x := xpP2Nz22X010101001) (by decide +kernel) pP2Nz22X0101010010 pP2Nz22X0101010011
private theorem pP2Nz22X01010100 : Done 16 2 xpP2Nz22X01010100 :=
  Done.join (x := xpP2Nz22X01010100) (by decide +kernel) pP2Nz22X010101000 pP2Nz22X010101001
private def xpP2Nz22X01010101 := xcheckJobP2NB220.child true
private def xpP2Nz22X010101010 := xpP2Nz22X01010101.child false
private def xpP2Nz22X0101010100 := xpP2Nz22X010101010.child false
private theorem pP2Nz22X0101010100 : Done 16 2 xpP2Nz22X0101010100 := ⟨by decide +kernel⟩
private def xpP2Nz22X0101010101 := xpP2Nz22X010101010.child true
private theorem pP2Nz22X0101010101 : Done 16 2 xpP2Nz22X0101010101 := ⟨by decide +kernel⟩
private theorem pP2Nz22X010101010 : Done 16 2 xpP2Nz22X010101010 :=
  Done.join (x := xpP2Nz22X010101010) (by decide +kernel) pP2Nz22X0101010100 pP2Nz22X0101010101
private def xpP2Nz22X010101011 := xpP2Nz22X01010101.child true
private def xpP2Nz22X0101010110 := xpP2Nz22X010101011.child false
private theorem pP2Nz22X0101010110 : Done 16 2 xpP2Nz22X0101010110 := ⟨by decide +kernel⟩
private def xpP2Nz22X0101010111 := xpP2Nz22X010101011.child true
private theorem pP2Nz22X0101010111 : Done 16 2 xpP2Nz22X0101010111 := ⟨by decide +kernel⟩
private theorem pP2Nz22X010101011 : Done 16 2 xpP2Nz22X010101011 :=
  Done.join (x := xpP2Nz22X010101011) (by decide +kernel) pP2Nz22X0101010110 pP2Nz22X0101010111
private theorem pP2Nz22X01010101 : Done 16 2 xpP2Nz22X01010101 :=
  Done.join (x := xpP2Nz22X01010101) (by decide +kernel) pP2Nz22X010101010 pP2Nz22X010101011
private theorem pP2Nz22X0101010 : Done 16 2 xcheckJobP2NB220 :=
  Done.join (x := xcheckJobP2NB220) (by decide +kernel) pP2Nz22X01010100 pP2Nz22X01010101
private def xcheckJobP2NB221 := (((((((Job.root (roots false) 2 false ordinary0).child false).child true).child false).child true).child false).child true).child true
private theorem pP2Nz22X0101011 : Done 16 2 xcheckJobP2NB221 := ⟨by decide +kernel⟩
theorem checkJobP2NB22 : Done 16 2 (((((((Job.root (roots false) 2 false ordinary0).child false).child true).child false).child true).child false).child true) :=
  Done.join (x := (((((((Job.root (roots false) 2 false ordinary0).child false).child true).child false).child true).child false).child true)) (by decide +kernel) pP2Nz22X0101010 pP2Nz22X0101011

#print axioms FivePairs.ChartData.checkJobP2NB22

private def xcheckJobP2NB230 := ((((((Job.root (roots false) 2 false ordinary0).child false).child true).child false).child true).child true).child false
private def xpP2Nz23X0101100 := xcheckJobP2NB230.child false
private theorem pP2Nz23X0101100 : Done 16 2 xpP2Nz23X0101100 := ⟨by decide +kernel⟩
private def xpP2Nz23X0101101 := xcheckJobP2NB230.child true
private theorem pP2Nz23X0101101 : Done 16 2 xpP2Nz23X0101101 := ⟨by decide +kernel⟩
private theorem pP2Nz23X010110 : Done 16 2 xcheckJobP2NB230 :=
  Done.join (x := xcheckJobP2NB230) (by decide +kernel) pP2Nz23X0101100 pP2Nz23X0101101
private def xcheckJobP2NB231 := ((((((Job.root (roots false) 2 false ordinary0).child false).child true).child false).child true).child true).child true
private def xpP2Nz23X0101110 := xcheckJobP2NB231.child false
private def xpP2Nz23X01011100 := xpP2Nz23X0101110.child false
private def xpP2Nz23X010111000 := xpP2Nz23X01011100.child false
private theorem pP2Nz23X010111000 : Done 16 2 xpP2Nz23X010111000 := ⟨by decide +kernel⟩
private def xpP2Nz23X010111001 := xpP2Nz23X01011100.child true
private theorem pP2Nz23X010111001 : Done 16 2 xpP2Nz23X010111001 := ⟨by decide +kernel⟩
private theorem pP2Nz23X01011100 : Done 16 2 xpP2Nz23X01011100 :=
  Done.join (x := xpP2Nz23X01011100) (by decide +kernel) pP2Nz23X010111000 pP2Nz23X010111001
private def xpP2Nz23X01011101 := xpP2Nz23X0101110.child true
private theorem pP2Nz23X01011101 : Done 16 2 xpP2Nz23X01011101 := ⟨by decide +kernel⟩
private theorem pP2Nz23X0101110 : Done 16 2 xpP2Nz23X0101110 :=
  Done.join (x := xpP2Nz23X0101110) (by decide +kernel) pP2Nz23X01011100 pP2Nz23X01011101
private def xpP2Nz23X0101111 := xcheckJobP2NB231.child true
private theorem pP2Nz23X0101111 : Done 16 2 xpP2Nz23X0101111 := ⟨by decide +kernel⟩
private theorem pP2Nz23X010111 : Done 16 2 xcheckJobP2NB231 :=
  Done.join (x := xcheckJobP2NB231) (by decide +kernel) pP2Nz23X0101110 pP2Nz23X0101111
theorem checkJobP2NB23 : Done 16 2 ((((((Job.root (roots false) 2 false ordinary0).child false).child true).child false).child true).child true) :=
  Done.join (x := ((((((Job.root (roots false) 2 false ordinary0).child false).child true).child false).child true).child true)) (by decide +kernel) pP2Nz23X010110 pP2Nz23X010111

#print axioms FivePairs.ChartData.checkJobP2NB23

theorem checkJobP2NB24 : Done 16 2 ((((Job.root (roots false) 2 false ordinary0).child false).child true).child true) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobP2NB24

end FivePairs.ChartData
