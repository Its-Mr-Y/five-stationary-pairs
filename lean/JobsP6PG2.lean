module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP6PB30 := ((((((Job.root (roots false) 6 true ordinary0).child false).child false).child false).child false).child true).child false
private def xpP6Pz3X0000100 := xcheckJobP6PB30.child false
private def xpP6Pz3X00001000 := xpP6Pz3X0000100.child false
private def xpP6Pz3X000010000 := xpP6Pz3X00001000.child false
private theorem pP6Pz3X000010000 : Done 16 6 xpP6Pz3X000010000 := ⟨by decide +kernel⟩
private def xpP6Pz3X000010001 := xpP6Pz3X00001000.child true
private theorem pP6Pz3X000010001 : Done 16 6 xpP6Pz3X000010001 := ⟨by decide +kernel⟩
private theorem pP6Pz3X00001000 : Done 16 6 xpP6Pz3X00001000 :=
  Done.join (x := xpP6Pz3X00001000) (by decide +kernel) pP6Pz3X000010000 pP6Pz3X000010001
private def xpP6Pz3X00001001 := xpP6Pz3X0000100.child true
private theorem pP6Pz3X00001001 : Done 16 6 xpP6Pz3X00001001 := ⟨by decide +kernel⟩
private theorem pP6Pz3X0000100 : Done 16 6 xpP6Pz3X0000100 :=
  Done.join (x := xpP6Pz3X0000100) (by decide +kernel) pP6Pz3X00001000 pP6Pz3X00001001
private def xpP6Pz3X0000101 := xcheckJobP6PB30.child true
private theorem pP6Pz3X0000101 : Done 16 6 xpP6Pz3X0000101 := ⟨by decide +kernel⟩
private theorem pP6Pz3X000010 : Done 16 6 xcheckJobP6PB30 :=
  Done.join (x := xcheckJobP6PB30) (by decide +kernel) pP6Pz3X0000100 pP6Pz3X0000101
private def xcheckJobP6PB31 := ((((((Job.root (roots false) 6 true ordinary0).child false).child false).child false).child false).child true).child true
private theorem pP6Pz3X000011 : Done 16 6 xcheckJobP6PB31 := ⟨by decide +kernel⟩
theorem checkJobP6PB3 : Done 16 6 ((((((Job.root (roots false) 6 true ordinary0).child false).child false).child false).child false).child true) :=
  Done.join (x := ((((((Job.root (roots false) 6 true ordinary0).child false).child false).child false).child false).child true)) (by decide +kernel) pP6Pz3X000010 pP6Pz3X000011

#print axioms FivePairs.ChartData.checkJobP6PB3

theorem checkJobP6PB4 : Done 16 6 (((((Job.root (roots false) 6 true ordinary0).child false).child false).child false).child true) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobP6PB4

private def xcheckJobP6PB50 := (((((((Job.root (roots false) 6 true ordinary0).child false).child false).child true).child false).child false).child false).child false
private theorem pP6Pz5X0010000 : Done 16 6 xcheckJobP6PB50 := ⟨by decide +kernel⟩
private def xcheckJobP6PB51 := (((((((Job.root (roots false) 6 true ordinary0).child false).child false).child true).child false).child false).child false).child true
private def xpP6Pz5X00100010 := xcheckJobP6PB51.child false
private def xpP6Pz5X001000100 := xpP6Pz5X00100010.child false
private theorem pP6Pz5X001000100 : Done 16 6 xpP6Pz5X001000100 := ⟨by decide +kernel⟩
private def xpP6Pz5X001000101 := xpP6Pz5X00100010.child true
private def xpP6Pz5X0010001010 := xpP6Pz5X001000101.child false
private def xpP6Pz5X00100010100 := xpP6Pz5X0010001010.child false
private theorem pP6Pz5X00100010100 : Done 16 6 xpP6Pz5X00100010100 := ⟨by decide +kernel⟩
private def xpP6Pz5X00100010101 := xpP6Pz5X0010001010.child true
private def xpP6Pz5X001000101010 := xpP6Pz5X00100010101.child false
private def xpP6Pz5X0010001010100 := xpP6Pz5X001000101010.child false
private theorem pP6Pz5X0010001010100 : Done 16 6 xpP6Pz5X0010001010100 := ⟨by decide +kernel⟩
private def xpP6Pz5X0010001010101 := xpP6Pz5X001000101010.child true
private theorem pP6Pz5X0010001010101 : Done 16 6 xpP6Pz5X0010001010101 := ⟨by decide +kernel⟩
private theorem pP6Pz5X001000101010 : Done 16 6 xpP6Pz5X001000101010 :=
  Done.join (x := xpP6Pz5X001000101010) (by decide +kernel) pP6Pz5X0010001010100 pP6Pz5X0010001010101
private def xpP6Pz5X001000101011 := xpP6Pz5X00100010101.child true
private theorem pP6Pz5X001000101011 : Done 16 6 xpP6Pz5X001000101011 := ⟨by decide +kernel⟩
private theorem pP6Pz5X00100010101 : Done 16 6 xpP6Pz5X00100010101 :=
  Done.join (x := xpP6Pz5X00100010101) (by decide +kernel) pP6Pz5X001000101010 pP6Pz5X001000101011
private theorem pP6Pz5X0010001010 : Done 16 6 xpP6Pz5X0010001010 :=
  Done.join (x := xpP6Pz5X0010001010) (by decide +kernel) pP6Pz5X00100010100 pP6Pz5X00100010101
private def xpP6Pz5X0010001011 := xpP6Pz5X001000101.child true
private theorem pP6Pz5X0010001011 : Done 16 6 xpP6Pz5X0010001011 := ⟨by decide +kernel⟩
private theorem pP6Pz5X001000101 : Done 16 6 xpP6Pz5X001000101 :=
  Done.join (x := xpP6Pz5X001000101) (by decide +kernel) pP6Pz5X0010001010 pP6Pz5X0010001011
private theorem pP6Pz5X00100010 : Done 16 6 xpP6Pz5X00100010 :=
  Done.join (x := xpP6Pz5X00100010) (by decide +kernel) pP6Pz5X001000100 pP6Pz5X001000101
private def xpP6Pz5X00100011 := xcheckJobP6PB51.child true
private theorem pP6Pz5X00100011 : Done 16 6 xpP6Pz5X00100011 := ⟨by decide +kernel⟩
private theorem pP6Pz5X0010001 : Done 16 6 xcheckJobP6PB51 :=
  Done.join (x := xcheckJobP6PB51) (by decide +kernel) pP6Pz5X00100010 pP6Pz5X00100011
theorem checkJobP6PB5 : Done 16 6 (((((((Job.root (roots false) 6 true ordinary0).child false).child false).child true).child false).child false).child false) :=
  Done.join (x := (((((((Job.root (roots false) 6 true ordinary0).child false).child false).child true).child false).child false).child false)) (by decide +kernel) pP6Pz5X0010000 pP6Pz5X0010001

#print axioms FivePairs.ChartData.checkJobP6PB5

end FivePairs.ChartData
