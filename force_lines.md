# Degenerate equilibria under a uniform force

**Yanni Roguski**

**Companion to Counting equilibria of rotating Newtonian point masses**

A uniform force in the rotating frame changes the balance equation to $\Phi(q)=h$, where $\Phi(q)=q-\sum_i m_i(q-c_i)/\|q-c_i\|^3$. The applied force is $-h$ in these units. If simple equilibria merge at a finite noncollision point, the implicit function theorem forces $\det D\Phi(q)=0$.

## Theorem

Fix $n\ge2$ distinct real planar sites and positive masses. As $h$ varies along any straight line, at most

$$
B_n=3\cdot 2^{n-1}n(5n-2)
$$

distinct physical pairs $(q,h)$ give a degenerate equilibrium. More precisely, in the notation of the companion note, let $C_j$ count, among the $2^{n-1}$ choices indexed by $i\ne j$, the sign patterns satisfying

$$
\sum_{i\ne j}\frac{\epsilon_i m_i}{\sqrt{\beta_j-\beta_i}}=0,\qquad \epsilon_i\in\{-1,1\}.
$$

The choice of initial square roots does not affect the count. The number of solutions on the complexified line, with multiplicities and all distance signs, is at most

$$
B_n-3\sum_j C_j.
$$

Equality holds in this algebraic count for any line avoiding the sites with $C_j>0$. For fixed sites, outside finitely many proper linear conditions on the masses, the count is $B_n$ on every line.

Several solutions may occur at the same force. A degeneracy need not change the number of real equilibria, and the theorem makes no claim about orbital stability.

## Proof

Use the product $C\times E$ and functions $F,G$ of Section 1 of the companion note. Put $p=2^{n-1}, d=2^n$. An affine line gives the equation

$$
H=A F+B G-c=0,\qquad AB\ne 0,
$$

since a nonzero real linear functional has two nonzero conjugate coefficients in the split coordinates. Avoidance means $A\alpha_j+B\beta_j\ne c$. Applying the same linear change on source and target gives the Jacobian

$$
J=\det\frac{\partial(F,G)}{\partial(u,v)}
 =\left(1+\frac12 S_{33}\right)^2-\frac94 S_{15}S_{51},
 \qquad S_{kl}=\sum_i\frac{m_i}{r_i^k s_i^l}.
$$

On the open set of finite coordinates and nonzero roots the problem is precisely $H=J=0$, as $h$ is determined by the equilibrium.

### Intersection number and properness

The pole divisor of $H$ has order three on each finite branch fiber and two on each infinity fiber. That of $J$ has order six on each finite branch fiber. The diagonal term is $-2m_i^2/(r_i^6s_i^6)$ there, and the mixed terms have lower pole order. There are no other polar components. By the product intersection rule, the total is

$$
2(3n+2)p\cdot 6np=12n(3n+2)p^2.
$$

Clear poles locally. The cleared $H$ never vanishes on a single boundary fiber away from crossings because only one highest pole term survives. At the crossings its lowest homogeneous part is, up to nonzero coefficients on both monomials,

* a sum of two squares in local parameters at $R_j\cap S_j$ or $R_\infty\cap S_\infty$,
* a sum of two cubes at $R_i\cap S_j$ for $i\ne j$, or at either type of mixed infinity crossing.

These forms follow by multiplying by the two pole powers. For example, at distinct finite roots $r_i=r,s_j=s$, the cubic terms of $r^3s^3H$ are $-A m_j r^3/r_j-B m_i s^3/s_i$, with the denominators evaluated at the crossing. Each lowest form has distinct linear factors over the complex numbers, hence gives smooth transverse branches, one per tangent.

Every component of the cleared $H$ must meet the boundary, by projecting a projective curve to a factor where it is nonconstant. Thus $H$ is reduced. On a common component of $H,J$, the differential of $H$ would be nonzero at a general point, and $dF,dG$ would be proportional to it. Both functions would be constant on that component, since both derivatives along the curve vanish. This is impossible. The finiteness proof in Section 1.3 works for every complex fiber $F=f,G=g$ by translating $u,v$ and the two site lists separately by $f,g$. It only needs a site with $\alpha_i\ne f$, which exists for $n\ge2$. Consequently all intersections are isolated.

### Local contributions

At a matching finite pair the cleared $J$ is $-2m_j^2$, and at the double infinity it is 1. Neither contributes. At different finite roots, on any of the three branches of $H$ both $r,s$ have order one. In $S_{15}S_{51}$ the unique term with pole order ten is the product of the order-five terms from sites $j,i$, respectively. The square in $J$ has pole order at most six. Thus $r^6s^6J$ has order two per branch, giving six per crossing.

At $R_\infty\cap S_j$, take $t=1/r_j,w=s_j$, so $u=\alpha_j+t^{-2},v=\beta_j+w^2$. Set $D=m_jt^3/w^3$. Then

$$
F=\alpha_j+(1-D)t^{-2}+O(t),\qquad
 G=\beta_j+(1-D)w^2+O(t^3).
$$

Here the error terms come from the other sites. The cubic part of $t^2w^3H$ is $A(w^3-m_j t^3)$. On each of the three branches $w=\kappa t+O(t^2)$, with $\kappa^3=m_j$. Substituting into $H=0$ yields

$$
D=1+\delta t^2+O(t^3),\qquad \delta=(A\alpha_j+B\beta_j-c)/A.
$$

Define

$$
K=\sum_{i\ne j}\frac{m_i}{(tr_i)^5s_i},\qquad K_0=K(0,0).
$$

Since $tr_i$ and $s_i$ for $i\ne j$ are analytic units in $t^2,w^2$, one has $K=K_0+O(t^2)$ on each branch. Substitution of

$$
S_{33}=D+O(t^3),\quad S_{15}=D/(t^2w^2)+O(t),\quad
 S_{51}=Dt^2w^2+t^5K
$$

gives

$$
J=(1-D)(1+2D)-\frac94 D\frac{t^3}{w^2}K+O(t^3).
$$

This has order one for $K_0\ne0$. If $K_0=0$ it has order at least two, exactly two when $\delta\ne0$. Clearing the pole by $w^6$ adds six. Thus each crossing contributes 21 plus at least three more in the cancellation case, exactly three more if the line avoids the site. Swapping the two factors gives the same conclusion at $R_j\cap S_\infty$.

### Counting the cancellations

At $R_\infty\cap S_j$ the $n-1$ signs of $tr_i$ and the $n-1$ signs of $s_i$ for $i\ne j$ vary independently. Their products give each sign pattern exactly $p$ times. Hence $pC_j$ crossings cancel. The swapped case gives the same number by complex conjugation of site coordinates and reality of the masses.

Subtract the boundary lengths and divide by the degree $d$ of the unramified cover over the interior. The result is at most

$$
\frac{p^2}{d}\big[12n(3n+2)-6n(n-1)-42n\big]-\frac{6p}{d}\sum_j C_j
 = B_n-3\sum_j C_j.
$$

The conditions for equality follow from the local orders above. Each cancellation condition is a nontrivial linear equation on the masses. This proves the theorem. If a cancelling site is on the line, then $K_0=\delta=0$ gives $J=O(t^3)$ on each of its branches. One can therefore subtract a further $3\sum_{j:\,A\alpha_j+B\beta_j=c}C_j$ in the upper bound.

## Independent example

The accompanying [modular elimination check](checks/check_elimination.py) takes sites at $-2,2$ on the real axis, masses $1,3$, and $F+G=7$. Both auxiliary curves admit rational parameters, for example $r_1=t+1/t,\ r_2=t-1/t$. The resultant has homogeneous degree 768. Removing the measured boundary orders leaves 384, or 96 on the distance cover, as predicted. The script also checks a target away from the sites and a target at a site. These finite-field computations test particular examples and are independent of the proof over the complex numbers.
