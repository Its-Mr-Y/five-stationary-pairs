# At most three stationary distances for nearly opposite parabolic orbits

**Yanni Roguski**

## Statement

Let two Keplerian parabolas in three-dimensional Euclidean space share a focus. Write $c$ for the dot product of their unit periapsis directions. If

$$
-1<c\le -1+10^{-5},
$$

then the squared distance on their product has at most **three** real stationary pairs, counted with local complex intersection multiplicity. This bound is sharp for every such $c$. It covers arbitrary positive periapsis distances and arbitrary relative positions of the orbital planes.

The interval $-1<c<0$ is the obtuse-angle case of [Conjecture 6.2 in Goel’s revised preprint](https://github.com/david44hello/paper_confocal-conics-stationary-points/blob/v2/tex/P056_v2.tex#L1079-L1083) (version 2, 23 December 2026). This appendix proves the stronger bound of three on the indicated subinterval. The [main argument](five-pairs.md) treats the remaining obtuse angles. Here $\lambda$ denotes the periapsis scale called $h$ in the main argument. The letter $h$ below has a different local meaning. The proof uses a one-dimensional minimization followed by Rolle's theorem. Two elementary scalar inequalities are checked by exact rational arithmetic in the accompanying file [check_collar.py](checks/check_collar.py).

## Coordinates and estimates

Put the focus at the origin. Scale and order the two periapsis distances to $1,\lambda^2$, with $0<\lambda\le1$. Write $u_i,m_i$ for orthonormal pairs of periapsis and transverse directions. Use the regular parametrizations

$$
r_1=(1-X^2)u_1+2Xm_1,\qquad r_2=(\lambda^2-Y^2)u_2+2\lambda Ym_2.
$$

Set $r=-c,\ \epsilon=1-r,\ n=\sqrt{1-r^2},\ z=m_1\cdot u_2/n,\ k=u_1\cdot m_2/n,\ W=m_1\cdot m_2$. Let $w=(X,Y),\ R=|w|,\ j=\lambda k,\ \rho=\sqrt{z^2+j^2},\ A=(\lambda^2 z,j)$. Up to a constant the potential $V=|r_1-r_2|^2/4$ is

$$
V(w)=\frac{R^4}4-\frac{\epsilon}2X^2Y^2
 + nP(w)+\frac12 w^T(T+\mu I)w-n A\cdot w,
 \qquad P=zXY^2+jX^2Y,
$$

where

$$
T=\begin{pmatrix}D&-2\lambda W\\-2\lambda W&-D\end{pmatrix},\quad
 D=\frac{(1+r)(1-\lambda^2)}2,\quad
 \mu=\frac{\epsilon(1+\lambda^2)}2,\quad h=\sqrt{D^2+4\lambda^2W^2}.
$$

Thus $T$ has eigenvalues $\pm h$.

The vectors perpendicular to $u_1,u_2$ respectively in their common span, directed toward the other axis, have dot product $r$. Decomposing $m_i$ along these directions and a common normal gives
$W=rzk\pm\sqrt{1-z^2}\sqrt{1-k^2}$. In particular,

$$
1-|W|-\epsilon\le z^2+k^2\le1+|W|+\epsilon.
$$

Indeed, replace $r$ by 1 to obtain $W_0$, the dot product of two planar unit vectors with first coordinates $z,k$. Their matrix of summed outer products has eigenvalues $1\pm|W_0|$, and $|W_0-W|\le\epsilon$.
Consequently $h\le0.02$ gives $\lambda^2>0.979,\ |W|<0.011,\ \rho<1.01$, and $h\le0.0026$ gives $|A|>0.99$ by $|A|\ge\lambda^2\sqrt{z^2+k^2}$.

Write $B=-\epsilon X^2Y^2/2$. For unit vectors $e,v$, the following bounds hold, with Euclidean operator norms.

$$
\begin{array}{lll}
 |\nabla P|\le1.5\rho R^2,&\|\nabla^2P\|\le3\rho R,&|P'''[e,v,v]|/2\le1.5\rho,\\
 |\nabla B|\le\epsilon R^3,&\|\nabla^2B\|\le1.5\epsilon R^2,&|B'''[e,v,v]|/2\le1.5\epsilon R .
\end{array}
$$

For example the gradient of $P$ is $M(w)(z,j)^T$, where $M$ has diagonal $Y^2,X^2$ and off-diagonal $2XY$. Its operator norm is at most $1.5R^2$ by its two eigenvalues. Also $P'''[e,v,v]/2=e\cdot\nabla P(v)$ and $P''[v,v]=2w\cdot\nabla P(v)$. The analogous expressions for $B$ follow from $B''=-\epsilon M(w)$ and symmetry of the fourth derivative.

## Two choices of the elimination direction

Choose a fixed unit vector $e$ and consider every real solution of $V_e=0$. We show that at each such point there is an $L>0$ such that, with $q=w/L$, $|q|\le1$, and $H=\nabla^2 V$,

$$
\left|He/L^2-e-2(q\cdot e)q\right|\le d,\qquad
 \left|\frac{V'''[e,v,v]}{2L}-q\cdot e-2(e\cdot v)(q\cdot v)\right|\le b
 \tag{1}
$$

for every unit $v$. The pair $(d,b)$ is either $(0.134,0.134)$ or $(0.2,0.045)$.

* If $h\ge130n^2$, choose a unit eigenvector of $T$ with eigenvalue $h$ and put $L=\sqrt{h+\mu+R^2}$. The two errors are at most

$$
1.5\epsilon+\frac{1.5 n\rho}{\sqrt h}
$$

by $2R\sqrt h\le R^2+h$. Both errors are below $0.134$ since $1.5(1.01)/\sqrt{130}<0.133$ for $h\le0.02$. If $h>0.02$ use $\rho\le\sqrt2$ and $n^2\le0.00002$.

* If $h<130n^2$, then $h<0.0026$. Choose $e=A/|A|$ and $L=R$. The equation $V_e=0$ implies

$$
0.99 n < (1+\epsilon)R^3+1.515 nR^2+(h+\mu)R.
$$

It follows that $R>0.94 n^{1/3}$, by substitution using $n^{2/3}<0.02715,\ n^{4/3}<0.000737,\ h+\mu<131 n^2$.
The errors in (1) are bounded by

$$
1.5\epsilon+\frac{131 n^{4/3}}{0.94^2}
 +\frac{3.03 n^{2/3}}{0.94}<0.2,\qquad
 1.5\epsilon+\frac{1.515 n^{2/3}}{0.94}<0.045.
$$

## A scalar inequality

Let $x=|q\cdot e|$. If the unit vector $v$ satisfies $v\cdot He=0$, then (1) gives

$$
|e\cdot v+2(q\cdot e)(q\cdot v)|\le d.
$$

We claim

$$
\bigl(|q\cdot e+2(e\cdot v)(q\cdot v)|+b\bigr)^2
 < 0.49(1+2x^2-d). \tag{2}
$$

Changing signs of $e,v$ for this inequality, write $q\cdot e=x\ge0,\ q\cdot v=p\ge0,\ e\cdot v=u$, so $|u+2xp|\le d$. For the upper bound,

$$
x+2up\le x+\min(2d,d^2/(4x)),
$$

using $2up\le2dp-4xp^2$ and interpreting the minimum as $2d$ at $x=0$.

For the lower bound it suffices to consider $u=-a\le0$. Put $s=\sqrt{1-a^2}$. Then $p\le s-ax$ by Cauchy–Schwarz in the line orthogonal to $e$. The endpoint $a=1$ is impossible since $v=-e$ and $e^THe>0$. For $a<1$,

$$
x\ge L_0=\frac{\max(0,a-d)}{2s},\quad
 x\ge L_1=L_0(1+aL_0/s),\quad
 -x-2up\le 2as-(1+2a^2)L_1.
$$

The second inequality follows from $x(s-ax)\ge(a-d)/2$ when $a>d$.

For completeness the [exact checker](checks/check_collar.py) divides $[0,1]$ into 1024 equal intervals. In the first estimate it uses the upper endpoint for $x$ outside the minimum and the lower endpoint inside the minimum and on the right side of (2). In the second estimate it replaces $s$ by an upper bound from integer square root at the left endpoint, $a$ by its lower endpoint in $L_0,L_1,1+2a^2$ and its upper endpoint in $2as$. This gives a lower bound for $L_1$, used in place of $x$ on the right side of (2). Each resulting rational difference of right side minus squared nonnegative upper bound exceeds $0.002$ for both pairs of constants.

## Elimination, multiplicity and sharpness

Write $w=\xi e+\eta f$ in an orthonormal frame. At any real zero of $V_\xi$, (1) gives $V_{\xi\xi}\ge L^2(1+2x^2-d)>0$. For every fixed $\eta$, the cubic $V_\xi$ has positive leading coefficient and every real root is simple and crosses upward. Hence it has exactly one real root $\xi(\eta)$, a real analytic function. Let $U(\eta)=V(\xi(\eta)e+\eta f)$. With $t=\xi'e+f,\ v=t/|t|$, one has $e^THt=0$ and

$$
U''''=|t|^4\left(V''''[v,v,v,v]-3\frac{V'''[e,v,v]^2}{V_{\xi\xi}}\right).
$$

Indeed $U'''=V'''[t,t,t]$, and twice differentiating $V_\xi=0$ gives $\xi''=-V'''[e,t,t]/V_{\xi\xi}$. The first term in parentheses is at least $6(1-\epsilon/2)$, since $v_X^2v_Y^2\le1/4$. The subtracted term is less than $12(0.49)$ by (1) and (2). Therefore $U''''>0$.

Rolle's theorem with multiplicities gives at most three real zeros of $U'$. Since $V_{\xi\xi}\ne0$ along the real graph, the complex analytic implicit function theorem identifies the local intersection multiplicity of $(V_\xi,V_\eta)$ with the vanishing order of $U'=V_\eta$ there. This proves the bound.

Finally choose $\lambda=1$, with $m_1=m_2$ a unit normal to the two periapsis vectors. Then $z=j=0,\ W=1$. The pairs $(0,0),(1,1),(-1,-1)$ all solve the gradient equations, attaining the bound.

## A wider sufficient condition

The same proof gives the bound of three for any configuration with $0<\epsilon\le0.04,\ h>0$ satisfying

$$
1.5\epsilon+\frac{1.5n\rho}{\sqrt h}\le0.134 .
$$

Indeed, take the positive eigendirection in the first case above. This inequality directly establishes (1), and the strict bound (2) still yields $U''''>0$ since $6(1-\epsilon/2)\ge12(0.49)$. No small-$h$ argument or estimate on $\rho$ is required. The example with $m_1=m_2$ normal to both axes and $\lambda=1$ satisfies this condition for every angle in this extended range.
