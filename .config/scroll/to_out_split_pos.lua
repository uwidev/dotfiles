-- Trivially move a window to an output at a specific split-workspace location
--
-- Use as follows:
--   bindsym <binding> lua to_out_split_pos.lua <target_output> <target_position> <split_command>
--
-- Example:
--   bindsym $mod+Alt+f lua $lua_scripts/to_out_split_pos.lua HDMI-A-1 top workspace split h 0.5
local args, state = ...

local scroll = require("scroll")

local to_output = args[1]
local to_split_pos = args[2]
local split_cmd = table.concat(args, " ", 3)

-- Find the monitor via provided monitor name
local outs = scroll.root_get_outputs()
local secondary
for _, out in ipairs(outs) do
	if scroll.output_get_name(out) == to_output then
		secondary = out
		break
	end
end
if not secondary then
	scroll.log("Could not find secondary monitor.")
	return
end

-- Prepare the move
local this = scroll.focused_container()
local target = scroll.output_get_active_workspace(secondary)
local target_name = scroll.workspace_get_name(target)

-- Get and ensure split
local target_split = scroll.workspace_get_split(target)
local split_pos = target_split['split']
if split_pos == "none" then
	scroll.command(target, split_cmd)
end

-- Ensure the correct split position
if target_split['split'] ~= to_split_pos then
	-- Not on the correct side, go to the other side
	target = target_split['sibling']
	target_split = scroll.workspace_get_split(target)

	if target_split['split'] ~= to_split_pos then
		-- User did the wrong split i.e. split v but request top or bottom
		return
	end
end
target_name = scroll.workspace_get_name(target)

scroll.command(this, 'move window to workspace ' .. target_name)
scroll.command(nil, 'workspace ' .. target_name)
