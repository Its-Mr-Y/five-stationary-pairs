module

public import ChartTraversal
public meta import Lean.Elab.Term
public meta import Lean.Elab.BuiltinTerm

/-!
Read the existing signed little-endian numerators in orbit-checks/data.bin
and propose packed rows for the ordinary checker. This elaborator produces
only natural number literals. The proof of the rounding inequality must check
each proposed packed row against the polynomial constructed in Lean.
-/
namespace FivePairs.ChartData
open Lean Elab Term

@[expose] public section
def shift : ℕ → ℕ
  | 3 | 4 => 37
  | 7 | 8 => 34
  | 9 | 10 => 28
  | _ => 38

def multiplier (k : ℕ) : ℕ := 2^shift k

end

public meta def makeRows (negative : Bool) (k f : ℕ) : TermElabM Expr := do
  unless k < 11 do throwError "Invalid slope"
  let path := System.FilePath.mk (← getFileName)
  let dir := path.parent.getD "."
  let data ← IO.FS.readBinFile (dir / ".." / "orbit-checks" / "data.bin")
  unless data.size == 22 * 7260 * 48 do throwError "Unexpected coefficient count"
  let bases := #[252,28,7,3,2,2]
  let mut ws := Array.replicate 6 (0 : Nat)
  let a := if negative then 11+k else k
  let weights9 := #[1,9,36,84,126,126,84,36,9,1]
  let weights5 := #[1,5,10,10,5,1]
  let weights10 := #[1,10,45,120,210,252,210,120,45,10,1]
  for j in [:7260] do
    let i := 7259-j
    let den := weights9[i/726]! * weights5[i/121%6]! *
      weights10[i/11%11]! * weights10[i%11]!
    let start := (a*7260+i)*48
    for z in [:6] do
      let mut v := 0
      for t in [:8] do
        v := (v <<< 8) + data[start+8*z+(7-t)]!.toNat
      let x : Int := if v < 2^63 then v else (v:Int) - 2^64
      let n := (x.natAbs * bases[z]! * 2^f) / den
      unless n ≤ 2^61 do throwError "Input out of range"
      let u := if x < 0 then 2^62 - n else 2^62+n
      ws := ws.set! (5-z) ((ws[5-z]! <<< 64) + u)
  let mut rest := mkApp (mkConst ``List.nil [Level.zero]) (mkConst ``Nat)
  for w in ws.reverse do
    rest := mkApp3 (mkConst ``List.cons [Level.zero]) (mkConst ``Nat) (mkRawNatLit w) rest
  return rest

elab "chart_word% " a:num k:num f:num : term => makeRows (a.getNat != 0) k.getNat f.getNat

@[expose] public section

/-- The negative compact chart flips the even rows before subdivision.
All proposed input rows of both signs are subject to the same check. -/
def row (xs : List ℕ) (pos : Bool) (j : ℕ) : ℕ :=
  let w := xs[j]?.getD 0
  if !pos && j % 2 == 0 then Packed.repeatLane 7260 (2^63) - w else w

def input (xs : List ℕ) (pos : Bool) :=
  ChartTraversal.fromWords 1 (row xs pos)

end
end FivePairs.ChartData
