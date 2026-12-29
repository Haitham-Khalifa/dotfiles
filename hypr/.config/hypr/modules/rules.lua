-- Window, layer and workspace rules
-- https://wiki.hypr.land/Configuring/Basics/Window-Rules/

-- Ignore maximize requests from apps
hl.window_rule({
	name = "suppress-maximize-events",
	match = { class = ".*" },
	suppress_event = "maximize",
})

-- Fix some dragging issues with XWayland
hl.window_rule({
	name = "fix-xwayland-drags",
	match = {
		class = "^$",
		title = "^$",
		xwayland = true,
		float = true,
		fullscreen = false,
		pin = false,
	},
	no_focus = true,
})

hl.window_rule({
	name = "move-hyprland-run",
	match = { class = "hyprland-run" },
	move = "20 monitor_h-120",
	float = true,
})

-- Narrowed from the old bare title = "OpenGL" so browser tabs etc. don't match.
-- Find the real class with `hyprctl clients` and add it: class = "^yourclass$"
hl.window_rule({
	name = "opengl-preview-float",
	match = { title = "^OpenGL.*" },
	float = true,
	center = true,
})

-- Layer rules
-- (the old swaync blur rule was removed because decoration.blur.enabled = false;
--  re-add it with blur = true if you turn blur on in appearance.lua)
hl.layer_rule({ name = "swaync-anim", match = { namespace = "swaync" }, animation = "slide right" })

-- "Smart gaps": no gaps/borders when only one window is tiled.
-- https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/
-- hl.workspace_rule({ workspace = "w[tv1]s[false]", gaps_out = 0, gaps_in = 0 })
-- hl.window_rule({ match = { float = false, workspace = "w[tv1]s[false]" }, border_size = 0 })
-- hl.window_rule({ match = { float = false, workspace = "w[tv1]s[false]" }, rounding = 0 })

hl.window_rule({
	name = "java-dialogs",
	match = { class = "^(sun-awt-X11-XDialogPeer)$" },
	float = true,
})

hl.window_rule({
	name = "java-frames-win",
	match = { class = "^(sun-awt-X11-XFramePeer)$", title = "^(win\\d+)$" },
	float = true,
})

hl.window_rule({
	name = "warehouse-center",
	match = { class = "^WarehouseApp$" },
	float = true,
	move = { "(monitor_w-window_w)/2", "(monitor_h-window_h)/2" },
})
