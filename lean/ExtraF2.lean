module

public import ExtraF2B0
public import ExtraF2B1
public import ExtraF2B2
public import ExtraF2B3
public import ExtraF2B4
public import ExtraF2B5
public import ExtraF2B6
public import ExtraF2B7
public import ExtraF2B8
public import ExtraF2B9
public import ExtraF2B10
public import ExtraF2B11
public import ExtraF2B12
public import ExtraF2B13
public import ExtraF2B14
public import ExtraF2B15
public import ExtraF2B16
public import ExtraF2B17
public import ExtraF2B18
public import ExtraF2B19
public import ExtraF2B20
public import ExtraF2B21
public import ExtraF2B22
public import ExtraF2B23
public import ExtraF2B24
public import ExtraF2B25
public import ExtraF2B26
public import ExtraF2B27
public import ExtraF2B28
public import ExtraF2B29
public import ExtraF2B30
public import ExtraF2B31
public import ExtraF2B32
public import ExtraF2B33
public import ExtraF2B34
public import ExtraF2B35
public import ExtraF2B36
public import ExtraF2B37
public import ExtraF2B38
public import ExtraF2B39
public import ExtraF2B40
public import ExtraF2B41
public import ExtraF2B42
public import ExtraF2B43
public import ExtraF2B44
public import ExtraF2B45
public import ExtraF2B46
public import ExtraF2B47
public import ExtraF2B48
public import ExtraF2B49
public import ExtraF2B50
public import ExtraF2B51
public import ExtraF2B52
public import ExtraF2B53
public import ExtraF2B54
public import ExtraF2B55
public import ExtraF2B56
public import ExtraF2B57
public import ExtraF2B58
public import ExtraF2B59
public import ExtraF2B60
public import ExtraF2B61
public import ExtraF2B62
public import ExtraF2B63
public import ExtraF2B64
public import ExtraF2B65
public import ExtraF2B66
public import ExtraF2B67
public import ExtraF2B68
public import ExtraF2B69
public import ExtraF2B70
public import ExtraF2B71
public import ExtraF2B72
public import ExtraF2B73
public import ExtraF2B74
public import ExtraF2B75
public import ExtraF2B76
public import ExtraF2B77
public import ExtraF2B78
public import ExtraF2B79
public import ExtraF2B80
public import ExtraF2B81
public import ExtraF2B82
public import ExtraF2B83
public import ExtraF2B84
public import ExtraF2B85
public import ExtraF2B86
public import ExtraF2B87
public import ExtraF2B88
public import ExtraF2B89
public import ExtraF2B90
public import ExtraF2B91

@[expose] public section
namespace FivePairs.ExtraFaces
open Cover
set_option maxRecDepth 32768
set_option maxHeartbeats 40000000
set_option Elab.async false

private def uface2X := (Job.root corner2)
private def uface2X0 := uface2X.child false
private def uface2X00 := uface2X0.child false
private def uface2X000 := uface2X00.child false
private def uface2X0001 := uface2X000.child true
private def uface2X00010 := uface2X0001.child false
private theorem pface2X00010 : Done test (-1) uface2X00010 :=
  Done.join (x := uface2X00010) (by decide +kernel) ExtraF2B1 ExtraF2B2
private def uface2X00011 := uface2X0001.child true
private theorem pface2X00011 : Done test (-1) uface2X00011 :=
  Done.join (x := uface2X00011) (by decide +kernel) ExtraF2B3 ExtraF2B4
private theorem pface2X0001 : Done test (-1) uface2X0001 :=
  Done.join (x := uface2X0001) (by decide +kernel) pface2X00010 pface2X00011
private theorem pface2X000 : Done test (-1) uface2X000 :=
  Done.join (x := uface2X000) (by decide +kernel) ExtraF2B0 pface2X0001
private def uface2X001 := uface2X00.child true
private def uface2X0011 := uface2X001.child true
private def uface2X00110 := uface2X0011.child false
private def uface2X001100 := uface2X00110.child false
private def uface2X0011000 := uface2X001100.child false
private def uface2X00110001 := uface2X0011000.child true
private theorem pface2X00110001 : Done test (-1) uface2X00110001 :=
  Done.join (x := uface2X00110001) (by decide +kernel) ExtraF2B7 ExtraF2B8
private theorem pface2X0011000 : Done test (-1) uface2X0011000 :=
  Done.join (x := uface2X0011000) (by decide +kernel) ExtraF2B6 pface2X00110001
private theorem pface2X001100 : Done test (-1) uface2X001100 :=
  Done.join (x := uface2X001100) (by decide +kernel) pface2X0011000 ExtraF2B9
private def uface2X001101 := uface2X00110.child true
private theorem pface2X001101 : Done test (-1) uface2X001101 :=
  Done.join (x := uface2X001101) (by decide +kernel) ExtraF2B10 ExtraF2B11
private theorem pface2X00110 : Done test (-1) uface2X00110 :=
  Done.join (x := uface2X00110) (by decide +kernel) pface2X001100 pface2X001101
private def uface2X00111 := uface2X0011.child true
private def uface2X001110 := uface2X00111.child false
private def uface2X0011100 := uface2X001110.child false
private def uface2X00111001 := uface2X0011100.child true
private def uface2X001110010 := uface2X00111001.child false
private def uface2X0011100100 := uface2X001110010.child false
private theorem pface2X0011100100 : Done test (-1) uface2X0011100100 :=
  Done.join (x := uface2X0011100100) (by decide +kernel) ExtraF2B13 ExtraF2B14
private theorem pface2X001110010 : Done test (-1) uface2X001110010 :=
  Done.join (x := uface2X001110010) (by decide +kernel) pface2X0011100100 ExtraF2B15
private def uface2X001110011 := uface2X00111001.child true
private def uface2X0011100110 := uface2X001110011.child false
private theorem pface2X0011100110 : Done test (-1) uface2X0011100110 :=
  Done.join (x := uface2X0011100110) (by decide +kernel) ExtraF2B16 ExtraF2B17
private def uface2X0011100111 := uface2X001110011.child true
private theorem pface2X0011100111 : Done test (-1) uface2X0011100111 :=
  Done.join (x := uface2X0011100111) (by decide +kernel) ExtraF2B18 ExtraF2B19
private theorem pface2X001110011 : Done test (-1) uface2X001110011 :=
  Done.join (x := uface2X001110011) (by decide +kernel) pface2X0011100110 pface2X0011100111
private theorem pface2X00111001 : Done test (-1) uface2X00111001 :=
  Done.join (x := uface2X00111001) (by decide +kernel) pface2X001110010 pface2X001110011
private theorem pface2X0011100 : Done test (-1) uface2X0011100 :=
  Done.join (x := uface2X0011100) (by decide +kernel) ExtraF2B12 pface2X00111001
private theorem pface2X001110 : Done test (-1) uface2X001110 :=
  Done.join (x := uface2X001110) (by decide +kernel) pface2X0011100 ExtraF2B20
private def uface2X001111 := uface2X00111.child true
private def uface2X0011110 := uface2X001111.child false
private def uface2X00111101 := uface2X0011110.child true
private def uface2X001111010 := uface2X00111101.child false
private theorem pface2X001111010 : Done test (-1) uface2X001111010 :=
  Done.join (x := uface2X001111010) (by decide +kernel) ExtraF2B22 ExtraF2B23
private def uface2X001111011 := uface2X00111101.child true
private def uface2X0011110110 := uface2X001111011.child false
private theorem pface2X0011110110 : Done test (-1) uface2X0011110110 :=
  Done.join (x := uface2X0011110110) (by decide +kernel) ExtraF2B24 ExtraF2B25
private theorem pface2X001111011 : Done test (-1) uface2X001111011 :=
  Done.join (x := uface2X001111011) (by decide +kernel) pface2X0011110110 ExtraF2B26
private theorem pface2X00111101 : Done test (-1) uface2X00111101 :=
  Done.join (x := uface2X00111101) (by decide +kernel) pface2X001111010 pface2X001111011
private theorem pface2X0011110 : Done test (-1) uface2X0011110 :=
  Done.join (x := uface2X0011110) (by decide +kernel) ExtraF2B21 pface2X00111101
private def uface2X0011111 := uface2X001111.child true
private def uface2X00111111 := uface2X0011111.child true
private def uface2X001111111 := uface2X00111111.child true
private theorem pface2X001111111 : Done test (-1) uface2X001111111 :=
  Done.join (x := uface2X001111111) (by decide +kernel) ExtraF2B29 ExtraF2B30
private theorem pface2X00111111 : Done test (-1) uface2X00111111 :=
  Done.join (x := uface2X00111111) (by decide +kernel) ExtraF2B28 pface2X001111111
private theorem pface2X0011111 : Done test (-1) uface2X0011111 :=
  Done.join (x := uface2X0011111) (by decide +kernel) ExtraF2B27 pface2X00111111
private theorem pface2X001111 : Done test (-1) uface2X001111 :=
  Done.join (x := uface2X001111) (by decide +kernel) pface2X0011110 pface2X0011111
private theorem pface2X00111 : Done test (-1) uface2X00111 :=
  Done.join (x := uface2X00111) (by decide +kernel) pface2X001110 pface2X001111
private theorem pface2X0011 : Done test (-1) uface2X0011 :=
  Done.join (x := uface2X0011) (by decide +kernel) pface2X00110 pface2X00111
private theorem pface2X001 : Done test (-1) uface2X001 :=
  Done.join (x := uface2X001) (by decide +kernel) ExtraF2B5 pface2X0011
private theorem pface2X00 : Done test (-1) uface2X00 :=
  Done.join (x := uface2X00) (by decide +kernel) pface2X000 pface2X001
private def uface2X01 := uface2X0.child true
private def uface2X010 := uface2X01.child false
private def uface2X0101 := uface2X010.child true
private def uface2X01010 := uface2X0101.child false
private theorem pface2X01010 : Done test (-1) uface2X01010 :=
  Done.join (x := uface2X01010) (by decide +kernel) ExtraF2B32 ExtraF2B33
private def uface2X01011 := uface2X0101.child true
private theorem pface2X01011 : Done test (-1) uface2X01011 :=
  Done.join (x := uface2X01011) (by decide +kernel) ExtraF2B34 ExtraF2B35
private theorem pface2X0101 : Done test (-1) uface2X0101 :=
  Done.join (x := uface2X0101) (by decide +kernel) pface2X01010 pface2X01011
private theorem pface2X010 : Done test (-1) uface2X010 :=
  Done.join (x := uface2X010) (by decide +kernel) ExtraF2B31 pface2X0101
private def uface2X011 := uface2X01.child true
private def uface2X0111 := uface2X011.child true
private def uface2X01110 := uface2X0111.child false
private def uface2X011100 := uface2X01110.child false
private theorem pface2X011100 : Done test (-1) uface2X011100 :=
  Done.join (x := uface2X011100) (by decide +kernel) ExtraF2B37 ExtraF2B38
private def uface2X011101 := uface2X01110.child true
private theorem pface2X011101 : Done test (-1) uface2X011101 :=
  Done.join (x := uface2X011101) (by decide +kernel) ExtraF2B39 ExtraF2B40
private theorem pface2X01110 : Done test (-1) uface2X01110 :=
  Done.join (x := uface2X01110) (by decide +kernel) pface2X011100 pface2X011101
private def uface2X01111 := uface2X0111.child true
private def uface2X011110 := uface2X01111.child false
private def uface2X0111100 := uface2X011110.child false
private def uface2X01111001 := uface2X0111100.child true
private def uface2X011110011 := uface2X01111001.child true
private theorem pface2X011110011 : Done test (-1) uface2X011110011 :=
  Done.join (x := uface2X011110011) (by decide +kernel) ExtraF2B43 ExtraF2B44
private theorem pface2X01111001 : Done test (-1) uface2X01111001 :=
  Done.join (x := uface2X01111001) (by decide +kernel) ExtraF2B42 pface2X011110011
private theorem pface2X0111100 : Done test (-1) uface2X0111100 :=
  Done.join (x := uface2X0111100) (by decide +kernel) ExtraF2B41 pface2X01111001
private def uface2X0111101 := uface2X011110.child true
private def uface2X01111011 := uface2X0111101.child true
private def uface2X011110111 := uface2X01111011.child true
private theorem pface2X011110111 : Done test (-1) uface2X011110111 :=
  Done.join (x := uface2X011110111) (by decide +kernel) ExtraF2B47 ExtraF2B48
private theorem pface2X01111011 : Done test (-1) uface2X01111011 :=
  Done.join (x := uface2X01111011) (by decide +kernel) ExtraF2B46 pface2X011110111
private theorem pface2X0111101 : Done test (-1) uface2X0111101 :=
  Done.join (x := uface2X0111101) (by decide +kernel) ExtraF2B45 pface2X01111011
private theorem pface2X011110 : Done test (-1) uface2X011110 :=
  Done.join (x := uface2X011110) (by decide +kernel) pface2X0111100 pface2X0111101
private def uface2X011111 := uface2X01111.child true
private def uface2X0111110 := uface2X011111.child false
private def uface2X01111101 := uface2X0111110.child true
private theorem pface2X01111101 : Done test (-1) uface2X01111101 :=
  Done.join (x := uface2X01111101) (by decide +kernel) ExtraF2B50 ExtraF2B51
private theorem pface2X0111110 : Done test (-1) uface2X0111110 :=
  Done.join (x := uface2X0111110) (by decide +kernel) ExtraF2B49 pface2X01111101
private def uface2X0111111 := uface2X011111.child true
private def uface2X01111111 := uface2X0111111.child true
private def uface2X011111111 := uface2X01111111.child true
private theorem pface2X011111111 : Done test (-1) uface2X011111111 :=
  Done.join (x := uface2X011111111) (by decide +kernel) ExtraF2B54 ExtraF2B55
private theorem pface2X01111111 : Done test (-1) uface2X01111111 :=
  Done.join (x := uface2X01111111) (by decide +kernel) ExtraF2B53 pface2X011111111
private theorem pface2X0111111 : Done test (-1) uface2X0111111 :=
  Done.join (x := uface2X0111111) (by decide +kernel) ExtraF2B52 pface2X01111111
private theorem pface2X011111 : Done test (-1) uface2X011111 :=
  Done.join (x := uface2X011111) (by decide +kernel) pface2X0111110 pface2X0111111
private theorem pface2X01111 : Done test (-1) uface2X01111 :=
  Done.join (x := uface2X01111) (by decide +kernel) pface2X011110 pface2X011111
private theorem pface2X0111 : Done test (-1) uface2X0111 :=
  Done.join (x := uface2X0111) (by decide +kernel) pface2X01110 pface2X01111
private theorem pface2X011 : Done test (-1) uface2X011 :=
  Done.join (x := uface2X011) (by decide +kernel) ExtraF2B36 pface2X0111
private theorem pface2X01 : Done test (-1) uface2X01 :=
  Done.join (x := uface2X01) (by decide +kernel) pface2X010 pface2X011
private theorem pface2X0 : Done test (-1) uface2X0 :=
  Done.join (x := uface2X0) (by decide +kernel) pface2X00 pface2X01
private def uface2X1 := uface2X.child true
private def uface2X10 := uface2X1.child false
private def uface2X101 := uface2X10.child true
private def uface2X1011 := uface2X101.child true
private def uface2X10110 := uface2X1011.child false
private def uface2X101100 := uface2X10110.child false
private def uface2X1011000 := uface2X101100.child false
private def uface2X10110001 := uface2X1011000.child true
private theorem pface2X10110001 : Done test (-1) uface2X10110001 :=
  Done.join (x := uface2X10110001) (by decide +kernel) ExtraF2B59 ExtraF2B60
private theorem pface2X1011000 : Done test (-1) uface2X1011000 :=
  Done.join (x := uface2X1011000) (by decide +kernel) ExtraF2B58 pface2X10110001
private def uface2X1011001 := uface2X101100.child true
private def uface2X10110011 := uface2X1011001.child true
private theorem pface2X10110011 : Done test (-1) uface2X10110011 :=
  Done.join (x := uface2X10110011) (by decide +kernel) ExtraF2B62 ExtraF2B63
private theorem pface2X1011001 : Done test (-1) uface2X1011001 :=
  Done.join (x := uface2X1011001) (by decide +kernel) ExtraF2B61 pface2X10110011
private theorem pface2X101100 : Done test (-1) uface2X101100 :=
  Done.join (x := uface2X101100) (by decide +kernel) pface2X1011000 pface2X1011001
private def uface2X101101 := uface2X10110.child true
private def uface2X1011010 := uface2X101101.child false
private def uface2X10110101 := uface2X1011010.child true
private theorem pface2X10110101 : Done test (-1) uface2X10110101 :=
  Done.join (x := uface2X10110101) (by decide +kernel) ExtraF2B65 ExtraF2B66
private theorem pface2X1011010 : Done test (-1) uface2X1011010 :=
  Done.join (x := uface2X1011010) (by decide +kernel) ExtraF2B64 pface2X10110101
private def uface2X1011011 := uface2X101101.child true
private def uface2X10110111 := uface2X1011011.child true
private def uface2X101101110 := uface2X10110111.child false
private theorem pface2X101101110 : Done test (-1) uface2X101101110 :=
  Done.join (x := uface2X101101110) (by decide +kernel) ExtraF2B68 ExtraF2B69
private theorem pface2X10110111 : Done test (-1) uface2X10110111 :=
  Done.join (x := uface2X10110111) (by decide +kernel) pface2X101101110 ExtraF2B70
private theorem pface2X1011011 : Done test (-1) uface2X1011011 :=
  Done.join (x := uface2X1011011) (by decide +kernel) ExtraF2B67 pface2X10110111
private theorem pface2X101101 : Done test (-1) uface2X101101 :=
  Done.join (x := uface2X101101) (by decide +kernel) pface2X1011010 pface2X1011011
private theorem pface2X10110 : Done test (-1) uface2X10110 :=
  Done.join (x := uface2X10110) (by decide +kernel) pface2X101100 pface2X101101
private def uface2X10111 := uface2X1011.child true
private def uface2X101110 := uface2X10111.child false
private theorem pface2X101110 : Done test (-1) uface2X101110 :=
  Done.join (x := uface2X101110) (by decide +kernel) ExtraF2B71 ExtraF2B72
private def uface2X101111 := uface2X10111.child true
private theorem pface2X101111 : Done test (-1) uface2X101111 :=
  Done.join (x := uface2X101111) (by decide +kernel) ExtraF2B73 ExtraF2B74
private theorem pface2X10111 : Done test (-1) uface2X10111 :=
  Done.join (x := uface2X10111) (by decide +kernel) pface2X101110 pface2X101111
private theorem pface2X1011 : Done test (-1) uface2X1011 :=
  Done.join (x := uface2X1011) (by decide +kernel) pface2X10110 pface2X10111
private theorem pface2X101 : Done test (-1) uface2X101 :=
  Done.join (x := uface2X101) (by decide +kernel) ExtraF2B57 pface2X1011
private theorem pface2X10 : Done test (-1) uface2X10 :=
  Done.join (x := uface2X10) (by decide +kernel) ExtraF2B56 pface2X101
private def uface2X11 := uface2X1.child true
private def uface2X111 := uface2X11.child true
private def uface2X1111 := uface2X111.child true
private def uface2X11110 := uface2X1111.child false
private def uface2X111100 := uface2X11110.child false
private def uface2X1111001 := uface2X111100.child true
private def uface2X11110011 := uface2X1111001.child true
private def uface2X111100110 := uface2X11110011.child false
private def uface2X1111001101 := uface2X111100110.child true
private theorem pface2X1111001101 : Done test (-1) uface2X1111001101 :=
  Done.join (x := uface2X1111001101) (by decide +kernel) ExtraF2B80 ExtraF2B81
private theorem pface2X111100110 : Done test (-1) uface2X111100110 :=
  Done.join (x := uface2X111100110) (by decide +kernel) ExtraF2B79 pface2X1111001101
private theorem pface2X11110011 : Done test (-1) uface2X11110011 :=
  Done.join (x := uface2X11110011) (by decide +kernel) pface2X111100110 ExtraF2B82
private theorem pface2X1111001 : Done test (-1) uface2X1111001 :=
  Done.join (x := uface2X1111001) (by decide +kernel) ExtraF2B78 pface2X11110011
private theorem pface2X111100 : Done test (-1) uface2X111100 :=
  Done.join (x := uface2X111100) (by decide +kernel) ExtraF2B77 pface2X1111001
private def uface2X111101 := uface2X11110.child true
private def uface2X1111011 := uface2X111101.child true
private def uface2X11110111 := uface2X1111011.child true
private def uface2X111101110 := uface2X11110111.child false
private def uface2X1111011100 := uface2X111101110.child false
private theorem pface2X1111011100 : Done test (-1) uface2X1111011100 :=
  Done.join (x := uface2X1111011100) (by decide +kernel) ExtraF2B85 ExtraF2B86
private def uface2X1111011101 := uface2X111101110.child true
private theorem pface2X1111011101 : Done test (-1) uface2X1111011101 :=
  Done.join (x := uface2X1111011101) (by decide +kernel) ExtraF2B87 ExtraF2B88
private theorem pface2X111101110 : Done test (-1) uface2X111101110 :=
  Done.join (x := uface2X111101110) (by decide +kernel) pface2X1111011100 pface2X1111011101
private theorem pface2X11110111 : Done test (-1) uface2X11110111 :=
  Done.join (x := uface2X11110111) (by decide +kernel) pface2X111101110 ExtraF2B89
private theorem pface2X1111011 : Done test (-1) uface2X1111011 :=
  Done.join (x := uface2X1111011) (by decide +kernel) ExtraF2B84 pface2X11110111
private theorem pface2X111101 : Done test (-1) uface2X111101 :=
  Done.join (x := uface2X111101) (by decide +kernel) ExtraF2B83 pface2X1111011
private theorem pface2X11110 : Done test (-1) uface2X11110 :=
  Done.join (x := uface2X11110) (by decide +kernel) pface2X111100 pface2X111101
private def uface2X11111 := uface2X1111.child true
private theorem pface2X11111 : Done test (-1) uface2X11111 :=
  Done.join (x := uface2X11111) (by decide +kernel) ExtraF2B90 ExtraF2B91
private theorem pface2X1111 : Done test (-1) uface2X1111 :=
  Done.join (x := uface2X1111) (by decide +kernel) pface2X11110 pface2X11111
private theorem pface2X111 : Done test (-1) uface2X111 :=
  Done.join (x := uface2X111) (by decide +kernel) ExtraF2B76 pface2X1111
private theorem pface2X11 : Done test (-1) uface2X11 :=
  Done.join (x := uface2X11) (by decide +kernel) ExtraF2B75 pface2X111
private theorem pface2X1 : Done test (-1) uface2X1 :=
  Done.join (x := uface2X1) (by decide +kernel) pface2X10 pface2X11
private theorem pface2X : Done test (-1) uface2X :=
  Done.join (x := uface2X) (by decide +kernel) pface2X0 pface2X1

theorem face2 : Done test (-1) (Job.root corner2) := pface2X
#print axioms FivePairs.ExtraFaces.face2

end FivePairs.ExtraFaces
