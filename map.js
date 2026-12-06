const canvas=document.getElementById('map'),ctx=canvas.getContext('2d');
function draw(config){
 const b=config.bounds,s=config.labelStyle||{}, layout=config.layout||{};
 const project=(x,y)=>[(x-b.west)/(b.east-b.west)*canvas.width,(b.north-y)/(b.north-b.south)*canvas.height];
 ctx.clearRect(0,0,canvas.width,canvas.height);
 if(config.tintOpacity>0){ctx.fillStyle=`rgba(35,15,55,${config.tintOpacity})`;ctx.fillRect(0,0,canvas.width,canvas.height);}
 const occupied=[], selected=[];
 function label(text,x,y,size,color,angle=0,kind='street'){
  const [px,py]=project(x,y), a=angle*Math.PI/180;
  ctx.font=`${kind==='district'?'700':'600'} ${size}px Arial`;
  const w=ctx.measureText(text).width+8,h=size+8;
  const rw=Math.abs(Math.cos(a))*w+Math.abs(Math.sin(a))*h,rh=Math.abs(Math.sin(a))*w+Math.abs(Math.cos(a))*h;
  const pad=kind==='postal'?(layout.postalPadding??12):5;
  const r={l:px-rw/2-pad,r:px+rw/2+pad,t:py-rh/2-pad,b:py+rh/2+pad};
  if(r.l<0||r.t<0||r.r>canvas.width||r.b>canvas.height||occupied.some(o=>r.l<o.r&&r.r>o.l&&r.t<o.b&&r.b>o.t))return false;
  occupied.push(r);
  ctx.save();ctx.translate(px,py);ctx.rotate(a);ctx.textAlign='center';ctx.textBaseline='middle';ctx.lineJoin='round';
  ctx.strokeStyle=s.outlineColor||'#100B18';ctx.lineWidth=kind==='postal'?3:4;ctx.strokeText(text,0,0);ctx.fillStyle=color;ctx.fillText(text,0,0);ctx.restore();return true;
 }
 config.districts.forEach(([n,x,y])=>label(n,x,y,s.districtSize||27,s.districtColor||'#F5EEFF',0,'district'));
 if(layout.showStreets!==false)config.streets.forEach(([n,x,y,a])=>label(n,x,y,s.streetSize||15,s.streetColor||'#FFFFFF',a));
 // Preserve original postal IDs and coordinates; display only well-spaced labels.
 const spacing=layout.minPostalSpacing??260;
 config.postals.forEach(([n,x,y])=>{
  if(selected.some(p=>Math.hypot(x-p[0],y-p[1])<spacing))return;
  if(label(n,x,y,s.postalSize||19,s.postalColor||'#E1B5FF',0,'postal'))selected.push([x,y]);
 });
 return selected.length;
}
try{draw(JSON.parse(decodeURIComponent(location.hash.slice(1))));}catch(e){console.error('ZD Atlanta Map:',e);}
