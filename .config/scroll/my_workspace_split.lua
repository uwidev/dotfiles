-- my_workspace_split.lua
local args, state = ...
local scroll = require("scroll")
local utils = dofile("/home/timmy/.config/scroll/split_utils.lua")

if utils.is_locked() then
    scroll.log("my_workspace_split: locked, exiting")
    return
end
utils.lock()

local function cleanup()
    utils.unlock()
end

local mode = args[1] or ""
local fraction = args[2] or ""
local gap = args[3] or ""
local no_swap = args[4]
local no_pp   = args[5]

local cmd = string.format("workspace split %s %s %s", mode, fraction, gap)
scroll.command(nil, cmd)

local this = scroll.focused_workspace()
if not this then cleanup(); return end
local info = scroll.workspace_get_split(this)
if info.split == "none" then cleanup(); return end
local other = info.sibling
if not other then cleanup(); return end

local this_name = scroll.workspace_get_name(this)
local other_name = scroll.workspace_get_name(other)

utils.save_split(this)

if no_swap ~= 'no' then
    scroll.command(nil, "workspace swap " .. other_name .. " name_only")
    scroll.command(nil, "workspace swap " .. this_name)
    scroll.command(nil, "workspace " .. this_name)
end

if no_pp ~= "no" then
    local cmd_rename = string.format("rename workspace %s to %s", other_name, "." .. this_name)
    scroll.command(nil, cmd_rename)
end

cleanup()
scroll.log("my_workspace_split: done")
