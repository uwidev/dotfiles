-- auto_workspace_split.lua
local args, state = ...
local scroll = require("scroll")
local utils = dofile("/home/timmy/.config/scroll/split_utils.lua")

-- Initialize state (once)
utils.init()

-- Parse arguments: mode, fraction, gap (optional)
local mode = args[1] or "h"
local fraction = args[2] or "0.45625"
local gap = args[3] or "0"

-- Target workspaces
local targets = {
	["1"] = true,
	["3"] = true,
	["5"] = true,
	["7"] = true,
	["9"] = true,
}

local function on_ws_create(ws, _)
	-- 1) If the global lock is held, another split is in progress → bail out
	if utils.is_locked() then
		scroll.log("auto_workspace_split: locked, skipping")
		return
	end

	local name = scroll.workspace_get_name(ws)
	if not targets[name] then
		return
	end

	-- 2) Avoid splitting if already split
	local info = scroll.workspace_get_split(ws)
	if info.split ~= "none" then
		return
	end

	-- 3) Acquire the global lock
	utils.lock()

	-- 4) Perform the split (safe, because the lock prevents re‑entry)
	local ok = utils.create_split(ws, mode, fraction, gap)
	if ok then
		scroll.log("auto_workspace_split: split workspace " .. name)
	else
		scroll.log("auto_workspace_split: split FAILED for " .. name)
	end

	-- 5) Release the lock
	utils.unlock()
end

-- Add the callback (once)
scroll.add_callback("workspace_create", on_ws_create, nil)
scroll.log("auto_workspace_split: callback installed")
