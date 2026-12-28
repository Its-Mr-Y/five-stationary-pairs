import FastInputs
import CornerTables

/-! Independent execution of the Lean definitions. This file does not
declare any theorem about the result of a run. -/

open FivePairs FivePairs.Cover

def replayFace (sg : ℤ) (face : ℕ) (p : Plan) : IO Unit := do
  let start ← IO.monoMsNow
  unless FastInputs.tree CornerTables.bank sg face unitBox p do
    throw (IO.userError s!"Failed face {face}, orientation {sg}")
  let stop ← IO.monoMsNow
  IO.println s!"Passed face {face}, orientation {sg}, {p.count} boxes, {stop-start} ms"
  (← IO.getStdout).flush

def main : IO Unit := do
  replayFace (-1) 0 corner0
  replayFace (-1) 1 corner1
  replayFace (-1) 3 corner3
  replayFace 1 0 corner4
  replayFace 1 1 corner5
  replayFace 1 3 corner7
  replayFace 1 2 corner6
  replayFace (-1) 2 corner2
  IO.println "All eight rescaled faces passed."
