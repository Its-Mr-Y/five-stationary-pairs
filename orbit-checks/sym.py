from collections import defaultdict
from fractions import Fraction as FQ
from math import comb

# Sparse polynomials in z, a, b, d, h, W. All exponents fit in five bits.
# Computations modulo z^6 suffice for the fourth derivative.
def mul(p,q):
 if not isinstance(p,dict): p={0:p}
 if not isinstance(q,dict): q={0:q}
 r=defaultdict(int)
 for i,x in p.items():
  for j,y in q.items():
   k=i+j
   if k%32<=5: r[k]+=x*y
 return T({k:v for k,v in r.items() if v})
class T(dict):
 def __add__(p,q):
  r=defaultdict(int,p)
  if not isinstance(q,dict): q={0:q}
  for k,v in q.items():r[k]+=v
  return T({k:v for k,v in r.items() if v})
 __radd__=__add__
 def __neg__(p):return T({k:-v for k,v in p.items()})
 def __sub__(p,q):return p+-q
 def __rsub__(p,q):return -p+q
 __mul__=mul
 __rmul__=mul
 def __pow__(p,j):
  if j==0:return T({0:1})
  return p*(p**(j-1))
def pp(k):
 if k in (.5,-.5):k=FQ(k)
 z,a,b,d,h,W=[T({32**j:1}) for j in range(6)]
 n=1-a*a
 A=n*(1-a*h*h); B=n*(h*h-a)
 # Coefficients in w after U=1-kw, V=w, z=1/t.
 f=[1+A*z*z-n*n*h*h*b*z**3,
    -3*k+2*n*h*d*z-(2*n*h*W+k*A)*z*z,
    3*k*k+a+n*(b-2*k*h*d)*z,-k*(k*k+a)]
 g=[n*h*d*z-2*n*h*W*z*z-n*n*h*d*z**3,
    a+n*(2*b-2*k*h*d)*z+(B+2*n*h*k*W)*z*z,
    -2*k*a+n*(h*d*k*k-2*k*b)*z,1+a*k*k]
 def e(i,j):return f[i]*g[j]-g[i]*f[j]
 A=e(0,1);B=e(0,2);C=e(0,3);D=e(1,2)+C;E=e(1,3);F=e(2,3)
 R=A*(D*F-E*E)-B*(F*B-E*C)+C*(B*E-D*C)
 # Normalize by -(1-a^2)^2, using exact polynomial division.
 Q=T();rem=T({u:-v for u,v in R.items()})
 while rem:
  u=max(rem)
  assert u//32%32>=4
  v=rem[u];Q[u-128]=v
  rem=rem-T({u:v,u-64:-2*v,u-128:v})
 return {tuple(u//32**s%32 for s in range(6)):v for u,v in Q.items()}
