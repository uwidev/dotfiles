-- vo_toggle_split.lua
-- Super+S: toggle a virtual-output split on the focused output.
--   one pane   -> split it, using the output's slot pair when configured
--   split pane -> remember the visible pair, then reset to one pane
--
-- Boot mode: `lua vo_toggle_split.lua boot DP-4`
--   At real compositor startup (no outputs yet), registers a workspace_create
--   callback. Its first workspace on the target output queues an IPC boot-now
--   command, which runs after config->active; the split itself cannot run in
--   the callback because virtual_output defers while the config is inactive.
--   On a config reload outputs exist, so boot mode does nothing and never
--   re-splits a monitor that was deliberately unsplit.
--
-- Pin mode: `lua vo_toggle_split.lua pin [follow|nofollow] [output]`
--   Moves the focused window to child 0 of the target output (DP-4 by default).
--   `follow` also focuses the target pane and the window, warping the pointer;
--   `nofollow` (default) moves the window and leaves focus and the pointer
--   where they were. No-op when the output is unsplit; split it first.
--
-- Slot conventions (see OUTPUT_RULES):
--   DP-4, h (stacked):  .N in child 0 (top),   N in child 1 (bottom)
--   DP-5, v (side):     N  in child 0 (left),  .N in child 1 (right)
--
-- The default path may move the focused workspace, the fresh workspace, or an
-- existing dotted slot between the panes. The two-step `workspace swap`
-- (name_only, then full) exchanges positions while keeping each workspace's
-- name and contents attached to it. That is what puts the base workspace in
-- child 1 on DP-4 without renaming it or losing a pane.
--
-- State is memory-only and shared across invocations in the same Lua state:
--   output name -> { first = workspace in child 0, second = workspace in
--                    child 1, mode, fraction, gap }
-- `first` and `second` are geometric (top/bottom for h, left/right for v).

local args = ...
local scroll = require("scroll")

local MAX_UNSPLIT_STEPS = 8
local DEFAULT_MODE = "h"
local DEFAULT_FRACTION = 0.45625
local DEFAULT_GAP = 0

-- Per-output rules. Any output not listed keeps the bind arguments and a plain
-- split (focused workspace in child 0, fresh workspace in child 1).
local OUTPUT_RULES = {
	["DP-4"] = {
		mode = "h",
		fraction = 0.45625,
		gap = 0,
		bases = { ["1"] = true, ["3"] = true, ["5"] = true, ["7"] = true, ["9"] = true },
		slot_side = 1, -- dotted workspace belongs in child 0 (top)
	},
	["DP-5"] = {
		mode = "v",
		fraction = 0.5,
		gap = 0,
		bases = { ["2"] = true, ["4"] = true, ["6"] = true, ["8"] = true, ["10"] = true },
		slot_side = 2, -- dotted workspace belongs in child 1 (right)
	},
}

if not _G.scroll_vo_split_state then
	_G.scroll_vo_split_state = {
		records = {},
		busy = false,
		booted = false,
	}
end
local S = _G.scroll_vo_split_state
if not S.records then S.records = {} end
if S.busy == nil then S.busy = false end
if S.booted == nil then S.booted = false end

local function log(msg)
	scroll.log("vo_toggle_split: " .. tostring(msg))
end

local function cmd_error(res)
	if not res then return false end
	for _, r in ipairs(res) do
		if type(r) == "string" then
			log("command error: " .. r)
			return true
		end
	end
	return false
end

-- Lookup helpers -------------------------------------------------------------

local function out_name(out)
	return out and scroll.output_get_name(out) or nil
end

local function leaves(out)
	if not out then return {} end
	return scroll.output_get_virtual_outputs(out) or {}
end

-- Returns ws_id, output_id for the first workspace named `name`.
local function ws_by_name(name)
	if type(name) ~= "string" or name == "" then return nil end
	for _, out in ipairs(scroll.root_get_outputs()) do
		for _, ws in ipairs(scroll.output_get_workspaces(out)) do
			if scroll.workspace_get_name(ws) == name then
				return ws, out
			end
		end
	end
	return nil
end

local function ws_on_output(out, name)
	if not out or not name then return nil end
	for _, ws in ipairs(scroll.output_get_workspaces(out)) do
		if scroll.workspace_get_name(ws) == name then
			return ws
		end
	end
	return nil
end

-- Returns the leaf virtual output holding `ws`.
local function vo_of_ws(out, ws)
	if not out or not ws then return nil end
	for _, vo in ipairs(leaves(out)) do
		for _, id in ipairs(vo.workspaces or {}) do
			if id == ws then
				return vo
			end
		end
	end
	return nil
end

local function rect(vo)
	return vo and (vo.split_rect or vo.rect) or nil
end

-- Leaves sorted along the split axis, plus the inferred mode ("h"/"v").
local function ordered_leaves(out)
	local list = {}
	for _, vo in ipairs(leaves(out)) do
		list[#list + 1] = vo
	end
	if #list < 2 then
		return list
	end
	local ra, rb = rect(list[1]), rect(list[2])
	local vertical = ra and rb and (ra.x ~= rb.x)
	table.sort(list, function(a, b)
		local x, y = rect(a), rect(b)
		if not x or not y then return false end
		if vertical then return x.x < y.x end
		return x.y < y.y
	end)
	return list, vertical and "v" or "h"
end

local function visible_name(vo)
	if not vo then return nil end
	local id = vo.active_workspace
	if id then
		for i, wid in ipairs(vo.workspaces or {}) do
			if wid == id then
				return (vo.workspace_names or {})[i]
			end
		end
	end
	return (vo.workspace_names or {})[1]
end

-- Derives (mode, fraction, gap) from two sibling leaves.
local function derive_geometry(a, b)
	local ra, rb = rect(a), rect(b)
	if not ra or not rb then return nil end
	local vertical = ra.x ~= rb.x
	local mode = vertical and "v" or "h"
	local first, second = a, b
	if vertical then
		if ra.x > rb.x then first, second = b, a end
		local f, s = rect(first), rect(second)
		local d1, d2 = f.width, s.width
		local gap = s.x - (f.x + d1)
		if gap < 0 then gap = 0 end
		local total = d1 + gap + d2
		if total <= 0 then return nil end
		return mode, math.min(0.9, math.max(0.1, (d1 + gap / 2) / total)), math.floor(gap + 0.5)
	end
	if ra.y > rb.y then first, second = b, a end
	local f, s = rect(first), rect(second)
	local d1, d2 = f.height, s.height
	local gap = s.y - (f.y + d1)
	if gap < 0 then gap = 0 end
	local total = d1 + gap + d2
	if total <= 0 then return nil end
	return mode, math.min(0.9, math.max(0.1, (d1 + gap / 2) / total)), math.floor(gap + 0.5)
end

-- Focus and command helpers --------------------------------------------------

local function focus_ws(name)
	if type(name) ~= "string" or name == "" then return false end
	scroll.command(nil, "workspace " .. name)
	local ws = scroll.focused_workspace()
	return ws ~= nil and scroll.workspace_get_name(ws) == name
end

local function move_ws_to(ws, vo_name)
	local name = scroll.workspace_get_name(ws)
	if not name then return false end
	-- Scoped command: focus the workspace for the command context without
	-- switching focus. A real switch to a workspace in the other pane would
	-- let the garbage collector collect an empty pressed workspace.
	local res = scroll.command(ws, "move workspace to output " .. vo_name)
	if cmd_error(res) then return false end
	local out = scroll.workspace_get_output(ws)
	local vo = vo_of_ws(out, ws)
	return vo ~= nil and vo.name == vo_name
end

local function rename_ws(old_name, new_name)
	if not old_name or old_name == new_name then return true end
	if ws_by_name(new_name) then
		log("rename: '" .. new_name .. "' already exists")
		return false
	end
	local res = scroll.command(nil, "rename workspace " .. old_name .. " to " .. new_name)
	if cmd_error(res) then return false end
	return ws_by_name(new_name) ~= nil
end

-- Swaps the screen positions of two workspaces without swapping their names or
-- contents: a name-only swap followed by a full swap nets out to a position
-- swap. The full swap focuses the second workspace.
local function swap_positions(a_ws, b_ws)
	local a_name = scroll.workspace_get_name(a_ws)
	local b_name = scroll.workspace_get_name(b_ws)
	if not a_name or not b_name or a_name == b_name then return false end
	local out = scroll.workspace_get_output(a_ws)
	if not out then return false end
	local a_vo = vo_of_ws(out, a_ws)
	local b_vo = vo_of_ws(out, b_ws)
	if not a_vo or not b_vo or a_vo.name == b_vo.name then return false end
	if not focus_ws(a_name) then return false end
	if cmd_error(scroll.command(nil, "workspace swap " .. b_name .. " name_only")) then
		return false
	end
	-- a is now named b_name and b is named a_name; the full swap targets b.
	if cmd_error(scroll.command(nil, "workspace swap " .. a_name)) then
		return false
	end
	local a_vo2 = vo_of_ws(out, a_ws)
	local b_vo2 = vo_of_ws(out, b_ws)
	local swapped = a_vo2 and b_vo2 and a_vo2.name == b_vo.name and b_vo2.name == a_vo.name
	if not swapped then
		log("swap_positions: verification failed")
	end
	return swapped == true
end

-- Focuses `ws`, then `keep_name`. Both must share a pane; the switch away from
-- the empty workspace lets the compositor's workspace GC remove it.
local function collect(ws, keep_name)
	local name = scroll.workspace_get_name(ws)
	if not name then return true end
	if name == keep_name then return false end
	if not focus_ws(name) then return false end
	if not focus_ws(keep_name) then return false end
	return ws_by_name(name) == nil
end

local function create_in_pane(vo_name, name)
	if ws_by_name(name) then return false end
	scroll.command(nil, "focus output " .. vo_name)
	scroll.command(nil, "workspace " .. name)
	return ws_by_name(name) ~= nil
end

-- Record helpers -------------------------------------------------------------

local function record_get(out)
	return S.records[out_name(out)]
end

local function record_set(out, rec)
	S.records[out_name(out)] = rec
end

local function record_clear(out)
	S.records[out_name(out)] = nil
end

local function record_observed(out, mode, fraction, gap)
	local list = ordered_leaves(out)
	if #list ~= 2 then
		record_clear(out)
		return
	end
	local first, second = visible_name(list[1]), visible_name(list[2])
	if not first or not second or first == second then
		log("record: bad pair")
		record_clear(out)
		return
	end
	record_set(out, {
		first = first,
		second = second,
		mode = mode,
		fraction = fraction,
		gap = gap,
	})
	log(string.format("record %s: (%s, %s) %s %.5f gap=%d",
		out_name(out), first, second, mode, fraction, gap))
end

-- Captures the visible pair before an unsplit. Only exactly two panes are
-- representable; anything larger clears the record.
local function capture(out)
	local list = ordered_leaves(out)
	if #list ~= 2 then
		record_clear(out)
		return
	end
	local first, second = visible_name(list[1]), visible_name(list[2])
	local mode, fraction, gap = derive_geometry(list[1], list[2])
	if not first or not second or first == second or not mode then
		record_clear(out)
		return
	end
	record_set(out, {
		first = first,
		second = second,
		mode = mode,
		fraction = fraction,
		gap = gap,
	})
	log(string.format("capture %s: (%s, %s) %s %.5f gap=%d",
		out_name(out), first, second, mode, fraction, gap))
end

-- Split / restore ------------------------------------------------------------

local function split(ws, mode, fraction, gap)
	local out = scroll.workspace_get_output(ws)
	if not out then return false end
	if #leaves(out) ~= 1 then
		log("split: output is not single-pane")
		return false
	end
	local cmd = string.format("virtual_output split %s %.6f %d",
		mode, fraction, math.floor(gap + 0.5))
	local res = scroll.command(ws, cmd)
	if cmd_error(res) then return false end
	if #leaves(out) ~= 2 then
		log("split: expected 2 panes after '" .. cmd .. "', got " .. #leaves(out))
		return false
	end
	return true
end

-- Replays a remembered pair: first in child 0, second in child 1, geometry from
-- the record. Returns false when the record does not apply, true when it was
-- handled (including a failed restore that cleared the record).
local function restore(out, ws, rec)
	local pressed = scroll.workspace_get_name(ws)
	if not pressed then return false end
	if #leaves(out) ~= 1 then return false end
	if pressed ~= rec.first and pressed ~= rec.second then return false end
	local first_ws = ws_on_output(out, rec.first)
	local second_ws = ws_on_output(out, rec.second)
	if not first_ws or not second_ws or first_ws == second_ws then
		log("restore: pair is not fully present on this output")
		return false
	end
	local mode = (rec.mode == "h" or rec.mode == "v") and rec.mode or "h"
	local fraction = tonumber(rec.fraction) or DEFAULT_FRACTION
	local gap = tonumber(rec.gap) or DEFAULT_GAP
	log(string.format("restore %s: (%s, %s) %s %.5f gap=%d pressed=%s",
		out_name(out), rec.first, rec.second, mode, fraction, gap, pressed))
	if not split(ws, mode, fraction, gap) then
		log("restore: split failed")
		record_clear(out)
		return true
	end
	local list = ordered_leaves(out)
	if #list ~= 2 then
		log("restore: unexpected pane count")
		record_clear(out)
		return true
	end
	local pane1, pane2 = list[1], list[2]
	if not move_ws_to(second_ws, pane2.name) then
		log("restore: moving '" .. rec.second .. "' failed")
		record_clear(out)
		return true
	end
	focus_ws(rec.first)
	focus_ws(rec.second)
	focus_ws(pressed)
	local fvo = vo_of_ws(out, first_ws)
	local svo = vo_of_ws(out, second_ws)
	if not fvo or not svo or fvo.name ~= pane1.name or svo.name ~= pane2.name then
		log("restore: verification failed")
		record_clear(out)
		return true
	end
	log("restore: done")
	return true
end

-- Default split --------------------------------------------------------------

-- Returns slot/base names when `name` is part of a configured pair, plus which
-- side was pressed.
local function pair_for(rule, name)
	if not rule or type(name) ~= "string" then return nil end
	local dotted = name:sub(1, 1) == "."
	local base = dotted and name:sub(2) or name
	if base == "" or not rule.bases[base] then return nil end
	return {
		base = base,
		slot = "." .. base,
		pressed_dotted = dotted,
	}
end

-- Default split with slot placement. The pressed workspace and the freshly
-- created workspace are the only ones that move; an existing dotted slot stays
-- in the old leaf (which becomes the target pane here).
local function default_split(out, ws, fb_mode, fb_fraction, fb_gap)
	local oname = out_name(out)
	local rule = OUTPUT_RULES[oname]
	local mode = (rule and rule.mode) or fb_mode or DEFAULT_MODE
	local fraction = (rule and rule.fraction) or fb_fraction or DEFAULT_FRACTION
	local gap = (rule and rule.gap) or fb_gap or DEFAULT_GAP
	local pressed = scroll.workspace_get_name(ws)
	if not pressed then return false end
	if #leaves(out) ~= 1 then
		log("default: output is not single-pane")
		return false
	end

	local pair = pair_for(rule, pressed)
	if pair then
		local partner = pair.pressed_dotted and pair.base or pair.slot
		if not ws_on_output(out, partner) and ws_by_name(partner) then
			log("default: partner '" .. partner .. "' is on another output; plain split")
			pair = nil
		end
	end

	if not split(ws, mode, fraction, gap) then
		log("default: split failed")
		return false
	end

	local list = ordered_leaves(out)
	if #list ~= 2 then
		log("default: expected 2 panes")
		return false
	end
	local pane1, pane2 = list[1], list[2]
	local fresh = (pane2.workspaces or {})[1]
	if not fresh then
		log("default: no fresh workspace in child 1")
		return false
	end
	local fresh_name = scroll.workspace_get_name(fresh)

	if not pair then
		focus_ws(pressed)
		record_observed(out, mode, fraction, gap)
		return true
	end

	local slot_target = rule.slot_side or 1
	local base_target = (slot_target == 1) and 2 or 1
	local partner_name = pair.pressed_dotted and pair.base or pair.slot
	local partner_target = pair.pressed_dotted and base_target or slot_target
	local pressed_target = pair.pressed_dotted and slot_target or base_target

	-- Put the pressed workspace on its own side. If that is child 1, exchange
	-- positions with the fresh workspace (two-step swap).
	if pressed_target == 2 then
		if not swap_positions(ws, fresh) then
			log("default: position swap failed; leaving the split in place")
			focus_ws(pressed)
			record_observed(out, mode, fraction, gap)
			return true
		end
	end

	-- Place the other member of the pair.
	local target_pane = (partner_target == 1) and pane1 or pane2
	local partner_ws = ws_on_output(out, partner_name)
	if partner_ws then
		local pvo = vo_of_ws(out, partner_ws)
		if not pvo or pvo.name ~= target_pane.name then
			if not move_ws_to(partner_ws, target_pane.name) then
				log("default: moving '" .. partner_name .. "' failed")
				focus_ws(pressed)
				record_observed(out, mode, fraction, gap)
				return true
			end
		end
		if fresh ~= partner_ws then
			local fvo = vo_of_ws(out, fresh)
			if fvo and fvo.name == target_pane.name then
				if not collect(fresh, partner_name) then
					log("default: fresh workspace was not collected")
				end
			else
				log("default: fresh workspace is not in the partner pane; leaving it")
			end
		end
	else
		local fvo = vo_of_ws(out, fresh)
		if fvo and fvo.name == target_pane.name then
			if not rename_ws(fresh_name, partner_name) then
				log("default: renaming fresh workspace to '" .. partner_name .. "' failed")
			end
		else
			log("default: fresh workspace is not in the target pane; creating partner")
			create_in_pane(target_pane.name, partner_name)
		end
	end

	focus_ws(pressed)
	record_observed(out, mode, fraction, gap)
	return true
end

-- Pin path -------------------------------------------------------------------

-- Moves the focused window to child 0 of the target output and, when `follow`
-- is true, focuses the target pane and the window. No-op when the output is
-- unsplit; use the toggle to create the pane first.
local function pin_top(target, follow)
	local out = nil
	for _, candidate in ipairs(scroll.root_get_outputs()) do
		if out_name(candidate) == target then
			out = candidate
			break
		end
	end
	if not out then
		log("pin: no output " .. tostring(target))
		return
	end
	local list = ordered_leaves(out)
	if #list < 2 then
		log("pin: " .. target .. " is not split; split it first")
		return
	end
	local con = scroll.focused_container()
	if not con then
		log("pin: no focused window")
		return
	end
	local target_ws = visible_name(list[1])
	if not target_ws then
		log("pin: child 0 has no visible workspace")
		return
	end
	local con_ws = scroll.container_get_workspace(con)
	local con_ws_name = con_ws and scroll.workspace_get_name(con_ws) or nil
	log(string.format("pin: moving from '%s' to %s child 0 ('%s')",
		tostring(con_ws_name), target, target_ws))
	if con_ws_name ~= target_ws then
		local res = scroll.command(con, "move container to workspace " .. target_ws)
		if cmd_error(res) then return end
	end
	local now_ws = scroll.container_get_workspace(con)
	local now_name = now_ws and scroll.workspace_get_name(now_ws) or nil
	if now_name ~= target_ws then
		log("pin: move did not land in '" .. target_ws .. "' (got '" ..
			tostring(now_name) .. "')")
		return
	end
	if follow then
		focus_ws(target_ws)
		scroll.command(con, "focus")
	end
	log("pin: done (" .. (follow and "follow" or "no follow") .. ")")
end

-- Toggle path ----------------------------------------------------------------

local function toggle(mode, fraction, gap)
	local ws = scroll.focused_workspace()
	if not ws then
		log("no focused workspace")
		return
	end
	local out = scroll.workspace_get_output(ws)
	if not out then
		log("focused workspace has no output")
		return
	end
	local list = leaves(out)
	if #list > 1 then
		if #list == 2 then
			capture(out)
		else
			record_clear(out)
		end
		local steps = 0
		while #leaves(out) > 1 and steps < MAX_UNSPLIT_STEPS do
			steps = steps + 1
			local before = #leaves(out)
			local res = scroll.command(nil, "virtual_output split reset")
			if cmd_error(res) then break end
			if #leaves(out) >= before then
				log("reset made no progress")
				break
			end
		end
		log(string.format("collapsed %s in %d reset(s)", out_name(out), steps))
		return
	end

	local rec = record_get(out)
	if rec and restore(out, ws, rec) then
		return
	end
	default_split(out, ws, mode, fraction, gap)
end

-- Boot mode ------------------------------------------------------------------

-- Runs after `boot` queued it through IPC. At that point config->active is
-- true, so the virtual_output commands are accepted. Finds the target output
-- and splits its active workspace with the slot path.
local function boot_now(target)
	local out = nil
	for _, candidate in ipairs(scroll.root_get_outputs()) do
		if out_name(candidate) == target then
			out = candidate
			break
		end
	end
	if not out then
		log("boot-now: no output " .. tostring(target))
		return
	end
	if #leaves(out) ~= 1 then
		log("boot-now: " .. target .. " is already split")
		return
	end
	local ws = scroll.output_get_active_workspace(out)
	if not ws then
		ws = ws_on_output(out, "1")
	end
	if not ws then
		local all = scroll.output_get_workspaces(out)
		ws = all and all[1] or nil
	end
	if not ws then
		log("boot-now: no workspace on " .. target)
		return
	end
	if S.busy then
		log("boot-now: busy; ignoring")
		return
	end
	S.busy = true
	log("boot-now: splitting '" .. tostring(scroll.workspace_get_name(ws)) ..
		"' on " .. target)
	local ok, err = pcall(default_split, out, ws,
		DEFAULT_MODE, DEFAULT_FRACTION, DEFAULT_GAP)
	S.busy = false
	if not ok then
		log("boot-now: error: " .. tostring(err))
	end
end

-- Called during config load. On a real compositor start no outputs exist yet,
-- so register a workspace_create callback and wait for the target output's
-- first workspace. The callback fires while config->active is still false, so
-- it cannot run virtual_output commands itself; it queues an IPC boot-now
-- command, which the event loop runs after the compositor becomes active.
-- On a reload outputs exist, so do nothing.
local function boot(target)
	if #scroll.root_get_outputs() > 0 then
		log("boot: outputs already present, skipping")
		return
	end
	log("boot: waiting for the first workspace on " .. tostring(target))
	scroll.add_callback("workspace_create", function(ws, _)
		if S.booted then return end
		local out = scroll.workspace_get_output(ws)
		if not out or out_name(out) ~= target then return end
		S.booted = true
		local name = scroll.workspace_get_name(ws)
		log("boot: queueing boot-now for '" .. tostring(name) ..
			"' on " .. target)
		local cmd = "/usr/bin/scrollmsg -t command 'lua /home/timmy/.config/scroll/vo_toggle_split.lua boot-now " .. target .. "'"
		local res = scroll.exec_process(cmd)
		if not res then
			log("boot: exec_process failed; run boot-now manually")
		end
	end, nil)
end

-- Entry ----------------------------------------------------------------------

local function parse_geometry(a)
	local mode, fraction, gap = DEFAULT_MODE, DEFAULT_FRACTION, DEFAULT_GAP
	local first = a and a[1]
	if first == "h" or first == "horizontal" then
		mode = "h"
	elseif first == "v" or first == "vertical" then
		mode = "v"
	end
	fraction = tonumber(a and a[2]) or fraction
	fraction = math.min(0.9, math.max(0.1, fraction))
	gap = tonumber(a and a[3]) or gap
	gap = math.max(0, math.floor(gap))
	return mode, fraction, gap
end

local function main()
	if args and args[1] == "boot" then
		boot(args[2] or "DP-4")
		return
	end
	if args and args[1] == "boot-now" then
		boot_now(args[2] or "DP-4")
		return
	end
	if args and args[1] == "pin" then
		local second, third = args[2], args[3]
		local follow = false
		local target = "DP-4"
		if second == "follow" then
			follow = true
			if third then target = third end
		elseif second == "nofollow" then
			if third then target = third end
		elseif second then
			target = second
		end
		pin_top(target, follow)
		return
	end
	local mode, fraction, gap = parse_geometry(args)
	if S.busy then
		log("busy; ignoring")
		return
	end
	S.busy = true
	local ok, err = pcall(toggle, mode, fraction, gap)
	S.busy = false
	if not ok then
		log("error: " .. tostring(err))
	end
end

main()
