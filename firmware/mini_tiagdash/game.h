// "Tiag Shift" game built into the Mini TiagDash (a one-button 402 m drag race).
// Started from the dash with 7 quick clicks (when the car is stopped).
#pragma once
#include <U8g2lib.h>
#include <Adafruit_NeoPixel.h>

namespace game {
  // call once in setup(), with the dash screen and LED bar
  void begin(U8G2 &display, Adafruit_NeoPixel &leds, int ledCount);
  // starts the game (title screen)
  void start();
  // true while the game runs (the dash draws nothing during that time)
  bool active();
  // call on every pass of loop() while the game runs
  // buttonDown = raw button state (true = pressed)
  void loop(bool buttonDown);
}
