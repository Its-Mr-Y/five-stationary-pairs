# Five stationary pairs

[Open the orbit simulation](https://its-mr-y.github.io/five-stationary-pairs/) · [Explore binary equilibria](https://its-mr-y.github.io/five-stationary-pairs/equilibria.html) · [Main PDF](pdf/parabolic-orbits.pdf) · [Extended proof](pdf/extension.pdf) · [Lean proofs](lean/) · [AI review and code](review/) · [Sources](SOURCES.md)

Imagine a straight segment connecting two parabolic orbits around the same star. At which positions does it meet both paths at right angles? Those pairs, together with intersections, are stationary points of the squared distance. Each point can move independently along its own orbit. No timing or collision prediction is implied.

This project presents an **AI-assisted computer proof for independent review**. For two confocal parabolas whose periapsis directions make an angle strictly between 90° and 180°, the sharp upper bound is **five real stationary pairs**, counted with local complex intersection multiplicity. This is the obtuse-angle case of [Conjecture 6.2 in Dave Goel’s revised preprint](https://github.com/david44hello/paper_confocal-conics-stationary-points/blob/v2/tex/P056_v2.tex#L1079-L1083) (version 2, 23 December 2026). The argument has not undergone external peer review. Historical priority is unverified.

**The [Lean proof](lean/) now establishes the obtuse case with multiplicities.** [FivePairs.goel_obtuse](lean/Upper.lean) proves that the full real stationary set is finite, each pair is isolated over the complex numbers, and their [local multiplicities](lean/GermTotal.lean) sum to at most five. [FullPlan.lean](lean/FullPlan.lean) also discharges all 27,708 sign checks left open in the earlier version. See the [verification record](lean/build.log) and [reproduction instructions](lean/#reproduce-the-build). The [near-opposition bound](lean/NearOpposition.md) and the [symmetric threshold](lean/Threshold.md) have separate proofs.

## Five distinct pairs at 164.2°

The [stronger construction](review/extension.md) gives five distinct simple pairs for suitable orbits at **every angle strictly between 90° and 164.20683095…°**. The exact upper endpoint is $\arccos(-5/(3\sqrt3))$. In this symmetric family the maximum over positive periapsis ratios drops to three distinct pairs at the endpoint and stays there for all larger angles below 180°. At the particular endpoint ratio $3\sqrt{3}/8$, only one real pair occurs, with multiplicity five. The largest angle allowing five distinct pairs across all orientations remains undetermined here.

The [default example](https://its-mr-y.github.io/five-stationary-pairs/) uses a periapsis ratio of 0.6494095520738123. A [short rational-arithmetic check](checks/check_164.py) establishes exactly five pairs for that decimal ratio and 164.2° independently of the general computer proof. [FivePairs.sharp164](lean/Upper.lean) now proves in Lean that this exact example also attains total multiplicity five. See the [sign intervals and derivation](review/extension.md#the-default-simulation-at-exactly-1642).

Five AI reviewers in separate contexts examined the proof, verification code, examples and previous literature. Their [review report](review/README.md) records the independent integer checks and the search over 8,549 rational inputs. All 313 cases in which both projections appeared to exceed the proposed bound were resolved. The [prior-work search](review/PRIOR-ART.md) found the question still posed in [Goel's revised Conjecture 6.2](https://github.com/david44hello/paper_confocal-conics-stationary-points/blob/v2/tex/P056_v2.tex#L1079-L1083). The [Lean review notes](lean/REVIEW.md) record subsequent checks of the multiplicity argument and the subdivision proof. The AI checks share a model family. External peer review remains outstanding.

## Try the simulation

1. Start at **164.2°**. The five connectors almost overlap in 3D. Choose a numbered marker on the Y scale or open **Pair map** to see the five distinct coordinates. Guided examples are numbered in increasing Y order.
2. Choose **Sweep 120° to 164.2°**. The ratio of periapsis distances automatically changes with the angle. The ruler and map rescale to keep the positions legible. The minimum Y gap gives the actual spacing in that parameter.
3. Choose **Compare at 164.20683…°** to see the [exact endpoint](https://its-mr-y.github.io/five-stationary-pairs/?example=endpoint). The displayed position comes from the analytic formula to avoid splitting a multiple root by rounding.
4. Select the [original 120° example](https://its-mr-y.github.io/five-stationary-pairs/?example=five) or **Custom geometry** to use the four independent controls and the derivative **Root plot**. The nearly opposite and tilted presets give three and one distinct pairs. Export coordinates, residuals and calculation method as CSV.
5. Open **Binary equilibria** to explore a different problem. Adjust the mass ratio or apply a force in the rotating frame to see two off-axis equilibria merge with an axial one.

Both simulations also run offline. Download this repository and open `index.html` in a modern browser supporting BigInt. The browser solver finds both projected resultants using integer arithmetic on rounded inputs. It isolates candidate coordinates and checks them against the original cubics. It does not impose an upper cap of five. Very close roots may be indistinguishable, and a numerical solution count does not track algebraic multiplicity. The interactive solver and the proof verifier are separate programs.

## Research notes

| Topic | Manuscript | Supporting files |
| --- | --- | --- |
| Confocal parabolas | [Five stationary pairs, including the worked 120° example](five-pairs.md) | [PDF with appendix](pdf/parabolic-orbits.pdf) · [Verifier](orbit-checks/) |
| Stronger examples | [Derivation and exact 164.2° check](review/extension.md) | [Supplement PDF](pdf/extension.pdf) · [Review](review/) · [Search](review/PRIOR-ART.md) |
| Axes close to opposition | [Sharp bound of three](parabolas.md) | [Rational inequalities](checks/check_collar.py) |
| Newtonian point masses with rotation | [Signed complex counts and a proof of the mixed-volume formula](equilibria.md) | [PDF with force-line extension](pdf/rotating-equilibria.pdf) · [Mixed cells](checks/check_mixed.py) |
| Uniform forcing | [Counting degenerate equilibria on a line of forces](force_lines.md) | [Modular elimination](checks/check_elimination.py) |

The rotating-equilibria note addresses [Arustamyan et al., Conjecture 1](https://arxiv.org/pdf/2106.11416#page=10) for the full polynomial supports. It distinguishes that generic mixed volume from the complex count with the physical coefficients. Neither count should be read as the number of observable Lagrange points.

## Reproduce the checks

Use Python 3.9 or later, Node.js with BigInt and a recent PowerShell 7 on a little-endian machine. NumPy is required to regenerate the ordinary coefficient table. Keep Python assertions enabled. Run these commands from the repository root.

Run `python review/run_all.py` for the [full proof review](review/README.md#reproduce), including regeneration of both coefficient files, both integer verifiers and the search for counterexamples. The review uses PowerShell with .NET 7 or later for Int128. The following commands cover the simulation, the new exact example and the original calculations.

~~~sh
node checks/test_family.js
python checks/check_164.py
node checks/test_solver.js
node checks/test_equilibria.js
python checks/check_mixed.py 3
python checks/check_elimination.py
python checks/check_collar.py
cd orbit-checks
python generate.py
python cusp.py
pwsh -NoProfile -File ./run.ps1
~~~

The last three commands regenerate the coefficients and verify the compact parameter domains. The generated data are also included, so the PowerShell verifier can run without regeneration. The subdivision tests rely on IEEE-754 binary64 with the sign margins and outward rounding described in Sections 4 and 5 of the [proof](five-pairs.md).

| Check | Recorded result |
| --- | --- |
| Guided family | 443 angles from 120° to 164.2° at 0.1° intervals, plus the analytic endpoint. Each ordinary step has three minima and two saddles |
| Proof review | All 11 logs, the subdivision plan and both tables reproduced. [10,040 ordinary](review/integer.log) and [17,954 rescaled](review/cusp.log) final boxes verified |
| Orbit solver | 347 configurations. Largest Cartesian gradient norm below 2 × 10⁻¹⁵ |
| Binary solver | 24,347 mass and force settings. Largest acceleration residual below 5 × 10⁻¹⁵ |
| Ordinary and rescaled domains | 20,130 and 35,900 visited nodes respectively, including internal nodes. [Zero unresolved boxes](orbit-checks/results.txt) |
| Nearly opposite directions | Both exact rational margins exceed 0.002 |
| Full supports of equations (8) and (11) | 14, 88, 368 and 12, 80, 344 respectively for one through three sites |
| Two-site elimination | 38, 20 and 96 in both test fields |

The research drafts and software were developed with OpenAI Codex and Astra 6.3, including FreeHand agents. The [source guide](SOURCES.md) identifies prior methods, the questions under study and the limits of the claims. Corrections and independent reproductions are welcome.

**Yanni Roguski**
