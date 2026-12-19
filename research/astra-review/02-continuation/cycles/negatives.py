"""Mutation tests for the finite cycle implication, without modifying saved data."""
import check as c
from fractions import Fraction

if not __debug__:
    raise RuntimeError()

limits=c.brackets()
for m in (117,118,119,135):
    grid=c.load(m)
    assert c.verify(m,grid,limits)
    # Dropping the highest three-rise bound weakens the cap.
    row=max(x for x in grid if x[0]==3)
    without=[x for x in grid if x!=row]
    assert not c.verify(m,without,limits)
    # Hide the lower bound in the critical K range. The implication must fail.
    bad=limits.copy()
    bad[4]=(*bad[4][:4],Fraction(1,8))
    assert not c.verify(m,grid,bad)
    assert not c.verify(m+1,grid,limits)
    print(m, 'rejected missing',row,'weak floor and extra minimum')
