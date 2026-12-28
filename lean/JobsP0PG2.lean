module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP0PB50 := (((((Job.root (roots false) 0 true ordinary0).child false).child false).child false).child true).child false
private def xpP0Pz5X000100 := xcheckJobP0PB50.child false
private theorem pP0Pz5X000100 : Done 16 0 xpP0Pz5X000100 := ⟨by decide +kernel⟩
private def xpP0Pz5X000101 := xcheckJobP0PB50.child true
private def xpP0Pz5X0001010 := xpP0Pz5X000101.child false
private def xpP0Pz5X00010100 := xpP0Pz5X0001010.child false
private def xpP0Pz5X000101000 := xpP0Pz5X00010100.child false
private theorem pP0Pz5X000101000 : Done 16 0 xpP0Pz5X000101000 := ⟨by decide +kernel⟩
private def xpP0Pz5X000101001 := xpP0Pz5X00010100.child true
private theorem pP0Pz5X000101001 : Done 16 0 xpP0Pz5X000101001 := ⟨by decide +kernel⟩
private theorem pP0Pz5X00010100 : Done 16 0 xpP0Pz5X00010100 :=
  Done.join (x := xpP0Pz5X00010100) (by decide +kernel) pP0Pz5X000101000 pP0Pz5X000101001
private def xpP0Pz5X00010101 := xpP0Pz5X0001010.child true
private theorem pP0Pz5X00010101 : Done 16 0 xpP0Pz5X00010101 := ⟨by decide +kernel⟩
private theorem pP0Pz5X0001010 : Done 16 0 xpP0Pz5X0001010 :=
  Done.join (x := xpP0Pz5X0001010) (by decide +kernel) pP0Pz5X00010100 pP0Pz5X00010101
private def xpP0Pz5X0001011 := xpP0Pz5X000101.child true
private theorem pP0Pz5X0001011 : Done 16 0 xpP0Pz5X0001011 := ⟨by decide +kernel⟩
private theorem pP0Pz5X000101 : Done 16 0 xpP0Pz5X000101 :=
  Done.join (x := xpP0Pz5X000101) (by decide +kernel) pP0Pz5X0001010 pP0Pz5X0001011
private theorem pP0Pz5X00010 : Done 16 0 xcheckJobP0PB50 :=
  Done.join (x := xcheckJobP0PB50) (by decide +kernel) pP0Pz5X000100 pP0Pz5X000101
private def xcheckJobP0PB51 := (((((Job.root (roots false) 0 true ordinary0).child false).child false).child false).child true).child true
private def xpP0Pz5X000110 := xcheckJobP0PB51.child false
private theorem pP0Pz5X000110 : Done 16 0 xpP0Pz5X000110 := ⟨by decide +kernel⟩
private def xpP0Pz5X000111 := xcheckJobP0PB51.child true
private def xpP0Pz5X0001110 := xpP0Pz5X000111.child false
private theorem pP0Pz5X0001110 : Done 16 0 xpP0Pz5X0001110 := ⟨by decide +kernel⟩
private def xpP0Pz5X0001111 := xpP0Pz5X000111.child true
private theorem pP0Pz5X0001111 : Done 16 0 xpP0Pz5X0001111 := ⟨by decide +kernel⟩
private theorem pP0Pz5X000111 : Done 16 0 xpP0Pz5X000111 :=
  Done.join (x := xpP0Pz5X000111) (by decide +kernel) pP0Pz5X0001110 pP0Pz5X0001111
private theorem pP0Pz5X00011 : Done 16 0 xcheckJobP0PB51 :=
  Done.join (x := xcheckJobP0PB51) (by decide +kernel) pP0Pz5X000110 pP0Pz5X000111
theorem checkJobP0PB5 : Done 16 0 (((((Job.root (roots false) 0 true ordinary0).child false).child false).child false).child true) :=
  Done.join (x := (((((Job.root (roots false) 0 true ordinary0).child false).child false).child false).child true)) (by decide +kernel) pP0Pz5X00010 pP0Pz5X00011

#print axioms FivePairs.ChartData.checkJobP0PB5

private def xcheckJobP0PB60 := ((((((((((((Job.root (roots false) 0 true ordinary0).child false).child false).child true).child false).child false).child false).child true).child false).child false).child true).child false).child false
private def xpP0Pz6X0010001001000 := xcheckJobP0PB60.child false
private def xpP0Pz6X00100010010000 := xpP0Pz6X0010001001000.child false
private def xpP0Pz6X001000100100000 := xpP0Pz6X00100010010000.child false
private theorem pP0Pz6X001000100100000 : Done 16 0 xpP0Pz6X001000100100000 := ⟨by decide +kernel⟩
private def xpP0Pz6X001000100100001 := xpP0Pz6X00100010010000.child true
private def xpP0Pz6X0010001001000010 := xpP0Pz6X001000100100001.child false
private theorem pP0Pz6X0010001001000010 : Done 16 0 xpP0Pz6X0010001001000010 := ⟨by decide +kernel⟩
private def xpP0Pz6X0010001001000011 := xpP0Pz6X001000100100001.child true
private theorem pP0Pz6X0010001001000011 : Done 16 0 xpP0Pz6X0010001001000011 := ⟨by decide +kernel⟩
private theorem pP0Pz6X001000100100001 : Done 16 0 xpP0Pz6X001000100100001 :=
  Done.join (x := xpP0Pz6X001000100100001) (by decide +kernel) pP0Pz6X0010001001000010 pP0Pz6X0010001001000011
private theorem pP0Pz6X00100010010000 : Done 16 0 xpP0Pz6X00100010010000 :=
  Done.join (x := xpP0Pz6X00100010010000) (by decide +kernel) pP0Pz6X001000100100000 pP0Pz6X001000100100001
private def xpP0Pz6X00100010010001 := xpP0Pz6X0010001001000.child true
private theorem pP0Pz6X00100010010001 : Done 16 0 xpP0Pz6X00100010010001 := ⟨by decide +kernel⟩
private theorem pP0Pz6X0010001001000 : Done 16 0 xpP0Pz6X0010001001000 :=
  Done.join (x := xpP0Pz6X0010001001000) (by decide +kernel) pP0Pz6X00100010010000 pP0Pz6X00100010010001
private def xpP0Pz6X0010001001001 := xcheckJobP0PB60.child true
private theorem pP0Pz6X0010001001001 : Done 16 0 xpP0Pz6X0010001001001 := ⟨by decide +kernel⟩
private theorem pP0Pz6X001000100100 : Done 16 0 xcheckJobP0PB60 :=
  Done.join (x := xcheckJobP0PB60) (by decide +kernel) pP0Pz6X0010001001000 pP0Pz6X0010001001001
private def xcheckJobP0PB61 := ((((((((((((Job.root (roots false) 0 true ordinary0).child false).child false).child true).child false).child false).child false).child true).child false).child false).child true).child false).child true
private def xpP0Pz6X0010001001010 := xcheckJobP0PB61.child false
private def xpP0Pz6X00100010010100 := xpP0Pz6X0010001001010.child false
private def xpP0Pz6X001000100101000 := xpP0Pz6X00100010010100.child false
private theorem pP0Pz6X001000100101000 : Done 16 0 xpP0Pz6X001000100101000 := ⟨by decide +kernel⟩
private def xpP0Pz6X001000100101001 := xpP0Pz6X00100010010100.child true
private def xpP0Pz6X0010001001010010 := xpP0Pz6X001000100101001.child false
private theorem pP0Pz6X0010001001010010 : Done 16 0 xpP0Pz6X0010001001010010 := ⟨by decide +kernel⟩
private def xpP0Pz6X0010001001010011 := xpP0Pz6X001000100101001.child true
private theorem pP0Pz6X0010001001010011 : Done 16 0 xpP0Pz6X0010001001010011 := ⟨by decide +kernel⟩
private theorem pP0Pz6X001000100101001 : Done 16 0 xpP0Pz6X001000100101001 :=
  Done.join (x := xpP0Pz6X001000100101001) (by decide +kernel) pP0Pz6X0010001001010010 pP0Pz6X0010001001010011
private theorem pP0Pz6X00100010010100 : Done 16 0 xpP0Pz6X00100010010100 :=
  Done.join (x := xpP0Pz6X00100010010100) (by decide +kernel) pP0Pz6X001000100101000 pP0Pz6X001000100101001
private def xpP0Pz6X00100010010101 := xpP0Pz6X0010001001010.child true
private theorem pP0Pz6X00100010010101 : Done 16 0 xpP0Pz6X00100010010101 := ⟨by decide +kernel⟩
private theorem pP0Pz6X0010001001010 : Done 16 0 xpP0Pz6X0010001001010 :=
  Done.join (x := xpP0Pz6X0010001001010) (by decide +kernel) pP0Pz6X00100010010100 pP0Pz6X00100010010101
private def xpP0Pz6X0010001001011 := xcheckJobP0PB61.child true
private theorem pP0Pz6X0010001001011 : Done 16 0 xpP0Pz6X0010001001011 := ⟨by decide +kernel⟩
private theorem pP0Pz6X001000100101 : Done 16 0 xcheckJobP0PB61 :=
  Done.join (x := xcheckJobP0PB61) (by decide +kernel) pP0Pz6X0010001001010 pP0Pz6X0010001001011
theorem checkJobP0PB6 : Done 16 0 ((((((((((((Job.root (roots false) 0 true ordinary0).child false).child false).child true).child false).child false).child false).child true).child false).child false).child true).child false) :=
  Done.join (x := ((((((((((((Job.root (roots false) 0 true ordinary0).child false).child false).child true).child false).child false).child false).child true).child false).child false).child true).child false)) (by decide +kernel) pP0Pz6X001000100100 pP0Pz6X001000100101

#print axioms FivePairs.ChartData.checkJobP0PB6

end FivePairs.ChartData
