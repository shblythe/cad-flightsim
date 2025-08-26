function to_upper(text) = chr([for (c=text) (ord(c)>=97 && ord(c)<=122 ? ord(c)-32 : ord(c))]);

module text_test(font, size, height) {
    text = to_upper(str(font," ",size," HT ",height));
    linear_extrude(height=height)
        text(text, font=font, size=size, halign="center");
}

union() {
    cube([120,55,.6],true);
    echo(to_upper("hello"));
    translate([0,-8,.3]) {
        translate([0, 28, 0]) text_test("DejaVu Sans", 3.5, .4);
        translate([0, 22, 0]) text_test("DejaVu Sans Mono", 4, .4);
        translate([0, 16, 0]) text_test("Overpass Mono:style=Bold", 4, .4);
        translate([0, 8, 0]) text_test("Overpass:style=Bold", 4.5, .4);
        translate([0, 0, 0]) text_test("Overpass Mono", 4.5, .4);
        translate([0,-8, 0]) text_test("Overpass", 5, .4);
        translate([0,-16, 0]) text_test("Overpass Mono",5.5, .4);
    }
}