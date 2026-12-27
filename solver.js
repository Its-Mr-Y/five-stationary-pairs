/* Stationary point pairs for confocal parabolic orbits. No dependencies.
 *
 * Browser use: load this script and call Kepler.solve(params).
 * Angles are in degrees, lengths in units of the larger periapsis distance.
 * The periapsis distances are 1 and h². The result contains distinct
 * parameter pairs, not multiplicities. This interactive numerical calculation
 * is independent of the computer-assisted proof.
 */
(function (root) {
  "use strict";

  // Reduce around the nearest quadrant. In particular, do not perturb an
  // exactly perpendicular orbital frame by evaluating cos(pi/2) numerically.
  function trig(degrees) {
    const q = Math.round(degrees / 90);
    const r = degrees - q * 90;
    const t = r * Math.PI / 180;
    let c = Math.cos(t), s = Math.sin(t);
    if (Math.abs(r) === 45) {
      c = Math.SQRT1_2;
      s = Math.sign(r) * c;
    } else if (Math.abs(r) === 30) {
      c = Math.sqrt(3) / 2;
      s = Math.sign(r) / 2;
    }
    switch ((q % 4 + 4) % 4) {
      case 0: return [c, s];
      case 1: return [-s, c];
      case 2: return [-c, -s];
      default: return [s, -c];
    }
  }

  function geometry({ angle, h, phi, psi }) {
    if (![angle, h, phi, psi].every(Number.isFinite) ||
        !(angle > 90 && angle < 180 && h > 0 && h <= 1)) {
      throw new RangeError("Use finite angles in degrees, 90 < angle < 180 and 0 < h ≤ 1.");
    }
    const [c, n] = trig(angle);
    const [b, s1] = trig(phi), [d, s2] = trig(psi);
    const u1 = [1, 0, 0], u2 = [c, n, 0];
    // The in-plane references are p1=(0,1,0) and p2=(sin angle,-cos angle,0).
    const m1 = [0, b, s1], m2 = [n * d, -c * d, s2];
    function position(u, m, scale, t) {
      return u.map((v, i) => (scale * scale - t * t) * v + 2 * scale * t * m[i]);
    }
    return {
      u1, m1, u2, m2,
      r1: x => position(u1, m1, 1, x),
      r2: y => position(u2, m2, h, y)
    };
  }

  // Decode the rounded binary64 coefficients exactly and put them over one
  // dyadic denominator. All resultants and subdivision signs below then use
  // integer arithmetic, even for multiple or closely spaced projected roots.
  function commonIntegers(coefficients) {
    const view = new DataView(new ArrayBuffer(8));
    const parts = coefficients.map(value => {
      if (value === 0) return [0n, 0];
      view.setFloat64(0, Math.abs(value));
      const bits = view.getBigUint64(0);
      const exponent = Number(bits >> 52n);
      let mantissa = bits & ((1n << 52n) - 1n);
      if (exponent) mantissa |= 1n << 52n;
      let power = Math.max(1, exponent) - 1075;
      while ((mantissa & 1n) === 0n) {
        mantissa >>= 1n;
        ++power;
      }
      return [value < 0 ? -mantissa : mantissa, power];
    });
    const base = Math.min(...parts.map(p => p[1]));
    return parts.map(([m, exponent]) => m << BigInt(exponent - base));
  }

  // Polynomials use ascending coefficients. F(x,y)=r(x)+q(x)y+p(x)y²
  // and G(x,y)=v(x)+u(x)y+L y³, after common rescaling by L.
  function mul(a, b) {
    const c = Array(a.length + b.length - 1).fill(0n);
    for (let i = 0; i < a.length; ++i) {
      for (let j = 0; j < b.length; ++j) c[i + j] += a[i] * b[j];
    }
    return c;
  }
  function sub(a, b) {
    return Array.from({length: Math.max(a.length, b.length)},
      (_, i) => (a[i] || 0n) - (b[i] || 0n));
  }

  function projected(L, a, Z, J, U, D, V, C, E) {
    const r = [C, U, 0n, L], q = [V, 2n * J], p = [Z, a];
    const v = [E, V, J], u = [D, 2n * Z, a];
    // Symmetric 3-by-3 Bezout matrix, rows (A,B,C0), (B,D0,E0), (C0,E0,F0).
    const A = sub(mul(r, u), mul(q, v)), B = sub([], mul(p, v));
    const C0 = mul(r, [L]), D0 = sub(C0, mul(p, u));
    const E0 = mul(q, [L]), F0 = mul(p, [L]);
    const first = mul(A, sub(mul(D0, F0), mul(E0, E0)));
    const second = mul(B, sub(mul(B, F0), mul(C0, E0)));
    const third = mul(C0, sub(mul(C0, D0), mul(B, E0)));
    const result = sub(sub(first, second), third);
    while (result.length && result[result.length - 1] === 0n) result.pop();
    if (!result.length) throw new Error("The rounded equations have a singular projection.");
    return result;
  }

  // For M=max(|x|,|y|), the equation of the larger coordinate implies
  // M³ ≤ 3M² + 3M + 1. Thus every real pair lies strictly inside (-4,4)².
  const GRID = 1n << 72n;
  const abs = v => v < 0n ? -v : v;

  function realCoordinates(poly) {
    const n = poly.length - 1;
    if (n === 0) return [];
    // Bernstein controls on [-4,4], scaled by n!. First compute the
    // coefficients of (1+z)^n P(4(z-1)/(1+z)) by homogeneous Horner.
    let b = [poly[n]], denom = [1n];
    for (let i = n - 1; i >= 0; --i) {
      denom = mul(denom, [1n, 1n]);
      b = mul(b, [-4n, 4n]).map((v, j) => v + poly[i] * denom[j]);
    }
    const fact = [1n];
    for (let i = 1; i <= n; ++i) fact.push(fact[i - 1] * BigInt(i));
    b = b.map((v, i) => v * fact[i] * fact[n - i]);

    const roots = new Set();
    function isolate(values, l, r) {
      let positive = false, negative = false;
      for (const v of values) {
        if (v > 0n) positive = true;
        if (v < 0n) negative = true;
      }
      // Endpoint roots are recorded separately. A constant control sign
      // excludes every interior root, including even-multiplicity ones.
      if (!positive || !negative) return;
      if (r - l <= 1n) {
        roots.add(l);
        return;
      }
      const mid = (l + r) >> 1n;
      const left = [], right = [];
      // Midpoint de Casteljau subdivision with a common factor 2^n.
      for (let j = 0; j <= n; ++j) {
        const shift = BigInt(n - j);
        left[j] = values[0] << shift;
        right[n - j] = values[n - j] << shift;
        for (let i = 0; i < n - j; ++i) values[i] += values[i + 1];
      }
      if (left[n] === 0n) roots.add(mid);
      isolate(left, l, mid);
      isolate(right, mid, r);
    }
    isolate(b, -4n * GRID, 4n * GRID);
    return [...roots];
  }

  function solve(params, {hessianTolerance=5e-8} = {}) {
    if (!Number.isFinite(hessianTolerance) || hessianTolerance < 0)
      throw new RangeError("Use a finite nonnegative Hessian tolerance.");
    const geo = geometry(params);
    const {u2, m1, m2} = geo, h = params.h;
    const a = -u2[0], Z = m1[1] * u2[1], J = h * m2[0];
    const W = m1[1] * m2[1] + m1[2] * m2[2];
    const U = 1 - a * h * h, D = h * h - a, V = -2 * h * W;
    const C = -h * h * Z, E = -J;
    const ints = commonIntegers([1, a, Z, J, U, D, V, C, E]);
    const [L, ai, zi, ji, ui, di, vi, ci, ei] = ints;
    const xs = realCoordinates(projected(...ints));
    const ys = realCoordinates(projected(L, ai, ji, zi, di, ui, vi, ei, ci));

    // A resultant coordinate need not come from a real pair. Match the two
    // projections against BOTH original cubics with a local Taylor bound.
    // At a grid representative each coordinate error is ≤ 1/GRID. On
    // [-4,4]², the quadratic and cubic remainder is ≤ 32/GRID² per equation.
    const N = GRID, N2 = N * N, N3 = N2 * N;
    const pairs = [];
    for (const X of xs) for (const Y of ys) {
      const xx = X * X, yy = Y * Y, xy = X * Y;
      const fi = (L * xx + ai * yy + 2n * ji * Y * N + ui * N2) * X
        + zi * yy * N + vi * Y * N2 + ci * N3;
      const gi = (L * yy + ai * xx + 2n * zi * X * N + di * N2) * Y
        + ji * xx * N + vi * X * N2 + ei * N3;
      const cross = abs(2n * (ai * xy + ji * X * N + zi * Y * N) + vi * N2);
      const slack = cross + 32n * L * N;
      if (abs(fi) > slack + abs(3n * L * xx + ai * yy + 2n * ji * Y * N + ui * N2) ||
          abs(gi) > slack + abs(3n * L * yy + ai * xx + 2n * zi * X * N + di * N2)) continue;

      const x = Number(X) / Number(N), y = Number(Y) / Number(N);
      const f = (x * x + a * y * y + 2 * J * y + U) * x + Z * y * y + V * y + C;
      const g = (y * y + a * x * x + 2 * Z * x + D) * y + J * x * x + V * x + E;
      const residual = Math.hypot(f, g); // norm of gradient of distance² / 4
      const p = geo.r1(x), q = geo.r2(y);
      const dist = Math.hypot(p[0] - q[0], p[1] - q[1], p[2] - q[2]);
      const A = 3 * x * x + a * y * y + 2 * J * y + U;
      const B = 2 * (a * x * y + J * x + Z * y) + V;
      const H = 3 * y * y + a * x * x + 2 * Z * x + D;
      const span = Math.hypot(A - H, 2 * B);
      const lo = (A + H - span) / 2, hi = (A + H + span) / 2;
      // The family near 164.2 degrees has simple roots with unusually small
      // curvature. This label tolerance never changes root isolation or matching.
      const tol = hessianTolerance * Math.max(1, Math.abs(lo), Math.abs(hi));
      const type = Math.min(Math.abs(lo), Math.abs(hi)) <= tol ? "degenerate"
        : lo > 0 ? "minimum" : hi < 0 ? "maximum" : "saddle";

      // Rounded trigonometric inputs can split a multiple root. Coalesce
      // numerically indistinguishable pairs only, without a count cutoff.
      const duplicate = pairs.some(p => Math.hypot(x - p.x, y - p.y) <=
        (type === "degenerate" && p.type === type ? 1e-7 : 1e-13));
      if (!duplicate) pairs.push({x, y, dist, type, residual});
    }
    return pairs.sort((p, q) => p.dist - q.dist || p.x - q.x || p.y - q.y);
  }

  root.Kepler = Object.freeze({ geometry, solve });
})(globalThis);
