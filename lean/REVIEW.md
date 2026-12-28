# Review notes for the obtuse bound

The aim was to find failures of the formal argument, especially gaps between the Lean statement and the mathematics in [Goel’s version 2](https://github.com/david44hello/paper_confocal-conics-stationary-points/blob/v2/tex/P056_v2.tex#L1079-L1083). Separate FreeHand sessions running Astra 6.3 inspected the sources. This page summarizes their objections, the subsequent changes and the limits of those checks. These were AI reviews within the project. They do not establish historical priority or constitute external peer review.

## Does a normalized length bound answer the question?

The first review found that a bound for normalized polynomial quotients and a separate count of physical points did not by themselves identify the sum in [Goel's definition](https://github.com/david44hello/paper_confocal-conics-stationary-points/blob/v2/tex/P056_v2.tex#L239-L247). This mattered for singular stationary pairs.

The revised proof constructs the ring of germs of complex analytic functions at each parameter pair in [AnalyticGerm.lean](AnalyticGerm.lean). It uses the physical partial derivatives in both orders in [GermGeometry.lean](GermGeometry.lean). [GermTotal.lean](GermTotal.lean) proves that multiplying both partials by two preserves the ideal. The dimension comparison in [GermBound.lean](GermBound.lean) goes from a finite polynomial quotient **onto** the local algebra. Surjectivity supplies the required upper bound. Equality of these two constructions is not needed.

A fresh review examined the changes of scale and curve order, repeated projections, singularities, the neighborhood used for isolation and the possibility of vacuous dimension bounds. It found no counterexample. In particular, Lean’s `finrank` alone would be inadequate for an infinite-dimensional quotient. [ConjectureObtuse](Isolation.lean) explicitly requires `Module.Finite` at every pair. The sum uses the entire subtype of real stationary solutions. Isolation is asserted at members of that subtype, which supply the zero equations.

The reviewer also recommended showing that each contribution is positive. [GermPositive.lean](GermPositive.lean) evaluates a germ identity at the stationary point to show the ideal cannot contain one. [GermSharp.lean](GermSharp.lean) uses this positivity to show that the example with five distinct pairs attains the multiplicity bound. See `sharp164` in [Upper.lean](Upper.lean) for the result with the bound discharged.

## Could a subdivision miss a solution?

The first review checked the two ordinary orientations, the signs of the compact coordinate, the slope changes and the exceptional region. The shorter proof needs only 2,110 of the 16,479 leaves on the two positive rescaling faces. A rejected cell can contain configurations elsewhere. The proof in [ReachableDomain.lean](ReachableDomain.lean) shows why no point sent here by the original exceptional region can require that cell.

For a separate check on that reduction, [FullPlan.lean](FullPlan.lean) uses all 16,479 of these leaves. [ExtraFaces.lean](ExtraFaces.lean) accounts for descendants of every excluded ancestor, proves the complementary counts and establishes coverage. The root proofs force the pieces to fit the original subdivision. This second route shares the underlying analytic and arithmetic lemmas with the first.

## Can a successful build miss the final theorem?

Both reviewers flagged that the earlier entry point did not include the new proofs during development. [OrbitChecks.lean](OrbitChecks.lean) now imports both routes and [Audit.lean](Audit.lean) rejects a missing final declaration. The audit checks all public theorems in the project namespace, including their transitive dependencies.

A useful external review starts by reading [the statement](Isolation.lean), the [geometry](Geometry.lean), and the [definition of the sum](GermTotal.lean). Then [rebuild the sources](README.md#reproduce-the-build) and inspect the output of the axiom audit. A kernel check establishes the encoded proposition. Deciding whether that proposition captures the intended mathematical question still calls for a reader’s judgment.
