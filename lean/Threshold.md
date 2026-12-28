# Exact angle threshold for a symmetric pair of orbital planes

Fix two periapsis directions with obtuse angle $\theta$. Place the first parabola in the plane of the two directions. The second parabola lies in the plane spanned by its own direction and a normal to the first plane. Either parabola may play either role.

**Over all positive periapsis ratios, the maximum number of distinct real stationary pairs in this family is**

$$
\begin{cases}
5 & 90^\circ<\theta<\theta_* ,\\
3 & \theta_* \le \theta<180^\circ ,
\end{cases}
\qquad
\theta_*=\arccos\!\left(\frac{-5}{3\sqrt3}\right)
\approx164.20683095^\circ .
$$

[The final Lean theorem](Threshold.lean) is `FivePairs.Threshold.geometric_maximum`. It uses the parameter $a=-\cos\theta$ and the exact threshold $5/(3\sqrt3)$. The orientation condition in the [manuscript’s coordinates](../five-pairs.md) is $W=0$ with either $b^2=1,d=0$ or $d^2=1,b=0$. The proof allows sign changes of the transverse vectors and exchange of the two parabolas. The maximum for unrestricted plane orientations at or beyond $\theta_*$ remains a separate question.

## Reduction to two cubics

Take $b=1,d=W=0$, put $n=\sqrt{1-a^2}$, and denote the two periapsis distances by $1,\lambda$ with $\lambda>0$. Following the [construction in the supplement](../review/extension.md), write

$$
\begin{aligned}
A(x)&=ax+n, & L(x)&=a-ax^2-2nx,\\
S(x)&=L(x)-\lambda, & C(x)&=x(x^2+1)-\lambda A(x),\\
E(x)&=C(x)+A(x)S(x).
\end{aligned}
$$

The stationarity equations are $C(x)+A(x)y^2=0$ and $y(y^2-S(x))=0$. The axis contributes the real roots of $C$. Each off-axis pair requires $E(x)=0$ and $S(x)>0$, and each such $x$ yields two choices of $y$.

Whenever $S(x)>0$, the identity $aS(x)=1-a\lambda-A(x)^2$ gives $a\lambda<1$. Consequently $C$ is strictly increasing and the axis contributes just one pair. If there are no off-axis pairs, the cubic $C$ gives at most three.

The projection determinant is $-CE^2$. Every admissible root of $E$ lies below $a/n$, since $S(x)<0$ for $nx\ge a$. Three real roots of $E$ counted with multiplicity would have average $a/n$ by Viète’s formula. At most two can be admissible. [Symmetric.lean](Symmetric.lean) also proves the five-pair bound with local complex multiplicity in the normalized orientation, including a shared root of $C$ and $E$.

## Excluding a second off-axis abscissa

At each off-axis solution $A(x)>0$. This follows immediately for $x\ge0$. For $x<0$, strict increase of $C$ gives $C(x)<C(0)<0$, hence $A(x)=-C(x)/S(x)>0$.

The polynomial

$$
P(x)=x(x^2+1)-A(x)L(x)
=(1+a^2)x^3+3anx^2+3n^2x-na
$$

has derivative $3(x^2+A(x)^2)>0$ and a unique positive zero $c$. At any off-axis solution $P(x)=E(x)-2A(x)S(x)<0$, so $x<c$. At the contact ratio $\lambda_0=L(c)=c(c^2+1)/A(c)>0$ one has $E_{\lambda_0}(c)=0$ and $nc<a$.

Set $s=\sqrt3$. At and above the threshold, $3sa\ge5$, so

$$
P\left(\frac{n}{s-a}\right)
=\frac{n(10-6sa)}{(s-a)^3}\le0 .
$$

It follows that $c\ge n/(s-a)$, hence

$$
E_{\lambda_0}'(c)=((s-a)c-n)((s+a)c+n)\ge0.
$$

The key quantity is $H(x)=A(x)E_\lambda'(x)-aE_\lambda(x)$. The terms involving $\lambda$ cancel identically, so $H(c)=A(c)E_{\lambda_0}'(c)\ge0$. Since $H'(z)=6nA(z)(nz-a)<0$ between an off-axis root $x$ and $c$, we have $H(x)>0$. Thus $E_\lambda'(x)>0$ at every off-axis root.

There cannot be two such roots. Between them $E_\lambda''(z)=6n(nz-a)<0$, so the derivative at the second root would be negative. Lean checks the corresponding polynomial finite-difference identities directly. This leaves at most one off-axis abscissa and hence at most three distinct pairs.

## Attainment and multiplicity

For every $a$ the ratio $\lambda=a/2$ gives the two off-axis solutions $(0,\pm\sqrt{a/2})$ and a real axis solution. This attains three when $3sa\ge5$. When $3sa<5$, the initial contact has negative slope. [Sharpness.lean](Sharpness.lean) verifies the perturbation giving exactly five simple solutions, including nonvanishing of their Jacobian determinants.

At $a=5/(3\sqrt3)$ the particular contact ratio $\lambda_0=3\sqrt3/8$ gives only one distinct real pair, $(\sqrt2/4,0)$. Its local intersection multiplicity is five. [Endpoint.lean](Endpoint.lean) proves the explicit local algebra isomorphism with $\mathbb C[Y]/(Y^5)$ at every truncation order $N\ge5$, and [Symmetric.lean](Symmetric.lean) identifies the resulting stable dimension with the common local length definition.

The argument uses no numerical subdivision certificates. Its hypotheses and conclusions can be checked with the [Lean project instructions](README.md).

**Yanni Roguski**
