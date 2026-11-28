-- ╭──────────────────────────────────────────────────────────────────────────╮
-- │                                                                          │
-- │   M O N I T O R S                                                        │
-- │   displays · resolution and layout                                       │
-- │                                                                          │
-- │   github.com/andreumassanet/impasto                                      │
-- │                                                                          │
-- ╰──────────────────────────────────────────────────────────────────────────╯

-- https://wiki.hypr.land/Configuring/Basics/Monitors/
--
-- Per-setup arrangements are applied at runtime by the shell's
-- MonitorService, which keeps a profile for each set of connected screens.

-- External ASUS Monitor on the left/main
hl.monitor({
	output = "HDMI-A-1",
	mode = "1920x1080@240",
	position = "0x0",
	scale = 1,
})

-- Laptop Built-in Display on the right
hl.monitor({
	output = "eDP-1",
	mode = "1920x1080@144",
	position = "1920x0",
	scale = 1,
}) -- ── LID ─────────────────────────────────────────────────────────────────────

-- The lid switch binds are in keybinds.lua: a `switch:` bind declared in the
-- same file as `hl.monitor()` calls is silently never registered. They hand
-- the event to MonitorService, which updates the display profile, because
-- runtime monitor rules are dropped on every config reload.
