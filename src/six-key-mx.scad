// SPDX-License-Identifier: CC-BY-4.0
// Six-key MX fidget keychain v2 | Dimensions in mm. The frame prints keys down.
part = "assembly"; // [assembly,frame,cover,coupon]
pitch = 19.05;
opening = 14.0;
plate = 1.50;
body = 63;
corner = 5;
wall = 2.25;
depth = 9.6; // from switch seating plane to inner face of cover
floor_thickness = 2.55;
rib_width = 1.8;
rib_height = 1.2;
ring_bore = 5;
ring_radius = 6.75;
ring_height = 5.4;
ring_offset = 35;
snap_bite = 0.15;
snap_gap = 0.30;
beam = 1.25;
snap_width = 3.6;
// Per-side guide clearance. Increase if the cover binds.
guide_gap = 0.10; // [0.05:0.05:0.30]
// Nominal lift before the latch ramp contacts its pocket.
lift_gap = 0.05; // [0:0.05:0.30]
explode = 0;
/* [Hidden] */
$fn=80;
e=0.02;
height=body-pitch;
a=body/2-wall;
short_a=height/2-wall;
peak=5.45;
assert(ring_radius-ring_bore/2>=4.15 && floor_thickness>=2.4);
assert(pitch-opening-rib_width>=2.6 && depth-peak-1.05>plate);
module outline(w,h,r,inset=0){
 hull() for(x=[-1,1],y=[-1,1])
 translate([x*(w/2-r),y*(h/2-r)]) circle(r=r-inset);
}
// Multi-facet edge roll, with a 45 degree bed-side lead.
module skin(h,b,t){
 for(pair=[[0,b,b,0],[b,0,h-t,0],[h-t,0,h-t*.32,t*.32],[h-t*.32,t*.32,h,t]])
 hull() for(j=[0,2]) translate([0,0,pair[j]-(j==2?.005:0)])
 linear_extrude(.005) offset(delta=-pair[j+1]) children();
}
module cut(x,y,d){
 translate([x-d/2,y-d/2,-e]) cube([d,d,plate+2*e]);
}
module grid(n,hs){
 w=body; h=n==2?height:24;
 difference(){
  skin(plate,.45,.25) outline(w,h,corner);
  for(i=[-1:1],j=[-(n-1)/2:(n-1)/2]) cut(i*pitch,j*pitch,hs[i+1]);
 }
 for(s=[-1,1]){
  translate([s*pitch/2-rib_width/2,-h/2+wall-.1,plate-e])
    cube([rib_width,h-2*wall+.2,rib_height+e]);
  if(n==2 && s==1) rotate(90) translate([-rib_width/2,-a-.1,plate-e])
    cube([rib_width,2*a+.2,rib_height+e]);
 }
}
module ring(){
 translate([-ring_offset,-ring_offset+pitch/2,0]) difference(){
  skin(ring_height,.65,.75) hull(){
   circle(r=ring_radius);
   translate([ring_offset-23,ring_offset-23]) circle(r=8);
  }
  r=ring_bore/2;
  translate([0,0,-e]) cylinder(h=ring_height+2*e,r=r);
  translate([0,0,-e]) cylinder(h=.37,r1=r+.37,r2=r);
  translate([0,0,ring_height-.35]) cylinder(h=.37,r1=r,r2=r+.37);
 }
}
module stations(){
 for(s=[0,180],x=[-pitch/2,pitch/2]) rotate(s) translate([x,short_a,0]) children();
}
// Profile coordinates are radial distance from cavity wall and height above lid.
module strip(w,p){
 multmatrix([[0,0,1,0],[1,0,0,0],[0,1,0,0],[0,0,0,1]])
 linear_extrude(w,center=true) polygon(p);
}
module frame(){
 difference(){
  union(){
   grid(2,[opening,opening,opening]);
   difference(){
    translate([0,0,plate-.4]) skin(depth-plate+.4,.1,.3) outline(body,height,corner);
    linear_extrude(depth+1) outline(body,height,corner,wall);
   }
   difference(){
    ring();
    translate([0,0,plate]) linear_extrude(depth+e) outline(body,height,corner,wall);
   }
  }
  cut(-pitch,-pitch/2,opening);

  stations() translate([0,0,depth]) mirror([0,0,1])
    strip(snap_width+.8,[[-1,peak-1.85],[.55,peak-.3],[.55,peak+.28],[-.25,peak+1.15],[-1,peak+1.15]]);
  // Shallow fingernail seat at the seam, outside the sealed wall.
  rotate(180) translate([0,height/2,depth]) strip(11,[[1,-1],[0,-.9],[-.85,0],[-.85,1],[1,1]]);
 }
}
// Short rails register the cover independently of the flexible hooks.
module guide(length){
 g=-guide_gap;
 strip(length,[[-1.55,-e],[g,-e],[g,1.05],[g-.45,1.5],[-1.25,1.5],[-1.55,1.2]]);
}
module cover(){
 skin(floor_thickness,.65,.3) outline(body,height,corner);
 translate([0,0,floor_thickness]){
  // Match the 45 degree pocket ramp at peak - 0.85 above the lid.
  seat=peak-.85+lift_gap;
  stations(){
   g=-snap_gap; b=g-beam;
   strip(snap_width,[[b-.55,-e],[g,-e],[g,seat+g],[snap_bite,seat+snap_bite],
    [snap_bite,peak+.1],[g-.18,peak+1],[b+.22,peak+1],[b,peak+.78],[b,.55]]);
  }
  for(s=[90,270]) rotate(s) translate([0,a,0]) guide(12);
  for(s=[0,180],x=[-pitch,pitch]) rotate(s) translate([x,short_a,0]) guide(6);
 }
}
module coupon(){
 grid(1,[14,14.2,14.4]);
 for(i=[-1:1],k=[0:i+1]) translate([pitch*i+(k-(i+1)/2)*2,9.3,plate-e]) cylinder(h=.5,r=.64);
}
if(part=="frame") frame();
if(part=="cover") cover();
if(part=="coupon") coupon();
if(part=="assembly"){
 color("LightPink") translate([0,0,depth+floor_thickness+explode]) rotate([180,0,0]) frame();
 color("LightPink") cover();
 for(i=[-1:1],j=[-.5,.5]) translate([i*pitch,j*pitch,depth+floor_thickness+explode]){
  color("DimGray") translate([-6.9,-6.9,-4]) cube([13.8,13.8,9]);
  color(j<0?"Pink":"Ivory") hull() for(t=[[2,18.2],[10,15],[10.6,13.8]])
    translate([0,0,t[0]]) linear_extrude(.1) outline(t[1],t[1],2);
 }
}
