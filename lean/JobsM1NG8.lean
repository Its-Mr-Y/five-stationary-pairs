module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobM1NB130 := ((((((Job.root (roots true) 1 false ordinary1).child false).child true).child false).child true).child false).child false
private theorem pM1Nz13X010100 : Done 16 1 xcheckJobM1NB130 := ⟨by decide +kernel⟩
private def xcheckJobM1NB131 := ((((((Job.root (roots true) 1 false ordinary1).child false).child true).child false).child true).child false).child true
private def xpM1Nz13X0101010 := xcheckJobM1NB131.child false
private def xpM1Nz13X01010100 := xpM1Nz13X0101010.child false
private theorem pM1Nz13X01010100 : Done 16 1 xpM1Nz13X01010100 := ⟨by decide +kernel⟩
private def xpM1Nz13X01010101 := xpM1Nz13X0101010.child true
private def xpM1Nz13X010101010 := xpM1Nz13X01010101.child false
private def xpM1Nz13X0101010100 := xpM1Nz13X010101010.child false
private theorem pM1Nz13X0101010100 : Done 16 1 xpM1Nz13X0101010100 := ⟨by decide +kernel⟩
private def xpM1Nz13X0101010101 := xpM1Nz13X010101010.child true
private theorem pM1Nz13X0101010101 : Done 16 1 xpM1Nz13X0101010101 := ⟨by decide +kernel⟩
private theorem pM1Nz13X010101010 : Done 16 1 xpM1Nz13X010101010 :=
  Done.join (x := xpM1Nz13X010101010) (by decide +kernel) pM1Nz13X0101010100 pM1Nz13X0101010101
private def xpM1Nz13X010101011 := xpM1Nz13X01010101.child true
private def xpM1Nz13X0101010110 := xpM1Nz13X010101011.child false
private theorem pM1Nz13X0101010110 : Done 16 1 xpM1Nz13X0101010110 := ⟨by decide +kernel⟩
private def xpM1Nz13X0101010111 := xpM1Nz13X010101011.child true
private theorem pM1Nz13X0101010111 : Done 16 1 xpM1Nz13X0101010111 := ⟨by decide +kernel⟩
private theorem pM1Nz13X010101011 : Done 16 1 xpM1Nz13X010101011 :=
  Done.join (x := xpM1Nz13X010101011) (by decide +kernel) pM1Nz13X0101010110 pM1Nz13X0101010111
private theorem pM1Nz13X01010101 : Done 16 1 xpM1Nz13X01010101 :=
  Done.join (x := xpM1Nz13X01010101) (by decide +kernel) pM1Nz13X010101010 pM1Nz13X010101011
private theorem pM1Nz13X0101010 : Done 16 1 xpM1Nz13X0101010 :=
  Done.join (x := xpM1Nz13X0101010) (by decide +kernel) pM1Nz13X01010100 pM1Nz13X01010101
private def xpM1Nz13X0101011 := xcheckJobM1NB131.child true
private theorem pM1Nz13X0101011 : Done 16 1 xpM1Nz13X0101011 := ⟨by decide +kernel⟩
private theorem pM1Nz13X010101 : Done 16 1 xcheckJobM1NB131 :=
  Done.join (x := xcheckJobM1NB131) (by decide +kernel) pM1Nz13X0101010 pM1Nz13X0101011
theorem checkJobM1NB13 : Done 16 1 ((((((Job.root (roots true) 1 false ordinary1).child false).child true).child false).child true).child false) :=
  Done.join (x := ((((((Job.root (roots true) 1 false ordinary1).child false).child true).child false).child true).child false)) (by decide +kernel) pM1Nz13X010100 pM1Nz13X010101

#print axioms FivePairs.ChartData.checkJobM1NB13

private def xcheckJobM1NB140 := ((((((Job.root (roots true) 1 false ordinary1).child false).child true).child false).child true).child true).child false
private def xpM1Nz14X0101100 := xcheckJobM1NB140.child false
private def xpM1Nz14X01011000 := xpM1Nz14X0101100.child false
private def xpM1Nz14X010110000 := xpM1Nz14X01011000.child false
private def xpM1Nz14X0101100000 := xpM1Nz14X010110000.child false
private theorem pM1Nz14X0101100000 : Done 16 1 xpM1Nz14X0101100000 := ⟨by decide +kernel⟩
private def xpM1Nz14X0101100001 := xpM1Nz14X010110000.child true
private theorem pM1Nz14X0101100001 : Done 16 1 xpM1Nz14X0101100001 := ⟨by decide +kernel⟩
private theorem pM1Nz14X010110000 : Done 16 1 xpM1Nz14X010110000 :=
  Done.join (x := xpM1Nz14X010110000) (by decide +kernel) pM1Nz14X0101100000 pM1Nz14X0101100001
private def xpM1Nz14X010110001 := xpM1Nz14X01011000.child true
private def xpM1Nz14X0101100010 := xpM1Nz14X010110001.child false
private theorem pM1Nz14X0101100010 : Done 16 1 xpM1Nz14X0101100010 := ⟨by decide +kernel⟩
private def xpM1Nz14X0101100011 := xpM1Nz14X010110001.child true
private theorem pM1Nz14X0101100011 : Done 16 1 xpM1Nz14X0101100011 := ⟨by decide +kernel⟩
private theorem pM1Nz14X010110001 : Done 16 1 xpM1Nz14X010110001 :=
  Done.join (x := xpM1Nz14X010110001) (by decide +kernel) pM1Nz14X0101100010 pM1Nz14X0101100011
private theorem pM1Nz14X01011000 : Done 16 1 xpM1Nz14X01011000 :=
  Done.join (x := xpM1Nz14X01011000) (by decide +kernel) pM1Nz14X010110000 pM1Nz14X010110001
private def xpM1Nz14X01011001 := xpM1Nz14X0101100.child true
private theorem pM1Nz14X01011001 : Done 16 1 xpM1Nz14X01011001 := ⟨by decide +kernel⟩
private theorem pM1Nz14X0101100 : Done 16 1 xpM1Nz14X0101100 :=
  Done.join (x := xpM1Nz14X0101100) (by decide +kernel) pM1Nz14X01011000 pM1Nz14X01011001
private def xpM1Nz14X0101101 := xcheckJobM1NB140.child true
private theorem pM1Nz14X0101101 : Done 16 1 xpM1Nz14X0101101 := ⟨by decide +kernel⟩
private theorem pM1Nz14X010110 : Done 16 1 xcheckJobM1NB140 :=
  Done.join (x := xcheckJobM1NB140) (by decide +kernel) pM1Nz14X0101100 pM1Nz14X0101101
private def xcheckJobM1NB141 := ((((((Job.root (roots true) 1 false ordinary1).child false).child true).child false).child true).child true).child true
private def xpM1Nz14X0101110 := xcheckJobM1NB141.child false
private def xpM1Nz14X01011100 := xpM1Nz14X0101110.child false
private def xpM1Nz14X010111000 := xpM1Nz14X01011100.child false
private def xpM1Nz14X0101110000 := xpM1Nz14X010111000.child false
private def xpM1Nz14X01011100000 := xpM1Nz14X0101110000.child false
private theorem pM1Nz14X01011100000 : Done 16 1 xpM1Nz14X01011100000 := ⟨by decide +kernel⟩
private def xpM1Nz14X01011100001 := xpM1Nz14X0101110000.child true
private theorem pM1Nz14X01011100001 : Done 16 1 xpM1Nz14X01011100001 := ⟨by decide +kernel⟩
private theorem pM1Nz14X0101110000 : Done 16 1 xpM1Nz14X0101110000 :=
  Done.join (x := xpM1Nz14X0101110000) (by decide +kernel) pM1Nz14X01011100000 pM1Nz14X01011100001
private def xpM1Nz14X0101110001 := xpM1Nz14X010111000.child true
private theorem pM1Nz14X0101110001 : Done 16 1 xpM1Nz14X0101110001 := ⟨by decide +kernel⟩
private theorem pM1Nz14X010111000 : Done 16 1 xpM1Nz14X010111000 :=
  Done.join (x := xpM1Nz14X010111000) (by decide +kernel) pM1Nz14X0101110000 pM1Nz14X0101110001
private def xpM1Nz14X010111001 := xpM1Nz14X01011100.child true
private def xpM1Nz14X0101110010 := xpM1Nz14X010111001.child false
private theorem pM1Nz14X0101110010 : Done 16 1 xpM1Nz14X0101110010 := ⟨by decide +kernel⟩
private def xpM1Nz14X0101110011 := xpM1Nz14X010111001.child true
private def xpM1Nz14X01011100110 := xpM1Nz14X0101110011.child false
private theorem pM1Nz14X01011100110 : Done 16 1 xpM1Nz14X01011100110 := ⟨by decide +kernel⟩
private def xpM1Nz14X01011100111 := xpM1Nz14X0101110011.child true
private theorem pM1Nz14X01011100111 : Done 16 1 xpM1Nz14X01011100111 := ⟨by decide +kernel⟩
private theorem pM1Nz14X0101110011 : Done 16 1 xpM1Nz14X0101110011 :=
  Done.join (x := xpM1Nz14X0101110011) (by decide +kernel) pM1Nz14X01011100110 pM1Nz14X01011100111
private theorem pM1Nz14X010111001 : Done 16 1 xpM1Nz14X010111001 :=
  Done.join (x := xpM1Nz14X010111001) (by decide +kernel) pM1Nz14X0101110010 pM1Nz14X0101110011
private theorem pM1Nz14X01011100 : Done 16 1 xpM1Nz14X01011100 :=
  Done.join (x := xpM1Nz14X01011100) (by decide +kernel) pM1Nz14X010111000 pM1Nz14X010111001
private def xpM1Nz14X01011101 := xpM1Nz14X0101110.child true
private theorem pM1Nz14X01011101 : Done 16 1 xpM1Nz14X01011101 := ⟨by decide +kernel⟩
private theorem pM1Nz14X0101110 : Done 16 1 xpM1Nz14X0101110 :=
  Done.join (x := xpM1Nz14X0101110) (by decide +kernel) pM1Nz14X01011100 pM1Nz14X01011101
private def xpM1Nz14X0101111 := xcheckJobM1NB141.child true
private theorem pM1Nz14X0101111 : Done 16 1 xpM1Nz14X0101111 := ⟨by decide +kernel⟩
private theorem pM1Nz14X010111 : Done 16 1 xcheckJobM1NB141 :=
  Done.join (x := xcheckJobM1NB141) (by decide +kernel) pM1Nz14X0101110 pM1Nz14X0101111
theorem checkJobM1NB14 : Done 16 1 ((((((Job.root (roots true) 1 false ordinary1).child false).child true).child false).child true).child true) :=
  Done.join (x := ((((((Job.root (roots true) 1 false ordinary1).child false).child true).child false).child true).child true)) (by decide +kernel) pM1Nz14X010110 pM1Nz14X010111

#print axioms FivePairs.ChartData.checkJobM1NB14

theorem checkJobM1NB15 : Done 16 1 ((((Job.root (roots true) 1 false ordinary1).child false).child true).child true) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobM1NB15

end FivePairs.ChartData
