-- [[ game.StarterPlayer.StarterPlayerScripts.Client.Thunder ]]
-- Decompiled with x2125.xyz
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local ArenaLayout = require(Shared.ArenaLayout)
local WeatherPlan = require(Shared.WeatherPlan)
local Blood = require(script.Parent.Blood)
local Sounds = require(script.Parent.Sounds)
local UIState = require(script.Parent.UIState)
local Weather = require(script.Parent.Weather)
local Thunder = ArenaLayout.Thunder
local cFrame = CFrame.new(0, -500, 0)
local v_1 = {}
local capturedVar_u_2 = {}
local entry = {}
local gui = nil
local entryTable = {}
local entryState = {}
local value = nil
local amount = (-1 / 0)
local amount_2 = 0

local function segment(value_2: vector, value_3: vector, value_4: number, value_5: number, param) --[[ Line: 73 ]]
	--[[
	Upvalues:
		[1] = capturedVar_u_2
		[2] = Thunder
	--]]
	for index = 1, 2 do
		local part = table.remove(capturedVar_u_2)

		if part == nil then
			return
		end

		local flag = index == 1
		local param_2

		if flag then
			param_2 = value_4
		else
			param_2 = value_4 * Thunder.GlowWidth
		end

		local param_3

		if flag then
			param_3 = value_5
		else
			param_3 = Thunder.GlowClear + (1 - Thunder.GlowClear) * value_5
		end

		local v_3 = (value_3 - value_2).Magnitude + value_4 * 0.5
		part.Size = Vector3.new(param_2, param_2, v_3)
		part.CFrame = CFrame.lookAt((value_2 + value_3) / 2, value_3)

		if flag then
			local BoltColor = Thunder.BoltColor
		else
			local GlowColor = Thunder.GlowColor
		end

		part.Color = flag
		part.Transparency = param_3
		table.insert(param, {
			["Unit"] = nil,
			["NextNumber"] = nil,
			["Part"] = part,
			["Clear"] = param_3
		})
	end
end

local function zigzag(value_6: userdata, param_4: vector, param_5: vector, param_6: number) --[[ Line: 93 ]]
	--[[
	Upvalues:
		[1] = Thunder
	--]]
	local entryData = { param_4, param_5 }

	for index_2 = 1, param_6 do
		local v_4 = { entryData[1] }

		for index_3 = 1, #entryData - 1 do
			local value_7 = entryData[index_3]
			local value_8 = entryData[index_3 + 1]
			local position = value_8 - value_7
			local Unit = position:Cross(Vector3.new(0, 1, 0))

			if Unit.Magnitude < 0.01 then
				Unit = position:Cross(Vector3.new(1, 0, 0))
			end

			local Unit_2 = Unit.Unit
			Unit = position:Cross(Unit_2).Unit
			local value_9 = value_6:NextNumber(0, (math.pi * 2))
			local value_10 = (Unit_2 * math.cos(value_9) + Unit * math.sin(value_9)) * value_6:NextNumber(-1, 1) * position.Magnitude * Thunder.Jag
			value_9 = (value_7 + value_8) / 2 + value_10
			table.insert(v_4, value_9)
			table.insert(v_4, value_8)
		end

		entryData = v_4
	end

	return entryData
end

local function draw(entityState, param_7: number, param_8: number, param_9) --[[ Line: 116 ]]
	--[[
	Upvalues:
		[1] = segment
	--]]
	for index_4 = 1, #entityState - 1 do
		segment(entityState[index_4], entityState[index_4 + 1], param_7, param_8, param_9)
	end
end

local function loudness(PlaybackLoudness: userdata) --[[ Line: 123 ]]
	return PlaybackLoudness.PlaybackLoudness / math.max(PlaybackLoudness.Volume, 0.05)
end

local function fire(delta, value_11: number, value_12: number, param_10: number?) --[[ Line: 128 ]]
	--[[
	Upvalues:
		[1] = Thunder
		[2] = zigzag
		[3] = draw
		[4] = gui
		[5] = entry
		[6] = UIState
		[7] = amount
		[8] = amount_2
	--]]
	local camera = workspace.CurrentCamera

	if camera ~= nil then
		local v_5 = camera.CFrame.Position
		local v_6 = delta.Position.X - v_5.X
		local v_7 = delta.Position.Z - v_5.Z
		v_5 = Vector3.new(v_6, 0, v_7).Magnitude
		local random = Random.new(delta.Seed)
		local value_13 = random:NextNumber(-60, 60)
		local v_8 = delta.Position + Vector3.new(value_13, Thunder.CloudBase, random:NextNumber(-60, 60))
		local config = {
			["Clear"] = nil,
			["insert"] = nil,
			["segment"] = nil,
			["Cross"] = 0,
			["Pieces"] = {},
			["Born"] = os.clock(),
			["Hold"] = param_10
		}
		value_13 = Thunder.BoltWidth * (1 + v_5 / 400)
		local entry_2 = zigzag(random, v_8, delta.Position, Thunder.Depth)
		draw(entry_2, value_13, 0, config.Pieces)

		for index_5 = 1, random:NextInteger(Thunder.Branches[1], Thunder.Branches[2]) do
			local value_14 = #entry_2 - 8
			local value_15 = entry_2[random:NextInteger(4, (math.max(value_14, 4)))]
			value_14 = random:NextNumber(-1, 1)
			local value_16 = -random:NextNumber(0.5, 1.3)
			local entry_3 = zigzag(random, value_15, value_15 + Vector3.new(value_14, value_16, random:NextNumber(-1, 1)).Unit * random:NextNumber(Thunder.BranchLength[1], Thunder.BranchLength[2]), 3)
			draw(entry_3, value_13 * 0.55, 0.2, config.Pieces)

			if random:NextNumber() >= 0.6 then
				continue
			end

			local value_17 = entry_3[random:NextInteger(2, #entry_3 - 2)]
			entry_3 = random:NextNumber(-1, 1)
			local value_18 = -random:NextNumber(0.4, 1.2)
			draw(zigzag(random, value_17, value_17 + Vector3.new(entry_3, value_18, random:NextNumber(-1, 1)).Unit * random:NextNumber(20, 60), 2), value_13 * 0.35, 0.4, config.Pieces)
		end

		if gui and v_5 <= Thunder.LightWithin then
			gui.Parent.Position = delta.Position + Vector3.new(0, 12, 0)
			config.Light = Thunder.LightBrightness
		end

		table.insert(entry, config)

		if not UIState.ImpactFrame then
			amount = os.clock()
			amount_2 = Thunder.Flash * value_11 * (value_12 * 0.7 + 0.3)
		end
	end
end

local function strike(delta_2, value_19: number, param_11: number?) --[[ Line: 167 ]]
	--[[
	Upvalues:
		[1] = Thunder
		[2] = Sounds
		[3] = UIState
		[4] = entryTable
	--]]
	local camera_2 = workspace.CurrentCamera

	if camera_2 ~= nil then
		local position_2 = camera_2.CFrame.Position
		local value_20 = delta_2.Position.X - position_2.X
		local value_21 = delta_2.Position.Z - position_2.Z
		local v_9 = 1 - (Vector3.new(value_20, 0, value_21).Magnitude - Thunder.Near) / (Thunder.Far - Thunder.Near)
		value_21 = math.clamp(v_9, 0, 1)
		local random_2 = Random.new(delta_2.Seed + 1)
		local v_10 = Thunder.Sounds[random_2:NextInteger(1, #Thunder.Sounds)]
		local v_11 = Thunder.Volume * value_19 * (Thunder.FarVolume + (1 - Thunder.FarVolume) * value_21)
		local v_12 = Thunder.FarSpeed + (1 - Thunder.FarSpeed) * value_21
		local flag_2 = Sounds.flat(v_10, v_11, 0.03, v_12)

		if flag_2 then
			flag_2.SoundGroup = UIState.worldGroup()
		end

		local state_table = {
			["Volume"] = nil,
			["max"] = nil,
			["loudness"] = nil,
			["workspace"] = nil,
			["GlowColor"] = nil,
			["CurrentCamera"] = nil,
			["Item"] = delta_2,
			["Strength"] = value_19,
			["Hold"] = param_11,
			["Sound"] = flag_2,
			["Near"] = value_21,
			["Started"] = os.clock()
		}
		table.insert(entryTable, state_table)
	end
end

local function flashAt(value_22: number) --[[ Line: 187 ]]
	--[[
	Upvalues:
		[1] = Thunder
		[2] = amount_2
	--]]
	local FlashTime = Thunder.FlashTime

	if FlashTime <= value_22 then
		return 0
	end

	local value_23 = 1 - value_22 / (FlashTime * 0.3)
	local value_24 = math.max(0, value_23)

	if FlashTime * 0.35 < value_22 then
		value_23 = 1 - (value_22 - FlashTime * 0.35) / (FlashTime * 0.65)
		local v_13 = math.max(0, value_23) * Thunder.FlashFlicker
	else
		local amount_3 = 0
	end

	return amount_2 * math.max(value_24, FlashTime)
end

local function update() --[[ Line: 197 ]]
	--[[
	Upvalues:
		[1] = Weather
		[2] = value
		[3] = WeatherPlan
		[4] = strike
		[5] = entryTable
		[6] = Thunder
		[7] = fire
		[8] = entryState
		[9] = entry
		[10] = cFrame
		[11] = capturedVar_u_2
		[12] = gui
		[13] = UIState
		[14] = amount
		[15] = amount_2
	--]]
	local FlashTime_2 = workspace:GetServerTimeNow()
	local sound = Weather.plan()
	local Strength

	if sound and sound.Kind == "Thunder" then
		Strength = Weather.strength()

		if value and FlashTime_2 - value < 1 then
			for index_6, At in WeatherPlan.strikes(sound) do
				if value >= At.At or At.At > FlashTime_2 then
					continue
				end

				strike(At, Strength)
			end
		end
	end

	value = FlashTime_2
	FlashTime_2 = os.clock()
	local Peak

	for index_7 = #entryTable, 1, -1 do
		Strength = entryTable[index_7]
		sound = Strength.Sound

		if sound == nil or sound.Parent == nil then
			Peak = false
		else
			Peak = sound.PlaybackLoudness / math.max(sound.Volume, 0.05) >= Thunder.OnsetLoudness
		end

		if not Peak and (FlashTime_2 - Strength.Started < Thunder.MaxOnset and (sound ~= nil and sound.Parent ~= nil)) then
			continue
		end

		table.remove(entryTable, index_7)
		fire(Strength.Item, Strength.Strength, Strength.Near, Strength.Hold)

		if sound and sound.Parent then
			local stateTableState = {
				["GlowColor"] = nil,
				["max"] = nil,
				["Sound"] = sound,
				["Peak"] = Thunder.Flash * Strength.Strength * (Strength.Near * 0.7 + 0.3)
			}
			table.insert(entryState, stateTableState)
		end
	end

	local stateTableState = 0

	for index_8 = #entryState, 1, -1 do
		Peak = entryState[index_8]

		if Peak.Sound.Parent == nil or not Peak.Sound.IsPlaying then
			table.remove(entryState, index_8)
		elseif Thunder.BoomFlashes then
			sound = Peak.Sound
			local value_25 = sound.PlaybackLoudness / math.max(sound.Volume, 0.05) / Thunder.PulseLoudness
			local v_14 = Peak.Peak * math.clamp(value_25, 0, 1)
			stateTableState = math.max(stateTableState, v_14)
		end
	end

	local amount_4 = 0
	local value_26, amount_5

	for index_9 = #entry, 1, -1 do
		Strength = entry[index_9]
		sound = FlashTime_2 - Strength.Born
		Peak = Strength.Hold or Thunder.BoltTime

		if Peak <= sound then
			for index_10, part_2 in Strength.Pieces do
				part_2.Part.CFrame = cFrame
				part_2.Part.Transparency = 1
				table.insert(capturedVar_u_2, part_2.Part)
			end

			table.remove(entry, index_9)
		else
			if Strength.Hold == nil then
				amount_5 = sound / 0.05
				value_26 = math.floor(amount_5) % 3 == 1 and 0.65 or 0
				amount_5 = (sound - Peak * 0.6) / (Peak * 0.4)
				local v_15 = math.max(value_26, amount_5)
			else
				local amount_6 = 0
			end

			for index_11, Clear in Strength.Pieces do
				Clear.Part.Transparency = Clear.Clear + (1 - Clear.Clear) * Peak
			end

			amount_5 = Strength.Light * (1 - Peak)
			amount_4 = math.max(amount_4, amount_5)
		end
	end

	if gui then
		gui.Brightness = amount_4
		gui.Enabled = amount_4 > 0
	end

	if UIState.ImpactFrame then
		amount_5 = 0
	else
		Peak = FlashTime_2 - amount
		FlashTime_2 = Thunder.FlashTime

		if FlashTime_2 <= Peak then
			Strength = 0
		else
			value_26 = 1 - Peak / (FlashTime_2 * 0.3)
			sound = math.max(0, value_26)

			if FlashTime_2 * 0.35 < Peak then
				value_26 = 1 - (Peak - FlashTime_2 * 0.35) / (FlashTime_2 * 0.65)
				Peak = math.max(0, value_26) * Thunder.FlashFlicker
			else
				Peak = 0
			end

			Strength = amount_2 * math.max(sound, Peak)
		end

		amount_5 = math.max(Strength, stateTableState)
	end

	Weather.setFlash(amount_5)
end

local function start() --[[ Line: 266 ]]
	--[[
	Upvalues:
		[1] = Thunder
		[2] = cFrame
		[3] = Blood
		[4] = capturedVar_u_2
		[5] = gui
		[6] = RunService
		[7] = update
		[8] = strike
		[9] = ReplicatedStorage
	--]]
	for index_12 = 1, 200 do
		local Lightning = Instance.new("Part")
		Lightning.Name = "Lightning"
		Lightning.Anchored = true
		Lightning.CanCollide = false
		Lightning.CanQuery = false
		Lightning.CanTouch = false
		Lightning.CastShadow = false
		Lightning.Material = Enum.Material.Neon
		Lightning.Color = Thunder.BoltColor
		Lightning.Transparency = 1
		Lightning.CFrame = cFrame
		Lightning.Parent = Blood.folder()
		table.insert(capturedVar_u_2, Lightning)
	end

	local LightningGround = Instance.new("Part")
	LightningGround.Name = "LightningGround"
	LightningGround.Anchored = true
	LightningGround.CanCollide = false
	LightningGround.CanQuery = false
	LightningGround.CanTouch = false
	LightningGround.Transparency = 1
	LightningGround.Size = Vector3.new(1, 1, 1)
	LightningGround.CFrame = cFrame
	LightningGround.Parent = Blood.folder()
	local PointLight = Instance.new("PointLight")
	PointLight.Range = Thunder.LightRange
	PointLight.Color = Thunder.LightColor
	PointLight.Shadows = false
	PointLight.Brightness = 0
	PointLight.Enabled = false
	PointLight.Parent = LightningGround
	gui = PointLight
	RunService.RenderStepped:Connect(update)

	if RunService:IsStudio() then
		local StudioThunderInput = Instance.new("BindableFunction")
		StudioThunderInput.Name = "StudioThunderInput"

		local function OnInvoke(self: string, value_27: number?, param_12: number?) --[[ Line: 305 ]]
			--[[
			Upvalues:
				[1] = strike
			--]]
			local camera_3 = workspace.CurrentCamera

			if self ~= "Strike" or camera_3 == nil then
				return false
			end

			local LookVector = camera_3.CFrame.LookVector
			local vector3 = Vector3.new(LookVector.X, 0, LookVector.Z)
			local Unit_3 = vector3.Magnitude <= 0.01 and Vector3.new(0, 0, 1) or vector3.Unit
			local X = camera_3.CFrame.Position + Unit_3 * (value_27 or 300)
			local stateTableData = {
				["insert"] = nil,
				["Part"] = nil,
				["segment"] = nil,
				["At"] = workspace:GetServerTimeNow()
			}
			stateTableData.Position = Vector3.new(X.X, 0, X.Z)
			stateTableData.Seed = math.random(1, 1000000)
			strike(stateTableData, 1, param_12)
			return true
		end
		StudioThunderInput.OnInvoke = OnInvoke

		StudioThunderInput.Parent = ReplicatedStorage
	end
end
v_1.start = start

return v_1
