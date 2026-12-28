module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP2NB160 := (((((((((Job.root (roots false) 2 false ordinary0).child false).child false).child true).child false).child false).child true).child false).child false).child false
private def xpP2Nz16X0010010000 := xcheckJobP2NB160.child false
private def xpP2Nz16X00100100000 := xpP2Nz16X0010010000.child false
private def xpP2Nz16X001001000000 := xpP2Nz16X00100100000.child false
private theorem pP2Nz16X001001000000 : Done 16 2 xpP2Nz16X001001000000 := ⟨by decide +kernel⟩
private def xpP2Nz16X001001000001 := xpP2Nz16X00100100000.child true
private theorem pP2Nz16X001001000001 : Done 16 2 xpP2Nz16X001001000001 := ⟨by decide +kernel⟩
private theorem pP2Nz16X00100100000 : Done 16 2 xpP2Nz16X00100100000 :=
  Done.join (x := xpP2Nz16X00100100000) (by decide +kernel) pP2Nz16X001001000000 pP2Nz16X001001000001
private def xpP2Nz16X00100100001 := xpP2Nz16X0010010000.child true
private theorem pP2Nz16X00100100001 : Done 16 2 xpP2Nz16X00100100001 := ⟨by decide +kernel⟩
private theorem pP2Nz16X0010010000 : Done 16 2 xpP2Nz16X0010010000 :=
  Done.join (x := xpP2Nz16X0010010000) (by decide +kernel) pP2Nz16X00100100000 pP2Nz16X00100100001
private def xpP2Nz16X0010010001 := xcheckJobP2NB160.child true
private def xpP2Nz16X00100100010 := xpP2Nz16X0010010001.child false
private def xpP2Nz16X001001000100 := xpP2Nz16X00100100010.child false
private theorem pP2Nz16X001001000100 : Done 16 2 xpP2Nz16X001001000100 := ⟨by decide +kernel⟩
private def xpP2Nz16X001001000101 := xpP2Nz16X00100100010.child true
private theorem pP2Nz16X001001000101 : Done 16 2 xpP2Nz16X001001000101 := ⟨by decide +kernel⟩
private theorem pP2Nz16X00100100010 : Done 16 2 xpP2Nz16X00100100010 :=
  Done.join (x := xpP2Nz16X00100100010) (by decide +kernel) pP2Nz16X001001000100 pP2Nz16X001001000101
private def xpP2Nz16X00100100011 := xpP2Nz16X0010010001.child true
private theorem pP2Nz16X00100100011 : Done 16 2 xpP2Nz16X00100100011 := ⟨by decide +kernel⟩
private theorem pP2Nz16X0010010001 : Done 16 2 xpP2Nz16X0010010001 :=
  Done.join (x := xpP2Nz16X0010010001) (by decide +kernel) pP2Nz16X00100100010 pP2Nz16X00100100011
private theorem pP2Nz16X001001000 : Done 16 2 xcheckJobP2NB160 :=
  Done.join (x := xcheckJobP2NB160) (by decide +kernel) pP2Nz16X0010010000 pP2Nz16X0010010001
private def xcheckJobP2NB161 := (((((((((Job.root (roots false) 2 false ordinary0).child false).child false).child true).child false).child false).child true).child false).child false).child true
private def xpP2Nz16X0010010010 := xcheckJobP2NB161.child false
private def xpP2Nz16X00100100100 := xpP2Nz16X0010010010.child false
private def xpP2Nz16X001001001000 := xpP2Nz16X00100100100.child false
private theorem pP2Nz16X001001001000 : Done 16 2 xpP2Nz16X001001001000 := ⟨by decide +kernel⟩
private def xpP2Nz16X001001001001 := xpP2Nz16X00100100100.child true
private def xpP2Nz16X0010010010010 := xpP2Nz16X001001001001.child false
private theorem pP2Nz16X0010010010010 : Done 16 2 xpP2Nz16X0010010010010 := ⟨by decide +kernel⟩
private def xpP2Nz16X0010010010011 := xpP2Nz16X001001001001.child true
private theorem pP2Nz16X0010010010011 : Done 16 2 xpP2Nz16X0010010010011 := ⟨by decide +kernel⟩
private theorem pP2Nz16X001001001001 : Done 16 2 xpP2Nz16X001001001001 :=
  Done.join (x := xpP2Nz16X001001001001) (by decide +kernel) pP2Nz16X0010010010010 pP2Nz16X0010010010011
private theorem pP2Nz16X00100100100 : Done 16 2 xpP2Nz16X00100100100 :=
  Done.join (x := xpP2Nz16X00100100100) (by decide +kernel) pP2Nz16X001001001000 pP2Nz16X001001001001
private def xpP2Nz16X00100100101 := xpP2Nz16X0010010010.child true
private def xpP2Nz16X001001001010 := xpP2Nz16X00100100101.child false
private theorem pP2Nz16X001001001010 : Done 16 2 xpP2Nz16X001001001010 := ⟨by decide +kernel⟩
private def xpP2Nz16X001001001011 := xpP2Nz16X00100100101.child true
private def xpP2Nz16X0010010010110 := xpP2Nz16X001001001011.child false
private theorem pP2Nz16X0010010010110 : Done 16 2 xpP2Nz16X0010010010110 := ⟨by decide +kernel⟩
private def xpP2Nz16X0010010010111 := xpP2Nz16X001001001011.child true
private theorem pP2Nz16X0010010010111 : Done 16 2 xpP2Nz16X0010010010111 := ⟨by decide +kernel⟩
private theorem pP2Nz16X001001001011 : Done 16 2 xpP2Nz16X001001001011 :=
  Done.join (x := xpP2Nz16X001001001011) (by decide +kernel) pP2Nz16X0010010010110 pP2Nz16X0010010010111
private theorem pP2Nz16X00100100101 : Done 16 2 xpP2Nz16X00100100101 :=
  Done.join (x := xpP2Nz16X00100100101) (by decide +kernel) pP2Nz16X001001001010 pP2Nz16X001001001011
private theorem pP2Nz16X0010010010 : Done 16 2 xpP2Nz16X0010010010 :=
  Done.join (x := xpP2Nz16X0010010010) (by decide +kernel) pP2Nz16X00100100100 pP2Nz16X00100100101
private def xpP2Nz16X0010010011 := xcheckJobP2NB161.child true
private def xpP2Nz16X00100100110 := xpP2Nz16X0010010011.child false
private def xpP2Nz16X001001001100 := xpP2Nz16X00100100110.child false
private theorem pP2Nz16X001001001100 : Done 16 2 xpP2Nz16X001001001100 := ⟨by decide +kernel⟩
private def xpP2Nz16X001001001101 := xpP2Nz16X00100100110.child true
private def xpP2Nz16X0010010011010 := xpP2Nz16X001001001101.child false
private theorem pP2Nz16X0010010011010 : Done 16 2 xpP2Nz16X0010010011010 := ⟨by decide +kernel⟩
private def xpP2Nz16X0010010011011 := xpP2Nz16X001001001101.child true
private theorem pP2Nz16X0010010011011 : Done 16 2 xpP2Nz16X0010010011011 := ⟨by decide +kernel⟩
private theorem pP2Nz16X001001001101 : Done 16 2 xpP2Nz16X001001001101 :=
  Done.join (x := xpP2Nz16X001001001101) (by decide +kernel) pP2Nz16X0010010011010 pP2Nz16X0010010011011
private theorem pP2Nz16X00100100110 : Done 16 2 xpP2Nz16X00100100110 :=
  Done.join (x := xpP2Nz16X00100100110) (by decide +kernel) pP2Nz16X001001001100 pP2Nz16X001001001101
private def xpP2Nz16X00100100111 := xpP2Nz16X0010010011.child true
private theorem pP2Nz16X00100100111 : Done 16 2 xpP2Nz16X00100100111 := ⟨by decide +kernel⟩
private theorem pP2Nz16X0010010011 : Done 16 2 xpP2Nz16X0010010011 :=
  Done.join (x := xpP2Nz16X0010010011) (by decide +kernel) pP2Nz16X00100100110 pP2Nz16X00100100111
private theorem pP2Nz16X001001001 : Done 16 2 xcheckJobP2NB161 :=
  Done.join (x := xcheckJobP2NB161) (by decide +kernel) pP2Nz16X0010010010 pP2Nz16X0010010011
theorem checkJobP2NB16 : Done 16 2 (((((((((Job.root (roots false) 2 false ordinary0).child false).child false).child true).child false).child false).child true).child false).child false) :=
  Done.join (x := (((((((((Job.root (roots false) 2 false ordinary0).child false).child false).child true).child false).child false).child true).child false).child false)) (by decide +kernel) pP2Nz16X001001000 pP2Nz16X001001001

#print axioms FivePairs.ChartData.checkJobP2NB16

private def xcheckJobP2NB170 := (((((((((Job.root (roots false) 2 false ordinary0).child false).child false).child true).child false).child false).child true).child false).child true).child false
private def xpP2Nz17X0010010100 := xcheckJobP2NB170.child false
private theorem pP2Nz17X0010010100 : Done 16 2 xpP2Nz17X0010010100 := ⟨by decide +kernel⟩
private def xpP2Nz17X0010010101 := xcheckJobP2NB170.child true
private theorem pP2Nz17X0010010101 : Done 16 2 xpP2Nz17X0010010101 := ⟨by decide +kernel⟩
private theorem pP2Nz17X001001010 : Done 16 2 xcheckJobP2NB170 :=
  Done.join (x := xcheckJobP2NB170) (by decide +kernel) pP2Nz17X0010010100 pP2Nz17X0010010101
private def xcheckJobP2NB171 := (((((((((Job.root (roots false) 2 false ordinary0).child false).child false).child true).child false).child false).child true).child false).child true).child true
private def xpP2Nz17X0010010110 := xcheckJobP2NB171.child false
private def xpP2Nz17X00100101100 := xpP2Nz17X0010010110.child false
private theorem pP2Nz17X00100101100 : Done 16 2 xpP2Nz17X00100101100 := ⟨by decide +kernel⟩
private def xpP2Nz17X00100101101 := xpP2Nz17X0010010110.child true
private theorem pP2Nz17X00100101101 : Done 16 2 xpP2Nz17X00100101101 := ⟨by decide +kernel⟩
private theorem pP2Nz17X0010010110 : Done 16 2 xpP2Nz17X0010010110 :=
  Done.join (x := xpP2Nz17X0010010110) (by decide +kernel) pP2Nz17X00100101100 pP2Nz17X00100101101
private def xpP2Nz17X0010010111 := xcheckJobP2NB171.child true
private theorem pP2Nz17X0010010111 : Done 16 2 xpP2Nz17X0010010111 := ⟨by decide +kernel⟩
private theorem pP2Nz17X001001011 : Done 16 2 xcheckJobP2NB171 :=
  Done.join (x := xcheckJobP2NB171) (by decide +kernel) pP2Nz17X0010010110 pP2Nz17X0010010111
theorem checkJobP2NB17 : Done 16 2 (((((((((Job.root (roots false) 2 false ordinary0).child false).child false).child true).child false).child false).child true).child false).child true) :=
  Done.join (x := (((((((((Job.root (roots false) 2 false ordinary0).child false).child false).child true).child false).child false).child true).child false).child true)) (by decide +kernel) pP2Nz17X001001010 pP2Nz17X001001011

#print axioms FivePairs.ChartData.checkJobP2NB17

theorem checkJobP2NB18 : Done 16 2 ((((((((Job.root (roots false) 2 false ordinary0).child false).child false).child true).child false).child false).child true).child true) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobP2NB18

end FivePairs.ChartData
