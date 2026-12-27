"""Independent rational stress test for the two confocal-parabola bounds.

Run 'python stress.py [scale]' under Python >=3.9.  No dependencies.
A candidate is a request for further analysis, not a counterexample. A
nonreal conjugate pair may project onto a real multiple root. Testing both
coordinate directions avoids many such false positives. An exact
Sturm-Tarski check handles the symmetric axes with a factored gradient.
No inference from this finite experiment to the theorem as a whole is justified.
"""
from collections import Counter
from fractions import Fraction as Q
from math import gcd, isqrt, lcm
from random import Random
import sys
if not __debug__:
    raise RuntimeError("Run without -O")

def trim(p):
    while p and p[-1]==0:
        p.pop()
    return p

def prim(p):
    p=trim(p)
    g=gcd(*p)
    return [a//g for a in p] if g>1 else p

def plus(*polys):
    v=[0]*max(map(len,polys))
    for p in polys:
        for i,a in enumerate(p):
            v[i]+=a
    return trim(v)

def prod(*polys):
    v=[1]
    for p in polys:
        if isinstance(p,int):
            v=[a*p for a in v]
            continue
        w=[0]*(len(v)+len(p)-1)
        for i,a in enumerate(v):
            if a:
                for j,b in enumerate(p):
                    w[i+j]+=a*b
        v=w
    return trim(v)

def minusrem(p,q):
    """A positive multiple of minus the remainder over Q."""
    b=q[-1]
    while p and len(p)>=len(q):
        i=len(p)-len(q)
        a=p[-1]
        g=gcd(a,b)
        p=[x*(abs(b)//g) for x in p]
        u=(a//g)*(1 if b>0 else -1)
        for j,x in enumerate(q):
            p[i+j]-=u*x
        p=trim(p)
    return prim([-x for x in p])

def variations(signs):
    return sum(x!=y for x,y in zip(signs,signs[1:]))

def chain(p,q):
    """Cauchy index at infinity of q/p, plus the gcd of p,q."""
    if len(p)<=1:
        return 0,p
    if len(q)>=len(p):
        q=[-x for x in minusrem(q,p)]
    left=[]
    right=[]
    while p:
        right.append(p[-1]>0)
        left.append((p[-1]>0) != (len(p)%2==0))
        if not q:
            break
        p,q=q,minusrem(p,q)
    return variations(left)-variations(right),p

def count(p):
    """Sturm's rule at infinities plus recursion on gcd(p,p')."""
    if len(p)<=1:
        return 0
    p=prim(p)
    q=prim([i*p[i] for i in range(1,len(p))])
    n,g=chain(p,q)
    return n+count(g)

def nonpositive(p,h):
    """Roots of p counted with multiplicity where h <= 0.

    The Cauchy index of p' h / p sums sign(h) at distinct real roots.
    For z=-1,0,1, 1-(z²+z)/2 is the indicator of z<=0.
    """
    if len(p)<=1:
        return 0
    p=prim(p)
    h=prim(h)
    q=prim([i*p[i] for i in range(1,len(p))])
    n,g=chain(p,q)
    s=chain(p,prod(q,h))[0]
    t=chain(p,prod(q,h,h))[0]
    assert -t<=s<=t<=n and (s+t)%2==0
    return n-(s+t)//2+nonpositive(g,h)

def res(D,a,b,d,p,q,w,l,m):
    """Eliminate y from A y² + B y + C and D y³ + H y + I.

    Reducing the cubic modulo the quadratic gives (U y + V)/A² with
    U=A²H+D(B²-AC), V=A²I+DBC. The eliminant is
    (A V² - B U V + C U²)/A², expanded below to avoid division.
    D is a nonzero constant, so this identity also holds as A vanishes.
    """
    A=[b,a]
    B=[w,2*d]
    C=[l,p,0,D]
    H=[q,2*b,a]
    I=[m,w,d]
    E=plus(prod(D,C),prod(-1,A,H))
    T=plus(prod(A,A,I),prod(-1,A,B,H),prod(3*D,B,C))
    J=plus(prod(C,H),prod(-1,B,I))
    z=plus(prod(C,E,E),prod(A,I,T),prod(D,B,B,J))
    assert len(z)==10 and z[-1]==D*(D*D-a*a)**2
    return z

def unit(s):
    return (1-s*s)/(1+s*s),2*s/(1+s*s)

def test(a,h,s,t):
    # X=n x and Y=n y, where n²=1-a². Divide both gradients by n.
    # s,t are independent tangents of the half angles of the two
    # transverse directions in their respective (p_i,v) frames.
    b,B=unit(Q(s))
    d,J=unit(Q(t))
    W=a*b*d+B*J
    n2=1-a*a
    co=(n2,a*n2,b*n2,h*d*n2,1-a*h*h,h*h-a,-2*h*W,-h*h*b,-h*d)
    g=lcm(*(x.denominator for x in co))
    D,a,b,d,p,q,w,l,m=[int(x*g) for x in co]
    i=count(res(D,a,b,d,p,q,w,l,m))
    j=count(res(D,a,d,b,q,p,w,m,l))
    assert i%2 and j%2 and 1<=i<=9 and 1<=j<=9
    if b==l==w==0:
        b,d,p,q,l,m=d,b,q,p,m,l
    exact=None
    if d==m==w==0:
        # G=y(Dy²+H). The component y=0 contributes the real roots
        # of C. The other gives E=DC-AH; its two y roots per x,
        # with multiplicity, are both real precisely when H<=0.
        A=[b,a]
        C=[l,p,0,D]
        H=[q,2*b,a]
        E=plus(prod(D,C),prod(-1,A,H))
        exact=count(C)+2*nonpositive(E,H)
        assert 1<=exact<=min(i,j)
    return i,j,exact

def cases(rng,scale):
    def u():
        return Q(rng.randrange(1,1024),1024)
    def angle():
        return Q(rng.randrange(-256,257),256)
    # b=1, d=W=0.  Includes a=1/2, h=1/2.
    for i in range(1,91):
        h=Q(i,128)
        yield 'explicit',2*h*h,h,0,1
    for _ in range(2000*scale):
        yield 'general',u(),u(),abs(angle()),angle()
    for _ in range(80*scale):
        a=u()
        h=u()
        x=abs(angle())
        for s,t,v in [(0,1,h),(1,0,h),(1,1,h),(0,0,h),(x,x,1),(x,-x,1),(x,x,h),(x,-x,h)]:
            yield 'symmetric',a,Q(v),s,t
    # Sample a=h=0 and b²=1/2 from inside the physical domain.
    # tan(phi/2)=sqrt(2)-1 when b=1/sqrt(2).
    for bits in (5,9,15,27,54,108,216):
        delta=Q(1,1<<bits)
        base=isqrt(2<<(2*bits+12))
        for _ in range(30*scale):
            s=Q(base+rng.randrange(-64,65),1<<(bits+6))-1
            for t in (angle(),1):
                yield 'sevenfold',delta*u(),delta*u(),s,t
    for bits in (5,10,16,23,40,80,160):
        d=Q(1,1<<bits)
        # The explicit family coalesces near its limiting angle of 135°.
        lower=Q(isqrt(1<<(2*bits-1)),1<<bits)
        for _ in range(15*scale):
            a=lower+d*2*u()
            h=Q(isqrt((a.numerator<<(2*bits))//(2*a.denominator)),1<<bits)
            yield 'near135',a,h,0,1
            yield 'near135',a,h,d*u(),1-d*u()
    # Opposite end, including h_eigenvalue approximately 130*n², exactly
    # on the collar boundary and on either side. t=(s-1)/(s+1) gives
    # transverse angles differing by pi/2 and hence tiny W.
    for ep in [Q(9,10**6),Q(1,10**5),Q(11,10**6),*(Q(1,1<<k) for k in (20,36,72,144))]:
        for _ in range(18*scale):
            s=abs(angle())
            t=(s-1)/(s+1)
            for c in (0,1,129,130,131):
                yield 'opposite',1-ep,1-c*ep,s,t
            yield 'opposite',1-ep,u(),s,angle()
            yield 'opposite',1-ep,ep,s,angle()
            yield 'opposite',1-ep,1-ep*u(),s,t+ep*u()

def run(scale):
    assert count(prod(*([[1,0,1]]*2+[[1,1]]*3+[[1,-2,1]]*2)))==7
    assert count(prod(*([[-2,0,1]]*4+[[0,1]])))==9
    assert count(prod(*([[1,0,1]]*4+[[0,1]])))==1
    p=prod(*([[1,1]]*2+[[0,1]]*3+[[-1,1]]*4+[[1,0,1]]))
    for h,n in [([0,1],5),([0,-1],7),([0,0,1],3),([-1,0,1],9),([1,0,-1],6),([1],0),([],9)]:
        assert nonpositive(p,h)==n
    print('Example a=h=1/2, b=1, d=W=0:',test(Q(1,2),Q(1,2),0,1))
    totals=Counter()
    details=Counter()
    first={}
    rng=Random(20261227)
    seen=set()
    for name,a,h,s,t in cases(rng,scale):
        assert 0<a<1 and 0<h<=1 and 0<=s<=1 and -1<=t<=1
        if (a,h,s,t) in seen:
            continue
        seen.add((a,h,s,t))
        i,j,exact=test(a,h,s,t)
        bound=3 if a>=Q(99999,100000) else 5
        totals[name,bound]+=1
        result=exact if exact is not None else min(i,j)
        details[name,bound,result]+=1
        if i>bound or j>bound:
            totals['one-axis-excess',bound]+=1
        if min(i,j)>bound and exact is not None and exact<=bound:
            totals['resolved-false-positives',bound]+=1
        if result>bound:
            totals['candidate',bound]+=1
            first.setdefault((name,bound,i,j),(a,h,s,t))
        if name=='explicit' and 2*a*a<1:
            assert result>=5
    print('distinct inputs:',len(seen))
    print('category, bound, sample count, histogram of upper bounds after checking symmetric fibers')
    for name,k in sorted(totals):
        print(name,k,totals[name,k],{n:details[name,k,n] for n in range(1,10,2) if details[name,k,n]})
    print('Unresolved cases exceeding the claimed bound:',first)

if __name__=='__main__':
    run(int(sys.argv[1]) if len(sys.argv)>1 else 1)
