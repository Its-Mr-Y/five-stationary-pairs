module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP1NB100 := ((((((Job.root (roots false) 1 false ordinary0).child false).child true).child false).child true).child true).child false
private def xpP1Nz10X0101100 := xcheckJobP1NB100.child false
private def xpP1Nz10X01011000 := xpP1Nz10X0101100.child false
private def xpP1Nz10X010110000 := xpP1Nz10X01011000.child false
private def xpP1Nz10X0101100000 := xpP1Nz10X010110000.child false
private theorem pP1Nz10X0101100000 : Done 16 1 xpP1Nz10X0101100000 := ⟨by decide +kernel⟩
private def xpP1Nz10X0101100001 := xpP1Nz10X010110000.child true
private def xpP1Nz10X01011000010 := xpP1Nz10X0101100001.child false
private theorem pP1Nz10X01011000010 : Done 16 1 xpP1Nz10X01011000010 := ⟨by decide +kernel⟩
private def xpP1Nz10X01011000011 := xpP1Nz10X0101100001.child true
private theorem pP1Nz10X01011000011 : Done 16 1 xpP1Nz10X01011000011 := ⟨by decide +kernel⟩
private theorem pP1Nz10X0101100001 : Done 16 1 xpP1Nz10X0101100001 :=
  Done.join (x := xpP1Nz10X0101100001) (by decide +kernel) pP1Nz10X01011000010 pP1Nz10X01011000011
private theorem pP1Nz10X010110000 : Done 16 1 xpP1Nz10X010110000 :=
  Done.join (x := xpP1Nz10X010110000) (by decide +kernel) pP1Nz10X0101100000 pP1Nz10X0101100001
private def xpP1Nz10X010110001 := xpP1Nz10X01011000.child true
private def xpP1Nz10X0101100010 := xpP1Nz10X010110001.child false
private theorem pP1Nz10X0101100010 : Done 16 1 xpP1Nz10X0101100010 := ⟨by decide +kernel⟩
private def xpP1Nz10X0101100011 := xpP1Nz10X010110001.child true
private theorem pP1Nz10X0101100011 : Done 16 1 xpP1Nz10X0101100011 := ⟨by decide +kernel⟩
private theorem pP1Nz10X010110001 : Done 16 1 xpP1Nz10X010110001 :=
  Done.join (x := xpP1Nz10X010110001) (by decide +kernel) pP1Nz10X0101100010 pP1Nz10X0101100011
private theorem pP1Nz10X01011000 : Done 16 1 xpP1Nz10X01011000 :=
  Done.join (x := xpP1Nz10X01011000) (by decide +kernel) pP1Nz10X010110000 pP1Nz10X010110001
private def xpP1Nz10X01011001 := xpP1Nz10X0101100.child true
private theorem pP1Nz10X01011001 : Done 16 1 xpP1Nz10X01011001 := ⟨by decide +kernel⟩
private theorem pP1Nz10X0101100 : Done 16 1 xpP1Nz10X0101100 :=
  Done.join (x := xpP1Nz10X0101100) (by decide +kernel) pP1Nz10X01011000 pP1Nz10X01011001
private def xpP1Nz10X0101101 := xcheckJobP1NB100.child true
private theorem pP1Nz10X0101101 : Done 16 1 xpP1Nz10X0101101 := ⟨by decide +kernel⟩
private theorem pP1Nz10X010110 : Done 16 1 xcheckJobP1NB100 :=
  Done.join (x := xcheckJobP1NB100) (by decide +kernel) pP1Nz10X0101100 pP1Nz10X0101101
private def xcheckJobP1NB101 := ((((((Job.root (roots false) 1 false ordinary0).child false).child true).child false).child true).child true).child true
private def xpP1Nz10X0101110 := xcheckJobP1NB101.child false
private def xpP1Nz10X01011100 := xpP1Nz10X0101110.child false
private def xpP1Nz10X010111000 := xpP1Nz10X01011100.child false
private def xpP1Nz10X0101110000 := xpP1Nz10X010111000.child false
private def xpP1Nz10X01011100000 := xpP1Nz10X0101110000.child false
private theorem pP1Nz10X01011100000 : Done 16 1 xpP1Nz10X01011100000 := ⟨by decide +kernel⟩
private def xpP1Nz10X01011100001 := xpP1Nz10X0101110000.child true
private theorem pP1Nz10X01011100001 : Done 16 1 xpP1Nz10X01011100001 := ⟨by decide +kernel⟩
private theorem pP1Nz10X0101110000 : Done 16 1 xpP1Nz10X0101110000 :=
  Done.join (x := xpP1Nz10X0101110000) (by decide +kernel) pP1Nz10X01011100000 pP1Nz10X01011100001
private def xpP1Nz10X0101110001 := xpP1Nz10X010111000.child true
private theorem pP1Nz10X0101110001 : Done 16 1 xpP1Nz10X0101110001 := ⟨by decide +kernel⟩
private theorem pP1Nz10X010111000 : Done 16 1 xpP1Nz10X010111000 :=
  Done.join (x := xpP1Nz10X010111000) (by decide +kernel) pP1Nz10X0101110000 pP1Nz10X0101110001
private def xpP1Nz10X010111001 := xpP1Nz10X01011100.child true
private def xpP1Nz10X0101110010 := xpP1Nz10X010111001.child false
private theorem pP1Nz10X0101110010 : Done 16 1 xpP1Nz10X0101110010 := ⟨by decide +kernel⟩
private def xpP1Nz10X0101110011 := xpP1Nz10X010111001.child true
private theorem pP1Nz10X0101110011 : Done 16 1 xpP1Nz10X0101110011 := ⟨by decide +kernel⟩
private theorem pP1Nz10X010111001 : Done 16 1 xpP1Nz10X010111001 :=
  Done.join (x := xpP1Nz10X010111001) (by decide +kernel) pP1Nz10X0101110010 pP1Nz10X0101110011
private theorem pP1Nz10X01011100 : Done 16 1 xpP1Nz10X01011100 :=
  Done.join (x := xpP1Nz10X01011100) (by decide +kernel) pP1Nz10X010111000 pP1Nz10X010111001
private def xpP1Nz10X01011101 := xpP1Nz10X0101110.child true
private theorem pP1Nz10X01011101 : Done 16 1 xpP1Nz10X01011101 := ⟨by decide +kernel⟩
private theorem pP1Nz10X0101110 : Done 16 1 xpP1Nz10X0101110 :=
  Done.join (x := xpP1Nz10X0101110) (by decide +kernel) pP1Nz10X01011100 pP1Nz10X01011101
private def xpP1Nz10X0101111 := xcheckJobP1NB101.child true
private theorem pP1Nz10X0101111 : Done 16 1 xpP1Nz10X0101111 := ⟨by decide +kernel⟩
private theorem pP1Nz10X010111 : Done 16 1 xcheckJobP1NB101 :=
  Done.join (x := xcheckJobP1NB101) (by decide +kernel) pP1Nz10X0101110 pP1Nz10X0101111
theorem checkJobP1NB10 : Done 16 1 ((((((Job.root (roots false) 1 false ordinary0).child false).child true).child false).child true).child true) :=
  Done.join (x := ((((((Job.root (roots false) 1 false ordinary0).child false).child true).child false).child true).child true)) (by decide +kernel) pP1Nz10X010110 pP1Nz10X010111

#print axioms FivePairs.ChartData.checkJobP1NB10

private def xcheckJobP1NB110 := ((((Job.root (roots false) 1 false ordinary0).child false).child true).child true).child false
private def xpP1Nz11X01100 := xcheckJobP1NB110.child false
private def xpP1Nz11X011000 := xpP1Nz11X01100.child false
private def xpP1Nz11X0110000 := xpP1Nz11X011000.child false
private def xpP1Nz11X01100000 := xpP1Nz11X0110000.child false
private def xpP1Nz11X011000000 := xpP1Nz11X01100000.child false
private def xpP1Nz11X0110000000 := xpP1Nz11X011000000.child false
private theorem pP1Nz11X0110000000 : Done 16 1 xpP1Nz11X0110000000 := ⟨by decide +kernel⟩
private def xpP1Nz11X0110000001 := xpP1Nz11X011000000.child true
private theorem pP1Nz11X0110000001 : Done 16 1 xpP1Nz11X0110000001 := ⟨by decide +kernel⟩
private theorem pP1Nz11X011000000 : Done 16 1 xpP1Nz11X011000000 :=
  Done.join (x := xpP1Nz11X011000000) (by decide +kernel) pP1Nz11X0110000000 pP1Nz11X0110000001
private def xpP1Nz11X011000001 := xpP1Nz11X01100000.child true
private theorem pP1Nz11X011000001 : Done 16 1 xpP1Nz11X011000001 := ⟨by decide +kernel⟩
private theorem pP1Nz11X01100000 : Done 16 1 xpP1Nz11X01100000 :=
  Done.join (x := xpP1Nz11X01100000) (by decide +kernel) pP1Nz11X011000000 pP1Nz11X011000001
private def xpP1Nz11X01100001 := xpP1Nz11X0110000.child true
private theorem pP1Nz11X01100001 : Done 16 1 xpP1Nz11X01100001 := ⟨by decide +kernel⟩
private theorem pP1Nz11X0110000 : Done 16 1 xpP1Nz11X0110000 :=
  Done.join (x := xpP1Nz11X0110000) (by decide +kernel) pP1Nz11X01100000 pP1Nz11X01100001
private def xpP1Nz11X0110001 := xpP1Nz11X011000.child true
private theorem pP1Nz11X0110001 : Done 16 1 xpP1Nz11X0110001 := ⟨by decide +kernel⟩
private theorem pP1Nz11X011000 : Done 16 1 xpP1Nz11X011000 :=
  Done.join (x := xpP1Nz11X011000) (by decide +kernel) pP1Nz11X0110000 pP1Nz11X0110001
private def xpP1Nz11X011001 := xpP1Nz11X01100.child true
private theorem pP1Nz11X011001 : Done 16 1 xpP1Nz11X011001 := ⟨by decide +kernel⟩
private theorem pP1Nz11X01100 : Done 16 1 xpP1Nz11X01100 :=
  Done.join (x := xpP1Nz11X01100) (by decide +kernel) pP1Nz11X011000 pP1Nz11X011001
private def xpP1Nz11X01101 := xcheckJobP1NB110.child true
private theorem pP1Nz11X01101 : Done 16 1 xpP1Nz11X01101 := ⟨by decide +kernel⟩
private theorem pP1Nz11X0110 : Done 16 1 xcheckJobP1NB110 :=
  Done.join (x := xcheckJobP1NB110) (by decide +kernel) pP1Nz11X01100 pP1Nz11X01101
private def xcheckJobP1NB111 := ((((Job.root (roots false) 1 false ordinary0).child false).child true).child true).child true
private theorem pP1Nz11X0111 : Done 16 1 xcheckJobP1NB111 := ⟨by decide +kernel⟩
theorem checkJobP1NB11 : Done 16 1 ((((Job.root (roots false) 1 false ordinary0).child false).child true).child true) :=
  Done.join (x := ((((Job.root (roots false) 1 false ordinary0).child false).child true).child true)) (by decide +kernel) pP1Nz11X0110 pP1Nz11X0111

#print axioms FivePairs.ChartData.checkJobP1NB11

end FivePairs.ChartData
