# Lean proofs for five stationary pairs

**Partial formalization.** The main checked implication is about a real polynomial. If the normalized fourth derivative of a monic degree-nine polynomial has positive derivative at each of its real zeros, the original polynomial has at most five real roots, counted with multiplicity. The hypotheses still have to be proved for the orbital problem.

[Read the manuscript](../five-pairs.md) · [View the PDF](../pdf/parabolic-orbits.pdf) · [Inspect the integer computations](../review/) · [Read the construction](../review/extension.md)

## What Lean checks

| Source | Result | Where the proof stops |
| --- | --- | --- |
| [FivePairs.lean](FivePairs.lean), §2 | `five_of_quintic` verifies the normalization $Q^{(4)}=24P$. Two upward crossings force an intervening root. If every real root is an upward crossing there is at most one, and it is simple. Four applications of Rolle’s theorem with multiplicity give the bound. | The coefficients are arbitrary reals. Constructing the resultant and relating its roots to local intersection multiplicities require separate arguments. |
| [Compact.lean](Compact.lean) and [OrbitChecks.lean](OrbitChecks.lean), §4 | `five_of_certificates` proves that two finite Bernstein sign certificates at a common projection suffice. Both half-lines, the polynomial and derivative formulas, the leaf tests and the induction over both children at every split are checked. | A certificate for a fixed polynomial is a hypothesis. The files do not generate these proofs from the multivariate coefficient tables or the stored subdivision plan. |
| [FivePairs.lean](FivePairs.lean), §5 | `Rescaling.five_of_rescaled` checks the scaled polynomial, the lower bound for its derivative and the sufficient tests for the whole real line or the two tails. | The inequalities on each parameter box and the test on any remaining bounded interval are hypotheses. |
| [Construction.lean](Construction.lean), supplement | `initial_contact` gives a positive contact point with negative slope for $0<a<5/(3\sqrt 3)$ and $n>0$, $n^2=1-a^2$. `endpoint_unique` proves that the two specialized real cubics at the endpoint have exactly the solution $(\sqrt 2/4,0)$. | The perturbation producing five distinct pairs and the local multiplicity at the endpoint are still informal. This example does not establish a universal angular cutoff. |

The geometry, selection of projections, parameter coverage, reconstruction of the coefficients, actual numerical certificates and [near-opposition argument](../parabolas.md) remain outside the formal proof. The [external replay](../review/run_all.py) checks computational evidence separately. Its output is never imported into Lean as a theorem.

## Reproduce

Install [Lean with Elan and Lake](https://lean-lang.org/install/) and Git. From this repository’s root run the following commands. The first run fetches the pinned toolchain and dependencies. Downloading the compiled library files can take several minutes.

~~~sh
cd lean
lake exe cache get Mathlib.Analysis.Calculus.LocalExtr.Polynomial Mathlib.Tactic.Linarith Mathlib.Tactic.Ring Mathlib.Tactic.Positivity Mathlib.Tactic.FieldSimp Mathlib.Tactic.NormNum
lake build
lake env lean OrbitChecks.lean
~~~

The [toolchain](lean-toolchain) selects Lean 4.37.1. The [manifest](lake-manifest.json) pins [Mathlib v4.37.1](https://github.com/leanprover-community/mathlib4/tree/58f6e1abecd1dd1ec62c854c5c1d0aa266502bcf) and its dependencies. The root-count argument uses Mathlib’s [Rolle inequality for polynomials](https://github.com/leanprover-community/mathlib4/blob/58f6e1abecd1dd1ec62c854c5c1d0aa266502bcf/Mathlib/Analysis/Calculus/LocalExtr/Polynomial.lean#L73-L79).

The [build log](build.log) records the successful check. The last command prints the [axiom dependencies](https://lean-lang.org/doc/reference/latest/Axioms/) of the main results. Each should report only `propext`, `Classical.choice` and `Quot.sound`. A theorem’s hypotheses appear in its statement, so reading the statement is essential even when this list is clean.

## Next verification step

Start with one accepted ordinary box from the [integer replay](../review/IntegerReplay.cs). A checker in Lean would need to reconstruct its coefficients, bound them over that box and produce both signs’ certificates with a common slope. Extending that check to the complete partition would address one part of the computational gap. The geometry and the exceptional regions would still require their own proofs.
