"""Exact rational certificate for the two scalar inequalities in parabolas.md."""
from fractions import Fraction as Q
from math import isqrt

def check(N=1024):
    for d,b in [(Q(134,1000),Q(134,1000)),(Q(1,5),Q(45,1000))]:
        margins = []
        for i in range(N):
            lo,hi = Q(i,N),Q(i+1,N)
            u = 2*d if not lo else min(2*d,d*d/(4*lo))
            margins.append(Q(49,100)*(1+2*lo**2-d)-(hi+u+b)**2)
            S = Q(isqrt((N*N-i*i)*N*N)+1,N*N)
            L = max(0,(lo-d)/(2*S))
            L *= 1+lo*L/S
            v = 2*hi*S-(1+2*lo*lo)*L
            margins.append(Q(49,100)*(1+2*L**2-d)-max(0,v+b)**2)
        assert min(margins)>Q(1,500)
        print('d =', d, 'b =', b, 'exact minimum lower bound =', min(margins), 'approx', float(min(margins)))
if __name__ == '__main__':
    check()
