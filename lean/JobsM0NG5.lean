module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobM0NB290 := ((((((((((((((((((((((Job.root (roots true) 0 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child false).child false
private theorem pM0Nz29X1111011111111101111000 : Done 16 0 xcheckJobM0NB290 := ⟨by decide +kernel⟩
private def xcheckJobM0NB291 := ((((((((((((((((((((((Job.root (roots true) 0 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child false).child true
private theorem pM0Nz29X1111011111111101111001 : Done 16 0 xcheckJobM0NB291 := ⟨by decide +kernel⟩
theorem checkJobM0NB29 : Done 16 0 ((((((((((((((((((((((Job.root (roots true) 0 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child false) :=
  Done.join (x := ((((((((((((((((((((((Job.root (roots true) 0 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child false)) (by decide +kernel) pM0Nz29X1111011111111101111000 pM0Nz29X1111011111111101111001

#print axioms FivePairs.ChartData.checkJobM0NB29

private def xcheckJobM0NB300 := (((((((((((((((((((((((Job.root (roots true) 0 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child false).child false
private theorem pM0Nz30X11110111111111011110100 : Done 16 0 xcheckJobM0NB300 := ⟨by decide +kernel⟩
private def xcheckJobM0NB301 := (((((((((((((((((((((((Job.root (roots true) 0 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child false).child true
private def xpM0Nz30X111101111111110111101010 := xcheckJobM0NB301.child false
private theorem pM0Nz30X111101111111110111101010 : Done 16 0 xpM0Nz30X111101111111110111101010 := ⟨by decide +kernel⟩
private def xpM0Nz30X111101111111110111101011 := xcheckJobM0NB301.child true
private theorem pM0Nz30X111101111111110111101011 : Done 16 0 xpM0Nz30X111101111111110111101011 := ⟨by decide +kernel⟩
private theorem pM0Nz30X11110111111111011110101 : Done 16 0 xcheckJobM0NB301 :=
  Done.join (x := xcheckJobM0NB301) (by decide +kernel) pM0Nz30X111101111111110111101010 pM0Nz30X111101111111110111101011
theorem checkJobM0NB30 : Done 16 0 (((((((((((((((((((((((Job.root (roots true) 0 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child false) :=
  Done.join (x := (((((((((((((((((((((((Job.root (roots true) 0 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child false)) (by decide +kernel) pM0Nz30X11110111111111011110100 pM0Nz30X11110111111111011110101

#print axioms FivePairs.ChartData.checkJobM0NB30

theorem checkJobM0NB31 : Done 16 0 ((((((((((((((((((((((((Job.root (roots true) 0 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobM0NB31

theorem checkJobM0NB32 : Done 16 0 (((((((((((((((((((((((((Job.root (roots true) 0 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobM0NB32

private def xcheckJobM0NB330 := ((((((((((((((((((((((((((Job.root (roots true) 0 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child false
private def xpM0Nz33X111101111111110111101111000 := xcheckJobM0NB330.child false
private theorem pM0Nz33X111101111111110111101111000 : Done 16 0 xpM0Nz33X111101111111110111101111000 := ⟨by decide +kernel⟩
private def xpM0Nz33X111101111111110111101111001 := xcheckJobM0NB330.child true
private def xpM0Nz33X1111011111111101111011110010 := xpM0Nz33X111101111111110111101111001.child false
private theorem pM0Nz33X1111011111111101111011110010 : Done 16 0 xpM0Nz33X1111011111111101111011110010 := ⟨by decide +kernel⟩
private def xpM0Nz33X1111011111111101111011110011 := xpM0Nz33X111101111111110111101111001.child true
private def xpM0Nz33X11110111111111011110111100110 := xpM0Nz33X1111011111111101111011110011.child false
private def xpM0Nz33X111101111111110111101111001100 := xpM0Nz33X11110111111111011110111100110.child false
private theorem pM0Nz33X111101111111110111101111001100 : Done 16 0 xpM0Nz33X111101111111110111101111001100 := ⟨by decide +kernel⟩
private def xpM0Nz33X111101111111110111101111001101 := xpM0Nz33X11110111111111011110111100110.child true
private theorem pM0Nz33X111101111111110111101111001101 : Done 16 0 xpM0Nz33X111101111111110111101111001101 := ⟨by decide +kernel⟩
private theorem pM0Nz33X11110111111111011110111100110 : Done 16 0 xpM0Nz33X11110111111111011110111100110 :=
  Done.join (x := xpM0Nz33X11110111111111011110111100110) (by decide +kernel) pM0Nz33X111101111111110111101111001100 pM0Nz33X111101111111110111101111001101
private def xpM0Nz33X11110111111111011110111100111 := xpM0Nz33X1111011111111101111011110011.child true
private theorem pM0Nz33X11110111111111011110111100111 : Done 16 0 xpM0Nz33X11110111111111011110111100111 := ⟨by decide +kernel⟩
private theorem pM0Nz33X1111011111111101111011110011 : Done 16 0 xpM0Nz33X1111011111111101111011110011 :=
  Done.join (x := xpM0Nz33X1111011111111101111011110011) (by decide +kernel) pM0Nz33X11110111111111011110111100110 pM0Nz33X11110111111111011110111100111
private theorem pM0Nz33X111101111111110111101111001 : Done 16 0 xpM0Nz33X111101111111110111101111001 :=
  Done.join (x := xpM0Nz33X111101111111110111101111001) (by decide +kernel) pM0Nz33X1111011111111101111011110010 pM0Nz33X1111011111111101111011110011
private theorem pM0Nz33X11110111111111011110111100 : Done 16 0 xcheckJobM0NB330 :=
  Done.join (x := xcheckJobM0NB330) (by decide +kernel) pM0Nz33X111101111111110111101111000 pM0Nz33X111101111111110111101111001
private def xcheckJobM0NB331 := ((((((((((((((((((((((((((Job.root (roots true) 0 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true
private theorem pM0Nz33X11110111111111011110111101 : Done 16 0 xcheckJobM0NB331 := ⟨by decide +kernel⟩
theorem checkJobM0NB33 : Done 16 0 ((((((((((((((((((((((((((Job.root (roots true) 0 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false) :=
  Done.join (x := ((((((((((((((((((((((((((Job.root (roots true) 0 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false)) (by decide +kernel) pM0Nz33X11110111111111011110111100 pM0Nz33X11110111111111011110111101

#print axioms FivePairs.ChartData.checkJobM0NB33

end FivePairs.ChartData
