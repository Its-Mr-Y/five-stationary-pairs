module

public import JobsP2PG0
public import JobsP2PG1
public import JobsP2PG2
public import JobsP2PG3
public import JobsP2PG4
public import JobsP2PG5
public import JobsP2PG6
public import JobsP2PG7
public import JobsP2PG8
public import JobsP2PG9
public import JobsP2PG10
public import JobsP2PG11
public import JobsP2PG12
public import JobsP2PG13
public import JobsP2PG14

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 25000000
set_option maxRecDepth 32768
set_option Elab.async false

private def xcheckJobP2P0 := (Job.root (roots false) 2 true ordinary0).child false
private def xpP2PzMasterX00 := xcheckJobP2P0.child false
private def xpP2PzMasterX000 := xpP2PzMasterX00.child false
private def xpP2PzMasterX0000 := xpP2PzMasterX000.child false
private def xpP2PzMasterX00000 := xpP2PzMasterX0000.child false
private def xpP2PzMasterX000000 := xpP2PzMasterX00000.child false
private def xpP2PzMasterX0000000 := xpP2PzMasterX000000.child false
private def xpP2PzMasterX0000001 := xpP2PzMasterX000000.child true
private def xpP2PzMasterX00000010 := xpP2PzMasterX0000001.child false
private def xpP2PzMasterX000000100 := xpP2PzMasterX00000010.child false
private def xpP2PzMasterX0000001000 := xpP2PzMasterX000000100.child false
private def xpP2PzMasterX0000001001 := xpP2PzMasterX000000100.child true
private def xpP2PzMasterX00000010010 := xpP2PzMasterX0000001001.child false
private def xpP2PzMasterX000000100100 := xpP2PzMasterX00000010010.child false
private def xpP2PzMasterX000000100101 := xpP2PzMasterX00000010010.child true
private theorem pP2PzMasterX00000010010 : Done 16 2 xpP2PzMasterX00000010010 :=
  Done.join (x := xpP2PzMasterX00000010010) (by decide +kernel) checkJobP2PB2 checkJobP2PB3
private def xpP2PzMasterX00000010011 := xpP2PzMasterX0000001001.child true
private theorem pP2PzMasterX0000001001 : Done 16 2 xpP2PzMasterX0000001001 :=
  Done.join (x := xpP2PzMasterX0000001001) (by decide +kernel) pP2PzMasterX00000010010 checkJobP2PB4
private theorem pP2PzMasterX000000100 : Done 16 2 xpP2PzMasterX000000100 :=
  Done.join (x := xpP2PzMasterX000000100) (by decide +kernel) checkJobP2PB1 pP2PzMasterX0000001001
private def xpP2PzMasterX000000101 := xpP2PzMasterX00000010.child true
private def xpP2PzMasterX0000001010 := xpP2PzMasterX000000101.child false
private def xpP2PzMasterX00000010100 := xpP2PzMasterX0000001010.child false
private def xpP2PzMasterX00000010101 := xpP2PzMasterX0000001010.child true
private theorem pP2PzMasterX0000001010 : Done 16 2 xpP2PzMasterX0000001010 :=
  Done.join (x := xpP2PzMasterX0000001010) (by decide +kernel) checkJobP2PB5 checkJobP2PB6
private def xpP2PzMasterX0000001011 := xpP2PzMasterX000000101.child true
private theorem pP2PzMasterX000000101 : Done 16 2 xpP2PzMasterX000000101 :=
  Done.join (x := xpP2PzMasterX000000101) (by decide +kernel) pP2PzMasterX0000001010 checkJobP2PB7
private theorem pP2PzMasterX00000010 : Done 16 2 xpP2PzMasterX00000010 :=
  Done.join (x := xpP2PzMasterX00000010) (by decide +kernel) pP2PzMasterX000000100 pP2PzMasterX000000101
private def xpP2PzMasterX00000011 := xpP2PzMasterX0000001.child true
private theorem pP2PzMasterX0000001 : Done 16 2 xpP2PzMasterX0000001 :=
  Done.join (x := xpP2PzMasterX0000001) (by decide +kernel) pP2PzMasterX00000010 checkJobP2PB8
private theorem pP2PzMasterX000000 : Done 16 2 xpP2PzMasterX000000 :=
  Done.join (x := xpP2PzMasterX000000) (by decide +kernel) checkJobP2PB0 pP2PzMasterX0000001
private def xpP2PzMasterX000001 := xpP2PzMasterX00000.child true
private theorem pP2PzMasterX00000 : Done 16 2 xpP2PzMasterX00000 :=
  Done.join (x := xpP2PzMasterX00000) (by decide +kernel) pP2PzMasterX000000 checkJobP2PB9
private def xpP2PzMasterX00001 := xpP2PzMasterX0000.child true
private theorem pP2PzMasterX0000 : Done 16 2 xpP2PzMasterX0000 :=
  Done.join (x := xpP2PzMasterX0000) (by decide +kernel) pP2PzMasterX00000 checkJobP2PB10
private def xpP2PzMasterX0001 := xpP2PzMasterX000.child true
private theorem pP2PzMasterX000 : Done 16 2 xpP2PzMasterX000 :=
  Done.join (x := xpP2PzMasterX000) (by decide +kernel) pP2PzMasterX0000 checkJobP2PB11
private def xpP2PzMasterX001 := xpP2PzMasterX00.child true
private def xpP2PzMasterX0010 := xpP2PzMasterX001.child false
private def xpP2PzMasterX00100 := xpP2PzMasterX0010.child false
private def xpP2PzMasterX001000 := xpP2PzMasterX00100.child false
private def xpP2PzMasterX0010000 := xpP2PzMasterX001000.child false
private def xpP2PzMasterX0010001 := xpP2PzMasterX001000.child true
private def xpP2PzMasterX00100010 := xpP2PzMasterX0010001.child false
private def xpP2PzMasterX001000100 := xpP2PzMasterX00100010.child false
private def xpP2PzMasterX001000101 := xpP2PzMasterX00100010.child true
private theorem pP2PzMasterX00100010 : Done 16 2 xpP2PzMasterX00100010 :=
  Done.join (x := xpP2PzMasterX00100010) (by decide +kernel) checkJobP2PB13 checkJobP2PB14
private def xpP2PzMasterX00100011 := xpP2PzMasterX0010001.child true
private theorem pP2PzMasterX0010001 : Done 16 2 xpP2PzMasterX0010001 :=
  Done.join (x := xpP2PzMasterX0010001) (by decide +kernel) pP2PzMasterX00100010 checkJobP2PB15
private theorem pP2PzMasterX001000 : Done 16 2 xpP2PzMasterX001000 :=
  Done.join (x := xpP2PzMasterX001000) (by decide +kernel) checkJobP2PB12 pP2PzMasterX0010001
private def xpP2PzMasterX001001 := xpP2PzMasterX00100.child true
private def xpP2PzMasterX0010010 := xpP2PzMasterX001001.child false
private def xpP2PzMasterX00100100 := xpP2PzMasterX0010010.child false
private def xpP2PzMasterX00100101 := xpP2PzMasterX0010010.child true
private theorem pP2PzMasterX0010010 : Done 16 2 xpP2PzMasterX0010010 :=
  Done.join (x := xpP2PzMasterX0010010) (by decide +kernel) checkJobP2PB16 checkJobP2PB17
private def xpP2PzMasterX0010011 := xpP2PzMasterX001001.child true
private theorem pP2PzMasterX001001 : Done 16 2 xpP2PzMasterX001001 :=
  Done.join (x := xpP2PzMasterX001001) (by decide +kernel) pP2PzMasterX0010010 checkJobP2PB18
private theorem pP2PzMasterX00100 : Done 16 2 xpP2PzMasterX00100 :=
  Done.join (x := xpP2PzMasterX00100) (by decide +kernel) pP2PzMasterX001000 pP2PzMasterX001001
private def xpP2PzMasterX00101 := xpP2PzMasterX0010.child true
private theorem pP2PzMasterX0010 : Done 16 2 xpP2PzMasterX0010 :=
  Done.join (x := xpP2PzMasterX0010) (by decide +kernel) pP2PzMasterX00100 checkJobP2PB19
private def xpP2PzMasterX0011 := xpP2PzMasterX001.child true
private theorem pP2PzMasterX0011 : Done 16 2 xpP2PzMasterX0011 := ⟨by decide +kernel⟩
private theorem pP2PzMasterX001 : Done 16 2 xpP2PzMasterX001 :=
  Done.join (x := xpP2PzMasterX001) (by decide +kernel) pP2PzMasterX0010 pP2PzMasterX0011
private theorem pP2PzMasterX00 : Done 16 2 xpP2PzMasterX00 :=
  Done.join (x := xpP2PzMasterX00) (by decide +kernel) pP2PzMasterX000 pP2PzMasterX001
private def xpP2PzMasterX01 := xcheckJobP2P0.child true
private def xpP2PzMasterX010 := xpP2PzMasterX01.child false
private def xpP2PzMasterX0100 := xpP2PzMasterX010.child false
private def xpP2PzMasterX0101 := xpP2PzMasterX010.child true
private def xpP2PzMasterX01010 := xpP2PzMasterX0101.child false
private def xpP2PzMasterX010100 := xpP2PzMasterX01010.child false
private def xpP2PzMasterX010101 := xpP2PzMasterX01010.child true
private theorem pP2PzMasterX01010 : Done 16 2 xpP2PzMasterX01010 :=
  Done.join (x := xpP2PzMasterX01010) (by decide +kernel) checkJobP2PB21 checkJobP2PB22
private def xpP2PzMasterX01011 := xpP2PzMasterX0101.child true
private theorem pP2PzMasterX0101 : Done 16 2 xpP2PzMasterX0101 :=
  Done.join (x := xpP2PzMasterX0101) (by decide +kernel) pP2PzMasterX01010 checkJobP2PB23
private theorem pP2PzMasterX010 : Done 16 2 xpP2PzMasterX010 :=
  Done.join (x := xpP2PzMasterX010) (by decide +kernel) checkJobP2PB20 pP2PzMasterX0101
private def xpP2PzMasterX011 := xpP2PzMasterX01.child true
private theorem pP2PzMasterX01 : Done 16 2 xpP2PzMasterX01 :=
  Done.join (x := xpP2PzMasterX01) (by decide +kernel) pP2PzMasterX010 checkJobP2PB24
private theorem pP2PzMasterX0 : Done 16 2 xcheckJobP2P0 :=
  Done.join (x := xcheckJobP2P0) (by decide +kernel) pP2PzMasterX00 pP2PzMasterX01
private def xcheckJobP2P1 := (Job.root (roots false) 2 true ordinary0).child true
private def xpP2PzMasterX10 := xcheckJobP2P1.child false
private def xpP2PzMasterX11 := xcheckJobP2P1.child true
private def xpP2PzMasterX110 := xpP2PzMasterX11.child false
private def xpP2PzMasterX111 := xpP2PzMasterX11.child true
private def xpP2PzMasterX1110 := xpP2PzMasterX111.child false
private def xpP2PzMasterX1111 := xpP2PzMasterX111.child true
private def xpP2PzMasterX11110 := xpP2PzMasterX1111.child false
private def xpP2PzMasterX111100 := xpP2PzMasterX11110.child false
private def xpP2PzMasterX111101 := xpP2PzMasterX11110.child true
private def xpP2PzMasterX1111010 := xpP2PzMasterX111101.child false
private def xpP2PzMasterX1111011 := xpP2PzMasterX111101.child true
private def xpP2PzMasterX11110110 := xpP2PzMasterX1111011.child false
private def xpP2PzMasterX11110111 := xpP2PzMasterX1111011.child true
private def xpP2PzMasterX111101110 := xpP2PzMasterX11110111.child false
private def xpP2PzMasterX111101111 := xpP2PzMasterX11110111.child true
private def xpP2PzMasterX1111011110 := xpP2PzMasterX111101111.child false
private def xpP2PzMasterX11110111100 := xpP2PzMasterX1111011110.child false
private def xpP2PzMasterX11110111101 := xpP2PzMasterX1111011110.child true
private def xpP2PzMasterX111101111010 := xpP2PzMasterX11110111101.child false
private def xpP2PzMasterX111101111011 := xpP2PzMasterX11110111101.child true
private def xpP2PzMasterX1111011110110 := xpP2PzMasterX111101111011.child false
private def xpP2PzMasterX1111011110111 := xpP2PzMasterX111101111011.child true
private def xpP2PzMasterX11110111101110 := xpP2PzMasterX1111011110111.child false
private theorem pP2PzMasterX11110111101110 : Done 16 2 xpP2PzMasterX11110111101110 := ⟨by decide +kernel⟩
private def xpP2PzMasterX11110111101111 := xpP2PzMasterX1111011110111.child true
private def xpP2PzMasterX111101111011110 := xpP2PzMasterX11110111101111.child false
private def xpP2PzMasterX111101111011111 := xpP2PzMasterX11110111101111.child true
private theorem pP2PzMasterX11110111101111 : Done 16 2 xpP2PzMasterX11110111101111 :=
  Done.join (x := xpP2PzMasterX11110111101111) (by decide +kernel) checkJobP2PB35 checkJobP2PB36
private theorem pP2PzMasterX1111011110111 : Done 16 2 xpP2PzMasterX1111011110111 :=
  Done.join (x := xpP2PzMasterX1111011110111) (by decide +kernel) pP2PzMasterX11110111101110 pP2PzMasterX11110111101111
private theorem pP2PzMasterX111101111011 : Done 16 2 xpP2PzMasterX111101111011 :=
  Done.join (x := xpP2PzMasterX111101111011) (by decide +kernel) checkJobP2PB34 pP2PzMasterX1111011110111
private theorem pP2PzMasterX11110111101 : Done 16 2 xpP2PzMasterX11110111101 :=
  Done.join (x := xpP2PzMasterX11110111101) (by decide +kernel) checkJobP2PB33 pP2PzMasterX111101111011
private theorem pP2PzMasterX1111011110 : Done 16 2 xpP2PzMasterX1111011110 :=
  Done.join (x := xpP2PzMasterX1111011110) (by decide +kernel) checkJobP2PB32 pP2PzMasterX11110111101
private def xpP2PzMasterX1111011111 := xpP2PzMasterX111101111.child true
private def xpP2PzMasterX11110111110 := xpP2PzMasterX1111011111.child false
private def xpP2PzMasterX11110111111 := xpP2PzMasterX1111011111.child true
private def xpP2PzMasterX111101111110 := xpP2PzMasterX11110111111.child false
private def xpP2PzMasterX111101111111 := xpP2PzMasterX11110111111.child true
private def xpP2PzMasterX1111011111110 := xpP2PzMasterX111101111111.child false
private def xpP2PzMasterX1111011111111 := xpP2PzMasterX111101111111.child true
private def xpP2PzMasterX11110111111110 := xpP2PzMasterX1111011111111.child false
private def xpP2PzMasterX11110111111111 := xpP2PzMasterX1111011111111.child true
private def xpP2PzMasterX111101111111110 := xpP2PzMasterX11110111111111.child false
private def xpP2PzMasterX111101111111111 := xpP2PzMasterX11110111111111.child true
private theorem pP2PzMasterX11110111111111 : Done 16 2 xpP2PzMasterX11110111111111 :=
  Done.join (x := xpP2PzMasterX11110111111111) (by decide +kernel) checkJobP2PB41 checkJobP2PB42
private theorem pP2PzMasterX1111011111111 : Done 16 2 xpP2PzMasterX1111011111111 :=
  Done.join (x := xpP2PzMasterX1111011111111) (by decide +kernel) checkJobP2PB40 pP2PzMasterX11110111111111
private theorem pP2PzMasterX111101111111 : Done 16 2 xpP2PzMasterX111101111111 :=
  Done.join (x := xpP2PzMasterX111101111111) (by decide +kernel) checkJobP2PB39 pP2PzMasterX1111011111111
private theorem pP2PzMasterX11110111111 : Done 16 2 xpP2PzMasterX11110111111 :=
  Done.join (x := xpP2PzMasterX11110111111) (by decide +kernel) checkJobP2PB38 pP2PzMasterX111101111111
private theorem pP2PzMasterX1111011111 : Done 16 2 xpP2PzMasterX1111011111 :=
  Done.join (x := xpP2PzMasterX1111011111) (by decide +kernel) checkJobP2PB37 pP2PzMasterX11110111111
private theorem pP2PzMasterX111101111 : Done 16 2 xpP2PzMasterX111101111 :=
  Done.join (x := xpP2PzMasterX111101111) (by decide +kernel) pP2PzMasterX1111011110 pP2PzMasterX1111011111
private theorem pP2PzMasterX11110111 : Done 16 2 xpP2PzMasterX11110111 :=
  Done.join (x := xpP2PzMasterX11110111) (by decide +kernel) checkJobP2PB31 pP2PzMasterX111101111
private theorem pP2PzMasterX1111011 : Done 16 2 xpP2PzMasterX1111011 :=
  Done.join (x := xpP2PzMasterX1111011) (by decide +kernel) checkJobP2PB30 pP2PzMasterX11110111
private theorem pP2PzMasterX111101 : Done 16 2 xpP2PzMasterX111101 :=
  Done.join (x := xpP2PzMasterX111101) (by decide +kernel) checkJobP2PB29 pP2PzMasterX1111011
private theorem pP2PzMasterX11110 : Done 16 2 xpP2PzMasterX11110 :=
  Done.join (x := xpP2PzMasterX11110) (by decide +kernel) checkJobP2PB28 pP2PzMasterX111101
private def xpP2PzMasterX11111 := xpP2PzMasterX1111.child true
private theorem pP2PzMasterX1111 : Done 16 2 xpP2PzMasterX1111 :=
  Done.join (x := xpP2PzMasterX1111) (by decide +kernel) pP2PzMasterX11110 checkJobP2PB43
private theorem pP2PzMasterX111 : Done 16 2 xpP2PzMasterX111 :=
  Done.join (x := xpP2PzMasterX111) (by decide +kernel) checkJobP2PB27 pP2PzMasterX1111
private theorem pP2PzMasterX11 : Done 16 2 xpP2PzMasterX11 :=
  Done.join (x := xpP2PzMasterX11) (by decide +kernel) checkJobP2PB26 pP2PzMasterX111
private theorem pP2PzMasterX1 : Done 16 2 xcheckJobP2P1 :=
  Done.join (x := xcheckJobP2P1) (by decide +kernel) checkJobP2PB25 pP2PzMasterX11
theorem checkJobP2P : Done 16 2 (Job.root (roots false) 2 true ordinary0) :=
  Done.join (x := (Job.root (roots false) 2 true ordinary0)) (by decide +kernel) pP2PzMasterX0 pP2PzMasterX1

#print axioms FivePairs.ChartData.checkJobP2P
end FivePairs.ChartData
