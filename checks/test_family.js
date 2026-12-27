// Run with node checks/test_family.js. See review/extension.md.
"use strict";
const assert = require("node:assert/strict");
require("../solver.js");
require("../family.js");
const {Kepler, Family} = globalThis;

const close = (x, y, tol = 1e-13) => assert.ok(Math.abs(x - y) <= tol, x + " differs from " + y);
let worst = 0, smallest = Infinity, spacing = Infinity, checked = 0;

// Use the actual Cartesian segment and half-tangents to check the gradient
// and Hessian independently of the resultant and cubic evaluations.
function verify(params, pairs) {
  const {h, ratio, phi, psi} = params, g = Kepler.geometry(params);
  const [c, n] = g.u2, a = -c;
  assert.equal(phi, 0);
  assert.equal(psi, 90);
  close(h*h, ratio);
  assert.ok(0 < ratio && ratio < a);
  for (const {x, y, dist, type, residual} of pairs) {
    const q = g.r2(y);
    const [dx, dy, dz] = g.r1(x).map((p, i) => p - q[i]);
    close(dist, Math.hypot(dx, dy, dz));
    const error = Math.hypot(dy - x*dx, y*(a*dx - n*dy) + h*dz);
    worst = Math.max(worst, error);
    close(error, 0);
    close(residual, error);

    const A = 2*(1 + x*x) - dx;
    const B = 2*y*(a*x + n);
    const D = 2*(ratio + y*y) - a*dx + n*dy;
    const det = A*D - B*B;
    assert.ok(A > 0);
    if (type === "degenerate") close(det, 0);
    else {
      assert.equal(type, det < 0 ? "saddle" : "minimum");
      const high = (A + D + Math.hypot(A - D, 2*B)) / 2;
      smallest = Math.min(smallest, Math.abs(det / high));
    }
  }
}

assert.deepEqual(Family.at(120), {angle: 120, h: 0.5, phi: 0, psi: 90, ratio: 0.25});
// Cross-check the numerical display against the rational brackets proved
// independently in check_164.py, in order of increasing Y.
const demo=Family.at(164.2);
assert.equal(demo.ratio, 0.6494095520738123);
const points=Kepler.solve(demo,{hessianTolerance:1e-10}).sort((p,q)=>p.y-q.y);
const lower=[.35341034,.35351761,.35355338,.35351761,.35341034];
points.forEach(({x},i)=>assert.ok(lower[i]<x && x<lower[i]+1e-8));
let previous = 0;
for (let step = 1200; step <= 1642; ++step) {
  const angle = step / 10, params = Family.at(angle);
  assert.equal(params.angle, angle);
  assert.ok(params.ratio > previous);
  previous = params.ratio;
  const pairs = Kepler.solve(params, {hessianTolerance: 1e-10});
  assert.equal(pairs.length, 5, "Count at " + angle);
  verify(params, pairs);
  pairs.sort((p, q) => p.y - q.y);
  assert.deepEqual(pairs.map(p => p.type), ["minimum", "saddle", "minimum", "saddle", "minimum"]);
  assert.equal(pairs[2].y, 0);
  for (let i = 0; i < 2; ++i) {
    close(pairs[i].x, pairs[4-i].x);
    close(pairs[i].y, -pairs[4-i].y);
    close(pairs[i].dist, pairs[4-i].dist);
  }
  for (let i = 1; i < 5; ++i) spacing = Math.min(spacing, pairs[i].y - pairs[i-1].y);
  ++checked;
}
assert.equal(checked, 443);
assert.ok(spacing > 0.0066);
assert.ok(smallest > 5e-9);

const {params, pairs} = Family.endpoint();
verify(params, pairs);
assert.equal(params.angle, Family.limit);
close(Math.cos(Family.limit * Math.PI / 180), -5 / (3 * Math.sqrt(3)));
close(params.ratio, 3 * Math.sqrt(3) / 8);
assert.equal(pairs.length, 1);
const [p] = pairs;
assert.equal(p.type, "degenerate");
assert.equal(p.multiplicity, 5);
close(p.x, Math.SQRT2 / 4);
assert.equal(p.y, 0);
close(p.dist, 9 * Math.SQRT2 / 8);

// The axis is simple. On Y²=S(X), S'≠0 and E has an exact double root
// in X, contributing order four in Y. Check the derivative conditions.
const [c, n] = Kepler.geometry(params).u2, a = -c, x = p.x;
close(3*x*x + 1 - a*params.ratio, 3/4);
close(a - params.ratio - a*x*x - 2*n*x, 0);
assert.ok(Math.abs(-2*(a*x + n)) > 1);
close(3*(a - n*x)**2 - 1 - 2*a*params.ratio, 0);
assert.ok(Math.abs(6*n*(n*x - a)) > 1);
for (const angle of [NaN, 119.9, Family.limit, 164.3, Infinity]) {
  assert.throws(() => Family.at(angle), RangeError);
}
console.log(checked, "regular settings and the endpoint passed. Largest Cartesian gradient norm",
  worst, "smallest absolute regular Hessian eigenvalue", smallest, "minimum Y spacing", spacing);
