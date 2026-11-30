-- Single place for every program / command string used by binds and autostart.
-- Returns a table: local apps = require("modules.programs")

local home = os.getenv("HOME")

return {
	-- apps
	terminal = "ghostty",
	files = "nemo",
	browser = "firefox",
	music = "spotify",
	idea = home .. "/.local/share/JetBrains/Toolbox/scripts/idea",
	clion = home .. "/.local/share/JetBrains/Toolbox/scripts/clion",
	nvim = "ghostty --working-directory=/work -e nvim",

	-- rofi (icons, font, theme and terminal are set in ~/.config/rofi/config.rasi)
	-- These share the modes from config.rasi (drun, run, window), so
	-- the tab bar is the same everywhere and Shift+Left/Right switches mode.
	launcher = "rofi -show drun",
	runner = "rofi -show run",
	windows = "rofi -show window",
	-- Emoji picker as a GRID in its own window (themes/emoji-grid.rasi). `{emoji}`
	-- shows only the emoji (searching by name/keywords still works). In a grid the
	-- Left/Right keys must move the selection, so they are taken away from the text
	-- cursor (Ctrl+B / Ctrl+F still move it). Needs rofi-emoji.
	emoji = "rofi -modi emoji -show emoji -emoji-format '{emoji}' -theme emoji-grid"
		.. " -kb-row-left 'Left,Control+Page_Up' -kb-row-right 'Right,Control+Page_Down'"
		.. " -kb-move-char-back 'Control+b' -kb-move-char-forward 'Control+f'",
	calc = "rofi -show calc -modi calc -no-show-match -no-sort", -- needs rofi-calc, separate mode
	-- clipboard history picker; `bash` so it works even without the executable bit
	clipboard = "bash " .. home .. "/.config/rofi/scripts/clipboard.sh",

	-- notifications
	notif_toggle = "swaync-client -t -sw",
	notif_dnd = "swaync-client -d -sw",

	-- External monitor brightness (DDC/CI). This script lives in the Waybar config:
	-- it talks to the monitor AND refreshes the Waybar brightness module.
	-- Set the ddcutil bus/model inside the script itself (DDC_ARGS at the top).
	ext_brightness = home .. "/.config/waybar/custom_modules/brightness/external-brightness.sh",
	-- Plain ddcutil command, for custom binds or an older binds.lua that still uses
	-- apps.ddc. The brightness keys use ext_brightness above (it also refreshes
	-- Waybar). Keep the monitor here in sync with DDC_ARGS in that script.
	ddc = "ddcutil --model P2718EC --noverify",

	-- session
	exit_session = "command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'",
}
