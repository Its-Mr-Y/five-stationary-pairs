module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP6NB70 := (((((((((Job.root (roots false) 6 false ordinary0).child false).child false).child true).child false).child false).child true).child false).child true).child false
private def xpP6Nz7X0010010100 := xcheckJobP6NB70.child false
private theorem pP6Nz7X0010010100 : Done 16 6 xpP6Nz7X0010010100 := ⟨by decide +kernel⟩
private def xpP6Nz7X0010010101 := xcheckJobP6NB70.child true
private def xpP6Nz7X00100101010 := xpP6Nz7X0010010101.child false
private theorem pP6Nz7X00100101010 : Done 16 6 xpP6Nz7X00100101010 := ⟨by decide +kernel⟩
private def xpP6Nz7X00100101011 := xpP6Nz7X0010010101.child true
private theorem pP6Nz7X00100101011 : Done 16 6 xpP6Nz7X00100101011 := ⟨by decide +kernel⟩
private theorem pP6Nz7X0010010101 : Done 16 6 xpP6Nz7X0010010101 :=
  Done.join (x := xpP6Nz7X0010010101) (by decide +kernel) pP6Nz7X00100101010 pP6Nz7X00100101011
private theorem pP6Nz7X001001010 : Done 16 6 xcheckJobP6NB70 :=
  Done.join (x := xcheckJobP6NB70) (by decide +kernel) pP6Nz7X0010010100 pP6Nz7X0010010101
private def xcheckJobP6NB71 := (((((((((Job.root (roots false) 6 false ordinary0).child false).child false).child true).child false).child false).child true).child false).child true).child true
private def xpP6Nz7X0010010110 := xcheckJobP6NB71.child false
private def xpP6Nz7X00100101100 := xpP6Nz7X0010010110.child false
private def xpP6Nz7X001001011000 := xpP6Nz7X00100101100.child false
private theorem pP6Nz7X001001011000 : Done 16 6 xpP6Nz7X001001011000 := ⟨by decide +kernel⟩
private def xpP6Nz7X001001011001 := xpP6Nz7X00100101100.child true
private def xpP6Nz7X0010010110010 := xpP6Nz7X001001011001.child false
private theorem pP6Nz7X0010010110010 : Done 16 6 xpP6Nz7X0010010110010 := ⟨by decide +kernel⟩
private def xpP6Nz7X0010010110011 := xpP6Nz7X001001011001.child true
private theorem pP6Nz7X0010010110011 : Done 16 6 xpP6Nz7X0010010110011 := ⟨by decide +kernel⟩
private theorem pP6Nz7X001001011001 : Done 16 6 xpP6Nz7X001001011001 :=
  Done.join (x := xpP6Nz7X001001011001) (by decide +kernel) pP6Nz7X0010010110010 pP6Nz7X0010010110011
private theorem pP6Nz7X00100101100 : Done 16 6 xpP6Nz7X00100101100 :=
  Done.join (x := xpP6Nz7X00100101100) (by decide +kernel) pP6Nz7X001001011000 pP6Nz7X001001011001
private def xpP6Nz7X00100101101 := xpP6Nz7X0010010110.child true
private def xpP6Nz7X001001011010 := xpP6Nz7X00100101101.child false
private theorem pP6Nz7X001001011010 : Done 16 6 xpP6Nz7X001001011010 := ⟨by decide +kernel⟩
private def xpP6Nz7X001001011011 := xpP6Nz7X00100101101.child true
private theorem pP6Nz7X001001011011 : Done 16 6 xpP6Nz7X001001011011 := ⟨by decide +kernel⟩
private theorem pP6Nz7X00100101101 : Done 16 6 xpP6Nz7X00100101101 :=
  Done.join (x := xpP6Nz7X00100101101) (by decide +kernel) pP6Nz7X001001011010 pP6Nz7X001001011011
private theorem pP6Nz7X0010010110 : Done 16 6 xpP6Nz7X0010010110 :=
  Done.join (x := xpP6Nz7X0010010110) (by decide +kernel) pP6Nz7X00100101100 pP6Nz7X00100101101
private def xpP6Nz7X0010010111 := xcheckJobP6NB71.child true
private def xpP6Nz7X00100101110 := xpP6Nz7X0010010111.child false
private theorem pP6Nz7X00100101110 : Done 16 6 xpP6Nz7X00100101110 := ⟨by decide +kernel⟩
private def xpP6Nz7X00100101111 := xpP6Nz7X0010010111.child true
private theorem pP6Nz7X00100101111 : Done 16 6 xpP6Nz7X00100101111 := ⟨by decide +kernel⟩
private theorem pP6Nz7X0010010111 : Done 16 6 xpP6Nz7X0010010111 :=
  Done.join (x := xpP6Nz7X0010010111) (by decide +kernel) pP6Nz7X00100101110 pP6Nz7X00100101111
private theorem pP6Nz7X001001011 : Done 16 6 xcheckJobP6NB71 :=
  Done.join (x := xcheckJobP6NB71) (by decide +kernel) pP6Nz7X0010010110 pP6Nz7X0010010111
theorem checkJobP6NB7 : Done 16 6 (((((((((Job.root (roots false) 6 false ordinary0).child false).child false).child true).child false).child false).child true).child false).child true) :=
  Done.join (x := (((((((((Job.root (roots false) 6 false ordinary0).child false).child false).child true).child false).child false).child true).child false).child true)) (by decide +kernel) pP6Nz7X001001010 pP6Nz7X001001011

#print axioms FivePairs.ChartData.checkJobP6NB7

private def xcheckJobP6NB80 := ((((((((Job.root (roots false) 6 false ordinary0).child false).child false).child true).child false).child false).child true).child true).child false
private def xpP6Nz8X001001100 := xcheckJobP6NB80.child false
private def xpP6Nz8X0010011000 := xpP6Nz8X001001100.child false
private def xpP6Nz8X00100110000 := xpP6Nz8X0010011000.child false
private def xpP6Nz8X001001100000 := xpP6Nz8X00100110000.child false
private def xpP6Nz8X0010011000000 := xpP6Nz8X001001100000.child false
private theorem pP6Nz8X0010011000000 : Done 16 6 xpP6Nz8X0010011000000 := ⟨by decide +kernel⟩
private def xpP6Nz8X0010011000001 := xpP6Nz8X001001100000.child true
private theorem pP6Nz8X0010011000001 : Done 16 6 xpP6Nz8X0010011000001 := ⟨by decide +kernel⟩
private theorem pP6Nz8X001001100000 : Done 16 6 xpP6Nz8X001001100000 :=
  Done.join (x := xpP6Nz8X001001100000) (by decide +kernel) pP6Nz8X0010011000000 pP6Nz8X0010011000001
private def xpP6Nz8X001001100001 := xpP6Nz8X00100110000.child true
private theorem pP6Nz8X001001100001 : Done 16 6 xpP6Nz8X001001100001 := ⟨by decide +kernel⟩
private theorem pP6Nz8X00100110000 : Done 16 6 xpP6Nz8X00100110000 :=
  Done.join (x := xpP6Nz8X00100110000) (by decide +kernel) pP6Nz8X001001100000 pP6Nz8X001001100001
private def xpP6Nz8X00100110001 := xpP6Nz8X0010011000.child true
private theorem pP6Nz8X00100110001 : Done 16 6 xpP6Nz8X00100110001 := ⟨by decide +kernel⟩
private theorem pP6Nz8X0010011000 : Done 16 6 xpP6Nz8X0010011000 :=
  Done.join (x := xpP6Nz8X0010011000) (by decide +kernel) pP6Nz8X00100110000 pP6Nz8X00100110001
private def xpP6Nz8X0010011001 := xpP6Nz8X001001100.child true
private theorem pP6Nz8X0010011001 : Done 16 6 xpP6Nz8X0010011001 := ⟨by decide +kernel⟩
private theorem pP6Nz8X001001100 : Done 16 6 xpP6Nz8X001001100 :=
  Done.join (x := xpP6Nz8X001001100) (by decide +kernel) pP6Nz8X0010011000 pP6Nz8X0010011001
private def xpP6Nz8X001001101 := xcheckJobP6NB80.child true
private theorem pP6Nz8X001001101 : Done 16 6 xpP6Nz8X001001101 := ⟨by decide +kernel⟩
private theorem pP6Nz8X00100110 : Done 16 6 xcheckJobP6NB80 :=
  Done.join (x := xcheckJobP6NB80) (by decide +kernel) pP6Nz8X001001100 pP6Nz8X001001101
private def xcheckJobP6NB81 := ((((((((Job.root (roots false) 6 false ordinary0).child false).child false).child true).child false).child false).child true).child true).child true
private def xpP6Nz8X001001110 := xcheckJobP6NB81.child false
private theorem pP6Nz8X001001110 : Done 16 6 xpP6Nz8X001001110 := ⟨by decide +kernel⟩
private def xpP6Nz8X001001111 := xcheckJobP6NB81.child true
private theorem pP6Nz8X001001111 : Done 16 6 xpP6Nz8X001001111 := ⟨by decide +kernel⟩
private theorem pP6Nz8X00100111 : Done 16 6 xcheckJobP6NB81 :=
  Done.join (x := xcheckJobP6NB81) (by decide +kernel) pP6Nz8X001001110 pP6Nz8X001001111
theorem checkJobP6NB8 : Done 16 6 ((((((((Job.root (roots false) 6 false ordinary0).child false).child false).child true).child false).child false).child true).child true) :=
  Done.join (x := ((((((((Job.root (roots false) 6 false ordinary0).child false).child false).child true).child false).child false).child true).child true)) (by decide +kernel) pP6Nz8X00100110 pP6Nz8X00100111

#print axioms FivePairs.ChartData.checkJobP6NB8

end FivePairs.ChartData
