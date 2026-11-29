# 󰈮 Neovim Setup: Features, Languages & Keymaps

> A modular, IDE-style Neovim 0.12 config built on **lazy.nvim**, tuned for **Java**, **Python**, **C/C++** and **web development**.

**Leader** `Space` · **Local leader** `\` · **Theme** Tokyo Night (night) · **Config root** `~/.config/nvim`

---

## 📑 Contents

|  #  | Section             | What's inside                                    |
| :-: | ------------------- | ------------------------------------------------ |
|  1  | Features            | What this setup can do                           |
|  2  | Supported languages | LSP, syntax, formatter and debugger per language |
|  3  | Notation & tips     | How to read this sheet                           |
|  4  | General             | Windows, buffers, movement, save/quit            |
|  5  | Find                | Telescope                                        |
|  6  | File explorer       | Neo-tree                                         |
|  7  | LSP                 | Go-to, rename, code actions                      |
|  8  | Formatting          | conform                                          |
|  9  | Completion          | nvim-cmp and snippets                            |
| 10  | Diagnostics list    | Trouble                                          |
| 11  | Git                 | gitsigns                                         |
| 12  | Debugging           | nvim-dap                                         |
| 13  | Java                | jdtls tools                                      |
| 14  | Markdown            | Render and preview                               |
| 15  | Editing helpers     | Surround, comments, folds, TODOs                 |
| 16  | Commands            | Handy `:` commands                               |
| 17  | Reference           | File locations and leader prefixes               |

---

# ✨ 1. Features

| Area                      | What you get                                                           | Powered by                                                  |
| ------------------------- | ---------------------------------------------------------------------- | ----------------------------------------------------------- |
| **Language intelligence** | Go-to definition, references, rename, code actions, hover, inlay hints | Neovim LSP + `nvim-lspconfig`                               |
| **Tool management**       | One-place install of servers, formatters and debug adapters            | `mason.nvim` + `mason-tool-installer`                       |
| **Completion**            | LSP, snippets, paths, buffer words, cmdline completion                 | `nvim-cmp` + `LuaSnip` + `friendly-snippets`                |
| **Syntax & structure**    | Accurate highlighting, indentation, folding, sticky function header    | `nvim-treesitter` + `treesitter-context`                    |
| **Formatting**            | Format on save with the right formatter per language                   | `conform.nvim`                                              |
| **Debugging**             | Breakpoints, stepping, variables UI, inline values                     | `nvim-dap` + `dap-ui` + `virtual-text`                      |
| **Java tooling**          | Lombok, debug, JUnit tests, refactors, organize imports                | `nvim-jdtls`                                                |
| **Search & navigation**   | Files, grep, buffers, symbols, diagnostics, keymaps                    | `telescope.nvim` + `fzf-native`                             |
| **File explorer**         | Sidebar tree with file operations and git status                       | `neo-tree.nvim`                                             |
| **Git**                   | Signs, hunk staging, blame, hunk previews and diffs                    | `gitsigns.nvim`                                             |
| **Diagnostics panel**     | Project/buffer problems, symbols, quickfix                             | `trouble.nvim`                                              |
| **Editing helpers**       | Surround, auto-pairs, auto-close HTML tags, comments                   | `nvim-surround`, `nvim-autopairs`, `nvim-ts-autotag`        |
| **Markdown**              | In-buffer rendering and live browser preview                           | `render-markdown` + `markdown-preview`                      |
| **UI**                    | Statusline, indent guides, TODO highlights, key hints                  | `lualine`, `indent-blankline`, `todo-comments`, `which-key` |
| **Lua development**       | Neovim API completion and docs when editing this config                | `lazydev.nvim`                                              |

---

# 🌐 2. Supported Languages

| Language                                                   | LSP server           | Syntax (treesitter) | Formatter                          | Debugger                                        |
| ---------------------------------------------------------- | -------------------- | :-----------------: | ---------------------------------- | ----------------------------------------------- |
| **Java**                                                   | `jdtls` (+ Lombok)   |         ✅          | `google-java-format` (4 spaces)    | ✅ `java-debug-adapter` + JUnit via `java-test` |
| **Python**                                                 | `pyright`            |         ✅          | `ruff` (format + organize imports) | ✅ `debugpy`                                    |
| **C**                                                      | `clangd`             |         ✅          | `clang-format` (4 spaces)          | ✅ `codelldb`                                   |
| **C++**                                                    | `clangd`             |         ✅          | `clang-format` (4 spaces)          | ✅ `codelldb`                                   |
| **JavaScript**                                             | `ts_ls`              |         ✅          | `prettier`                         | none                                            |
| **TypeScript / TSX**                                       | `ts_ls`              |         ✅          | `prettier`                         | none                                            |
| **HTML**                                                   | `html` + `emmet`     |         ✅          | `prettier`                         | none                                            |
| **CSS**                                                    | `cssls` + `emmet`    |         ✅          | `prettier`                         | none                                            |
| **Lua**                                                    | `lua_ls` + `lazydev` |         ✅          | `stylua`                           | none                                            |
| **JSON**                                                   | `jsonls`             |         ✅          | `prettier`                         | none                                            |
| **YAML**                                                   | `yamlls`             |         ✅          | `prettier`                         | none                                            |
| **XML** (e.g. `pom.xml`)                                   | `lemminx`            |         ✅          | whitespace trim                    | none                                            |
| **Markdown**                                               | none                 |    ✅ (+ inline)    | `prettier`                         | none                                            |
| **TOML · SQL · Bash**                                      | none                 |         ✅          | whitespace trim                    | none                                            |
| **Vim script · vimdoc · query · regex · diff · gitcommit** | none                 |         ✅          | whitespace trim                    | none                                            |

> [!NOTE]
> Treesitter parsers install automatically. Servers, formatters and debug adapters are installed by Mason (`:Mason`, `:MasonToolsInstall`). Languages with no dedicated formatter just get trailing whitespace trimmed on save.

---

# 📖 3. Notation & Tips

| Symbol                | Meaning                                                           |
| --------------------- | ----------------------------------------------------------------- |
| `<leader>`            | `Space`                                                           |
| `<C-x>`               | `Ctrl + x`                                                        |
| `<S-x>`               | `Shift + x`                                                       |
| `<CR>`                | `Enter`                                                           |
| `<BS>`                | `Backspace`                                                       |
| **n · v · x · i · o** | Normal · Visual · Visual-block/select · Insert · Operator-pending |

Tags: **(LSP)** needs an attached language server · **(Java)** Java buffers only · **(Markdown)** Markdown files only.

> [!TIP]
> Press `Space` and wait to see every mapping in **which-key**. `Space ?` shows only the current buffer's keymaps. `Space f k` fuzzy-searches all keymaps.

---

# ⌨️ 4. General

| Key                             | Mode | Action                                           |
| ------------------------------- | :--: | ------------------------------------------------ |
| `<Esc>`                         |  n   | Clear search highlight                           |
| `<C-h>` `<C-j>` `<C-k>` `<C-l>` |  n   | Focus left / lower / upper / right window        |
| `<S-h>` / `<S-l>`               |  n   | Previous / next buffer                           |
| `<leader>bd`                    |  n   | Close buffer                                     |
| `J` / `K`                       |  v   | Move selected lines down / up                    |
| `<` / `>`                       |  v   | Indent and keep selection                        |
| `<C-d>` / `<C-u>`               |  n   | Half-page down / up, cursor centered             |
| `n` / `N`                       |  n   | Next / previous match, centered                  |
| `<leader>p`                     |  x   | Paste over selection without losing the register |
| `<C-s>`                         | n, x | Save file                                        |
| `<leader>qq`                    |  n   | Quit all                                         |
| `<leader>?`                     |  n   | Buffer-local keymaps (which-key)                 |

> [!NOTE]
> `<C-s>` is not mapped in insert mode, where it is Neovim's built-in signature help.

---

# 🔍 5. Find (Telescope)

| Key          | Action                       |
| ------------ | ---------------------------- |
| `<leader>ff` | Find files                   |
| `<leader>fg` | Live grep                    |
| `<leader>fw` | Grep word under cursor       |
| `<leader>fb` | Open buffers                 |
| `<leader>fr` | Recent files                 |
| `<leader>fh` | Help tags                    |
| `<leader>fk` | Keymaps                      |
| `<leader>fd` | Diagnostics                  |
| `<leader>fs` | Document symbols             |
| `<leader>ft` | TODO comments                |
| `<leader>/`  | Fuzzy find in current buffer |

**Inside the prompt**

| Key                             | Action                           |
| ------------------------------- | -------------------------------- |
| `<C-j>` / `<C-k>`               | Next / previous result           |
| `<C-n>` / `<C-p>`               | Next / previous result (default) |
| `<CR>`                          | Open                             |
| `<C-x>` / `<C-v>` / `<C-t>`     | Open in split / vsplit / tab     |
| `<C-u>` / `<C-d>`               | Scroll preview                   |
| `<Esc>` / `<C-c>`               | Close                            |
| `<C-/>` (insert) · `?` (normal) | Show all Telescope mappings      |

---

# 🌳 6. File Explorer (Neo-tree)

| Key         | Action          |
| ----------- | --------------- |
| `<leader>e` | Toggle Neo-tree |
| `<leader>o` | Focus Neo-tree  |

**Inside Neo-tree** (press `?` there for the full list)

| Key       | Action                      | Key             | Action               |
| --------- | --------------------------- | --------------- | -------------------- |
| `<CR>`    | Open / expand               | `y` / `x` / `p` | Copy / cut / paste   |
| `s` / `S` | Vertical / horizontal split | `c` / `m`       | Copy / move (prompt) |
| `t`       | Open in new tab             | `H`             | Toggle hidden files  |
| `a` / `A` | New file / new directory    | `/`             | Fuzzy filter         |
| `d`       | Delete                      | `<BS>`          | Up a directory       |
| `r`       | Rename                      | `.`             | Set as root          |
| `R`       | Refresh                     | `P`             | Toggle preview       |
| `z`       | Collapse all                | `q`             | Close                |

> [!NOTE]
> `<Space>` is disabled inside Neo-tree so it never clashes with the leader key.

---

# 🧠 7. LSP (Code Intelligence) _(LSP)_

**Your mappings**

| Key          | Mode | Action                   |
| ------------ | :--: | ------------------------ |
| `gd`         |  n   | Go to definition         |
| `gD`         |  n   | Go to declaration        |
| `gy`         |  n   | Go to type definition    |
| `<leader>rn` |  n   | Rename symbol            |
| `<leader>ca` | n, v | Code action              |
| `<leader>cd` |  n   | Line diagnostics (float) |
| `<leader>ch` |  n   | Toggle inlay hints       |

**Neovim built-ins (0.11+)**

| Key         | Action                 | Key         | Action            |
| ----------- | ---------------------- | ----------- | ----------------- |
| `K`         | Hover docs             | `grn`       | Rename            |
| `grr`       | References             | `gra`       | Code action       |
| `gri`       | Implementation         | `gO`        | Document symbols  |
| `grt`       | Type definition        | `<C-s>` (i) | Signature help    |
| `[d` / `]d` | Prev / next diagnostic | `<C-w>d`    | Diagnostics float |

---

# 🎨 8. Formatting (conform)

| Key          | Mode | Action                     |
| ------------ | :--: | -------------------------- |
| `<leader>cf` | n, v | Format buffer or selection |

Format on save is **on**. Formatter per language is listed in [section 2](#-2-supported-languages).

---

# 💡 9. Completion (nvim-cmp)

**Insert mode**

| Key                 | Action                                                    |
| ------------------- | --------------------------------------------------------- |
| `<C-Space>`         | Open completion menu                                      |
| `<Tab>` / `<S-Tab>` | Next / previous item, or jump forward / back in a snippet |
| `<C-n>` / `<C-p>`   | Next / previous item                                      |
| `<CR>`              | Confirm (only if you selected an item)                    |
| `<C-y>`             | Confirm selected item                                     |
| `<C-e>`             | Close menu                                                |
| `<C-b>` / `<C-f>`   | Scroll docs up / down                                     |

**Command line** (`:` and `/`): `<Tab>` / `<S-Tab>` cycle suggestions.

**Sources:** LSP · snippets · file paths · buffer words · Lua API (`lazydev`) · cmdline.

---

# 🚦 10. Diagnostics List (Trouble)

| Key          | Action                                    |
| ------------ | ----------------------------------------- |
| `<leader>xx` | Project diagnostics                       |
| `<leader>xX` | Buffer diagnostics                        |
| `<leader>cs` | Document symbols                          |
| `<leader>cl` | LSP definitions / references (right side) |
| `<leader>xL` | Location list                             |
| `<leader>xQ` | Quickfix list                             |
| `<leader>xt` | TODO comments                             |

Inside Trouble: `<CR>` jump · `q` close · `?` help.

---

# 🌿 11. Git (gitsigns)

| Key          | Mode | Action                        |
| ------------ | :--: | ----------------------------- |
| `]h` / `[h`  |  n   | Next / previous hunk          |
| `<leader>hs` | n, v | Stage hunk or selected lines  |
| `<leader>hr` | n, v | Reset hunk or selected lines  |
| `<leader>hS` |  n   | Stage whole buffer            |
| `<leader>hp` |  n   | Preview hunk                  |
| `<leader>hd` |  n   | Diff this file                |
| `<leader>gb` |  n   | Blame line (full)             |
| `<leader>gB` |  n   | Toggle inline line blame      |
| `ih`         | o, x | Hunk text object (e.g. `dih`) |

---

# 🐞 12. Debugging (nvim-dap)

| Key     | Alternative         | Action                           |
| ------- | ------------------- | -------------------------------- |
| `<F5>`  | `<leader>dc`        | Start / continue                 |
| `<F10>` | `<leader>do`        | Step over                        |
| `<F11>` | `<leader>di`        | Step into                        |
| `<F12>` | `<leader>dO`        | Step out                         |
|         | `<leader>db`        | Toggle breakpoint                |
|         | `<leader>dB`        | Conditional breakpoint           |
|         | `<leader>dC`        | Run to cursor                    |
|         | `<leader>dl`        | Run last session                 |
|         | `<leader>dr`        | Toggle REPL                      |
|         | `<leader>dt`        | Terminate session                |
|         | `<leader>du`        | Toggle debug UI                  |
|         | `<leader>de` (n, v) | Evaluate expression or selection |

> [!TIP]
> The debug UI opens when a session starts and **stays open** after the program exits so you can read the output. Close it with `<leader>du`. Use the `<leader>d*` keys if your compositor grabs `F11`/`F12`.

---

# ☕ 13. Java _(Java)_

| Key          | Mode | Action              |
| ------------ | :--: | ------------------- |
| `<leader>jo` |  n   | Organize imports    |
| `<leader>jv` | n, v | Extract variable    |
| `<leader>jc` | n, v | Extract constant    |
| `<leader>jm` |  v   | Extract method      |
| `<leader>jt` |  n   | Test nearest method |
| `<leader>jT` |  n   | Test whole class    |

Also on by default: Lombok support, decompiled-source navigation, hot code replace while debugging, parameter-name inlay hints.

---

# 📝 14. Markdown _(Markdown)_

| Key          | Action                     |
| ------------ | -------------------------- |
| `<leader>mr` | Toggle in-buffer rendering |
| `<leader>mp` | Toggle browser preview     |

---

# 🛠️ 15. Editing Helpers

**Surround (nvim-surround)**

| Keys               | Action                 | Example                 |
| ------------------ | ---------------------- | ----------------------- |
| `ys{motion}{char}` | Add surround           | `ysiw"` quotes the word |
| `yss{char}`        | Surround the line      | `yss)`                  |
| `ds{char}`         | Delete surround        | `ds"`                   |
| `cs{old}{new}`     | Change surround        | `cs"'`                  |
| `S{char}`          | Surround selection (v) | `S)`                    |
| `<C-g>s{char}`     | Surround at cursor (i) |                         |

Aliases: `b` = `)` · `B` = `}` · `r` = `]` · `q` = any quote · `t` = HTML tag · `f` = function call.

**Comments (built-in)**

| Keys         | Action                                  |
| ------------ | --------------------------------------- |
| `gcc`        | Toggle comment on line                  |
| `gc{motion}` | Toggle over motion (`gcap` = paragraph) |
| `gc` (v)     | Toggle on selection                     |

**TODO comments:** `]t` / `[t` next / previous.

**Folding (treesitter, all open by default)**

| Key         | Action                 |
| ----------- | ---------------------- |
| `za`        | Toggle fold            |
| `zo` / `zc` | Open / close fold      |
| `zR` / `zM` | Open / close all folds |

**Automatic, no keys needed**

- Brackets and quotes auto-pair. HTML/JSX tags auto-close and auto-rename.
- Yanked text flashes, and files reopen at your last cursor position.
- `q` closes help, quickfix, man and checkhealth windows.
- Files changed outside Neovim reload on focus.

---

# 🧰 16. Useful Commands

| Command                        | What it does                                     |
| ------------------------------ | ------------------------------------------------ |
| `:Lazy`                        | Plugin manager (`S` sync · `U` update · `L` log) |
| `:Mason`                       | Manage servers, formatters, debug adapters       |
| `:MasonToolsInstall`           | Install tools listed in `mason-tools.lua`        |
| `:ConformInfo`                 | Active formatters for this buffer                |
| `:checkhealth vim.lsp`         | LSP status                                       |
| `:checkhealth nvim-treesitter` | Parser and compiler status                       |
| `:TSUpdate`                    | Update treesitter parsers                        |
| `:Trouble diagnostics toggle`  | Open diagnostics list                            |
| `:Neotree`                     | Open file tree                                   |
| `:Telescope`                   | List all pickers                                 |
| `:RenderMarkdown toggle`       | Toggle in-buffer Markdown rendering              |
| `:MarkdownPreviewToggle`       | Toggle browser preview                           |

---

# 🗂️ 17. Reference

**Leader prefixes**

| Prefix      | Group                       | Prefix      | Group     |
| ----------- | --------------------------- | ----------- | --------- |
| `<leader>b` | Buffer                      | `<leader>h` | Git hunks |
| `<leader>c` | Code (LSP, format, symbols) | `<leader>j` | Java      |
| `<leader>d` | Debug                       | `<leader>m` | Markdown  |
| `<leader>f` | Find                        | `<leader>q` | Quit      |
| `<leader>g` | Git (blame)                 | `<leader>x` | Trouble   |

**Where things are defined**

| Group                 | File                                                |
| --------------------- | --------------------------------------------------- |
| General               | `lua/config/keymaps.lua`                            |
| Options / autocmds    | `lua/config/options.lua`, `lua/config/autocmds.lua` |
| LSP                   | `lua/plugins/lsp.lua`                               |
| Java                  | `ftplugin/java.lua`, `lua/plugins/java.lua`         |
| Formatting            | `lua/plugins/formatting.lua`                        |
| Completion            | `lua/plugins/cmp.lua`                               |
| Treesitter            | `lua/plugins/treesitter.lua`                        |
| Debugging             | `lua/plugins/dap.lua`                               |
| Telescope & theme     | `lua/plugins/ui.lua`                                |
| Neo-tree              | `lua/plugins/neotree.lua`                           |
| Trouble               | `lua/plugins/trouble.lua`                           |
| Git                   | `lua/plugins/gitsigns.lua`                          |
| Markdown              | `lua/plugins/markdown.lua`                          |
| TODOs & indent guides | `lua/plugins/extras.lua`                            |
| Tool installer        | `lua/plugins/mason-tools.lua`                       |
| which-key groups      | `lua/plugins/which-key.lua`                         |
