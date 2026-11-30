-- Input: keyboard, mouse, touchpad, gestures
-- https://wiki.hypr.land/Configuring/Basics/Variables/#input

hl.config({
	input = {
		kb_layout = "us,ara",
		kb_variant = "",
		kb_model = "",

		-- Layout switching is handled by XKB (no Hyprland bind needed).
		-- Alt+Shift switches layout, and Caps Lock works as a normal Caps Lock.
		-- Note: Alt+Shift also toggles the layout when pressed as part of an app
		-- shortcut (for example Alt+Shift+Up in IntelliJ).
		kb_options = "grp:alt_shift_toggle",
		-- Other choices:
		--   "grp:caps_toggle"                  Caps Lock key switches layout instead
		--   "caps:none,grp:alt_shift_toggle"   Alt+Shift, and Caps Lock disabled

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
--   kb_options = "grp:alt_shift_toggle",
-- })
