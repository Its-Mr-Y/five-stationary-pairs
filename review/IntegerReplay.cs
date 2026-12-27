using System;
using System.IO;

// A verifier for the ordinary region. No floating point, no trust in the
// original program's acceptance tests. The hint file is two preorder trees.
public class IntegerReplay {
    const int N=10*6*11*11;
    const long Unit=1L<<50;
    const long Limit=1L<<61;
    static int cursor, boxes, collar, cusp, passed, maxDepth, maxU;
    static long uLeaves, least=long.MaxValue;
    static string hints;
    static void Require(bool yes) {if(!yes) throw new Exception("verification failed");}
    class Node {
        public int axis, mask;
        public Node left,right;
    }
    // Exact dyadic endpoints in units of 2^-50. A split must cover both halves.
    static Node Parse(long[] lo,long[] hi,int depth) {
        Require(depth<=50);
        maxDepth=Math.Max(maxDepth,depth);
        char c=hints[cursor++];
        Node z=new Node{axis=-1};
        if(c=='Z'){
            Require((Int128)lo[0]*100000 >= (Int128)99999*Unit);
            collar++;
        }else if(c=='C'){
            Require(hi[0]<=Unit/32 && hi[1]<=Unit/32 && lo[2]>=3*Unit/8 && hi[2]<=7*Unit/16);
            cusp++;
        }else if(c>='a' && c<='k'){
            z.mask=1<<(c-'a');
            boxes++;
        }else{
            int a=z.axis=c-'0';
            Require(a>=0 && a<4 && depth<50);
            long l=lo[a],h=hi[a],mid=(l+h)/2;
            Require(mid>l && h-mid==mid-l);
            hi[a]=mid;
            z.left=Parse(lo,hi,depth+1);
            hi[a]=h;lo[a]=mid;
            z.right=Parse(lo,hi,depth+1);
            lo[a]=l;
            z.mask=z.left.mask | z.right.mask;
        }
        return z;
    }
    static int[] degree={9,5,10,10};
    static int Choose(int d,int i){
        int p=1;
        for(int j=0;j<i;j++) p=p*(d-j)/(j+1);
        return p;
    }
    // Coefficients in increasing u, scaled by 2. For sign + the six
    // controls of P are (2C5,2C4,3C3,7C2,28C1,252C0).
    static long[] Read(BinaryReader f) {
        long[] weight={252,28,7,3,2,2};
        long[] top=new long[6*N];
        long[] bottom=new long[N];
        int shift=60;
        for(int i=0;i<N;i++) {
            int w=1,t=i;
            for(int j=3;j>=0;j--){
                w*=Choose(degree[j],t%(degree[j]+1));
                t/=degree[j]+1;
            }
            bottom[i]=w;
            for(int j=0;j<6;j++){
                long x=f.ReadInt64();
                Require(Math.Abs(x)<(1L<<52));
                long v=top[(5-j)*N+i]=x*weight[j];
                while(((Int128)Math.Abs(v)<<shift)>(Int128)Limit*w) shift--;
                Require(shift>=0);
            }
        }
        for(int i=0;i<top.Length;i++){
            top[i]=(long)(((Int128)top[i]<<shift)/bottom[i%N]);
            Require(Math.Abs(top[i])<=Limit);
        }
        return top;
    }
    // Every midpoint discards <1 unit. All entries remain in [-2^61,2^61].
    // At most d midpoint operations per path are used for a degree d split.
    static void Bisect(long[] src,long[] L,long[] R,int offset,int count,int d,int stride){
        Span<long> tmp=stackalloc long[11];
        int span=stride*(d+1);
        for(int start=offset;start<offset+count;start+=span){
            for(int j=start;j<start+stride;j++){
                for(int k=0;k<=d;k++) tmp[k]=src[j+k*stride];
                for(int r=0;r<=d;r++){
                    L[j+r*stride]=tmp[0];
                    R[j+(d-r)*stride]=tmp[d-r];
                    for(int k=0;k<d-r;k++)tmp[k]=(tmp[k]+tmp[k+1])>>1;
                }
            }
        }
    }
    static long[][] pool(int levels,int size){
        long[][] v=new long[levels][];
        for(int i=0;i<levels;i++)v[i]=new long[size];
        return v;
    }
    static long[][] left=pool(50,N*6),right=pool(50,N*6);
    static long[][] lower=pool(16,N*11),upper=pool(16,N*11);
    static long[] initial=new long[11*N];
    static long Floor(long[] a,int first,int last,int sign,long error) {
        long m=long.MaxValue;
        for(int i=first;i<last;i++){
            long x=sign*a[i];
            if(x<=error)return -1;
            m=Math.Min(m,x);
        }
        return m-error;
    }
    static void Sign(long[] a,int level,int error){
        maxU=Math.Max(maxU,level);
        long m=Floor(a,6*N,11*N,1,error);
        if(m<0)m=Floor(a,0,6*N,1,error);
        if(m<0)m=Floor(a,0,6*N,-1,error);
        if(m>0){
            least=Math.Min(least,m);
            uLeaves++;
            return;
        }
        Require(level<16);
        long[] l=lower[level],r=upper[level];
        Bisect(a,l,r,0,6*N,5,N);
        Bisect(a,l,r,6*N,5*N,4,N);
        Sign(l,level+1,error+5);
        Sign(r,level+1,error+5);
    }
    static void Visit(Node z,long[] data,int bit,int level,int error){
        if((z.mask & bit)==0)return;
        if(z.axis<0){
            // With t=sign*u/(1-u), after 2*sign*(1-u)^5, the even
            // controls flip with sign. The last five of the six controls
            // also give 2*(1-u)^4*P'(t)/5 by binomial identities.
            foreach(int sign in new int[]{1,-1}){
                for(int j=0;j<6;j++){
                    int factor=j%2==0?sign:1;
                    for(int i=j*N;i<(j+1)*N;i++)initial[i]=data[i]*factor;
                }
                Array.Copy(initial,N,initial,6*N,5*N);
                Sign(initial,0,error);
            }
            passed++;
            return;
        }
        int d=degree[z.axis],stride=1;
        for(int j=z.axis+1;j<4;j++)stride*=degree[j]+1;
        Bisect(data,left[level],right[level],0,6*N,d,stride);
        Visit(z.left,left[level],bit,level+1,error+d);
        Visit(z.right,right[level],bit,level+1,error+d);
    }
    public static void Check(string plan,string file){
        hints=File.ReadAllText(plan).Trim();
        using var f=new BinaryReader(File.OpenRead(file));
        for(int s=1;s>=-1;s-=2){
            Node tree=Parse(new long[4],new long[]{Unit,Unit,Unit,Unit},0);
            for(int k=0;k<11;k++){
                Visit(tree,Read(f),1<<k,0,1);
                Console.WriteLine($"orientation {s}, slope index {k}, cumulative {passed}");
            }
        }
        Require(f.BaseStream.Position==f.BaseStream.Length && cursor==hints.Length);
        Require(passed==boxes && boxes>0 && least>0);
        Console.WriteLine($"certified {passed} ordinary leaves, deferred {collar} to appendix and {cusp} to cusp");
        Console.WriteLine($"maximum parameter depth {maxDepth}, maximum u depth {maxU}, {uLeaves} certified u intervals, smallest integer surplus {least}");
    }
}
