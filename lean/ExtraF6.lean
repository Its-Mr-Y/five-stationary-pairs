module

public import ExtraF6B0
public import ExtraF6B1
public import ExtraF6B2
public import ExtraF6B3
public import ExtraF6B4
public import ExtraF6B5
public import ExtraF6B6
public import ExtraF6B7
public import ExtraF6B8
public import ExtraF6B9
public import ExtraF6B10
public import ExtraF6B11
public import ExtraF6B12
public import ExtraF6B13
public import ExtraF6B14
public import ExtraF6B15

@[expose] public section
namespace FivePairs.ExtraFaces
open Cover
set_option maxRecDepth 32768
set_option maxHeartbeats 40000000
set_option Elab.async false

private def uface6X := (Job.root corner6)
private def uface6X0 := uface6X.child false
private def uface6X00 := uface6X0.child false
private def uface6X001 := uface6X00.child true
private def uface6X0011 := uface6X001.child true
private theorem pface6X0011 : Done test 1 uface6X0011 :=
  Done.join (x := uface6X0011) (by decide +kernel) ExtraF6B2 ExtraF6B3
private theorem pface6X001 : Done test 1 uface6X001 :=
  Done.join (x := uface6X001) (by decide +kernel) ExtraF6B1 pface6X0011
private theorem pface6X00 : Done test 1 uface6X00 :=
  Done.join (x := uface6X00) (by decide +kernel) ExtraF6B0 pface6X001
private def uface6X01 := uface6X0.child true
private def uface6X011 := uface6X01.child true
private def uface6X0111 := uface6X011.child true
private theorem pface6X0111 : Done test 1 uface6X0111 :=
  Done.join (x := uface6X0111) (by decide +kernel) ExtraF6B6 ExtraF6B7
private theorem pface6X011 : Done test 1 uface6X011 :=
  Done.join (x := uface6X011) (by decide +kernel) ExtraF6B5 pface6X0111
private theorem pface6X01 : Done test 1 uface6X01 :=
  Done.join (x := uface6X01) (by decide +kernel) ExtraF6B4 pface6X011
private theorem pface6X0 : Done test 1 uface6X0 :=
  Done.join (x := uface6X0) (by decide +kernel) pface6X00 pface6X01
private def uface6X1 := uface6X.child true
private def uface6X10 := uface6X1.child false
private def uface6X101 := uface6X10.child true
private def uface6X1011 := uface6X101.child true
private theorem pface6X1011 : Done test 1 uface6X1011 :=
  Done.join (x := uface6X1011) (by decide +kernel) ExtraF6B10 ExtraF6B11
private theorem pface6X101 : Done test 1 uface6X101 :=
  Done.join (x := uface6X101) (by decide +kernel) ExtraF6B9 pface6X1011
private theorem pface6X10 : Done test 1 uface6X10 :=
  Done.join (x := uface6X10) (by decide +kernel) ExtraF6B8 pface6X101
private def uface6X11 := uface6X1.child true
private def uface6X111 := uface6X11.child true
private def uface6X1111 := uface6X111.child true
private theorem pface6X1111 : Done test 1 uface6X1111 :=
  Done.join (x := uface6X1111) (by decide +kernel) ExtraF6B14 ExtraF6B15
private theorem pface6X111 : Done test 1 uface6X111 :=
  Done.join (x := uface6X111) (by decide +kernel) ExtraF6B13 pface6X1111
private theorem pface6X11 : Done test 1 uface6X11 :=
  Done.join (x := uface6X11) (by decide +kernel) ExtraF6B12 pface6X111
private theorem pface6X1 : Done test 1 uface6X1 :=
  Done.join (x := uface6X1) (by decide +kernel) pface6X10 pface6X11
private theorem pface6X : Done test 1 uface6X :=
  Done.join (x := uface6X) (by decide +kernel) pface6X0 pface6X1

theorem face6 : Done test 1 (Job.root corner6) := pface6X
#print axioms FivePairs.ExtraFaces.face6

end FivePairs.ExtraFaces
