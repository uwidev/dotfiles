local function on_ws_create(workspace, _)
	local output = scroll.workspace_get_output(workspace)
	if scroll.output_get_name(output) == "HDMI-A-1" then
		scroll.command(workspace, "gaps top current set 840")
	end
end

scroll.add_callback("workspace_create", on_ws_create, nil)
