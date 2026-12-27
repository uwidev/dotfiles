# AGENTS.md — Neovim config

## Project

Personal Neovim config based on MiniMax with mini.nvim. It uses Neovim 0.13, Lua, the built-in `vim.pack` plugin manager, and a tracked generated lushwal colorscheme. The tree lives in the home dotfiles repository; preserve unrelated user edits when changing theme or plugin setup.

## Layout

| Path | Purpose |
| --- | --- |
| `init.lua` | Loads `mini.nvim` and defines `Config.now` / `Config.later` startup helpers |
| `plugin/` | Numbered startup config: options, keymaps, Mini setup, lushwal, Markdown, UI, fold padding, plugins |
| `after/` | Filetype and LSP overrides |
| `lua/user/` | Local helpers, including `markdown_fold.lua` |
| `colors/lushwal.vim` | Generated lushwal colorscheme; tracked but never hand-edited |
| `nvim-pack-lock.json` | `vim.pack` lockfile; update through plugin management, not by hand |

## Lushwal integration

- `plugin/35_lushwal.lua` loads the `lushwal` colorscheme when `$XDG_CACHE_HOME/wal/colors.json` (default `~/.cache/wal/colors.json`) is readable; otherwise it falls back to `minischeme`. Only the `mini_nvim` addon is enabled there.
- The source plugin is installed separately at `~/.local/share/nvim/site/pack/core/opt/lushwal.nvim`. Its palette contract, role order and evaluation commands live in that repository's `AGENTS.md` and `Readme.md`.
- `colors/lushwal.vim` is generated. To refresh it after palette or theme changes:

```sh
nvim --headless -u ~/.config/nvim/init.lua +LushwalCompile +qa!
```

- `plugin/37_ui.lua` depends on the `Red..Cyan` and `RedBack..CyanBack` highlight groups for indent guides and bracket pairs. Keep the fallback guard if the active colorscheme does not define them.
- The palette model is wallust attention order with raw pywal base and bright slots. Do not introduce generated base colors or ANSI hue names in this config.

## Markdown and folds

- `plugin/36_markdown.lua` configures Markdown previews, images and table editing; `plugin/39_fold_pad.lua` pads closed fold titles globally.
- `after/ftplugin/markdown.lua` sets `spell` and `nowrap`, uses the HongDown-aware folds in `lua/user/markdown_fold.lua`, and keeps the buffer-local Markdown surrounding rule.

## Verification

| Command | Purpose |
| --- | --- |
| `nvim --headless -u ~/.config/nvim/init.lua +qa!` | Startup smoke test; inspect stderr for errors |
| `nvim --headless -u ~/.config/nvim/init.lua +LushwalCompile +qa!` | Regenerate `colors/lushwal.vim` |
| `git --git-dir="$HOME/.dotfiles" --work-tree="$HOME" status --short -- .config/nvim` | Check the nvim tree before and after edits |

## Constraints

- Use two-space indentation and single-quoted Lua strings to match the existing config.
- Use `vim.pack.add` for new plugins; do not add another plugin manager.
- The home dotfiles bare repo is at `~/.dotfiles` (origin `git@github.com:uwidev/dotfiles.git`; shell alias `dotfiles`). It is the only Git metadata for this tree: the nested `~/.config/nvim/.git` was retired and removed; do not recreate it.
- Use `git --git-dir="$HOME/.dotfiles" --work-tree="$HOME"` for status and commits, and commit only `.config/nvim` changes when syncing this tree. Push the dotfiles repo through its `origin` when requested; do not add another remote.
- Do not manually edit `colors/lushwal.vim` or generated lockfile content.
