module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobM1PB70 := ((((((((Job.root (roots true) 1 true ordinary1).child false).child false).child true).child false).child false).child false).child false).child false
private def xpM1Pz7X001000000 := xcheckJobM1PB70.child false
private def xpM1Pz7X0010000000 := xpM1Pz7X001000000.child false
private theorem pM1Pz7X0010000000 : Done 16 1 xpM1Pz7X0010000000 := ⟨by decide +kernel⟩
private def xpM1Pz7X0010000001 := xpM1Pz7X001000000.child true
private theorem pM1Pz7X0010000001 : Done 16 1 xpM1Pz7X0010000001 := ⟨by decide +kernel⟩
private theorem pM1Pz7X001000000 : Done 16 1 xpM1Pz7X001000000 :=
  Done.join (x := xpM1Pz7X001000000) (by decide +kernel) pM1Pz7X0010000000 pM1Pz7X0010000001
private def xpM1Pz7X001000001 := xcheckJobM1PB70.child true
private def xpM1Pz7X0010000010 := xpM1Pz7X001000001.child false
private theorem pM1Pz7X0010000010 : Done 16 1 xpM1Pz7X0010000010 := ⟨by decide +kernel⟩
private def xpM1Pz7X0010000011 := xpM1Pz7X001000001.child true
private def xpM1Pz7X00100000110 := xpM1Pz7X0010000011.child false
private theorem pM1Pz7X00100000110 : Done 16 1 xpM1Pz7X00100000110 := ⟨by decide +kernel⟩
private def xpM1Pz7X00100000111 := xpM1Pz7X0010000011.child true
private theorem pM1Pz7X00100000111 : Done 16 1 xpM1Pz7X00100000111 := ⟨by decide +kernel⟩
private theorem pM1Pz7X0010000011 : Done 16 1 xpM1Pz7X0010000011 :=
  Done.join (x := xpM1Pz7X0010000011) (by decide +kernel) pM1Pz7X00100000110 pM1Pz7X00100000111
private theorem pM1Pz7X001000001 : Done 16 1 xpM1Pz7X001000001 :=
  Done.join (x := xpM1Pz7X001000001) (by decide +kernel) pM1Pz7X0010000010 pM1Pz7X0010000011
private theorem pM1Pz7X00100000 : Done 16 1 xcheckJobM1PB70 :=
  Done.join (x := xcheckJobM1PB70) (by decide +kernel) pM1Pz7X001000000 pM1Pz7X001000001
private def xcheckJobM1PB71 := ((((((((Job.root (roots true) 1 true ordinary1).child false).child false).child true).child false).child false).child false).child false).child true
private def xpM1Pz7X001000010 := xcheckJobM1PB71.child false
private theorem pM1Pz7X001000010 : Done 16 1 xpM1Pz7X001000010 := ⟨by decide +kernel⟩
private def xpM1Pz7X001000011 := xcheckJobM1PB71.child true
private def xpM1Pz7X0010000110 := xpM1Pz7X001000011.child false
private theorem pM1Pz7X0010000110 : Done 16 1 xpM1Pz7X0010000110 := ⟨by decide +kernel⟩
private def xpM1Pz7X0010000111 := xpM1Pz7X001000011.child true
private def xpM1Pz7X00100001110 := xpM1Pz7X0010000111.child false
private theorem pM1Pz7X00100001110 : Done 16 1 xpM1Pz7X00100001110 := ⟨by decide +kernel⟩
private def xpM1Pz7X00100001111 := xpM1Pz7X0010000111.child true
private theorem pM1Pz7X00100001111 : Done 16 1 xpM1Pz7X00100001111 := ⟨by decide +kernel⟩
private theorem pM1Pz7X0010000111 : Done 16 1 xpM1Pz7X0010000111 :=
  Done.join (x := xpM1Pz7X0010000111) (by decide +kernel) pM1Pz7X00100001110 pM1Pz7X00100001111
private theorem pM1Pz7X001000011 : Done 16 1 xpM1Pz7X001000011 :=
  Done.join (x := xpM1Pz7X001000011) (by decide +kernel) pM1Pz7X0010000110 pM1Pz7X0010000111
private theorem pM1Pz7X00100001 : Done 16 1 xcheckJobM1PB71 :=
  Done.join (x := xcheckJobM1PB71) (by decide +kernel) pM1Pz7X001000010 pM1Pz7X001000011
theorem checkJobM1PB7 : Done 16 1 ((((((((Job.root (roots true) 1 true ordinary1).child false).child false).child true).child false).child false).child false).child false) :=
  Done.join (x := ((((((((Job.root (roots true) 1 true ordinary1).child false).child false).child true).child false).child false).child false).child false)) (by decide +kernel) pM1Pz7X00100000 pM1Pz7X00100001

#print axioms FivePairs.ChartData.checkJobM1PB7

end FivePairs.ChartData
