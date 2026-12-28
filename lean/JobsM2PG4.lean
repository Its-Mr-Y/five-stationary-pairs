module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobM2PB220 := (((((((((((((((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child false).child false
private def xpM2Pz22X11110111101111011111111000 := xcheckJobM2PB220.child false
private def xpM2Pz22X111101111011110111111110000 := xpM2Pz22X11110111101111011111111000.child false
private theorem pM2Pz22X111101111011110111111110000 : Done 16 2 xpM2Pz22X111101111011110111111110000 := ⟨by decide +kernel⟩
private def xpM2Pz22X111101111011110111111110001 := xpM2Pz22X11110111101111011111111000.child true
private def xpM2Pz22X1111011110111101111111100010 := xpM2Pz22X111101111011110111111110001.child false
private theorem pM2Pz22X1111011110111101111111100010 : Done 16 2 xpM2Pz22X1111011110111101111111100010 := ⟨by decide +kernel⟩
private def xpM2Pz22X1111011110111101111111100011 := xpM2Pz22X111101111011110111111110001.child true
private def xpM2Pz22X11110111101111011111111000110 := xpM2Pz22X1111011110111101111111100011.child false
private theorem pM2Pz22X11110111101111011111111000110 : Done 16 2 xpM2Pz22X11110111101111011111111000110 := ⟨by decide +kernel⟩
private def xpM2Pz22X11110111101111011111111000111 := xpM2Pz22X1111011110111101111111100011.child true
private theorem pM2Pz22X11110111101111011111111000111 : Done 16 2 xpM2Pz22X11110111101111011111111000111 := ⟨by decide +kernel⟩
private theorem pM2Pz22X1111011110111101111111100011 : Done 16 2 xpM2Pz22X1111011110111101111111100011 :=
  Done.join (x := xpM2Pz22X1111011110111101111111100011) (by decide +kernel) pM2Pz22X11110111101111011111111000110 pM2Pz22X11110111101111011111111000111
private theorem pM2Pz22X111101111011110111111110001 : Done 16 2 xpM2Pz22X111101111011110111111110001 :=
  Done.join (x := xpM2Pz22X111101111011110111111110001) (by decide +kernel) pM2Pz22X1111011110111101111111100010 pM2Pz22X1111011110111101111111100011
private theorem pM2Pz22X11110111101111011111111000 : Done 16 2 xpM2Pz22X11110111101111011111111000 :=
  Done.join (x := xpM2Pz22X11110111101111011111111000) (by decide +kernel) pM2Pz22X111101111011110111111110000 pM2Pz22X111101111011110111111110001
private def xpM2Pz22X11110111101111011111111001 := xcheckJobM2PB220.child true
private theorem pM2Pz22X11110111101111011111111001 : Done 16 2 xpM2Pz22X11110111101111011111111001 := ⟨by decide +kernel⟩
private theorem pM2Pz22X1111011110111101111111100 : Done 16 2 xcheckJobM2PB220 :=
  Done.join (x := xcheckJobM2PB220) (by decide +kernel) pM2Pz22X11110111101111011111111000 pM2Pz22X11110111101111011111111001
private def xcheckJobM2PB221 := (((((((((((((((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child false).child true
private def xpM2Pz22X11110111101111011111111010 := xcheckJobM2PB221.child false
private def xpM2Pz22X111101111011110111111110100 := xpM2Pz22X11110111101111011111111010.child false
private theorem pM2Pz22X111101111011110111111110100 : Done 16 2 xpM2Pz22X111101111011110111111110100 := ⟨by decide +kernel⟩
private def xpM2Pz22X111101111011110111111110101 := xpM2Pz22X11110111101111011111111010.child true
private def xpM2Pz22X1111011110111101111111101010 := xpM2Pz22X111101111011110111111110101.child false
private theorem pM2Pz22X1111011110111101111111101010 : Done 16 2 xpM2Pz22X1111011110111101111111101010 := ⟨by decide +kernel⟩
private def xpM2Pz22X1111011110111101111111101011 := xpM2Pz22X111101111011110111111110101.child true
private def xpM2Pz22X11110111101111011111111010110 := xpM2Pz22X1111011110111101111111101011.child false
private theorem pM2Pz22X11110111101111011111111010110 : Done 16 2 xpM2Pz22X11110111101111011111111010110 := ⟨by decide +kernel⟩
private def xpM2Pz22X11110111101111011111111010111 := xpM2Pz22X1111011110111101111111101011.child true
private theorem pM2Pz22X11110111101111011111111010111 : Done 16 2 xpM2Pz22X11110111101111011111111010111 := ⟨by decide +kernel⟩
private theorem pM2Pz22X1111011110111101111111101011 : Done 16 2 xpM2Pz22X1111011110111101111111101011 :=
  Done.join (x := xpM2Pz22X1111011110111101111111101011) (by decide +kernel) pM2Pz22X11110111101111011111111010110 pM2Pz22X11110111101111011111111010111
private theorem pM2Pz22X111101111011110111111110101 : Done 16 2 xpM2Pz22X111101111011110111111110101 :=
  Done.join (x := xpM2Pz22X111101111011110111111110101) (by decide +kernel) pM2Pz22X1111011110111101111111101010 pM2Pz22X1111011110111101111111101011
private theorem pM2Pz22X11110111101111011111111010 : Done 16 2 xpM2Pz22X11110111101111011111111010 :=
  Done.join (x := xpM2Pz22X11110111101111011111111010) (by decide +kernel) pM2Pz22X111101111011110111111110100 pM2Pz22X111101111011110111111110101
private def xpM2Pz22X11110111101111011111111011 := xcheckJobM2PB221.child true
private theorem pM2Pz22X11110111101111011111111011 : Done 16 2 xpM2Pz22X11110111101111011111111011 := ⟨by decide +kernel⟩
private theorem pM2Pz22X1111011110111101111111101 : Done 16 2 xcheckJobM2PB221 :=
  Done.join (x := xcheckJobM2PB221) (by decide +kernel) pM2Pz22X11110111101111011111111010 pM2Pz22X11110111101111011111111011
theorem checkJobM2PB22 : Done 16 2 (((((((((((((((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child false) :=
  Done.join (x := (((((((((((((((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child false)) (by decide +kernel) pM2Pz22X1111011110111101111111100 pM2Pz22X1111011110111101111111101

#print axioms FivePairs.ChartData.checkJobM2PB22

private def xcheckJobM2PB230 := ((((((((((((((((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child false
private def xpM2Pz23X111101111011110111111111000 := xcheckJobM2PB230.child false
private theorem pM2Pz23X111101111011110111111111000 : Done 16 2 xpM2Pz23X111101111011110111111111000 := ⟨by decide +kernel⟩
private def xpM2Pz23X111101111011110111111111001 := xcheckJobM2PB230.child true
private def xpM2Pz23X1111011110111101111111110010 := xpM2Pz23X111101111011110111111111001.child false
private def xpM2Pz23X11110111101111011111111100100 := xpM2Pz23X1111011110111101111111110010.child false
private def xpM2Pz23X111101111011110111111111001000 := xpM2Pz23X11110111101111011111111100100.child false
private theorem pM2Pz23X111101111011110111111111001000 : Done 16 2 xpM2Pz23X111101111011110111111111001000 := ⟨by decide +kernel⟩
private def xpM2Pz23X111101111011110111111111001001 := xpM2Pz23X11110111101111011111111100100.child true
private def xpM2Pz23X1111011110111101111111110010010 := xpM2Pz23X111101111011110111111111001001.child false
private theorem pM2Pz23X1111011110111101111111110010010 : Done 16 2 xpM2Pz23X1111011110111101111111110010010 := ⟨by decide +kernel⟩
private def xpM2Pz23X1111011110111101111111110010011 := xpM2Pz23X111101111011110111111111001001.child true
private theorem pM2Pz23X1111011110111101111111110010011 : Done 16 2 xpM2Pz23X1111011110111101111111110010011 := ⟨by decide +kernel⟩
private theorem pM2Pz23X111101111011110111111111001001 : Done 16 2 xpM2Pz23X111101111011110111111111001001 :=
  Done.join (x := xpM2Pz23X111101111011110111111111001001) (by decide +kernel) pM2Pz23X1111011110111101111111110010010 pM2Pz23X1111011110111101111111110010011
private theorem pM2Pz23X11110111101111011111111100100 : Done 16 2 xpM2Pz23X11110111101111011111111100100 :=
  Done.join (x := xpM2Pz23X11110111101111011111111100100) (by decide +kernel) pM2Pz23X111101111011110111111111001000 pM2Pz23X111101111011110111111111001001
private def xpM2Pz23X11110111101111011111111100101 := xpM2Pz23X1111011110111101111111110010.child true
private theorem pM2Pz23X11110111101111011111111100101 : Done 16 2 xpM2Pz23X11110111101111011111111100101 := ⟨by decide +kernel⟩
private theorem pM2Pz23X1111011110111101111111110010 : Done 16 2 xpM2Pz23X1111011110111101111111110010 :=
  Done.join (x := xpM2Pz23X1111011110111101111111110010) (by decide +kernel) pM2Pz23X11110111101111011111111100100 pM2Pz23X11110111101111011111111100101
private def xpM2Pz23X1111011110111101111111110011 := xpM2Pz23X111101111011110111111111001.child true
private def xpM2Pz23X11110111101111011111111100110 := xpM2Pz23X1111011110111101111111110011.child false
private theorem pM2Pz23X11110111101111011111111100110 : Done 16 2 xpM2Pz23X11110111101111011111111100110 := ⟨by decide +kernel⟩
private def xpM2Pz23X11110111101111011111111100111 := xpM2Pz23X1111011110111101111111110011.child true
private theorem pM2Pz23X11110111101111011111111100111 : Done 16 2 xpM2Pz23X11110111101111011111111100111 := ⟨by decide +kernel⟩
private theorem pM2Pz23X1111011110111101111111110011 : Done 16 2 xpM2Pz23X1111011110111101111111110011 :=
  Done.join (x := xpM2Pz23X1111011110111101111111110011) (by decide +kernel) pM2Pz23X11110111101111011111111100110 pM2Pz23X11110111101111011111111100111
private theorem pM2Pz23X111101111011110111111111001 : Done 16 2 xpM2Pz23X111101111011110111111111001 :=
  Done.join (x := xpM2Pz23X111101111011110111111111001) (by decide +kernel) pM2Pz23X1111011110111101111111110010 pM2Pz23X1111011110111101111111110011
private theorem pM2Pz23X11110111101111011111111100 : Done 16 2 xcheckJobM2PB230 :=
  Done.join (x := xcheckJobM2PB230) (by decide +kernel) pM2Pz23X111101111011110111111111000 pM2Pz23X111101111011110111111111001
private def xcheckJobM2PB231 := ((((((((((((((((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child true
private theorem pM2Pz23X11110111101111011111111101 : Done 16 2 xcheckJobM2PB231 := ⟨by decide +kernel⟩
theorem checkJobM2PB23 : Done 16 2 ((((((((((((((((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false) :=
  Done.join (x := ((((((((((((((((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false)) (by decide +kernel) pM2Pz23X11110111101111011111111100 pM2Pz23X11110111101111011111111101

#print axioms FivePairs.ChartData.checkJobM2PB23

private def xcheckJobM2PB240 := (((((((((((((((((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child false
private theorem pM2Pz24X111101111011110111111111100 : Done 16 2 xcheckJobM2PB240 := ⟨by decide +kernel⟩
private def xcheckJobM2PB241 := (((((((((((((((((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child true
private def xpM2Pz24X1111011110111101111111111010 := xcheckJobM2PB241.child false
private def xpM2Pz24X11110111101111011111111110100 := xpM2Pz24X1111011110111101111111111010.child false
private theorem pM2Pz24X11110111101111011111111110100 : Done 16 2 xpM2Pz24X11110111101111011111111110100 := ⟨by decide +kernel⟩
private def xpM2Pz24X11110111101111011111111110101 := xpM2Pz24X1111011110111101111111111010.child true
private theorem pM2Pz24X11110111101111011111111110101 : Done 16 2 xpM2Pz24X11110111101111011111111110101 := ⟨by decide +kernel⟩
private theorem pM2Pz24X1111011110111101111111111010 : Done 16 2 xpM2Pz24X1111011110111101111111111010 :=
  Done.join (x := xpM2Pz24X1111011110111101111111111010) (by decide +kernel) pM2Pz24X11110111101111011111111110100 pM2Pz24X11110111101111011111111110101
private def xpM2Pz24X1111011110111101111111111011 := xcheckJobM2PB241.child true
private theorem pM2Pz24X1111011110111101111111111011 : Done 16 2 xpM2Pz24X1111011110111101111111111011 := ⟨by decide +kernel⟩
private theorem pM2Pz24X111101111011110111111111101 : Done 16 2 xcheckJobM2PB241 :=
  Done.join (x := xcheckJobM2PB241) (by decide +kernel) pM2Pz24X1111011110111101111111111010 pM2Pz24X1111011110111101111111111011
theorem checkJobM2PB24 : Done 16 2 (((((((((((((((((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false) :=
  Done.join (x := (((((((((((((((((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false)) (by decide +kernel) pM2Pz24X111101111011110111111111100 pM2Pz24X111101111011110111111111101

#print axioms FivePairs.ChartData.checkJobM2PB24

theorem checkJobM2PB25 : Done 16 2 ((((((((((((((((((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobM2PB25

private def xcheckJobM2PB260 := (((((((((((((((((((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child false
private def xpM2Pz26X111101111011110111111111111000 := xcheckJobM2PB260.child false
private theorem pM2Pz26X111101111011110111111111111000 : Done 16 2 xpM2Pz26X111101111011110111111111111000 := ⟨by decide +kernel⟩
private def xpM2Pz26X111101111011110111111111111001 := xcheckJobM2PB260.child true
private theorem pM2Pz26X111101111011110111111111111001 : Done 16 2 xpM2Pz26X111101111011110111111111111001 := ⟨by decide +kernel⟩
private theorem pM2Pz26X11110111101111011111111111100 : Done 16 2 xcheckJobM2PB260 :=
  Done.join (x := xcheckJobM2PB260) (by decide +kernel) pM2Pz26X111101111011110111111111111000 pM2Pz26X111101111011110111111111111001
private def xcheckJobM2PB261 := (((((((((((((((((((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child true
private theorem pM2Pz26X11110111101111011111111111101 : Done 16 2 xcheckJobM2PB261 := ⟨by decide +kernel⟩
theorem checkJobM2PB26 : Done 16 2 (((((((((((((((((((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false) :=
  Done.join (x := (((((((((((((((((((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false)) (by decide +kernel) pM2Pz26X11110111101111011111111111100 pM2Pz26X11110111101111011111111111101

#print axioms FivePairs.ChartData.checkJobM2PB26

private def xcheckJobM2PB270 := ((((((((((((((((((((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child false
private def xpM2Pz27X1111011110111101111111111111000 := xcheckJobM2PB270.child false
private theorem pM2Pz27X1111011110111101111111111111000 : Done 16 2 xpM2Pz27X1111011110111101111111111111000 := ⟨by decide +kernel⟩
private def xpM2Pz27X1111011110111101111111111111001 := xcheckJobM2PB270.child true
private def xpM2Pz27X11110111101111011111111111110010 := xpM2Pz27X1111011110111101111111111111001.child false
private theorem pM2Pz27X11110111101111011111111111110010 : Done 16 2 xpM2Pz27X11110111101111011111111111110010 := ⟨by decide +kernel⟩
private def xpM2Pz27X11110111101111011111111111110011 := xpM2Pz27X1111011110111101111111111111001.child true
private def xpM2Pz27X111101111011110111111111111100110 := xpM2Pz27X11110111101111011111111111110011.child false
private theorem pM2Pz27X111101111011110111111111111100110 : Done 16 2 xpM2Pz27X111101111011110111111111111100110 := ⟨by decide +kernel⟩
private def xpM2Pz27X111101111011110111111111111100111 := xpM2Pz27X11110111101111011111111111110011.child true
private def xpM2Pz27X1111011110111101111111111111001110 := xpM2Pz27X111101111011110111111111111100111.child false
private theorem pM2Pz27X1111011110111101111111111111001110 : Done 16 2 xpM2Pz27X1111011110111101111111111111001110 := ⟨by decide +kernel⟩
private def xpM2Pz27X1111011110111101111111111111001111 := xpM2Pz27X111101111011110111111111111100111.child true
private def xpM2Pz27X11110111101111011111111111110011110 := xpM2Pz27X1111011110111101111111111111001111.child false
private theorem pM2Pz27X11110111101111011111111111110011110 : Done 16 2 xpM2Pz27X11110111101111011111111111110011110 := ⟨by decide +kernel⟩
private def xpM2Pz27X11110111101111011111111111110011111 := xpM2Pz27X1111011110111101111111111111001111.child true
private theorem pM2Pz27X11110111101111011111111111110011111 : Done 16 2 xpM2Pz27X11110111101111011111111111110011111 := ⟨by decide +kernel⟩
private theorem pM2Pz27X1111011110111101111111111111001111 : Done 16 2 xpM2Pz27X1111011110111101111111111111001111 :=
  Done.join (x := xpM2Pz27X1111011110111101111111111111001111) (by decide +kernel) pM2Pz27X11110111101111011111111111110011110 pM2Pz27X11110111101111011111111111110011111
private theorem pM2Pz27X111101111011110111111111111100111 : Done 16 2 xpM2Pz27X111101111011110111111111111100111 :=
  Done.join (x := xpM2Pz27X111101111011110111111111111100111) (by decide +kernel) pM2Pz27X1111011110111101111111111111001110 pM2Pz27X1111011110111101111111111111001111
private theorem pM2Pz27X11110111101111011111111111110011 : Done 16 2 xpM2Pz27X11110111101111011111111111110011 :=
  Done.join (x := xpM2Pz27X11110111101111011111111111110011) (by decide +kernel) pM2Pz27X111101111011110111111111111100110 pM2Pz27X111101111011110111111111111100111
private theorem pM2Pz27X1111011110111101111111111111001 : Done 16 2 xpM2Pz27X1111011110111101111111111111001 :=
  Done.join (x := xpM2Pz27X1111011110111101111111111111001) (by decide +kernel) pM2Pz27X11110111101111011111111111110010 pM2Pz27X11110111101111011111111111110011
private theorem pM2Pz27X111101111011110111111111111100 : Done 16 2 xcheckJobM2PB270 :=
  Done.join (x := xcheckJobM2PB270) (by decide +kernel) pM2Pz27X1111011110111101111111111111000 pM2Pz27X1111011110111101111111111111001
private def xcheckJobM2PB271 := ((((((((((((((((((((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child true
private theorem pM2Pz27X111101111011110111111111111101 : Done 16 2 xcheckJobM2PB271 := ⟨by decide +kernel⟩
theorem checkJobM2PB27 : Done 16 2 ((((((((((((((((((((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false) :=
  Done.join (x := ((((((((((((((((((((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false)) (by decide +kernel) pM2Pz27X111101111011110111111111111100 pM2Pz27X111101111011110111111111111101

#print axioms FivePairs.ChartData.checkJobM2PB27

end FivePairs.ChartData
