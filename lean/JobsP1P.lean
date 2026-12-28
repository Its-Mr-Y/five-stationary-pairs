module

public import JobsP1PG0
public import JobsP1PG1
public import JobsP1PG2
public import JobsP1PG3
public import JobsP1PG4
public import JobsP1PG5
public import JobsP1PG6
public import JobsP1PG7
public import JobsP1PG8
public import JobsP1PG9
public import JobsP1PG10
public import JobsP1PG11

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP1P0 := (Job.root (roots false) 1 true ordinary0).child false
private def xpP1PzMasterX00 := xcheckJobP1P0.child false
private def xpP1PzMasterX000 := xpP1PzMasterX00.child false
private def xpP1PzMasterX0000 := xpP1PzMasterX000.child false
private def xpP1PzMasterX00000 := xpP1PzMasterX0000.child false
private def xpP1PzMasterX000000 := xpP1PzMasterX00000.child false
private def xpP1PzMasterX0000000 := xpP1PzMasterX000000.child false
private def xpP1PzMasterX0000001 := xpP1PzMasterX000000.child true
private def xpP1PzMasterX00000010 := xpP1PzMasterX0000001.child false
private def xpP1PzMasterX000000100 := xpP1PzMasterX00000010.child false
private def xpP1PzMasterX0000001000 := xpP1PzMasterX000000100.child false
private def xpP1PzMasterX0000001001 := xpP1PzMasterX000000100.child true
private theorem pP1PzMasterX000000100 : Done 16 1 xpP1PzMasterX000000100 :=
  Done.join (x := xpP1PzMasterX000000100) (by decide +kernel) checkJobP1PB1 checkJobP1PB2
private def xpP1PzMasterX000000101 := xpP1PzMasterX00000010.child true
private theorem pP1PzMasterX000000101 : Done 16 1 xpP1PzMasterX000000101 := ⟨by decide +kernel⟩
private theorem pP1PzMasterX00000010 : Done 16 1 xpP1PzMasterX00000010 :=
  Done.join (x := xpP1PzMasterX00000010) (by decide +kernel) pP1PzMasterX000000100 pP1PzMasterX000000101
private def xpP1PzMasterX00000011 := xpP1PzMasterX0000001.child true
private theorem pP1PzMasterX0000001 : Done 16 1 xpP1PzMasterX0000001 :=
  Done.join (x := xpP1PzMasterX0000001) (by decide +kernel) pP1PzMasterX00000010 checkJobP1PB3
private theorem pP1PzMasterX000000 : Done 16 1 xpP1PzMasterX000000 :=
  Done.join (x := xpP1PzMasterX000000) (by decide +kernel) checkJobP1PB0 pP1PzMasterX0000001
private def xpP1PzMasterX000001 := xpP1PzMasterX00000.child true
private theorem pP1PzMasterX000001 : Done 16 1 xpP1PzMasterX000001 := ⟨by decide +kernel⟩
private theorem pP1PzMasterX00000 : Done 16 1 xpP1PzMasterX00000 :=
  Done.join (x := xpP1PzMasterX00000) (by decide +kernel) pP1PzMasterX000000 pP1PzMasterX000001
private def xpP1PzMasterX00001 := xpP1PzMasterX0000.child true
private theorem pP1PzMasterX0000 : Done 16 1 xpP1PzMasterX0000 :=
  Done.join (x := xpP1PzMasterX0000) (by decide +kernel) pP1PzMasterX00000 checkJobP1PB4
private def xpP1PzMasterX0001 := xpP1PzMasterX000.child true
private theorem pP1PzMasterX000 : Done 16 1 xpP1PzMasterX000 :=
  Done.join (x := xpP1PzMasterX000) (by decide +kernel) pP1PzMasterX0000 checkJobP1PB5
private def xpP1PzMasterX001 := xpP1PzMasterX00.child true
private def xpP1PzMasterX0010 := xpP1PzMasterX001.child false
private def xpP1PzMasterX00100 := xpP1PzMasterX0010.child false
private def xpP1PzMasterX00101 := xpP1PzMasterX0010.child true
private theorem pP1PzMasterX0010 : Done 16 1 xpP1PzMasterX0010 :=
  Done.join (x := xpP1PzMasterX0010) (by decide +kernel) checkJobP1PB6 checkJobP1PB7
private def xpP1PzMasterX0011 := xpP1PzMasterX001.child true
private theorem pP1PzMasterX0011 : Done 16 1 xpP1PzMasterX0011 := ⟨by decide +kernel⟩
private theorem pP1PzMasterX001 : Done 16 1 xpP1PzMasterX001 :=
  Done.join (x := xpP1PzMasterX001) (by decide +kernel) pP1PzMasterX0010 pP1PzMasterX0011
private theorem pP1PzMasterX00 : Done 16 1 xpP1PzMasterX00 :=
  Done.join (x := xpP1PzMasterX00) (by decide +kernel) pP1PzMasterX000 pP1PzMasterX001
private def xpP1PzMasterX01 := xcheckJobP1P0.child true
private def xpP1PzMasterX010 := xpP1PzMasterX01.child false
private def xpP1PzMasterX0100 := xpP1PzMasterX010.child false
private theorem pP1PzMasterX0100 : Done 16 1 xpP1PzMasterX0100 := ⟨by decide +kernel⟩
private def xpP1PzMasterX0101 := xpP1PzMasterX010.child true
private def xpP1PzMasterX01010 := xpP1PzMasterX0101.child false
private def xpP1PzMasterX010100 := xpP1PzMasterX01010.child false
private def xpP1PzMasterX010101 := xpP1PzMasterX01010.child true
private theorem pP1PzMasterX01010 : Done 16 1 xpP1PzMasterX01010 :=
  Done.join (x := xpP1PzMasterX01010) (by decide +kernel) checkJobP1PB8 checkJobP1PB9
private def xpP1PzMasterX01011 := xpP1PzMasterX0101.child true
private theorem pP1PzMasterX0101 : Done 16 1 xpP1PzMasterX0101 :=
  Done.join (x := xpP1PzMasterX0101) (by decide +kernel) pP1PzMasterX01010 checkJobP1PB10
private theorem pP1PzMasterX010 : Done 16 1 xpP1PzMasterX010 :=
  Done.join (x := xpP1PzMasterX010) (by decide +kernel) pP1PzMasterX0100 pP1PzMasterX0101
private def xpP1PzMasterX011 := xpP1PzMasterX01.child true
private theorem pP1PzMasterX01 : Done 16 1 xpP1PzMasterX01 :=
  Done.join (x := xpP1PzMasterX01) (by decide +kernel) pP1PzMasterX010 checkJobP1PB11
private theorem pP1PzMasterX0 : Done 16 1 xcheckJobP1P0 :=
  Done.join (x := xcheckJobP1P0) (by decide +kernel) pP1PzMasterX00 pP1PzMasterX01
private def xcheckJobP1P1 := (Job.root (roots false) 1 true ordinary0).child true
private def xpP1PzMasterX10 := xcheckJobP1P1.child false
private def xpP1PzMasterX11 := xcheckJobP1P1.child true
private def xpP1PzMasterX110 := xpP1PzMasterX11.child false
private def xpP1PzMasterX111 := xpP1PzMasterX11.child true
private def xpP1PzMasterX1110 := xpP1PzMasterX111.child false
private theorem pP1PzMasterX1110 : Done 16 1 xpP1PzMasterX1110 := ⟨by decide +kernel⟩
private def xpP1PzMasterX1111 := xpP1PzMasterX111.child true
private def xpP1PzMasterX11110 := xpP1PzMasterX1111.child false
private def xpP1PzMasterX11111 := xpP1PzMasterX1111.child true
private def xpP1PzMasterX111110 := xpP1PzMasterX11111.child false
private def xpP1PzMasterX111111 := xpP1PzMasterX11111.child true
private def xpP1PzMasterX1111110 := xpP1PzMasterX111111.child false
private def xpP1PzMasterX1111111 := xpP1PzMasterX111111.child true
private def xpP1PzMasterX11111110 := xpP1PzMasterX1111111.child false
private def xpP1PzMasterX11111111 := xpP1PzMasterX1111111.child true
private def xpP1PzMasterX111111110 := xpP1PzMasterX11111111.child false
private def xpP1PzMasterX111111111 := xpP1PzMasterX11111111.child true
private def xpP1PzMasterX1111111110 := xpP1PzMasterX111111111.child false
private def xpP1PzMasterX11111111100 := xpP1PzMasterX1111111110.child false
private def xpP1PzMasterX11111111101 := xpP1PzMasterX1111111110.child true
private def xpP1PzMasterX111111111010 := xpP1PzMasterX11111111101.child false
private def xpP1PzMasterX111111111011 := xpP1PzMasterX11111111101.child true
private def xpP1PzMasterX1111111110110 := xpP1PzMasterX111111111011.child false
private theorem pP1PzMasterX1111111110110 : Done 16 1 xpP1PzMasterX1111111110110 := ⟨by decide +kernel⟩
private def xpP1PzMasterX1111111110111 := xpP1PzMasterX111111111011.child true
private def xpP1PzMasterX11111111101110 := xpP1PzMasterX1111111110111.child false
private theorem pP1PzMasterX11111111101110 : Done 16 1 xpP1PzMasterX11111111101110 := ⟨by decide +kernel⟩
private def xpP1PzMasterX11111111101111 := xpP1PzMasterX1111111110111.child true
private def xpP1PzMasterX111111111011110 := xpP1PzMasterX11111111101111.child false
private theorem pP1PzMasterX111111111011110 : Done 16 1 xpP1PzMasterX111111111011110 := ⟨by decide +kernel⟩
private def xpP1PzMasterX111111111011111 := xpP1PzMasterX11111111101111.child true
private def xpP1PzMasterX1111111110111110 := xpP1PzMasterX111111111011111.child false
private def xpP1PzMasterX1111111110111111 := xpP1PzMasterX111111111011111.child true
private def xpP1PzMasterX11111111101111110 := xpP1PzMasterX1111111110111111.child false
private def xpP1PzMasterX11111111101111111 := xpP1PzMasterX1111111110111111.child true
private def xpP1PzMasterX111111111011111110 := xpP1PzMasterX11111111101111111.child false
private theorem pP1PzMasterX111111111011111110 : Done 16 1 xpP1PzMasterX111111111011111110 := ⟨by decide +kernel⟩
private def xpP1PzMasterX111111111011111111 := xpP1PzMasterX11111111101111111.child true
private def xpP1PzMasterX1111111110111111110 := xpP1PzMasterX111111111011111111.child false
private theorem pP1PzMasterX1111111110111111110 : Done 16 1 xpP1PzMasterX1111111110111111110 := ⟨by decide +kernel⟩
private def xpP1PzMasterX1111111110111111111 := xpP1PzMasterX111111111011111111.child true
private def xpP1PzMasterX11111111101111111110 := xpP1PzMasterX1111111110111111111.child false
private def xpP1PzMasterX11111111101111111111 := xpP1PzMasterX1111111110111111111.child true
private theorem pP1PzMasterX1111111110111111111 : Done 16 1 xpP1PzMasterX1111111110111111111 :=
  Done.join (x := xpP1PzMasterX1111111110111111111) (by decide +kernel) checkJobP1PB23 checkJobP1PB24
private theorem pP1PzMasterX111111111011111111 : Done 16 1 xpP1PzMasterX111111111011111111 :=
  Done.join (x := xpP1PzMasterX111111111011111111) (by decide +kernel) pP1PzMasterX1111111110111111110 pP1PzMasterX1111111110111111111
private theorem pP1PzMasterX11111111101111111 : Done 16 1 xpP1PzMasterX11111111101111111 :=
  Done.join (x := xpP1PzMasterX11111111101111111) (by decide +kernel) pP1PzMasterX111111111011111110 pP1PzMasterX111111111011111111
private theorem pP1PzMasterX1111111110111111 : Done 16 1 xpP1PzMasterX1111111110111111 :=
  Done.join (x := xpP1PzMasterX1111111110111111) (by decide +kernel) checkJobP1PB22 pP1PzMasterX11111111101111111
private theorem pP1PzMasterX111111111011111 : Done 16 1 xpP1PzMasterX111111111011111 :=
  Done.join (x := xpP1PzMasterX111111111011111) (by decide +kernel) checkJobP1PB21 pP1PzMasterX1111111110111111
private theorem pP1PzMasterX11111111101111 : Done 16 1 xpP1PzMasterX11111111101111 :=
  Done.join (x := xpP1PzMasterX11111111101111) (by decide +kernel) pP1PzMasterX111111111011110 pP1PzMasterX111111111011111
private theorem pP1PzMasterX1111111110111 : Done 16 1 xpP1PzMasterX1111111110111 :=
  Done.join (x := xpP1PzMasterX1111111110111) (by decide +kernel) pP1PzMasterX11111111101110 pP1PzMasterX11111111101111
private theorem pP1PzMasterX111111111011 : Done 16 1 xpP1PzMasterX111111111011 :=
  Done.join (x := xpP1PzMasterX111111111011) (by decide +kernel) pP1PzMasterX1111111110110 pP1PzMasterX1111111110111
private theorem pP1PzMasterX11111111101 : Done 16 1 xpP1PzMasterX11111111101 :=
  Done.join (x := xpP1PzMasterX11111111101) (by decide +kernel) checkJobP1PB20 pP1PzMasterX111111111011
private theorem pP1PzMasterX1111111110 : Done 16 1 xpP1PzMasterX1111111110 :=
  Done.join (x := xpP1PzMasterX1111111110) (by decide +kernel) checkJobP1PB19 pP1PzMasterX11111111101
private def xpP1PzMasterX1111111111 := xpP1PzMasterX111111111.child true
private def xpP1PzMasterX11111111110 := xpP1PzMasterX1111111111.child false
private def xpP1PzMasterX11111111111 := xpP1PzMasterX1111111111.child true
private def xpP1PzMasterX111111111110 := xpP1PzMasterX11111111111.child false
private def xpP1PzMasterX111111111111 := xpP1PzMasterX11111111111.child true
private def xpP1PzMasterX1111111111110 := xpP1PzMasterX111111111111.child false
private def xpP1PzMasterX1111111111111 := xpP1PzMasterX111111111111.child true
private def xpP1PzMasterX11111111111110 := xpP1PzMasterX1111111111111.child false
private theorem pP1PzMasterX11111111111110 : Done 16 1 xpP1PzMasterX11111111111110 := ⟨by decide +kernel⟩
private def xpP1PzMasterX11111111111111 := xpP1PzMasterX1111111111111.child true
private def xpP1PzMasterX111111111111110 := xpP1PzMasterX11111111111111.child false
private def xpP1PzMasterX1111111111111100 := xpP1PzMasterX111111111111110.child false
private def xpP1PzMasterX1111111111111101 := xpP1PzMasterX111111111111110.child true
private def xpP1PzMasterX11111111111111010 := xpP1PzMasterX1111111111111101.child false
private def xpP1PzMasterX11111111111111011 := xpP1PzMasterX1111111111111101.child true
private def xpP1PzMasterX111111111111110110 := xpP1PzMasterX11111111111111011.child false
private theorem pP1PzMasterX111111111111110110 : Done 16 1 xpP1PzMasterX111111111111110110 := ⟨by decide +kernel⟩
private def xpP1PzMasterX111111111111110111 := xpP1PzMasterX11111111111111011.child true
private def xpP1PzMasterX1111111111111101110 := xpP1PzMasterX111111111111110111.child false
private theorem pP1PzMasterX1111111111111101110 : Done 16 1 xpP1PzMasterX1111111111111101110 := ⟨by decide +kernel⟩
private def xpP1PzMasterX1111111111111101111 := xpP1PzMasterX111111111111110111.child true
private def xpP1PzMasterX11111111111111011110 := xpP1PzMasterX1111111111111101111.child false
private def xpP1PzMasterX11111111111111011111 := xpP1PzMasterX1111111111111101111.child true
private theorem pP1PzMasterX1111111111111101111 : Done 16 1 xpP1PzMasterX1111111111111101111 :=
  Done.join (x := xpP1PzMasterX1111111111111101111) (by decide +kernel) checkJobP1PB30 checkJobP1PB31
private theorem pP1PzMasterX111111111111110111 : Done 16 1 xpP1PzMasterX111111111111110111 :=
  Done.join (x := xpP1PzMasterX111111111111110111) (by decide +kernel) pP1PzMasterX1111111111111101110 pP1PzMasterX1111111111111101111
private theorem pP1PzMasterX11111111111111011 : Done 16 1 xpP1PzMasterX11111111111111011 :=
  Done.join (x := xpP1PzMasterX11111111111111011) (by decide +kernel) pP1PzMasterX111111111111110110 pP1PzMasterX111111111111110111
private theorem pP1PzMasterX1111111111111101 : Done 16 1 xpP1PzMasterX1111111111111101 :=
  Done.join (x := xpP1PzMasterX1111111111111101) (by decide +kernel) checkJobP1PB29 pP1PzMasterX11111111111111011
private theorem pP1PzMasterX111111111111110 : Done 16 1 xpP1PzMasterX111111111111110 :=
  Done.join (x := xpP1PzMasterX111111111111110) (by decide +kernel) checkJobP1PB28 pP1PzMasterX1111111111111101
private def xpP1PzMasterX111111111111111 := xpP1PzMasterX11111111111111.child true
private theorem pP1PzMasterX11111111111111 : Done 16 1 xpP1PzMasterX11111111111111 :=
  Done.join (x := xpP1PzMasterX11111111111111) (by decide +kernel) pP1PzMasterX111111111111110 checkJobP1PB32
private theorem pP1PzMasterX1111111111111 : Done 16 1 xpP1PzMasterX1111111111111 :=
  Done.join (x := xpP1PzMasterX1111111111111) (by decide +kernel) pP1PzMasterX11111111111110 pP1PzMasterX11111111111111
private theorem pP1PzMasterX111111111111 : Done 16 1 xpP1PzMasterX111111111111 :=
  Done.join (x := xpP1PzMasterX111111111111) (by decide +kernel) checkJobP1PB27 pP1PzMasterX1111111111111
private theorem pP1PzMasterX11111111111 : Done 16 1 xpP1PzMasterX11111111111 :=
  Done.join (x := xpP1PzMasterX11111111111) (by decide +kernel) checkJobP1PB26 pP1PzMasterX111111111111
private theorem pP1PzMasterX1111111111 : Done 16 1 xpP1PzMasterX1111111111 :=
  Done.join (x := xpP1PzMasterX1111111111) (by decide +kernel) checkJobP1PB25 pP1PzMasterX11111111111
private theorem pP1PzMasterX111111111 : Done 16 1 xpP1PzMasterX111111111 :=
  Done.join (x := xpP1PzMasterX111111111) (by decide +kernel) pP1PzMasterX1111111110 pP1PzMasterX1111111111
private theorem pP1PzMasterX11111111 : Done 16 1 xpP1PzMasterX11111111 :=
  Done.join (x := xpP1PzMasterX11111111) (by decide +kernel) checkJobP1PB18 pP1PzMasterX111111111
private theorem pP1PzMasterX1111111 : Done 16 1 xpP1PzMasterX1111111 :=
  Done.join (x := xpP1PzMasterX1111111) (by decide +kernel) checkJobP1PB17 pP1PzMasterX11111111
private theorem pP1PzMasterX111111 : Done 16 1 xpP1PzMasterX111111 :=
  Done.join (x := xpP1PzMasterX111111) (by decide +kernel) checkJobP1PB16 pP1PzMasterX1111111
private theorem pP1PzMasterX11111 : Done 16 1 xpP1PzMasterX11111 :=
  Done.join (x := xpP1PzMasterX11111) (by decide +kernel) checkJobP1PB15 pP1PzMasterX111111
private theorem pP1PzMasterX1111 : Done 16 1 xpP1PzMasterX1111 :=
  Done.join (x := xpP1PzMasterX1111) (by decide +kernel) checkJobP1PB14 pP1PzMasterX11111
private theorem pP1PzMasterX111 : Done 16 1 xpP1PzMasterX111 :=
  Done.join (x := xpP1PzMasterX111) (by decide +kernel) pP1PzMasterX1110 pP1PzMasterX1111
private theorem pP1PzMasterX11 : Done 16 1 xpP1PzMasterX11 :=
  Done.join (x := xpP1PzMasterX11) (by decide +kernel) checkJobP1PB13 pP1PzMasterX111
private theorem pP1PzMasterX1 : Done 16 1 xcheckJobP1P1 :=
  Done.join (x := xcheckJobP1P1) (by decide +kernel) checkJobP1PB12 pP1PzMasterX11
theorem checkJobP1P : Done 16 1 (Job.root (roots false) 1 true ordinary0) :=
  Done.join (x := (Job.root (roots false) 1 true ordinary0)) (by decide +kernel) pP1PzMasterX0 pP1PzMasterX1

#print axioms FivePairs.ChartData.checkJobP1P
end FivePairs.ChartData
