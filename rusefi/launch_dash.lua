-- =====================================================================
--  Mini TiagDash -> rusEFI (uaEFI): launch control armed from the dash
--
--  Paste it in TunerStudio: Advanced -> Lua Script, then "Burn".
--  rusEFI settings (Launch Control):
--    Launch Control          : Enabled
--    Activation Mode         : Lua
--    Launch RPM, Speed Threshold, TPS... : as usual, the ECU decides,
--    the dash only arms it.
--
--  The dash sends frame 0x6A0 every 100 ms:
--    byte 0 = 1 armed / 0 disarmed, byte 1 = counter.
--  Safety: no frame for 0.5 s (dash off, cable unplugged) -> launch disarmed.
--
--  Functions checked in the uaEFI firmware release 2026-08-12
--  (canRxAdd, onCanRx, setTickRate, onTick, Timer, setLaunchTrigger).
--  Check: the gauge "luaLaunchState" goes to 1 when the dash is armed.
-- =====================================================================

DASH_LAUNCH_ID = 0x6A0     -- same value as LAUNCH_CAN_ID in the dash
TIMEOUT_S      = 0.5

armed = false
lost = Timer.new()
lost:reset()

function onCanRx(bus, id, dlc, data)
  if id == DASH_LAUNCH_ID then
    armed = (data[1] == 1)
    lost:reset()
  end
end

canRxAdd(DASH_LAUNCH_ID)
setTickRate(20)

function onTick()
  if lost:getElapsedSeconds() > TIMEOUT_S then
    armed = false
  end
  setLaunchTrigger(armed and 1 or 0)   -- the firmware expects a number (1 / 0)
end
