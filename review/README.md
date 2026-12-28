# Adversarial review of the five-pair bound

[Five-pair manuscript](../five-pairs.md) · [Nearly opposite appendix](../parabolas.md) · [Stronger examples](extension.md) · [Prior work](PRIOR-ART.md) · [Reproduce the checks](#reproduce)

**27 December 2026 · The review found no counterexample or fatal proof gap. Priority remains unconfirmed.**

Five AI reviewers worked in separate contexts. They examined the mathematics, verification code and prior literature, then cross-checked the integer replay and the stronger family of examples. The lead agent reran the published proof, built a separate integer verifier for the ordinary region and consolidated the checks. The reviewers share a model family and mathematical assumptions. External peer review and a complete formal proof remain outstanding. A [subsequent Lean formalization](../lean/) verifies selected mathematical steps. It does not certify the computational logs below.

The review covers the [five-pair manuscript](../five-pairs.md) and its [nearly opposite appendix](../parabolas.md) at [commit 879ebbad](https://github.com/Its-Mr-Y/five-stationary-pairs/commit/879ebbadbb4c6842f7ff9a0ef764e6caac624b3f). The rotating-equilibria manuscripts and the browser interface fall outside this review.

## Result

For two parabolic paths with a common focus, measure the angle $\theta$ between the directions from the focus to the vertices. A stationary pair means that the squared distance has zero derivative along each path independently. Intersections count. Nonzero connecting segments meet both tangents at right angles. The proof counts real solutions with their local complex intersection multiplicities.

| Statement | Outcome |
|---|---|
| At most five for $90^\circ<\theta<180^\circ$ | The algebra and the domain checks survived review. |
| At most three for $0<1+\cos\theta\le 10^{-5}$ | The independent inequality proof passed. At each angle in this range, the manuscript constructs orbits with exactly three stationary pairs. |
| Five distinct stationary pairs for suitable orbits | The original construction works for $90^\circ<\theta<135^\circ$. The [review supplement](extension.md) extends that interval to $90^\circ<\theta<\arccos(-5/(3\sqrt3))\approx164.20683^\circ$. Its endpoint example has one pair of multiplicity five. The largest angle allowing five distinct pairs across all orientations remains undetermined here. |
| Historical priority | [Goel's original Conjecture 7.3](https://hexagonmath.org/pdf/2612.00926v1#page=22) anticipated the bound. The [revised Conjecture 6.2](https://github.com/david44hello/paper_confocal-conics-stationary-points/blob/v2/tex/P056_v2.tex#L1079-L1083) still leaves the obtuse case open. We found no earlier proof. See the [dated search and antecedents](PRIOR-ART.md). |

## The most promising apparent counterexamples

The [exact search](stress.py) tested 8,549 distinct rational parameter choices, including 840 close to a sevenfold collision, 1,653 in the near-opposition range and 418 near 135°. It used two different coordinate eliminations, integer Sturm sequences and, on symmetric examples, exact sign tests. The sample includes scales as small as $2^{-216}$ near the singular limit. It does not exhaust the continuum.

In 434 cases at least one coordinate polynomial exceeded the proposed count. In 313 **both** did. Each of those 313 cases allowed an exact factorization and all were resolved. At 120° each projection has seven real roots counted with multiplicity. Two of those roots in each projection come from nonreal pairs, leaving five real pairs. The [worked explanation](extension.md) shows this directly. See the [complete search totals](stress.log).

## Why the proof survived

1. **Geometry and multiplicity.** Differentiation of the parametrizations gives the two cubics. Their leading forms have no common nonzero complex zero in the stated range. Under projection the second cubic remains monic after division by a positive constant. The determinant counts the length of the quotient over each projected value, so coincident projections retain their multiplicity. Real projected roots can overcount actual real pairs. This direction is safe for an upper bound. Four differentiations followed by Rolle's theorem with multiplicity reduce the task to a quintic with one simple real zero.
2. **Complete domain.** Either axis labeling is allowed after scaling and either transverse vector may be reversed. The two orientation signs cover the half-angle charts. The exact partition check [classified 10,040 ordinary leaves](integer.log) and verified that 36 further leaves lie in the appendix region and 16 in the region covered by rescaling. Both signs and all four rescaling faces were checked separately. All inequalities overlap at the boundaries. The artificial case $h=0$ is outside the theorem.
3. **Coefficient identity.** [An independent Python implementation](independent.py) starts with the scaled cubics, expands a 6 by 6 Sylvester determinant using arbitrary-precision integers, checks polynomial division by multiplying back, then substitutes the half-angle polynomials directly. It matched [958,320 ordinary entries and 3,560 rescaled monomials](coefficients.log) exactly. The manuscript uses a 3 by 3 Bézout determinant and a different expansion.
4. **Ordinary regions.** The [integer replay](IntegerReplay.cs) treats the [subdivision plan](plan.txt) as untrusted suggestions. A preorder node 0–3 splits one of four parameters into equal halves. Letters a–k select a slope in the data file. C and Z defer to the two special regions only after checking the endpoints. The program requires two complete trees and no trailing instructions. In each slope table it divides by the tensor binomial weights after exact power-of-two scaling, with an initial error of at most one integer unit. Every midpoint truncation adds at most one unit along any path. Splitting a degree $d$ control polygon adds at most $d$ units. The sign test requires the computed integer to clear that entire allowance. Magnitudes begin at most $2^{61}$, and averaging preserves this bound. Checked integers handle products and divisions.

   For $t=s u/(1-u)$, $s=\pm1$, the six controls of $2s(1-u)^5 P(t)$ are $(2sC_5,2C_4,3sC_3,7C_2,28sC_1,252C_0)$. By the binomial identity for differentiation, the last five are also the controls of $2(1-u)^4P'(t)/5$. After that initialization the two polynomials are subdivided separately. The check covered 96,824 univariate intervals with a positive surplus on every accepted test. As [negative controls](negative.log) it rejected attempts to send both entire charts to either exceptional region or accept each whole chart at slope zero.
5. **Sevenfold collision.** [The rescaled replay](FixedReplay.cs) reads the original program's suggested boxes and slopes, proves closed dyadic coverage independently, and uses outward-directed integer arithmetic on a $2^{-40}$ grid with integer square roots. It checks an analytic tail bound, then uses Bernstein bounds in the finite variable in place of the original interval Horner evaluation. All [17,954 final boxes passed](cusp.log). Of these, 2,105 had a positive derivative bound everywhere. This test and the ordinary replay use independent arithmetic but rely on the same mathematical sufficient conditions as the draft.
6. **Nearly opposite directions.** The elimination direction has positive second derivative on its zero set. The implicit function theorem therefore yields a single analytic graph and preserves local multiplicities. The critical estimate is positivity of the reduced fourth derivative. [The second exact calculation](collar_independent.py) verifies the scale constants and bounds both sides of inequality (2) after substituting $a=2u/(1+u^2)$ and $s=(1-u^2)/(1+u^2)$ in the scalar argument. The [rational margins](appendix.log) exceed 0.00395 and 0.00262. This check uses polynomial signs on seven intervals per constant pair instead of the draft's 1,024 equal subdivisions.

The published log's 56,030 count includes internal subdivision nodes. The independent counts of 10,040 and 17,954 refer to final accepted regions in their respective charts. These counts measure computational work, and have no statistical interpretation.

## Reproduce

Use a full checkout on a little-endian host with Python, NumPy and PowerShell 7 on a .NET runtime that supports `Int128`. Tests ran on Windows with Python 3.12.14, NumPy 2.3.5 and PowerShell 7.6.9 on .NET 10. Keep Python assertions enabled.

From the **repository root**, run the [complete check](run_all.py).

~~~powershell
python review/run_all.py
~~~

This runs the independent checks, regenerates the ordinary subdivision plan and repeats the original proof computation. Each PowerShell script runs in a separate process. Generated files go into a temporary directory. The runner compares the binary table byte for byte and the text table, subdivision plan and 11 logs after normalizing line endings. A mismatch stops the run. A change in the formatting of a diagnostic line can also cause a mismatch.

### Individual checks

To run just the independent checks, use these commands **inside `review/`**. Compare the output of each command with the corresponding log below.

~~~powershell
python independent.py
python collar_independent.py
pwsh -NoProfile -File verify-ordinary.ps1
pwsh -NoProfile -File verify-cusp.ps1
pwsh -NoProfile -File negative-controls.ps1
python stress.py 2
python nearcritical.py
~~~

| Calculation | Recorded output |
|---|---|
| Independent coefficient identities | [coefficients.log](coefficients.log) |
| Independent near-opposition inequalities | [appendix.log](appendix.log) |
| Integer replay of the ordinary boxes | [integer.log](integer.log) |
| Fixed-point replay of the rescaled boxes | [cusp.log](cusp.log) |
| Three deliberately invalid plans | [negative.log](negative.log) |
| Exact search for counterexamples | [stress.log](stress.log) |
| Rational examples near the endpoint | [nearcritical.log](nearcritical.log) |
| Original near-opposition calculation | [collar.log](collar.log) |
| Original ordinary plan extraction | [trace.log](trace.log) |
| Original coefficient generation | [generate.log](generate.log) |
| Original ordinary and rescaled calculation | [rerun.log](rerun.log) |

The [ordinary verifier](verify-ordinary.ps1) uses the checked-in [plan](plan.txt). To regenerate it in place, run `pwsh -NoProfile -File trace.ps1` before the verifier. The [rescaled verifier](verify-cusp.ps1) instruments the published source in memory. Both coefficient tables must also pass the [independent identity check](independent.py).

### Files and provenance

The original 38-file review archive contained 25 review files and 13 shared inputs. This directory preserves the review, code, plan and logs, adds the [complete runner](run_all.py) and refers directly to the two manuscripts, the [collar check](../checks/check_collar.py) and [orbit-checks](../orbit-checks/). The shared inputs matched the reviewed revision after line-ending normalization. The manuscript now links to the supplement and cites the current numbering of Goel’s Conjecture 6.2. These editorial changes leave the reviewed mathematics unchanged.

Section 6 of the [manuscript](../five-pairs.md) describes the original calculation. Both generated data files were byte-identical to the public commit on Windows. The [rerun log](rerun.log) matches the [published log](../orbit-checks/results.txt) after line-ending normalization. The SHA-256 hashes below identify the archived bytes. The checked-in `cusp.txt` uses CRLF, so regeneration on a system using LF can change its byte hash while preserving the same rows.

~~~text
fa40813f923426b2212c215b123a5132da02a857cdfbf5d9cc760e9eecf3bef2  data.bin
61c5346f0f8e41c182d563a4f8c12d74f2a4e098dc10a54342148e0a2bd8b23e  cusp.txt
69d44bac372bf0643230247dbdec208e36ec0bffc97bdd0b481144f84c2cb374  five-pairs-review.zip (original archive)
~~~

The evidence supports circulating the result as a proposed computer-assisted proof for independent mathematical review. The review does not establish first discovery, historical importance or a new physical law.
