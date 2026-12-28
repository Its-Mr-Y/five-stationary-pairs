module

public import JobsM4PG0
public import JobsM4PG1
public import JobsM4PG2
public import JobsM4PG3

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobM4P0 := (Job.root (roots true) 4 true ordinary1).child false
private def xpM4PzMasterX00 := xcheckJobM4P0.child false
private def xpM4PzMasterX01 := xcheckJobM4P0.child true
private def xpM4PzMasterX010 := xpM4PzMasterX01.child false
private def xpM4PzMasterX0100 := xpM4PzMasterX010.child false
private def xpM4PzMasterX0101 := xpM4PzMasterX010.child true
private theorem pM4PzMasterX010 : Done 16 4 xpM4PzMasterX010 :=
  Done.join (x := xpM4PzMasterX010) (by decide +kernel) checkJobM4PB1 checkJobM4PB2
private def xpM4PzMasterX011 := xpM4PzMasterX01.child true
private theorem pM4PzMasterX01 : Done 16 4 xpM4PzMasterX01 :=
  Done.join (x := xpM4PzMasterX01) (by decide +kernel) pM4PzMasterX010 checkJobM4PB3
private theorem pM4PzMasterX0 : Done 16 4 xcheckJobM4P0 :=
  Done.join (x := xcheckJobM4P0) (by decide +kernel) checkJobM4PB0 pM4PzMasterX01
private def xcheckJobM4P1 := (Job.root (roots true) 4 true ordinary1).child true
private def xpM4PzMasterX10 := xcheckJobM4P1.child false
private def xpM4PzMasterX11 := xcheckJobM4P1.child true
private def xpM4PzMasterX110 := xpM4PzMasterX11.child false
private def xpM4PzMasterX111 := xpM4PzMasterX11.child true
private def xpM4PzMasterX1110 := xpM4PzMasterX111.child false
private def xpM4PzMasterX1111 := xpM4PzMasterX111.child true
private def xpM4PzMasterX11110 := xpM4PzMasterX1111.child false
private def xpM4PzMasterX111100 := xpM4PzMasterX11110.child false
private def xpM4PzMasterX111101 := xpM4PzMasterX11110.child true
private def xpM4PzMasterX1111010 := xpM4PzMasterX111101.child false
private def xpM4PzMasterX1111011 := xpM4PzMasterX111101.child true
private def xpM4PzMasterX11110110 := xpM4PzMasterX1111011.child false
private theorem pM4PzMasterX11110110 : Done 16 4 xpM4PzMasterX11110110 := ⟨by decide +kernel⟩
private def xpM4PzMasterX11110111 := xpM4PzMasterX1111011.child true
private def xpM4PzMasterX111101110 := xpM4PzMasterX11110111.child false
private def xpM4PzMasterX111101111 := xpM4PzMasterX11110111.child true
private def xpM4PzMasterX1111011110 := xpM4PzMasterX111101111.child false
private def xpM4PzMasterX1111011111 := xpM4PzMasterX111101111.child true
private def xpM4PzMasterX11110111110 := xpM4PzMasterX1111011111.child false
private theorem pM4PzMasterX11110111110 : Done 16 4 xpM4PzMasterX11110111110 := ⟨by decide +kernel⟩
private def xpM4PzMasterX11110111111 := xpM4PzMasterX1111011111.child true
private def xpM4PzMasterX111101111110 := xpM4PzMasterX11110111111.child false
private def xpM4PzMasterX111101111111 := xpM4PzMasterX11110111111.child true
private def xpM4PzMasterX1111011111110 := xpM4PzMasterX111101111111.child false
private theorem pM4PzMasterX1111011111110 : Done 16 4 xpM4PzMasterX1111011111110 := ⟨by decide +kernel⟩
private def xpM4PzMasterX1111011111111 := xpM4PzMasterX111101111111.child true
private def xpM4PzMasterX11110111111110 := xpM4PzMasterX1111011111111.child false
private theorem pM4PzMasterX11110111111110 : Done 16 4 xpM4PzMasterX11110111111110 := ⟨by decide +kernel⟩
private def xpM4PzMasterX11110111111111 := xpM4PzMasterX1111011111111.child true
private def xpM4PzMasterX111101111111110 := xpM4PzMasterX11110111111111.child false
private def xpM4PzMasterX1111011111111100 := xpM4PzMasterX111101111111110.child false
private def xpM4PzMasterX1111011111111101 := xpM4PzMasterX111101111111110.child true
private def xpM4PzMasterX11110111111111010 := xpM4PzMasterX1111011111111101.child false
private def xpM4PzMasterX11110111111111011 := xpM4PzMasterX1111011111111101.child true
private def xpM4PzMasterX111101111111110110 := xpM4PzMasterX11110111111111011.child false
private theorem pM4PzMasterX111101111111110110 : Done 16 4 xpM4PzMasterX111101111111110110 := ⟨by decide +kernel⟩
private def xpM4PzMasterX111101111111110111 := xpM4PzMasterX11110111111111011.child true
private def xpM4PzMasterX1111011111111101110 := xpM4PzMasterX111101111111110111.child false
private theorem pM4PzMasterX1111011111111101110 : Done 16 4 xpM4PzMasterX1111011111111101110 := ⟨by decide +kernel⟩
private def xpM4PzMasterX1111011111111101111 := xpM4PzMasterX111101111111110111.child true
private def xpM4PzMasterX11110111111111011110 := xpM4PzMasterX1111011111111101111.child false
private def xpM4PzMasterX11110111111111011111 := xpM4PzMasterX1111011111111101111.child true
private theorem pM4PzMasterX1111011111111101111 : Done 16 4 xpM4PzMasterX1111011111111101111 :=
  Done.join (x := xpM4PzMasterX1111011111111101111) (by decide +kernel) checkJobM4PB14 checkJobM4PB15
private theorem pM4PzMasterX111101111111110111 : Done 16 4 xpM4PzMasterX111101111111110111 :=
  Done.join (x := xpM4PzMasterX111101111111110111) (by decide +kernel) pM4PzMasterX1111011111111101110 pM4PzMasterX1111011111111101111
private theorem pM4PzMasterX11110111111111011 : Done 16 4 xpM4PzMasterX11110111111111011 :=
  Done.join (x := xpM4PzMasterX11110111111111011) (by decide +kernel) pM4PzMasterX111101111111110110 pM4PzMasterX111101111111110111
private theorem pM4PzMasterX1111011111111101 : Done 16 4 xpM4PzMasterX1111011111111101 :=
  Done.join (x := xpM4PzMasterX1111011111111101) (by decide +kernel) checkJobM4PB13 pM4PzMasterX11110111111111011
private theorem pM4PzMasterX111101111111110 : Done 16 4 xpM4PzMasterX111101111111110 :=
  Done.join (x := xpM4PzMasterX111101111111110) (by decide +kernel) checkJobM4PB12 pM4PzMasterX1111011111111101
private def xpM4PzMasterX111101111111111 := xpM4PzMasterX11110111111111.child true
private theorem pM4PzMasterX111101111111111 : Done 16 4 xpM4PzMasterX111101111111111 := ⟨by decide +kernel⟩
private theorem pM4PzMasterX11110111111111 : Done 16 4 xpM4PzMasterX11110111111111 :=
  Done.join (x := xpM4PzMasterX11110111111111) (by decide +kernel) pM4PzMasterX111101111111110 pM4PzMasterX111101111111111
private theorem pM4PzMasterX1111011111111 : Done 16 4 xpM4PzMasterX1111011111111 :=
  Done.join (x := xpM4PzMasterX1111011111111) (by decide +kernel) pM4PzMasterX11110111111110 pM4PzMasterX11110111111111
private theorem pM4PzMasterX111101111111 : Done 16 4 xpM4PzMasterX111101111111 :=
  Done.join (x := xpM4PzMasterX111101111111) (by decide +kernel) pM4PzMasterX1111011111110 pM4PzMasterX1111011111111
private theorem pM4PzMasterX11110111111 : Done 16 4 xpM4PzMasterX11110111111 :=
  Done.join (x := xpM4PzMasterX11110111111) (by decide +kernel) checkJobM4PB11 pM4PzMasterX111101111111
private theorem pM4PzMasterX1111011111 : Done 16 4 xpM4PzMasterX1111011111 :=
  Done.join (x := xpM4PzMasterX1111011111) (by decide +kernel) pM4PzMasterX11110111110 pM4PzMasterX11110111111
private theorem pM4PzMasterX111101111 : Done 16 4 xpM4PzMasterX111101111 :=
  Done.join (x := xpM4PzMasterX111101111) (by decide +kernel) checkJobM4PB10 pM4PzMasterX1111011111
private theorem pM4PzMasterX11110111 : Done 16 4 xpM4PzMasterX11110111 :=
  Done.join (x := xpM4PzMasterX11110111) (by decide +kernel) checkJobM4PB9 pM4PzMasterX111101111
private theorem pM4PzMasterX1111011 : Done 16 4 xpM4PzMasterX1111011 :=
  Done.join (x := xpM4PzMasterX1111011) (by decide +kernel) pM4PzMasterX11110110 pM4PzMasterX11110111
private theorem pM4PzMasterX111101 : Done 16 4 xpM4PzMasterX111101 :=
  Done.join (x := xpM4PzMasterX111101) (by decide +kernel) checkJobM4PB8 pM4PzMasterX1111011
private theorem pM4PzMasterX11110 : Done 16 4 xpM4PzMasterX11110 :=
  Done.join (x := xpM4PzMasterX11110) (by decide +kernel) checkJobM4PB7 pM4PzMasterX111101
private def xpM4PzMasterX11111 := xpM4PzMasterX1111.child true
private theorem pM4PzMasterX11111 : Done 16 4 xpM4PzMasterX11111 := ⟨by decide +kernel⟩
private theorem pM4PzMasterX1111 : Done 16 4 xpM4PzMasterX1111 :=
  Done.join (x := xpM4PzMasterX1111) (by decide +kernel) pM4PzMasterX11110 pM4PzMasterX11111
private theorem pM4PzMasterX111 : Done 16 4 xpM4PzMasterX111 :=
  Done.join (x := xpM4PzMasterX111) (by decide +kernel) checkJobM4PB6 pM4PzMasterX1111
private theorem pM4PzMasterX11 : Done 16 4 xpM4PzMasterX11 :=
  Done.join (x := xpM4PzMasterX11) (by decide +kernel) checkJobM4PB5 pM4PzMasterX111
private theorem pM4PzMasterX1 : Done 16 4 xcheckJobM4P1 :=
  Done.join (x := xcheckJobM4P1) (by decide +kernel) checkJobM4PB4 pM4PzMasterX11
theorem checkJobM4P : Done 16 4 (Job.root (roots true) 4 true ordinary1) :=
  Done.join (x := (Job.root (roots true) 4 true ordinary1)) (by decide +kernel) pM4PzMasterX0 pM4PzMasterX1

#print axioms FivePairs.ChartData.checkJobM4P
end FivePairs.ChartData
