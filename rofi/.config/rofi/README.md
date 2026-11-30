# Rofi Configuration

A [rofi](https://github.com/davatorium/rofi) setup for Hyprland with a Spotlight-style theme that matches the Waybar colors. The launcher has **tabs with mode icons** (Apps, Run, Windows) so you always see which mode you are in. The **emoji picker is a grid** in its own window, and there is a clipboard history picker.

> ⚠️ **Personal setup:** the terminal, font and icon theme are mine. Adjust them in `config.rasi` and the themes.

---

## 📁 Structure

```text
~/.config/rofi/
├── config.rasi                 # Modes, icons, mode names, terminal, theme selection
├── themes/
│   ├── spotlight-cyan.rasi     # Main theme: layout, colors, font
│   └── emoji-grid.rasi         # Emoji picker: same look, results as a grid
└── scripts/
    └── clipboard.sh            # Clipboard history picker (cliphist + rofi)
```

`config.rasi` loads `themes/spotlight-cyan.rasi` by a path relative to itself, and `emoji-grid.rasi` imports `spotlight-cyan`. **Both theme files must be in `~/.config/rofi/themes/`.**

---

## ✨ What it looks like

```text
┌──────────────────────────────────────────────┐        ┌──────────────────────────────────────────┐
│  [apps icon] Apps   Search...                │        │  [smiley] Emoji   Search...              │
│ ┌────────┐ ┌──────┐ ┌─────────┐              │        │   😀  😃  😄  😁  😆  😅  🤣  😂  🙂   │
│ │  Apps  │ │  Run │ │ Windows │              │        │   🙃  😉  😊  😇  🥰  😍  🤩  😘  😗   │
│ └────────┘ └──────┘ └─────────┘              │        │   ...                                    │
│  [icon]  Firefox                             │        └──────────────────────────────────────────┘
│  [icon]  Ghostty                             │
└──────────────────────────────────────────────┘
        launcher (Super+D / Space / W)                          emoji grid (Super+E)
```

| Window                      | Icon      | What it lists                            |
| --------------------------- | --------- | ---------------------------------------- |
| Apps (`drun`)               | grid      | Desktop applications, **with app icons** |
| Run (`run`)                 | terminal  | Executables from your `PATH`             |
| Windows (`window`)          | window    | Open windows, **with app icons**         |
| Emoji (own window, grid)    | smiley    | Emoji, searchable by name and keyword    |
| Clipboard (separate script) | clipboard | Clipboard history                        |

> **About icons in Run mode:** `run` lists raw executables (`ls`, `grep`, `btop`, ...), which have no icon in the system's icon theme, so rofi cannot show one. Use **Apps** for anything with an icon; the terminal icon on the tab tells you that you are in the command runner.

> **Why is emoji not a tab?** A theme can't change layout per mode, so an emoji tab would show a list like the other tabs. The grid needs its own theme, which means its own window.

---

## ✅ Prerequisites

| Tool                              | Why it's needed                                                    | Install (Arch)                                            |
| --------------------------------- | ------------------------------------------------------------------ | --------------------------------------------------------- |
| **rofi**                          | The launcher itself (Wayland-capable)                              | `sudo pacman -S rofi`                                     |
| **rofi-emoji**                    | The emoji picker (`Super+E`)                                       | `sudo pacman -S rofi-emoji`                               |
| **wtype**                         | Types the chosen emoji into the focused window on Wayland          | `sudo pacman -S wtype`                                    |
| **noto-fonts-emoji**              | Emoji glyphs                                                       | `sudo pacman -S noto-fonts-emoji`                         |
| **papirus-icon-theme**            | App icons in Apps and Windows modes (`icon-theme: "Papirus-Dark"`) | `sudo pacman -S papirus-icon-theme`                       |
| **JetBrainsMono Nerd Font Propo** | Font and the mode icon glyphs                                      | [nerdfonts.com](https://www.nerdfonts.com/font-downloads) |
| **wl-clipboard**                  | `wl-copy` / `wl-paste` for emoji copy and clipboard history        | `sudo pacman -S wl-clipboard`                             |
| **cliphist**                      | Clipboard history store                                            | `sudo pacman -S cliphist`                                 |
| **libnotify**                     | `notify-send`, used by `clipboard.sh`                              | `sudo pacman -S libnotify`                                |
| **rofi-calc** (optional)          | Calculator mode                                                    | `yay -S rofi-calc`                                        |

```bash
sudo pacman -S rofi rofi-emoji wtype noto-fonts-emoji papirus-icon-theme wl-clipboard cliphist libnotify
```

---

## 🚀 Installation

1. **Install the prerequisites.**

2. **Copy the files** (the `themes/` folder is the part that matters most):

   ```bash
   mkdir -p ~/.config/rofi/themes ~/.config/rofi/scripts
   cp config.rasi ~/.config/rofi/
   cp themes/*.rasi ~/.config/rofi/themes/
   cp scripts/clipboard.sh ~/.config/rofi/scripts/
   chmod +x ~/.config/rofi/scripts/clipboard.sh
   ```

3. **Check that the files are where rofi looks:**

   ```bash
   ls ~/.config/rofi ~/.config/rofi/themes
   # expected: config.rasi, scripts, themes   /   spotlight-cyan.rasi, emoji-grid.rasi
   ```

4. **Start the clipboard watchers.** The Hyprland config launches them at login, but a `hyprctl reload` does **not** start them. Log out and back in, or run:

   ```bash
   wl-paste --type text  --watch cliphist store &
   wl-paste --type image --watch cliphist store &
   ```

5. **Try it:** `rofi -show drun`. If something is wrong, rofi shows a popup naming the problem.

---

## ⌨️ Keybindings (defined in the Hyprland config)

| Key             | Action            |
| --------------- | ----------------- |
| `SUPER+D`       | App launcher      |
| `SUPER+Space`   | Run dialog        |
| `SUPER+W`       | Window switcher   |
| `SUPER+E`       | Emoji grid        |
| `SUPER+SHIFT+C` | Clipboard history |

### Inside the launcher (Apps / Run / Windows)

| Key                                   | Action                                |
| ------------------------------------- | ------------------------------------- |
| `Shift+→` / `Shift+←` (or `Ctrl+Tab`) | Next / previous mode (or click a tab) |
| `Enter`                               | Run / switch to the selection         |
| `Esc`                                 | Close                                 |

### Inside the emoji grid

| Key                 | Action                                                                       |
| ------------------- | ---------------------------------------------------------------------------- |
| Arrow keys          | Move around the grid                                                         |
| Type                | Search by name or keyword. `@sym` limits to a group, `#mammal` to a subgroup |
| `Enter`             | Copy the emoji **and** type it into the focused window                       |
| `Alt+1`             | Copy only, don't type                                                        |
| `Shift+Enter`       | Menu with other actions (name, codepoint)                                    |
| `Ctrl+B` / `Ctrl+F` | Move the text cursor in the search box (Left/Right move the selection here)  |

### Inside the clipboard picker

| Key     | Action                                                         |
| ------- | -------------------------------------------------------------- |
| `Enter` | Copy the entry back to the clipboard, then paste with `Ctrl+V` |
| `Alt+d` | Delete the entry from history (useful for passwords)           |

---

## 🛠️ What to Customize

| Setting                  | Location                                                 | What to change                                                     |
| ------------------------ | -------------------------------------------------------- | ------------------------------------------------------------------ |
| Font                     | `themes/spotlight-cyan.rasi` → `font` in the first block | Keep a Nerd Font: the mode icons are Font Awesome glyphs           |
| Colors                   | `themes/spotlight-cyan.rasi` → palette at the top        | `accent` is the cyan highlight, `bg-*` the greys (same as Waybar)  |
| Launcher size / position | `spotlight-cyan.rasi` → `window`                         | `width`, `y-offset`                                                |
| Number of rows           | `spotlight-cyan.rasi` → `listview` → `lines`             |                                                                    |
| Grid size                | `emoji-grid.rasi` → `listview`                           | `columns` and `lines`. Emoji size: `font` in `element-text`        |
| Modes and their order    | `config.rasi` → `modes`                                  | Each needs a `display-<mode>` line                                 |
| Mode icons and names     | `config.rasi` → `display-*`                              | Any text or glyph                                                  |
| Calculator mode          | `config.rasi` (commented)                                | Add `calc` to `modes`, uncomment `display-calc`. Needs `rofi-calc` |
| Icon theme               | `config.rasi` → `icon-theme`                             | Any installed icon theme                                           |
| Terminal                 | `config.rasi` → `terminal`                               |                                                                    |

---

## 🩺 Troubleshooting

| Problem                                                     | Fix                                                                                                                                                                                                                                         |
| ----------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Cream default theme and a popup: `Failed to open theme`     | The theme file isn't there. Run `ls ~/.config/rofi/themes/`: you need `spotlight-cyan.rasi` (and `emoji-grid.rasi` for the grid). Copy the `themes/` folder (Installation step 2)                                                           |
| Emoji grid opens in the plain theme                         | Same cause: `emoji-grid.rasi` is missing from `~/.config/rofi/themes/`                                                                                                                                                                      |
| Popup: `Mode emoji is not found`                            | `rofi-emoji` isn't installed (`sudo pacman -S rofi-emoji`)                                                                                                                                                                                  |
| Typing in the emoji grid finds nothing                      | The grid shows only the emoji, and name search is done by the plugin. If it doesn't work on your version, remove `-emoji-format '{emoji}'` from `emoji` in the Hyprland `programs.lua`: names come back, as a list-style label in each cell |
| Left/Right don't move in the grid                           | The `-kb-row-left/-right` options are missing from the emoji command in `programs.lua`                                                                                                                                                      |
| Parse error in a theme                                      | Run `G_MESSAGES_DEBUG=Parser rofi -show drun` in a terminal: it prints the exact line                                                                                                                                                       |
| Tab or prompt icons show as empty boxes                     | The Nerd Font isn't installed, or the `font` line in the theme names a font without those glyphs                                                                                                                                            |
| No app icons                                                | Install `papirus-icon-theme`, or set `icon-theme` to one you have                                                                                                                                                                           |
| Run mode has no icons                                       | Expected (see the note above)                                                                                                                                                                                                               |
| Font didn't change                                          | Fonts are set in the themes, not in `config.rasi`                                                                                                                                                                                           |
| Emoji picked but nothing typed                              | `wtype` is missing, or the app ignores virtual-keyboard input. The emoji is already copied: press `Ctrl+V`. Or add `-emoji-mode copy` to the emoji command                                                                                  |
| Emoji show as boxes                                         | Install `noto-fonts-emoji`                                                                                                                                                                                                                  |
| Clipboard window is empty / "history is empty" notification | Watchers aren't running: `pgrep -a wl-paste`, then log out and in or start them manually (Installation step 4)                                                                                                                              |
| Test a tweak without editing files                          | `rofi -show drun -theme-str 'window { width: 800px; }'`                                                                                                                                                                                     |

---

## 🙌 Contributing / Feedback

This is a personal setup shared for others to learn from or adapt. Feel free to open an issue or PR if you spot something broken or have a suggestion.
