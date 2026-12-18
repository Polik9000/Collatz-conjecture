// Independent finite check. g++ -O3 -std=c++17 rises.cpp -lgmpxx -lgmp -o /tmp/rises
#include <gmpxx.h>
#include <algorithm>
#include <iostream>
#include <vector>
#include <stdexcept>
using Z=mpz_class;
static_assert(sizeof(unsigned long)==8);
using namespace std;
Z low(const Z &x, int n) {
    Z y;
    mpz_fdiv_r_2exp(y.get_mpz_t(),x.get_mpz_t(),n);
    return y;
}
Z inv3(int k,int n) {
    Z a,m=Z(1)<<n;
    mpz_ui_pow_ui(a.get_mpz_t(),3,k);
    if (!mpz_invert(a.get_mpz_t(),a.get_mpz_t(),m.get_mpz_t())) throw logic_error("inverse");
    return a;
}
int v(const Z& x) {
    if(x<=0) throw logic_error("nonpositive");
    return mpz_scan1(x.get_mpz_t(),0);
}
struct Test {
    int r,n,b,record=0;
    long long seen=0;

    void play(Z x) {
        ++seen;
        x=low(x,n);
        int total=0;
        if(!mpz_odd_p(x.get_mpz_t())) throw logic_error("even");
        for(int i=1;i<=r;i++){
            int k=v(x+1);
            total+=k;
            if(i==r) break;
            Z t;
            mpz_ui_pow_ui(t.get_mpz_t(),3,k);
            x=((x+1)>>k)*t-1;
            x>>=v(x);
        }
        record=max(record,total);
        if(total>b) throw logic_error("bound refuted");
    }
    void two(){
        // a odd < 2^D. For l<D require a=c-(c<<l) mod 2^(l+b-k).
        // Filter using at most 18 bits at D. Keep both possible borrows.
        int w=min(18,b+1-n);
        if(w<1) throw logic_error("width");
        Z c=inv3(n,n+63);
        play(-1);
        for(int k=n-1;k>=1;k--){
            int d=n-k;
            c=low(3*c,n+63);
            Z h=low(c>>d,63);
            // l>=D: a=c mod 2^D. Check l and k1 through high bits of c.
            // If h!=0, l=D+v(h). k1=v(1-3^k*(h>>v(h))) if resolved.
            unsigned long u=h.get_ui();
            bool resolved=false;
            if(u){
                int z=__builtin_ctzl(u);
                unsigned long f=1, p=3;
                for(int e=k;e;e>>=1,p*=p) if(e&1) f*=p;
                unsigned long res=(1-f*(u>>z))&((1UL<<(63-z))-1);
                if(res && __builtin_ctzl(res)+k<b) resolved=true;
            }
            if(!resolved) play((c<<k)-1);
            // Parallel substring match by intersecting bit masks.
            for(unsigned long target:{u,u-1}){
                Z mask=-1;
                Z bits=low(c,d+w);
                for(int j=0;j<w;j++){
                    Z z=bits>>j;
                    if(!((target>>j)&1)) z=~z;
                    mask &= z;
                }
                for(auto i=mpz_scan1(mask.get_mpz_t(),1);i<(unsigned long)d;){
                    int l=d-i;
                    // Reconstruct a modulo 2^D, even for a false hit.
                    int width=min(63,l+b-n);
                    if(low((c-(c<<l))>>d,width)==0)
                        play(((c-(c<<l))<<k)-1);
                    auto next=mpz_scan1(mask.get_mpz_t(),i+1);
                    if(next>=static_cast<unsigned long>(d)) break;
                    i=next;
                }
            }
        }
    }
    void three(){
        int w=min(n>=3499 ? 25 : 22,b+1-n);
        if(w<1) throw logic_error("width");
        int size=1<<w;
        vector<Z> u(n+1);
        Z c=inv3(n,2*n+w);
        for(int k=n;k>=1;k--){
            u[k]=low(c<<k,2*n+w);
            c=low(3*c,2*n+w);
        }
        struct Row {int H,s,prev;};
        vector<Row> rows;
        vector<int> heads(size,-1);
        for(int H=2;H<n;H++){
            for(int s=1;s<=n+w-H;s++){
                Z g=((u[H]<<s)-u[H])>>n;
                int key=g.get_ui()&(size-1);
                rows.push_back({H,s,heads[key]});
                heads[key]=int(rows.size())-1;
            }
        }
        play(-1);
        for(int k=1;k<n;k++){
            play(u[k]-1);
            for(int l=1;k+l<n;l++){
                Z a=u[k]-1-(u[k]<<l);
                play(a);
                Z q=low(a>>(n+l),w);
                for(int add=0;add<=1;add++){
                    int key=(q.get_ui()-add)&(size-1);
                    for(int i=heads[key];i!=-1;i=rows[i].prev){
                        auto [H,s,prev]=rows[i];
                        if(H>k && H+l<n) play(a+(u[H]<<l)-(u[H]<<(l+s)));
                    }
                }
            }
        }
    }
    void run(){
        if(n<1 || b<n || (r!=2 && r!=3)) throw logic_error("parameters");
        if(r==2) two(); else three();
        cout<<r<<" "<<n<<" "<<b<<" max_tested="<<record<<" played="<<seen<<endl;
    }
};
int main(int argc,char** argv){
    if(argc!=4) return 1;
    Test{stoi(argv[1]),stoi(argv[2]),stoi(argv[3])}.run();
}
