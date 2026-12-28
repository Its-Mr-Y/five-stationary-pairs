module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobM0PB80 := (((Job.root (roots true) 0 true ordinary1).child true).child false).child false
private def xpM0Pz8X1000 := xcheckJobM0PB80.child false
private theorem pM0Pz8X1000 : Done 16 0 xpM0Pz8X1000 := ⟨by decide +kernel⟩
private def xpM0Pz8X1001 := xcheckJobM0PB80.child true
private def xpM0Pz8X10010 := xpM0Pz8X1001.child false
private theorem pM0Pz8X10010 : Done 16 0 xpM0Pz8X10010 := ⟨by decide +kernel⟩
private def xpM0Pz8X10011 := xpM0Pz8X1001.child true
private theorem pM0Pz8X10011 : Done 16 0 xpM0Pz8X10011 := ⟨by decide +kernel⟩
private theorem pM0Pz8X1001 : Done 16 0 xpM0Pz8X1001 :=
  Done.join (x := xpM0Pz8X1001) (by decide +kernel) pM0Pz8X10010 pM0Pz8X10011
private theorem pM0Pz8X100 : Done 16 0 xcheckJobM0PB80 :=
  Done.join (x := xcheckJobM0PB80) (by decide +kernel) pM0Pz8X1000 pM0Pz8X1001
private def xcheckJobM0PB81 := (((Job.root (roots true) 0 true ordinary1).child true).child false).child true
private def xpM0Pz8X1010 := xcheckJobM0PB81.child false
private theorem pM0Pz8X1010 : Done 16 0 xpM0Pz8X1010 := ⟨by decide +kernel⟩
private def xpM0Pz8X1011 := xcheckJobM0PB81.child true
private theorem pM0Pz8X1011 : Done 16 0 xpM0Pz8X1011 := ⟨by decide +kernel⟩
private theorem pM0Pz8X101 : Done 16 0 xcheckJobM0PB81 :=
  Done.join (x := xcheckJobM0PB81) (by decide +kernel) pM0Pz8X1010 pM0Pz8X1011
theorem checkJobM0PB8 : Done 16 0 (((Job.root (roots true) 0 true ordinary1).child true).child false) :=
  Done.join (x := (((Job.root (roots true) 0 true ordinary1).child true).child false)) (by decide +kernel) pM0Pz8X100 pM0Pz8X101

#print axioms FivePairs.ChartData.checkJobM0PB8

private def xcheckJobM0PB90 := ((((Job.root (roots true) 0 true ordinary1).child true).child true).child false).child false
private theorem pM0Pz9X1100 : Done 16 0 xcheckJobM0PB90 := ⟨by decide +kernel⟩
private def xcheckJobM0PB91 := ((((Job.root (roots true) 0 true ordinary1).child true).child true).child false).child true
private def xpM0Pz9X11010 := xcheckJobM0PB91.child false
private def xpM0Pz9X110100 := xpM0Pz9X11010.child false
private def xpM0Pz9X1101000 := xpM0Pz9X110100.child false
private theorem pM0Pz9X1101000 : Done 16 0 xpM0Pz9X1101000 := ⟨by decide +kernel⟩
private def xpM0Pz9X1101001 := xpM0Pz9X110100.child true
private theorem pM0Pz9X1101001 : Done 16 0 xpM0Pz9X1101001 := ⟨by decide +kernel⟩
private theorem pM0Pz9X110100 : Done 16 0 xpM0Pz9X110100 :=
  Done.join (x := xpM0Pz9X110100) (by decide +kernel) pM0Pz9X1101000 pM0Pz9X1101001
private def xpM0Pz9X110101 := xpM0Pz9X11010.child true
private theorem pM0Pz9X110101 : Done 16 0 xpM0Pz9X110101 := ⟨by decide +kernel⟩
private theorem pM0Pz9X11010 : Done 16 0 xpM0Pz9X11010 :=
  Done.join (x := xpM0Pz9X11010) (by decide +kernel) pM0Pz9X110100 pM0Pz9X110101
private def xpM0Pz9X11011 := xcheckJobM0PB91.child true
private theorem pM0Pz9X11011 : Done 16 0 xpM0Pz9X11011 := ⟨by decide +kernel⟩
private theorem pM0Pz9X1101 : Done 16 0 xcheckJobM0PB91 :=
  Done.join (x := xcheckJobM0PB91) (by decide +kernel) pM0Pz9X11010 pM0Pz9X11011
theorem checkJobM0PB9 : Done 16 0 ((((Job.root (roots true) 0 true ordinary1).child true).child true).child false) :=
  Done.join (x := ((((Job.root (roots true) 0 true ordinary1).child true).child true).child false)) (by decide +kernel) pM0Pz9X1100 pM0Pz9X1101

#print axioms FivePairs.ChartData.checkJobM0PB9

theorem checkJobM0PB10 : Done 16 0 (((((Job.root (roots true) 0 true ordinary1).child true).child true).child true).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobM0PB10

theorem checkJobM0PB11 : Done 16 0 (((((((Job.root (roots true) 0 true ordinary1).child true).child true).child true).child true).child false).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobM0PB11

theorem checkJobM0PB12 : Done 16 0 ((((((((Job.root (roots true) 0 true ordinary1).child true).child true).child true).child true).child false).child true).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobM0PB12

theorem checkJobM0PB13 : Done 16 0 ((((((((((((Job.root (roots true) 0 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobM0PB13

theorem checkJobM0PB14 : Done 16 0 (((((((((((((Job.root (roots true) 0 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobM0PB14

theorem checkJobM0PB15 : Done 16 0 (((((((((((((((Job.root (roots true) 0 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobM0PB15

theorem checkJobM0PB16 : Done 16 0 (((((((((((((((((Job.root (roots true) 0 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobM0PB16

theorem checkJobM0PB17 : Done 16 0 ((((((((((((((((((Job.root (roots true) 0 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobM0PB17

theorem checkJobM0PB18 : Done 16 0 ((((((((((((((((((((Job.root (roots true) 0 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobM0PB18

private def xcheckJobM0PB190 := (((((((((((((((((((((Job.root (roots true) 0 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child false
private theorem pM0Pz19X111101111011111111100 : Done 16 0 xcheckJobM0PB190 := ⟨by decide +kernel⟩
private def xcheckJobM0PB191 := (((((((((((((((((((((Job.root (roots true) 0 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child true
private def xpM0Pz19X1111011110111111111010 := xcheckJobM0PB191.child false
private theorem pM0Pz19X1111011110111111111010 : Done 16 0 xpM0Pz19X1111011110111111111010 := ⟨by decide +kernel⟩
private def xpM0Pz19X1111011110111111111011 := xcheckJobM0PB191.child true
private def xpM0Pz19X11110111101111111110110 := xpM0Pz19X1111011110111111111011.child false
private theorem pM0Pz19X11110111101111111110110 : Done 16 0 xpM0Pz19X11110111101111111110110 := ⟨by decide +kernel⟩
private def xpM0Pz19X11110111101111111110111 := xpM0Pz19X1111011110111111111011.child true
private def xpM0Pz19X111101111011111111101110 := xpM0Pz19X11110111101111111110111.child false
private theorem pM0Pz19X111101111011111111101110 : Done 16 0 xpM0Pz19X111101111011111111101110 := ⟨by decide +kernel⟩
private def xpM0Pz19X111101111011111111101111 := xpM0Pz19X11110111101111111110111.child true
private def xpM0Pz19X1111011110111111111011110 := xpM0Pz19X111101111011111111101111.child false
private theorem pM0Pz19X1111011110111111111011110 : Done 16 0 xpM0Pz19X1111011110111111111011110 := ⟨by decide +kernel⟩
private def xpM0Pz19X1111011110111111111011111 := xpM0Pz19X111101111011111111101111.child true
private def xpM0Pz19X11110111101111111110111110 := xpM0Pz19X1111011110111111111011111.child false
private theorem pM0Pz19X11110111101111111110111110 : Done 16 0 xpM0Pz19X11110111101111111110111110 := ⟨by decide +kernel⟩
private def xpM0Pz19X11110111101111111110111111 := xpM0Pz19X1111011110111111111011111.child true
private def xpM0Pz19X111101111011111111101111110 := xpM0Pz19X11110111101111111110111111.child false
private theorem pM0Pz19X111101111011111111101111110 : Done 16 0 xpM0Pz19X111101111011111111101111110 := ⟨by decide +kernel⟩
private def xpM0Pz19X111101111011111111101111111 := xpM0Pz19X11110111101111111110111111.child true
private def xpM0Pz19X1111011110111111111011111110 := xpM0Pz19X111101111011111111101111111.child false
private theorem pM0Pz19X1111011110111111111011111110 : Done 16 0 xpM0Pz19X1111011110111111111011111110 := ⟨by decide +kernel⟩
private def xpM0Pz19X1111011110111111111011111111 := xpM0Pz19X111101111011111111101111111.child true
private def xpM0Pz19X11110111101111111110111111110 := xpM0Pz19X1111011110111111111011111111.child false
private theorem pM0Pz19X11110111101111111110111111110 : Done 16 0 xpM0Pz19X11110111101111111110111111110 := ⟨by decide +kernel⟩
private def xpM0Pz19X11110111101111111110111111111 := xpM0Pz19X1111011110111111111011111111.child true
private def xpM0Pz19X111101111011111111101111111110 := xpM0Pz19X11110111101111111110111111111.child false
private theorem pM0Pz19X111101111011111111101111111110 : Done 16 0 xpM0Pz19X111101111011111111101111111110 := ⟨by decide +kernel⟩
private def xpM0Pz19X111101111011111111101111111111 := xpM0Pz19X11110111101111111110111111111.child true
private def xpM0Pz19X1111011110111111111011111111110 := xpM0Pz19X111101111011111111101111111111.child false
private theorem pM0Pz19X1111011110111111111011111111110 : Done 16 0 xpM0Pz19X1111011110111111111011111111110 := ⟨by decide +kernel⟩
private def xpM0Pz19X1111011110111111111011111111111 := xpM0Pz19X111101111011111111101111111111.child true
private def xpM0Pz19X11110111101111111110111111111110 := xpM0Pz19X1111011110111111111011111111111.child false
private theorem pM0Pz19X11110111101111111110111111111110 : Done 16 0 xpM0Pz19X11110111101111111110111111111110 := ⟨by decide +kernel⟩
private def xpM0Pz19X11110111101111111110111111111111 := xpM0Pz19X1111011110111111111011111111111.child true
private def xpM0Pz19X111101111011111111101111111111110 := xpM0Pz19X11110111101111111110111111111111.child false
private theorem pM0Pz19X111101111011111111101111111111110 : Done 16 0 xpM0Pz19X111101111011111111101111111111110 := ⟨by decide +kernel⟩
private def xpM0Pz19X111101111011111111101111111111111 := xpM0Pz19X11110111101111111110111111111111.child true
private def xpM0Pz19X1111011110111111111011111111111110 := xpM0Pz19X111101111011111111101111111111111.child false
private theorem pM0Pz19X1111011110111111111011111111111110 : Done 16 0 xpM0Pz19X1111011110111111111011111111111110 := ⟨by decide +kernel⟩
private def xpM0Pz19X1111011110111111111011111111111111 := xpM0Pz19X111101111011111111101111111111111.child true
private theorem pM0Pz19X1111011110111111111011111111111111 : Done 16 0 xpM0Pz19X1111011110111111111011111111111111 := ⟨by decide +kernel⟩
private theorem pM0Pz19X111101111011111111101111111111111 : Done 16 0 xpM0Pz19X111101111011111111101111111111111 :=
  Done.join (x := xpM0Pz19X111101111011111111101111111111111) (by decide +kernel) pM0Pz19X1111011110111111111011111111111110 pM0Pz19X1111011110111111111011111111111111
private theorem pM0Pz19X11110111101111111110111111111111 : Done 16 0 xpM0Pz19X11110111101111111110111111111111 :=
  Done.join (x := xpM0Pz19X11110111101111111110111111111111) (by decide +kernel) pM0Pz19X111101111011111111101111111111110 pM0Pz19X111101111011111111101111111111111
private theorem pM0Pz19X1111011110111111111011111111111 : Done 16 0 xpM0Pz19X1111011110111111111011111111111 :=
  Done.join (x := xpM0Pz19X1111011110111111111011111111111) (by decide +kernel) pM0Pz19X11110111101111111110111111111110 pM0Pz19X11110111101111111110111111111111
private theorem pM0Pz19X111101111011111111101111111111 : Done 16 0 xpM0Pz19X111101111011111111101111111111 :=
  Done.join (x := xpM0Pz19X111101111011111111101111111111) (by decide +kernel) pM0Pz19X1111011110111111111011111111110 pM0Pz19X1111011110111111111011111111111
private theorem pM0Pz19X11110111101111111110111111111 : Done 16 0 xpM0Pz19X11110111101111111110111111111 :=
  Done.join (x := xpM0Pz19X11110111101111111110111111111) (by decide +kernel) pM0Pz19X111101111011111111101111111110 pM0Pz19X111101111011111111101111111111
private theorem pM0Pz19X1111011110111111111011111111 : Done 16 0 xpM0Pz19X1111011110111111111011111111 :=
  Done.join (x := xpM0Pz19X1111011110111111111011111111) (by decide +kernel) pM0Pz19X11110111101111111110111111110 pM0Pz19X11110111101111111110111111111
private theorem pM0Pz19X111101111011111111101111111 : Done 16 0 xpM0Pz19X111101111011111111101111111 :=
  Done.join (x := xpM0Pz19X111101111011111111101111111) (by decide +kernel) pM0Pz19X1111011110111111111011111110 pM0Pz19X1111011110111111111011111111
private theorem pM0Pz19X11110111101111111110111111 : Done 16 0 xpM0Pz19X11110111101111111110111111 :=
  Done.join (x := xpM0Pz19X11110111101111111110111111) (by decide +kernel) pM0Pz19X111101111011111111101111110 pM0Pz19X111101111011111111101111111
private theorem pM0Pz19X1111011110111111111011111 : Done 16 0 xpM0Pz19X1111011110111111111011111 :=
  Done.join (x := xpM0Pz19X1111011110111111111011111) (by decide +kernel) pM0Pz19X11110111101111111110111110 pM0Pz19X11110111101111111110111111
private theorem pM0Pz19X111101111011111111101111 : Done 16 0 xpM0Pz19X111101111011111111101111 :=
  Done.join (x := xpM0Pz19X111101111011111111101111) (by decide +kernel) pM0Pz19X1111011110111111111011110 pM0Pz19X1111011110111111111011111
private theorem pM0Pz19X11110111101111111110111 : Done 16 0 xpM0Pz19X11110111101111111110111 :=
  Done.join (x := xpM0Pz19X11110111101111111110111) (by decide +kernel) pM0Pz19X111101111011111111101110 pM0Pz19X111101111011111111101111
private theorem pM0Pz19X1111011110111111111011 : Done 16 0 xpM0Pz19X1111011110111111111011 :=
  Done.join (x := xpM0Pz19X1111011110111111111011) (by decide +kernel) pM0Pz19X11110111101111111110110 pM0Pz19X11110111101111111110111
private theorem pM0Pz19X111101111011111111101 : Done 16 0 xcheckJobM0PB191 :=
  Done.join (x := xcheckJobM0PB191) (by decide +kernel) pM0Pz19X1111011110111111111010 pM0Pz19X1111011110111111111011
theorem checkJobM0PB19 : Done 16 0 (((((((((((((((((((((Job.root (roots true) 0 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false) :=
  Done.join (x := (((((((((((((((((((((Job.root (roots true) 0 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false)) (by decide +kernel) pM0Pz19X111101111011111111100 pM0Pz19X111101111011111111101

#print axioms FivePairs.ChartData.checkJobM0PB19

private def xcheckJobM0PB200 := ((((((((((((((((((((((Job.root (roots true) 0 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child false
private theorem pM0Pz20X1111011110111111111100 : Done 16 0 xcheckJobM0PB200 := ⟨by decide +kernel⟩
private def xcheckJobM0PB201 := ((((((((((((((((((((((Job.root (roots true) 0 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child true
private theorem pM0Pz20X1111011110111111111101 : Done 16 0 xcheckJobM0PB201 := ⟨by decide +kernel⟩
theorem checkJobM0PB20 : Done 16 0 ((((((((((((((((((((((Job.root (roots true) 0 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false) :=
  Done.join (x := ((((((((((((((((((((((Job.root (roots true) 0 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false)) (by decide +kernel) pM0Pz20X1111011110111111111100 pM0Pz20X1111011110111111111101

#print axioms FivePairs.ChartData.checkJobM0PB20

private def xcheckJobM0PB210 := (((((((((((((((((((((((Job.root (roots true) 0 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child false
private theorem pM0Pz21X11110111101111111111100 : Done 16 0 xcheckJobM0PB210 := ⟨by decide +kernel⟩
private def xcheckJobM0PB211 := (((((((((((((((((((((((Job.root (roots true) 0 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child true
private def xpM0Pz21X111101111011111111111010 := xcheckJobM0PB211.child false
private def xpM0Pz21X1111011110111111111110100 := xpM0Pz21X111101111011111111111010.child false
private theorem pM0Pz21X1111011110111111111110100 : Done 16 0 xpM0Pz21X1111011110111111111110100 := ⟨by decide +kernel⟩
private def xpM0Pz21X1111011110111111111110101 := xpM0Pz21X111101111011111111111010.child true
private theorem pM0Pz21X1111011110111111111110101 : Done 16 0 xpM0Pz21X1111011110111111111110101 := ⟨by decide +kernel⟩
private theorem pM0Pz21X111101111011111111111010 : Done 16 0 xpM0Pz21X111101111011111111111010 :=
  Done.join (x := xpM0Pz21X111101111011111111111010) (by decide +kernel) pM0Pz21X1111011110111111111110100 pM0Pz21X1111011110111111111110101
private def xpM0Pz21X111101111011111111111011 := xcheckJobM0PB211.child true
private theorem pM0Pz21X111101111011111111111011 : Done 16 0 xpM0Pz21X111101111011111111111011 := ⟨by decide +kernel⟩
private theorem pM0Pz21X11110111101111111111101 : Done 16 0 xcheckJobM0PB211 :=
  Done.join (x := xcheckJobM0PB211) (by decide +kernel) pM0Pz21X111101111011111111111010 pM0Pz21X111101111011111111111011
theorem checkJobM0PB21 : Done 16 0 (((((((((((((((((((((((Job.root (roots true) 0 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false) :=
  Done.join (x := (((((((((((((((((((((((Job.root (roots true) 0 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false)) (by decide +kernel) pM0Pz21X11110111101111111111100 pM0Pz21X11110111101111111111101

#print axioms FivePairs.ChartData.checkJobM0PB21

end FivePairs.ChartData
