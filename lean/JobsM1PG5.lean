module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobM1PB80 := ((((((((Job.root (roots true) 1 true ordinary1).child false).child false).child true).child false).child false).child false).child true).child false
private def xpM1Pz8X001000100 := xcheckJobM1PB80.child false
private def xpM1Pz8X0010001000 := xpM1Pz8X001000100.child false
private def xpM1Pz8X00100010000 := xpM1Pz8X0010001000.child false
private def xpM1Pz8X001000100000 := xpM1Pz8X00100010000.child false
private def xpM1Pz8X0010001000000 := xpM1Pz8X001000100000.child false
private theorem pM1Pz8X0010001000000 : Done 16 1 xpM1Pz8X0010001000000 := ⟨by decide +kernel⟩
private def xpM1Pz8X0010001000001 := xpM1Pz8X001000100000.child true
private theorem pM1Pz8X0010001000001 : Done 16 1 xpM1Pz8X0010001000001 := ⟨by decide +kernel⟩
private theorem pM1Pz8X001000100000 : Done 16 1 xpM1Pz8X001000100000 :=
  Done.join (x := xpM1Pz8X001000100000) (by decide +kernel) pM1Pz8X0010001000000 pM1Pz8X0010001000001
private def xpM1Pz8X001000100001 := xpM1Pz8X00100010000.child true
private theorem pM1Pz8X001000100001 : Done 16 1 xpM1Pz8X001000100001 := ⟨by decide +kernel⟩
private theorem pM1Pz8X00100010000 : Done 16 1 xpM1Pz8X00100010000 :=
  Done.join (x := xpM1Pz8X00100010000) (by decide +kernel) pM1Pz8X001000100000 pM1Pz8X001000100001
private def xpM1Pz8X00100010001 := xpM1Pz8X0010001000.child true
private theorem pM1Pz8X00100010001 : Done 16 1 xpM1Pz8X00100010001 := ⟨by decide +kernel⟩
private theorem pM1Pz8X0010001000 : Done 16 1 xpM1Pz8X0010001000 :=
  Done.join (x := xpM1Pz8X0010001000) (by decide +kernel) pM1Pz8X00100010000 pM1Pz8X00100010001
private def xpM1Pz8X0010001001 := xpM1Pz8X001000100.child true
private def xpM1Pz8X00100010010 := xpM1Pz8X0010001001.child false
private def xpM1Pz8X001000100100 := xpM1Pz8X00100010010.child false
private def xpM1Pz8X0010001001000 := xpM1Pz8X001000100100.child false
private def xpM1Pz8X00100010010000 := xpM1Pz8X0010001001000.child false
private def xpM1Pz8X001000100100000 := xpM1Pz8X00100010010000.child false
private theorem pM1Pz8X001000100100000 : Done 16 1 xpM1Pz8X001000100100000 := ⟨by decide +kernel⟩
private def xpM1Pz8X001000100100001 := xpM1Pz8X00100010010000.child true
private def xpM1Pz8X0010001001000010 := xpM1Pz8X001000100100001.child false
private theorem pM1Pz8X0010001001000010 : Done 16 1 xpM1Pz8X0010001001000010 := ⟨by decide +kernel⟩
private def xpM1Pz8X0010001001000011 := xpM1Pz8X001000100100001.child true
private theorem pM1Pz8X0010001001000011 : Done 16 1 xpM1Pz8X0010001001000011 := ⟨by decide +kernel⟩
private theorem pM1Pz8X001000100100001 : Done 16 1 xpM1Pz8X001000100100001 :=
  Done.join (x := xpM1Pz8X001000100100001) (by decide +kernel) pM1Pz8X0010001001000010 pM1Pz8X0010001001000011
private theorem pM1Pz8X00100010010000 : Done 16 1 xpM1Pz8X00100010010000 :=
  Done.join (x := xpM1Pz8X00100010010000) (by decide +kernel) pM1Pz8X001000100100000 pM1Pz8X001000100100001
private def xpM1Pz8X00100010010001 := xpM1Pz8X0010001001000.child true
private theorem pM1Pz8X00100010010001 : Done 16 1 xpM1Pz8X00100010010001 := ⟨by decide +kernel⟩
private theorem pM1Pz8X0010001001000 : Done 16 1 xpM1Pz8X0010001001000 :=
  Done.join (x := xpM1Pz8X0010001001000) (by decide +kernel) pM1Pz8X00100010010000 pM1Pz8X00100010010001
private def xpM1Pz8X0010001001001 := xpM1Pz8X001000100100.child true
private theorem pM1Pz8X0010001001001 : Done 16 1 xpM1Pz8X0010001001001 := ⟨by decide +kernel⟩
private theorem pM1Pz8X001000100100 : Done 16 1 xpM1Pz8X001000100100 :=
  Done.join (x := xpM1Pz8X001000100100) (by decide +kernel) pM1Pz8X0010001001000 pM1Pz8X0010001001001
private def xpM1Pz8X001000100101 := xpM1Pz8X00100010010.child true
private theorem pM1Pz8X001000100101 : Done 16 1 xpM1Pz8X001000100101 := ⟨by decide +kernel⟩
private theorem pM1Pz8X00100010010 : Done 16 1 xpM1Pz8X00100010010 :=
  Done.join (x := xpM1Pz8X00100010010) (by decide +kernel) pM1Pz8X001000100100 pM1Pz8X001000100101
private def xpM1Pz8X00100010011 := xpM1Pz8X0010001001.child true
private theorem pM1Pz8X00100010011 : Done 16 1 xpM1Pz8X00100010011 := ⟨by decide +kernel⟩
private theorem pM1Pz8X0010001001 : Done 16 1 xpM1Pz8X0010001001 :=
  Done.join (x := xpM1Pz8X0010001001) (by decide +kernel) pM1Pz8X00100010010 pM1Pz8X00100010011
private theorem pM1Pz8X001000100 : Done 16 1 xpM1Pz8X001000100 :=
  Done.join (x := xpM1Pz8X001000100) (by decide +kernel) pM1Pz8X0010001000 pM1Pz8X0010001001
private def xpM1Pz8X001000101 := xcheckJobM1PB80.child true
private theorem pM1Pz8X001000101 : Done 16 1 xpM1Pz8X001000101 := ⟨by decide +kernel⟩
private theorem pM1Pz8X00100010 : Done 16 1 xcheckJobM1PB80 :=
  Done.join (x := xcheckJobM1PB80) (by decide +kernel) pM1Pz8X001000100 pM1Pz8X001000101
private def xcheckJobM1PB81 := ((((((((Job.root (roots true) 1 true ordinary1).child false).child false).child true).child false).child false).child false).child true).child true
private def xpM1Pz8X001000110 := xcheckJobM1PB81.child false
private def xpM1Pz8X0010001100 := xpM1Pz8X001000110.child false
private def xpM1Pz8X00100011000 := xpM1Pz8X0010001100.child false
private theorem pM1Pz8X00100011000 : Done 16 1 xpM1Pz8X00100011000 := ⟨by decide +kernel⟩
private def xpM1Pz8X00100011001 := xpM1Pz8X0010001100.child true
private theorem pM1Pz8X00100011001 : Done 16 1 xpM1Pz8X00100011001 := ⟨by decide +kernel⟩
private theorem pM1Pz8X0010001100 : Done 16 1 xpM1Pz8X0010001100 :=
  Done.join (x := xpM1Pz8X0010001100) (by decide +kernel) pM1Pz8X00100011000 pM1Pz8X00100011001
private def xpM1Pz8X0010001101 := xpM1Pz8X001000110.child true
private theorem pM1Pz8X0010001101 : Done 16 1 xpM1Pz8X0010001101 := ⟨by decide +kernel⟩
private theorem pM1Pz8X001000110 : Done 16 1 xpM1Pz8X001000110 :=
  Done.join (x := xpM1Pz8X001000110) (by decide +kernel) pM1Pz8X0010001100 pM1Pz8X0010001101
private def xpM1Pz8X001000111 := xcheckJobM1PB81.child true
private def xpM1Pz8X0010001110 := xpM1Pz8X001000111.child false
private def xpM1Pz8X00100011100 := xpM1Pz8X0010001110.child false
private theorem pM1Pz8X00100011100 : Done 16 1 xpM1Pz8X00100011100 := ⟨by decide +kernel⟩
private def xpM1Pz8X00100011101 := xpM1Pz8X0010001110.child true
private theorem pM1Pz8X00100011101 : Done 16 1 xpM1Pz8X00100011101 := ⟨by decide +kernel⟩
private theorem pM1Pz8X0010001110 : Done 16 1 xpM1Pz8X0010001110 :=
  Done.join (x := xpM1Pz8X0010001110) (by decide +kernel) pM1Pz8X00100011100 pM1Pz8X00100011101
private def xpM1Pz8X0010001111 := xpM1Pz8X001000111.child true
private theorem pM1Pz8X0010001111 : Done 16 1 xpM1Pz8X0010001111 := ⟨by decide +kernel⟩
private theorem pM1Pz8X001000111 : Done 16 1 xpM1Pz8X001000111 :=
  Done.join (x := xpM1Pz8X001000111) (by decide +kernel) pM1Pz8X0010001110 pM1Pz8X0010001111
private theorem pM1Pz8X00100011 : Done 16 1 xcheckJobM1PB81 :=
  Done.join (x := xcheckJobM1PB81) (by decide +kernel) pM1Pz8X001000110 pM1Pz8X001000111
theorem checkJobM1PB8 : Done 16 1 ((((((((Job.root (roots true) 1 true ordinary1).child false).child false).child true).child false).child false).child false).child true) :=
  Done.join (x := ((((((((Job.root (roots true) 1 true ordinary1).child false).child false).child true).child false).child false).child false).child true)) (by decide +kernel) pM1Pz8X00100010 pM1Pz8X00100011

#print axioms FivePairs.ChartData.checkJobM1PB8

end FivePairs.ChartData
