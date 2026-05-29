-- Split workspace but immediately swap their positions
scroll.log('start script my_workspace_split')

local args, state = ...

local scroll = require("scroll")

local mode = args[1] or ''
local fraction = args[2] or ''
local gap = args[3] or ''

local no_swap = args[4]
local no_pp = args[5]

-- -- Make sure gaps is 0
-- scroll.command(nil, "gaps top current set 0")

-- Initialize the split
local cmd = string.format("workspace split %s %s %s", mode, fraction, gap)
scroll.command(nil, cmd)

-- Grab both split-workspaces
local this = scroll.focused_workspace()
local split = scroll.workspace_get_split(this)
local other = split['sibling']

local this_name = scroll.workspace_get_name(this)
local other_name = scroll.workspace_get_name(other)

-- Swap the workspace bindings and workspaces themselves
if no_swap ~= 'no' then
	scroll.command(nil, "workspace swap " .. other_name .. " name_only")
	scroll.command(nil, "workspace swap " .. this_name)
	scroll.command(nil, "workspace " .. this_name)
end

-- Prepend a single quote to designate as the top-split secondary workspace
if no_pp ~= "no" then
	local cmd = string.format("rename workspace %s to %s", other_name, "." .. this_name)
	scroll.command(nil, cmd)
end

scroll.log('end script my_workspace_split')
