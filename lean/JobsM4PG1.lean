module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobM4PB20 := (((((Job.root (roots true) 4 true ordinary1).child false).child true).child false).child true).child false
private def xpM4Pz2X010100 := xcheckJobM4PB20.child false
private def xpM4Pz2X0101000 := xpM4Pz2X010100.child false
private def xpM4Pz2X01010000 := xpM4Pz2X0101000.child false
private def xpM4Pz2X010100000 := xpM4Pz2X01010000.child false
private theorem pM4Pz2X010100000 : Done 16 4 xpM4Pz2X010100000 := ⟨by decide +kernel⟩
private def xpM4Pz2X010100001 := xpM4Pz2X01010000.child true
private theorem pM4Pz2X010100001 : Done 16 4 xpM4Pz2X010100001 := ⟨by decide +kernel⟩
private theorem pM4Pz2X01010000 : Done 16 4 xpM4Pz2X01010000 :=
  Done.join (x := xpM4Pz2X01010000) (by decide +kernel) pM4Pz2X010100000 pM4Pz2X010100001
private def xpM4Pz2X01010001 := xpM4Pz2X0101000.child true
private def xpM4Pz2X010100010 := xpM4Pz2X01010001.child false
private theorem pM4Pz2X010100010 : Done 16 4 xpM4Pz2X010100010 := ⟨by decide +kernel⟩
private def xpM4Pz2X010100011 := xpM4Pz2X01010001.child true
private theorem pM4Pz2X010100011 : Done 16 4 xpM4Pz2X010100011 := ⟨by decide +kernel⟩
private theorem pM4Pz2X01010001 : Done 16 4 xpM4Pz2X01010001 :=
  Done.join (x := xpM4Pz2X01010001) (by decide +kernel) pM4Pz2X010100010 pM4Pz2X010100011
private theorem pM4Pz2X0101000 : Done 16 4 xpM4Pz2X0101000 :=
  Done.join (x := xpM4Pz2X0101000) (by decide +kernel) pM4Pz2X01010000 pM4Pz2X01010001
private def xpM4Pz2X0101001 := xpM4Pz2X010100.child true
private theorem pM4Pz2X0101001 : Done 16 4 xpM4Pz2X0101001 := ⟨by decide +kernel⟩
private theorem pM4Pz2X010100 : Done 16 4 xpM4Pz2X010100 :=
  Done.join (x := xpM4Pz2X010100) (by decide +kernel) pM4Pz2X0101000 pM4Pz2X0101001
private def xpM4Pz2X010101 := xcheckJobM4PB20.child true
private def xpM4Pz2X0101010 := xpM4Pz2X010101.child false
private def xpM4Pz2X01010100 := xpM4Pz2X0101010.child false
private def xpM4Pz2X010101000 := xpM4Pz2X01010100.child false
private theorem pM4Pz2X010101000 : Done 16 4 xpM4Pz2X010101000 := ⟨by decide +kernel⟩
private def xpM4Pz2X010101001 := xpM4Pz2X01010100.child true
private def xpM4Pz2X0101010010 := xpM4Pz2X010101001.child false
private theorem pM4Pz2X0101010010 : Done 16 4 xpM4Pz2X0101010010 := ⟨by decide +kernel⟩
private def xpM4Pz2X0101010011 := xpM4Pz2X010101001.child true
private theorem pM4Pz2X0101010011 : Done 16 4 xpM4Pz2X0101010011 := ⟨by decide +kernel⟩
private theorem pM4Pz2X010101001 : Done 16 4 xpM4Pz2X010101001 :=
  Done.join (x := xpM4Pz2X010101001) (by decide +kernel) pM4Pz2X0101010010 pM4Pz2X0101010011
private theorem pM4Pz2X01010100 : Done 16 4 xpM4Pz2X01010100 :=
  Done.join (x := xpM4Pz2X01010100) (by decide +kernel) pM4Pz2X010101000 pM4Pz2X010101001
private def xpM4Pz2X01010101 := xpM4Pz2X0101010.child true
private def xpM4Pz2X010101010 := xpM4Pz2X01010101.child false
private theorem pM4Pz2X010101010 : Done 16 4 xpM4Pz2X010101010 := ⟨by decide +kernel⟩
private def xpM4Pz2X010101011 := xpM4Pz2X01010101.child true
private def xpM4Pz2X0101010110 := xpM4Pz2X010101011.child false
private theorem pM4Pz2X0101010110 : Done 16 4 xpM4Pz2X0101010110 := ⟨by decide +kernel⟩
private def xpM4Pz2X0101010111 := xpM4Pz2X010101011.child true
private theorem pM4Pz2X0101010111 : Done 16 4 xpM4Pz2X0101010111 := ⟨by decide +kernel⟩
private theorem pM4Pz2X010101011 : Done 16 4 xpM4Pz2X010101011 :=
  Done.join (x := xpM4Pz2X010101011) (by decide +kernel) pM4Pz2X0101010110 pM4Pz2X0101010111
private theorem pM4Pz2X01010101 : Done 16 4 xpM4Pz2X01010101 :=
  Done.join (x := xpM4Pz2X01010101) (by decide +kernel) pM4Pz2X010101010 pM4Pz2X010101011
private theorem pM4Pz2X0101010 : Done 16 4 xpM4Pz2X0101010 :=
  Done.join (x := xpM4Pz2X0101010) (by decide +kernel) pM4Pz2X01010100 pM4Pz2X01010101
private def xpM4Pz2X0101011 := xpM4Pz2X010101.child true
private theorem pM4Pz2X0101011 : Done 16 4 xpM4Pz2X0101011 := ⟨by decide +kernel⟩
private theorem pM4Pz2X010101 : Done 16 4 xpM4Pz2X010101 :=
  Done.join (x := xpM4Pz2X010101) (by decide +kernel) pM4Pz2X0101010 pM4Pz2X0101011
private theorem pM4Pz2X01010 : Done 16 4 xcheckJobM4PB20 :=
  Done.join (x := xcheckJobM4PB20) (by decide +kernel) pM4Pz2X010100 pM4Pz2X010101
private def xcheckJobM4PB21 := (((((Job.root (roots true) 4 true ordinary1).child false).child true).child false).child true).child true
private theorem pM4Pz2X01011 : Done 16 4 xcheckJobM4PB21 := ⟨by decide +kernel⟩
theorem checkJobM4PB2 : Done 16 4 (((((Job.root (roots true) 4 true ordinary1).child false).child true).child false).child true) :=
  Done.join (x := (((((Job.root (roots true) 4 true ordinary1).child false).child true).child false).child true)) (by decide +kernel) pM4Pz2X01010 pM4Pz2X01011

#print axioms FivePairs.ChartData.checkJobM4PB2

theorem checkJobM4PB3 : Done 16 4 ((((Job.root (roots true) 4 true ordinary1).child false).child true).child true) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobM4PB3

theorem checkJobM4PB4 : Done 16 4 (((Job.root (roots true) 4 true ordinary1).child true).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobM4PB4

private def xcheckJobM4PB50 := ((((Job.root (roots true) 4 true ordinary1).child true).child true).child false).child false
private def xpM4Pz5X11000 := xcheckJobM4PB50.child false
private theorem pM4Pz5X11000 : Done 16 4 xpM4Pz5X11000 := ⟨by decide +kernel⟩
private def xpM4Pz5X11001 := xcheckJobM4PB50.child true
private theorem pM4Pz5X11001 : Done 16 4 xpM4Pz5X11001 := ⟨by decide +kernel⟩
private theorem pM4Pz5X1100 : Done 16 4 xcheckJobM4PB50 :=
  Done.join (x := xcheckJobM4PB50) (by decide +kernel) pM4Pz5X11000 pM4Pz5X11001
private def xcheckJobM4PB51 := ((((Job.root (roots true) 4 true ordinary1).child true).child true).child false).child true
private theorem pM4Pz5X1101 : Done 16 4 xcheckJobM4PB51 := ⟨by decide +kernel⟩
theorem checkJobM4PB5 : Done 16 4 ((((Job.root (roots true) 4 true ordinary1).child true).child true).child false) :=
  Done.join (x := ((((Job.root (roots true) 4 true ordinary1).child true).child true).child false)) (by decide +kernel) pM4Pz5X1100 pM4Pz5X1101

#print axioms FivePairs.ChartData.checkJobM4PB5

private def xcheckJobM4PB60 := (((((Job.root (roots true) 4 true ordinary1).child true).child true).child true).child false).child false
private def xpM4Pz6X111000 := xcheckJobM4PB60.child false
private theorem pM4Pz6X111000 : Done 16 4 xpM4Pz6X111000 := ⟨by decide +kernel⟩
private def xpM4Pz6X111001 := xcheckJobM4PB60.child true
private theorem pM4Pz6X111001 : Done 16 4 xpM4Pz6X111001 := ⟨by decide +kernel⟩
private theorem pM4Pz6X11100 : Done 16 4 xcheckJobM4PB60 :=
  Done.join (x := xcheckJobM4PB60) (by decide +kernel) pM4Pz6X111000 pM4Pz6X111001
private def xcheckJobM4PB61 := (((((Job.root (roots true) 4 true ordinary1).child true).child true).child true).child false).child true
private theorem pM4Pz6X11101 : Done 16 4 xcheckJobM4PB61 := ⟨by decide +kernel⟩
theorem checkJobM4PB6 : Done 16 4 (((((Job.root (roots true) 4 true ordinary1).child true).child true).child true).child false) :=
  Done.join (x := (((((Job.root (roots true) 4 true ordinary1).child true).child true).child true).child false)) (by decide +kernel) pM4Pz6X11100 pM4Pz6X11101

#print axioms FivePairs.ChartData.checkJobM4PB6

end FivePairs.ChartData
