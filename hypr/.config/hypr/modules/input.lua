-- Input: keyboard, mouse, touchpad, gestures
-- https://wiki.hypr.land/Configuring/Basics/Variables/#input

hl.config({
	input = {
		kb_layout = "us,ara",
		kb_variant = "",
		kb_model = "",

		-- Layout switching is handled by XKB, so no Hyprland bind is needed and
		-- Alt+Shift stays free for IntelliJ / CLion shortcuts.
		--   grp:caps_toggle      -> Caps Lock key switches layout (Caps Lock itself is gone)
		--   grp:alt_shift_toggle -> your old Alt+Shift habit (also triggers inside IntelliJ chords)
		kb_options = "grp:caps_toggle",
		-- kb_options = "caps:none,grp:alt_shift_toggle",

		numlock_by_default = false,

		-- NOTE: with us,ara this makes binds match the *active* layout's symbols,
		-- so Super+T may stop working while Arabic is active. Left off on purpose.
		-- resolve_binds_by_sym = 1,

		repeat_rate = 25,
		repeat_delay = 300,

		follow_mouse = 1,
		sensitivity = 0.6, -- -1.0 to 1.0, 0 = no modification

		touchpad = { natural_scroll = true },
	},
})

hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })

-- Per-device overrides: https://wiki.hypr.land/Configuring/Advanced-and-Cool/Devices/
-- Your old block for the dongle keyboard was a bare `device = {}` (never applied).
-- If you really want different options on that keyboard, uncomment and repeat
-- every kb_option you still need, because this REPLACES the global value:
--
-- hl.device({
--   name = "rdmctmzt-wireless-2.4g-dongle-keyboard",
--   kb_options = "grp:caps_toggle",
-- })
