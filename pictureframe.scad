//picture_width = 105;//[::float]
//picture_height = 148;//[::float]

picture_width = 152;
picture_height = 102;

picture_thickness = 3.5;//[::float]
picture_margin = 0.2;//[::float]

back_thickness = 2;

clip_height = 2;
clip_cutout = 2.5;

connection_width = picture_width+15;
connection_height = picture_height+15;

include <threads.scad>

module crystal(x, y){
    size=rands(5, 15, 1)[0];
    translate([x+rands(-2,2,1)[0], 0, y+rands(-2,2,1)[0]])
    rotate([45, 125.2644, 90])
    rotate([rands(-10,10,1)[0], rands(-10,10,1)[0], rands(-10,10,1)[0]])
    scale([size+rands(0,0.2,1)[0], size+rands(0,0.2,1)[0], size+rands(0,0.2,1)[0]])
    union(){
        difference(){
            cube([1, 1, 1], true);
            
            csize1=rands(0.4,0.7,1)[0];
            translate([rands(-0.1,0.1,1)[0],0.5,rands(-0.1,0.1,1)[0]])
            cube([csize1, rands(0.1,0.3,1)[0], csize1],true);
            
            csize2=rands(0.4,0.7,1)[0];
            translate([rands(-0.1,0.1,1)[0],-0.5,rands(-0.1,0.1,1)[0]])
            cube([csize2, rands(0.1,0.3,1)[0], csize2],true);
            
            csize3=rands(0.4,0.7,1)[0];
            translate([rands(-0.1,0.1,1)[0], rands(-0.1,0.1,1)[0], 0.5])
            cube([csize3, csize3, rands(0.1,0.3,1)[0]],true);
            
            csize4=rands(0.4,0.7,1)[0];
            translate([rands(-0.1,0.1,1)[0], rands(-0.1,0.1,1)[0], -0.5])
            cube([csize4, csize4, rands(0.1,0.3,1)[0]],true);
            
            csize5=rands(0.4,0.7,1)[0];
            translate([0.5, rands(-0.1,0.1,1)[0], rands(-0.1,0.1,1)[0]])
            cube([rands(0.1,0.3,1)[0], csize5, csize5],true);
            
            csize6=rands(0.4,0.7,1)[0];
            translate([-0.5, rands(-0.1,0.1,1)[0], rands(-0.1,0.1,1)[0]])
            cube([rands(0.1,0.3,1)[0], csize6, csize6],true);
        }
        
        for(i=[1:1:10]){
            px=round(rands(0,1,1)[0])-0.5;
            py=round(rands(0,1,1)[0])-0.5;
            pz=round(rands(0,1,1)[0])-0.5;
            cs=rands(0.1,0.3,1)[0];
            css=rands(cs+0.1,0.5,1)[0];
            c=ceil(rands(0,3,1)[0]);
            
            translate([c==1?px-css/2*sign(px):px, c==2?py-css/2*sign(py):py, c==3?pz-css/2*sign(pz):pz])
            cube([c==1?css:cs, c==2?css:cs, c==3?css:cs], true);
        }
    }
}
module hexagon(x, y){
    distance=sqrt(x*x+y*y/1.6);
                    min_d=30;
                    max_d=100;
                    min_s=1;
                    max_s=8;
                    size=min(max(0, (1-(distance-min_d)/(max_d-min_d)))*(max_s-min_s)+min_s, max_s);
                    
                    cylinder(10, size, size, true, $fn=6);
}

module triangle_array(){
    union(){
        radius=5;
        for(x=[-100-radius*sqrt(3)*4:radius*2:100+radius*sqrt(3)]){
            // sdfsf
            for(y=[-100-radius*sqrt(3):radius*2*sqrt(3):100+radius*sqrt(3)]){
                    // sdfsf
                    // children();
                    translate([x, 0, y])
                    rotate([90, 90, 0]){
                    hexagon(x, y);
                }
            }
        }
        
        for(x=[-100:radius*2:100]){
            // sdfsf
            for(y=[-100:radius*2*sqrt(3):100]){
                    // sdfsf
                    // children();
                    translate([x, 0, y])
                    rotate([90, 90, 0]){
                    hexagon(x, y);
                }
            }
        }
    }
}

module clip(height){
    color([0,1,0.5]) 
    difference(){
        ds=5;
        rad=1.25;
        dt=1.5;
        
        union(){
            translate([-ds, -ds, -height/2])
            cube([ds*2, ds*2, height]);
            
            translate([-ds, -ds+rad, 0])
            cylinder(height, rad, rad, true, $fn=64);
            translate([ ds, -ds+rad, 0])
            cylinder(height, rad, rad, true, $fn=64);
            translate([-ds,  ds-rad, 0])
            cylinder(height, rad, rad, true, $fn=64);
            translate([ ds,  ds-rad, 0])
            cylinder(height, rad, rad, true, $fn=64);
        }
        /*// M-Shape cutout
        translate([-ds+dt, -ds+dt, -height/2-0.5])
        cube([(ds-dt*2)/2, ds*2-dt, height+1]);  
      
        translate([ds/2, -ds+dt, -height/2-0.5])
        cube([(ds-dt*2)/2, ds*2-dt, height+1]);
        
        translate([-(ds-2*dt)/2, -ds, -height/2-0.5])
        cube([ds-2*dt, ds*2-dt, height+1]);*/
        
        // S-Shape cutout
        translate([-ds+dt, -ds+dt, -height/2-0.5])
        cube([ds-1.5*dt, ds*2-dt+1, height+1]);
        
        translate([0.5*dt, -ds-1, -height/2-0.5])
        cube([ds-1.5*dt, ds*2-dt+1, height+1]);
    }
}

module clip_cutaway(height){
    color([0,0.6,0.3]) 
    union(){
        ds=5;
        rad=1.25;
        offset=0.125;
        
        
        translate([-ds-offset, -ds, -height/2])
        cube([ds*2+offset*2, ds*2, height]);
        
        translate([-ds, -ds-offset, -height/2])
        cube([ds*2, ds*2+offset*2, height]);
        
        translate([-ds-rad-offset, ds-rad, -height/2])
        cube([ds*2+rad*2+offset*2, 100, height]);
        
        translate([-ds, -ds+rad, 0])
        cylinder(height, rad+offset, rad+offset, true, $fn=64);
        
        translate([ ds, -ds+rad, 0])
        cylinder(height, rad+offset, rad+offset, true, $fn=64);
        
        translate([-ds,  ds-rad, 0])
        cylinder(height, rad+offset, rad+offset, true, $fn=64);
        
        translate([ ds,  ds-rad, 0])
        cylinder(height, rad+offset, rad+offset, true, $fn=64);
    }
}

module cutaways_array(width, height){
    // top
    /*translate([0, 0, height/2])
    clip_cutaway(clip_cutout);*/
    
    /*
    // bottom
    translate([0, 0, -height/2])
    clip_cutaway(clip_cutout);
    
    // left
    translate([-width/2, 0, 0])
    rotate([0, 90, 0])
    clip_cutaway(clip_cutout);
    
    // right
    translate([width/2, 0, 0])
    rotate([0, 90, 0])
    clip_cutaway(clip_cutout);
    */
    
    // Screwholes
    // top right
    translate([width/2, -5, height/2])
    rotate([-90, 45, 0])
    ScrewHole_v2(10, 5+picture_thickness+back_thickness+1, [0, 0, 0], [0, 0, 0], 3, 45, 0.5);
    
    // top left
    translate([-width/2, -5, height/2])
    rotate([-90, 315, 0])
    ScrewHole_v2(10, 5+picture_thickness+back_thickness+1, [0, 0, 0], [0, 0, 0], 3, 45, 0.5);
    
    // bottom right
    translate([width/2, -5, -height/2])
    rotate([-90, 135, 0])
    ScrewHole_v2(10, 5+picture_thickness+back_thickness+1, [0, 0, 0], [0, 0, 0], 3, 45, 0.5);
    
    // bottom left
    translate([-width/2, -5, -height/2])
    rotate([-90, 225, 0])
    ScrewHole_v2(10, 5+picture_thickness+back_thickness+1, [0, 0, 0], [0, 0, 0], 3, 45, 0.5);
    
    // middle left
    translate([-width/2, -5, 0])
    rotate([-90, 270, 0])
    ScrewHole_v2(10, 5+picture_thickness+back_thickness+1, [0, 0, 0], [0, 0, 0], 3, 45, 0.5);
    
    // middle right
    translate([width/2, -5, 0])
    rotate([-90, 90, 0])
    ScrewHole_v2(10, 5+picture_thickness+back_thickness+1, [0, 0, 0], [0, 0, 0], 3, 45, 0.5);
    
    // bottom middle
    translate([0, -5, -height/2])
    rotate([-90, 180, 0])
    ScrewHole_v2(10, 5+picture_thickness+back_thickness+1, [0, 0, 0], [0, 0, 0], 3, 45, 0.5);
    
    // top middle
    //translate([0, -5, height/2])
    //rotate([-90, 0, 0])
    //ScrewHole_v2(10, 5+picture_thickness+back_thickness+1, [0, 0, 0], [0, 0, 0], 3, 45, 0.5);
}

module back_frame(width){
    ledge=5;
    color([0.5,0.3,0.1])
    
    union(){
    difference(){
        translate([-picture_width/2-width, 0, -picture_height/2-width])
        cube([picture_width+2*width, picture_thickness+back_thickness, picture_height+2*width]);
        
        // make space for the picture
        translate([-picture_width/2-picture_margin, -10, -picture_height/2-picture_margin])
        cube([picture_width+2*picture_margin, picture_thickness+10, picture_height+2*picture_margin]);
        
        // cutaways for clips
        cutaways_array(connection_width, connection_height);
        
        // remove the back to save material
        translate([-picture_width/2+ledge, picture_thickness-1, -picture_height/2+ledge])
        cube([picture_width-ledge*2, back_thickness+2, picture_height-ledge*2]);
        
        // teeth for hanging on a wall
        sx=30;
        sy=7.5;
        rotate([0, 0, 0])
        translate([-sx/2, -1, picture_height/2+width/2-sy/2])
        difference(){
            cube([sx, picture_thickness+back_thickness+2, sy]);
            
            // teeth
            stepsize=3;
            tsize=2;
            tthickness=2;
            translate([sx/2, 1+picture_thickness+back_thickness-tthickness, 0])
            for ( i = [stepsize : stepsize : sx/2] ){
                translate([i-stepsize/2, 10, sy])
                rotate([90, 90, 0])
                cylinder(20, tsize, tsize, true, $fn=3);
                
                translate([-i+stepsize/2, 10, sy])
                rotate([90, 90, 0])
                cylinder(20, tsize, tsize, true, $fn=3);
            }
        }
    }
    
    // back support
    translate([0, back_thickness/2+picture_thickness, 0])
    cube([ledge, back_thickness, picture_height], true);
    translate([0, back_thickness/2+picture_thickness, 0])
    cube([picture_width, back_thickness, ledge], true);
    }
}

module picture(){
    color([0,0.8,1]) 
    translate([-picture_width/2, 0, -picture_height/2])
    cube([picture_width, picture_thickness, picture_height]);
}

module front_frame(width, cover, thickness){
    color([0.8,0.6,0.4]) 
    difference(){
        union(){
            difference(){
                translate([-picture_width/2-width, -thickness, -picture_height/2-width])
                cube([picture_width+2*width, thickness, picture_height+2*width]);
                
                translate([-picture_width/2+cover, -thickness-0.5, -picture_height/2+cover])
                cube([picture_width-2*cover, thickness+1, picture_height-2*cover]);
            }
            
            /*for(x=[-picture_width/2-width:(picture_width+2*width)/18:picture_width/2+width]){
                for(y=[-picture_height/2-width:(picture_height+2*width)/24:picture_height/2+width]){
                    if(!(x>=-picture_width/2+cover && x<=picture_width/2-cover && y>=-picture_height/2+cover && y<=picture_height/2-cover)){
                        translate([0, -thickness, 0])
                        //hexagon(x, y);
                        crystal(x, y);
                    }
                }
            }*/
        }
        
        
        
        // cutaways for clips
        cutaways_array(connection_width, connection_height);
        
        translate([0, 100, 0])
        cube([3000, 200, 3000], true);
    }
}

module passepartout(width, thickness){
    union(){
        difference(){
            translate([-picture_width/2, 0, -picture_height/2])
            cube([picture_width, thickness, picture_height]);
            
            translate([-picture_width/2+width, -1, -picture_height/2+width])
            cube([picture_width-2*width, thickness+2, picture_height-2*width]);
        }
        /*difference(){
            translate([-picture_width/2, 0, -picture_height/2])
            cube([picture_width, thickness, picture_height]);
            
            triangle_array();
        }*/
    }
}

module screw(){
    difference(){
        //ScrewThread(10, 10, 3, 45, 0);
        ScrewThread(10, 5+picture_thickness+back_thickness, 3, 45, 0.5);
        // head
        translate([0, 0, 15-2])
        cube([1.5, 5, 10], true);
        
        translate([0, 5.0, 5])
        cube([20, 3, 20], true);
        
        translate([0, -5.0, 5])
        cube([20, 3, 20], true);
    }
}


//back_frame(15);
//cutaways_array(connection_width, connection_height);
//picture();
//front_frame(20, 3, 7);
//crystal(0, 0);
//passepartout(6, 3);
//triangle_array();
//screw();

module hammered_front(width, thickness, rad, overlap){
difference(){
   ireg=4;
   dist=6;
        front_frame(width, 3, thickness);
        for(x=[-picture_width/2-width:7:picture_width/2+width]){
            for(y=[-picture_height/2-width:7:picture_height/2+width]){
                translate([x+rands(-ireg, ireg,1)[0], -thickness-rad+overlap, y+rands(-ireg, ireg,1)[0]])
                rotate([rands(-60, 60,1)[0], rands(-60, 60,1)[0], rands(-60, 60,1)[0]])
                sphere(rad, $fn=96);
            }
        }
    }
}


module hex_front(){
    width=20;
    thickness=7.5;
    patternSize=10;
    rad = 1;
    length = patternSize*0.475;
   difference(){
        front_frame(width, 3, thickness);
        translate([patternSize/3, -thickness, 0])
        for(x=[-picture_width/2-width:patternSize:picture_width/2+width+patternSize]){
            for(y=[-picture_height/2-width:patternSize*sin(120)*2:picture_height/2+width+patternSize]){
            //length = patternSize*(0.25+rands(0, 0.25, 1)[0]);
                translate([x, 0, y])
                {
                    rotate([0, 60, 0])
                    {
                    translate([0, 0, length/2])
                    cylinder(length, rad, rad, true, $fn = 16);
                    rotate([0, 120, 0])
                    translate([0, 0, length/2])
                    cylinder(length, rad, rad, true, $fn = 16);
                    rotate([0, 240, 0])
                    translate([0, 0, length/2])
                    cylinder(length, rad, rad, true, $fn = 16);
                    }
                
                translate([cos(120)*patternSize, 0, sin(120)*patternSize])
                rotate([0, 0, 0])
                {
                    
                    translate([0, 0, length/2])
                    cylinder(length, rad, rad, true, $fn = 16);
                    rotate([0, 120, 0])
                    translate([0, 0, length/2])
                    cylinder(length, rad, rad, true, $fn = 16);
                    rotate([0, 240, 0])
                    translate([0, 0, length/2])
                    cylinder(length, rad, rad, true, $fn = 16);
                
                }
                }
            }
        }
    }
}

module hex_front2(){
    width=20;
    thickness=7.5;
    patternSize=10;
    rad = 1.25;
    length = patternSize*0.475;
   difference(){
        front_frame(width, 3, thickness);
        translate([patternSize/3, -thickness, 0])
        for(x=[-picture_width/2-width:patternSize*cos(30)*2:picture_width/2+width+patternSize]){
            for(y=[-picture_height/2-width:patternSize:picture_height/2+width+patternSize]){
            //length = patternSize*(0.25+rands(0, 0.25, 1)[0]);
                translate([x, 0, y])
                {
                    rotate([0, 0, 0])
                    {
                    translate([0, 0, length/2])
                    cylinder(length, rad, rad, true, $fn = 16);
                    rotate([0, 120, 0])
                    translate([0, 0, length/2])
                    cylinder(length, rad, rad, true, $fn = 16);
                    rotate([0, 240, 0])
                    translate([0, 0, length/2])
                    cylinder(length, rad, rad, true, $fn = 16);
                    }
                
                translate([cos(30)*patternSize, 0, sin(30)*patternSize])
                rotate([0, 0, 0])
                {
                    
                    translate([0, 0, length/2])
                    cylinder(length, rad, rad, true, $fn = 16);
                    rotate([0, 120, 0])
                    translate([0, 0, length/2])
                    cylinder(length, rad, rad, true, $fn = 16);
                    rotate([0, 240, 0])
                    translate([0, 0, length/2])
                    cylinder(length, rad, rad, true, $fn = 16);
                
                }
                }
            }
        }
    }
}

//hammered_front(20, 10, 12, 3);
hex_front2();
//front_frame(20, 3, 7);

/*difference(){
    union(){
        crystal(10, 0);
        crystal(-10, 0);
    }
    translate([0, 100, 0])
    cube([1000, 200, 1000], true);
}*/

//clip(clip_height);
/*translate([0, 0, -3])
clip_cutaway(clip_cutout);*/
/*difference(){
    //translate([-0.75, 0, -0.5])
    //cube([1.5, 0.8, 1]);
    
    translate([-0.75, -0.8, -0.5])
    cube([1.5, 0.8, 1]);
    
    
    clip_cutaway(clip_cutout);
}*/




// ScrewThread(outer_diam, height, pitch=0, tooth_angle=30, tolerance=0.4, tip_height=0, tooth_height=0, tip_min_fract=0)


/*
translate([30, 0, 0])
difference(){
    translate([0, 0, 5])
    cube([15, 15, 10], true);
    ScrewHole_v2(10, 10, [0, 0, 0], [0, 0, 0], 3, 45, 0.5);
}*/


// module ScrewHole(outer_diam, height, position=[0,0,0], rotation=[0,0,0], pitch=0, tooth_angle=30, tolerance=0.4, tooth_height=0)
/*translate([15, 0, 5])
ScrewHole(10, 10, [0, 0, -5], [0, 0, 0], 3, 45, 0.5)
cube([15, 15, 10], true);*/

//cutaways_array(picture_width+2, picture_height+2);