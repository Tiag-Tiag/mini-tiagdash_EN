# Mini TiagDash

A small CAN dashboard for **rusEFI (uaEFI)** and **MaxxECU**, built around an **ESP32-C3 SuperMini**: 1.5" OLED screen, LED shift light, launch control from the button, settings over WiFi.

> **Status: working prototype.** Tested on the bench and in simulation, not yet tested in a car.

> 🇫🇷 **Version française :** [mini-tiagdash](https://github.com/Tiag-Tiag/mini-tiagdash)

| 1DIN faceplate (in place of the radio) | Compact enclosure, flat screen | Upright enclosure, diffuser |
|:---:|:---:|:---:|
| ![1DIN faceplate](images/1din_rendu.png) | ![Compact enclosure](images/couche_rendu.png) | ![Upright enclosure](images/debout_rendu.png) |
| 2 × 8 LEDs, hidden touch button, clips into a 1DIN opening | Ultra-compact, 8 LEDs above the screen | 8 LEDs behind a diffuser |

---

## Features

- 🖥️ **1.5" 128 × 128 OLED screen**: several pages (RPM, temperatures, AFR, pressures…), 90° rotation.
- 🚨 **Per-signal alarms** with high and low thresholds: the bar blinks at the bottom of the screen and the LEDs turn red.
- 💡 **Shift light** of 8 or 16 LEDs. At 16 LEDs, by default: 3 green, 3 yellow and 2 red per bar, with a fade on the current LED.
- 🏁 **"WATATA" launch control**, armed from the dash button over CAN, no extra wire.
- 🌙 **Night mode**: dimmer screen and LEDs (long press).
- 📶 **Settings over WiFi** from your phone: pages, signals, alarms, brightness, LED bar and ECU.
- 🚌 **CAN 500 kbit/s** with rusEFI and MaxxECU profiles. Signals are defined like in a DBC file (start bit, length, Intel or Motorola).
- 🎮 **Hidden game "Tiag Shift"**, only while stopped.
- 🖨️ **Printable enclosures**: 1DIN faceplate, compact enclosure and diffuser enclosure.

## Preview

![Dash simulator](images/dash_simulator.png)

The simulator uses the same display code as the firmware. It is `firmware/mini_tiagdash/simulator.html`, to open in a browser.

## Hardware

| Part | Details | Where to buy |
|---|---|---|
| Microcontroller | ESP32-C3 SuperMini (USB-C, pins not soldered) | [Amazon, pack of 2](https://www.amazon.fr/dp/B0HP3QZZBG) |
| Screen | OLED SH1107 1.5" 128 × 128, **I²C 4-pin** version (VCC, GND, SCL, SDA) | |
| CAN transceiver | SN65HVD230 / VP230 (3.3 V), small module 16.1 × 14.5 mm | [Amazon, pack of 5](https://www.amazon.fr/dp/B0CPJ6HW9K) |
| LED bar | Bar of 8 WS2812B LEDs (1 bar, or 2 chained for the 1DIN faceplate) | [Amazon, pack of 6](https://www.amazon.fr/dp/B0GYV9BNZS) |
| Button | **TTP223** touch sensor (1DIN faceplate), **or** 2-wire push button | [Amazon TTP223, pack of 5](https://www.amazon.fr/dp/B0HPGLF5WS) |
| Power | **Mini 560, 5 V version** converter (12 V → 5 V) | [Amazon, pack of 6](https://www.amazon.fr/dp/B0H982LHPP) |
| Misc | 330 Ω resistor on the LED data line, 1 A fuse on +12 V | |

## Wiring

```
                    +--------------------------+
   +12V IGN --fuse 1A--> buck 12V->5V --+5V-->| 5V                        |
   Car GND ------------------------GND-->| G                         |
                                             |     ESP32-C3 SuperMini    |
   OLED  VCC <------------------------------ | 3V3                       |
   OLED  GND <------------------------------ | G                         |
   OLED  SDA <------------------------------ | GPIO 4                    |
   OLED  SCL <------------------------------ | GPIO 5                    |
                                             |                           |
   SN65HVD230  3V3/GND <-------------------- | 3V3 / G                   |
   SN65HVD230  CTX <------------------------ | GPIO 1                    |
   SN65HVD230  CRX ------------------------> | GPIO 0                    |
   SN65HVD230  CANH/CANL <---> ECU CAN bus                               |
                                             |                           |
   Button -------------------------- GPIO 3  and  G                       |
   LED WS2812  DIN <---- 330 ohms ---------- | GPIO 10                   |
   LED WS2812  5V / GND <-- buck 5V output / GND                         |
                    +--------------------------+
```

| Part | Part pin | SuperMini pin |
|---|---|---|
| Power | buck 5 V output / GND | **5V** / **G** |
| OLED screen | VCC / GND / SDA / SCL | **3V3** / **G** / **GPIO 4** / **GPIO 5** |
| SN65HVD230 | 3V3 / GND | **3V3** / **G** |
| SN65HVD230 | **CTX** / **CRX** | **GPIO 1** / **GPIO 0** |
| SN65HVD230 | CANH / CANL | ECU CAN bus |
| Push button | one leg / the other | **GPIO 3** / **G** (internal pull-up) |
| TTP223 touch button | VCC / GND / I/O | **3V3** / **G** / **GPIO 3**, bridge A soldered, bridge B open |
| LED bar | 5V / GND | buck 5 V output / GND |
| LED bar | DIN | **GPIO 10**, through 330 Ω |
| 2 bars (1DIN faceplate) | DOUT of the left one | DIN of the right one |

**Good to know:**
- Don't connect anything to **GPIO 2, 8 and 9**: they are boot pins of the ESP32-C3.
- Power the LEDs from the buck's 5 V, **not** from the SuperMini's 3V3 pin.
- Don't swap **CTX** and **CRX**: the bus then goes into "BUS OFF".
- The screen pin order differs between models ("GND VCC SCL SDA" or "VCC GND SCL SDA"): follow the silkscreen on your board.

### Car side

| Dash wire | Where to connect |
|---|---|
| +12 V | +12 V **ignition-switched** (after the key), with a **1 A fuse** |
| GND | solid ground, ideally the ECU's ground |
| CAN H / CAN L | CAN H / CAN L of the ECU (MaxxECU: **grey** = CAN H, **pink** = CAN L) |

- Twist **CAN H** and **CAN L** together.
- **Termination**: 120 Ω at each end of the bus. Many SN65HVD230 modules have one soldered on: remove it if your bus is already terminated at both ends. With an ohmmeter, engine off, between CAN H and CAN L you should read **≈ 60 Ω**.

## Folder layout

```
firmware/mini_tiagdash/      Arduino program: open mini_tiagdash.ino
  web/                       web page sources (build.ps1 generates config_page.h)
  game.cpp / game.h          "Tiag Shift" game
  simulator.html             dash simulator, open in a browser
  config_preview.html        preview of the configuration page
rusefi/
  launch_dash.lua            Lua script for the uaEFI (launch control)
enclosures/
  1din/                      1DIN faceplate, clips into the radio opening
  compact/                   compact enclosure, flat screen
  upright/                   enclosure with diffuser, upright screen
docs/
  Mini_TiagDash_User_Guide.pdf
images/                      images for this README
```

## Installation

### Requirements
- **Arduino IDE** (1.8.x or 2.x) and a USB-C cable.
- **"esp32" core by Espressif**, version 3.x.
- Libraries **U8g2** (olikraus), **ArduinoJson** (Benoit Blanchon, v7) and **Adafruit NeoPixel** (Adafruit).

### Uploading the program
1. Open `firmware/mini_tiagdash/mini_tiagdash.ino`. The folder must keep the name `mini_tiagdash`.
2. **Tools** menu:

   | Setting | Value |
   |---|---|
   | Board | **ESP32C3 Dev Module** |
   | USB CDC On Boot | **Enabled** |
   | Partition Scheme | **Huge APP (3MB No OTA/1MB SPIFFS)** |

3. Plug the SuperMini in via USB-C and upload. The very first compile takes several minutes, that's normal.

## First use

1. Press the button **5 times quickly**: the screen shows the **`Mini-TiagDash`** network and its password.
2. Connect your phone to this network, then open **http://192.168.4.1**.
3. Set up the pages, CAN signals, alarms, brightness, LED bar and ECU.
4. Click **Save and turn WiFi off**.

> **Change the WiFi password** (`tiagdash` by default) as soon as you first use it: this repository is public.

## Button controls

| Action | Effect |
|---|---|
| 1 click | Next page |
| Long press | Night mode |
| 3 quick clicks | Screen rotated 90° (remembered) |
| 5 quick clicks | Setup WiFi ON / OFF |
| 7 quick clicks (while stopped) | "Tiag Shift" game. Long press to return to the dash. |
| **1 click, then press and hold** | **Launch control active as long as you hold the button** |

## Launch control "WATATA"

You click once, then press again and hold. After 0.25 s:
- "**WATATA ACTIVE**" shows in large letters;
- the **3 LEDs on each side of the screen blink red**.

**Release the button: the launch is cut.**

The dash sends CAN frame **`0x6A0`** every 100 ms (byte 0 = 1 armed / 0 disarmed). It only **arms** the launch: RPM, speed and throttle are still managed by the uaEFI, the dash never cuts the ignition.

**On the uaEFI (TunerStudio):**
1. Launch Control: **Enabled**, **Activation Mode: `Lua`**.
2. Advanced → Lua Script: paste [`rusefi/launch_dash.lua`](rusefi/launch_dash.lua), then **Burn**.
3. Check: the **`luaLaunchState`** gauge goes to 1 while you hold the button, and back to 0 when you release it.

If the uaEFI stops receiving the frame for 0.5 s (dash unplugged), the script cuts the launch. Tested with the uaEFI firmware of 12 August 2026.

## Configuring the ECU

### rusEFI / uaEFI (TunerStudio)
- Enable CAN broadcast, **base ID 512 (0x200)**, **500 kbit/s**.

### MaxxECU (MTune)
- CAN outputs: **"MaxxECU default"** protocol V1.3 (IDs 0x520 to 0x542), **500 kbit/s**.
- Firmware **1.135 or newer** for oil pressure and temperature, fuel pressure and engaged gear.
- DSG gearbox (VAG): MaxxECU recommends V1.2 because of an ID conflict.

The dash can be set up for either one: `ECU_PRESET` in the `.ino`, or the **ECU** section of the web page. The WATATA launch is designed for rusEFI / uaEFI; it is not tested on MaxxECU.

## Program settings

At the top of `mini_tiagdash.ino`:

| Setting | Values | Role |
|---|---|---|
| `ECU_PRESET` | 0 / 1 | 0 = rusEFI (uaEFI), 1 = MaxxECU |
| `DISPLAY_VARIANT` | 0 / 1 / 2 | SH1107 screen variant, change it if the image is shifted |
| `LAUNCH_CAN` | 1 / 0 | 1 = launch from the dash, 0 = the dash never transmits anything on the bus |
| `LAUNCH_CAN_ID` | `0x6A0` | ID of the launch frame, same in the Lua script |
| `LAUNCH_HOLD_MS` | 250 | Press duration before the launch is armed |
| `LED_BAR_REVERSE` | 1 / 0 | 1 = bars wired with the 1st LED on the screen side (1DIN faceplate), 0 = wired edge → screen → edge |
| `I2C_CLOCK` | 800000 | 400000 if the screen shows artifacts |

The pages, the LED bar and the ECU can also be set on the web page, which saves to the dash. A configuration already saved keeps its old values: redo the setting once on the page.

## 3D-printed enclosures

OpenSCAD sources (`.scad`), ready-to-print STLs. **Always print the `test_*.stl` pieces first**: a few minutes each, to check the dimensions before printing the full part.

### 1DIN faceplate: `enclosures/1din/`

![1DIN faceplate](images/1din_facade.png)

- Fits an ISO opening of **182 × 53 mm**. The frame overlaps by 3 mm all around. **4 clips** go behind the dashboard plastic (2 mm by default, adjustable with `panel_t`).
- Test pieces: `test_clip.stl` (3 clips for 1.6 / 2.0 / 2.5 mm), `test_frame.stl` (the faceplate in the opening), `test_touch.stl` (the touch button).
- `faceplate.stl`: front face, print flat on the bed. **PETG** recommended for the clips.
- `back.stl`: screwed on with **6 M2 × 6 screws**. It holds the C3, the Mini 560 converter and the CAN module.
- TTP223 touch button hidden at the bottom left, under 1.2 mm of plastic: touch the engraved circle.
- Wire exit of 11 × 6 mm. The C3's USB-C plugs in through a slot at the bottom, with the faceplate pulled out of the dashboard.

| Exploded view | Back, inside |
|:---:|:---:|
| ![Exploded view](images/1din_eclatee.png) | ![Back](images/1din_dos.png) |

### Compact enclosure, flat screen: `enclosures/compact/`

Ultra-compact, about 60 × 51 × 16 mm. The screen is rotated 90° (3 clicks) and the LEDs have no diffuser. Test pieces: `test_led.stl` and `test_screen.stl`.

| Inside | Components |
|:---:|:---:|
| ![Inside](images/couche_interieur.png) | ![Components](images/couche_composants.png) |

### Upright enclosure, diffuser: `enclosures/upright/`

About 64 × 66 × 16 mm. LED bar on top, behind a diffuser (`diffuser.stl`, print in white or translucent). Test pieces: `test_led.stl` and `test_screen.stl`.

![Inside](images/debout_interieur.png)

## Troubleshooting

| Symptom | Likely cause |
|---|---|
| "BUS OFF", then "STOPPED" in a loop | No ECU powered on the bus (normal on the bench), **CTX and CRX swapped** (CTX → GPIO 1, CRX → GPIO 0), or CAN H / CAN L swapped |
| Image shifted on the screen | Change `DISPLAY_VARIANT` (0, 1 or 2) |
| Bars fill up backwards | Set `LED_BAR_REVERSE` to match your wiring |
| Touch button works backwards | Bridge A soldered, bridge B open |
| A setting doesn't change | The saved configuration keeps the old values: redo the setting on the web page |
| Very long compile | Normal the first time, the next ones are faster |
| Touch button a bit slow | The sensor takes about 60 ms, up to 220 ms after a period without touch |

## Known limits

- **Not yet tested in a car.**
- The touch button has a variable response delay (60 to 220 ms).
- The setup WiFi turns off after 10 minutes without a connected device.
- The launch never cuts the ignition: the uaEFI decides the conditions.
- The default WiFi password is public, change it.
- The 2.42" 128 × 64 screen is not supported yet.

## Libraries used

| Library | Author | Role |
|---|---|---|
| U8g2 | olikraus | Drawing on the SH1107 OLED |
| Adafruit NeoPixel | Adafruit | Driver for the WS2812B LEDs |
| ArduinoJson | Benoit Blanchon | Configuration in JSON format |
| Arduino ESP32 core | Espressif | ESP32-C3 support |
| CAN protocols | rusEFI, MaxxECU | Frame IDs and format |

Each library keeps its author's license.

## License

Personal project, **license to be decided**. Until there is a `LICENSE` file, the code is visible but may not be reused freely.
