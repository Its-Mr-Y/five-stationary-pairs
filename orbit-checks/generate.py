from sym import *
import numpy as np,struct,time
from functools import lru_cache
from fractions import Fraction
@lru_cache(None)
def angle(i,j):
 assert i+j<=5
 out=[0]*11
 for s in range(i+1):
  for t in range(5-i-j+1):
   out[2*s+2*t+j]+=(-1)**s*comb(i,s)*2**j*comb(5-i-j,t)
 return np.array([sum(out[m]*comb(10-m,r-m) for m in range(r+1)) for r in range(11)],np.int64)
@lru_cache(None)
def direct(n,u):
 assert u<=n
 return np.array([0 if r<u else comb(n-u,r-u) for r in range(n+1)],np.int64)
def data(k,sg):
 n=9
 d=np.zeros((n+1,6,11,11,6),np.int64)
 p=pp(k)
 tally=0
 for (z,u,b,g,v,w),val in p.items():
  if z>5: continue
  for s in range(w+1):
   for t in range(s+1):
    for r in range(g+s+1):
     assert int(val*32)==val*32
     M=int(val*32)*comb(w,s)*comb(s,t)*comb(g+s,r)*(-1)**(s+t)*sg**r
     # (cosφ cosm+sinφ sinm)^(g+s)
     x=angle(b+s+g+s-r,r)
     y=angle(w-s+g+s-r,r)
     a=direct(n,u+t)
     h=direct(5,v)
     tally+=int(abs(M))*int(max(abs(x)))*int(max(abs(y)))*int(max(a))*int(max(h))
     d[...,z]+=M*(a[:,None,None,None]*h[None,:,None,None]*x[None,None,:,None]*y[None,None,None,:])
 assert tally<2**62
 dn=d[...,0].copy()
 assert dn.min()>0
 return d
if __name__=='__main__':
 with open('data.bin','wb') as f:
  for sg in (1,-1):
   for k in [0,1,-1,2,-2,0.5,-0.5,3,-3,7,-7]:
    d=data(k,sg)
    print(k,sg,d.min(),d.max(),(d/d[...,0,None]).max(),flush=True)
    assert d.max()<2**52 and d.min()>-2**52
    d.tofile(f)
