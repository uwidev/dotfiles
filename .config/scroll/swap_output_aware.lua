-- Swap workspaces but keep the layout from the original position
local args, state = ...

local scroll = require("scroll")

local swap_to = args[1]
local ws_og = scroll.focused_workspace()

-- Change focus to grab the target workspace
local ws_og_name = scroll.workspace_get_name(ws_og)
scroll.command(nil, "workspace ".. swap_to)
local ws_target = scroll.focused_workspace()
scroll.command(nil, "workspace ".. ws_og_name)

local lt_og = scroll.workspace_get_layout_type(ws_og)
local lt_t = scroll.workspace_get_layout_type(ws_target)

if lt_og ~= lt_t then
	scroll.workspace_set_layout_type(ws_og, lt_t)
	scroll.workspace_set_layout_type(ws_target, lt_og)
end

scroll.command(nil, "workspace swap number ".. swap_to)
