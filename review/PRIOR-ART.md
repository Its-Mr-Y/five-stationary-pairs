# Priority search for stationary distances between confocal parabolas

[Full review](README.md) · [Mathematical supplement](extension.md) · [Repository sources](../SOURCES.md)

**Search date — 27 December 2026.** The search found no earlier proof of the proposed upper bound of five in the open obtuse range. Goel had explicitly conjectured this bound. Any claim of priority should concern the proof and its refinements. The search cannot exclude unindexed, unpublished, differently worded or simultaneous work.

## What the earlier sources establish

| Source | Relevant result and scope |
|---|---|
| [Kholshevnikov and Baluyev, 2004, §§4–5, p. 115](https://www.aspbooks.org/publications/316/110.pdf#page=6) and [Baluev and Kholshevnikov, 2005](https://doi.org/10.1007/s10569-004-3207-1) | A degree-nine algebraic equation for the two-parabola problem already appears in the 2004 text. A degree-nine eliminant allows nonreal roots and real projections of nonreal pairs. |
| [Gronchi, 2005](https://adams.dm.unipi.it/~gronchi/PDF/kep_dist.pdf) and [Baluev, 2020, §5](https://arxiv.org/pdf/2011.12148#page=10) | Algebraic and numerical methods for distances between Keplerian orbits. A computing method alone does not bound the real stationary count by five. |
| [Albouy, Cabral and Santos, Problem 8](https://arxiv.org/pdf/1305.3191#page=5) and [Gronchi, Baù and Grassi, §7](https://arxiv.org/pdf/2305.13900#page=20) | These questions concern elliptic orbits. A proof about parabolas would leave the spatial ellipse question separate. |
| [Goel, 9 Dec 2026, §5](https://hexagonmath.org/pdf/2612.00926v1#page=15), [equation (22)](https://hexagonmath.org/pdf/2612.00926v1#page=16) and [Conjecture 7.3](https://hexagonmath.org/pdf/2612.00926v1#page=22) | The gradient cubics, linear projection, degree-nine determinant and multiplicity argument have a direct precedent. The original conjecture explicitly covers the open obtuse range of this draft. |
| [Goel, revised preprint, 23 Dec 2026](https://zenodo.org/records/25565693), [Theorem 1.3](https://github.com/david44hello/paper_confocal-conics-stationary-points/blob/v2/tex/P056_v2.tex#L272-L276), [example](https://github.com/david44hello/paper_confocal-conics-stationary-points/blob/v2/tex/P056_v2.tex#L918-L938), [Conjecture 6.2](https://github.com/david44hello/paper_confocal-conics-stationary-points/blob/v2/tex/P056_v2.tex#L1079-L1083) and [revision notes](https://github.com/david44hello/paper_confocal-conics-stationary-points/blob/v2/tex/P056_v2.tex#L2191-L2193) | The revision reports a proof for angles at most 90°, gives a related symmetric example, and describes 10,000 random trials for obtuse angles. The revised conjecture covers all distinct pairs with axes other than exactly opposite. This review concerns the remaining obtuse portion. The draft is independent of the non-obtuse proof, which was not audited here. |
| [V. A. Vassiliev, 2023, revised July 2026, §3.3, equation (20)](https://arxiv.org/pdf/2311.11113v12#page=33) and [§3.6](https://arxiv.org/pdf/2311.11113v12#page=37) | The sevenfold limiting polynomial has a genuine precedent. Up to an additive constant, at $a=h=0$, $b=1/\sqrt2$, the potential is $(X^4+Y^4)/4+XY^2/\sqrt2+X^2/2$. Substitution $x=-X/\sqrt2$, $y=Y/\sqrt2$ gives Vassiliev's $x^4+y^4+x^2-2xy^2$ at $A=0$. More general quartic perturbations can produce seven real critical points. The orbital family restricts the coefficients, and $h=0$ is excluded. |
| [Eklund, 2018](https://arxiv.org/abs/1804.01015) and [Siersma, 2026, §3.2](https://arxiv.org/pdf/2606.08072#page=15) | Searches under bottlenecks and double normals found related work on generic complex counts and planar geometry. Neither source supplied this real spatial orbital bound. |

## What may be new

The candidate contributions are the proposed proof of five for $90^\circ<\theta<180^\circ$ with local complex multiplicities, the sharper maximum of three for $0<1+\cos\theta\le10^{-5}$, and explicit families attaining five in the obtuse range. See the [review supplement](extension.md) for a stronger sufficient range of angles. The search found no matching earlier proof of these statements. It also found no basis to claim priority for the number five itself, the degree-nine reduction or the exceptional quartic.

## How the search was conducted

The AI reviewers and lead agent used web search, arXiv text searches, GitHub, bibliography tracing and direct comparison of preprint versions. The [tagged version 2 source](https://github.com/david44hello/paper_confocal-conics-stationary-points/blob/v2/tex/P056_v2.tex#L84-L85) and default branch examined used the same TeX blob, `72bbd7617b0569ed60f61278fbe121468ac4ca60`. The revised text was checked there. The [2005 Baluev–Kholshevnikov journal record](https://pureportal.spbu.ru/en/publications/distance-between-two-arbitrary-unperturbed-orbits%2820d0e1e0-619a-4930-8960-59bc1a2771e5%29.html) was accessible at abstract level. The earlier conference paper provided the full algebraic statement. Access to the referenced Research Square circle–ellipse preprint was incomplete.

Representative queries included the following.

- `"Obtuse two-parabola"`, `"Goel" "parabolas" "conjecture 7.3" distance`, `"Gronchi" "parabolas" "conjecture 6.2"`, `"confocal" "Gronchi" "obtuse" after:2026-12-23`
- `"confocal parabolas" "stationary" -Goel`, `"parabolic orbits" "MOID" maximum number roots Gronchi Baluev Baluyev common focus 9`, `"two parabolas" "common normals" distance 5 shared focus 3D`
- `"confocal parabolas" "164" obtuse maximum stationary distance "5" orbits 3√3 angular threshold`
- `"Euclidean distance degree" two curves common normals critical points distance algebraic curves bottlenecks parabolas`, `real critical points quartic polynomial plane affine Morse number hyperbolic curves Vassiliev five seven maxima`
- `"параболических орбит" "стационарных точек" расстояния Холшевников`, `"punti critici" "distanza kepleriana" orbite paraboliche coniche numero gronchi`, `"normales communes" "deux paraboles" espace nombre foyer distance`, `"gemeinsame Normalen" "Parabeln" Brennpunkt Abstand zwei`, `共焦点 两条 抛物线 轨道距离 驻点 最大 个数 MOID 极值 轨道`

The search samples several languages and is limited by coverage and indexing delays. No claim of universal absence follows from an empty search.
