// =====================================================================
//  Mini TiagDash enclosure  (v8 compact: remote button on a cable, 8-LED bar on pins)
//  OLED SH1107 1.5" (PCB 34 x 47) + ESP32-C3 SuperMini (18 x 22.5)
//  + SN65HVD230 CAN module (Waveshare, 23.24 x 10.24) + M7 screw-in button
//  + 8-LED WS2812 bar (54 x 10) above the screen, behind a DIFFUSER
//    (3rd part, print it in white or translucent). The bar sits in its seat.
//
//  2 parts that clip together: SHELL (front face + walls) and COVER (back).
//  - the C3 and the CAN module clip onto the cover (flexible hooks),
//    the C3's USB-C plug fits into an adjusted notch in the wall;
//  - the button screws into the FACE, in the "chin" below the screen, with its nut;
//  - the screen rests on 4 pads and is held by 4 columns of the cover;
//
//  STL: part = "shell", "cover" or "diffuser", then F6 and F7.
//  Printing: shell front face on the bed, cover flat on the bed (already turned over).
//  PLA/PETG 0.2 mm, no supports.
// =====================================================================

part = "assembly";   // "assembly", "shell", "cover", "print"

// ---------------- clearances and thicknesses ----------------
clr    = 0.3;    // clearance around the screen PCB
wall   = 1.6;    // walls
front  = 1.6;    // front face
lid_t  = 1.6;    // cover
depth  = 14;     // depth of the shell (front face -> rear edge): screen + C3, as tight as possible
btn_on = false;   // true = button mounted inside the enclosure (then depth must be 19.6)
r_out  = 4.5;    // outer rounding

// ---------------- finishing ----------------
front_ch  = 2.0;    // chamfer of the front edge (like your LED support)
panel_d   = 0.6;    // recessed panel around the screen and the LEDs
panel_in  = 3.2;    // inset of the panel from the edge
panel_r   = 2.5;    // rounding of the panel
back_ch   = 1.2;    // chamfer of the cover edge
win_ch    = 1.5;    // chamfer of the screen window
engrave_d = 0.5;    // engraving depth
font_b    = "Liberation Sans:style=Bold";
font_r    = "Liberation Sans";
logo      = "TIAGDASH";

// ---------------- OLED screen ----------------
pcb_w = 34;  pcb_h = 47;  pcb_t = 1.6;
glass_t = 1.5;
va_w = 28.86;  va_h = 28.86;  va_x = 2.57;  va_y = 5.90;   // visible area / top-left corner of the PCB
hole_d = 3.1;  hole_in = 2.6;     // mounting holes of the module, centre from the edges (TO CHECK)
use_pins = false;                 // centring pins in the module holes (removed: too big)
oled_back = 3.0;                  // components on the back of the screen

// ---------------- ESP32-C3 SuperMini ----------------
c3_w = 18.0;  c3_l = 22.5;  c3_t = 1.0;
c3_raise = 1.5;                   // spacer under the board (solder joints)
usb_rw = 9.2;  usb_rh = 3.4;      // USB-C socket of the board (+ clearance)
usb_over = 0.8;                   // how far the plug sticks out of the board
plug_w = 12.5; plug_h = 7.0;      // moulded plug of the cable
c3_x = 8.3;                       // left edge of the board (inside)

// ---------------- SN65HVD230 CAN module (Waveshare) ----------------
can_w = 23.24;  can_h = 10.24;  can_t = 1.6;   // PCB without the pins
can_pins = 3.68;                  // bent pins that stick out on the left
can_raise = 1.5;
can_x = 1.6 + can_pins;           // left edge of the PCB (inside)
can_y = 5.5;                      // top edge of the PCB (inside)

// ---------------- screw-in button (7 mm hole) ----------------
btn_hole   = 7.2;    // hole of the plate (M7 thread)
btn_cap_d  = 5.6;    // button cap
btn_l      = 12.4;   // collar -> top of the cap, button released (MEASURE on your button)
btn_out    = 3.0;    // the cap sticks out of the face by 3 mm (1.5 mm travel)
btn_front_d = 7.8;   // hole in the face (the M7 thread arrives just behind the cap)
btn_plate_t = 2.0;   // thickness of the internal plate
btn_nut    = 2.0;    // thickness of the nut
btn_flange = 8.5;    // collar on the inside
btn_len    = 14.8;   // depth of the button behind the face (body 8.3 + lugs 6.5)
chin       = 0;      // no chin: the button is to the right of the screen
btn_y      = 22;     // centre of the button, from the top of the screen PCB

// ---------------- WS2812 LED bar x8 ----------------
// dimensions taken from your "Neopixel Stick Bar 8 - Base" support: the PCB sits in the rebate
// of 56.98 x 12.28 x 1.65 (the 55.44 x 9.64 cavity below is only clearance for the solder joints)
led_pk_w = 56.98;  led_pk_h = 12.28;     // seat of the LED bar PCB
led_pin_d = 1.76;  led_pin_dx = 13.97;  // pins: diameter, half spacing (27.94 mm)
led_pin_y = 9.49;                        // pins: from the TOP edge of the seat (2.79 from the bottom edge)
led_t = 1.6;
led_n = 8;   led_pitch = 7.112;           // LED spacing (measured on your "Neopixel Stick Bar 8 - Top" cover)
led_pin_to_led = 4.84;                   // from the centre of the pins to the centre of the LEDs (Top cover)
// LED positions taken from the "Top" cover of your support
led_sz = 5.0;          // 5050 LED
led_zone = led_pk_h + 2.6;   // height reserved above the screen (1.2 mm margin at the top for the line)
led_side = 2.0;        // margin on each side: the end LEDs stay inside the panel, away from the chamfer
led_win = 6.27;        // windows in front of each LED: 6.27 x 6.27, as on your cover
led_win_h = 6.27;
dif_t = 0.8;           // thickness of the diffuser plate (behind the face)
dif_clr = 0.15;        // clearance of the diffuser studs in the windows
led_pocket_clr = 0.2;  // clearance of the LED bar in its seat
led_w = led_pk_w - 2*led_pocket_clr;  led_h = led_pk_h - 2*led_pocket_clr;   // LED bar PCB
led_pocket_wall = 1.0; // wall of the seat

// ---------------- cable exit (top wall) ----------------
cable_w = 7;  cable_h = 3;
cable_x = 27;        // centre, measured from the inside left edge

// ---------------- cover clips ----------------
tab_w = 6;  tab_t = 1.2;  tab_len = 5.5;  hook = 0.6;
tab_y = [10, 34];

// ---------------- board hooks ----------------
hk_w = 3;  hk_t = 1.0;  hk_lip = 0.45;  hk_gap = 0.35;   // hooks: thickness, lip overhang, clearance to the edge
hk_up = 0.25;                                          // clearance above the board
hk_lead = 1.4;                                         // height of the entry ramp

// ======================= computed values =======================
$fn = 48;
iw = max(pcb_w + 2*clr, led_w + 0.6 + 2*led_side);   ih = led_zone + pcb_h + 2*clr + chin;
ox = (iw - pcb_w - 2*clr) / 2;          // offset of the screen (centred) inside the inside
oy = led_zone;
ow = iw + 2*wall;     oh = ih + 2*wall;
S  = depth;
function ix(x) = wall + x;
function iy(y) = wall + y;
px = ix(ox + clr);  py = iy(oy + clr);
z_pcb_back = front + glass_t + pcb_t;
holes = [[px+hole_in, py+hole_in], [px+pcb_w-hole_in, py+hole_in],
         [px+hole_in, py+pcb_h-hole_in], [px+pcb_w-hole_in, py+pcb_h-hole_in]];
// C3: USB pointing down, the plug goes into the wall
c3_x0 = ix(ox + c3_x);  c3_cx = c3_x0 + c3_w/2;
c3_y1 = iy(ih) - 0.1;  c3_y0 = c3_y1 - c3_l;
c3_top = S - c3_raise - c3_t;                 // component side of the C3
usb_z = c3_top - usb_rh/2 + 0.1;              // centre of the USB-C socket
// CAN
can_x0 = ix(ox + can_x);  can_y0 = iy(oy + can_y);
can_top = S - can_raise - can_t;
// button
btn_cx = ix(iw - ox/2);  btn_cy = iy(oy + clr + btn_y);      // middle of the free strip to the right of the screen
btn_pw = min(ox - 0.4, 10.4);                               // width of the plate
// LED bar: PCB centred in x in the top zone, LEDs against the diffuser plate
led_x0 = ix((iw - led_w) / 2);  led_y0 = iy(led_zone - led_h - 1.0);
led_front = front + dif_t + 1.6;   // front face of the PCB (LED 1.6 mm high, against the diffuser)
led_back = led_front + led_t;
function led_cx(i) = led_x0 + led_w/2 + (i - (led_n - 1)/2) * led_pitch;
dif_w = (led_n - 1) * led_pitch + led_win + 3;
led_pin_cy = led_y0 - led_pocket_clr + led_pin_y;                               // pin height
led_wy = led_pin_cy - led_pin_to_led;                                // centre of the LEDs
dif_h = min(led_win_h + 0.6, 2*(led_pin_cy - led_pin_d/2 - 0.2 - led_wy));  // diffuser plate between the pins and the edge
// internal button: cap at -btn_out, collar against the back of the plate
btn_collar_z = -btn_out + btn_l;
btn_plate_z0 = btn_collar_z - btn_plate_t;
// Axes: x to the right, y downward, z backwards (seen from the front).

module rbox(w, h, d, r) { linear_extrude(d) offset(r = r) offset(delta = -r) square([w, h]); }

// flexible hook that grips the edge of a board. (ex, ey) = point on the edge,
// ang = direction towards the board (0 = +x, 90 = +y...), ztop = top face of the board.
module board_hook(ex, ey, ang, ztop, w = hk_w) {
  zl = ztop - hk_up;                          // underside of the lip
  translate([ex, ey, 0]) rotate([0, 0, ang]) {
    translate([-hk_gap - hk_t, -w/2, zl - hk_lead]) cube([hk_t, w, S - zl + hk_lead + 0.01]);
    hull() {
      translate([-hk_gap - 0.01, -w/2, zl - 0.4]) cube([hk_lip + hk_gap + 0.01, w, 0.4]);
      translate([-hk_gap - 0.01, -w/2, zl - hk_lead]) cube([0.01, w, 0.01]);
    }
  }
}

// ============================ SHELL ============================
module shell() {
  difference() {
    union() {
      difference() {
        outer_shell();
        translate([wall, wall, front]) rbox(iw, ih, S, 0.8);
      }
      // screen side blocks: 2 on each side of the PCB (0.2 mm clearance), it no longer slides left to right
      for (sx = [0, 1]) for (yy = [py + 9, py + 30])
        translate([sx == 0 ? px - 0.2 - 1.2 : px + pcb_w + 0.2, yy, front - 0.01]) cube([1.2, 9, z_pcb_back + 1.5 - front + 0.01]);
      // LED bar pins (as on your support): they go through the holes of the PCB
      for (dx = [-1, 1]) translate([led_x0 + led_w/2 + dx*led_pin_dx, led_pin_cy, front - 0.01])
        cylinder(d = led_pin_d, h = led_back + 1.5 - front + 0.01);
      // button plate: the button screws onto it from the back, nut in front of the plate
      if (btn_on) {
        for (sy = [-1, 1]) translate([btn_cx - btn_pw/2, btn_cy + sy*7.2 - 0.8, front - 0.01]) cube([btn_pw, 1.6, btn_collar_z - front + 0.01]);
        translate([btn_cx - btn_pw/2, btn_cy - 8, btn_plate_z0]) cube([btn_pw, 16, btn_plate_t]);
      }
      // LED bar seat: frame around the PCB (LEDs against the diffuser)
      translate([0, 0, front - 0.01]) difference() {
        translate([led_x0 - led_pocket_clr - led_pocket_wall, led_y0 - led_pocket_clr - led_pocket_wall, 0])
          cube([led_w + 2*(led_pocket_clr + led_pocket_wall), led_h + 2*(led_pocket_clr + led_pocket_wall), led_back - 0.6 - front + 0.01]);
        translate([led_x0 - led_pocket_clr, led_y0 - led_pocket_clr, -1]) cube([led_w + 2*led_pocket_clr, led_h + 2*led_pocket_clr, 50]);
      }
      for (h = holes) translate([h[0], h[1], front - 0.01]) {
        cylinder(d = 4.4, h = glass_t + 0.01);
        if (use_pins) cylinder(d = hole_d - 0.4, h = glass_t + pcb_t - 0.2);
      }
    }
    // chamfered screen window
    hull() {
      translate([px + va_x, py + va_y, front - 0.01]) cube([va_w, va_h, 0.02]);
      translate([px + va_x - win_ch, py + va_y - win_ch, -0.01]) cube([va_w + 2*win_ch, va_h + 2*win_ch, 0.02]);
    }
    // LED windows
    for (i = [0 : led_n - 1]) translate([led_cx(i) - led_win/2, led_wy - led_win_h/2, -1]) cube([led_win, led_win_h, front + 2]);
    // recessed panel that frames the LEDs and the screen (the diffuser studs stand out in relief)
    translate([panel_in, panel_in, -0.01]) rbox(ow - 2*panel_in, py + va_y + va_h + win_ch + 3 - panel_in, panel_d + 0.01, panel_r);
    // vertical engraving in the strip on the left of the screen (reads from bottom to top)
    translate([ix(ox/2), btn_cy, -0.01]) linear_extrude(panel_d + engrave_d + 0.01) mirror([0, 1, 0]) rotate([0, 0, 90])
      text(logo, size = 3.2, font = font_b, halign = "center", valign = "center");
    // USB-C: notch adjusted to the plug (open towards the back) + passage for the moulded plug
    translate([c3_cx - usb_rw/2, oh - wall - 0.01, usb_z - usb_rh/2]) cube([usb_rw, usb_over + 0.01, S]);
    hull() for (dx = [-1, 1])
      translate([c3_cx + dx*(plug_w/2 - plug_h/2), oh - wall + usb_over, usb_z]) rotate([-90, 0, 0]) cylinder(d = plug_h, h = wall);
    // cable exit 7 x 3 (top wall, closed by the cover)
    translate([ix(ox + cable_x) - cable_w/2, -1, S - cable_h]) cube([cable_w, wall + 2, cable_h + 1]);
    // screw-in button in the face
    if (btn_on) {
      translate([btn_cx, btn_cy, -1]) cylinder(d = btn_front_d, h = front + 2);
      translate([btn_cx, btn_cy, -0.01]) cylinder(d1 = btn_front_d + 1.2, d2 = btn_front_d, h = 0.6);   // small chamfer
      translate([btn_cx, btn_cy, btn_plate_z0 - 1]) cylinder(d = btn_hole, h = btn_plate_t + 2);         // hole of the plate
    }
    // clip windows
    for (x = [-1, ow - wall - 1]) for (ty = tab_y)
      translate([x, iy(oy + ty) - tab_w/2 - 0.2, S - tab_len - 0.2]) cube([wall + 2, tab_w + 0.4, tab_len - 3.2 + 0.2]);
  }
}

// ========================== COVER ==========================
module outer_shell() {
  hull() {
    translate([front_ch, front_ch, 0]) rbox(ow - 2*front_ch, oh - 2*front_ch, 0.01, r_out - front_ch);
    translate([0, 0, front_ch]) rbox(ow, oh, S - front_ch, r_out);
  }
}

module lid_plate() {
  difference() {
    hull() {
      translate([0, 0, S]) rbox(ow, oh, lid_t - back_ch, r_out);
      translate([back_ch, back_ch, S + lid_t - 0.01]) rbox(ow - 2*back_ch, oh - 2*back_ch, 0.01, r_out - back_ch);
    }
    // engraving on the back (reads correctly when the enclosure is viewed from behind, top up)
    translate([ow/2, oh/2, S + lid_t - engrave_d]) linear_extrude(engrave_d + 0.01) rotate([0, 0, 180]) {
      translate([0, 5]) text("MINI", size = 3, font = font_r, halign = "center", valign = "center", spacing = 1.3);
      translate([0, -1]) text(logo, size = 4.6, font = font_b, halign = "center", valign = "center");
      translate([0, -7]) text("CAN DASH", size = 2, font = font_r, halign = "center", valign = "center", spacing = 1.3);
    }
  }
}

module cover() {
  lid_plate();
  // clips
  for (side = [0, 1]) for (ty = tab_y) {
    x = side == 0 ? wall + 0.15 : ow - wall - 0.15 - tab_t;
    y0 = iy(oy + ty) - tab_w/2;
    translate([x, y0, S - tab_len]) cube([tab_t, tab_w, tab_len + 0.01]);
    hx = side == 0 ? x - hook : x + tab_t;
    hull() {
      translate([hx, y0, S - 4.6]) cube([hook, tab_w, 1.2]);
      translate([side == 0 ? x - 0.01 : x + tab_t, y0, S - tab_len]) cube([0.01, tab_w, 0.01]);
    }
  }

  // columns that press the LED bar against the diffuser
  for (dx = [-1, 1]) translate([led_x0 + led_w/2 + dx*led_pitch*1.5, led_y0 + led_h/2 - 0.5, led_back]) cylinder(d = 3.6, h = S - led_back + 0.01);
  // columns that press the screen
  for (h = holes) translate([h[0], h[1], z_pcb_back]) cylinder(d = 4.4, h = S - z_pcb_back + 0.01);

  // ----- ESP32-C3 -----
  translate([c3_cx - 3, c3_y0 + 1, S - c3_raise]) cube([6, c3_l - 2, c3_raise + 0.01]);      // spacer
  translate([c3_cx - 3.4, c3_y0 - 1.5, c3_top - 0.5]) cube([6.8, 1.2, S - c3_top + 0.51]);        // top stop
  for (s = [-1, 1]) {
    board_hook(c3_cx + s*5.2, c3_y0, 90, c3_top, 2.4);   // hooks on the antenna side (between the antenna and the pads)
    translate([c3_cx + s*(c3_w/2 + 0.35) + (s < 0 ? -1.2 : 0), c3_y1 - 6, c3_top - 0.5])      // guides on the USB side
      cube([1.2, 6, S - c3_top + 0.51]);
  }

  // ----- CAN module -----
  translate([can_x0 + 6, can_y0 + 2.5, S - can_raise]) cube([12, can_h - 5, can_raise + 0.01]);  // spacer
  translate([can_x0 + can_w + 0.35, can_y0 + can_h/2 - 2, can_top - 0.5])                        // right stop
    cube([1.2, 4, S - can_top + 0.51]);
  for (hx = [ix(ox + 11), ix(ox + 24)]) board_hook(hx, can_y0, 90, can_top);                              // top edge
  for (hx = [ix(ox + 10), ix(ox + 17)]) board_hook(hx, can_y0 + can_h, -90, can_top);                      // bottom edge
}

// ========================== DIFFUSER ==========================
// Plate placed against the inside of the face + one stud in each LED window.
// Print in white or translucent PLA/PETG.
module diffuser() {
  dw = min(led_w - 0.4, dif_w);
  translate([led_x0 + led_w/2 - dw/2, led_wy - dif_h/2, front]) cube([dw, dif_h, dif_t]);
  for (i = [0 : led_n - 1])
    translate([led_cx(i) - led_win/2 + dif_clr, led_wy - led_win_h/2 + dif_clr, 0])
      cube([led_win - 2*dif_clr, led_win_h - 2*dif_clr, front + 0.01]);
}

// ============================ OUTPUT ============================
if (part == "shell") shell();
else if (part == "cover") translate([0, oh, S + lid_t]) rotate([180, 0, 0]) cover();
else if (part == "diffuser") translate([0, 0, front + dif_t]) rotate([180, 0, 0]) diffuser();
// quick test pieces (a few minutes) to print BEFORE the full shell
else if (part == "test_led") intersection() { shell(); translate([-1, -1, -1]) cube([ow + 2, led_y0 + led_h + led_pocket_clr + led_pocket_wall + 1.5, led_back + 2.6]); }
else if (part == "test_screen") intersection() { shell(); translate([-1, py - 1.5, -1]) cube([ow + 2, pcb_h + 3, z_pcb_back + 2.6]); }
else if (part == "print") {
  shell();
  translate([ow + 6, oh, S + lid_t]) rotate([180, 0, 0]) cover();
  translate([0, -6, front + dif_t]) rotate([180, 0, 0]) diffuser();
} else if (part == "assembly") {
  color("#2b3a55") shell();
  color("#f4f6fa") diffuser();
  color("#c9d3e6", 0.9) translate([0, 0, 4]) cover();
}
