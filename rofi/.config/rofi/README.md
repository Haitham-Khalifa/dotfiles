# Rofi Configuration

A small [rofi](https://github.com/davatorium/rofi) setup for Hyprland: app launcher, run dialog, **emoji picker** and **clipboard history**, using the `spotlight-dark` theme.

> ⚠️ **Personal setup:** the font, terminal and theme name are mine. Adjust them in `config.rasi`.

---

## 📁 Structure

```text
~/.config/rofi/
├── config.rasi            # Settings + theme selection (the only file rofi reads)
├── scripts/
│   └── clipboard.sh       # Clipboard history picker (cliphist + rofi)
└── themes/                # (optional) put spotlight-dark.rasi here
    └── spotlight-dark.rasi
```

`@theme "spotlight-dark"` is resolved **by name**, so the theme can live in `~/.config/rofi/themes/` or `~/.local/share/rofi/themes/`. Keeping it in `~/.config/rofi/themes/` makes this folder self-contained.

> The old `rofi.conf` was never read by rofi (it only loads `config.rasi`), so it was removed and its font setting moved into `config.rasi`. Delete it from your repo.

---

## ✨ Features

- 🚀 **drun / run / window** launchers with icons
- 😀 **Emoji picker** (`rofi-emoji`): selecting an emoji copies it and types it into the focused window
- 📋 **Clipboard history** (`cliphist`): text and images, with delete support
- 🎨 Theme and font defined in one place

---

## ✅ Prerequisites

| Tool                              | Why it's needed                                                            | Install (Arch)                                            |
| --------------------------------- | -------------------------------------------------------------------------- | --------------------------------------------------------- |
| **rofi**                          | The launcher itself (Wayland-capable)                                      | `sudo pacman -S rofi`                                     |
| **rofi-emoji**                    | Provides the `emoji` mode. Without it rofi shows `Mode emoji is not found` | `sudo pacman -S rofi-emoji`                               |
| **wtype**                         | Types the chosen emoji into the focused window on Wayland                  | `sudo pacman -S wtype`                                    |
| **noto-fonts-emoji**              | Emoji glyphs (otherwise you get empty boxes)                               | `sudo pacman -S noto-fonts-emoji`                         |
| **wl-clipboard**                  | `wl-copy` / `wl-paste`, used by emoji copy and by clipboard history        | `sudo pacman -S wl-clipboard`                             |
| **cliphist**                      | Clipboard history store                                                    | `sudo pacman -S cliphist`                                 |
| **libnotify**                     | `notify-send`, used by `clipboard.sh` to say "history is empty"            | `sudo pacman -S libnotify`                                |
| **JetBrainsMono Nerd Font Propo** | Font set in `config.rasi`                                                  | [nerdfonts.com](https://www.nerdfonts.com/font-downloads) |
| **rofi-calc** (optional)          | Calculator mode, defined in the Hyprland config but not bound by default   | `yay -S rofi-calc`                                        |

One command for the essentials:

```bash
sudo pacman -S rofi rofi-emoji wtype noto-fonts-emoji wl-clipboard cliphist libnotify
```

---

## 🚀 Installation

1. **Install the prerequisites** above.

2. **Copy the files:**

   ```bash
   mkdir -p ~/.config/rofi/scripts ~/.config/rofi/themes
   cp config.rasi ~/.config/rofi/
   cp scripts/clipboard.sh ~/.config/rofi/scripts/
   chmod +x ~/.config/rofi/scripts/clipboard.sh
   # optional: move your theme next to the config
   cp ~/.local/share/rofi/themes/spotlight-dark.rasi ~/.config/rofi/themes/
   ```

3. **Start the clipboard watchers.** They are launched by the Hyprland config (`modules/autostart.lua`), but only **at login**. A `hyprctl reload` does **not** start them, so either log out and back in, or start them now:

   ```bash
   wl-paste --type text  --watch cliphist store &
   wl-paste --type image --watch cliphist store &
   ```

4. **Check that everything is in place:**
   ```bash
   pgrep -a wl-paste        # two watchers expected
   cliphist list | head     # entries appear after you copy something
   ```

---

## ⌨️ Keybindings (defined in the Hyprland config)

| Key             | Action              |
| --------------- | ------------------- |
| `SUPER+D`       | App launcher (drun) |
| `SUPER+Space`   | Run dialog          |
| `SUPER+E`       | Emoji picker        |
| `SUPER+SHIFT+C` | Clipboard history   |

### Inside the menus

| Menu      | Key           | Action                                                         |
| --------- | ------------- | -------------------------------------------------------------- |
| Clipboard | `Enter`       | Copy the entry back to the clipboard, then paste with `Ctrl+V` |
| Clipboard | `Alt+d`       | Delete the entry from history (useful for passwords)           |
| Emoji     | `Enter`       | Copy the emoji **and** type it into the focused window         |
| Emoji     | `Shift+Enter` | Menu with other actions                                        |
| Emoji     | `Alt+1`       | Copy only, don't type                                          |

---

## 🛠️ What to Customize

| Setting                 | Location                                   | What to change                                                                                    |
| ----------------------- | ------------------------------------------ | ------------------------------------------------------------------------------------------------- |
| Font                    | `config.rasi` → `font`                     | Any installed font. If it has no effect, the theme sets its own `font`: edit it in the theme file |
| Theme                   | last line of `config.rasi`                 | The theme name (file name without `.rasi`)                                                        |
| Terminal for `run` mode | `config.rasi` → `terminal`                 | Your terminal                                                                                     |
| Icon theme              | `config.rasi` → `icon-theme` (commented)   | e.g. `"Papirus"`                                                                                  |
| Fuzzy search            | `config.rasi` → optional block (commented) | Uncomment `matching`, `sort`, `sorting-method`, `case-smart`                                      |
| Emoji: copy only        | `emoji` in the Hyprland `programs.lua`     | Add `-emoji-mode copy` to stop auto-typing                                                        |

---

## 🩺 Troubleshooting

| Problem                                                               | Fix                                                                                                                                                                          |
| --------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `Mode emoji is not found`                                             | `rofi-emoji` isn't installed (`sudo pacman -S rofi-emoji`). Check with `pacman -Q rofi-emoji`                                                                                |
| Emoji shows empty boxes                                               | Install `noto-fonts-emoji`                                                                                                                                                   |
| Emoji is picked but nothing is typed                                  | `wtype` is missing, or the app ignores virtual-keyboard input. The emoji is already on your clipboard: press `Ctrl+V`, or switch to copy-only mode (see above)               |
| Clipboard window is empty / a "history is empty" notification appears | The watchers aren't running. Run `pgrep -a wl-paste`. If nothing shows, log out and back in, or start them manually (Installation step 3). Then copy something and try again |
| Clipboard picker does nothing                                         | `cliphist` or `wl-clipboard` isn't installed. The script shows a notification naming the missing tool                                                                        |
| Copied images don't paste                                             | Some apps don't accept image data from the clipboard. Try a different target app                                                                                             |
| `@theme` / theme not found                                            | The theme file must be `spotlight-dark.rasi` in `~/.config/rofi/themes/` or `~/.local/share/rofi/themes/`                                                                    |
| Config errors on start                                                | Run `rofi -show drun` from a terminal: rofi prints parse errors there                                                                                                        |
| Icons missing in drun                                                 | Set `icon-theme` in `config.rasi` to an installed icon theme                                                                                                                 |

---

## 🙌 Contributing / Feedback

This is a personal setup shared for others to learn from or adapt. Feel free to open an issue or PR if you spot something broken or have a suggestion.
