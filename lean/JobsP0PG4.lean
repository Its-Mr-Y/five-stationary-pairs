module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP0PB110 := ((((((Job.root (roots false) 0 true ordinary0).child false).child false).child true).child false).child true).child false
private def xpP0Pz11X0010100 := xcheckJobP0PB110.child false
private def xpP0Pz11X00101000 := xpP0Pz11X0010100.child false
private theorem pP0Pz11X00101000 : Done 16 0 xpP0Pz11X00101000 := ⟨by decide +kernel⟩
private def xpP0Pz11X00101001 := xpP0Pz11X0010100.child true
private def xpP0Pz11X001010010 := xpP0Pz11X00101001.child false
private def xpP0Pz11X0010100100 := xpP0Pz11X001010010.child false
private theorem pP0Pz11X0010100100 : Done 16 0 xpP0Pz11X0010100100 := ⟨by decide +kernel⟩
private def xpP0Pz11X0010100101 := xpP0Pz11X001010010.child true
private def xpP0Pz11X00101001010 := xpP0Pz11X0010100101.child false
private def xpP0Pz11X001010010100 := xpP0Pz11X00101001010.child false
private theorem pP0Pz11X001010010100 : Done 16 0 xpP0Pz11X001010010100 := ⟨by decide +kernel⟩
private def xpP0Pz11X001010010101 := xpP0Pz11X00101001010.child true
private theorem pP0Pz11X001010010101 : Done 16 0 xpP0Pz11X001010010101 := ⟨by decide +kernel⟩
private theorem pP0Pz11X00101001010 : Done 16 0 xpP0Pz11X00101001010 :=
  Done.join (x := xpP0Pz11X00101001010) (by decide +kernel) pP0Pz11X001010010100 pP0Pz11X001010010101
private def xpP0Pz11X00101001011 := xpP0Pz11X0010100101.child true
private theorem pP0Pz11X00101001011 : Done 16 0 xpP0Pz11X00101001011 := ⟨by decide +kernel⟩
private theorem pP0Pz11X0010100101 : Done 16 0 xpP0Pz11X0010100101 :=
  Done.join (x := xpP0Pz11X0010100101) (by decide +kernel) pP0Pz11X00101001010 pP0Pz11X00101001011
private theorem pP0Pz11X001010010 : Done 16 0 xpP0Pz11X001010010 :=
  Done.join (x := xpP0Pz11X001010010) (by decide +kernel) pP0Pz11X0010100100 pP0Pz11X0010100101
private def xpP0Pz11X001010011 := xpP0Pz11X00101001.child true
private def xpP0Pz11X0010100110 := xpP0Pz11X001010011.child false
private theorem pP0Pz11X0010100110 : Done 16 0 xpP0Pz11X0010100110 := ⟨by decide +kernel⟩
private def xpP0Pz11X0010100111 := xpP0Pz11X001010011.child true
private theorem pP0Pz11X0010100111 : Done 16 0 xpP0Pz11X0010100111 := ⟨by decide +kernel⟩
private theorem pP0Pz11X001010011 : Done 16 0 xpP0Pz11X001010011 :=
  Done.join (x := xpP0Pz11X001010011) (by decide +kernel) pP0Pz11X0010100110 pP0Pz11X0010100111
private theorem pP0Pz11X00101001 : Done 16 0 xpP0Pz11X00101001 :=
  Done.join (x := xpP0Pz11X00101001) (by decide +kernel) pP0Pz11X001010010 pP0Pz11X001010011
private theorem pP0Pz11X0010100 : Done 16 0 xpP0Pz11X0010100 :=
  Done.join (x := xpP0Pz11X0010100) (by decide +kernel) pP0Pz11X00101000 pP0Pz11X00101001
private def xpP0Pz11X0010101 := xcheckJobP0PB110.child true
private def xpP0Pz11X00101010 := xpP0Pz11X0010101.child false
private theorem pP0Pz11X00101010 : Done 16 0 xpP0Pz11X00101010 := ⟨by decide +kernel⟩
private def xpP0Pz11X00101011 := xpP0Pz11X0010101.child true
private def xpP0Pz11X001010110 := xpP0Pz11X00101011.child false
private def xpP0Pz11X0010101100 := xpP0Pz11X001010110.child false
private theorem pP0Pz11X0010101100 : Done 16 0 xpP0Pz11X0010101100 := ⟨by decide +kernel⟩
private def xpP0Pz11X0010101101 := xpP0Pz11X001010110.child true
private theorem pP0Pz11X0010101101 : Done 16 0 xpP0Pz11X0010101101 := ⟨by decide +kernel⟩
private theorem pP0Pz11X001010110 : Done 16 0 xpP0Pz11X001010110 :=
  Done.join (x := xpP0Pz11X001010110) (by decide +kernel) pP0Pz11X0010101100 pP0Pz11X0010101101
private def xpP0Pz11X001010111 := xpP0Pz11X00101011.child true
private theorem pP0Pz11X001010111 : Done 16 0 xpP0Pz11X001010111 := ⟨by decide +kernel⟩
private theorem pP0Pz11X00101011 : Done 16 0 xpP0Pz11X00101011 :=
  Done.join (x := xpP0Pz11X00101011) (by decide +kernel) pP0Pz11X001010110 pP0Pz11X001010111
private theorem pP0Pz11X0010101 : Done 16 0 xpP0Pz11X0010101 :=
  Done.join (x := xpP0Pz11X0010101) (by decide +kernel) pP0Pz11X00101010 pP0Pz11X00101011
private theorem pP0Pz11X001010 : Done 16 0 xcheckJobP0PB110 :=
  Done.join (x := xcheckJobP0PB110) (by decide +kernel) pP0Pz11X0010100 pP0Pz11X0010101
private def xcheckJobP0PB111 := ((((((Job.root (roots false) 0 true ordinary0).child false).child false).child true).child false).child true).child true
private def xpP0Pz11X0010110 := xcheckJobP0PB111.child false
private theorem pP0Pz11X0010110 : Done 16 0 xpP0Pz11X0010110 := ⟨by decide +kernel⟩
private def xpP0Pz11X0010111 := xcheckJobP0PB111.child true
private theorem pP0Pz11X0010111 : Done 16 0 xpP0Pz11X0010111 := ⟨by decide +kernel⟩
private theorem pP0Pz11X001011 : Done 16 0 xcheckJobP0PB111 :=
  Done.join (x := xcheckJobP0PB111) (by decide +kernel) pP0Pz11X0010110 pP0Pz11X0010111
theorem checkJobP0PB11 : Done 16 0 ((((((Job.root (roots false) 0 true ordinary0).child false).child false).child true).child false).child true) :=
  Done.join (x := ((((((Job.root (roots false) 0 true ordinary0).child false).child false).child true).child false).child true)) (by decide +kernel) pP0Pz11X001010 pP0Pz11X001011

#print axioms FivePairs.ChartData.checkJobP0PB11

theorem checkJobP0PB12 : Done 16 0 (((((Job.root (roots false) 0 true ordinary0).child false).child false).child true).child true) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobP0PB12

private def xcheckJobP0PB130 := (((((((Job.root (roots false) 0 true ordinary0).child false).child true).child false).child true).child false).child false).child false
private def xpP0Pz13X01010000 := xcheckJobP0PB130.child false
private def xpP0Pz13X010100000 := xpP0Pz13X01010000.child false
private theorem pP0Pz13X010100000 : Done 16 0 xpP0Pz13X010100000 := ⟨by decide +kernel⟩
private def xpP0Pz13X010100001 := xpP0Pz13X01010000.child true
private theorem pP0Pz13X010100001 : Done 16 0 xpP0Pz13X010100001 := ⟨by decide +kernel⟩
private theorem pP0Pz13X01010000 : Done 16 0 xpP0Pz13X01010000 :=
  Done.join (x := xpP0Pz13X01010000) (by decide +kernel) pP0Pz13X010100000 pP0Pz13X010100001
private def xpP0Pz13X01010001 := xcheckJobP0PB130.child true
private theorem pP0Pz13X01010001 : Done 16 0 xpP0Pz13X01010001 := ⟨by decide +kernel⟩
private theorem pP0Pz13X0101000 : Done 16 0 xcheckJobP0PB130 :=
  Done.join (x := xcheckJobP0PB130) (by decide +kernel) pP0Pz13X01010000 pP0Pz13X01010001
private def xcheckJobP0PB131 := (((((((Job.root (roots false) 0 true ordinary0).child false).child true).child false).child true).child false).child false).child true
private def xpP0Pz13X01010010 := xcheckJobP0PB131.child false
private theorem pP0Pz13X01010010 : Done 16 0 xpP0Pz13X01010010 := ⟨by decide +kernel⟩
private def xpP0Pz13X01010011 := xcheckJobP0PB131.child true
private theorem pP0Pz13X01010011 : Done 16 0 xpP0Pz13X01010011 := ⟨by decide +kernel⟩
private theorem pP0Pz13X0101001 : Done 16 0 xcheckJobP0PB131 :=
  Done.join (x := xcheckJobP0PB131) (by decide +kernel) pP0Pz13X01010010 pP0Pz13X01010011
theorem checkJobP0PB13 : Done 16 0 (((((((Job.root (roots false) 0 true ordinary0).child false).child true).child false).child true).child false).child false) :=
  Done.join (x := (((((((Job.root (roots false) 0 true ordinary0).child false).child true).child false).child true).child false).child false)) (by decide +kernel) pP0Pz13X0101000 pP0Pz13X0101001

#print axioms FivePairs.ChartData.checkJobP0PB13

end FivePairs.ChartData
