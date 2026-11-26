-- [[ game.StarterPlayer.StarterPlayerScripts.Client.BonfireFire ]]
-- Decompiled with x2125.xyz
local CollectionService = game:GetService("CollectionService")
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Bonfires = require(Shared.Bonfires)
local Ghost = require(Shared.Ghost)
local Graphics = require(script.Parent.Graphics)
local Sounds = require(script.Parent.Sounds)
local Weather = require(script.Parent.Weather)
local UIState = require(script.Parent.UIState)
local Sounds_2 = Bonfires.Sounds
local color = Color3.fromRGB(255, 146, 70)
local color_2 = Color3.fromRGB(46, 40, 37)
local localPlayer = Players.LocalPlayer
local entry = {}
local v_1 = {}
local collection = {}

local function refresh(Dark) --[[ Line: 127 ]]
	--[[
	Upvalues:
		[1] = Ghost
		[2] = localPlayer
		[3] = entry
		[4] = color_2
	--]]
	local part = Dark.Part
	local v_2

	if part:GetAttribute("Lit") == false then
		if Dark.Key == Ghost.TempleBonfire then
			v_2 = localPlayer:GetAttribute("GhostBeaten") == true
		else
			v_2 = false
		end
	else
		v_2 = true
	end

	local v_3 = Dark.Key == nil and true or entry[Dark.Key] == true
	Dark.Lit = v_2 and v_3
	Dark.On = nil
	local v_4 = part.Parent

	if Dark.Key ~= nil and v_4 ~= nil then
		if v_2 then
			v_2 = not v_3
		end

		for index, Material in v_4:GetChildren() do
			if not Material:IsA("BasePart") or Material.Name ~= "Ember" and Material.Name ~= "BladeHeat" then
				continue
			end

			local Material_2 = Dark.Dark[Material]
			local _

			if v_2 then
				if Material_2 == nil or (Material.Material ~= Enum.Material.Slate or Material.Color ~= color_2) then
					Dark.Dark[Material] = {
						["Color"] = nil,
						["Dark"] = nil,
						["Color"] = Material.Color,
						["Material"] = Material.Material
					}
				end

				Material.Color = color_2
				Material.Material = Enum.Material.Slate
			elseif Material_2 then
				Material.Color = Material_2.Color
				Material.Material = Material_2.Material
				Dark.Dark[Material] = nil
			end
		end

		v_2 = v_4:FindFirstChild("RestPoint")

		if v_2 then
			v_4 = v_2:FindFirstChild("Light")
		else
			v_4 = v_2
		end

		if v_2 then
			v_2 = v_2:FindFirstChild("Rest")
		end

		if v_4 and (v_4:IsA("ProximityPrompt") and v_4.Enabled ~= not Dark.Lit) then
			v_4.Enabled = not Dark.Lit
		end

		if v_2 and (v_2:IsA("ProximityPrompt") and v_2.Enabled ~= Dark.Lit) then
			v_2.Enabled = Dark.Lit
		end
	end
end

local function readLit() --[[ Line: 167 ]]
	--[[
	Upvalues:
		[1] = HttpService
		[2] = localPlayer
		[3] = entry
		[4] = collection
		[5] = refresh
	--]]
	local Bonfires_2 = localPlayer:GetAttribute("Bonfires") or "[]"
	local JSONDecode, v_5 = pcall(HttpService.JSONDecode, HttpService, Bonfires_2)
	table.clear(entry)

	for index_2, entry_2 in (not JSONDecode or type(v_5) ~= "table") and {} or v_5 do
		if type(entry_2) ~= "string" then
			continue
		end

		entry[entry_2] = true
	end

	for index_3, collection_2 in collection do
		refresh(collection_2)
	end
end

local function emitter(param: userdata, param_2: string) --[[ Line: 180 ]]
	local ParticleEmitter = Instance.new("ParticleEmitter")
	ParticleEmitter.Texture = param_2
	ParticleEmitter.EmissionDirection = Enum.NormalId.Top
	ParticleEmitter.Rate = 0
	ParticleEmitter.Parent = param
	return ParticleEmitter
end

local function add(Fire: userdata) --[[ Line: 189 ]]
	--[[
	Upvalues:
		[1] = collection
		[2] = color
		[3] = Bonfires
		[4] = refresh
	--]]
	if not Fire:IsA("BasePart") or collection[Fire] then
		return
	end

	local value = tonumber(Fire:GetAttribute("Fire")) or 1
	local FireAt = Instance.new("Attachment")
	FireAt.Name = "FireAt"
	FireAt.Parent = Fire
	local ParticleEmitter_2 = Instance.new("ParticleEmitter")
	ParticleEmitter_2.Texture = "rbxasset://textures/particles/fire_main.dds"
	ParticleEmitter_2.EmissionDirection = Enum.NormalId.Top
	ParticleEmitter_2.Rate = 0
	ParticleEmitter_2.Parent = FireAt
	ParticleEmitter_2.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 236, 180)), ColorSequenceKeypoint.new(0.4, Color3.fromRGB(255, 130, 40)), ColorSequenceKeypoint.new(1, Color3.fromRGB(150, 24, 12)) })
	ParticleEmitter_2.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1.3 * value), NumberSequenceKeypoint.new(0.45, 2.3 * value), NumberSequenceKeypoint.new(1, 0.4 * value) })
	ParticleEmitter_2.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.15), NumberSequenceKeypoint.new(0.7, 0.5), NumberSequenceKeypoint.new(1, 1) })
	ParticleEmitter_2.LightEmission = 1
	ParticleEmitter_2.LightInfluence = 0
	ParticleEmitter_2.Lifetime = NumberRange.new(math.sqrt(value) * 0.55, math.sqrt(value) * 1.15)
	ParticleEmitter_2.Speed = NumberRange.new(2.3 * value, 4.5 * value)
	ParticleEmitter_2.SpreadAngle = Vector2.new(14, 14)
	local v_6 = 6 * value
	ParticleEmitter_2.Acceleration = Vector3.new(0, v_6, 0)
	ParticleEmitter_2.RotSpeed = NumberRange.new(-90, 90)
	ParticleEmitter_2.Rotation = NumberRange.new(0, 360)
	local ParticleEmitter_3 = Instance.new("ParticleEmitter")
	ParticleEmitter_3.Texture = "rbxasset://textures/particles/fire_main.dds"
	ParticleEmitter_3.EmissionDirection = Enum.NormalId.Top
	ParticleEmitter_3.Rate = 0
	ParticleEmitter_3.Parent = FireAt
	ParticleEmitter_3.Color = ColorSequence.new(Color3.fromRGB(255, 244, 205), Color3.fromRGB(255, 160, 60))
	ParticleEmitter_3.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.9 * value), NumberSequenceKeypoint.new(1, 0.2 * value) })
	ParticleEmitter_3.Transparency = NumberSequence.new(0.2, 1)
	ParticleEmitter_3.LightEmission = 1
	ParticleEmitter_3.LightInfluence = 0
	ParticleEmitter_3.Lifetime = NumberRange.new(math.sqrt(value) * 0.3, math.sqrt(value) * 0.6)
	ParticleEmitter_3.Speed = NumberRange.new(1.5 * value, 3 * value)
	ParticleEmitter_3.SpreadAngle = Vector2.new(8, 8)
	local v_7 = 4 * value
	ParticleEmitter_3.Acceleration = Vector3.new(0, v_7, 0)
	ParticleEmitter_3.RotSpeed = NumberRange.new(-60, 60)
	ParticleEmitter_3.Rotation = NumberRange.new(0, 360)
	local ParticleEmitter_4 = Instance.new("ParticleEmitter")
	ParticleEmitter_4.Texture = "rbxasset://textures/particles/fire_sparks_main.dds"
	ParticleEmitter_4.EmissionDirection = Enum.NormalId.Top
	ParticleEmitter_4.Rate = 0
	ParticleEmitter_4.Parent = FireAt
	ParticleEmitter_4.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 118, 46)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(215, 44, 12)), ColorSequenceKeypoint.new(1, Color3.fromRGB(90, 12, 6)) })
	ParticleEmitter_4.Size = NumberSequence.new(0.12 * value, 0.04)
	ParticleEmitter_4.LightEmission = 1
	ParticleEmitter_4.LightInfluence = 0
	ParticleEmitter_4.Lifetime = NumberRange.new(1.2, 2.6)
	ParticleEmitter_4.Speed = NumberRange.new(2 * value, 5 * value)
	ParticleEmitter_4.SpreadAngle = Vector2.new(30, 30)
	ParticleEmitter_4.Acceleration = Vector3.new(0, 1.5, 0)
	ParticleEmitter_4.Drag = 0.6
	local ParticleEmitter_5 = Instance.new("ParticleEmitter")
	ParticleEmitter_5.Texture = "rbxasset://textures/particles/smoke_main.dds"
	ParticleEmitter_5.EmissionDirection = Enum.NormalId.Top
	ParticleEmitter_5.Rate = 0
	ParticleEmitter_5.Parent = FireAt
	ParticleEmitter_5.Color = ColorSequence.new(Color3.fromRGB(120, 116, 112), Color3.fromRGB(170, 168, 166))
	ParticleEmitter_5.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1.2 * value), NumberSequenceKeypoint.new(1, 5 * value) })
	ParticleEmitter_5.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.15, 0.82), NumberSequenceKeypoint.new(1, 1) })
	ParticleEmitter_5.LightInfluence = 1
	ParticleEmitter_5.Lifetime = NumberRange.new(4, 6.5)
	ParticleEmitter_5.Speed = NumberRange.new(2 * value, 3 * value)
	ParticleEmitter_5.SpreadAngle = Vector2.new(8, 8)
	ParticleEmitter_5.RotSpeed = NumberRange.new(-20, 20)
	ParticleEmitter_5.Rotation = NumberRange.new(0, 360)
	local PointLight = Instance.new("PointLight")
	PointLight.Color = color
	PointLight.Range = math.sqrt(value) * 16
	PointLight.Brightness = 0
	PointLight.Shadows = false
	PointLight.Enabled = false
	PointLight.Parent = FireAt
	local v_8 = Fire.Parent

	if v_8 then
		v_8 = Fire.Parent:GetAttribute("Key")
	end

	local index_4 = nil

	for index_5, Key in type(v_8) ~= "string" and {} or Bonfires.List do
		if Key.Key ~= v_8 then
			continue
		end

		index_4 = index_5
		break
	end

	local state_table = {
		["Connect"] = nil,
		["Texture"] = nil,
		["GetPropertyChangedSignal"] = nil,
		["add"] = nil,
		["BurnClose"] = nil,
		["closeOf"] = nil,
		["loop"] = nil,
		["RollOffMode"] = nil,
		["InverseTapered"] = nil,
		["RollOffMinDistance"] = false,
		["layer"] = false,
		["Volume"] = nil,
		["Flaring"] = nil,
		["abs"] = nil,
		["setVolume"] = false,
		["Part"] = Fire,
		["Size"] = value,
		["Near"] = tonumber(Fire:GetAttribute("Near")) or 220,
		["Flame"] = ParticleEmitter_2,
		["Core"] = ParticleEmitter_3,
		["Embers"] = ParticleEmitter_4,
		["Smoke"] = ParticleEmitter_5,
		["Light"] = PointLight,
		["Seed"] = math.random() * 100,
		["Bonfire"] = index_4
	}

	if not index_4 then
		v_8 = nil
	end

	state_table.Key = v_8
	state_table.Dark = {}
	collection[Fire] = state_table
	refresh(state_table)
	Fire:GetAttributeChangedSignal("Lit"):Connect(function() --[[ Line: 293 ]]
		--[[
		Upvalues:
			[1] = refresh
			[2] = state_table
		--]]
		refresh(state_table)
	end)
	local v_9 = Fire.Parent

	if v_9 then
		v_9 = Fire.Parent:FindFirstChild("RestPoint")
	end

	for index_6, entry_3 in not v_9 and {} or v_9:GetChildren() do
		if not entry_3:IsA("ProximityPrompt") then
			continue
		end

		entry_3:GetPropertyChangedSignal("Enabled"):Connect(function() --[[ Line: 300 ]]
			--[[
			Upvalues:
				[1] = refresh
				[2] = state_table
			--]]
			refresh(state_table)
		end)
	end
end

local function closeOf(value_2: number) --[[ Line: 309 ]]
	--[[
	Upvalues:
		[1] = Sounds_2
	--]]
	local BurnClose = Sounds_2.BurnClose
	return type(BurnClose) ~= "table" and (tonumber(BurnClose) or 0) or (#BurnClose <= 0 and 0 or BurnClose[(value_2 - 1) % #BurnClose + 1])
end

local function layer(param_3: number, param_4: userdata, param_5: number, param_6: number) --[[ Line: 319 ]]
	--[[
	Upvalues:
		[1] = Sounds
	--]]
	local flag = Sounds.loop(param_3, param_4, 0)

	if flag then
		flag.RollOffMode = Enum.RollOffMode.InverseTapered
		flag.RollOffMinDistance = param_5
		flag.RollOffMaxDistance = param_6
	end

	return flag
end

local function setVolume(value_3: userdata?, value_4: number) --[[ Line: 329 ]]
	if value_3 then
		local flag_2 = value_3.Volume - value_4

		if math.abs(flag_2) > 0.001 then
			value_3.Volume = value_4
		end
	end
end

local function quiet(BurnClose_2) --[[ Line: 335 ]]
	BurnClose_2.Crackling = false

	if BurnClose_2.Burn then
		BurnClose_2.Burn:Destroy()
	end

	if BurnClose_2.BurnClose then
		BurnClose_2.BurnClose:Destroy()
	end

	BurnClose_2.Burn = nil
	BurnClose_2.BurnClose = nil
end

local function crackle(BurnClose_3, flag_3: number, value_5: number) --[[ Line: 349 ]]
	--[[
	Upvalues:
		[1] = Sounds_2
		[2] = Sounds
	--]]
	local Parent = BurnClose_3.Flame.Parent
	local flag_4 = math.max(Sounds_2.BurnHear, Sounds_2.BurnCloseHear) + (BurnClose_3.Crackling and 12 or 0)

	if BurnClose_3.Lit and (Parent ~= nil and flag_4 > flag_3) then
		if not BurnClose_3.Crackling then
			BurnClose_3.Crackling = true
			local v_10 = Sounds_2.BurnHear
			local value_6 = Sounds.loop(Sounds_2.Burn, Parent, 0)

			if value_6 then
				value_6.RollOffMode = Enum.RollOffMode.InverseTapered
				value_6.RollOffMinDistance = v_16
				value_6.RollOffMaxDistance = v_10
			end

			BurnClose_3.Burn = value_6
			local Bonfire = BurnClose_3.Bonfire or 1
			v_10 = Sounds_2.BurnClose

			if type(v_10) == "table" then
				local v_11 = #v_10 <= 0 and 0 or v_10[(Bonfire - 1) % #v_10 + 1]
			else
				local v_12 = tonumber(v_10) or 0
			end

			v_10 = Sounds_2.BurnCloseNear
			local BurnCloseHear = Sounds_2.BurnCloseHear
			local flag_5 = Sounds.loop(Sounds_2.BurnNear, Parent, 0)

			if flag_5 then
				flag_5.RollOffMode = Enum.RollOffMode.InverseTapered
				flag_5.RollOffMinDistance = v_10
				flag_5.RollOffMaxDistance = BurnCloseHear
			end

			BurnClose_3.BurnClose = flag_5
		end

		local Burn = BurnClose_3.Burn
		local value_6 = Sounds_2.BurnVolume * value_5

		if Burn then
			local flag_6 = Burn.Volume - value_6

			if math.abs(flag_6) > 0.001 then
				Burn.Volume = value_6
			end
		end

		local BurnClose_4 = BurnClose_3.BurnClose
		local value_7 = Sounds_2.BurnCloseVolume * value_5

		if BurnClose_4 then
			local flag_7 = BurnClose_4.Volume - value_7

			if math.abs(flag_7) > 0.001 then
				BurnClose_4.Volume = value_7
			end
		end

		local BurnLoop = Sounds_2.BurnLoop
		local Burn_2 = BurnClose_3.Burn

		if BurnLoop and (Burn_2 and Burn_2.TimePosition >= BurnLoop[2]) then
			Burn_2.TimePosition = BurnLoop[1]
		end
	elseif BurnClose_3.Crackling then
		BurnClose_3.Crackling = false

		if BurnClose_3.Burn then
			BurnClose_3.Burn:Destroy()
		end

		if BurnClose_3.BurnClose then
			BurnClose_3.BurnClose:Destroy()
		end

		BurnClose_3.Burn = nil
		BurnClose_3.BurnClose = nil
	end
end

local function remove(param_7: userdata) --[[ Line: 372 ]]
	--[[
	Upvalues:
		[1] = collection
	--]]
	local BurnClose_5 = collection[param_7]

	if BurnClose_5 then
		BurnClose_5.Crackling = false

		if BurnClose_5.Burn then
			BurnClose_5.Burn:Destroy()
		end

		if BurnClose_5.BurnClose then
			BurnClose_5.BurnClose:Destroy()
		end

		BurnClose_5.Burn = nil
		BurnClose_5.BurnClose = nil
		collection[param_7] = nil
		local Parent_2 = BurnClose_5.Flame.Parent

		if Parent_2 then
			Parent_2:Destroy()
		end
	end
end

local function catch(Embers) --[[ Line: 386 ]]
	--[[
	Upvalues:
		[1] = Sounds
		[2] = Bonfires
	--]]
	Sounds.play(Bonfires.Sounds.Light, Embers.Part.Position, 0.7, 0.05)
	local Flame = Embers.Flame
	local v_13 = Embers.Size * 18
	Flame:Emit((math.floor(v_13)))
	local v_14 = Embers.Core
	local v_15 = Embers.Size * 10
	v_14:Emit((math.floor(v_15)))
	v_14 = Embers.Embers
	v_15 = Embers.Size * 16
	v_14:Emit((math.floor(v_15)))
end

local function fadeAway(Parent_3: userdata?, param_8: number) --[[ Line: 395 ]]
	--[[
	Upvalues:
		[1] = TweenService
	--]]
	if Parent_3 ~= nil and Parent_3.Parent ~= nil then
		local Parent_4 = Parent_3.Parent
		local Completed = TweenService:Create(Parent_3, TweenInfo.new(param_8), {
			["Key"] = 0
		})
		Completed.Completed:Once(function() --[[ Line: 401 ]]
			--[[
			Upvalues:
				[1] = Parent_3
				[2] = Parent_4
			--]]
			Parent_3:Stop()

			if Parent_4:IsA("Attachment") then
				Parent_4:Destroy()
			else
				Parent_3:Destroy()
			end
		end)
		Completed:Play()
	end
end

local function blowOut(Flaring) --[[ Line: 413 ]]
	--[[
	Upvalues:
		[1] = Sounds
		[2] = Bonfires
		[3] = collection
		[4] = fadeAway
		[5] = Weather
		[6] = TweenService
	--]]
	if not Flaring.Flaring then
		Flaring.Flaring = true
		Flaring.On = nil
		local capturedVar_u_16 = Sounds.play(Bonfires.Sounds.Light, Flaring.Part.Position, 0.7, 0.05)
		local Flame_2 = Flaring.Flame
		local v_17 = Flaring.Size * 18
		Flame_2:Emit((math.floor(v_17)))
		local Core = Flaring.Core
		local v_18 = Flaring.Size * 10
		Core:Emit((math.floor(v_18)))
		task.delay(Bonfires.BlowOutAfter, function() --[[ Line: 429 ]]
			--[[
			Upvalues:
				[1] = collection
				[2] = Flaring
				[3] = fadeAway
				[4] = capturedVar_u_16
				[5] = Weather
				[6] = Sounds
				[7] = Bonfires
				[8] = v_26
				[9] = TweenService
			--]]
			if collection[Flaring.Part] == Flaring then
				local Unit = Weather.wind() * Vector3.new(1, 0, 1)
				local v_19

				if Unit.Magnitude > 0.5 then
					v_19 = Unit.Unit
				else
					local v_20 = math.cos(Flaring.Seed)
					local v_21 = math.sin(Flaring.Seed)
					v_19 = Vector3.new(v_20, 0, v_21)
				end

				Flaring.Gust = v_19 * 38
				Sounds.play(Bonfires.Sounds.BlowOut, v_26, Bonfires.Sounds.BlowOutVolume, 0.06)
				fadeAway(capturedVar_u_16, 0.25)
				Flaring.Smoke:Emit(14)
				local Embers_2 = Flaring.Embers
				local v_22 = Flaring.Size * 22
				Embers_2:Emit((math.floor(v_22)))
				TweenService:Create(Flaring.Light, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					["Top"] = 0
				}):Play()
				task.delay(0.18, function() --[[ Line: 443 ]]
					--[[
					Upvalues:
						[1] = Flaring
					--]]
					Flaring.Flaring = false
					Flaring.On = nil
					task.delay(2.5, function() --[[ Line: 446 ]]
						--[[
						Upvalues:
							[1] = Flaring
						--]]
						Flaring.Gust = nil
						Flaring.On = nil
					end)
				end)
			else
				fadeAway(capturedVar_u_16, 0.25)
			end
		end)
	end
end

local function update() --[[ Line: 454 ]]
	--[[
	Upvalues:
		[1] = Weather
		[2] = Sounds
		[3] = Graphics
		[4] = collection
		[5] = crackle
		[6] = UIState
	--]]
	local camera = workspace.CurrentCamera

	if camera ~= nil then
		local position = camera.CFrame.Position
		camera = os.clock()
		local v_23 = Weather.wind() * 0.35
		local v_24 = Sounds.ambienceScale()
		local value_8 = Graphics.get("Fires")

		for position_2, collection_3 in collection do
			local v_25 = (position_2.Position - position).Magnitude
			local flag_8 = v_25 < collection_3.Near * value_8

			if collection_3.Bonfire then
				crackle(collection_3, v_25, v_24)
			end

			if flag_8 then
				local Lit = collection_3.Lit or collection_3.Flaring
			else
				v_25 = flag_8
			end

			local flag_9 = v_25 and "Burning" or (flag_8 and "Cold" or "Off")

			if flag_9 ~= collection_3.On then
				collection_3.On = flag_9
				collection_3.Flame.Rate = not v_25 and 0 or collection_3.Size * 34 * (collection_3.Flaring and 1.4 or 1)
				collection_3.Core.Rate = not v_25 and 0 or collection_3.Size * 22
				collection_3.Embers.Rate = not v_25 and 0 or collection_3.Size * 3.5
				local Smoke = collection_3.Smoke

				if v_25 then
					local v_28 = math.sqrt(collection_3.Size) * 1.6
				else
					local v_28 = flag_9 == "Cold" and 0.5599999999999999 or 0
				end

				Smoke.Rate = v_28
				collection_3.Light.Enabled = v_25 or collection_3.Gust ~= nil
			end

			if v_25 then
				local flag_10 = 1.6 * (1 + 0.28 * (UIState.SteadyFires and 0 or math.noise(camera * 2.3, collection_3.Seed) * 0.6 + math.noise(camera * 7.1, collection_3.Seed + 3.7) * 0.4)) * (collection_3.Flaring and 1.3 or 1)

				if collection_3.Light.Brightness ~= flag_10 then
					collection_3.Light.Brightness = flag_10
				end
			end

			local X = collection_3.Gust or v_23
			local v_28 = collection_3.Flame
			local v_29 = collection_3.Size * 6
			v_28.Acceleration = Vector3.new(X.X, v_29, X.Z)
			v_28 = collection_3.Core
			local v_30 = X.X * 0.6
			v_29 = collection_3.Size * 4
			local v_31 = X.Z * 0.6
			v_28.Acceleration = Vector3.new(v_30, v_29, v_31)
			v_28 = collection_3.Smoke
			v_28.Acceleration = Vector3.new(X.X, 0.4, X.Z)
			v_28 = collection_3.Embers
			local v_32 = X.X * 0.5
			local v_33 = X.Z * 0.5
			v_28.Acceleration = Vector3.new(v_32, 1.5, v_33)
		end
	end
end

local function start() --[[ Line: 502 ]]
	--[[
	Upvalues:
		[1] = CollectionService
		[2] = add
		[3] = remove
		[4] = readLit
		[5] = localPlayer
		[6] = RunService
		[7] = update
		[8] = ReplicatedStorage
		[9] = collection
		[10] = entry
		[11] = refresh
		[12] = catch
		[13] = blowOut
	--]]
	CollectionService:GetInstanceAddedSignal("Fire"):Connect(add)
	CollectionService:GetInstanceRemovedSignal("Fire"):Connect(remove)
	readLit()
	localPlayer:GetAttributeChangedSignal("Bonfires"):Connect(readLit)
	localPlayer:GetAttributeChangedSignal("GhostBeaten"):Connect(readLit)

	for index_7, entry_4 in CollectionService:GetTagged("Fire") do
		add(entry_4)
	end

	RunService.Heartbeat:Connect(update)
	task.spawn(function() --[[ Line: 512 ]]
		--[[
		Upvalues:
			[1] = ReplicatedStorage
			[2] = collection
			[3] = entry
			[4] = refresh
			[5] = catch
			[6] = blowOut
		--]]
		local Bonfire_2 = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Bonfire", 30)

		if Bonfire_2 ~= nil and Bonfire_2:IsA("RemoteEvent") then
			Bonfire_2.OnClientEvent:Connect(function(arguments: string, param_9: string) --[[ Line: 517 ]]
				--[[
				Upvalues:
					[1] = collection
					[2] = entry
					[3] = refresh
					[4] = catch
					[5] = blowOut
				--]]
				if arguments == "BlowOut" or arguments == "Lit" then
					local v_34 = workspace:FindFirstChild("Arena")

					if v_34 then
						v_34 = v_34:FindFirstChild("Bonfires")
					end

					if v_34 then
						v_34 = v_34:FindFirstChild("Bonfire_" .. tostring(param_9))
					end

					if v_34 then
						v_34 = v_34:FindFirstChild("Fire")
					end

					if v_34 then
						v_34 = collection[v_34]
					end

					if arguments == "Lit" then
						entry[tostring(param_9)] = true

						if v_34 then
							refresh(v_34)
							catch(v_34)
						end
					else
						local camera_2 = workspace.CurrentCamera

						if v_34 and (camera_2 and (v_34.Part.Position - camera_2.CFrame.Position).Magnitude < 160) then
							blowOut(v_34)
						end
					end
				else
					return
				end
			end)
		end
	end)
end
v_1.start = start

return v_1
