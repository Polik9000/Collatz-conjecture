"""An obstruction to dropping the second height bound after removing threes."""
if not __debug__:
    raise RuntimeError("Enable assertions")


def check(j):
    d=2*j-1
    m=0
    for t in range(3,d):
        mod=1<<(t+1)
        if (15*pow(9,m,mod)+1)%mod:
            m+=1<<(t-3)
        assert not (15*pow(9,m,mod)+1)%mod
    period=1<<(d-3)
    m+=period
    assert period<=m<2*period
    assert (15*pow(9,m,1<<d)+1)%(1<<d)==0
    if j<=9:
        gap=10*9**m
        z=1+gap
        assert gap//(3**(2*m))==10
        for i in range(j):
            w=3*z+1
            power=w & -w
            assert power==(2 if i==0 else 4)
            z=w//power
            assert z>1 and z%2
        print(j,m,gap.bit_length(),2*j)
    return m


if __name__=="__main__":
    for j in range(3,129):
        check(j)
    print("first change only, reduced gap 10, congruences through j=128")
