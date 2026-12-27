// Appended to an in-memory instrumented copy of Cusp.cs by verify-cusp.ps1.
// Every accepted leaf and its original slope is replayed independently,
// with integer arithmetic. Assumes /checked+ and .NET with Int128.
public static class FixedReplay {
    const int B=40;
    const long Q=1L<<B;

    readonly struct Z {
        public readonly long l,h;
        public Z(long a,long b) {
            if(b<a)throw new Exception("empty enclosure");
            l=a; h=b;
        }
        public static implicit operator Z(int a)=>new Z(Q*a,Q*a);
        public static Z operator+(Z a,Z b)=>new Z(a.l+b.l,a.h+b.h);
        public static Z operator-(Z a,Z b)=>new Z(a.l-b.h,a.h-b.l);
        public static Z operator*(Z a,Z b) {
            Int128 i=(Int128)a.l*b.l,j=(Int128)a.h*b.l,k=(Int128)a.l*b.h,m=(Int128)a.h*b.h;
            Int128 lo=Int128.Min(Int128.Min(i,j),Int128.Min(k,m));
            Int128 hi=Int128.Max(Int128.Max(i,j),Int128.Max(k,m));
            // Arithmetic right shift gives floor even for negative products.
            return new Z((long)(lo>>B),-(long)((-hi)>>B));
        }
        public static Z operator*(int a,Z b)=>a>=0?new Z(a*b.l,a*b.h):new Z(a*b.h,a*b.l);
        public static Z ratio(Z a,Z b) {
            if(a.l<0||b.l<=0)throw new Exception("ratio");
            return new Z((long)((Int128)Q*a.l/b.h),(long)(((Int128)Q*a.h+b.l-1)/b.l));
        }
        static long root(long u) {
            if(u<0||u>Q)throw new Exception("sqrt");
            Int128 target=(Int128)u*Q;
            long a=0,b=Q+1;
            while(b>a+1) {
                long m=(a+b)>>1;
                if((Int128)m*m<=target)a=m;else b=m;
            }
            return a;
        }
        public Z sqrt()=>new Z(root(l),root(h)+1);
        public bool same(Z b)=>l==b.l&&h==b.h;
    }
    sealed class Leaf {
        public int sg,k;
        public Z[] box;
    }
    static List<Leaf> leaves=new List<Leaf>();
    static long store(double a) {
        long n=(long)(Q*a);
        if((double)n/Q!=a)throw new Exception("non-dyadic chart");
        return n;
    }
    public static void Save(int sg,int k,double[] lo,double[] hi) {
        var x=new Z[5];
        for(int j=0;j<5;j++)x[j]=new Z(store(lo[j]),store(hi[j]));
        leaves.Add(new Leaf{sg=sg,k=k,box=x});
    }
    // Prove a disjoint partition of the interior by finding median cuts
    // that split whole boxes. Check the closed endpoints at all leaves.
    static void cover(List<Leaf> batch,Z[] target) {
        if(batch.Count==0)throw new Exception("gap");
        if(batch.Count==1) {
            for(int j=0;j<5;j++)
                if(!batch[0].box[j].same(target[j]))throw new Exception("leaf mismatch");
            return;
        }
        for(int j=0;j<5;j++) {
            Z v=target[j]; if(v.l==v.h)continue;
            long m=(v.l+v.h)>>1;
            if(batch.Any(z=>z.box[j].l<m&&m<z.box[j].h))continue;
            var left=batch.Where(z=>z.box[j].h<=m).ToList();
            var right=batch.Where(z=>z.box[j].l>=m).ToList();
            if(left.Count+right.Count!=batch.Count)throw new Exception("overlap");
            target[j]=new Z(v.l,m);cover(left,target);
            target[j]=new Z(m,v.h);cover(right,target);
            target[j]=v;
            return;
        }
        throw new Exception("no consistent split");
    }
    static int nodes,maxdepth,global;
    // One half of the Bernstein polygon, using directed integer division.
    static Z[] half(Z[] a,bool right) {
        Z[] b=(Z[])a.Clone(),c=new Z[a.Length];
        int n=a.Length-1;
        for(int j=n;j>=0;j--) {
            if(right)c[j]=b[j];else c[n-j]=b[0];
            for(int i=0;i<j;i++)b[i]=new Z((b[i].l+b[i+1].l)>>1,(b[i].h+b[i+1].h+1)>>1);
        }
        return c;
    }
    static bool certify(Z[] p,Z[] d,int depth) {
        nodes++;
        maxdepth=Math.Max(maxdepth,depth);
        if(d.All(z=>z.l>0)||p.All(z=>z.l>0)||p.All(z=>z.h<0))return true;
        return depth<18&&certify(half(p,false),half(d,false),depth+1)
                       &&certify(half(p,true),half(d,true),depth+1);
    }
    static int[][][] table;
    static readonly int[] degrees={11,7,5,4,4,2,1};
    static readonly Z b0=new Z(Q/2,Q/2).sqrt();
    static void validate(Leaf leaf) {
        Z[] x=leaf.box;
        Z R=x[0], y=x[4], b=b0+R*x[3];
        Z C=Z.ratio(1-y*y,1+y*y), S=Z.ratio(2*y,1+y*y);
        Z d=b*C+leaf.sg*S*(1-b*b).sqrt(), W=C-b*d*(1-R*x[1]);
        Z[] vars={R,x[1],x[2],x[3],d,W,b0};
        var powers=new Z[7,12];
        for(int i=0;i<7;i++) {
            powers[i,0]=1;
            for(int p=1;p<=degrees[i];p++)powers[i,p]=powers[i,p-1]*vars[i];
        }
        Z[] A=new Z[6];
        foreach(int[] u in table[leaf.k]) {
            long n=u[9]*(Q/1024);
            Z z=new Z(n,n);
            // Multiply small powers of R last to limit enclosure widths.
            for(int i=6;i>=0;i--)if(u[i+2]!=0)z=z*powers[i,u[i+2]];
            A[u[1]]=A[u[1]]+z;
        }
        Z s=R.sqrt(),T=105*A[2]-32*(R*A[1])*(R*A[1]), J=30*s*A[3], L=5*A[4];
        long t=T.l,l=L.l,j=Math.Max(J.h,-J.l);
        if(t<=0)throw new Exception("nonpositive quadratic leading term");
        // Int128 comparisons use the same positive denominator Q^2.
        if(4*(Int128)t*l>(Int128)j*j){global++;return;}
        int m=1;
        while(2*t*m<=j||(t*m-j)*m+l<=0) {
            m*=2;
            if(m>8)throw new Exception("tail not certified");
        }
        foreach(int r in new int[]{m,-m}) {
            // Evaluate on v=r*u, 0<=u<=1. Controls are ten times
            // the quintic's and twice the quadratic's Bernstein controls.
            Z f0=A[5], f1=r*s*L, f2=(15*r*r)*R*A[3], f3=(35*r*r*r)*s*A[2],
              f4=(70*r*r*r*r)*R*R*A[1], f5=(126*r*r*r*r*r)*R*s;
            Z[] p={10*f0,10*f0+2*f1,10*f0+4*f1+f2,
                10*f0+6*f1+3*f2+f3,10*f0+8*f1+6*f2+4*f3+2*f4,
                10*(f0+f1+f2+f3+f4+f5)};
            Z[] q={2*L,2*L+r*J,2*(L+r*J+(r*r)*T)};
            if(!certify(p,q,0))throw new Exception("finite interval not certified");
        }
    }
    public static void Check(string filename) {
        var data=File.ReadLines(filename).Select(z=>z.Split(' ').Select(int.Parse).ToArray()).ToList();
        if(data.Count!=3560)throw new Exception("unexpected cusp table length");
        foreach(var row in data){
            if(row.Length!=10 || row[0]<0 || row[0]>=7 || row[1]<1 || row[1]>5)
                throw new Exception("bad coefficient index");
            for(int i=0;i<7;i++)
                if(row[2+i]<0 || row[2+i]>degrees[i])throw new Exception("bad exponent");
        }
        table=Enumerable.Range(0,7).Select(i=>data.Where(r=>r[0]==i).ToArray()).ToArray();
        int n=0;
        foreach(int s in new int[]{1,-1})foreach(int j in new int[]{1,2,3,-3}) {
            Z[] box={new Z(0,j<=2&&j>0?Q/32:Q/16),new Z(0,Q),new Z(0,Q),new Z(-Q,Q),new Z(0,Q)};
            int i=Math.Abs(j);
            box[i]=Math.Sign(j);
            var batch=leaves.Where(k=>k.sg==s&&k.box[i].same(box[i])).ToList();
            cover(batch,box);
            Console.WriteLine($"Verified partition sg={s}, chart={j}, leaves={batch.Count}");
            n+=batch.Count;
        }
        if(n!=leaves.Count)throw new Exception("unclassified charts");
        foreach(var leaf in leaves)validate(leaf);
        Console.WriteLine($"Replayed {n} accepted cusp boxes, {global} global quadratic tests, {nodes} Bernstein nodes, max depth {maxdepth}");
    }
}
