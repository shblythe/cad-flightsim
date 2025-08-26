$fa=1;
$fs=0.02;

// Remember for coordinates that this is a rear view!
rotary_switches=[[95,0]];
kcd6_switches=[[-50,15]];
kcd8_switches=[[50,15]];
toggle_switches=[[-60,-25],[-40,-25],[-20,-25],[0,-25],[20,-25],[40,-25],[60,-25]];
feature_offset=[-15,0,0];

module rotary_switch_subs()
{
    for (a=[0:len(rotary_switches)-1])
    {
        translate(rotary_switches[a])
        {
            cylinder(h=6,d=9.7,center=true);
            translate([0,12,1.5]) {
                cylinder(h=4,d=3.5,center=true);
            }
        }
    }
}

module rotary_switch_adds()
{
    for (a=[0:len(rotary_switches)-1])
    {
        translate(rotary_switches[a])
        {
            translate([0,0,1.8])
            cylinder(h=.75,d=15, center=true);
        }
    }
}

module rocker_switch_kcd6()
{
    cube([22,28.5,4],true);
}

module rocker_switch_kcd8()
{
    cube([22.2,29.5,4],true);
}

module toggle_switch()
{
    difference() {
        cylinder(h=4,d=12,center=true);
        translate([0,-6,0]) {
            cube([1.5,1.5,4],center=true);
        }
    }
}

difference() {
    union() {
        cube([205,100,3],true);
        translate(feature_offset) {
            //Rotary Switch
            rotary_switch_adds();
        }
    }
    
    translate(feature_offset) {
            
        //Rotary Switch
        rotary_switch_subs();

        //Twin Rocker Switch (KCD6)
        for (a=[0:len(kcd6_switches)-1])
        {
            translate(kcd6_switches[a])
            {
                rocker_switch_kcd6();
            }
        }
        
        //Twin Rocker Switch (KCD8)
        for (a=[0:len(kcd8_switches)-1])
        {
            translate(kcd8_switches[a])
            {
                rocker_switch_kcd8();
            }
        }
        
        //Toggle switches
        for (a=[0:len(toggle_switches)-1])
        {
            translate(toggle_switches[a])
            {
                toggle_switch();
            }
        }
    }
}


    
