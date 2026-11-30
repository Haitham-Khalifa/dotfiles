# Hyprland Configuration

Personal [Hyprland](https://hyprland.org/) config written in the **Lua configuration format** (`hyprland.lua`), split into small modules, plus a [hyprpaper](https://github.com/hyprwm/hyprpaper) wallpaper setup. Written for **Hyprland 0.57 on Arch Linux**.

> ⚠️ **Personal setup:** monitor names, apps, the external-monitor brightness bus and the keyboard layouts are specific to my machine. Read through the modules and adjust the values listed in [What to Customize](#️-what-to-customize) before using it.

---

## 📁 Structure

```text
~/.config/hypr/
├── hyprland.lua          # Entry point: only require() calls
├── hyprpaper.conf        # Wallpaper config (hyprpaper)
├── backgrounds/          # Your wallpaper images
└── modules/
    ├── programs.lua      # App / command strings (returns a table)
    ├── env.lua           # Environment variables, cursor theme
    ├── monitors.lua      # Monitors + workspace-to-monitor rules
    ├── autostart.lua     # Programs started on login
    ├── appearance.lua    # Gaps, borders, decoration, animations, misc
    ├── input.lua         # Keyboard, touchpad, gestures
    ├── binds.lua         # All keybindings
    └── rules.lua         # Window and layer rules
```

Each `require()` runs in its own Lua scope, so an error in one module does not stop the others from loading. Check for problems with `hyprctl configerrors`.

> **Note:** Lua configs need Hyprland **0.55 or newer**. See the [Hyprland wiki](https://wiki.hypr.land/Configuring/Start/) if `hl.*` calls are not recognized.

---

## ✅ Prerequisites

Install these **before** applying the config.

### Core

| Tool                                            | Why it's needed                                                                          | Install (Arch)                                           |
| ----------------------------------------------- | ---------------------------------------------------------------------------------------- | -------------------------------------------------------- |
| **Hyprland**                                    | The compositor itself                                                                    | `sudo pacman -S hyprland`                                |
| **hyprpaper**                                   | Wallpaper daemon                                                                         | `sudo pacman -S hyprpaper`                               |
| **waybar**                                      | Status bar, started on login                                                             | `sudo pacman -S waybar` (see the separate Waybar README) |
| **rofi**                                        | Launcher, run dialog, calculator, emoji picker, clipboard menu                           | `sudo pacman -S rofi`                                    |
| **rofi-emoji**, **wtype**, **noto-fonts-emoji** | Emoji picker mode, typing the emoji into the focused window (Wayland), and an emoji font | `sudo pacman -S rofi-emoji wtype noto-fonts-emoji`       |
| **papirus-icon-theme**                          | App icons in the rofi launcher                                                           | `sudo pacman -S papirus-icon-theme`                      |
| **rofi-calc** (optional)                        | Calculator mode (defined in `programs.lua`, not bound by default)                        | `yay -S rofi-calc`                                       |
| **hyprpolkitagent**                             | Polkit authentication agent                                                              | `sudo pacman -S hyprpolkitagent`                         |

### Notifications, clipboard & media

| Tool             | Why it's needed                                                               | Install (Arch)                                        |
| ---------------- | ----------------------------------------------------------------------------- | ----------------------------------------------------- |
| **swaync**       | Notification daemon + center (`SUPER+N`)                                      | `sudo pacman -S swaync`                               |
| **cliphist**     | Clipboard history (`SUPER+SHIFT+C`), fed by `wl-paste --watch` from autostart | `sudo pacman -S cliphist`                             |
| **wl-clipboard** | Provides `wl-copy` / `wl-paste`, used by clipboard history                    | `sudo pacman -S wl-clipboard`                         |
| **playerctl**    | Media keys and the `playerctld` daemon                                        | `sudo pacman -S playerctl`                            |
| **hyprshot**     | Screenshots                                                                   | `yay -S hyprshot` (AUR helper; works for repo or AUR) |

### Input & hardware control

| Tool                      | Why it's needed                         | Install (Arch)                 |
| ------------------------- | --------------------------------------- | ------------------------------ |
| **wireplumber** (`wpctl`) | Volume / mic keys                       | `sudo pacman -S wireplumber`   |
| **brightnessctl**         | Laptop screen brightness                | `sudo pacman -S brightnessctl` |
| **ddcutil**               | External monitor brightness over DDC/CI | `sudo pacman -S ddcutil`       |
| **Bibata-Modern-Ice**     | Cursor theme (set in `env.lua`)         | `yay -S bibata-cursor-theme`   |
| **qt6ct**                 | Qt6 theming (`QT_QPA_PLATFORMTHEME`)    | `sudo pacman -S qt6ct`         |

> **ddcutil permissions:** it needs the `i2c-dev` kernel module and access to the I²C devices. See the [Arch Wiki ddcutil page](https://wiki.archlinux.org/title/Backlight#External_monitors) for the module and `i2c` group setup, then run `ddcutil detect` to find your bus number.

### Optional

| Tool                        | Why                                                                                                                                             |
| --------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------- |
| **hyprshutdown**            | Graceful session exit. The exit bind falls back to a plain exit if it is missing                                                                |
| **hypridle** / **hyprlock** | Idle timeout and screen lock. Not enabled by default: they need their own config files. Uncomment `hypridle` in `autostart.lua` once configured |

### Personal apps referenced in this config

Defined in `modules/programs.lua`. Swap them for your own equivalents.

| App                                      | Used for                 | Bind                  |
| ---------------------------------------- | ------------------------ | --------------------- |
| Ghostty                                  | Terminal                 | `SUPER+T`             |
| Nemo                                     | File manager             | `SUPER+F`             |
| Firefox                                  | Browser                  | `SUPER+B`             |
| Spotify                                  | Music                    | `SUPER+M`             |
| JetBrains Toolbox: IntelliJ IDEA / CLion | IDEs via Toolbox scripts | `SUPER+I` / `SUPER+C` |
| Neovim (in Ghostty, opens in `/work`)    | Editor                   | `SUPER+V`             |

> 💡 JetBrains paths are built from `$HOME`, so no username is hardcoded. If you don't use Toolbox, remove those entries from `programs.lua` and their binds in `binds.lua`.

---

## 🚀 Installation

1. **Install the prerequisites** above.

2. **Copy the config:**

   ```bash
   mkdir -p ~/.config/hypr/backgrounds
   cp -r hyprland.lua hyprpaper.conf modules ~/.config/hypr/
   ```

3. **Add a wallpaper** to `~/.config/hypr/backgrounds/` and point `hyprpaper.conf` at it. `~` works in the path.

4. **Update machine-specific values**: see [What to Customize](#️-what-to-customize). At minimum, fix the monitor names/modes in `modules/monitors.lua`.

5. **Reload and check for errors:**
   ```bash
   hyprctl reload
   hyprctl configerrors
   ```

On login the config starts: `waybar`, `swaync`, `hyprpolkitagent`, `playerctld`, `hyprpaper`, and two `wl-paste --watch cliphist store` watchers (text and images) that feed clipboard history.

> **One wallpaper daemon only.** `hyprpaper` is the one used here. Don't run `wpaperd` alongside it.

---

## 🛠️ What to Customize

| Setting                               | Location                                                                         | What to change                                                                                                                                                                                                                   |
| ------------------------------------- | -------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Monitor names, modes, scale, position | `modules/monitors.lua`                                                           | Run `hyprctl monitors` for your names and supported modes                                                                                                                                                                        |
| Workspace pinning                     | `modules/monitors.lua`                                                           | Workspaces 1–5 are on `HDMI-A-1`, 6–10 on `eDP-1`. Edit or delete the loops                                                                                                                                                      |
| Wallpaper                             | `hyprpaper.conf`                                                                 | Your image path. The empty-`monitor` block covers all displays                                                                                                                                                                   |
| Keyboard layouts and layout toggle    | `modules/input.lua`                                                              | `kb_layout = "us,ara"`. Toggle is **Alt+Shift** (`grp:alt_shift_toggle`); Caps Lock works normally                                                                                                                               |
| Apps and paths                        | `modules/programs.lua`                                                           | Your terminal, browser, IDE scripts, neovim working directory                                                                                                                                                                    |
| External monitor brightness           | `~/.config/waybar/custom_modules/brightness/external-brightness.sh` (`DDC_ARGS`) | `ddcutil detect`, then fix `--bus N` (or use `--model`). The Hyprland keys call this script, which also refreshes the Waybar module. (`apps.ddc` in `programs.lua` is a plain ddcutil command for custom binds; keep it in sync) |
| Cursor theme / size                   | `modules/env.lua`                                                                | Theme name and size                                                                                                                                                                                                              |
| Autostart programs                    | `modules/autostart.lua`                                                          | Add or remove startup commands                                                                                                                                                                                                   |
| Per-device input tweaks               | `modules/input.lua`                                                              | An example `hl.device({...})` is included, commented out. Use `hyprctl devices` for names                                                                                                                                        |

---

## ⌨️ Keybindings

**Main modifier:** `SUPER` · **Second modifier:** `SUPER + SHIFT`

### Apps & launchers

| Key             | Action                                                                        |
| --------------- | ----------------------------------------------------------------------------- |
| `SUPER+T`       | Terminal (Ghostty)                                                            |
| `SUPER+F`       | File manager (Nemo)                                                           |
| `SUPER+B`       | Browser (Firefox)                                                             |
| `SUPER+M`       | Music (Spotify)                                                               |
| `SUPER+I`       | IntelliJ IDEA                                                                 |
| `SUPER+C`       | CLion                                                                         |
| `SUPER+V`       | Neovim in Ghostty (`/work`)                                                   |
| `SUPER+D`       | App launcher (rofi drun)                                                      |
| `SUPER+Space`   | Run dialog (rofi)                                                             |
| `SUPER+W`       | Window switcher (rofi)                                                        |
| `SUPER+E`       | Emoji picker (grid, rofi)                                                     |
| `SUPER+SHIFT+C` | Clipboard history (cliphist + rofi): `Enter` copies, `Alt+d` deletes an entry |

### Notifications & session

| Key                  | Action                               |
| -------------------- | ------------------------------------ |
| `SUPER+N`            | Toggle notification center (swaync)  |
| `SUPER+SHIFT+N`      | Toggle Do Not Disturb                |
| `Alt+Shift`          | Switch keyboard layout (US ↔ Arabic) |
| `SUPER+SHIFT+Escape` | Exit Hyprland                        |

### Screenshots

| Key                 | Action                   |
| ------------------- | ------------------------ |
| `SUPER+S`           | Selected region          |
| `SUPER+SHIFT+S`     | Active window            |
| `SUPER+SHIFT+Space` | Monitor under the cursor |

### Windows

| Key                                  | Action                                                           |
| ------------------------------------ | ---------------------------------------------------------------- |
| `SUPER+Q`                            | Close active window                                              |
| `SUPER+P`                            | Toggle pseudotiling                                              |
| `SUPER+G`                            | Toggle split direction (dwindle)                                 |
| `SUPER+SHIFT+T`                      | Toggle floating                                                  |
| `SUPER+SHIFT+F`                      | Toggle maximize                                                  |
| `SUPER+Return`                       | Toggle fullscreen                                                |
| `SUPER + ←/→/↑/↓` or `H/L/K/J`       | Move focus                                                       |
| `SUPER+SHIFT + ←/→/↑/↓` or `H/L/K/J` | Move the active window                                           |
| `SUPER+R`                            | Enter resize mode (arrows or `H/L/K/J`, `Esc`/`Return` to leave) |
| `SUPER + LMB drag`                   | Move a window                                                    |
| `SUPER + RMB drag`                   | Resize a window                                                  |

### Workspaces

| Key                       | Action                               |
| ------------------------- | ------------------------------------ |
| `SUPER + [1–0]`           | Switch to workspace 1–10             |
| `SUPER+SHIFT + [1–0]`     | Move active window to workspace 1–10 |
| `SUPER + scroll`          | Cycle through workspaces             |
| 3-finger horizontal swipe | Switch workspaces (touchpad)         |

### Media & brightness

| Key                            | Action                                                       |
| ------------------------------ | ------------------------------------------------------------ |
| Volume Up / Down               | Adjust volume (hold to repeat)                               |
| Mute / Mic Mute                | Toggle mute                                                  |
| Brightness Up / Down           | Laptop screen brightness                                     |
| `SUPER+ALT+↑/↓`                | Laptop screen brightness (keyboard)                          |
| `SUPER+CTRL+↑/↓`               | External monitor brightness (ddcutil, via the Waybar script) |
| Media Next / Prev / Play-Pause | Control playback                                             |

---

## 🎨 Look & Feel Summary

| Setting       | Value                                  |
| ------------- | -------------------------------------- |
| Gaps          | 5px inner, 10px outer                  |
| Border size   | 3px                                    |
| Active border | Gradient: cyan → green, 45°            |
| Rounding      | 10px                                   |
| Shadows       | Enabled                                |
| Blur          | Disabled                               |
| Layout        | `dwindle` (split preserved)            |
| Cursor        | Bibata-Modern-Ice, size 24             |
| Wallpaper     | One image on all monitors, `cover` fit |

---

## 🩺 Troubleshooting

| Problem                                 | Fix                                                                                                                                                                                                                                                     |
| --------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Something in the config isn't working   | Run `hyprctl configerrors`. An error in one module doesn't stop the others                                                                                                                                                                              |
| `module 'modules.xxx' not found`        | The file name in `modules/` must match the `require("modules.xxx")` line exactly                                                                                                                                                                        |
| Config doesn't load at all              | Lua configs need Hyprland 0.55+. Check `hyprctl version`                                                                                                                                                                                                |
| Wallpaper doesn't show                  | Check the image exists at the path in `hyprpaper.conf` and that `hyprpaper` is running. Make sure `wpaperd` is not                                                                                                                                      |
| Cursor doesn't change                   | Install Bibata-Modern-Ice or change the theme name in `modules/env.lua`. As a fallback, add `hl.exec_cmd("hyprctl setcursor Bibata-Modern-Ice 24")` to autostart                                                                                        |
| Screenshot binds do nothing             | `hyprshot` isn't installed                                                                                                                                                                                                                              |
| Clipboard history is empty              | Install `cliphist` and `wl-clipboard`. The `wl-paste --watch` lines in `autostart.lua` only run **at login**, so `hyprctl reload` does not start them: log out and back in, or start them by hand (see the Rofi README). Check with `pgrep -a wl-paste` |
| Layout switch doesn't work              | Confirm `us` and `ara` are available. The toggle is Alt+Shift, set in `modules/input.lua`                                                                                                                                                               |
| Binds stop working in the Arabic layout | Make sure `resolve_binds_by_sym` is not enabled in `modules/input.lua`                                                                                                                                                                                  |
| External brightness keys do nothing     | Run `ddcutil detect`, fix `DDC_ARGS` in the Waybar `external-brightness.sh` script, and check I²C permissions. The Waybar config must be installed too, since the binds call its script                                                                 |
| JetBrains binds fail                    | Install Toolbox or update/remove the entries in `programs.lua`                                                                                                                                                                                          |
| Rofi says `Mode emoji is not found`     | Install `rofi-emoji` (and `rofi-calc` for the calculator). See the Rofi README                                                                                                                                                                          |

---

## 🙌 Contributing / Feedback

This is a personal setup shared for others to learn from or adapt. Feel free to open an issue or PR if you spot something broken or have a suggestion.
