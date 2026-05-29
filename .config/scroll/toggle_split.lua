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
		scroll.log("swapping if needed...")
		local tmp_ws_name = scroll.workspace_get_name(tmp_ws)
		local other_name
		if other_ws then
			other_name = scroll.workspace_get_name(other_ws)
			-- if other_ws exists (found earlier by name), swap it
			scroll.command(tmp_ws, "workspace swap " .. other_name .. " name_only")
			local tmp = tmp_ws
			tmp_ws = other_ws
			other_ws = tmp

			other_ws = scroll.workspace_get_split(this_ws)["sibling"]
			scroll.command(other_ws, "workspace swap " .. tmp_ws_name)
		else
			-- otherwise rename empty as new
			other_name = state_splits[this_name]['sibling']
			scroll.command(nil, string.format("rename workspace %s to %s", tmp_ws_name, other_name))
			tmp_ws_name = other_name
		end
		scroll.log("end swap")

		return tmp_ws, other_ws
	end

	local function fix_ordering(other_ws)
		-- figure out which one was supposed to be first and second and correct
		-- local first_name
		-- local second_name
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
			scroll.command(this_ws, "workspace swap " .. other_name .. " name_only")
			scroll.command(this_ws, "workspace swap " .. this_name)
			scroll.command(nil, "workspace " .. this_name)
		end
	end

	tmp_ws, other_ws = fix_outputs(tmp_ws, other_ws)
	fix_ordering(other_ws)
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
		-- this workspace does not exist in splits and is not split, ignore
		scroll.log("this workspace not in splits and is not split, ignoring...")
		return
	end

	scroll.log("preparing pointers and data...")

	if state_splits[this_name] then
		scroll.log("this workspace already exists in splits, returning...")
		return
	end

	local other_ws = this_split["sibling"]
	local other_name = scroll.workspace_get_name(other_ws)
	local other_split = scroll.workspace_get_split(other_ws)

	-- change sibling to be the name rather than pointer to save
	this_split["sibling"] = other_name
	other_split["sibling"] = this_name

	-- add to internal splits tracker
	state_splits[this_name] = this_split
	state_splits[other_name] = other_split
	scroll.log("finished preparing")

	scroll.log("doing operations...")
	scroll.command(nil, "workspace split reset")

	-- scroll.log("writing state...")
	-- for k, v in pairs(splits) do
	-- 	for kk, vv in pairs(v) do
	-- 		print(k, kk, vv)
	-- 	end
	-- end

	scroll.state_set_value(state, "splits", state_splits)
end

local function split_and_restore(state_splits)
	if this_split['split'] ~= "none" then
		-- this workspace exists in splits but is now split, clean up state
		scroll.log("this workspace in splits but is now split, ignoring...")
		state_remove_split(state_splits, this_name)
		return
	end

	local other_name = state_splits[this_name]["sibling"]
	scroll.log(this_name)
	scroll.log(other_name)

	local other_ws = get_workspace(other_name)
	print(this_ws)
	print(other_ws)

	local tmp_ws = safe_split(state_splits)
	restore_splits(state_splits, tmp_ws, other_ws)

	state_remove_split(state_splits, this_name)
end

local splits = state_get_splits()
if not splits[this_name] then
	unsplit_and_save(splits)
elseif splits[this_name] then
	split_and_restore(splits)
end

scroll.log("end script toggle_split")
