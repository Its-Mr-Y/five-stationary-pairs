using System;
using System.IO;
using System.Linq;
using System.Runtime.CompilerServices;
using System.Collections.Generic;
public class Cert{
 const int N=10*6*11*11,K=11,D=52;
 struct P {
  public double a,b,c,d,e,f;
  public P(double a,double b,double c,double d,double e,double f){
   this.a=a;this.b=b;this.c=c;this.d=d;this.e=e;this.f=f;
  }
  [MethodImpl(MethodImplOptions.AggressiveInlining)] public static P M(P x,P y)=>new P((x.a+y.a)*.5,(x.b+y.b)*.5,(x.c+y.c)*.5,(x.d+y.d)*.5,(x.e+y.e)*.5,(x.f+y.f)*.5);
  [MethodImpl(MethodImplOptions.AggressiveInlining)] public double dot(P x)=>a*x.a+b*x.b+c*x.c+d*x.d+e*x.e+f*x.f;
 }
 static P[][] mat=new P[32768][];
 static void init(int n,P[] v){
  mat[n]=v;
  if (n>=16384) return;
  var l=new P[11];var r=new P[11];var u=(P[])v.Clone();
  foreach(var j in new int[]{0,6}){
   int m=j==0?5:4;
   for(int i=0;i<=m;i++){
    l[j+i]=u[j];r[j+m-i]=u[j+m-i];
    for(int c=0;c<m-i;c++)u[j+c]=P.M(u[j+c],u[j+c+1]);
   }
  }
  init(2*n,l);init(2*n+1,r);
 }
 static void matrices(){
  foreach(int s in new int[]{1,-1})init(s==1?2:3,new P[]{
   new P(0,0,0,0,0,s),new P(0,0,0,0,1,0),new P(0,0,0,s*1.5,0,0),new P(0,0,3.5,0,0,0),new P(0,14*s,0,0,0,0),new P(126,0,0,0,0,0),
   new P(0,0,0,0,5,0),new P(0,0,0,s*7.5,0,0),new P(0,0,17.5,0,0,0),new P(0,70*s,0,0,0,0),new P(630,0,0,0,0,0)});
 }
 static bool verify(P[] p,int n,double eps,int count){
  P[] m=mat[n];bool pos=true,neg=true,inc=true;
  for(int i=0;i<count;i++){
   var x=p[i];double err=eps*x.a;
   if(inc)for(int j=6;j<11;j++)if(m[j].dot(x)<=err){inc=false;break;}
   if(pos||neg)for(int j=0;j<6;j++){
    double v=m[j].dot(x);if(v<=err)pos=false;if(v>=-err)neg=false;if(!pos&&!neg)break;
   }
   if(!inc&&!pos&&!neg)return n<16384&&verify(p,2*n,eps,count)&&verify(p,2*n+1,eps,count);
  }
  return true;
 }
 static int[] sizes={10,6,11,11},strides={726,121,11,1};
 static void split(P[] p,P[] l,P[] r,int a){
  int st=strides[a],sz=sizes[a],k=st*sz;P[] t=new P[sz];
  for(int b=0;b<N;b+=k)for(int q=b;q<b+st;q++){
   for(int j=0;j<sz;j++)t[j]=p[q+j*st];
   for(int j=0;j<sz;j++){
    l[q+j*st]=t[0];r[q+(sz-1-j)*st]=t[sz-1-j];
    for(int h=0;h<sz-1-j;h++)t[h]=P.M(t[h],t[h+1]);
   }
  }
 }
 static P[][][] ls=new P[D][][],rs=new P[D][][];
 static double[] ep=new double[K];
 static int[] hits=new int[K];static int boxes=0,fail=0;
 static bool certify(P[] p,double eps){
  return verify(p,2,eps,40)&&verify(p,3,eps,40)&&verify(p,2,eps,N)&&verify(p,3,eps,N);
 }
 static void rec(P[][] p,int d,double[] lo,double[] hi,int[] depth){
  if(lo[0]>=.999991)return; if(hi[0]<=.03125&&hi[1]<=.03125&&lo[2]>=.375&&hi[2]<=.4375)return;
  if(++boxes%1000==0)Console.WriteLine(boxes+" fails "+fail+" at "+String.Join(",",lo));
  for(int j=0;j<K;j++)if(certify(p[j],ep[j])){hits[j]++;return;}
  if(d>=50){
   if((fail++)%10==0)Console.WriteLine("FAIL "+String.Join(",",lo)+" hi "+String.Join(",",hi));
   return;
  }
  var L=ls[d];var R=rs[d];int a=0;double score=0;
  for(int j=0;j<4;j++){
    double s=(hi[j]-lo[j])*(j==0?1.5:j==3?(hi[0]<0.3?.35:1.1):j==1?1.2:1);
    if(j==0 && hi[1]>.8 && hi[3]>.8)s/=Math.Sqrt(Math.Max(1-lo[j],.00001)); if (j==2 && lo[0]>.999 && hi[1]>.98 && hi[3]>.98) s*=.04;
    if(s>score){score=s;a=j;}
  }
  for(int j=0;j<K;j++)split(p[j],L[j],R[j],a);
  double x=lo[a],y=hi[a],mid=(x+y)/2;depth[a]++;
  hi[a]=mid;rec(L,d+1,lo,hi,depth);hi[a]=y;
  lo[a]=mid;rec(R,d+1,lo,hi,depth);lo[a]=x;depth[a]--;
 }
 static int bin(int n,int k){int r=1;for(int i=1;i<=k;i++)r=r*(n+1-i)/i;return r;}
 static P[][] alloc()=>Enumerable.Range(0,K).Select(j=>new P[N]).ToArray();
 public static void Main(string path){
  matrices();for(int i=0;i<D;i++){ls[i]=alloc();rs[i]=alloc();}
  using var br=new BinaryReader(File.OpenRead(path));
  for(int sg=0;sg<2;sg++){
   var p=alloc();
   for(int k=0;k<K;k++)for(int i=0;i<N;i++){
    double w=1;for(int v=0;v<4;v++)w*=bin(sizes[v]-1,i/strides[v]%sizes[v]);
    double[] z=new double[6];for(int v=0;v<=5;v++)z[v]=br.ReadInt64()/w;
    if(k<K){p[k][i]=new P(z[0],z[1],z[2],z[3],z[4],z[5]);ep[k]=Math.Max(ep[k],z.Max(t=>Math.Abs(t))/z[0]*630*2e-13);}
   }
   Console.WriteLine("eps "+String.Join(",",ep));
   rec(p,0,new double[4],new double[]{1,1,1,1},new int[4]);
   Console.WriteLine("boxes "+boxes+" fail "+fail+" hits "+String.Join(",",hits));if(fail!=0) throw new Exception("Unresolved ordinary boxes");
  }
 }
}
