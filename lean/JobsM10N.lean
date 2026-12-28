module

public import ChartRoots

@[expose] public section
namespace FivePairs.ChartData
open Cover ChartSpeed
set_option maxHeartbeats 20000000
set_option maxRecDepth 32768
set_option Elab.async false

theorem checkJobM10N : Done 16 10 (Job.root (roots true) 10 false ordinary1) := ⟨by decide +kernel⟩

#print axioms FivePairs.ChartData.checkJobM10N
end FivePairs.ChartData
