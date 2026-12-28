module

public import JobsP4NG0
public import JobsP4NG1
public import JobsP4NG2
public import JobsP4NG3
public import JobsP4NG4

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP4N0 := (Job.root (roots false) 4 false ordinary0).child false
private def xpP4NzMasterX00 := xcheckJobP4N0.child false
private def xpP4NzMasterX000 := xpP4NzMasterX00.child false
private def xpP4NzMasterX001 := xpP4NzMasterX00.child true
private def xpP4NzMasterX0010 := xpP4NzMasterX001.child false
private def xpP4NzMasterX00100 := xpP4NzMasterX0010.child false
private def xpP4NzMasterX00101 := xpP4NzMasterX0010.child true
private theorem pP4NzMasterX0010 : Done 16 4 xpP4NzMasterX0010 :=
  Done.join (x := xpP4NzMasterX0010) (by decide +kernel) checkJobP4NB1 checkJobP4NB2
private def xpP4NzMasterX0011 := xpP4NzMasterX001.child true
private theorem pP4NzMasterX0011 : Done 16 4 xpP4NzMasterX0011 := ⟨by decide +kernel⟩
private theorem pP4NzMasterX001 : Done 16 4 xpP4NzMasterX001 :=
  Done.join (x := xpP4NzMasterX001) (by decide +kernel) pP4NzMasterX0010 pP4NzMasterX0011
private theorem pP4NzMasterX00 : Done 16 4 xpP4NzMasterX00 :=
  Done.join (x := xpP4NzMasterX00) (by decide +kernel) checkJobP4NB0 pP4NzMasterX001
private def xpP4NzMasterX01 := xcheckJobP4N0.child true
private theorem pP4NzMasterX0 : Done 16 4 xcheckJobP4N0 :=
  Done.join (x := xcheckJobP4N0) (by decide +kernel) pP4NzMasterX00 checkJobP4NB3
private def xcheckJobP4N1 := (Job.root (roots false) 4 false ordinary0).child true
private def xpP4NzMasterX10 := xcheckJobP4N1.child false
private def xpP4NzMasterX11 := xcheckJobP4N1.child true
private def xpP4NzMasterX110 := xpP4NzMasterX11.child false
private def xpP4NzMasterX111 := xpP4NzMasterX11.child true
private def xpP4NzMasterX1110 := xpP4NzMasterX111.child false
private def xpP4NzMasterX1111 := xpP4NzMasterX111.child true
private def xpP4NzMasterX11110 := xpP4NzMasterX1111.child false
private def xpP4NzMasterX111100 := xpP4NzMasterX11110.child false
private def xpP4NzMasterX111101 := xpP4NzMasterX11110.child true
private def xpP4NzMasterX1111010 := xpP4NzMasterX111101.child false
private def xpP4NzMasterX1111011 := xpP4NzMasterX111101.child true
private def xpP4NzMasterX11110110 := xpP4NzMasterX1111011.child false
private theorem pP4NzMasterX11110110 : Done 16 4 xpP4NzMasterX11110110 := ⟨by decide +kernel⟩
private def xpP4NzMasterX11110111 := xpP4NzMasterX1111011.child true
private def xpP4NzMasterX111101110 := xpP4NzMasterX11110111.child false
private theorem pP4NzMasterX111101110 : Done 16 4 xpP4NzMasterX111101110 := ⟨by decide +kernel⟩
private def xpP4NzMasterX111101111 := xpP4NzMasterX11110111.child true
private def xpP4NzMasterX1111011110 := xpP4NzMasterX111101111.child false
private def xpP4NzMasterX11110111100 := xpP4NzMasterX1111011110.child false
private def xpP4NzMasterX11110111101 := xpP4NzMasterX1111011110.child true
private def xpP4NzMasterX111101111010 := xpP4NzMasterX11110111101.child false
private def xpP4NzMasterX111101111011 := xpP4NzMasterX11110111101.child true
private def xpP4NzMasterX1111011110110 := xpP4NzMasterX111101111011.child false
private theorem pP4NzMasterX1111011110110 : Done 16 4 xpP4NzMasterX1111011110110 := ⟨by decide +kernel⟩
private def xpP4NzMasterX1111011110111 := xpP4NzMasterX111101111011.child true
private def xpP4NzMasterX11110111101110 := xpP4NzMasterX1111011110111.child false
private theorem pP4NzMasterX11110111101110 : Done 16 4 xpP4NzMasterX11110111101110 := ⟨by decide +kernel⟩
private def xpP4NzMasterX11110111101111 := xpP4NzMasterX1111011110111.child true
private def xpP4NzMasterX111101111011110 := xpP4NzMasterX11110111101111.child false
private def xpP4NzMasterX111101111011111 := xpP4NzMasterX11110111101111.child true
private theorem pP4NzMasterX11110111101111 : Done 16 4 xpP4NzMasterX11110111101111 :=
  Done.join (x := xpP4NzMasterX11110111101111) (by decide +kernel) checkJobP4NB11 checkJobP4NB12
private theorem pP4NzMasterX1111011110111 : Done 16 4 xpP4NzMasterX1111011110111 :=
  Done.join (x := xpP4NzMasterX1111011110111) (by decide +kernel) pP4NzMasterX11110111101110 pP4NzMasterX11110111101111
private theorem pP4NzMasterX111101111011 : Done 16 4 xpP4NzMasterX111101111011 :=
  Done.join (x := xpP4NzMasterX111101111011) (by decide +kernel) pP4NzMasterX1111011110110 pP4NzMasterX1111011110111
private theorem pP4NzMasterX11110111101 : Done 16 4 xpP4NzMasterX11110111101 :=
  Done.join (x := xpP4NzMasterX11110111101) (by decide +kernel) checkJobP4NB10 pP4NzMasterX111101111011
private theorem pP4NzMasterX1111011110 : Done 16 4 xpP4NzMasterX1111011110 :=
  Done.join (x := xpP4NzMasterX1111011110) (by decide +kernel) checkJobP4NB9 pP4NzMasterX11110111101
private def xpP4NzMasterX1111011111 := xpP4NzMasterX111101111.child true
private theorem pP4NzMasterX111101111 : Done 16 4 xpP4NzMasterX111101111 :=
  Done.join (x := xpP4NzMasterX111101111) (by decide +kernel) pP4NzMasterX1111011110 checkJobP4NB13
private theorem pP4NzMasterX11110111 : Done 16 4 xpP4NzMasterX11110111 :=
  Done.join (x := xpP4NzMasterX11110111) (by decide +kernel) pP4NzMasterX111101110 pP4NzMasterX111101111
private theorem pP4NzMasterX1111011 : Done 16 4 xpP4NzMasterX1111011 :=
  Done.join (x := xpP4NzMasterX1111011) (by decide +kernel) pP4NzMasterX11110110 pP4NzMasterX11110111
private theorem pP4NzMasterX111101 : Done 16 4 xpP4NzMasterX111101 :=
  Done.join (x := xpP4NzMasterX111101) (by decide +kernel) checkJobP4NB8 pP4NzMasterX1111011
private theorem pP4NzMasterX11110 : Done 16 4 xpP4NzMasterX11110 :=
  Done.join (x := xpP4NzMasterX11110) (by decide +kernel) checkJobP4NB7 pP4NzMasterX111101
private def xpP4NzMasterX11111 := xpP4NzMasterX1111.child true
private def xpP4NzMasterX111110 := xpP4NzMasterX11111.child false
private def xpP4NzMasterX111111 := xpP4NzMasterX11111.child true
private def xpP4NzMasterX1111110 := xpP4NzMasterX111111.child false
private theorem pP4NzMasterX1111110 : Done 16 4 xpP4NzMasterX1111110 := ⟨by decide +kernel⟩
private def xpP4NzMasterX1111111 := xpP4NzMasterX111111.child true
private def xpP4NzMasterX11111110 := xpP4NzMasterX1111111.child false
private def xpP4NzMasterX11111111 := xpP4NzMasterX1111111.child true
private def xpP4NzMasterX111111110 := xpP4NzMasterX11111111.child false
private def xpP4NzMasterX111111111 := xpP4NzMasterX11111111.child true
private def xpP4NzMasterX1111111110 := xpP4NzMasterX111111111.child false
private def xpP4NzMasterX11111111100 := xpP4NzMasterX1111111110.child false
private def xpP4NzMasterX11111111101 := xpP4NzMasterX1111111110.child true
private def xpP4NzMasterX111111111010 := xpP4NzMasterX11111111101.child false
private theorem pP4NzMasterX111111111010 : Done 16 4 xpP4NzMasterX111111111010 := ⟨by decide +kernel⟩
private def xpP4NzMasterX111111111011 := xpP4NzMasterX11111111101.child true
private def xpP4NzMasterX1111111110110 := xpP4NzMasterX111111111011.child false
private def xpP4NzMasterX1111111110111 := xpP4NzMasterX111111111011.child true
private def xpP4NzMasterX11111111101110 := xpP4NzMasterX1111111110111.child false
private def xpP4NzMasterX11111111101111 := xpP4NzMasterX1111111110111.child true
private def xpP4NzMasterX111111111011110 := xpP4NzMasterX11111111101111.child false
private def xpP4NzMasterX111111111011111 := xpP4NzMasterX11111111101111.child true
private theorem pP4NzMasterX11111111101111 : Done 16 4 xpP4NzMasterX11111111101111 :=
  Done.join (x := xpP4NzMasterX11111111101111) (by decide +kernel) checkJobP4NB20 checkJobP4NB21
private theorem pP4NzMasterX1111111110111 : Done 16 4 xpP4NzMasterX1111111110111 :=
  Done.join (x := xpP4NzMasterX1111111110111) (by decide +kernel) checkJobP4NB19 pP4NzMasterX11111111101111
private theorem pP4NzMasterX111111111011 : Done 16 4 xpP4NzMasterX111111111011 :=
  Done.join (x := xpP4NzMasterX111111111011) (by decide +kernel) checkJobP4NB18 pP4NzMasterX1111111110111
private theorem pP4NzMasterX11111111101 : Done 16 4 xpP4NzMasterX11111111101 :=
  Done.join (x := xpP4NzMasterX11111111101) (by decide +kernel) pP4NzMasterX111111111010 pP4NzMasterX111111111011
private theorem pP4NzMasterX1111111110 : Done 16 4 xpP4NzMasterX1111111110 :=
  Done.join (x := xpP4NzMasterX1111111110) (by decide +kernel) checkJobP4NB17 pP4NzMasterX11111111101
private def xpP4NzMasterX1111111111 := xpP4NzMasterX111111111.child true
private theorem pP4NzMasterX111111111 : Done 16 4 xpP4NzMasterX111111111 :=
  Done.join (x := xpP4NzMasterX111111111) (by decide +kernel) pP4NzMasterX1111111110 checkJobP4NB22
private theorem pP4NzMasterX11111111 : Done 16 4 xpP4NzMasterX11111111 :=
  Done.join (x := xpP4NzMasterX11111111) (by decide +kernel) checkJobP4NB16 pP4NzMasterX111111111
private theorem pP4NzMasterX1111111 : Done 16 4 xpP4NzMasterX1111111 :=
  Done.join (x := xpP4NzMasterX1111111) (by decide +kernel) checkJobP4NB15 pP4NzMasterX11111111
private theorem pP4NzMasterX111111 : Done 16 4 xpP4NzMasterX111111 :=
  Done.join (x := xpP4NzMasterX111111) (by decide +kernel) pP4NzMasterX1111110 pP4NzMasterX1111111
private theorem pP4NzMasterX11111 : Done 16 4 xpP4NzMasterX11111 :=
  Done.join (x := xpP4NzMasterX11111) (by decide +kernel) checkJobP4NB14 pP4NzMasterX111111
private theorem pP4NzMasterX1111 : Done 16 4 xpP4NzMasterX1111 :=
  Done.join (x := xpP4NzMasterX1111) (by decide +kernel) pP4NzMasterX11110 pP4NzMasterX11111
private theorem pP4NzMasterX111 : Done 16 4 xpP4NzMasterX111 :=
  Done.join (x := xpP4NzMasterX111) (by decide +kernel) checkJobP4NB6 pP4NzMasterX1111
private theorem pP4NzMasterX11 : Done 16 4 xpP4NzMasterX11 :=
  Done.join (x := xpP4NzMasterX11) (by decide +kernel) checkJobP4NB5 pP4NzMasterX111
private theorem pP4NzMasterX1 : Done 16 4 xcheckJobP4N1 :=
  Done.join (x := xcheckJobP4N1) (by decide +kernel) checkJobP4NB4 pP4NzMasterX11
theorem checkJobP4N : Done 16 4 (Job.root (roots false) 4 false ordinary0) :=
  Done.join (x := (Job.root (roots false) 4 false ordinary0)) (by decide +kernel) pP4NzMasterX0 pP4NzMasterX1

#print axioms FivePairs.ChartData.checkJobP4N
end FivePairs.ChartData
