'use strict';
const $ = id => document.getElementById(id);
const presets = {five:[120, .25, 0, 90], three:[179.9, 1, 90, 90], tilt:[111, .56, 28, -37]};
const fields = [
  ['angle','Periapsis angle',90.1,179.9,.1], ['ratio','Periapsis ratio',.04,1,'any'],
  ['phi','Orbit 1 twist',-180,180,1], ['psi','Orbit 2 twist',-180,180,1]
];
let guided=false,endpoint=false;
let params,geometry,pairs=[],selected=0,mapping=false,sweeping=false,phase=0,lastFrame=0,hits=[];
const view = new OrbitView($('space'), choose);
for(const [id,label,min,max,step] of fields){
  const row=document.createElement('div');
  row.className='range';
  row.innerHTML='<div class="row"><label for="'+id+'">'+label+'</label><output for="'+id+'" id="'+id+'Out"></output></div>'+
    '<input type="range" id="'+id+'" min="'+min+'" max="'+max+'" step="'+step+'">';
  $('controls').append(row);
  $(id).oninput=()=>{stop();$('preset').value='custom';update()};
}
function pressed(id,on){$(id).setAttribute('aria-pressed',String(on))}
function apply(name){
  stop();
  guided=name==='family'||name==='endpoint';
  endpoint=name==='endpoint';
  $('controls').hidden=guided;
  $('guided').hidden=!guided;
  $('preset').value=name;
  if(presets[name])fields.forEach(([id],i)=>$(id).value=presets[name][i]);
  if(name==='family')$('familyAngle').value=164.2;
  if(name==='custom' && params){
    [params.angle,params.ratio,params.phi,params.psi]
      .forEach((n,i)=>$(fields[i][0]).value=n);
  }
  selected=0;
  view.reset();
  update();
}
function guide(){
  const angle=params.angle;
  $('familyReadout').value=endpoint?'164.206831…°':angle+'°';
  $('familyAngle').style.setProperty('--v',100*(+$('familyAngle').value-120)/44.2+'%');
  $('familyAngle').parentElement.hidden=endpoint;
  $('milestones').hidden=endpoint;
  for(const el of $('milestones').children)
    el.setAttribute('aria-pressed',String(angle===+el.dataset.angle));
  $('guidedRatio').value=String(params.ratio);
  $('finding').textContent=endpoint?'One pair, multiplicity five':'Five separate positions';
  $('detail').textContent=endpoint?
    'At arccos(−5/(3√3)), all five solutions meet at X = √2/4, Y = 0 in this example. The displayed pair follows from the exact formula.':
    'The ratio adjusts with the angle. Watch the Y positions draw together as the five lines begin to overlap in 3D.';
  $('compare').textContent=endpoint?'← Back to 164.2°':'Compare at 164.20683…° →';
}
function update(){
  if(guided){
    if(endpoint){
      ({params,pairs}=Family.endpoint());
    }else{
      params=Family.at(+$('familyAngle').value);
      pairs=Kepler.solve(params,{hessianTolerance:1e-10}).sort((p,q)=>p.y-q.y);
    }
    guide();
  }else{
    for(const [id,,min,max] of fields){
      const x=+$(id).value;
      $(id+'Out').value=id==='ratio'?Number(x.toFixed(12)).toString():x+'°';
      $(id).style.setProperty('--v',100*(x-min)/(max-min)+'%');
    }
    const ratio=+$('ratio').value;
    params={angle:+$('angle').value,h:Math.sqrt(ratio),ratio,phi:+$('phi').value,psi:+$('psi').value};
    pairs=Kepler.solve(params,{hessianTolerance:1e-10});
  }
  geometry=Kepler.geometry(params);
  $('toMap').textContent=guided?'Pair map':'Root plot';
  $('paper').href=guided?'pdf/extension.pdf':'pdf/parabolic-orbits.pdf';
  $('paper').querySelector('span').textContent=guided?'Read the extended proof':'Read the proof';
  $('summary').textContent=endpoint?'At the exact endpoint of this construction, the five pairs merge.':
    guided && pairs.length===5?'At '+params.angle+'°, five distinct lines meet both orbits at right angles.':
    'Where is the line between two parabolic orbits perpendicular to both paths?';
  $('count').textContent=pairs.length;
  $('separation').hidden=!guided;
  if(!sweeping)$('sweep').innerHTML=play+(guided?'Sweep 120° to 164.2°':'Sweep the angle');
  panelLabels();
  const list=$('pairlist');
  if(list.children.length!==pairs.length){
    list.replaceChildren(...pairs.map((p,i)=>{
      const b=document.createElement('button'); b.className='pair'; b.onclick=()=>choose(i);
      b.innerHTML='<b><i>'+(i+1)+'</i><span></span></b><span class="number"></span>';
      return b;
    }));
  }
  pairs.forEach((p,i)=>{
    const b=list.children[i];
    const label=endpoint?'Multiplicity 5':p.type;
    b.querySelector('b span').textContent=label;
    b.querySelector('.number').innerHTML=guided?'<small>Y</small> '+fmt(p.y,6):p.dist.toFixed(5)+'<small>units</small>';
    b.setAttribute('aria-label','Pair '+(i+1)+', '+label+', Y '+p.y.toFixed(7)+', distance '+p.dist.toFixed(7));
  });
  if(guided)drawRuler();
  choose(selected<pairs.length?selected:0);
}
function fmt(value,digits){
  return value.toFixed(digits).replace(/^-0\.0+$/,Number(0).toFixed(digits)).replace('-','−');
}
function drawRuler(){
  const ruler=$('ruler');
  const ys=pairs.map(p=>p.y);
  const extent=Math.max(1e-12,...ys.map(Math.abs));
  const gap=ys.slice(1).reduce((best,y,i)=>Math.min(best,y-ys[i]),Infinity);
  $('spacing').textContent=endpoint?'Y = 0 · Exact point':isFinite(gap)?'Min. gap '+gap.toFixed(6):'';
  if(ruler.children.length!==pairs.length){
    ruler.replaceChildren(...pairs.map((p,i)=>{
      const b=document.createElement('button');
      b.innerHTML='<i>'+(i+1)+'</i><span></span>';
      b.onclick=()=>choose(i);
      return b;
    }));
  }
  pairs.forEach((p,i)=>{
    const b=ruler.children[i];
    b.style.left=(50+50*p.y/extent)+'%';
    b.querySelector('span').textContent=endpoint?'×5':p.y?fmt(p.y,5):'0';
    b.setAttribute('aria-label','Pair '+(i+1)+', Y '+p.y.toFixed(7));
  });
}
function choose(i){
  selected=i;
  view.set(geometry,pairs,i);
  for(const id of ['pairlist','ruler'])
    Array.from($(id).children).forEach((b,j)=>b.setAttribute('aria-pressed',String(i===j)));
  const p=pairs[i];
  $('status').textContent=p?'Pair '+(i+1)+'   ·   X = '+fmt(p.x,8)+'   ·   Y = '+fmt(p.y,8)
    +'   ·   Distance '+p.dist.toFixed(guided?14:7)+'   ·   Residual '+p.residual.toExponential(1):
    'No pair resolved at this precision. Adjust the geometry.';
  if(mapping)drawMap();
}
$('familyAngle').oninput=()=>{stop();update()};
for(const el of $('milestones').children)el.onclick=()=>{
  stop();$('familyAngle').value=el.dataset.angle;update();
};
$('compare').onclick=()=>apply(endpoint?'family':'endpoint');
$('preset').onchange=()=>apply($('preset').value);
$('restore').onclick=()=>{apply('family');$('planes').checked=false;$('lines').checked=true;view.setAll(true);view.setPlanes(false);spin(false);switchPlot(false)};
$('minus').onclick=()=>view.zoom(1/1.2);
$('plus').onclick=()=>view.zoom(1.2);
$('resetView').onclick=()=>{spin(false);view.reset()};
$('planes').onchange=e=>view.setPlanes(e.target.checked);
$('lines').onchange=e=>view.setAll(e.target.checked);
const play='<svg viewBox="0 0 24 24"><path d="M8 5v14l11-7z"/></svg>';
const pause='<svg viewBox="0 0 24 24"><path d="M6 5h4v14H6zM14 5h4v14h-4z"/></svg>';
function spin(on){
  view.setAuto(on);pressed('spin',on);
  $('spin').innerHTML=on?pause+'Pause':play+'Rotate';
}
$('spin').onclick=()=>spin($('spin').getAttribute('aria-pressed')!=='true');
function switchPlot(on){
  mapping=on;
  $('space').hidden=$('fly').hidden=$('camera').hidden=on;
  $('map').hidden=!on;pressed('toMap',on);pressed('toSpace',!on);
  panelLabels();
  if(on){spin(false);drawMap()}else{view.set(geometry,pairs,selected)}
}
function panelLabels(){
  $('o1').textContent=!mapping?'Orbit 1':guided?'Orbit 1 · X':'F = 0';
  $('o2').textContent=!mapping?'Orbit 2':guided?'Orbit 2 · Y':'G = 0';
  $('tip').textContent=!mapping?'Drag to rotate · Scroll to zoom':guided?'Select a point · Axes scaled independently':'Intersections mark stationary pairs';
}
$('toMap').onclick=()=>switchPlot(true);$('toSpace').onclick=()=>switchPlot(false);
function stop(){
  if(!sweeping)return;
  sweeping=false;cancelAnimationFrame(phase);pressed('sweep',false);
  $('sweep').innerHTML=play+(guided?'Sweep 120° to 164.2°':'Sweep the angle');
}
$('sweep').onclick=()=>{
  if(sweeping){stop();return}
  if(endpoint)apply('family');
  if(guided && +$('familyAngle').value>=164.2){$('familyAngle').value=120;update()}
  sweeping=true;pressed('sweep',true);
  if(!guided)$('preset').value='custom';
  $('sweep').innerHTML=pause+'Pause sweep';
  let ang=params.angle,dir=ang>165?-1:1;
  lastFrame=0;
  function advance(t){
    if(!sweeping)return;
    if(!lastFrame)lastFrame=t;
    if(t-lastFrame>=48){
      const dt=Math.min(t-lastFrame,100);lastFrame=t;
      if(guided){
        ang=Math.min(164.2,ang+dt*(ang<162?.005:.001));
        $('familyAngle').value=ang;
        update();
        if(ang===164.2){stop();return}
      }else{
        ang+=dt*.005*dir;
        if(ang>=179.9||ang<=90.1){ang=Math.max(90.1,Math.min(179.9,ang));dir*=-1}
        $('angle').value=ang;
        update();
      }
    }
    phase=requestAnimationFrame(advance);
  }
  phase=requestAnimationFrame(advance);
};
$('export').onclick=()=>{
  const rows=['pair,angle_deg,periapsis_ratio,phi_deg,psi_deg,X,Y,distance,type,residual,orbit1_x,orbit1_y,orbit1_z,orbit2_x,orbit2_y,orbit2_z,multiplicity,method'];
  pairs.forEach((p,i)=>rows.push([i+1,params.angle,params.ratio,params.phi,params.psi,p.x,p.y,p.dist,p.type,p.residual,...geometry.r1(p.x),...geometry.r2(p.y),p.multiplicity??(p.type==='degenerate'?'':1),endpoint?'analytic endpoint':'numerical'].join(',')));
  const link=document.createElement('a');link.href=URL.createObjectURL(new Blob([rows.join('\n')],{type:'text/csv'}));
  link.download='stationary-pairs.csv';link.click();setTimeout(()=>URL.revokeObjectURL(link.href),5000);
};
// Trace F=0 and G=0 with marching squares. The markers below are computed
// independently of the drawing grid, by the resultant solver.
function drawMap(){
  const el=$('map'), c=el.getContext('2d'), W=el.clientWidth, H=el.clientHeight;
  if(!W||!H)return;
  const scale=Math.min(3,devicePixelRatio||1);
  el.width=W*scale;el.height=H*scale;c.scale(scale,scale);
  if(guided){drawPairMap(c,W,H);return}
  const x0=49,y0=70,w=W-x0-30,h=H-y0-60;
  const xlim=Math.max(.55,...pairs.map(p=>1.28*Math.abs(p.x)));
  const ylim=Math.max(.65,...pairs.map(p=>1.28*Math.abs(p.y)));
  const xx=x=>x0+(.5+.5*x/xlim)*w, yy=y=>y0+(.5-.5*y/ylim)*h;
  c.font='12px Consolas, monospace';c.fillStyle='#a7bbca';c.lineWidth=1;
  for(let i=-2;i<=2;i++){
    const x=xx(i*xlim/2),y=yy(i*ylim/2);
    c.strokeStyle=i?'#1d3445':'#426074';c.beginPath();c.moveTo(x,y0);c.lineTo(x,y0+h);
    c.moveTo(x0,y);c.lineTo(x0+w,y);c.stroke();
    c.textAlign='center';c.fillText((i*xlim/2).toFixed(2),x,y0+h+19);
    c.textAlign='right';c.fillText((i*ylim/2).toFixed(2),x0-8,y+4);
  }
  c.fillText('Y',x0-10,y0-12);c.fillText('X',W-8,y0+h+4);
  const {u2,m1,m2}=geometry, k=params.h;
  const a=-u2[0], b=m1[1]*u2[1], d=m2[0]*k, g=-2*k*(m1[1]*m2[1]+m1[2]*m2[2]);
  const fun=[(x,y)=>x*(x*x+a*y*y+2*d*y+1-a*k*k)+b*(y*y-k*k)+g*y,
    (x,y)=>y*(y*y+a*x*x+2*b*x+k*k-a)+d*(x*x-1)+g*x];
  const nx=207,ny=143;
  fun.forEach((fn,idx)=>{
    const grid=new Float64Array((nx+1)*(ny+1));
    for(let j=0;j<=ny;j++)for(let i=0;i<=nx;i++)
      grid[j*(nx+1)+i]=fn(xlim*(2*i/nx-1),ylim*(1-2*j/ny));
    c.beginPath();c.lineWidth=2;c.strokeStyle=idx?'#ffac65':'#48e3c1';
    for(let j=0;j<ny;j++)for(let i=0;i<nx;i++){
      const q=j*(nx+1)+i,p=grid[q],r=grid[q+1],s=grid[q+nx+2],t=grid[q+nx+1];
      if((p>=0)===(r>=0)&&(r>=0)===(s>=0)&&(s>=0)===(t>=0))continue;
      const points=[];
      if((p>=0)!==(r>=0))points.push([p/(p-r),0]);
      if((r>=0)!==(s>=0))points.push([1,r/(r-s)]);
      if((s>=0)!==(t>=0))points.push([t/(t-s),1]);
      if((t>=0)!==(p>=0))points.push([0,p/(p-t)]);
      if(points.length===4&&p*s<r*t)points.unshift(points.pop());
      points.forEach(([u,v],k)=>c[k%2?'lineTo':'moveTo'](x0+w*(i+u)/nx,y0+h*(j+v)/ny));
    }
    c.stroke();
  });
  hits=pairs.map(p=>[xx(p.x),yy(p.y)]);
  c.textAlign='center';c.font='bold 12px Segoe UI, sans-serif';
  hits.forEach(([x,y],i)=>{
    c.fillStyle=i===selected?'#48e3c1':'#f1f9ff';c.strokeStyle='#071520';c.lineWidth=2;
    c.beginPath();c.arc(x,y,10,0,Math.PI*2);c.fill();c.stroke();
    c.fillStyle='#071520';c.fillText(String(i+1),x,y+4);
  });
}
// Show matched solutions directly. At 164.2 degrees the derivative contours
// coincide to screen precision. Separate axis scales reveal the coordinates.
function drawPairMap(c,W,H){
  const x0=W<420?77:93, y0=83, w=W-x0-38, h=H-y0-63;
  const xs=pairs.map(p=>p.x), ys=pairs.map(p=>p.y);
  const xmin=Math.min(...xs), xmax=Math.max(...xs);
  const center=(xmax+xmin)/2, spread=endpoint ? .0001 : (xmax-xmin)*.63;
  const extent=endpoint ? .016 : Math.max(...ys.map(Math.abs))*1.16;
  const px=y=>x0+w*(.5+.5*y/extent);
  const py=x=>y0+h*(.5-.5*(x-center)/spread);
  c.font=(W<460?'10':'12')+'px Consolas, monospace';c.fillStyle='#b5c8d7';
  for(let j=-2;j<=2;j++){
    const y=extent*j/2,x=center+spread*j/2;
    c.strokeStyle=j?'#213847':'#416074';c.lineWidth=1;
    c.beginPath();c.moveTo(px(y),y0);c.lineTo(px(y),y0+h);
    c.moveTo(x0,py(x));c.lineTo(x0+w,py(x));c.stroke();
    c.textAlign='right';c.fillText(fmt(x,spread<.001?7:5),x0-9,py(x)+4);
    c.textAlign='center';
    if(W>=410||j%2===0)c.fillText(fmt(y,extent<.1?4:3),px(y),y0+h+20);
  }
  c.fillStyle='#48e3c1';c.fillText('X',x0-13,y0-12);
  c.fillStyle='#ffac65';c.fillText('Y',x0+w+15,y0+h+4);
  hits=pairs.map(p=>[px(p.y),py(p.x)]);
  c.setLineDash([4,5]);
  hits.forEach(([x,y],i)=>{
    c.strokeStyle=i===selected?'#48e3c1':'#577780';
    c.beginPath();c.moveTo(x0,y);c.lineTo(x,y);c.stroke();
    c.strokeStyle=i===selected?'#ffac65':'#766456';
    c.beginPath();c.moveTo(x,y);c.lineTo(x,y0+h);c.stroke();
  });
  c.setLineDash([]);
  c.font='bold 13px Segoe UI, sans-serif';
  hits.forEach(([x,y],i)=>{
    const active=i===selected;
    c.fillStyle=active?'#fff':'#173749';
    c.strokeStyle=active?'#48e3c1':'#c1d5df';c.lineWidth=active?3:1.2;
    c.beginPath();c.arc(x,y,active?14:12,0,2*Math.PI);c.fill();c.stroke();
    c.fillStyle=active?'#071520':'#fff';c.fillText(''+(i+1),x,y+4);
    if(endpoint){c.fillStyle='#c2d6de';c.fillText('Multiplicity 5',x,y-25)}
  });
}
$('map').onclick=e=>{
  const i=hits.findIndex(([x,y])=>Math.hypot(e.offsetX-x,e.offsetY-y)<17);
  if(i>=0)choose(i);
};
new ResizeObserver(()=>{if(mapping)drawMap()}).observe($('map'));
const example=new URLSearchParams(location.search).get('example');
apply(['family','endpoint','five','three','tilt'].includes(example)?example:'family');
