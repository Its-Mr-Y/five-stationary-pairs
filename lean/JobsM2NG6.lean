module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobM2NB300 := ((((((((((((((((((((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child false).child false
private def xpM2Nz30X11110111101111111110000 := xcheckJobM2NB300.child false
private theorem pM2Nz30X11110111101111111110000 : Done 16 2 xpM2Nz30X11110111101111111110000 := ⟨by decide +kernel⟩
private def xpM2Nz30X11110111101111111110001 := xcheckJobM2NB300.child true
private def xpM2Nz30X111101111011111111100010 := xpM2Nz30X11110111101111111110001.child false
private def xpM2Nz30X1111011110111111111000100 := xpM2Nz30X111101111011111111100010.child false
private theorem pM2Nz30X1111011110111111111000100 : Done 16 2 xpM2Nz30X1111011110111111111000100 := ⟨by decide +kernel⟩
private def xpM2Nz30X1111011110111111111000101 := xpM2Nz30X111101111011111111100010.child true
private theorem pM2Nz30X1111011110111111111000101 : Done 16 2 xpM2Nz30X1111011110111111111000101 := ⟨by decide +kernel⟩
private theorem pM2Nz30X111101111011111111100010 : Done 16 2 xpM2Nz30X111101111011111111100010 :=
  Done.join (x := xpM2Nz30X111101111011111111100010) (by decide +kernel) pM2Nz30X1111011110111111111000100 pM2Nz30X1111011110111111111000101
private def xpM2Nz30X111101111011111111100011 := xpM2Nz30X11110111101111111110001.child true
private theorem pM2Nz30X111101111011111111100011 : Done 16 2 xpM2Nz30X111101111011111111100011 := ⟨by decide +kernel⟩
private theorem pM2Nz30X11110111101111111110001 : Done 16 2 xpM2Nz30X11110111101111111110001 :=
  Done.join (x := xpM2Nz30X11110111101111111110001) (by decide +kernel) pM2Nz30X111101111011111111100010 pM2Nz30X111101111011111111100011
private theorem pM2Nz30X1111011110111111111000 : Done 16 2 xcheckJobM2NB300 :=
  Done.join (x := xcheckJobM2NB300) (by decide +kernel) pM2Nz30X11110111101111111110000 pM2Nz30X11110111101111111110001
private def xcheckJobM2NB301 := ((((((((((((((((((((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child false).child true
private theorem pM2Nz30X1111011110111111111001 : Done 16 2 xcheckJobM2NB301 := ⟨by decide +kernel⟩
theorem checkJobM2NB30 : Done 16 2 ((((((((((((((((((((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child false) :=
  Done.join (x := ((((((((((((((((((((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child false)) (by decide +kernel) pM2Nz30X1111011110111111111000 pM2Nz30X1111011110111111111001

#print axioms FivePairs.ChartData.checkJobM2NB30

private def xcheckJobM2NB310 := (((((((((((((((((((((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child true).child false).child false
private theorem pM2Nz31X11110111101111111110100 : Done 16 2 xcheckJobM2NB310 := ⟨by decide +kernel⟩
private def xcheckJobM2NB311 := (((((((((((((((((((((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child true).child false).child true
private def xpM2Nz31X111101111011111111101010 := xcheckJobM2NB311.child false
private def xpM2Nz31X1111011110111111111010100 := xpM2Nz31X111101111011111111101010.child false
private theorem pM2Nz31X1111011110111111111010100 : Done 16 2 xpM2Nz31X1111011110111111111010100 := ⟨by decide +kernel⟩
private def xpM2Nz31X1111011110111111111010101 := xpM2Nz31X111101111011111111101010.child true
private theorem pM2Nz31X1111011110111111111010101 : Done 16 2 xpM2Nz31X1111011110111111111010101 := ⟨by decide +kernel⟩
private theorem pM2Nz31X111101111011111111101010 : Done 16 2 xpM2Nz31X111101111011111111101010 :=
  Done.join (x := xpM2Nz31X111101111011111111101010) (by decide +kernel) pM2Nz31X1111011110111111111010100 pM2Nz31X1111011110111111111010101
private def xpM2Nz31X111101111011111111101011 := xcheckJobM2NB311.child true
private theorem pM2Nz31X111101111011111111101011 : Done 16 2 xpM2Nz31X111101111011111111101011 := ⟨by decide +kernel⟩
private theorem pM2Nz31X11110111101111111110101 : Done 16 2 xcheckJobM2NB311 :=
  Done.join (x := xcheckJobM2NB311) (by decide +kernel) pM2Nz31X111101111011111111101010 pM2Nz31X111101111011111111101011
theorem checkJobM2NB31 : Done 16 2 (((((((((((((((((((((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child true).child false) :=
  Done.join (x := (((((((((((((((((((((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child true).child false)) (by decide +kernel) pM2Nz31X11110111101111111110100 pM2Nz31X11110111101111111110101

#print axioms FivePairs.ChartData.checkJobM2NB31

theorem checkJobM2NB32 : Done 16 2 (((((((((((((((((((((((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child true).child true).child true).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobM2NB32

private def xcheckJobM2NB330 := ((((((((((((((((((((((((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child false
private def xpM2Nz33X111101111011111111101111000 := xcheckJobM2NB330.child false
private theorem pM2Nz33X111101111011111111101111000 : Done 16 2 xpM2Nz33X111101111011111111101111000 := ⟨by decide +kernel⟩
private def xpM2Nz33X111101111011111111101111001 := xcheckJobM2NB330.child true
private def xpM2Nz33X1111011110111111111011110010 := xpM2Nz33X111101111011111111101111001.child false
private def xpM2Nz33X11110111101111111110111100100 := xpM2Nz33X1111011110111111111011110010.child false
private def xpM2Nz33X111101111011111111101111001000 := xpM2Nz33X11110111101111111110111100100.child false
private def xpM2Nz33X1111011110111111111011110010000 := xpM2Nz33X111101111011111111101111001000.child false
private theorem pM2Nz33X1111011110111111111011110010000 : Done 16 2 xpM2Nz33X1111011110111111111011110010000 := ⟨by decide +kernel⟩
private def xpM2Nz33X1111011110111111111011110010001 := xpM2Nz33X111101111011111111101111001000.child true
private theorem pM2Nz33X1111011110111111111011110010001 : Done 16 2 xpM2Nz33X1111011110111111111011110010001 := ⟨by decide +kernel⟩
private theorem pM2Nz33X111101111011111111101111001000 : Done 16 2 xpM2Nz33X111101111011111111101111001000 :=
  Done.join (x := xpM2Nz33X111101111011111111101111001000) (by decide +kernel) pM2Nz33X1111011110111111111011110010000 pM2Nz33X1111011110111111111011110010001
private def xpM2Nz33X111101111011111111101111001001 := xpM2Nz33X11110111101111111110111100100.child true
private theorem pM2Nz33X111101111011111111101111001001 : Done 16 2 xpM2Nz33X111101111011111111101111001001 := ⟨by decide +kernel⟩
private theorem pM2Nz33X11110111101111111110111100100 : Done 16 2 xpM2Nz33X11110111101111111110111100100 :=
  Done.join (x := xpM2Nz33X11110111101111111110111100100) (by decide +kernel) pM2Nz33X111101111011111111101111001000 pM2Nz33X111101111011111111101111001001
private def xpM2Nz33X11110111101111111110111100101 := xpM2Nz33X1111011110111111111011110010.child true
private theorem pM2Nz33X11110111101111111110111100101 : Done 16 2 xpM2Nz33X11110111101111111110111100101 := ⟨by decide +kernel⟩
private theorem pM2Nz33X1111011110111111111011110010 : Done 16 2 xpM2Nz33X1111011110111111111011110010 :=
  Done.join (x := xpM2Nz33X1111011110111111111011110010) (by decide +kernel) pM2Nz33X11110111101111111110111100100 pM2Nz33X11110111101111111110111100101
private def xpM2Nz33X1111011110111111111011110011 := xpM2Nz33X111101111011111111101111001.child true
private theorem pM2Nz33X1111011110111111111011110011 : Done 16 2 xpM2Nz33X1111011110111111111011110011 := ⟨by decide +kernel⟩
private theorem pM2Nz33X111101111011111111101111001 : Done 16 2 xpM2Nz33X111101111011111111101111001 :=
  Done.join (x := xpM2Nz33X111101111011111111101111001) (by decide +kernel) pM2Nz33X1111011110111111111011110010 pM2Nz33X1111011110111111111011110011
private theorem pM2Nz33X11110111101111111110111100 : Done 16 2 xcheckJobM2NB330 :=
  Done.join (x := xcheckJobM2NB330) (by decide +kernel) pM2Nz33X111101111011111111101111000 pM2Nz33X111101111011111111101111001
private def xcheckJobM2NB331 := ((((((((((((((((((((((((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true
private theorem pM2Nz33X11110111101111111110111101 : Done 16 2 xcheckJobM2NB331 := ⟨by decide +kernel⟩
theorem checkJobM2NB33 : Done 16 2 ((((((((((((((((((((((((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false) :=
  Done.join (x := ((((((((((((((((((((((((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false)) (by decide +kernel) pM2Nz33X11110111101111111110111100 pM2Nz33X11110111101111111110111101

#print axioms FivePairs.ChartData.checkJobM2NB33

end FivePairs.ChartData
