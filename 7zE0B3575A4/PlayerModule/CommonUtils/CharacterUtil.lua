-- [[ game.StarterPlayer.PlayerModule.CommonUtils.CharacterUtil ]]
-- Decompiled with x2125.xyz
local Players = game:GetService("Players")
local config = {
	["_connectionUtil"] = require(script.Parent).get("ConnectionUtil").new(),
	["_boundEvents"] = {},
	["getLocalPlayer"] = function() --[[ Line: 55 ]]
		--[[
		Upvalues:
			[1] = Players
		--]]
		return Players.LocalPlayer
	end,
	["onLocalPlayer"] = function(callback) --[[ Line: 59 ]]
		--[[
		Upvalues:
			[1] = config
			[2] = Players
		--]]
		local flag = config.getLocalPlayer()

		if flag then
			callback(flag)
		end

		config._connectionUtil:trackConnection("LOCAL_PLAYER", Players:GetPropertyChangedSignal("LocalPlayer"):Connect(function() --[[ Line: 68 ]]
			--[[
			Upvalues:
				[1] = config
			--]]
			local v_1 = config.getLocalPlayer()
			assert(v_1)
			config._getOrCreateBoundEvent("LOCAL_PLAYER"):Fire(v_1)
		end))
		return config._getOrCreateBoundEvent("LOCAL_PLAYER").Event:Connect(callback)
	end,
	["getCharacter"] = function() --[[ Line: 79 ]]
		--[[
		Upvalues:
			[1] = config
		--]]
		local Character = config.getLocalPlayer()

		if Character then
			return Character.Character
		else
			return nil
		end
	end,
	["onCharacter"] = function(capCallback) --[[ Line: 87 ]]
		--[[
		Upvalues:
			[1] = config
		--]]
		config._connectionUtil:trackConnection("ON_LOCAL_PLAYER", config.onLocalPlayer(function(CharacterAdded) --[[ Line: 91 ]]
			--[[
			Upvalues:
				[1] = config
				[2] = capCallback
			--]]
			local flag_2 = config.getCharacter()

			if flag_2 then
				capCallback(flag_2)
			end

			config._connectionUtil:trackConnection("CHARACTER_ADDED", CharacterAdded.CharacterAdded:Connect(function(character) --[[ Line: 100 ]]
				--[[
				Upvalues:
					[1] = config
				--]]
				assert(character)
				config._getOrCreateBoundEvent("CHARACTER_ADDED"):Fire(character)
			end))
		end))
		return config._getOrCreateBoundEvent("CHARACTER_ADDED").Event:Connect(capCallback)
	end,
	["getChild"] = function(param: string, flag_3: string) --[[ Line: 112 ]]
		--[[
		Upvalues:
			[1] = config
		--]]
		local flag_4 = config.getCharacter()

		if flag_4 then
			local flag_5 = flag_4:FindFirstChild(param)

			if flag_5 and flag_5:IsA(flag_3) then
				return flag_5
			else
				return nil
			end
		else
			return nil
		end
	end,
	["onChild"] = function(flag_6: string, flag_7: string, capCallback_2) --[[ Line: 124 ]]
		--[[
		Upvalues:
			[1] = config
		--]]
		config._connectionUtil:trackConnection("ON_CHARACTER", config.onCharacter(function(ChildAdded) --[[ Line: 128 ]]
			--[[
			Upvalues:
				[1] = config
				[2] = flag_6
				[3] = flag_7
				[4] = capCallback_2
			--]]
			local flag_8 = config.getChild(flag_6, flag_7)

			if flag_8 then
				capCallback_2(flag_8)
			end

			config._connectionUtil:trackConnection("CHARACTER_CHILD_ADDED", ChildAdded.ChildAdded:Connect(function(child) --[[ Line: 137 ]]
				--[[
				Upvalues:
					[1] = flag_6
					[2] = flag_7
					[3] = config
				--]]
				if child.Name == flag_6 and child:IsA(flag_7) then
					config._getOrCreateBoundEvent("CHARACTER_CHILD_ADDED" .. flag_6 .. flag_7):Fire(child)
				end
			end))
		end))
		return config._getOrCreateBoundEvent("CHARACTER_CHILD_ADDED" .. flag_6 .. flag_7).Event:Connect(capCallback_2)
	end,
	["_getOrCreateBoundEvent"] = function(flag_9: string) --[[ Line: 151 ]]
		--[[
		Upvalues:
			[1] = config
		--]]
		if not config._boundEvents[flag_9] then
			config._boundEvents[flag_9] = Instance.new("BindableEvent")
		end

		return config._boundEvents[flag_9]
	end
}
return config
