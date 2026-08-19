-- toggle_split_debug.lua
local args, state = ...
local scroll = require("scroll")

local function log_error(msg)
	if scroll and scroll.log then
		scroll.log("ERROR: " .. msg)
	end
end

local success, err = pcall(function()
	scroll.log("========== TOGGLE SPLIT START ==========")

	local utils = dofile("/home/timmy/.config/scroll/split_utils.lua")
	if not utils then
		scroll.log("ERROR: Failed to load split_utils.lua")
		return
	end

	utils.init()

	-- ------------------------------------------------------------------------
	-- Helpers: dump workspace info, all workspaces, state
	-- ------------------------------------------------------------------------
	local function dump_workspace_info(ws, label)
		if not ws then
			scroll.log(label .. ": workspace is nil")
			return
		end
		local name = scroll.workspace_get_name(ws) or "UNKNOWN"
		local info = scroll.workspace_get_split(ws)
		local sibling_name = "none"
		if info.sibling then
			sibling_name = scroll.workspace_get_name(info.sibling) or "UNKNOWN"
		end
		scroll.log(
			string.format(
				"%s: name='%s', split='%s', fraction=%.3f, gap=%d, sibling='%s'",
				label,
				name,
				info.split,
				info.fraction,
				info.gap,
				sibling_name
			)
		)
	end

	local function dump_all_workspaces()
		scroll.log("--- ALL WORKSPACES ---")
		local outs = scroll.root_get_outputs()
		for _, out in ipairs(outs) do
			local out_name = scroll.output_get_name(out) or "UNKNOWN"
			local wss = scroll.output_get_workspaces(out)
			scroll.log("Output: " .. out_name .. " (" .. #wss .. " workspaces)")
			for _, ws in ipairs(wss) do
				local name = scroll.workspace_get_name(ws) or "UNKNOWN"
				local info = scroll.workspace_get_split(ws)
				local sibling_name = "none"
				if info.sibling then
					sibling_name = scroll.workspace_get_name(info.sibling) or "UNKNOWN"
				end
				scroll.log(string.format("  ws='%s' split='%s' sibling='%s'", name, info.split, sibling_name))
			end
		end
		scroll.log("--- END WORKSPACES ---")
	end

	local function dump_state()
		local splits = utils.get_splits()
		scroll.log("--- STATE DUMP ---")
		local count = 0
		for k, v in pairs(splits) do
			scroll.log(
				string.format(
					"  state['%s'] = { split='%s', fraction=%.3f, gap=%d, sibling='%s' }",
					k,
					v.split,
					v.fraction,
					v.gap,
					v.sibling
				)
			)
			count = count + 1
		end
		if count == 0 then
			scroll.log("  (empty)")
		end
		scroll.log("--- END STATE ---")
	end

	-- ------------------------------------------------------------------------
	-- Restore split positions (used in CASE 2)
	--
	-- Roles on a rejoin:
	--   origin_ws  = the workspace the user toggled from (keeps its name+content).
	--   fresh_pane = the empty child `workspace split` auto-named (next number, e.g. "3").
	--   target_name= the saved name fresh_pane is supposed to end up with (e.g. ".1").
	--   legacy_side= an existing workspace already holding target_name (survived the
	--                unsplit with its content); nil when there is none.
	--
	-- A NON-`name_only` workspace_swap exchanges NAMES *and* CONTENTS and moves focus;
	-- a `name_only` swap exchanges only NAMES. So the sibling merge is two steps:
	-- Step1 (name_only) hands target_name over to fresh_pane; Step2 (full) then folds
	-- legacy_side's content in under that same name. Missing this two-step is what used
	-- to strand legacy_side's window on the auto-numbered pane ("3").
	-- ------------------------------------------------------------------------
	local function restore_split_positions(origin_ws, mode, fraction, gap, target_name)
		scroll.log("restore_split_positions: starting")

		local origin_split = scroll.workspace_get_split(origin_ws)
		if origin_split.split == "none" then
			scroll.log("restore_split_positions: workspace not split")
			return false
		end

		local fresh_pane = origin_split.sibling
		if not fresh_pane then
			scroll.log("restore_split_positions: no sibling")
			return false
		end

		local origin_name = scroll.workspace_get_name(origin_ws) or "UNKNOWN"
		local fresh_name = scroll.workspace_get_name(fresh_pane) or "UNKNOWN"

		scroll.log(string.format("restore_split_positions: origin='%s', fresh='%s'", origin_name, fresh_name))
		scroll.log(string.format("restore_split_positions: saved target = '%s'", target_name))

		-- Ensure the current split side matches the saved side
		local splits = utils.get_splits()
		local saved_split = splits[origin_name]
		if saved_split and origin_split.split ~= saved_split.split then
			scroll.log("restore_split_positions: correcting split side")
			scroll.command(nil, "workspace swap " .. fresh_name .. " name_only")
			scroll.command(nil, "workspace " .. origin_name)
			scroll.command(nil, "workspace swap " .. fresh_name)
			-- The correction swapped the two sides, so re-resolve the sibling
			-- and its name; the merge/rename steps below must use fresh values,
			-- not the pre-correction ones (which would otherwise be stale).
			origin_split = scroll.workspace_get_split(origin_ws)
			fresh_pane = origin_split.sibling
			fresh_name = scroll.workspace_get_name(fresh_pane) or "UNKNOWN"
		end

		-- Handle the sibling: if it exists, swap names and contents; otherwise rename.
		local legacy_side = utils.get_workspace_by_name(target_name)
		if legacy_side then
			scroll.log("restore_split_positions: found existing sibling workspace")
			-- Step 1's name_only swap renames `fresh_pane` to `target_name`, so
			-- Step 2 must target the OTHER workspace (the content-bearing legacy
			-- side, which now carries `fresh_name`). Using `fresh_name` here avoids
			-- the self-swap no-op that stranded the sibling's window under "3".
			-- Step 1: swap names (name_only)
			scroll.command(fresh_pane, "workspace swap " .. target_name .. " name_only")
			-- Step 2: swap contents (without name_only) with the now-renamed sibling
			scroll.command(fresh_pane, "workspace swap " .. fresh_name)
			scroll.command(nil, "workspace " .. origin_name) -- restore focus
		else
			scroll.log("restore_split_positions: no existing sibling, renaming")
			scroll.command(nil, "rename workspace " .. fresh_name .. " to " .. target_name)
		end

		-- Clear the old state entries (they will be re‑saved later if needed)
		splits[origin_name] = nil
		splits[target_name] = nil
		scroll.log("restore_split_positions: state updated")
		return true
	end

	-- ------------------------------------------------------------------------
	-- Main toggle logic
	-- ------------------------------------------------------------------------
	if utils.is_locked() then
		scroll.log("toggle_split: locked, exiting")
		scroll.log("========== TOGGLE SPLIT END (LOCKED) ==========")
		return
	end

	scroll.log("toggle_split: acquiring lock")
	utils.lock()

	local function cleanup()
		scroll.log("toggle_split: releasing lock")
		utils.unlock()
		scroll.log("========== TOGGLE SPLIT END ==========")
	end

	local origin_ws = scroll.focused_workspace()
	if not origin_ws then
		scroll.log("toggle_split: no focused workspace")
		cleanup()
		return
	end

	local origin_name = scroll.workspace_get_name(origin_ws)
	scroll.log("toggle_split: focused workspace = '" .. origin_name .. "'")

	dump_all_workspaces()
	dump_state()

	local origin_split = scroll.workspace_get_split(origin_ws)
	dump_workspace_info(origin_ws, "CURRENT WORKSPACE")

	local splits = utils.get_splits()
	local in_state = splits[origin_name] ~= nil

	scroll.log(string.format("toggle_split: in_state=%s, is_split='%s'", tostring(in_state), origin_split.split))

	-- CASE 1: Workspace is currently split
	if origin_split.split ~= "none" then
		-- Check for orphaned split (sibling on different output)
		local sibling = origin_split.sibling
		local sibling_out = sibling and scroll.workspace_get_output(sibling)
		local origin_out = scroll.workspace_get_output(origin_ws)
		if sibling and sibling_out ~= origin_out then
			scroll.log("CASE 1: Orphaned split detected – resetting and clearing state")
			scroll.command(origin_ws, "workspace split reset")
			utils.clear_split(origin_ws)
			cleanup()
			return
		end

		scroll.log("CASE 1: Workspace is split - unsplitting (state preserved)")
		if not in_state then
			scroll.log("  Saving split state...")
			utils.save_split(origin_ws)
		else
			scroll.log("  Split already in state")
		end

		scroll.log("  Calling workspace split reset...")
		scroll.command(origin_ws, "workspace split reset")
		scroll.log("  Split reset called")

		local new_info = scroll.workspace_get_split(origin_ws)
		scroll.log(string.format("  After reset: split='%s'", new_info.split))

		dump_all_workspaces()
		dump_state()
		cleanup()
		return
	end

	-- CASE 2: Workspace not split but has saved state → restore
	if origin_split.split == "none" and in_state then
		scroll.log("CASE 2: Workspace not split but in state - restoring")
		local data = splits[origin_name]
		local mode = (data.split == "top" or data.split == "bottom") and "h" or "v"
		local fraction = data.fraction
		local gap = data.gap
		local target_sibling_name = data.sibling

		scroll.log(
			string.format(
				"  Restoring with: mode=%s fraction=%.3f gap=%d sibling='%s'",
				mode,
				fraction,
				gap,
				target_sibling_name
			)
		)

		local cmd = string.format("workspace split %s %s %s", mode, fraction, gap)
		scroll.log("  Executing: " .. cmd)
		scroll.command(origin_ws, cmd)

		local ok = restore_split_positions(origin_ws, mode, fraction, gap, target_sibling_name)
		if ok then
			scroll.log("  Restore and fix successful")
			dump_all_workspaces()
			dump_state()
		else
			scroll.log("  Restore FAILED")
		end

		cleanup()
		return
	end

	-- CASE 3: Workspace not split and not in state → create a new split
	if origin_split.split == "none" and not in_state then
		scroll.log("CASE 3: Workspace not split and not in state - creating new split")
		local default_mode = "h"
		local default_fraction = "0.45625"
		local default_gap = "0"

		scroll.log(
			string.format("  Creating split: mode=%s fraction=%s gap=%s", default_mode, default_fraction, default_gap)
		)

		local ok = utils.create_split(origin_ws, default_mode, default_fraction, default_gap)
		if ok then
			scroll.log("  Split and fix successful")
			dump_all_workspaces()
			dump_state()
			local new_info = scroll.workspace_get_split(origin_ws)
			dump_workspace_info(origin_ws, "AFTER SPLIT CREATE")
		else
			scroll.log("  Split and fix FAILED")
		end

		cleanup()
		return
	end

	scroll.log("toggle_split: UNEXPECTED STATE - doing nothing")
	cleanup()
end)

if not success then
	if scroll and scroll.log then
		scroll.log("FATAL ERROR in toggle_split_debug.lua: " .. tostring(err))
	end
	pcall(function()
		local utils = dofile("/home/timmy/.config/scroll/split_utils.lua")
		if utils and utils.is_locked() then
			utils.unlock()
		end
	end)
end
