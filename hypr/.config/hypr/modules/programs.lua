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

	-- rofi
	launcher = "rofi -show drun -show-icons",
	runner = "rofi -show run",
	calc = "rofi -show calc -modi calc -no-show-match -no-sort",
	emoji = "rofi -modi emoji -show emoji",
	clipboard = "cliphist list | rofi -dmenu | cliphist decode | wl-copy",

	-- notifications
	notif_toggle = "swaync-client -t -sw",
	notif_dnd = "swaync-client -d -sw",

	-- external monitor brightness (DDC/CI).
	-- Bus numbers can change between boots. Run `ddcutil detect` and, if you
	-- prefer, replace "--bus 3" with e.g. "--model P2718EC" (use the exact name it prints).
	ddc = "ddcutil --model P2718EC --noverify",

	-- session
	exit_session = "command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'",
}
