# Lean proofs for stationary pairs on confocal parabolas

**The general five-pair upper bound remains conditional.** The project proves the exact 164.2° example, a sharp angle threshold for one family of planes, and an all-orientation theorem near opposition. The last theorem in [CheckSlopes.lean](CheckSlopes.lean) names the two outstanding sets of sign inequalities. A successful build leaves those hypotheses in place.

[Manuscript](../five-pairs.md) · [Goel’s Conjecture 6.2](https://github.com/david44hello/paper_confocal-conics-stationary-points/blob/v2/tex/P056_v2.tex#L1079-L1083) · [Proof of the symmetric threshold](Threshold.md) · [Near-opposition proof](NearOpposition.md) · [Build and audit log](build.log) · [Sources](../SOURCES.md)

## What is proved

Write $\theta$ for the angle between the two periapsis directions, $a=-\cos\theta$, $n=\sqrt{1-a^2}$, and $h^2$ for the ratio of periapsis distances. The variables $b,d,W$ specify the orientation of the planes as in [Section 1](../five-pairs.md#1-equations-and-sharpness). A stationary pair is a pair of points at which the squared distance is stationary under independent motion on each parabola.

| Result with no unproved sign assumptions | Lean theorem in the FivePairs namespace |
| --- | --- |
| At exactly 164.2° and $h^2=0.6494095520738123$, there exist confocal parabolas with exactly five distinct stationary pairs, all with nonsingular Hessian. The decimal inputs are exact rationals. | [Exact164.simulation](Exact164.lean) |
| At each angle strictly between 90° and $\theta_*=\arccos(-5/(3\sqrt3))$, some choice of planes and ratio gives exactly five distinct nondegenerate pairs. | [Geometry.five_at_angle](Angles.lean), [Geometry.five_stationary_pairs](Realization.lean) |
| In the symmetric family the maximum number of distinct pairs over all positive ratios is five below $\theta_*$ and three at and above it, for obtuse angles strictly less than 180°. | [Threshold.geometric_maximum](Threshold.lean) |
| For $b=1,d=W=0$, the sum of local complex lengths at the real pairs is at most five. At $\theta_*$ and $h^2=3\sqrt3/8$ there is one real solution of length five. | [Symmetric.five and endpoint_length](Symmetric.lean), [Construction.endpoint_unique](Construction.lean), [Endpoint.complex_multiplicity](Endpoint.lean) |
| If $0 < 1+\cos\theta \le 10^{-5}$, the maximum over all planes is three for **each** choice of the two positive distances. The normalized system has total real-point length at most three. | [Results.three_maximum](Results.lean), [NearOpposition.three_lengths](NearOpposition.lean), [Axial.three_pairs](Axial.lean) |
| A bound of five with multiplicity holds for $0<h\le 1/8$, $\lvert b\rvert\le 1/8$, $\lvert d\rvert,\lvert W\rvert\le 1$ for every obtuse angle. Another verified region allows changes up to $10^{-6}$ in each of $(a,n,h,b,d,W)$ around $(1/2,\sqrt3/2,1/2,1,0,0)$. | [Results.small_ratio](Results.lean), [Box120.five](Box120.lean) |
| Every configuration in the full obtuse domain has at most nine distinct real pairs and the normalized total length is at most nine. | [Domain.nine_points and nine_lengths](Bridge.lean) |

The symmetric family has $W=0$ with either $b^2=1,d=0$ or $d^2=1,b=0$. One orbital plane contains both periapsis directions and the other transverse direction is normal to that plane. The value $\theta_*\approx164.20683095^\circ$ is a threshold **within this family**. A universal threshold at that angle remains open here. The exact existence proof concerns real geometry. It makes no claim about the browser’s floating-point solver.

## What the full proof still requires

[CornerTables.five_if_remaining](CheckSlopes.lean) has the following type, with namespace qualifiers shortened.

~~~lean
(ordinary : Ordinary.Remaining) → (rescaled : CornerTables.Remaining) →
  Domain.AllLengths 5 ∧ Domain.GeometricBound 5
~~~

Each outstanding [Domain.Test](Domain.lean) must hold at **every physical point of a box**. It says that every real zero of the associated quintic has strictly positive derivative. The projection slope is specified by the tree. The arguments to the theorem remain genuine mathematical obligations even when the axiom audit passes.

| Recorded region | Sign-test leaves | Kernel-verified signs | Outstanding |
| --- | ---: | ---: | ---: |
| Ordinary charts | 10,040 | 3 | 10,037 |
| Rescaled charts | 17,954 | 283 | 17,671 |
| Total | 27,994 | 286 | 27,708 |

[PlanData.lean](PlanData.lean) checks both ordinary trees, all eight rescaled trees, and the original counts. [OrdinaryPlan.lean](OrdinaryPlan.lean) proves three ordinary leaves in the negative orientation chart. [CornerEval.lean](CornerEval.lean) proves both complete $E=-1$ faces, each a single leaf. [CheckZero.lean](CheckZero.lean) verifies 249 more boxes at slope zero. [CheckSlopes.lean](CheckSlopes.lean) verifies the 32 boxes with slopes $+1$ and $-2$. The only remaining corner slopes are $-1$, $+1/2$ and $-1/2$. [Ordinary.outstanding](OrdinaryPlan.lean) and [CornerTables.outstanding](CornerTables.lean) check the residual counts. The counts refer to this partition and do not measure the fraction of parameter space proved.

The [external integer replay](../review/run_all.py) remains separate evidence for the full calculation. Lean uses the [ordinary trace](../review/plan.txt) and [corner trace](corner.txt) as subdivision instructions. [PlanReader.lean](PlanReader.lean) converts them into terms so that the kernel can check their properties. The corner trace can be regenerated with [trace-corner.ps1](trace-corner.ps1). No prior success log supplies a proof.

## How the argument fits together

1. [Geometry.lean](Geometry.lean) proves the geometric parametrization, the stationary equations, the reduction by scale and order, and the two orientation charts. [Bridge.lean](Bridge.lean) converts a bound in the normalized charts to one on distinct physical point pairs.
2. [Slope.lean](Slope.lean) and [Cubic.lean](Cubic.lean) construct a degree-nine projection using a cubic Bézout matrix. [Presentation.lean](Presentation.lean) and [LocalProducts.lean](LocalProducts.lean) control multiplicities even when projected coordinates coincide.
3. [LocalLength.lean](LocalLength.lean) and [Multiplicity.lean](Multiplicity.lean) use the stabilized complex dimension of the quotient by $F,G,(X-r)^N,(Y-s)^N$ at each real solution $(r,s)$. They prove finiteness and stabilization. The normalized length bound and the physical distinct-point bound are separate statements.
4. [FivePairs.lean](FivePairs.lean) uses Rolle’s theorem with multiplicities. [Compact.lean](Compact.lean) and [Bernstein.lean](Bernstein.lean) justify testing two compact intervals and subdividing tensor controls. [NearOpposition.lean](NearOpposition.lean) discharges the region close to 180° by an analytic argument.
5. [KZero.lean](KZero.lean) proves the first five projected coefficient identities at slope zero. [Ordinary.lean](Ordinary.lean) and [Rescaled.lean](Rescaled.lean) certify inequalities using directed integer arithmetic. [Nonzero.lean](Nonzero.lean) and [Expanded.lean](Expanded.lean) establish exact formulas for the five leading coefficients after the monic term, for every real projection slope. [Cleared.lean](Cleared.lean) removes the ordinary chart denominators. [Checker.test](Checker.lean) proves a sufficient sign test using the resulting polynomials.
6. [LoadControls.lean](LoadControls.lean) verifies the conversion from sparse polynomials to rounded Bernstein coefficients. [Packed.lean](Packed.lean), [PackedTensor.lean](PackedTensor.lean) and [PackedAxis.lean](PackedAxis.lean) justify parallel integer midpoint and sign operations and subdivision along arbitrary axes for a fixed pair of tables. [PackedBox.lean](PackedBox.lean) checks one example with 7,260 copies of a common enclosure. The full varying coefficient table and its traversal through the parameter trees have yet to be certified.

## Running the rescaled checker

[FaceInputs.lean](FaceInputs.lean) proves directed bounds on the coordinates of each box, including the division and square roots. The integer rows at [slope 1](TableOne.lean), [slope 1/2](TableHalf.lean) and [slope 2](TableTwo.lean) are checked against the exact formulas. [CornerEval.opposite_slope](CornerEval.lean) handles sign changes. [Rows.lean](Rows.lean) proves that passing these tests implies the corresponding real inequalities.

[FastInputs.lean](FastInputs.lean) proves a faster evaluation method gives the same Boolean answer. [Checker.corners](Checker.lean) proves that a successful evaluation of the eight trees suffices. All 17,954 boxes passed in the [recorded execution](faces.log). The run can be reproduced after building with `lake env lean --run RunFaces.lean` from this directory. [RunFaces.lean](RunFaces.lean) exits with an error on any failed face. A run is separate computational evidence. Its output is never used as a theorem or added as an axiom.

## Reproduce the build

Install [Lean with Elan and Lake](https://lean-lang.org/install/) and Git. Use the complete checkout because the ordinary trace lives in the neighbouring `review/` directory. From the repository root, run the following commands.

~~~sh
cd lean
lake exe cache get
lake build
lake env lean OrbitChecks.lean
lake env lean Audit.lean
~~~

For a smaller download, [verify.ps1](verify.ps1) selects the imported Mathlib modules and their dependencies. Run `pwsh -NoProfile -File ./lean/verify.ps1 -FetchCache` from the repository root. Omit the final flag after the cache is populated.

The [toolchain](lean-toolchain) selects Lean 4.37.1. The [manifest](lake-manifest.json) pins [Mathlib](https://github.com/leanprover-community/mathlib4/tree/58f6e1abecd1dd1ec62c854c5c1d0aa266502bcf) and its dependencies. [OrbitChecks.lean](OrbitChecks.lean) prints key theorem dependencies and the conditional statements. [Audit.lean](Audit.lean) checks all public FivePairs theorem declarations, including generated lemmas, for transitive dependencies outside `propext`, `Classical.choice` and `Quot.sound`. The [Lean validation guide](https://lean-lang.org/doc/reference/latest/ValidatingProofs/) explains why checking a theorem’s statement remains essential.

For an additional kernel replay of the four named modules, run `lake env leanchecker -v Results Exact164 Threshold NearOpposition` in this directory. This mode loads each module’s imports and rechecks its own declarations. It uses the same Lean kernel. A successful replay preserves the hypotheses in the statements.
