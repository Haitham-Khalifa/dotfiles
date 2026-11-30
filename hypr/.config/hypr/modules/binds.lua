-- Keybindings
-- https://wiki.hypr.land/Configuring/Basics/Binds/

local apps = require("modules.programs")

local mod = "SUPER"
local mod2 = "SUPER + SHIFT"

local function run(keys, cmd, opts)
	hl.bind(keys, hl.dsp.exec_cmd(cmd), opts)
end

------------------------------------------------------------------
-- Launchers
------------------------------------------------------------------
local launch = {
	{ mod .. " + T", apps.terminal },
	{ mod .. " + F", apps.files },
	{ mod .. " + B", apps.browser },
	{ mod .. " + M", apps.music },
	{ mod .. " + I", apps.idea },
	{ mod .. " + C", apps.clion },
	{ mod .. " + V", apps.nvim },
	{ mod .. " + D", apps.launcher },
	{ mod .. " + SPACE", apps.runner },
	{ mod .. " + W", apps.windows },
	{ mod .. " + E", apps.emoji },
	{ mod2 .. " + C", apps.clipboard },
	{ mod .. " + N", apps.notif_toggle },
	{ mod2 .. " + N", apps.notif_dnd },
}
for _, b in ipairs(launch) do
	run(b[1], b[2])
end
-- rofi calculator is defined in programs.lua; bind it if you want it:
-- run(mod .. " + equal", apps.calc)

------------------------------------------------------------------
-- Screenshots
------------------------------------------------------------------
run(mod .. " + S", "hyprshot -m region")
run(mod2 .. " + S", "hyprshot -m window")
run(mod2 .. " + SPACE", "hyprshot -m output -m active")

------------------------------------------------------------------
-- Session / window state
------------------------------------------------------------------
hl.bind(mod .. " + Q", hl.dsp.window.close())
-- Moved away from Super+Shift+Q so it can't be hit by accident next to "close"
run(mod2 .. " + Escape", apps.exit_session)

hl.bind(mod .. " + P", hl.dsp.window.pseudo())
hl.bind(mod .. " + G", hl.dsp.layout("togglesplit")) -- dwindle only
hl.bind(mod2 .. " + T", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mod2 .. " + F", hl.dsp.window.fullscreen({ mode = "maximized" }))
hl.bind(mod .. " + Return", hl.dsp.window.fullscreen({ mode = "fullscreen" }))

------------------------------------------------------------------
-- Focus / move windows (arrow keys + vim keys)
------------------------------------------------------------------
local dirs = {
	{ dir = "left", keys = { "left", "H" } },
	{ dir = "right", keys = { "right", "L" } },
	{ dir = "up", keys = { "up", "K" } },
	{ dir = "down", keys = { "down", "J" } },
}
for _, d in ipairs(dirs) do
	for _, key in ipairs(d.keys) do
		hl.bind(mod .. " + " .. key, hl.dsp.focus({ direction = d.dir }))
		hl.bind(mod2 .. " + " .. key, hl.dsp.window.move({ direction = d.dir }))
	end
end

------------------------------------------------------------------
-- Resize mode: Super+R, then arrows / hjkl, Escape or Return to leave
------------------------------------------------------------------
hl.define_submap("resize", function()
	hl.bind("left", hl.dsp.window.resize({ x = -20, y = 0 }), { repeating = true })
	hl.bind("right", hl.dsp.window.resize({ x = 20, y = 0 }), { repeating = true })
	hl.bind("up", hl.dsp.window.resize({ x = 0, y = -20 }), { repeating = true })
	hl.bind("down", hl.dsp.window.resize({ x = 0, y = 20 }), { repeating = true })
	hl.bind("H", hl.dsp.window.resize({ x = -20, y = 0 }), { repeating = true })
	hl.bind("L", hl.dsp.window.resize({ x = 20, y = 0 }), { repeating = true })
	hl.bind("K", hl.dsp.window.resize({ x = 0, y = -20 }), { repeating = true })
	hl.bind("J", hl.dsp.window.resize({ x = 0, y = 20 }), { repeating = true })
	hl.bind("Escape", hl.dsp.submap("default"))
	hl.bind("Return", hl.dsp.submap("default"))
end)
hl.bind(mod .. " + R", hl.dsp.submap("resize"))

------------------------------------------------------------------
-- Workspaces: Super+[1-0] switch, Super+Shift+[1-0] move window
------------------------------------------------------------------
for i = 1, 10 do
	local key = i % 10 -- 10 maps to key 0
	hl.bind(mod .. " + " .. key, hl.dsp.focus({ workspace = i }))
	hl.bind(mod2 .. " + " .. key, hl.dsp.window.move({ workspace = i }))
end

hl.bind(mod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- Scratchpad (optional)
-- hl.bind(mod  .. " + grave", hl.dsp.workspace.toggle_special("magic"))
-- hl.bind(mod2 .. " + grave", hl.dsp.window.move({ workspace = "special:magic" }))

-- Mouse drag / resize
hl.bind(mod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

------------------------------------------------------------------
-- Media: volume, mic, brightness, players
------------------------------------------------------------------
local held = { locked = true, repeating = true }
local once = { locked = true }

hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1.5 @DEFAULT_AUDIO_SINK@ 5%+"), held)
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), held)
-- mute toggles must NOT repeat, or holding the key flickers mute on/off
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), once)
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), once)

-- Laptop screen brightness
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl set 5%+"), held)
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl set 5%-"), held)
-- Keyboard fallback. Moved off Ctrl+Up/Down and Alt+Up/Down, which were
-- swallowed globally and broke those shortcuts in editors / IDEs.
hl.bind("SUPER + ALT + up", hl.dsp.exec_cmd("brightnessctl set 5%+"), held)
hl.bind("SUPER + ALT + down", hl.dsp.exec_cmd("brightnessctl set 5%-"), held)

-- External monitor brightness (DDC/CI). The script also refreshes the Waybar
-- module, and drops key repeats while a ddcutil call is still running.
hl.bind("SUPER + CTRL + up", hl.dsp.exec_cmd(apps.ext_brightness .. " up"), held)
hl.bind("SUPER + CTRL + down", hl.dsp.exec_cmd(apps.ext_brightness .. " down"), held)

-- Players (requires playerctl)
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), once)
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), once)
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), once)
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), once)
