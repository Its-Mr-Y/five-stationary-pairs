module

public import Cover
public meta import Lean.Elab.Term
public meta import Lean.Elab.BuiltinTerm

/-! Convert the two published preorder traces into closed Lean terms.
The elaborator only constructs data. The kernel checks the resulting trees. -/

namespace FivePairs.Cover
open Lean Elab Term

public meta def parsePlans (s : String) : Except String (List Expr) := do
  let mut ts := []
  for c in s.toList.reverse do
    if c.isWhitespace then continue
    if c == 'C' then ts := Lean.mkConst ``Plan.corner :: ts
    else if c == 'Z' then ts := Lean.mkConst ``Plan.collar :: ts
    else if 'a' ≤ c && c ≤ 'k' then
      ts := mkApp (Lean.mkConst ``Plan.ordinary) (mkRawNatLit (c.toNat-97)) :: ts
    else if '0' ≤ c && c ≤ '4' then
      match ts with
      | l :: r :: rest =>
        ts := mkApp3 (Lean.mkConst ``Plan.split) (mkRawNatLit (c.toNat-48)) l r :: rest
      | _ => throw "Incomplete tree"
    else throw "Unrecognized label"
  return ts

public meta def readPlan (rescaled : Bool) (i : Nat) : TermElabM Expr := do
  let s := if rescaled then include_str "corner.txt" else include_str "../review/plan.txt"
  let .ok ts := parsePlans s | throwError "Malformed subdivision instructions"
  unless ts.length == (if rescaled then 8 else 2) do throwError "Unexpected chart count"
  let some t := ts[i]? | throwError "Chart index out of range"
  return t

elab "ordinary_tree% " i:num : term => readPlan false i.getNat
elab "corner_tree% " i:num : term => readPlan true i.getNat
end FivePairs.Cover
