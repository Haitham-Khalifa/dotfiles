-- ~/.config/hypr/hyprland.lua
-- Entry point only. Each module lives in ~/.config/hypr/modules/
-- Wiki: https://wiki.hypr.land/Configuring/Start/
--
-- Each require() runs in its own Lua scope, so an error in one module
-- does not stop the others from loading. Check errors with: hyprctl configerrors

require("modules.env")
require("modules.monitors")
require("modules.autostart")
require("modules.appearance")
require("modules.input")
require("modules.binds")
require("modules.rules")
