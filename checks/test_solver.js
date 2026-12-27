// Run from any directory with Node: node path/to/checks/test_solver.js
// No external modules or network access are needed.
"use strict";

const assert = require("node:assert/strict");
require("../solver.js");
const { solve, geometry } = globalThis.Kepler;

const dot = (x, y) => x.reduce((sum, v, i) => sum + v * y[i], 0);
const minus = (x, y) => x.map((v, i) => v - y[i]);
const times = (s, x) => x.map(v => s * v);
const close = (a, b, tolerance = 1e-12) =>
  assert.ok(Math.abs(a - b) <= tolerance, String(a) + " differs from " + b);

let checked = 0;
let worst = 0;
function verify(params, expectedCount) {
  const g = geometry(params);
  const rows = solve(params);
  if (expectedCount !== undefined) assert.equal(rows.length, expectedCount);
  assert.ok(rows.length > 0, "A nearest pair must exist");
  for (const [u, m] of [[g.u1, g.m1], [g.u2, g.m2]]) {
    close(dot(u, u), 1);
    close(dot(m, m), 1);
    close(dot(u, m), 0);
  }
  close(dot(g.u1, g.u2), Math.cos(params.angle * Math.PI / 180));
  close(Math.hypot(...g.r1(0)), 1);
  close(Math.hypot(...g.r2(0)), params.h ** 2);

  for (const [i, row] of rows.entries()) {
    const { x, y, dist, type, residual } = row;
    assert.ok([x, y, dist, residual].every(Number.isFinite));
    assert.ok(Math.abs(x) < 4 && Math.abs(y) < 4);
    if (i) assert.ok(rows[i - 1].dist <= dist);
    assert.ok(!rows.slice(0, i).some(q => Math.hypot(x - q.x, y - q.y) < 1e-13));

    // Independently evaluate the distance gradient using the two tangents
    // in three-dimensional space, without expanding the cubic equations.
    const delta = minus(g.r1(x), g.r2(y));
    const s = minus(g.m1, times(x, g.u1));
    const t = minus(times(params.h, g.m2), times(y, g.u2));
    const error = Math.hypot(dot(s, delta), dot(t, delta));
    worst = Math.max(worst, error);
    close(error, 0, 1e-11);
    close(residual, error, 1e-11);
    close(Math.hypot(...delta), dist);

    // Hessian of distance squared / 4 from the parametrized curves.
    const A = 2 * dot(s, s) - dot(delta, g.u1);
    const B = -2 * dot(s, t);
    const D = 2 * dot(t, t) + dot(delta, g.u2);
    const det = A * D - B * B;
    if (type === "degenerate") {
      assert.ok(Math.abs(det) < 1e-6 * (1 + A * A + D * D + B * B));
    } else {
      assert.equal(type, det < 0 ? "saddle" : A > 0 ? "minimum" : "maximum");
    }
  }
  // For regular configurations the gradient has degree one on a large
  // circle. Thus the signed sum offers a check on missing stationary pairs.
  if (!rows.some(p => p.type === "degenerate")) {
    assert.equal(rows.reduce((n, p) => n + (p.type === "saddle" ? -1 : 1), 0), 1);
    assert.equal(rows[0].type, "minimum");
  }
  ++checked;
  return rows;
}

const example = {angle: 120, h: 0.5, phi: 0, psi: 90};
const five = verify(example, 5);
assert.deepEqual(five, solve(example));
assert.equal(five.filter(p => p.type === "minimum").length, 3);
assert.equal(five.filter(p => p.type === "saddle").length, 2);
for (const sign of [-1, 1]) {
  assert.ok(five.some(p => p.x === 0 && p.y === sign / 2));
}
close(five[0].dist, 1.0993948907539233);

// The explicit family gives two pairs at X=0, two at the negative
// root of the reduced quadratic, and one at Y=0.
for (const angle of [95, 100, 108, 115, 123, 130, 134, 134.99]) {
  const a = -Math.cos(angle * Math.PI / 180);
  const h = Math.sqrt(a / 2);
  const rows = verify({...example, angle, h}, 5);
  const x = (3 * a - Math.sqrt(a * a + 4)) / (2 * Math.sqrt(1 - a * a));
  assert.equal(rows.filter(q => Math.abs(q.x - x) < 1e-8).length, 2);
  assert.equal(rows.filter(q => Math.abs(q.x) < 1e-8).length, 2);
  assert.equal(rows.filter(q => Math.abs(q.y) < 1e-10).length, 1);
}

// Degenerate limit and two coincident-periapsis-distance cases.
const critical = verify({...example, angle: 135, h: Math.sqrt(Math.SQRT1_2 / 2)}, 3);
assert.equal(critical.filter(q => q.type === "degenerate").length, 2);
for (const angle of [90.001, 120, 179.99, 179.99999999999997]) {
  const triad = verify({angle, h: 1, phi: 90, psi: 90}, 3);
  for (const t of [-1, 0, 1]) {
    assert.ok(triad.some(p => Math.hypot(p.x - t, p.y - t) < 1e-12));
  }
}
const intersections = verify({angle: 120, h: 1, phi: 0, psi: 0}, 3);
close(intersections[0].dist, 0);
close(intersections[1].dist, 0);
verify({angle: 120, h: 0.8, phi: 45, psi: -30}, 1);
verify({angle: 179.999999, h: 1, phi: 0, psi: 90});

// Repeatable, non-grid-aligned samples. Reversing either transverse
// direction changes a coordinate sign but leaves the physical paths fixed.
let seed = 2419;
function random() {
  seed = (Math.imul(1664525, seed) + 1013904223) >>> 0;
  return seed / 4294967296;
}
for (let i = 0; i < 300; ++i) {
  const params = {
    angle: 90.001 + 89.998 * random(),
    h: 0.2 + 0.8 * random(),
    phi: 360 * random() - 180,
    psi: 360 * random() - 180
  };
  const rows = verify(params);
  if (i % 10 === 0) {
    const phi = params.phi + (params.phi > 0 ? -180 : 180);
    const reversed = verify({...params, phi}, rows.length);
    for (const p of rows) {
      assert.ok(reversed.some(q => q.type === p.type &&
        Math.hypot(q.x + p.x, q.y - p.y, q.dist - p.dist) < 1e-9));
    }
  }
}
for (const angle of [90, 180, NaN]) {
  assert.throws(() => solve({...example, angle}), RangeError);
}
assert.throws(() => solve({...example, h: 0}), RangeError);
console.log("Checked", checked, "configurations. Largest Cartesian gradient norm", worst);
