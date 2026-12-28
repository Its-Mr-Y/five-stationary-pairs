module

public import JobsP1NG0
public import JobsP1NG1
public import JobsP1NG2
public import JobsP1NG3
public import JobsP1NG4
public import JobsP1NG5
public import JobsP1NG6
public import JobsP1NG7
public import JobsP1NG8
public import JobsP1NG9
public import JobsP1NG10
public import JobsP1NG11

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP1N0 := (Job.root (roots false) 1 false ordinary0).child false
private def xpP1NzMasterX00 := xcheckJobP1N0.child false
private def xpP1NzMasterX000 := xpP1NzMasterX00.child false
private def xpP1NzMasterX0000 := xpP1NzMasterX000.child false
private def xpP1NzMasterX00000 := xpP1NzMasterX0000.child false
private def xpP1NzMasterX000000 := xpP1NzMasterX00000.child false
private def xpP1NzMasterX0000000 := xpP1NzMasterX000000.child false
private def xpP1NzMasterX0000001 := xpP1NzMasterX000000.child true
private def xpP1NzMasterX00000010 := xpP1NzMasterX0000001.child false
private def xpP1NzMasterX000000100 := xpP1NzMasterX00000010.child false
private def xpP1NzMasterX0000001000 := xpP1NzMasterX000000100.child false
private def xpP1NzMasterX0000001001 := xpP1NzMasterX000000100.child true
private theorem pP1NzMasterX000000100 : Done 16 1 xpP1NzMasterX000000100 :=
  Done.join (x := xpP1NzMasterX000000100) (by decide +kernel) checkJobP1NB1 checkJobP1NB2
private def xpP1NzMasterX000000101 := xpP1NzMasterX00000010.child true
private theorem pP1NzMasterX000000101 : Done 16 1 xpP1NzMasterX000000101 := ⟨by decide +kernel⟩
private theorem pP1NzMasterX00000010 : Done 16 1 xpP1NzMasterX00000010 :=
  Done.join (x := xpP1NzMasterX00000010) (by decide +kernel) pP1NzMasterX000000100 pP1NzMasterX000000101
private def xpP1NzMasterX00000011 := xpP1NzMasterX0000001.child true
private theorem pP1NzMasterX0000001 : Done 16 1 xpP1NzMasterX0000001 :=
  Done.join (x := xpP1NzMasterX0000001) (by decide +kernel) pP1NzMasterX00000010 checkJobP1NB3
private theorem pP1NzMasterX000000 : Done 16 1 xpP1NzMasterX000000 :=
  Done.join (x := xpP1NzMasterX000000) (by decide +kernel) checkJobP1NB0 pP1NzMasterX0000001
private def xpP1NzMasterX000001 := xpP1NzMasterX00000.child true
private theorem pP1NzMasterX000001 : Done 16 1 xpP1NzMasterX000001 := ⟨by decide +kernel⟩
private theorem pP1NzMasterX00000 : Done 16 1 xpP1NzMasterX00000 :=
  Done.join (x := xpP1NzMasterX00000) (by decide +kernel) pP1NzMasterX000000 pP1NzMasterX000001
private def xpP1NzMasterX00001 := xpP1NzMasterX0000.child true
private theorem pP1NzMasterX0000 : Done 16 1 xpP1NzMasterX0000 :=
  Done.join (x := xpP1NzMasterX0000) (by decide +kernel) pP1NzMasterX00000 checkJobP1NB4
private def xpP1NzMasterX0001 := xpP1NzMasterX000.child true
private theorem pP1NzMasterX000 : Done 16 1 xpP1NzMasterX000 :=
  Done.join (x := xpP1NzMasterX000) (by decide +kernel) pP1NzMasterX0000 checkJobP1NB5
private def xpP1NzMasterX001 := xpP1NzMasterX00.child true
private def xpP1NzMasterX0010 := xpP1NzMasterX001.child false
private def xpP1NzMasterX00100 := xpP1NzMasterX0010.child false
private def xpP1NzMasterX00101 := xpP1NzMasterX0010.child true
private theorem pP1NzMasterX0010 : Done 16 1 xpP1NzMasterX0010 :=
  Done.join (x := xpP1NzMasterX0010) (by decide +kernel) checkJobP1NB6 checkJobP1NB7
private def xpP1NzMasterX0011 := xpP1NzMasterX001.child true
private theorem pP1NzMasterX0011 : Done 16 1 xpP1NzMasterX0011 := ⟨by decide +kernel⟩
private theorem pP1NzMasterX001 : Done 16 1 xpP1NzMasterX001 :=
  Done.join (x := xpP1NzMasterX001) (by decide +kernel) pP1NzMasterX0010 pP1NzMasterX0011
private theorem pP1NzMasterX00 : Done 16 1 xpP1NzMasterX00 :=
  Done.join (x := xpP1NzMasterX00) (by decide +kernel) pP1NzMasterX000 pP1NzMasterX001
private def xpP1NzMasterX01 := xcheckJobP1N0.child true
private def xpP1NzMasterX010 := xpP1NzMasterX01.child false
private def xpP1NzMasterX0100 := xpP1NzMasterX010.child false
private theorem pP1NzMasterX0100 : Done 16 1 xpP1NzMasterX0100 := ⟨by decide +kernel⟩
private def xpP1NzMasterX0101 := xpP1NzMasterX010.child true
private def xpP1NzMasterX01010 := xpP1NzMasterX0101.child false
private def xpP1NzMasterX010100 := xpP1NzMasterX01010.child false
private def xpP1NzMasterX010101 := xpP1NzMasterX01010.child true
private theorem pP1NzMasterX01010 : Done 16 1 xpP1NzMasterX01010 :=
  Done.join (x := xpP1NzMasterX01010) (by decide +kernel) checkJobP1NB8 checkJobP1NB9
private def xpP1NzMasterX01011 := xpP1NzMasterX0101.child true
private theorem pP1NzMasterX0101 : Done 16 1 xpP1NzMasterX0101 :=
  Done.join (x := xpP1NzMasterX0101) (by decide +kernel) pP1NzMasterX01010 checkJobP1NB10
private theorem pP1NzMasterX010 : Done 16 1 xpP1NzMasterX010 :=
  Done.join (x := xpP1NzMasterX010) (by decide +kernel) pP1NzMasterX0100 pP1NzMasterX0101
private def xpP1NzMasterX011 := xpP1NzMasterX01.child true
private theorem pP1NzMasterX01 : Done 16 1 xpP1NzMasterX01 :=
  Done.join (x := xpP1NzMasterX01) (by decide +kernel) pP1NzMasterX010 checkJobP1NB11
private theorem pP1NzMasterX0 : Done 16 1 xcheckJobP1N0 :=
  Done.join (x := xcheckJobP1N0) (by decide +kernel) pP1NzMasterX00 pP1NzMasterX01
private def xcheckJobP1N1 := (Job.root (roots false) 1 false ordinary0).child true
private def xpP1NzMasterX10 := xcheckJobP1N1.child false
private def xpP1NzMasterX11 := xcheckJobP1N1.child true
private def xpP1NzMasterX110 := xpP1NzMasterX11.child false
private def xpP1NzMasterX111 := xpP1NzMasterX11.child true
private def xpP1NzMasterX1110 := xpP1NzMasterX111.child false
private theorem pP1NzMasterX1110 : Done 16 1 xpP1NzMasterX1110 := ⟨by decide +kernel⟩
private def xpP1NzMasterX1111 := xpP1NzMasterX111.child true
private def xpP1NzMasterX11110 := xpP1NzMasterX1111.child false
private def xpP1NzMasterX11111 := xpP1NzMasterX1111.child true
private def xpP1NzMasterX111110 := xpP1NzMasterX11111.child false
private def xpP1NzMasterX111111 := xpP1NzMasterX11111.child true
private def xpP1NzMasterX1111110 := xpP1NzMasterX111111.child false
private def xpP1NzMasterX1111111 := xpP1NzMasterX111111.child true
private def xpP1NzMasterX11111110 := xpP1NzMasterX1111111.child false
private def xpP1NzMasterX11111111 := xpP1NzMasterX1111111.child true
private def xpP1NzMasterX111111110 := xpP1NzMasterX11111111.child false
private def xpP1NzMasterX111111111 := xpP1NzMasterX11111111.child true
private def xpP1NzMasterX1111111110 := xpP1NzMasterX111111111.child false
private def xpP1NzMasterX11111111100 := xpP1NzMasterX1111111110.child false
private def xpP1NzMasterX11111111101 := xpP1NzMasterX1111111110.child true
private def xpP1NzMasterX111111111010 := xpP1NzMasterX11111111101.child false
private def xpP1NzMasterX111111111011 := xpP1NzMasterX11111111101.child true
private def xpP1NzMasterX1111111110110 := xpP1NzMasterX111111111011.child false
private theorem pP1NzMasterX1111111110110 : Done 16 1 xpP1NzMasterX1111111110110 := ⟨by decide +kernel⟩
private def xpP1NzMasterX1111111110111 := xpP1NzMasterX111111111011.child true
private def xpP1NzMasterX11111111101110 := xpP1NzMasterX1111111110111.child false
private theorem pP1NzMasterX11111111101110 : Done 16 1 xpP1NzMasterX11111111101110 := ⟨by decide +kernel⟩
private def xpP1NzMasterX11111111101111 := xpP1NzMasterX1111111110111.child true
private def xpP1NzMasterX111111111011110 := xpP1NzMasterX11111111101111.child false
private theorem pP1NzMasterX111111111011110 : Done 16 1 xpP1NzMasterX111111111011110 := ⟨by decide +kernel⟩
private def xpP1NzMasterX111111111011111 := xpP1NzMasterX11111111101111.child true
private def xpP1NzMasterX1111111110111110 := xpP1NzMasterX111111111011111.child false
private def xpP1NzMasterX1111111110111111 := xpP1NzMasterX111111111011111.child true
private def xpP1NzMasterX11111111101111110 := xpP1NzMasterX1111111110111111.child false
private def xpP1NzMasterX11111111101111111 := xpP1NzMasterX1111111110111111.child true
private def xpP1NzMasterX111111111011111110 := xpP1NzMasterX11111111101111111.child false
private theorem pP1NzMasterX111111111011111110 : Done 16 1 xpP1NzMasterX111111111011111110 := ⟨by decide +kernel⟩
private def xpP1NzMasterX111111111011111111 := xpP1NzMasterX11111111101111111.child true
private def xpP1NzMasterX1111111110111111110 := xpP1NzMasterX111111111011111111.child false
private theorem pP1NzMasterX1111111110111111110 : Done 16 1 xpP1NzMasterX1111111110111111110 := ⟨by decide +kernel⟩
private def xpP1NzMasterX1111111110111111111 := xpP1NzMasterX111111111011111111.child true
private def xpP1NzMasterX11111111101111111110 := xpP1NzMasterX1111111110111111111.child false
private def xpP1NzMasterX11111111101111111111 := xpP1NzMasterX1111111110111111111.child true
private theorem pP1NzMasterX1111111110111111111 : Done 16 1 xpP1NzMasterX1111111110111111111 :=
  Done.join (x := xpP1NzMasterX1111111110111111111) (by decide +kernel) checkJobP1NB23 checkJobP1NB24
private theorem pP1NzMasterX111111111011111111 : Done 16 1 xpP1NzMasterX111111111011111111 :=
  Done.join (x := xpP1NzMasterX111111111011111111) (by decide +kernel) pP1NzMasterX1111111110111111110 pP1NzMasterX1111111110111111111
private theorem pP1NzMasterX11111111101111111 : Done 16 1 xpP1NzMasterX11111111101111111 :=
  Done.join (x := xpP1NzMasterX11111111101111111) (by decide +kernel) pP1NzMasterX111111111011111110 pP1NzMasterX111111111011111111
private theorem pP1NzMasterX1111111110111111 : Done 16 1 xpP1NzMasterX1111111110111111 :=
  Done.join (x := xpP1NzMasterX1111111110111111) (by decide +kernel) checkJobP1NB22 pP1NzMasterX11111111101111111
private theorem pP1NzMasterX111111111011111 : Done 16 1 xpP1NzMasterX111111111011111 :=
  Done.join (x := xpP1NzMasterX111111111011111) (by decide +kernel) checkJobP1NB21 pP1NzMasterX1111111110111111
private theorem pP1NzMasterX11111111101111 : Done 16 1 xpP1NzMasterX11111111101111 :=
  Done.join (x := xpP1NzMasterX11111111101111) (by decide +kernel) pP1NzMasterX111111111011110 pP1NzMasterX111111111011111
private theorem pP1NzMasterX1111111110111 : Done 16 1 xpP1NzMasterX1111111110111 :=
  Done.join (x := xpP1NzMasterX1111111110111) (by decide +kernel) pP1NzMasterX11111111101110 pP1NzMasterX11111111101111
private theorem pP1NzMasterX111111111011 : Done 16 1 xpP1NzMasterX111111111011 :=
  Done.join (x := xpP1NzMasterX111111111011) (by decide +kernel) pP1NzMasterX1111111110110 pP1NzMasterX1111111110111
private theorem pP1NzMasterX11111111101 : Done 16 1 xpP1NzMasterX11111111101 :=
  Done.join (x := xpP1NzMasterX11111111101) (by decide +kernel) checkJobP1NB20 pP1NzMasterX111111111011
private theorem pP1NzMasterX1111111110 : Done 16 1 xpP1NzMasterX1111111110 :=
  Done.join (x := xpP1NzMasterX1111111110) (by decide +kernel) checkJobP1NB19 pP1NzMasterX11111111101
private def xpP1NzMasterX1111111111 := xpP1NzMasterX111111111.child true
private def xpP1NzMasterX11111111110 := xpP1NzMasterX1111111111.child false
private def xpP1NzMasterX11111111111 := xpP1NzMasterX1111111111.child true
private def xpP1NzMasterX111111111110 := xpP1NzMasterX11111111111.child false
private def xpP1NzMasterX111111111111 := xpP1NzMasterX11111111111.child true
private def xpP1NzMasterX1111111111110 := xpP1NzMasterX111111111111.child false
private def xpP1NzMasterX1111111111111 := xpP1NzMasterX111111111111.child true
private def xpP1NzMasterX11111111111110 := xpP1NzMasterX1111111111111.child false
private theorem pP1NzMasterX11111111111110 : Done 16 1 xpP1NzMasterX11111111111110 := ⟨by decide +kernel⟩
private def xpP1NzMasterX11111111111111 := xpP1NzMasterX1111111111111.child true
private def xpP1NzMasterX111111111111110 := xpP1NzMasterX11111111111111.child false
private def xpP1NzMasterX1111111111111100 := xpP1NzMasterX111111111111110.child false
private def xpP1NzMasterX1111111111111101 := xpP1NzMasterX111111111111110.child true
private def xpP1NzMasterX11111111111111010 := xpP1NzMasterX1111111111111101.child false
private def xpP1NzMasterX11111111111111011 := xpP1NzMasterX1111111111111101.child true
private def xpP1NzMasterX111111111111110110 := xpP1NzMasterX11111111111111011.child false
private theorem pP1NzMasterX111111111111110110 : Done 16 1 xpP1NzMasterX111111111111110110 := ⟨by decide +kernel⟩
private def xpP1NzMasterX111111111111110111 := xpP1NzMasterX11111111111111011.child true
private def xpP1NzMasterX1111111111111101110 := xpP1NzMasterX111111111111110111.child false
private theorem pP1NzMasterX1111111111111101110 : Done 16 1 xpP1NzMasterX1111111111111101110 := ⟨by decide +kernel⟩
private def xpP1NzMasterX1111111111111101111 := xpP1NzMasterX111111111111110111.child true
private def xpP1NzMasterX11111111111111011110 := xpP1NzMasterX1111111111111101111.child false
private def xpP1NzMasterX11111111111111011111 := xpP1NzMasterX1111111111111101111.child true
private theorem pP1NzMasterX1111111111111101111 : Done 16 1 xpP1NzMasterX1111111111111101111 :=
  Done.join (x := xpP1NzMasterX1111111111111101111) (by decide +kernel) checkJobP1NB30 checkJobP1NB31
private theorem pP1NzMasterX111111111111110111 : Done 16 1 xpP1NzMasterX111111111111110111 :=
  Done.join (x := xpP1NzMasterX111111111111110111) (by decide +kernel) pP1NzMasterX1111111111111101110 pP1NzMasterX1111111111111101111
private theorem pP1NzMasterX11111111111111011 : Done 16 1 xpP1NzMasterX11111111111111011 :=
  Done.join (x := xpP1NzMasterX11111111111111011) (by decide +kernel) pP1NzMasterX111111111111110110 pP1NzMasterX111111111111110111
private theorem pP1NzMasterX1111111111111101 : Done 16 1 xpP1NzMasterX1111111111111101 :=
  Done.join (x := xpP1NzMasterX1111111111111101) (by decide +kernel) checkJobP1NB29 pP1NzMasterX11111111111111011
private theorem pP1NzMasterX111111111111110 : Done 16 1 xpP1NzMasterX111111111111110 :=
  Done.join (x := xpP1NzMasterX111111111111110) (by decide +kernel) checkJobP1NB28 pP1NzMasterX1111111111111101
private def xpP1NzMasterX111111111111111 := xpP1NzMasterX11111111111111.child true
private theorem pP1NzMasterX11111111111111 : Done 16 1 xpP1NzMasterX11111111111111 :=
  Done.join (x := xpP1NzMasterX11111111111111) (by decide +kernel) pP1NzMasterX111111111111110 checkJobP1NB32
private theorem pP1NzMasterX1111111111111 : Done 16 1 xpP1NzMasterX1111111111111 :=
  Done.join (x := xpP1NzMasterX1111111111111) (by decide +kernel) pP1NzMasterX11111111111110 pP1NzMasterX11111111111111
private theorem pP1NzMasterX111111111111 : Done 16 1 xpP1NzMasterX111111111111 :=
  Done.join (x := xpP1NzMasterX111111111111) (by decide +kernel) checkJobP1NB27 pP1NzMasterX1111111111111
private theorem pP1NzMasterX11111111111 : Done 16 1 xpP1NzMasterX11111111111 :=
  Done.join (x := xpP1NzMasterX11111111111) (by decide +kernel) checkJobP1NB26 pP1NzMasterX111111111111
private theorem pP1NzMasterX1111111111 : Done 16 1 xpP1NzMasterX1111111111 :=
  Done.join (x := xpP1NzMasterX1111111111) (by decide +kernel) checkJobP1NB25 pP1NzMasterX11111111111
private theorem pP1NzMasterX111111111 : Done 16 1 xpP1NzMasterX111111111 :=
  Done.join (x := xpP1NzMasterX111111111) (by decide +kernel) pP1NzMasterX1111111110 pP1NzMasterX1111111111
private theorem pP1NzMasterX11111111 : Done 16 1 xpP1NzMasterX11111111 :=
  Done.join (x := xpP1NzMasterX11111111) (by decide +kernel) checkJobP1NB18 pP1NzMasterX111111111
private theorem pP1NzMasterX1111111 : Done 16 1 xpP1NzMasterX1111111 :=
  Done.join (x := xpP1NzMasterX1111111) (by decide +kernel) checkJobP1NB17 pP1NzMasterX11111111
private theorem pP1NzMasterX111111 : Done 16 1 xpP1NzMasterX111111 :=
  Done.join (x := xpP1NzMasterX111111) (by decide +kernel) checkJobP1NB16 pP1NzMasterX1111111
private theorem pP1NzMasterX11111 : Done 16 1 xpP1NzMasterX11111 :=
  Done.join (x := xpP1NzMasterX11111) (by decide +kernel) checkJobP1NB15 pP1NzMasterX111111
private theorem pP1NzMasterX1111 : Done 16 1 xpP1NzMasterX1111 :=
  Done.join (x := xpP1NzMasterX1111) (by decide +kernel) checkJobP1NB14 pP1NzMasterX11111
private theorem pP1NzMasterX111 : Done 16 1 xpP1NzMasterX111 :=
  Done.join (x := xpP1NzMasterX111) (by decide +kernel) pP1NzMasterX1110 pP1NzMasterX1111
private theorem pP1NzMasterX11 : Done 16 1 xpP1NzMasterX11 :=
  Done.join (x := xpP1NzMasterX11) (by decide +kernel) checkJobP1NB13 pP1NzMasterX111
private theorem pP1NzMasterX1 : Done 16 1 xcheckJobP1N1 :=
  Done.join (x := xcheckJobP1N1) (by decide +kernel) checkJobP1NB12 pP1NzMasterX11
theorem checkJobP1N : Done 16 1 (Job.root (roots false) 1 false ordinary0) :=
  Done.join (x := (Job.root (roots false) 1 false ordinary0)) (by decide +kernel) pP1NzMasterX0 pP1NzMasterX1

#print axioms FivePairs.ChartData.checkJobP1N
end FivePairs.ChartData
