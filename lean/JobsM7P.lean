module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 20000000
set_option maxRecDepth 32768
set_option Elab.async false

private def uM7P_0L := (Job.root (roots true) 7 true ordinary1).child false
private def uM7P_0R := (Job.root (roots true) 7 true ordinary1).child true
private def uM7P_1L := uM7P_0L.child false
private def uM7P_1R := uM7P_0L.child true
private def uM7P_2L := uM7P_1L.child false
private def uM7P_2R := uM7P_1L.child true
private def uM7P_3L := uM7P_2L.child false
private def uM7P_3R := uM7P_2L.child true
private def uM7P_4L := uM7P_3L.child false
private def uM7P_4R := uM7P_3L.child true
private def uM7P_5L := uM7P_4L.child false
private def uM7P_5R := uM7P_4L.child true
private def uM7P_6L := uM7P_5L.child false
private def uM7P_6R := uM7P_5L.child true
private theorem uM7P_7 : Done 16 7 uM7P_6L := ⟨by decide +kernel⟩
private def uM7P_8L := uM7P_6R.child false
private def uM7P_8R := uM7P_6R.child true
private theorem uM7P_9 : Done 16 7 uM7P_8L := ⟨by decide +kernel⟩
private theorem uM7P_10 : Done 16 7 uM7P_8R := ⟨by decide +kernel⟩
private theorem uM7P_8 : Done 16 7 uM7P_6R :=
  Done.join (x := uM7P_6R) (by decide +kernel) uM7P_9 uM7P_10
private theorem uM7P_6 : Done 16 7 uM7P_5L :=
  Done.join (x := uM7P_5L) (by decide +kernel) uM7P_7 uM7P_8
private theorem uM7P_11 : Done 16 7 uM7P_5R := ⟨by decide +kernel⟩
private theorem uM7P_5 : Done 16 7 uM7P_4L :=
  Done.join (x := uM7P_4L) (by decide +kernel) uM7P_6 uM7P_11
private def uM7P_12L := uM7P_4R.child false
private def uM7P_12R := uM7P_4R.child true
private def uM7P_13L := uM7P_12L.child false
private def uM7P_13R := uM7P_12L.child true
private def uM7P_14L := uM7P_13L.child false
private def uM7P_14R := uM7P_13L.child true
private theorem uM7P_15 : Done 16 7 uM7P_14L := ⟨by decide +kernel⟩
private def uM7P_16L := uM7P_14R.child false
private def uM7P_16R := uM7P_14R.child true
private def uM7P_17L := uM7P_16L.child false
private def uM7P_17R := uM7P_16L.child true
private def uM7P_18L := uM7P_17L.child false
private def uM7P_18R := uM7P_17L.child true
private theorem uM7P_19 : Done 16 7 uM7P_18L := ⟨by decide +kernel⟩
private theorem uM7P_20 : Done 16 7 uM7P_18R := ⟨by decide +kernel⟩
private theorem uM7P_18 : Done 16 7 uM7P_17L :=
  Done.join (x := uM7P_17L) (by decide +kernel) uM7P_19 uM7P_20
private theorem uM7P_21 : Done 16 7 uM7P_17R := ⟨by decide +kernel⟩
private theorem uM7P_17 : Done 16 7 uM7P_16L :=
  Done.join (x := uM7P_16L) (by decide +kernel) uM7P_18 uM7P_21
private theorem uM7P_22 : Done 16 7 uM7P_16R := ⟨by decide +kernel⟩
private theorem uM7P_16 : Done 16 7 uM7P_14R :=
  Done.join (x := uM7P_14R) (by decide +kernel) uM7P_17 uM7P_22
private theorem uM7P_14 : Done 16 7 uM7P_13L :=
  Done.join (x := uM7P_13L) (by decide +kernel) uM7P_15 uM7P_16
private def uM7P_23L := uM7P_13R.child false
private def uM7P_23R := uM7P_13R.child true
private theorem uM7P_24 : Done 16 7 uM7P_23L := ⟨by decide +kernel⟩
private def uM7P_25L := uM7P_23R.child false
private def uM7P_25R := uM7P_23R.child true
private theorem uM7P_26 : Done 16 7 uM7P_25L := ⟨by decide +kernel⟩
private theorem uM7P_27 : Done 16 7 uM7P_25R := ⟨by decide +kernel⟩
private theorem uM7P_25 : Done 16 7 uM7P_23R :=
  Done.join (x := uM7P_23R) (by decide +kernel) uM7P_26 uM7P_27
private theorem uM7P_23 : Done 16 7 uM7P_13R :=
  Done.join (x := uM7P_13R) (by decide +kernel) uM7P_24 uM7P_25
private theorem uM7P_13 : Done 16 7 uM7P_12L :=
  Done.join (x := uM7P_12L) (by decide +kernel) uM7P_14 uM7P_23
private theorem uM7P_28 : Done 16 7 uM7P_12R := ⟨by decide +kernel⟩
private theorem uM7P_12 : Done 16 7 uM7P_4R :=
  Done.join (x := uM7P_4R) (by decide +kernel) uM7P_13 uM7P_28
private theorem uM7P_4 : Done 16 7 uM7P_3L :=
  Done.join (x := uM7P_3L) (by decide +kernel) uM7P_5 uM7P_12
private theorem uM7P_29 : Done 16 7 uM7P_3R := ⟨by decide +kernel⟩
private theorem uM7P_3 : Done 16 7 uM7P_2L :=
  Done.join (x := uM7P_2L) (by decide +kernel) uM7P_4 uM7P_29
private def uM7P_30L := uM7P_2R.child false
private def uM7P_30R := uM7P_2R.child true
private def uM7P_31L := uM7P_30L.child false
private def uM7P_31R := uM7P_30L.child true
private theorem uM7P_32 : Done 16 7 uM7P_31L := ⟨by decide +kernel⟩
private theorem uM7P_33 : Done 16 7 uM7P_31R := ⟨by decide +kernel⟩
private theorem uM7P_31 : Done 16 7 uM7P_30L :=
  Done.join (x := uM7P_30L) (by decide +kernel) uM7P_32 uM7P_33
private theorem uM7P_34 : Done 16 7 uM7P_30R := ⟨by decide +kernel⟩
private theorem uM7P_30 : Done 16 7 uM7P_2R :=
  Done.join (x := uM7P_2R) (by decide +kernel) uM7P_31 uM7P_34
private theorem uM7P_2 : Done 16 7 uM7P_1L :=
  Done.join (x := uM7P_1L) (by decide +kernel) uM7P_3 uM7P_30
private theorem uM7P_35 : Done 16 7 uM7P_1R := ⟨by decide +kernel⟩
private theorem uM7P_1 : Done 16 7 uM7P_0L :=
  Done.join (x := uM7P_0L) (by decide +kernel) uM7P_2 uM7P_35
private def uM7P_36L := uM7P_0R.child false
private def uM7P_36R := uM7P_0R.child true
private def uM7P_37L := uM7P_36L.child false
private def uM7P_37R := uM7P_36L.child true
private def uM7P_38L := uM7P_37L.child false
private def uM7P_38R := uM7P_37L.child true
private def uM7P_39L := uM7P_38L.child false
private def uM7P_39R := uM7P_38L.child true
private def uM7P_40L := uM7P_39L.child false
private def uM7P_40R := uM7P_39L.child true
private def uM7P_41L := uM7P_40L.child false
private def uM7P_41R := uM7P_40L.child true
private theorem uM7P_42 : Done 16 7 uM7P_41L := ⟨by decide +kernel⟩
private theorem uM7P_43 : Done 16 7 uM7P_41R := ⟨by decide +kernel⟩
private theorem uM7P_41 : Done 16 7 uM7P_40L :=
  Done.join (x := uM7P_40L) (by decide +kernel) uM7P_42 uM7P_43
private theorem uM7P_44 : Done 16 7 uM7P_40R := ⟨by decide +kernel⟩
private theorem uM7P_40 : Done 16 7 uM7P_39L :=
  Done.join (x := uM7P_39L) (by decide +kernel) uM7P_41 uM7P_44
private theorem uM7P_45 : Done 16 7 uM7P_39R := ⟨by decide +kernel⟩
private theorem uM7P_39 : Done 16 7 uM7P_38L :=
  Done.join (x := uM7P_38L) (by decide +kernel) uM7P_40 uM7P_45
private theorem uM7P_46 : Done 16 7 uM7P_38R := ⟨by decide +kernel⟩
private theorem uM7P_38 : Done 16 7 uM7P_37L :=
  Done.join (x := uM7P_37L) (by decide +kernel) uM7P_39 uM7P_46
private theorem uM7P_47 : Done 16 7 uM7P_37R := ⟨by decide +kernel⟩
private theorem uM7P_37 : Done 16 7 uM7P_36L :=
  Done.join (x := uM7P_36L) (by decide +kernel) uM7P_38 uM7P_47
private theorem uM7P_48 : Done 16 7 uM7P_36R := ⟨by decide +kernel⟩
private theorem uM7P_36 : Done 16 7 uM7P_0R :=
  Done.join (x := uM7P_0R) (by decide +kernel) uM7P_37 uM7P_48
theorem checkJobM7P : Done 16 7 (Job.root (roots true) 7 true ordinary1) :=
  Done.join (x := (Job.root (roots true) 7 true ordinary1)) (by decide +kernel) uM7P_1 uM7P_36

#print axioms FivePairs.ChartData.checkJobM7P
end FivePairs.ChartData
