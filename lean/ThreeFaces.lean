module

public import RowsF0N0
public import RowsF0N8
public import RowsF0N40
public import RowsF0N72
public import RowsF0N104
public import RowsF0N136
public import RowsF1N0
public import RowsF1N8
public import RowsF1N40
public import RowsF1N72
public import RowsF1N104
public import RowsF1N136
public import RowsF1N168
public import RowsF1N200
public import RowsF1N232
public import RowsF1N264
public import RowsF1N296
public import RowsF4N0
public import RowsF4N8
public import RowsF4N40
public import RowsF4N72
public import RowsF4N104
public import RowsF4N136

@[expose] public section
namespace FivePairs.CornerBatches
open Cover CornerTables
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000

theorem done0 : Done (-1) 0 corner0 0 139 :=
  (Done.join (Done.join RowsF0N0 (Done.join RowsF0N8 RowsF0N40)) (Done.join RowsF0N72 (Done.join RowsF0N104 RowsF0N136)))

theorem verified0 : corner0.AtLeaves (rest (-1) 0) unitBox := by
  simpa only [Int.cast_neg,Int.cast_one] using finish (by decide +kernel : count corner0 ≤ 139) done0.proof

#print axioms FivePairs.CornerBatches.verified0

theorem done1 : Done (-1) 1 corner1 0 312 :=
  (Done.join (Done.join (Done.join RowsF1N0 RowsF1N8) (Done.join RowsF1N40 (Done.join RowsF1N72 RowsF1N104))) (Done.join (Done.join RowsF1N136 (Done.join RowsF1N168 RowsF1N200)) (Done.join RowsF1N232 (Done.join RowsF1N264 RowsF1N296))))

theorem verified1 : corner1.AtLeaves (rest (-1) 1) unitBox := by
  simpa only [Int.cast_neg,Int.cast_one] using finish (by decide +kernel : count corner1 ≤ 312) done1.proof

#print axioms FivePairs.CornerBatches.verified1

theorem done4 : Done 1 0 corner4 0 167 :=
  (Done.join (Done.join RowsF4N0 (Done.join RowsF4N8 RowsF4N40)) (Done.join RowsF4N72 (Done.join RowsF4N104 RowsF4N136)))

theorem verified4 : corner4.AtLeaves (rest 1 0) unitBox := by
  simpa only [Int.cast_neg,Int.cast_one] using finish (by decide +kernel : count corner4 ≤ 167) done4.proof

#print axioms FivePairs.CornerBatches.verified4

end FivePairs.CornerBatches
