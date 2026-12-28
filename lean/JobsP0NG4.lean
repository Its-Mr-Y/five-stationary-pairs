module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP0NB110 := ((((((Job.root (roots false) 0 false ordinary0).child false).child false).child true).child false).child true).child false
private def xpP0Nz11X0010100 := xcheckJobP0NB110.child false
private def xpP0Nz11X00101000 := xpP0Nz11X0010100.child false
private theorem pP0Nz11X00101000 : Done 16 0 xpP0Nz11X00101000 := ⟨by decide +kernel⟩
private def xpP0Nz11X00101001 := xpP0Nz11X0010100.child true
private def xpP0Nz11X001010010 := xpP0Nz11X00101001.child false
private def xpP0Nz11X0010100100 := xpP0Nz11X001010010.child false
private theorem pP0Nz11X0010100100 : Done 16 0 xpP0Nz11X0010100100 := ⟨by decide +kernel⟩
private def xpP0Nz11X0010100101 := xpP0Nz11X001010010.child true
private def xpP0Nz11X00101001010 := xpP0Nz11X0010100101.child false
private def xpP0Nz11X001010010100 := xpP0Nz11X00101001010.child false
private theorem pP0Nz11X001010010100 : Done 16 0 xpP0Nz11X001010010100 := ⟨by decide +kernel⟩
private def xpP0Nz11X001010010101 := xpP0Nz11X00101001010.child true
private theorem pP0Nz11X001010010101 : Done 16 0 xpP0Nz11X001010010101 := ⟨by decide +kernel⟩
private theorem pP0Nz11X00101001010 : Done 16 0 xpP0Nz11X00101001010 :=
  Done.join (x := xpP0Nz11X00101001010) (by decide +kernel) pP0Nz11X001010010100 pP0Nz11X001010010101
private def xpP0Nz11X00101001011 := xpP0Nz11X0010100101.child true
private theorem pP0Nz11X00101001011 : Done 16 0 xpP0Nz11X00101001011 := ⟨by decide +kernel⟩
private theorem pP0Nz11X0010100101 : Done 16 0 xpP0Nz11X0010100101 :=
  Done.join (x := xpP0Nz11X0010100101) (by decide +kernel) pP0Nz11X00101001010 pP0Nz11X00101001011
private theorem pP0Nz11X001010010 : Done 16 0 xpP0Nz11X001010010 :=
  Done.join (x := xpP0Nz11X001010010) (by decide +kernel) pP0Nz11X0010100100 pP0Nz11X0010100101
private def xpP0Nz11X001010011 := xpP0Nz11X00101001.child true
private def xpP0Nz11X0010100110 := xpP0Nz11X001010011.child false
private theorem pP0Nz11X0010100110 : Done 16 0 xpP0Nz11X0010100110 := ⟨by decide +kernel⟩
private def xpP0Nz11X0010100111 := xpP0Nz11X001010011.child true
private theorem pP0Nz11X0010100111 : Done 16 0 xpP0Nz11X0010100111 := ⟨by decide +kernel⟩
private theorem pP0Nz11X001010011 : Done 16 0 xpP0Nz11X001010011 :=
  Done.join (x := xpP0Nz11X001010011) (by decide +kernel) pP0Nz11X0010100110 pP0Nz11X0010100111
private theorem pP0Nz11X00101001 : Done 16 0 xpP0Nz11X00101001 :=
  Done.join (x := xpP0Nz11X00101001) (by decide +kernel) pP0Nz11X001010010 pP0Nz11X001010011
private theorem pP0Nz11X0010100 : Done 16 0 xpP0Nz11X0010100 :=
  Done.join (x := xpP0Nz11X0010100) (by decide +kernel) pP0Nz11X00101000 pP0Nz11X00101001
private def xpP0Nz11X0010101 := xcheckJobP0NB110.child true
private def xpP0Nz11X00101010 := xpP0Nz11X0010101.child false
private theorem pP0Nz11X00101010 : Done 16 0 xpP0Nz11X00101010 := ⟨by decide +kernel⟩
private def xpP0Nz11X00101011 := xpP0Nz11X0010101.child true
private def xpP0Nz11X001010110 := xpP0Nz11X00101011.child false
private def xpP0Nz11X0010101100 := xpP0Nz11X001010110.child false
private theorem pP0Nz11X0010101100 : Done 16 0 xpP0Nz11X0010101100 := ⟨by decide +kernel⟩
private def xpP0Nz11X0010101101 := xpP0Nz11X001010110.child true
private theorem pP0Nz11X0010101101 : Done 16 0 xpP0Nz11X0010101101 := ⟨by decide +kernel⟩
private theorem pP0Nz11X001010110 : Done 16 0 xpP0Nz11X001010110 :=
  Done.join (x := xpP0Nz11X001010110) (by decide +kernel) pP0Nz11X0010101100 pP0Nz11X0010101101
private def xpP0Nz11X001010111 := xpP0Nz11X00101011.child true
private theorem pP0Nz11X001010111 : Done 16 0 xpP0Nz11X001010111 := ⟨by decide +kernel⟩
private theorem pP0Nz11X00101011 : Done 16 0 xpP0Nz11X00101011 :=
  Done.join (x := xpP0Nz11X00101011) (by decide +kernel) pP0Nz11X001010110 pP0Nz11X001010111
private theorem pP0Nz11X0010101 : Done 16 0 xpP0Nz11X0010101 :=
  Done.join (x := xpP0Nz11X0010101) (by decide +kernel) pP0Nz11X00101010 pP0Nz11X00101011
private theorem pP0Nz11X001010 : Done 16 0 xcheckJobP0NB110 :=
  Done.join (x := xcheckJobP0NB110) (by decide +kernel) pP0Nz11X0010100 pP0Nz11X0010101
private def xcheckJobP0NB111 := ((((((Job.root (roots false) 0 false ordinary0).child false).child false).child true).child false).child true).child true
private def xpP0Nz11X0010110 := xcheckJobP0NB111.child false
private theorem pP0Nz11X0010110 : Done 16 0 xpP0Nz11X0010110 := ⟨by decide +kernel⟩
private def xpP0Nz11X0010111 := xcheckJobP0NB111.child true
private theorem pP0Nz11X0010111 : Done 16 0 xpP0Nz11X0010111 := ⟨by decide +kernel⟩
private theorem pP0Nz11X001011 : Done 16 0 xcheckJobP0NB111 :=
  Done.join (x := xcheckJobP0NB111) (by decide +kernel) pP0Nz11X0010110 pP0Nz11X0010111
theorem checkJobP0NB11 : Done 16 0 ((((((Job.root (roots false) 0 false ordinary0).child false).child false).child true).child false).child true) :=
  Done.join (x := ((((((Job.root (roots false) 0 false ordinary0).child false).child false).child true).child false).child true)) (by decide +kernel) pP0Nz11X001010 pP0Nz11X001011

#print axioms FivePairs.ChartData.checkJobP0NB11

theorem checkJobP0NB12 : Done 16 0 (((((Job.root (roots false) 0 false ordinary0).child false).child false).child true).child true) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobP0NB12

private def xcheckJobP0NB130 := (((((((Job.root (roots false) 0 false ordinary0).child false).child true).child false).child true).child false).child false).child false
private def xpP0Nz13X01010000 := xcheckJobP0NB130.child false
private def xpP0Nz13X010100000 := xpP0Nz13X01010000.child false
private theorem pP0Nz13X010100000 : Done 16 0 xpP0Nz13X010100000 := ⟨by decide +kernel⟩
private def xpP0Nz13X010100001 := xpP0Nz13X01010000.child true
private theorem pP0Nz13X010100001 : Done 16 0 xpP0Nz13X010100001 := ⟨by decide +kernel⟩
private theorem pP0Nz13X01010000 : Done 16 0 xpP0Nz13X01010000 :=
  Done.join (x := xpP0Nz13X01010000) (by decide +kernel) pP0Nz13X010100000 pP0Nz13X010100001
private def xpP0Nz13X01010001 := xcheckJobP0NB130.child true
private theorem pP0Nz13X01010001 : Done 16 0 xpP0Nz13X01010001 := ⟨by decide +kernel⟩
private theorem pP0Nz13X0101000 : Done 16 0 xcheckJobP0NB130 :=
  Done.join (x := xcheckJobP0NB130) (by decide +kernel) pP0Nz13X01010000 pP0Nz13X01010001
private def xcheckJobP0NB131 := (((((((Job.root (roots false) 0 false ordinary0).child false).child true).child false).child true).child false).child false).child true
private def xpP0Nz13X01010010 := xcheckJobP0NB131.child false
private theorem pP0Nz13X01010010 : Done 16 0 xpP0Nz13X01010010 := ⟨by decide +kernel⟩
private def xpP0Nz13X01010011 := xcheckJobP0NB131.child true
private theorem pP0Nz13X01010011 : Done 16 0 xpP0Nz13X01010011 := ⟨by decide +kernel⟩
private theorem pP0Nz13X0101001 : Done 16 0 xcheckJobP0NB131 :=
  Done.join (x := xcheckJobP0NB131) (by decide +kernel) pP0Nz13X01010010 pP0Nz13X01010011
theorem checkJobP0NB13 : Done 16 0 (((((((Job.root (roots false) 0 false ordinary0).child false).child true).child false).child true).child false).child false) :=
  Done.join (x := (((((((Job.root (roots false) 0 false ordinary0).child false).child true).child false).child true).child false).child false)) (by decide +kernel) pP0Nz13X0101000 pP0Nz13X0101001

#print axioms FivePairs.ChartData.checkJobP0NB13

end FivePairs.ChartData
