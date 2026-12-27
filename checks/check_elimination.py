"""Two-centre equilibrium and degeneracy counts, by modular elimination.

No third party libraries. Run with Python 3.9+. This is a cross-check on
specific examples, not the proof over C. All coefficients live in F_p.

Centres -2,+2 on the real axis, masses 1,3. Parametrize the two compact
square-root covers by u=t^2+t^-2, v=w^2+w^-2. Thus r_1=t+1/t,
r_2=t-1/t and similarly s_i for w. We form the equations over the
finite field before any cancellations at the boundary. Each resultant
is recovered by exact interpolation from a degree bound, then checked
at extra arguments. Coefficient lists are in ascending powers of w
(or t for the outer resultant).
"""


def trim(a):
    while a and a[-1] == 0:
        a.pop()
    return a


def add(*args):
    z = [0] * max(map(len, args))
    for a in args:
        for i, x in enumerate(a):
            z[i] = (z[i] + x) % p
    return trim(z)


def mul(*args):
    z = [1]
    for a in args:
        if isinstance(a, int):
            z = [(a*x) % p for x in z]
        else:
            if not z or not a:
                return []
            b = [0] * (len(z) + len(a) - 1)
            for i, x in enumerate(a):
                if x:
                    for j, y in enumerate(z):
                        b[i+j] += x*y
            z = [x % p for x in b]
    return trim(z)


def divmod_poly(f, g):
    assert g
    f = f[:]
    q = [0] * (len(f)-len(g)+1)
    inv = pow(g[-1], -1, p)
    while f and len(f) >= len(g):
        i = len(f) - len(g)
        c = q[i] = f[-1]*inv % p
        for j, b in enumerate(g):
            f[i+j] = (f[i+j] - c*b) % p
        trim(f)
    return q, f


def resultant(f, g):
    scale = 1
    while len(g) > 1:
        m, n = len(f)-1, len(g)-1
        r = divmod_poly(f, g)[1]
        if not r:
            return 0
        scale *= (-1)**(m*n) * pow(g[-1], m-len(r)+1, p)
        scale %= p
        f, g = g, r
    return scale*pow(g[0], len(f)-1, p) % p


def value(a, x):
    y = 0
    for v in reversed(a):
        y = (y*x+v) % p
    return y


def interpolate(samples):
    z, basis = [], [1]
    for x, y in samples:
        c = (y-value(z, x))*pow(value(basis, x), -1, p) % p
        z = add(z, mul(c, basis))
        basis = mul(basis, [-x, 1])
    return z


def equations(t, case):
    # x_i=t^2 +/- 1, y_i=w^2 +/- 1. a=x_1*x_2, b=y_1*y_2.
    # After clearing denominators, each summand uses the OTHER sign.
    a, b = t**4-1, [-1, 0, 0, 0, 1]
    u, v = t**4+1, [1, 0, 0, 0, 1]
    w2 = [0, 0, 1]
    b2, b3 = mul(b,b), mul(b,b,b)

    def sum_terms(k, l):
        return add(*(mul(m*t**k*(t*t+sign)**k, [0]*l+[1],
                          *([[sign, 0, 1]]*l))
                     for m, sign in [(1,-1),(3,1)]))

    fn = add(mul(u*a, b3), mul(-1, sum_terms(1,3), t*t))
    gn = add(mul(v, a**3, b), mul(-1, sum_terms(3,1), w2))
    fd, gd = mul(t*t*a, b3), mul(w2, a**3, b)
    if case != 'line':
        # Off-centre target (5,5) or exactly at the first centre.
        c = 5 if case == 'ordinary' else -2
        return add(fn, mul(-c,fd)), add(gn, mul(-c,gd))
    # A real line in the force plane F+G=7. The second polynomial
    # represents 4*det(D(F,G)) times the cleared denominators.
    h = add(mul(w2, a*a, fn), mul(t*t, b2, gn), mul(-7, w2, a*a, fd))
    q = add(mul(2*a**3, b3), sum_terms(3,3))
    j = add(mul(q,q), mul(-9, sum_terms(1,5), sum_terms(5,1)))
    return h, j


def check(case, m, n, limit, boundary, expected):
    pts = []
    for t in range(2,p):
        f, g = equations(t,case)
        assert len(f) <= m+1 and len(g) <= n+1
        if len(f) == m+1 and len(g) == n+1:
            pts.append((t, resultant(f,g)))
        if len(pts) == limit+6:
            break
    assert len(pts) == limit+6
    poly = interpolate(pts[:limit+1])
    assert all(value(poly,x) == y for x,y in pts[limit+1:])
    assert poly
    degree = len(poly)-1
    # Measure all orders, including the degree loss at infinity.
    roots = [0,1,p-1] + [x for x in range(p) if x*x % p == p-1]
    orders = [limit-degree]
    assert len(roots) == 5
    for x in roots:
        count = 0
        while value(poly,x) == 0:
            poly, rem = divmod_poly(poly, [-x,1])
            assert not rem
            count += 1
        orders.append(count)
    assert orders == boundary, orders
    d = len(poly)-1
    assert d == 4*expected
    print(f'{case:9s}  bound {limit}  orders {orders}  residual {d}  /4 = {d//4}')


if __name__ == '__main__':
    for p in (10009, 65537):
        print('prime', p, '   boundary order: infinity, zero, 1, -1, i, -i')
        check('ordinary',12,8,208,[12,12,8,8,8,8],38)
        check('central',12,8,208,[30,30,8,8,26,26],20)
        check('line',16,24,768,[84,84,54,54,54,54],96)
