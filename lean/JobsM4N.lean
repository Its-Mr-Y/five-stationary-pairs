module

public import JobsM4NG0
public import JobsM4NG1
public import JobsM4NG2
public import JobsM4NG3

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobM4N0 := (Job.root (roots true) 4 false ordinary1).child false
private def xpM4NzMasterX00 := xcheckJobM4N0.child false
private def xpM4NzMasterX01 := xcheckJobM4N0.child true
private def xpM4NzMasterX010 := xpM4NzMasterX01.child false
private def xpM4NzMasterX0100 := xpM4NzMasterX010.child false
private def xpM4NzMasterX0101 := xpM4NzMasterX010.child true
private theorem pM4NzMasterX010 : Done 16 4 xpM4NzMasterX010 :=
  Done.join (x := xpM4NzMasterX010) (by decide +kernel) checkJobM4NB1 checkJobM4NB2
private def xpM4NzMasterX011 := xpM4NzMasterX01.child true
private theorem pM4NzMasterX01 : Done 16 4 xpM4NzMasterX01 :=
  Done.join (x := xpM4NzMasterX01) (by decide +kernel) pM4NzMasterX010 checkJobM4NB3
private theorem pM4NzMasterX0 : Done 16 4 xcheckJobM4N0 :=
  Done.join (x := xcheckJobM4N0) (by decide +kernel) checkJobM4NB0 pM4NzMasterX01
private def xcheckJobM4N1 := (Job.root (roots true) 4 false ordinary1).child true
private def xpM4NzMasterX10 := xcheckJobM4N1.child false
private def xpM4NzMasterX11 := xcheckJobM4N1.child true
private def xpM4NzMasterX110 := xpM4NzMasterX11.child false
private def xpM4NzMasterX111 := xpM4NzMasterX11.child true
private def xpM4NzMasterX1110 := xpM4NzMasterX111.child false
private def xpM4NzMasterX1111 := xpM4NzMasterX111.child true
private def xpM4NzMasterX11110 := xpM4NzMasterX1111.child false
private def xpM4NzMasterX111100 := xpM4NzMasterX11110.child false
private def xpM4NzMasterX111101 := xpM4NzMasterX11110.child true
private def xpM4NzMasterX1111010 := xpM4NzMasterX111101.child false
private def xpM4NzMasterX1111011 := xpM4NzMasterX111101.child true
private def xpM4NzMasterX11110110 := xpM4NzMasterX1111011.child false
private theorem pM4NzMasterX11110110 : Done 16 4 xpM4NzMasterX11110110 := ⟨by decide +kernel⟩
private def xpM4NzMasterX11110111 := xpM4NzMasterX1111011.child true
private def xpM4NzMasterX111101110 := xpM4NzMasterX11110111.child false
private def xpM4NzMasterX111101111 := xpM4NzMasterX11110111.child true
private def xpM4NzMasterX1111011110 := xpM4NzMasterX111101111.child false
private def xpM4NzMasterX1111011111 := xpM4NzMasterX111101111.child true
private def xpM4NzMasterX11110111110 := xpM4NzMasterX1111011111.child false
private theorem pM4NzMasterX11110111110 : Done 16 4 xpM4NzMasterX11110111110 := ⟨by decide +kernel⟩
private def xpM4NzMasterX11110111111 := xpM4NzMasterX1111011111.child true
private def xpM4NzMasterX111101111110 := xpM4NzMasterX11110111111.child false
private def xpM4NzMasterX111101111111 := xpM4NzMasterX11110111111.child true
private def xpM4NzMasterX1111011111110 := xpM4NzMasterX111101111111.child false
private theorem pM4NzMasterX1111011111110 : Done 16 4 xpM4NzMasterX1111011111110 := ⟨by decide +kernel⟩
private def xpM4NzMasterX1111011111111 := xpM4NzMasterX111101111111.child true
private def xpM4NzMasterX11110111111110 := xpM4NzMasterX1111011111111.child false
private theorem pM4NzMasterX11110111111110 : Done 16 4 xpM4NzMasterX11110111111110 := ⟨by decide +kernel⟩
private def xpM4NzMasterX11110111111111 := xpM4NzMasterX1111011111111.child true
private def xpM4NzMasterX111101111111110 := xpM4NzMasterX11110111111111.child false
private def xpM4NzMasterX1111011111111100 := xpM4NzMasterX111101111111110.child false
private def xpM4NzMasterX1111011111111101 := xpM4NzMasterX111101111111110.child true
private def xpM4NzMasterX11110111111111010 := xpM4NzMasterX1111011111111101.child false
private def xpM4NzMasterX11110111111111011 := xpM4NzMasterX1111011111111101.child true
private def xpM4NzMasterX111101111111110110 := xpM4NzMasterX11110111111111011.child false
private theorem pM4NzMasterX111101111111110110 : Done 16 4 xpM4NzMasterX111101111111110110 := ⟨by decide +kernel⟩
private def xpM4NzMasterX111101111111110111 := xpM4NzMasterX11110111111111011.child true
private def xpM4NzMasterX1111011111111101110 := xpM4NzMasterX111101111111110111.child false
private theorem pM4NzMasterX1111011111111101110 : Done 16 4 xpM4NzMasterX1111011111111101110 := ⟨by decide +kernel⟩
private def xpM4NzMasterX1111011111111101111 := xpM4NzMasterX111101111111110111.child true
private def xpM4NzMasterX11110111111111011110 := xpM4NzMasterX1111011111111101111.child false
private def xpM4NzMasterX11110111111111011111 := xpM4NzMasterX1111011111111101111.child true
private theorem pM4NzMasterX1111011111111101111 : Done 16 4 xpM4NzMasterX1111011111111101111 :=
  Done.join (x := xpM4NzMasterX1111011111111101111) (by decide +kernel) checkJobM4NB14 checkJobM4NB15
private theorem pM4NzMasterX111101111111110111 : Done 16 4 xpM4NzMasterX111101111111110111 :=
  Done.join (x := xpM4NzMasterX111101111111110111) (by decide +kernel) pM4NzMasterX1111011111111101110 pM4NzMasterX1111011111111101111
private theorem pM4NzMasterX11110111111111011 : Done 16 4 xpM4NzMasterX11110111111111011 :=
  Done.join (x := xpM4NzMasterX11110111111111011) (by decide +kernel) pM4NzMasterX111101111111110110 pM4NzMasterX111101111111110111
private theorem pM4NzMasterX1111011111111101 : Done 16 4 xpM4NzMasterX1111011111111101 :=
  Done.join (x := xpM4NzMasterX1111011111111101) (by decide +kernel) checkJobM4NB13 pM4NzMasterX11110111111111011
private theorem pM4NzMasterX111101111111110 : Done 16 4 xpM4NzMasterX111101111111110 :=
  Done.join (x := xpM4NzMasterX111101111111110) (by decide +kernel) checkJobM4NB12 pM4NzMasterX1111011111111101
private def xpM4NzMasterX111101111111111 := xpM4NzMasterX11110111111111.child true
private theorem pM4NzMasterX111101111111111 : Done 16 4 xpM4NzMasterX111101111111111 := ⟨by decide +kernel⟩
private theorem pM4NzMasterX11110111111111 : Done 16 4 xpM4NzMasterX11110111111111 :=
  Done.join (x := xpM4NzMasterX11110111111111) (by decide +kernel) pM4NzMasterX111101111111110 pM4NzMasterX111101111111111
private theorem pM4NzMasterX1111011111111 : Done 16 4 xpM4NzMasterX1111011111111 :=
  Done.join (x := xpM4NzMasterX1111011111111) (by decide +kernel) pM4NzMasterX11110111111110 pM4NzMasterX11110111111111
private theorem pM4NzMasterX111101111111 : Done 16 4 xpM4NzMasterX111101111111 :=
  Done.join (x := xpM4NzMasterX111101111111) (by decide +kernel) pM4NzMasterX1111011111110 pM4NzMasterX1111011111111
private theorem pM4NzMasterX11110111111 : Done 16 4 xpM4NzMasterX11110111111 :=
  Done.join (x := xpM4NzMasterX11110111111) (by decide +kernel) checkJobM4NB11 pM4NzMasterX111101111111
private theorem pM4NzMasterX1111011111 : Done 16 4 xpM4NzMasterX1111011111 :=
  Done.join (x := xpM4NzMasterX1111011111) (by decide +kernel) pM4NzMasterX11110111110 pM4NzMasterX11110111111
private theorem pM4NzMasterX111101111 : Done 16 4 xpM4NzMasterX111101111 :=
  Done.join (x := xpM4NzMasterX111101111) (by decide +kernel) checkJobM4NB10 pM4NzMasterX1111011111
private theorem pM4NzMasterX11110111 : Done 16 4 xpM4NzMasterX11110111 :=
  Done.join (x := xpM4NzMasterX11110111) (by decide +kernel) checkJobM4NB9 pM4NzMasterX111101111
private theorem pM4NzMasterX1111011 : Done 16 4 xpM4NzMasterX1111011 :=
  Done.join (x := xpM4NzMasterX1111011) (by decide +kernel) pM4NzMasterX11110110 pM4NzMasterX11110111
private theorem pM4NzMasterX111101 : Done 16 4 xpM4NzMasterX111101 :=
  Done.join (x := xpM4NzMasterX111101) (by decide +kernel) checkJobM4NB8 pM4NzMasterX1111011
private theorem pM4NzMasterX11110 : Done 16 4 xpM4NzMasterX11110 :=
  Done.join (x := xpM4NzMasterX11110) (by decide +kernel) checkJobM4NB7 pM4NzMasterX111101
private def xpM4NzMasterX11111 := xpM4NzMasterX1111.child true
private theorem pM4NzMasterX11111 : Done 16 4 xpM4NzMasterX11111 := ⟨by decide +kernel⟩
private theorem pM4NzMasterX1111 : Done 16 4 xpM4NzMasterX1111 :=
  Done.join (x := xpM4NzMasterX1111) (by decide +kernel) pM4NzMasterX11110 pM4NzMasterX11111
private theorem pM4NzMasterX111 : Done 16 4 xpM4NzMasterX111 :=
  Done.join (x := xpM4NzMasterX111) (by decide +kernel) checkJobM4NB6 pM4NzMasterX1111
private theorem pM4NzMasterX11 : Done 16 4 xpM4NzMasterX11 :=
  Done.join (x := xpM4NzMasterX11) (by decide +kernel) checkJobM4NB5 pM4NzMasterX111
private theorem pM4NzMasterX1 : Done 16 4 xcheckJobM4N1 :=
  Done.join (x := xcheckJobM4N1) (by decide +kernel) checkJobM4NB4 pM4NzMasterX11
theorem checkJobM4N : Done 16 4 (Job.root (roots true) 4 false ordinary1) :=
  Done.join (x := (Job.root (roots true) 4 false ordinary1)) (by decide +kernel) pM4NzMasterX0 pM4NzMasterX1

#print axioms FivePairs.ChartData.checkJobM4N
end FivePairs.ChartData
