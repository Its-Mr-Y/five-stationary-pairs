/* A continuous choice of examples from review/extension.md, "A larger
 * interval of sharpness". Load after solver.js. The general solver finds
 * the pairs independently at every regular slider setting.
 */
(function (root) {
  "use strict";

  const limit = Math.acos(-5 * Math.sqrt(3) / 9) * 180 / Math.PI;
  const parameters = (angle, ratio) => ({angle, h: Math.sqrt(ratio), phi: 0, psi: 90, ratio});

  // Both polynomials below increase on [0,1] and change sign there.
  function bisect(f) {
    let l = 0, r = 1;
    for (let i = 0; i < 60; ++i) {
      const m = (l + r) / 2;
      if (m === l || m === r) break;
      if (f(m) < 0) l = m;
      else r = m;
    }
    return (l + r) / 2;
  }

  function bounds(angle) {
    const [c, n] = root.Kepler.geometry(parameters(angle, 1)).u2, a = -c;
    // P(X₀) = 0 locates the meeting of Y = 0 with the other branch.
    const x = bisect(x => ((1 + a*a)*x*x + 3*a*n*x + 3*n*n)*x - n*a);
    const lower = a - a*x*x - 2*n*x;

    // With z = a − nX, n Eλ = −z³ + (1 + 2aλ)z − 2λ. Two roots merge
    // at z = s, λ₁ = s³. At X* = (a−s)/n, Eλ₁ = 0 and
    // n² Sλ₁ = (1−s²)²(3−4s²)/(4s³) > 0 since s < √3/2.
    // Both E and S increase there as λ decreases, so X* supplies the
    // two positive signs in the proof for every λ₀ < λ < λ₁.
    const s = bisect(s => 3*s*s - 2*a*s**3 - 1);
    return [lower, s**3];
  }

  const [start, end] = bounds(120);
  const initialFraction = (0.25 - start) / (end - start);

  function at(angle) {
    if (!Number.isFinite(angle) || angle < 120 || angle > 164.2) {
      throw new RangeError("Choose an angle from 120° to 164.2°.");
    }
    // Fix the last decimal across JS engines. This is the value from the
    // calculation below, also checked independently in checks/check_164.py.
    if (angle === 164.2) return parameters(angle, 0.6494095520738123);
    const [lower, upper] = bounds(angle);
    // Start at the worked 120° example and ease toward equal Y spacing.
    // Near the double root, the two Y² values scale as 1 ± √(1−t),
    // where t = (λ−λ₀)/(λ₁−λ₀). Their ratio tends to 4 at t = 16/25.
    const balance = 16 / 25;
    const t = balance + (initialFraction - balance) * ((limit - angle) / (limit - 120))**2;
    return parameters(angle, lower + t * (upper - lower));
  }

  function endpoint() {
    // At the exact angle the axis contributes one and the other branch
    // four, as shown in review/extension.md. Rounding the angle before
    // solving could split this multiple intersection.
    const params = parameters(limit, 3 * Math.sqrt(3) / 8);
    const x = Math.SQRT2 / 4, y = 0;
    const g = root.Kepler.geometry(params);
    const q = g.r2(y), delta = g.r1(x).map((p, i) => p - q[i]);
    const dist = Math.hypot(...delta);
    // Half-tangents at this pair are (−X,1,0) and (0,0,h).
    const residual = Math.hypot(delta[1] - x * delta[0], params.h * delta[2]);
    return {params, pairs: [{x, y, dist, type: "degenerate", residual, multiplicity: 5}]};
  }

  root.Family = Object.freeze({limit, at, endpoint});
})(globalThis);
