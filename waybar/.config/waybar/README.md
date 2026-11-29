# Waybar Configuration

A [Waybar](https://github.com/Alexays/Waybar) status bar for Hyprland: workspaces, active window, keyboard layout, a scrolling "now playing" widget, a notification indicator (SwayNotificationCenter), **separate brightness modules for the laptop screen and the external monitor**, a volume slider, and live config reloading.

> ⚠️ **Personal setup:** this config assumes Hyprland, a specific font, an Intel laptop backlight, a DDC/CI-capable external monitor and a few personal tools. Read [What to Customize](#️-what-to-customize) before using it as-is.

---

## 📁 Structure

```text
~/.config/waybar/
├── config.jsonc                      # Modules, layout, behavior
├── style.css                         # Theme (colors, spacing, sliders)
├── auto-reload.sh                    # Reloads Waybar when config.jsonc / scripts change
└── custom_modules/
    ├── media/
    │   ├── media-animation.sh        # Equalizer bars while a player is playing
    │   ├── media-now-playing.sh      # Scrolling "title - artist" (zscroll)
    │   └── media-time.sh             # Track position / length
    └── brightness/
        └── external-brightness.sh    # External monitor brightness via ddcutil
```

> `config.jsonc` points at `~/.config/waybar/custom_modules/...`, so keep this layout. The Hyprland config also calls `external-brightness.sh` for its external-brightness keys.

---

## ✨ Features

- 🖥️ Hyprland workspaces, keyboard layout, active window title and active keybind submap (shown while Hyprland is in its resize mode)
- 🔔 Notification icon that follows swaync state (unread / Do Not Disturb / inhibited)
- 🎵 Equalizer animation, scrolling title/artist and track position, all driven by `playerctl`. Scrolling pauses when the player is paused, and the widget disappears when nothing is playing
- 💡 **Two brightness modules**: laptop screen and external monitor, visibly different (see below)
- 🔊 Volume with an always-visible slider (0–150%)
- 🔋 Battery, 🌐 network, 🔵 bluetooth, 🧠 CPU and 🗂️ memory, each clickable to open a relevant tool
- 🔄 Hot reload: `style.css` reloads by itself, `config.jsonc` through `auto-reload.sh`

---

## 💡 Laptop vs external brightness

There are two independent modules on the right side of the bar.

|                      | Laptop screen                                     | External monitor                           |
| -------------------- | ------------------------------------------------- | ------------------------------------------ |
| Icon                 | 󰌢 laptop                                          | 󰍹 monitor                                  |
| Module               | `backlight`                                       | `custom/brightness-external`               |
| Talks to             | Built-in backlight (`intel_backlight`, via sysfs) | The monitor itself over DDC/CI (`ddcutil`) |
| Scroll on the module | ±5%                                               | ±10%                                       |
| Hyprland keys        | Brightness keys, `SUPER+ALT+↑/↓`                  | `SUPER+CTRL+↑/↓`                           |
| Tooltip              | "Laptop screen brightness"                        | "External monitor brightness"              |
| When unplugged       | n/a                                               | The module hides itself                    |

Hovering either module shows which screen it controls.

**How the external module stays in sync:** DDC/CI is slow (about a second per call), so the module is _not_ polled aggressively. It refreshes every 30 s (to catch changes made with the monitor's own buttons) and instantly whenever `external-brightness.sh up|down` runs, which then signals Waybar (`SIGRTMIN+8`). Calls are serialized with `flock`, and key presses that arrive while a call is running are dropped, so holding a key can't pile up dozens of `ddcutil` processes.

---

## ✅ Prerequisites

### Core

| Tool                              | Why it's needed                         | Install (Arch)                                                                                      |
| --------------------------------- | --------------------------------------- | --------------------------------------------------------------------------------------------------- |
| **Waybar**                        | The status bar itself                   | `sudo pacman -S waybar`                                                                             |
| **Hyprland**                      | Powers the `hyprland/*` modules         | See the separate Hyprland README                                                                    |
| **JetBrainsMono Nerd Font Propo** | Font used throughout `style.css`        | [nerdfonts.com](https://www.nerdfonts.com/font-downloads): the Propo variant is in the same archive |
| **Cairo font**                    | Fallback for Arabic text (layout label) | `sudo pacman -S ttf-cairo`                                                                          |
| **otf-font-awesome**              | Icon glyphs used by several modules     | `sudo pacman -S otf-font-awesome`                                                                   |
| **inotify-tools**                 | `inotifywait` for `auto-reload.sh`      | `sudo pacman -S inotify-tools`                                                                      |

### Notifications & media

| Tool          | Why it's needed                                    | Install (Arch)             |
| ------------- | -------------------------------------------------- | -------------------------- |
| **swaync**    | `custom/notification` icon state and click actions | `sudo pacman -S swaync`    |
| **playerctl** | Metadata and control for all three media scripts   | `sudo pacman -S playerctl` |
| **zscroll**   | Scrolls the "now playing" text                     | `yay -S zscroll` (AUR)     |

### System & hardware modules

| Tool                               | Why it's needed                                | Install (Arch)                                                  |
| ---------------------------------- | ---------------------------------------------- | --------------------------------------------------------------- |
| **ddcutil**                        | External monitor brightness (DDC/CI)           | `sudo pacman -S ddcutil`                                        |
| **util-linux** (`flock`)           | Serializes ddcutil calls                       | Already installed on Arch                                       |
| **procps-ng** (`pkill`)            | Signals Waybar to refresh                      | Already installed on Arch                                       |
| **bluetui**                        | Opened by clicking the bluetooth module        | `yay -S bluetui` (AUR)                                          |
| **btop**                           | Opened by clicking the CPU module              | `sudo pacman -S btop`                                           |
| **htop**                           | Opened by clicking the memory module           | `sudo pacman -S htop`                                           |
| **pavucontrol**                    | Opened by clicking the volume module           | `sudo pacman -S pavucontrol`                                    |
| **Ghostty**                        | Terminal that hosts bluetui / btop / htop      | See the separate Ghostty/Zsh README                             |
| **Firefox**                        | Opened by clicking the clock (Google Calendar) | `sudo pacman -S firefox`                                        |
| **nmrs** (or another network tool) | Opened by clicking the network module          | Replace with your own (`nmtui` in a terminal, a rofi menu, ...) |
| **UPower**                         | Backs the `battery` module                     | `sudo pacman -S upower`                                         |

> **ddcutil permissions:** it needs the `i2c-dev` kernel module and access to the I²C devices. See the [Arch Wiki](https://wiki.archlinux.org/title/Backlight#External_monitors) for the module and `i2c` group setup. Then run `ddcutil detect` to find your bus number or model name.
>
> Laptop panels don't support DDC/CI, so `ddcutil` only ever talks to the external monitor. The laptop screen uses the sysfs backlight instead.

---

## 🚀 Installation

1. **Install the prerequisites** above.

2. **Copy the files:**

   ```bash
   mkdir -p ~/.config/waybar
   cp -r config.jsonc style.css auto-reload.sh custom_modules ~/.config/waybar/
   ```

   _(Using GNU Stow? Keep this folder as a stow package and run `stow waybar` from your dotfiles directory instead.)_

3. **Make the scripts executable:**

   ```bash
   chmod +x ~/.config/waybar/auto-reload.sh
   chmod +x ~/.config/waybar/custom_modules/*/*.sh
   ```

4. **Configure the external monitor:** run `ddcutil detect`, then edit `DDC_ARGS` at the top of `custom_modules/brightness/external-brightness.sh`:

   ```bash
   DDC_ARGS=(--bus 3)             # bus numbers can change between boots
   DDC_ARGS=(--model P2718EC)     # more stable: use the model name ddcutil prints
   ```

5. **Adjust the rest** under [What to Customize](#️-what-to-customize).

6. **Start Waybar.** The Hyprland config in this repo already autostarts it. To start it manually: `waybar &`

7. **(Optional) Live reload of `config.jsonc`.** `style.css` reloads on its own. To reload on config or script changes, add this to your Hyprland `modules/autostart.lua`:
   ```lua
   hl.exec_cmd("~/.config/waybar/auto-reload.sh")
   ```
   or run `~/.config/waybar/auto-reload.sh &` by hand.

---

## 🛠️ What to Customize

| Setting                         | Location                                 | What to change                                                                              |
| ------------------------------- | ---------------------------------------- | ------------------------------------------------------------------------------------------- |
| Laptop backlight device         | `backlight` → `device` in `config.jsonc` | `ls /sys/class/backlight/` (`intel_backlight`, `amdgpu_bl0`, ...)                           |
| External monitor selection      | `DDC_ARGS` in `external-brightness.sh`   | `--bus N` or `--model NAME` from `ddcutil detect`                                           |
| External brightness step        | `STEP` in `external-brightness.sh`       | Raw units per step (percent on monitors with max 100)                                       |
| Network click action            | `network` → `on-click`                   | Replace `exec nmrs` with your tool                                                          |
| Bluetooth / CPU / memory clicks | `on-click` in `config.jsonc`             | They launch Ghostty with `--title=<tool>`. Swap the terminal if needed                      |
| Calendar click action           | `clock` → `on-click`                     | Your browser or calendar                                                                    |
| Font                            | `style.css` → `font-family`              | Any installed Nerd Font                                                                     |
| Colors                          | `style.css` → `@define-color` block      | `highlight`, `dark-*` shades, and the status colors (`alert`, `muted`, `urgent`, `playing`) |
| Media widget                    | `group/media` → `modules`                | Remove entries you don't want (for example the animation)                                   |

> 💡 The bluetooth / CPU / memory popups open as **floating** windows because the Hyprland config contains a window rule matching the titles `bluetui`, `btop` and `htop`. If you change those titles in `config.jsonc`, update the rule in Hyprland's `modules/rules.lua` too.

---

## 🎨 Module Overview

| Position | Module                       | What it shows                                                                                   |
| -------- | ---------------------------- | ----------------------------------------------------------------------------------------------- |
| Left     | `hyprland/workspaces`        | Workspaces of this monitor                                                                      |
| Left     | `hyprland/language`          | Keyboard layout (EN / عربي), click to switch                                                    |
| Left     | `hyprland/window`            | Active window title (truncated to 70 chars)                                                     |
| Left     | `group/media`                | Equalizer + scrolling title/artist + position. Click the title to play/pause                    |
| Center   | `clock`                      | Date and time, click opens Google Calendar                                                      |
| Center   | `custom/notification`        | Bell reflecting swaync state. Left-click toggles the center, right-click toggles Do Not Disturb |
| Right    | `hyprland/submap`            | Active Hyprland submap (for example `resize`), hidden otherwise                                 |
| Right    | `backlight`                  | 󰌢 **Laptop** screen brightness                                                                  |
| Right    | `custom/brightness-external` | 󰍹 **External monitor** brightness (hidden when none is detected)                                |
| Right    | `group/volume`               | Volume % with a slider, click opens pavucontrol                                                 |
| Right    | `battery`                    | Percentage with charging-aware icons                                                            |
| Right    | `bluetooth`                  | Connection status, click opens `bluetui`                                                        |
| Right    | `network`                    | Wi-Fi / ethernet status, click opens the network tool                                           |
| Right    | `cpu`                        | CPU %, click opens `btop`                                                                       |
| Right    | `memory`                     | RAM %, click opens `htop`                                                                       |

---

## 🩺 Troubleshooting

| Problem                                                 | Fix                                                                                                                                                                            |
| ------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| Icons show as boxes or `?`                              | Install `otf-font-awesome` and the JetBrainsMono Nerd Font                                                                                                                     |
| Arabic label doesn't render                             | Install a font with Arabic glyphs (Cairo)                                                                                                                                      |
| Media widget is empty                                   | Nothing is playing (the widget hides itself), or `playerctl` isn't installed                                                                                                   |
| Title doesn't scroll                                    | `zscroll` isn't installed, or the player is paused (scrolling pauses on purpose)                                                                                               |
| External brightness module is missing                   | No monitor answered DDC/CI. Run `ddcutil detect`, fix `DDC_ARGS`, and check I²C permissions. Test with `~/.config/waybar/custom_modules/brightness/external-brightness.sh get` |
| External value is stale                                 | It refreshes every 30 s and after each `up`/`down`. If it never updates, confirm `signal` in `config.jsonc` matches `WAYBAR_SIGNAL` in the script (both 8)                     |
| External brightness changes are slow or skipped         | Normal for DDC/CI: each call takes about a second, and key repeats arriving during a call are dropped on purpose                                                               |
| Laptop brightness does nothing                          | Wrong `device` name, or no write permission on `/sys/class/backlight/<device>/brightness` (add a udev rule or use a permitted group)                                           |
| Config changes don't apply                              | `inotify-tools` isn't installed, or `auto-reload.sh` isn't running. Otherwise reload with `pkill -SIGUSR2 waybar`                                                              |
| CSS changes don't apply                                 | Make sure `"reload_style_on_change": true` is still in `config.jsonc`                                                                                                          |
| Bluetooth / CPU / memory popups are tiled, not floating | Add the Hyprland window rule for the titles `bluetui`, `btop`, `htop` (see the Hyprland repo's `rules.lua`)                                                                    |
| Bluetooth / CPU / memory clicks do nothing              | The tool (`bluetui`, `btop`, `htop`) or Ghostty isn't installed                                                                                                                |
| Network click does nothing                              | `nmrs` isn't installed. Replace it (see [What to Customize](#️-what-to-customize))                                                                                              |
| Notification icon never changes                         | `swaync` isn't running or `swaync-client` isn't on `PATH`                                                                                                                      |

---

## 🙌 Contributing / Feedback

This is a personal setup shared for others to learn from or adapt. Feel free to open an issue or PR if you spot something broken or have a suggestion.
