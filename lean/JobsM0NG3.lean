module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobM0NB80 := (((Job.root (roots true) 0 false ordinary1).child true).child false).child false
private def xpM0Nz8X1000 := xcheckJobM0NB80.child false
private theorem pM0Nz8X1000 : Done 16 0 xpM0Nz8X1000 := ⟨by decide +kernel⟩
private def xpM0Nz8X1001 := xcheckJobM0NB80.child true
private def xpM0Nz8X10010 := xpM0Nz8X1001.child false
private theorem pM0Nz8X10010 : Done 16 0 xpM0Nz8X10010 := ⟨by decide +kernel⟩
private def xpM0Nz8X10011 := xpM0Nz8X1001.child true
private theorem pM0Nz8X10011 : Done 16 0 xpM0Nz8X10011 := ⟨by decide +kernel⟩
private theorem pM0Nz8X1001 : Done 16 0 xpM0Nz8X1001 :=
  Done.join (x := xpM0Nz8X1001) (by decide +kernel) pM0Nz8X10010 pM0Nz8X10011
private theorem pM0Nz8X100 : Done 16 0 xcheckJobM0NB80 :=
  Done.join (x := xcheckJobM0NB80) (by decide +kernel) pM0Nz8X1000 pM0Nz8X1001
private def xcheckJobM0NB81 := (((Job.root (roots true) 0 false ordinary1).child true).child false).child true
private def xpM0Nz8X1010 := xcheckJobM0NB81.child false
private theorem pM0Nz8X1010 : Done 16 0 xpM0Nz8X1010 := ⟨by decide +kernel⟩
private def xpM0Nz8X1011 := xcheckJobM0NB81.child true
private theorem pM0Nz8X1011 : Done 16 0 xpM0Nz8X1011 := ⟨by decide +kernel⟩
private theorem pM0Nz8X101 : Done 16 0 xcheckJobM0NB81 :=
  Done.join (x := xcheckJobM0NB81) (by decide +kernel) pM0Nz8X1010 pM0Nz8X1011
theorem checkJobM0NB8 : Done 16 0 (((Job.root (roots true) 0 false ordinary1).child true).child false) :=
  Done.join (x := (((Job.root (roots true) 0 false ordinary1).child true).child false)) (by decide +kernel) pM0Nz8X100 pM0Nz8X101

#print axioms FivePairs.ChartData.checkJobM0NB8

private def xcheckJobM0NB90 := ((((Job.root (roots true) 0 false ordinary1).child true).child true).child false).child false
private theorem pM0Nz9X1100 : Done 16 0 xcheckJobM0NB90 := ⟨by decide +kernel⟩
private def xcheckJobM0NB91 := ((((Job.root (roots true) 0 false ordinary1).child true).child true).child false).child true
private def xpM0Nz9X11010 := xcheckJobM0NB91.child false
private def xpM0Nz9X110100 := xpM0Nz9X11010.child false
private def xpM0Nz9X1101000 := xpM0Nz9X110100.child false
private theorem pM0Nz9X1101000 : Done 16 0 xpM0Nz9X1101000 := ⟨by decide +kernel⟩
private def xpM0Nz9X1101001 := xpM0Nz9X110100.child true
private theorem pM0Nz9X1101001 : Done 16 0 xpM0Nz9X1101001 := ⟨by decide +kernel⟩
private theorem pM0Nz9X110100 : Done 16 0 xpM0Nz9X110100 :=
  Done.join (x := xpM0Nz9X110100) (by decide +kernel) pM0Nz9X1101000 pM0Nz9X1101001
private def xpM0Nz9X110101 := xpM0Nz9X11010.child true
private theorem pM0Nz9X110101 : Done 16 0 xpM0Nz9X110101 := ⟨by decide +kernel⟩
private theorem pM0Nz9X11010 : Done 16 0 xpM0Nz9X11010 :=
  Done.join (x := xpM0Nz9X11010) (by decide +kernel) pM0Nz9X110100 pM0Nz9X110101
private def xpM0Nz9X11011 := xcheckJobM0NB91.child true
private theorem pM0Nz9X11011 : Done 16 0 xpM0Nz9X11011 := ⟨by decide +kernel⟩
private theorem pM0Nz9X1101 : Done 16 0 xcheckJobM0NB91 :=
  Done.join (x := xcheckJobM0NB91) (by decide +kernel) pM0Nz9X11010 pM0Nz9X11011
theorem checkJobM0NB9 : Done 16 0 ((((Job.root (roots true) 0 false ordinary1).child true).child true).child false) :=
  Done.join (x := ((((Job.root (roots true) 0 false ordinary1).child true).child true).child false)) (by decide +kernel) pM0Nz9X1100 pM0Nz9X1101

#print axioms FivePairs.ChartData.checkJobM0NB9

theorem checkJobM0NB10 : Done 16 0 (((((Job.root (roots true) 0 false ordinary1).child true).child true).child true).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobM0NB10

theorem checkJobM0NB11 : Done 16 0 (((((((Job.root (roots true) 0 false ordinary1).child true).child true).child true).child true).child false).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobM0NB11

theorem checkJobM0NB12 : Done 16 0 ((((((((Job.root (roots true) 0 false ordinary1).child true).child true).child true).child true).child false).child true).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobM0NB12

theorem checkJobM0NB13 : Done 16 0 ((((((((((((Job.root (roots true) 0 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobM0NB13

theorem checkJobM0NB14 : Done 16 0 (((((((((((((Job.root (roots true) 0 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobM0NB14

theorem checkJobM0NB15 : Done 16 0 (((((((((((((((Job.root (roots true) 0 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobM0NB15

theorem checkJobM0NB16 : Done 16 0 (((((((((((((((((Job.root (roots true) 0 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobM0NB16

theorem checkJobM0NB17 : Done 16 0 ((((((((((((((((((Job.root (roots true) 0 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobM0NB17

theorem checkJobM0NB18 : Done 16 0 ((((((((((((((((((((Job.root (roots true) 0 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobM0NB18

private def xcheckJobM0NB190 := (((((((((((((((((((((Job.root (roots true) 0 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child false
private theorem pM0Nz19X111101111011111111100 : Done 16 0 xcheckJobM0NB190 := ⟨by decide +kernel⟩
private def xcheckJobM0NB191 := (((((((((((((((((((((Job.root (roots true) 0 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child true
private def xpM0Nz19X1111011110111111111010 := xcheckJobM0NB191.child false
private theorem pM0Nz19X1111011110111111111010 : Done 16 0 xpM0Nz19X1111011110111111111010 := ⟨by decide +kernel⟩
private def xpM0Nz19X1111011110111111111011 := xcheckJobM0NB191.child true
private def xpM0Nz19X11110111101111111110110 := xpM0Nz19X1111011110111111111011.child false
private theorem pM0Nz19X11110111101111111110110 : Done 16 0 xpM0Nz19X11110111101111111110110 := ⟨by decide +kernel⟩
private def xpM0Nz19X11110111101111111110111 := xpM0Nz19X1111011110111111111011.child true
private def xpM0Nz19X111101111011111111101110 := xpM0Nz19X11110111101111111110111.child false
private theorem pM0Nz19X111101111011111111101110 : Done 16 0 xpM0Nz19X111101111011111111101110 := ⟨by decide +kernel⟩
private def xpM0Nz19X111101111011111111101111 := xpM0Nz19X11110111101111111110111.child true
private def xpM0Nz19X1111011110111111111011110 := xpM0Nz19X111101111011111111101111.child false
private theorem pM0Nz19X1111011110111111111011110 : Done 16 0 xpM0Nz19X1111011110111111111011110 := ⟨by decide +kernel⟩
private def xpM0Nz19X1111011110111111111011111 := xpM0Nz19X111101111011111111101111.child true
private theorem pM0Nz19X1111011110111111111011111 : Done 16 0 xpM0Nz19X1111011110111111111011111 := ⟨by decide +kernel⟩
private theorem pM0Nz19X111101111011111111101111 : Done 16 0 xpM0Nz19X111101111011111111101111 :=
  Done.join (x := xpM0Nz19X111101111011111111101111) (by decide +kernel) pM0Nz19X1111011110111111111011110 pM0Nz19X1111011110111111111011111
private theorem pM0Nz19X11110111101111111110111 : Done 16 0 xpM0Nz19X11110111101111111110111 :=
  Done.join (x := xpM0Nz19X11110111101111111110111) (by decide +kernel) pM0Nz19X111101111011111111101110 pM0Nz19X111101111011111111101111
private theorem pM0Nz19X1111011110111111111011 : Done 16 0 xpM0Nz19X1111011110111111111011 :=
  Done.join (x := xpM0Nz19X1111011110111111111011) (by decide +kernel) pM0Nz19X11110111101111111110110 pM0Nz19X11110111101111111110111
private theorem pM0Nz19X111101111011111111101 : Done 16 0 xcheckJobM0NB191 :=
  Done.join (x := xcheckJobM0NB191) (by decide +kernel) pM0Nz19X1111011110111111111010 pM0Nz19X1111011110111111111011
theorem checkJobM0NB19 : Done 16 0 (((((((((((((((((((((Job.root (roots true) 0 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false) :=
  Done.join (x := (((((((((((((((((((((Job.root (roots true) 0 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false)) (by decide +kernel) pM0Nz19X111101111011111111100 pM0Nz19X111101111011111111101

#print axioms FivePairs.ChartData.checkJobM0NB19

theorem checkJobM0NB20 : Done 16 0 ((((((((((((((((((((((Job.root (roots true) 0 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobM0NB20

end FivePairs.ChartData
