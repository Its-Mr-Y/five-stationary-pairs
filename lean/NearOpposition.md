# Three stationary pairs near opposition

**Yanni Roguski**

Let $c$ be the dot product of the two unit periapsis directions. In the range $-1<c\le -1+10^{-5}$, [three_points](NearOpposition.lean) gives at most **three distinct real stationary point pairs** for arbitrary orbital planes and positive periapsis distances. In the normalized cubic system, [three_lengths](NearOpposition.lean) bounds the sum of local complex intersection multiplicities at the real solutions by three. [Results.three_maximum](Results.lean) shows that some choice of planes attains three distinct pairs for each prescribed pair of positive distances. This page describes the analytic argument behind the Lean proof. All terminating decimals denote exact rationals.

## Choosing a single direction

Use the notation of [the appendix](../parabolas.md). Write $V$ for one quarter of the squared distance, $w=(X,Y)$, $R=\|w\|$, $H=\nabla^2V$, $\epsilon=1+c$, and $n=\sqrt{1-c^2}$. The quadratic part has matrix $T+\mu I$, where $T$ has eigenvalues $\pm h$. The linear part is $-nA\cdot w$.

[CollarPlane.lean](CollarPlane.lean) identifies the gradient with the two orbital cubics. An exact Taylor expansion gives the directional derivatives. Splitting the matrix $M(w)$ of the appendix into a scalar part and a trace-free part gives $\|M(w)\|\le1.5R^2$. Polarization gives the mixed estimate.

[CollarScale.lean](CollarScale.lean) and [CollarEstimates.lean](CollarEstimates.lean) choose a unit vector $e$ once for the whole configuration.

* If $h\ge130n^2$, choose $e$ with $Te=he$ and $L^2=h+\mu+R^2$. The error constants are $(d,b)=(0.134,0.134)$.
* Otherwise take $e=A/\|A\|$. At every zero of $V_e$, the estimates give $0.99n<(1+\epsilon)R^3+1.515nR^2+131n^2R$. If $n\ge0.029R$, replacing $R$ by $n/0.029$ on the right and using $n^2\le0.00002$ contradicts this inequality. Thus $n<0.029R$. Take $L=R$ and $(d,b)=(0.2,0.045)$.

In either case $q=w/L$ has norm at most one, and both bounds in (1) of the appendix hold at every zero of $V_e$.

## A direct proof of inequality (2)

For unit $v$ with $v\cdot He=0$, put $x=q\cdot e$, $p=q\cdot v$, $u=e\cdot v$. Changing signs lets us take $x,p\ge0$. The first estimate in (1) and Cauchy–Schwarz on the components perpendicular to $e$ give

$$
|u+2xp|\le d,\qquad p^2+x^2-2uxp+u^2\le1.
$$

[Collar.lean](Collar.lean) uses these inequalities to prove

$$
(|x+2up|+b)^2<0.49(1+2x^2-d)
$$

without interval subdivision. When $x+2up\ge0$, use $2up\le2d$ for $x\le1/6$ and $2up\le d^2/(4x)\le1.5d^2$ otherwise.

For the negative sign put $a=-u$. Then $a-d\le2xp$ and $p^2+2a^2-da\le1$. Use the following rational constants.

| $d$ | $b$ | $A_0$ | $c_0$ | $K$ |
|---|---|---|---|---|
| 0.134 | 0.134 | 1.217 | 0.145 | 0.633 |
| 0.2 | 0.045 | 1.234 | 0.187 | 0.609 |

Completing the square gives $p\le A_0-0.9a$. Substitution into $a-d\le2xp$ gives $x\ge0.75a-c_0$. These two linear bounds imply

$$
0\le 2ap-x+b\le K+0.22x,\qquad
(K+0.22x)^2<0.49(1+2x^2-d).
$$

The last three comparisons follow from positive quadratic polynomials with strictly negative discriminants. Combining (1) and (2) gives $V_{ee}>0$ and

$$
V''''[v,v,v,v]-3\,V'''[e,v,v]^2/V_{ee}>0.
$$

## The global graph and the count

Choose a perpendicular unit vector $f$ with $\det(e,f)=1$. On each line $yf+\mathbb R e$, $V_e$ is a cubic with positive leading coefficient. Every zero crosses upward. [CollarGraph.lean](CollarGraph.lean) proves that there is a unique zero $w(y)=yf+\xi(y)e$. The signs on either side give continuity. The exact cubic divided difference gives $\xi'=-V_{ef}/V_{ee}$.

Write $t=w'(y)$ and $g(y)=V_f(w(y))$. Stationary points correspond to zeros of $g$. [CollarDifferential.lean](CollarDifferential.lean) proves $t\cdot He=0$ and

$$
g'=t\cdot Ht,\qquad
g''=V'''[t,t,t],\qquad
g'''=V''''[t,t,t,t]-3\,V'''[e,t,t]^2/V_{ee}>0.
$$

[CollarRolle.lean](CollarRolle.lean) counts each zero once, adds one when $g'=0$, and adds another when both $g'=g''=0$. Three applications of Rolle’s theorem bound the sum by three. [JetBound.lean](JetBound.lean) bounds the local complex intersection length at each point by its corresponding count.
