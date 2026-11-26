-- [[ game.StarterPlayer.StarterPlayerScripts.Client.Weather ]]
-- Decompiled with x2125.xyz
local Lighting = game:GetService("Lighting")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local SoundService = game:GetService("SoundService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local ArenaLayout = require(Shared.ArenaLayout)
local WeatherPlan = require(Shared.WeatherPlan)
local Blood = require(script.Parent.Blood)
local Graphics = require(script.Parent.Graphics)
local Indoors = require(script.Parent.Indoors)
local UIState = require(script.Parent.UIState)
local Storm = ArenaLayout.Storm
local color = Color3.fromRGB(246, 248, 251)
local cFrame = CFrame.new(0, -500, 0)
local keepLoopingTable = {}
local collection = {}
local random = Random.new()
local param = false
local v_u_1 = nil
local frame = nil
local capturedVar_u_2 = {}
local capturedVar_u_3 = {}
local collectionTable = {}
local amount = 0
local Kind = nil
local WindSound = nil
local flag = 0
local param_2 = 0

local function voice(self: number, sound: number, param_3, param_4: string?, callback: ((...any) -> ...any)?) --[[ Line: 118 ]]
	--[[
	Upvalues:
		[1] = UIState
		[2] = SoundService
	--]]
	local sound_2 = Instance.new("Sound")
	sound_2.Name = param_4 or "StormWind"
	sound_2.SoundId = "rbxassetid://" .. self
	sound_2.Volume = 0
	sound_2.PlaybackSpeed = sound
	sound_2.SoundGroup = UIState.worldGroup()
	sound_2.Parent = SoundService

	if callback then
		callback(sound_2)
	end

	sound_2:Play()
	sound_2.Ended:Once(function() --[[ Line: 130 ]]
		--[[
		Upvalues:
			[1] = param_3
			[2] = sound_2
		--]]
		local flag_2 = table.find(param_3, sound_2)

		if flag_2 then
			table.remove(param_3, flag_2)
		end

		sound_2:Destroy()
	end)
	return sound_2
end
keepLoopingTable.voice = voice

local function envelope(self_2: userdata, value: number, value_2: number) --[[ Line: 107 ]]
	local TimePosition = self_2.TimePosition
	local TimeLength = self_2.TimeLength

	if value > 0 then
		local value_3 = TimePosition / value
		local amount_2 = math.clamp(value_3, 0, 1)
	else
		local amount_2 = 1
	end

	if TimeLength > 0 and value_2 > 0 then
		local value_3 = (TimeLength - TimePosition) / value_2
		local v_4 = math.clamp(value_3, 0, 1)
	else
		local amount_3 = 1
	end

	local value_3 = amount_2 * math.pi / 2
	local amount_2 = math.sin(value_3)
	value_3 = TimeLength * math.pi / 2
	return amount_2 * math.sin(value_3)
end
keepLoopingTable.envelope = envelope

local function keepLooping(selfTable, flag_3: number, value_4: number, value_5: number, param_5: string?, value_6: number?, param_6: ((...any) -> ...any)?) --[[ Line: 148 ]]
	--[[
	Upvalues:
		[1] = keepLoopingTable
		[2] = random
	--]]
	local TimeLength_2, value_7

	if value_4 > 0 and flag_3 ~= 0 then
		TimeLength_2 = selfTable[#selfTable]

		if TimeLength_2 == nil or TimeLength_2.TimeLength > 0 and TimeLength_2.TimePosition >= TimeLength_2.TimeLength - value_5 then
			value_7 = random:NextNumber(0.97, 1.03) * (value_6 or 1)
			table.insert(selfTable, keepLoopingTable.voice(flag_3, value_7, selfTable, param_5, param_6))
		end
	end

	for index, collection_2 in selfTable do
		TimeLength_2 = collection_2.TimeLength

		if value_5 > 0 then
			local value_8 = value_7 / value_5
			local amount_4 = math.clamp(value_8, 0, 1)
		else
			local amount_4 = 1
		end

		if TimeLength_2 > 0 and value_5 > 0 then
			local value_8 = (TimeLength_2 - value_7) / value_5
			local v_5 = math.clamp(value_8, 0, 1)
		else
			local amount_5 = 1
		end

		local value_8 = amount_4 * math.pi / 2
		local amount_4 = math.sin(value_8)
		value_8 = collection_2.TimePosition * math.pi / 2
		collection_2.Volume = value_4 * (amount_4 * math.sin(value_8))
	end

	if value_4 <= 0 then
		for index_2, collection_3 in selfTable do
			collection_3:Destroy()
		end

		table.clear(selfTable)
	end
end
keepLoopingTable.keepLooping = keepLooping

local function shade(value_9: number) --[[ Line: 168 ]]
	--[[
	Upvalues:
		[1] = v_u_1
		[2] = WindSound
		[3] = Storm
		[4] = UIState
	--]]
	if v_u_1 then
		local Grade

		if WindSound then
			Grade = WindSound.Grade
		else
			Grade = Storm.Grade
		end

		local StormGrade = v_u_1
		local flag_4

		if value_9 > 0 then
			flag_4 = not UIState.ImpactFrame
		else
			flag_4 = false
		end

		StormGrade.Enabled = flag_4
		v_u_1.Saturation = Grade.Saturation * value_9
		v_u_1.Brightness = Grade.Brightness * value_9
		v_u_1.Contrast = (Grade.Contrast or 0) * value_9
		v_u_1.TintColor = Color3.new(1, 1, 1):Lerp(Grade.Tint, value_9)
	end
end

local function newFlake(flag_5: boolean) --[[ Line: 179 ]]
	--[[
	Upvalues:
		[1] = color
		[2] = random
		[3] = cFrame
		[4] = Blood
		[5] = Storm
	--]]
	local Snowflake = Instance.new("Part")
	Snowflake.Name = "Snowflake"
	Snowflake.Anchored = true
	Snowflake.CanCollide = false
	Snowflake.CanQuery = false
	Snowflake.CanTouch = false
	Snowflake.CastShadow = false
	Snowflake.Material = Enum.Material.SmoothPlastic
	Snowflake.Color = color
	local v_6

	if flag_5 then
		v_6 = random:NextNumber(0.07, 0.13)
	else
		v_6 = random:NextNumber(0.16, 0.28)
	end

	Snowflake.Size = Vector3.new(1, 1, 1) * v_6
	Snowflake.CFrame = cFrame
	Snowflake.Parent = Blood.folder()

	if flag_5 then
		v_6 = Storm.NearSize
	else
		v_6 = Storm.FarSize
	end

	local state_table = {
		["math"] = nil,
		["insert"] = nil,
		["clear"] = nil,
		["keepLooping"] = nil,
		["Grade"] = nil,
		["ImpactFrame"] = nil,
		["Enabled"] = nil,
		["Saturation"] = true,
		["Part"] = Snowflake
	}
	local v_7 = random:NextNumber(-v_6, v_6)
	local v_8 = random:NextNumber(-v_6 * 0.4, v_6 * 0.8)
	local random_2 = random
	local v_9 = -v_6
	state_table.Offset = Vector3.new(v_7, v_8, random_2:NextNumber(v_9, v_6))
	state_table.Speed = random:NextNumber(0.75, 1.25)
	state_table.Phase = random:NextNumber(0, (math.pi * 2))
	v_9 = random:NextNumber(-6, 6)
	random_2 = random:NextNumber(-6, 6)
	state_table.Spin = Vector3.new(v_9, random_2, random:NextNumber(-6, 6))
	state_table.Angle = CFrame.Angles(random:NextNumber(0, 6), random:NextNumber(0, 6), 0)
	state_table.Near = flag_5
	return state_table
end

local function wrap(value_10: number, value_11: number) --[[ Line: 207 ]]
	return (value_10 + value_11) % (value_11 * 2) - value_11
end

local function gustAt(value_12: number, value_13: number) --[[ Line: 213 ]]
	--[[
	Upvalues:
		[1] = StormGust
	--]]
	local value_14 = (math.pi * 2) / StormGust.GustTime
	local value_15 = value_12 * value_14
	local value_16 = math.sin(value_15) * 0.65
	value_15 = value_12 * value_14 * 2.3 + 1.7
	value_14 = value_16 + math.sin(value_15) * 0.35
	value_16 = 1 + (StormGust.Gust + (StormGust.StormGust - StormGust.Gust) * value_13) * value_14
	return math.max(value_16, 0.15)
end

local function windAt(value_17: number, value_18: vector, value_19: number, value_20: number) --[[ Line: 222 ]]
	--[[
	Upvalues:
		[1] = StormGust
	--]]
	return StormGust.Breeze:Lerp(value_18 * value_19, value_17) * value_20
end

local Breeze = ArenaLayout.Wind.Breeze
local amount_6 = 1
local value_21 = Vector3.new(0, 0, 0)

local function gust() --[[ Line: 233 ]]
	--[[
	Upvalues:
		[1] = amount_6
	--]]
	return amount_6
end
keepLoopingTable.gust = gust

local function wind() --[[ Line: 239 ]]
	--[[
	Upvalues:
		[1] = Breeze
	--]]
	return Breeze
end
keepLoopingTable.wind = wind

local flagTable = {}
local capturedVar_u_10 = {}
local cframe = Vector3.new(0, 0, 0)

local function blow(value_22: number, value_23: number) --[[ Line: 247 ]]
	--[[
	Upvalues:
		[1] = Indoors
		[2] = Storm
		[3] = cframe
		[4] = collection
		[5] = Breeze
		[6] = flagTable
		[7] = capturedVar_u_10
		[8] = Graphics
		[9] = cFrame
	--]]
	local cframe_2 = workspace.CurrentCamera.CFrame
	local position = Indoors.viewRoom()

	if position then
		local vector3 = Vector3.new(cframe_2.LookVector.X, 0, cframe_2.LookVector.Z)
		local Unit = vector3.Magnitude <= 0.01 and Vector3.new(0, 0, 1) or vector3.Unit
		local v_11 = Unit * (Indoors.exit(position, v_1, Unit) + Storm.FarSize)
	else
		cframe_2 = Vector3.new(0, 0, 0)
	end

	local v_12 = cframe_2.Position + cframe_2
	position = cframe_2 - cframe
	cframe = cframe_2

	if position.Magnitude > 0.0001 then
		for index_3, collection_4 in collection do
			if collection_4.Near then
				continue
			end

			local X = collection_4.Offset - position
			local FarSize = Storm.FarSize
			local Breeze_2 = (X.X + FarSize) % (FarSize * 2) - FarSize
			local FarSize_2 = Storm.FarSize
			local value_24 = (X.Z + FarSize_2) % (FarSize_2 * 2) - FarSize_2
			collection_4.Offset = Vector3.new(Breeze_2, X.Y, value_24)
		end
	end

	local value_24 = os.clock()
	local Breeze_2 = Breeze
	local value_25 = Breeze_2 - Vector3.new(0, Storm.FallSpeed, 0)
	table.clear(flagTable)
	table.clear(capturedVar_u_10)
	Breeze_2 = Graphics.get("Snow")
	local flag_6 = Storm.Flakes * value_22 * Breeze_2 + 0.5
	local flag_7 = math.floor(flag_6)
	flag_6 = Storm.FarFlakes * value_22 * Breeze_2 + 0.5
	Breeze_2 = math.floor(flag_6)
	flag_6 = Indoors.anyNear()
	local amount_7 = 0
	local amount_8 = 0

	for index_4, collection_5 in collection do
		local flag_8

		if collection_5.Near then
			amount_7 = amount_7 + 1

			if amount_7 <= flag_7 then
				flag_8 = true
			else
				flag_8 = false
			end
		else
			amount_8 = amount_8 + 1

			if amount_8 <= Breeze_2 then
				flag_8 = true
			else
				flag_8 = false
			end
		end

		local _, value_27

		if flag_8 then
			flag_8 = flagTable
			table.insert(flag_8, collection_5.Part)
			local value_26 = value_24 * 2.3 + collection_5.Phase
			flag_8 = math.sin(value_26)
			value_26 = value_24 * 3.1 + collection_5.Phase * 2
			value_27 = math.sin(value_26) * 0.5
			value_26 = value_24 * 1.9 + collection_5.Phase
			local X_2 = math.cos(value_26)
			local value_28 = Vector3.new(flag_8, value_27, X_2) * 3
			X_2 = collection_5.Offset + (value_25 * collection_5.Speed + value_28) * value_23

			if collection_5.Near then
				local NearSize = Storm.NearSize
			else
				local FarSize_3 = Storm.FarSize
			end

			value_27 = (X_2.X + value_28) % (value_28 * 2) - value_28
			local Y = (X_2.Z + value_28) % (value_28 * 2) - value_28
			local vector3_2 = Vector3.new(value_27, X_2.Y, Y)

			if vector3_2.Y < -value_28 * 0.4 or v_1.Y + vector3_2.Y < 0 then
				local X_3 = vector3_2.X
				value_27 = value_28 * 0.8
				local Z = vector3_2.Z
				vector3_2 = Vector3.new(X_3, value_27, Z)
			end

			collection_5.Offset = vector3_2
			collection_5.Angle = collection_5.Angle * CFrame.Angles(collection_5.Spin.X * value_23, collection_5.Spin.Y * value_23, collection_5.Spin.Z * value_23)

			if collection_5.Near then
				Y = v_1
			else
				Y = v_12
			end

			if flag_6 and Indoors.sheltered(Y + vector3_2, collection_5.Part.Size.X / 2) then
				if collection_5.Parked then
					flagTable[#flagTable] = nil
				else
					collection_5.Parked = true
					table.insert(capturedVar_u_10, cFrame)
				end
			else
				collection_5.Parked = false
				value_28 = CFrame.new(Y + vector3_2) * collection_5.Angle
				table.insert(capturedVar_u_10, value_28)
			end
		elseif not collection_5.Parked then
			collection_5.Parked = true
			table.insert(flagTable, collection_5.Part)
			table.insert(capturedVar_u_10, cFrame)
		end
	end

	if #flagTable > 0 then
		workspace:BulkMoveTo(flagTable, capturedVar_u_10, Enum.BulkMoveMode.FireCFrameChanged)
	end
end

local function calm(self_3: boolean) --[[ Line: 335 ]]
	--[[
	Upvalues:
		[1] = param
	--]]
	param = self_3
end
keepLoopingTable.calm = calm

local function isCalm() --[[ Line: 340 ]]
	--[[
	Upvalues:
		[1] = param
	--]]
	return param
end
keepLoopingTable.isCalm = isCalm

local function strength() --[[ Line: 345 ]]
	--[[
	Upvalues:
		[1] = flag
	--]]
	return flag
end
keepLoopingTable.strength = strength

local function plan() --[[ Line: 352 ]]
	--[[
	Upvalues:
		[1] = Kind
	--]]
	return Kind
end
keepLoopingTable.plan = plan

local function kind() --[[ Line: 356 ]]
	--[[
	Upvalues:
		[1] = Kind
	--]]
	if Kind then
		return Kind.Kind
	else
		return nil
	end
end
keepLoopingTable.kind = kind

local function spec() --[[ Line: 360 ]]
	--[[
	Upvalues:
		[1] = WindSound
	--]]
	return WindSound
end
keepLoopingTable.spec = spec

local function setFlash(self_4: number) --[[ Line: 366 ]]
	--[[
	Upvalues:
		[1] = param_2
	--]]
	param_2 = self_4
end
keepLoopingTable.setFlash = setFlash

local function flash() --[[ Line: 370 ]]
	--[[
	Upvalues:
		[1] = param_2
	--]]
	return param_2
end
keepLoopingTable.flash = flash

local function update(param_7: number) --[[ Line: 374 ]]
	--[[
	Upvalues:
		[1] = param
		[2] = WeatherPlan
		[3] = Kind
		[4] = flag
		[5] = WindSound
		[6] = amount_6
		[7] = StormGust
		[8] = Breeze
		[9] = value_21
		[10] = shade
		[11] = frame
		[12] = Indoors
		[13] = Storm
		[14] = keepLoopingTable
		[15] = capturedVar_u_2
		[16] = capturedVar_u_3
		[17] = amount
		[18] = random
		[19] = collectionTable
		[20] = flagTable
		[21] = blow
	--]]
	local TimeLength_3 = workspace:GetServerTimeNow()
	local Kind_2

	if param then
		Kind_2 = nil
	else
		Kind_2 = WeatherPlan.current(TimeLength_3)
	end

	local value_29 = not Kind_2 and 0 or WeatherPlan.strength(Kind_2, TimeLength_3)

	if value_29 <= 0 then
		Kind_2 = nil
	end

	Kind = Kind_2
	flag = value_29

	if Kind_2 then
		local value_30 = WeatherPlan.spec(Kind_2.Kind)
	else
		local value_30 = nil
	end

	WindSound = value_30
	local value_30 = (math.pi * 2) / StormGust.GustTime
	local v_13 = TimeLength_3 * value_30
	local value_31 = math.sin(v_13) * 0.65
	v_13 = TimeLength_3 * value_30 * 2.3 + 1.7
	value_30 = value_31 + math.sin(v_13) * 0.35
	value_31 = 1 + (StormGust.Gust + (StormGust.StormGust - StormGust.Gust) * value_29) * value_30
	amount_6 = math.max(value_31, 0.15)
	local v_14 = not Kind_2 and Vector3.new(1, 0, 0) or Kind_2.Wind
	local v_15 = not WindSound and 0 or WindSound.WindSpeed
	v_13 = amount_6
	local value_32 = StormGust.Breeze:Lerp(v_14 * v_15, value_29) * v_13

	if (value_32 - value_21).Magnitude > 0.1 then
		value_21 = value_32
		workspace.GlobalWind = value_32
	end

	shade(value_29)

	if frame then
		local value_33 = 1 - Indoors.share()
		frame.BackgroundTransparency = 1 - (not WindSound and 0 or WindSound.Whiteout) * value_29 * value_33
		v_13 = frame

		if value_29 > 0 then
			v_15 = value_33 > 0
		else
			v_15 = false
		end

		v_13.Visible = v_15
	end

	if WindSound and WindSound.WindSound then
		v_13 = WindSound
	else
		v_13 = Storm
	end

	v_15 = not WindSound and 0 or (WindSound.Howl or 1) * value_29 * (1 - 0.6 * Indoors.share())
	keepLoopingTable.keepLooping(capturedVar_u_2, v_13.WindSound, v_13.WindVolume * v_15, v_13.WindFade)
	keepLoopingTable.keepLooping(capturedVar_u_3, v_13.BedSound or 0, (v_13.BedVolume or 0) * v_15, v_13.BedFade or 1, "StormBed")
	v_14 = v_13.GustSounds or { v_13.GustSound }
	local value_36, value_34, value_35

	if v_15 >= 0.4 and (#v_14 > 0 and v_14[1] ~= 0) then
		TimeLength_3 = os.clock()

		if amount == 0 then
			amount = TimeLength_3 + random:NextNumber(v_13.GustEvery[1], v_13.GustEvery[2]) * 0.5
		elseif amount <= TimeLength_3 then
			amount = TimeLength_3 + random:NextNumber(v_13.GustEvery[1], v_13.GustEvery[2])
			value_34 = v_14[random:NextInteger(1, #v_14)]
			local v_16 = random:NextNumber(0.9, 1.1)
			table.insert(collectionTable, keepLoopingTable.voice(value_34, v_16, collectionTable))
		end
	else
		amount = 0
	end

	for index_5, collection_6 in collectionTable do
		value_35 = v_13.GustVolume * v_15
		value_34 = v_13.GustFade[1]
		value_36 = v_13.GustFade[2]
		local TimePosition_2 = collection_6.TimePosition
		TimeLength_3 = collection_6.TimeLength

		if value_34 > 0 then
			local value_37 = TimePosition_2 / value_34
			local v_17 = math.clamp(value_37, 0, 1)
		else
			local amount_9 = 1
		end

		if TimeLength_3 > 0 and value_36 > 0 then
			local value_37 = (TimeLength_3 - TimePosition_2) / value_36
			local v_18 = math.clamp(value_37, 0, 1)
		else
			local amount_10 = 1
		end

		local value_37 = value_34 * math.pi / 2
		local value_38 = math.sin(value_37)
		value_37 = value_36 * math.pi / 2
		collection_6.Volume = value_35 * (value_38 * math.sin(value_37))
	end

	if v_15 <= 0 then
		for index_6, collection_7 in collectionTable do
			collection_7:Destroy()
		end

		table.clear(collectionTable)
	end

	v_15 = (not Kind_2 or Kind_2.Kind ~= "Storm") and 0 or value_29

	if v_15 > 0 or #flagTable > 0 then
		blow(v_15, param_7)

		if v_15 <= 0 then
			table.clear(flagTable)
		end
	end
end

local function start() --[[ Line: 436 ]]
	--[[
	Upvalues:
		[1] = Indoors
		[2] = Storm
		[3] = collection
		[4] = newFlake
		[5] = v_u_1
		[6] = Lighting
		[7] = Players
		[8] = frame
		[9] = RunService
		[10] = update
		[11] = ReplicatedStorage
		[12] = WeatherPlan
		[13] = flag
		[14] = Breeze
		[15] = param
	--]]
	Indoors.start()
	local amount_11 = 10

	local function v_19() --[[ Line: 439 ]]
		--[[
		Upvalues:
			[1] = amount_11
		--]]
		local Value = UserSettings():GetService("UserGameSettings").SavedQualityLevel.Value
	end

	pcall(v_19)
	local value_39 = amount_11 > 0 and amount_11 <= 3 and 0.4 or 1
	local v_20 = Storm.Flakes * value_39

	for index_7 = 1, math.floor(v_20) do
		local v_21 = newFlake(true)
		table.insert(collection, v_21)
	end

	local v_22 = Storm.FarFlakes * value_39

	for index_8 = 1, math.floor(v_22) do
		local v_23 = newFlake(false)
		table.insert(collection, v_23)
	end

	v_u_1 = Instance.new("ColorCorrectionEffect")
	v_u_1.Name = "StormGrade"
	v_u_1.Enabled = false
	v_u_1.Parent = Lighting
	local Storm_2 = Instance.new("ScreenGui")
	Storm_2.Name = "Storm"
	Storm_2.IgnoreGuiInset = true
	Storm_2.ScreenInsets = Enum.ScreenInsets.None
	Storm_2.ClipToDeviceSafeArea = false
	Storm_2.ResetOnSpawn = false
	Storm_2.DisplayOrder = -2
	local frame_2 = Instance.new("Frame")
	frame_2.Size = UDim2.fromScale(1, 1)
	frame_2.BackgroundColor3 = Color3.fromRGB(222, 228, 236)
	frame_2.BackgroundTransparency = 1
	frame_2.BorderSizePixel = 0
	frame_2.Visible = false
	frame_2.Parent = Storm_2
	Storm_2.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
	frame = frame_2
	RunService.RenderStepped:Connect(update)

	if RunService:IsStudio() then
		local StudioWeatherInput = Instance.new("BindableFunction")
		StudioWeatherInput.Name = "StudioWeatherInput"

		local function getStateTable(self_5: string, param_8: number?) --[[ Line: 479 ]]
			--[[
			Upvalues:
				[1] = ReplicatedStorage
				[2] = WeatherPlan
				[3] = flag
				[4] = Breeze
				[5] = param
			--]]
			local v_24

			if self_5 == "State" then
				v_24 = nil
			else
				local StudioWeather = ReplicatedStorage:FindFirstChild("StudioWeather")
				v_24 = not StudioWeather and "No StudioWeather remote (Server/Modules/Weather makes it in Studio)." or StudioWeather:InvokeServer(self_5, param_8)
			end

			local StudioWeather = workspace:GetServerTimeNow()
			local Forced = WeatherPlan.current(StudioWeather)
			local stateTableState = {
				["remove"] = nil,
				["Destroy"] = nil,
				["Instance"] = nil,
				["new"] = nil,
				["Sound"] = nil,
				["StormWind"] = nil,
				["Name"] = nil,
				["rbxassetid://"] = nil
			}

			if Forced then
				local Kind_3 = Forced.Kind
			else
				local Kind_3 = nil
			end

			stateTableState.Kind = Kind_3
			stateTableState.Strength = flag

			if Forced == nil then
				local Kind_3 = false
			else
				local Kind_3 = Forced.Forced == true
			end

			stateTableState.Forced = Kind_3
			local Kind_3 = Breeze.Magnitude * 10 + 0.5
			stateTableState.Wind = math.floor(Kind_3) / 10
			stateTableState.BloodMoon = WeatherPlan.bloodMoonAt(StudioWeather) ~= nil
			stateTableState.Eclipse = WeatherPlan.eclipseAt(StudioWeather) ~= nil
			stateTableState.Calm = param
			stateTableState.Message = v_24
			return stateTableState
		end
		StudioWeatherInput.OnInvoke = getStateTable

		StudioWeatherInput.Parent = ReplicatedStorage
	end
end
keepLoopingTable.start = start

return keepLoopingTable
