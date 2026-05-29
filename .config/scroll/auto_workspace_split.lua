-- Split workspace but immediately swap their positions
local args, state = ...

local scroll = require("scroll")

local op = args[1]

local mode = args[2] or "h"
local fraction = args[3] or "0.45625"
local gap = args[4] or "0"

local function on_ws_create(this, _)
	scroll.log("start script auto_workspace_split")

	scroll.log("before recursive check")
	-- Do not recursively split, split lock
	local is_splitting = scroll.state_get_value(state, "is_splitting")
	if is_splitting == nil then
		scroll.log("is_splitting state not initialized, doing that")
		scroll.state_set_value(state, "is_splitting", false)
	end
	scroll.log("is_splitting initialized on state")
	--
	if is_splitting then
		scroll.log("end script auto_workspace_split because already splitting")
		return
	end

	scroll.log("before split on target")
	-- Only split on target workspaces
	local targets = { ["1"] = true, ["3"] = true, ["5"] = true, ["7"] = true, ["9"] = true }
	local this_name = scroll.workspace_get_name(this)
	if not targets[this_name] then
		scroll.log("end script auto_workspace_split because not target")
		return
	end

	-- -- Only split on secondary monitor
	-- local targets = { ["HDMI-A-1"] = true }
	-- local out = scroll.workspace_get_output(this)
	-- local out_name = scroll.output_get_name(out)
	-- scroll.log(out_name .. "=?" .. "HDMI-A-1")
	-- if not targets[out_name] then
	-- 	scroll.log("end of script because not secondary output")
	-- 	return
	-- end
	-- local this_name = scroll.workspace_get_name(this)
	-- scroll.log("on output " .. out_name)

	scroll.log("setting state of is_splitting...")
	scroll.state_set_value(state, "is_splitting", true)

	local s = scroll.state_get_value(state, "is_splitting")
	scroll.log("is_splitting is set to value " .. tostring(s))

	scroll.log("proceeding with workspace " .. this_name)

	-- -- Initialize the split
	-- local cmd = string.format("workspace split %s %s %s", mode, fraction, gap)
	-- scroll.command(this, cmd)
	--
	-- -- Grab both split-workspaces
	-- local split = scroll.workspace_get_split(this)
	-- local other = split["sibling"]
	--
	-- local other_name = scroll.workspace_get_name(other)
	--
	-- -- Swap the workspace bindings and workspaces themselves
	-- scroll.command(nil, "workspace swap " .. other_name .. " name_only")
	-- scroll.command(nil, "workspace swap " .. this_name)
	-- scroll.command(nil, "workspace " .. this_name)
	--
	-- -- Prepend a single quote to designate as the top-split secondary workspace
	-- local cmd = string.format("rename workspace %s to %s", other_name, "." .. this_name)
	-- scroll.command(nil, cmd)

	-- local cmd = "lua /home/timmy/.config/scroll/my_workspace_split.lua h 0.45625 0"
	scroll.log("before actually doing split")
	local cmd = string.format("lua /home/timmy/.config/scroll/my_workspace_split.lua %s %s %s", mode, fraction, gap)
	scroll.command(this, cmd)

	-- scroll.command(this, "workspace split v 0.5")

	-- Unlock split lock
	scroll.state_set_value(state, "is_splitting", false)
	scroll.log("end script auto_workspace_split")
end

local function on()
	local id = scroll.add_callback("workspace_create", on_ws_create, nil)
	scroll.state_set_value(state, "callback_id", id)
end

local function off()
	local id = scroll.state_get_value(state, "callback_id")
	if id then
		scroll.remove_callback(id)
	end
end

if op == "on" then
	on()
elseif op == "off" then
	off()
end
