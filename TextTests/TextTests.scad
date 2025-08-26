function to_upper(text) = chr([for (c=text) (ord(c)>=97 && ord(c)<=122 ? ord(c)-32 : ord(c))]);

module text_test(font, size, height) {
    text = to_upper(str(font," ",size," HT ",height));
    linear_extrude(height=height)
        text(text, font=font, size=size, halign="center");
}

union() {
    cube([120,55,2],true);
    echo(to_upper("hello"));
    translate([0,-8,1]) {
        translate([0, 28, 0]) text_test("DejaVu Sans:style=Bold", 3, .2);
        translate([0, 22, 0]) text_test("DejaVu Sans:style=Bold", 3.5, .3);
        translate([0, 16, 0]) text_test("DejaVu Sans Mono:style=Bold", 4, .4);
        translate([0, 8, 0]) text_test("Liberation Sans", 4.5, .6);
        translate([0, 0, 0]) text_test("Liberation Mono", 5, .8);
        translate([0,-8, 0]) text_test("Liberation Sans", 5.5, 1);
        translate([0,-16, 0]) text_test("Liberation Sans", 6, 1.2);
    }
}