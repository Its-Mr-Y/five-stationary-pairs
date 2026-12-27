"""Certify the displayed 164.2 degree example with rational bounds.

Run with Python 3.9+ and assertions enabled. No third-party libraries.
See review/extension.md for S, C and E. Decimal inputs here denote
exact rational numbers, independent of the JavaScript solver.
"""
from fractions import Fraction as Q
from math import factorial

if not __debug__:
    raise RuntimeError("Run without -O")


def atan_bounds(d):
    # Two successive sums of the alternating series for arctan(1/d).
    lower = sum(Q((-1)**j, (2*j+1)*d**(2*j+1)) for j in range(20))
    return lower, lower + Q(1, 41*d**41)


def trig(t, parity):
    # cos for parity 0, sin for parity 1. Terms decrease since 0 < t < 1.
    assert 0 < t < 1
    terms = [(-1)**j*t**(2*j+parity)/factorial(2*j+parity) for j in range(11)]
    return sum(terms[:-1]), sum(terms)


def enclose(lo, hi):
    # Round outwards on a rational grid to keep the later products small.
    m = 10**24
    i, j = (m*lo)//1, -((-m*hi)//1)
    assert 0 < i <= j < m and j-i <= 2
    return Q(i, m), Q(j, m)


# Machin's identity. The tangent of 4 atan(1/5) is 120/119.
# Subtracting atan(1/239) gives tangent 1 in the first quadrant.
p, q = atan_bounds(5)
r, s = atan_bounds(239)
lo = (16*p-4*s)*Q(79, 900)
hi = (16*q-4*r)*Q(79, 900)
assert 0 < lo < hi < 1
# t = 180° - 164.2° = 79 pi / 900. Cos decreases, sin increases.
a0, a1 = enclose(trig(hi, 0)[0], trig(lo, 0)[1])
n0, n1 = enclose(trig(lo, 1)[0], trig(hi, 1)[1])
lam = Q("0.6494095520738123")
assert 0 < lam < a0


def bounds(x):
    assert 0 < x < 1
    low_s = a0*(1-x*x)-lam-2*n1*x
    high_s = a1*(1-x*x)-lam-2*n0*x
    low_c = x**3 + (1-a1*lam)*x - n1*lam
    high_c = x**3 + (1-a0*lam)*x - n0*lam
    return low_s, high_s, low_c, high_c


def check_e(text, sign):
    x = Q(text)
    sl, sh, cl, ch = bounds(x)
    assert sl > 0
    lower = cl + (a0*x+n0)*sl
    upper = ch + (a1*x+n1)*sh
    assert lower <= upper
    assert lower > 0 if sign > 0 else upper < 0
    print("X =", text, "S > 0, E", "> 0" if sign > 0 else "< 0")


# Two disjoint sign-changing intervals. S decreases for X>0, so S>0
# throughout each interval. Each root contributes two real choices of Y.
for x, sign in [(".35341034", -1), (".35341035", 1),
                (".35351761", 1), (".35351762", -1)]:
    check_e(x, sign)

# E(1) = 2-2(a+n)(lambda+n) < 0. Its leading coefficient is
# 1-a^2 > 0. The remaining cubic root lies above 1, where S < 0.
assert (a0+n0)*(lam+n0) > 1
print("Third E root above 1 has S < 0.")
# The axis equation has derivative 3X^2+1-a*lambda > 0 everywhere.
assert bounds(Q(".35355338"))[3] < 0 < bounds(Q(".35355339"))[2]
print("One axis root in (.35355338, .35355339).")
print("Exactly five distinct real stationary pairs at exactly 164.2 degrees.")
