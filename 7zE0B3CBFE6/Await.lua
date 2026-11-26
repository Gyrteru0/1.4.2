-- [[ game.StarterPlayer.StarterPlayerScripts.Client.Await ]]
-- Decompiled with x2125.xyz
local handlers = {
	["child"] = function(ChildAdded: userdata, param: string) --[[ Line: 20 ]]
		local v_1 = ChildAdded:FindFirstChild(param)

		while v_1 == nil do
			ChildAdded.ChildAdded:Wait()
			v_1 = ChildAdded:FindFirstChild(param)
		end

		return v_1
	end,
	["path"] = function(param_2: userdata, ...) --[[ Line: 29 ]]
		--[[
		Upvalues:
			[1] = handlers
		--]]
		for index, entry in { ... } do
			param_2 = handlers.child(param_2, entry)
		end

		return param_2
	end,
	["arena"] = function() --[[ Line: 37 ]]
		--[[
		Upvalues:
			[1] = handlers
		--]]
		return handlers.child(workspace, "Arena")
	end
}
return handlers
