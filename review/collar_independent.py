"""Independent exact Bernstein proof of the collar scalar inequalities."""
from fractions import Fraction as F
from math import comb
import numpy as np
from numpy.polynomial import Polynomial as Poly
if not __debug__:
    raise RuntimeError("Run without -O")

def constants():
    eps=F(1,100000)
    N=2*eps
    # h <= H implies lambda^2 >= 1-2H/(2-eps), |W| <= H/(2 lambda).
    for H,L,W in [(F('.02'),F('.979'),F('.011')),
                  (F('.0026'),F('.997'),F('.0014'))]:
        assert 1-2*H/(2-eps)>L and H*H<4*L*W*W
        assert 1+W+eps<F('1.01')**2
        if H==F('.0026'):
            assert L**2*(1-W-eps)>F('.99')**2
    gap=F('.134')-F('1.5')*eps
    assert gap**2*130 > F('1.515')**2
    assert gap**2*F('.02') > F('1.5')**2*2*N
    # In the low-h case the assumed R<=.94 n^(1/3) would force
    # the upper bound divided by n below .99, a contradiction.
    assert 130*N==F('.0026')
    u,v,k=F('.02715'),F('.000737'),F('.94')
    assert u**3>N and v**3>N**2
    assert (1+eps)*k**3+F('1.515')*k*k*u+131*k*v < F('.99')
    assert F('1.5')*eps+131*v/k**2+F('3.03')*u/k < F('.2')
    assert F('1.5')*eps+F('1.515')*u/k < F('.045')
    assert 6*(1-F('.04')/2)==12*F('.49')
    print("Scalar constant comparisons verified exactly.")

constants()

u=Poly(np.array([F(0),F(1)],dtype=object))
def bernstein(p):
    power=p.coef
    n=len(power)-1
    assert all(isinstance(t,(F,int)) for t in power)
    return tuple(sum(power[j]*F(comb(i,j),comb(n,j)) for j in range(i+1)) for i in range(n+1))

def halves(q):
    left,right=[],[]
    while q:
        left.append(q[0])
        right.append(q[-1])
        q=tuple((a+b)*F(1,2) for a,b in zip(q,q[1:]))
    return tuple(left), tuple(reversed(right))

def verify(polys,depth=0):
    # One of the polynomials must be positive on the entire subinterval.
    if any(min(p)>0 for p in polys):return 1
    assert depth<24
    return sum(verify(c,depth+1) for c in zip(*(halves(p) for p in polys)))

alpha=F(49,100)
for d,b,margin in [(F(134,1000),F(134,1000),F(395,100000)),(F(1,5),F(45,1000),F(262,100000))]:
    # Positive side, x+min(2d,d²/(4x))+b.
    x=u*(d/8)
    p=alpha*(1+2*x*x-d)-margin-(x+2*d+b)**2
    x=d/8+(1-d/8)*u
    q=(4*x)**2*(alpha*(1+2*x*x-d)-margin)-(4*x*(x+b)+d*d)**2
    n1=verify([bernstein(p)])
    n2=verify([bernstein(q)])
    # Negative side. If a<=d, 2as+b is bounded by 2d+b.
    assert (2*d+b)**2<alpha*(1-d)-margin
    # Otherwise use a=A/P, s=S/P, L1=N/D.
    A=2*u
    S=1-u*u
    P=1+u*u
    E=A-d*P
    N=E*(2*S*S+A*E)
    D=4*S**3
    # F0/(P² D) = 2as+b-(1+2a²)L1.
    F0=(2*A*S+b*P*P)*D-(P*P+2*A*A)*N
    G=P**4*((alpha*(1-d)-margin)*D**2+2*alpha*N**2)-F0**2
    n3=verify(list(map(bernstein,[-E,-F0,G])))
    print('d, b, margin =',d,b,margin,'Bernstein leaves =',n1,n2,n3)
