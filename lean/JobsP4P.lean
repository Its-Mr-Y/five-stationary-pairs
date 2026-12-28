module

public import JobsP4PG0
public import JobsP4PG1
public import JobsP4PG2
public import JobsP4PG3
public import JobsP4PG4
public import JobsP4PG5

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP4P0 := (Job.root (roots false) 4 true ordinary0).child false
private def xpP4PzMasterX00 := xcheckJobP4P0.child false
private def xpP4PzMasterX000 := xpP4PzMasterX00.child false
private def xpP4PzMasterX001 := xpP4PzMasterX00.child true
private theorem pP4PzMasterX00 : Done 16 4 xpP4PzMasterX00 :=
  Done.join (x := xpP4PzMasterX00) (by decide +kernel) checkJobP4PB0 checkJobP4PB1
private def xpP4PzMasterX01 := xcheckJobP4P0.child true
private theorem pP4PzMasterX0 : Done 16 4 xcheckJobP4P0 :=
  Done.join (x := xcheckJobP4P0) (by decide +kernel) pP4PzMasterX00 checkJobP4PB2
private def xcheckJobP4P1 := (Job.root (roots false) 4 true ordinary0).child true
private def xpP4PzMasterX10 := xcheckJobP4P1.child false
private def xpP4PzMasterX11 := xcheckJobP4P1.child true
private def xpP4PzMasterX110 := xpP4PzMasterX11.child false
private def xpP4PzMasterX111 := xpP4PzMasterX11.child true
private def xpP4PzMasterX1110 := xpP4PzMasterX111.child false
private def xpP4PzMasterX1111 := xpP4PzMasterX111.child true
private def xpP4PzMasterX11110 := xpP4PzMasterX1111.child false
private def xpP4PzMasterX111100 := xpP4PzMasterX11110.child false
private def xpP4PzMasterX111101 := xpP4PzMasterX11110.child true
private def xpP4PzMasterX1111010 := xpP4PzMasterX111101.child false
private def xpP4PzMasterX1111011 := xpP4PzMasterX111101.child true
private def xpP4PzMasterX11110110 := xpP4PzMasterX1111011.child false
private theorem pP4PzMasterX11110110 : Done 16 4 xpP4PzMasterX11110110 := ⟨by decide +kernel⟩
private def xpP4PzMasterX11110111 := xpP4PzMasterX1111011.child true
private def xpP4PzMasterX111101110 := xpP4PzMasterX11110111.child false
private theorem pP4PzMasterX111101110 : Done 16 4 xpP4PzMasterX111101110 := ⟨by decide +kernel⟩
private def xpP4PzMasterX111101111 := xpP4PzMasterX11110111.child true
private def xpP4PzMasterX1111011110 := xpP4PzMasterX111101111.child false
private def xpP4PzMasterX11110111100 := xpP4PzMasterX1111011110.child false
private def xpP4PzMasterX11110111101 := xpP4PzMasterX1111011110.child true
private def xpP4PzMasterX111101111010 := xpP4PzMasterX11110111101.child false
private def xpP4PzMasterX111101111011 := xpP4PzMasterX11110111101.child true
private def xpP4PzMasterX1111011110110 := xpP4PzMasterX111101111011.child false
private theorem pP4PzMasterX1111011110110 : Done 16 4 xpP4PzMasterX1111011110110 := ⟨by decide +kernel⟩
private def xpP4PzMasterX1111011110111 := xpP4PzMasterX111101111011.child true
private def xpP4PzMasterX11110111101110 := xpP4PzMasterX1111011110111.child false
private theorem pP4PzMasterX11110111101110 : Done 16 4 xpP4PzMasterX11110111101110 := ⟨by decide +kernel⟩
private def xpP4PzMasterX11110111101111 := xpP4PzMasterX1111011110111.child true
private def xpP4PzMasterX111101111011110 := xpP4PzMasterX11110111101111.child false
private def xpP4PzMasterX111101111011111 := xpP4PzMasterX11110111101111.child true
private theorem pP4PzMasterX11110111101111 : Done 16 4 xpP4PzMasterX11110111101111 :=
  Done.join (x := xpP4PzMasterX11110111101111) (by decide +kernel) checkJobP4PB10 checkJobP4PB11
private theorem pP4PzMasterX1111011110111 : Done 16 4 xpP4PzMasterX1111011110111 :=
  Done.join (x := xpP4PzMasterX1111011110111) (by decide +kernel) pP4PzMasterX11110111101110 pP4PzMasterX11110111101111
private theorem pP4PzMasterX111101111011 : Done 16 4 xpP4PzMasterX111101111011 :=
  Done.join (x := xpP4PzMasterX111101111011) (by decide +kernel) pP4PzMasterX1111011110110 pP4PzMasterX1111011110111
private theorem pP4PzMasterX11110111101 : Done 16 4 xpP4PzMasterX11110111101 :=
  Done.join (x := xpP4PzMasterX11110111101) (by decide +kernel) checkJobP4PB9 pP4PzMasterX111101111011
private theorem pP4PzMasterX1111011110 : Done 16 4 xpP4PzMasterX1111011110 :=
  Done.join (x := xpP4PzMasterX1111011110) (by decide +kernel) checkJobP4PB8 pP4PzMasterX11110111101
private def xpP4PzMasterX1111011111 := xpP4PzMasterX111101111.child true
private theorem pP4PzMasterX111101111 : Done 16 4 xpP4PzMasterX111101111 :=
  Done.join (x := xpP4PzMasterX111101111) (by decide +kernel) pP4PzMasterX1111011110 checkJobP4PB12
private theorem pP4PzMasterX11110111 : Done 16 4 xpP4PzMasterX11110111 :=
  Done.join (x := xpP4PzMasterX11110111) (by decide +kernel) pP4PzMasterX111101110 pP4PzMasterX111101111
private theorem pP4PzMasterX1111011 : Done 16 4 xpP4PzMasterX1111011 :=
  Done.join (x := xpP4PzMasterX1111011) (by decide +kernel) pP4PzMasterX11110110 pP4PzMasterX11110111
private theorem pP4PzMasterX111101 : Done 16 4 xpP4PzMasterX111101 :=
  Done.join (x := xpP4PzMasterX111101) (by decide +kernel) checkJobP4PB7 pP4PzMasterX1111011
private theorem pP4PzMasterX11110 : Done 16 4 xpP4PzMasterX11110 :=
  Done.join (x := xpP4PzMasterX11110) (by decide +kernel) checkJobP4PB6 pP4PzMasterX111101
private def xpP4PzMasterX11111 := xpP4PzMasterX1111.child true
private def xpP4PzMasterX111110 := xpP4PzMasterX11111.child false
private def xpP4PzMasterX111111 := xpP4PzMasterX11111.child true
private def xpP4PzMasterX1111110 := xpP4PzMasterX111111.child false
private theorem pP4PzMasterX1111110 : Done 16 4 xpP4PzMasterX1111110 := ⟨by decide +kernel⟩
private def xpP4PzMasterX1111111 := xpP4PzMasterX111111.child true
private def xpP4PzMasterX11111110 := xpP4PzMasterX1111111.child false
private def xpP4PzMasterX11111111 := xpP4PzMasterX1111111.child true
private def xpP4PzMasterX111111110 := xpP4PzMasterX11111111.child false
private def xpP4PzMasterX111111111 := xpP4PzMasterX11111111.child true
private def xpP4PzMasterX1111111110 := xpP4PzMasterX111111111.child false
private def xpP4PzMasterX11111111100 := xpP4PzMasterX1111111110.child false
private def xpP4PzMasterX11111111101 := xpP4PzMasterX1111111110.child true
private def xpP4PzMasterX111111111010 := xpP4PzMasterX11111111101.child false
private theorem pP4PzMasterX111111111010 : Done 16 4 xpP4PzMasterX111111111010 := ⟨by decide +kernel⟩
private def xpP4PzMasterX111111111011 := xpP4PzMasterX11111111101.child true
private def xpP4PzMasterX1111111110110 := xpP4PzMasterX111111111011.child false
private def xpP4PzMasterX1111111110111 := xpP4PzMasterX111111111011.child true
private def xpP4PzMasterX11111111101110 := xpP4PzMasterX1111111110111.child false
private def xpP4PzMasterX11111111101111 := xpP4PzMasterX1111111110111.child true
private def xpP4PzMasterX111111111011110 := xpP4PzMasterX11111111101111.child false
private def xpP4PzMasterX111111111011111 := xpP4PzMasterX11111111101111.child true
private theorem pP4PzMasterX11111111101111 : Done 16 4 xpP4PzMasterX11111111101111 :=
  Done.join (x := xpP4PzMasterX11111111101111) (by decide +kernel) checkJobP4PB19 checkJobP4PB20
private theorem pP4PzMasterX1111111110111 : Done 16 4 xpP4PzMasterX1111111110111 :=
  Done.join (x := xpP4PzMasterX1111111110111) (by decide +kernel) checkJobP4PB18 pP4PzMasterX11111111101111
private theorem pP4PzMasterX111111111011 : Done 16 4 xpP4PzMasterX111111111011 :=
  Done.join (x := xpP4PzMasterX111111111011) (by decide +kernel) checkJobP4PB17 pP4PzMasterX1111111110111
private theorem pP4PzMasterX11111111101 : Done 16 4 xpP4PzMasterX11111111101 :=
  Done.join (x := xpP4PzMasterX11111111101) (by decide +kernel) pP4PzMasterX111111111010 pP4PzMasterX111111111011
private theorem pP4PzMasterX1111111110 : Done 16 4 xpP4PzMasterX1111111110 :=
  Done.join (x := xpP4PzMasterX1111111110) (by decide +kernel) checkJobP4PB16 pP4PzMasterX11111111101
private def xpP4PzMasterX1111111111 := xpP4PzMasterX111111111.child true
private theorem pP4PzMasterX111111111 : Done 16 4 xpP4PzMasterX111111111 :=
  Done.join (x := xpP4PzMasterX111111111) (by decide +kernel) pP4PzMasterX1111111110 checkJobP4PB21
private theorem pP4PzMasterX11111111 : Done 16 4 xpP4PzMasterX11111111 :=
  Done.join (x := xpP4PzMasterX11111111) (by decide +kernel) checkJobP4PB15 pP4PzMasterX111111111
private theorem pP4PzMasterX1111111 : Done 16 4 xpP4PzMasterX1111111 :=
  Done.join (x := xpP4PzMasterX1111111) (by decide +kernel) checkJobP4PB14 pP4PzMasterX11111111
private theorem pP4PzMasterX111111 : Done 16 4 xpP4PzMasterX111111 :=
  Done.join (x := xpP4PzMasterX111111) (by decide +kernel) pP4PzMasterX1111110 pP4PzMasterX1111111
private theorem pP4PzMasterX11111 : Done 16 4 xpP4PzMasterX11111 :=
  Done.join (x := xpP4PzMasterX11111) (by decide +kernel) checkJobP4PB13 pP4PzMasterX111111
private theorem pP4PzMasterX1111 : Done 16 4 xpP4PzMasterX1111 :=
  Done.join (x := xpP4PzMasterX1111) (by decide +kernel) pP4PzMasterX11110 pP4PzMasterX11111
private theorem pP4PzMasterX111 : Done 16 4 xpP4PzMasterX111 :=
  Done.join (x := xpP4PzMasterX111) (by decide +kernel) checkJobP4PB5 pP4PzMasterX1111
private theorem pP4PzMasterX11 : Done 16 4 xpP4PzMasterX11 :=
  Done.join (x := xpP4PzMasterX11) (by decide +kernel) checkJobP4PB4 pP4PzMasterX111
private theorem pP4PzMasterX1 : Done 16 4 xcheckJobP4P1 :=
  Done.join (x := xcheckJobP4P1) (by decide +kernel) checkJobP4PB3 pP4PzMasterX11
theorem checkJobP4P : Done 16 4 (Job.root (roots false) 4 true ordinary0) :=
  Done.join (x := (Job.root (roots false) 4 true ordinary0)) (by decide +kernel) pP4PzMasterX0 pP4PzMasterX1

#print axioms FivePairs.ChartData.checkJobP4P
end FivePairs.ChartData
