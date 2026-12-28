module

public import CornerBatches

@[expose] public section
namespace FivePairs.CornerBatches
open Cover
set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private theorem RowsF5N168L168 : Done (1) 1 corner5 168 2 := ⟨by decide +kernel⟩
private theorem RowsF5N168L170 : Done (1) 1 corner5 170 2 := ⟨by decide +kernel⟩
private theorem RowsF5N168L172 : Done (1) 1 corner5 172 2 := ⟨by decide +kernel⟩
private theorem RowsF5N168L174 : Done (1) 1 corner5 174 2 := ⟨by decide +kernel⟩
private theorem RowsF5N168L176 : Done (1) 1 corner5 176 2 := ⟨by decide +kernel⟩
private theorem RowsF5N168L178 : Done (1) 1 corner5 178 2 := ⟨by decide +kernel⟩
private theorem RowsF5N168L180 : Done (1) 1 corner5 180 2 := ⟨by decide +kernel⟩
private theorem RowsF5N168L182 : Done (1) 1 corner5 182 2 := ⟨by decide +kernel⟩
private theorem RowsF5N168L184 : Done (1) 1 corner5 184 2 := ⟨by decide +kernel⟩
private theorem RowsF5N168L186 : Done (1) 1 corner5 186 2 := ⟨by decide +kernel⟩
private theorem RowsF5N168L188 : Done (1) 1 corner5 188 2 := ⟨by decide +kernel⟩
private theorem RowsF5N168L190 : Done (1) 1 corner5 190 2 := ⟨by decide +kernel⟩
private theorem RowsF5N168L192 : Done (1) 1 corner5 192 2 := ⟨by decide +kernel⟩
private theorem RowsF5N168L194 : Done (1) 1 corner5 194 2 := ⟨by decide +kernel⟩
private theorem RowsF5N168L196 : Done (1) 1 corner5 196 2 := ⟨by decide +kernel⟩
private theorem RowsF5N168L198 : Done (1) 1 corner5 198 2 := ⟨by decide +kernel⟩

theorem RowsF5N168 : Done (1) 1 corner5 168 32 :=
  (Done.join (Done.join (Done.join (Done.join RowsF5N168L168 RowsF5N168L170) (Done.join RowsF5N168L172 RowsF5N168L174)) (Done.join (Done.join RowsF5N168L176 RowsF5N168L178) (Done.join RowsF5N168L180 RowsF5N168L182))) (Done.join (Done.join (Done.join RowsF5N168L184 RowsF5N168L186) (Done.join RowsF5N168L188 RowsF5N168L190)) (Done.join (Done.join RowsF5N168L192 RowsF5N168L194) (Done.join RowsF5N168L196 RowsF5N168L198))))

#print axioms FivePairs.CornerBatches.RowsF5N168
end FivePairs.CornerBatches
