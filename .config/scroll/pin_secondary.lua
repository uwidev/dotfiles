local args, state = ...


function contains(tbl, val)
	for _, v in ipairs(tbl) do
		if v == val then return true end
	end
	return false
end

-- scroll.state_set_value(state, "pw", {})

local focused = scroll.focused_container()
local workspace = scroll.container_get_workspace(focused)
workspace = scroll.workspace_get_name(workspace)


print("pinned workspaces")
local pinned_workspaces = scroll.state_get_value(state, "pw")
if pinned_workspaces then
	for _, v in ipairs(pinned_workspaces) do
		print(v)
	end
else
	print("EMPTY")
end
print("end pinned workspaces")

if not pinned_workspaces then
	scroll.state_set_value(state, "pw", {})
	pinned_workspaces = scroll.state_get_value(state, "pw")
end

print("before contains check")
if not contains(pinned_workspaces, "1") then
	print('NOT exist in state')
	scroll.command(focused, 'move window to output HDMI-A-1')
	scroll.command(focused, 'resize set width 1080 px height 840 px')
	scroll.command(focused, 'align up')
	scroll.command(focused, 'pin beginning')

	table.insert(pinned_workspaces, workspace)

	print(pinned_workspaces)
	for _, v in ipairs(pinned_workspaces) do
		print(v)
	end

	scroll.state_set_value(state, "pw", pinned_workspaces)

	-- pinned_workspaces = scroll.state_get_value(state, "pw")
	-- print(pinned_workspaces)
else
	print('EXIST in state')

	-- scroll.command(focused, 'move window to output HDMI-A-1')
	scroll.command(focused, 'pin beginning')
	scroll.command(focused, 'scale_content reset')

	table.remove(pinned_workspaces, workspace)

	scroll.state_set_value(state, "pw", pinned_workspaces)
end

print("pinned workspaces")
local pinned_workspaces = scroll.state_get_value(state, "pw")
if pinned_workspaces then
	for _, v in ipairs(pinned_workspaces) do
		print(v)
	end
else
	print("EMPTY")
end
print("end pinned workspaces")

print('reached end')
print("=========================")
