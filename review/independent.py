"""An independent check of both data files, using no orbit-checks code."""
import math
import numpy as np
from pathlib import Path
from collections import defaultdict
from functools import lru_cache

if not __debug__:
    raise RuntimeError("Run without -O")
base=Path(__file__).resolve().parent.parent / 'orbit-checks'
zero=(0,)*7
class Poly(dict):
    def __add__(self,g):
        d=defaultdict(int,self)
        for key,v in conv(g).items(): d[key]+=v
        return Poly({key:v for key,v in d.items() if v})
    __radd__=__add__
    def __neg__(self):
        return Poly({key:-v for key,v in self.items()})
    def __sub__(self,g): return self+(-g)
    def __rsub__(self,g): return g+(-self)
    def __mul__(self,g):
        d=defaultdict(int)
        g=conv(g)
        for u,v in self.items():
            for q,r in g.items():
                if u[0]+q[0]>5: continue
                d[tuple(x+y for x,y in zip(u,q))]+=v*r
        return Poly({key:v for key,v in d.items() if v})
    __rmul__=__mul__
    def __pow__(self,i):
        if i==0: return conv(1)
        if i==1: return self
        if i%2: return self*(self**(i-1))
        q=self**(i//2)
        return q*q

def conv(f):
    return f if type(f)==Poly else Poly({zero:f})

z,a,h,b,d,W,w=[Poly({tuple(int(i==j) for i in range(7)):1}) for j in range(7)]
def sylvester(k2):
    U=2-k2*w
    V=2*w
    Z=2*z
    n2=1-a**2
    # Scaled derivatives of the potential, multiplied by eight.
    f=U**3+a*U*V**2+n2*Z*(2*h*d*U*V+b*V**2)+n2*Z**2*((1-a*h**2)*U-2*h*W*V)-n2**2*h**2*b*Z**3
    g=V**3+a*U**2*V+n2*Z*(2*b*U*V+h*d*U**2)+n2*Z**2*((h**2-a)*V-2*h*W*U)-n2**2*h*d*Z**3
    mat=[]
    for p in [f,g]:
        for shift in range(3):
            mat.append([Poly({k[:-1]+(0,):v for k,v in p.items() if k[-1]==j-shift}) for j in range(6)])
    @lru_cache(None)
    def det(cols):
        if not cols: return conv(1)
        row=mat[6-len(cols)]
        return sum(((-1)**j*row[c]*det(cols[:j]+cols[j+1:]) for j,c in enumerate(cols) if row[c]),Poly())
    R=det(tuple(range(6)))
    assert R[zero]==8**6
    # Ascending power series in a, with a final exact divisibility check.
    mx=max(u[1] for u in R)
    P=R*sum((j+1)*a**(2*j) for j in range(mx//2+1))
    P=Poly({u:v for u,v in P.items() if u[1]<=mx-4})
    assert P*n2**2==R
    assert all(v*32%(8**6)==0 for v in P.values())
    return Poly({u:v*32//(8**6) for u,v in P.items()})

def ordinary(P,sg):
    # Direct substitution of the polynomial numerators of b,d,W.
    x,y=b,d
    X=1+x*x
    Y=1+y*y
    B=1-x*x
    D=B*(1-y*y)+4*sg*x*y
    Wnum=(1-y*y)*X**2-(1-a)*B*D
    @lru_cache(None)
    def numer(l,m,n):
        assert l+m+2*n<=5
        return (B**l)*(D**m)*(Wnum**n)*(X**(5-l-m-2*n))*(Y**(5-m-n))
    q=np.zeros((6,10,6,11,11),dtype=object)
    for (zi,ai,hi,l,m,n,_),v in P.items():
        for (_,j,_,u,t,_,_),r in numer(l,m,n).items():
            q[zi,ai+j,hi,u,t]+=r*v
    # Homogenize s^j as s^j ((1-s)+s)^(degree-j). Omit the normalizing
    # binomial denominator in each axis, just as in the on-disk format.
    for ax,N in enumerate([9,5,10,10],1):
        T=np.array([[math.comb(N-j,i-j) if i>=j else 0 for i in range(N+1)] for j in range(N+1)],dtype=object)
        q=np.tensordot(q,T,axes=(1,0))
    return np.moveaxis(q,0,-1)

def cusp(P):
    # Substitute b=B+R E directly with B^2=1/2.
    q=defaultdict(int)
    for (zi,ai,hi,l,m,n,_),v in P.items():
        if zi==0: continue
        for i in range(l+1):
            den=2**(i//2)
            assert v*32%den==0
            e=l-i
            r=ai+hi+e-int(zi!=2)
            q[zi,r,ai,hi,e,m,n,i%2]+=v*32//den*math.comb(l,i)
    return {u:v for u,v in q.items() if v}

allc=[dict() for i in range(7)]
for line in (base/'cusp.txt').read_text().splitlines():
    i,*u,v=map(int,line.split())
    assert tuple(u) not in allc[i]
    allc[i][tuple(u)]=v
db=np.fromfile(base/'data.bin',dtype='<i8').reshape(2,11,10,6,11,11,6)
print('Max ordinary numerator',abs(db).max(),'max cusp integer',max(abs(v) for c in allc for v in c.values()))
for j,k2 in enumerate([0,2,-2,4,-4,1,-1,6,-6,14,-14]):
    P=sylvester(k2)
    for i,sg in enumerate([1,-1]):
        assert np.array_equal(ordinary(P,sg),db[i,j])
    if j<7:
        assert cusp(P)==allc[[0,2,-2,1,-1,4,-4].index(k2)]
    print('OK k=',k2/2,'monomials',len(P),flush=True)
print('OK',db.size,'ordinary entries and',sum(map(len,allc)),'cusp monomials')
