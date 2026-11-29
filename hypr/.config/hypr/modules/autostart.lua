-- Autostart
-- https://wiki.hypr.land/Configuring/Basics/Autostart/

hl.on("hyprland.start", function()
	hl.exec_cmd("~/.config/waybar/auto-reload.sh")
	hl.exec_cmd("waybar")
	hl.exec_cmd("swaync")
	hl.exec_cmd("systemctl --user start hyprpolkitagent")
	hl.exec_cmd("playerctld daemon")

	-- Wallpaper: run ONE daemon only (they conflict).
	hl.exec_cmd("hyprpaper")
	-- hl.exec_cmd("wpaperd -d")

	-- Clipboard history (needed for the cliphist bind to have any entries)
	hl.exec_cmd("wl-paste --type text --watch cliphist store")
	hl.exec_cmd("wl-paste --type image --watch cliphist store")

	-- Idle / lock (optional; needs ~/.config/hypr/hypridle.conf and hyprlock.conf)
	-- hl.exec_cmd("hypridle")
end)
