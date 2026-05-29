scroll.log("start script toggle-split")

local args, state = ...

local scroll = require("scroll")

-- wait until a split is finished processing before trying again
local locked = scroll.state_get_value(state, "locked")

local function lock()
	locked = true
	scroll.state_set_value(state, "locked", locked)
end

-- this also inits
local function unlock()
	locked = false
	scroll.state_set_value(state, "locked", locked)
end

if not locked then
	unlock()
end

scroll.log("locked status: " .. tostring(locked))
if locked then
	scroll.log("locked, returning...")
	return
end

lock()

-- splits is an involution; all values a:b also map b:a
local splits = scroll.state_get_value(state, "splits")
if not splits then
	scroll.state_set_value(state, "splits", {})
	splits = {}
end

local this_ws = scroll.focused_workspace()
local this_name = scroll.workspace_get_name(this_ws)

if not splits[this_name] then
	scroll.log("preparing pointers and data...")

	if splits[this_name] then
		scroll.log("this workspace already exists in splits, returning...")
		unlock()
		return
	end

	local this_split = scroll.workspace_get_split(this_ws)
	local other_ws = this_split["sibling"]
	local other_name = scroll.workspace_get_name(other_ws)
	local other_split = scroll.workspace_get_split(other_ws)

	-- print("this=" .. this_name)
	-- for k, v in pairs(this_split) do
	-- 	print(k, v)
	-- end
	-- print("this_split['sibling']=" .. scroll.workspace_get_name(this_split["sibling"]))

	-- print("other=" .. other_name)
	-- for k, v in pairs(other_split) do
	-- 	print(k, v)
	-- end
	-- print("other_split['sibling']=" .. scroll.workspace_get_name(other_split["sibling"]))
	-- scroll.state_set_value(state, "splits", splits)

	-- change sibling to be the name rather than pointer to save
	this_split["sibling"] = other_name
	other_split["sibling"] = this_name

	-- add output so we can trivially get ws later
	local this_out = scroll.workspace_get_output(this_ws)
	this_split["output"] = scroll.output_get_name(this_out)
	local other_out = scroll.workspace_get_output(other_ws)
	other_split["output"] = scroll.output_get_name(other_out)

	-- add to internal splits tracker
	splits[this_name] = this_split
	splits[other_name] = other_split
	scroll.log("finished preparing")

	scroll.log("doing operations...")
	scroll.command(nil, "workspace split reset")

	-- scroll.log("writing state...")
	-- for k, v in pairs(splits) do
	-- 	for kk, vv in pairs(v) do
	-- 		print(k, kk, vv)
	-- 	end
	-- end

	scroll.state_set_value(state, "splits", splits)

-- elseif fs_mode == "workspace" and splits[this_name] then
elseif splits[this_name] then
	-- get the name of the other
	-- this_name was set on top
	local other_name = splits[this_name]["sibling"]

	scroll.log(this_name)
	scroll.log(other_name)

	scroll.log("searching for other_ws...")
	-- find the other workspaces, if still exists
	local other_ws
	local outs = scroll.root_get_outputs()
	for _, o in ipairs(outs) do
		local wss = scroll.output_get_workspaces(o)
		for _, w in ipairs(wss) do
			local n = scroll.workspace_get_name(w)
			if n == other_name then
				other_ws = w
			end
		end
	end

	print(this_ws)
	print(other_ws)

	-- do split
	scroll.log("splitting...")
	local splits_this = splits[this_name]
	local split_mode = (splits_this["split"] == "top" or splits_this["split"] == "bottom") and "h" or "v"

	-- turn off then back on auto workspace splitting, otherwise it will result in a crash later on
	-- it results in two split-workspace sharing the same sibling, no good
	local cmd = string.format("lua /home/timmy/.config/scroll/auto_workspace_split.lua off")
	scroll.command(this_ws, cmd)
	local cmd = string.format("workspace split %s %s %s", split_mode, splits_this["fraction"], splits_this["gap"])
	scroll.command(this_ws, cmd)
	local cmd = string.format("lua /home/timmy/.config/scroll/auto_workspace_split.lua on")
	scroll.command(this_ws, cmd)

	local this_split = scroll.workspace_get_split(this_ws)
	local tmp_ws = this_split["sibling"]
	local tmp_ws_name = scroll.workspace_get_name(tmp_ws)

	-- swapping or renaming as needed
	scroll.log("swapping if needed...")
	if other_ws then
		-- if other_ws exists (found earlier by name), swap it
		scroll.command(tmp_ws, "workspace swap " .. other_name .. " name_only")
		local tmp = tmp_ws
		tmp_ws = other_ws
		other_ws = tmp

		other_ws = scroll.workspace_get_split(this_ws)["sibling"]
		scroll.command(other_ws, "workspace swap " .. tmp_ws_name)
	else
		-- otherwise rename empty as new
		scroll.command(nil, string.format("rename workspace %s to %s", tmp_ws_name, other_name))
		tmp_ws_name = other_name
	end
	scroll.log("end swap")

	scroll.log("reordering if needed...")
	-- figure out which one was supposed to be first and second and correct
	-- local first_name
	-- local second_name
	if splits_this["split"] == "top" or splits_this["split"] == "left" then
		-- On split, this goes to top/left, do nothing
	else
		scroll.command(this_ws, "workspace swap " .. other_name .. " name_only")
		scroll.command(this_ws, "workspace swap " .. this_name)
		scroll.command(nil, "workspace " .. this_name)
	end

	scroll.log("writing new state...")
	splits[this_name] = nil
	splits[other_name] = nil
	scroll.state_set_value(state, "splits", splits)
end

unlock()
scroll.log("end script toggle_split")
