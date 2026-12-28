module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobM2PB330 := (((((((((((((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child true).child false).child false
private theorem pM2Pz33X11110111101111111110100 : Done 16 2 xcheckJobM2PB330 := ⟨by decide +kernel⟩
private def xcheckJobM2PB331 := (((((((((((((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child true).child false).child true
private def xpM2Pz33X111101111011111111101010 := xcheckJobM2PB331.child false
private def xpM2Pz33X1111011110111111111010100 := xpM2Pz33X111101111011111111101010.child false
private def xpM2Pz33X11110111101111111110101000 := xpM2Pz33X1111011110111111111010100.child false
private theorem pM2Pz33X11110111101111111110101000 : Done 16 2 xpM2Pz33X11110111101111111110101000 := ⟨by decide +kernel⟩
private def xpM2Pz33X11110111101111111110101001 := xpM2Pz33X1111011110111111111010100.child true
private def xpM2Pz33X111101111011111111101010010 := xpM2Pz33X11110111101111111110101001.child false
private theorem pM2Pz33X111101111011111111101010010 : Done 16 2 xpM2Pz33X111101111011111111101010010 := ⟨by decide +kernel⟩
private def xpM2Pz33X111101111011111111101010011 := xpM2Pz33X11110111101111111110101001.child true
private def xpM2Pz33X1111011110111111111010100110 := xpM2Pz33X111101111011111111101010011.child false
private theorem pM2Pz33X1111011110111111111010100110 : Done 16 2 xpM2Pz33X1111011110111111111010100110 := ⟨by decide +kernel⟩
private def xpM2Pz33X1111011110111111111010100111 := xpM2Pz33X111101111011111111101010011.child true
private theorem pM2Pz33X1111011110111111111010100111 : Done 16 2 xpM2Pz33X1111011110111111111010100111 := ⟨by decide +kernel⟩
private theorem pM2Pz33X111101111011111111101010011 : Done 16 2 xpM2Pz33X111101111011111111101010011 :=
  Done.join (x := xpM2Pz33X111101111011111111101010011) (by decide +kernel) pM2Pz33X1111011110111111111010100110 pM2Pz33X1111011110111111111010100111
private theorem pM2Pz33X11110111101111111110101001 : Done 16 2 xpM2Pz33X11110111101111111110101001 :=
  Done.join (x := xpM2Pz33X11110111101111111110101001) (by decide +kernel) pM2Pz33X111101111011111111101010010 pM2Pz33X111101111011111111101010011
private theorem pM2Pz33X1111011110111111111010100 : Done 16 2 xpM2Pz33X1111011110111111111010100 :=
  Done.join (x := xpM2Pz33X1111011110111111111010100) (by decide +kernel) pM2Pz33X11110111101111111110101000 pM2Pz33X11110111101111111110101001
private def xpM2Pz33X1111011110111111111010101 := xpM2Pz33X111101111011111111101010.child true
private def xpM2Pz33X11110111101111111110101010 := xpM2Pz33X1111011110111111111010101.child false
private theorem pM2Pz33X11110111101111111110101010 : Done 16 2 xpM2Pz33X11110111101111111110101010 := ⟨by decide +kernel⟩
private def xpM2Pz33X11110111101111111110101011 := xpM2Pz33X1111011110111111111010101.child true
private theorem pM2Pz33X11110111101111111110101011 : Done 16 2 xpM2Pz33X11110111101111111110101011 := ⟨by decide +kernel⟩
private theorem pM2Pz33X1111011110111111111010101 : Done 16 2 xpM2Pz33X1111011110111111111010101 :=
  Done.join (x := xpM2Pz33X1111011110111111111010101) (by decide +kernel) pM2Pz33X11110111101111111110101010 pM2Pz33X11110111101111111110101011
private theorem pM2Pz33X111101111011111111101010 : Done 16 2 xpM2Pz33X111101111011111111101010 :=
  Done.join (x := xpM2Pz33X111101111011111111101010) (by decide +kernel) pM2Pz33X1111011110111111111010100 pM2Pz33X1111011110111111111010101
private def xpM2Pz33X111101111011111111101011 := xcheckJobM2PB331.child true
private theorem pM2Pz33X111101111011111111101011 : Done 16 2 xpM2Pz33X111101111011111111101011 := ⟨by decide +kernel⟩
private theorem pM2Pz33X11110111101111111110101 : Done 16 2 xcheckJobM2PB331 :=
  Done.join (x := xcheckJobM2PB331) (by decide +kernel) pM2Pz33X111101111011111111101010 pM2Pz33X111101111011111111101011
theorem checkJobM2PB33 : Done 16 2 (((((((((((((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child true).child false) :=
  Done.join (x := (((((((((((((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child true).child false)) (by decide +kernel) pM2Pz33X11110111101111111110100 pM2Pz33X11110111101111111110101

#print axioms FivePairs.ChartData.checkJobM2PB33

private def xcheckJobM2PB340 := (((((((((((((((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child true).child true).child true).child false).child false
private def xpM2Pz34X11110111101111111110111000 := xcheckJobM2PB340.child false
private def xpM2Pz34X111101111011111111101110000 := xpM2Pz34X11110111101111111110111000.child false
private theorem pM2Pz34X111101111011111111101110000 : Done 16 2 xpM2Pz34X111101111011111111101110000 := ⟨by decide +kernel⟩
private def xpM2Pz34X111101111011111111101110001 := xpM2Pz34X11110111101111111110111000.child true
private def xpM2Pz34X1111011110111111111011100010 := xpM2Pz34X111101111011111111101110001.child false
private theorem pM2Pz34X1111011110111111111011100010 : Done 16 2 xpM2Pz34X1111011110111111111011100010 := ⟨by decide +kernel⟩
private def xpM2Pz34X1111011110111111111011100011 := xpM2Pz34X111101111011111111101110001.child true
private def xpM2Pz34X11110111101111111110111000110 := xpM2Pz34X1111011110111111111011100011.child false
private theorem pM2Pz34X11110111101111111110111000110 : Done 16 2 xpM2Pz34X11110111101111111110111000110 := ⟨by decide +kernel⟩
private def xpM2Pz34X11110111101111111110111000111 := xpM2Pz34X1111011110111111111011100011.child true
private theorem pM2Pz34X11110111101111111110111000111 : Done 16 2 xpM2Pz34X11110111101111111110111000111 := ⟨by decide +kernel⟩
private theorem pM2Pz34X1111011110111111111011100011 : Done 16 2 xpM2Pz34X1111011110111111111011100011 :=
  Done.join (x := xpM2Pz34X1111011110111111111011100011) (by decide +kernel) pM2Pz34X11110111101111111110111000110 pM2Pz34X11110111101111111110111000111
private theorem pM2Pz34X111101111011111111101110001 : Done 16 2 xpM2Pz34X111101111011111111101110001 :=
  Done.join (x := xpM2Pz34X111101111011111111101110001) (by decide +kernel) pM2Pz34X1111011110111111111011100010 pM2Pz34X1111011110111111111011100011
private theorem pM2Pz34X11110111101111111110111000 : Done 16 2 xpM2Pz34X11110111101111111110111000 :=
  Done.join (x := xpM2Pz34X11110111101111111110111000) (by decide +kernel) pM2Pz34X111101111011111111101110000 pM2Pz34X111101111011111111101110001
private def xpM2Pz34X11110111101111111110111001 := xcheckJobM2PB340.child true
private theorem pM2Pz34X11110111101111111110111001 : Done 16 2 xpM2Pz34X11110111101111111110111001 := ⟨by decide +kernel⟩
private theorem pM2Pz34X1111011110111111111011100 : Done 16 2 xcheckJobM2PB340 :=
  Done.join (x := xcheckJobM2PB340) (by decide +kernel) pM2Pz34X11110111101111111110111000 pM2Pz34X11110111101111111110111001
private def xcheckJobM2PB341 := (((((((((((((((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child true).child true).child true).child false).child true
private theorem pM2Pz34X1111011110111111111011101 : Done 16 2 xcheckJobM2PB341 := ⟨by decide +kernel⟩
theorem checkJobM2PB34 : Done 16 2 (((((((((((((((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child true).child true).child true).child false) :=
  Done.join (x := (((((((((((((((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child true).child true).child true).child false)) (by decide +kernel) pM2Pz34X1111011110111111111011100 pM2Pz34X1111011110111111111011101

#print axioms FivePairs.ChartData.checkJobM2PB34

private def xcheckJobM2PB350 := ((((((((((((((((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child false
private def xpM2Pz35X111101111011111111101111000 := xcheckJobM2PB350.child false
private theorem pM2Pz35X111101111011111111101111000 : Done 16 2 xpM2Pz35X111101111011111111101111000 := ⟨by decide +kernel⟩
private def xpM2Pz35X111101111011111111101111001 := xcheckJobM2PB350.child true
private def xpM2Pz35X1111011110111111111011110010 := xpM2Pz35X111101111011111111101111001.child false
private def xpM2Pz35X11110111101111111110111100100 := xpM2Pz35X1111011110111111111011110010.child false
private def xpM2Pz35X111101111011111111101111001000 := xpM2Pz35X11110111101111111110111100100.child false
private def xpM2Pz35X1111011110111111111011110010000 := xpM2Pz35X111101111011111111101111001000.child false
private theorem pM2Pz35X1111011110111111111011110010000 : Done 16 2 xpM2Pz35X1111011110111111111011110010000 := ⟨by decide +kernel⟩
private def xpM2Pz35X1111011110111111111011110010001 := xpM2Pz35X111101111011111111101111001000.child true
private def xpM2Pz35X11110111101111111110111100100010 := xpM2Pz35X1111011110111111111011110010001.child false
private theorem pM2Pz35X11110111101111111110111100100010 : Done 16 2 xpM2Pz35X11110111101111111110111100100010 := ⟨by decide +kernel⟩
private def xpM2Pz35X11110111101111111110111100100011 := xpM2Pz35X1111011110111111111011110010001.child true
private def xpM2Pz35X111101111011111111101111001000110 := xpM2Pz35X11110111101111111110111100100011.child false
private theorem pM2Pz35X111101111011111111101111001000110 : Done 16 2 xpM2Pz35X111101111011111111101111001000110 := ⟨by decide +kernel⟩
private def xpM2Pz35X111101111011111111101111001000111 := xpM2Pz35X11110111101111111110111100100011.child true
private theorem pM2Pz35X111101111011111111101111001000111 : Done 16 2 xpM2Pz35X111101111011111111101111001000111 := ⟨by decide +kernel⟩
private theorem pM2Pz35X11110111101111111110111100100011 : Done 16 2 xpM2Pz35X11110111101111111110111100100011 :=
  Done.join (x := xpM2Pz35X11110111101111111110111100100011) (by decide +kernel) pM2Pz35X111101111011111111101111001000110 pM2Pz35X111101111011111111101111001000111
private theorem pM2Pz35X1111011110111111111011110010001 : Done 16 2 xpM2Pz35X1111011110111111111011110010001 :=
  Done.join (x := xpM2Pz35X1111011110111111111011110010001) (by decide +kernel) pM2Pz35X11110111101111111110111100100010 pM2Pz35X11110111101111111110111100100011
private theorem pM2Pz35X111101111011111111101111001000 : Done 16 2 xpM2Pz35X111101111011111111101111001000 :=
  Done.join (x := xpM2Pz35X111101111011111111101111001000) (by decide +kernel) pM2Pz35X1111011110111111111011110010000 pM2Pz35X1111011110111111111011110010001
private def xpM2Pz35X111101111011111111101111001001 := xpM2Pz35X11110111101111111110111100100.child true
private def xpM2Pz35X1111011110111111111011110010010 := xpM2Pz35X111101111011111111101111001001.child false
private def xpM2Pz35X11110111101111111110111100100100 := xpM2Pz35X1111011110111111111011110010010.child false
private theorem pM2Pz35X11110111101111111110111100100100 : Done 16 2 xpM2Pz35X11110111101111111110111100100100 := ⟨by decide +kernel⟩
private def xpM2Pz35X11110111101111111110111100100101 := xpM2Pz35X1111011110111111111011110010010.child true
private def xpM2Pz35X111101111011111111101111001001010 := xpM2Pz35X11110111101111111110111100100101.child false
private theorem pM2Pz35X111101111011111111101111001001010 : Done 16 2 xpM2Pz35X111101111011111111101111001001010 := ⟨by decide +kernel⟩
private def xpM2Pz35X111101111011111111101111001001011 := xpM2Pz35X11110111101111111110111100100101.child true
private theorem pM2Pz35X111101111011111111101111001001011 : Done 16 2 xpM2Pz35X111101111011111111101111001001011 := ⟨by decide +kernel⟩
private theorem pM2Pz35X11110111101111111110111100100101 : Done 16 2 xpM2Pz35X11110111101111111110111100100101 :=
  Done.join (x := xpM2Pz35X11110111101111111110111100100101) (by decide +kernel) pM2Pz35X111101111011111111101111001001010 pM2Pz35X111101111011111111101111001001011
private theorem pM2Pz35X1111011110111111111011110010010 : Done 16 2 xpM2Pz35X1111011110111111111011110010010 :=
  Done.join (x := xpM2Pz35X1111011110111111111011110010010) (by decide +kernel) pM2Pz35X11110111101111111110111100100100 pM2Pz35X11110111101111111110111100100101
private def xpM2Pz35X1111011110111111111011110010011 := xpM2Pz35X111101111011111111101111001001.child true
private theorem pM2Pz35X1111011110111111111011110010011 : Done 16 2 xpM2Pz35X1111011110111111111011110010011 := ⟨by decide +kernel⟩
private theorem pM2Pz35X111101111011111111101111001001 : Done 16 2 xpM2Pz35X111101111011111111101111001001 :=
  Done.join (x := xpM2Pz35X111101111011111111101111001001) (by decide +kernel) pM2Pz35X1111011110111111111011110010010 pM2Pz35X1111011110111111111011110010011
private theorem pM2Pz35X11110111101111111110111100100 : Done 16 2 xpM2Pz35X11110111101111111110111100100 :=
  Done.join (x := xpM2Pz35X11110111101111111110111100100) (by decide +kernel) pM2Pz35X111101111011111111101111001000 pM2Pz35X111101111011111111101111001001
private def xpM2Pz35X11110111101111111110111100101 := xpM2Pz35X1111011110111111111011110010.child true
private theorem pM2Pz35X11110111101111111110111100101 : Done 16 2 xpM2Pz35X11110111101111111110111100101 := ⟨by decide +kernel⟩
private theorem pM2Pz35X1111011110111111111011110010 : Done 16 2 xpM2Pz35X1111011110111111111011110010 :=
  Done.join (x := xpM2Pz35X1111011110111111111011110010) (by decide +kernel) pM2Pz35X11110111101111111110111100100 pM2Pz35X11110111101111111110111100101
private def xpM2Pz35X1111011110111111111011110011 := xpM2Pz35X111101111011111111101111001.child true
private theorem pM2Pz35X1111011110111111111011110011 : Done 16 2 xpM2Pz35X1111011110111111111011110011 := ⟨by decide +kernel⟩
private theorem pM2Pz35X111101111011111111101111001 : Done 16 2 xpM2Pz35X111101111011111111101111001 :=
  Done.join (x := xpM2Pz35X111101111011111111101111001) (by decide +kernel) pM2Pz35X1111011110111111111011110010 pM2Pz35X1111011110111111111011110011
private theorem pM2Pz35X11110111101111111110111100 : Done 16 2 xcheckJobM2PB350 :=
  Done.join (x := xcheckJobM2PB350) (by decide +kernel) pM2Pz35X111101111011111111101111000 pM2Pz35X111101111011111111101111001
private def xcheckJobM2PB351 := ((((((((((((((((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true
private theorem pM2Pz35X11110111101111111110111101 : Done 16 2 xcheckJobM2PB351 := ⟨by decide +kernel⟩
theorem checkJobM2PB35 : Done 16 2 ((((((((((((((((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false) :=
  Done.join (x := ((((((((((((((((((((((((((Job.root (roots true) 2 true ordinary1).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false).child true).child true).child true).child true).child true).child true).child true).child true).child true).child false).child true).child true).child true).child true).child false)) (by decide +kernel) pM2Pz35X11110111101111111110111100 pM2Pz35X11110111101111111110111101

#print axioms FivePairs.ChartData.checkJobM2PB35

end FivePairs.ChartData
