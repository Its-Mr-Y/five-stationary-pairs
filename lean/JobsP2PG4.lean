module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP2PB100 := ((((((Job.root (roots false) 2 true ordinary0).child false).child false).child false).child false).child true).child false
private def xpP2Pz10X0000100 := xcheckJobP2PB100.child false
private def xpP2Pz10X00001000 := xpP2Pz10X0000100.child false
private theorem pP2Pz10X00001000 : Done 16 2 xpP2Pz10X00001000 := ⟨by decide +kernel⟩
private def xpP2Pz10X00001001 := xpP2Pz10X0000100.child true
private def xpP2Pz10X000010010 := xpP2Pz10X00001001.child false
private def xpP2Pz10X0000100100 := xpP2Pz10X000010010.child false
private theorem pP2Pz10X0000100100 : Done 16 2 xpP2Pz10X0000100100 := ⟨by decide +kernel⟩
private def xpP2Pz10X0000100101 := xpP2Pz10X000010010.child true
private def xpP2Pz10X00001001010 := xpP2Pz10X0000100101.child false
private theorem pP2Pz10X00001001010 : Done 16 2 xpP2Pz10X00001001010 := ⟨by decide +kernel⟩
private def xpP2Pz10X00001001011 := xpP2Pz10X0000100101.child true
private theorem pP2Pz10X00001001011 : Done 16 2 xpP2Pz10X00001001011 := ⟨by decide +kernel⟩
private theorem pP2Pz10X0000100101 : Done 16 2 xpP2Pz10X0000100101 :=
  Done.join (x := xpP2Pz10X0000100101) (by decide +kernel) pP2Pz10X00001001010 pP2Pz10X00001001011
private theorem pP2Pz10X000010010 : Done 16 2 xpP2Pz10X000010010 :=
  Done.join (x := xpP2Pz10X000010010) (by decide +kernel) pP2Pz10X0000100100 pP2Pz10X0000100101
private def xpP2Pz10X000010011 := xpP2Pz10X00001001.child true
private def xpP2Pz10X0000100110 := xpP2Pz10X000010011.child false
private theorem pP2Pz10X0000100110 : Done 16 2 xpP2Pz10X0000100110 := ⟨by decide +kernel⟩
private def xpP2Pz10X0000100111 := xpP2Pz10X000010011.child true
private theorem pP2Pz10X0000100111 : Done 16 2 xpP2Pz10X0000100111 := ⟨by decide +kernel⟩
private theorem pP2Pz10X000010011 : Done 16 2 xpP2Pz10X000010011 :=
  Done.join (x := xpP2Pz10X000010011) (by decide +kernel) pP2Pz10X0000100110 pP2Pz10X0000100111
private theorem pP2Pz10X00001001 : Done 16 2 xpP2Pz10X00001001 :=
  Done.join (x := xpP2Pz10X00001001) (by decide +kernel) pP2Pz10X000010010 pP2Pz10X000010011
private theorem pP2Pz10X0000100 : Done 16 2 xpP2Pz10X0000100 :=
  Done.join (x := xpP2Pz10X0000100) (by decide +kernel) pP2Pz10X00001000 pP2Pz10X00001001
private def xpP2Pz10X0000101 := xcheckJobP2PB100.child true
private def xpP2Pz10X00001010 := xpP2Pz10X0000101.child false
private theorem pP2Pz10X00001010 : Done 16 2 xpP2Pz10X00001010 := ⟨by decide +kernel⟩
private def xpP2Pz10X00001011 := xpP2Pz10X0000101.child true
private def xpP2Pz10X000010110 := xpP2Pz10X00001011.child false
private def xpP2Pz10X0000101100 := xpP2Pz10X000010110.child false
private theorem pP2Pz10X0000101100 : Done 16 2 xpP2Pz10X0000101100 := ⟨by decide +kernel⟩
private def xpP2Pz10X0000101101 := xpP2Pz10X000010110.child true
private theorem pP2Pz10X0000101101 : Done 16 2 xpP2Pz10X0000101101 := ⟨by decide +kernel⟩
private theorem pP2Pz10X000010110 : Done 16 2 xpP2Pz10X000010110 :=
  Done.join (x := xpP2Pz10X000010110) (by decide +kernel) pP2Pz10X0000101100 pP2Pz10X0000101101
private def xpP2Pz10X000010111 := xpP2Pz10X00001011.child true
private def xpP2Pz10X0000101110 := xpP2Pz10X000010111.child false
private def xpP2Pz10X00001011100 := xpP2Pz10X0000101110.child false
private theorem pP2Pz10X00001011100 : Done 16 2 xpP2Pz10X00001011100 := ⟨by decide +kernel⟩
private def xpP2Pz10X00001011101 := xpP2Pz10X0000101110.child true
private theorem pP2Pz10X00001011101 : Done 16 2 xpP2Pz10X00001011101 := ⟨by decide +kernel⟩
private theorem pP2Pz10X0000101110 : Done 16 2 xpP2Pz10X0000101110 :=
  Done.join (x := xpP2Pz10X0000101110) (by decide +kernel) pP2Pz10X00001011100 pP2Pz10X00001011101
private def xpP2Pz10X0000101111 := xpP2Pz10X000010111.child true
private theorem pP2Pz10X0000101111 : Done 16 2 xpP2Pz10X0000101111 := ⟨by decide +kernel⟩
private theorem pP2Pz10X000010111 : Done 16 2 xpP2Pz10X000010111 :=
  Done.join (x := xpP2Pz10X000010111) (by decide +kernel) pP2Pz10X0000101110 pP2Pz10X0000101111
private theorem pP2Pz10X00001011 : Done 16 2 xpP2Pz10X00001011 :=
  Done.join (x := xpP2Pz10X00001011) (by decide +kernel) pP2Pz10X000010110 pP2Pz10X000010111
private theorem pP2Pz10X0000101 : Done 16 2 xpP2Pz10X0000101 :=
  Done.join (x := xpP2Pz10X0000101) (by decide +kernel) pP2Pz10X00001010 pP2Pz10X00001011
private theorem pP2Pz10X000010 : Done 16 2 xcheckJobP2PB100 :=
  Done.join (x := xcheckJobP2PB100) (by decide +kernel) pP2Pz10X0000100 pP2Pz10X0000101
private def xcheckJobP2PB101 := ((((((Job.root (roots false) 2 true ordinary0).child false).child false).child false).child false).child true).child true
private theorem pP2Pz10X000011 : Done 16 2 xcheckJobP2PB101 := ⟨by decide +kernel⟩
theorem checkJobP2PB10 : Done 16 2 ((((((Job.root (roots false) 2 true ordinary0).child false).child false).child false).child false).child true) :=
  Done.join (x := ((((((Job.root (roots false) 2 true ordinary0).child false).child false).child false).child false).child true)) (by decide +kernel) pP2Pz10X000010 pP2Pz10X000011

#print axioms FivePairs.ChartData.checkJobP2PB10

private def xcheckJobP2PB110 := (((((Job.root (roots false) 2 true ordinary0).child false).child false).child false).child true).child false
private def xpP2Pz11X000100 := xcheckJobP2PB110.child false
private theorem pP2Pz11X000100 : Done 16 2 xpP2Pz11X000100 := ⟨by decide +kernel⟩
private def xpP2Pz11X000101 := xcheckJobP2PB110.child true
private def xpP2Pz11X0001010 := xpP2Pz11X000101.child false
private def xpP2Pz11X00010100 := xpP2Pz11X0001010.child false
private def xpP2Pz11X000101000 := xpP2Pz11X00010100.child false
private theorem pP2Pz11X000101000 : Done 16 2 xpP2Pz11X000101000 := ⟨by decide +kernel⟩
private def xpP2Pz11X000101001 := xpP2Pz11X00010100.child true
private def xpP2Pz11X0001010010 := xpP2Pz11X000101001.child false
private theorem pP2Pz11X0001010010 : Done 16 2 xpP2Pz11X0001010010 := ⟨by decide +kernel⟩
private def xpP2Pz11X0001010011 := xpP2Pz11X000101001.child true
private theorem pP2Pz11X0001010011 : Done 16 2 xpP2Pz11X0001010011 := ⟨by decide +kernel⟩
private theorem pP2Pz11X000101001 : Done 16 2 xpP2Pz11X000101001 :=
  Done.join (x := xpP2Pz11X000101001) (by decide +kernel) pP2Pz11X0001010010 pP2Pz11X0001010011
private theorem pP2Pz11X00010100 : Done 16 2 xpP2Pz11X00010100 :=
  Done.join (x := xpP2Pz11X00010100) (by decide +kernel) pP2Pz11X000101000 pP2Pz11X000101001
private def xpP2Pz11X00010101 := xpP2Pz11X0001010.child true
private theorem pP2Pz11X00010101 : Done 16 2 xpP2Pz11X00010101 := ⟨by decide +kernel⟩
private theorem pP2Pz11X0001010 : Done 16 2 xpP2Pz11X0001010 :=
  Done.join (x := xpP2Pz11X0001010) (by decide +kernel) pP2Pz11X00010100 pP2Pz11X00010101
private def xpP2Pz11X0001011 := xpP2Pz11X000101.child true
private theorem pP2Pz11X0001011 : Done 16 2 xpP2Pz11X0001011 := ⟨by decide +kernel⟩
private theorem pP2Pz11X000101 : Done 16 2 xpP2Pz11X000101 :=
  Done.join (x := xpP2Pz11X000101) (by decide +kernel) pP2Pz11X0001010 pP2Pz11X0001011
private theorem pP2Pz11X00010 : Done 16 2 xcheckJobP2PB110 :=
  Done.join (x := xcheckJobP2PB110) (by decide +kernel) pP2Pz11X000100 pP2Pz11X000101
private def xcheckJobP2PB111 := (((((Job.root (roots false) 2 true ordinary0).child false).child false).child false).child true).child true
private theorem pP2Pz11X00011 : Done 16 2 xcheckJobP2PB111 := ⟨by decide +kernel⟩
theorem checkJobP2PB11 : Done 16 2 (((((Job.root (roots false) 2 true ordinary0).child false).child false).child false).child true) :=
  Done.join (x := (((((Job.root (roots false) 2 true ordinary0).child false).child false).child false).child true)) (by decide +kernel) pP2Pz11X00010 pP2Pz11X00011

#print axioms FivePairs.ChartData.checkJobP2PB11

end FivePairs.ChartData
