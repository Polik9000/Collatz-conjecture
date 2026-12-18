"""Reconstruct two lower witnesses from pinned target7b_push/b3_new_g0.json."""
if not __debug__:
    raise RuntimeError()

for n,k,l,h,s,j in ((3499,1982,1,835,2,702),(5582,4806,1,744,1,54)):
    # Invert the initial parity bits with one affine numerator.
    word = [1]*k+[0]*l+[1]*h+[0]*s+[1]*j
    rem=0
    for i,odd in enumerate(word):
        if odd:
            rem=3*rem+2**i
    x=(-rem*pow(3**sum(word),-1,2**len(word))) % (2**len(word))
    assert 0<x<2**n
    for odd in word:
        assert x%2==odd
        x=(3*x+1)//2 if odd else x//2
    assert x%2==0
    print(n, 'attained', k+h+j, 'by', (k,h,j), 'upper bound tested separately', n+40)
