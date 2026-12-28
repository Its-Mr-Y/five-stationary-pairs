module

import OrbitChecks
import Lean.Elab.Command
import Lean.Util.CollectAxioms

/-!
Run `lake env lean Audit.lean` after building `OrbitChecks`.
Check the transitive axiom dependencies of every public theorem in
the FivePairs namespace, including dependencies through private proofs.
The count includes generated declarations such as equation lemmas.
This checks axiom usage. Hypotheses in theorem statements still apply.
-/

open Lean

set_option maxHeartbeats 0 in
run_cmd do
  let env ← getEnv
  let names := env.constants.fold (init := #[]) fun acc n info =>
    if (`FivePairs).isPrefixOf n && !isPrivateName n && (info.isTheorem || info.isAxiom)
    then acc.push n else acc
  for required in [``FivePairs.Exact164.simulation, ``FivePairs.Threshold.geometric_maximum,
      ``FivePairs.Results.three_maximum, ``FivePairs.Results.five_if_remaining,
      ``FivePairs.Ordinary.verified, ``FivePairs.CornerEval.corner7_verified,
      ``FivePairs.Checker.test, ``FivePairs.Checker.corners,
      ``FivePairs.CornerTables.five_if_remaining, ``FivePairs.FastInputs.tree_eq,
      ``FivePairs.Packed.Axis.checked_of_visit, ``FivePairs.Scan.five_if_remaining, ``FivePairs.Nonzero.coefficients,
      ``FivePairs.PackedBox.five, ``FivePairs.Bernstein.load_poly,
      ``FivePairs.goel_obtuse,
      ``FivePairs.obtuse_positive,
      ``FivePairs.sharp164,
      ``FivePairs.goel_obtuse_full_plan,
      ``FivePairs.original_checks,
      ``FivePairs.original_count,
      ``FivePairs.all_signs,
      ``FivePairs.five_full_plan,
      ``FivePairs.obtuse_multiplicity,
      ``FivePairs.obtuse_pairs,
      ``FivePairs.obtuse_five,
      ``FivePairs.ChartData.ordinary,
      ``FivePairs.Reachable.rescaled,
      ``FivePairs.ExtraFaces.complete,
      ``FivePairs.ExtraFaces.allCorners,
      ``FivePairs.ExtraFaces.count2,
      ``FivePairs.ExtraFaces.count6,
      ``FivePairs.StationaryLength.of_lengths,
      ``FivePairs.StationaryLength.isolated_of_finite,
      ``FivePairs.StationaryLength.double_ideal] do
    unless names.contains required do
      throwError "Missing expected theorem {required} in the audit"
  let allowed := #[``propext, ``Classical.choice, ``Quot.sound]
  for n in names do
    for a in ← collectAxioms n do
      unless allowed.contains a do
        throwError "{n} depends on the unapproved axiom {a}"
  logInfo m!"Checked {names.size} FivePairs theorem declarations including generated lemmas. All axioms are in {allowed}."
