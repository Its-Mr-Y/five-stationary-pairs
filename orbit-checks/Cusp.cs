using System;
using System.IO;
using System.Linq;
using System.Collections.Generic;
public class Cusp {
 struct I {
   public double l,h;
   public I(double l,double h){this.l=l;this.h=h;}
   static I outw(double l,double h)=>new I(Math.BitDecrement(l),Math.BitIncrement(h));
   public static implicit operator I(double a)=>new I(a,a);
   public static I operator+(I a,I b)=>outw(a.l+b.l,a.h+b.h);
   public static I operator-(I a,I b)=>outw(a.l-b.h,a.h-b.l);
   public static I operator*(I a,I b){
     var m=a.l*b.l;var n=a.h*b.h;var p=a.l*b.h;var q=a.h*b.l;
     return outw(Math.Min(Math.Min(m,n),Math.Min(p,q)),Math.Max(Math.Max(m,n),Math.Max(p,q)));
   }
   public static I operator/(I a,I b){
     if(b.l<=0)throw new Exception();
     return a*outw(1/b.h,1/b.l);
   }
   public I sqrt()=>outw(Math.Sqrt(Math.Max(0,l)),Math.Sqrt(h));
   public double abs()=>Math.Max(-l,h);
   public override string ToString()=>$"[{l},{h}]";
 }
 static List<int[]>[] pol=Enumerable.Range(0,7).Select(i=>new List<int[]>()).ToArray();
 static I B=((I).5).sqrt();
 static int cnt,fail,sg;
 static bool inner(I[] f,I[] g,double l,double h,int depth){
   I v=new I(l,h),p=f[5],q=g[3];
   for(int i=4;i>=0;i--)p=p*v+f[i];
   if(p.l>0||p.h<0)return true;
   for(int i=2;i>=0;i--)q=q*v+g[i];
   if(q.l>0)return true;
   if(depth==0)return false;
   var m=.5*(l+h);return inner(f,g,l,m,depth-1)&&inner(f,g,m,h,depth-1);
 }
 static bool test(I[] c,I r){
   I s=r.sqrt(),t=105*c[2]-32*(I)(c[1]*r).abs()*(c[1]*r).abs(),j=30*c[3]*s,y=5*c[4];
   if(t.l<=0)return false;
   if((4*t*y-j*j).l>0)return true;
   var mx=1.0;
   while(mx<16&&(((t*mx-j.abs())*mx+y).l<=0||(2*t*mx-j.abs()).l<=0))mx*=2;
   if(mx>=16)return false;
   I[] f={c[5],s*y,15*c[3]*r,35*c[2]*s,70*c[1]*r*r,126*s*r};
   I[] g={y,j,t,0};
   return inner(f,g,-mx,0,9)&&inner(f,g,0,mx,9);
 }
 static bool verify(I[] x){
   I r=x[0],a=x[1],h=x[2],e=x[3],m=x[4],b=B+r*e;
   I C=(1-m*m)/(1+m*m),S=2*m/(1+m*m);
   I d=b*C+sg*(1-b*b).sqrt()*S;
   I w=C-(1-r*a)*b*d;
   I[] v={r,a,h,e,d,w,B};var t=new I[7,20];
   for(int j=0;j<7;j++){t[j,0]=1;for(int i=1;i<20;i++)t[j,i]=v[j]*t[j,i-1];}
   for(int k=0;k<7;k++){
    var c=new I[6];
    foreach(var u in pol[k]){
     I g=u[9]/1024.0;
     for(int j=0;j<7;j++)if(u[j+2]>0)g=g*t[j,u[j+2]];
     c[u[1]]+=g;
    }
    if(test(c,r))return true;
   }
   return false;
 }
 static void rec(I[] x,int depth){
  if(++cnt%50000==0)Console.WriteLine(cnt+" "+fail+" "+string.Join(" ",x));
  if(verify(x))return;
  if(depth>=28){
   if((fail++)%100==0)Console.WriteLine("FAIL "+string.Join(" ",x));
   return;
  }
  double best=0;int dim=0;
  for(int j=0;j<5;j++){
   double w=(x[j].h-x[j].l)*(j==0?12:j==4?1.5:j==3?1.1:1);
   if(w>best){dim=j; best=w;}
  }
  var u=x[dim];double m=(u.l+u.h)*.5;
  x[dim]=new I(u.l,m);rec(x,depth+1);
  x[dim]=new I(m,u.h);rec(x,depth+1);x[dim]=u;
 }
 public static void Main(string path){
  foreach(var line in File.ReadLines(path)){
   int[] z=line.Split(' ').Select(int.Parse).ToArray();pol[z[0]].Add(z);
  }
  for(sg=-1;sg<=1;sg+=2)for(int i=1;i<=4;i++){
   I[] x={new I(0,i<=2?1.0/32:1.0/16),new I(0,1),new I(0,1),new I(-1,1),new I(0,1)};
   x[Math.Min(i,3)]=i==4?-1:1;rec(x,0);
   Console.WriteLine(sg+" chart "+i+" count "+cnt+" fails "+fail); if(fail!=0) throw new Exception("Unresolved cusp boxes");
  }
 }
}
