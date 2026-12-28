module

public import JobsM1NG0
public import JobsM1NG1
public import JobsM1NG2
public import JobsM1NG3
public import JobsM1NG4
public import JobsM1NG5
public import JobsM1NG6
public import JobsM1NG7
public import JobsM1NG8
public import JobsM1NG9
public import JobsM1NG10
public import JobsM1NG11
public import JobsM1NG12

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobM1N0 := (Job.root (roots true) 1 false ordinary1).child false
private def xpM1NzMasterX00 := xcheckJobM1N0.child false
private def xpM1NzMasterX000 := xpM1NzMasterX00.child false
private def xpM1NzMasterX0000 := xpM1NzMasterX000.child false
private def xpM1NzMasterX00000 := xpM1NzMasterX0000.child false
private def xpM1NzMasterX000000 := xpM1NzMasterX00000.child false
private def xpM1NzMasterX0000000 := xpM1NzMasterX000000.child false
private def xpM1NzMasterX0000001 := xpM1NzMasterX000000.child true
private def xpM1NzMasterX00000010 := xpM1NzMasterX0000001.child false
private def xpM1NzMasterX000000100 := xpM1NzMasterX00000010.child false
private def xpM1NzMasterX0000001000 := xpM1NzMasterX000000100.child false
private def xpM1NzMasterX00000010000 := xpM1NzMasterX0000001000.child false
private def xpM1NzMasterX00000010001 := xpM1NzMasterX0000001000.child true
private theorem pM1NzMasterX0000001000 : Done 16 1 xpM1NzMasterX0000001000 :=
  Done.join (x := xpM1NzMasterX0000001000) (by decide +kernel) checkJobM1NB1 checkJobM1NB2
private def xpM1NzMasterX0000001001 := xpM1NzMasterX000000100.child true
private theorem pM1NzMasterX000000100 : Done 16 1 xpM1NzMasterX000000100 :=
  Done.join (x := xpM1NzMasterX000000100) (by decide +kernel) pM1NzMasterX0000001000 checkJobM1NB3
private def xpM1NzMasterX000000101 := xpM1NzMasterX00000010.child true
private theorem pM1NzMasterX00000010 : Done 16 1 xpM1NzMasterX00000010 :=
  Done.join (x := xpM1NzMasterX00000010) (by decide +kernel) pM1NzMasterX000000100 checkJobM1NB4
private def xpM1NzMasterX00000011 := xpM1NzMasterX0000001.child true
private theorem pM1NzMasterX0000001 : Done 16 1 xpM1NzMasterX0000001 :=
  Done.join (x := xpM1NzMasterX0000001) (by decide +kernel) pM1NzMasterX00000010 checkJobM1NB5
private theorem pM1NzMasterX000000 : Done 16 1 xpM1NzMasterX000000 :=
  Done.join (x := xpM1NzMasterX000000) (by decide +kernel) checkJobM1NB0 pM1NzMasterX0000001
private def xpM1NzMasterX000001 := xpM1NzMasterX00000.child true
private theorem pM1NzMasterX000001 : Done 16 1 xpM1NzMasterX000001 := ⟨by decide +kernel⟩
private theorem pM1NzMasterX00000 : Done 16 1 xpM1NzMasterX00000 :=
  Done.join (x := xpM1NzMasterX00000) (by decide +kernel) pM1NzMasterX000000 pM1NzMasterX000001
private def xpM1NzMasterX00001 := xpM1NzMasterX0000.child true
private theorem pM1NzMasterX0000 : Done 16 1 xpM1NzMasterX0000 :=
  Done.join (x := xpM1NzMasterX0000) (by decide +kernel) pM1NzMasterX00000 checkJobM1NB6
private def xpM1NzMasterX0001 := xpM1NzMasterX000.child true
private theorem pM1NzMasterX0001 : Done 16 1 xpM1NzMasterX0001 := ⟨by decide +kernel⟩
private theorem pM1NzMasterX000 : Done 16 1 xpM1NzMasterX000 :=
  Done.join (x := xpM1NzMasterX000) (by decide +kernel) pM1NzMasterX0000 pM1NzMasterX0001
private def xpM1NzMasterX001 := xpM1NzMasterX00.child true
private def xpM1NzMasterX0010 := xpM1NzMasterX001.child false
private def xpM1NzMasterX00100 := xpM1NzMasterX0010.child false
private def xpM1NzMasterX001000 := xpM1NzMasterX00100.child false
private def xpM1NzMasterX0010000 := xpM1NzMasterX001000.child false
private def xpM1NzMasterX0010001 := xpM1NzMasterX001000.child true
private theorem pM1NzMasterX001000 : Done 16 1 xpM1NzMasterX001000 :=
  Done.join (x := xpM1NzMasterX001000) (by decide +kernel) checkJobM1NB7 checkJobM1NB8
private def xpM1NzMasterX001001 := xpM1NzMasterX00100.child true
private theorem pM1NzMasterX00100 : Done 16 1 xpM1NzMasterX00100 :=
  Done.join (x := xpM1NzMasterX00100) (by decide +kernel) pM1NzMasterX001000 checkJobM1NB9
private def xpM1NzMasterX00101 := xpM1NzMasterX0010.child true
private def xpM1NzMasterX001010 := xpM1NzMasterX00101.child false
private def xpM1NzMasterX001011 := xpM1NzMasterX00101.child true
private theorem pM1NzMasterX00101 : Done 16 1 xpM1NzMasterX00101 :=
  Done.join (x := xpM1NzMasterX00101) (by decide +kernel) checkJobM1NB10 checkJobM1NB11
private theorem pM1NzMasterX0010 : Done 16 1 xpM1NzMasterX0010 :=
  Done.join (x := xpM1NzMasterX0010) (by decide +kernel) pM1NzMasterX00100 pM1NzMasterX00101
private def xpM1NzMasterX0011 := xpM1NzMasterX001.child true
private theorem pM1NzMasterX0011 : Done 16 1 xpM1NzMasterX0011 := ⟨by decide +kernel⟩
private theorem pM1NzMasterX001 : Done 16 1 xpM1NzMasterX001 :=
  Done.join (x := xpM1NzMasterX001) (by decide +kernel) pM1NzMasterX0010 pM1NzMasterX0011
private theorem pM1NzMasterX00 : Done 16 1 xpM1NzMasterX00 :=
  Done.join (x := xpM1NzMasterX00) (by decide +kernel) pM1NzMasterX000 pM1NzMasterX001
private def xpM1NzMasterX01 := xcheckJobM1N0.child true
private def xpM1NzMasterX010 := xpM1NzMasterX01.child false
private def xpM1NzMasterX0100 := xpM1NzMasterX010.child false
private def xpM1NzMasterX0101 := xpM1NzMasterX010.child true
private def xpM1NzMasterX01010 := xpM1NzMasterX0101.child false
private def xpM1NzMasterX01011 := xpM1NzMasterX0101.child true
private theorem pM1NzMasterX0101 : Done 16 1 xpM1NzMasterX0101 :=
  Done.join (x := xpM1NzMasterX0101) (by decide +kernel) checkJobM1NB13 checkJobM1NB14
private theorem pM1NzMasterX010 : Done 16 1 xpM1NzMasterX010 :=
  Done.join (x := xpM1NzMasterX010) (by decide +kernel) checkJobM1NB12 pM1NzMasterX0101
private def xpM1NzMasterX011 := xpM1NzMasterX01.child true
private theorem pM1NzMasterX01 : Done 16 1 xpM1NzMasterX01 :=
  Done.join (x := xpM1NzMasterX01) (by decide +kernel) pM1NzMasterX010 checkJobM1NB15
private theorem pM1NzMasterX0 : Done 16 1 xcheckJobM1N0 :=
  Done.join (x := xcheckJobM1N0) (by decide +kernel) pM1NzMasterX00 pM1NzMasterX01
private def xcheckJobM1N1 := (Job.root (roots true) 1 false ordinary1).child true
private def xpM1NzMasterX10 := xcheckJobM1N1.child false
private def xpM1NzMasterX11 := xcheckJobM1N1.child true
private def xpM1NzMasterX110 := xpM1NzMasterX11.child false
private def xpM1NzMasterX111 := xpM1NzMasterX11.child true
private def xpM1NzMasterX1110 := xpM1NzMasterX111.child false
private def xpM1NzMasterX1111 := xpM1NzMasterX111.child true
private def xpM1NzMasterX11110 := xpM1NzMasterX1111.child false
private def xpM1NzMasterX11111 := xpM1NzMasterX1111.child true
private def xpM1NzMasterX111110 := xpM1NzMasterX11111.child false
private def xpM1NzMasterX111111 := xpM1NzMasterX11111.child true
private def xpM1NzMasterX1111110 := xpM1NzMasterX111111.child false
private theorem pM1NzMasterX1111110 : Done 16 1 xpM1NzMasterX1111110 := ⟨by decide +kernel⟩
private def xpM1NzMasterX1111111 := xpM1NzMasterX111111.child true
private def xpM1NzMasterX11111110 := xpM1NzMasterX1111111.child false
private def xpM1NzMasterX11111111 := xpM1NzMasterX1111111.child true
private def xpM1NzMasterX111111110 := xpM1NzMasterX11111111.child false
private theorem pM1NzMasterX111111110 : Done 16 1 xpM1NzMasterX111111110 := ⟨by decide +kernel⟩
private def xpM1NzMasterX111111111 := xpM1NzMasterX11111111.child true
private def xpM1NzMasterX1111111110 := xpM1NzMasterX111111111.child false
private def xpM1NzMasterX1111111111 := xpM1NzMasterX111111111.child true
private def xpM1NzMasterX11111111110 := xpM1NzMasterX1111111111.child false
private def xpM1NzMasterX11111111111 := xpM1NzMasterX1111111111.child true
private def xpM1NzMasterX111111111110 := xpM1NzMasterX11111111111.child false
private theorem pM1NzMasterX111111111110 : Done 16 1 xpM1NzMasterX111111111110 := ⟨by decide +kernel⟩
private def xpM1NzMasterX111111111111 := xpM1NzMasterX11111111111.child true
private def xpM1NzMasterX1111111111110 := xpM1NzMasterX111111111111.child false
private def xpM1NzMasterX1111111111111 := xpM1NzMasterX111111111111.child true
private def xpM1NzMasterX11111111111110 := xpM1NzMasterX1111111111111.child false
private theorem pM1NzMasterX11111111111110 : Done 16 1 xpM1NzMasterX11111111111110 := ⟨by decide +kernel⟩
private def xpM1NzMasterX11111111111111 := xpM1NzMasterX1111111111111.child true
private def xpM1NzMasterX111111111111110 := xpM1NzMasterX11111111111111.child false
private def xpM1NzMasterX111111111111111 := xpM1NzMasterX11111111111111.child true
private theorem pM1NzMasterX11111111111111 : Done 16 1 xpM1NzMasterX11111111111111 :=
  Done.join (x := xpM1NzMasterX11111111111111) (by decide +kernel) checkJobM1NB25 checkJobM1NB26
private theorem pM1NzMasterX1111111111111 : Done 16 1 xpM1NzMasterX1111111111111 :=
  Done.join (x := xpM1NzMasterX1111111111111) (by decide +kernel) pM1NzMasterX11111111111110 pM1NzMasterX11111111111111
private theorem pM1NzMasterX111111111111 : Done 16 1 xpM1NzMasterX111111111111 :=
  Done.join (x := xpM1NzMasterX111111111111) (by decide +kernel) checkJobM1NB24 pM1NzMasterX1111111111111
private theorem pM1NzMasterX11111111111 : Done 16 1 xpM1NzMasterX11111111111 :=
  Done.join (x := xpM1NzMasterX11111111111) (by decide +kernel) pM1NzMasterX111111111110 pM1NzMasterX111111111111
private theorem pM1NzMasterX1111111111 : Done 16 1 xpM1NzMasterX1111111111 :=
  Done.join (x := xpM1NzMasterX1111111111) (by decide +kernel) checkJobM1NB23 pM1NzMasterX11111111111
private theorem pM1NzMasterX111111111 : Done 16 1 xpM1NzMasterX111111111 :=
  Done.join (x := xpM1NzMasterX111111111) (by decide +kernel) checkJobM1NB22 pM1NzMasterX1111111111
private theorem pM1NzMasterX11111111 : Done 16 1 xpM1NzMasterX11111111 :=
  Done.join (x := xpM1NzMasterX11111111) (by decide +kernel) pM1NzMasterX111111110 pM1NzMasterX111111111
private theorem pM1NzMasterX1111111 : Done 16 1 xpM1NzMasterX1111111 :=
  Done.join (x := xpM1NzMasterX1111111) (by decide +kernel) checkJobM1NB21 pM1NzMasterX11111111
private theorem pM1NzMasterX111111 : Done 16 1 xpM1NzMasterX111111 :=
  Done.join (x := xpM1NzMasterX111111) (by decide +kernel) pM1NzMasterX1111110 pM1NzMasterX1111111
private theorem pM1NzMasterX11111 : Done 16 1 xpM1NzMasterX11111 :=
  Done.join (x := xpM1NzMasterX11111) (by decide +kernel) checkJobM1NB20 pM1NzMasterX111111
private theorem pM1NzMasterX1111 : Done 16 1 xpM1NzMasterX1111 :=
  Done.join (x := xpM1NzMasterX1111) (by decide +kernel) checkJobM1NB19 pM1NzMasterX11111
private theorem pM1NzMasterX111 : Done 16 1 xpM1NzMasterX111 :=
  Done.join (x := xpM1NzMasterX111) (by decide +kernel) checkJobM1NB18 pM1NzMasterX1111
private theorem pM1NzMasterX11 : Done 16 1 xpM1NzMasterX11 :=
  Done.join (x := xpM1NzMasterX11) (by decide +kernel) checkJobM1NB17 pM1NzMasterX111
private theorem pM1NzMasterX1 : Done 16 1 xcheckJobM1N1 :=
  Done.join (x := xcheckJobM1N1) (by decide +kernel) checkJobM1NB16 pM1NzMasterX11
theorem checkJobM1N : Done 16 1 (Job.root (roots true) 1 false ordinary1) :=
  Done.join (x := (Job.root (roots true) 1 false ordinary1)) (by decide +kernel) pM1NzMasterX0 pM1NzMasterX1

#print axioms FivePairs.ChartData.checkJobM1N
end FivePairs.ChartData
