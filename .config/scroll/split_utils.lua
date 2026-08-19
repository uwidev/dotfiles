-- split_utils.lua
local M = {}

-- Persistent state across all scripts
if not _G.scroll_split_state then
	_G.scroll_split_state = {
		splits = {},
		locked = false,
		initialized = false,
	}
end
local state = _G.scroll_split_state

function M.get_splits()
	return state.splits
end

function M.lock()
	local scroll = require("scroll")
	scroll.log("split_utils: lock acquired")
	state.locked = true
end

function M.unlock()
	local scroll = require("scroll")
	scroll.log("split_utils: lock released")
	state.locked = false
end

function M.is_locked()
	return state.locked
end

function M.get_workspace_by_name(name)
	local scroll = require("scroll")
	local outs = scroll.root_get_outputs()
	for _, out in ipairs(outs) do
		for _, ws in ipairs(scroll.output_get_workspaces(out)) do
			if scroll.workspace_get_name(ws) == name then
				return ws
			end
		end
	end
	return nil
end

-- Record the two sides of a live split into the state map.
-- Roles: origin_ws = the side we're saving from; sibling_ws = its split partner.
function M.save_split(origin_ws)
	local scroll = require("scroll")

	local origin_name = scroll.workspace_get_name(origin_ws)
	if not origin_name then
		scroll.log("split_utils.save_split: no name")
		return false
	end

	local origin_split = scroll.workspace_get_split(origin_ws)
	if origin_split.split == "none" then
		scroll.log("split_utils.save_split: workspace not split")
		return false
	end

	local sibling_ws = origin_split.sibling
	if not sibling_ws then
		scroll.log("split_utils.save_split: no sibling")
		return false
	end

	local sibling_split = scroll.workspace_get_split(sibling_ws)

	local sibling_name = scroll.workspace_get_name(sibling_ws)
	if not sibling_name then
		scroll.log("split_utils.save_split: sibling has no name")
		return false
	end

	local origin_table = {
		split = origin_split.split,
		fraction = origin_split.fraction,
		gap = origin_split.gap,
		sibling = sibling_name,
	}

	local sibling_table = {
		split = sibling_split.split,
		fraction = sibling_split.fraction,
		gap = sibling_split.gap,
		sibling = origin_name,
	}

	state.splits[origin_name] = origin_table
	state.splits[sibling_name] = sibling_table

	scroll.log(string.format("split_utils.save_split: saved '%s' <-> '%s'", origin_name, sibling_name))
	return true
end

function M.get_saved_sibling(ws)
	local scroll = require("scroll")
	local name = scroll.workspace_get_name(ws)
	if not name then
		return nil
	end
	local data = state.splits[name]
	if data then
		return data.sibling
	end
	return nil
end

-- Only for manual cleanup; we won't call this on unsplit
function M.clear_split(ws)
	local scroll = require("scroll")
	local name = scroll.workspace_get_name(ws)
	if not name then
		return
	end
	local data = state.splits[name]
	if data then
		local sibling = data.sibling
		state.splits[name] = nil
		if sibling then
			state.splits[sibling] = nil
		end
		scroll.log(string.format("split_utils.clear_split: cleared '%s'", name))
	end
end

function M.init()
	if state.initialized then
		return
	end
	local scroll = require("scroll")
	scroll.log("split_utils.init: scanning for existing splits")
	local count = 0
	local outs = scroll.root_get_outputs()
	for _, out in ipairs(outs) do
		for _, ws in ipairs(scroll.output_get_workspaces(out)) do
			local info = scroll.workspace_get_split(ws)
			if info.split ~= "none" then
				local name = scroll.workspace_get_name(ws) or "UNKNOWN"
				scroll.log(string.format("split_utils.init: found split on '%s'", name))
				if M.save_split(ws) then
					count = count + 1
				end
			end
		end
	end
	scroll.log(string.format("split_utils.init: found %d splits", count))
	state.initialized = true
end

-- Create a split with swap and rename (used for initial split).
-- Roles: origin_ws = the workspace being split; fresh_pane = the empty child that
-- `workspace split` auto-names; target_name = the name fresh_pane should end up with.
function M.create_split(origin_ws, mode, fraction, gap)
	local scroll = require("scroll")
	local origin_name = scroll.workspace_get_name(origin_ws)
	if not origin_name then
		scroll.log("split_utils.create_split: no name")
		return false
	end

	local origin_split = scroll.workspace_get_split(origin_ws)
	if origin_split.split ~= "none" then
		scroll.log("split_utils.create_split: workspace already split")
		return false
	end

	local cmd = string.format("workspace split %s %s %s", mode, fraction, gap)
	scroll.command(origin_ws, cmd)
	scroll.log("split_utils.create_split: split command executed")

	local origin_split = scroll.workspace_get_split(origin_ws)
	if origin_split.split == "none" then
		scroll.log("split_utils.create_split: split failed")
		return false
	end

	local fresh_pane = origin_split.sibling
	if not fresh_pane then
		scroll.log("split_utils.create_split: no sibling after split")
		return false
	end

	local fresh_name = scroll.workspace_get_name(fresh_pane) or "UNKNOWN"

	-- Put the origin back in its own pane, then re-target the empty pane's name.
	scroll.command(nil, "workspace swap " .. fresh_name .. " name_only")
	scroll.command(nil, "workspace " .. origin_name)
	scroll.command(nil, "workspace swap " .. fresh_name)

	-- Rename the empty pane from its auto-name to the target (e.g. ".1").
	local orig_fresh_name = fresh_name
	local target_name = "." .. origin_name
	local rename_cmd = string.format("rename workspace %s to %s", orig_fresh_name, target_name)
	scroll.command(nil, rename_cmd)

	M.save_split(origin_ws)
	scroll.log("split_utils.create_split: split created and saved")
	return true
end

return M
