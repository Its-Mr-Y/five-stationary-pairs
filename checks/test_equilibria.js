'use strict';
// Run with node checks/test_equilibria.js. No dependencies.
const assert=require('node:assert/strict');
const {solve}=require('../equilibria.js');
let cases=0, worst=0;
for(let mass=4; mass<=100; mass++) {
  const mu=mass/200, m=1-mu;
  for(let force=-125;force<=125;force++) {
    const s=solve(mu,force), p=s.points;
    assert.ok(s.limits.left > -m && s.limits.left < 0);
    assert.ok(s.limits.right > 0 && s.limits.right < mu);
    assert.ok(p[0].x > -mu && p[0].x < m && p[1].x > m && p[2].x < -mu);
    assert.equal(p.length,Math.abs(force)<100 ? 5 : 3);
    assert.equal(s.merged,force===-100 ? 2 : force===100 ? 3 : 0);
    for(const {id,x,y} of p) {
      const ra=Math.hypot(x+mu,y), rb=Math.hypot(x-m,y);
      // Reevaluate force and transverse derivative with a separate
      // normalization of the distances and mass fractions.
      const a=m/ra**3, b=mu/rb**3;
      const err=Math.hypot(x+s.force-a*(x+mu)-b*(x-m), y*(1-a-b));
      worst=Math.max(err,worst);
      assert.ok(ra>0 && rb>0 && err<1e-12);
      if(id===s.merged) assert.ok(Math.abs(1-a-b)<2e-14);
      if(id>3) assert.ok(Math.abs(1-a-b)<1e-12);
      if(id<=3) assert.equal(y,0);
    }
    if(p.length===5) {
      assert.equal(p[3].x,p[4].x);
      assert.ok(p[3].y>0 && p[4].y===-p[3].y);
    }
    if(force===0) {
      assert.equal(p[3].x,.5-mu);
      assert.equal(p[3].y,Math.sqrt(3)/2);
      if(mu===.5) assert.ok(p[0].x===0 && Math.abs(p[1].x+p[2].x)<1e-14);
    }
    cases++;
  }
}
console.log(cases,'slider settings passed. Largest independently evaluated acceleration residual',worst);
