module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP6PB70 := (((((((((Job.root (roots false) 6 true ordinary0).child false).child false).child true).child false).child false).child true).child false).child true).child false
private def xpP6Pz7X0010010100 := xcheckJobP6PB70.child false
private theorem pP6Pz7X0010010100 : Done 16 6 xpP6Pz7X0010010100 := ⟨by decide +kernel⟩
private def xpP6Pz7X0010010101 := xcheckJobP6PB70.child true
private def xpP6Pz7X00100101010 := xpP6Pz7X0010010101.child false
private theorem pP6Pz7X00100101010 : Done 16 6 xpP6Pz7X00100101010 := ⟨by decide +kernel⟩
private def xpP6Pz7X00100101011 := xpP6Pz7X0010010101.child true
private theorem pP6Pz7X00100101011 : Done 16 6 xpP6Pz7X00100101011 := ⟨by decide +kernel⟩
private theorem pP6Pz7X0010010101 : Done 16 6 xpP6Pz7X0010010101 :=
  Done.join (x := xpP6Pz7X0010010101) (by decide +kernel) pP6Pz7X00100101010 pP6Pz7X00100101011
private theorem pP6Pz7X001001010 : Done 16 6 xcheckJobP6PB70 :=
  Done.join (x := xcheckJobP6PB70) (by decide +kernel) pP6Pz7X0010010100 pP6Pz7X0010010101
private def xcheckJobP6PB71 := (((((((((Job.root (roots false) 6 true ordinary0).child false).child false).child true).child false).child false).child true).child false).child true).child true
private def xpP6Pz7X0010010110 := xcheckJobP6PB71.child false
private def xpP6Pz7X00100101100 := xpP6Pz7X0010010110.child false
private def xpP6Pz7X001001011000 := xpP6Pz7X00100101100.child false
private theorem pP6Pz7X001001011000 : Done 16 6 xpP6Pz7X001001011000 := ⟨by decide +kernel⟩
private def xpP6Pz7X001001011001 := xpP6Pz7X00100101100.child true
private theorem pP6Pz7X001001011001 : Done 16 6 xpP6Pz7X001001011001 := ⟨by decide +kernel⟩
private theorem pP6Pz7X00100101100 : Done 16 6 xpP6Pz7X00100101100 :=
  Done.join (x := xpP6Pz7X00100101100) (by decide +kernel) pP6Pz7X001001011000 pP6Pz7X001001011001
private def xpP6Pz7X00100101101 := xpP6Pz7X0010010110.child true
private theorem pP6Pz7X00100101101 : Done 16 6 xpP6Pz7X00100101101 := ⟨by decide +kernel⟩
private theorem pP6Pz7X0010010110 : Done 16 6 xpP6Pz7X0010010110 :=
  Done.join (x := xpP6Pz7X0010010110) (by decide +kernel) pP6Pz7X00100101100 pP6Pz7X00100101101
private def xpP6Pz7X0010010111 := xcheckJobP6PB71.child true
private def xpP6Pz7X00100101110 := xpP6Pz7X0010010111.child false
private theorem pP6Pz7X00100101110 : Done 16 6 xpP6Pz7X00100101110 := ⟨by decide +kernel⟩
private def xpP6Pz7X00100101111 := xpP6Pz7X0010010111.child true
private theorem pP6Pz7X00100101111 : Done 16 6 xpP6Pz7X00100101111 := ⟨by decide +kernel⟩
private theorem pP6Pz7X0010010111 : Done 16 6 xpP6Pz7X0010010111 :=
  Done.join (x := xpP6Pz7X0010010111) (by decide +kernel) pP6Pz7X00100101110 pP6Pz7X00100101111
private theorem pP6Pz7X001001011 : Done 16 6 xcheckJobP6PB71 :=
  Done.join (x := xcheckJobP6PB71) (by decide +kernel) pP6Pz7X0010010110 pP6Pz7X0010010111
theorem checkJobP6PB7 : Done 16 6 (((((((((Job.root (roots false) 6 true ordinary0).child false).child false).child true).child false).child false).child true).child false).child true) :=
  Done.join (x := (((((((((Job.root (roots false) 6 true ordinary0).child false).child false).child true).child false).child false).child true).child false).child true)) (by decide +kernel) pP6Pz7X001001010 pP6Pz7X001001011

#print axioms FivePairs.ChartData.checkJobP6PB7

private def xcheckJobP6PB80 := ((((((((Job.root (roots false) 6 true ordinary0).child false).child false).child true).child false).child false).child true).child true).child false
private def xpP6Pz8X001001100 := xcheckJobP6PB80.child false
private def xpP6Pz8X0010011000 := xpP6Pz8X001001100.child false
private def xpP6Pz8X00100110000 := xpP6Pz8X0010011000.child false
private def xpP6Pz8X001001100000 := xpP6Pz8X00100110000.child false
private def xpP6Pz8X0010011000000 := xpP6Pz8X001001100000.child false
private theorem pP6Pz8X0010011000000 : Done 16 6 xpP6Pz8X0010011000000 := ⟨by decide +kernel⟩
private def xpP6Pz8X0010011000001 := xpP6Pz8X001001100000.child true
private theorem pP6Pz8X0010011000001 : Done 16 6 xpP6Pz8X0010011000001 := ⟨by decide +kernel⟩
private theorem pP6Pz8X001001100000 : Done 16 6 xpP6Pz8X001001100000 :=
  Done.join (x := xpP6Pz8X001001100000) (by decide +kernel) pP6Pz8X0010011000000 pP6Pz8X0010011000001
private def xpP6Pz8X001001100001 := xpP6Pz8X00100110000.child true
private theorem pP6Pz8X001001100001 : Done 16 6 xpP6Pz8X001001100001 := ⟨by decide +kernel⟩
private theorem pP6Pz8X00100110000 : Done 16 6 xpP6Pz8X00100110000 :=
  Done.join (x := xpP6Pz8X00100110000) (by decide +kernel) pP6Pz8X001001100000 pP6Pz8X001001100001
private def xpP6Pz8X00100110001 := xpP6Pz8X0010011000.child true
private theorem pP6Pz8X00100110001 : Done 16 6 xpP6Pz8X00100110001 := ⟨by decide +kernel⟩
private theorem pP6Pz8X0010011000 : Done 16 6 xpP6Pz8X0010011000 :=
  Done.join (x := xpP6Pz8X0010011000) (by decide +kernel) pP6Pz8X00100110000 pP6Pz8X00100110001
private def xpP6Pz8X0010011001 := xpP6Pz8X001001100.child true
private theorem pP6Pz8X0010011001 : Done 16 6 xpP6Pz8X0010011001 := ⟨by decide +kernel⟩
private theorem pP6Pz8X001001100 : Done 16 6 xpP6Pz8X001001100 :=
  Done.join (x := xpP6Pz8X001001100) (by decide +kernel) pP6Pz8X0010011000 pP6Pz8X0010011001
private def xpP6Pz8X001001101 := xcheckJobP6PB80.child true
private theorem pP6Pz8X001001101 : Done 16 6 xpP6Pz8X001001101 := ⟨by decide +kernel⟩
private theorem pP6Pz8X00100110 : Done 16 6 xcheckJobP6PB80 :=
  Done.join (x := xcheckJobP6PB80) (by decide +kernel) pP6Pz8X001001100 pP6Pz8X001001101
private def xcheckJobP6PB81 := ((((((((Job.root (roots false) 6 true ordinary0).child false).child false).child true).child false).child false).child true).child true).child true
private def xpP6Pz8X001001110 := xcheckJobP6PB81.child false
private theorem pP6Pz8X001001110 : Done 16 6 xpP6Pz8X001001110 := ⟨by decide +kernel⟩
private def xpP6Pz8X001001111 := xcheckJobP6PB81.child true
private theorem pP6Pz8X001001111 : Done 16 6 xpP6Pz8X001001111 := ⟨by decide +kernel⟩
private theorem pP6Pz8X00100111 : Done 16 6 xcheckJobP6PB81 :=
  Done.join (x := xcheckJobP6PB81) (by decide +kernel) pP6Pz8X001001110 pP6Pz8X001001111
theorem checkJobP6PB8 : Done 16 6 ((((((((Job.root (roots false) 6 true ordinary0).child false).child false).child true).child false).child false).child true).child true) :=
  Done.join (x := ((((((((Job.root (roots false) 6 true ordinary0).child false).child false).child true).child false).child false).child true).child true)) (by decide +kernel) pP6Pz8X00100110 pP6Pz8X00100111

#print axioms FivePairs.ChartData.checkJobP6PB8

end FivePairs.ChartData
