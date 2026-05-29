-- Split workspace but immediately swap their positions
local args, state = ...

local scroll = require("scroll")

local mode = args[1] or ""
local fraction = args[2] or ""
local gap = args[3] or ""

local targets = { ["1"] = true, ["3"] = true, ["5"] = true, ["7"] = true }

local function on_ws_create(this, _)
	scroll.log("start script")
	-- Only split on target workspaces
	local this_name = scroll.workspace_get_name(this)
	if not targets[this_name] then
		scroll.log('end of script because not target')
		return
	end

	-- Do not recursively split, split lock
	local is_splitting = scroll.state_get_value(state, "is_splitting")
	if is_splitting == nil then
		scroll.log("is_splitting state not initialized, doing that")
		scroll.state_set_value(state, "is_splitting", false)
	end

	if is_splitting then
		scroll.log('end of script because already splitting')
		return
	end
	scroll.state_set_value(state, "is_splitting", true)

	scroll.log("proceeding with workspace " .. this_name)
	-- Initialize the split
	local cmd = string.format("workspace split %s %s %s", mode, fraction, gap)
	scroll.command(this, cmd)

	-- Grab both split-workspaces
	local split = scroll.workspace_get_split(this)
	local other = split["sibling"]

	local other_name = scroll.workspace_get_name(other)

	-- Swap the workspace bindings and workspaces themselves
	scroll.command(nil, "workspace swap " .. other_name .. " name_only")
	scroll.command(nil, "workspace swap " .. this_name)
	scroll.command(nil, "workspace " .. this_name)

	-- Prepend a single quote to designate as the top-split secondary workspace
	local cmd = string.format("rename workspace %s to %s", other_name, "." .. this_name)
	scroll.command(nil, cmd)

	-- Unlock split lock
	scroll.state_set_value(state, "is_splitting", false)
	scroll.log('end of script')
end

scroll.add_callback("workspace_create", on_ws_create, nil)
