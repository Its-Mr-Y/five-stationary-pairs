module

public import JobsM5PG0
public import JobsM5PG1
public import JobsM5PG2
public import JobsM5PG3

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobM5P0 := (Job.root (roots true) 5 true ordinary1).child false
private def xpM5PzMasterX00 := xcheckJobM5P0.child false
private def xpM5PzMasterX000 := xpM5PzMasterX00.child false
private def xpM5PzMasterX001 := xpM5PzMasterX00.child true
private theorem pM5PzMasterX00 : Done 16 5 xpM5PzMasterX00 :=
  Done.join (x := xpM5PzMasterX00) (by decide +kernel) checkJobM5PB0 checkJobM5PB1
private def xpM5PzMasterX01 := xcheckJobM5P0.child true
private theorem pM5PzMasterX0 : Done 16 5 xcheckJobM5P0 :=
  Done.join (x := xcheckJobM5P0) (by decide +kernel) pM5PzMasterX00 checkJobM5PB2
private def xcheckJobM5P1 := (Job.root (roots true) 5 true ordinary1).child true
private def xpM5PzMasterX10 := xcheckJobM5P1.child false
private def xpM5PzMasterX11 := xcheckJobM5P1.child true
private def xpM5PzMasterX110 := xpM5PzMasterX11.child false
private def xpM5PzMasterX111 := xpM5PzMasterX11.child true
private def xpM5PzMasterX1110 := xpM5PzMasterX111.child false
private def xpM5PzMasterX1111 := xpM5PzMasterX111.child true
private def xpM5PzMasterX11110 := xpM5PzMasterX1111.child false
private def xpM5PzMasterX111100 := xpM5PzMasterX11110.child false
private def xpM5PzMasterX111101 := xpM5PzMasterX11110.child true
private def xpM5PzMasterX1111010 := xpM5PzMasterX111101.child false
private def xpM5PzMasterX1111011 := xpM5PzMasterX111101.child true
private def xpM5PzMasterX11110110 := xpM5PzMasterX1111011.child false
private def xpM5PzMasterX11110111 := xpM5PzMasterX1111011.child true
private def xpM5PzMasterX111101110 := xpM5PzMasterX11110111.child false
private def xpM5PzMasterX111101111 := xpM5PzMasterX11110111.child true
private def xpM5PzMasterX1111011110 := xpM5PzMasterX111101111.child false
private def xpM5PzMasterX11110111100 := xpM5PzMasterX1111011110.child false
private def xpM5PzMasterX11110111101 := xpM5PzMasterX1111011110.child true
private def xpM5PzMasterX111101111010 := xpM5PzMasterX11110111101.child false
private theorem pM5PzMasterX111101111010 : Done 16 5 xpM5PzMasterX111101111010 := ⟨by decide +kernel⟩
private def xpM5PzMasterX111101111011 := xpM5PzMasterX11110111101.child true
private def xpM5PzMasterX1111011110110 := xpM5PzMasterX111101111011.child false
private def xpM5PzMasterX1111011110111 := xpM5PzMasterX111101111011.child true
private def xpM5PzMasterX11110111101110 := xpM5PzMasterX1111011110111.child false
private def xpM5PzMasterX11110111101111 := xpM5PzMasterX1111011110111.child true
private def xpM5PzMasterX111101111011110 := xpM5PzMasterX11110111101111.child false
private def xpM5PzMasterX111101111011111 := xpM5PzMasterX11110111101111.child true
private theorem pM5PzMasterX11110111101111 : Done 16 5 xpM5PzMasterX11110111101111 :=
  Done.join (x := xpM5PzMasterX11110111101111) (by decide +kernel) checkJobM5PB13 checkJobM5PB14
private theorem pM5PzMasterX1111011110111 : Done 16 5 xpM5PzMasterX1111011110111 :=
  Done.join (x := xpM5PzMasterX1111011110111) (by decide +kernel) checkJobM5PB12 pM5PzMasterX11110111101111
private theorem pM5PzMasterX111101111011 : Done 16 5 xpM5PzMasterX111101111011 :=
  Done.join (x := xpM5PzMasterX111101111011) (by decide +kernel) checkJobM5PB11 pM5PzMasterX1111011110111
private theorem pM5PzMasterX11110111101 : Done 16 5 xpM5PzMasterX11110111101 :=
  Done.join (x := xpM5PzMasterX11110111101) (by decide +kernel) pM5PzMasterX111101111010 pM5PzMasterX111101111011
private theorem pM5PzMasterX1111011110 : Done 16 5 xpM5PzMasterX1111011110 :=
  Done.join (x := xpM5PzMasterX1111011110) (by decide +kernel) checkJobM5PB10 pM5PzMasterX11110111101
private def xpM5PzMasterX1111011111 := xpM5PzMasterX111101111.child true
private theorem pM5PzMasterX111101111 : Done 16 5 xpM5PzMasterX111101111 :=
  Done.join (x := xpM5PzMasterX111101111) (by decide +kernel) pM5PzMasterX1111011110 checkJobM5PB15
private theorem pM5PzMasterX11110111 : Done 16 5 xpM5PzMasterX11110111 :=
  Done.join (x := xpM5PzMasterX11110111) (by decide +kernel) checkJobM5PB9 pM5PzMasterX111101111
private theorem pM5PzMasterX1111011 : Done 16 5 xpM5PzMasterX1111011 :=
  Done.join (x := xpM5PzMasterX1111011) (by decide +kernel) checkJobM5PB8 pM5PzMasterX11110111
private theorem pM5PzMasterX111101 : Done 16 5 xpM5PzMasterX111101 :=
  Done.join (x := xpM5PzMasterX111101) (by decide +kernel) checkJobM5PB7 pM5PzMasterX1111011
private theorem pM5PzMasterX11110 : Done 16 5 xpM5PzMasterX11110 :=
  Done.join (x := xpM5PzMasterX11110) (by decide +kernel) checkJobM5PB6 pM5PzMasterX111101
private def xpM5PzMasterX11111 := xpM5PzMasterX1111.child true
private theorem pM5PzMasterX1111 : Done 16 5 xpM5PzMasterX1111 :=
  Done.join (x := xpM5PzMasterX1111) (by decide +kernel) pM5PzMasterX11110 checkJobM5PB16
private theorem pM5PzMasterX111 : Done 16 5 xpM5PzMasterX111 :=
  Done.join (x := xpM5PzMasterX111) (by decide +kernel) checkJobM5PB5 pM5PzMasterX1111
private theorem pM5PzMasterX11 : Done 16 5 xpM5PzMasterX11 :=
  Done.join (x := xpM5PzMasterX11) (by decide +kernel) checkJobM5PB4 pM5PzMasterX111
private theorem pM5PzMasterX1 : Done 16 5 xcheckJobM5P1 :=
  Done.join (x := xcheckJobM5P1) (by decide +kernel) checkJobM5PB3 pM5PzMasterX11
theorem checkJobM5P : Done 16 5 (Job.root (roots true) 5 true ordinary1) :=
  Done.join (x := (Job.root (roots true) 5 true ordinary1)) (by decide +kernel) pM5PzMasterX0 pM5PzMasterX1

#print axioms FivePairs.ChartData.checkJobM5P
end FivePairs.ChartData
