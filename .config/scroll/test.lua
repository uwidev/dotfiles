local args, state = ...

local scroll = require("scroll")

local function test(workspace, _)
	print('running dummy test')
end

scroll.add_callback("workspace_create", test, nil)
