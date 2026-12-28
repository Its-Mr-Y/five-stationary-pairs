module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP6NB60 := (((((((((Job.root (roots false) 6 false ordinary0).child false).child false).child true).child false).child false).child true).child false).child false).child false
private def xpP6Nz6X0010010000 := xcheckJobP6NB60.child false
private def xpP6Nz6X00100100000 := xpP6Nz6X0010010000.child false
private theorem pP6Nz6X00100100000 : Done 16 6 xpP6Nz6X00100100000 := ⟨by decide +kernel⟩
private def xpP6Nz6X00100100001 := xpP6Nz6X0010010000.child true
private theorem pP6Nz6X00100100001 : Done 16 6 xpP6Nz6X00100100001 := ⟨by decide +kernel⟩
private theorem pP6Nz6X0010010000 : Done 16 6 xpP6Nz6X0010010000 :=
  Done.join (x := xpP6Nz6X0010010000) (by decide +kernel) pP6Nz6X00100100000 pP6Nz6X00100100001
private def xpP6Nz6X0010010001 := xcheckJobP6NB60.child true
private def xpP6Nz6X00100100010 := xpP6Nz6X0010010001.child false
private theorem pP6Nz6X00100100010 : Done 16 6 xpP6Nz6X00100100010 := ⟨by decide +kernel⟩
private def xpP6Nz6X00100100011 := xpP6Nz6X0010010001.child true
private theorem pP6Nz6X00100100011 : Done 16 6 xpP6Nz6X00100100011 := ⟨by decide +kernel⟩
private theorem pP6Nz6X0010010001 : Done 16 6 xpP6Nz6X0010010001 :=
  Done.join (x := xpP6Nz6X0010010001) (by decide +kernel) pP6Nz6X00100100010 pP6Nz6X00100100011
private theorem pP6Nz6X001001000 : Done 16 6 xcheckJobP6NB60 :=
  Done.join (x := xcheckJobP6NB60) (by decide +kernel) pP6Nz6X0010010000 pP6Nz6X0010010001
private def xcheckJobP6NB61 := (((((((((Job.root (roots false) 6 false ordinary0).child false).child false).child true).child false).child false).child true).child false).child false).child true
private def xpP6Nz6X0010010010 := xcheckJobP6NB61.child false
private def xpP6Nz6X00100100100 := xpP6Nz6X0010010010.child false
private def xpP6Nz6X001001001000 := xpP6Nz6X00100100100.child false
private theorem pP6Nz6X001001001000 : Done 16 6 xpP6Nz6X001001001000 := ⟨by decide +kernel⟩
private def xpP6Nz6X001001001001 := xpP6Nz6X00100100100.child true
private def xpP6Nz6X0010010010010 := xpP6Nz6X001001001001.child false
private theorem pP6Nz6X0010010010010 : Done 16 6 xpP6Nz6X0010010010010 := ⟨by decide +kernel⟩
private def xpP6Nz6X0010010010011 := xpP6Nz6X001001001001.child true
private def xpP6Nz6X00100100100110 := xpP6Nz6X0010010010011.child false
private def xpP6Nz6X001001001001100 := xpP6Nz6X00100100100110.child false
private theorem pP6Nz6X001001001001100 : Done 16 6 xpP6Nz6X001001001001100 := ⟨by decide +kernel⟩
private def xpP6Nz6X001001001001101 := xpP6Nz6X00100100100110.child true
private theorem pP6Nz6X001001001001101 : Done 16 6 xpP6Nz6X001001001001101 := ⟨by decide +kernel⟩
private theorem pP6Nz6X00100100100110 : Done 16 6 xpP6Nz6X00100100100110 :=
  Done.join (x := xpP6Nz6X00100100100110) (by decide +kernel) pP6Nz6X001001001001100 pP6Nz6X001001001001101
private def xpP6Nz6X00100100100111 := xpP6Nz6X0010010010011.child true
private theorem pP6Nz6X00100100100111 : Done 16 6 xpP6Nz6X00100100100111 := ⟨by decide +kernel⟩
private theorem pP6Nz6X0010010010011 : Done 16 6 xpP6Nz6X0010010010011 :=
  Done.join (x := xpP6Nz6X0010010010011) (by decide +kernel) pP6Nz6X00100100100110 pP6Nz6X00100100100111
private theorem pP6Nz6X001001001001 : Done 16 6 xpP6Nz6X001001001001 :=
  Done.join (x := xpP6Nz6X001001001001) (by decide +kernel) pP6Nz6X0010010010010 pP6Nz6X0010010010011
private theorem pP6Nz6X00100100100 : Done 16 6 xpP6Nz6X00100100100 :=
  Done.join (x := xpP6Nz6X00100100100) (by decide +kernel) pP6Nz6X001001001000 pP6Nz6X001001001001
private def xpP6Nz6X00100100101 := xpP6Nz6X0010010010.child true
private def xpP6Nz6X001001001010 := xpP6Nz6X00100100101.child false
private theorem pP6Nz6X001001001010 : Done 16 6 xpP6Nz6X001001001010 := ⟨by decide +kernel⟩
private def xpP6Nz6X001001001011 := xpP6Nz6X00100100101.child true
private def xpP6Nz6X0010010010110 := xpP6Nz6X001001001011.child false
private theorem pP6Nz6X0010010010110 : Done 16 6 xpP6Nz6X0010010010110 := ⟨by decide +kernel⟩
private def xpP6Nz6X0010010010111 := xpP6Nz6X001001001011.child true
private theorem pP6Nz6X0010010010111 : Done 16 6 xpP6Nz6X0010010010111 := ⟨by decide +kernel⟩
private theorem pP6Nz6X001001001011 : Done 16 6 xpP6Nz6X001001001011 :=
  Done.join (x := xpP6Nz6X001001001011) (by decide +kernel) pP6Nz6X0010010010110 pP6Nz6X0010010010111
private theorem pP6Nz6X00100100101 : Done 16 6 xpP6Nz6X00100100101 :=
  Done.join (x := xpP6Nz6X00100100101) (by decide +kernel) pP6Nz6X001001001010 pP6Nz6X001001001011
private theorem pP6Nz6X0010010010 : Done 16 6 xpP6Nz6X0010010010 :=
  Done.join (x := xpP6Nz6X0010010010) (by decide +kernel) pP6Nz6X00100100100 pP6Nz6X00100100101
private def xpP6Nz6X0010010011 := xcheckJobP6NB61.child true
private def xpP6Nz6X00100100110 := xpP6Nz6X0010010011.child false
private theorem pP6Nz6X00100100110 : Done 16 6 xpP6Nz6X00100100110 := ⟨by decide +kernel⟩
private def xpP6Nz6X00100100111 := xpP6Nz6X0010010011.child true
private theorem pP6Nz6X00100100111 : Done 16 6 xpP6Nz6X00100100111 := ⟨by decide +kernel⟩
private theorem pP6Nz6X0010010011 : Done 16 6 xpP6Nz6X0010010011 :=
  Done.join (x := xpP6Nz6X0010010011) (by decide +kernel) pP6Nz6X00100100110 pP6Nz6X00100100111
private theorem pP6Nz6X001001001 : Done 16 6 xcheckJobP6NB61 :=
  Done.join (x := xcheckJobP6NB61) (by decide +kernel) pP6Nz6X0010010010 pP6Nz6X0010010011
theorem checkJobP6NB6 : Done 16 6 (((((((((Job.root (roots false) 6 false ordinary0).child false).child false).child true).child false).child false).child true).child false).child false) :=
  Done.join (x := (((((((((Job.root (roots false) 6 false ordinary0).child false).child false).child true).child false).child false).child true).child false).child false)) (by decide +kernel) pP6Nz6X001001000 pP6Nz6X001001001

#print axioms FivePairs.ChartData.checkJobP6NB6

end FivePairs.ChartData
