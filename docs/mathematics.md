# Mathematical notes

For odd positive x, define a=v2(3x+1) and S(x)=(3x+1)/2^a.

Fix a finite pattern (a1,...,ar). Let A_j=a1+...+aj, A=A_r, A_0=0. Repeated substitution gives 2^A*x_r = 3^r*n + K, where K=sum(j=1..r) 3^(r-j)*2^A_(j-1).

The final quotient is odd exactly when 3^r*n+K is congruent to 2^A modulo 2^(A+1). Since 3^r is invertible modulo 2^(A+1), exactly one odd residue class modulo 2^(A+1) realizes the pattern. Its density among odd residue classes is 2^-A. The implementation and tests also check intermediate exponents directly.

For a single exponent k, the exact class is n = (2^k-1)*inverse(3) modulo 2^(k+1). Do not confuse this with v2(3n+1)>=k, which is a different congruence modulo 2^k.

After r accelerated steps, x_r=(3^r/2^A)*n+K/2^A. If 2^A>3^r, the coefficient is below one, but actual descent additionally requires n>K/(2^A-3^r).

In the 2-adic Haar model, a finite exponent pattern has probability 2^-A, so exponent variables have geometric law P(a=k)=2^-k and mean 2. The mean log drift of the linear coefficient is log2(3)-2<0. This is a typical-input heuristic, not a proof for every positive integer: positive integers have 2-adic measure zero, and exceptional trajectories are not ruled out.
