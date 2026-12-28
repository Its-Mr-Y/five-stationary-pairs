module

public import ChartTables
public import ChartLoad
public import ChartSpeed

/-! Certify both compact signs, all eleven slopes and both orientations.
The table reader proposes the integers. ChartLoad.check recomputes the
Kronecker evaluation and verifies every lane in the kernel. -/
@[expose] public section
namespace FivePairs.ChartData
open ChartSpeed Cover

def roots (negative : Bool) : Roots :=
  fun k pos => (1,row ((if negative then minus else plus) k) pos)

def orientation (negative : Bool) : ℤ := if negative then -1 else 1
def compact (pos : Bool) : ℤ := if pos then 1 else -1

def check (negative : Bool) (k : ℕ) (pos : Bool) := ChartLoad.check (shift k)
  (orientation negative) k (compact pos) ((roots negative k pos).2)

theorem ready {negative : Bool} (ok : ∀ k < 11, ∀ pos, check negative k pos = true) :
    ChartTraversal.Ready (orientation negative) (ChartSpeed.bank (roots negative)) := by
  intro k h pos
  have hσ : (orientation negative).natAbs = 1 := by cases negative <;> decide
  have hs : (compact pos).natAbs = 1 := by cases pos <;> decide
  have he : ChartTraversal.sign pos = (compact pos:ℝ) := by
    cases pos <;> simp [ChartTraversal.sign,compact]
  rw [he]
  exact ChartLoad.rootRows hσ hs (ok k h pos)

set_option maxHeartbeats 20000000
set_option maxRecDepth 65536

private theorem checkP0P : check false 0 true = true := by decide +kernel
private theorem checkP0N : check false 0 false = true := by decide +kernel
private theorem checkP1P : check false 1 true = true := by decide +kernel
private theorem checkP1N : check false 1 false = true := by decide +kernel
private theorem checkP2P : check false 2 true = true := by decide +kernel
private theorem checkP2N : check false 2 false = true := by decide +kernel
private theorem checkP3P : check false 3 true = true := by decide +kernel
private theorem checkP3N : check false 3 false = true := by decide +kernel
private theorem checkP4P : check false 4 true = true := by decide +kernel
private theorem checkP4N : check false 4 false = true := by decide +kernel
private theorem checkP5P : check false 5 true = true := by decide +kernel
private theorem checkP5N : check false 5 false = true := by decide +kernel
private theorem checkP6P : check false 6 true = true := by decide +kernel
private theorem checkP6N : check false 6 false = true := by decide +kernel
private theorem checkP7P : check false 7 true = true := by decide +kernel
private theorem checkP7N : check false 7 false = true := by decide +kernel
private theorem checkP8P : check false 8 true = true := by decide +kernel
private theorem checkP8N : check false 8 false = true := by decide +kernel
private theorem checkP9P : check false 9 true = true := by decide +kernel
private theorem checkP9N : check false 9 false = true := by decide +kernel
private theorem checkP10P : check false 10 true = true := by decide +kernel
private theorem checkP10N : check false 10 false = true := by decide +kernel

theorem readyP : ChartTraversal.Ready (1) (ChartSpeed.bank (roots false)) := by
  have h : ∀ k < 11, ∀ pos, check false k pos = true := by
    intro k hk pos
    rcases k with _|_|_|_|_|_|_|_|_|_|_|k
    · cases pos
      · exact checkP0N
      · exact checkP0P
    · cases pos
      · exact checkP1N
      · exact checkP1P
    · cases pos
      · exact checkP2N
      · exact checkP2P
    · cases pos
      · exact checkP3N
      · exact checkP3P
    · cases pos
      · exact checkP4N
      · exact checkP4P
    · cases pos
      · exact checkP5N
      · exact checkP5P
    · cases pos
      · exact checkP6N
      · exact checkP6P
    · cases pos
      · exact checkP7N
      · exact checkP7P
    · cases pos
      · exact checkP8N
      · exact checkP8P
    · cases pos
      · exact checkP9N
      · exact checkP9P
    · cases pos
      · exact checkP10N
      · exact checkP10P
    · omega
  simpa [orientation] using ready h

#print axioms FivePairs.ChartData.readyP

private theorem checkM0P : check true 0 true = true := by decide +kernel
private theorem checkM0N : check true 0 false = true := by decide +kernel
private theorem checkM1P : check true 1 true = true := by decide +kernel
private theorem checkM1N : check true 1 false = true := by decide +kernel
private theorem checkM2P : check true 2 true = true := by decide +kernel
private theorem checkM2N : check true 2 false = true := by decide +kernel
private theorem checkM3P : check true 3 true = true := by decide +kernel
private theorem checkM3N : check true 3 false = true := by decide +kernel
private theorem checkM4P : check true 4 true = true := by decide +kernel
private theorem checkM4N : check true 4 false = true := by decide +kernel
private theorem checkM5P : check true 5 true = true := by decide +kernel
private theorem checkM5N : check true 5 false = true := by decide +kernel
private theorem checkM6P : check true 6 true = true := by decide +kernel
private theorem checkM6N : check true 6 false = true := by decide +kernel
private theorem checkM7P : check true 7 true = true := by decide +kernel
private theorem checkM7N : check true 7 false = true := by decide +kernel
private theorem checkM8P : check true 8 true = true := by decide +kernel
private theorem checkM8N : check true 8 false = true := by decide +kernel
private theorem checkM9P : check true 9 true = true := by decide +kernel
private theorem checkM9N : check true 9 false = true := by decide +kernel
private theorem checkM10P : check true 10 true = true := by decide +kernel
private theorem checkM10N : check true 10 false = true := by decide +kernel

theorem readyM : ChartTraversal.Ready (-1) (ChartSpeed.bank (roots true)) := by
  have h : ∀ k < 11, ∀ pos, check true k pos = true := by
    intro k hk pos
    rcases k with _|_|_|_|_|_|_|_|_|_|_|k
    · cases pos
      · exact checkM0N
      · exact checkM0P
    · cases pos
      · exact checkM1N
      · exact checkM1P
    · cases pos
      · exact checkM2N
      · exact checkM2P
    · cases pos
      · exact checkM3N
      · exact checkM3P
    · cases pos
      · exact checkM4N
      · exact checkM4P
    · cases pos
      · exact checkM5N
      · exact checkM5P
    · cases pos
      · exact checkM6N
      · exact checkM6P
    · cases pos
      · exact checkM7N
      · exact checkM7P
    · cases pos
      · exact checkM8N
      · exact checkM8P
    · cases pos
      · exact checkM9N
      · exact checkM9P
    · cases pos
      · exact checkM10N
      · exact checkM10P
    · omega
  simpa [orientation] using ready h

#print axioms FivePairs.ChartData.readyM


#print axioms FivePairs.ChartData.ready
end FivePairs.ChartData
