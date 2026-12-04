// OFT build B1 on a 30 x 70 mm protoboard: screw-closed case with slide-on bases.
//
// Printed parts:
//   body        open box. The board sits on four tall corner posts and is held by an M2 x 5
//               screw in each corner hole. It goes in NODE SIDE UP: the Node and its antenna
//               are under the lid, which is the face that looks at the gate, and the Timer
//               hangs below the board, towards the base and the pipe. One opening, for the
//               Ethernet jack, and one in the far end wall for a plug in the Timer's USB-C port (the Node's needs the board out). The body's bottom edge is a dovetail foot, set in
//               from the sides, that the bases slide onto.
//               Print as exported (floor down), no supports.
//   lid         closes the box with three M3 screws: two into columns inside the Ethernet-end
//               corners and one into a lug on the far end, so nothing sticks out of the long
//               sides. The screw heads are sunk below the lid's top. Two lids, one body:
//               lid_style = "countersunk" is a 3 mm plate with a cone at each hole;
//               lid_style = "cap" is a 4.8 mm lid, hollow underneath, with a pocket at each
//               hole for a socket cap head. A tab fills the wall above the Ethernet jack.
//               Print as exported (outer face down), no supports.
//   body-strap  the body and a strap saddle in one piece, with no slide-on base: a flat
//               underside with a groove along it and one tunnel for a 20 mm strap. It sits
//               on the ground on the two flats and on a pole in the groove. Takes the same
//               lids. Print as exported (underside down), no supports: the groove's sides
//               are at 45 degrees and the tunnel's roof is a 21 mm bridge.
//   base-flat   plate for sitting on the ground. Its sides are flush with the case's.
//               Print as exported (plate down), no supports.
//   base-pvc    snap-on clip for PVC pipe (pipe = "1/2" or "3/4") with an M3 set screw
//               against rotation, threaded straight into the plastic. Print as exported (standing on its far end), no supports.
//   base-strap  saddle with one tunnel for a 20 mm strap.
//               Print as exported (standing on its far end), no supports.
//
// A base slides on from the Ethernet end until the body meets the stop at the base's
// Ethernet end, so a pull on the cable pushes the case into the stop. A spring tongue in the
// base clicks into the body's floor; pull the case towards the far end to take it off.
//
// The foot is narrower than the case, not wider: the base's rails sit under the case's
// sloped lower edges, inside its outline, so every base is as wide as the case and no wider.
//
// Coordinates: x along the board (0 at the protoboard's A end, where the Timer overhangs and
// the Ethernet jack is; board_l at the X end), y across (0 = the row 1 edge), z from the
// underside of the foot towards the lid.
//
// The slide rail, pipe clip and strap saddle come from the first protoboard case (57 x 51 mm,
// since removed), which was printed and fitted.

part = "assembly"; // [assembly, body, body-strap, lid, base-flat, base-pvc, base-strap, check]
lid_style = "countersunk"; // [countersunk, cap]  which M3 screw heads the lid is for
base = "pvc";      // [flat, pvc, strap, built-in, none]  base shown in the assembly; built-in = the one-piece body-strap
pipe = "1/2";      // [1/2, 3/4]
explode = 0;
show_lid = true;
check_n = 0;

/* [Board: measure these] */
board_l = 70;
board_w = 30;
board_t = 1.6;           // protoboard thickness
mh_inset = 2.0;          // corner mounting holes: centre to each edge. Measured with a ruler, not calipers
mh_tap = 1.7;            // hole an M2 screw cuts its own thread into
node_room = 10;          // room on the Node's side of the board, under the lid. The Node's USB-C stands 7 off the board (measured), which leaves 3 for the antenna lead
stack_h = 17;            // tallest part on the Timer's side of the board (the PoE module), as measured on the first build
timer_over = 15.2;       // Timer board past the A end of the protoboard (Waveshare's drawing)
jack_out = 2.9;          // Ethernet jack past the end of the Timer board
jack_w = 16;
jack_h = 13.5;
jack_z = 4;              // the jack's near face, off the protoboard's Timer-side face
jack_yc = 15;            // jack centre across the board: the Timer sits on the centre line
timer_gap = 2.5;         // protoboard top to the underside of the Timer board (its pin strips)

/* [Case] */
fit = 0.25;              // board to body, lid parts to body
head = 5;                // spare depth beyond stack_h on the Timer's side: the wires there, and the jack clears the floor at the Ethernet end
end_room = 1;            // the jack's face sits this far inside the end wall's outer face
wall = 2.0;              // also the floor
post_d = 4.6;
post_clear = 0.3;        // a post beside the Timer stops this far short of the Timer board's edge
m3_tap = 2.7;            // hole an M3 screw cuts its own thread into
m3_free = 3.4;
lug_d = 7.6;             // lug on the far end; wide enough to carry a sunk screw head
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
text_h = 13;             // letter height
text_font = "Liberation Sans:style=Bold";
label = [26, 14];        // patch to write the Node's id on, along and across the lid; [0, 0] for none
label_r = 1.5;           // its corner radius
mark_gap = 7;            // between the lettering and the patch
mark_d = 0.001;          // depth of the marks

/* [Slide rail] */
flare = 2.0;             // dovetail: the foot widens this much towards its underside, each side
land = 0.6;              // flat edge of the foot
slide_fit = 0.25;        // clearance between foot and base
plate_t = 2.4;
rail_w = 2.0;            // thickness of a rail at the foot's edge
rail_top = 1.2;          // the rails stop this far below where the case's sides start
stop_t = 1.5;
bump_h = 1.0;            // click height
tongue = [22, 5];        // spring tongue length, width
tongue_y = 4.4;          // tongue centre from the y = 0 edge, clear of the pipe clip's neck

/* [Pipe clip] */
pipe_od = pipe == "3/4" ? 26.67 : 21.34;
pipe_clear = 0.2;
clip_wall = pipe == "3/4" ? 2.6 : 2.2;
clip_open = 100;         // mouth angle; faces sideways so the case hangs from solid plastic
clip_gap = 5;            // plate to clip, room for the zip tie slot
grip_l = 40;             // length of the full clip, from the far end
tie = [6, 2.8];          // zip tie slot
boss_t = 6.5;            // set screw boss, threaded by the screw itself: an M3 x 8 or x 10 reaches the pipe

/* [Strap saddle] */
strap = [21, 4.2];       // tunnel for a 20 mm strap
saddle_h = 11;
vee = [26, 5];           // groove that sits on the pole: width, depth
groove = [16, 5];        // one-piece body: groove width at its mouth, depth. Sides at 45 degrees so it prints underside down; a pole rests on its two edges
web_t = 1.8;             // one-piece body: plastic between the strap tunnel and the groove

/* [Hidden] */
$fn = 72;
e = 0.01;
built_in = part == "body-strap" || base == "built-in";   // the body carries its own strap saddle and has no foot
saddle_i = strap[1] + web_t + groove[1];                 // height of that saddle, under the floor
floor_t = wall;
timer_room = stack_h + head;         // depth below the board, where the Timer hangs
zbt = floor_t + timer_room;          // underside of the protoboard: its Timer side
T = zbt + board_t;                   // its upper face: the Node's side
ztop = T + node_room;                // top of the walls
jack_hi = zbt - jack_z;              // the jack, below the board: its face nearest the board
jack_lo = jack_hi - jack_h;
jack_over = timer_over + jack_out;   // jack face past the A end
xj = -jack_over;                     // the jack's face; the bases stop the body here
xa = xj - end_room;                  // Ethernet end of the body
xb = board_l + fit + wall;           // far end
yo = fit + wall;                     // body outer face beyond the board edge
ins = rail_w + slide_fit;            // the foot's edge sits this far inside the case's side
dt = land + flare;                   // height of the dovetail
ch = ins + flare;                    // height of the 45 degree edge that brings the case back out to full width
zr = dt + ch - rail_top;             // top of a rail
zb = -slide_fit - plate_t;           // underside of a base plate
wg = 0.2;
xs0 = xj - wg - stop_t;              // Ethernet end of a base
cy = board_w / 2;
boss_x = xa + wall + 2.6;            // lid screw columns inside the Ethernet-end corners
boss_y = 1.5;
lid_t = lid_style == "cap" ? cap[1] + seat_t : 3.0;   // height of the lid
lug_xc = xb + 0.6;                   // lid screw lug outside the far end
usb_zc = zbt - timer_gap - 1.6 - usb_off;   // centre of the Timer's USB-C port
// Underside of the lug: only as long as its screw needs, and starting above the USB opening,
// so its sloped underside still prints without support.
lug_z = max(ztop - screw_hole - 1 - 4.6, usb_hole[0] > 0 ? usb_zc + usb_hole[1] / 2 : 0);
clip_id = pipe_od + pipe_clear;
zc = zb - (clip_gap + clip_wall + clip_id / 2);
tie_x = [xs0 + 16, xb - 20];
xt1 = xb - 4;                        // free end of the tongue
xt0 = xt1 - tongue[0];
xd = xt1 - 3.4;                      // top of the click bump
yd = tongue_y;
strap_x = (xs0 + xb) / 2 - strap[0] / 2;
holes = [for (x = [mh_inset, board_l - mh_inset], y = [mh_inset, board_w - mh_inset]) [x, y]];
timer_x1 = timer_over < 0 ? 0 : 63 - timer_over;   // far end of the Timer board

echo(str("CASE: ", xb - xa, " (", lug_xc + lug_d / 2 - xa, " over the lid lug) x ", board_w + 2 * yo, " x ", ztop + lid_t, " with the ", lid_style, " lid"));
echo(str("BASE: ", xb - xs0, " x ", board_w + 2 * yo, ", ", -zb, " below the case; pvc ", pipe, " adds ", zb - zc + clip_id / 2 + clip_wall + boss_t, " more; clip mouth ", clip_id * sin(clip_open / 2), " for pipe ", pipe_od));

module box(a, b) { translate(a) cube([b[0] - a[0], b[1] - a[1], b[2] - a[2]]); }
// extrude a (y, z) outline along x
module along_x(x0, x1) { translate([x0, 0, 0]) rotate([90, 0, 90]) linear_extrude(x1 - x0) children(); }
// extrude an (x, z) outline along y
module along_y(y0, y1) { translate([0, y1, 0]) rotate([90, 0, 0]) linear_extrude(y1 - y0) children(); }
module both_sides() { children(); translate([0, board_w, 0]) mirror([0, 1, 0]) children(); }

// ---------------------------------------------------------------- body

// The case's outline across the board, up to height `top`: the foot, then the 45 degree
// edges out to full width, then straight sides.
module shell2d(top = ztop) {
    w = board_w;
    if (built_in) translate([-yo, 0]) square([w + 2 * yo, top]);
    else polygon([[-yo + ins, 0], [-yo + ins, land], [-yo + ins + flare, dt], [-yo, dt + ch], [-yo, top],
             [w + yo, top], [w + yo, dt + ch], [w + yo - ins - flare, dt], [w + yo - ins, land], [w + yo - ins, 0]]);
}

// Lid screws: nothing sticks out of the long sides, so that a base is flush with them.
// Two columns stand inside the Ethernet-end corners, beside the Timer's overhang, and one
// lug is on the outside of the far end wall.
module corner_boss() {
    // the y = 0 side; both_sides() makes the other
    hull() {
        translate([boss_x, boss_y, floor_t - e]) cylinder(d = boss_d, h = ztop - floor_t + e);
        box([xa + wall - e, -fit - e, floor_t - e], [boss_x, boss_y + boss_d / 2, ztop]);
        box([xa + wall - e, -fit - e, floor_t - e], [boss_x + boss_d / 2, boss_y, ztop]);
    }
}
module end_lug() {
    // sloped underneath so it prints without support
    hull() {
        translate([lug_xc, cy, lug_z + 4.6]) cylinder(d = lug_d, h = ztop - lug_z - 4.6);
        box([xb - e, cy - lug_d / 2, lug_z], [xb, cy + lug_d / 2, ztop]);
    }
}
module lid_cones() {
    for (p = [[boss_x, boss_y], [boss_x, board_w - boss_y], [lug_xc, cy]])
        translate([p[0], p[1], ztop + lid_t - csk[1]]) {
            cylinder(d1 = m3_free, d2 = csk[0], h = csk[1]);
            translate([0, 0, csk[1] - e]) cylinder(d = csk[0], h = 1);
        }
}
module lid_screws(d, z0, h) {
    both_sides() translate([boss_x, boss_y, z0]) cylinder(d = d, h = h);
    translate([lug_xc, cy, z0]) cylinder(d = d, h = h);
}

// one corner post: a column under a mounting hole, joined to the side wall beside it
module post(p) {
    side = p[1] < cy ? -fit - e : board_w + fit + e;
    near = p[0] < timer_x1;          // beside the Timer: keep clear of its board's edge
    lim = cy - 10.5 - post_clear;
    intersection() {
        hull() {
            translate([p[0], p[1], floor_t - e]) cylinder(d = post_d, h = zbt - floor_t + e);
            box([p[0] - post_d / 2, min(side, p[1]), floor_t - e], [p[0] + post_d / 2, max(side, p[1]), zbt]);
        }
        if (near) box([-50, p[1] < cy ? -50 : board_w - lim, -1], [200, p[1] < cy ? lim : board_w + 50, zbt + 1]);
        else box([-50, -50, -1], [200, 200, zbt + 1]);
    }
}

module body() {
    difference() {
        union() {
            difference() {
                union() {
                    along_x(xa, xb) shell2d();
                    end_lug();
                }
                // inside: the outline, one wall in. At the Ethernet end the floor starts
                // further in, behind the sloped edge that meets the base's stop.
                difference() {
                    along_x(xa + wall, board_l + fit) offset(delta = -wall) shell2d(ztop + 10);
                    if (!built_in) box([xa, -50, -1], [xj + dt + wall, 100, dt + 1 + wall]);
                }
            }
            if (built_in) saddle();
            intersection() {
                union() {
                    for (p = holes) post(p);
                    both_sides() corner_boss();
                }
                along_x(xa, xb) shell2d();
            }
        }
        // the corner screws
        for (p = holes) translate([p[0], p[1], zbt - 7]) cylinder(d = mh_tap, h = 8);   // M2 x 5 through the board leaves 3.4 in the post
        // Ethernet jack: a slot open to the top, so the board drops in. The lid's tab closes
        // the part of it above the jack.
        box([xa - 1, jack_yc - jack_w / 2 - 0.4, jack_lo - 0.5], [xa + wall + 1, jack_yc + jack_w / 2 + 0.4, ztop + 1]);
        // vents beside the PoE module, which is now low in the case
        for (y = [-yo - 1, board_w + fit - 1], i = [0 : 4])
            box([8 + i * 7, y, dt + ch + 1.5], [10 + i * 7, y + wall + 2, dt + ch + 12.5]);
        // lid screw holes
        lid_screws(m3_tap, ztop - screw_hole, screw_hole + 1);
        // the Timer's USB-C port, through the far end wall and the tip of the lug above it
        if (usb_hole[0] > 0) box([xb - wall - 1, cy - usb_hole[0] / 2, usb_zc - usb_hole[1] / 2], [xb + 10, cy + usb_hole[0] / 2, usb_zc + usb_hole[1] / 2]);
        if (!built_in) {
            // the Ethernet end's bottom edge, sloped to meet the base's stop
            along_y(-50, board_w + 50) polygon([[xa - 1, -1], [xj + dt + 1, -1], [xa - 1, xj + dt - xa + 1]]);
            // click recess
            box([xd - bump_h + 0.2, yd - tongue[1] / 2 - 0.6, -e], [xd + 3.2, yd + tongue[1] / 2 + 0.6, bump_h]);
        }
    }
}

// The one-piece body's underside: a block as wide and long as the case, with a strap tunnel
// right under the floor and a groove along the bottom. The flats either side of the groove
// are what it stands on.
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

// The lettering and the write-on patch, as seen from above the lid: read with the Ethernet
// end on the left. Together they are centred between the lid's screws.
module lid_marks2d() {
    s = text_h / 60;                             // the mark's capitals are 60 units tall
    tw = lid_logo ? 176 * s : len(lid_text) * text_h * 0.86;   // 0.86: about what bold capitals take
    total = tw + (tw > 0 && label[0] > 0 ? mark_gap : 0) + label[0];
    x0 = (boss_x + lug_xc) / 2 - total / 2;
    if (lid_logo) translate([x0, cy]) scale(s) translate([-10, -40]) logo2d();
    else if (tw > 0) translate([x0 + tw / 2, cy]) text(lid_text, size = text_h, font = text_font, halign = "center", valign = "center");
    if (label[0] > 0) translate([x0 + total - label[0] + label_r, cy - label[1] / 2 + label_r])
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
            hull() {
                translate([lug_xc, cy, ztop]) cylinder(d = lug_d, h = lid_t);
                box([xb - 1, cy - lug_d / 2, ztop], [xb, cy + lug_d / 2, ztop + lid_t]);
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

// ---------------------------------------------------------------- bases

module base2d() {
    difference() {
        translate([-yo, zb]) square([board_w + 2 * yo, zr - zb]);
        offset(delta = slide_fit) shell2d(ztop + 10);
    }
}

// plate, rails, stop and click tongue: the part every base shares
module base_rail() {
    difference() {
        union() {
            along_x(xs0, xb) base2d();
            // stop: a slope the body's end runs onto, so it prints standing on the far end
            along_y(-yo, board_w + yo)
                polygon([[xs0, zb], [xj + dt - wg - zb, zb], [xj - wg, dt], [xs0, dt]]);
        }
        // slot round the tongue
        difference() {
            box([xt0, yd - tongue[1] / 2 - 1, zb - 1], [xt1 + 1, yd + tongue[1] / 2 + 1, 1]);
            box([xt0 - 1, yd - tongue[1] / 2, zb - 2], [xt1, yd + tongue[1] / 2, 2]);
        }
    }
    // click bump: steep on the Ethernet side, which holds; gentle on the far side, which
    // the body rides over as it slides on
    translate([0, 0, -slide_fit]) along_y(yd - tongue[1] / 2, yd + tongue[1] / 2)
        polygon([[xd - bump_h, -e], [xd, bump_h], [xd + 0.6, bump_h], [xd + 2.8, -e]]);
}

module clip2d(full) {
    // (u, v): u = across, v = towards the case, origin on the pipe axis
    difference() {
        union() {
            circle(d = clip_id + 2 * clip_wall);
            translate([-7, 0]) square([14, zb - zc]);
        }
        circle(d = clip_id);
        if (full) polygon([[0, 0], 40 * [cos(clip_open / 2), sin(clip_open / 2)], 40 * [1, 0], 40 * [cos(clip_open / 2), -sin(clip_open / 2)]]);
        else translate([0, -40]) square([40, 80]);
    }
    if (full) for (s = [-1, 1])   // rounded lips
        rotate(s * clip_open / 2) translate([clip_id / 2 + clip_wall / 2, 0]) circle(d = clip_wall);
}

module base_pvc() {
    r = clip_id / 2;
    bx = xs0 + 10;       // the set screw boss runs from the Ethernet end to here
    base_rail();
    difference() {
        union() {
            translate([0, cy, zc]) {
                along_x(xb - grip_l, xb) clip2d(true);
                along_x(xs0, xb - grip_l + e) clip2d(false);
            }
            // set screw boss on the far side of the pipe, on the rigid half of the clip
            box([xs0, cy - 5, zc - r - boss_t], [bx, cy + 5, zc - r + 2]);
            hull() {
                box([bx - e, cy - 5, zc - r - boss_t], [bx, cy + 5, zc - r + 2]);
                box([bx + boss_t + 3, cy - 5, zc - r - clip_wall], [bx + boss_t + 3 + e, cy, zc - r + 2]);
            }
        }
        translate([xs0 - 1, cy, zc]) rotate([0, 90, 0]) cylinder(d = clip_id, h = xb - xs0 + 2);
        box([xs0 - 1, cy, zc - r + e], [xb - grip_l, cy + 40, zb - e]);     // keep the mouth side open
        for (x = tie_x) box([x - tie[0] / 2, -50, zb - 1 - tie[1]], [x + tie[0] / 2, 100, zb - 1]);
        // set screw: it cuts its own thread through the boss and bears on the pipe. No nut.
        translate([xs0 + 5, cy, zc - r - boss_t - 1]) cylinder(d = m3_tap, h = boss_t + 4);
    }
}

module base_strap() {
    base_rail();
    difference() {
        box([xs0, -yo, zb - saddle_h], [xb, board_w + yo, zb + e]);
        along_x(xs0 - 1, xb + 1) polygon([[cy - vee[0] / 2, zb - saddle_h - e], [cy, zb - saddle_h + vee[1]], [cy + vee[0] / 2, zb - saddle_h - e]]);
        box([strap_x, -yo - 1, zb - strap[1]], [strap_x + strap[0], board_w + yo + 1, zb + 1]);
        // room for the tongue to move
        box([xt0 - 1, yd - tongue[1] / 2 - 1.5, zb - 1.2], [xt1 + 1.5, yd + tongue[1] / 2 + 1.5, zb + 1]);
    }
}

module the_base(b) {
    if (b == "flat") base_rail();
    if (b == "pvc") base_pvc();
    if (b == "strap") base_strap();
}

// ---------------------------------------------------------------- what goes inside, for pictures and the interference check

pitch = 2.54;
col0 = (board_l - 23 * pitch) / 2;   // x of column A
row1 = (board_w - 9 * pitch) / 2;    // y of row 1
function colx(i) = col0 + i * pitch; // i: 0 = A
function rowy(r) = row1 + (r - 1) * pitch;

module electronics() {
    // The board is in Node side up: turned over about its long axis, so what the layout
    // drawing shows at row r is here at y = board_w - rowy(r), and the Timer hangs below.
    function fy(r) = board_w - rowy(r);
    // protoboard
    color("goldenrod") difference() {
        box([0, 0, zbt], [board_l, board_w, T]);
        for (p = holes) translate([p[0], p[1], zbt - 1]) cylinder(d = 2.2, h = board_t + 2);
    }
    // the four M2 screw heads, on the Node's side
    color("silver") for (p = holes) translate([p[0], p[1], T]) cylinder(d = 3.8, h = 1.6);
    // Timer, below the board: its board on pin strips in rows 2 and 9, columns B to Q
    color("black") for (r = [2, 9]) box([colx(1) - 1.27, fy(r) - 1.27, zbt - timer_gap], [colx(16) + 1.27, fy(r) + 1.27, zbt]);
    color("royalblue") box([-timer_over, cy - 10.5, zbt - timer_gap - 1.6], [timer_x1, cy + 10.5, zbt - timer_gap]);
    color("lightgray") box([xj, jack_yc - jack_w / 2, jack_lo], [xj + 21, jack_yc + jack_w / 2, jack_hi]);
    color("dimgray") box([xj + 22, cy - 10.5, zbt - stack_h], [timer_x1 - 8, cy + 10.5, zbt - 10]);
    color("silver") box([timer_x1 - 7.3, cy - 4.5, usb_zc - 1.6], [timer_x1, cy + 4.5, usb_zc + 1.6]);   // the Timer's USB-C port
    // Node, above the board: pins in rows 2 and 8, columns R to X, component side up
    ncx = (colx(17) + colx(23)) / 2;
    ncy = (fy(2) + fy(8)) / 2;
    color("black") for (r = [2, 8]) box([colx(17) - 1.27, fy(r) - 1.27, T], [colx(23) + 1.27, fy(r) + 1.27, T + 2.5]);
    color("dimgray") box([ncx - 10.5, ncy - 8.9, T + 2.5], [ncx + 10.5, ncy + 8.9, T + 2.5 + 1.2]);
    color("gainsboro") box([ncx - 6, ncy - 6, T + 2.5 + 1.2], [ncx + 6, ncy + 6, T + 2.5 + 1.2 + 2.4]);
    color("lightgray") box([ncx + 10.5 - 7.3, ncy - 4.5, T + 2.5 + 1.2], [ncx + 10.5, ncy + 4.5, T + 7]);
}
module pipe_solid() { translate([xs0 - 40, cy, zc]) rotate([0, 90, 0]) cylinder(d = pipe_od, h = xb - xs0 + 80); }

if (part == "body") body();
else if (part == "body-strap") translate([0, 0, saddle_i]) body();
else if (part == "lid") translate([0, 0, ztop + lid_t]) rotate([180, 0, 0]) lid();
else if (part == "base-flat") base_rail();
else if (part == "base-pvc") rotate([0, 90, 0]) base_pvc();
else if (part == "base-strap") rotate([0, 90, 0]) base_strap();
else if (part == "check") {
    if (check_n == 0) intersection() { body(); lid(); }
    if (check_n == 1) intersection() { union() { body(); lid(); } electronics(); }
    if (check_n == 3) intersection() { union() { body(); lid(); } the_base(base); }
    if (check_n == 4) intersection() { base_pvc(); pipe_solid(); }
} else {
    color("steelblue") body();
    electronics();
    if (show_lid) translate([0, 0, explode]) color("orange", 0.85) lid();
    // the marks are too shallow to see; show them as they would print in a second colour
    if (show_lid) translate([0, 0, explode + ztop + lid_t]) color("white") linear_extrude(0.05) lid_marks2d();
    translate([0, 0, -explode]) color("seagreen") the_base(base);
    if (base == "pvc") color("white", 0.6) translate([0, 0, -explode]) pipe_solid();
}
