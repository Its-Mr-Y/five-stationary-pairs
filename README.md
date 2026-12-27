# Five stationary pairs

[Open the orbit simulation](https://its-mr-y.github.io/five-stationary-pairs/) · [Explore binary equilibria](https://its-mr-y.github.io/five-stationary-pairs/equilibria.html) · [Read the proof](pdf/parabolic-orbits.pdf) · [Sources](SOURCES.md)

Imagine a straight segment connecting two parabolic orbits around the same star. At which positions does it meet both paths at right angles? Those pairs, together with intersections, are stationary points of the squared distance. Each point can move independently along its own orbit. No timing or collision prediction is implied.

This project presents an **AI-assisted computer proof for independent review**. For two confocal parabolas whose periapsis directions make an angle strictly between 90° and 180°, the proposed sharp upper bound is **five real stationary pairs**, counted with local complex intersection multiplicity. The question appears as [Conjecture 7.3 in Dave Goel's preprint](https://hexagonmath.org/pdf/2612.00926v1#page=22). The argument has not undergone external peer review. Historical priority is unverified.

## Try the simulation

1. Start at 120°. The five connecting segments represent three local minima and two saddles. Choose a number to see its distance and coordinates.
2. Open **Root plot**. Each of the two curves shows where one of the distance derivatives vanishes. The five intersections solve both equations.
3. Click **Sweep the angle** or change the two orbital planes. Compare the **Nearly opposite axes** and **Tilted orbital planes** presets, with three and one distinct pairs respectively. Export the displayed coordinates and residuals as CSV.
4. Open **Binary equilibria** to explore a different problem. Adjust the mass ratio or apply a force in the rotating frame to see two off-axis equilibria merge with an axial one.

Both simulations also run offline. Download this repository and open `index.html` in a modern browser supporting BigInt. The browser solver finds both projected resultants using integer arithmetic on rounded inputs. It isolates candidate coordinates and checks them against the original cubics. It does not impose an upper cap of five. Very close roots may be indistinguishable, and a numerical solution count does not track algebraic multiplicity. The interactive solver and the proof verifier are separate programs.

## Research notes

| Topic | Manuscript | Supporting files |
| --- | --- | --- |
| Confocal parabolas | [Five stationary pairs, including the worked 120° example](five-pairs.md) | [PDF with appendix](pdf/parabolic-orbits.pdf) · [Verifier](orbit-checks/) |
| Axes close to opposition | [Sharp bound of three](parabolas.md) | [Rational inequalities](checks/check_collar.py) |
| Newtonian point masses with rotation | [Signed complex counts and a proof of the mixed-volume formula](equilibria.md) | [PDF with force-line extension](pdf/rotating-equilibria.pdf) · [Mixed cells](checks/check_mixed.py) |
| Uniform forcing | [Counting degenerate equilibria on a line of forces](force_lines.md) | [Modular elimination](checks/check_elimination.py) |

The second research note addresses [Arustamyan et al., Conjecture 1](https://arxiv.org/pdf/2106.11416#page=10) for the full polynomial supports. It distinguishes that generic mixed volume from the complex count with the physical coefficients. Neither count should be read as the number of observable Lagrange points.

## Reproduce the checks

Use Python 3.9 or later, Node.js with BigInt and a recent PowerShell 7 on a little-endian machine. NumPy is required to regenerate the ordinary coefficient table. Keep Python assertions enabled. Run these commands from the repository root.

~~~sh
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
| Orbit solver | 347 configurations. Largest Cartesian gradient norm below 2 × 10⁻¹⁵ |
| Binary solver | 24,347 mass and force settings. Largest acceleration residual below 5 × 10⁻¹⁵ |
| Ordinary and rescaled domains | 20,130 and 35,900 visited nodes respectively, including internal nodes. [Zero unresolved boxes](orbit-checks/results.txt) |
| Nearly opposite directions | Both exact rational margins exceed 0.002 |
| Full supports of equations (8) and (11) | 14, 88, 368 and 12, 80, 344 respectively for one through three sites |
| Two-site elimination | 38, 20 and 96 in both test fields |

The research drafts and software were developed with OpenAI Codex and Astra 6.3. The [source guide](SOURCES.md) identifies prior methods, the questions under study and the limits of the claims. Corrections and independent reproductions are welcome.
