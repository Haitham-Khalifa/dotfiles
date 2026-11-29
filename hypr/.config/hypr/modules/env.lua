-- Environment variables
-- https://wiki.hypr.land/Configuring/Advanced-and-Cool/Environment-variables/

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("XCURSOR_THEME", "Bibata-Modern-Ice")
hl.env("HYPRCURSOR_THEME", "Bibata-Modern-Ice")
-- If your cursor looks wrong in some apps, add this back to autostart.lua:
--   hl.exec_cmd("hyprctl setcursor Bibata-Modern-Ice 24")

hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")
