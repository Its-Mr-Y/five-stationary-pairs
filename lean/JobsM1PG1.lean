module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobM1PB10 := ((((((((((((Job.root (roots true) 1 true ordinary1).child false).child false).child false).child false).child false).child false).child true).child false).child false).child false).child false).child false
private def xpM1Pz1X0000001000000 := xcheckJobM1PB10.child false
private def xpM1Pz1X00000010000000 := xpM1Pz1X0000001000000.child false
private theorem pM1Pz1X00000010000000 : Done 16 1 xpM1Pz1X00000010000000 := ⟨by decide +kernel⟩
private def xpM1Pz1X00000010000001 := xpM1Pz1X0000001000000.child true
private def xpM1Pz1X000000100000010 := xpM1Pz1X00000010000001.child false
private def xpM1Pz1X0000001000000100 := xpM1Pz1X000000100000010.child false
private theorem pM1Pz1X0000001000000100 : Done 16 1 xpM1Pz1X0000001000000100 := ⟨by decide +kernel⟩
private def xpM1Pz1X0000001000000101 := xpM1Pz1X000000100000010.child true
private theorem pM1Pz1X0000001000000101 : Done 16 1 xpM1Pz1X0000001000000101 := ⟨by decide +kernel⟩
private theorem pM1Pz1X000000100000010 : Done 16 1 xpM1Pz1X000000100000010 :=
  Done.join (x := xpM1Pz1X000000100000010) (by decide +kernel) pM1Pz1X0000001000000100 pM1Pz1X0000001000000101
private def xpM1Pz1X000000100000011 := xpM1Pz1X00000010000001.child true
private theorem pM1Pz1X000000100000011 : Done 16 1 xpM1Pz1X000000100000011 := ⟨by decide +kernel⟩
private theorem pM1Pz1X00000010000001 : Done 16 1 xpM1Pz1X00000010000001 :=
  Done.join (x := xpM1Pz1X00000010000001) (by decide +kernel) pM1Pz1X000000100000010 pM1Pz1X000000100000011
private theorem pM1Pz1X0000001000000 : Done 16 1 xpM1Pz1X0000001000000 :=
  Done.join (x := xpM1Pz1X0000001000000) (by decide +kernel) pM1Pz1X00000010000000 pM1Pz1X00000010000001
private def xpM1Pz1X0000001000001 := xcheckJobM1PB10.child true
private theorem pM1Pz1X0000001000001 : Done 16 1 xpM1Pz1X0000001000001 := ⟨by decide +kernel⟩
private theorem pM1Pz1X000000100000 : Done 16 1 xcheckJobM1PB10 :=
  Done.join (x := xcheckJobM1PB10) (by decide +kernel) pM1Pz1X0000001000000 pM1Pz1X0000001000001
private def xcheckJobM1PB11 := ((((((((((((Job.root (roots true) 1 true ordinary1).child false).child false).child false).child false).child false).child false).child true).child false).child false).child false).child false).child true
private def xpM1Pz1X0000001000010 := xcheckJobM1PB11.child false
private def xpM1Pz1X00000010000100 := xpM1Pz1X0000001000010.child false
private theorem pM1Pz1X00000010000100 : Done 16 1 xpM1Pz1X00000010000100 := ⟨by decide +kernel⟩
private def xpM1Pz1X00000010000101 := xpM1Pz1X0000001000010.child true
private def xpM1Pz1X000000100001010 := xpM1Pz1X00000010000101.child false
private def xpM1Pz1X0000001000010100 := xpM1Pz1X000000100001010.child false
private theorem pM1Pz1X0000001000010100 : Done 16 1 xpM1Pz1X0000001000010100 := ⟨by decide +kernel⟩
private def xpM1Pz1X0000001000010101 := xpM1Pz1X000000100001010.child true
private theorem pM1Pz1X0000001000010101 : Done 16 1 xpM1Pz1X0000001000010101 := ⟨by decide +kernel⟩
private theorem pM1Pz1X000000100001010 : Done 16 1 xpM1Pz1X000000100001010 :=
  Done.join (x := xpM1Pz1X000000100001010) (by decide +kernel) pM1Pz1X0000001000010100 pM1Pz1X0000001000010101
private def xpM1Pz1X000000100001011 := xpM1Pz1X00000010000101.child true
private theorem pM1Pz1X000000100001011 : Done 16 1 xpM1Pz1X000000100001011 := ⟨by decide +kernel⟩
private theorem pM1Pz1X00000010000101 : Done 16 1 xpM1Pz1X00000010000101 :=
  Done.join (x := xpM1Pz1X00000010000101) (by decide +kernel) pM1Pz1X000000100001010 pM1Pz1X000000100001011
private theorem pM1Pz1X0000001000010 : Done 16 1 xpM1Pz1X0000001000010 :=
  Done.join (x := xpM1Pz1X0000001000010) (by decide +kernel) pM1Pz1X00000010000100 pM1Pz1X00000010000101
private def xpM1Pz1X0000001000011 := xcheckJobM1PB11.child true
private def xpM1Pz1X00000010000110 := xpM1Pz1X0000001000011.child false
private theorem pM1Pz1X00000010000110 : Done 16 1 xpM1Pz1X00000010000110 := ⟨by decide +kernel⟩
private def xpM1Pz1X00000010000111 := xpM1Pz1X0000001000011.child true
private theorem pM1Pz1X00000010000111 : Done 16 1 xpM1Pz1X00000010000111 := ⟨by decide +kernel⟩
private theorem pM1Pz1X0000001000011 : Done 16 1 xpM1Pz1X0000001000011 :=
  Done.join (x := xpM1Pz1X0000001000011) (by decide +kernel) pM1Pz1X00000010000110 pM1Pz1X00000010000111
private theorem pM1Pz1X000000100001 : Done 16 1 xcheckJobM1PB11 :=
  Done.join (x := xcheckJobM1PB11) (by decide +kernel) pM1Pz1X0000001000010 pM1Pz1X0000001000011
theorem checkJobM1PB1 : Done 16 1 ((((((((((((Job.root (roots true) 1 true ordinary1).child false).child false).child false).child false).child false).child false).child true).child false).child false).child false).child false) :=
  Done.join (x := ((((((((((((Job.root (roots true) 1 true ordinary1).child false).child false).child false).child false).child false).child false).child true).child false).child false).child false).child false)) (by decide +kernel) pM1Pz1X000000100000 pM1Pz1X000000100001

#print axioms FivePairs.ChartData.checkJobM1PB1

private def xcheckJobM1PB20 := ((((((((((((Job.root (roots true) 1 true ordinary1).child false).child false).child false).child false).child false).child false).child true).child false).child false).child false).child true).child false
private def xpM1Pz2X0000001000100 := xcheckJobM1PB20.child false
private def xpM1Pz2X00000010001000 := xpM1Pz2X0000001000100.child false
private theorem pM1Pz2X00000010001000 : Done 16 1 xpM1Pz2X00000010001000 := ⟨by decide +kernel⟩
private def xpM1Pz2X00000010001001 := xpM1Pz2X0000001000100.child true
private def xpM1Pz2X000000100010010 := xpM1Pz2X00000010001001.child false
private theorem pM1Pz2X000000100010010 : Done 16 1 xpM1Pz2X000000100010010 := ⟨by decide +kernel⟩
private def xpM1Pz2X000000100010011 := xpM1Pz2X00000010001001.child true
private theorem pM1Pz2X000000100010011 : Done 16 1 xpM1Pz2X000000100010011 := ⟨by decide +kernel⟩
private theorem pM1Pz2X00000010001001 : Done 16 1 xpM1Pz2X00000010001001 :=
  Done.join (x := xpM1Pz2X00000010001001) (by decide +kernel) pM1Pz2X000000100010010 pM1Pz2X000000100010011
private theorem pM1Pz2X0000001000100 : Done 16 1 xpM1Pz2X0000001000100 :=
  Done.join (x := xpM1Pz2X0000001000100) (by decide +kernel) pM1Pz2X00000010001000 pM1Pz2X00000010001001
private def xpM1Pz2X0000001000101 := xcheckJobM1PB20.child true
private theorem pM1Pz2X0000001000101 : Done 16 1 xpM1Pz2X0000001000101 := ⟨by decide +kernel⟩
private theorem pM1Pz2X000000100010 : Done 16 1 xcheckJobM1PB20 :=
  Done.join (x := xcheckJobM1PB20) (by decide +kernel) pM1Pz2X0000001000100 pM1Pz2X0000001000101
private def xcheckJobM1PB21 := ((((((((((((Job.root (roots true) 1 true ordinary1).child false).child false).child false).child false).child false).child false).child true).child false).child false).child false).child true).child true
private def xpM1Pz2X0000001000110 := xcheckJobM1PB21.child false
private theorem pM1Pz2X0000001000110 : Done 16 1 xpM1Pz2X0000001000110 := ⟨by decide +kernel⟩
private def xpM1Pz2X0000001000111 := xcheckJobM1PB21.child true
private theorem pM1Pz2X0000001000111 : Done 16 1 xpM1Pz2X0000001000111 := ⟨by decide +kernel⟩
private theorem pM1Pz2X000000100011 : Done 16 1 xcheckJobM1PB21 :=
  Done.join (x := xcheckJobM1PB21) (by decide +kernel) pM1Pz2X0000001000110 pM1Pz2X0000001000111
theorem checkJobM1PB2 : Done 16 1 ((((((((((((Job.root (roots true) 1 true ordinary1).child false).child false).child false).child false).child false).child false).child true).child false).child false).child false).child true) :=
  Done.join (x := ((((((((((((Job.root (roots true) 1 true ordinary1).child false).child false).child false).child false).child false).child false).child true).child false).child false).child false).child true)) (by decide +kernel) pM1Pz2X000000100010 pM1Pz2X000000100011

#print axioms FivePairs.ChartData.checkJobM1PB2

end FivePairs.ChartData
