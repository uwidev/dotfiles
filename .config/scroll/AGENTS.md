# scroll — live config + Lua extensions (upstream source in `scroll-src/`)

This directory **is** `~/.config/scroll`, the runtime config dir that scroll
loads. scroll is a sway-fork Wayland compositor with a scrolling (PaperWM-style)
layout, animations, and an embedded Lua scripting API.

**The work here is the configuration and the Lua extensions, not the compositor.**
`scroll-src/` is a plain clone of upstream (https://github.com/dawsers/scroll)
kept only as the reference to crawl for the Lua API and compositor behavior.
Don't edit it for config work.

> **2026-11-09:** All custom split scripts were archived under
> `archive/vo-split-2026-11-09/`, and the live `config` stopped loading them.
> See `virtual-output-plan.md` for the slot-focus plan.
>
> **2026-11-29:** `$mod+s` is a split toggle again, via `vo_toggle_split.lua`
> (the only custom Lua the `config` loads). It splits one pane or resets a
> split back to one pane, remembers the visible pair per output (child 0 and
> child 1) so a re-split restores that view, and applies the dotted slot
> placement on DP-4 (`h`) and DP-5 (`v`). A `boot DP-4` line in the `config`
> registers a workspace callback only when no outputs exist; the callback
> queues an IPC `boot-now` command because splits defer while the config is
> still inactive. Reloads never re-split. `$mod+shift+s` was unbound; the
> toggle covers undo. `$mod+alt+f` pins the focused window to DP-4 child 0
> (no-op when DP-4 is unsplit; `$pin_follow` selects follow or nofollow).
> Everything else in the script lists below is historical and lives in
> `archive/`.

## Preferred layout and workflow

- Two monitors: DP-4 is the vertical monitor on the left, DP-5 is the
  horizontal monitor on the right and serves as the center view. The vertical
  monitor is positioned so its bottom aligns with the horizontal monitor's
  bottom, forming an L shape.
- Workspace numbers follow position:
  - DP-4 (vertical): odd bases `1 3 5 7 9` live in the bottom pane; their
    dotted slots `.1 .3 .5 .7 .9` live in the top pane. A default split is
    therefore `.N` above `N`, and boot produces `.1` above `1`.
  - DP-5 (horizontal): even bases `2 4 6 8 10` live in the left pane; their
    dotted slots `.2 .4 .6 .8 .10` live in the right pane. A default split is
    therefore `N` left of `.N`, so `2` is left of `.2`.
  This keeps the mapping stable by position: the dotted side is the slot, the
  base number is the working workspace. A restored custom pair (for example
  `3` above `1`) is replayed as recorded; the slot mapping applies to new
  default pairs.
- DP-4 is split almost all the time. The `boot DP-4` line creates `.1` / `1`
  at startup; the toggle is for the rare unsplit session and for re-splitting.
- The toggle (`$mod+s`) has two states: one pane splits with the output's slot
  pair, a split captures the visible pair and collapses to one pane. A later
  split on a recorded member restores that pair and geometry exactly; a split
  on any other workspace builds a new default pair and replaces the record.
  The record is per physical output and memory-only, so a reload drops it and
  the next collapse recaptures.
- `$mod+alt+f` moves the focused window to DP-4 child 0 (the top pane). The
  `$pin_follow` config variable selects the mode: `nofollow` (default) leaves
  focus and the pointer on the source workspace, `follow` focuses the target
  pane and the window. It is a no-op when DP-4 is unsplit; split first, then
  pin.
- Focus stays on the workspace the action was invoked from; at boot it ends on
  `1` (the bottom pane).

## Layout

- `config` — the live config: vars (`$lua_scripts`, outputs, gaps), keybinds,
  `lua <path>` invocations. This is what scroll actually loads.
- `config.default`, `config.default.mine` — upstream/backup copies, reference
  only; both carry a `# vim: ft=swayconfig` first line, the live `config` does not.
- `vo_toggle_split.lua` — **the only live Lua** (bound to `$mod+s`, plus a
  `lua ... boot DP-4` line in `config`): toggles a virtual-output split on the
  focused output. One pane → `virtual_output split` with the output's mode and
  fraction; already split → capture the visible pair, then `virtual_output
  split reset` until one pane remains. A re-split on a recorded pair restores
  it. DP-4 puts `.N` in child 0 (top) and `N` in child 1 (bottom); DP-5 puts
  `N` left and `.N` right. The record lives in `_G` and is memory-only, so a
  config reload drops it. `pin` (bound to `$mod+alt+f`, mode from
  `$pin_follow`) moves the focused window to DP-4 child 0; `nofollow` keeps
  focus and the pointer on the source workspace. It is a no-op when DP-4 is
  unsplit. Self-contained: no `split_utils`, no lock.
- Everything else is archived in `archive/vo-split-2026-11-09/` (the old
  workspace-split model): `toggle_split_debug.lua` (the previous `$mod+s`
  toggle), `toggle_split.lua`, `toggle_split_lock.lua`, `split_utils.lua`,
  `auto_workspace_split*.lua`, `fullscreen_split.lua`, `pin_secondary.lua`,
  `gaps_secondary.lua`, `swap_output_aware.lua`, `to_out_split_pos.lua`,
  `my_workspace_split.lua`, `test.lua`, `debug_ws_dump.lua`,
  `debug_state_prune.lua`. The `*.bak.*` files there are the only version
  history.
- `todo.md` — known-issue scratch list.
- `reasonix.toml` — unrelated CLI tool config that happens to live here; leave alone.
- `scroll-src/` — upstream clone: branch `master`, clean, in sync with
  `origin/master`, HEAD `1009b5e9` == the installed `/usr/bin/scroll`
  (`1.13-dev-1009b5e9`). No `build/` dir. Compositor source only
  (`sway/`→scroll, `swaybar/`, `swaymsg/`, `swaynag/` renamed); C11 + meson + wlroots.

There is **no git repo at this root** — nothing here is versioned.

## How the pieces connect

- scroll runs a script through the config/IPC command `lua <path> [args...]`
  (or `lua_eval <name> <code>` for inline code). Scripts execute
  **synchronously on the compositor's main thread** — keep them short, never block.
- Every script begins with `local args, state = ...`: `args` = trailing words of
  the binding, `state` = per-script persistent store
  (`scroll.state_get_value` / `scroll.state_set_value`).
- `require("scroll")` is **not a file on disk**: the binary registers the C module
  (`luaL_requiref(state, "scroll", luaopen_scroll, 1)`).
- The archived `split_utils.lua` was loaded by absolute path with `dofile(...)`
  and shared state via `_G.scroll_split_state`; it is not live. The live
  `vo_toggle_split.lua` keeps its own `_G.scroll_vo_split_state`.
- Chained-command idiom:
  `bindsym $mod+alt+f lua to_out_split_pos.lua DP-4 top lua my_workspace_split.lua h 0.45625 0`
  — the trailing words are re-read as the scroll command to run
  (`table.concat(args, " ", 3)`).
- Virtual-output naming: a split has two leaves. DP-4 puts the dotted slot `.N`
  in child 0 (top) and `N` in child 1 (bottom); DP-5 puts `N` left and `.N`
  right. The live toggle renames only the *fresh* workspace when a new slot is
  created, never an existing slot. `workspace swap <name> [name_only]` (name
  only, then full) exchanges pane positions while keeping each workspace's name
  and contents, which is how the base lands in child 1 without a rename. The
  old `.N` sibling and `merge_legacy_sibling` machinery is archived.

## API reference (all in `scroll-src/`)

- `scroll.lua` — `---@meta` definition of the whole API (78 functions:
  `view_*`, `workspace_*`, `container_*`, `output_*`, `focused_*`, `command`,
  `add_callback`, `ipc_send`, JSON helpers…). Fastest signature lookup.
- `sway/scroll.5.scd` — `man 5 scroll`; the `# LUA` section (~line 2078) is the
  authoritative prose doc (args/state, IDs, callbacks, IPC, nested-instance
  debugging recipe).
- `sway/lua.c` — API implementation; `sway/commands/lua.c` — path expansion/loading.
- `README.md` §"Lua Scripting" — worked examples.

## Verify / run

- Live: config change → `scrollmsg reload`; run a script now →
  `scrollmsg -t command 'lua /home/timmy/.config/scroll/foo.lua arg1 arg2'`.
  `scroll.log()` goes to scroll's stderr (wherever the session captures it).
- Static, always available: `luac -p *.lua`. System `lua`/`luac` is 5.5.1;
  installed scroll links liblua 5.5 (and 5.4) and upstream requires `>= 5.4`.
  No `luacheck` / `stylua` / `lua-language-server` installed.
- **A live compositor is reachable** when the session provides it:
  `$SWAYSOCK=/run/user/1000/scroll-ipc.1000.<pid>.sock` and
  `scrollmsg -t command '<cmd>'` drives it (`get_outputs` / `get_workspaces` /
  `get_version`; `exec foot` spawns a test window). `scroll.log()` lands in the
  user journal — read it with
  `journalctl --user -t uwsm_scroll.desktop --since '-5s' -o cat`. Probe with
  `debug_ws_dump.lua`; DP-4 is the user's designated scratch output.
  When no socket exists, fall back to static review only. Nested-instance
  debugging (`scroll -c ~/.config/scroll/config.debug`) is the user's call.
- Upstream build/tests, only if genuinely needed: `meson setup build && ninja -C
  build`, then `python3 -m pytest tests/ --scroll build/scroll`. Lua coverage
  lives in `scroll-src/tests/test_lua_{path,api,error,safety}.py`.

## Conventions

- Script skeleton: `local args, state = ...` → `require("scroll")` →
  `dofile(".../split_utils.lua")` → entry logic → local helpers → callback install.
  Exception: `vo_toggle_split.lua` is self-contained and loads no `split_utils`.
- Split mutations are serialized: the live toggle uses its own `_G` busy flag
  and runs its body under `pcall`; the archived scripts used the `split_utils`
  lock. A future workspace hook must not re-enter the toggle.
- Log every meaningful branch with `scroll.log("<script>: ...")` — these scripts
  are debugged from the compositor log, not with a debugger.
- Scope commands: `scroll.command(ws_or_container, cmd)`; `scroll.command(nil, cmd)`
  for global commands.
- Back up a root script before rewriting it: `<file>.bak.<tag>-<timestamp>`
  (no VCS here).
- `scroll-src/` commits only when explicitly asked, unsigned and never blocking:
  `git -c commit.gpgsign=false commit` (plain `git commit` hangs here — no gpg agent).

## Known issues

- FIXED (2026-09-09): rejoining a dot-named workspace created `..1` instead of
  `1`. Root cause was `"." .. origin_name` in `create_split` (and
  `my_workspace_split.lua`) plus `restore_split_positions` trusting a stale saved
  sibling; both now go through `split_utils.partner_name()` /
  `merge_legacy_sibling()`. Dormant `auto_workspace_split_1.lua` still has the old
  `"." .. this_name` if it is ever revived.
- `todo.md`: "does not correctly join when other has content" — the scenarios
  re-tested after the fix (content on both sides, state present/absent, either
  side focused) now keep both workspaces' windows; likely covered, but the user
  should confirm before the line is dropped.
- The live `vo_toggle_split.lua` keeps a per-output pair record in `_G`
  (memory-only, so a reload drops it) and has a `boot` mode for DP-4: it
  registers a workspace callback only when no outputs exist, then queues an IPC
  `boot-now` command so the split runs after `config->active`. The archived
  toggles (`toggle_split_debug.lua`, `toggle_split.lua`,
  `toggle_split_lock.lua`) are still dormant; they assume the old
  workspace-split model and rename sibling workspaces. Don't plug them back in.
- `swap_output_aware.lua` is fully commented out in `config` — its 20 bindings are
  not live.
