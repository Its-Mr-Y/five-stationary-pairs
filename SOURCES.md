# Sources and scope of the claims

The four manuscripts are research drafts for independent review. Their proposed proofs have not been peer reviewed. The references below identify prior results and methods. They do not establish priority for the claims made here.

## Stationary pairs on confocal parabolas

The orbit-distance literature [1–3] asks how many pairs of points make the squared distance stationary. The two points move independently on their respective orbits. Problem 8 in [3] concerns ellipses. The specific question about **parabolas with an obtuse angle between their periapsis directions** comes from Goel [4].

- [Five stationary pairs](five-pairs.md) uses Goel’s two cubic equations and degree-nine projection [4, Eqs. (18), (19) and (22)]. Goel’s Theorem 5.1 treats non-obtuse angles. The draft proposes a computer-assisted proof of the upper bound in his Conjecture 7.3 for obtuse angles, counting local complex intersection multiplicities. It tests the fourth derivative of a projected polynomial and gives examples attaining five for every angle strictly between 90° and 135°.
- [Nearly opposite parabolas](parabolas.md) supplies a separate argument for the range $-1<c\leq -1+10^{-5}$, where $c$ is the dot product of the unit periapsis directions. The proposed sharp bound there is three. The argument eliminates one real variable and bounds the fourth derivative of the resulting one-variable potential.

## Equilibria of rotating point masses

Arustamyan and coauthors [5] state a generic bound, present two polynomial formulations and conjecture a mixed volume. Zolotov [6] bounds the number of isolated critical points in dimension $d$. Zhou [7] proves finiteness on the complex distance cover for all distinct planar sites and positive masses when $n\geq2$ and the rotation rate is nonzero.

- [Counting equilibria](equilibria.md) proposes an exact count with multiplicity on that cover when the rotation origin is unoccupied, a correction when it is occupied and an upper bound on distinct physical equilibria. A separate calculation uses Bernstein’s theorem [8] and intersection multiplicities [9] to address Conjecture 1 of [5]. This calculation allows independent generic coefficients on the specified monomials. The force equations impose additional relations among those coefficients.
- [Degenerate equilibria under a uniform force](force_lines.md) uses the same distance cover. It proposes a bound on pairs of a position and a force parameter satisfying both the balance equations and the singular Jacobian condition as the force varies along a line. Several positions can correspond to one parameter value.

The comparison in §2.4 of [Counting equilibria](equilibria.md) concerns the full monomial supports of Eq. (8) in the **arXiv version** of [5]. Its proposed mixed volume differs from the numerical formula reported there. The authors’ original software input and the journal text were unavailable for comparison. Conjecture 1 concerns Eq. (11).

## Related counts without rotation

The unrotated inverse-square problem has a close precedent for the method. Reference [10, §1] also splits each squared distance into two factors and counts intersections on a product of curves. Its Theorem A reports the compact count $2^{n-3}(n-1)(9n-10)$ with simultaneous reversal of all distance signs identified. In the rotating equation the linear term in the position survives that sign reversal, so the draft retains both sign choices and counts finite solutions.

Reference [11] gives a bound for isolated equilibria of an electrostatic field in three dimensions. Related preprints treat the complex count in arbitrary dimension [12] and the sum over charge signs in space [13]. In comparing formulas, check whether points at infinity contribute and whether globally reversed signs count separately.

## References

1. R. V. Baluev and K. V. Kholshevnikov. [Distance between two arbitrary unperturbed orbits](https://doi.org/10.1007/s10569-004-3207-1). *Celestial Mechanics and Dynamical Astronomy* **91** (2005), 287–300.
2. G. F. Gronchi. [An algebraic method to compute the critical points of the distance function between two Keplerian orbits](https://doi.org/10.1007/s10569-005-1623-5). *Celestial Mechanics and Dynamical Astronomy* **93** (2005), 295–329. [Author’s manuscript](https://adams.dm.unipi.it/~gronchi/PDF/kep_dist.pdf).
3. A. Albouy, H. E. Cabral and A. A. Santos. [Some problems on the classical N-body problem](https://doi.org/10.1007/s10569-012-9431-1). *Celestial Mechanics and Dynamical Astronomy* **113** (2012), 369–375. [Problem 8, attributed to G. F. Gronchi](https://arxiv.org/pdf/1305.3191#page=5).
4. Dave Goel. [The Gronchi–Baù–Grassi coplanar conjecture is false: Exact stationary-point maxima are 12 (coplanar ellipses) and 5 (non-obtuse parabolas)](https://hexagonmath.org/pdf/2612.00926v1). Hexagon preprint, 9 December 2026. See [§5](https://hexagonmath.org/pdf/2612.00926v1#page=15) and [Conjecture 7.3](https://hexagonmath.org/pdf/2612.00926v1#page=22).
5. N. Arustamyan, C. Cox, E. Lundberg, S. Perry and Z. Rosen. [On the number of equilibria balancing Newtonian point masses with a central force](https://doi.org/10.1063/5.0060237). *Journal of Mathematical Physics* **62** (2021), 112901. See [arXiv:2106.11416, §§3.1–3.2](https://arxiv.org/pdf/2106.11416#page=8) and [Conjecture 1](https://arxiv.org/pdf/2106.11416#page=10).
6. V. Zolotov. [Upper bounds for the number of isolated critical points via the Thom–Milnor theorem](https://doi.org/10.1007/s13324-023-00842-6). *Analysis and Mathematical Physics* **13** (2023), article 81. [Theorem 4 in the preprint](https://arxiv.org/pdf/2307.00312#page=13) gives $4\cdot7^{n+d}$.
7. Q. Zhou. [Equilibrium finiteness and Saari’s conjecture for the planar circular restricted N-body problem](https://arxiv.org/abs/2611.33570). Preprint, 25 November 2026. See [Theorem 5.2](https://arxiv.org/pdf/2611.33570#page=12).
8. D. N. Bernshtein (Bernstein). [The number of roots of a system of equations](https://doi.org/10.1007/BF01075595). *Functional Analysis and Its Applications* **9** (1975), 183–185. [Math-Net.Ru record](https://www.mathnet.ru/eng/faa2258).
9. W. Fulton. [Algebraic Curves: An Introduction to Algebraic Geometry](https://www.sas.rochester.edu/mth/sites/doug-ravenel/otherpapers/fulton-curves.pdf). Electronic edition, 28 January 2008. Chapters 3 and 5 cover plane-curve intersection numbers and Bézout’s theorem.
10. [Complex zeros of planar gravity and their large N limit](https://www.academia.edu/184518957/Complex_zeros_of_planar_gravity_and_their_large_N_limit). Preprint, 2026, listed under Teo Banica. See Theorem A and §1 in the indexed text. The work is also listed as Zenodo record 25497256 in [reference 9 of *The dynamic Maxwell problem in complex time*](https://hexagonmath.org/pdf/2612.06028v1#page=31).
11. H. Edelsbrunner, C. D. Fillmore and G. Oliveira. [Counting equilibria of the electrostatic potential](https://doi.org/10.1112/plms.70163). *Proceedings of the London Mathematical Society* **132** (2026), e70163. [Result 1 in the preprint](https://arxiv.org/pdf/2501.05315#page=2) gives $2^n(3n-2)^3$ when one site is in generic position with the other sites and nonzero charges fixed.
12. [Complex gravitational equilibria in arbitrary dimension](https://aixiv.online/abs/2612.08454). Hexagon preprint, 21 December 2026. The linked aiXiv record lists Teo Banica and reproduces the abstract.
13. [Equilibria of point charges counted over all signs](https://aixiv.online/abs/2612.08468). Hexagon preprint, 22 December 2026. The linked aiXiv record lists Teo Banica and reproduces the abstract.
