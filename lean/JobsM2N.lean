module

public import JobsM2NG0
public import JobsM2NG1
public import JobsM2NG2
public import JobsM2NG3
public import JobsM2NG4
public import JobsM2NG5
public import JobsM2NG6
public import JobsM2NG7

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobM2N0 := (Job.root (roots true) 2 false ordinary1).child false
private def xpM2NzMasterX00 := xcheckJobM2N0.child false
private def xpM2NzMasterX000 := xpM2NzMasterX00.child false
private def xpM2NzMasterX001 := xpM2NzMasterX00.child true
private theorem pM2NzMasterX00 : Done 16 2 xpM2NzMasterX00 :=
  Done.join (x := xpM2NzMasterX00) (by decide +kernel) checkJobM2NB0 checkJobM2NB1
private def xpM2NzMasterX01 := xcheckJobM2N0.child true
private theorem pM2NzMasterX0 : Done 16 2 xcheckJobM2N0 :=
  Done.join (x := xcheckJobM2N0) (by decide +kernel) pM2NzMasterX00 checkJobM2NB2
private def xcheckJobM2N1 := (Job.root (roots true) 2 false ordinary1).child true
private def xpM2NzMasterX10 := xcheckJobM2N1.child false
private def xpM2NzMasterX11 := xcheckJobM2N1.child true
private def xpM2NzMasterX110 := xpM2NzMasterX11.child false
private def xpM2NzMasterX111 := xpM2NzMasterX11.child true
private def xpM2NzMasterX1110 := xpM2NzMasterX111.child false
private def xpM2NzMasterX1111 := xpM2NzMasterX111.child true
private def xpM2NzMasterX11110 := xpM2NzMasterX1111.child false
private def xpM2NzMasterX111100 := xpM2NzMasterX11110.child false
private def xpM2NzMasterX111101 := xpM2NzMasterX11110.child true
private def xpM2NzMasterX1111010 := xpM2NzMasterX111101.child false
private def xpM2NzMasterX1111011 := xpM2NzMasterX111101.child true
private def xpM2NzMasterX11110110 := xpM2NzMasterX1111011.child false
private def xpM2NzMasterX11110111 := xpM2NzMasterX1111011.child true
private def xpM2NzMasterX111101110 := xpM2NzMasterX11110111.child false
private def xpM2NzMasterX111101111 := xpM2NzMasterX11110111.child true
private def xpM2NzMasterX1111011110 := xpM2NzMasterX111101111.child false
private def xpM2NzMasterX11110111100 := xpM2NzMasterX1111011110.child false
private def xpM2NzMasterX11110111101 := xpM2NzMasterX1111011110.child true
private def xpM2NzMasterX111101111010 := xpM2NzMasterX11110111101.child false
private def xpM2NzMasterX111101111011 := xpM2NzMasterX11110111101.child true
private def xpM2NzMasterX1111011110110 := xpM2NzMasterX111101111011.child false
private def xpM2NzMasterX1111011110111 := xpM2NzMasterX111101111011.child true
private def xpM2NzMasterX11110111101110 := xpM2NzMasterX1111011110111.child false
private def xpM2NzMasterX11110111101111 := xpM2NzMasterX1111011110111.child true
private def xpM2NzMasterX111101111011110 := xpM2NzMasterX11110111101111.child false
private def xpM2NzMasterX1111011110111100 := xpM2NzMasterX111101111011110.child false
private def xpM2NzMasterX1111011110111101 := xpM2NzMasterX111101111011110.child true
private def xpM2NzMasterX11110111101111010 := xpM2NzMasterX1111011110111101.child false
private def xpM2NzMasterX11110111101111011 := xpM2NzMasterX1111011110111101.child true
private def xpM2NzMasterX111101111011110110 := xpM2NzMasterX11110111101111011.child false
private def xpM2NzMasterX111101111011110111 := xpM2NzMasterX11110111101111011.child true
private def xpM2NzMasterX1111011110111101110 := xpM2NzMasterX111101111011110111.child false
private def xpM2NzMasterX1111011110111101111 := xpM2NzMasterX111101111011110111.child true
private def xpM2NzMasterX11110111101111011110 := xpM2NzMasterX1111011110111101111.child false
private def xpM2NzMasterX11110111101111011111 := xpM2NzMasterX1111011110111101111.child true
private def xpM2NzMasterX111101111011110111110 := xpM2NzMasterX11110111101111011111.child false
private def xpM2NzMasterX111101111011110111111 := xpM2NzMasterX11110111101111011111.child true
private def xpM2NzMasterX1111011110111101111110 := xpM2NzMasterX111101111011110111111.child false
private def xpM2NzMasterX1111011110111101111111 := xpM2NzMasterX111101111011110111111.child true
private def xpM2NzMasterX11110111101111011111110 := xpM2NzMasterX1111011110111101111111.child false
private def xpM2NzMasterX11110111101111011111111 := xpM2NzMasterX1111011110111101111111.child true
private def xpM2NzMasterX111101111011110111111110 := xpM2NzMasterX11110111101111011111111.child false
private def xpM2NzMasterX111101111011110111111111 := xpM2NzMasterX11110111101111011111111.child true
private def xpM2NzMasterX1111011110111101111111110 := xpM2NzMasterX111101111011110111111111.child false
private def xpM2NzMasterX1111011110111101111111111 := xpM2NzMasterX111101111011110111111111.child true
private def xpM2NzMasterX11110111101111011111111110 := xpM2NzMasterX1111011110111101111111111.child false
private def xpM2NzMasterX11110111101111011111111111 := xpM2NzMasterX1111011110111101111111111.child true
private def xpM2NzMasterX111101111011110111111111110 := xpM2NzMasterX11110111101111011111111111.child false
private def xpM2NzMasterX111101111011110111111111111 := xpM2NzMasterX11110111101111011111111111.child true
private theorem pM2NzMasterX11110111101111011111111111 : Done 16 2 xpM2NzMasterX11110111101111011111111111 :=
  Done.join (x := xpM2NzMasterX11110111101111011111111111) (by decide +kernel) checkJobM2NB25 checkJobM2NB26
private theorem pM2NzMasterX1111011110111101111111111 : Done 16 2 xpM2NzMasterX1111011110111101111111111 :=
  Done.join (x := xpM2NzMasterX1111011110111101111111111) (by decide +kernel) checkJobM2NB24 pM2NzMasterX11110111101111011111111111
private theorem pM2NzMasterX111101111011110111111111 : Done 16 2 xpM2NzMasterX111101111011110111111111 :=
  Done.join (x := xpM2NzMasterX111101111011110111111111) (by decide +kernel) checkJobM2NB23 pM2NzMasterX1111011110111101111111111
private theorem pM2NzMasterX11110111101111011111111 : Done 16 2 xpM2NzMasterX11110111101111011111111 :=
  Done.join (x := xpM2NzMasterX11110111101111011111111) (by decide +kernel) checkJobM2NB22 pM2NzMasterX111101111011110111111111
private theorem pM2NzMasterX1111011110111101111111 : Done 16 2 xpM2NzMasterX1111011110111101111111 :=
  Done.join (x := xpM2NzMasterX1111011110111101111111) (by decide +kernel) checkJobM2NB21 pM2NzMasterX11110111101111011111111
private theorem pM2NzMasterX111101111011110111111 : Done 16 2 xpM2NzMasterX111101111011110111111 :=
  Done.join (x := xpM2NzMasterX111101111011110111111) (by decide +kernel) checkJobM2NB20 pM2NzMasterX1111011110111101111111
private theorem pM2NzMasterX11110111101111011111 : Done 16 2 xpM2NzMasterX11110111101111011111 :=
  Done.join (x := xpM2NzMasterX11110111101111011111) (by decide +kernel) checkJobM2NB19 pM2NzMasterX111101111011110111111
private theorem pM2NzMasterX1111011110111101111 : Done 16 2 xpM2NzMasterX1111011110111101111 :=
  Done.join (x := xpM2NzMasterX1111011110111101111) (by decide +kernel) checkJobM2NB18 pM2NzMasterX11110111101111011111
private theorem pM2NzMasterX111101111011110111 : Done 16 2 xpM2NzMasterX111101111011110111 :=
  Done.join (x := xpM2NzMasterX111101111011110111) (by decide +kernel) checkJobM2NB17 pM2NzMasterX1111011110111101111
private theorem pM2NzMasterX11110111101111011 : Done 16 2 xpM2NzMasterX11110111101111011 :=
  Done.join (x := xpM2NzMasterX11110111101111011) (by decide +kernel) checkJobM2NB16 pM2NzMasterX111101111011110111
private theorem pM2NzMasterX1111011110111101 : Done 16 2 xpM2NzMasterX1111011110111101 :=
  Done.join (x := xpM2NzMasterX1111011110111101) (by decide +kernel) checkJobM2NB15 pM2NzMasterX11110111101111011
private theorem pM2NzMasterX111101111011110 : Done 16 2 xpM2NzMasterX111101111011110 :=
  Done.join (x := xpM2NzMasterX111101111011110) (by decide +kernel) checkJobM2NB14 pM2NzMasterX1111011110111101
private def xpM2NzMasterX111101111011111 := xpM2NzMasterX11110111101111.child true
private def xpM2NzMasterX1111011110111110 := xpM2NzMasterX111101111011111.child false
private def xpM2NzMasterX1111011110111111 := xpM2NzMasterX111101111011111.child true
private def xpM2NzMasterX11110111101111110 := xpM2NzMasterX1111011110111111.child false
private def xpM2NzMasterX11110111101111111 := xpM2NzMasterX1111011110111111.child true
private def xpM2NzMasterX111101111011111110 := xpM2NzMasterX11110111101111111.child false
private theorem pM2NzMasterX111101111011111110 : Done 16 2 xpM2NzMasterX111101111011111110 := ⟨by decide +kernel⟩
private def xpM2NzMasterX111101111011111111 := xpM2NzMasterX11110111101111111.child true
private def xpM2NzMasterX1111011110111111110 := xpM2NzMasterX111101111011111111.child false
private def xpM2NzMasterX1111011110111111111 := xpM2NzMasterX111101111011111111.child true
private def xpM2NzMasterX11110111101111111110 := xpM2NzMasterX1111011110111111111.child false
private def xpM2NzMasterX111101111011111111100 := xpM2NzMasterX11110111101111111110.child false
private def xpM2NzMasterX111101111011111111101 := xpM2NzMasterX11110111101111111110.child true
private def xpM2NzMasterX1111011110111111111010 := xpM2NzMasterX111101111011111111101.child false
private def xpM2NzMasterX1111011110111111111011 := xpM2NzMasterX111101111011111111101.child true
private def xpM2NzMasterX11110111101111111110110 := xpM2NzMasterX1111011110111111111011.child false
private theorem pM2NzMasterX11110111101111111110110 : Done 16 2 xpM2NzMasterX11110111101111111110110 := ⟨by decide +kernel⟩
private def xpM2NzMasterX11110111101111111110111 := xpM2NzMasterX1111011110111111111011.child true
private def xpM2NzMasterX111101111011111111101110 := xpM2NzMasterX11110111101111111110111.child false
private def xpM2NzMasterX111101111011111111101111 := xpM2NzMasterX11110111101111111110111.child true
private def xpM2NzMasterX1111011110111111111011110 := xpM2NzMasterX111101111011111111101111.child false
private def xpM2NzMasterX1111011110111111111011111 := xpM2NzMasterX111101111011111111101111.child true
private theorem pM2NzMasterX111101111011111111101111 : Done 16 2 xpM2NzMasterX111101111011111111101111 :=
  Done.join (x := xpM2NzMasterX111101111011111111101111) (by decide +kernel) checkJobM2NB33 checkJobM2NB34
private theorem pM2NzMasterX11110111101111111110111 : Done 16 2 xpM2NzMasterX11110111101111111110111 :=
  Done.join (x := xpM2NzMasterX11110111101111111110111) (by decide +kernel) checkJobM2NB32 pM2NzMasterX111101111011111111101111
private theorem pM2NzMasterX1111011110111111111011 : Done 16 2 xpM2NzMasterX1111011110111111111011 :=
  Done.join (x := xpM2NzMasterX1111011110111111111011) (by decide +kernel) pM2NzMasterX11110111101111111110110 pM2NzMasterX11110111101111111110111
private theorem pM2NzMasterX111101111011111111101 : Done 16 2 xpM2NzMasterX111101111011111111101 :=
  Done.join (x := xpM2NzMasterX111101111011111111101) (by decide +kernel) checkJobM2NB31 pM2NzMasterX1111011110111111111011
private theorem pM2NzMasterX11110111101111111110 : Done 16 2 xpM2NzMasterX11110111101111111110 :=
  Done.join (x := xpM2NzMasterX11110111101111111110) (by decide +kernel) checkJobM2NB30 pM2NzMasterX111101111011111111101
private def xpM2NzMasterX11110111101111111111 := xpM2NzMasterX1111011110111111111.child true
private theorem pM2NzMasterX1111011110111111111 : Done 16 2 xpM2NzMasterX1111011110111111111 :=
  Done.join (x := xpM2NzMasterX1111011110111111111) (by decide +kernel) pM2NzMasterX11110111101111111110 checkJobM2NB35
private theorem pM2NzMasterX111101111011111111 : Done 16 2 xpM2NzMasterX111101111011111111 :=
  Done.join (x := xpM2NzMasterX111101111011111111) (by decide +kernel) checkJobM2NB29 pM2NzMasterX1111011110111111111
private theorem pM2NzMasterX11110111101111111 : Done 16 2 xpM2NzMasterX11110111101111111 :=
  Done.join (x := xpM2NzMasterX11110111101111111) (by decide +kernel) pM2NzMasterX111101111011111110 pM2NzMasterX111101111011111111
private theorem pM2NzMasterX1111011110111111 : Done 16 2 xpM2NzMasterX1111011110111111 :=
  Done.join (x := xpM2NzMasterX1111011110111111) (by decide +kernel) checkJobM2NB28 pM2NzMasterX11110111101111111
private theorem pM2NzMasterX111101111011111 : Done 16 2 xpM2NzMasterX111101111011111 :=
  Done.join (x := xpM2NzMasterX111101111011111) (by decide +kernel) checkJobM2NB27 pM2NzMasterX1111011110111111
private theorem pM2NzMasterX11110111101111 : Done 16 2 xpM2NzMasterX11110111101111 :=
  Done.join (x := xpM2NzMasterX11110111101111) (by decide +kernel) pM2NzMasterX111101111011110 pM2NzMasterX111101111011111
private theorem pM2NzMasterX1111011110111 : Done 16 2 xpM2NzMasterX1111011110111 :=
  Done.join (x := xpM2NzMasterX1111011110111) (by decide +kernel) checkJobM2NB13 pM2NzMasterX11110111101111
private theorem pM2NzMasterX111101111011 : Done 16 2 xpM2NzMasterX111101111011 :=
  Done.join (x := xpM2NzMasterX111101111011) (by decide +kernel) checkJobM2NB12 pM2NzMasterX1111011110111
private theorem pM2NzMasterX11110111101 : Done 16 2 xpM2NzMasterX11110111101 :=
  Done.join (x := xpM2NzMasterX11110111101) (by decide +kernel) checkJobM2NB11 pM2NzMasterX111101111011
private theorem pM2NzMasterX1111011110 : Done 16 2 xpM2NzMasterX1111011110 :=
  Done.join (x := xpM2NzMasterX1111011110) (by decide +kernel) checkJobM2NB10 pM2NzMasterX11110111101
private def xpM2NzMasterX1111011111 := xpM2NzMasterX111101111.child true
private theorem pM2NzMasterX1111011111 : Done 16 2 xpM2NzMasterX1111011111 := ⟨by decide +kernel⟩
private theorem pM2NzMasterX111101111 : Done 16 2 xpM2NzMasterX111101111 :=
  Done.join (x := xpM2NzMasterX111101111) (by decide +kernel) pM2NzMasterX1111011110 pM2NzMasterX1111011111
private theorem pM2NzMasterX11110111 : Done 16 2 xpM2NzMasterX11110111 :=
  Done.join (x := xpM2NzMasterX11110111) (by decide +kernel) checkJobM2NB9 pM2NzMasterX111101111
private theorem pM2NzMasterX1111011 : Done 16 2 xpM2NzMasterX1111011 :=
  Done.join (x := xpM2NzMasterX1111011) (by decide +kernel) checkJobM2NB8 pM2NzMasterX11110111
private theorem pM2NzMasterX111101 : Done 16 2 xpM2NzMasterX111101 :=
  Done.join (x := xpM2NzMasterX111101) (by decide +kernel) checkJobM2NB7 pM2NzMasterX1111011
private theorem pM2NzMasterX11110 : Done 16 2 xpM2NzMasterX11110 :=
  Done.join (x := xpM2NzMasterX11110) (by decide +kernel) checkJobM2NB6 pM2NzMasterX111101
private def xpM2NzMasterX11111 := xpM2NzMasterX1111.child true
private theorem pM2NzMasterX11111 : Done 16 2 xpM2NzMasterX11111 := ⟨by decide +kernel⟩
private theorem pM2NzMasterX1111 : Done 16 2 xpM2NzMasterX1111 :=
  Done.join (x := xpM2NzMasterX1111) (by decide +kernel) pM2NzMasterX11110 pM2NzMasterX11111
private theorem pM2NzMasterX111 : Done 16 2 xpM2NzMasterX111 :=
  Done.join (x := xpM2NzMasterX111) (by decide +kernel) checkJobM2NB5 pM2NzMasterX1111
private theorem pM2NzMasterX11 : Done 16 2 xpM2NzMasterX11 :=
  Done.join (x := xpM2NzMasterX11) (by decide +kernel) checkJobM2NB4 pM2NzMasterX111
private theorem pM2NzMasterX1 : Done 16 2 xcheckJobM2N1 :=
  Done.join (x := xcheckJobM2N1) (by decide +kernel) checkJobM2NB3 pM2NzMasterX11
theorem checkJobM2N : Done 16 2 (Job.root (roots true) 2 false ordinary1) :=
  Done.join (x := (Job.root (roots true) 2 false ordinary1)) (by decide +kernel) pM2NzMasterX0 pM2NzMasterX1

#print axioms FivePairs.ChartData.checkJobM2N
end FivePairs.ChartData
