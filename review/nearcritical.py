"""Find five-pair rational witnesses just below the new sufficient angle.

Run python nearcritical.py. Standard library only. All tests use exact
integers and rational numbers. The angle itself is never rounded.
"""
from fractions import Fraction as Q
from math import isqrt
from stress import test

def witness(a,bits):
    assert 0<a<1 and 27*a*a<25
    # u=X/n. P(u) is the on-axis equation at lambda=Lambda(u),
    # with lambda=h² and Lambda chosen to force S_lambda(n u)=0.
    D=1-a*a
    P=lambda u: D*((1+a*a)*u**3+3*a*u*u+3*u)-a
    Lambda=lambda u: a-D*(a*u*u+2*u)
    lo,hi=Q(0),Q(2)
    assert P(lo)<0<P(hi)
    precision=4*bits+64
    for _ in range(precision):
        m=(lo+hi)/2
        if P(m)<0:
            lo=m
        else:
            hi=m
    # Lambda(lo)>lambda0. Pick a dyadic h with h² just above it.
    top=Lambda(lo)
    h=Q(1+isqrt((top.numerator<<(2*precision))//top.denominator),1<<precision)
    assert 0<top<h*h<a
    for j in range(1,precision):
        u=lo-Q(1,1<<j)
        if u<=0:
            continue
        S=Lambda(u)-h*h
        C=D*u**3+(1-a*h*h)*u-h*h
        E=C+(a*u+1)*S
        if E>0 and S>0:
            i,k,exact=test(a,h,0,1)
            assert exact==5
            print('a',a,'h',h,'u',u,'X count',i,'Y count',k,'exact',exact)
            return
    raise RuntimeError('No witness found')

if __name__=='__main__':
    for a in (Q(1,1024),Q(1,3),Q(1,2),Q(3,4),Q(5,6),Q(9,10),Q(19,20),Q(481,500)):
        witness(a,12)
    for bits in (6,12,24,48,96,192):
        # floor(2^bits sqrt(25/27)) / 2^bits
        a=Q(isqrt((25<<(2*bits))//27),1<<bits)
        witness(a,bits)
