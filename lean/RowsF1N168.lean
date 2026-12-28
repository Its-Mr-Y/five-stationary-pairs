module

public import CornerBatches

@[expose] public section
namespace FivePairs.CornerBatches
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem RowsF1N168L168 : Done (-1) 1 corner1 168 2 := ⟨by decide +kernel⟩
private theorem RowsF1N168L170 : Done (-1) 1 corner1 170 2 := ⟨by decide +kernel⟩
private theorem RowsF1N168L172 : Done (-1) 1 corner1 172 2 := ⟨by decide +kernel⟩
private theorem RowsF1N168L174 : Done (-1) 1 corner1 174 2 := ⟨by decide +kernel⟩
private theorem RowsF1N168L176 : Done (-1) 1 corner1 176 2 := ⟨by decide +kernel⟩
private theorem RowsF1N168L178 : Done (-1) 1 corner1 178 2 := ⟨by decide +kernel⟩
private theorem RowsF1N168L180 : Done (-1) 1 corner1 180 2 := ⟨by decide +kernel⟩
private theorem RowsF1N168L182 : Done (-1) 1 corner1 182 2 := ⟨by decide +kernel⟩
private theorem RowsF1N168L184 : Done (-1) 1 corner1 184 2 := ⟨by decide +kernel⟩
private theorem RowsF1N168L186 : Done (-1) 1 corner1 186 2 := ⟨by decide +kernel⟩
private theorem RowsF1N168L188 : Done (-1) 1 corner1 188 2 := ⟨by decide +kernel⟩
private theorem RowsF1N168L190 : Done (-1) 1 corner1 190 2 := ⟨by decide +kernel⟩
private theorem RowsF1N168L192 : Done (-1) 1 corner1 192 2 := ⟨by decide +kernel⟩
private theorem RowsF1N168L194 : Done (-1) 1 corner1 194 2 := ⟨by decide +kernel⟩
private theorem RowsF1N168L196 : Done (-1) 1 corner1 196 2 := ⟨by decide +kernel⟩
private theorem RowsF1N168L198 : Done (-1) 1 corner1 198 2 := ⟨by decide +kernel⟩

theorem RowsF1N168 : Done (-1) 1 corner1 168 32 :=
  (Done.join (Done.join (Done.join (Done.join RowsF1N168L168 RowsF1N168L170) (Done.join RowsF1N168L172 RowsF1N168L174)) (Done.join (Done.join RowsF1N168L176 RowsF1N168L178) (Done.join RowsF1N168L180 RowsF1N168L182))) (Done.join (Done.join (Done.join RowsF1N168L184 RowsF1N168L186) (Done.join RowsF1N168L188 RowsF1N168L190)) (Done.join (Done.join RowsF1N168L192 RowsF1N168L194) (Done.join RowsF1N168L196 RowsF1N168L198))))

#print axioms FivePairs.CornerBatches.RowsF1N168
end FivePairs.CornerBatches
