module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobM1PB30 := (((((((((((Job.root (roots true) 1 true ordinary1).child false).child false).child false).child false).child false).child false).child true).child false).child false).child true).child false
private def xpM1Pz3X000000100100 := xcheckJobM1PB30.child false
private def xpM1Pz3X0000001001000 := xpM1Pz3X000000100100.child false
private def xpM1Pz3X00000010010000 := xpM1Pz3X0000001001000.child false
private def xpM1Pz3X000000100100000 := xpM1Pz3X00000010010000.child false
private def xpM1Pz3X0000001001000000 := xpM1Pz3X000000100100000.child false
private theorem pM1Pz3X0000001001000000 : Done 16 1 xpM1Pz3X0000001001000000 := ⟨by decide +kernel⟩
private def xpM1Pz3X0000001001000001 := xpM1Pz3X000000100100000.child true
private theorem pM1Pz3X0000001001000001 : Done 16 1 xpM1Pz3X0000001001000001 := ⟨by decide +kernel⟩
private theorem pM1Pz3X000000100100000 : Done 16 1 xpM1Pz3X000000100100000 :=
  Done.join (x := xpM1Pz3X000000100100000) (by decide +kernel) pM1Pz3X0000001001000000 pM1Pz3X0000001001000001
private def xpM1Pz3X000000100100001 := xpM1Pz3X00000010010000.child true
private def xpM1Pz3X0000001001000010 := xpM1Pz3X000000100100001.child false
private theorem pM1Pz3X0000001001000010 : Done 16 1 xpM1Pz3X0000001001000010 := ⟨by decide +kernel⟩
private def xpM1Pz3X0000001001000011 := xpM1Pz3X000000100100001.child true
private theorem pM1Pz3X0000001001000011 : Done 16 1 xpM1Pz3X0000001001000011 := ⟨by decide +kernel⟩
private theorem pM1Pz3X000000100100001 : Done 16 1 xpM1Pz3X000000100100001 :=
  Done.join (x := xpM1Pz3X000000100100001) (by decide +kernel) pM1Pz3X0000001001000010 pM1Pz3X0000001001000011
private theorem pM1Pz3X00000010010000 : Done 16 1 xpM1Pz3X00000010010000 :=
  Done.join (x := xpM1Pz3X00000010010000) (by decide +kernel) pM1Pz3X000000100100000 pM1Pz3X000000100100001
private def xpM1Pz3X00000010010001 := xpM1Pz3X0000001001000.child true
private theorem pM1Pz3X00000010010001 : Done 16 1 xpM1Pz3X00000010010001 := ⟨by decide +kernel⟩
private theorem pM1Pz3X0000001001000 : Done 16 1 xpM1Pz3X0000001001000 :=
  Done.join (x := xpM1Pz3X0000001001000) (by decide +kernel) pM1Pz3X00000010010000 pM1Pz3X00000010010001
private def xpM1Pz3X0000001001001 := xpM1Pz3X000000100100.child true
private theorem pM1Pz3X0000001001001 : Done 16 1 xpM1Pz3X0000001001001 := ⟨by decide +kernel⟩
private theorem pM1Pz3X000000100100 : Done 16 1 xpM1Pz3X000000100100 :=
  Done.join (x := xpM1Pz3X000000100100) (by decide +kernel) pM1Pz3X0000001001000 pM1Pz3X0000001001001
private def xpM1Pz3X000000100101 := xcheckJobM1PB30.child true
private def xpM1Pz3X0000001001010 := xpM1Pz3X000000100101.child false
private def xpM1Pz3X00000010010100 := xpM1Pz3X0000001001010.child false
private def xpM1Pz3X000000100101000 := xpM1Pz3X00000010010100.child false
private theorem pM1Pz3X000000100101000 : Done 16 1 xpM1Pz3X000000100101000 := ⟨by decide +kernel⟩
private def xpM1Pz3X000000100101001 := xpM1Pz3X00000010010100.child true
private def xpM1Pz3X0000001001010010 := xpM1Pz3X000000100101001.child false
private theorem pM1Pz3X0000001001010010 : Done 16 1 xpM1Pz3X0000001001010010 := ⟨by decide +kernel⟩
private def xpM1Pz3X0000001001010011 := xpM1Pz3X000000100101001.child true
private theorem pM1Pz3X0000001001010011 : Done 16 1 xpM1Pz3X0000001001010011 := ⟨by decide +kernel⟩
private theorem pM1Pz3X000000100101001 : Done 16 1 xpM1Pz3X000000100101001 :=
  Done.join (x := xpM1Pz3X000000100101001) (by decide +kernel) pM1Pz3X0000001001010010 pM1Pz3X0000001001010011
private theorem pM1Pz3X00000010010100 : Done 16 1 xpM1Pz3X00000010010100 :=
  Done.join (x := xpM1Pz3X00000010010100) (by decide +kernel) pM1Pz3X000000100101000 pM1Pz3X000000100101001
private def xpM1Pz3X00000010010101 := xpM1Pz3X0000001001010.child true
private theorem pM1Pz3X00000010010101 : Done 16 1 xpM1Pz3X00000010010101 := ⟨by decide +kernel⟩
private theorem pM1Pz3X0000001001010 : Done 16 1 xpM1Pz3X0000001001010 :=
  Done.join (x := xpM1Pz3X0000001001010) (by decide +kernel) pM1Pz3X00000010010100 pM1Pz3X00000010010101
private def xpM1Pz3X0000001001011 := xpM1Pz3X000000100101.child true
private theorem pM1Pz3X0000001001011 : Done 16 1 xpM1Pz3X0000001001011 := ⟨by decide +kernel⟩
private theorem pM1Pz3X000000100101 : Done 16 1 xpM1Pz3X000000100101 :=
  Done.join (x := xpM1Pz3X000000100101) (by decide +kernel) pM1Pz3X0000001001010 pM1Pz3X0000001001011
private theorem pM1Pz3X00000010010 : Done 16 1 xcheckJobM1PB30 :=
  Done.join (x := xcheckJobM1PB30) (by decide +kernel) pM1Pz3X000000100100 pM1Pz3X000000100101
private def xcheckJobM1PB31 := (((((((((((Job.root (roots true) 1 true ordinary1).child false).child false).child false).child false).child false).child false).child true).child false).child false).child true).child true
private def xpM1Pz3X000000100110 := xcheckJobM1PB31.child false
private theorem pM1Pz3X000000100110 : Done 16 1 xpM1Pz3X000000100110 := ⟨by decide +kernel⟩
private def xpM1Pz3X000000100111 := xcheckJobM1PB31.child true
private theorem pM1Pz3X000000100111 : Done 16 1 xpM1Pz3X000000100111 := ⟨by decide +kernel⟩
private theorem pM1Pz3X00000010011 : Done 16 1 xcheckJobM1PB31 :=
  Done.join (x := xcheckJobM1PB31) (by decide +kernel) pM1Pz3X000000100110 pM1Pz3X000000100111
theorem checkJobM1PB3 : Done 16 1 (((((((((((Job.root (roots true) 1 true ordinary1).child false).child false).child false).child false).child false).child false).child true).child false).child false).child true) :=
  Done.join (x := (((((((((((Job.root (roots true) 1 true ordinary1).child false).child false).child false).child false).child false).child false).child true).child false).child false).child true)) (by decide +kernel) pM1Pz3X00000010010 pM1Pz3X00000010011

#print axioms FivePairs.ChartData.checkJobM1PB3

theorem checkJobM1PB4 : Done 16 1 ((((((((((Job.root (roots true) 1 true ordinary1).child false).child false).child false).child false).child false).child false).child true).child false).child true) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobM1PB4

private def xcheckJobM1PB50 := (((((((((Job.root (roots true) 1 true ordinary1).child false).child false).child false).child false).child false).child false).child true).child true).child false
private def xpM1Pz5X0000001100 := xcheckJobM1PB50.child false
private def xpM1Pz5X00000011000 := xpM1Pz5X0000001100.child false
private def xpM1Pz5X000000110000 := xpM1Pz5X00000011000.child false
private theorem pM1Pz5X000000110000 : Done 16 1 xpM1Pz5X000000110000 := ⟨by decide +kernel⟩
private def xpM1Pz5X000000110001 := xpM1Pz5X00000011000.child true
private theorem pM1Pz5X000000110001 : Done 16 1 xpM1Pz5X000000110001 := ⟨by decide +kernel⟩
private theorem pM1Pz5X00000011000 : Done 16 1 xpM1Pz5X00000011000 :=
  Done.join (x := xpM1Pz5X00000011000) (by decide +kernel) pM1Pz5X000000110000 pM1Pz5X000000110001
private def xpM1Pz5X00000011001 := xpM1Pz5X0000001100.child true
private theorem pM1Pz5X00000011001 : Done 16 1 xpM1Pz5X00000011001 := ⟨by decide +kernel⟩
private theorem pM1Pz5X0000001100 : Done 16 1 xpM1Pz5X0000001100 :=
  Done.join (x := xpM1Pz5X0000001100) (by decide +kernel) pM1Pz5X00000011000 pM1Pz5X00000011001
private def xpM1Pz5X0000001101 := xcheckJobM1PB50.child true
private theorem pM1Pz5X0000001101 : Done 16 1 xpM1Pz5X0000001101 := ⟨by decide +kernel⟩
private theorem pM1Pz5X000000110 : Done 16 1 xcheckJobM1PB50 :=
  Done.join (x := xcheckJobM1PB50) (by decide +kernel) pM1Pz5X0000001100 pM1Pz5X0000001101
private def xcheckJobM1PB51 := (((((((((Job.root (roots true) 1 true ordinary1).child false).child false).child false).child false).child false).child false).child true).child true).child true
private theorem pM1Pz5X000000111 : Done 16 1 xcheckJobM1PB51 := ⟨by decide +kernel⟩
theorem checkJobM1PB5 : Done 16 1 (((((((((Job.root (roots true) 1 true ordinary1).child false).child false).child false).child false).child false).child false).child true).child true) :=
  Done.join (x := (((((((((Job.root (roots true) 1 true ordinary1).child false).child false).child false).child false).child false).child false).child true).child true)) (by decide +kernel) pM1Pz5X000000110 pM1Pz5X000000111

#print axioms FivePairs.ChartData.checkJobM1PB5

end FivePairs.ChartData
