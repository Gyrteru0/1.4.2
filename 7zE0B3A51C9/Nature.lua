-- [[ game.StarterPlayer.StarterPlayerScripts.Client.Nature ]]
-- Decompiled with x2125.xyz
local Lighting = game:GetService("Lighting")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local SwordConfig = require(Shared.SwordConfig)
local ArenaLayout = require(Shared.ArenaLayout)
local Sounds = require(script.Parent.Sounds)
local UIState = require(script.Parent.UIState)
local Weather = require(script.Parent.Weather)
local Nature = SwordConfig.Sounds.Nature
local v_1 = {}
local random = Random.new()
local capturedVar_u_2 = {}
local capturedVar_u_3 = {}
local capturedVar_u_4 = {}
local entry = {}
local flag = false
local amount = 0
local value = os.clock()

local function templeShare(value_2: number) --[[ Line: 64 ]]
	--[[
	Upvalues:
		[1] = Nature
		[2] = ArenaLayout
		[3] = amount
	--]]
	local Temple = Nature.Temple

	if Temple == nil then
		return 0
	end

	local v_5 = workspace.CurrentCamera.CFrame.Position
	local amount_2 = 0

	for index = 0, 3 do
		if not ArenaLayout.inTemple(v_5.X, v_5.Z, Temple.Margin * index / 3) then
			continue
		end

		amount_2 = 1 - index / 4
		break
	end

	v_5 = amount
	local value_3 = amount_2 - amount
	amount_2 = value_2 / Temple.Ease
	amount = v_5 + value_3 * math.min(1, amount_2)
	return amount
end

local function smooth(param: number) --[[ Line: 81 ]]
	local value_4 = math.clamp(param, 0, 1)
	return value_4 * value_4 * (3 - value_4 * 2)
end

local function dayShare(value_5: number) --[[ Line: 88 ]]
	--[[
	Upvalues:
		[1] = Nature
	--]]
	local Fade = Nature.Fade
	local value_6 = (value_5 - (Nature.DayFrom - Fade)) / Fade
	local value_7 = math.clamp(value_6, 0, 1)
	value_6 = value_7 * value_7 * (3 - value_7 * 2)
	value_7 = (Nature.DayUntil + Fade - value_5) / Fade
	local value_8 = math.clamp(value_7, 0, 1)
	return value_6 * (value_8 * value_8 * (3 - value_8 * 2))
end

local function call(param_2: number, param_3: vector, sound: number, value_9: number) --[[ Line: 94 ]]
	--[[
	Upvalues:
		[1] = Sounds
		[2] = random
		[3] = Nature
		[4] = UIState
	--]]
	local NatureCall = Instance.new("Attachment")
	NatureCall.Name = "NatureCall"
	NatureCall.WorldPosition = Sounds.place(param_3)
	NatureCall.Parent = workspace.Terrain
	local sound_2 = Instance.new("Sound")
	sound_2.SoundId = "rbxassetid://" .. param_2
	sound_2.Volume = sound
	sound_2.PlaybackSpeed = 1 + random:NextNumber(-Nature.Pitch, Nature.Pitch)
	sound_2.RollOffMode = Enum.RollOffMode.InverseTapered
	sound_2.RollOffMinDistance = value_9
	sound_2.RollOffMaxDistance = value_9 * 8
	sound_2.SoundGroup = UIState.worldGroup()
	sound_2.Parent = NatureCall
	sound_2:Play()
	sound_2.Ended:Once(function() --[[ Line: 109 ]]
		--[[
		Upvalues:
			[1] = NatureCall
		--]]
		NatureCall:Destroy()
	end)
	task.delay(60, function() --[[ Line: 112 ]]
		--[[
		Upvalues:
			[1] = NatureCall
		--]]
		if NatureCall.Parent then
			NatureCall:Destroy()
		end
	end)
end

local function spotNear(entityState, entityStateTable) --[[ Line: 121 ]]
	--[[
	Upvalues:
		[1] = random
	--]]
	local position = workspace.CurrentCamera.CFrame.Position
	local value_10 = random:NextNumber(0, (math.pi * 2))
	local value_11 = random:NextNumber(entityState[1], entityState[2])
	local v_6 = position.X + math.cos(value_10) * value_11
	local v_7 = random:NextNumber(entityStateTable[1], entityStateTable[2])
	local v_8 = position.Z + math.sin(value_10) * value_11
	return Vector3.new(v_6, v_7, v_8)
end

local function pick(entityStateState) --[[ Line: 128 ]]
	--[[
	Upvalues:
		[1] = random
	--]]
	return entityStateState[random:NextInteger(1, #entityStateState)]
end

local function update() --[[ Line: 132 ]]
	--[[
	Upvalues:
		[1] = Lighting
		[2] = Weather
		[3] = Sounds
		[4] = Nature
		[5] = templeShare
		[6] = value
		[7] = capturedVar_u_2
		[8] = capturedVar_u_3
		[9] = capturedVar_u_4
		[10] = entry
		[11] = random
		[12] = call
		[13] = spotNear
		[14] = flag
	--]]
	local ClockTime = Lighting.ClockTime
	local value_12 = 1 - Weather.strength()
	local value_13 = value_12 * Sounds.ambienceScale()
	local Fade_2 = Nature.Fade
	local value_14 = (ClockTime - (Nature.DayFrom - Fade_2)) / Fade_2
	local value_15 = math.clamp(value_14, 0, 1)
	value_14 = value_15 * value_15 * (3 - value_15 * 2)
	value_15 = (Nature.DayUntil + Fade_2 - ClockTime) / Fade_2
	local value_16 = math.clamp(value_15, 0, 1)
	value_15 = value_14 * (value_16 * value_16 * (3 - value_16 * 2)) * value_13
	value_14 = os.clock()
	value_16 = templeShare(value_14 - value)
	value = value_14
	local v_9 = Nature.Temple
	local value_17 = not v_9 and 1 or 1 - (1 - v_9.Quiet) * value_16
	local flag_2 = not v_9 and 1 or 1 - (1 - v_9.Fewer) * value_16
	Weather.keepLooping(capturedVar_u_2, Nature.Bed, Nature.BedVolume * value_15 * value_17, Nature.BedFade, "NatureBed")
	Weather.keepLooping(capturedVar_u_3, Nature.Noise, Nature.NoiseVolume * value_13, Nature.NoiseFade, "NatureNoise")
	local Fade_3 = Nature.Fade
	local value_18 = (ClockTime - (Nature.DayFrom - Fade_3)) / Fade_3
	local value_19 = math.clamp(value_18, 0, 1)
	value_18 = value_19 * value_19 * (3 - value_19 * 2)
	value_19 = (Nature.DayUntil + Fade_3 - ClockTime) / Fade_3
	local value_20 = math.clamp(value_19, 0, 1)
	Weather.keepLooping(capturedVar_u_4, Nature.Night, Nature.NightVolume * (1 - value_18 * (value_20 * value_20 * (3 - value_20 * 2))) * value_13, Nature.NightFade, "NatureNight")
	value_18 = os.clock()

	for index_2, entry_2 in { "Calls", "Kites", "Crows" } do
		local Distance = Nature[entry_2]
		local flag_3 = entry[entry_2]

		if flag_3 == nil then
			entry[entry_2] = value_18 + random:NextNumber(Distance.Every[1], Distance.Every[2]) * 0.5
		elseif flag_3 <= value_18 then
			entry[entry_2] = value_18 + random:NextNumber(Distance.Every[1], Distance.Every[2])
			local value_21 = entry_2 == "Calls"

			if value_15 > 0.05 and (#Distance.Ids > 0 and (not value_21 or random:NextNumber() < flag_2)) then
				v_9 = Distance.Ids
				call(v_9[random:NextInteger(1, #v_9)], spotNear(Distance.Distance, Distance.Height), Distance.Volume * value_15 * (not value_21 and 1 or value_17), Distance.Hear)
			end
		end
	end

	if Nature.DuskFrom <= ClockTime then
		local v_10 = ClockTime <= Nature.DuskUntil
	else
		local flag_4 = false
	end

	if value_18 then
		if not flag and Nature.Dusk ~= 0 then
			flag = true
			value_18 = value_12 * Sounds.ambienceScale()

			if value_18 > 0.05 then
				call(Nature.Dusk, spotNear(Nature.DuskDistance, Nature.DuskHeight), Nature.DuskVolume * value_18, Nature.DuskHear)
			end
		end
	else
		flag = false
	end
end

local function start() --[[ Line: 174 ]]
	--[[
	Upvalues:
		[1] = RunService
		[2] = update
	--]]
	RunService.Heartbeat:Connect(update)
end
v_1.start = start

return v_1
