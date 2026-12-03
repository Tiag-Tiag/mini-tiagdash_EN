// =====================================================================
//  Mini TiagDash enclosure  -  COMPACT version (screen lying flat at 90 deg)
//  OLED SH1107 1.5" (PCB 34 x 47) lying at 90 deg + 8-LED bar above it,
//  no diffuser (the LEDs sit flush in their windows), ESP32-C3 SuperMini
//  and SN65HVD230 CAN module (Waveshare) at the back, remote button on a cable.
//
//  2 parts that clip together: SHELL (front face + walls) and COVER (back).
//  - LED bar: 2 shouldered pins (dimensions taken from your "Neopixel Stick Bar 8" support)
//  - screen: 4 pads + 4 side blocks, held by 4 columns of the cover
//  - C3 and CAN: clipped onto the cover (flexible hooks), USB-C at the bottom
//  - Software: set the display to 90 deg (3 clicks, or DISPLAY_ROTATION U8G2_R1)
//
//  STL: part = "shell", "cover", "test_led", "test_screen", then F6 and F7.
//  Printing: shell front face on the bed, cover lying flat on the bed.
// =====================================================================

part = "assembly";   // "assembly", "shell", "cover", "print", "test_led", "test_screen"

// ---------------- clearances and thicknesses ----------------
clr    = 0.3;    // clearance around the screen PCB
wall   = 1.6;
front  = 1.6;
lid_t  = 1.6;
depth  = 14;     // screen + C3, as tight as possible
r_out  = 3.0;
front_ch = 1.2;  // chamfer of the front edge
back_ch  = 1.0;
win_ch   = 1.5;  // chamfer of the screen window
engrave_d = 0.5;
font_b = "Liberation Sans:style=Bold";
font_r = "Liberation Sans";
logo   = "TIAGDASH";

// ---------------- OLED screen (dimensions of the upright module, as on its drawing) ----------------
pcb_w = 34;  pcb_h = 47;  pcb_t = 1.6;  glass_t = 1.5;
va = 28.86;  va_x = 2.57;  va_y = 5.90;           // visible area, from the top-left corner
glass_x = 0.1;  glass_y = 5.0;  glass_w = 33.8;  glass_h = 36.5;
hole_in = 2.6;
oled_back = 3.0;
// lying at 90 deg: the top of the module (connector) points LEFT

// ---------------- LED bar (dimensions of your Base + Top support) ----------------
led_pk_w = 56.98;  led_pk_h = 12.28;     // PCB seat
led_pin_d = 1.76;  led_pin_dx = 13.97;   // pins: diameter, half spacing (27.94)
led_pin_y = 9.49;                        // pins, from the top edge of the seat
led_pin_sh = 3.0;                        // shoulder around the pins (the PCB rests on it)
led_raise = 0.8;                         // PCB 0.8 mm from the face (leaves room for the small components)
led_t = 1.6;  led_n = 8;  led_pitch = 7.112;  led_pin_to_led = 4.84;
led_win = 6.27;                          // windows, as on your cover
led_pocket_clr = 0.2;  led_pocket_wall = 0.6;

// ---------------- ESP32-C3 / CAN ----------------
c3_w = 18.0;  c3_l = 22.5;  c3_t = 1.0;  c3_raise = 1.5;
usb_rw = 9.2;  usb_rh = 3.4;  usb_over = 0.8;  plug_w = 12.5;  plug_h = 7.0;
c3_x = 30.5;                     // left edge of the C3 (inside)
can_w = 23.24;  can_h = 10.24;  can_t = 1.6;  can_pins = 3.68;  can_raise = 1.5;
can_x = 16 + can_pins;           // left edge of the CAN PCB (inside)
can_y = 13.5;                    // top edge of the CAN PCB (inside)

// ---------------- cable, clips, hooks ----------------
cable_w = 7;  cable_h = 3;  cable_x = 46;      // cable exit (top wall), centre measured from the inside left edge
tab_w = 6;  tab_t = 1.2;  tab_len = 5.5;  hook = 0.6;
tab_y = [18, 40];                              // measured from the top of the inside
hk_w = 3;  hk_t = 1.0;  hk_lip = 0.45;  hk_gap = 0.35;  hk_up = 0.25;  hk_lead = 1.4;

// ======================= computed values =======================
$fn = 48;
led_w = led_pk_w - 2*led_pocket_clr;  led_h = led_pk_h - 2*led_pocket_clr;
led_zone = led_pk_h + 0.2 + led_pocket_wall + 0.3;   // strip at the top
iw = led_pk_w + 0.2;                                 // the width is that of the LED bar
ih = led_zone + pcb_w + 2*clr;                       // compact screen: 34 high
ow = iw + 2*wall;  oh = ih + 2*wall;  S = depth;
function ix(x) = wall + x;
function iy(y) = wall + y;
// compact screen: top-left corner of the PCB (inside the box), visible area centred across the width
mx0 = ow/2 - (va_y + va/2);
my0 = iy(led_zone + clr);
function P(xl, yl) = [mx0 + yl, my0 + (pcb_w - xl)];  // upright module coordinates -> box
holes = [P(hole_in, hole_in), P(pcb_w - hole_in, hole_in), P(hole_in, pcb_h - hole_in), P(pcb_w - hole_in, pcb_h - hole_in)];
va_x0 = mx0 + va_y;  va_y0 = my0 + (pcb_w - va_x - va);   // visible area inside the box
z_pcb_back = front + glass_t + pcb_t;
// LED bar
led_x0 = ix((iw - led_w) / 2);  led_y0 = iy(0.2 + led_pocket_clr);
led_front = front + led_raise;  led_back = led_front + led_t;
function led_cx(i) = led_x0 + led_w/2 + (i - (led_n - 1)/2) * led_pitch;
led_pin_cy = led_y0 - led_pocket_clr + led_pin_y;
led_wy = led_pin_cy - led_pin_to_led;
// C3
c3_x0 = ix(c3_x);  c3_cx = c3_x0 + c3_w/2;
c3_y1 = iy(ih) - 0.1;  c3_y0 = c3_y1 - c3_l;
c3_top = S - c3_raise - c3_t;  usb_z = c3_top - usb_rh/2 + 0.1;
// CAN
can_x0 = ix(can_x);  can_y0 = iy(can_y);  can_top = S - can_raise - can_t;
// Axes: x to the right, y downward, z backwards (seen from the front).

module rbox(w, h, d, r) { linear_extrude(d) offset(r = r) offset(delta = -r) square([w, h]); }

module board_hook(ex, ey, ang, ztop, w = hk_w) {
  zl = ztop - hk_up;
  translate([ex, ey, 0]) rotate([0, 0, ang]) {
    translate([-hk_gap - hk_t, -w/2, zl - hk_lead]) cube([hk_t, w, S - zl + hk_lead + 0.01]);
    hull() {
      translate([-hk_gap - 0.01, -w/2, zl - 0.4]) cube([hk_lip + hk_gap + 0.01, w, 0.4]);
      translate([-hk_gap - 0.01, -w/2, zl - hk_lead]) cube([0.01, w, 0.01]);
    }
  }
}

module outer_shell() {
  hull() {
    translate([front_ch, front_ch, 0]) rbox(ow - 2*front_ch, oh - 2*front_ch, 0.01, r_out - front_ch);
    translate([0, 0, front_ch]) rbox(ow, oh, S - front_ch, r_out);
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
      // screen: pads under the 4 holes + left/right blocks
      for (h = holes) translate([h[0], h[1], front - 0.01]) cylinder(d = 4.4, h = glass_t + 0.01);
      for (sx = [0, 1]) for (yy = [my0 + 8, my0 + 20])
        translate([sx == 0 ? mx0 - 0.2 - 1.2 : mx0 + pcb_h + 0.2, yy, front - 0.01]) cube([1.2, 6, z_pcb_back + 1.5 - front + 0.01]);
      // LED bar: shouldered pins + frame (left, right and bottom sides; the top is the wall)
      for (dx = [-1, 1]) translate([led_x0 + led_w/2 + dx*led_pin_dx, led_pin_cy, front - 0.01]) {
        cylinder(d = led_pin_sh, h = led_raise + 0.01);
        cylinder(d = led_pin_d, h = led_raise + led_t + 1.5 + 0.01);
      }
      translate([0, 0, front - 0.01]) difference() {
        translate([led_x0 - led_pocket_clr - led_pocket_wall, led_y0 - led_pocket_clr - led_pocket_wall, 0])
          cube([led_w + 2*(led_pocket_clr + led_pocket_wall), led_h + 2*(led_pocket_clr + led_pocket_wall), led_back - 0.6 - front + 0.01]);
        translate([led_x0 - led_pocket_clr, led_y0 - led_pocket_clr, -1]) cube([led_w + 2*led_pocket_clr, led_h + 2*led_pocket_clr, 50]);
      }
    }
    // chamfered screen window
    hull() {
      translate([va_x0, va_y0, front - 0.01]) cube([va, va, 0.02]);
      translate([va_x0 - win_ch, va_y0 - win_ch, -0.01]) cube([va + 2*win_ch, va + 2*win_ch, 0.02]);
    }
    // LED windows (the LEDs are directly visible)
    for (i = [0 : led_n - 1]) translate([led_cx(i) - led_win/2, led_wy - led_win/2, -1]) cube([led_win, led_win, front + 2]);
    // USB-C (bottom wall)
    translate([c3_cx - usb_rw/2, oh - wall - 0.01, usb_z - usb_rh/2]) cube([usb_rw, usb_over + 0.01, S]);
    hull() for (dx = [-1, 1])
      translate([c3_cx + dx*(plug_w/2 - plug_h/2), oh - wall + usb_over, usb_z]) rotate([-90, 0, 0]) cylinder(d = plug_h, h = wall);
    // cable exit 7 x 3 (top wall, closed by the cover)
    translate([ix(cable_x) - cable_w/2, -1, S - cable_h]) cube([cable_w, wall + 2, cable_h + 1]);
    // clip windows
    for (x = [-1, ow - wall - 1]) for (ty = tab_y)
      translate([x, iy(ty) - tab_w/2 - 0.2, S - tab_len - 0.2]) cube([wall + 2, tab_w + 0.4, tab_len - 3.2 + 0.2]);
  }
}

// ============================ COVER ============================
module lid_plate() {
  difference() {
    hull() {
      translate([0, 0, S]) rbox(ow, oh, lid_t - back_ch, r_out);
      translate([back_ch, back_ch, S + lid_t - 0.01]) rbox(ow - 2*back_ch, oh - 2*back_ch, 0.01, r_out - back_ch);
    }
    translate([ow/2, oh/2, S + lid_t - engrave_d]) linear_extrude(engrave_d + 0.01) rotate([0, 0, 180]) {
      translate([0, 4]) text("MINI", size = 2.8, font = font_r, halign = "center", valign = "center", spacing = 1.3);
      translate([0, -2]) text(logo, size = 4.4, font = font_b, halign = "center", valign = "center");
    }
  }
}

module cover() {
  lid_plate();
  for (side = [0, 1]) for (ty = tab_y) {
    x = side == 0 ? wall + 0.15 : ow - wall - 0.15 - tab_t;
    y0 = iy(ty) - tab_w/2;
    translate([x, y0, S - tab_len]) cube([tab_t, tab_w, tab_len + 0.01]);
    hx = side == 0 ? x - hook : x + tab_t;
    hull() {
      translate([hx, y0, S - 4.6]) cube([hook, tab_w, 1.2]);
      translate([side == 0 ? x - 0.01 : x + tab_t, y0, S - tab_len]) cube([0.01, tab_w, 0.01]);
    }
  }
  // columns: LED bar and screen
  for (dx = [-1, 1]) translate([led_x0 + led_w/2 + dx*led_pitch*1.5, led_y0 + led_h/2 - 0.5, led_back]) cylinder(d = 3.6, h = S - led_back + 0.01);
  for (h = holes) translate([h[0], h[1], z_pcb_back]) cylinder(d = 4.4, h = S - z_pcb_back + 0.01);
  // ----- ESP32-C3 -----
  translate([c3_cx - 3, c3_y0 + 1, S - c3_raise]) cube([6, c3_l - 2, c3_raise + 0.01]);
  translate([c3_cx - 3.4, c3_y0 - 1.5, c3_top - 0.5]) cube([6.8, 1.2, S - c3_top + 0.51]);
  for (s = [-1, 1]) {
    board_hook(c3_cx + s*5.2, c3_y0, 90, c3_top, 2.4);
    translate([c3_cx + s*(c3_w/2 + 0.35) + (s < 0 ? -1.2 : 0), c3_y1 - 6, c3_top - 0.5]) cube([1.2, 6, S - c3_top + 0.51]);
  }
  // ----- CAN module -----
  translate([can_x0 + 6, can_y0 + 2.5, S - can_raise]) cube([12, can_h - 5, can_raise + 0.01]);
  translate([can_x0 + can_w + 0.35, can_y0 + can_h/2 - 2, can_top - 0.5]) cube([1.2, 4, S - can_top + 0.51]);
  for (hx = [can_x0 + 5, can_x0 + 18]) board_hook(hx, can_y0, 90, can_top);
  for (hx = [can_x0 + 4, can_x0 + 9]) board_hook(hx, can_y0 + can_h, -90, can_top);
}

// ============================ OUTPUT ============================
if (part == "shell") shell();
else if (part == "cover") translate([0, oh, S + lid_t]) rotate([180, 0, 0]) cover();
else if (part == "test_led") intersection() { shell(); translate([-1, -1, -1]) cube([ow + 2, led_y0 + led_h + 2, led_back + 2.6]); }
else if (part == "test_screen") intersection() { shell(); translate([-1, my0 - 1.5, -1]) cube([ow + 2, pcb_w + 3, z_pcb_back + 2.6]); }
else if (part == "print") {
  shell();
  translate([ow + 6, oh, S + lid_t]) rotate([180, 0, 0]) cover();
} else if (part == "assembly") {
  color("#2b3a55") shell();
  color("#c9d3e6", 0.9) translate([0, 0, 4]) cover();
}
