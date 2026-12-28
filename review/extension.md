# Counterexample search and a larger interval attaining five

**Yanni Roguski**

Supplement to [the five-pair manuscript](../five-pairs.md) · [PDF](../pdf/extension.pdf) · [Live example](https://its-mr-y.github.io/five-stationary-pairs/) · [Full review](README.md) · [Prior work](PRIOR-ART.md)

For each angle $\theta$ strictly between $90^\circ$ and
$\arccos(-5/(3\sqrt3))\approx164.20683095^\circ$, a suitable pair of
confocal parabolas has five distinct simple stationary pairs. At the
upper endpoint the construction gives a single pair of multiplicity five.
The largest angle allowing five distinct pairs remains open here.

We use the notation of §1 of the manuscript. Set $a=-\cos\theta$,
$n=\sqrt{1-a^2}$ and normalize the periapsis distances to $1,h^2$.
The orientation $b=1,d=W=0$ is the same symmetric geometry used in the draft.
Its non-obtuse analogue appears in [Goel, version 2, §4](https://github.com/david44hello/paper_confocal-conics-stationary-points/blob/v2/tex/P056_v2.tex#L918-L938).
The new calculation varies the ratio of periapsis distances to extend
the construction beyond the interval in the draft. It does not require
the computer-assisted upper bound to show that five distinct pairs exist.

The two Python programs use only the standard library of Python 3.9 or later.
Run the commands below from the repository's `review/` directory with
Python assertions enabled.

~~~text
python stress.py 2
python nearcritical.py
~~~

## Eliminating a coordinate

Put $X=nx,Y=ny$ and divide each equation by $n$. This leaves rational
coefficients whenever $a,h,b,d,W$ are rational. Choose independent rational
half-angle tangents $s,t$ for the two orientations in their respective
$(p_i,v)$ frames. With
$(b,B)=((1-s^2)/(1+s^2),2s/(1+s^2))$ and $(d,J)$ defined using $t$, take
$W=abd+BJ$.

After clearing denominators let the two equations have the form
$Ay^2+By+C$ and $Dy^3+Hy+I$, where now $A,B,C,H,I$ are polynomials in $x$
and $D$ is a nonzero integer. Their resultant in $y$ is

$$
C(DC-AH)^2+AI(A^2I-ABH+3DBC)+DB^2(CH-BI).
$$

The script counts the real roots of this degree-nine polynomial by a Sturm
sequence, recursively counting the gcd with the derivative to retain
multiplicities. It repeats with the two axes exchanged. The smaller count
is an upper bound. Both counts can overestimate the number of real pairs
when nonreal conjugate pairs project onto real points. This elimination
is related to the [degree-nine formula of Kholshevnikov and Baluyev](https://www.aspbooks.org/publications/316/110.pdf#page=6).

For a factored second equation $y(Dy^2+H)$ with first equation $Ay^2+C$,
the exact real count is the real count of $C$ plus twice the number of
real roots of $DC-AH$ at which $H\le0$. The latter count uses the
Sturm–Tarski queries of $H$ and $H^2$, again with multiplicities. An
off-axis component that meets $y=0$ contributes twice its multiplicity
in $DC-AH$ because the algebra obtained by adjoining $y^2=-H/D$ is free
of rank two.

The stress run tests 8,549 distinct rational inputs. In 313 cases both
coordinate projections exceeded the proposed bound. Every such case had
the above factorization and the sign test resolved all of them. These
are finite checks of a proposed theorem.

At $120^\circ$ the worked example in the draft illustrates the trap.
On $Y=0$, the strictly increasing cubic has one real and two nonreal
roots. The two nonreal ones both project to the real coordinate $Y=0$.
On the other branch, the larger quadratic root
$X=(3\sqrt{3}+\sqrt{51})/6$ is real, but
$Y^2=1/4-X^2/2-\sqrt{3}X<0$. Those two nonreal pairs both project
to this same real $X$. Thus each coordinate projection counts seven
real roots with multiplicity, while only five pairs are real.

## A larger interval of sharpness

In the manuscript's original variables set $b=1$, $d=W=0$ and
$\lambda=h^2$. Define

$$
\begin{aligned}
S_\lambda(X)&=a-\lambda-aX^2-2nX,\\
C_\lambda(X)&=X^3+(1-a\lambda)X-n\lambda,\\
E_\lambda(X)&=C_\lambda(X)+(aX+n)S_\lambda(X).
\end{aligned}
$$

Then $F=C_\lambda+(aX+n)Y^2$ and $G=Y(Y^2-S_\lambda)$.
Let $X_0$ be the unique positive root of

$$
P(X)=(1+a^2)X^3+3anX^2+3n^2X-na.
$$

Take $\lambda_0=a-aX_0^2-2nX_0$. Since $P(X)=C_{a-aX^2-2nX}(X)$,
one has
$\lambda_0=X_0(X_0^2+1)/(aX_0+n)>0$, and the defining formula gives
$\lambda_0<a$. The value $E_{\lambda_0}(X_0)$ is zero and

$$
E_{\lambda_0}'(X_0)=(3-a^2)X_0^2-2anX_0-n^2.
$$

The positive zero of the quadratic on the right is $n/(\sqrt3-a)$.
Since

$$
P\left(\frac{n}{\sqrt3-a}\right)=
\frac{n(10-6\sqrt3 a)}{(\sqrt3-a)^3},
$$

this derivative is negative for $0<a<5/(3\sqrt3)$. Fix $X_*$ just
to the left of $X_0$ such that $E_{\lambda_0}(X_*),S_{\lambda_0}(X_*)$
are both positive. Increase $\lambda$ slightly above $\lambda_0$,
keeping $\lambda<a$ and both signs positive. The interval
$\{S_\lambda>0\}$ has a right endpoint strictly below $X_0$. At either
endpoint $E_\lambda=C_\lambda<0$, since $C_\lambda$ is strictly increasing
and $C_\lambda(X_0)<0$. Hence $E_\lambda$ has two distinct roots inside
this interval, each giving two distinct real values of $Y$. The unique
real axis root of $C_\lambda$ gives a fifth pair.

The two interior roots change sign and must be simple, since $E_\lambda$
is cubic and the signs at the endpoints agree. Neither associated value
of $Y$ is zero. The real axis root lies to the right of the interval,
since $C_\lambda$ is negative at the right endpoint. Thus the proposed
bound is attained by five distinct simple pairs
at every angle strictly between $90^\circ$ and
$\arccos(-5/(3\sqrt3))\approx164.20683095^\circ$.

At the upper endpoint let $a=5\sqrt3/9$, $n=\sqrt6/9$,
$\lambda_0=3\sqrt3/8$ and $X_0=\sqrt2/4$. Then

$$
E_{\lambda_0}(X)=\frac{2}{27}(X-\sqrt2/4)^2(X-7\sqrt2).
$$

At $(X_0,0)$ the axis branch contributes one because $C'_{\lambda_0}(X_0)=3/4$.
On the other smooth branch $Y^2=S_{\lambda_0}(X)$, $X(Y)-X_0$ vanishes
to order two since $S'_{\lambda_0}(X_0)\ne0$. Hence $E_{\lambda_0}(X(Y))$
has order four and the total intersection multiplicity is five. This
does not exclude five distinct pairs with other orientations at or
beyond this endpoint.

## The default simulation at exactly 164.2°

This additional calculation accompanies the simulation update. It uses the
decimal $\lambda=0.6494095520738123$ as an exact rational number with
$a=\cos(79\pi/900)$ and $n=\sin(79\pi/900)$. The
[rational check](../checks/check_164.py) bounds $\pi$ with consecutive
alternating sums in Machin's identity, then encloses sine and cosine with
consecutive Taylor sums. All endpoints below are exact decimals.

| Interval in $X$ | Sign at left | Sign at right | Equation |
|---|---|---|---|
| $(0.35341034,0.35341035)$ | negative | positive | $E_\lambda=0$ |
| $(0.35351761,0.35351762)$ | positive | negative | $E_\lambda=0$ |
| $(0.35355338,0.35355339)$ | negative | positive | $C_\lambda=0$ |

The function $S_\lambda$ decreases on the positive axis and is positive
at the right ends of both intervals for $E_\lambda$. Each root there
gives two choices $Y=\pm\sqrt{S_\lambda(X)}$.
Also $E_\lambda(1)=2-2(a+n)(\lambda+n)<0$, and the leading coefficient
of the cubic is $1-a^2>0$. Its third root lies above 1, where
$S_\lambda<0$. The strictly increasing $C_\lambda$ gives exactly one
axis root. This establishes exactly five real pairs for the displayed
geometry independently of the global bound.

The [guided sweep](../family.js) chooses a ratio inside the interval
of five-pair examples. The [browser solver](../solver.js) recomputes
the coordinates from the rounded inputs. The exact endpoint preset
uses the radical solution from the previous section.

## Reproducible checks

The [near-endpoint script](nearcritical.py) uses bisection and exact
fractions to choose $a,h$ in this family. It prints [14 examples](nearcritical.log)
and applies the factored Sturm test to each. The last value of $a$ is
less than $2^{-192}$ below $5/(3\sqrt3)$. The argument for the full open
interval rests on the signs and continuity above.
