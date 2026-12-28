module

public import JobsM5NG0
public import JobsM5NG1
public import JobsM5NG2
public import JobsM5NG3

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobM5N0 := (Job.root (roots true) 5 false ordinary1).child false
private def xpM5NzMasterX00 := xcheckJobM5N0.child false
private def xpM5NzMasterX000 := xpM5NzMasterX00.child false
private def xpM5NzMasterX001 := xpM5NzMasterX00.child true
private theorem pM5NzMasterX00 : Done 16 5 xpM5NzMasterX00 :=
  Done.join (x := xpM5NzMasterX00) (by decide +kernel) checkJobM5NB0 checkJobM5NB1
private def xpM5NzMasterX01 := xcheckJobM5N0.child true
private theorem pM5NzMasterX0 : Done 16 5 xcheckJobM5N0 :=
  Done.join (x := xcheckJobM5N0) (by decide +kernel) pM5NzMasterX00 checkJobM5NB2
private def xcheckJobM5N1 := (Job.root (roots true) 5 false ordinary1).child true
private def xpM5NzMasterX10 := xcheckJobM5N1.child false
private def xpM5NzMasterX11 := xcheckJobM5N1.child true
private def xpM5NzMasterX110 := xpM5NzMasterX11.child false
private def xpM5NzMasterX111 := xpM5NzMasterX11.child true
private def xpM5NzMasterX1110 := xpM5NzMasterX111.child false
private def xpM5NzMasterX1111 := xpM5NzMasterX111.child true
private def xpM5NzMasterX11110 := xpM5NzMasterX1111.child false
private def xpM5NzMasterX111100 := xpM5NzMasterX11110.child false
private def xpM5NzMasterX111101 := xpM5NzMasterX11110.child true
private def xpM5NzMasterX1111010 := xpM5NzMasterX111101.child false
private def xpM5NzMasterX1111011 := xpM5NzMasterX111101.child true
private def xpM5NzMasterX11110110 := xpM5NzMasterX1111011.child false
private def xpM5NzMasterX11110111 := xpM5NzMasterX1111011.child true
private def xpM5NzMasterX111101110 := xpM5NzMasterX11110111.child false
private def xpM5NzMasterX111101111 := xpM5NzMasterX11110111.child true
private def xpM5NzMasterX1111011110 := xpM5NzMasterX111101111.child false
private def xpM5NzMasterX11110111100 := xpM5NzMasterX1111011110.child false
private def xpM5NzMasterX11110111101 := xpM5NzMasterX1111011110.child true
private def xpM5NzMasterX111101111010 := xpM5NzMasterX11110111101.child false
private theorem pM5NzMasterX111101111010 : Done 16 5 xpM5NzMasterX111101111010 := ⟨by decide +kernel⟩
private def xpM5NzMasterX111101111011 := xpM5NzMasterX11110111101.child true
private def xpM5NzMasterX1111011110110 := xpM5NzMasterX111101111011.child false
private def xpM5NzMasterX1111011110111 := xpM5NzMasterX111101111011.child true
private def xpM5NzMasterX11110111101110 := xpM5NzMasterX1111011110111.child false
private def xpM5NzMasterX11110111101111 := xpM5NzMasterX1111011110111.child true
private def xpM5NzMasterX111101111011110 := xpM5NzMasterX11110111101111.child false
private def xpM5NzMasterX111101111011111 := xpM5NzMasterX11110111101111.child true
private theorem pM5NzMasterX11110111101111 : Done 16 5 xpM5NzMasterX11110111101111 :=
  Done.join (x := xpM5NzMasterX11110111101111) (by decide +kernel) checkJobM5NB13 checkJobM5NB14
private theorem pM5NzMasterX1111011110111 : Done 16 5 xpM5NzMasterX1111011110111 :=
  Done.join (x := xpM5NzMasterX1111011110111) (by decide +kernel) checkJobM5NB12 pM5NzMasterX11110111101111
private theorem pM5NzMasterX111101111011 : Done 16 5 xpM5NzMasterX111101111011 :=
  Done.join (x := xpM5NzMasterX111101111011) (by decide +kernel) checkJobM5NB11 pM5NzMasterX1111011110111
private theorem pM5NzMasterX11110111101 : Done 16 5 xpM5NzMasterX11110111101 :=
  Done.join (x := xpM5NzMasterX11110111101) (by decide +kernel) pM5NzMasterX111101111010 pM5NzMasterX111101111011
private theorem pM5NzMasterX1111011110 : Done 16 5 xpM5NzMasterX1111011110 :=
  Done.join (x := xpM5NzMasterX1111011110) (by decide +kernel) checkJobM5NB10 pM5NzMasterX11110111101
private def xpM5NzMasterX1111011111 := xpM5NzMasterX111101111.child true
private theorem pM5NzMasterX111101111 : Done 16 5 xpM5NzMasterX111101111 :=
  Done.join (x := xpM5NzMasterX111101111) (by decide +kernel) pM5NzMasterX1111011110 checkJobM5NB15
private theorem pM5NzMasterX11110111 : Done 16 5 xpM5NzMasterX11110111 :=
  Done.join (x := xpM5NzMasterX11110111) (by decide +kernel) checkJobM5NB9 pM5NzMasterX111101111
private theorem pM5NzMasterX1111011 : Done 16 5 xpM5NzMasterX1111011 :=
  Done.join (x := xpM5NzMasterX1111011) (by decide +kernel) checkJobM5NB8 pM5NzMasterX11110111
private theorem pM5NzMasterX111101 : Done 16 5 xpM5NzMasterX111101 :=
  Done.join (x := xpM5NzMasterX111101) (by decide +kernel) checkJobM5NB7 pM5NzMasterX1111011
private theorem pM5NzMasterX11110 : Done 16 5 xpM5NzMasterX11110 :=
  Done.join (x := xpM5NzMasterX11110) (by decide +kernel) checkJobM5NB6 pM5NzMasterX111101
private def xpM5NzMasterX11111 := xpM5NzMasterX1111.child true
private theorem pM5NzMasterX1111 : Done 16 5 xpM5NzMasterX1111 :=
  Done.join (x := xpM5NzMasterX1111) (by decide +kernel) pM5NzMasterX11110 checkJobM5NB16
private theorem pM5NzMasterX111 : Done 16 5 xpM5NzMasterX111 :=
  Done.join (x := xpM5NzMasterX111) (by decide +kernel) checkJobM5NB5 pM5NzMasterX1111
private theorem pM5NzMasterX11 : Done 16 5 xpM5NzMasterX11 :=
  Done.join (x := xpM5NzMasterX11) (by decide +kernel) checkJobM5NB4 pM5NzMasterX111
private theorem pM5NzMasterX1 : Done 16 5 xcheckJobM5N1 :=
  Done.join (x := xcheckJobM5N1) (by decide +kernel) checkJobM5NB3 pM5NzMasterX11
theorem checkJobM5N : Done 16 5 (Job.root (roots true) 5 false ordinary1) :=
  Done.join (x := (Job.root (roots true) 5 false ordinary1)) (by decide +kernel) pM5NzMasterX0 pM5NzMasterX1

#print axioms FivePairs.ChartData.checkJobM5N
end FivePairs.ChartData
