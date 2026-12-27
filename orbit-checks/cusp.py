from sym import *
from fractions import Fraction as F
with open('cusp.txt','w') as file:
 for idx,k in enumerate([0,1,-1,.5,-.5,2,-2]):
  t=defaultdict(F)
  for (i,a,b,d,h,w),v in pp(k).items():
   if i==0 or i>5:continue
   for e in range(b+1):
    r=a+h+e-(0 if i==2 else 1)
    t[i,r,a,h,e,d,w,(b-e)%2]+=F(v)*comb(b,e)/(2**((b-e)//2))
  for z,v in t.items():
   if v==0:continue
   assert z[1]>=0 and 2**10%v.denominator==0 and abs(v)<10**8
   print(idx,*z,v.numerator*1024//v.denominator,file=file)
