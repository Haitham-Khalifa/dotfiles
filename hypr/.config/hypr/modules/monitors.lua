-- Monitors and workspace placement
-- https://wiki.hypr.land/Configuring/Basics/Monitors/

hl.monitor({
	output = "HDMI-A-1",
	mode = "modeline 156.12 2560 2600 2632 2704 1440 1443 1448 1449 +hsync -vsync",
	position = "0x0",
	scale = "1.00",
})

hl.monitor({
	output = "eDP-1",
	mode = "1920x1080@120.03Hz",
	position = "2560x250",
	scale = "1.00",
})

-- Fallback for any other display (projector, TV, ...)
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = "auto" })

-- Workspaces 1-5 live on the external monitor, 6-10 on the laptop screen.
-- If the external monitor is unplugged, its workspaces fall back to the laptop.
for i = 1, 5 do
	hl.workspace_rule({ workspace = tostring(i), monitor = "HDMI-A-1" })
end
for i = 6, 10 do
	hl.workspace_rule({ workspace = tostring(i), monitor = "eDP-1" })
end
-- Default + always-present workspace per monitor
hl.workspace_rule({ workspace = "1", monitor = "HDMI-A-1", default = true, persistent = true })
hl.workspace_rule({ workspace = "6", monitor = "eDP-1", default = true, persistent = true })
