module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobM2NB140 := (((((((((((((((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child false).child false
private def xpM2Nz14X111101111011110000 := xcheckJobM2NB140.child false
private theorem pM2Nz14X111101111011110000 : Done 16 2 xpM2Nz14X111101111011110000 := ⟨by decide +kernel⟩
private def xpM2Nz14X111101111011110001 := xcheckJobM2NB140.child true
private theorem pM2Nz14X111101111011110001 : Done 16 2 xpM2Nz14X111101111011110001 := ⟨by decide +kernel⟩
private theorem pM2Nz14X11110111101111000 : Done 16 2 xcheckJobM2NB140 :=
  Done.join (x := xcheckJobM2NB140) (by decide +kernel) pM2Nz14X111101111011110000 pM2Nz14X111101111011110001
private def xcheckJobM2NB141 := (((((((((((((((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child false).child true
private theorem pM2Nz14X11110111101111001 : Done 16 2 xcheckJobM2NB141 := ⟨by decide +kernel⟩
theorem checkJobM2NB14 : Done 16 2 (((((((((((((((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child false) :=
  Done.join (x := (((((((((((((((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child false)) (by decide +kernel) pM2Nz14X11110111101111000 pM2Nz14X11110111101111001

#print axioms FivePairs.ChartData.checkJobM2NB14

theorem checkJobM2NB15 : Done 16 2 ((((((((((((((((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobM2NB15

theorem checkJobM2NB16 : Done 16 2 (((((((((((((((((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobM2NB16

theorem checkJobM2NB17 : Done 16 2 ((((((((((((((((((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobM2NB17

private def xcheckJobM2NB180 := (((((((((((((((((((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child false
private theorem pM2Nz18X111101111011110111100 : Done 16 2 xcheckJobM2NB180 := ⟨by decide +kernel⟩
private def xcheckJobM2NB181 := (((((((((((((((((((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true
private def xpM2Nz18X1111011110111101111010 := xcheckJobM2NB181.child false
private theorem pM2Nz18X1111011110111101111010 : Done 16 2 xpM2Nz18X1111011110111101111010 := ⟨by decide +kernel⟩
private def xpM2Nz18X1111011110111101111011 := xcheckJobM2NB181.child true
private def xpM2Nz18X11110111101111011110110 := xpM2Nz18X1111011110111101111011.child false
private theorem pM2Nz18X11110111101111011110110 : Done 16 2 xpM2Nz18X11110111101111011110110 := ⟨by decide +kernel⟩
private def xpM2Nz18X11110111101111011110111 := xpM2Nz18X1111011110111101111011.child true
private def xpM2Nz18X111101111011110111101110 := xpM2Nz18X11110111101111011110111.child false
private theorem pM2Nz18X111101111011110111101110 : Done 16 2 xpM2Nz18X111101111011110111101110 := ⟨by decide +kernel⟩
private def xpM2Nz18X111101111011110111101111 := xpM2Nz18X11110111101111011110111.child true
private def xpM2Nz18X1111011110111101111011110 := xpM2Nz18X111101111011110111101111.child false
private theorem pM2Nz18X1111011110111101111011110 : Done 16 2 xpM2Nz18X1111011110111101111011110 := ⟨by decide +kernel⟩
private def xpM2Nz18X1111011110111101111011111 := xpM2Nz18X111101111011110111101111.child true
private def xpM2Nz18X11110111101111011110111110 := xpM2Nz18X1111011110111101111011111.child false
private theorem pM2Nz18X11110111101111011110111110 : Done 16 2 xpM2Nz18X11110111101111011110111110 := ⟨by decide +kernel⟩
private def xpM2Nz18X11110111101111011110111111 := xpM2Nz18X1111011110111101111011111.child true
private def xpM2Nz18X111101111011110111101111110 := xpM2Nz18X11110111101111011110111111.child false
private theorem pM2Nz18X111101111011110111101111110 : Done 16 2 xpM2Nz18X111101111011110111101111110 := ⟨by decide +kernel⟩
private def xpM2Nz18X111101111011110111101111111 := xpM2Nz18X11110111101111011110111111.child true
private def xpM2Nz18X1111011110111101111011111110 := xpM2Nz18X111101111011110111101111111.child false
private theorem pM2Nz18X1111011110111101111011111110 : Done 16 2 xpM2Nz18X1111011110111101111011111110 := ⟨by decide +kernel⟩
private def xpM2Nz18X1111011110111101111011111111 := xpM2Nz18X111101111011110111101111111.child true
private def xpM2Nz18X11110111101111011110111111110 := xpM2Nz18X1111011110111101111011111111.child false
private theorem pM2Nz18X11110111101111011110111111110 : Done 16 2 xpM2Nz18X11110111101111011110111111110 := ⟨by decide +kernel⟩
private def xpM2Nz18X11110111101111011110111111111 := xpM2Nz18X1111011110111101111011111111.child true
private def xpM2Nz18X111101111011110111101111111110 := xpM2Nz18X11110111101111011110111111111.child false
private theorem pM2Nz18X111101111011110111101111111110 : Done 16 2 xpM2Nz18X111101111011110111101111111110 := ⟨by decide +kernel⟩
private def xpM2Nz18X111101111011110111101111111111 := xpM2Nz18X11110111101111011110111111111.child true
private def xpM2Nz18X1111011110111101111011111111110 := xpM2Nz18X111101111011110111101111111111.child false
private theorem pM2Nz18X1111011110111101111011111111110 : Done 16 2 xpM2Nz18X1111011110111101111011111111110 := ⟨by decide +kernel⟩
private def xpM2Nz18X1111011110111101111011111111111 := xpM2Nz18X111101111011110111101111111111.child true
private def xpM2Nz18X11110111101111011110111111111110 := xpM2Nz18X1111011110111101111011111111111.child false
private theorem pM2Nz18X11110111101111011110111111111110 : Done 16 2 xpM2Nz18X11110111101111011110111111111110 := ⟨by decide +kernel⟩
private def xpM2Nz18X11110111101111011110111111111111 := xpM2Nz18X1111011110111101111011111111111.child true
private def xpM2Nz18X111101111011110111101111111111110 := xpM2Nz18X11110111101111011110111111111111.child false
private theorem pM2Nz18X111101111011110111101111111111110 : Done 16 2 xpM2Nz18X111101111011110111101111111111110 := ⟨by decide +kernel⟩
private def xpM2Nz18X111101111011110111101111111111111 := xpM2Nz18X11110111101111011110111111111111.child true
private def xpM2Nz18X1111011110111101111011111111111110 := xpM2Nz18X111101111011110111101111111111111.child false
private theorem pM2Nz18X1111011110111101111011111111111110 : Done 16 2 xpM2Nz18X1111011110111101111011111111111110 := ⟨by decide +kernel⟩
private def xpM2Nz18X1111011110111101111011111111111111 := xpM2Nz18X111101111011110111101111111111111.child true
private theorem pM2Nz18X1111011110111101111011111111111111 : Done 16 2 xpM2Nz18X1111011110111101111011111111111111 := ⟨by decide +kernel⟩
private theorem pM2Nz18X111101111011110111101111111111111 : Done 16 2 xpM2Nz18X111101111011110111101111111111111 :=
  Done.join (x := xpM2Nz18X111101111011110111101111111111111) (by decide +kernel) pM2Nz18X1111011110111101111011111111111110 pM2Nz18X1111011110111101111011111111111111
private theorem pM2Nz18X11110111101111011110111111111111 : Done 16 2 xpM2Nz18X11110111101111011110111111111111 :=
  Done.join (x := xpM2Nz18X11110111101111011110111111111111) (by decide +kernel) pM2Nz18X111101111011110111101111111111110 pM2Nz18X111101111011110111101111111111111
private theorem pM2Nz18X1111011110111101111011111111111 : Done 16 2 xpM2Nz18X1111011110111101111011111111111 :=
  Done.join (x := xpM2Nz18X1111011110111101111011111111111) (by decide +kernel) pM2Nz18X11110111101111011110111111111110 pM2Nz18X11110111101111011110111111111111
private theorem pM2Nz18X111101111011110111101111111111 : Done 16 2 xpM2Nz18X111101111011110111101111111111 :=
  Done.join (x := xpM2Nz18X111101111011110111101111111111) (by decide +kernel) pM2Nz18X1111011110111101111011111111110 pM2Nz18X1111011110111101111011111111111
private theorem pM2Nz18X11110111101111011110111111111 : Done 16 2 xpM2Nz18X11110111101111011110111111111 :=
  Done.join (x := xpM2Nz18X11110111101111011110111111111) (by decide +kernel) pM2Nz18X111101111011110111101111111110 pM2Nz18X111101111011110111101111111111
private theorem pM2Nz18X1111011110111101111011111111 : Done 16 2 xpM2Nz18X1111011110111101111011111111 :=
  Done.join (x := xpM2Nz18X1111011110111101111011111111) (by decide +kernel) pM2Nz18X11110111101111011110111111110 pM2Nz18X11110111101111011110111111111
private theorem pM2Nz18X111101111011110111101111111 : Done 16 2 xpM2Nz18X111101111011110111101111111 :=
  Done.join (x := xpM2Nz18X111101111011110111101111111) (by decide +kernel) pM2Nz18X1111011110111101111011111110 pM2Nz18X1111011110111101111011111111
private theorem pM2Nz18X11110111101111011110111111 : Done 16 2 xpM2Nz18X11110111101111011110111111 :=
  Done.join (x := xpM2Nz18X11110111101111011110111111) (by decide +kernel) pM2Nz18X111101111011110111101111110 pM2Nz18X111101111011110111101111111
private theorem pM2Nz18X1111011110111101111011111 : Done 16 2 xpM2Nz18X1111011110111101111011111 :=
  Done.join (x := xpM2Nz18X1111011110111101111011111) (by decide +kernel) pM2Nz18X11110111101111011110111110 pM2Nz18X11110111101111011110111111
private theorem pM2Nz18X111101111011110111101111 : Done 16 2 xpM2Nz18X111101111011110111101111 :=
  Done.join (x := xpM2Nz18X111101111011110111101111) (by decide +kernel) pM2Nz18X1111011110111101111011110 pM2Nz18X1111011110111101111011111
private theorem pM2Nz18X11110111101111011110111 : Done 16 2 xpM2Nz18X11110111101111011110111 :=
  Done.join (x := xpM2Nz18X11110111101111011110111) (by decide +kernel) pM2Nz18X111101111011110111101110 pM2Nz18X111101111011110111101111
private theorem pM2Nz18X1111011110111101111011 : Done 16 2 xpM2Nz18X1111011110111101111011 :=
  Done.join (x := xpM2Nz18X1111011110111101111011) (by decide +kernel) pM2Nz18X11110111101111011110110 pM2Nz18X11110111101111011110111
private theorem pM2Nz18X111101111011110111101 : Done 16 2 xcheckJobM2NB181 :=
  Done.join (x := xcheckJobM2NB181) (by decide +kernel) pM2Nz18X1111011110111101111010 pM2Nz18X1111011110111101111011
theorem checkJobM2NB18 : Done 16 2 (((((((((((((((((((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false) :=
  Done.join (x := (((((((((((((((((((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false)) (by decide +kernel) pM2Nz18X111101111011110111100 pM2Nz18X111101111011110111101

#print axioms FivePairs.ChartData.checkJobM2NB18

private def xcheckJobM2NB190 := ((((((((((((((((((((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child false).child false
private def xpM2Nz19X11110111101111011111000 := xcheckJobM2NB190.child false
private theorem pM2Nz19X11110111101111011111000 : Done 16 2 xpM2Nz19X11110111101111011111000 := ⟨by decide +kernel⟩
private def xpM2Nz19X11110111101111011111001 := xcheckJobM2NB190.child true
private def xpM2Nz19X111101111011110111110010 := xpM2Nz19X11110111101111011111001.child false
private theorem pM2Nz19X111101111011110111110010 : Done 16 2 xpM2Nz19X111101111011110111110010 := ⟨by decide +kernel⟩
private def xpM2Nz19X111101111011110111110011 := xpM2Nz19X11110111101111011111001.child true
private def xpM2Nz19X1111011110111101111100110 := xpM2Nz19X111101111011110111110011.child false
private theorem pM2Nz19X1111011110111101111100110 : Done 16 2 xpM2Nz19X1111011110111101111100110 := ⟨by decide +kernel⟩
private def xpM2Nz19X1111011110111101111100111 := xpM2Nz19X111101111011110111110011.child true
private theorem pM2Nz19X1111011110111101111100111 : Done 16 2 xpM2Nz19X1111011110111101111100111 := ⟨by decide +kernel⟩
private theorem pM2Nz19X111101111011110111110011 : Done 16 2 xpM2Nz19X111101111011110111110011 :=
  Done.join (x := xpM2Nz19X111101111011110111110011) (by decide +kernel) pM2Nz19X1111011110111101111100110 pM2Nz19X1111011110111101111100111
private theorem pM2Nz19X11110111101111011111001 : Done 16 2 xpM2Nz19X11110111101111011111001 :=
  Done.join (x := xpM2Nz19X11110111101111011111001) (by decide +kernel) pM2Nz19X111101111011110111110010 pM2Nz19X111101111011110111110011
private theorem pM2Nz19X1111011110111101111100 : Done 16 2 xcheckJobM2NB190 :=
  Done.join (x := xcheckJobM2NB190) (by decide +kernel) pM2Nz19X11110111101111011111000 pM2Nz19X11110111101111011111001
private def xcheckJobM2NB191 := ((((((((((((((((((((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child false).child true
private theorem pM2Nz19X1111011110111101111101 : Done 16 2 xcheckJobM2NB191 := ⟨by decide +kernel⟩
theorem checkJobM2NB19 : Done 16 2 ((((((((((((((((((((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child false) :=
  Done.join (x := ((((((((((((((((((((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child false)) (by decide +kernel) pM2Nz19X1111011110111101111100 pM2Nz19X1111011110111101111101

#print axioms FivePairs.ChartData.checkJobM2NB19

private def xcheckJobM2NB200 := (((((((((((((((((((((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child false).child false
private theorem pM2Nz20X11110111101111011111100 : Done 16 2 xcheckJobM2NB200 := ⟨by decide +kernel⟩
private def xcheckJobM2NB201 := (((((((((((((((((((((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child false).child true
private def xpM2Nz20X111101111011110111111010 := xcheckJobM2NB201.child false
private def xpM2Nz20X1111011110111101111110100 := xpM2Nz20X111101111011110111111010.child false
private theorem pM2Nz20X1111011110111101111110100 : Done 16 2 xpM2Nz20X1111011110111101111110100 := ⟨by decide +kernel⟩
private def xpM2Nz20X1111011110111101111110101 := xpM2Nz20X111101111011110111111010.child true
private theorem pM2Nz20X1111011110111101111110101 : Done 16 2 xpM2Nz20X1111011110111101111110101 := ⟨by decide +kernel⟩
private theorem pM2Nz20X111101111011110111111010 : Done 16 2 xpM2Nz20X111101111011110111111010 :=
  Done.join (x := xpM2Nz20X111101111011110111111010) (by decide +kernel) pM2Nz20X1111011110111101111110100 pM2Nz20X1111011110111101111110101
private def xpM2Nz20X111101111011110111111011 := xcheckJobM2NB201.child true
private theorem pM2Nz20X111101111011110111111011 : Done 16 2 xpM2Nz20X111101111011110111111011 := ⟨by decide +kernel⟩
private theorem pM2Nz20X11110111101111011111101 : Done 16 2 xcheckJobM2NB201 :=
  Done.join (x := xcheckJobM2NB201) (by decide +kernel) pM2Nz20X111101111011110111111010 pM2Nz20X111101111011110111111011
theorem checkJobM2NB20 : Done 16 2 (((((((((((((((((((((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child false) :=
  Done.join (x := (((((((((((((((((((((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child false)) (by decide +kernel) pM2Nz20X11110111101111011111100 pM2Nz20X11110111101111011111101

#print axioms FivePairs.ChartData.checkJobM2NB20

theorem checkJobM2NB21 : Done 16 2 ((((((((((((((((((((((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobM2NB21

end FivePairs.ChartData
