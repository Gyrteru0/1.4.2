-- [[ game.StarterPlayer.StarterPlayerScripts.RbxCharacterSounds ]]
-- Decompiled with x2125.xyz
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local SoundService = game:GetService("SoundService")
local AtomicBinding = require(script:WaitForChild("AtomicBinding"))

local function loadFlag(param: string) --[[ Line: 12 ]]
	local v_1, v_2 = pcall(function() --[[ Line: 13 ]]
		--[[
		Upvalues:
			[1] = param
		--]]
		return UserSettings():IsUserFeatureEnabled(param)
	end)
	return v_1 and v_2
end

local text = "UserSoundsUseRelativeVelocity2"
local v_3, v_4 = pcall(function() --[[ Line: 13 ]]
	--[[
	Upvalues:
		[1] = text
	--]]
	return UserSettings():IsUserFeatureEnabled(text)
end)
local flag = v_3 and v_4
local text_2 = "UserNewCharacterSoundsApi3"
local v_5, v_6 = pcall(function() --[[ Line: 13 ]]
	--[[
	Upvalues:
		[1] = text_2
	--]]
	return UserSettings():IsUserFeatureEnabled(text_2)
end)
local flag_2 = v_5 and v_6
local text_3 = "UserFixCharSoundsEmitters"
local v_7, v_8 = pcall(function() --[[ Line: 13 ]]
	--[[
	Upvalues:
		[1] = text_3
	--]]
	return UserSettings():IsUserFeatureEnabled(text_3)
end)
local flag_3 = v_7 and v_8
local text_4 = "UserFixCharSoundsEmitterRootPart"
local v_9, v_10 = pcall(function() --[[ Line: 13 ]]
	--[[
	Upvalues:
		[1] = text_4
	--]]
	return UserSettings():IsUserFeatureEnabled(text_4)
end)
local flag_4 = v_9 and v_10
local config = {
	["Play"] = nil,
	["Playing"] = nil,
	["playSound"] = nil,
	["Stop"] = nil,
	["stopSound"] = nil,
	["IsPlaying"] = nil,
	["playSoundIf"] = nil,
	["Looping"] = nil,
	["Looped"] = nil,
	["Climbing"] = {
		["pairs"] = "rbxasset://sounds/action_footsteps_plastic.mp3",
		["stopPlayingLoopedSounds"] = true
	},
	["Died"] = {
		["pairs"] = "rbxasset://sounds/uuhhh.mp3"
	},
	["FreeFalling"] = {
		["pairs"] = "rbxasset://sounds/action_falling.ogg",
		["stopPlayingLoopedSounds"] = true
	},
	["GettingUp"] = {
		["pairs"] = "rbxasset://sounds/action_get_up.mp3"
	},
	["Jumping"] = {
		["pairs"] = "rbxasset://sounds/action_jump.mp3"
	},
	["Landing"] = {
		["pairs"] = "rbxasset://sounds/action_jump_land.mp3"
	},
	["Running"] = {
		["pairs"] = "rbxasset://sounds/action_footsteps_plastic.mp3",
		["stopPlayingLoopedSounds"] = true,
		["PlaybackRegionsEnabled"] = 1.85
	},
	["Splash"] = {
		["pairs"] = "rbxasset://sounds/impact_water.mp3"
	},
	["Swimming"] = {
		["pairs"] = "rbxasset://sounds/action_swim.mp3",
		["stopPlayingLoopedSounds"] = true,
		["PlaybackRegionsEnabled"] = 1.6
	}
}
local configTable = {
	["Play"] = nil,
	["Playing"] = nil,
	["playSound"] = nil,
	["Stop"] = nil,
	["stopSound"] = nil,
	["IsPlaying"] = nil,
	["playSoundIf"] = nil,
	["Looping"] = nil,
	["Looped"] = nil,
	["Climbing"] = {
		["Magnitude"] = "rbxasset://sounds/action_footsteps_plastic.mp3",
		["MoveDirection"] = true
	},
	["Died"] = {
		["Magnitude"] = "rbxasset://sounds/uuhhh.mp3"
	},
	["FreeFalling"] = {
		["Magnitude"] = "rbxasset://sounds/action_falling.ogg",
		["MoveDirection"] = true
	},
	["GettingUp"] = {
		["Magnitude"] = "rbxasset://sounds/action_get_up.mp3"
	},
	["Jumping"] = {
		["Magnitude"] = "rbxasset://sounds/action_jump.mp3"
	},
	["Landing"] = {
		["Magnitude"] = "rbxasset://sounds/action_jump_land.mp3"
	},
	["Running"] = {
		["Magnitude"] = "rbxasset://sounds/action_footsteps_plastic.mp3",
		["MoveDirection"] = true,
		["humanoid"] = 1.85
	},
	["Splash"] = {
		["Magnitude"] = "rbxasset://sounds/impact_water.mp3"
	},
	["Swimming"] = {
		["Magnitude"] = "rbxasset://sounds/action_swim.mp3",
		["MoveDirection"] = true,
		["humanoid"] = 1.6
	}
}

local function map(value: number, value_2: number, value_3: number, value_4: number, value_5: number) --[[ Line: 97 ]]
	return (value - value_2) * (value_5 - value_4) / (value_3 - value_2) + value_4
end

local function getRelativeVelocity(ActiveController, value_6) --[[ Line: 101 ]]
	if ActiveController then
		local SensedPart = (ActiveController.ActiveController and not (ActiveController.ActiveController:IsA("GroundController") and ActiveController.GroundSensor) and true or false) and ActiveController.ActiveController:IsA("ClimbController")

		if SensedPart then
			local ClimbSensor = ActiveController.ClimbSensor
		end

		if SensedPart and SensedPart.SensedPart then
			return value_6 - SensedPart.SensedPart:GetVelocityAtPosition(ActiveController.RootPart.Position)
		else
			return value_6
		end
	else
		return value_6
	end
end

local function playSound(sound: userdata, flag_5: boolean?) --[[ Line: 118 ]]
	--[[
	Upvalues:
		[1] = flag_2
	--]]
	if not flag_5 then
		sound.TimePosition = 0
	end

	if flag_2 and sound:IsA("AudioPlayer") then
		sound:Play()
	else
		sound.Playing = true
	end
end

local function stopSound(sound_2: userdata) --[[ Line: 129 ]]
	--[[
	Upvalues:
		[1] = flag_2
	--]]
	if flag_2 and sound_2:IsA("AudioPlayer") then
		sound_2:Stop()
	else
		sound_2.Playing = false
	end
end

local function playSoundIf(sound_3: userdata, flag_6: boolean) --[[ Line: 137 ]]
	--[[
	Upvalues:
		[1] = flag_2
	--]]
	if flag_2 and sound_3:IsA("AudioPlayer") then
		if sound_3.IsPlaying and not flag_6 then
			sound_3:Stop()
			return
		end

		if not sound_3.IsPlaying and flag_6 then
			sound_3:Play()
			return
		end
	else
		sound_3.Playing = flag_6
	end
end

local function setSoundLooped(flag_7: userdata, param_2: boolean) --[[ Line: 149 ]]
	--[[
	Upvalues:
		[1] = flag_2
	--]]
	if flag_2 and flag_7:IsA("AudioPlayer") then
		flag_7.Looping = param_2
	else
		flag_7.Looped = param_2
	end
end

local function shallowCopy(param_3) --[[ Line: 157 ]]
	local v_11 = {}

	for index, entry in pairs(param_3) do
		v_11[index] = entry
	end

	return v_11
end

local atomicBinding = AtomicBinding.new({
	["RbxCharacterSoundsEmitter"] = "Humanoid",
	["SetDistanceAttenuation"] = "HumanoidRootPart"
}, function(rootPart) --[[ Line: 165 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = flag_2
		[3] = SoundService
		[4] = flag_3
		[5] = flag_4
		[6] = Players
		[7] = configTable
		[8] = config
		[9] = getRelativeVelocity
		[10] = RunService
	--]]
	local humanoid = rootPart.humanoid
	local rootPart_2 = rootPart.rootPart
	local v_u_12 = nil
	local ControllerManager

	if flag then
		ControllerManager = humanoid.Parent:FindFirstChild("ControllerManager")
	else
		ControllerManager = nil
	end

	local FreeFallingTable = {}

	if flag_2 and SoundService.CharacterSoundsUseNewApi == Enum.RolloutState.Enabled then
		local character = nil
		local RootPart = nil

		if flag_3 then
			if flag_4 then
				RootPart = humanoid.RootPart or humanoid.Parent
			else
				RootPart = humanoid.RootPart
			end
		else
			character = Players.LocalPlayer.Character
		end

		local v_13 = {}

		while 5 < 150 do
			v_13[value_7] = 5 / value_7
			local value_7 = value_7 * 1.25
		end

		v_13[150] = 0

		if flag_3 then
			v_u_12 = Instance.new("AudioEmitter", RootPart)
		else
			v_u_12 = Instance.new("AudioEmitter", character)
		end

		v_u_12.Name = "RbxCharacterSoundsEmitter"
		v_u_12:SetDistanceAttenuation(v_13)

		for index_2, entry_2 in pairs(configTable) do
			local AudioPlayer = Instance.new("AudioPlayer")
			local Wire = Instance.new("Wire")
			AudioPlayer.Name = index_2
			Wire.Name = index_2 .. "Wire"
			AudioPlayer.Archivable = false
			AudioPlayer.Volume = 0.65

			for index_3, entry_3 in pairs(entry_2) do
				AudioPlayer[index_3] = entry_3
			end

			AudioPlayer.Parent = rootPart_2
			Wire.Parent = AudioPlayer
			Wire.SourceInstance = AudioPlayer
			Wire.TargetInstance = v_u_12
			FreeFallingTable[index_2] = AudioPlayer
		end
	else
		for index_4, entry_4 in pairs(config) do
			local sound_4 = Instance.new("Sound")
			sound_4.Name = index_4
			sound_4.Archivable = false
			sound_4.RollOffMinDistance = 5
			sound_4.RollOffMaxDistance = 150
			sound_4.Volume = 0.65

			for index_5, entry_5 in pairs(entry_4) do
				sound_4[index_5] = entry_5
			end

			sound_4.Parent = rootPart_2
			FreeFallingTable[index_4] = sound_4
		end
	end

	local capturedVar_u_14 = {}

	local function stopPlayingLoopedSounds(param_4: userdata?) --[[ Line: 241 ]]
		--[[
		Upvalues:
			[1] = capturedVar_u_14
			[2] = flag_2
		--]]
		local param_5 = param_4 or nil
		local v_15 = {}

		for index_6, entry_6 in pairs(capturedVar_u_14) do
			v_15[index_6] = entry_6
		end

		for sound_5 in pairs(v_15) do
			if sound_5 == param_5 then
				continue
			end

			if flag_2 and sound_5:IsA("AudioPlayer") then
				sound_5:Stop()
			else
				sound_5.Playing = false
			end

			capturedVar_u_14[sound_5] = nil
		end
	end

	local handlers = {
		[Enum.HumanoidStateType.FallingDown] = function() --[[ Line: 253 ]]
			--[[
			Upvalues:
				[1] = stopPlayingLoopedSounds
			--]]
			stopPlayingLoopedSounds()
		end,
		[Enum.HumanoidStateType.GettingUp] = function() --[[ Line: 257 ]]
			--[[
			Upvalues:
				[1] = stopPlayingLoopedSounds
				[2] = FreeFallingTable
				[3] = flag_2
			--]]
			stopPlayingLoopedSounds()
			local GettingUp = FreeFallingTable.GettingUp
			GettingUp.TimePosition = 0

			if flag_2 and GettingUp:IsA("AudioPlayer") then
				GettingUp:Play()
			else
				GettingUp.Playing = true
			end
		end,
		[Enum.HumanoidStateType.Jumping] = function() --[[ Line: 262 ]]
			--[[
			Upvalues:
				[1] = stopPlayingLoopedSounds
				[2] = FreeFallingTable
				[3] = flag_2
			--]]
			stopPlayingLoopedSounds()
			local Jumping = FreeFallingTable.Jumping
			Jumping.TimePosition = 0

			if flag_2 and Jumping:IsA("AudioPlayer") then
				Jumping:Play()
			else
				Jumping.Playing = true
			end
		end,
		[Enum.HumanoidStateType.Swimming] = function() --[[ Line: 267 ]]
			--[[
			Upvalues:
				[1] = rootPart_2
				[2] = FreeFallingTable
				[3] = flag_2
				[4] = stopPlayingLoopedSounds
				[5] = capturedVar_u_14
			--]]
			local value_8 = math.abs(rootPart_2.AssemblyLinearVelocity.Y)

			if value_8 > 0.1 then
				local Splash = FreeFallingTable.Splash
				local Swimming = (value_8 - 100) * 0.72 / 250 + 0.28
				Splash.Volume = math.clamp(Swimming, 0, 1)
				local Splash_2 = FreeFallingTable.Splash
				Splash_2.TimePosition = 0

				if flag_2 and Splash_2:IsA("AudioPlayer") then
					Splash_2:Play()
				else
					Splash_2.Playing = true
				end
			end

			stopPlayingLoopedSounds(FreeFallingTable.Swimming)
			local Swimming = FreeFallingTable.Swimming

			if flag_2 and Swimming:IsA("AudioPlayer") then
				Swimming:Play()
			else
				Swimming.Playing = true
			end

			capturedVar_u_14[FreeFallingTable.Swimming] = true
		end,
		[Enum.HumanoidStateType.Freefall] = function() --[[ Line: 278 ]]
			--[[
			Upvalues:
				[1] = FreeFallingTable
				[2] = stopPlayingLoopedSounds
				[3] = flag_2
				[4] = capturedVar_u_14
			--]]
			FreeFallingTable.FreeFalling.Volume = 0
			stopPlayingLoopedSounds(FreeFallingTable.FreeFalling)
			local FreeFalling = FreeFallingTable.FreeFalling

			if flag_2 and FreeFalling:IsA("AudioPlayer") then
				FreeFalling.Looping = true
			else
				FreeFalling.Looped = true
			end

			if FreeFallingTable.FreeFalling:IsA("Sound") then
				FreeFallingTable.FreeFalling.PlaybackRegionsEnabled = true
			end

			FreeFallingTable.FreeFalling.LoopRegion = NumberRange.new(2, 9)
			FreeFalling = FreeFallingTable.FreeFalling
			FreeFalling.TimePosition = 0

			if flag_2 and FreeFalling:IsA("AudioPlayer") then
				FreeFalling:Play()
			else
				FreeFalling.Playing = true
			end

			capturedVar_u_14[FreeFallingTable.FreeFalling] = true
		end,
		[Enum.HumanoidStateType.Landed] = function() --[[ Line: 292 ]]
			--[[
			Upvalues:
				[1] = stopPlayingLoopedSounds
				[2] = rootPart_2
				[3] = FreeFallingTable
				[4] = flag_2
			--]]
			stopPlayingLoopedSounds()
			local value_9 = math.abs(rootPart_2.AssemblyLinearVelocity.Y)

			if value_9 > 75 then
				local Landing = FreeFallingTable.Landing
				local v_16 = (value_9 - 50) * 1 / 50 + 0
				Landing.Volume = math.clamp(v_16, 0, 1)
				local Landing_2 = FreeFallingTable.Landing
				Landing_2.TimePosition = 0

				if flag_2 and Landing_2:IsA("AudioPlayer") then
					Landing_2:Play()
					return
				end

				Landing_2.Playing = true
			end
		end,
		[Enum.HumanoidStateType.Running] = function() --[[ Line: 301 ]]
			--[[
			Upvalues:
				[1] = stopPlayingLoopedSounds
				[2] = FreeFallingTable
				[3] = flag_2
				[4] = capturedVar_u_14
			--]]
			stopPlayingLoopedSounds(FreeFallingTable.Running)
			local Running = FreeFallingTable.Running

			if flag_2 and Running:IsA("AudioPlayer") then
				Running:Play()
			else
				Running.Playing = true
			end

			capturedVar_u_14[FreeFallingTable.Running] = true
		end,
		[Enum.HumanoidStateType.Climbing] = function() --[[ Line: 307 ]]
			--[[
			Upvalues:
				[1] = FreeFallingTable
				[2] = rootPart_2
				[3] = flag
				[4] = getRelativeVelocity
				[5] = ControllerManager
				[6] = flag_2
				[7] = stopPlayingLoopedSounds
				[8] = capturedVar_u_14
			--]]
			local Climbing = FreeFallingTable.Climbing

			if flag then
				local v_17 = getRelativeVelocity(ControllerManager, v_17)
			end

			local Y = rootPart_2.AssemblyLinearVelocity.Y

			if math.abs(Y) > 0.1 then
				if flag_2 and Climbing:IsA("AudioPlayer") then
					Climbing:Play()
				else
					Climbing.Playing = true
				end

				stopPlayingLoopedSounds(Climbing)
			else
				stopPlayingLoopedSounds()
			end

			capturedVar_u_14[Climbing] = true
		end,
		[Enum.HumanoidStateType.Seated] = function() --[[ Line: 320 ]]
			--[[
			Upvalues:
				[1] = stopPlayingLoopedSounds
			--]]
			stopPlayingLoopedSounds()
		end,
		[Enum.HumanoidStateType.Dead] = function() --[[ Line: 324 ]]
			--[[
			Upvalues:
				[1] = stopPlayingLoopedSounds
				[2] = FreeFallingTable
				[3] = flag_2
			--]]
			stopPlayingLoopedSounds()
			local Died = FreeFallingTable.Died
			Died.TimePosition = 0

			if flag_2 and Died:IsA("AudioPlayer") then
				Died:Play()
			else
				Died.Playing = true
			end
		end
	}
	local handlersTable = {
		[FreeFallingTable.Climbing] = function(param_6: number, sound_6: userdata, position: vector) --[[ Line: 332 ]]
			--[[
			Upvalues:
				[1] = flag
				[2] = getRelativeVelocity
				[3] = ControllerManager
				[4] = flag_2
			--]]
			if flag then
				position = getRelativeVelocity(ControllerManager, position)
			end

			local flag_8 = position.Magnitude > 0.1

			if flag_2 and sound_6:IsA("AudioPlayer") then
				if sound_6.IsPlaying and not flag_8 then
					sound_6:Stop()
					return
				end

				if not sound_6.IsPlaying and flag_8 then
					sound_6:Play()
					return
				end
			else
				sound_6.Playing = flag_8
			end
		end,
		[FreeFallingTable.FreeFalling] = function(value_10: number, value_11: userdata, position_2: vector) --[[ Line: 337 ]]
			if position_2.Magnitude > 75 then
				local v_18 = value_11.Volume + value_10 * 0.9
				value_11.Volume = math.clamp(v_18, 0, 1)
			else
				value_11.Volume = 0
			end
		end,
		[FreeFallingTable.Running] = function(param_7: number, sound_7: userdata, position_3: vector) --[[ Line: 345 ]]
			--[[
			Upvalues:
				[1] = humanoid
				[2] = flag_2
			--]]
			local flag_9

			if position_3.Magnitude > 0.5 then
				flag_9 = humanoid.MoveDirection.Magnitude > 0.5
			else
				flag_9 = false
			end

			if flag_2 and sound_7:IsA("AudioPlayer") then
				if sound_7.IsPlaying and not flag_9 then
					sound_7:Stop()
					return
				end

				if not sound_7.IsPlaying and flag_9 then
					sound_7:Play()
					return
				end
			else
				sound_7.Playing = flag_9
			end
		end
	}
	local entryTable = {
		[Enum.HumanoidStateType.RunningNoPhysics] = Enum.HumanoidStateType.Running
	}
	local param_8 = entryTable[humanoid:GetState()] or humanoid:GetState()

	local function transitionTo(param_9) --[[ Line: 357 ]]
		--[[
		Upvalues:
			[1] = handlers
			[2] = param_8
		--]]
		local flag_10 = handlers[param_9]

		if flag_10 then
			flag_10()
		end

		param_8 = param_9
	end

	local flag_11 = handlers[param_8]

	if flag_11 then
		flag_11()
	end

	param_8 = v_22
	local capturedVar_u_19 = humanoid.StateChanged:Connect(function(param_10, param_11) --[[ Line: 369 ]]
		--[[
		Upvalues:
			[1] = entryTable
			[2] = param_8
			[3] = handlers
		--]]
		local param_12 = entryTable[param_11] or param_11

		if param_12 ~= param_8 then
			local flag_12 = handlers[param_12]

			if flag_12 then
				flag_12()
			end

			param_8 = param_12
		end
	end)
	local capturedVar_u_20 = RunService.Stepped:Connect(function(param_13, param_14: number) --[[ Line: 377 ]]
		--[[
		Upvalues:
			[1] = capturedVar_u_14
			[2] = handlersTable
			[3] = rootPart_2
		--]]
		for index_7 in pairs(capturedVar_u_14) do
			local flag_13 = handlersTable[index_7]

			if not flag_13 then
				continue
			end

			flag_13(param_14, index_7, rootPart_2.AssemblyLinearVelocity)
		end
	end)
	return function() --[[ Line: 388 ]]
		--[[
		Upvalues:
			[1] = capturedVar_u_19
			[2] = capturedVar_u_20
			[3] = flag_4
			[4] = v_u_12
			[5] = FreeFallingTable
		--]]
		capturedVar_u_19:Disconnect()
		capturedVar_u_20:Disconnect()

		if flag_4 and v_u_12 then
			v_u_12:Destroy()
		end

		for index_8, entry_7 in pairs(FreeFallingTable) do
			entry_7:Destroy()
		end

		table.clear(FreeFallingTable)
	end
end)
local entryState = {}

local function characterAdded(param_15) --[[ Line: 415 ]]
	--[[
	Upvalues:
		[1] = atomicBinding
	--]]
	atomicBinding:bindRoot(param_15)
end

local function characterRemoving(param_16) --[[ Line: 419 ]]
	--[[
	Upvalues:
		[1] = atomicBinding
	--]]
	atomicBinding:unbindRoot(param_16)
end

local function playerAdded(player: userdata) --[[ Line: 423 ]]
	--[[
	Upvalues:
		[1] = entryState
		[2] = atomicBinding
		[3] = characterAdded
		[4] = characterRemoving
	--]]
	local flag_14 = entryState[player]

	if not flag_14 then
		local v_21 = {}
		entryState[player] = v_21
	end

	if player.Character then
		atomicBinding:bindRoot(player.Character)
	end

	local CharacterAddedCallback = characterAdded
	table.insert(flag_14, player.CharacterAdded:Connect(CharacterAddedCallback))
	table.insert(flag_14, player.CharacterRemoving:Connect(characterRemoving))
end

local function playerRemoving(player_2: userdata) --[[ Line: 437 ]]
	--[[
	Upvalues:
		[1] = entryState
		[2] = atomicBinding
	--]]
	local flag_15 = entryState[player_2]

	if flag_15 then
		for index_9, entry_8 in ipairs(flag_15) do
			entry_8:Disconnect()
		end

		entryState[player_2] = nil
	end

	if player_2.Character then
		atomicBinding:unbindRoot(player_2.Character)
	end
end

for index_10, entry_9 in ipairs(Players:GetPlayers()) do
	task.spawn(playerAdded, entry_9)
end

Players.PlayerAdded:Connect(playerAdded)
Players.PlayerRemoving:Connect(playerRemoving)
