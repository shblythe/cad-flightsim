function to_upper(text) = chr([for (c=text) (ord(c)>=97 && ord(c)<=122 ? ord(c)-32 : ord(c))]);

module text_test(font, size, height) {
    text = to_upper(str(font," ",size," HT ",height));
    linear_extrude(height=height)
        text(text, font=font, size=size, halign="center");
}

union() {
    cube([120,36,.6],true);
    echo(to_upper("hello"));
    translate([0,-18,.495]) {
        translate([0, 30, 0]) text_test("Liberation Mono", 3, 0.2);
        translate([0, 25, 0]) text_test("Liberation Mono", 3.5, 0.2);
        translate([0, 19, 0]) text_test("Liberation Mono", 4, 0.2);
        translate([0, 14, 0]) text_test("Liberation Mono:style=Bold", 3, 0.2);
        translate([0, 9, 0]) text_test("Liberation Mono:style=Bold", 3.5, 0.2);
        translate([0, 3, 0]) text_test("Liberation Mono:style=Bold", 4, 0.2);
    }
}