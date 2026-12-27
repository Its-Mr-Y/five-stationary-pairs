"""Independent exact small-n mixed-volume checks, using only Python 3.

Usage: python check_mixed.py [maximum_n]    (default 2, try 3)

Each tuple picks two vertices per support. Its difference matrix D
contributes |det D| if the corresponding lifted segments are lower
faces at a common slope. If any feasible full-rank tuple has a tie
with a third point, abort. Otherwise a small generic perturbation
leaves the list unchanged. Singular tuples have zero mixed volume.
This computes the BKK-normalized mixed volume via mixed cells.
"""
from itertools import combinations, product
from random import Random
from sys import argv


def supports(n, equation):
    d = n+2 if equation == 8 else 3*n
    def v(*axes):
        return tuple(axes.count(j) for j in range(d))
    if equation == 8:
        x, y = 0, 1
        for a in (x,y):
            yield [v(a)] + [z for i in range(2,d)
                            for z in [v(a,i,i,i), v(i,i,i)]]
        for i in range(2,d):
            # Linear terms of the quadratic are midpoints.
            yield [v(), v(i,i), v(x,x,i,i), v(y,y,i,i)]
    elif equation == 11:
        for a in (0,n):
            yield [v(),v(a)] + [v(a+i,w,w,w)
                                for i,w in enumerate(range(2*n,d))]
        for i,w in enumerate(range(2*n,d)):
            yield [v(),v(i,i,w,w),v(i+n,i+n,w,w)]
        for a in (0,n):
            for j in range(1,n):
                yield [v(),v(a),v(a+j)]
    else:
        raise ValueError(equation)


def difference(a, b):
    return [x-y for x,y in zip(a,b)]


def mixed_cell(cell):
    # Fraction-free Gaussian elimination on the linear equations
    #   D x = difference of vertex heights.
    a = [edge[:] for edge, _ in cell]
    d = len(a)
    previous = 1
    for k in range(d):
        if not a[k][k]:
            for p in range(k+1,d):
                if a[p][k]:
                    a[p], a[k] = a[k], a[p]
                    break
            else:
                return 0
        row = a[k]
        pivot = row[k]
        for i in range(k+1,d):
            b = a[i]
            c = b[k]
            for j in range(k+1,d+1):
                b[j] = (pivot*b[j]-c*row[j])//previous
        previous = pivot
    volume = abs(previous)
    # Back substitution, scaling x by |det D| to stay in the integers.
    sol = [0]*d
    for i in reversed(range(d)):
        b = a[i]
        num = b[d]*volume - sum(b[j]*sol[j] for j in range(i+1,d))
        assert num % b[i] == 0
        sol[i] = num//b[i]
    tie = False
    for _, tests in cell:
        for t in tests:
            slack = t[d]*volume - sum(t[j]*sol[j] for j in range(d))
            if slack < 0:
                return 0
            if not slack:
                tie = True
    assert not tie, 'Change height seed and rerun'
    return volume


def mixed_volume(n, eq):
    rng = Random(44291)
    choices = []
    for vertices in supports(n,eq):
        lifted = [list(a)+[rng.randrange(1 << 64)] for a in vertices]
        choices.append([(difference(b,a),
                         [difference(c,a) for c in lifted if c not in (a,b)])
                        for a,b in combinations(lifted,2)])
    return sum(map(mixed_cell, product(*choices)))


if __name__ == '__main__':
    for n in range(1,1+int(argv[1] if len(argv)>1 else '2')):
        for eq in (8,11):
            count = mixed_volume(n,eq)
            expected = (9*n*n+(3 if eq==8 else 1)*n+2)*2**(n-1)
            print(f'n={n}  Eq. ({eq})  mixed volume {count}, predicted {expected}',
                  flush=True)
            assert expected == count
