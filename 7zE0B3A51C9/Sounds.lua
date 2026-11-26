-- [[ game.StarterPlayer.StarterPlayerScripts.Client.Sounds ]]
-- Decompiled with x2125.xyz
local ContentProvider = game:GetService("ContentProvider")
local LogService = game:GetService("LogService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local TempleExit = require(script.Parent.TempleExit)
local SwordConfig = require(Shared.SwordConfig)
local BodyAnimator = require(script.Parent.BodyAnimator)
local UIState = require(script.Parent.UIState)
local Weather = require(script.Parent.Weather)
local Sounds = SwordConfig.Sounds
local placeTable = {}
local random = Random.new()
local param = 1
local amount = 1
local amount_2 = 1.5
local capturedVar_u_1 = {}
local capturedVar_u_2 = {}
local amount_3 = 0
local amount_4 = 0
local amount_5 = 0
local collection = {}
local entry = {}

local function markFailed(flag: number, param_2: string) --[[ Line: 116 ]]
	--[[
	Upvalues:
		[1] = collection
		[2] = entry
	--]]
	collection[flag] = os.clock()

	if not entry[flag] then
		entry[flag] = true
		task.defer(warn, string.format("[sounds] rbxassetid://%d couldn\'t be loaded on this device (%s): left out for %d s", flag, param_2, 120))
	end
end

LogService.MessageOut:Connect(function(message: string) --[[ Line: 128 ]]
	--[[
	Upvalues:
		[1] = collection
		[2] = entry
	--]]
	local v_3, v_4 = string.match(message, "Failed to load sound rbxassetid://(%d+):?%s*(.*)")
	local flag_2 = tonumber(v_3)

	if flag_2 then
		v_3 = (not v_4 or v_4 == "") and "failed" or string.sub(v_4, 1, 60)
		collection[flag_2] = os.clock()

		if not entry[flag_2] then
			entry[flag_2] = true
			task.defer(warn, string.format("[sounds] rbxassetid://%d couldn\'t be loaded on this device (%s): left out for %d s", flag_2, v_3, 120))
		end
	end
end)

local function usable(flag_3: number) --[[ Line: 137 ]]
	--[[
	Upvalues:
		[1] = RunService
		[2] = ReplicatedStorage
		[3] = entry
		[4] = collection
	--]]
	if RunService:IsStudio() and (ReplicatedStorage:GetAttribute("StudioSoundFail") == flag_3 and not entry[flag_3]) then
		collection[flag_3] = os.clock()

		if not entry[flag_3] then
			entry[flag_3] = true
			task.defer(warn, string.format("[sounds] rbxassetid://%d couldn\'t be loaded on this device (%s): left out for %d s", flag_3, "StudioSoundFail", 120))
		end
	end

	local value = collection[flag_3]

	if value then
		if os.clock() - value < 120 then
			return false
		end

		collection[flag_3] = nil
	end

	return true
end

local function pick(collectionTable) --[[ Line: 152 ]]
	--[[
	Upvalues:
		[1] = random
		[2] = usable
		[3] = collection
	--]]
	local flag_4 = collectionTable[random:NextInteger(1, #collectionTable)]

	if usable(flag_4) then
		return flag_4
	else
		local entryTable = {}

		for index, collection_2 in collectionTable do
			if collection_2 == flag_4 or (collection_2 == 0 or collection[collection_2] ~= nil) then
				continue
			end

			table.insert(entryTable, collection_2)
		end

		if #entryTable == 0 then
			return nil
		else
			flag_4 = entryTable[random:NextInteger(1, #entryTable)]

			if usable(flag_4) then
				return flag_4
			else
				return nil
			end
		end
	end
end

local function failed() --[[ Line: 171 ]]
	--[[
	Upvalues:
		[1] = collection
	--]]
	local v_5 = {}

	for index_2, collection_3 in collection do
		local v_6 = os.clock() - collection_3
		v_5[index_2] = math.floor(v_6)
	end

	return v_5
end
placeTable.failed = failed

local entryState = {}

local function place(self: vector) --[[ Line: 191 ]]
	--[[
	Upvalues:
		[1] = Sounds
	--]]
	local camera = workspace.CurrentCamera
	local StereoWidth = Sounds.StereoWidth or 1

	if camera == nil or StereoWidth >= 1 then
		return self
	end

	local cframe = camera.CFrame
	camera = cframe:PointToObjectSpace(self)
	local value_2 = camera.X * camera.X + camera.Z * camera.Z
	local value_3 = math.sqrt(value_2)
	value_2 = camera.X * StereoWidth
	local v_7 = value_3 * value_3 - value_2 * value_2
	value_3 = math.max(v_7, 0)
	v_7 = math.sqrt(value_3)

	if camera.Z <= 0 then
		v_7 = -v_7
	end

	return cframe:PointToWorldSpace((Vector3.new(value_2, camera.Y, v_7)))
end
placeTable.place = place

local function play(self_2, flag_5: vector, sound: number, param_3: number?, value_4: number?, flag_6: userdata?) --[[ Line: 206 ]]
	--[[
	Upvalues:
		[1] = TempleExit
		[2] = UIState
		[3] = pick
		[4] = placeTable
		[5] = random
		[6] = Sounds
	--]]
	if TempleExit.suppresses(flag_5, flag_6) then
		return nil
	end

	local selfTable = type(self_2) ~= "table" and { self_2 } or self_2

	if #selfTable == 0 or (selfTable[1] == 0 or not UIState.Playing) then
		return nil
	end

	local flag_7 = pick(selfTable)

	if flag_7 == nil then
		return nil
	end

	local attachment = Instance.new("Attachment")
	attachment.WorldPosition = placeTable.place(flag_5)
	attachment.Parent = workspace.Terrain
	local sound_2 = Instance.new("Sound")
	sound_2.SoundId = "rbxassetid://" .. flag_7
	sound_2.Volume = sound
	local param_4 = param_3 or 0.08
	sound_2.PlaybackSpeed = (value_4 or 1) * random:NextNumber(1 - param_4, 1 + param_4)
	sound_2.RollOffMinDistance = 8
	sound_2.RollOffMaxDistance = 120
	sound_2.SoundGroup = UIState.worldGroup()
	sound_2.Parent = attachment
	TempleExit.track(sound_2, flag_6, flag_5)
	local flag_8 = Sounds.SkipStart[flag_7]

	if flag_8 and not sound_2.IsLoaded then
		sound_2.Loaded:Once(function() --[[ Line: 234 ]]
			--[[
			Upvalues:
				[1] = sound_2
				[2] = flag_8
			--]]
			sound_2.TimePosition = flag_8
			sound_2:Play()
		end)
	else
		sound_2.TimePosition = flag_8 or 0
		sound_2:Play()
	end

	sound_2.Ended:Once(function() --[[ Line: 242 ]]
		--[[
		Upvalues:
			[1] = attachment
		--]]
		attachment:Destroy()
	end)
	task.delay(12, attachment.Destroy, attachment)
	return sound_2
end
placeTable.play = play

local function flat(self_3, sound_3: number, param_5: number?, value_5: number?) --[[ Line: 250 ]]
	--[[
	Upvalues:
		[1] = pick
		[2] = random
		[3] = UIState
		[4] = Sounds
	--]]
	local selfState = type(self_3) ~= "table" and { self_3 } or self_3

	if #selfState == 0 or selfState[1] == 0 then
		return nil
	end

	local flag_9 = pick(selfState)

	if flag_9 == nil then
		return nil
	end

	local sound_4 = Instance.new("Sound")
	sound_4.SoundId = "rbxassetid://" .. flag_9
	sound_4.Volume = sound_3
	local param_6 = param_5 or 0.05
	sound_4.PlaybackSpeed = (value_5 or 1) * random:NextNumber(1 - param_6, 1 + param_6)
	sound_4.SoundGroup = UIState.soundGroup()
	sound_4.Parent = workspace
	local flag_10 = Sounds.SkipStart[flag_9]

	if flag_10 and not sound_4.IsLoaded then
		sound_4.Loaded:Once(function() --[[ Line: 269 ]]
			--[[
			Upvalues:
				[1] = sound_4
				[2] = flag_10
			--]]
			sound_4.TimePosition = flag_10
			sound_4:Play()
		end)
	else
		sound_4.TimePosition = flag_10 or 0
		sound_4:Play()
	end

	sound_4.Ended:Once(function() --[[ Line: 277 ]]
		--[[
		Upvalues:
			[1] = sound_4
		--]]
		sound_4:Destroy()
	end)
	task.delay(12, sound_4.Destroy, sound_4)
	return sound_4
end
placeTable.flat = flat

local function preload(self_4) --[[ Line: 285 ]]
	--[[
	Upvalues:
		[1] = ContentProvider
	--]]
	task.spawn(function() --[[ Line: 286 ]]
		--[[
		Upvalues:
			[1] = self_4
			[2] = ContentProvider
		--]]
		local v_8 = {}

		for index_3, collection_4 in self_4 do
			for index_4, collection_5 in collection_4 do
				local sound_5 = Instance.new("Sound")
				sound_5.SoundId = "rbxassetid://" .. collection_5
				table.insert(v_8, sound_5)
			end
		end

		ContentProvider:PreloadAsync(v_8)
	end)
end
placeTable.preload = preload

local entryData = {}

local function loop(self_5: number, flag_11: userdata, sound_6: number) --[[ Line: 306 ]]
	--[[
	Upvalues:
		[1] = usable
		[2] = random
		[3] = UIState
		[4] = entryData
	--]]
	if self_5 == 0 or not (flag_11:IsA("BasePart") or flag_11:IsA("Attachment")) or not usable(self_5) then
		return nil
	end

	local SoundLoop = Instance.new("Attachment")
	SoundLoop.Name = "SoundLoop"
	SoundLoop.Parent = workspace.Terrain
	local sound_7 = Instance.new("Sound")
	sound_7.SoundId = "rbxassetid://" .. self_5
	sound_7.Looped = true
	sound_7.Volume = sound_6
	sound_7.PlaybackSpeed = random:NextNumber(0.96, 1.04)
	sound_7.RollOffMinDistance = 6
	sound_7.RollOffMaxDistance = 60
	sound_7.SoundGroup = UIState.worldGroup()
	sound_7.Parent = SoundLoop
	sound_7:Play()
	table.insert(entryData, {
		[""] = nil,
		["CurrentCamera"] = nil,
		["StereoWidth"] = nil,
		["Sound"] = sound_7,
		["Spot"] = SoundLoop,
		["Source"] = flag_11
	})
	return sound_7
end
placeTable.loop = loop

local function placeLoops() --[[ Line: 327 ]]
	--[[
	Upvalues:
		[1] = entryData
		[2] = placeTable
	--]]
	for index_5 = #entryData, 1, -1 do
		local Source = entryData[index_5]

		if Source.Sound.Parent == nil or Source.Source.Parent == nil then
			Source.Spot:Destroy()
			table.remove(entryData, index_5)
		else
			local Source_2 = Source.Source
			local Spot = Source.Spot
			local v_9

			if Source_2:IsA("Attachment") then
				v_9 = Source_2.WorldPosition
			else
				v_9 = Source_2.Position
			end

			Spot.WorldPosition = placeTable.place(v_9)
		end
	end
end

local function blowCalmWind(value_6: number) --[[ Line: 345 ]]
	--[[
	Upvalues:
		[1] = amount_2
		[2] = amount
		[3] = param
		[4] = Sounds
		[5] = amount_3
		[6] = amount_4
		[7] = random
		[8] = Weather
		[9] = capturedVar_u_1
		[10] = capturedVar_u_2
	--]]
	local value_7 = amount_2 <= 0 and 1 or value_6 / amount_2
	local v_10 = amount
	local value_8 = param - amount
	local value_9 = -value_7
	amount = v_10 + math.clamp(value_8, value_9, value_7)
	local Wind = Sounds.Wind

	if #Wind ~= 0 then
		value_8 = os.clock()

		if amount_3 == 0 or #Wind > 1 and amount_4 <= value_8 then
			v_10 = random:NextInteger(1, #Wind)

			if #Wind > 1 and v_10 == amount_3 then
				v_10 = v_10 % #Wind + 1
			end

			amount_3 = v_10
			amount_4 = value_8 + Sounds.WindChange * random:NextNumber(0.67, 1.33)
		end

		value_8 = amount * (1 - Weather.strength())
		v_10 = Sounds.WindSpeed or 1
		Weather.keepLooping(capturedVar_u_1, Wind[amount_3], Sounds.WindVolume * value_8, Sounds.WindFade, "AmbientWind", v_10)

		if Sounds.WindUnder ~= 0 then
			Weather.keepLooping(capturedVar_u_2, Sounds.WindUnder, Sounds.WindUnderVolume * value_8, Sounds.WindUnderFade, "AmbientWindUnder", v_10)
		end
	end
end

local function fadeWorld(value_10: number) --[[ Line: 371 ]]
	--[[
	Upvalues:
		[1] = UIState
		[2] = amount_5
	--]]
	local value_11 = UIState.Playing and 1 or 0
	local value_12 = value_10 / 2
	local amount_6 = amount_5
	local value_13 = value_11 - amount_5
	local value_14 = -value_12
	amount_5 = amount_6 + math.clamp(value_13, value_14, value_12)
	UIState.setWorldShare(amount_5)
end

local function windScaleNow() --[[ Line: 379 ]]
	--[[
	Upvalues:
		[1] = param
	--]]
	return param
end
placeTable.windScaleNow = windScaleNow

local function ambienceScale() --[[ Line: 385 ]]
	--[[
	Upvalues:
		[1] = amount
	--]]
	return amount
end
placeTable.ambienceScale = ambienceScale

local function setWindScale(self_6: number, param_7: number?) --[[ Line: 390 ]]
	--[[
	Upvalues:
		[1] = param
		[2] = amount_2
	--]]
	param = self_6
	local param_8 = param_7 or 1.5
end
placeTable.setWindScale = setWindScale

local function whooshPitch(value_15: number) --[[ Line: 396 ]]
	--[[
	Upvalues:
		[1] = Sounds
	--]]
	local value_16 = Sounds.SwingPitch[1]
	local v_11 = (value_15 - Sounds.SwingSpeed) / (Sounds.SwingPitchTop - Sounds.SwingSpeed)
	local value_17 = math.clamp(v_11, 0, 1)
	return value_16 + (Sounds.SwingPitch[2] - value_16) * value_17
end

local function followWhooshes(value_18: number) --[[ Line: 403 ]]
	--[[
	Upvalues:
		[1] = entryState
		[2] = BodyAnimator
		[3] = Sounds
	--]]
	local flag_12 = os.clock()

	for index_6 = #entryState, 1, -1 do
		local Wander = entryState[index_6]
		local sound_8 = Wander.Sound

		if sound_8.Parent == nil or Wander.Until < flag_12 then
			table.remove(entryState, index_6)
		else
			local value_19 = BodyAnimator.bladeTurn(Wander.Model)
			local value_20 = Sounds.SwingPitch[1]
			local value_21 = (value_19 - Sounds.SwingSpeed) / (Sounds.SwingPitchTop - Sounds.SwingSpeed)
			local value_22 = math.clamp(value_21, 0, 1)
			value_21 = value_20 + (Sounds.SwingPitch[2] - value_20) * value_22
			local value_23 = value_21 - Wander.Pitch
			value_21 = -value_18 * Sounds.SwingPitchFollow
			Wander.Pitch = Wander.Pitch + value_23 * (1 - math.exp(value_21))
			sound_8.PlaybackSpeed = Wander.Pitch * Wander.Wander
		end
	end
end

local function start() --[[ Line: 418 ]]
	--[[
	Upvalues:
		[1] = RunService
		[2] = blowCalmWind
		[3] = fadeWorld
		[4] = Sounds
		[5] = ContentProvider
		[6] = BodyAnimator
		[7] = random
		[8] = placeTable
		[9] = entryState
		[10] = followWhooshes
		[11] = placeLoops
	--]]
	RunService.Heartbeat:Connect(blowCalmWind)
	RunService.Heartbeat:Connect(fadeWorld)
	task.spawn(function() --[[ Line: 422 ]]
		--[[
		Upvalues:
			[1] = Sounds
			[2] = ContentProvider
		--]]
		local v_12 = {}

		for index_7 in Sounds.SkipStart do
			local sound_9 = Instance.new("Sound")
			sound_9.SoundId = "rbxassetid://" .. index_7
			table.insert(v_12, sound_9)
		end

		ContentProvider:PreloadAsync(v_12)
	end)
	BodyAnimator.onSwing(function(param_9, param_10, value_24) --[[ Line: 431 ]]
		--[[
		Upvalues:
			[1] = Sounds
			[2] = random
			[3] = placeTable
			[4] = entryState
		--]]
		local v_13 = (value_24 - Sounds.SwingSpeed) / 8
		local value_25 = math.clamp(v_13, 0, 1)
		local flag_13 = Sounds.HeavySwingSpeed <= value_24
		local value_26 = random:NextNumber(0.97, 1.03)
		local value_27 = Sounds.SwingPitch[1]
		local value_28 = (value_24 - Sounds.SwingSpeed) / (Sounds.SwingPitchTop - Sounds.SwingSpeed)
		local value_29 = math.clamp(value_28, 0, 1)
		value_28 = value_27 + (Sounds.SwingPitch[2] - value_27) * value_29

		if flag_13 then
			local SwingHeavy = Sounds.SwingHeavy
		else
			local SwingLight = Sounds.SwingLight
		end

		local flag_14 = placeTable.play(flag_13, param_10, value_25 * 0.4 + 0.3, 0, value_28 * value_26, param_9)

		if flag_14 then
			local state_table = {
				["IsStudio"] = nil,
				["StudioSoundFail"] = nil,
				["GetAttribute"] = nil,
				["usable"] = nil,
				["NextInteger"] = nil,
				["Sound"] = flag_14,
				["Model"] = param_9,
				["Pitch"] = value_28,
				["Wander"] = value_26,
				["Until"] = os.clock() + 2
			}
			table.insert(entryState, state_table)
		end
	end)
	RunService.RenderStepped:Connect(followWhooshes)
	RunService.RenderStepped:Connect(placeLoops)
	BodyAnimator.onSheath(function(param_11, param_12, param_13, param_14) --[[ Line: 443 ]]
		--[[
		Upvalues:
			[1] = Sounds
			[2] = placeTable
		--]]
		local flag_15 = Sounds[param_12]

		if type(flag_15) == "table" then
			placeTable.play(flag_15, param_13, param_12 == "Draw" and 0.8 or 0.55, 0.05, param_14, param_11)
		end
	end)
end
placeTable.start = start

return placeTable
