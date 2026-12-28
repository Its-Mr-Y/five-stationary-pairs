module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 20000000
set_option maxRecDepth 32768
set_option Elab.async false

private def uM7N_0L := (Job.root (roots true) 7 false ordinary1).child false
private def uM7N_0R := (Job.root (roots true) 7 false ordinary1).child true
private def uM7N_1L := uM7N_0L.child false
private def uM7N_1R := uM7N_0L.child true
private def uM7N_2L := uM7N_1L.child false
private def uM7N_2R := uM7N_1L.child true
private def uM7N_3L := uM7N_2L.child false
private def uM7N_3R := uM7N_2L.child true
private def uM7N_4L := uM7N_3L.child false
private def uM7N_4R := uM7N_3L.child true
private def uM7N_5L := uM7N_4L.child false
private def uM7N_5R := uM7N_4L.child true
private def uM7N_6L := uM7N_5L.child false
private def uM7N_6R := uM7N_5L.child true
private theorem uM7N_7 : Done 16 7 uM7N_6L := ⟨by decide +kernel⟩
private def uM7N_8L := uM7N_6R.child false
private def uM7N_8R := uM7N_6R.child true
private theorem uM7N_9 : Done 16 7 uM7N_8L := ⟨by decide +kernel⟩
private theorem uM7N_10 : Done 16 7 uM7N_8R := ⟨by decide +kernel⟩
private theorem uM7N_8 : Done 16 7 uM7N_6R :=
  Done.join (x := uM7N_6R) (by decide +kernel) uM7N_9 uM7N_10
private theorem uM7N_6 : Done 16 7 uM7N_5L :=
  Done.join (x := uM7N_5L) (by decide +kernel) uM7N_7 uM7N_8
private theorem uM7N_11 : Done 16 7 uM7N_5R := ⟨by decide +kernel⟩
private theorem uM7N_5 : Done 16 7 uM7N_4L :=
  Done.join (x := uM7N_4L) (by decide +kernel) uM7N_6 uM7N_11
private def uM7N_12L := uM7N_4R.child false
private def uM7N_12R := uM7N_4R.child true
private def uM7N_13L := uM7N_12L.child false
private def uM7N_13R := uM7N_12L.child true
private def uM7N_14L := uM7N_13L.child false
private def uM7N_14R := uM7N_13L.child true
private theorem uM7N_15 : Done 16 7 uM7N_14L := ⟨by decide +kernel⟩
private def uM7N_16L := uM7N_14R.child false
private def uM7N_16R := uM7N_14R.child true
private def uM7N_17L := uM7N_16L.child false
private def uM7N_17R := uM7N_16L.child true
private def uM7N_18L := uM7N_17L.child false
private def uM7N_18R := uM7N_17L.child true
private theorem uM7N_19 : Done 16 7 uM7N_18L := ⟨by decide +kernel⟩
private theorem uM7N_20 : Done 16 7 uM7N_18R := ⟨by decide +kernel⟩
private theorem uM7N_18 : Done 16 7 uM7N_17L :=
  Done.join (x := uM7N_17L) (by decide +kernel) uM7N_19 uM7N_20
private theorem uM7N_21 : Done 16 7 uM7N_17R := ⟨by decide +kernel⟩
private theorem uM7N_17 : Done 16 7 uM7N_16L :=
  Done.join (x := uM7N_16L) (by decide +kernel) uM7N_18 uM7N_21
private theorem uM7N_22 : Done 16 7 uM7N_16R := ⟨by decide +kernel⟩
private theorem uM7N_16 : Done 16 7 uM7N_14R :=
  Done.join (x := uM7N_14R) (by decide +kernel) uM7N_17 uM7N_22
private theorem uM7N_14 : Done 16 7 uM7N_13L :=
  Done.join (x := uM7N_13L) (by decide +kernel) uM7N_15 uM7N_16
private def uM7N_23L := uM7N_13R.child false
private def uM7N_23R := uM7N_13R.child true
private theorem uM7N_24 : Done 16 7 uM7N_23L := ⟨by decide +kernel⟩
private def uM7N_25L := uM7N_23R.child false
private def uM7N_25R := uM7N_23R.child true
private theorem uM7N_26 : Done 16 7 uM7N_25L := ⟨by decide +kernel⟩
private theorem uM7N_27 : Done 16 7 uM7N_25R := ⟨by decide +kernel⟩
private theorem uM7N_25 : Done 16 7 uM7N_23R :=
  Done.join (x := uM7N_23R) (by decide +kernel) uM7N_26 uM7N_27
private theorem uM7N_23 : Done 16 7 uM7N_13R :=
  Done.join (x := uM7N_13R) (by decide +kernel) uM7N_24 uM7N_25
private theorem uM7N_13 : Done 16 7 uM7N_12L :=
  Done.join (x := uM7N_12L) (by decide +kernel) uM7N_14 uM7N_23
private theorem uM7N_28 : Done 16 7 uM7N_12R := ⟨by decide +kernel⟩
private theorem uM7N_12 : Done 16 7 uM7N_4R :=
  Done.join (x := uM7N_4R) (by decide +kernel) uM7N_13 uM7N_28
private theorem uM7N_4 : Done 16 7 uM7N_3L :=
  Done.join (x := uM7N_3L) (by decide +kernel) uM7N_5 uM7N_12
private theorem uM7N_29 : Done 16 7 uM7N_3R := ⟨by decide +kernel⟩
private theorem uM7N_3 : Done 16 7 uM7N_2L :=
  Done.join (x := uM7N_2L) (by decide +kernel) uM7N_4 uM7N_29
private def uM7N_30L := uM7N_2R.child false
private def uM7N_30R := uM7N_2R.child true
private def uM7N_31L := uM7N_30L.child false
private def uM7N_31R := uM7N_30L.child true
private theorem uM7N_32 : Done 16 7 uM7N_31L := ⟨by decide +kernel⟩
private theorem uM7N_33 : Done 16 7 uM7N_31R := ⟨by decide +kernel⟩
private theorem uM7N_31 : Done 16 7 uM7N_30L :=
  Done.join (x := uM7N_30L) (by decide +kernel) uM7N_32 uM7N_33
private theorem uM7N_34 : Done 16 7 uM7N_30R := ⟨by decide +kernel⟩
private theorem uM7N_30 : Done 16 7 uM7N_2R :=
  Done.join (x := uM7N_2R) (by decide +kernel) uM7N_31 uM7N_34
private theorem uM7N_2 : Done 16 7 uM7N_1L :=
  Done.join (x := uM7N_1L) (by decide +kernel) uM7N_3 uM7N_30
private theorem uM7N_35 : Done 16 7 uM7N_1R := ⟨by decide +kernel⟩
private theorem uM7N_1 : Done 16 7 uM7N_0L :=
  Done.join (x := uM7N_0L) (by decide +kernel) uM7N_2 uM7N_35
private def uM7N_36L := uM7N_0R.child false
private def uM7N_36R := uM7N_0R.child true
private def uM7N_37L := uM7N_36L.child false
private def uM7N_37R := uM7N_36L.child true
private def uM7N_38L := uM7N_37L.child false
private def uM7N_38R := uM7N_37L.child true
private def uM7N_39L := uM7N_38L.child false
private def uM7N_39R := uM7N_38L.child true
private def uM7N_40L := uM7N_39L.child false
private def uM7N_40R := uM7N_39L.child true
private def uM7N_41L := uM7N_40L.child false
private def uM7N_41R := uM7N_40L.child true
private theorem uM7N_42 : Done 16 7 uM7N_41L := ⟨by decide +kernel⟩
private theorem uM7N_43 : Done 16 7 uM7N_41R := ⟨by decide +kernel⟩
private theorem uM7N_41 : Done 16 7 uM7N_40L :=
  Done.join (x := uM7N_40L) (by decide +kernel) uM7N_42 uM7N_43
private theorem uM7N_44 : Done 16 7 uM7N_40R := ⟨by decide +kernel⟩
private theorem uM7N_40 : Done 16 7 uM7N_39L :=
  Done.join (x := uM7N_39L) (by decide +kernel) uM7N_41 uM7N_44
private theorem uM7N_45 : Done 16 7 uM7N_39R := ⟨by decide +kernel⟩
private theorem uM7N_39 : Done 16 7 uM7N_38L :=
  Done.join (x := uM7N_38L) (by decide +kernel) uM7N_40 uM7N_45
private theorem uM7N_46 : Done 16 7 uM7N_38R := ⟨by decide +kernel⟩
private theorem uM7N_38 : Done 16 7 uM7N_37L :=
  Done.join (x := uM7N_37L) (by decide +kernel) uM7N_39 uM7N_46
private theorem uM7N_47 : Done 16 7 uM7N_37R := ⟨by decide +kernel⟩
private theorem uM7N_37 : Done 16 7 uM7N_36L :=
  Done.join (x := uM7N_36L) (by decide +kernel) uM7N_38 uM7N_47
private theorem uM7N_48 : Done 16 7 uM7N_36R := ⟨by decide +kernel⟩
private theorem uM7N_36 : Done 16 7 uM7N_0R :=
  Done.join (x := uM7N_0R) (by decide +kernel) uM7N_37 uM7N_48
theorem checkJobM7N : Done 16 7 (Job.root (roots true) 7 false ordinary1) :=
  Done.join (x := (Job.root (roots true) 7 false ordinary1)) (by decide +kernel) uM7N_1 uM7N_36

#print axioms FivePairs.ChartData.checkJobM7N
end FivePairs.ChartData
