module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP4PB10 := ((((Job.root (roots false) 4 true ordinary0).child false).child false).child true).child false
private def xpP4Pz1X00100 := xcheckJobP4PB10.child false
private def xpP4Pz1X001000 := xpP4Pz1X00100.child false
private def xpP4Pz1X0010000 := xpP4Pz1X001000.child false
private def xpP4Pz1X00100000 := xpP4Pz1X0010000.child false
private theorem pP4Pz1X00100000 : Done 16 4 xpP4Pz1X00100000 := ⟨by decide +kernel⟩
private def xpP4Pz1X00100001 := xpP4Pz1X0010000.child true
private theorem pP4Pz1X00100001 : Done 16 4 xpP4Pz1X00100001 := ⟨by decide +kernel⟩
private theorem pP4Pz1X0010000 : Done 16 4 xpP4Pz1X0010000 :=
  Done.join (x := xpP4Pz1X0010000) (by decide +kernel) pP4Pz1X00100000 pP4Pz1X00100001
private def xpP4Pz1X0010001 := xpP4Pz1X001000.child true
private def xpP4Pz1X00100010 := xpP4Pz1X0010001.child false
private def xpP4Pz1X001000100 := xpP4Pz1X00100010.child false
private def xpP4Pz1X0010001000 := xpP4Pz1X001000100.child false
private def xpP4Pz1X00100010000 := xpP4Pz1X0010001000.child false
private theorem pP4Pz1X00100010000 : Done 16 4 xpP4Pz1X00100010000 := ⟨by decide +kernel⟩
private def xpP4Pz1X00100010001 := xpP4Pz1X0010001000.child true
private theorem pP4Pz1X00100010001 : Done 16 4 xpP4Pz1X00100010001 := ⟨by decide +kernel⟩
private theorem pP4Pz1X0010001000 : Done 16 4 xpP4Pz1X0010001000 :=
  Done.join (x := xpP4Pz1X0010001000) (by decide +kernel) pP4Pz1X00100010000 pP4Pz1X00100010001
private def xpP4Pz1X0010001001 := xpP4Pz1X001000100.child true
private theorem pP4Pz1X0010001001 : Done 16 4 xpP4Pz1X0010001001 := ⟨by decide +kernel⟩
private theorem pP4Pz1X001000100 : Done 16 4 xpP4Pz1X001000100 :=
  Done.join (x := xpP4Pz1X001000100) (by decide +kernel) pP4Pz1X0010001000 pP4Pz1X0010001001
private def xpP4Pz1X001000101 := xpP4Pz1X00100010.child true
private theorem pP4Pz1X001000101 : Done 16 4 xpP4Pz1X001000101 := ⟨by decide +kernel⟩
private theorem pP4Pz1X00100010 : Done 16 4 xpP4Pz1X00100010 :=
  Done.join (x := xpP4Pz1X00100010) (by decide +kernel) pP4Pz1X001000100 pP4Pz1X001000101
private def xpP4Pz1X00100011 := xpP4Pz1X0010001.child true
private theorem pP4Pz1X00100011 : Done 16 4 xpP4Pz1X00100011 := ⟨by decide +kernel⟩
private theorem pP4Pz1X0010001 : Done 16 4 xpP4Pz1X0010001 :=
  Done.join (x := xpP4Pz1X0010001) (by decide +kernel) pP4Pz1X00100010 pP4Pz1X00100011
private theorem pP4Pz1X001000 : Done 16 4 xpP4Pz1X001000 :=
  Done.join (x := xpP4Pz1X001000) (by decide +kernel) pP4Pz1X0010000 pP4Pz1X0010001
private def xpP4Pz1X001001 := xpP4Pz1X00100.child true
private def xpP4Pz1X0010010 := xpP4Pz1X001001.child false
private theorem pP4Pz1X0010010 : Done 16 4 xpP4Pz1X0010010 := ⟨by decide +kernel⟩
private def xpP4Pz1X0010011 := xpP4Pz1X001001.child true
private theorem pP4Pz1X0010011 : Done 16 4 xpP4Pz1X0010011 := ⟨by decide +kernel⟩
private theorem pP4Pz1X001001 : Done 16 4 xpP4Pz1X001001 :=
  Done.join (x := xpP4Pz1X001001) (by decide +kernel) pP4Pz1X0010010 pP4Pz1X0010011
private theorem pP4Pz1X00100 : Done 16 4 xpP4Pz1X00100 :=
  Done.join (x := xpP4Pz1X00100) (by decide +kernel) pP4Pz1X001000 pP4Pz1X001001
private def xpP4Pz1X00101 := xcheckJobP4PB10.child true
private def xpP4Pz1X001010 := xpP4Pz1X00101.child false
private def xpP4Pz1X0010100 := xpP4Pz1X001010.child false
private theorem pP4Pz1X0010100 : Done 16 4 xpP4Pz1X0010100 := ⟨by decide +kernel⟩
private def xpP4Pz1X0010101 := xpP4Pz1X001010.child true
private def xpP4Pz1X00101010 := xpP4Pz1X0010101.child false
private theorem pP4Pz1X00101010 : Done 16 4 xpP4Pz1X00101010 := ⟨by decide +kernel⟩
private def xpP4Pz1X00101011 := xpP4Pz1X0010101.child true
private def xpP4Pz1X001010110 := xpP4Pz1X00101011.child false
private theorem pP4Pz1X001010110 : Done 16 4 xpP4Pz1X001010110 := ⟨by decide +kernel⟩
private def xpP4Pz1X001010111 := xpP4Pz1X00101011.child true
private theorem pP4Pz1X001010111 : Done 16 4 xpP4Pz1X001010111 := ⟨by decide +kernel⟩
private theorem pP4Pz1X00101011 : Done 16 4 xpP4Pz1X00101011 :=
  Done.join (x := xpP4Pz1X00101011) (by decide +kernel) pP4Pz1X001010110 pP4Pz1X001010111
private theorem pP4Pz1X0010101 : Done 16 4 xpP4Pz1X0010101 :=
  Done.join (x := xpP4Pz1X0010101) (by decide +kernel) pP4Pz1X00101010 pP4Pz1X00101011
private theorem pP4Pz1X001010 : Done 16 4 xpP4Pz1X001010 :=
  Done.join (x := xpP4Pz1X001010) (by decide +kernel) pP4Pz1X0010100 pP4Pz1X0010101
private def xpP4Pz1X001011 := xpP4Pz1X00101.child true
private theorem pP4Pz1X001011 : Done 16 4 xpP4Pz1X001011 := ⟨by decide +kernel⟩
private theorem pP4Pz1X00101 : Done 16 4 xpP4Pz1X00101 :=
  Done.join (x := xpP4Pz1X00101) (by decide +kernel) pP4Pz1X001010 pP4Pz1X001011
private theorem pP4Pz1X0010 : Done 16 4 xcheckJobP4PB10 :=
  Done.join (x := xcheckJobP4PB10) (by decide +kernel) pP4Pz1X00100 pP4Pz1X00101
private def xcheckJobP4PB11 := ((((Job.root (roots false) 4 true ordinary0).child false).child false).child true).child true
private theorem pP4Pz1X0011 : Done 16 4 xcheckJobP4PB11 := ⟨by decide +kernel⟩
theorem checkJobP4PB1 : Done 16 4 ((((Job.root (roots false) 4 true ordinary0).child false).child false).child true) :=
  Done.join (x := ((((Job.root (roots false) 4 true ordinary0).child false).child false).child true)) (by decide +kernel) pP4Pz1X0010 pP4Pz1X0011

#print axioms FivePairs.ChartData.checkJobP4PB1

private def xcheckJobP4PB20 := (((Job.root (roots false) 4 true ordinary0).child false).child true).child false
private def xpP4Pz2X0100 := xcheckJobP4PB20.child false
private theorem pP4Pz2X0100 : Done 16 4 xpP4Pz2X0100 := ⟨by decide +kernel⟩
private def xpP4Pz2X0101 := xcheckJobP4PB20.child true
private def xpP4Pz2X01010 := xpP4Pz2X0101.child false
private def xpP4Pz2X010100 := xpP4Pz2X01010.child false
private theorem pP4Pz2X010100 : Done 16 4 xpP4Pz2X010100 := ⟨by decide +kernel⟩
private def xpP4Pz2X010101 := xpP4Pz2X01010.child true
private theorem pP4Pz2X010101 : Done 16 4 xpP4Pz2X010101 := ⟨by decide +kernel⟩
private theorem pP4Pz2X01010 : Done 16 4 xpP4Pz2X01010 :=
  Done.join (x := xpP4Pz2X01010) (by decide +kernel) pP4Pz2X010100 pP4Pz2X010101
private def xpP4Pz2X01011 := xpP4Pz2X0101.child true
private theorem pP4Pz2X01011 : Done 16 4 xpP4Pz2X01011 := ⟨by decide +kernel⟩
private theorem pP4Pz2X0101 : Done 16 4 xpP4Pz2X0101 :=
  Done.join (x := xpP4Pz2X0101) (by decide +kernel) pP4Pz2X01010 pP4Pz2X01011
private theorem pP4Pz2X010 : Done 16 4 xcheckJobP4PB20 :=
  Done.join (x := xcheckJobP4PB20) (by decide +kernel) pP4Pz2X0100 pP4Pz2X0101
private def xcheckJobP4PB21 := (((Job.root (roots false) 4 true ordinary0).child false).child true).child true
private theorem pP4Pz2X011 : Done 16 4 xcheckJobP4PB21 := ⟨by decide +kernel⟩
theorem checkJobP4PB2 : Done 16 4 (((Job.root (roots false) 4 true ordinary0).child false).child true) :=
  Done.join (x := (((Job.root (roots false) 4 true ordinary0).child false).child true)) (by decide +kernel) pP4Pz2X010 pP4Pz2X011

#print axioms FivePairs.ChartData.checkJobP4PB2

end FivePairs.ChartData
