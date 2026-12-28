# Lean proofs for stationary pairs on confocal parabolas

**Lean proves the obtuse case of Goel’s Conjecture 6.2.** Start with [the statement](Isolation.lean), [the final theorem](Upper.lean), and [the original checklist](FullPlan.lean). Each of the 27,708 previously open sign checks is discharged. The formal result is available for independent review. Human peer review and questions of priority are separate.

[Manuscript](../five-pairs.md) · [Goel’s Conjecture 6.2](https://github.com/david44hello/paper_confocal-conics-stationary-points/blob/v2/tex/P056_v2.tex#L1079-L1083) · [Proof of the symmetric threshold](Threshold.md) · [Near-opposition proof](NearOpposition.md) · [Build and audit log](build.log) · [Review notes](REVIEW.md) · [Sources](../SOURCES.md)

## What is proved

Write $\theta$ for the angle between the two periapsis directions, $a=-\cos\theta$, $n=\sqrt{1-a^2}$, and $h^2$ for the ratio of periapsis distances. The variables $b,d,W$ specify the orientation of the planes as in [Section 1](../five-pairs.md#1-equations-and-sharpness). A stationary pair is a pair of points at which the squared distance is stationary under independent motion on each parabola.

| Result with no unproved sign assumptions | Lean theorem in the FivePairs namespace |
| --- | --- |
| For every strictly obtuse configuration and arbitrary positive scales, all real stationary pairs form a finite set. Each is isolated over the complex numbers and contributes positively to the sum of local dimensions, which is at most five. | [goel_obtuse, obtuse_positive and obtuse_pairs](Upper.lean) |
| At exactly 164.2° and $h^2=0.6494095520738123$, there exist confocal parabolas with exactly five distinct stationary pairs, all with nonsingular Hessian. The decimal inputs are exact rationals and $M=5$. | [Exact164.simulation](Exact164.lean) and [sharp164](Upper.lean) |
| At each angle strictly between 90° and $\theta_*=\arccos(-5/(3\sqrt3))$, some choice of planes and ratio gives exactly five distinct nondegenerate pairs. | [Geometry.five_at_angle](Angles.lean), [Geometry.five_stationary_pairs](Realization.lean) |
| In the symmetric family the maximum number of distinct pairs over all positive ratios is five below $\theta_*$ and three at and above it, for obtuse angles strictly less than 180°. | [Threshold.geometric_maximum](Threshold.lean) |
| For $b=1,d=W=0$, the sum of local complex lengths at the real pairs is at most five. At $\theta_*$ and $h^2=3\sqrt3/8$ there is one real solution of length five. | [Symmetric.five and endpoint_length](Symmetric.lean), [Construction.endpoint_unique](Construction.lean), [Endpoint.complex_multiplicity](Endpoint.lean) |
| If $0 < 1+\cos\theta \le 10^{-5}$, the maximum over all planes is three for **each** choice of the two positive distances. The normalized system has total real-point length at most three. | [Results.three_maximum](Results.lean), [NearOpposition.three_lengths](NearOpposition.lean), [Axial.three_pairs](Axial.lean) |
| A bound of five with multiplicity holds for $0<h\le 1/8$, $\lvert b\rvert\le 1/8$, $\lvert d\rvert,\lvert W\rvert\le 1$ for every obtuse angle. Another verified region allows changes up to $10^{-6}$ in each of $(a,n,h,b,d,W)$ around $(1/2,\sqrt3/2,1/2,1,0,0)$. | [Results.small_ratio](Results.lean), [Box120.five](Box120.lean) |
| Every configuration in the full obtuse domain has at most nine distinct real pairs and the normalized total length is at most nine. | [Domain.nine_points and nine_lengths](Bridge.lean) |

The symmetric family has $W=0$ with either $b^2=1,d=0$ or $d^2=1,b=0$. One orbital plane contains both periapsis directions and the other transverse direction is normal to that plane. The value $\theta_*\approx164.20683095^\circ$ is a threshold **within this family**. A universal threshold at that angle remains open here. The exact existence proof concerns real geometry. It makes no claim about the browser’s floating-point solver.

## The final statement and its scope

[Upper.lean](Upper.lean) contains the theorem to review.

~~~lean
theorem FivePairs.goel_obtuse : FivePairs.StationaryLength.ConjectureObtuse
~~~

Open [Isolation.lean](Isolation.lean) for the expanded statement. For **every** pair of orthonormal frames in three-dimensional Euclidean space with $-1 < u_1 \cdot u_2 < 0$, and arbitrary positive scales in either order, it gives a finite set of all real stationary parameter pairs. Every such pair is isolated among nearby complex solutions. The sum of their local complex dimensions is at most five. [GermTotal.lean](GermTotal.lean) defines the sum $M$ using the quotient of the ring of holomorphic germs by the two partial derivatives. The scaled energy used here is a quarter of squared distance. Multiplying both derivatives by two gives Goel's convention and generates the same ideal, as shown by `double_ideal`.

This is the **strictly obtuse case** of [Conjecture 6.2](https://github.com/david44hello/paper_confocal-conics-stationary-points/blob/v2/tex/P056_v2.tex#L1079-L1083). Goel's Theorem C treats the complementary non-obtuse range. This project does not reprove Theorem C. The antiparallel case lies outside the conjecture.

There are two other useful entry points in [Upper.lean](Upper.lean). `obtuse_pairs` bounds the number of distinct physical point pairs. `obtuse_lengths` bounds the sum of stabilized polynomial lengths on normalized charts. Both allow projections of different pairs to coincide. The [sharpness proof](GermSharp.lean) combines the exact simulation example with positivity of the local dimensions. Its unconditional corollary `FivePairs.sharp164` in [Upper.lean](Upper.lean) gives five distinct pairs and $M=5$ at the stated inputs.

## Which boxes enter the proof

The [previous version](https://github.com/Its-Mr-Y/five-stationary-pairs/tree/43a5f99d6f5ddf35ae5619eb4f2fe57c43bd6440/lean) left 10,037 ordinary and 17,671 rescaled sign checks open. The final proof handles all ordinary leaves, including the three checked previously. For rescaled charts it first proves which boxes can be reached from the original domain.

| Region | Original leaves | Direct sign checks used | Excluded by proved inequalities |
| --- | ---: | ---: | ---: |
| Ordinary | 10,040 | 10,040 | 0 |
| Rescaled, both $E=1$ faces | 16,479 | 2,110 | 14,369 |
| Other six rescaled faces | 1,475 | 1,475 | 0 |
| Total | 27,994 | 13,625 | 14,369 |

### Why the exclusion is valid

On the $E=1$ face write $r=16R$. Every ordinary box delegated to the corner has $a,h\le 1/32$ and $3/8\le u\le7/16$. Thus $rA=16a\le 1/2$, $rH=16h\le 1/2$, and $1/\sqrt2+r/16=C(u)\le C(3/8)=55/73$. Since $1/\sqrt2>707/1000$, this gives $r<3/4$. [Reachable.keep_true](Reachable.lean) proves these inequalities are necessary and rejects a box only when its lower endpoints prove it disjoint. [Reachable.covered](Reachable.lean) follows a point through the original tree. The two retained counts, 1,266 and 844, are kernel computations. [ReachableDomain.lean](ReachableDomain.lean) proves that every exceptional point in the original chart satisfies the restriction. [RescaledAll.lean](RescaledAll.lean) joins these results with the six other faces.

### Full replay of the original checklist

[FullPlan.lean](FullPlan.lean) also takes a second route through the same projection and root bound. It includes a direct sign check on **every** extra leaf. The two routes share most of their mathematics and certificates.

| Previously outstanding | Now proved | Remaining |
| --- | ---: | ---: |
| Ordinary | 10,037 | 0 |
| Rescaled | 17,671 | 0 |
| **Total** | **27,708** | **0** |

[ExtraFaces.lean](ExtraFaces.lean) proves in Lean that the retained and extra lists partition the ordinary leaves of each face. The extra list lengths are 12,844 and 1,525. [SumSpeed.lean](SumSpeed.lean) specializes the coefficient sums and proves exact equality to the unspecialized Boolean test. At a leaf the checker may also use the original directed interval evaluation. Each has a proof that acceptance implies the required sign condition. [ExtraF2.lean](ExtraF2.lean) and [ExtraF6.lean](ExtraF6.lean) assemble the proofs along the actual branches, and [ExtraAll.lean](ExtraAll.lean) restores all eight faces.

`FivePairs.original_count` proves the sum of the two residual counts. `FivePairs.original_checks` proves the two previously missing hypotheses of [CornerTables.five_if_remaining](CheckSlopes.lean). `FivePairs.all_signs` states both full sets of sign inequalities. `FivePairs.goel_obtuse_full_plan` reaches exactly the same multiplicity statement as `goel_obtuse`. The [batch log](batches.tsv) records successful compiler invocations for the individual numerical modules. Ordinary leaves occur once per compact sign. The join files have no additional leaves assigned. The counts describe a chosen subdivision. A leaf is a closed box of parameters with a universal inequality, so these counts do not measure volume or represent samples of individual orbits.

## How the argument fits together

1. [Geometry.lean](Geometry.lean) proves the geometric parametrization, the stationary equations, the reduction by scale and order, and the two orientation charts. [Bridge.lean](Bridge.lean) converts a bound in the normalized charts to one on distinct physical point pairs.
2. [Slope.lean](Slope.lean) and [Cubic.lean](Cubic.lean) construct a degree-nine projection using a cubic Bézout matrix. [Presentation.lean](Presentation.lean) and [LocalProducts.lean](LocalProducts.lean) control multiplicities even when projected coordinates coincide.
3. [LocalLength.lean](LocalLength.lean) and [Multiplicity.lean](Multiplicity.lean) use the stabilized complex dimension of the quotient by $F,G,(X-r)^N,(Y-s)^N$ at each real solution $(r,s)$. They prove finiteness and stabilization. The normalized length bound and the physical distinct-point bound are separate statements.
4. [FivePairs.lean](FivePairs.lean) uses Rolle’s theorem with multiplicities. [Compact.lean](Compact.lean) and [Bernstein.lean](Bernstein.lean) justify testing two compact intervals and subdividing tensor controls. [NearOpposition.lean](NearOpposition.lean) discharges the region close to 180° by an analytic argument.
5. [KZero.lean](KZero.lean) proves the first five projected coefficient identities at slope zero. [Ordinary.lean](Ordinary.lean) and [Rescaled.lean](Rescaled.lean) certify inequalities using directed integer arithmetic. [Nonzero.lean](Nonzero.lean) and [Expanded.lean](Expanded.lean) establish exact formulas for the five leading coefficients after the monic term, for every real projection slope. [Cleared.lean](Cleared.lean) removes the ordinary chart denominators. [Checker.test](Checker.lean) proves a sufficient sign test using the resulting polynomials.
6. [ChartPolynomial.lean](ChartPolynomial.lean) proves the exact factored identities for all ordinary slopes. [ChartPacking.lean](ChartPacking.lean) establishes the positional encoding of the 7,260 tensor coefficients and a bound preventing adjacent digits from interfering. [ChartLoad.lean](ChartLoad.lean) checks both sides of the integer rounding inequality and proves the packed format has the stated coefficients. [ChartData.lean](ChartData.lean) reads [data.bin](../orbit-checks/data.bin) as a source of candidate integers. [ChartRoots.lean](ChartRoots.lean) checks both orientations, both chart signs and all eleven slopes against the polynomial identities. The independent construction in `ChartLoad.Generate` derives tables directly from the formulas.
7. [ChartTraversal.lean](ChartTraversal.lean) follows the original slopes, including changes between siblings. [ChartSpeed.lean](ChartSpeed.lean) proves an equivalent packed subdivision and the rule for joining certified child branches. The `Jobs` modules contain the closed checks. [OrdinaryAll.lean](OrdinaryAll.lean) combines the 44 signed traversals.
8. [CornerBatches.lean](CornerBatches.lean) and [Reachable.lean](Reachable.lean) prove the joining rules for the `RowsF` and `SignsF` modules. [FaceSum.lean](FaceSum.lean) proves the specialized $E=1$ evaluation. Powers of the nonnegative variables are accumulated over a common denominator. [FourFaces.lean](FourFaces.lean) and [RescaledAll.lean](RescaledAll.lean) assemble the face results.
9. [AnalyticGerm.lean](AnalyticGerm.lean) constructs actual holomorphic germs via equality on a neighborhood and proves Taylor decomposition and local invertibility. [GermBound.lean](GermBound.lean) derives a surjection from a stabilized polynomial quotient onto the local algebra. This gives the needed **upper** bound on its dimension. [GermGeometry.lean](GermGeometry.lean) transfers the gradient equations through changes of scale, parameter signs and curve order. [GermTotal.lean](GermTotal.lean) sums over all solutions and [Isolation.lean](Isolation.lean) proves complex isolation using nilpotence of both centered coordinates. [GermPositive.lean](GermPositive.lean) proves that evaluation at a stationary pair rules out a zero-dimensional local algebra.

## Running the separate rescaled checker

[FaceInputs.lean](FaceInputs.lean) proves directed bounds on the coordinates of each box, including the division and square roots. The integer rows at [slope 1](TableOne.lean), [slope 1/2](TableHalf.lean) and [slope 2](TableTwo.lean) are checked against the exact formulas. [CornerEval.opposite_slope](CornerEval.lean) handles sign changes. [Rows.lean](Rows.lean) proves that passing these tests implies the corresponding real inequalities.

[FastInputs.lean](FastInputs.lean) proves a faster evaluation method gives the same Boolean answer. [Checker.corners](Checker.lean) proves that a successful evaluation of the eight trees suffices. All 17,954 boxes passed in the [recorded execution](faces.log). The run can be reproduced after building with `lake env lean --run RunFaces.lean` from this directory. [RunFaces.lean](RunFaces.lean) exits with an error on any failed face. A run is separate computational evidence. Its output is never used as a theorem or added as an axiom.

## Reproduce the build

Use the complete checkout, including [review/plan.txt](../review/plan.txt), [corner.txt](corner.txt) and [orbit-checks/data.bin](../orbit-checks/data.bin). Install [Lean with Elan and Lake](https://lean-lang.org/install/), Git and Python 3.10 or newer. From the repository root, use the following commands.

~~~sh
cd lean
lake exe cache get
lake env python verify_all.py
~~~

[verify_all.py](verify_all.py) takes the local imports of [Audit.lean](Audit.lean), checks for missing modules, and compiles them with Lean in a fresh temporary directory. The last step runs the axiom audit. It uses one Lean process by default. This is a long calculation. Use `--jobs 2` for two workers if memory allows. Use `--list` to inspect the module order. A shorter run with `--target Upper` checks the first route only and skips the final audit.

For a smaller cache download on Windows use `pwsh -NoProfile -File ./verify.ps1 -FetchCache -CacheOnly` in the Lean directory in place of `lake exe cache get`. The standard Lake build is also available. On machines with limited memory prefer the Python driver to avoid many simultaneous compilations.

~~~sh
lake build
lake env lean OrbitChecks.lean
lake env lean Audit.lean
~~~

The [toolchain](lean-toolchain) selects Lean 4.37.1. The [manifest](lake-manifest.json) pins [Mathlib](https://github.com/leanprover-community/mathlib4/tree/58f6e1abecd1dd1ec62c854c5c1d0aa266502bcf) and its dependencies. [OrbitChecks.lean](OrbitChecks.lean) prints the final statements and key theorem dependencies. [Audit.lean](Audit.lean) checks all public FivePairs theorem declarations, including generated lemmas, for transitive dependencies outside `propext`, `Classical.choice` and `Quot.sound`. The [Lean validation guide](https://lean-lang.org/doc/reference/latest/ValidatingProofs/) explains why checking a theorem’s statement remains essential.

After a standard Lake build, `lake env leanchecker -v Upper FullPlan` loads each module’s imports and rechecks its own declarations with the Lean kernel. This additional check covers the named modules only. For a new check of all numerical proofs use the full source build above.
