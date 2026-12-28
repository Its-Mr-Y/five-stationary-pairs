module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP1PB100 := ((((((Job.root (roots false) 1 true ordinary0).child false).child true).child false).child true).child true).child false
private def xpP1Pz10X0101100 := xcheckJobP1PB100.child false
private def xpP1Pz10X01011000 := xpP1Pz10X0101100.child false
private def xpP1Pz10X010110000 := xpP1Pz10X01011000.child false
private def xpP1Pz10X0101100000 := xpP1Pz10X010110000.child false
private theorem pP1Pz10X0101100000 : Done 16 1 xpP1Pz10X0101100000 := ⟨by decide +kernel⟩
private def xpP1Pz10X0101100001 := xpP1Pz10X010110000.child true
private def xpP1Pz10X01011000010 := xpP1Pz10X0101100001.child false
private theorem pP1Pz10X01011000010 : Done 16 1 xpP1Pz10X01011000010 := ⟨by decide +kernel⟩
private def xpP1Pz10X01011000011 := xpP1Pz10X0101100001.child true
private theorem pP1Pz10X01011000011 : Done 16 1 xpP1Pz10X01011000011 := ⟨by decide +kernel⟩
private theorem pP1Pz10X0101100001 : Done 16 1 xpP1Pz10X0101100001 :=
  Done.join (x := xpP1Pz10X0101100001) (by decide +kernel) pP1Pz10X01011000010 pP1Pz10X01011000011
private theorem pP1Pz10X010110000 : Done 16 1 xpP1Pz10X010110000 :=
  Done.join (x := xpP1Pz10X010110000) (by decide +kernel) pP1Pz10X0101100000 pP1Pz10X0101100001
private def xpP1Pz10X010110001 := xpP1Pz10X01011000.child true
private def xpP1Pz10X0101100010 := xpP1Pz10X010110001.child false
private theorem pP1Pz10X0101100010 : Done 16 1 xpP1Pz10X0101100010 := ⟨by decide +kernel⟩
private def xpP1Pz10X0101100011 := xpP1Pz10X010110001.child true
private theorem pP1Pz10X0101100011 : Done 16 1 xpP1Pz10X0101100011 := ⟨by decide +kernel⟩
private theorem pP1Pz10X010110001 : Done 16 1 xpP1Pz10X010110001 :=
  Done.join (x := xpP1Pz10X010110001) (by decide +kernel) pP1Pz10X0101100010 pP1Pz10X0101100011
private theorem pP1Pz10X01011000 : Done 16 1 xpP1Pz10X01011000 :=
  Done.join (x := xpP1Pz10X01011000) (by decide +kernel) pP1Pz10X010110000 pP1Pz10X010110001
private def xpP1Pz10X01011001 := xpP1Pz10X0101100.child true
private theorem pP1Pz10X01011001 : Done 16 1 xpP1Pz10X01011001 := ⟨by decide +kernel⟩
private theorem pP1Pz10X0101100 : Done 16 1 xpP1Pz10X0101100 :=
  Done.join (x := xpP1Pz10X0101100) (by decide +kernel) pP1Pz10X01011000 pP1Pz10X01011001
private def xpP1Pz10X0101101 := xcheckJobP1PB100.child true
private theorem pP1Pz10X0101101 : Done 16 1 xpP1Pz10X0101101 := ⟨by decide +kernel⟩
private theorem pP1Pz10X010110 : Done 16 1 xcheckJobP1PB100 :=
  Done.join (x := xcheckJobP1PB100) (by decide +kernel) pP1Pz10X0101100 pP1Pz10X0101101
private def xcheckJobP1PB101 := ((((((Job.root (roots false) 1 true ordinary0).child false).child true).child false).child true).child true).child true
private def xpP1Pz10X0101110 := xcheckJobP1PB101.child false
private def xpP1Pz10X01011100 := xpP1Pz10X0101110.child false
private def xpP1Pz10X010111000 := xpP1Pz10X01011100.child false
private def xpP1Pz10X0101110000 := xpP1Pz10X010111000.child false
private def xpP1Pz10X01011100000 := xpP1Pz10X0101110000.child false
private theorem pP1Pz10X01011100000 : Done 16 1 xpP1Pz10X01011100000 := ⟨by decide +kernel⟩
private def xpP1Pz10X01011100001 := xpP1Pz10X0101110000.child true
private theorem pP1Pz10X01011100001 : Done 16 1 xpP1Pz10X01011100001 := ⟨by decide +kernel⟩
private theorem pP1Pz10X0101110000 : Done 16 1 xpP1Pz10X0101110000 :=
  Done.join (x := xpP1Pz10X0101110000) (by decide +kernel) pP1Pz10X01011100000 pP1Pz10X01011100001
private def xpP1Pz10X0101110001 := xpP1Pz10X010111000.child true
private theorem pP1Pz10X0101110001 : Done 16 1 xpP1Pz10X0101110001 := ⟨by decide +kernel⟩
private theorem pP1Pz10X010111000 : Done 16 1 xpP1Pz10X010111000 :=
  Done.join (x := xpP1Pz10X010111000) (by decide +kernel) pP1Pz10X0101110000 pP1Pz10X0101110001
private def xpP1Pz10X010111001 := xpP1Pz10X01011100.child true
private def xpP1Pz10X0101110010 := xpP1Pz10X010111001.child false
private theorem pP1Pz10X0101110010 : Done 16 1 xpP1Pz10X0101110010 := ⟨by decide +kernel⟩
private def xpP1Pz10X0101110011 := xpP1Pz10X010111001.child true
private theorem pP1Pz10X0101110011 : Done 16 1 xpP1Pz10X0101110011 := ⟨by decide +kernel⟩
private theorem pP1Pz10X010111001 : Done 16 1 xpP1Pz10X010111001 :=
  Done.join (x := xpP1Pz10X010111001) (by decide +kernel) pP1Pz10X0101110010 pP1Pz10X0101110011
private theorem pP1Pz10X01011100 : Done 16 1 xpP1Pz10X01011100 :=
  Done.join (x := xpP1Pz10X01011100) (by decide +kernel) pP1Pz10X010111000 pP1Pz10X010111001
private def xpP1Pz10X01011101 := xpP1Pz10X0101110.child true
private theorem pP1Pz10X01011101 : Done 16 1 xpP1Pz10X01011101 := ⟨by decide +kernel⟩
private theorem pP1Pz10X0101110 : Done 16 1 xpP1Pz10X0101110 :=
  Done.join (x := xpP1Pz10X0101110) (by decide +kernel) pP1Pz10X01011100 pP1Pz10X01011101
private def xpP1Pz10X0101111 := xcheckJobP1PB101.child true
private theorem pP1Pz10X0101111 : Done 16 1 xpP1Pz10X0101111 := ⟨by decide +kernel⟩
private theorem pP1Pz10X010111 : Done 16 1 xcheckJobP1PB101 :=
  Done.join (x := xcheckJobP1PB101) (by decide +kernel) pP1Pz10X0101110 pP1Pz10X0101111
theorem checkJobP1PB10 : Done 16 1 ((((((Job.root (roots false) 1 true ordinary0).child false).child true).child false).child true).child true) :=
  Done.join (x := ((((((Job.root (roots false) 1 true ordinary0).child false).child true).child false).child true).child true)) (by decide +kernel) pP1Pz10X010110 pP1Pz10X010111

#print axioms FivePairs.ChartData.checkJobP1PB10

private def xcheckJobP1PB110 := ((((Job.root (roots false) 1 true ordinary0).child false).child true).child true).child false
private def xpP1Pz11X01100 := xcheckJobP1PB110.child false
private def xpP1Pz11X011000 := xpP1Pz11X01100.child false
private def xpP1Pz11X0110000 := xpP1Pz11X011000.child false
private def xpP1Pz11X01100000 := xpP1Pz11X0110000.child false
private def xpP1Pz11X011000000 := xpP1Pz11X01100000.child false
private def xpP1Pz11X0110000000 := xpP1Pz11X011000000.child false
private theorem pP1Pz11X0110000000 : Done 16 1 xpP1Pz11X0110000000 := ⟨by decide +kernel⟩
private def xpP1Pz11X0110000001 := xpP1Pz11X011000000.child true
private theorem pP1Pz11X0110000001 : Done 16 1 xpP1Pz11X0110000001 := ⟨by decide +kernel⟩
private theorem pP1Pz11X011000000 : Done 16 1 xpP1Pz11X011000000 :=
  Done.join (x := xpP1Pz11X011000000) (by decide +kernel) pP1Pz11X0110000000 pP1Pz11X0110000001
private def xpP1Pz11X011000001 := xpP1Pz11X01100000.child true
private theorem pP1Pz11X011000001 : Done 16 1 xpP1Pz11X011000001 := ⟨by decide +kernel⟩
private theorem pP1Pz11X01100000 : Done 16 1 xpP1Pz11X01100000 :=
  Done.join (x := xpP1Pz11X01100000) (by decide +kernel) pP1Pz11X011000000 pP1Pz11X011000001
private def xpP1Pz11X01100001 := xpP1Pz11X0110000.child true
private theorem pP1Pz11X01100001 : Done 16 1 xpP1Pz11X01100001 := ⟨by decide +kernel⟩
private theorem pP1Pz11X0110000 : Done 16 1 xpP1Pz11X0110000 :=
  Done.join (x := xpP1Pz11X0110000) (by decide +kernel) pP1Pz11X01100000 pP1Pz11X01100001
private def xpP1Pz11X0110001 := xpP1Pz11X011000.child true
private theorem pP1Pz11X0110001 : Done 16 1 xpP1Pz11X0110001 := ⟨by decide +kernel⟩
private theorem pP1Pz11X011000 : Done 16 1 xpP1Pz11X011000 :=
  Done.join (x := xpP1Pz11X011000) (by decide +kernel) pP1Pz11X0110000 pP1Pz11X0110001
private def xpP1Pz11X011001 := xpP1Pz11X01100.child true
private theorem pP1Pz11X011001 : Done 16 1 xpP1Pz11X011001 := ⟨by decide +kernel⟩
private theorem pP1Pz11X01100 : Done 16 1 xpP1Pz11X01100 :=
  Done.join (x := xpP1Pz11X01100) (by decide +kernel) pP1Pz11X011000 pP1Pz11X011001
private def xpP1Pz11X01101 := xcheckJobP1PB110.child true
private theorem pP1Pz11X01101 : Done 16 1 xpP1Pz11X01101 := ⟨by decide +kernel⟩
private theorem pP1Pz11X0110 : Done 16 1 xcheckJobP1PB110 :=
  Done.join (x := xcheckJobP1PB110) (by decide +kernel) pP1Pz11X01100 pP1Pz11X01101
private def xcheckJobP1PB111 := ((((Job.root (roots false) 1 true ordinary0).child false).child true).child true).child true
private theorem pP1Pz11X0111 : Done 16 1 xcheckJobP1PB111 := ⟨by decide +kernel⟩
theorem checkJobP1PB11 : Done 16 1 ((((Job.root (roots false) 1 true ordinary0).child false).child true).child true) :=
  Done.join (x := ((((Job.root (roots false) 1 true ordinary0).child false).child true).child true)) (by decide +kernel) pP1Pz11X0110 pP1Pz11X0111

#print axioms FivePairs.ChartData.checkJobP1PB11

end FivePairs.ChartData
