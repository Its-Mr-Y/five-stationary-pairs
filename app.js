'use strict';
const $ = id => document.getElementById(id);
const presets = {five:[120, .25, 0, 90], three:[179.9, 1, 90, 90], tilt:[111, .56, 28, -37]};
const fields = [
  ['angle','Periapsis angle',90.1,179.9,.1], ['ratio','Periapsis ratio',.04,1,.01],
  ['phi','Orbit 1 twist',-180,180,1], ['psi','Orbit 2 twist',-180,180,1]
];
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
  fields.forEach(([id],i)=>$(id).value=presets[name][i]);
  $('preset').value=name;
  selected=0;
  view.reset();
  update();
}
function update(){
  for (const [id,,min,max] of fields){
    const x=+$(id).value;
    $(id+'Out').value=id==='ratio'?x.toFixed(2):x+'°';
    $(id).style.setProperty('--v',100*(x-min)/(max-min)+'%');
  }
  params={angle:+$('angle').value,h:Math.sqrt(+$('ratio').value),phi:+$('phi').value,psi:+$('psi').value};
  geometry=Kepler.geometry(params);
  pairs=Kepler.solve(params);
  $('count').textContent=pairs.length;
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
    b.querySelector('b span').textContent=p.type;
    b.querySelector('.number').innerHTML=p.dist.toFixed(5)+'<small>units</small>';
    b.setAttribute('aria-label','Pair '+(i+1)+', '+p.type+', distance '+p.dist.toFixed(5));
  });
  choose(selected<pairs.length?selected:0);
}
function choose(i){
  selected=i;
  view.set(geometry,pairs,i);
  Array.from($('pairlist').children).forEach((b,j)=>b.setAttribute('aria-pressed',String(i===j)));
  const p=pairs[i];
  $('status').textContent=p?'Pair '+(i+1)+'   ·   X = '+p.x.toFixed(6)+'   ·   Y = '+p.y.toFixed(6)+'   ·   Residual '+p.residual.toExponential(1):
    'No pair resolved at this precision. Adjust the geometry.';
  if(mapping)drawMap();
}
$('preset').onchange=()=>apply($('preset').value);
$('restore').onclick=()=>{apply('five');$('planes').checked=false;$('lines').checked=true;view.setAll(true);view.setPlanes(false);spin(false);switchPlot(false)};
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
  $('o1').textContent=on?'F = 0':'Orbit 1';$('o2').textContent=on?'G = 0':'Orbit 2';
  $('tip').textContent=on?'Intersections mark stationary pairs':'Drag to rotate · Scroll to zoom';
  if(on){spin(false);drawMap()}else{view.set(geometry,pairs,selected)}
}
$('toMap').onclick=()=>switchPlot(true);$('toSpace').onclick=()=>switchPlot(false);
function stop(){
  if(!sweeping)return;
  sweeping=false;cancelAnimationFrame(phase);pressed('sweep',false);
  $('sweep').innerHTML=play+'Sweep the angle';
}
$('sweep').onclick=()=>{
  if(sweeping){stop();return}
  sweeping=true;pressed('sweep',true);$('preset').value='custom';
  $('sweep').innerHTML=pause+'Pause sweep';
  let ang=+$('angle').value,dir=ang>165?-1:1;
  lastFrame=0;
  function advance(t){
    if(!sweeping)return;
    if(!lastFrame)lastFrame=t;
    if(t-lastFrame>=48){
      ang+=Math.min(t-lastFrame,100)*.005*dir;lastFrame=t;
      if(ang>=179.9||ang<=90.1){ang=Math.max(90.1,Math.min(179.9,ang));dir*=-1}
      $('angle').value=ang;
      update();
    }
    phase=requestAnimationFrame(advance);
  }
  phase=requestAnimationFrame(advance);
};
$('export').onclick=()=>{
  const rows=['pair,angle_deg,periapsis_ratio,phi_deg,psi_deg,X,Y,distance,type,residual,orbit1_x,orbit1_y,orbit1_z,orbit2_x,orbit2_y,orbit2_z'];
  pairs.forEach((p,i)=>rows.push([i+1,params.angle,$('ratio').value,params.phi,params.psi,p.x,p.y,p.dist,p.type,p.residual,...geometry.r1(p.x),...geometry.r2(p.y)].join(',')));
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
$('map').onclick=e=>{
  const i=hits.findIndex(([x,y])=>Math.hypot(e.offsetX-x,e.offsetY-y)<17);
  if(i>=0)choose(i);
};
new ResizeObserver(()=>{if(mapping)drawMap()}).observe($('map'));
apply('five');
