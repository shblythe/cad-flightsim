function to_upper(text) = chr([for (c=text) (ord(c)>=97 && ord(c)<=122 ? ord(c)-32 : ord(c))]);

module text_test(font, size, height, spacing) {
    text = str("ERNBOH3LS ", spacing);
    linear_extrude(height=height)
        text(text, font=font, size=size, halign="center", spacing=spacing);
}

// It's not actually possible to do one print with different depths of recessed text
// on the same height panel.  So all heights will have to be the same.
height = 0.2;

difference() {
    cube([46,18,.8],true);
    mirror([0,0,1])
    translate([0,-9, -.405]) {
        translate([0, 14, 0]) text_test("Liberation Mono:style=Bold", 3, height, 0.92);
        translate([0, 8, 0]) text_test("Liberation Mono:style=Bold", 3.5, height, 0.94);
        translate([0, 2, 0]) text_test("Liberation Mono:style=Bold", 4, height, 0.96);
    }
}