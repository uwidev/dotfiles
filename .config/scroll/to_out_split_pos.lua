-- to_out_split_pos.lua
local args, state = ...
local scroll = require("scroll")
local utils = dofile("/home/timmy/.config/scroll/split_utils.lua")

if utils.is_locked() then
    scroll.log("to_out_split_pos: locked, exiting")
    return
end

local to_output = args[1]
local to_split_pos = args[2]
local split_cmd = table.concat(args, " ", 3)

local outs = scroll.root_get_outputs()
local target_out
for _, out in ipairs(outs) do
    if scroll.output_get_name(out) == to_output then
        target_out = out
        break
    end
end
if not target_out then
    scroll.log("to_out_split_pos: output not found")
    return
end

local ws = scroll.output_get_active_workspace(target_out)
if not ws then
    scroll.log("to_out_split_pos: no active workspace")
    return
end

local info = scroll.workspace_get_split(ws)
if info.split == "none" then
    -- No split; create one using the split command (which locks internally)
    scroll.command(ws, split_cmd)
    info = scroll.workspace_get_split(ws)
end

if info.split == "none" then
    scroll.log("to_out_split_pos: still no split")
    return
end

-- Determine which workspace is on the desired side
local ws_side = info.split
local sibling = info.sibling
if not sibling then return end
local sibling_info = scroll.workspace_get_split(sibling)
if sibling_info.split == "none" then return end
local sibling_side = sibling_info.split

local target_ws
if ws_side == to_split_pos then
    target_ws = ws
elseif sibling_side == to_split_pos then
    target_ws = sibling
else
    scroll.log("to_out_split_pos: desired side not found")
    return
end

local target_name = scroll.workspace_get_name(target_ws)
if not target_name then return end

local con = scroll.focused_container()
if con then
    scroll.command(con, "move window to workspace " .. target_name)
    scroll.command(nil, "workspace " .. target_name)
end
