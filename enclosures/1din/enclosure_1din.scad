// =====================================================================
//  Mini TiagDash  -  1DIN faceplate that clips into the radio opening
//
//  [ 8 LEDs ]  [ SCREEN lying flat ]  [ 8 LEDs ]    (16 LEDs chained, F1-style fill)
//
//  2 parts:
//   - FACEPLATE: 1DIN frame + sleeve that goes into the radio opening, 4 clips that
//     hook behind the dashboard plastic (panel_t, ~2 mm).
//     The screen and the LED bars sit in their seats (same dimensions as the "compact" enclosure).
//   - BACK: screwed to the bottom of the sleeve (6 M2 x 6 screws), holds the screen and the
//     LED bars, carries the C3 (behind the screen, USB-C pointing down), the SN65HVD230 CAN
//     module (16.1 x 14.5 mm) and the Mini 560 buck converter (12 V -> 5 V), cable exit.
//
//  PRINT THESE FIRST: test_clip.stl (3 clips for 1.6 / 2.0 / 2.5 mm of plastic)
//  and test_frame.stl (the frame alone, to check that it fits your 1DIN opening).
//
//  Software: screen rotated 90 deg (3 clicks), web page -> LED bar: 16 LEDs, "outside -> centre".
//  Wiring: DOUT of the left LED bar -> DIN of the right LED bar.
//  Button: TTP223 touch sensor hidden at the bottom left (bridge A soldered), touch the engraved ring.
//  STL: part = "faceplate", "back", "test_clip", "test_frame", "test_touch", "assembly".
//  Printing: faceplate front face on the bed (PETG recommended for the clips).
// =====================================================================

part = "assembly";

// ---------------- 1DIN opening (measure it in your car) ----------------
din_w   = 182;     // opening width (ISO 7736 standard)
din_h   = 53;      // opening height
panel_t = 2.0;     // thickness of the plastic the clips hook behind
fit     = 0.4;     // clearance between sleeve and opening, on each side
bz_over = 3.0;     // the frame overlaps the opening by 3 mm all around

// ---------------- faceplate ----------------
front   = 2.4;     // thickness of the front face
wall    = 2.0;     // sleeve walls
S       = 20;      // depth of the sleeve behind the face (the back screws onto it)
r_bz    = 3.0;
front_ch = 1.0;
win_ch  = 1.5;

// clips (flexible tongues in the top and bottom of the sleeve)
clip_w  = 10;   clip_len = 13;   clip_t = 1.4;   slit = 0.7;
hk_h    = 1.3;  hk_ramp  = 3.5;  hk_gap = 0.2;
clip_x  = [-48, 48];             // from the centre

// ---------------- OLED screen (same as the compact enclosure) ----------------
clr = 0.3;
pcb_w = 34;  pcb_h = 47;  pcb_t = 1.6;  glass_t = 1.5;
va = 28.86;  va_x = 2.57;  va_y = 5.90;
hole_in = 2.6;

// ---------------- LED bars (same: dimensions of your support) ----------------
led_pk_w = 56.98;  led_pk_h = 12.28;
led_pin_d = 1.76;  led_pin_dx = 13.97;  led_pin_y = 9.49;  led_pin_sh = 3.0;
led_raise = 0.8;   led_t = 1.6;  led_n = 8;  led_pitch = 7.112;  led_pin_to_led = 4.84;
led_win = 6.27;    led_pocket_clr = 0.2;  led_pocket_wall = 0.6;
led_gap = 3.0;     // between the screen block and each LED bar

// ---------------- electronics (same as the compact enclosure) ----------------
c3_w = 18.0;  c3_l = 22.5;  c3_t = 1.0;  c3_raise = 1.5;
usb_rw = 9.2;  usb_rh = 3.4;  plug_w = 12.5;  plug_h = 7.0;
can_w = 16.1;  can_h = 14.5;  can_t = 1.6;  can_raise = 1.5;     // small SN65HVD230 module (soldered wires, no header)
dc_w = 30;  dc_h = 18;  dc_t = 1.6;                              // Mini 560 buck converter (5 V version)
hk_w = 3;  hk_t = 1.0;  hk_lip = 0.45;  hk_gp = 0.35;  hk_up = 0.25;  hk_lead = 1.4;
lid_t = 2.0;

// ---------------- TTP223 touch button (bottom left, hidden behind the face) ----------------
tt_w = 15.0;  tt_h = 11.0;  tt_t = 1.6;    // MEASURE on your module (test_touch.stl)
tt_face = 1.2;                              // plastic left in front of the sensor
tt_pad_x = 5.5;                             // centre of the TOUCH pad, from the end without pads
tt_ring = 9;                                // engraved ring on the front
screw_d = 1.6;  screw_hole = 2.3;  boss_d = 6;
cable_w = 11;  cable_h = 6;     // cable exit (rectangle)

// ======================= computed values =======================
$fn = 40;
bw = din_w + 2*bz_over;  bh = din_h + 2*bz_over;      // frame
sw = din_w - 2*fit;      sh = din_h - 2*fit;          // sleeve (outside)
sx0 = (bw - sw)/2;       sy0 = (bh - sh)/2;
ix0 = sx0 + wall;  iy0 = sy0 + wall;  iw = sw - 2*wall;  ih = sh - 2*wall;   // inside
cx = bw/2;  cy = bh/2;
// compact screen layout: visible area centred; the module connector is on the left
mx0 = cx - (va_y + va/2);
my0 = cy - (pcb_w - va_x - va) - va/2;
function P(xl, yl) = [mx0 + yl, my0 + (pcb_w - xl)];
holes = [P(hole_in, hole_in), P(pcb_w - hole_in, hole_in), P(hole_in, pcb_h - hole_in), P(pcb_w - hole_in, pcb_h - hole_in)];
va_x0 = cx - va/2;  va_y0 = cy - va/2;
z_pcb_back = front + glass_t + pcb_t;
// LED bars: symmetric about the visible area
led_w = led_pk_w - 2*led_pocket_clr;  led_h = led_pk_h - 2*led_pocket_clr;
scr_half = mx0 + pcb_h - cx;                                     // right edge of the module
bar_off = scr_half + led_gap + led_pocket_wall + led_pocket_clr + led_w/2;
bars = [cx - bar_off, cx + bar_off];                             // centres of the LED bars
pk_top = cy - (led_pin_y - led_pin_to_led);                      // LEDs level with the centre of the screen
led_y0 = pk_top + led_pocket_clr;
led_back = front + led_raise + led_t;
// electronics on the back
c3_top = S - c3_raise - c3_t;  usb_z = c3_top - usb_rh/2 + 0.1;
c3_y0 = iy0 + ih - 0.1 - c3_l;                                   // C3 behind the screen, USB-C pointing down
can_top = S - can_raise - can_t;
can_x0 = cx + bar_off - can_w/2;  can_y0 = cy + 6;              // behind the right LED bar
dc_x0 = ix0 + 8.5;  dc_y0 = iy0 + 4;                             // above the left LED bar
tt_x0 = ix0 + 9;  tt_y0 = iy0 + ih - 2 - tt_h;                     // pads on the right
bosses = [[ix0 + 3.5, iy0 + 3.5], [ix0 + iw - 3.5, iy0 + 3.5], [ix0 + 3.5, iy0 + ih - 3.5],
          [ix0 + iw - 3.5, iy0 + ih - 3.5], [cx - 24.5, iy0 + 3.5], [cx - 24.5, iy0 + ih - 3.5]];
assert(bar_off + led_w/2 + led_pocket_clr + led_pocket_wall <= iw/2, "the LED bars do not fit in width");
assert(pcb_w + 2*clr <= ih, "the screen does not fit in height");

module rbox(w, h, d, r) { linear_extrude(d) offset(r = r) offset(delta = -r) square([w, h]); }

// hook holding a board on the back (same shape as the compact enclosure)
module board_hook(ex, ey, ang, ztop, w = hk_w) {
  zl = ztop - hk_up;
  translate([ex, ey, 0]) rotate([0, 0, ang]) {
    translate([-hk_gp - hk_t, -w/2, zl - hk_lead]) cube([hk_t, w, S - zl + hk_lead + 0.01]);
    hull() {
      translate([-hk_gp - 0.01, -w/2, zl - 0.4]) cube([hk_lip + hk_gp + 0.01, w, 0.4]);
      translate([-hk_gp - 0.01, -w/2, zl - hk_lead]) cube([0.01, w, 0.01]);
    }
  }
}

// board mounted on the back (components facing forward): spacer + hooks
//  hxs: hooks on the top/bottom edges (x positions); hys: hooks on the left/right edges (y positions)
module board_on_lid(x0, y0, w, h, t, hxs, hys) {
  ztop = S - 1.5 - t;
  translate([x0 + 3, y0 + 3, S - 1.5]) cube([w - 6, h - 6, 1.5 + 0.01]);
  for (hx = hxs) { board_hook(hx, y0, 90, ztop); board_hook(hx, y0 + h, -90, ztop); }
  for (hy = hys) { board_hook(x0, hy, 0, ztop); board_hook(x0 + w, hy, 180, ztop); }
}

// ---------------- clip: tongue + hook, on the top or bottom wall ----------------
z_catch = front + panel_t + hk_gap;
module clip_cut(x, top) {          // U-shaped slot around the tongue
  y = top ? sy0 : sy0 + sh - wall;
  translate([x - clip_w/2 - slit, y - 1, front]) cube([slit, wall + 2, clip_len + 0.6]);
  translate([x + clip_w/2, y - 1, front]) cube([slit, wall + 2, clip_len + 0.6]);
  translate([x - clip_w/2 - 0.01, y - 1, front]) cube([clip_w + 0.02, wall + 2, 0.6]);
  // tongue thinned on the inside
  translate([x - clip_w/2 - 0.01, top ? sy0 + clip_t : sy0 + sh - wall - 0.01, front + 0.6 - 0.01])
    cube([clip_w + 0.02, wall - clip_t + 0.01, clip_len + 0.01]);
}
module clip_hook(x, top, zc = z_catch) {
  s = top ? -1 : 1;                // outwards
  y = top ? sy0 : sy0 + sh;
  translate([x - clip_w/2 + 1, y, 0]) rotate([90, 0, 90]) linear_extrude(clip_w - 2)
    polygon([[-s*0.3, zc - 0.4], [0, zc - 0.4], [s*hk_h, zc], [s*hk_h, zc + 0.3], [0, zc + hk_ramp], [-s*0.3, zc + hk_ramp]]);   // 0.3 into the tongue
}

module bezel_plate() {
  hull() {
    translate([front_ch, front_ch, 0]) rbox(bw - 2*front_ch, bh - 2*front_ch, 0.01, r_bz - front_ch);
    translate([0, 0, front_ch]) rbox(bw, bh, front - front_ch, r_bz);
  }
}

// ============================ FACEPLATE ============================
module faceplate() {
  difference() {
    union() {
      bezel_plate();
      // sleeve
      difference() {
        translate([sx0, sy0, front - 0.01]) rbox(sw, sh, S - front + 0.01, 1.0);
        translate([ix0, iy0, front - 1]) cube([iw, ih, S + 2]);
      }
      // screen: pads + side blocks (same as the compact enclosure)
      for (h = holes) translate([h[0], h[1], front - 0.01]) cylinder(d = 4.4, h = glass_t + 0.01);
      for (side = [0, 1]) for (yy = [my0 + 8, my0 + 20])
        translate([side == 0 ? mx0 - 0.2 - 1.2 : mx0 + pcb_h + 0.2, yy, front - 0.01])
          cube([1.2, 6, z_pcb_back + 1.5 - front + 0.01]);
      // top and bottom blocks (the inside is taller than the screen, so it must not slide)
      for (side = [0, 1]) for (xx = [mx0 + 10, mx0 + 31])
        translate([xx, side == 0 ? my0 - 0.2 - 1.2 : my0 + pcb_w + 0.2, front - 0.01])
          cube([6, 1.2, z_pcb_back + 1.5 - front + 0.01]);
      // LED bars: shouldered pins + full frame
      for (bx = bars) {
        for (dx = [-1, 1]) translate([bx + dx*led_pin_dx, pk_top + led_pin_y, front - 0.01]) {
          cylinder(d = led_pin_sh, h = led_raise + 0.01);
          cylinder(d = led_pin_d, h = led_raise + led_t + 1.5 + 0.01);
        }
        translate([0, 0, front - 0.01]) difference() {
          translate([bx - led_w/2 - led_pocket_clr - led_pocket_wall, pk_top - led_pocket_wall, 0])
            cube([led_w + 2*(led_pocket_clr + led_pocket_wall), led_pk_h + 2*led_pocket_wall, led_back - 0.6 - front + 0.01]);
          translate([bx - led_w/2 - led_pocket_clr, pk_top, -1]) cube([led_w + 2*led_pocket_clr, led_pk_h, 50]);
        }
      }
      // TTP223: frame around the housing (open on the pad side for the wires)
      translate([0, 0, tt_face]) difference() {
        translate([tt_x0 - 1.2, tt_y0 - 1.2, 0]) cube([tt_w + 1.2, tt_h + 2.4, front - tt_face + tt_t]);
        translate([tt_x0 - 0.2, tt_y0 - 0.2, -1]) cube([tt_w + 5, tt_h + 0.4, 10]);
      }
      // screw bosses of the back
      for (b = bosses) translate([b[0], b[1], front - 0.01]) cylinder(d = boss_d, h = S - front + 0.01);
    }
    // chamfered screen window
    hull() {
      translate([va_x0, va_y0, front - 0.01]) cube([va, va, 0.02]);
      translate([va_x0 - win_ch, va_y0 - win_ch, -0.01]) cube([va + 2*win_ch, va + 2*win_ch, 0.02]);
    }
    // TTP223: housing cut from the back + ring engraved on the front
    translate([tt_x0 - 0.2, tt_y0 - 0.2, tt_face]) cube([tt_w + 0.4, tt_h + 0.4, front]);
    translate([tt_x0 + tt_pad_x, tt_y0 + tt_h/2, -0.01]) rotate_extrude($fn = 64)
      polygon([[tt_ring/2 - 0.4, 0], [tt_ring/2 + 0.4, 0], [tt_ring/2, 0.6]]);   // V-groove: no support needed
    // LED windows
    for (bx = bars) for (i = [0 : led_n - 1])
      translate([bx + (i - (led_n - 1)/2) * led_pitch - led_win/2, pk_top + led_pin_y - led_pin_to_led - led_win/2, -1])
        cube([led_win, led_win, front + 2]);
    // clips
    for (x = clip_x) for (top = [true, false]) clip_cut(cx + x, top);
    // USB-C of the C3 (bottom wall): reprogram it with the faceplate out of the dashboard
    translate([cx - usb_rw/2, sy0 + sh - wall - 1, usb_z - usb_rh/2]) cube([usb_rw, wall + 2, usb_rh + 0.6]);
    // screw pilot holes
    for (b = bosses) translate([b[0], b[1], front + 1]) cylinder(d = screw_d, h = S);
  }
  for (x = clip_x) for (top = [true, false]) clip_hook(cx + x, top);
}

// ============================== BACK ==============================
module back() {
  difference() {
    translate([sx0, sy0, S]) rbox(sw, sh, lid_t, 1.0);
    for (b = bosses) translate([b[0], b[1], S - 1]) cylinder(d = screw_hole, h = lid_t + 2);
    for (b = bosses) translate([b[0], b[1], S + lid_t - 1.0]) cylinder(d1 = screw_hole, d2 = 4.2, h = 1.01);
    translate([cx - 30 - cable_w/2, cy + 12 - cable_h/2, S - 1]) cube([cable_w, cable_h, lid_t + 2]);  // cable exit
    translate([cx, cy, S + lid_t - 0.5]) linear_extrude(0.6) mirror([1, 0, 0])
      text("MINI TIAGDASH", size = 5, font = "Liberation Sans:style=Bold", halign = "center", valign = "center");
  }
  // columns: screen and LED bars
  for (h = holes) translate([h[0], h[1], z_pcb_back]) cylinder(d = 4.4, h = S - z_pcb_back + 0.01);
  for (bx = bars) for (dx = [-1, 1])
    translate([bx + dx*led_pitch*1.5, led_y0 + led_h/2 - 0.5, led_back]) cylinder(d = 3.6, h = S - led_back + 0.01);
  // ESP32-C3 behind the screen, USB-C pointing down (same mounting as the compact enclosure)
  translate([cx, c3_y0, 0]) {
    translate([-3, 1, S - c3_raise]) cube([6, c3_l - 2, c3_raise + 0.01]);
    translate([-3.4, -1.5, c3_top - 0.5]) cube([6.8, 1.2, S - c3_top + 0.51]);
    for (s = [-1, 1]) {
      board_hook(s*5.2, 0, 90, c3_top, 2.4);
      translate([s*(c3_w/2 + 0.35) + (s < 0 ? -1.2 : 0), c3_l - 6, c3_top - 0.5]) cube([1.2, 6, S - c3_top + 0.51]);
    }
  }
  // CAN module: hooks on the 2 short sides (the wires leave from the pad side)
  board_on_lid(can_x0, can_y0, can_w, can_h, can_t, [], [can_y0 + can_h/2]);
  // Mini 560 buck: hooks on the long sides, away from the 4 solder corners
  board_on_lid(dc_x0, dc_y0, dc_w, dc_h, dc_t, [dc_x0 + 6, dc_x0 + 20], []);
}

// ===================== TEST PIECES (quick) =====================
// 3 clips side by side for 1.6 / 2.0 / 2.5 mm of plastic: keep the one that holds best
module test_clip() {
  tw = 3 * (clip_w + 8) + 4;
  for (k = [0 : 2]) {
    pt = [1.6, 2.0, 2.5][k];
    x = 2 + (clip_w + 8)/2 + k * (clip_w + 8);
    zc = front + pt + hk_gap;
    difference() {
      union() {
        translate([0, 0, 0]) cube([tw, 10, front]);                       // frame end
        translate([x - clip_w/2 - 4, 6, 0]) cube([clip_w + 8, wall, clip_len + front + 2]);  // sleeve end
      }
      translate([x - clip_w/2 - slit, 5, front]) cube([slit, wall + 2, clip_len + 0.6]);
      translate([x + clip_w/2, 5, front]) cube([slit, wall + 2, clip_len + 0.6]);
      translate([x - clip_w/2 - 0.01, 5, front]) cube([clip_w + 0.02, wall + 2, 0.6]);
      translate([x - clip_w/2 - 0.01, 6 + clip_t, front + 0.6 - 0.01]) cube([clip_w + 0.02, wall, clip_len + 0.01]);
      translate([x, 2.5, front - 0.5]) linear_extrude(0.51) mirror([1, 0, 0])
        text(str(pt), size = 3.5, font = "Liberation Sans:style=Bold", halign = "center", valign = "center");
    }
    translate([x - clip_w/2 + 1, 6, 0]) rotate([90, 0, 90]) linear_extrude(clip_w - 2)
      polygon([[0.3, zc - 0.4], [0, zc - 0.4], [-hk_h, zc], [-hk_h, zc + 0.3], [0, zc + hk_ramp], [0.3, zc + hk_ramp]]);
  }
}
// corner of the faceplate with the TTP223 housing: the module must fit, and must work through 1.2 mm
module test_touch() {
  intersection() { faceplate(); translate([tt_x0 - 5, tt_y0 - 5, -1]) cube([tt_w + 12, tt_h + 10, front + tt_t + 1]); }
}
// frame + short sleeve with its 4 clips: checks that it fits your 1DIN opening
module test_frame() {
  difference() {
    union() {
      bezel_plate();
      difference() {
        translate([sx0, sy0, front - 0.01]) rbox(sw, sh, clip_len + 3, 1.0);
        translate([ix0, iy0, front - 1]) cube([iw, ih, S + 2]);
      }
    }
    translate([sx0 + 6, sy0 + 6, -1]) cube([sw - 12, sh - 12, front + 2]);
    for (x = clip_x) for (top = [true, false]) clip_cut(cx + x, top);
  }
  for (x = clip_x) for (top = [true, false]) clip_hook(cx + x, top);
}

// ============================ OUTPUT ============================
if (part == "faceplate") faceplate();
else if (part == "back") translate([0, bh, S + lid_t]) rotate([180, 0, 0]) back();
else if (part == "test_clip") test_clip();
else if (part == "test_frame") test_frame();
else if (part == "test_touch") test_touch();
else if (part == "assembly") {
  color("#2b3a55") faceplate();
  color("#c9d3e6", 0.9) translate([0, 0, 6]) back();
}
