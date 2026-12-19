// Independent check of Phase 5.39. No reverse trees or distance table.
#include <cstdint>
#include <cassert>
#include <iostream>
#include <vector>
#include <unordered_set>
#include <limits>
using u64=std::uint64_t;
std::vector<bool> bits(1ULL<<30);
std::unordered_set<u64> large;
bool seen(u64 n) {
    return n/2<bits.size()? bits[n/2] : large.count(n);
}
void mark(u64 n) {
    if(n/2<bits.size()) bits[n/2]=true;
    else large.insert(n);
}
int exponent(u64 n) {
    assert(n%2 && n <= (std::numeric_limits<u64>::max()-1)/3);
    return __builtin_ctzll(3*n+1);
}
u64 step(u64 n) {
    int a=exponent(n);
    return (3*n+1)>>a;
}
int main() {
    mark(1);
    int record=-1;
    for(u64 p=3;p<100000000;p+=2) {
        int a=exponent(p);
        if(a!=2 && a!=3) continue;
        // First intersection with the union of ALL previous orbits.
        // Mark only after locating it. Bound on steps is a failure guard.
        u64 y=step(p), v=y;
        int returns=0, inside=0, steps=0;
        while(!seen(v)) {
            if(++steps>1000000) return 2;
            inside=exponent(v)==1;
            returns+=1-inside;
            v=step(v);
        }
        int delay=returns+inside;
        if(delay>record) {
            record=delay;
            std::cout<<p<<" "<<record<<" "<<v<<"\n";
        }
        mark(p);
        for(v=y;!seen(v);v=step(v)) mark(v);
    }
}
