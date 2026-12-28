module

public import JobsM2PG0
public import JobsM2PG1
public import JobsM2PG2
public import JobsM2PG3
public import JobsM2PG4
public import JobsM2PG5
public import JobsM2PG6
public import JobsM2PG7

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobM2P0 := (Job.root (roots true) 2 true ordinary1).child false
private def xpM2PzMasterX00 := xcheckJobM2P0.child false
private def xpM2PzMasterX000 := xpM2PzMasterX00.child false
private def xpM2PzMasterX001 := xpM2PzMasterX00.child true
private theorem pM2PzMasterX00 : Done 16 2 xpM2PzMasterX00 :=
  Done.join (x := xpM2PzMasterX00) (by decide +kernel) checkJobM2PB0 checkJobM2PB1
private def xpM2PzMasterX01 := xcheckJobM2P0.child true
private theorem pM2PzMasterX0 : Done 16 2 xcheckJobM2P0 :=
  Done.join (x := xcheckJobM2P0) (by decide +kernel) pM2PzMasterX00 checkJobM2PB2
private def xcheckJobM2P1 := (Job.root (roots true) 2 true ordinary1).child true
private def xpM2PzMasterX10 := xcheckJobM2P1.child false
private def xpM2PzMasterX11 := xcheckJobM2P1.child true
private def xpM2PzMasterX110 := xpM2PzMasterX11.child false
private def xpM2PzMasterX111 := xpM2PzMasterX11.child true
private def xpM2PzMasterX1110 := xpM2PzMasterX111.child false
private def xpM2PzMasterX1111 := xpM2PzMasterX111.child true
private def xpM2PzMasterX11110 := xpM2PzMasterX1111.child false
private def xpM2PzMasterX111100 := xpM2PzMasterX11110.child false
private def xpM2PzMasterX111101 := xpM2PzMasterX11110.child true
private def xpM2PzMasterX1111010 := xpM2PzMasterX111101.child false
private def xpM2PzMasterX1111011 := xpM2PzMasterX111101.child true
private def xpM2PzMasterX11110110 := xpM2PzMasterX1111011.child false
private def xpM2PzMasterX11110111 := xpM2PzMasterX1111011.child true
private def xpM2PzMasterX111101110 := xpM2PzMasterX11110111.child false
private def xpM2PzMasterX111101111 := xpM2PzMasterX11110111.child true
private def xpM2PzMasterX1111011110 := xpM2PzMasterX111101111.child false
private def xpM2PzMasterX11110111100 := xpM2PzMasterX1111011110.child false
private def xpM2PzMasterX11110111101 := xpM2PzMasterX1111011110.child true
private def xpM2PzMasterX111101111010 := xpM2PzMasterX11110111101.child false
private def xpM2PzMasterX111101111011 := xpM2PzMasterX11110111101.child true
private def xpM2PzMasterX1111011110110 := xpM2PzMasterX111101111011.child false
private def xpM2PzMasterX1111011110111 := xpM2PzMasterX111101111011.child true
private def xpM2PzMasterX11110111101110 := xpM2PzMasterX1111011110111.child false
private def xpM2PzMasterX11110111101111 := xpM2PzMasterX1111011110111.child true
private def xpM2PzMasterX111101111011110 := xpM2PzMasterX11110111101111.child false
private def xpM2PzMasterX1111011110111100 := xpM2PzMasterX111101111011110.child false
private def xpM2PzMasterX1111011110111101 := xpM2PzMasterX111101111011110.child true
private def xpM2PzMasterX11110111101111010 := xpM2PzMasterX1111011110111101.child false
private def xpM2PzMasterX11110111101111011 := xpM2PzMasterX1111011110111101.child true
private def xpM2PzMasterX111101111011110110 := xpM2PzMasterX11110111101111011.child false
private def xpM2PzMasterX111101111011110111 := xpM2PzMasterX11110111101111011.child true
private def xpM2PzMasterX1111011110111101110 := xpM2PzMasterX111101111011110111.child false
private def xpM2PzMasterX1111011110111101111 := xpM2PzMasterX111101111011110111.child true
private def xpM2PzMasterX11110111101111011110 := xpM2PzMasterX1111011110111101111.child false
private def xpM2PzMasterX11110111101111011111 := xpM2PzMasterX1111011110111101111.child true
private def xpM2PzMasterX111101111011110111110 := xpM2PzMasterX11110111101111011111.child false
private def xpM2PzMasterX111101111011110111111 := xpM2PzMasterX11110111101111011111.child true
private def xpM2PzMasterX1111011110111101111110 := xpM2PzMasterX111101111011110111111.child false
private def xpM2PzMasterX1111011110111101111111 := xpM2PzMasterX111101111011110111111.child true
private def xpM2PzMasterX11110111101111011111110 := xpM2PzMasterX1111011110111101111111.child false
private def xpM2PzMasterX11110111101111011111111 := xpM2PzMasterX1111011110111101111111.child true
private def xpM2PzMasterX111101111011110111111110 := xpM2PzMasterX11110111101111011111111.child false
private def xpM2PzMasterX111101111011110111111111 := xpM2PzMasterX11110111101111011111111.child true
private def xpM2PzMasterX1111011110111101111111110 := xpM2PzMasterX111101111011110111111111.child false
private def xpM2PzMasterX1111011110111101111111111 := xpM2PzMasterX111101111011110111111111.child true
private def xpM2PzMasterX11110111101111011111111110 := xpM2PzMasterX1111011110111101111111111.child false
private def xpM2PzMasterX11110111101111011111111111 := xpM2PzMasterX1111011110111101111111111.child true
private def xpM2PzMasterX111101111011110111111111110 := xpM2PzMasterX11110111101111011111111111.child false
private def xpM2PzMasterX111101111011110111111111111 := xpM2PzMasterX11110111101111011111111111.child true
private def xpM2PzMasterX1111011110111101111111111110 := xpM2PzMasterX111101111011110111111111111.child false
private def xpM2PzMasterX1111011110111101111111111111 := xpM2PzMasterX111101111011110111111111111.child true
private def xpM2PzMasterX11110111101111011111111111110 := xpM2PzMasterX1111011110111101111111111111.child false
private def xpM2PzMasterX11110111101111011111111111111 := xpM2PzMasterX1111011110111101111111111111.child true
private theorem pM2PzMasterX1111011110111101111111111111 : Done 16 2 xpM2PzMasterX1111011110111101111111111111 :=
  Done.join (x := xpM2PzMasterX1111011110111101111111111111) (by decide +kernel) checkJobM2PB27 checkJobM2PB28
private theorem pM2PzMasterX111101111011110111111111111 : Done 16 2 xpM2PzMasterX111101111011110111111111111 :=
  Done.join (x := xpM2PzMasterX111101111011110111111111111) (by decide +kernel) checkJobM2PB26 pM2PzMasterX1111011110111101111111111111
private theorem pM2PzMasterX11110111101111011111111111 : Done 16 2 xpM2PzMasterX11110111101111011111111111 :=
  Done.join (x := xpM2PzMasterX11110111101111011111111111) (by decide +kernel) checkJobM2PB25 pM2PzMasterX111101111011110111111111111
private theorem pM2PzMasterX1111011110111101111111111 : Done 16 2 xpM2PzMasterX1111011110111101111111111 :=
  Done.join (x := xpM2PzMasterX1111011110111101111111111) (by decide +kernel) checkJobM2PB24 pM2PzMasterX11110111101111011111111111
private theorem pM2PzMasterX111101111011110111111111 : Done 16 2 xpM2PzMasterX111101111011110111111111 :=
  Done.join (x := xpM2PzMasterX111101111011110111111111) (by decide +kernel) checkJobM2PB23 pM2PzMasterX1111011110111101111111111
private theorem pM2PzMasterX11110111101111011111111 : Done 16 2 xpM2PzMasterX11110111101111011111111 :=
  Done.join (x := xpM2PzMasterX11110111101111011111111) (by decide +kernel) checkJobM2PB22 pM2PzMasterX111101111011110111111111
private theorem pM2PzMasterX1111011110111101111111 : Done 16 2 xpM2PzMasterX1111011110111101111111 :=
  Done.join (x := xpM2PzMasterX1111011110111101111111) (by decide +kernel) checkJobM2PB21 pM2PzMasterX11110111101111011111111
private theorem pM2PzMasterX111101111011110111111 : Done 16 2 xpM2PzMasterX111101111011110111111 :=
  Done.join (x := xpM2PzMasterX111101111011110111111) (by decide +kernel) checkJobM2PB20 pM2PzMasterX1111011110111101111111
private theorem pM2PzMasterX11110111101111011111 : Done 16 2 xpM2PzMasterX11110111101111011111 :=
  Done.join (x := xpM2PzMasterX11110111101111011111) (by decide +kernel) checkJobM2PB19 pM2PzMasterX111101111011110111111
private theorem pM2PzMasterX1111011110111101111 : Done 16 2 xpM2PzMasterX1111011110111101111 :=
  Done.join (x := xpM2PzMasterX1111011110111101111) (by decide +kernel) checkJobM2PB18 pM2PzMasterX11110111101111011111
private theorem pM2PzMasterX111101111011110111 : Done 16 2 xpM2PzMasterX111101111011110111 :=
  Done.join (x := xpM2PzMasterX111101111011110111) (by decide +kernel) checkJobM2PB17 pM2PzMasterX1111011110111101111
private theorem pM2PzMasterX11110111101111011 : Done 16 2 xpM2PzMasterX11110111101111011 :=
  Done.join (x := xpM2PzMasterX11110111101111011) (by decide +kernel) checkJobM2PB16 pM2PzMasterX111101111011110111
private theorem pM2PzMasterX1111011110111101 : Done 16 2 xpM2PzMasterX1111011110111101 :=
  Done.join (x := xpM2PzMasterX1111011110111101) (by decide +kernel) checkJobM2PB15 pM2PzMasterX11110111101111011
private theorem pM2PzMasterX111101111011110 : Done 16 2 xpM2PzMasterX111101111011110 :=
  Done.join (x := xpM2PzMasterX111101111011110) (by decide +kernel) checkJobM2PB14 pM2PzMasterX1111011110111101
private def xpM2PzMasterX111101111011111 := xpM2PzMasterX11110111101111.child true
private def xpM2PzMasterX1111011110111110 := xpM2PzMasterX111101111011111.child false
private def xpM2PzMasterX1111011110111111 := xpM2PzMasterX111101111011111.child true
private def xpM2PzMasterX11110111101111110 := xpM2PzMasterX1111011110111111.child false
private def xpM2PzMasterX11110111101111111 := xpM2PzMasterX1111011110111111.child true
private def xpM2PzMasterX111101111011111110 := xpM2PzMasterX11110111101111111.child false
private theorem pM2PzMasterX111101111011111110 : Done 16 2 xpM2PzMasterX111101111011111110 := ⟨by decide +kernel⟩
private def xpM2PzMasterX111101111011111111 := xpM2PzMasterX11110111101111111.child true
private def xpM2PzMasterX1111011110111111110 := xpM2PzMasterX111101111011111111.child false
private def xpM2PzMasterX1111011110111111111 := xpM2PzMasterX111101111011111111.child true
private def xpM2PzMasterX11110111101111111110 := xpM2PzMasterX1111011110111111111.child false
private def xpM2PzMasterX111101111011111111100 := xpM2PzMasterX11110111101111111110.child false
private def xpM2PzMasterX111101111011111111101 := xpM2PzMasterX11110111101111111110.child true
private def xpM2PzMasterX1111011110111111111010 := xpM2PzMasterX111101111011111111101.child false
private def xpM2PzMasterX1111011110111111111011 := xpM2PzMasterX111101111011111111101.child true
private def xpM2PzMasterX11110111101111111110110 := xpM2PzMasterX1111011110111111111011.child false
private theorem pM2PzMasterX11110111101111111110110 : Done 16 2 xpM2PzMasterX11110111101111111110110 := ⟨by decide +kernel⟩
private def xpM2PzMasterX11110111101111111110111 := xpM2PzMasterX1111011110111111111011.child true
private def xpM2PzMasterX111101111011111111101110 := xpM2PzMasterX11110111101111111110111.child false
private def xpM2PzMasterX111101111011111111101111 := xpM2PzMasterX11110111101111111110111.child true
private def xpM2PzMasterX1111011110111111111011110 := xpM2PzMasterX111101111011111111101111.child false
private def xpM2PzMasterX1111011110111111111011111 := xpM2PzMasterX111101111011111111101111.child true
private theorem pM2PzMasterX111101111011111111101111 : Done 16 2 xpM2PzMasterX111101111011111111101111 :=
  Done.join (x := xpM2PzMasterX111101111011111111101111) (by decide +kernel) checkJobM2PB35 checkJobM2PB36
private theorem pM2PzMasterX11110111101111111110111 : Done 16 2 xpM2PzMasterX11110111101111111110111 :=
  Done.join (x := xpM2PzMasterX11110111101111111110111) (by decide +kernel) checkJobM2PB34 pM2PzMasterX111101111011111111101111
private theorem pM2PzMasterX1111011110111111111011 : Done 16 2 xpM2PzMasterX1111011110111111111011 :=
  Done.join (x := xpM2PzMasterX1111011110111111111011) (by decide +kernel) pM2PzMasterX11110111101111111110110 pM2PzMasterX11110111101111111110111
private theorem pM2PzMasterX111101111011111111101 : Done 16 2 xpM2PzMasterX111101111011111111101 :=
  Done.join (x := xpM2PzMasterX111101111011111111101) (by decide +kernel) checkJobM2PB33 pM2PzMasterX1111011110111111111011
private theorem pM2PzMasterX11110111101111111110 : Done 16 2 xpM2PzMasterX11110111101111111110 :=
  Done.join (x := xpM2PzMasterX11110111101111111110) (by decide +kernel) checkJobM2PB32 pM2PzMasterX111101111011111111101
private def xpM2PzMasterX11110111101111111111 := xpM2PzMasterX1111011110111111111.child true
private theorem pM2PzMasterX1111011110111111111 : Done 16 2 xpM2PzMasterX1111011110111111111 :=
  Done.join (x := xpM2PzMasterX1111011110111111111) (by decide +kernel) pM2PzMasterX11110111101111111110 checkJobM2PB37
private theorem pM2PzMasterX111101111011111111 : Done 16 2 xpM2PzMasterX111101111011111111 :=
  Done.join (x := xpM2PzMasterX111101111011111111) (by decide +kernel) checkJobM2PB31 pM2PzMasterX1111011110111111111
private theorem pM2PzMasterX11110111101111111 : Done 16 2 xpM2PzMasterX11110111101111111 :=
  Done.join (x := xpM2PzMasterX11110111101111111) (by decide +kernel) pM2PzMasterX111101111011111110 pM2PzMasterX111101111011111111
private theorem pM2PzMasterX1111011110111111 : Done 16 2 xpM2PzMasterX1111011110111111 :=
  Done.join (x := xpM2PzMasterX1111011110111111) (by decide +kernel) checkJobM2PB30 pM2PzMasterX11110111101111111
private theorem pM2PzMasterX111101111011111 : Done 16 2 xpM2PzMasterX111101111011111 :=
  Done.join (x := xpM2PzMasterX111101111011111) (by decide +kernel) checkJobM2PB29 pM2PzMasterX1111011110111111
private theorem pM2PzMasterX11110111101111 : Done 16 2 xpM2PzMasterX11110111101111 :=
  Done.join (x := xpM2PzMasterX11110111101111) (by decide +kernel) pM2PzMasterX111101111011110 pM2PzMasterX111101111011111
private theorem pM2PzMasterX1111011110111 : Done 16 2 xpM2PzMasterX1111011110111 :=
  Done.join (x := xpM2PzMasterX1111011110111) (by decide +kernel) checkJobM2PB13 pM2PzMasterX11110111101111
private theorem pM2PzMasterX111101111011 : Done 16 2 xpM2PzMasterX111101111011 :=
  Done.join (x := xpM2PzMasterX111101111011) (by decide +kernel) checkJobM2PB12 pM2PzMasterX1111011110111
private theorem pM2PzMasterX11110111101 : Done 16 2 xpM2PzMasterX11110111101 :=
  Done.join (x := xpM2PzMasterX11110111101) (by decide +kernel) checkJobM2PB11 pM2PzMasterX111101111011
private theorem pM2PzMasterX1111011110 : Done 16 2 xpM2PzMasterX1111011110 :=
  Done.join (x := xpM2PzMasterX1111011110) (by decide +kernel) checkJobM2PB10 pM2PzMasterX11110111101
private def xpM2PzMasterX1111011111 := xpM2PzMasterX111101111.child true
private theorem pM2PzMasterX1111011111 : Done 16 2 xpM2PzMasterX1111011111 := ⟨by decide +kernel⟩
private theorem pM2PzMasterX111101111 : Done 16 2 xpM2PzMasterX111101111 :=
  Done.join (x := xpM2PzMasterX111101111) (by decide +kernel) pM2PzMasterX1111011110 pM2PzMasterX1111011111
private theorem pM2PzMasterX11110111 : Done 16 2 xpM2PzMasterX11110111 :=
  Done.join (x := xpM2PzMasterX11110111) (by decide +kernel) checkJobM2PB9 pM2PzMasterX111101111
private theorem pM2PzMasterX1111011 : Done 16 2 xpM2PzMasterX1111011 :=
  Done.join (x := xpM2PzMasterX1111011) (by decide +kernel) checkJobM2PB8 pM2PzMasterX11110111
private theorem pM2PzMasterX111101 : Done 16 2 xpM2PzMasterX111101 :=
  Done.join (x := xpM2PzMasterX111101) (by decide +kernel) checkJobM2PB7 pM2PzMasterX1111011
private theorem pM2PzMasterX11110 : Done 16 2 xpM2PzMasterX11110 :=
  Done.join (x := xpM2PzMasterX11110) (by decide +kernel) checkJobM2PB6 pM2PzMasterX111101
private def xpM2PzMasterX11111 := xpM2PzMasterX1111.child true
private theorem pM2PzMasterX11111 : Done 16 2 xpM2PzMasterX11111 := ⟨by decide +kernel⟩
private theorem pM2PzMasterX1111 : Done 16 2 xpM2PzMasterX1111 :=
  Done.join (x := xpM2PzMasterX1111) (by decide +kernel) pM2PzMasterX11110 pM2PzMasterX11111
private theorem pM2PzMasterX111 : Done 16 2 xpM2PzMasterX111 :=
  Done.join (x := xpM2PzMasterX111) (by decide +kernel) checkJobM2PB5 pM2PzMasterX1111
private theorem pM2PzMasterX11 : Done 16 2 xpM2PzMasterX11 :=
  Done.join (x := xpM2PzMasterX11) (by decide +kernel) checkJobM2PB4 pM2PzMasterX111
private theorem pM2PzMasterX1 : Done 16 2 xcheckJobM2P1 :=
  Done.join (x := xcheckJobM2P1) (by decide +kernel) checkJobM2PB3 pM2PzMasterX11
theorem checkJobM2P : Done 16 2 (Job.root (roots true) 2 true ordinary1) :=
  Done.join (x := (Job.root (roots true) 2 true ordinary1)) (by decide +kernel) pM2PzMasterX0 pM2PzMasterX1

#print axioms FivePairs.ChartData.checkJobM2P
end FivePairs.ChartData
