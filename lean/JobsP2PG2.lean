module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP2PB40 := ((((((((((((Job.root (roots false) 2 true ordinary0).child false).child false).child false).child false).child false).child false).child true).child false).child false).child true).child true).child false
private theorem pP2Pz4X000000100110 : Done 16 2 xcheckJobP2PB40 := ⟨by decide +kernel⟩
private def xcheckJobP2PB41 := ((((((((((((Job.root (roots false) 2 true ordinary0).child false).child false).child false).child false).child false).child false).child true).child false).child false).child true).child true).child true
private theorem pP2Pz4X000000100111 : Done 16 2 xcheckJobP2PB41 := ⟨by decide +kernel⟩
theorem checkJobP2PB4 : Done 16 2 ((((((((((((Job.root (roots false) 2 true ordinary0).child false).child false).child false).child false).child false).child false).child true).child false).child false).child true).child true) :=
  Done.join (x := ((((((((((((Job.root (roots false) 2 true ordinary0).child false).child false).child false).child false).child false).child false).child true).child false).child false).child true).child true)) (by decide +kernel) pP2Pz4X000000100110 pP2Pz4X000000100111

#print axioms FivePairs.ChartData.checkJobP2PB4

private def xcheckJobP2PB50 := ((((((((((((Job.root (roots false) 2 true ordinary0).child false).child false).child false).child false).child false).child false).child true).child false).child true).child false).child false).child false
private def xpP2Pz5X0000001010000 := xcheckJobP2PB50.child false
private def xpP2Pz5X00000010100000 := xpP2Pz5X0000001010000.child false
private theorem pP2Pz5X00000010100000 : Done 16 2 xpP2Pz5X00000010100000 := ⟨by decide +kernel⟩
private def xpP2Pz5X00000010100001 := xpP2Pz5X0000001010000.child true
private theorem pP2Pz5X00000010100001 : Done 16 2 xpP2Pz5X00000010100001 := ⟨by decide +kernel⟩
private theorem pP2Pz5X0000001010000 : Done 16 2 xpP2Pz5X0000001010000 :=
  Done.join (x := xpP2Pz5X0000001010000) (by decide +kernel) pP2Pz5X00000010100000 pP2Pz5X00000010100001
private def xpP2Pz5X0000001010001 := xcheckJobP2PB50.child true
private theorem pP2Pz5X0000001010001 : Done 16 2 xpP2Pz5X0000001010001 := ⟨by decide +kernel⟩
private theorem pP2Pz5X000000101000 : Done 16 2 xcheckJobP2PB50 :=
  Done.join (x := xcheckJobP2PB50) (by decide +kernel) pP2Pz5X0000001010000 pP2Pz5X0000001010001
private def xcheckJobP2PB51 := ((((((((((((Job.root (roots false) 2 true ordinary0).child false).child false).child false).child false).child false).child false).child true).child false).child true).child false).child false).child true
private def xpP2Pz5X0000001010010 := xcheckJobP2PB51.child false
private def xpP2Pz5X00000010100100 := xpP2Pz5X0000001010010.child false
private def xpP2Pz5X000000101001000 := xpP2Pz5X00000010100100.child false
private theorem pP2Pz5X000000101001000 : Done 16 2 xpP2Pz5X000000101001000 := ⟨by decide +kernel⟩
private def xpP2Pz5X000000101001001 := xpP2Pz5X00000010100100.child true
private theorem pP2Pz5X000000101001001 : Done 16 2 xpP2Pz5X000000101001001 := ⟨by decide +kernel⟩
private theorem pP2Pz5X00000010100100 : Done 16 2 xpP2Pz5X00000010100100 :=
  Done.join (x := xpP2Pz5X00000010100100) (by decide +kernel) pP2Pz5X000000101001000 pP2Pz5X000000101001001
private def xpP2Pz5X00000010100101 := xpP2Pz5X0000001010010.child true
private def xpP2Pz5X000000101001010 := xpP2Pz5X00000010100101.child false
private theorem pP2Pz5X000000101001010 : Done 16 2 xpP2Pz5X000000101001010 := ⟨by decide +kernel⟩
private def xpP2Pz5X000000101001011 := xpP2Pz5X00000010100101.child true
private theorem pP2Pz5X000000101001011 : Done 16 2 xpP2Pz5X000000101001011 := ⟨by decide +kernel⟩
private theorem pP2Pz5X00000010100101 : Done 16 2 xpP2Pz5X00000010100101 :=
  Done.join (x := xpP2Pz5X00000010100101) (by decide +kernel) pP2Pz5X000000101001010 pP2Pz5X000000101001011
private theorem pP2Pz5X0000001010010 : Done 16 2 xpP2Pz5X0000001010010 :=
  Done.join (x := xpP2Pz5X0000001010010) (by decide +kernel) pP2Pz5X00000010100100 pP2Pz5X00000010100101
private def xpP2Pz5X0000001010011 := xcheckJobP2PB51.child true
private theorem pP2Pz5X0000001010011 : Done 16 2 xpP2Pz5X0000001010011 := ⟨by decide +kernel⟩
private theorem pP2Pz5X000000101001 : Done 16 2 xcheckJobP2PB51 :=
  Done.join (x := xcheckJobP2PB51) (by decide +kernel) pP2Pz5X0000001010010 pP2Pz5X0000001010011
theorem checkJobP2PB5 : Done 16 2 ((((((((((((Job.root (roots false) 2 true ordinary0).child false).child false).child false).child false).child false).child false).child true).child false).child true).child false).child false) :=
  Done.join (x := ((((((((((((Job.root (roots false) 2 true ordinary0).child false).child false).child false).child false).child false).child false).child true).child false).child true).child false).child false)) (by decide +kernel) pP2Pz5X000000101000 pP2Pz5X000000101001

#print axioms FivePairs.ChartData.checkJobP2PB5

private def xcheckJobP2PB60 := ((((((((((((Job.root (roots false) 2 true ordinary0).child false).child false).child false).child false).child false).child false).child true).child false).child true).child false).child true).child false
private def xpP2Pz6X0000001010100 := xcheckJobP2PB60.child false
private def xpP2Pz6X00000010101000 := xpP2Pz6X0000001010100.child false
private theorem pP2Pz6X00000010101000 : Done 16 2 xpP2Pz6X00000010101000 := ⟨by decide +kernel⟩
private def xpP2Pz6X00000010101001 := xpP2Pz6X0000001010100.child true
private theorem pP2Pz6X00000010101001 : Done 16 2 xpP2Pz6X00000010101001 := ⟨by decide +kernel⟩
private theorem pP2Pz6X0000001010100 : Done 16 2 xpP2Pz6X0000001010100 :=
  Done.join (x := xpP2Pz6X0000001010100) (by decide +kernel) pP2Pz6X00000010101000 pP2Pz6X00000010101001
private def xpP2Pz6X0000001010101 := xcheckJobP2PB60.child true
private theorem pP2Pz6X0000001010101 : Done 16 2 xpP2Pz6X0000001010101 := ⟨by decide +kernel⟩
private theorem pP2Pz6X000000101010 : Done 16 2 xcheckJobP2PB60 :=
  Done.join (x := xcheckJobP2PB60) (by decide +kernel) pP2Pz6X0000001010100 pP2Pz6X0000001010101
private def xcheckJobP2PB61 := ((((((((((((Job.root (roots false) 2 true ordinary0).child false).child false).child false).child false).child false).child false).child true).child false).child true).child false).child true).child true
private def xpP2Pz6X0000001010110 := xcheckJobP2PB61.child false
private def xpP2Pz6X00000010101100 := xpP2Pz6X0000001010110.child false
private theorem pP2Pz6X00000010101100 : Done 16 2 xpP2Pz6X00000010101100 := ⟨by decide +kernel⟩
private def xpP2Pz6X00000010101101 := xpP2Pz6X0000001010110.child true
private def xpP2Pz6X000000101011010 := xpP2Pz6X00000010101101.child false
private theorem pP2Pz6X000000101011010 : Done 16 2 xpP2Pz6X000000101011010 := ⟨by decide +kernel⟩
private def xpP2Pz6X000000101011011 := xpP2Pz6X00000010101101.child true
private theorem pP2Pz6X000000101011011 : Done 16 2 xpP2Pz6X000000101011011 := ⟨by decide +kernel⟩
private theorem pP2Pz6X00000010101101 : Done 16 2 xpP2Pz6X00000010101101 :=
  Done.join (x := xpP2Pz6X00000010101101) (by decide +kernel) pP2Pz6X000000101011010 pP2Pz6X000000101011011
private theorem pP2Pz6X0000001010110 : Done 16 2 xpP2Pz6X0000001010110 :=
  Done.join (x := xpP2Pz6X0000001010110) (by decide +kernel) pP2Pz6X00000010101100 pP2Pz6X00000010101101
private def xpP2Pz6X0000001010111 := xcheckJobP2PB61.child true
private theorem pP2Pz6X0000001010111 : Done 16 2 xpP2Pz6X0000001010111 := ⟨by decide +kernel⟩
private theorem pP2Pz6X000000101011 : Done 16 2 xcheckJobP2PB61 :=
  Done.join (x := xcheckJobP2PB61) (by decide +kernel) pP2Pz6X0000001010110 pP2Pz6X0000001010111
theorem checkJobP2PB6 : Done 16 2 ((((((((((((Job.root (roots false) 2 true ordinary0).child false).child false).child false).child false).child false).child false).child true).child false).child true).child false).child true) :=
  Done.join (x := ((((((((((((Job.root (roots false) 2 true ordinary0).child false).child false).child false).child false).child false).child false).child true).child false).child true).child false).child true)) (by decide +kernel) pP2Pz6X000000101010 pP2Pz6X000000101011

#print axioms FivePairs.ChartData.checkJobP2PB6

theorem checkJobP2PB7 : Done 16 2 (((((((((((Job.root (roots false) 2 true ordinary0).child false).child false).child false).child false).child false).child false).child true).child false).child true).child true) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobP2PB7

end FivePairs.ChartData
