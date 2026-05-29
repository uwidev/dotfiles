scroll.log("start script toggle-split")

local args, state = ...

local scroll = require("scroll")
local this_ws = scroll.focused_workspace()
local this_split = scroll.workspace_get_split(this_ws)
local this_name = scroll.workspace_get_name(this_ws)

local function get_workspace(name)
	scroll.log("searching for other_ws...")
	local ret
	local outs = scroll.root_get_outputs()
	for _, out in ipairs(outs) do
		local wss = scroll.output_get_workspaces(out)
		for _, ws in ipairs(wss) do
			local n = scroll.workspace_get_name(ws)
			if n == name then
				ret = ws
			end
		end
	end
	return ret
end

local function safe_split(state_splits)
	-- Because of our automatic splitting script, it will result in a crash as
	-- if we split with it on, it will split the split because there is no
	-- split-lock to prevent splitting the splitting workspace. It results in
	-- something like [1, 2] [2, 3] or something, which will result in a crash
	-- later when scroll tries to deallocate it.
	--
	-- To fix this, we turn off our automatic splitting, then turn it back on.
	scroll.log("splitting...")
	local splits_this = state_splits[this_name]
	local split_mode = (splits_this["split"] == "top" or splits_this["split"] == "bottom") and "h" or "v"

	local cmd = string.format("lua /home/timmy/.config/scroll/auto_workspace_split.lua off")
	scroll.command(nil, cmd)

	local cmd = string.format("workspace split %s %s %s", split_mode, splits_this["fraction"], splits_this["gap"])
	scroll.command(nil, cmd)

	local cmd = string.format("lua /home/timmy/.config/scroll/auto_workspace_split.lua on")
	scroll.command(nil, cmd)

	local this_split = scroll.workspace_get_split(this_ws)
	local other_ws = this_split['sibling']
	return other_ws
end

-- swapping or renaming as needed
local function restore_splits(state_splits, tmp_ws, other_ws)
	local function fix_outputs(tmp_ws, other_ws)
		-- restore the split and restore the split to the other old split
		scroll.log("swapping if needed...")
		local tmp_ws_name = scroll.workspace_get_name(tmp_ws)
		local other_name
		-- if there was nothing on the other one, it may be destroyed
		if other_ws then
			-- if still exists, swap
			other_name = scroll.workspace_get_name(other_ws)
			scroll.command(tmp_ws, "workspace swap " .. other_name .. " name_only")
			tmp_ws = other_ws
			other_ws = scroll.workspace_get_split(this_ws)["sibling"]

			scroll.command(nil, "workspace swap " .. tmp_ws_name) -- <- we crash here
		else
			-- other split no longer exists, just rename
			other_name = state_splits[this_name]['sibling']
			scroll.command(nil, string.format("rename workspace %s to %s", tmp_ws_name, other_name))
			tmp_ws_name = other_name
		end

		scroll.command(nil, "workspace " .. this_name)
		return tmp_ws, other_ws
	end

	local function fix_placement(other_ws)
		-- swapping doesn't the placement on monitor, just what workspace goes there
		-- figure out which one was supposed to be first and second and correct
		scroll.log("reordering if needed...")

		local other_name
		if other_name then
			other_name = scroll.workspace_get_name(other_ws)
		else
			other_name = state_splits[this_name]['sibling']
		end

		local splits_this = state_splits[this_name]
		if splits_this["split"] == "top" or splits_this["split"] == "left" then
			-- On split, this goes to top/left, do nothing
		else
			scroll.command(nil, "workspace swap " .. other_name .. " name_only")
			scroll.command(nil, "workspace swap " .. this_name)
			scroll.command(nil, "workspace " .. this_name)
		end
	end

	tmp_ws, other_ws = fix_outputs(tmp_ws, other_ws)
	fix_placement(other_ws)
end

local function state_get_splits()
	-- splits is an involution; all values a:b also map b:a
	local splits = scroll.state_get_value(state, "splits")
	if not splits then
		scroll.state_set_value(state, "splits", {})
		splits = {}
	end
	return splits
end

local function state_remove_split(state_splits, name)
	-- splits is an involution, pass name and needs to remove its sibling map
	scroll.log("writing new state...")
	local state_this = state_splits[name]
	local other_name = state_this['sibling']
	state_splits[name] = nil
	state_splits[other_name] = nil
	scroll.state_set_value(state, "splits", state_splits)

end

local function unsplit_and_save(state_splits)
	if this_split['split'] == 'none' then
		scroll.log("this workspace not in splits and is not split, ignoring...")
		return
	end

	local other_ws = this_split["sibling"]
	-- scroll.log(other_ws)
	local other_name = scroll.workspace_get_name(other_ws)
	local other_split = scroll.workspace_get_split(other_ws)

	-- change sibling to be the name rather than pointer to save
	this_split["sibling"] = other_name
	other_split["sibling"] = this_name

	-- add to internal splits tracker
	state_splits[this_name] = this_split
	state_splits[other_name] = other_split
	for k,v in pairs(state_splits) do
		print(k, v)
	end
	scroll.log("finished preparing")

	scroll.log("doing operations...")
	scroll.command(nil, "workspace split reset")

	scroll.state_set_value(state, "splits", state_splits)
end

local function split_and_restore(state_splits)
	if this_split['split'] ~= "none" then
		scroll.log("this workspace in splits but is now split, ignoring...")
		state_remove_split(state_splits, this_name)
		return
	end

	local other_name = state_splits[this_name]["sibling"]
	scroll.log(this_name)
	scroll.log(other_name)

	local other_ws = get_workspace(other_name)

	local tmp_ws = safe_split(state_splits)

	print(scroll.workspace_get_name(this_ws))
	print(scroll.workspace_get_name(other_ws))
	print(scroll.workspace_get_name(tmp_ws))

	scroll.log("before restore splits")
	restore_splits(state_splits, tmp_ws, other_ws)

	scroll.log("before state remove splits")
	state_remove_split(state_splits, this_name)
end

local splits = state_get_splits()
if not splits[this_name] then
	unsplit_and_save(splits)
elseif splits[this_name] then
	split_and_restore(splits)
end

scroll.log("end script toggle_split")
