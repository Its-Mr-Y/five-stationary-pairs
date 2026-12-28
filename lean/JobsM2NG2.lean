module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobM2NB40 := ((((Job.root (roots true) 2 false ordinary1).child true).child true).child false).child false
private def xpM2Nz4X11000 := xcheckJobM2NB40.child false
private def xpM2Nz4X110000 := xpM2Nz4X11000.child false
private def xpM2Nz4X1100000 := xpM2Nz4X110000.child false
private theorem pM2Nz4X1100000 : Done 16 2 xpM2Nz4X1100000 := ⟨by decide +kernel⟩
private def xpM2Nz4X1100001 := xpM2Nz4X110000.child true
private theorem pM2Nz4X1100001 : Done 16 2 xpM2Nz4X1100001 := ⟨by decide +kernel⟩
private theorem pM2Nz4X110000 : Done 16 2 xpM2Nz4X110000 :=
  Done.join (x := xpM2Nz4X110000) (by decide +kernel) pM2Nz4X1100000 pM2Nz4X1100001
private def xpM2Nz4X110001 := xpM2Nz4X11000.child true
private def xpM2Nz4X1100010 := xpM2Nz4X110001.child false
private theorem pM2Nz4X1100010 : Done 16 2 xpM2Nz4X1100010 := ⟨by decide +kernel⟩
private def xpM2Nz4X1100011 := xpM2Nz4X110001.child true
private theorem pM2Nz4X1100011 : Done 16 2 xpM2Nz4X1100011 := ⟨by decide +kernel⟩
private theorem pM2Nz4X110001 : Done 16 2 xpM2Nz4X110001 :=
  Done.join (x := xpM2Nz4X110001) (by decide +kernel) pM2Nz4X1100010 pM2Nz4X1100011
private theorem pM2Nz4X11000 : Done 16 2 xpM2Nz4X11000 :=
  Done.join (x := xpM2Nz4X11000) (by decide +kernel) pM2Nz4X110000 pM2Nz4X110001
private def xpM2Nz4X11001 := xcheckJobM2NB40.child true
private def xpM2Nz4X110010 := xpM2Nz4X11001.child false
private theorem pM2Nz4X110010 : Done 16 2 xpM2Nz4X110010 := ⟨by decide +kernel⟩
private def xpM2Nz4X110011 := xpM2Nz4X11001.child true
private def xpM2Nz4X1100110 := xpM2Nz4X110011.child false
private theorem pM2Nz4X1100110 : Done 16 2 xpM2Nz4X1100110 := ⟨by decide +kernel⟩
private def xpM2Nz4X1100111 := xpM2Nz4X110011.child true
private theorem pM2Nz4X1100111 : Done 16 2 xpM2Nz4X1100111 := ⟨by decide +kernel⟩
private theorem pM2Nz4X110011 : Done 16 2 xpM2Nz4X110011 :=
  Done.join (x := xpM2Nz4X110011) (by decide +kernel) pM2Nz4X1100110 pM2Nz4X1100111
private theorem pM2Nz4X11001 : Done 16 2 xpM2Nz4X11001 :=
  Done.join (x := xpM2Nz4X11001) (by decide +kernel) pM2Nz4X110010 pM2Nz4X110011
private theorem pM2Nz4X1100 : Done 16 2 xcheckJobM2NB40 :=
  Done.join (x := xcheckJobM2NB40) (by decide +kernel) pM2Nz4X11000 pM2Nz4X11001
private def xcheckJobM2NB41 := ((((Job.root (roots true) 2 false ordinary1).child true).child true).child false).child true
private theorem pM2Nz4X1101 : Done 16 2 xcheckJobM2NB41 := ⟨by decide +kernel⟩
theorem checkJobM2NB4 : Done 16 2 ((((Job.root (roots true) 2 false ordinary1).child true).child true).child false) :=
  Done.join (x := ((((Job.root (roots true) 2 false ordinary1).child true).child true).child false)) (by decide +kernel) pM2Nz4X1100 pM2Nz4X1101

#print axioms FivePairs.ChartData.checkJobM2NB4

private def xcheckJobM2NB50 := (((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child false).child false
private def xpM2Nz5X111000 := xcheckJobM2NB50.child false
private theorem pM2Nz5X111000 : Done 16 2 xpM2Nz5X111000 := ⟨by decide +kernel⟩
private def xpM2Nz5X111001 := xcheckJobM2NB50.child true
private theorem pM2Nz5X111001 : Done 16 2 xpM2Nz5X111001 := ⟨by decide +kernel⟩
private theorem pM2Nz5X11100 : Done 16 2 xcheckJobM2NB50 :=
  Done.join (x := xcheckJobM2NB50) (by decide +kernel) pM2Nz5X111000 pM2Nz5X111001
private def xcheckJobM2NB51 := (((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child false).child true
private theorem pM2Nz5X11101 : Done 16 2 xcheckJobM2NB51 := ⟨by decide +kernel⟩
theorem checkJobM2NB5 : Done 16 2 (((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child false) :=
  Done.join (x := (((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child false)) (by decide +kernel) pM2Nz5X11100 pM2Nz5X11101

#print axioms FivePairs.ChartData.checkJobM2NB5

private def xcheckJobM2NB60 := (((((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child true).child false).child false).child false
private theorem pM2Nz6X1111000 : Done 16 2 xcheckJobM2NB60 := ⟨by decide +kernel⟩
private def xcheckJobM2NB61 := (((((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child true).child false).child false).child true
private theorem pM2Nz6X1111001 : Done 16 2 xcheckJobM2NB61 := ⟨by decide +kernel⟩
theorem checkJobM2NB6 : Done 16 2 (((((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child true).child false).child false) :=
  Done.join (x := (((((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child true).child false).child false)) (by decide +kernel) pM2Nz6X1111000 pM2Nz6X1111001

#print axioms FivePairs.ChartData.checkJobM2NB6

theorem checkJobM2NB7 : Done 16 2 ((((((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child true).child false).child true).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobM2NB7

theorem checkJobM2NB8 : Done 16 2 (((((((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobM2NB8

theorem checkJobM2NB9 : Done 16 2 ((((((((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobM2NB9

private def xcheckJobM2NB100 := ((((((((((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child false).child false
private theorem pM2Nz10X111101111000 : Done 16 2 xcheckJobM2NB100 := ⟨by decide +kernel⟩
private def xcheckJobM2NB101 := ((((((((((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child false).child true
private theorem pM2Nz10X111101111001 : Done 16 2 xcheckJobM2NB101 := ⟨by decide +kernel⟩
theorem checkJobM2NB10 : Done 16 2 ((((((((((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child false) :=
  Done.join (x := ((((((((((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child false)) (by decide +kernel) pM2Nz10X111101111000 pM2Nz10X111101111001

#print axioms FivePairs.ChartData.checkJobM2NB10

theorem checkJobM2NB11 : Done 16 2 (((((((((((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobM2NB11

theorem checkJobM2NB12 : Done 16 2 ((((((((((((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobM2NB12

private def xcheckJobM2NB130 := (((((((((((((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child false).child false
private theorem pM2Nz13X111101111011100 : Done 16 2 xcheckJobM2NB130 := ⟨by decide +kernel⟩
private def xcheckJobM2NB131 := (((((((((((((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child false).child true
private theorem pM2Nz13X111101111011101 : Done 16 2 xcheckJobM2NB131 := ⟨by decide +kernel⟩
theorem checkJobM2NB13 : Done 16 2 (((((((((((((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child false) :=
  Done.join (x := (((((((((((((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child false)) (by decide +kernel) pM2Nz13X111101111011100 pM2Nz13X111101111011101

#print axioms FivePairs.ChartData.checkJobM2NB13

end FivePairs.ChartData
