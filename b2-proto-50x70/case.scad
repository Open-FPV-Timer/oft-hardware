// OFT build B2 on a 50 x 70 mm protoboard: a screw-closed case with a strap saddle built in.
//
// b1-proto-30x70's one-piece strap body, made 20 mm wider for the two-Node board. There are no
// slide-on bases: the strap saddle is part of the body.
//
// Printed parts:
//   body        open box with a strap saddle under its floor. The board sits on four tall
//               corner posts and is held by an M2 x 5 screw in each corner hole. It goes in
//               NODE SIDE UP: the two Nodes are under the lid, which is the face that looks at
//               the gate, and the Timer hangs below the board, towards the pole. Two openings:
//               the Ethernet jack, and one in the far end wall for a plug in the Timer's USB-C
//               port (the Nodes' need the board out). The underside is flat, with a groove
//               along it and one tunnel across it for a 20 mm strap: it stands on the ground
//               on the two flats and sits on a pole in the groove.
//               Print as exported (underside down), no supports: the groove's sides are at
//               45 degrees and the tunnel's roof is a 21 mm bridge.
//   lid         closes the box with four M3 screws: two into columns inside the Ethernet-end
//               corners and two into lugs on the far end, so nothing sticks out of the long
//               sides. The screw heads are sunk below the lid's top. Two lids, one body:
//               lid_style = "countersunk" is a 3 mm plate with a cone at each hole;
//               lid_style = "cap" is a 4.8 mm lid, hollow underneath, with a pocket at each
//               hole for a socket cap head. A tab fills the wall above the Ethernet jack.
//               Print as exported (outer face down), no supports.
//
// Coordinates: x along the board (0 at the protoboard's A end, where the Timer overhangs and
// the Ethernet jack is; board_l at the X end), y across (0 = the row 1 edge), z from the
// underside of the floor towards the lid. The saddle is below z = 0.

part = "assembly"; // [assembly, body, lid, check]
lid_style = "countersunk"; // [countersunk, cap]  which M3 screw heads the lid is for
pole = 0;          // diameter of a pole to show under the assembly; 0 for none
explode = 0;
show_lid = true;
check_n = 0;

/* [Board: measure these] */
board_l = 70;
board_w = 50;
board_t = 1.6;           // protoboard thickness
mh_inset = 2.0;          // corner mounting holes: centre to each edge. The B1 board's figure; the printed case lines up on the 50 x 70 board (2026-12-05)
mh_tap = 1.7;            // hole an M2 screw cuts its own thread into
node_room = 10;          // room on the Nodes' side of the board, under the lid. A Node's USB-C stands 7 off the board (measured on B1)
stack_h = 17;            // tallest part on the Timer's side of the board (the PoE module), as measured on the first build
timer_over = 15.2;       // Timer board past the A end of the protoboard (Waveshare's drawing)
jack_out = 2.9;          // Ethernet jack past the end of the Timer board
jack_w = 16;
jack_h = 13.5;
jack_z = 4;              // the jack's near face, off the protoboard's Timer-side face
jack_yc = 25;            // jack centre across the board: the Timer sits on the centre line
timer_gap = 2.5;         // protoboard top to the underside of the Timer board (its pin strips)

/* [Case] */
fit = 0.25;              // board to body, lid parts to body
head = 5;                // spare depth beyond stack_h on the Timer's side: the wires there, and the jack clears the floor at the Ethernet end
end_room = 1;            // the jack's face sits this far inside the end wall's outer face
wall = 2.0;              // also the floor
post_d = 4.6;
m3_tap = 2.7;            // hole an M3 screw cuts its own thread into
m3_free = 3.4;
lug_d = 7.6;             // lugs on the far end; wide enough to carry a sunk screw head
lug_off = 16;            // each lug's centre, off the centre line: clear of the USB opening between them
screw_hole = 10;         // depth of the lid screw holes in the body: an M3 x 12 through the 3 mm lid goes 9 in
usb_hole = [13, 8];      // opening in the far end wall for a plug in the Timer's USB-C port: width, height. The port is 22 mm inside, so the plug's whole body goes through
usb_off = 1.6;           // centre of that port, off the Timer board's component face
boss_d = 5.0;            // lid screw columns inside the Ethernet-end corners
csk = [6.4, 1.5];        // countersunk M3: cone diameter at the top (head is 6.0 at most), depth (90 degrees)
cap = [6.0, 3.2];        // socket cap M3: pocket diameter (head is 5.5), depth (head is 3.0)
seat_t = 1.6;            // plastic under a cap head
skin_t = 2.0;            // top skin of the hollow lid
// marks on the lid's outer face, for a multicolour print: each is cut mark_d deep, too
// shallow to print as a step, so the slicer sees separate faces to give another colour
lid_logo = true;         // the OFT mark; false puts lid_text there in plain letters
lid_text = "OFT";        // "" for none
text_h = 14;             // letter height
text_font = "Liberation Sans:style=Bold";
label = [26, 14];        // patch to write a Node's id on, along and across the lid: one over each Node; [0, 0] for none
label_off = 9;           // each patch's centre, off the centre line
label_r = 1.5;           // its corner radius
mark_gap = 7;            // between the lettering and the patch
mark_d = 0.001;          // depth of the marks

/* [Strap saddle] */
strap = [21, 4.2];       // tunnel for a 20 mm strap
groove = [16, 5];        // groove width at its mouth, depth. Sides at 45 degrees so it prints underside down; a pole rests on its two edges
web_t = 1.8;             // plastic between the strap tunnel and the groove

/* [Hidden] */
$fn = 72;
e = 0.01;
saddle_i = strap[1] + web_t + groove[1];                 // height of the saddle, under the floor
floor_t = wall;
timer_room = stack_h + head;         // depth below the board, where the Timer hangs
zbt = floor_t + timer_room;          // underside of the protoboard: its Timer side
T = zbt + board_t;                   // its upper face: the Node's side
ztop = T + node_room;                // top of the walls
jack_hi = zbt - jack_z;              // the jack, below the board: its face nearest the board
jack_lo = jack_hi - jack_h;
jack_over = timer_over + jack_out;   // jack face past the A end
xj = -jack_over;                     // the jack's face
xa = xj - end_room;                  // Ethernet end of the body
xb = board_l + fit + wall;           // far end
yo = fit + wall;                     // body outer face beyond the board edge
vent_z = 8.35;                       // underside of the vents, as on B1
cy = board_w / 2;
boss_x = xa + wall + 2.6;            // lid screw columns inside the Ethernet-end corners
boss_y = 1.5;
lid_t = lid_style == "cap" ? cap[1] + seat_t : 3.0;   // height of the lid
lug_xc = xb + 0.6;                   // lid screw lugs outside the far end
lug_ys = [cy - lug_off, cy + lug_off];
usb_zc = zbt - timer_gap - 1.6 - usb_off;   // centre of the Timer's USB-C port
lug_z = ztop - screw_hole - 1 - 4.6; // underside of a lug: only as long as its screw needs
holes = [for (x = [mh_inset, board_l - mh_inset], y = [mh_inset, board_w - mh_inset]) [x, y]];
timer_x1 = timer_over < 0 ? 0 : 63 - timer_over;   // far end of the Timer board

echo(str("CASE: ", xb - xa, " (", lug_xc + lug_d / 2 - xa, " over the lid lugs) x ", board_w + 2 * yo, " x ", saddle_i + ztop + lid_t, " with the ", lid_style, " lid, of which the saddle is ", saddle_i));

module box(a, b) { translate(a) cube([b[0] - a[0], b[1] - a[1], b[2] - a[2]]); }
// extrude a (y, z) outline along x
module along_x(x0, x1) { translate([x0, 0, 0]) rotate([90, 0, 90]) linear_extrude(x1 - x0) children(); }
// extrude an (x, z) outline along y
module along_y(y0, y1) { translate([0, y1, 0]) rotate([90, 0, 0]) linear_extrude(y1 - y0) children(); }
module both_sides() { children(); translate([0, board_w, 0]) mirror([0, 1, 0]) children(); }

// ---------------------------------------------------------------- body

// The case's outline across the board, up to height `top`.
module shell2d(top = ztop) { translate([-yo, 0]) square([board_w + 2 * yo, top]); }

// Lid screws: nothing sticks out of the long sides. Two columns stand inside the Ethernet-end
// corners, either side of the Timer's overhang, and two lugs are on the outside of the far
// end wall, either side of the USB opening.
module corner_boss() {
    // the y = 0 side; both_sides() makes the other
    hull() {
        translate([boss_x, boss_y, floor_t - e]) cylinder(d = boss_d, h = ztop - floor_t + e);
        box([xa + wall - e, -fit - e, floor_t - e], [boss_x, boss_y + boss_d / 2, ztop]);
        box([xa + wall - e, -fit - e, floor_t - e], [boss_x + boss_d / 2, boss_y, ztop]);
    }
}
module end_lug(y) {
    // sloped underneath so it prints without support
    hull() {
        translate([lug_xc, y, lug_z + 4.6]) cylinder(d = lug_d, h = ztop - lug_z - 4.6);
        box([xb - e, y - lug_d / 2, lug_z], [xb, y + lug_d / 2, ztop]);
    }
}
screws = [[boss_x, boss_y], [boss_x, board_w - boss_y], for (y = lug_ys) [lug_xc, y]];
module lid_cones() {
    for (p = screws)
        translate([p[0], p[1], ztop + lid_t - csk[1]]) {
            cylinder(d1 = m3_free, d2 = csk[0], h = csk[1]);
            translate([0, 0, csk[1] - e]) cylinder(d = csk[0], h = 1);
        }
}
module lid_screws(d, z0, h) { for (p = screws) translate([p[0], p[1], z0]) cylinder(d = d, h = h); }

// one corner post: a column under a mounting hole, joined to the side wall beside it
module post(p) {
    side = p[1] < cy ? -fit - e : board_w + fit + e;
    hull() {
        translate([p[0], p[1], floor_t - e]) cylinder(d = post_d, h = zbt - floor_t + e);
        box([p[0] - post_d / 2, min(side, p[1]), floor_t - e], [p[0] + post_d / 2, max(side, p[1]), zbt]);
    }
}

module body() {
    difference() {
        union() {
            difference() {
                union() {
                    along_x(xa, xb) shell2d();
                    for (y = lug_ys) end_lug(y);
                }
                along_x(xa + wall, board_l + fit) offset(delta = -wall) shell2d(ztop + 10);
            }
            saddle();
            for (p = holes) post(p);
            both_sides() corner_boss();
        }
        // the corner screws
        for (p = holes) translate([p[0], p[1], zbt - 7]) cylinder(d = mh_tap, h = 8);   // M2 x 5 through the board leaves 3.4 in the post
        // Ethernet jack: a slot open to the top, so the board drops in. The lid's tab closes
        // the part of it above the jack.
        box([xa - 1, jack_yc - jack_w / 2 - 0.4, jack_lo - 0.5], [xa + wall + 1, jack_yc + jack_w / 2 + 0.4, ztop + 1]);
        // vents in both long walls, level with the PoE module, which is low in the case
        for (y = [-yo - 1, board_w + fit - 1], i = [0 : 4])
            box([8 + i * 7, y, vent_z], [10 + i * 7, y + wall + 2, vent_z + 11]);
        // lid screw holes
        lid_screws(m3_tap, ztop - screw_hole, screw_hole + 1);
        // the Timer's USB-C port, through the far end wall between the two lugs
        if (usb_hole[0] > 0) box([xb - wall - 1, cy - usb_hole[0] / 2, usb_zc - usb_hole[1] / 2], [xb + 1, cy + usb_hole[0] / 2, usb_zc + usb_hole[1] / 2]);
    }
}

// The underside: a block as wide and long as the case, with a strap tunnel right under the
// floor and a groove along the bottom. The flats either side of the groove are what it
// stands on.
module saddle() {
    sx = (xa + xb) / 2 - strap[0] / 2;
    g = groove;
    difference() {
        box([xa, -yo, -saddle_i], [xb, board_w + yo, e]);
        along_x(xa - 1, xb + 1) polygon([[cy - g[0] / 2 - e, -saddle_i - e], [cy - g[0] / 2 + g[1], -saddle_i + g[1]],
                                         [cy + g[0] / 2 - g[1], -saddle_i + g[1]], [cy + g[0] / 2 + e, -saddle_i - e]]);
        box([sx, -yo - 1, -strap[1]], [sx + strap[0], board_w + yo + 1, 0]);
    }
}

// ---------------------------------------------------------------- lid

// The OFT mark, in the units of oft/site/logo.svg with y turned upwards: 176 wide from
// x = 10, capitals from y = 10 to 70. The O is a stopwatch: a ring with a gap, a crown on
// top, and a hand from the hub that stops level with the inside of the ring.
module logo2d() {
    difference() {
        translate([40, 40]) difference() { circle(r = 30, $fn = 96); circle(r = 18, $fn = 96); }
        translate([40, 40]) polygon([[0, 0], for (a = [8 : 8 : 72]) 50 * [cos(a), sin(a)]]);
    }
    translate([33, 69]) square([14, 10]);
    hull() { translate([40, 40]) circle(d = 8, $fn = 32); translate([56.9, 54.1]) circle(d = 8, $fn = 32); }
    translate([40, 40]) circle(r = 7, $fn = 48);
    translate([86, 10]) square([12, 60]); translate([86, 58]) square([40, 12]); translate([86, 34]) square([32, 12]);
    translate([136, 58]) square([50, 12]); translate([155, 10]) square([12, 60]);
}

// The lettering and the two write-on patches, as seen from above the lid: read with the
// Ethernet end on the left. Together they are centred between the lid's screws.
module lid_marks2d() {
    s = text_h / 60;                             // the mark's capitals are 60 units tall
    tw = lid_logo ? 176 * s : len(lid_text) * text_h * 0.86;   // 0.86: about what bold capitals take
    total = tw + (tw > 0 && label[0] > 0 ? mark_gap : 0) + label[0];
    x0 = (boss_x + lug_xc) / 2 - total / 2;
    if (lid_logo) translate([x0, cy]) scale(s) translate([-10, -40]) logo2d();
    else if (tw > 0) translate([x0 + tw / 2, cy]) text(lid_text, size = text_h, font = text_font, halign = "center", valign = "center");
    if (label[0] > 0) for (o = [-label_off, label_off]) translate([x0 + total - label[0] + label_r, cy + o - label[1] / 2 + label_r])
        offset(r = label_r) square([label[0] - 2 * label_r, label[1] - 2 * label_r]);
}

module lid() {
    jz = jack_hi + 0.4;              // the tab comes down to just above the jack
    difference() {
        union() {
            difference() {
                box([xa, -yo, ztop], [xb, board_w + yo, ztop + lid_t]);
                // the tall lid is hollow underneath, except round its screws
                if (lid_style == "cap") difference() {
                    box([xa + wall, -fit, ztop - e], [board_l + fit, board_w + fit, ztop + lid_t - skin_t]);
                    both_sides() translate([boss_x, boss_y, ztop - 1]) cylinder(d = cap[0] + 2 * wall, h = lid_t + 2);
                }
            }
            for (y = lug_ys) hull() {
                translate([lug_xc, y, ztop]) cylinder(d = lug_d, h = lid_t);
                box([xb - 1, y - lug_d / 2, ztop], [xb, y + lug_d / 2, ztop + lid_t]);
            }
            // ribs that locate the lid between the long walls
            // On the hollow lid they run up to the skin and out to the rim, or they would hang in
            // the hollow joined to nothing.
            both_sides() for (x = [22, 48]) {
                box([x, 0, ztop - 2], [x + 10, 1.2, ztop + (lid_style == "cap" ? lid_t - skin_t : 0) + e]);
                if (lid_style == "cap") box([x, -fit - e, ztop], [x + 10, 1.2, ztop + lid_t - skin_t + e]);
            }
            // wall above the Ethernet jack
            box([xa, jack_yc - jack_w / 2 - 0.4 + fit, jz], [xa + wall, jack_yc + jack_w / 2 + 0.4 - fit, ztop + e]);
        }
        lid_screws(m3_free, ztop - 1, lid_t + 2);
        // sink the heads
        if (lid_style == "cap") lid_screws(cap[0], ztop + lid_t - cap[1], cap[1] + 1);
        else lid_cones();
        translate([0, 0, ztop + lid_t - mark_d]) linear_extrude(1) lid_marks2d();
    }
}

// ---------------------------------------------------------------- what goes inside, for pictures and the interference check

pitch = 2.54;
col0 = (board_l - 23 * pitch) / 2;   // x of column A
row1 = (board_w - 17 * pitch) / 2;   // y of row 1
function colx(i) = col0 + i * pitch; // i: 0 = A
function rowy(r) = row1 + (r - 1) * pitch;
timer_rows = [6, 13];                // the Timer's two pin rows, as in layout.py
node_rows = [[1, 7], [12, 18]];      // each Node's two pin rows

module electronics() {
    // The board is in Node side up: turned over about its long axis, so what the layout
    // drawing shows at row r is here at y = board_w - rowy(r), and the Timer hangs below.
    function fy(r) = board_w - rowy(r);
    // protoboard
    color("goldenrod") difference() {
        box([0, 0, zbt], [board_l, board_w, T]);
        for (p = holes) translate([p[0], p[1], zbt - 1]) cylinder(d = 2.2, h = board_t + 2);
    }
    // the four M2 screw heads, on the Nodes' side
    color("silver") for (p = holes) translate([p[0], p[1], T]) cylinder(d = 3.8, h = 1.6);
    // Timer, below the board: its board on pin strips, columns B to Q
    color("black") for (r = timer_rows) box([colx(1) - 1.27, fy(r) - 1.27, zbt - timer_gap], [colx(16) + 1.27, fy(r) + 1.27, zbt]);
    color("royalblue") box([-timer_over, cy - 10.5, zbt - timer_gap - 1.6], [timer_x1, cy + 10.5, zbt - timer_gap]);
    color("lightgray") box([xj, jack_yc - jack_w / 2, jack_lo], [xj + 21, jack_yc + jack_w / 2, jack_hi]);
    color("dimgray") box([xj + 22, cy - 10.5, zbt - stack_h], [timer_x1 - 8, cy + 10.5, zbt - 10]);
    color("silver") box([timer_x1 - 7.3, cy - 4.5, usb_zc - 1.6], [timer_x1, cy + 4.5, usb_zc + 1.6]);   // the Timer's USB-C port
    // Nodes, above the board: pins in columns R to X, component side up
    ncx = (colx(17) + colx(23)) / 2;
    for (n = node_rows) {
        ncy = (fy(n[0]) + fy(n[1])) / 2;
        color("black") for (r = n) box([colx(17) - 1.27, fy(r) - 1.27, T], [colx(23) + 1.27, fy(r) + 1.27, T + 2.5]);
        color("dimgray") box([ncx - 10.5, ncy - 8.9, T + 2.5], [ncx + 10.5, ncy + 8.9, T + 2.5 + 1.2]);
        color("gainsboro") box([ncx - 6, ncy - 6, T + 2.5 + 1.2], [ncx + 6, ncy + 6, T + 2.5 + 1.2 + 2.4]);
        color("lightgray") box([ncx + 10.5 - 7.3, ncy - 4.5, T + 2.5 + 1.2], [ncx + 10.5, ncy + 4.5, T + 7]);
    }
}
// a pole in the groove: it rests on the groove's two edges
module pole_solid() { translate([xa - 30, cy, -saddle_i - sqrt(pow(pole / 2, 2) - pow(groove[0] / 2, 2))]) rotate([0, 90, 0]) cylinder(d = pole, h = xb - xa + 60); }

if (part == "body") translate([0, 0, saddle_i]) body();
else if (part == "lid") translate([0, 0, ztop + lid_t]) rotate([180, 0, 0]) lid();
else if (part == "check") {
    if (check_n == 0) intersection() { body(); lid(); }
    if (check_n == 1) intersection() { union() { body(); lid(); } electronics(); }
} else {
    color("steelblue") body();
    electronics();
    if (show_lid) translate([0, 0, explode]) color("orange", 0.85) lid();
    // the marks are too shallow to see; show them as they would print in a second colour
    if (show_lid) translate([0, 0, explode + ztop + lid_t]) color("white") linear_extrude(0.05) lid_marks2d();
    if (pole > 0) color("white", 0.6) pole_solid();
}
