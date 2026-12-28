# Counting equilibria of rotating Newtonian point masses

**Yanni Roguski**

**Research note · 27 December 2026 · Proofs for independent review**

## Summary

Consider a test particle in the plane of $n\ge2$ distinct point masses. The centers rotate uniformly about the origin. Dividing the amended potential by the squared angular speed and absorbing the gravitational constant into the masses gives the equilibrium equations

$$
q-\sum_{j=1}^n m_j\frac{q-c_j}{\lVert q-c_j\rVert^3}=0,
 \qquad q\in\mathbb R^2\setminus\{c_1,\dots,c_n\},\quad m_j>0. \tag{1}
$$

These include the circular restricted $(n+1)$-body problem when the centers form a relative equilibrium. The results also hold for externally prescribed centers.

Set $D_n=2^{n-2}(9n^2-n+4)$.

* If no center is at the rotation origin, the complexified equations with signed distances have **exactly $D_n$ solutions counted with algebraic multiplicity**. This holds for every choice of the positive masses and distinct centers, including singular solutions.
* A center at the origin reduces the count by at least $18\cdot2^{n-2}$. Equality in this reduction holds for generic masses with the positions fixed.
* The number of distinct physical equilibria is at most $D_n-(2^n-1)(n-1)$, with the same further reduction for a center at the origin.
* The mixed volume in [Arustamyan, Cox, Lundberg, Perry and Rosen, Conjecture 1, Eq. (11)](https://arxiv.org/pdf/2106.11416#page=10) is $2^{n-1}(9n^2+n+2)$, as conjectured.

The first three results concern the actual force equations. The last concerns polynomials whose monomial coefficients can vary independently. Distinguishing these two problems explains why their answers differ.

| Centers $n$ | Complex count without a central mass | Upper bound on distinct physical equilibria | Mixed volume for Eq. (11) |
| ---: | ---: | ---: | ---: |
| 2 | 38 | 35 | 80 |
| 3 | 164 | 150 | 344 |
| 4 | 576 | 531 | 1,200 |
| 5 | 1,792 | 1,668 | 3,712 |

The physical bounds can be loose. A self-consistent circular binary has five physical equilibria. The proof leaves the sharp maximum and its conjectured linear growth open.

## 1. Counting the physical system over the complex numbers

Write $q=(x,y)$, $c_j=(a_j,b_j)$, and set

$$
u=x+iy,\quad v=x-iy,\quad
 \alpha_j=a_j+ib_j,\quad\beta_j=a_j-ib_j.
$$

In the complexification $u,v$ are independent. Each list $(\alpha_j)$, $(\beta_j)$ has no repetitions. Adjoin nonzero distances $d_j$ with either square root allowed. The equations are

$$
\begin{aligned}
 d_j^2&=(u-\alpha_j)(v-\beta_j),\quad d_j\ne0,\\
 0&=u-\sum_j m_j(u-\alpha_j)/d_j^3,\\
 0&=v-\sum_j m_j(v-\beta_j)/d_j^3 .
 \end{aligned} \tag{2}
$$

A solution includes all the $d_j$. Its multiplicity is the length of the local complex algebra of these equations. Physical solutions have $v=\bar u$ and $d_j>0$.

### 1.1. Splitting the square roots

Let $C$ be the smooth compact curve obtained by adjoining $r_j^2=u-\alpha_j$ to the rational function field $\mathbb C(u)$. Use $E$ for its counterpart with $s_j^2=v-\beta_j$. The $2^n$ choices of signs are independent, since continuation around $\alpha_j$ flips just $r_j$. Both compact curves have degree $2^n$ over their respective projective lines.

Set $p=2^{n-1}$. Over $u=\alpha_j$ there are $p$ points, with local parameter $r_j$. Over infinity there are also $p$ points. In a parameter $t$ with $u=t^{-2}$, the roots are $\pm t^{-1}\sqrt{1-\alpha_jt^2}$, and simultaneous sign reversal corresponds to $t\mapsto-t$. Thus each $r_j$ has a simple pole at every infinity point. The same holds on $E$.

On $C\times E$ take $d_j=r_js_j$. The last two equations of (2) become

$$
F=u-\sum_j\frac{m_j}{r_js_j^3}=0,\qquad
 G=v-\sum_j\frac{m_j}{r_j^3s_j}=0. \tag{3}
$$

Away from zero roots and infinity this is a $2^n$-fold unramified cover of (2). One can choose the signs of all $r_j$ freely, and $s_j=d_j/r_j$ then follows. These choices give local analytic isomorphisms and preserve multiplicities.

### 1.2. The total intersection

Let $R_j,S_j$ denote the reduced divisors of the zeros of $r_j,s_j$ and $R_\infty,S_\infty$ the reduced divisors over infinity. Each has degree $p$. We use the same symbols for their pullbacks to the product surface.

The pole divisors of (3) are

$$
P_F=\sum_jR_j+2R_\infty+3\sum_jS_j,\qquad
 P_G=3\sum_jR_j+\sum_jS_j+2S_\infty.
$$

Only the $j$-th summand of $F$ has a pole along a general point of $R_j$, and only $u$ has a pole at a general point of $R_\infty$. The other pole orders follow in the same way.

Count the intersections of the zero divisors obtained by clearing these poles locally, multiplying each function by a local equation of its pole divisor. Each zero divisor is linearly equivalent to its pole divisor. Two fibers in one direction have intersection number zero and a fiber in each direction gives one intersection. Thus the total intersection number is

$$
P_F\cdot P_G=p^2\big((n+2)^2+9n^2\big). \tag{4}
$$

We next verify proper intersection and compute the boundary contribution.

### 1.3. Boundary intersections

The boundary consists of the fibers over the zero roots and infinity points. At a point on just one boundary fiber, a cleared equation has nonzero value. For example, on $R_j$ away from all other boundary fibers, $r_jF=-m_j/s_j^3$. At $R_\infty$ away from them the leading term of $F$ is $u$. On $R_\infty\cap S_\infty$ both leading terms survive. On $R_j\cap S_j$ both cleared equations have value $-m_j$. The remaining cases are as follows.

**Different finite roots.** At $R_i\cap S_j$ with $i\ne j$, use $r=r_i$, $s=s_j$. In $rs^3F$ and $r^3sG$ the linear terms are $-m_jr/r_j$ and $-m_i s/s_i$, respectively, with the nonzero denominators evaluated at the point. The local multiplicity is one. This accounts for $n(n-1)p^2$ intersections.

**One finite root and one infinity point.** At $R_i\cap S_\infty$, use $r=r_i$ and $t=1/s_i$, so $u=\alpha_i+r^2$ and $v=\beta_i+t^{-2}$. The cleared equations are

$$
\begin{aligned}
 f=rF&=\alpha_i r+r^3-m_i t^3-r t^3 A,\\
 g=r^3t^2G&=r^3(1+\beta_i t^2)-m_i t^3-r^3t^3B,\\
 A&=\sum_{j\ne i}\frac{m_j}{r_j(ts_j)^3},
 \qquad B=\sum_{j\ne i}\frac{m_j}{r_j^3(ts_j)}.
 \end{aligned} \tag{5}
$$

Both $A$ and $B$ are analytic since all their displayed denominators are nonzero there. When $\alpha_i\ne0$, the implicit function theorem gives $r=O(t^3)$ along $f=0$. Substitution into $g$ leaves leading term $-m_it^3$, giving multiplicity three. Interchanging coordinates gives the same result at $R_\infty\cap S_i$ when $\beta_i\ne0$.

**No common curve.** The boundary contains no common component by the one-fiber checks. If an irreducible common curve outside the boundary projects nonconstantly to $C$, its projective closure maps onto $C$. Choose $i$ with $\alpha_i\ne0$, possible since $n\ge2$. The curve must meet $R_i$. Every possible intersection there has just been shown to be isolated, a contradiction. If the projection is constant, the curve is a whole fiber over an interior point of $C$. On this fiber $F$ has a genuine pole as $s_j\to0$ for any $j$, so cannot vanish identically. This proves properness for all allowed centers, including a center at the origin.

**A central mass.** If $\alpha_i=\beta_i=0$, replace $f$ by $f-g$ in (5). The difference factors as

$$
f-g=r t^3(-A+r^2B).
$$

Local intersection multiplicity with $g$ is additive over products. As $g(0,t)=-m_it^3$ and $g(r,0)=r^3$, the factor $rt^3$ alone contributes $3+3\cdot3=12$. Properness ensures any additional contribution is finite and nonnegative. Equality holds exactly when $A(0,0)\ne0$. For fixed centers the failure of this test imposes a nontrivial linear equation on the masses at each boundary point. The coefficients of $m_j$ for $j\ne i$ in $A(0,0)$ are nonzero. There are only finitely many such tests, including the interchanged cases, so generic positive masses give equality throughout.

### 1.4. Subtraction

For no central mass, the length of the interior solution scheme of (2) is

$$
\frac{p^2}{2^n}\big((n+2)^2+9n^2-n(n-1)-6n\big)
   =2^{n-2}(9n^2-n+4).
$$

For a central mass there are $2p^2$ boundary points where the multiplicity rises from three to at least twelve. This removes at least $18p^2/2^n=18\cdot 2^{n-2}$ further solutions counted with multiplicity.

### 1.5. A bound on real equilibria

On the real plane each choice of signs $\epsilon_j\in\{\pm1\}$ for the $d_j$ gives a real field

$$
V_\epsilon(q)=q-\sum_j\epsilon_jm_j\frac{q-c_j}{\lVert q-c_j\rVert^3}.
$$

Take a large disk and remove small disjoint disks about the centers. On the large circle the winding number is one since $q$ dominates. On each small circle oriented counterclockwise it is also one, since either sign of a nonzero radial field has that winding in two dimensions. The sum of local indices of all zeros is $1-n$, accounting for the reversed orientations of the holes.

The absolute value of a local index is at most the local complex multiplicity. Near a real zero choose the local analytic square roots with the prescribed signs and perturb the two real field components by a small regular constant vector. The signed number of nearby real zeros is the index. Each of these zeros is a simple complex zero, and conservation of the local complex intersection number bounds their number by the original local multiplicity. This argument applies to degenerate zeros as well.

Each of the $2^n-1$ sign choices other than the all-positive one consumes at least $n-1$ units of the complex count. These choices are disjoint in (2), even if their projected locations coincide. Every distinct physical equilibrium consumes at least one further unit. Thus

$$
\boxed{\#\{\text{physical equilibria}\}\le
 2^{n-2}(9n^2-n+4-18\delta)-(2^n-1)(n-1)}
 \tag{6}
$$

where $\delta=1$ for a center at the origin and $0$ otherwise.

## 2. Resolving the mixed-volume conjecture

Use the BKK convention in which the mixed volume of $d$ standard simplices in dimension $d$ is one. [Bernstein’s theorem](https://doi.org/10.1007/BF01075595) identifies the mixed volume of a square system of polynomial supports with the complex torus root count for independent generic coefficients. Here and below, generic means outside a proper algebraic subset of coefficient space.

### 2.1. The supports and a projective model

For $n\ge1$, the full monomial supports of Eq. (11) in the cited preprint, in variables $a_i,b_i,w_i$, are

$$
\begin{array}{ll}
 \{1,a_1,a_iw_i^3\ (1\le i\le n)\},&
 \{1,b_1,b_iw_i^3\ (1\le i\le n)\},\\
 \{1,a_i^2w_i^2,b_i^2w_i^2\}& (1\le i\le n),\\
 \{1,a_1,a_i\},\quad\{1,b_1,b_i\}&(2\le i\le n).
 \end{array}
$$

Each row with a free index gives one equation per listed support and index. Give all monomials in all equations independent generic coefficients. Solving the last $2(n-1)$ linear equations leaves $X=a_1,\ Y=b_1$. Use $Z$ for homogenization. The resulting linear forms for $a_i,b_i$ are

$$
A_1=X,\quad B_1=Y,\qquad
 A_i=\lambda_i X+\mu_i Z,\quad B_i=\nu_i Y+\rho_i Z
 \quad (i>1).
$$

On the affine chart $Z=1$, put $T_i=1/w_i$. The distance equations homogenize to

$$
T_i^2=Q_i=p_i A_i^2+q_i B_i^2\quad(1\le i\le n).
 \tag{7}
$$

This defines a surface in $\mathbb P^{n+2}$ with coordinates $[X:Y:Z:T_1:\cdots:T_n]$, finite over the plane $[X:Y:Z]$. The two remaining equations, placed in one column, are

$$
H=L\prod_i T_i^3+
 Z^3\sum_i M_i\prod_{j\ne i}T_j^3=0,
 \quad
 L=\binom{aX+bZ}{cY+dZ},\qquad
 M_i=\binom{e_i A_i}{f_i B_i}. \tag{8}
$$

The new scalar coefficients are generic, since the coefficients of the eliminated equations can be chosen independently. Each component of $H$ has degree $3n+1$.

Each $Q_i$ factors over $\mathbb C$ into two distinct lines through the finite point $A_i=B_i=0$. These pairs may be chosen without parallel lines and without triple intersections. Indeed the pair centers for $i>1$ can be chosen freely in the affine plane and the two slopes in each pair are $h_i,-h_i$ for an arbitrary nonzero $h_i$. Successively choose slopes distinct from previous slopes and translate each new pair to avoid the finitely many previous intersections and keep its center off the previous lines.

### 2.2. Accounting for the projective boundary

We enumerate all points with $Z\prod_iT_i=0$ satisfying (7) and (8).

**Two zero roots.** If $T_i=T_j=0$ for $i\ne j$, then $Z\ne0$ and exactly two roots vanish. There are $4\binom n2 2^{n-2}$ points, from the four transverse intersections of each pair of line pairs and the independent signs of the remaining roots. Use $T_i,T_j$ as local parameters, possible by the transversality of $Q_i,Q_j$. After division by units, the two equations are a matrix times the column $(T_j^3,T_i^3)$. At the point its columns are proportional to $M_i,M_j$. All four entries are nonzero and their coefficients $e_i,f_i,e_j,f_j$ are independent. The matrix is generically invertible, so the local ideal is $(T_i^3,T_j^3)$ of length nine.

**Infinity.** At $Z=0$, the components of $L$ cannot both vanish. Exactly one $T_i$ must vanish, since the line directions are distinct. This gives $2n\,2^{n-1}$ points. Use $Z,T_i$ as local parameters by the simple intersection with the line at infinity. As before the equations are an invertible matrix times $(T_i^3,Z^3)$, because the columns $L,M_i$ at the point are generically independent. Both $X$ and $Y$ are nonzero there. Each point contributes nine.

**One finite zero root.** If $Z=1$ and $T_i=0$ is the only zero root, (8) requires $A_i=B_i=0$. This gives $n2^{n-1}$ points. Use $A_i,B_i,T_i$ as ambient local coordinates after eliminating all the other roots, which are nonzero. Locally (7) gives $T_i^2=p_i A_i^2+q_i B_i^2$. After dividing (8) by $\prod_{j\ne i}T_j^3$, its components have the form

$$
e_i A_i+T_i^3 h_1,\qquad f_i B_i+T_i^3 h_2
$$

with regular local functions $h_1,h_2$. The implicit function theorem solves $A_i,B_i=O(T_i^3)$. Substitution into (7) leaves $T_i^2$ times a unit. The length is two, including at this singular point of the surface.

All matrix determinants just used involve finitely many nonvanishing tests once the line pairs are fixed. Independent choices of the force coefficients avoid all their zero sets simultaneously.

### 2.3. Finishing the count

The boundary computation proves that every common point on the boundary is isolated. A positive-dimensional projective component would meet $Z=0$, a contradiction. The $n+2$ equations therefore have a zero-dimensional intersection in projective $(n+2)$-space. Projective Bézout gives total length $2^n(3n+1)^2$.

In the interior the eliminated system is equivalent, with local multiplicities preserved, to the original system with all $w_i\ne0$. There are generically no remaining points with some $A_i=0$ or $B_i=0$. Indeed this excluded set on the surface has dimension at most one since the map to the plane is finite. At each of its interior points the two force equations impose independent conditions on their coefficients, as seen by varying the two constant terms $b,d$. The corresponding incidence locus has dimension strictly less than the force coefficient space, so its projection lies in a proper algebraic subset after taking closure.

It follows that the generic torus count, and hence the mixed volume, is

$$
\begin{aligned}
 2^n\left((3n+1)^2-9\binom n2-9n-n\right)
 &=\boxed{2^{n-1}(9n^2+n+2)}.
 \end{aligned}
$$

This proves the formula in Conjecture 1. The physical bound (6) also gives its proposed numerical upper bound for $n\ge2$, without any genericity hypothesis.

### 2.4. The other support family in the preprint

Consider separately the full supports of [the preprint’s Eq. (8)](https://arxiv.org/pdf/2106.11416#page=8), in $x,y,w_1,\dots,w_n$. They are

$$
\begin{array}{l}
 \{x,xw_i^3,w_i^3\ (1\le i\le n)\},\quad
 \{y,yw_i^3,w_i^3\ (1\le i\le n)\},\\
 \{1,w_i^2,xw_i^2,yw_i^2,x^2w_i^2,y^2w_i^2\}\quad (1\le i\le n).
 \end{array}
$$

With independent generic coefficients $Q_i$ is a smooth conic with monomials $X^2,Y^2,XZ,YZ,Z^2$, and

$$
L=(aX,cY)^{\mathsf T},\qquad
 M_i=(e_i X+g_iZ,f_i Y+h_iZ)^{\mathsf T}.
$$

These $Q_i$ can be chosen with disjoint pairs of directions at infinity, four transverse affine intersections per pair, and no triple points. For instance take $Q_i=X^2+\lambda_iY^2+\lambda_i^2Z^2$ with distinct positive $\lambda_i$. For two indices $i,j$ the common affine points satisfy $Y^2=-(\lambda_i+\lambda_j)$, $X^2=\lambda_i\lambda_j$. These choices establish nonempty open conditions, which persist under generic perturbation of the coefficients.

The two-root and infinity contributions are unchanged. The one-root finite contribution disappears, since the simultaneous vanishing point of the two entries of $M_i$ generically misses $Q_i=0$. In the interior the incidence argument excludes $X=0$ and $Y=0$ using the independent coefficients $g_1,h_1$. Hence the full-support mixed volume is

$$
\boxed{2^{n-1}(9n^2+3n+2)}.
$$

This differs from the empirical expression $2^{n-1}(9n^2+3n-4)$ reported in [the arXiv version, page 10](https://arxiv.org/pdf/2106.11416#page=10). The comparison concerns exactly the listed supports. Specializing center coordinates to zero can remove monomials. The original software input and the full journal text were unavailable for comparison.

As a separate check for $n=1$, the generic force equations give $x=A w^3/(B+C w^3)$ and $y=D w^3/(E+H w^3)$. In the distance equation, clearing the two squared denominators gives degree fourteen, with nonzero constant term and no spurious denominator roots for generic coefficients. This agrees with the formula above.

The accompanying [integer mixed-cell checker](checks/check_mixed.py) computes both full-support mixed volumes independently for small $n$. It enumerates pairs of lifted vertices, solves the supporting-slope equations by fraction-free integer elimination, and sums absolute determinants of feasible full-rank mixed cells. It checks for any additional tied vertex on a feasible cell. With no such tie the list of contributing cells is unchanged by an arbitrarily small generic perturbation of the heights. The calculation uses the mixed subdivision formula for normalized mixed volume.

| $n$ | Full supports of preprint Eq. (8) | Full supports of preprint Eq. (11) |
| ---: | ---: | ---: |
| 1 | 14 | 12 |
| 2 | 88 | 80 |
| 3 | 368 | 344 |

Run the checker with Python 3 and argument 3 to reproduce this table. The general proofs do not depend on these computations.

## 3. Extension to integer force exponents

Replace the denominator exponent $3$ in (1) and (2) by any integer $k\ge3$. Let $h=k-2$. For the signed distance system the new complex count is

$$
D_{n,k}=2^{n-2}\big(k^2 n^2-h^2n+4\big)
$$

if no center is at the origin. A center at the origin removes at least $2^{n-2}\,2k^2$, with equality for generic masses at fixed positions.

To prove this, the denominators in (3) become $r_j^h s_j^k$ and $r_j^k s_j^h$. The pole intersection number becomes $p^2((hn+2)^2+k^2n^2)$. At $R_i\cap S_j$, $i\ne j$, the lowest homogeneous terms are nonzero multiples of $r^h,s^h$. They have no common factor, giving local intersection number $h^2$. At $R_i\cap S_\infty$ the two equations are

$$
\begin{aligned}
 f&=\alpha_i r^h+r^k-m_it^k-r^h t^k A,\\
 g&=r^k(1+\beta_i t^2)-m_it^k-r^k t^k B,
 \end{aligned}
$$

where $A=\sum_{j\ne i}m_j/(r_j^h(ts_j)^k)$ and $B=\sum_{j\ne i}m_j/(r_j^k(ts_j)^h)$. For $\alpha_i\ne0$ the initial forms $\alpha_i r^h$ and $r^k-m_i t^k$ have no common factor, so the length is $hk$. Here we use the local plane-curve intersection rule that coprime lowest forms give the product of their degrees. All other boundary exclusions and the proof of properness in §1.3 apply unchanged.

At a central point $f-g=r^ht^k(-A+r^2B)$. This gives length at least $k(h+k)$, generically exact, an increase of $k^2$ per point. Without a central mass the remaining count is

$$
\frac{p^2}{2^n}\left((hn+2)^2+k^2n^2-h^2 n(n-1)-2hkn\right)
 =D_{n,k}.
$$

This proves both claims. For odd $k$ the signed-field index argument of §1.5 still subtracts $(2^n-1)(n-1)$. For even $k$ every physical equilibrium appears on all $2^n$ sheets, so divide the complex bound by $2^n$.

For the two generic systems in §2, replace every force monomial involving $w_i^3$ by the one involving $w_i^k$. Each projective force equation now has degree $kn+1$. The two-root and infinity lengths become $k^2$, and the length at each finite node remains two. Consequently the two mixed volumes are

$$
\begin{array}{ll}
 2^{n-1}\big(k^2n^2+(4k-k^2-2)n+2\big)
 &\text{for the supports from Eq. (11)},\\
 2^{n-1}\big(k^2n^2+(4k-k^2)n+2\big)
 &\text{for the supports from Eq. (8)}.
 \end{array}
$$

### 3.1. A support change that reproduces the empirical fit

For the Newtonian exponent, omitting only $xw_1^3$ and $yw_1^3$ from the full supports of the preprint's Eq. (8) produces exactly the empirical expression on its page 10. Indeed $M_1=Z(g_1,h_1)^{\mathsf T}$ in our projective calculation. At each point over $Z=T_1=0$, the local ideal is now $(T_1^3,Z^4)$, since $L$ and $(g_1,h_1)^{\mathsf T}$ are generically independent. All other boundary counts persist. At each of these $2^n$ points the length rises from nine to twelve, decreasing the volume by $3\cdot 2^n$. This is one mathematical explanation for the number. It does not identify which inputs were used in the original computation.

## 4. Scope and related work

* [Arustamyan, Cox, Lundberg, Perry and Rosen (2021), §3.2](https://arxiv.org/pdf/2106.11416#page=9) give the mixed-volume problem and computational observations. Their Theorem 3.1 states the generic upper bound $4^{n+2}$. Their [journal article](https://doi.org/10.1063/5.0060237) appeared in *Journal of Mathematical Physics* **62**, 112901. Equation and conjecture numbers here refer to arXiv version 1.
* [Zolotov (2023), Theorem 4](https://arxiv.org/pdf/2307.00312#page=13) gives the bound $4\cdot7^{n+d}$ on isolated critical points in dimension $d$.
* [Zhou (2026), Theorem 5.2](https://arxiv.org/pdf/2611.33570#page=12) proves finiteness on the complex distance cover for this Newtonian problem, including exceptional parameters. The count in §1 refines that qualitative result. The proof here uses a further cover separating the two factors of each squared distance.
* The generic root-count theorem is [Bernshtein (1975)](https://doi.org/10.1007/BF01075595). For background on the local intersection rules see [Fulton, *Algebraic Curves*, Chapter 3](https://www.sas.rochester.edu/mth/sites/doug-ravenel/otherpapers/fulton-curves.pdf).

This AI-assisted research draft has not been peer reviewed. No matching prior proof or count was identified in the sources searched. This is a provisional assessment of novelty. The result leaves the asymptotic growth of the maximum number of physical equilibria undetermined.
