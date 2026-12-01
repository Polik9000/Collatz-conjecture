# Methodology

Baseline: ordinary starting values 1 through 100,000; odd starts 1,3,...,99,999; prefix length 3; accelerated block lengths 1 through 15. All arithmetic uses arbitrary-precision integers.

For a prefix (a1,...,ar), A=sum(ai), and its exact 2-adic Haar measure / natural density among odd integers is 2^-A. The observed fraction is measured only in the finite selected interval.

For each block length, the experiment records coefficient contraction 2^A>3^r, the exact 2-adic model probability, actual descent x_r<n, and mean cumulative exponent per accelerated step.

Safeguards: a finite sample does not prove a statement about all integers; coefficient contraction is not automatically actual descent because the affine formula contains a positive additive constant; negative mean drift in the 2-adic model is not deterministic convergence of every positive integer orbit.

For 1<=n<=100000, the largest stopping time is T(77031)=350; mean 107.5384; median 99. Among 50,000 odd starts, prefix (1,1,1) occurs 6,250 times (12.5%). At block length 15, observed coefficient contraction is 0.89666 versus 0.894980... in the 2-adic model.
