module

public import ExtraF2
public import ExtraF6
public import RescaledAll

@[expose] public section
namespace FivePairs.ExtraFaces
open Cover
set_option maxRecDepth 32768
set_option maxHeartbeats 40000000
set_option Elab.async false

theorem complete : CornerTables.Remaining :=
  remaining_of_sound test_sound Reachable.done2 Reachable.done6 face2 face6 CornerBatches.verified5

theorem allCorners : Domain.CornerChecks := CornerTables.corner complete

#print axioms FivePairs.ExtraFaces.complete
#print axioms FivePairs.ExtraFaces.allCorners

end FivePairs.ExtraFaces
