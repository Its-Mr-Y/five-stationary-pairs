module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobM2NB220 := (((((((((((((((((((((((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child false).child false
private def xpM2Nz22X11110111101111011111111000 := xcheckJobM2NB220.child false
private def xpM2Nz22X111101111011110111111110000 := xpM2Nz22X11110111101111011111111000.child false
private theorem pM2Nz22X111101111011110111111110000 : Done 16 2 xpM2Nz22X111101111011110111111110000 := ⟨by decide +kernel⟩
private def xpM2Nz22X111101111011110111111110001 := xpM2Nz22X11110111101111011111111000.child true
private theorem pM2Nz22X111101111011110111111110001 : Done 16 2 xpM2Nz22X111101111011110111111110001 := ⟨by decide +kernel⟩
private theorem pM2Nz22X11110111101111011111111000 : Done 16 2 xpM2Nz22X11110111101111011111111000 :=
  Done.join (x := xpM2Nz22X11110111101111011111111000) (by decide +kernel) pM2Nz22X111101111011110111111110000 pM2Nz22X111101111011110111111110001
private def xpM2Nz22X11110111101111011111111001 := xcheckJobM2NB220.child true
private theorem pM2Nz22X11110111101111011111111001 : Done 16 2 xpM2Nz22X11110111101111011111111001 := ⟨by decide +kernel⟩
private theorem pM2Nz22X1111011110111101111111100 : Done 16 2 xcheckJobM2NB220 :=
  Done.join (x := xcheckJobM2NB220) (by decide +kernel) pM2Nz22X11110111101111011111111000 pM2Nz22X11110111101111011111111001
private def xcheckJobM2NB221 := (((((((((((((((((((((((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child false).child true
private theorem pM2Nz22X1111011110111101111111101 : Done 16 2 xcheckJobM2NB221 := ⟨by decide +kernel⟩
theorem checkJobM2NB22 : Done 16 2 (((((((((((((((((((((((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child false) :=
  Done.join (x := (((((((((((((((((((((((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child false)) (by decide +kernel) pM2Nz22X1111011110111101111111100 pM2Nz22X1111011110111101111111101

#print axioms FivePairs.ChartData.checkJobM2NB22

private def xcheckJobM2NB230 := ((((((((((((((((((((((((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child false
private def xpM2Nz23X111101111011110111111111000 := xcheckJobM2NB230.child false
private theorem pM2Nz23X111101111011110111111111000 : Done 16 2 xpM2Nz23X111101111011110111111111000 := ⟨by decide +kernel⟩
private def xpM2Nz23X111101111011110111111111001 := xcheckJobM2NB230.child true
private def xpM2Nz23X1111011110111101111111110010 := xpM2Nz23X111101111011110111111111001.child false
private def xpM2Nz23X11110111101111011111111100100 := xpM2Nz23X1111011110111101111111110010.child false
private def xpM2Nz23X111101111011110111111111001000 := xpM2Nz23X11110111101111011111111100100.child false
private theorem pM2Nz23X111101111011110111111111001000 : Done 16 2 xpM2Nz23X111101111011110111111111001000 := ⟨by decide +kernel⟩
private def xpM2Nz23X111101111011110111111111001001 := xpM2Nz23X11110111101111011111111100100.child true
private theorem pM2Nz23X111101111011110111111111001001 : Done 16 2 xpM2Nz23X111101111011110111111111001001 := ⟨by decide +kernel⟩
private theorem pM2Nz23X11110111101111011111111100100 : Done 16 2 xpM2Nz23X11110111101111011111111100100 :=
  Done.join (x := xpM2Nz23X11110111101111011111111100100) (by decide +kernel) pM2Nz23X111101111011110111111111001000 pM2Nz23X111101111011110111111111001001
private def xpM2Nz23X11110111101111011111111100101 := xpM2Nz23X1111011110111101111111110010.child true
private theorem pM2Nz23X11110111101111011111111100101 : Done 16 2 xpM2Nz23X11110111101111011111111100101 := ⟨by decide +kernel⟩
private theorem pM2Nz23X1111011110111101111111110010 : Done 16 2 xpM2Nz23X1111011110111101111111110010 :=
  Done.join (x := xpM2Nz23X1111011110111101111111110010) (by decide +kernel) pM2Nz23X11110111101111011111111100100 pM2Nz23X11110111101111011111111100101
private def xpM2Nz23X1111011110111101111111110011 := xpM2Nz23X111101111011110111111111001.child true
private theorem pM2Nz23X1111011110111101111111110011 : Done 16 2 xpM2Nz23X1111011110111101111111110011 := ⟨by decide +kernel⟩
private theorem pM2Nz23X111101111011110111111111001 : Done 16 2 xpM2Nz23X111101111011110111111111001 :=
  Done.join (x := xpM2Nz23X111101111011110111111111001) (by decide +kernel) pM2Nz23X1111011110111101111111110010 pM2Nz23X1111011110111101111111110011
private theorem pM2Nz23X11110111101111011111111100 : Done 16 2 xcheckJobM2NB230 :=
  Done.join (x := xcheckJobM2NB230) (by decide +kernel) pM2Nz23X111101111011110111111111000 pM2Nz23X111101111011110111111111001
private def xcheckJobM2NB231 := ((((((((((((((((((((((((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child true
private theorem pM2Nz23X11110111101111011111111101 : Done 16 2 xcheckJobM2NB231 := ⟨by decide +kernel⟩
theorem checkJobM2NB23 : Done 16 2 ((((((((((((((((((((((((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false) :=
  Done.join (x := ((((((((((((((((((((((((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false)) (by decide +kernel) pM2Nz23X11110111101111011111111100 pM2Nz23X11110111101111011111111101

#print axioms FivePairs.ChartData.checkJobM2NB23

theorem checkJobM2NB24 : Done 16 2 (((((((((((((((((((((((((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobM2NB24

theorem checkJobM2NB25 : Done 16 2 ((((((((((((((((((((((((((((Job.root (roots true) 2 false ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobM2NB25

end FivePairs.ChartData
