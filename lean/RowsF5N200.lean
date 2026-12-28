module

public import CornerBatches

@[expose] public section
namespace FivePairs.CornerBatches
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem RowsF5N200L200 : Done (1) 1 corner5 200 2 := ⟨by decide +kernel⟩
private theorem RowsF5N200L202 : Done (1) 1 corner5 202 2 := ⟨by decide +kernel⟩
private theorem RowsF5N200L204 : Done (1) 1 corner5 204 2 := ⟨by decide +kernel⟩
private theorem RowsF5N200L206 : Done (1) 1 corner5 206 2 := ⟨by decide +kernel⟩
private theorem RowsF5N200L208 : Done (1) 1 corner5 208 2 := ⟨by decide +kernel⟩
private theorem RowsF5N200L210 : Done (1) 1 corner5 210 2 := ⟨by decide +kernel⟩
private theorem RowsF5N200L212 : Done (1) 1 corner5 212 2 := ⟨by decide +kernel⟩
private theorem RowsF5N200L214 : Done (1) 1 corner5 214 2 := ⟨by decide +kernel⟩
private theorem RowsF5N200L216 : Done (1) 1 corner5 216 2 := ⟨by decide +kernel⟩
private theorem RowsF5N200L218 : Done (1) 1 corner5 218 2 := ⟨by decide +kernel⟩
private theorem RowsF5N200L220 : Done (1) 1 corner5 220 2 := ⟨by decide +kernel⟩
private theorem RowsF5N200L222 : Done (1) 1 corner5 222 2 := ⟨by decide +kernel⟩
private theorem RowsF5N200L224 : Done (1) 1 corner5 224 2 := ⟨by decide +kernel⟩
private theorem RowsF5N200L226 : Done (1) 1 corner5 226 2 := ⟨by decide +kernel⟩
private theorem RowsF5N200L228 : Done (1) 1 corner5 228 2 := ⟨by decide +kernel⟩
private theorem RowsF5N200L230 : Done (1) 1 corner5 230 2 := ⟨by decide +kernel⟩

theorem RowsF5N200 : Done (1) 1 corner5 200 32 :=
  (Done.join (Done.join (Done.join (Done.join RowsF5N200L200 RowsF5N200L202) (Done.join RowsF5N200L204 RowsF5N200L206)) (Done.join (Done.join RowsF5N200L208 RowsF5N200L210) (Done.join RowsF5N200L212 RowsF5N200L214))) (Done.join (Done.join (Done.join RowsF5N200L216 RowsF5N200L218) (Done.join RowsF5N200L220 RowsF5N200L222)) (Done.join (Done.join RowsF5N200L224 RowsF5N200L226) (Done.join RowsF5N200L228 RowsF5N200L230))))

#print axioms FivePairs.CornerBatches.RowsF5N200
end FivePairs.CornerBatches
