# A sharp bound of five for stationary distances between confocal parabolic orbits with an obtuse angle

**Yanni Roguski**

*Computer-assisted proof manuscript, 27 December 2026. AI-assisted research draft for external review. Priority remains unverified.*

The [review supplement](review/extension.md) extends the construction of five distinct pairs to every angle strictly between $90^\circ$ and $\arccos(-5/(3\sqrt3))\approx164.20683^\circ$.

## Result and scope

Let $P_1,P_2$ be parabolas in Euclidean three-space with the same focus. Write $u_i$ for the unit vector from the focus to the vertex of $P_i$. Suppose

$$
-1<u_1\cdot u_2<0 .
$$

Then the squared distance function on $P_1\times P_2$ has at most **five real stationary pairs**, counted with their local complex intersection multiplicities. Five distinct pairs occur for every periapsis angle strictly between $90^\circ$ and $135^\circ$ for suitable orbits. For angles sufficiently close to $180^\circ$, the sharp maximum drops to three.

The bound addresses the obtuse-angle case of [Conjecture 6.2 in Dave Goel’s revised preprint](https://github.com/david44hello/paper_confocal-conics-stationary-points/blob/v2/tex/P056_v2.tex#L1079-L1083) (version 2, 23 December 2026), with additional sharpness results. The preprint supplies the question, the original cubic equations and the projection technique. The proof here uses a fourth-derivative test, a rescaling at a sevenfold collision, and the separate elimination argument in [the appendix](parabolas.md). It does not require the preprint's non-obtuse bound.

Stationarity here means that the segment joining the two points is perpendicular to both orbit tangents, with intersections included. The two points may be chosen independently along the two paths. A stationary pair can be a saddle. The count refers to orbit geometry. It imposes no condition that the bodies arrive at the two points simultaneously.

## 1. Equations and sharpness

Place the focus at zero. Relabel and rescale so the periapsis distances are $1,h^2$ with $0<h\le1$. Write $a=-u_1\cdot u_2$ and $n=\sqrt{1-a^2}$. Use the regular parametrizations

$$
r_1=(1-X^2)u_1+2Xm_1,\qquad
 r_2=(h^2-Y^2)u_2+2hYm_2
$$

with $u_i,m_i$ orthonormal. Put $b=m_1\cdot u_2/n,\ d=u_1\cdot m_2/n,\ W=m_1\cdot m_2$. The derivatives of $\|r_1-r_2\|^2/4$ are

$$
\begin{aligned}
 F &=X^3+aXY^2+2hndXY+nbY^2+(1-ah^2)X-2hWY-h^2nb,\\
 G &=Y^3+aX^2Y+2nbXY+hndX^2+(h^2-a)Y-2hWX-hnd .
\end{aligned}
$$

The cubic leading forms have no common nonzero complex zero since $a^2<1$. Bézout's theorem therefore gives nine affine solutions with multiplicity.

**A family with five distinct solutions.** Take $0<a<1/\sqrt{2},\ h^2=a/2,\ b=1,\ d=W=0$. These orientations place $m_1$ in the plane of $u_1,u_2$ pointing towards the projection of $u_2$, and $m_2$ normal to that plane. On $Y=0$, $F$ is a strictly increasing cubic with one real root. On the other branch of $G=0$,

$$
Y^2=a/2-aX^2-2nX,\qquad
 F=X\bigl(n^2X^2-3anX+1-2n^2\bigr).
$$

The quadratic is negative at zero and positive at $-1$. For $-1<X<0$ the expression $a/2+(-X)(2n+aX)$ is positive since $2n>a$. Thus $X=0$ and a root in $(-1,0)$ each give two real, nonzero choices of $Y$. This gives five distinct pairs. Once the upper bound is proved, each has multiplicity one.

### 1.1. A worked example at 120 degrees

Choose $u_1=(1,0,0),m_1=(0,1,0)$, $u_2=(-1/2,\sqrt{3}/2,0),m_2=(0,0,1)$, and $h=1/2$. This gives $a=1/2$ and $n=\sqrt{3}/2$. Define $x_*=(3\sqrt{3}-\sqrt{51})/6$ and let $z_*$ be the unique real root of $8z^3+7z-\sqrt{3}=0$. The five parameter pairs are

$$
(z_*,0),\quad (0,\pm 1/2),\quad
 (x_*,\pm\sqrt{1/4-x_*^2/2-\sqrt{3}x_*}).
$$

Substituting into Section 1 gives zero for both derivatives in all five cases. The positions on each parabola follow from the two parametrizations. The symmetry across the first orbit's plane accounts for the two pairs of opposite signs.

## 2. A quintic suffices

For a slope $k$ put $U=nX,\ V=nY,\ t=U+kV$. Use $n^3F,n^3G$ written in $U,V$, then substitute $U=t-kV$ and eliminate $V$. Denote the monic resultant by

$$
Q_k(t)=t^9+C_1t^8+C_2t^7+C_3t^6+C_4t^5+C_5t^4+\cdots .
$$

The second equation has leading coefficient $1+ak^2>0$ in $V$. After division by this coefficient it is monic, so the quotient by the second equation is free of rank three over $\mathbb C[t]$. Up to a nonzero constant the resultant is the determinant of multiplication by the first equation on that module. The cokernel is the intersection algebra. Localizing at $t=t_0$ and taking Smith normal form shows that the vanishing order of the determinant is the sum of the local intersection multiplicities above $t_0$. In particular two stationary pairs with the same projection still count twice.

The key polynomial is

$$
P(t)=Q_k^{(4)}(t)/24=
126t^5+70C_1t^4+35C_2t^3+15C_3t^2+5C_4t+C_5 .
$$

It suffices to find one slope per configuration for which **every real zero of $P$ has positive derivative**. Such a quintic has exactly one simple real zero, since its signs at negative and positive infinity differ and every crossing is upward. Four applications of Rolle's theorem with multiplicities bound the real roots of $Q_k$ by five. Every real stationary pair contributes to this count.

### Reconstructing the coefficients

The short exact routine [sym.py](orbit-checks/sym.py) uses $z=1/t,\ V=tw,\ U=t(1-kw)$. Divide each scaled equation by $t^3$, and call the resulting polynomials in $w$ with ascending coefficients $f_i,g_i$. For $e_{ij}=f_i g_j-g_i f_j$, form

$$
B=\begin{pmatrix}
 e_{01}&e_{02}&e_{03}\\
 e_{02}&e_{12}+e_{03}&e_{13}\\
 e_{03}&e_{13}&e_{23}
 \end{pmatrix}.
$$

The cubic Bézout determinant identity and the change of variable give

$$
1+C_1z+\cdots+C_5z^5=
 -\det B/(1-a^2)^2\pmod {z^6}.
$$

The constant term of $\det B$ is $-(1-a^2)^2$, as direct expansion shows. This also verifies the degree and normalization. The program divides by this factor using exact polynomial division. It packs exponents in base 32. Each of the six factors in a determinant monomial has degree at most four in any individual parameter, and all operations are truncated after degree five in $z$, so no exponent can carry into its neighbor.

## 3. A compact parameter domain

Let $p_i$ be the unit direction in the plane of $u_1,u_2$ perpendicular to $u_i$ and directed toward the other axis. Then $p_1\cdot p_2=a$. For a common normal $v$ write

$$
m_1=\cos\phi\,p_1+\sin\phi\,v,\qquad
 m_2=\cos\psi\,p_2+\sin\psi\,v.
$$

By choosing signs of $m_1,v,m_2$, take $\phi\in[0,\pi/2]$ and $\psi-\phi\in[-\pi/2,\pi/2]$ modulo $2\pi$. Each reversal of an $m_i$ merely changes the sign of its parameter. Set

$$
x=\tan(\phi/2),\quad y=\tan(|\psi-\phi|/2),\quad
 C(s)=\frac{1-s^2}{1+s^2},\quad S(s)=\frac{2s}{1+s^2}.
$$

The two charts $\sigma=\pm1$ on $(a,h,x,y)\in[0,1]^4$ use

$$
b=C(x),\quad d=bC(y)+\sigma S(x)S(y),\quad W=C(y)-(1-a)bd .
$$

The program handles the closed box except for the following two regions, whose boundaries overlap the other tests.

* For $a\ge0.999991$, [the appendix](parabolas.md) proves a stronger bound of three whenever $1-a\le10^{-5}$.
* For $0\le a,h\le1/32,\ 3/8\le x\le7/16$, Section 5 supplies a separate calculation. At $a=h=0,\ b^2=1/2$, seven intersections coalesce at the origin. The factor $Y$ in $G=Y(Y^2+2bX)$ contributes one at zero. Substitution of $X=-Y^2/(2b)$ into $F$ leaves $-Y^6/(8b^3)$, contributing six.

All physical configurations have $a<1,\ h>0$. Artificial endpoints are included only to make the covering argument simpler.

## 4. The ordinary boxes

[generate.py](orbit-checks/generate.py) constructs the tensor Bernstein coefficients of $C_0=1,C_1,\ldots,C_5$ after multiplication by the same positive factor $32(1+x^2)^5(1+y^2)^5$. The tensor degrees in $a,h,x,y$ are $9,5,10,10$. For clarity, a power $s^j$ has coefficient

$$
\binom{N-j}{i-j}/\binom{N}{i}
$$

at index $i$ in degree $N$, with zero for $i<j$. The numerator arrays stored by the generator omit each $\binom{N}{i}$ until loading. The program checks the integer range by summing absolute upper bounds on the terms. All coefficients are generated from integers or exact fractions.

[Cert.cs](orbit-checks/Cert.cs) bisects the parameter boxes by midpoint de Casteljau subdivision, trying

$$
k\in\{0,\ \pm1,\ \pm2,\ \pm1/2,\ \pm3,\ \pm7\}.
$$

For each sign $s=\pm1$ map $t=su/(1-u)$, $0\le u<1$. The two polynomials tested in $u$ are

$$
s(1-u)^5 P(t),\qquad (1-u)^4 P'(t).
$$

Their ascending Bernstein coefficients before further subdivision are respectively

$$
(sC_5,C_4,\tfrac32sC_3,\tfrac72 C_2,14sC_1,126C_0),
 \quad
 (5C_4,\tfrac{15}2sC_3,\tfrac{35}2C_2,70sC_1,630C_0).
$$

The known positive common multiplier is implicit. On each subinterval, either all tensor coefficients of the first polynomial are strictly positive, all are strictly negative, or all coefficients of the second are strictly positive. Since the Bernstein basis is nonnegative and sums to one, these alternatives certify that $P\ne0$ or $P'>0$ everywhere covered. Both signs must pass at a common slope. The routine first tries a subset of coefficients as a rejection shortcut and always checks all 7,260 parameter controls before accepting. A covered parameter box and its subintervals certify all their points simultaneously.

### Roundoff allowance

The ordinary verifier assumes IEEE-754 binary64 arithmetic rounded to nearest. For a slope let $M$ be the largest initial absolute control entry divided by the associated positive zeroth control, across all six entries and parameter indices. A tensor subdivision uses convex averages, so this bound persists. Each row of the two displayed transformations has absolute row sum at most 630, which also persists under the interval subdivision in $u$.

For every sign test the verifier rejects magnitudes at most $2\cdot10^{-13}\,630M$ times the local zeroth control. Here is an explicit error justification. All stored integer entries have magnitude below $2^{52}$. Loading requires one division. There are at most 50 parameter bisections of degrees at most ten, giving at most 500 rounded additions along a path, with multiplication by $1/2$ exact in the normal range. The $u$-axis undergoes at most 13 bisections of degree at most five, giving at most 65 further additions. A six-term dot product uses at most eleven operations. Expanding these operations into paths and taking absolute values gives an absolute error bounded by

$$
\big((1+2^{-53})^{580}-1\big)\,630M
$$

times the exact local zeroth control. This is below $7\cdot10^{-14}\,630M$ times that control. The same estimate covers the relative error in the positive zeroth control, and the calculation of $M$ and the tolerance adds fewer than ten rounding steps. There is no underflow in these transformations. The loading denominator is at most $126\cdot10\cdot252^2<2^{27}$. Nonzero loaded entries lie on the $2^{-79}$ lattice. After 500 halvings the spacing is at least $2^{-579}$, and the scalar controls have spacing at least $2^{-66}$. Products and sums are multiples of $2^{-645}$, above the subnormal range when nonzero. The exact zeroth control is at least 32, from the positive multiplier's expansion. These margins establish the signs used in the proof. Splitting priorities affect only runtime.

## 5. Rescaling the sevenfold limit

Let $B_0=1/\sqrt{2}$ and $R=\max(a,h,|b-B_0|)$. The physical problem has $R>0$. Write

$$
a=RA,\quad h=RH,\quad b=B_0+RE .
$$

Then $A,H\in[0,1], E\in[-1,1]$, and at least one of $A=1,H=1,E=1,E=-1$ holds. In the first two cases $R\le1/32$. In the other cases $R\le1/16$, since $C(7/16)\le b\le C(3/8)$ on the specified box. These four charts, along with $y$ and both orientation signs, cover the exceptional domain.

[cusp.py](orbit-checks/cusp.py) expands the exact coefficients about $B_0$, reducing $B_0^2=1/2$. It directly verifies divisibility by $R$ for $C_1,C_3,C_4,C_5$ treating $d,W$ as independent. Write $D_2=C_2,\ D_i=C_i/R$ for the other four. Set $s=\sqrt R,\ t=sv$. The scaled quintic $P(sv)/R$ equals

$$
D_5+5sD_4v+15RD_3v^2+35sD_2v^3+70R^2D_1v^4+126sRv^5.
$$

Completing a square, using $280^2/(4\cdot630)<32$, gives

$$
P'(sv)/R\ \ge\ T v^2+J v+L,\qquad
 T=105D_2-32(RD_1)^2,\quad J=30sD_3,\quad L=5D_4.
$$

[Cusp.cs](orbit-checks/Cusp.cs) evaluates these expressions by interval arithmetic with outward rounding. It requires $T>0$. If $4TL>J^2$, the derivative is positive everywhere. Otherwise it seeks $m\in\{1,2,4,8\}$ with $2Tm>|J|$ and $Tm^2-|J|m+L>0$. This proves a positive derivative on $|v|\ge m$. On the remaining finite interval it recursively verifies either a nonzero quintic or a strictly positive lower quadratic by interval Horner evaluation. Every operation on a bound is widened to the neighboring binary64 numbers using BitDecrement and BitIncrement, including square roots. The chart endpoints and bisection points are exact dyadics. The interval code may replace $(RD_1)^2$ in the subtracted term by the square of an upper bound on $|RD_1|$. This only weakens the lower bound. The chosen slopes are $0,\pm1,\pm1/2,\pm2$. This proves the same upward-crossing criterion on the remaining boxes.

## 6. Reproduction

The attached programs regenerate the coefficient files and run the checks. From the orbit-checks folder, with Python 3, NumPy, and PowerShell 7 on a little-endian IEEE-754 host, run the following commands with Python assertions enabled.

~~~powershell
python ../checks/check_collar.py
python generate.py
python cusp.py
pwsh -NoProfile -File ./run.ps1
~~~

The collar check uses exact rational arithmetic. The ordinary and rescaled checks throw on any unresolved terminal box. The recorded run visited 20,130 ordinary parameter boxes after exclusions and 35,900 rescaled boxes, including internal nodes. Both checks reported zero unresolved boxes. The two rational collar margins exceeded 0.00395 and 0.00262. See [results.txt](orbit-checks/results.txt) for the subdivision output.

Together the three regions cover the full open obtuse range. The multiplicity argument in Section 2 and the five distinct pairs of Section 1 establish the claimed sharp maximum.
