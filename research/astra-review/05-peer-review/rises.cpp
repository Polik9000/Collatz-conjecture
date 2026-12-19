// Independent r-rise search, for the finite inputs below only.
// g++ -std=c++17 -O3 -Wall -Wextra rises.cpp -lgmpxx -lgmp -o rises
#include <gmpxx.h>
#include <algorithm>
#include <iostream>
#include <stdexcept>
#include <vector>
#include <cstdint>
#include <climits>
using Z = mpz_class;
using std::vector;
static_assert(sizeof(unsigned long) >= 8 && INT_MAX >= 2147483647);
static void require(bool b) { if (!b) throw std::logic_error("failed check"); }
static Z lo(const Z &a,int n) {
    Z b;
    mpz_fdiv_r_2exp(b.get_mpz_t(), a.get_mpz_t(), n);
    return b;
}
static int val(const Z& a) {
    require(a>0);
    auto j=mpz_scan1(a.get_mpz_t(),0);
    require(j<100000);
    return int(j);
}
struct Row { uint16_t i,t; int next; };
struct Search {
    int r,n,b,w,record=0;
    uint64_t played=0,probes=0;
    Z witness=0;
    vector<int> first;
    vector<Row> rows;
    vector<Z> powers,u;
    Search(int arity,int bits,int bound): r(arity),n(bits),b(bound),
        w(std::min(24,b+1-n)) {
        require(r>=2 && r<=4 && n>=2 && n<=5600 && w>=1);
        first.resize(1<<w,-1);
        rows.reserve((n+2*w)*n/2);
        // An independent modular inverse for each odd-count index.
        Z m=Z(1)<<(2*n+w);
        powers.push_back(1);
        u.push_back(1);
        for(int i=1;i<=n;++i){
            powers.push_back(powers.back()*3);
            Z inv;
            require(mpz_invert(inv.get_mpz_t(), powers.back().get_mpz_t(), m.get_mpz_t()));
            u.push_back(lo(inv<<i,2*n+w));
            for(int t=1;t<=n+w-i;++t){
                // High bucket of the negative signed contribution, by floor division.
                Z top=(u[i]-(u[i]<<t))>>n;
                int key=int(mpz_fdiv_ui(top.get_mpz_t(),1UL<<w));
                rows.push_back({uint16_t(i),uint16_t(t),first[key]});
                first[key]=int(rows.size())-1;
            }
        }
    }
    void test(const Z& residue){
        ++played;
        Z x=lo(residue,n);
        require(mpz_odd_p(x.get_mpz_t()));
        int total=0;
        for(int j=0;j<r;++j){
            ++x;
            int k=val(x);
            total+=k;
            if(j+1==r) break;
            x>>=k;
            if(k<=n) x*=powers[k];
            else {
                Z t;
                mpz_ui_pow_ui(t.get_mpz_t(),3,k);
                x*=t;
            }
            --x;
            x>>=val(x);
        }
        if(total>record){ record=total; witness=lo(residue,n); }
        require(total<=b);
    }
    void visit(int remaining,int H,int g,const Z& P){
        // P contains all earlier signed contributions and the initial -1.
        // A rise reaching bit n leaves P as the unique possible start.
        test(P);
        if(remaining==2){
            // Put C = -floor(P/2^g). Then (Y-C) mod 2^(n+w) < 2^(n-g).
            Z C=lo(-(P>>g),n+w);
            Z top=C>>n;
            int key=int(top.get_ui());
            for(int bucket:{key,(key+1)%int(first.size())}){
                for(int a=first[bucket];a!=-1;a=rows[a].next){
                    auto e=rows[a];
                    if(e.i<=H || e.i+g>=n) continue;
                    ++probes;
                    Z h=lo(u[e.i]-(u[e.i]<<e.t)-C,n+w);
                    if(mpz_sizeinbase(h.get_mpz_t(),2)<=unsigned(n-g))
                        test((h<<g)+lo(P,g));
                }
            }
            return;
        }
        for(int i=H+1;i+g<n;++i){
            Z A=P+(u[i]<<g);
            test(A);  // gap reaching bit n
            for(int t=1;t+i+g<n;++t)
                visit(remaining-1,i,g+t,A-(u[i]<<(g+t)));
        }
    }
    void run(){
        visit(r,0,0,Z(-1));
        require(record==b);
        std::cout<<r<<" "<<n<<" "<<record<<" played="<<played<<" probes="<<probes
                 <<" start_hex="<<witness.get_str(16)<<std::endl;
    }
};
static int brute(int r,int n){
    int best=0;
    for(uint64_t a=1;a<(1UL<<n);a+=2){
        uint64_t x=a;
        int s=0;
        for(int i=0;i<r;++i){
            while(x&1){
                require(x<(UINT64_MAX-1)/3);
                x=(3*x+1)/2;
                ++s;
            }
            while(!(x&1)) x/=2;
        }
        best=std::max(best,s);
    }
    return best;
}
int main(int argc,char **argv){
    if(argc==4){
        Search(std::stoi(argv[1]),std::stoi(argv[2]),std::stoi(argv[3])).run();
        return 0;
    }
    require(argc==1);
    for(int n=2;n<=17;++n)
        for(int r=2;r<=4;++r) Search(r,n,brute(r,n)).run();
    for(auto p:vector<std::pair<int,int>>{{74,89},{76,91},{123,144}})
        Search(4,p.first,p.second).run();
    for(auto p:vector<std::pair<int,int>>{{731,747},{767,785},{845,866},{1185,1203},
                                           {1244,1268},{1371,1390},{2141,2159},
                                           {3499,3519},{5582,5604}})
        Search(3,p.first,p.second).run();
}
