module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobM1PB60 := ((((((Job.root (roots true) 1 true ordinary1).child false).child false).child false).child false).child true).child false
private def xpM1Pz6X0000100 := xcheckJobM1PB60.child false
private def xpM1Pz6X00001000 := xpM1Pz6X0000100.child false
private def xpM1Pz6X000010000 := xpM1Pz6X00001000.child false
private def xpM1Pz6X0000100000 := xpM1Pz6X000010000.child false
private theorem pM1Pz6X0000100000 : Done 16 1 xpM1Pz6X0000100000 := ⟨by decide +kernel⟩
private def xpM1Pz6X0000100001 := xpM1Pz6X000010000.child true
private theorem pM1Pz6X0000100001 : Done 16 1 xpM1Pz6X0000100001 := ⟨by decide +kernel⟩
private theorem pM1Pz6X000010000 : Done 16 1 xpM1Pz6X000010000 :=
  Done.join (x := xpM1Pz6X000010000) (by decide +kernel) pM1Pz6X0000100000 pM1Pz6X0000100001
private def xpM1Pz6X000010001 := xpM1Pz6X00001000.child true
private theorem pM1Pz6X000010001 : Done 16 1 xpM1Pz6X000010001 := ⟨by decide +kernel⟩
private theorem pM1Pz6X00001000 : Done 16 1 xpM1Pz6X00001000 :=
  Done.join (x := xpM1Pz6X00001000) (by decide +kernel) pM1Pz6X000010000 pM1Pz6X000010001
private def xpM1Pz6X00001001 := xpM1Pz6X0000100.child true
private def xpM1Pz6X000010010 := xpM1Pz6X00001001.child false
private theorem pM1Pz6X000010010 : Done 16 1 xpM1Pz6X000010010 := ⟨by decide +kernel⟩
private def xpM1Pz6X000010011 := xpM1Pz6X00001001.child true
private theorem pM1Pz6X000010011 : Done 16 1 xpM1Pz6X000010011 := ⟨by decide +kernel⟩
private theorem pM1Pz6X00001001 : Done 16 1 xpM1Pz6X00001001 :=
  Done.join (x := xpM1Pz6X00001001) (by decide +kernel) pM1Pz6X000010010 pM1Pz6X000010011
private theorem pM1Pz6X0000100 : Done 16 1 xpM1Pz6X0000100 :=
  Done.join (x := xpM1Pz6X0000100) (by decide +kernel) pM1Pz6X00001000 pM1Pz6X00001001
private def xpM1Pz6X0000101 := xcheckJobM1PB60.child true
private def xpM1Pz6X00001010 := xpM1Pz6X0000101.child false
private def xpM1Pz6X000010100 := xpM1Pz6X00001010.child false
private def xpM1Pz6X0000101000 := xpM1Pz6X000010100.child false
private theorem pM1Pz6X0000101000 : Done 16 1 xpM1Pz6X0000101000 := ⟨by decide +kernel⟩
private def xpM1Pz6X0000101001 := xpM1Pz6X000010100.child true
private def xpM1Pz6X00001010010 := xpM1Pz6X0000101001.child false
private theorem pM1Pz6X00001010010 : Done 16 1 xpM1Pz6X00001010010 := ⟨by decide +kernel⟩
private def xpM1Pz6X00001010011 := xpM1Pz6X0000101001.child true
private theorem pM1Pz6X00001010011 : Done 16 1 xpM1Pz6X00001010011 := ⟨by decide +kernel⟩
private theorem pM1Pz6X0000101001 : Done 16 1 xpM1Pz6X0000101001 :=
  Done.join (x := xpM1Pz6X0000101001) (by decide +kernel) pM1Pz6X00001010010 pM1Pz6X00001010011
private theorem pM1Pz6X000010100 : Done 16 1 xpM1Pz6X000010100 :=
  Done.join (x := xpM1Pz6X000010100) (by decide +kernel) pM1Pz6X0000101000 pM1Pz6X0000101001
private def xpM1Pz6X000010101 := xpM1Pz6X00001010.child true
private theorem pM1Pz6X000010101 : Done 16 1 xpM1Pz6X000010101 := ⟨by decide +kernel⟩
private theorem pM1Pz6X00001010 : Done 16 1 xpM1Pz6X00001010 :=
  Done.join (x := xpM1Pz6X00001010) (by decide +kernel) pM1Pz6X000010100 pM1Pz6X000010101
private def xpM1Pz6X00001011 := xpM1Pz6X0000101.child true
private def xpM1Pz6X000010110 := xpM1Pz6X00001011.child false
private def xpM1Pz6X0000101100 := xpM1Pz6X000010110.child false
private theorem pM1Pz6X0000101100 : Done 16 1 xpM1Pz6X0000101100 := ⟨by decide +kernel⟩
private def xpM1Pz6X0000101101 := xpM1Pz6X000010110.child true
private theorem pM1Pz6X0000101101 : Done 16 1 xpM1Pz6X0000101101 := ⟨by decide +kernel⟩
private theorem pM1Pz6X000010110 : Done 16 1 xpM1Pz6X000010110 :=
  Done.join (x := xpM1Pz6X000010110) (by decide +kernel) pM1Pz6X0000101100 pM1Pz6X0000101101
private def xpM1Pz6X000010111 := xpM1Pz6X00001011.child true
private theorem pM1Pz6X000010111 : Done 16 1 xpM1Pz6X000010111 := ⟨by decide +kernel⟩
private theorem pM1Pz6X00001011 : Done 16 1 xpM1Pz6X00001011 :=
  Done.join (x := xpM1Pz6X00001011) (by decide +kernel) pM1Pz6X000010110 pM1Pz6X000010111
private theorem pM1Pz6X0000101 : Done 16 1 xpM1Pz6X0000101 :=
  Done.join (x := xpM1Pz6X0000101) (by decide +kernel) pM1Pz6X00001010 pM1Pz6X00001011
private theorem pM1Pz6X000010 : Done 16 1 xcheckJobM1PB60 :=
  Done.join (x := xcheckJobM1PB60) (by decide +kernel) pM1Pz6X0000100 pM1Pz6X0000101
private def xcheckJobM1PB61 := ((((((Job.root (roots true) 1 true ordinary1).child false).child false).child false).child false).child true).child true
private theorem pM1Pz6X000011 : Done 16 1 xcheckJobM1PB61 := ⟨by decide +kernel⟩
theorem checkJobM1PB6 : Done 16 1 ((((((Job.root (roots true) 1 true ordinary1).child false).child false).child false).child false).child true) :=
  Done.join (x := ((((((Job.root (roots true) 1 true ordinary1).child false).child false).child false).child false).child true)) (by decide +kernel) pM1Pz6X000010 pM1Pz6X000011

#print axioms FivePairs.ChartData.checkJobM1PB6

end FivePairs.ChartData
