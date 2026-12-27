'use strict';

// In the rotating frame the dimensionless acceleration at rest is
// (x + F, y) - sum m_i (q - q_i) / r_i^3. Only the test body feels F.
function acceleration(mu, force, x, y) {
  const u = x + mu, v = u - 1;
  const A = (1 - mu) / Math.pow(u*u + y*y, 1.5);
  const B = mu / Math.pow(v*v + y*y, 1.5);
  return [x + force - A*u - B*v, y * (1 - A - B)];
}

// The function is strictly increasing on the open bracket. Endpoints may
// be singular, so the stopping rule never evaluates a bracket endpoint.
function bisect(fn, lo, hi) {
  for (let i = 0; i < 72; i++) {
    const x = (lo + hi) / 2;
    if (x === lo || x === hi) break;
    const f = fn(x);
    if (f === 0) return x;
    if (f > 0) hi = x;
    else lo = x;
  }
  return (lo + hi) / 2;
}

function thresholds(mu) {
  // On each exterior ray the transverse derivative changes sign just once.
  const transverse = x => 1 - (1 - mu) / Math.abs(x + mu)**3 - mu / Math.abs(x + mu - 1)**3;
  const x3 = bisect(x => -transverse(x), -4, -mu);
  const x2 = bisect(transverse, 1 - mu, 4);
  return {
    x2, x3,
    left: -acceleration(mu, 0, x2, 0)[0],
    right: -acceleration(mu, 0, x3, 0)[0]
  };
}

function solve(mu, percent) {
  if (!(mu >= .02 && mu <= .5 && percent >= -125 && percent <= 125))
    throw new RangeError('Outside the display range');
  const limits = thresholds(mu);
  const force = Math.abs(percent) / 100 * (percent < 0 ? limits.left : limits.right);
  const merged = percent === -100 ? 2 : percent === 100 ? 3 : 0;
  const ax = x => acceleration(mu, force, x, 0)[0];
  // Between singularities the axial derivative is 1 + 2 sum(m_i/r_i^3).
  const points = [
    {id:1, x:bisect(ax, -mu, 1 - mu), y:0},
    {id:2, x:merged === 2 ? limits.x2 : bisect(ax, 1 - mu, 4), y:0},
    {id:3, x:merged === 3 ? limits.x3 : bisect(ax, -4, -mu), y:0}
  ];
  // For y != 0, the weights m_i/r_i^3 sum to one. Horizontal balance
  // makes those weights 1-mu+F and mu-F. The radius sum is >1 and
  // the difference is strictly monotone until a weight vanishes.
  if (Math.abs(percent) < 100) {
    const ra = Math.cbrt((1 - mu) / (1 - mu + force));
    const rb = Math.cbrt(mu / (mu - force));
    const x = .5 * (1 + (ra - rb) * (ra + rb)) - mu;
    const y = .5 * Math.sqrt(((ra + rb)**2 - 1) * (1 - (ra - rb)**2));
    points.push({id:4, x, y}, {id:5, x, y:-y});
  }
  for (const p of points) {
    p.residual = Math.hypot(...acceleration(mu, force, p.x, p.y));
  }
  return {mu, force, percent, limits, points, merged};
}

if (typeof module !== 'undefined' && module.exports) module.exports = {solve, thresholds, acceleration};
if (typeof document !== 'undefined') {
  const $ = id => document.getElementById(id);
  const canvas = $('binary'), ctx = canvas.getContext('2d');
  const mint = '#48e3c1', amber = '#ffac65', white = '#f3f7fc';
  const mono = 'Consolas, "SFMono-Regular", monospace';
  const labels = ['','L₁','L₂','L₃','L₄','L₅'];
  const mass = $('mass'), push = $('force');
  let model, selected = 4, hit = [], playing = false, raf = 0, started = 0;

  function number(n, places=5) {
    return (Math.abs(n) < .5 * 10**-places ? 0 : n).toFixed(places).replace('-', '−');
  }
  const pct = x => Number((100*x).toFixed(1)) + '%';
  const put = (id,text) => { if ($(id).textContent !== text) $(id).textContent = text; };

  function update() {
    model = solve(Number(mass.value)/100, Number(push.value));
    const {points, percent, mu, force, merged} = model;
    if (selected > points.length) selected = percent > 0 ? 3 : 2;
    put('massOut', pct(mu));
    put('forceOut', number(force));
    mass.style.setProperty('--v', ((mu - .02) / .48 * 100) + '%');
    push.style.setProperty('--start', Math.min(50, 50 + .4 * percent) + '%');
    push.style.setProperty('--stop', Math.max(50, 50 + .4 * percent) + '%');
    mass.setAttribute('aria-valuetext', pct(mu));
    push.setAttribute('aria-valuetext', number(force) + (force === 0 ? '' : ', ' + Math.abs(percent) + ' percent of the merger force'));
    put('primary', 'A · ' + pct(1-mu));
    put('secondary', 'B · ' + pct(mu));
    put('arrow', (force < 0 ? '← ' : '') + 'F = ' + (force === 0 ? '0' : number(force)) + (force > 0 ? ' →' : ''));
    put('frameCount', points.length + ' points');
    put('count', String(points.length));
    document.querySelectorAll('[data-force]').forEach(b => b.setAttribute('aria-pressed', String(+b.dataset.force === percent)));
    const list = $('pairlist');
    list.dataset.size = points.length;
    for (const p of points) {
      const item = $('pt' + p.id);
      item.hidden = false;
      item.setAttribute('aria-pressed', String(selected === p.id));
      item.querySelector('b').textContent = labels[p.id] + (p.id === merged ? ' · merger' : '');
      item.querySelector('.x').textContent = number(p.x);
      item.querySelector('.y').textContent = number(p.y);
    }
    for (let j = points.length + 1; j <= 5; j++) $('pt' + j).hidden = true;
    const point = points[selected-1];
    let title = labels[selected], description;
    if (merged) {
      title = 'Three points meet at ' + labels[merged];
      description = 'The two off-axis points coincide with ' + labels[merged] + '. There are three distinct positions at this force. The merged position has a singular force derivative.';
    } else if (points.length === 3) {
      title = 'Three points remain';
      description = 'The force is past the merger. All three positions lie on the horizontal axis. Reduce the push to recover the other two.';
    } else if (selected >= 4) {
      title += force ? ' · Off-axis point' : ' · Triangular point';
      description = force ? 'The two off-axis positions mirror each other. Increasing this push brings both toward ' + labels[force < 0 ? 2 : 3] + '.' : 'The distances to A and B are both exactly one. These three positions form an equilateral triangle.';
    } else {
      title += ' · On the axis';
      description = ['','Between the masses, the horizontal acceleration crosses zero exactly once.',
        'Beyond B, the pull of both masses balances the outward effect of rotation.',
        'Beyond A, the pull of both masses balances the outward effect of rotation.'][selected];
      if (force) description = 'This is the only balance point ' + ['','between A and B','to the right of B','to the left of A'][selected] + '. Changing the push moves it along the axis.';
    }
    put('inspect',title);
    put('explain',description);
    put('status',labels[selected] + '  ·  Distance to A ' + number(Math.hypot(point.x + mu,point.y)) +
      '  ·  Distance to B ' + number(Math.hypot(point.x - 1 + mu,point.y)) +
      '  ·  Residual ' + (point.residual ? point.residual.toExponential(1) : '0'));
    draw();
  }

  function path(c, x1,y1,x2,y2) {
    c.moveTo(x1,y1); c.lineTo(x2,y2);
  }

  function potential(m,x,y) {
    const a = x + m.mu, b = a - 1;
    return .5*(x*x + y*y) + (1-m.mu)/Math.sqrt(a*a+y*y) +
      m.mu/Math.sqrt(b*b+y*y) + m.force*x;
  }

  // Sample the field only for the visual contour layer. The equilibrium
  // coordinates are computed independently above.
  function isolines(c,m,w,h,cx,cy,scale) {
    const step = playing ? 6 : 3, cols=Math.ceil(w/step)+1, rows=Math.ceil(h/step)+1;
    const vals = new Float64Array(cols*rows);
    let base = Infinity;
    for (let j=0;j<rows;j++) for(let i=0;i<cols;i++) {
      const v = potential(m,(i*step-cx)/scale,(cy-j*step)/scale);
      vals[j*cols+i]=Math.min(v,1e5);
      if (v < base) base = v;
    }
    const picked = m.points[selected-1];
    const levels = [.018,.052,.105,.175,.265,.375,.51,.68,.89,1.15,1.48,1.9,2.5,3.4,4.7,6.5].map(x=>base+x);
    levels.push(potential(m,picked.x,picked.y));
    for (let idx=0;idx<levels.length;idx++) {
      const v=levels[idx], highlight=idx===levels.length-1;
      c.strokeStyle=highlight ? '#82c3d8' : '#335469';
      c.globalAlpha=highlight?.85:.68;
      c.lineWidth=highlight?1.5:1;
      c.beginPath();
      for (let j=0;j<rows-1;j++) for(let i=0;i<cols-1;i++) {
        const r=j*cols+i;
        const a=vals[r],b=vals[r+1],d=vals[r+cols],e=vals[r+cols+1];
        if ((a>=v)===(b>=v)&&(a>=v)===(d>=v)&&(a>=v)===(e>=v)) continue;
        const x=i*step,y=j*step;
        const edges=[];
        if ((a>=v)!==(b>=v)) edges.push([x+step*(v-a)/(b-a),y]);
        if ((b>=v)!==(e>=v)) edges.push([x+step,y+step*(v-b)/(e-b)]);
        if ((e>=v)!==(d>=v)) edges.push([x+step*(v-d)/(e-d),y+step]);
        if ((d>=v)!==(a>=v)) edges.push([x,y+step*(v-a)/(d-a)]);
        if (edges.length===4 && ((a+b+d+e>=4*v)!==(a>=v))) edges.push(edges.shift());
        for(let k=0;k<edges.length;k+=2) path(c,...edges[k],...edges[k+1]);
      }
      c.stroke();
    }
    c.globalAlpha=1;
  }

  function draw() {
    if (!model) return;
    const c=ctx, w=canvas.clientWidth, h=canvas.clientHeight;
    if(!w || !h) return;
    const ratio=Math.min(2,window.devicePixelRatio||1);
    const pixelW=Math.round(w*ratio), pixelH=Math.round(h*ratio);
    if(canvas.width!==pixelW || canvas.height!==pixelH) { canvas.width=pixelW; canvas.height=pixelH; }
    c.setTransform(pixelW/w,0,0,pixelH/h,0,0);
    const {mu,points,force,merged}=model;
    const maxY=Math.max(.94,...points.map(p=>Math.abs(p.y)));
    const left=points[2].x, right=points[1].x;
    const scale=Math.min((w-(w<500?60:96))/(right-left), (h-116)/(2*maxY));
    const cx=.5*(w-(right+left)*scale),cy=.5*h+4;
    const X=x=>cx+x*scale, Y=y=>cy-y*scale;
    const rA=Math.min(16,(.036+.038*Math.sqrt(1-mu))*scale);
    const rB=Math.min(14,(.031+.046*Math.sqrt(mu))*scale);
    c.fillStyle='#071520';
    c.fillRect(0,0,w,h);
    c.lineWidth=1;
    c.strokeStyle='#152938';
    const tick=scale<125?.5:.25;
    c.beginPath();
    for(let x=0;X(x)<w;x+=tick) path(c,X(x),0,X(x),h);
    for(let x=-tick;X(x)>0;x-=tick) path(c,X(x),0,X(x),h);
    for(let y=0;Y(y)>0;y+=tick) path(c,0,Y(y),w,Y(y));
    for(let y=-tick;Y(y)<h;y-=tick) path(c,0,Y(y),w,Y(y));
    c.stroke();
    if($('contours').checked) isolines(c,model,w,h,cx,cy,scale);

    c.strokeStyle='#385263'; c.lineWidth=1; c.beginPath();
    path(c,0,cy,w,cy);path(c,cx,0,cx,h);c.stroke();
    c.textAlign='center';c.textBaseline='middle';
    const text=(s,x,y,color,font)=>{
      c.font=font;c.strokeStyle='#071520';c.lineWidth=4;c.lineJoin='round';
      c.strokeText(s,x,y);c.fillStyle=color;c.fillText(s,x,y);
    };
    for (const value of [-1,-.5,.5,1]) {
      if (Y(value) > 33 && Y(value) < h-30)
        text(String(value).replace('-','−'),cx-17,Y(value),'#86a0b3','11px '+mono);
    }
    text('y',cx+11,18,'#9eb8ca','italic 14px Georgia');
    text('x',w-12,cy-12,'#9eb8ca','italic 14px Georgia');

    if ($('vectors').checked) {
      const gap=w>540?37:29;
      c.beginPath(); c.strokeStyle='#88a7bcaa'; c.lineWidth=1.05;
      for (let j=gap*.5;j<h;j+=gap) for(let i=gap*.5;i<w;i+=gap) {
        const [dx,dy]=acceleration(mu,force,(i-cx)/scale,(cy-j)/scale);
        const len=Math.hypot(dx,dy);
        if(!Number.isFinite(len)||len<1e-6) continue;
        const co=dx/len,si=-dy/len,sz=gap*.17;
        const u=i+sz*co,v=j+sz*si;
        path(c,i-sz*co,j-sz*si,u,v);
        for(const s of [-1,1]) path(c,u,v,u-3.4*co+s*2.3*si,v-3.4*si-s*2.3*co);
      }
      c.stroke();
    }
    const point=points[selected-1];
    if($('triangle').checked) {
      const px=X(point.x),py=Y(point.y);
      c.setLineDash([5,5]);c.lineWidth=1.45;
      for (const [x,color] of [[-mu,mint],[1-mu,amber]]) {
        c.strokeStyle=color;c.globalAlpha=.78;c.beginPath();
        path(c,X(x),cy,px,py); c.stroke();
      }
      if(point.y!==0) {
        c.strokeStyle='#b8c9d9';c.beginPath();
        path(c,X(-mu),cy,X(1-mu),cy); c.stroke();
      }
      c.setLineDash([]);c.globalAlpha=1;
    }

    function circle(x,y,r,fill,stroke,width=1) {
      c.beginPath(); c.arc(x,y,r,0,Math.PI*2);
      if(fill){c.fillStyle=fill;c.fill();}
      if(stroke){c.lineWidth=width;c.strokeStyle=stroke;c.stroke();}
    }
    function body(x,r,color,name) {
      const px=X(x);
      const glow=c.createRadialGradient(px,cy,r*.9,px,cy,r*3.5);
      glow.addColorStop(0,color+'48');glow.addColorStop(1,color+'00');
      circle(px,cy,r*3.5,glow);
      const grad=c.createRadialGradient(px-r*.39,cy-r*.42,0,px,cy,r);
      grad.addColorStop(0,'#f4fffa');grad.addColorStop(.38,color);
      grad.addColorStop(1,name==='A'?'#128573':'#be6223');
      circle(px,cy,r,grad,color,1);
      text(name,px,cy+r+14,color,'bold 13px '+mono);
    }
    body(-mu,rA,mint,'A');body(1-mu,rB,amber,'B');
    c.lineWidth=3.4;c.strokeStyle='#071520';c.beginPath();
    path(c,cx-5,cy,cx+5,cy);path(c,cx,cy-5,cx,cy+5);c.stroke();
    c.strokeStyle='#d6e3ec';c.lineWidth=1.2;c.stroke();
    hit=[];
    for(const p of points) {
      const x=X(p.x), y=Y(p.y), picked=p.id===selected, merge=p.id===merged;
      const color=merge?amber:picked?mint:white;
      const r=w<500?4:5;
      if (picked||merge) {
        circle(x,y,r+6,color+'24',color,1.3);
        if(merge) circle(x,y,r+10,null,color+'9c');
      }
      circle(x,y,r+1.2,'#071520',color,1.5);
      circle(x,y,r-1.4,color);
      const ty=y+(p.y<0?1:-1)*(merge?27:22);
      text(labels[p.id],x,ty,color,'600 16px "Segoe UI",Arial,sans-serif');
      hit.push({x,y,ty,id:p.id});
    }
    // A half-unit reference length avoids crowding tick labels on the axis.
    const bx=w-20,by=h-21,sz=scale*(w<480?.25:.5);
    c.beginPath();path(c,bx-sz,by,bx,by);
    path(c,bx-sz,by-3,bx-sz,by+3);path(c,bx,by-3,bx,by+3);
    c.strokeStyle='#a0b9c8';c.lineWidth=1.2;c.stroke();
    text(w<480?'0.25':'0.5',bx-sz*.5,by-10,'#b7cbd7','11px '+mono);
  }

  function nearest(event) {
    const r=canvas.getBoundingClientRect();
    const x=event.clientX-r.left, y=event.clientY-r.top;
    let distance=20, id=0;
    for(const pt of hit) {
      const d=Math.min(Math.hypot(x-pt.x,y-pt.y),Math.hypot(x-pt.x,y-pt.ty));
      if (d<distance) {id=pt.id;distance=d;}
    }
    return id;
  }
  function pick(id) {
    stop(); selected=id; update();
  }
  canvas.addEventListener('pointermove',e=>{canvas.style.cursor=nearest(e)?'pointer':'default';});
  canvas.addEventListener('click',e=>{const id=nearest(e);if(id)pick(id);});
  for (let id=1;id<=5;id++) {
    const item=document.createElement('button');
    item.className='pair'; item.id='pt'+id;
    item.innerHTML='<b></b><span class="coord"><small>x </small><span class="x"></span></span><span class="coord"><small>y </small><span class="y"></span></span>';
    item.addEventListener('click',()=>pick(id));
    $('pairlist').append(item);
  }
  function playLabel() {
    const button=$('sweep');
    button.setAttribute('aria-pressed',String(playing));
    button.querySelector('span').textContent=playing?'Pause sweep':'Sweep the force';
    $('playIcon').setAttribute('d',playing?'M6 5h4v14H6zM14 5h4v14h-4z':'M8 5v14l11-7z');
  }
  function stop() {
    if(!playing)return;
    playing=false;cancelAnimationFrame(raf);playLabel();
  }
  function tick(time) {
    if(!playing) return;
    const previous=Number(push.value);
    let p=Math.round(125*Math.sin((time-started)*Math.PI/11000));
    // Pause briefly on each exact threshold, making the merger visible.
    if (Math.abs(Math.abs(p)-100)<=5) p=100*Math.sign(p);
    if(previous!==p) {
      push.value=p;
      if(Math.abs(p)<100 && Math.abs(previous)>=100) selected=4;
      update();
    }
    raf=requestAnimationFrame(tick);
  }
  $('sweep').addEventListener('click',()=>{
    if (playing) {stop();draw();return;}
    playing=true;playLabel();
    started=performance.now()-Math.asin(Number(push.value)/125)*11000/Math.PI;
    raf=requestAnimationFrame(tick);
  });
  for(const slider of [mass,push]) slider.addEventListener('input',()=>{
    stop();
    if(slider===push&&Math.abs(push.value)<100&&Math.abs(model.percent)>=100) selected=4;
    update();
  });
  document.querySelectorAll('[data-force]').forEach(button=>button.addEventListener('click',()=>{
    stop();push.value=button.dataset.force;
    selected=Number(push.value)===0?4:Number(push.value)<0?2:3;
    update();
  }));
  for(const id of ['triangle','contours','vectors']) $(id).addEventListener('change',draw);
  $('restore').addEventListener('click',()=>{
    stop();mass.value=18;push.value=0;selected=4;
    $('triangle').checked=$('contours').checked=true;$('vectors').checked=false;
    update();
  });
  document.addEventListener('visibilitychange',()=>{if(document.hidden) stop();});
  if (typeof ResizeObserver!=='undefined') new ResizeObserver(draw).observe(canvas);
  else window.addEventListener('resize',draw);
  update();
}
