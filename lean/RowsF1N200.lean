module

public import CornerBatches

@[expose] public section
namespace FivePairs.CornerBatches
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem RowsF1N200L200 : Done (-1) 1 corner1 200 2 := ⟨by decide +kernel⟩
private theorem RowsF1N200L202 : Done (-1) 1 corner1 202 2 := ⟨by decide +kernel⟩
private theorem RowsF1N200L204 : Done (-1) 1 corner1 204 2 := ⟨by decide +kernel⟩
private theorem RowsF1N200L206 : Done (-1) 1 corner1 206 2 := ⟨by decide +kernel⟩
private theorem RowsF1N200L208 : Done (-1) 1 corner1 208 2 := ⟨by decide +kernel⟩
private theorem RowsF1N200L210 : Done (-1) 1 corner1 210 2 := ⟨by decide +kernel⟩
private theorem RowsF1N200L212 : Done (-1) 1 corner1 212 2 := ⟨by decide +kernel⟩
private theorem RowsF1N200L214 : Done (-1) 1 corner1 214 2 := ⟨by decide +kernel⟩
private theorem RowsF1N200L216 : Done (-1) 1 corner1 216 2 := ⟨by decide +kernel⟩
private theorem RowsF1N200L218 : Done (-1) 1 corner1 218 2 := ⟨by decide +kernel⟩
private theorem RowsF1N200L220 : Done (-1) 1 corner1 220 2 := ⟨by decide +kernel⟩
private theorem RowsF1N200L222 : Done (-1) 1 corner1 222 2 := ⟨by decide +kernel⟩
private theorem RowsF1N200L224 : Done (-1) 1 corner1 224 2 := ⟨by decide +kernel⟩
private theorem RowsF1N200L226 : Done (-1) 1 corner1 226 2 := ⟨by decide +kernel⟩
private theorem RowsF1N200L228 : Done (-1) 1 corner1 228 2 := ⟨by decide +kernel⟩
private theorem RowsF1N200L230 : Done (-1) 1 corner1 230 2 := ⟨by decide +kernel⟩

theorem RowsF1N200 : Done (-1) 1 corner1 200 32 :=
  (Done.join (Done.join (Done.join (Done.join RowsF1N200L200 RowsF1N200L202) (Done.join RowsF1N200L204 RowsF1N200L206)) (Done.join (Done.join RowsF1N200L208 RowsF1N200L210) (Done.join RowsF1N200L212 RowsF1N200L214))) (Done.join (Done.join (Done.join RowsF1N200L216 RowsF1N200L218) (Done.join RowsF1N200L220 RowsF1N200L222)) (Done.join (Done.join RowsF1N200L224 RowsF1N200L226) (Done.join RowsF1N200L228 RowsF1N200L230))))

#print axioms FivePairs.CornerBatches.RowsF1N200
end FivePairs.CornerBatches
