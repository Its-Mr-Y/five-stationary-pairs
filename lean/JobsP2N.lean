module

public import JobsP2NG0
public import JobsP2NG1
public import JobsP2NG2
public import JobsP2NG3
public import JobsP2NG4
public import JobsP2NG5
public import JobsP2NG6
public import JobsP2NG7
public import JobsP2NG8
public import JobsP2NG9
public import JobsP2NG10
public import JobsP2NG11
public import JobsP2NG12
public import JobsP2NG13
public import JobsP2NG14

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP2N0 := (Job.root (roots false) 2 false ordinary0).child false
private def xpP2NzMasterX00 := xcheckJobP2N0.child false
private def xpP2NzMasterX000 := xpP2NzMasterX00.child false
private def xpP2NzMasterX0000 := xpP2NzMasterX000.child false
private def xpP2NzMasterX00000 := xpP2NzMasterX0000.child false
private def xpP2NzMasterX000000 := xpP2NzMasterX00000.child false
private def xpP2NzMasterX0000000 := xpP2NzMasterX000000.child false
private def xpP2NzMasterX0000001 := xpP2NzMasterX000000.child true
private def xpP2NzMasterX00000010 := xpP2NzMasterX0000001.child false
private def xpP2NzMasterX000000100 := xpP2NzMasterX00000010.child false
private def xpP2NzMasterX0000001000 := xpP2NzMasterX000000100.child false
private def xpP2NzMasterX0000001001 := xpP2NzMasterX000000100.child true
private def xpP2NzMasterX00000010010 := xpP2NzMasterX0000001001.child false
private def xpP2NzMasterX000000100100 := xpP2NzMasterX00000010010.child false
private def xpP2NzMasterX000000100101 := xpP2NzMasterX00000010010.child true
private theorem pP2NzMasterX00000010010 : Done 16 2 xpP2NzMasterX00000010010 :=
  Done.join (x := xpP2NzMasterX00000010010) (by decide +kernel) checkJobP2NB2 checkJobP2NB3
private def xpP2NzMasterX00000010011 := xpP2NzMasterX0000001001.child true
private theorem pP2NzMasterX0000001001 : Done 16 2 xpP2NzMasterX0000001001 :=
  Done.join (x := xpP2NzMasterX0000001001) (by decide +kernel) pP2NzMasterX00000010010 checkJobP2NB4
private theorem pP2NzMasterX000000100 : Done 16 2 xpP2NzMasterX000000100 :=
  Done.join (x := xpP2NzMasterX000000100) (by decide +kernel) checkJobP2NB1 pP2NzMasterX0000001001
private def xpP2NzMasterX000000101 := xpP2NzMasterX00000010.child true
private def xpP2NzMasterX0000001010 := xpP2NzMasterX000000101.child false
private def xpP2NzMasterX00000010100 := xpP2NzMasterX0000001010.child false
private def xpP2NzMasterX00000010101 := xpP2NzMasterX0000001010.child true
private theorem pP2NzMasterX0000001010 : Done 16 2 xpP2NzMasterX0000001010 :=
  Done.join (x := xpP2NzMasterX0000001010) (by decide +kernel) checkJobP2NB5 checkJobP2NB6
private def xpP2NzMasterX0000001011 := xpP2NzMasterX000000101.child true
private theorem pP2NzMasterX000000101 : Done 16 2 xpP2NzMasterX000000101 :=
  Done.join (x := xpP2NzMasterX000000101) (by decide +kernel) pP2NzMasterX0000001010 checkJobP2NB7
private theorem pP2NzMasterX00000010 : Done 16 2 xpP2NzMasterX00000010 :=
  Done.join (x := xpP2NzMasterX00000010) (by decide +kernel) pP2NzMasterX000000100 pP2NzMasterX000000101
private def xpP2NzMasterX00000011 := xpP2NzMasterX0000001.child true
private theorem pP2NzMasterX0000001 : Done 16 2 xpP2NzMasterX0000001 :=
  Done.join (x := xpP2NzMasterX0000001) (by decide +kernel) pP2NzMasterX00000010 checkJobP2NB8
private theorem pP2NzMasterX000000 : Done 16 2 xpP2NzMasterX000000 :=
  Done.join (x := xpP2NzMasterX000000) (by decide +kernel) checkJobP2NB0 pP2NzMasterX0000001
private def xpP2NzMasterX000001 := xpP2NzMasterX00000.child true
private theorem pP2NzMasterX00000 : Done 16 2 xpP2NzMasterX00000 :=
  Done.join (x := xpP2NzMasterX00000) (by decide +kernel) pP2NzMasterX000000 checkJobP2NB9
private def xpP2NzMasterX00001 := xpP2NzMasterX0000.child true
private theorem pP2NzMasterX0000 : Done 16 2 xpP2NzMasterX0000 :=
  Done.join (x := xpP2NzMasterX0000) (by decide +kernel) pP2NzMasterX00000 checkJobP2NB10
private def xpP2NzMasterX0001 := xpP2NzMasterX000.child true
private theorem pP2NzMasterX000 : Done 16 2 xpP2NzMasterX000 :=
  Done.join (x := xpP2NzMasterX000) (by decide +kernel) pP2NzMasterX0000 checkJobP2NB11
private def xpP2NzMasterX001 := xpP2NzMasterX00.child true
private def xpP2NzMasterX0010 := xpP2NzMasterX001.child false
private def xpP2NzMasterX00100 := xpP2NzMasterX0010.child false
private def xpP2NzMasterX001000 := xpP2NzMasterX00100.child false
private def xpP2NzMasterX0010000 := xpP2NzMasterX001000.child false
private def xpP2NzMasterX0010001 := xpP2NzMasterX001000.child true
private def xpP2NzMasterX00100010 := xpP2NzMasterX0010001.child false
private def xpP2NzMasterX001000100 := xpP2NzMasterX00100010.child false
private def xpP2NzMasterX001000101 := xpP2NzMasterX00100010.child true
private theorem pP2NzMasterX00100010 : Done 16 2 xpP2NzMasterX00100010 :=
  Done.join (x := xpP2NzMasterX00100010) (by decide +kernel) checkJobP2NB13 checkJobP2NB14
private def xpP2NzMasterX00100011 := xpP2NzMasterX0010001.child true
private theorem pP2NzMasterX0010001 : Done 16 2 xpP2NzMasterX0010001 :=
  Done.join (x := xpP2NzMasterX0010001) (by decide +kernel) pP2NzMasterX00100010 checkJobP2NB15
private theorem pP2NzMasterX001000 : Done 16 2 xpP2NzMasterX001000 :=
  Done.join (x := xpP2NzMasterX001000) (by decide +kernel) checkJobP2NB12 pP2NzMasterX0010001
private def xpP2NzMasterX001001 := xpP2NzMasterX00100.child true
private def xpP2NzMasterX0010010 := xpP2NzMasterX001001.child false
private def xpP2NzMasterX00100100 := xpP2NzMasterX0010010.child false
private def xpP2NzMasterX00100101 := xpP2NzMasterX0010010.child true
private theorem pP2NzMasterX0010010 : Done 16 2 xpP2NzMasterX0010010 :=
  Done.join (x := xpP2NzMasterX0010010) (by decide +kernel) checkJobP2NB16 checkJobP2NB17
private def xpP2NzMasterX0010011 := xpP2NzMasterX001001.child true
private theorem pP2NzMasterX001001 : Done 16 2 xpP2NzMasterX001001 :=
  Done.join (x := xpP2NzMasterX001001) (by decide +kernel) pP2NzMasterX0010010 checkJobP2NB18
private theorem pP2NzMasterX00100 : Done 16 2 xpP2NzMasterX00100 :=
  Done.join (x := xpP2NzMasterX00100) (by decide +kernel) pP2NzMasterX001000 pP2NzMasterX001001
private def xpP2NzMasterX00101 := xpP2NzMasterX0010.child true
private theorem pP2NzMasterX0010 : Done 16 2 xpP2NzMasterX0010 :=
  Done.join (x := xpP2NzMasterX0010) (by decide +kernel) pP2NzMasterX00100 checkJobP2NB19
private def xpP2NzMasterX0011 := xpP2NzMasterX001.child true
private theorem pP2NzMasterX0011 : Done 16 2 xpP2NzMasterX0011 := ⟨by decide +kernel⟩
private theorem pP2NzMasterX001 : Done 16 2 xpP2NzMasterX001 :=
  Done.join (x := xpP2NzMasterX001) (by decide +kernel) pP2NzMasterX0010 pP2NzMasterX0011
private theorem pP2NzMasterX00 : Done 16 2 xpP2NzMasterX00 :=
  Done.join (x := xpP2NzMasterX00) (by decide +kernel) pP2NzMasterX000 pP2NzMasterX001
private def xpP2NzMasterX01 := xcheckJobP2N0.child true
private def xpP2NzMasterX010 := xpP2NzMasterX01.child false
private def xpP2NzMasterX0100 := xpP2NzMasterX010.child false
private def xpP2NzMasterX0101 := xpP2NzMasterX010.child true
private def xpP2NzMasterX01010 := xpP2NzMasterX0101.child false
private def xpP2NzMasterX010100 := xpP2NzMasterX01010.child false
private def xpP2NzMasterX010101 := xpP2NzMasterX01010.child true
private theorem pP2NzMasterX01010 : Done 16 2 xpP2NzMasterX01010 :=
  Done.join (x := xpP2NzMasterX01010) (by decide +kernel) checkJobP2NB21 checkJobP2NB22
private def xpP2NzMasterX01011 := xpP2NzMasterX0101.child true
private theorem pP2NzMasterX0101 : Done 16 2 xpP2NzMasterX0101 :=
  Done.join (x := xpP2NzMasterX0101) (by decide +kernel) pP2NzMasterX01010 checkJobP2NB23
private theorem pP2NzMasterX010 : Done 16 2 xpP2NzMasterX010 :=
  Done.join (x := xpP2NzMasterX010) (by decide +kernel) checkJobP2NB20 pP2NzMasterX0101
private def xpP2NzMasterX011 := xpP2NzMasterX01.child true
private theorem pP2NzMasterX01 : Done 16 2 xpP2NzMasterX01 :=
  Done.join (x := xpP2NzMasterX01) (by decide +kernel) pP2NzMasterX010 checkJobP2NB24
private theorem pP2NzMasterX0 : Done 16 2 xcheckJobP2N0 :=
  Done.join (x := xcheckJobP2N0) (by decide +kernel) pP2NzMasterX00 pP2NzMasterX01
private def xcheckJobP2N1 := (Job.root (roots false) 2 false ordinary0).child true
private def xpP2NzMasterX10 := xcheckJobP2N1.child false
private def xpP2NzMasterX11 := xcheckJobP2N1.child true
private def xpP2NzMasterX110 := xpP2NzMasterX11.child false
private def xpP2NzMasterX111 := xpP2NzMasterX11.child true
private def xpP2NzMasterX1110 := xpP2NzMasterX111.child false
private def xpP2NzMasterX1111 := xpP2NzMasterX111.child true
private def xpP2NzMasterX11110 := xpP2NzMasterX1111.child false
private def xpP2NzMasterX111100 := xpP2NzMasterX11110.child false
private def xpP2NzMasterX111101 := xpP2NzMasterX11110.child true
private def xpP2NzMasterX1111010 := xpP2NzMasterX111101.child false
private def xpP2NzMasterX1111011 := xpP2NzMasterX111101.child true
private def xpP2NzMasterX11110110 := xpP2NzMasterX1111011.child false
private def xpP2NzMasterX11110111 := xpP2NzMasterX1111011.child true
private def xpP2NzMasterX111101110 := xpP2NzMasterX11110111.child false
private def xpP2NzMasterX111101111 := xpP2NzMasterX11110111.child true
private def xpP2NzMasterX1111011110 := xpP2NzMasterX111101111.child false
private def xpP2NzMasterX11110111100 := xpP2NzMasterX1111011110.child false
private def xpP2NzMasterX11110111101 := xpP2NzMasterX1111011110.child true
private def xpP2NzMasterX111101111010 := xpP2NzMasterX11110111101.child false
private def xpP2NzMasterX111101111011 := xpP2NzMasterX11110111101.child true
private def xpP2NzMasterX1111011110110 := xpP2NzMasterX111101111011.child false
private def xpP2NzMasterX1111011110111 := xpP2NzMasterX111101111011.child true
private def xpP2NzMasterX11110111101110 := xpP2NzMasterX1111011110111.child false
private theorem pP2NzMasterX11110111101110 : Done 16 2 xpP2NzMasterX11110111101110 := ⟨by decide +kernel⟩
private def xpP2NzMasterX11110111101111 := xpP2NzMasterX1111011110111.child true
private def xpP2NzMasterX111101111011110 := xpP2NzMasterX11110111101111.child false
private def xpP2NzMasterX111101111011111 := xpP2NzMasterX11110111101111.child true
private theorem pP2NzMasterX11110111101111 : Done 16 2 xpP2NzMasterX11110111101111 :=
  Done.join (x := xpP2NzMasterX11110111101111) (by decide +kernel) checkJobP2NB35 checkJobP2NB36
private theorem pP2NzMasterX1111011110111 : Done 16 2 xpP2NzMasterX1111011110111 :=
  Done.join (x := xpP2NzMasterX1111011110111) (by decide +kernel) pP2NzMasterX11110111101110 pP2NzMasterX11110111101111
private theorem pP2NzMasterX111101111011 : Done 16 2 xpP2NzMasterX111101111011 :=
  Done.join (x := xpP2NzMasterX111101111011) (by decide +kernel) checkJobP2NB34 pP2NzMasterX1111011110111
private theorem pP2NzMasterX11110111101 : Done 16 2 xpP2NzMasterX11110111101 :=
  Done.join (x := xpP2NzMasterX11110111101) (by decide +kernel) checkJobP2NB33 pP2NzMasterX111101111011
private theorem pP2NzMasterX1111011110 : Done 16 2 xpP2NzMasterX1111011110 :=
  Done.join (x := xpP2NzMasterX1111011110) (by decide +kernel) checkJobP2NB32 pP2NzMasterX11110111101
private def xpP2NzMasterX1111011111 := xpP2NzMasterX111101111.child true
private def xpP2NzMasterX11110111110 := xpP2NzMasterX1111011111.child false
private def xpP2NzMasterX11110111111 := xpP2NzMasterX1111011111.child true
private def xpP2NzMasterX111101111110 := xpP2NzMasterX11110111111.child false
private def xpP2NzMasterX111101111111 := xpP2NzMasterX11110111111.child true
private def xpP2NzMasterX1111011111110 := xpP2NzMasterX111101111111.child false
private def xpP2NzMasterX1111011111111 := xpP2NzMasterX111101111111.child true
private def xpP2NzMasterX11110111111110 := xpP2NzMasterX1111011111111.child false
private def xpP2NzMasterX11110111111111 := xpP2NzMasterX1111011111111.child true
private def xpP2NzMasterX111101111111110 := xpP2NzMasterX11110111111111.child false
private def xpP2NzMasterX111101111111111 := xpP2NzMasterX11110111111111.child true
private theorem pP2NzMasterX11110111111111 : Done 16 2 xpP2NzMasterX11110111111111 :=
  Done.join (x := xpP2NzMasterX11110111111111) (by decide +kernel) checkJobP2NB41 checkJobP2NB42
private theorem pP2NzMasterX1111011111111 : Done 16 2 xpP2NzMasterX1111011111111 :=
  Done.join (x := xpP2NzMasterX1111011111111) (by decide +kernel) checkJobP2NB40 pP2NzMasterX11110111111111
private theorem pP2NzMasterX111101111111 : Done 16 2 xpP2NzMasterX111101111111 :=
  Done.join (x := xpP2NzMasterX111101111111) (by decide +kernel) checkJobP2NB39 pP2NzMasterX1111011111111
private theorem pP2NzMasterX11110111111 : Done 16 2 xpP2NzMasterX11110111111 :=
  Done.join (x := xpP2NzMasterX11110111111) (by decide +kernel) checkJobP2NB38 pP2NzMasterX111101111111
private theorem pP2NzMasterX1111011111 : Done 16 2 xpP2NzMasterX1111011111 :=
  Done.join (x := xpP2NzMasterX1111011111) (by decide +kernel) checkJobP2NB37 pP2NzMasterX11110111111
private theorem pP2NzMasterX111101111 : Done 16 2 xpP2NzMasterX111101111 :=
  Done.join (x := xpP2NzMasterX111101111) (by decide +kernel) pP2NzMasterX1111011110 pP2NzMasterX1111011111
private theorem pP2NzMasterX11110111 : Done 16 2 xpP2NzMasterX11110111 :=
  Done.join (x := xpP2NzMasterX11110111) (by decide +kernel) checkJobP2NB31 pP2NzMasterX111101111
private theorem pP2NzMasterX1111011 : Done 16 2 xpP2NzMasterX1111011 :=
  Done.join (x := xpP2NzMasterX1111011) (by decide +kernel) checkJobP2NB30 pP2NzMasterX11110111
private theorem pP2NzMasterX111101 : Done 16 2 xpP2NzMasterX111101 :=
  Done.join (x := xpP2NzMasterX111101) (by decide +kernel) checkJobP2NB29 pP2NzMasterX1111011
private theorem pP2NzMasterX11110 : Done 16 2 xpP2NzMasterX11110 :=
  Done.join (x := xpP2NzMasterX11110) (by decide +kernel) checkJobP2NB28 pP2NzMasterX111101
private def xpP2NzMasterX11111 := xpP2NzMasterX1111.child true
private theorem pP2NzMasterX1111 : Done 16 2 xpP2NzMasterX1111 :=
  Done.join (x := xpP2NzMasterX1111) (by decide +kernel) pP2NzMasterX11110 checkJobP2NB43
private theorem pP2NzMasterX111 : Done 16 2 xpP2NzMasterX111 :=
  Done.join (x := xpP2NzMasterX111) (by decide +kernel) checkJobP2NB27 pP2NzMasterX1111
private theorem pP2NzMasterX11 : Done 16 2 xpP2NzMasterX11 :=
  Done.join (x := xpP2NzMasterX11) (by decide +kernel) checkJobP2NB26 pP2NzMasterX111
private theorem pP2NzMasterX1 : Done 16 2 xcheckJobP2N1 :=
  Done.join (x := xcheckJobP2N1) (by decide +kernel) checkJobP2NB25 pP2NzMasterX11
theorem checkJobP2N : Done 16 2 (Job.root (roots false) 2 false ordinary0) :=
  Done.join (x := (Job.root (roots false) 2 false ordinary0)) (by decide +kernel) pP2NzMasterX0 pP2NzMasterX1

#print axioms FivePairs.ChartData.checkJobP2N
end FivePairs.ChartData
