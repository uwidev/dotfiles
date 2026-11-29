# Virtual-output slot focus plan

Status: slot mapping not implemented. Cleanup finished 2026-11-09. Super+S is a
split toggle (`vo_toggle_split.lua`); Super+Shift+S was unbound 2026-11-29. This
is a proposal for the `.1`, `.3`, `.5` workspace-to-pane mapping and the
Super+F1/F2/F3 focus binds.

## Current state

- The live `config` loads one custom virtual-output script: `vo_toggle_split.lua`
  on Super+S. It runs `virtual_output split h 0.45625 0` when the focused output
  has one pane, and `virtual_output split reset` until one pane remains when it
  has more.
- Super+Shift+S is unbound. `virtual_output split reset` is now reached only
  through the toggle.
- The old split scripts are in `archive/vo-split-2026-11-09/`.
- At 2026-11-29 DP-4 was split top/bottom (workspace 3 above 1, fraction
  0.45625) and DP-5 was a single pane holding workspaces 2 and 4.
- Mod+Alt+F is unbound.

## Goal

- Super+F1 focuses the top pane on DP-4 and makes workspace `.1` visible there.
- Super+F3 focuses the next DP-4 pane and makes `.3` visible there.
- Super+F2 focuses the first DP-5 pane and makes `.2` visible there.
- The same pattern extends to F4 through F10.
- The bind works from any focused output and creates the pane if it does not
  exist yet.

## Slot model

Two possible models. Start with A. Keep the slot table data-driven so B is a
table change, not a rewrite.

### A. Two slots per output (minimal)

- DP-4: top slot `.1`, bottom slot `.3`.
- DP-5: left slot `.2`, right slot `.4`.
- F1/F3 target the two DP-4 slots; F2/F4 target the two DP-5 slots.
- F5/F7/F9 can either alias the nearest slot or remain unbound.

Pros: simple; matches the two-pane split the compositor creates with `h` or
`v`. Cons: does not use the full 1, 3, 5, 7, 9 numbering.

### B. Five slots per output (full numbering)

- DP-4 top to bottom: `.1`, `.3`, `.5`, `.7`, `.9`.
- DP-5 left to right: `.2`, `.4`, `.6`, `.8`, `.10`.
- Five slots require repeated splits and make the panes narrow.
- Fractions can be tuned, for example 0.2, 0.25, 0.333, 0.5, so the stack is even.

Recommendation: implement A first, then extend the slot table to B if the
narrow panes are useful.

## Focus algorithm (`slot_focus.lua`)

Input: one number from 1 to 10. The script maps it to an output and a slot:

```
slot 1 -> DP-4 index 1 -> .1
slot 2 -> DP-5 index 1 -> .2
slot 3 -> DP-4 index 2 -> .3
slot 4 -> DP-5 index 2 -> .4
...
```

Steps:

1. Find the physical output with `scroll.root_get_outputs` and
   `scroll.output_get_name`.
2. Get its leaf virtual outputs with `scroll.output_get_virtual_outputs`.
3. Sort the leaves along the split axis:
   - If the leaves differ in `split_rect.y`, sort by y. This is the DP-4 stack.
   - Else sort by x. This is the DP-5 row.
   - A single leaf is index 1.
4. If the requested index is larger than the leaf count:
   - Option 1: log and do nothing.
   - Option 2: split the last leaf with the output's default direction
     (`h` for DP-4, `v` for DP-5) until the index exists.
   - Recommend Option 2 for F1/F3 because the user wants immediate focus.
5. Focus the target leaf with `focus output <leaf.name>`. VO names are dynamic
   (`DP-4-VO37`), so resolve them at run time and never hardcode.
6. Find workspace `.N` by name:
   - If it exists and its `virtual_output` is the target leaf, focus it with
     `workspace .N`.
   - If it exists in another leaf, move it with
     `move workspace to output <leaf.name>` and then focus it with `workspace .N`.
   - If it does not exist, focus the leaf and run `workspace .N`. A new
     workspace attaches to the output's active virtual output, which is the
     focused leaf.
7. Log the result.

## Keybind sketch

Use a placeholder modifier token in the document; the config uses its normal
modifier variable.

```
bindsym <mod>+F1 lua <scripts>/slot_focus.lua 1
bindsym <mod>+F2 lua <scripts>/slot_focus.lua 2
bindsym <mod>+F3 lua <scripts>/slot_focus.lua 3
...
```

The script owns the slot table, so the config stays small.

Alternative without Lua: uncomment the existing `workspace .N` binds. They focus
the workspace wherever it is, but do not guarantee the top pane. Use them only
if the dotted workspace is already in the right pane.

## Edge cases and costs

- Empty workspaces are garbage-collected. Slots cannot be pre-created empty, so
  the F-key creates the workspace on demand. That is why the bind does create
  and focus in one step.
- Moving the only workspace out of a pane makes the compositor create a fresh
  placeholder in the old pane. The placeholder is the pane's active workspace,
  so it survives. A cleanup pass can move a real workspace back or reuse the
  placeholder. Do not fight the invariant.
- `focus output` on a VO name focuses the pane but does not switch its
  workspace. The follow-up `workspace .N` is what makes `.N` visible there.
- Nested splits: sorting all leaves by y or x gives a stable slot order even
  when the tree has more than two levels.
- DP-4 is rotated 270 degrees. Sort by the logical `split_rect`, not physical
  panel coordinates, so the order matches what the user sees.
- F1 through F10 are currently commented out in `config`, so there is no key
  conflict.
- Super+S toggles: split when the focused output has one pane, reset to one
  pane when it has more. The helper is `vo_toggle_split.lua`, because the
  built-in split and reset commands cannot branch on the current tree.

## Suggested implementation order

1. Evaluate the built-in `virtual_output split` and `virtual_output split reset`
   manually. No custom scripts.
2. Add `slot_focus.lua` and the F1 through F5 binds. Test on DP-4 with two slots.
3. Extend to five slots and tune fractions.
4. Super+S toggle helper: done 2026-11-29 (`vo_toggle_split.lua`).
5. Optionally add a `workspace_create` hook that routes dotted workspaces to
   their slot when they are created. Do this only if the manual F-key flow feels
   repetitive; it adds re-entrancy and garbage-collection complexity.

## Open questions

- Two slots or five?
- When F3 is pressed and only one DP-4 pane exists, should it split to create the
  second pane, or focus the existing pane and just switch to `.3`?
- Should base workspaces 1/3/5/7/9 also get slot binds, for example
  Super+Ctrl+F1?
- Should dotted workspaces move automatically when a split is created, or only
  when the F-key is pressed?
