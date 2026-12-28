module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobM2PB40 := ((((Job.root (roots true) 2 true ordinary1).child true).child true).child false).child false
private def xpM2Pz4X11000 := xcheckJobM2PB40.child false
private def xpM2Pz4X110000 := xpM2Pz4X11000.child false
private def xpM2Pz4X1100000 := xpM2Pz4X110000.child false
private theorem pM2Pz4X1100000 : Done 16 2 xpM2Pz4X1100000 := ⟨by decide +kernel⟩
private def xpM2Pz4X1100001 := xpM2Pz4X110000.child true
private theorem pM2Pz4X1100001 : Done 16 2 xpM2Pz4X1100001 := ⟨by decide +kernel⟩
private theorem pM2Pz4X110000 : Done 16 2 xpM2Pz4X110000 :=
  Done.join (x := xpM2Pz4X110000) (by decide +kernel) pM2Pz4X1100000 pM2Pz4X1100001
private def xpM2Pz4X110001 := xpM2Pz4X11000.child true
private def xpM2Pz4X1100010 := xpM2Pz4X110001.child false
private theorem pM2Pz4X1100010 : Done 16 2 xpM2Pz4X1100010 := ⟨by decide +kernel⟩
private def xpM2Pz4X1100011 := xpM2Pz4X110001.child true
private theorem pM2Pz4X1100011 : Done 16 2 xpM2Pz4X1100011 := ⟨by decide +kernel⟩
private theorem pM2Pz4X110001 : Done 16 2 xpM2Pz4X110001 :=
  Done.join (x := xpM2Pz4X110001) (by decide +kernel) pM2Pz4X1100010 pM2Pz4X1100011
private theorem pM2Pz4X11000 : Done 16 2 xpM2Pz4X11000 :=
  Done.join (x := xpM2Pz4X11000) (by decide +kernel) pM2Pz4X110000 pM2Pz4X110001
private def xpM2Pz4X11001 := xcheckJobM2PB40.child true
private def xpM2Pz4X110010 := xpM2Pz4X11001.child false
private theorem pM2Pz4X110010 : Done 16 2 xpM2Pz4X110010 := ⟨by decide +kernel⟩
private def xpM2Pz4X110011 := xpM2Pz4X11001.child true
private def xpM2Pz4X1100110 := xpM2Pz4X110011.child false
private theorem pM2Pz4X1100110 : Done 16 2 xpM2Pz4X1100110 := ⟨by decide +kernel⟩
private def xpM2Pz4X1100111 := xpM2Pz4X110011.child true
private theorem pM2Pz4X1100111 : Done 16 2 xpM2Pz4X1100111 := ⟨by decide +kernel⟩
private theorem pM2Pz4X110011 : Done 16 2 xpM2Pz4X110011 :=
  Done.join (x := xpM2Pz4X110011) (by decide +kernel) pM2Pz4X1100110 pM2Pz4X1100111
private theorem pM2Pz4X11001 : Done 16 2 xpM2Pz4X11001 :=
  Done.join (x := xpM2Pz4X11001) (by decide +kernel) pM2Pz4X110010 pM2Pz4X110011
private theorem pM2Pz4X1100 : Done 16 2 xcheckJobM2PB40 :=
  Done.join (x := xcheckJobM2PB40) (by decide +kernel) pM2Pz4X11000 pM2Pz4X11001
private def xcheckJobM2PB41 := ((((Job.root (roots true) 2 true ordinary1).child true).child true).child false).child true
private theorem pM2Pz4X1101 : Done 16 2 xcheckJobM2PB41 := ⟨by decide +kernel⟩
theorem checkJobM2PB4 : Done 16 2 ((((Job.root (roots true) 2 true ordinary1).child true).child true).child false) :=
  Done.join (x := ((((Job.root (roots true) 2 true ordinary1).child true).child true).child false)) (by decide +kernel) pM2Pz4X1100 pM2Pz4X1101

#print axioms FivePairs.ChartData.checkJobM2PB4

private def xcheckJobM2PB50 := (((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child false).child false
private def xpM2Pz5X111000 := xcheckJobM2PB50.child false
private theorem pM2Pz5X111000 : Done 16 2 xpM2Pz5X111000 := ⟨by decide +kernel⟩
private def xpM2Pz5X111001 := xcheckJobM2PB50.child true
private theorem pM2Pz5X111001 : Done 16 2 xpM2Pz5X111001 := ⟨by decide +kernel⟩
private theorem pM2Pz5X11100 : Done 16 2 xcheckJobM2PB50 :=
  Done.join (x := xcheckJobM2PB50) (by decide +kernel) pM2Pz5X111000 pM2Pz5X111001
private def xcheckJobM2PB51 := (((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child false).child true
private theorem pM2Pz5X11101 : Done 16 2 xcheckJobM2PB51 := ⟨by decide +kernel⟩
theorem checkJobM2PB5 : Done 16 2 (((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child false) :=
  Done.join (x := (((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child false)) (by decide +kernel) pM2Pz5X11100 pM2Pz5X11101

#print axioms FivePairs.ChartData.checkJobM2PB5

private def xcheckJobM2PB60 := (((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child false).child false
private theorem pM2Pz6X1111000 : Done 16 2 xcheckJobM2PB60 := ⟨by decide +kernel⟩
private def xcheckJobM2PB61 := (((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child false).child true
private theorem pM2Pz6X1111001 : Done 16 2 xcheckJobM2PB61 := ⟨by decide +kernel⟩
theorem checkJobM2PB6 : Done 16 2 (((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child false) :=
  Done.join (x := (((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child false)) (by decide +kernel) pM2Pz6X1111000 pM2Pz6X1111001

#print axioms FivePairs.ChartData.checkJobM2PB6

theorem checkJobM2PB7 : Done 16 2 ((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobM2PB7

theorem checkJobM2PB8 : Done 16 2 (((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobM2PB8

theorem checkJobM2PB9 : Done 16 2 ((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobM2PB9

private def xcheckJobM2PB100 := ((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child false).child false
private def xpM2Pz10X1111011110000 := xcheckJobM2PB100.child false
private theorem pM2Pz10X1111011110000 : Done 16 2 xpM2Pz10X1111011110000 := ⟨by decide +kernel⟩
private def xpM2Pz10X1111011110001 := xcheckJobM2PB100.child true
private theorem pM2Pz10X1111011110001 : Done 16 2 xpM2Pz10X1111011110001 := ⟨by decide +kernel⟩
private theorem pM2Pz10X111101111000 : Done 16 2 xcheckJobM2PB100 :=
  Done.join (x := xcheckJobM2PB100) (by decide +kernel) pM2Pz10X1111011110000 pM2Pz10X1111011110001
private def xcheckJobM2PB101 := ((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child false).child true
private theorem pM2Pz10X111101111001 : Done 16 2 xcheckJobM2PB101 := ⟨by decide +kernel⟩
theorem checkJobM2PB10 : Done 16 2 ((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child false) :=
  Done.join (x := ((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child false)) (by decide +kernel) pM2Pz10X111101111000 pM2Pz10X111101111001

#print axioms FivePairs.ChartData.checkJobM2PB10

theorem checkJobM2PB11 : Done 16 2 (((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobM2PB11

theorem checkJobM2PB12 : Done 16 2 ((((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobM2PB12

private def xcheckJobM2PB130 := (((((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child false).child false
private theorem pM2Pz13X111101111011100 : Done 16 2 xcheckJobM2PB130 := ⟨by decide +kernel⟩
private def xcheckJobM2PB131 := (((((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child false).child true
private theorem pM2Pz13X111101111011101 : Done 16 2 xcheckJobM2PB131 := ⟨by decide +kernel⟩
theorem checkJobM2PB13 : Done 16 2 (((((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child false) :=
  Done.join (x := (((((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child false)) (by decide +kernel) pM2Pz13X111101111011100 pM2Pz13X111101111011101

#print axioms FivePairs.ChartData.checkJobM2PB13

end FivePairs.ChartData
