module

public import ReachableDomain
public import RowsF5N0
public import RowsF5N8
public import RowsF5N40
public import RowsF5N72
public import RowsF5N104
public import RowsF5N136
public import RowsF5N168
public import RowsF5N200
public import RowsF5N232
public import RowsF5N264
public import RowsF5N296
public import RowsF5N328
public import RowsF5N360
public import RowsF5N392
public import RowsF5N424
public import RowsF5N456
public import RowsF5N488
public import RowsF5N520
public import RowsF5N552

@[expose] public section
namespace FivePairs.CornerBatches
open Cover CornerTables
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000

theorem done5 : Done 1 1 corner5 0 574 :=
  (Done.join (Done.join (Done.join (Done.join RowsF5N0 RowsF5N8) (Done.join RowsF5N40 RowsF5N72)) (Done.join (Done.join RowsF5N104 RowsF5N136) (Done.join RowsF5N168 (Done.join RowsF5N200 RowsF5N232)))) (Done.join (Done.join (Done.join RowsF5N264 RowsF5N296) (Done.join RowsF5N328 (Done.join RowsF5N360 RowsF5N392))) (Done.join (Done.join RowsF5N424 RowsF5N456) (Done.join RowsF5N488 (Done.join RowsF5N520 RowsF5N552)))))

theorem verified5 : corner5.AtLeaves (rest 1 1) unitBox := by
  simpa only [Int.cast_neg,Int.cast_one] using finish (by decide +kernel : count corner5 ≤ 574) done5.proof

#print axioms FivePairs.CornerBatches.verified5

end FivePairs.CornerBatches
