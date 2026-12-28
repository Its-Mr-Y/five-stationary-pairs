module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobM2PB140 := (((((((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child false).child false
private def xpM2Pz14X111101111011110000 := xcheckJobM2PB140.child false
private theorem pM2Pz14X111101111011110000 : Done 16 2 xpM2Pz14X111101111011110000 := ⟨by decide +kernel⟩
private def xpM2Pz14X111101111011110001 := xcheckJobM2PB140.child true
private def xpM2Pz14X1111011110111100010 := xpM2Pz14X111101111011110001.child false
private theorem pM2Pz14X1111011110111100010 : Done 16 2 xpM2Pz14X1111011110111100010 := ⟨by decide +kernel⟩
private def xpM2Pz14X1111011110111100011 := xpM2Pz14X111101111011110001.child true
private def xpM2Pz14X11110111101111000110 := xpM2Pz14X1111011110111100011.child false
private theorem pM2Pz14X11110111101111000110 : Done 16 2 xpM2Pz14X11110111101111000110 := ⟨by decide +kernel⟩
private def xpM2Pz14X11110111101111000111 := xpM2Pz14X1111011110111100011.child true
private theorem pM2Pz14X11110111101111000111 : Done 16 2 xpM2Pz14X11110111101111000111 := ⟨by decide +kernel⟩
private theorem pM2Pz14X1111011110111100011 : Done 16 2 xpM2Pz14X1111011110111100011 :=
  Done.join (x := xpM2Pz14X1111011110111100011) (by decide +kernel) pM2Pz14X11110111101111000110 pM2Pz14X11110111101111000111
private theorem pM2Pz14X111101111011110001 : Done 16 2 xpM2Pz14X111101111011110001 :=
  Done.join (x := xpM2Pz14X111101111011110001) (by decide +kernel) pM2Pz14X1111011110111100010 pM2Pz14X1111011110111100011
private theorem pM2Pz14X11110111101111000 : Done 16 2 xcheckJobM2PB140 :=
  Done.join (x := xcheckJobM2PB140) (by decide +kernel) pM2Pz14X111101111011110000 pM2Pz14X111101111011110001
private def xcheckJobM2PB141 := (((((((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child false).child true
private theorem pM2Pz14X11110111101111001 : Done 16 2 xcheckJobM2PB141 := ⟨by decide +kernel⟩
theorem checkJobM2PB14 : Done 16 2 (((((((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child false) :=
  Done.join (x := (((((((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child false)) (by decide +kernel) pM2Pz14X11110111101111000 pM2Pz14X11110111101111001

#print axioms FivePairs.ChartData.checkJobM2PB14

theorem checkJobM2PB15 : Done 16 2 ((((((((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobM2PB15

theorem checkJobM2PB16 : Done 16 2 (((((((((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobM2PB16

private def xcheckJobM2PB170 := ((((((((((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child false).child false
private theorem pM2Pz17X11110111101111011100 : Done 16 2 xcheckJobM2PB170 := ⟨by decide +kernel⟩
private def xcheckJobM2PB171 := ((((((((((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child false).child true
private def xpM2Pz17X111101111011110111010 := xcheckJobM2PB171.child false
private def xpM2Pz17X1111011110111101110100 := xpM2Pz17X111101111011110111010.child false
private theorem pM2Pz17X1111011110111101110100 : Done 16 2 xpM2Pz17X1111011110111101110100 := ⟨by decide +kernel⟩
private def xpM2Pz17X1111011110111101110101 := xpM2Pz17X111101111011110111010.child true
private def xpM2Pz17X11110111101111011101010 := xpM2Pz17X1111011110111101110101.child false
private theorem pM2Pz17X11110111101111011101010 : Done 16 2 xpM2Pz17X11110111101111011101010 := ⟨by decide +kernel⟩
private def xpM2Pz17X11110111101111011101011 := xpM2Pz17X1111011110111101110101.child true
private def xpM2Pz17X111101111011110111010110 := xpM2Pz17X11110111101111011101011.child false
private theorem pM2Pz17X111101111011110111010110 : Done 16 2 xpM2Pz17X111101111011110111010110 := ⟨by decide +kernel⟩
private def xpM2Pz17X111101111011110111010111 := xpM2Pz17X11110111101111011101011.child true
private theorem pM2Pz17X111101111011110111010111 : Done 16 2 xpM2Pz17X111101111011110111010111 := ⟨by decide +kernel⟩
private theorem pM2Pz17X11110111101111011101011 : Done 16 2 xpM2Pz17X11110111101111011101011 :=
  Done.join (x := xpM2Pz17X11110111101111011101011) (by decide +kernel) pM2Pz17X111101111011110111010110 pM2Pz17X111101111011110111010111
private theorem pM2Pz17X1111011110111101110101 : Done 16 2 xpM2Pz17X1111011110111101110101 :=
  Done.join (x := xpM2Pz17X1111011110111101110101) (by decide +kernel) pM2Pz17X11110111101111011101010 pM2Pz17X11110111101111011101011
private theorem pM2Pz17X111101111011110111010 : Done 16 2 xpM2Pz17X111101111011110111010 :=
  Done.join (x := xpM2Pz17X111101111011110111010) (by decide +kernel) pM2Pz17X1111011110111101110100 pM2Pz17X1111011110111101110101
private def xpM2Pz17X111101111011110111011 := xcheckJobM2PB171.child true
private theorem pM2Pz17X111101111011110111011 : Done 16 2 xpM2Pz17X111101111011110111011 := ⟨by decide +kernel⟩
private theorem pM2Pz17X11110111101111011101 : Done 16 2 xcheckJobM2PB171 :=
  Done.join (x := xcheckJobM2PB171) (by decide +kernel) pM2Pz17X111101111011110111010 pM2Pz17X111101111011110111011
theorem checkJobM2PB17 : Done 16 2 ((((((((((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child false) :=
  Done.join (x := ((((((((((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child false)) (by decide +kernel) pM2Pz17X11110111101111011100 pM2Pz17X11110111101111011101

#print axioms FivePairs.ChartData.checkJobM2PB17

private def xcheckJobM2PB180 := (((((((((((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child false
private theorem pM2Pz18X111101111011110111100 : Done 16 2 xcheckJobM2PB180 := ⟨by decide +kernel⟩
private def xcheckJobM2PB181 := (((((((((((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true
private def xpM2Pz18X1111011110111101111010 := xcheckJobM2PB181.child false
private theorem pM2Pz18X1111011110111101111010 : Done 16 2 xpM2Pz18X1111011110111101111010 := ⟨by decide +kernel⟩
private def xpM2Pz18X1111011110111101111011 := xcheckJobM2PB181.child true
private def xpM2Pz18X11110111101111011110110 := xpM2Pz18X1111011110111101111011.child false
private theorem pM2Pz18X11110111101111011110110 : Done 16 2 xpM2Pz18X11110111101111011110110 := ⟨by decide +kernel⟩
private def xpM2Pz18X11110111101111011110111 := xpM2Pz18X1111011110111101111011.child true
private def xpM2Pz18X111101111011110111101110 := xpM2Pz18X11110111101111011110111.child false
private theorem pM2Pz18X111101111011110111101110 : Done 16 2 xpM2Pz18X111101111011110111101110 := ⟨by decide +kernel⟩
private def xpM2Pz18X111101111011110111101111 := xpM2Pz18X11110111101111011110111.child true
private def xpM2Pz18X1111011110111101111011110 := xpM2Pz18X111101111011110111101111.child false
private theorem pM2Pz18X1111011110111101111011110 : Done 16 2 xpM2Pz18X1111011110111101111011110 := ⟨by decide +kernel⟩
private def xpM2Pz18X1111011110111101111011111 := xpM2Pz18X111101111011110111101111.child true
private def xpM2Pz18X11110111101111011110111110 := xpM2Pz18X1111011110111101111011111.child false
private theorem pM2Pz18X11110111101111011110111110 : Done 16 2 xpM2Pz18X11110111101111011110111110 := ⟨by decide +kernel⟩
private def xpM2Pz18X11110111101111011110111111 := xpM2Pz18X1111011110111101111011111.child true
private def xpM2Pz18X111101111011110111101111110 := xpM2Pz18X11110111101111011110111111.child false
private theorem pM2Pz18X111101111011110111101111110 : Done 16 2 xpM2Pz18X111101111011110111101111110 := ⟨by decide +kernel⟩
private def xpM2Pz18X111101111011110111101111111 := xpM2Pz18X11110111101111011110111111.child true
private def xpM2Pz18X1111011110111101111011111110 := xpM2Pz18X111101111011110111101111111.child false
private theorem pM2Pz18X1111011110111101111011111110 : Done 16 2 xpM2Pz18X1111011110111101111011111110 := ⟨by decide +kernel⟩
private def xpM2Pz18X1111011110111101111011111111 := xpM2Pz18X111101111011110111101111111.child true
private def xpM2Pz18X11110111101111011110111111110 := xpM2Pz18X1111011110111101111011111111.child false
private theorem pM2Pz18X11110111101111011110111111110 : Done 16 2 xpM2Pz18X11110111101111011110111111110 := ⟨by decide +kernel⟩
private def xpM2Pz18X11110111101111011110111111111 := xpM2Pz18X1111011110111101111011111111.child true
private def xpM2Pz18X111101111011110111101111111110 := xpM2Pz18X11110111101111011110111111111.child false
private theorem pM2Pz18X111101111011110111101111111110 : Done 16 2 xpM2Pz18X111101111011110111101111111110 := ⟨by decide +kernel⟩
private def xpM2Pz18X111101111011110111101111111111 := xpM2Pz18X11110111101111011110111111111.child true
private def xpM2Pz18X1111011110111101111011111111110 := xpM2Pz18X111101111011110111101111111111.child false
private theorem pM2Pz18X1111011110111101111011111111110 : Done 16 2 xpM2Pz18X1111011110111101111011111111110 := ⟨by decide +kernel⟩
private def xpM2Pz18X1111011110111101111011111111111 := xpM2Pz18X111101111011110111101111111111.child true
private def xpM2Pz18X11110111101111011110111111111110 := xpM2Pz18X1111011110111101111011111111111.child false
private theorem pM2Pz18X11110111101111011110111111111110 : Done 16 2 xpM2Pz18X11110111101111011110111111111110 := ⟨by decide +kernel⟩
private def xpM2Pz18X11110111101111011110111111111111 := xpM2Pz18X1111011110111101111011111111111.child true
private def xpM2Pz18X111101111011110111101111111111110 := xpM2Pz18X11110111101111011110111111111111.child false
private theorem pM2Pz18X111101111011110111101111111111110 : Done 16 2 xpM2Pz18X111101111011110111101111111111110 := ⟨by decide +kernel⟩
private def xpM2Pz18X111101111011110111101111111111111 := xpM2Pz18X11110111101111011110111111111111.child true
private def xpM2Pz18X1111011110111101111011111111111110 := xpM2Pz18X111101111011110111101111111111111.child false
private def xpM2Pz18X11110111101111011110111111111111100 := xpM2Pz18X1111011110111101111011111111111110.child false
private theorem pM2Pz18X11110111101111011110111111111111100 : Done 16 2 xpM2Pz18X11110111101111011110111111111111100 := ⟨by decide +kernel⟩
private def xpM2Pz18X11110111101111011110111111111111101 := xpM2Pz18X1111011110111101111011111111111110.child true
private def xpM2Pz18X111101111011110111101111111111111010 := xpM2Pz18X11110111101111011110111111111111101.child false
private theorem pM2Pz18X111101111011110111101111111111111010 : Done 16 2 xpM2Pz18X111101111011110111101111111111111010 := ⟨by decide +kernel⟩
private def xpM2Pz18X111101111011110111101111111111111011 := xpM2Pz18X11110111101111011110111111111111101.child true
private theorem pM2Pz18X111101111011110111101111111111111011 : Done 16 2 xpM2Pz18X111101111011110111101111111111111011 := ⟨by decide +kernel⟩
private theorem pM2Pz18X11110111101111011110111111111111101 : Done 16 2 xpM2Pz18X11110111101111011110111111111111101 :=
  Done.join (x := xpM2Pz18X11110111101111011110111111111111101) (by decide +kernel) pM2Pz18X111101111011110111101111111111111010 pM2Pz18X111101111011110111101111111111111011
private theorem pM2Pz18X1111011110111101111011111111111110 : Done 16 2 xpM2Pz18X1111011110111101111011111111111110 :=
  Done.join (x := xpM2Pz18X1111011110111101111011111111111110) (by decide +kernel) pM2Pz18X11110111101111011110111111111111100 pM2Pz18X11110111101111011110111111111111101
private def xpM2Pz18X1111011110111101111011111111111111 := xpM2Pz18X111101111011110111101111111111111.child true
private def xpM2Pz18X11110111101111011110111111111111110 := xpM2Pz18X1111011110111101111011111111111111.child false
private theorem pM2Pz18X11110111101111011110111111111111110 : Done 16 2 xpM2Pz18X11110111101111011110111111111111110 := ⟨by decide +kernel⟩
private def xpM2Pz18X11110111101111011110111111111111111 := xpM2Pz18X1111011110111101111011111111111111.child true
private def xpM2Pz18X111101111011110111101111111111111110 := xpM2Pz18X11110111101111011110111111111111111.child false
private theorem pM2Pz18X111101111011110111101111111111111110 : Done 16 2 xpM2Pz18X111101111011110111101111111111111110 := ⟨by decide +kernel⟩
private def xpM2Pz18X111101111011110111101111111111111111 := xpM2Pz18X11110111101111011110111111111111111.child true
private def xpM2Pz18X1111011110111101111011111111111111110 := xpM2Pz18X111101111011110111101111111111111111.child false
private def xpM2Pz18X11110111101111011110111111111111111100 := xpM2Pz18X1111011110111101111011111111111111110.child false
private def xpM2Pz18X111101111011110111101111111111111111000 := xpM2Pz18X11110111101111011110111111111111111100.child false
private theorem pM2Pz18X111101111011110111101111111111111111000 : Done 16 2 xpM2Pz18X111101111011110111101111111111111111000 := ⟨by decide +kernel⟩
private def xpM2Pz18X111101111011110111101111111111111111001 := xpM2Pz18X11110111101111011110111111111111111100.child true
private def xpM2Pz18X1111011110111101111011111111111111110010 := xpM2Pz18X111101111011110111101111111111111111001.child false
private theorem pM2Pz18X1111011110111101111011111111111111110010 : Done 16 2 xpM2Pz18X1111011110111101111011111111111111110010 := ⟨by decide +kernel⟩
private def xpM2Pz18X1111011110111101111011111111111111110011 := xpM2Pz18X111101111011110111101111111111111111001.child true
private theorem pM2Pz18X1111011110111101111011111111111111110011 : Done 16 2 xpM2Pz18X1111011110111101111011111111111111110011 := ⟨by decide +kernel⟩
private theorem pM2Pz18X111101111011110111101111111111111111001 : Done 16 2 xpM2Pz18X111101111011110111101111111111111111001 :=
  Done.join (x := xpM2Pz18X111101111011110111101111111111111111001) (by decide +kernel) pM2Pz18X1111011110111101111011111111111111110010 pM2Pz18X1111011110111101111011111111111111110011
private theorem pM2Pz18X11110111101111011110111111111111111100 : Done 16 2 xpM2Pz18X11110111101111011110111111111111111100 :=
  Done.join (x := xpM2Pz18X11110111101111011110111111111111111100) (by decide +kernel) pM2Pz18X111101111011110111101111111111111111000 pM2Pz18X111101111011110111101111111111111111001
private def xpM2Pz18X11110111101111011110111111111111111101 := xpM2Pz18X1111011110111101111011111111111111110.child true
private theorem pM2Pz18X11110111101111011110111111111111111101 : Done 16 2 xpM2Pz18X11110111101111011110111111111111111101 := ⟨by decide +kernel⟩
private theorem pM2Pz18X1111011110111101111011111111111111110 : Done 16 2 xpM2Pz18X1111011110111101111011111111111111110 :=
  Done.join (x := xpM2Pz18X1111011110111101111011111111111111110) (by decide +kernel) pM2Pz18X11110111101111011110111111111111111100 pM2Pz18X11110111101111011110111111111111111101
private def xpM2Pz18X1111011110111101111011111111111111111 := xpM2Pz18X111101111011110111101111111111111111.child true
private theorem pM2Pz18X1111011110111101111011111111111111111 : Done 16 2 xpM2Pz18X1111011110111101111011111111111111111 := ⟨by decide +kernel⟩
private theorem pM2Pz18X111101111011110111101111111111111111 : Done 16 2 xpM2Pz18X111101111011110111101111111111111111 :=
  Done.join (x := xpM2Pz18X111101111011110111101111111111111111) (by decide +kernel) pM2Pz18X1111011110111101111011111111111111110 pM2Pz18X1111011110111101111011111111111111111
private theorem pM2Pz18X11110111101111011110111111111111111 : Done 16 2 xpM2Pz18X11110111101111011110111111111111111 :=
  Done.join (x := xpM2Pz18X11110111101111011110111111111111111) (by decide +kernel) pM2Pz18X111101111011110111101111111111111110 pM2Pz18X111101111011110111101111111111111111
private theorem pM2Pz18X1111011110111101111011111111111111 : Done 16 2 xpM2Pz18X1111011110111101111011111111111111 :=
  Done.join (x := xpM2Pz18X1111011110111101111011111111111111) (by decide +kernel) pM2Pz18X11110111101111011110111111111111110 pM2Pz18X11110111101111011110111111111111111
private theorem pM2Pz18X111101111011110111101111111111111 : Done 16 2 xpM2Pz18X111101111011110111101111111111111 :=
  Done.join (x := xpM2Pz18X111101111011110111101111111111111) (by decide +kernel) pM2Pz18X1111011110111101111011111111111110 pM2Pz18X1111011110111101111011111111111111
private theorem pM2Pz18X11110111101111011110111111111111 : Done 16 2 xpM2Pz18X11110111101111011110111111111111 :=
  Done.join (x := xpM2Pz18X11110111101111011110111111111111) (by decide +kernel) pM2Pz18X111101111011110111101111111111110 pM2Pz18X111101111011110111101111111111111
private theorem pM2Pz18X1111011110111101111011111111111 : Done 16 2 xpM2Pz18X1111011110111101111011111111111 :=
  Done.join (x := xpM2Pz18X1111011110111101111011111111111) (by decide +kernel) pM2Pz18X11110111101111011110111111111110 pM2Pz18X11110111101111011110111111111111
private theorem pM2Pz18X111101111011110111101111111111 : Done 16 2 xpM2Pz18X111101111011110111101111111111 :=
  Done.join (x := xpM2Pz18X111101111011110111101111111111) (by decide +kernel) pM2Pz18X1111011110111101111011111111110 pM2Pz18X1111011110111101111011111111111
private theorem pM2Pz18X11110111101111011110111111111 : Done 16 2 xpM2Pz18X11110111101111011110111111111 :=
  Done.join (x := xpM2Pz18X11110111101111011110111111111) (by decide +kernel) pM2Pz18X111101111011110111101111111110 pM2Pz18X111101111011110111101111111111
private theorem pM2Pz18X1111011110111101111011111111 : Done 16 2 xpM2Pz18X1111011110111101111011111111 :=
  Done.join (x := xpM2Pz18X1111011110111101111011111111) (by decide +kernel) pM2Pz18X11110111101111011110111111110 pM2Pz18X11110111101111011110111111111
private theorem pM2Pz18X111101111011110111101111111 : Done 16 2 xpM2Pz18X111101111011110111101111111 :=
  Done.join (x := xpM2Pz18X111101111011110111101111111) (by decide +kernel) pM2Pz18X1111011110111101111011111110 pM2Pz18X1111011110111101111011111111
private theorem pM2Pz18X11110111101111011110111111 : Done 16 2 xpM2Pz18X11110111101111011110111111 :=
  Done.join (x := xpM2Pz18X11110111101111011110111111) (by decide +kernel) pM2Pz18X111101111011110111101111110 pM2Pz18X111101111011110111101111111
private theorem pM2Pz18X1111011110111101111011111 : Done 16 2 xpM2Pz18X1111011110111101111011111 :=
  Done.join (x := xpM2Pz18X1111011110111101111011111) (by decide +kernel) pM2Pz18X11110111101111011110111110 pM2Pz18X11110111101111011110111111
private theorem pM2Pz18X111101111011110111101111 : Done 16 2 xpM2Pz18X111101111011110111101111 :=
  Done.join (x := xpM2Pz18X111101111011110111101111) (by decide +kernel) pM2Pz18X1111011110111101111011110 pM2Pz18X1111011110111101111011111
private theorem pM2Pz18X11110111101111011110111 : Done 16 2 xpM2Pz18X11110111101111011110111 :=
  Done.join (x := xpM2Pz18X11110111101111011110111) (by decide +kernel) pM2Pz18X111101111011110111101110 pM2Pz18X111101111011110111101111
private theorem pM2Pz18X1111011110111101111011 : Done 16 2 xpM2Pz18X1111011110111101111011 :=
  Done.join (x := xpM2Pz18X1111011110111101111011) (by decide +kernel) pM2Pz18X11110111101111011110110 pM2Pz18X11110111101111011110111
private theorem pM2Pz18X111101111011110111101 : Done 16 2 xcheckJobM2PB181 :=
  Done.join (x := xcheckJobM2PB181) (by decide +kernel) pM2Pz18X1111011110111101111010 pM2Pz18X1111011110111101111011
theorem checkJobM2PB18 : Done 16 2 (((((((((((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false) :=
  Done.join (x := (((((((((((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false)) (by decide +kernel) pM2Pz18X111101111011110111100 pM2Pz18X111101111011110111101

#print axioms FivePairs.ChartData.checkJobM2PB18

private def xcheckJobM2PB190 := ((((((((((((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child false).child false
private def xpM2Pz19X11110111101111011111000 := xcheckJobM2PB190.child false
private theorem pM2Pz19X11110111101111011111000 : Done 16 2 xpM2Pz19X11110111101111011111000 := ⟨by decide +kernel⟩
private def xpM2Pz19X11110111101111011111001 := xcheckJobM2PB190.child true
private def xpM2Pz19X111101111011110111110010 := xpM2Pz19X11110111101111011111001.child false
private def xpM2Pz19X1111011110111101111100100 := xpM2Pz19X111101111011110111110010.child false
private theorem pM2Pz19X1111011110111101111100100 : Done 16 2 xpM2Pz19X1111011110111101111100100 := ⟨by decide +kernel⟩
private def xpM2Pz19X1111011110111101111100101 := xpM2Pz19X111101111011110111110010.child true
private def xpM2Pz19X11110111101111011111001010 := xpM2Pz19X1111011110111101111100101.child false
private theorem pM2Pz19X11110111101111011111001010 : Done 16 2 xpM2Pz19X11110111101111011111001010 := ⟨by decide +kernel⟩
private def xpM2Pz19X11110111101111011111001011 := xpM2Pz19X1111011110111101111100101.child true
private theorem pM2Pz19X11110111101111011111001011 : Done 16 2 xpM2Pz19X11110111101111011111001011 := ⟨by decide +kernel⟩
private theorem pM2Pz19X1111011110111101111100101 : Done 16 2 xpM2Pz19X1111011110111101111100101 :=
  Done.join (x := xpM2Pz19X1111011110111101111100101) (by decide +kernel) pM2Pz19X11110111101111011111001010 pM2Pz19X11110111101111011111001011
private theorem pM2Pz19X111101111011110111110010 : Done 16 2 xpM2Pz19X111101111011110111110010 :=
  Done.join (x := xpM2Pz19X111101111011110111110010) (by decide +kernel) pM2Pz19X1111011110111101111100100 pM2Pz19X1111011110111101111100101
private def xpM2Pz19X111101111011110111110011 := xpM2Pz19X11110111101111011111001.child true
private def xpM2Pz19X1111011110111101111100110 := xpM2Pz19X111101111011110111110011.child false
private theorem pM2Pz19X1111011110111101111100110 : Done 16 2 xpM2Pz19X1111011110111101111100110 := ⟨by decide +kernel⟩
private def xpM2Pz19X1111011110111101111100111 := xpM2Pz19X111101111011110111110011.child true
private def xpM2Pz19X11110111101111011111001110 := xpM2Pz19X1111011110111101111100111.child false
private theorem pM2Pz19X11110111101111011111001110 : Done 16 2 xpM2Pz19X11110111101111011111001110 := ⟨by decide +kernel⟩
private def xpM2Pz19X11110111101111011111001111 := xpM2Pz19X1111011110111101111100111.child true
private def xpM2Pz19X111101111011110111110011110 := xpM2Pz19X11110111101111011111001111.child false
private theorem pM2Pz19X111101111011110111110011110 : Done 16 2 xpM2Pz19X111101111011110111110011110 := ⟨by decide +kernel⟩
private def xpM2Pz19X111101111011110111110011111 := xpM2Pz19X11110111101111011111001111.child true
private theorem pM2Pz19X111101111011110111110011111 : Done 16 2 xpM2Pz19X111101111011110111110011111 := ⟨by decide +kernel⟩
private theorem pM2Pz19X11110111101111011111001111 : Done 16 2 xpM2Pz19X11110111101111011111001111 :=
  Done.join (x := xpM2Pz19X11110111101111011111001111) (by decide +kernel) pM2Pz19X111101111011110111110011110 pM2Pz19X111101111011110111110011111
private theorem pM2Pz19X1111011110111101111100111 : Done 16 2 xpM2Pz19X1111011110111101111100111 :=
  Done.join (x := xpM2Pz19X1111011110111101111100111) (by decide +kernel) pM2Pz19X11110111101111011111001110 pM2Pz19X11110111101111011111001111
private theorem pM2Pz19X111101111011110111110011 : Done 16 2 xpM2Pz19X111101111011110111110011 :=
  Done.join (x := xpM2Pz19X111101111011110111110011) (by decide +kernel) pM2Pz19X1111011110111101111100110 pM2Pz19X1111011110111101111100111
private theorem pM2Pz19X11110111101111011111001 : Done 16 2 xpM2Pz19X11110111101111011111001 :=
  Done.join (x := xpM2Pz19X11110111101111011111001) (by decide +kernel) pM2Pz19X111101111011110111110010 pM2Pz19X111101111011110111110011
private theorem pM2Pz19X1111011110111101111100 : Done 16 2 xcheckJobM2PB190 :=
  Done.join (x := xcheckJobM2PB190) (by decide +kernel) pM2Pz19X11110111101111011111000 pM2Pz19X11110111101111011111001
private def xcheckJobM2PB191 := ((((((((((((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child false).child true
private theorem pM2Pz19X1111011110111101111101 : Done 16 2 xcheckJobM2PB191 := ⟨by decide +kernel⟩
theorem checkJobM2PB19 : Done 16 2 ((((((((((((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child false) :=
  Done.join (x := ((((((((((((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child false)) (by decide +kernel) pM2Pz19X1111011110111101111100 pM2Pz19X1111011110111101111101

#print axioms FivePairs.ChartData.checkJobM2PB19

private def xcheckJobM2PB200 := (((((((((((((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child false).child false
private theorem pM2Pz20X11110111101111011111100 : Done 16 2 xcheckJobM2PB200 := ⟨by decide +kernel⟩
private def xcheckJobM2PB201 := (((((((((((((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child false).child true
private def xpM2Pz20X111101111011110111111010 := xcheckJobM2PB201.child false
private def xpM2Pz20X1111011110111101111110100 := xpM2Pz20X111101111011110111111010.child false
private def xpM2Pz20X11110111101111011111101000 := xpM2Pz20X1111011110111101111110100.child false
private theorem pM2Pz20X11110111101111011111101000 : Done 16 2 xpM2Pz20X11110111101111011111101000 := ⟨by decide +kernel⟩
private def xpM2Pz20X11110111101111011111101001 := xpM2Pz20X1111011110111101111110100.child true
private theorem pM2Pz20X11110111101111011111101001 : Done 16 2 xpM2Pz20X11110111101111011111101001 := ⟨by decide +kernel⟩
private theorem pM2Pz20X1111011110111101111110100 : Done 16 2 xpM2Pz20X1111011110111101111110100 :=
  Done.join (x := xpM2Pz20X1111011110111101111110100) (by decide +kernel) pM2Pz20X11110111101111011111101000 pM2Pz20X11110111101111011111101001
private def xpM2Pz20X1111011110111101111110101 := xpM2Pz20X111101111011110111111010.child true
private def xpM2Pz20X11110111101111011111101010 := xpM2Pz20X1111011110111101111110101.child false
private theorem pM2Pz20X11110111101111011111101010 : Done 16 2 xpM2Pz20X11110111101111011111101010 := ⟨by decide +kernel⟩
private def xpM2Pz20X11110111101111011111101011 := xpM2Pz20X1111011110111101111110101.child true
private def xpM2Pz20X111101111011110111111010110 := xpM2Pz20X11110111101111011111101011.child false
private theorem pM2Pz20X111101111011110111111010110 : Done 16 2 xpM2Pz20X111101111011110111111010110 := ⟨by decide +kernel⟩
private def xpM2Pz20X111101111011110111111010111 := xpM2Pz20X11110111101111011111101011.child true
private theorem pM2Pz20X111101111011110111111010111 : Done 16 2 xpM2Pz20X111101111011110111111010111 := ⟨by decide +kernel⟩
private theorem pM2Pz20X11110111101111011111101011 : Done 16 2 xpM2Pz20X11110111101111011111101011 :=
  Done.join (x := xpM2Pz20X11110111101111011111101011) (by decide +kernel) pM2Pz20X111101111011110111111010110 pM2Pz20X111101111011110111111010111
private theorem pM2Pz20X1111011110111101111110101 : Done 16 2 xpM2Pz20X1111011110111101111110101 :=
  Done.join (x := xpM2Pz20X1111011110111101111110101) (by decide +kernel) pM2Pz20X11110111101111011111101010 pM2Pz20X11110111101111011111101011
private theorem pM2Pz20X111101111011110111111010 : Done 16 2 xpM2Pz20X111101111011110111111010 :=
  Done.join (x := xpM2Pz20X111101111011110111111010) (by decide +kernel) pM2Pz20X1111011110111101111110100 pM2Pz20X1111011110111101111110101
private def xpM2Pz20X111101111011110111111011 := xcheckJobM2PB201.child true
private theorem pM2Pz20X111101111011110111111011 : Done 16 2 xpM2Pz20X111101111011110111111011 := ⟨by decide +kernel⟩
private theorem pM2Pz20X11110111101111011111101 : Done 16 2 xcheckJobM2PB201 :=
  Done.join (x := xcheckJobM2PB201) (by decide +kernel) pM2Pz20X111101111011110111111010 pM2Pz20X111101111011110111111011
theorem checkJobM2PB20 : Done 16 2 (((((((((((((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child false) :=
  Done.join (x := (((((((((((((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child false)) (by decide +kernel) pM2Pz20X11110111101111011111100 pM2Pz20X11110111101111011111101

#print axioms FivePairs.ChartData.checkJobM2PB20

theorem checkJobM2PB21 : Done 16 2 ((((((((((((((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child false) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobM2PB21

end FivePairs.ChartData
