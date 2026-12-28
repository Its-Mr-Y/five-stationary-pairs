module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP2PB00 := ((((((((Job.root (roots false) 2 true ordinary0).child false).child false).child false).child false).child false).child false).child false).child false
private def xpP2Pz0X000000000 := xcheckJobP2PB00.child false
private theorem pP2Pz0X000000000 : Done 16 2 xpP2Pz0X000000000 := ⟨by decide +kernel⟩
private def xpP2Pz0X000000001 := xcheckJobP2PB00.child true
private def xpP2Pz0X0000000010 := xpP2Pz0X000000001.child false
private theorem pP2Pz0X0000000010 : Done 16 2 xpP2Pz0X0000000010 := ⟨by decide +kernel⟩
private def xpP2Pz0X0000000011 := xpP2Pz0X000000001.child true
private def xpP2Pz0X00000000110 := xpP2Pz0X0000000011.child false
private def xpP2Pz0X000000001100 := xpP2Pz0X00000000110.child false
private theorem pP2Pz0X000000001100 : Done 16 2 xpP2Pz0X000000001100 := ⟨by decide +kernel⟩
private def xpP2Pz0X000000001101 := xpP2Pz0X00000000110.child true
private theorem pP2Pz0X000000001101 : Done 16 2 xpP2Pz0X000000001101 := ⟨by decide +kernel⟩
private theorem pP2Pz0X00000000110 : Done 16 2 xpP2Pz0X00000000110 :=
  Done.join (x := xpP2Pz0X00000000110) (by decide +kernel) pP2Pz0X000000001100 pP2Pz0X000000001101
private def xpP2Pz0X00000000111 := xpP2Pz0X0000000011.child true
private theorem pP2Pz0X00000000111 : Done 16 2 xpP2Pz0X00000000111 := ⟨by decide +kernel⟩
private theorem pP2Pz0X0000000011 : Done 16 2 xpP2Pz0X0000000011 :=
  Done.join (x := xpP2Pz0X0000000011) (by decide +kernel) pP2Pz0X00000000110 pP2Pz0X00000000111
private theorem pP2Pz0X000000001 : Done 16 2 xpP2Pz0X000000001 :=
  Done.join (x := xpP2Pz0X000000001) (by decide +kernel) pP2Pz0X0000000010 pP2Pz0X0000000011
private theorem pP2Pz0X00000000 : Done 16 2 xcheckJobP2PB00 :=
  Done.join (x := xcheckJobP2PB00) (by decide +kernel) pP2Pz0X000000000 pP2Pz0X000000001
private def xcheckJobP2PB01 := ((((((((Job.root (roots false) 2 true ordinary0).child false).child false).child false).child false).child false).child false).child false).child true
private theorem pP2Pz0X00000001 : Done 16 2 xcheckJobP2PB01 := ⟨by decide +kernel⟩
theorem checkJobP2PB0 : Done 16 2 ((((((((Job.root (roots false) 2 true ordinary0).child false).child false).child false).child false).child false).child false).child false) :=
  Done.join (x := ((((((((Job.root (roots false) 2 true ordinary0).child false).child false).child false).child false).child false).child false).child false)) (by decide +kernel) pP2Pz0X00000000 pP2Pz0X00000001

#print axioms FivePairs.ChartData.checkJobP2PB0

private def xcheckJobP2PB10 := (((((((((((Job.root (roots false) 2 true ordinary0).child false).child false).child false).child false).child false).child false).child true).child false).child false).child false).child false
private def xpP2Pz1X000000100000 := xcheckJobP2PB10.child false
private def xpP2Pz1X0000001000000 := xpP2Pz1X000000100000.child false
private theorem pP2Pz1X0000001000000 : Done 16 2 xpP2Pz1X0000001000000 := ⟨by decide +kernel⟩
private def xpP2Pz1X0000001000001 := xpP2Pz1X000000100000.child true
private def xpP2Pz1X00000010000010 := xpP2Pz1X0000001000001.child false
private theorem pP2Pz1X00000010000010 : Done 16 2 xpP2Pz1X00000010000010 := ⟨by decide +kernel⟩
private def xpP2Pz1X00000010000011 := xpP2Pz1X0000001000001.child true
private def xpP2Pz1X000000100000110 := xpP2Pz1X00000010000011.child false
private theorem pP2Pz1X000000100000110 : Done 16 2 xpP2Pz1X000000100000110 := ⟨by decide +kernel⟩
private def xpP2Pz1X000000100000111 := xpP2Pz1X00000010000011.child true
private theorem pP2Pz1X000000100000111 : Done 16 2 xpP2Pz1X000000100000111 := ⟨by decide +kernel⟩
private theorem pP2Pz1X00000010000011 : Done 16 2 xpP2Pz1X00000010000011 :=
  Done.join (x := xpP2Pz1X00000010000011) (by decide +kernel) pP2Pz1X000000100000110 pP2Pz1X000000100000111
private theorem pP2Pz1X0000001000001 : Done 16 2 xpP2Pz1X0000001000001 :=
  Done.join (x := xpP2Pz1X0000001000001) (by decide +kernel) pP2Pz1X00000010000010 pP2Pz1X00000010000011
private theorem pP2Pz1X000000100000 : Done 16 2 xpP2Pz1X000000100000 :=
  Done.join (x := xpP2Pz1X000000100000) (by decide +kernel) pP2Pz1X0000001000000 pP2Pz1X0000001000001
private def xpP2Pz1X000000100001 := xcheckJobP2PB10.child true
private def xpP2Pz1X0000001000010 := xpP2Pz1X000000100001.child false
private theorem pP2Pz1X0000001000010 : Done 16 2 xpP2Pz1X0000001000010 := ⟨by decide +kernel⟩
private def xpP2Pz1X0000001000011 := xpP2Pz1X000000100001.child true
private def xpP2Pz1X00000010000110 := xpP2Pz1X0000001000011.child false
private theorem pP2Pz1X00000010000110 : Done 16 2 xpP2Pz1X00000010000110 := ⟨by decide +kernel⟩
private def xpP2Pz1X00000010000111 := xpP2Pz1X0000001000011.child true
private def xpP2Pz1X000000100001110 := xpP2Pz1X00000010000111.child false
private theorem pP2Pz1X000000100001110 : Done 16 2 xpP2Pz1X000000100001110 := ⟨by decide +kernel⟩
private def xpP2Pz1X000000100001111 := xpP2Pz1X00000010000111.child true
private theorem pP2Pz1X000000100001111 : Done 16 2 xpP2Pz1X000000100001111 := ⟨by decide +kernel⟩
private theorem pP2Pz1X00000010000111 : Done 16 2 xpP2Pz1X00000010000111 :=
  Done.join (x := xpP2Pz1X00000010000111) (by decide +kernel) pP2Pz1X000000100001110 pP2Pz1X000000100001111
private theorem pP2Pz1X0000001000011 : Done 16 2 xpP2Pz1X0000001000011 :=
  Done.join (x := xpP2Pz1X0000001000011) (by decide +kernel) pP2Pz1X00000010000110 pP2Pz1X00000010000111
private theorem pP2Pz1X000000100001 : Done 16 2 xpP2Pz1X000000100001 :=
  Done.join (x := xpP2Pz1X000000100001) (by decide +kernel) pP2Pz1X0000001000010 pP2Pz1X0000001000011
private theorem pP2Pz1X00000010000 : Done 16 2 xcheckJobP2PB10 :=
  Done.join (x := xcheckJobP2PB10) (by decide +kernel) pP2Pz1X000000100000 pP2Pz1X000000100001
private def xcheckJobP2PB11 := (((((((((((Job.root (roots false) 2 true ordinary0).child false).child false).child false).child false).child false).child false).child true).child false).child false).child false).child true
private def xpP2Pz1X000000100010 := xcheckJobP2PB11.child false
private theorem pP2Pz1X000000100010 : Done 16 2 xpP2Pz1X000000100010 := ⟨by decide +kernel⟩
private def xpP2Pz1X000000100011 := xcheckJobP2PB11.child true
private def xpP2Pz1X0000001000110 := xpP2Pz1X000000100011.child false
private theorem pP2Pz1X0000001000110 : Done 16 2 xpP2Pz1X0000001000110 := ⟨by decide +kernel⟩
private def xpP2Pz1X0000001000111 := xpP2Pz1X000000100011.child true
private def xpP2Pz1X00000010001110 := xpP2Pz1X0000001000111.child false
private theorem pP2Pz1X00000010001110 : Done 16 2 xpP2Pz1X00000010001110 := ⟨by decide +kernel⟩
private def xpP2Pz1X00000010001111 := xpP2Pz1X0000001000111.child true
private def xpP2Pz1X000000100011110 := xpP2Pz1X00000010001111.child false
private theorem pP2Pz1X000000100011110 : Done 16 2 xpP2Pz1X000000100011110 := ⟨by decide +kernel⟩
private def xpP2Pz1X000000100011111 := xpP2Pz1X00000010001111.child true
private theorem pP2Pz1X000000100011111 : Done 16 2 xpP2Pz1X000000100011111 := ⟨by decide +kernel⟩
private theorem pP2Pz1X00000010001111 : Done 16 2 xpP2Pz1X00000010001111 :=
  Done.join (x := xpP2Pz1X00000010001111) (by decide +kernel) pP2Pz1X000000100011110 pP2Pz1X000000100011111
private theorem pP2Pz1X0000001000111 : Done 16 2 xpP2Pz1X0000001000111 :=
  Done.join (x := xpP2Pz1X0000001000111) (by decide +kernel) pP2Pz1X00000010001110 pP2Pz1X00000010001111
private theorem pP2Pz1X000000100011 : Done 16 2 xpP2Pz1X000000100011 :=
  Done.join (x := xpP2Pz1X000000100011) (by decide +kernel) pP2Pz1X0000001000110 pP2Pz1X0000001000111
private theorem pP2Pz1X00000010001 : Done 16 2 xcheckJobP2PB11 :=
  Done.join (x := xcheckJobP2PB11) (by decide +kernel) pP2Pz1X000000100010 pP2Pz1X000000100011
theorem checkJobP2PB1 : Done 16 2 (((((((((((Job.root (roots false) 2 true ordinary0).child false).child false).child false).child false).child false).child false).child true).child false).child false).child false) :=
  Done.join (x := (((((((((((Job.root (roots false) 2 true ordinary0).child false).child false).child false).child false).child false).child false).child true).child false).child false).child false)) (by decide +kernel) pP2Pz1X00000010000 pP2Pz1X00000010001

#print axioms FivePairs.ChartData.checkJobP2PB1

end FivePairs.ChartData
