module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobM0NB50 := ((((((Job.root (roots true) 0 false ordinary1).child false).child true).child false).child true).child false).child false
private def xpM0Nz5X0101000 := xcheckJobM0NB50.child false
private def xpM0Nz5X01010000 := xpM0Nz5X0101000.child false
private def xpM0Nz5X010100000 := xpM0Nz5X01010000.child false
private theorem pM0Nz5X010100000 : Done 16 0 xpM0Nz5X010100000 := ⟨by decide +kernel⟩
private def xpM0Nz5X010100001 := xpM0Nz5X01010000.child true
private theorem pM0Nz5X010100001 : Done 16 0 xpM0Nz5X010100001 := ⟨by decide +kernel⟩
private theorem pM0Nz5X01010000 : Done 16 0 xpM0Nz5X01010000 :=
  Done.join (x := xpM0Nz5X01010000) (by decide +kernel) pM0Nz5X010100000 pM0Nz5X010100001
private def xpM0Nz5X01010001 := xpM0Nz5X0101000.child true
private def xpM0Nz5X010100010 := xpM0Nz5X01010001.child false
private theorem pM0Nz5X010100010 : Done 16 0 xpM0Nz5X010100010 := ⟨by decide +kernel⟩
private def xpM0Nz5X010100011 := xpM0Nz5X01010001.child true
private theorem pM0Nz5X010100011 : Done 16 0 xpM0Nz5X010100011 := ⟨by decide +kernel⟩
private theorem pM0Nz5X01010001 : Done 16 0 xpM0Nz5X01010001 :=
  Done.join (x := xpM0Nz5X01010001) (by decide +kernel) pM0Nz5X010100010 pM0Nz5X010100011
private theorem pM0Nz5X0101000 : Done 16 0 xpM0Nz5X0101000 :=
  Done.join (x := xpM0Nz5X0101000) (by decide +kernel) pM0Nz5X01010000 pM0Nz5X01010001
private def xpM0Nz5X0101001 := xcheckJobM0NB50.child true
private theorem pM0Nz5X0101001 : Done 16 0 xpM0Nz5X0101001 := ⟨by decide +kernel⟩
private theorem pM0Nz5X010100 : Done 16 0 xcheckJobM0NB50 :=
  Done.join (x := xcheckJobM0NB50) (by decide +kernel) pM0Nz5X0101000 pM0Nz5X0101001
private def xcheckJobM0NB51 := ((((((Job.root (roots true) 0 false ordinary1).child false).child true).child false).child true).child false).child true
private def xpM0Nz5X0101010 := xcheckJobM0NB51.child false
private def xpM0Nz5X01010100 := xpM0Nz5X0101010.child false
private def xpM0Nz5X010101000 := xpM0Nz5X01010100.child false
private theorem pM0Nz5X010101000 : Done 16 0 xpM0Nz5X010101000 := ⟨by decide +kernel⟩
private def xpM0Nz5X010101001 := xpM0Nz5X01010100.child true
private theorem pM0Nz5X010101001 : Done 16 0 xpM0Nz5X010101001 := ⟨by decide +kernel⟩
private theorem pM0Nz5X01010100 : Done 16 0 xpM0Nz5X01010100 :=
  Done.join (x := xpM0Nz5X01010100) (by decide +kernel) pM0Nz5X010101000 pM0Nz5X010101001
private def xpM0Nz5X01010101 := xpM0Nz5X0101010.child true
private def xpM0Nz5X010101010 := xpM0Nz5X01010101.child false
private def xpM0Nz5X0101010100 := xpM0Nz5X010101010.child false
private theorem pM0Nz5X0101010100 : Done 16 0 xpM0Nz5X0101010100 := ⟨by decide +kernel⟩
private def xpM0Nz5X0101010101 := xpM0Nz5X010101010.child true
private theorem pM0Nz5X0101010101 : Done 16 0 xpM0Nz5X0101010101 := ⟨by decide +kernel⟩
private theorem pM0Nz5X010101010 : Done 16 0 xpM0Nz5X010101010 :=
  Done.join (x := xpM0Nz5X010101010) (by decide +kernel) pM0Nz5X0101010100 pM0Nz5X0101010101
private def xpM0Nz5X010101011 := xpM0Nz5X01010101.child true
private theorem pM0Nz5X010101011 : Done 16 0 xpM0Nz5X010101011 := ⟨by decide +kernel⟩
private theorem pM0Nz5X01010101 : Done 16 0 xpM0Nz5X01010101 :=
  Done.join (x := xpM0Nz5X01010101) (by decide +kernel) pM0Nz5X010101010 pM0Nz5X010101011
private theorem pM0Nz5X0101010 : Done 16 0 xpM0Nz5X0101010 :=
  Done.join (x := xpM0Nz5X0101010) (by decide +kernel) pM0Nz5X01010100 pM0Nz5X01010101
private def xpM0Nz5X0101011 := xcheckJobM0NB51.child true
private theorem pM0Nz5X0101011 : Done 16 0 xpM0Nz5X0101011 := ⟨by decide +kernel⟩
private theorem pM0Nz5X010101 : Done 16 0 xcheckJobM0NB51 :=
  Done.join (x := xcheckJobM0NB51) (by decide +kernel) pM0Nz5X0101010 pM0Nz5X0101011
theorem checkJobM0NB5 : Done 16 0 ((((((Job.root (roots true) 0 false ordinary1).child false).child true).child false).child true).child false) :=
  Done.join (x := ((((((Job.root (roots true) 0 false ordinary1).child false).child true).child false).child true).child false)) (by decide +kernel) pM0Nz5X010100 pM0Nz5X010101

#print axioms FivePairs.ChartData.checkJobM0NB5

private def xcheckJobM0NB60 := ((((((Job.root (roots true) 0 false ordinary1).child false).child true).child false).child true).child true).child false
private def xpM0Nz6X0101100 := xcheckJobM0NB60.child false
private def xpM0Nz6X01011000 := xpM0Nz6X0101100.child false
private def xpM0Nz6X010110000 := xpM0Nz6X01011000.child false
private theorem pM0Nz6X010110000 : Done 16 0 xpM0Nz6X010110000 := ⟨by decide +kernel⟩
private def xpM0Nz6X010110001 := xpM0Nz6X01011000.child true
private theorem pM0Nz6X010110001 : Done 16 0 xpM0Nz6X010110001 := ⟨by decide +kernel⟩
private theorem pM0Nz6X01011000 : Done 16 0 xpM0Nz6X01011000 :=
  Done.join (x := xpM0Nz6X01011000) (by decide +kernel) pM0Nz6X010110000 pM0Nz6X010110001
private def xpM0Nz6X01011001 := xpM0Nz6X0101100.child true
private theorem pM0Nz6X01011001 : Done 16 0 xpM0Nz6X01011001 := ⟨by decide +kernel⟩
private theorem pM0Nz6X0101100 : Done 16 0 xpM0Nz6X0101100 :=
  Done.join (x := xpM0Nz6X0101100) (by decide +kernel) pM0Nz6X01011000 pM0Nz6X01011001
private def xpM0Nz6X0101101 := xcheckJobM0NB60.child true
private theorem pM0Nz6X0101101 : Done 16 0 xpM0Nz6X0101101 := ⟨by decide +kernel⟩
private theorem pM0Nz6X010110 : Done 16 0 xcheckJobM0NB60 :=
  Done.join (x := xcheckJobM0NB60) (by decide +kernel) pM0Nz6X0101100 pM0Nz6X0101101
private def xcheckJobM0NB61 := ((((((Job.root (roots true) 0 false ordinary1).child false).child true).child false).child true).child true).child true
private theorem pM0Nz6X010111 : Done 16 0 xcheckJobM0NB61 := ⟨by decide +kernel⟩
theorem checkJobM0NB6 : Done 16 0 ((((((Job.root (roots true) 0 false ordinary1).child false).child true).child false).child true).child true) :=
  Done.join (x := ((((((Job.root (roots true) 0 false ordinary1).child false).child true).child false).child true).child true)) (by decide +kernel) pM0Nz6X010110 pM0Nz6X010111

#print axioms FivePairs.ChartData.checkJobM0NB6

theorem checkJobM0NB7 : Done 16 0 ((((Job.root (roots true) 0 false ordinary1).child false).child true).child true) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobM0NB7

end FivePairs.ChartData
