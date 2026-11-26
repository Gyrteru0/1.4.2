-- [[ game.StarterPlayer.StarterPlayerScripts.Client.Tornado ]]
-- Decompiled with x2125.xyz
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local ArenaLayout = require(Shared.ArenaLayout)
local WeatherPlan = require(Shared.WeatherPlan)
local Blood = require(script.Parent.Blood)
local Graphics = require(script.Parent.Graphics)
local Indoors = require(script.Parent.Indoors)
local UIState = require(script.Parent.UIState)
local Weather = require(script.Parent.Weather)
local Tornado = ArenaLayout.Tornado
local cFrame = CFrame.new(0, -500, 0)
local collection = { Color3.fromRGB(206, 210, 212), Color3.fromRGB(70, 74, 76) }
local entry = { 9, 5 }
local entryTable = {
	Color3.fromRGB(240, 242, 246),
	Color3.fromRGB(240, 242, 246),
	Color3.fromRGB(104, 76, 52),
	Color3.fromRGB(118, 118, 124)
}
local localPlayer = Players.LocalPlayer
local random = Random.new()
local v_1 = {}
local Tornado_2 = nil
local collectionTable = {}
local collectionState = {}
local TornadoFoot = nil
local Skirt = nil
local sound = nil
local flag = false
local amount = 1
local amount_2 = 1
local text = "Free"
local flag_2 = nil
local TornadoRide = nil
local TornadoPull = nil
local amount_3 = 0
local amount_4 = 0
local collectionData = {}
local amount_5 = 0

local function smooth(param: number) --[[ Line: 114 ]]
	local value = math.clamp(param, 0, 1)
	return value * value * (3 - value * 2)
end

local function carrying() --[[ Line: 120 ]]
	--[[
	Upvalues:
		[1] = text
	--]]
	return text ~= "Free"
end
v_1.carrying = carrying

local function build() --[[ Line: 124 ]]
	--[[
	Upvalues:
		[1] = amount_2
		[2] = amount
		[3] = Graphics
		[4] = Tornado
		[5] = cFrame
		[6] = collection
		[7] = collectionTable
		[8] = random
		[9] = Skirt
		[10] = UIState
		[11] = sound
		[12] = TornadoFoot
		[13] = entryTable
		[14] = collectionState
		[15] = Blood
		[16] = Tornado_2
	--]]
	local Tornado_3 = Instance.new("Folder")
	Tornado_3.Name = "Tornado"

	local function v_2() --[[ Line: 128 ]]
		--[[
		Upvalues:
			[1] = Value
		--]]
		Value = UserSettings():GetService("UserGameSettings").SavedQualityLevel.Value
	end

	pcall(v_2)
	local flag_3

	if 10 > 0 then
		flag_3 = Value <= 3
	else
		flag_3 = false
	end

	local v_3 = flag_3 and 0.4 or 1
	local v_4 = Graphics.get("Tornado")
	amount = math.min(v_3, v_4)

	for index = 1, Tornado.Levels do
		local value_2 = (index - 1) / (Tornado.Levels - 1)
		local TornadoRing = Instance.new("Part")
		TornadoRing.Name = "TornadoRing"
		TornadoRing.Anchored = true
		TornadoRing.CanCollide = false
		TornadoRing.CanQuery = false
		TornadoRing.CanTouch = false
		TornadoRing.CastShadow = false
		TornadoRing.Transparency = 1
		TornadoRing.CFrame = cFrame
		TornadoRing.Parent = Tornado_3
		local value_3 = Tornado.BaseRadius + (Tornado.TopRadius - Tornado.BaseRadius) * value_2 ^ 1.8
		local v_5 = value_3 * 2
		local v_6 = Tornado.Top / Tornado.Levels
		local v_7 = value_3 * 2
		TornadoRing.Size = Vector3.new(v_5, v_6, v_7)
		local value_4 = 10 + value_3 * 1.2
		local Cloud = Instance.new("ParticleEmitter")
		Cloud.Name = "Cloud"
		Cloud.Texture = "rbxasset://textures/particles/smoke_main.dds"
		Cloud.Shape = Enum.ParticleEmitterShape.Cylinder
		Cloud.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
		Cloud.ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward
		Cloud.LockedToPart = true
		Cloud.Speed = NumberRange.new(0)
		Cloud.Lifetime = NumberRange.new(1.8, 2.4)
		Cloud.Rotation = NumberRange.new(0, 360)
		Cloud.RotSpeed = NumberRange.new(-40, 40)
		Cloud.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, value_4 * 0.7), NumberSequenceKeypoint.new(1, value_4 * 1.2) })
		Cloud.Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 1),
			NumberSequenceKeypoint.new(0.2, 0.02),
			NumberSequenceKeypoint.new(0.8, 0.1),
			NumberSequenceKeypoint.new(1, 1)
		})
		Cloud.Color = ColorSequence.new(Tornado.Color:Lerp(Color3.new(0, 0, 0), 0.2 * (1 - value_2)), Tornado.Color)
		Cloud.LightInfluence = 0.25
		Cloud.LightEmission = 0
		Cloud.Rate = 0
		Cloud.Parent = TornadoRing
		local Edge = Cloud:Clone()
		Edge.Name = "Edge"
		Edge.ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface
		Edge.Color = ColorSequence.new(Tornado.EdgeColor)
		Edge.LightInfluence = 0.5
		Edge.Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 1),
			NumberSequenceKeypoint.new(0.25, 0.35),
			NumberSequenceKeypoint.new(0.75, 0.5),
			NumberSequenceKeypoint.new(1, 1)
		})
		local value_5 = value_4 * 0.6
		Edge.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, value_5 * 0.8), NumberSequenceKeypoint.new(1, value_5 * 1.2) })
		Edge.Parent = TornadoRing
		local v_8 = {}

		for index_2, collection_2 in collection do
			local Squares = Instance.new("ParticleEmitter")
			Squares.Name = "Squares"
			Squares.Texture = "rbxasset://textures/particles/SquareParticle.png"
			Squares.Shape = Enum.ParticleEmitterShape.Cylinder
			Squares.ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface
			Squares.LockedToPart = true
			Squares.Speed = NumberRange.new(0)
			Squares.Lifetime = NumberRange.new(0.8, 1.4)
			Squares.Rotation = NumberRange.new(0, 360)
			Squares.RotSpeed = NumberRange.new(-220, 220)
			local value_6 = 1 + value_3 * 0.035
			Squares.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, value_6 * 1.3), NumberSequenceKeypoint.new(1, value_6 * 0.8) })
			Squares.Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 1),
				NumberSequenceKeypoint.new(0.15, 0.1),
				NumberSequenceKeypoint.new(0.8, 0.2),
				NumberSequenceKeypoint.new(1, 1)
			})
			Squares.Color = ColorSequence.new(collection_2)
			Squares.LightInfluence = 0.35
			Squares.Rate = 0
			Squares.Parent = TornadoRing
			table.insert(v_8, Squares)
		end

		local state_table = {
			["Name"] = nil,
			["TornadoDebris"] = nil,
			["Skirt"] = nil,
			["SoundId"] = nil,
			["Material"] = nil,
			["SmoothPlastic"] = nil,
			["NextInteger"] = nil,
			["Part"] = TornadoRing,
			["Emitter"] = Cloud,
			["Edge"] = Edge,
			["Squares"] = v_8,
			["Radius"] = value_3,
			["Share"] = value_2,
			["Angle"] = random:NextNumber(0, (math.pi * 2))
		}
		table.insert(collectionTable, state_table)
	end

	local TornadoFoot_2 = Instance.new("Part")
	TornadoFoot_2.Name = "TornadoFoot"
	TornadoFoot_2.Anchored = true
	TornadoFoot_2.CanCollide = false
	TornadoFoot_2.CanQuery = false
	TornadoFoot_2.CanTouch = false
	TornadoFoot_2.CastShadow = false
	TornadoFoot_2.Transparency = 1
	local v_9 = Tornado.SkirtRadius * 2
	local v_10 = Tornado.SkirtRadius * 2
	TornadoFoot_2.Size = Vector3.new(v_9, 4, v_10)
	TornadoFoot_2.CFrame = cFrame
	TornadoFoot_2.Parent = Tornado_3
	local Skirt_2 = Instance.new("ParticleEmitter")
	Skirt_2.Name = "Skirt"
	Skirt_2.Texture = "rbxasset://textures/particles/smoke_main.dds"
	Skirt_2.Shape = Enum.ParticleEmitterShape.Cylinder
	Skirt_2.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
	Skirt_2.Speed = NumberRange.new(8, 18)
	Skirt_2.SpreadAngle = Vector2.new(60, 60)
	Skirt_2.Acceleration = Vector3.new(0, -6, 0)
	Skirt_2.Lifetime = NumberRange.new(1.2, 2)
	Skirt_2.Rotation = NumberRange.new(0, 360)
	Skirt_2.RotSpeed = NumberRange.new(-60, 60)
	Skirt_2.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 5), NumberSequenceKeypoint.new(1, 14) })
	Skirt_2.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.5), NumberSequenceKeypoint.new(1, 1) })
	Skirt_2.Color = ColorSequence.new(Color3.fromRGB(236, 238, 242))
	Skirt_2.LightInfluence = 1
	Skirt_2.Rate = 0
	Skirt_2.Parent = TornadoFoot_2
	Skirt = Skirt_2
	local TornadoRoar = Instance.new("Sound")
	TornadoRoar.Name = "TornadoRoar"
	TornadoRoar.SoundId = "rbxassetid://" .. Tornado.Sound
	TornadoRoar.Looped = true
	TornadoRoar.Volume = 0
	TornadoRoar.RollOffMinDistance = 40
	TornadoRoar.RollOffMaxDistance = Tornado.Hear
	TornadoRoar.SoundGroup = UIState.worldGroup()
	TornadoRoar.Parent = TornadoFoot_2
	sound = TornadoRoar
	TornadoFoot = TornadoFoot_2
	local v_11 = Tornado.Debris * amount

	for index_3 = 1, math.floor(v_11) do
		local TornadoDebris = Instance.new("Part")
		TornadoDebris.Name = "TornadoDebris"
		TornadoDebris.Anchored = true
		TornadoDebris.CanCollide = false
		TornadoDebris.CanQuery = false
		TornadoDebris.CanTouch = false
		TornadoDebris.CastShadow = false
		TornadoDebris.Material = Enum.Material.SmoothPlastic
		TornadoDebris.Color = entryTable[random:NextInteger(1, #entryTable)]
		local value_7 = random:NextNumber(0.4, 1.6)
		local vector3

		if TornadoDebris.Color.R < 0.6 and random:NextNumber() < 0.5 then
			local v_12 = value_7 * 0.25
			local v_13 = value_7 * 0.25
			local v_14 = value_7 * 2
			vector3 = Vector3.new(v_12, v_13, v_14)
		else
			vector3 = Vector3.new(1, 1, 1) * value_7
		end

		TornadoDebris.Size = vector3
		TornadoDebris.CFrame = cFrame
		TornadoDebris.Parent = Tornado_3
		local stateTableState = {
			["Name"] = nil,
			["Destroy"] = nil,
			["letGo"] = nil,
			["RotSpeed"] = nil,
			["NextInteger"] = nil,
			["reset"] = nil,
			["GodMode"] = nil,
			["Part"] = TornadoDebris,
			["Height"] = Tornado.Top * 0.5 * random:NextNumber() ^ 1.6,
			["Out"] = random:NextNumber(0.9, 1.5),
			["Speed"] = random:NextNumber(0.7, 1.3),
			["Angle"] = random:NextNumber(0, (math.pi * 2))
		}
		local v_15 = random:NextNumber(-8, 8)
		local v_16 = random:NextNumber(-8, 8)
		stateTableState.Spin = Vector3.new(v_15, v_16, random:NextNumber(-8, 8))
		stateTableState.Turn = CFrame.Angles(random:NextNumber(0, 6), random:NextNumber(0, 6), 0)
		table.insert(collectionState, stateTableState)
	end

	Tornado_3.Parent = Blood.folder()
	Tornado_2 = Tornado_3
end

local function axisAt(value_8: vector, value_9: number, value_10: vector, value_11: number) --[[ Line: 284 ]]
	--[[
	Upvalues:
		[1] = Tornado
	--]]
	local v_17 = value_11 * 0.4 + value_9 * 2
	local value_12 = math.sin(v_17)
	v_17 = value_11 * 0.33 + value_9 * 2.5
	local value_13 = math.cos(v_17)
	local value_14 = Vector3.new(value_12, 0, value_13) * 6 * value_9
	value_13 = value_8 + value_10 * value_9 ^ 1.6 + value_14
	local value_15 = Tornado.Top * value_9 ^ 1.15
	return value_13 + Vector3.new(0, value_15, 0)
end

local capturedVar_u_18 = {}
local capturedVar_u_19 = {}

local function draw(value_16: number) --[[ Line: 290 ]]
	--[[
	Upvalues:
		[1] = Weather
		[2] = flag
		[3] = collectionTable
		[4] = Skirt
		[5] = sound
		[6] = capturedVar_u_18
		[7] = capturedVar_u_19
		[8] = collectionState
		[9] = cFrame
		[10] = TornadoFoot
		[11] = Tornado_2
		[12] = build
		[13] = amount
		[14] = amount_2
		[15] = Graphics
		[16] = WeatherPlan
		[17] = Tornado
		[18] = entry
		[19] = Indoors
	--]]
	local Kind = Weather.plan()
	local value_17 = (not Kind or Kind.Kind ~= "Tornado") and 0 or Weather.strength()
	local value_18, amount_6

	if value_17 <= 0 then
		if flag then
			flag = false

			for index_4, collection_3 in collectionTable do
				collection_3.Emitter.Rate = 0
				collection_3.Edge.Rate = 0

				for index_5, entry_2 in collection_3.Squares do
					entry_2.Rate = 0
				end
			end

			if Skirt then
				Skirt.Rate = 0
			end

			if sound then
				sound:Stop()
			end

			table.clear(capturedVar_u_18)
			table.clear(capturedVar_u_19)

			for index_6, collection_4 in collectionState do
				table.insert(capturedVar_u_18, collection_4.Part)
				table.insert(capturedVar_u_19, cFrame)
			end

			if TornadoFoot then
				table.insert(capturedVar_u_18, TornadoFoot)
				table.insert(capturedVar_u_19, cFrame)
			end

			workspace:BulkMoveTo(capturedVar_u_18, capturedVar_u_19, Enum.BulkMoveMode.FireCFrameChanged)
		end
	else
		if Tornado_2 == nil then
			build()
		end

		amount_6 = amount_2
		value_18 = Graphics.get("Tornado")
		amount = math.min(amount_6, value_18)
		amount_6 = workspace:GetServerTimeNow()
		value_18 = WeatherPlan.tornadoAt(Kind, amount_6)
		local value_19 = Kind.Wind * Tornado.Lean
		Kind = 1 - value_17 / 0.6
		flag = true
		table.clear(capturedVar_u_18)
		table.clear(capturedVar_u_19)
		local valueTable, TornadoFoot_3, Share, value_20, cFrame_2, value_21

		for index_7, collection_5 in collectionTable do
			collection_5.Angle = collection_5.Angle + Tornado.RideSpin * 1.6 * value_16 * (1.4 - collection_5.Share * 0.6)
			valueTable = capturedVar_u_18
			table.insert(valueTable, collection_5.Part)
			Share = collection_5.Share
			value_20 = amount_6 * 0.4 + Share * 2
			cFrame_2 = math.sin(value_20)
			value_20 = amount_6 * 0.33 + Share * 2.5
			value_21 = math.cos(value_20)
			local value_22 = Vector3.new(cFrame_2, 0, value_21) * 6 * Share
			value_21 = value_18 + value_19 * Share ^ 1.6 + value_22
			local value_23 = Tornado.Top * Share ^ 1.15
			local v_20 = CFrame.new(value_21 + Vector3.new(0, value_23, 0)) * CFrame.Angles(0, collection_5.Angle, 0)
			table.insert(capturedVar_u_19, v_20)
			local value_24 = Kind > collection_5.Share and 0 or (collection_5.Share + 1) * 26 * value_17 * amount
			collection_5.Emitter.Rate = value_24
			collection_5.Edge.Rate = value_24 * 0.7

			for index_8, entry_3 in collection_5.Squares do
				entry_3.Rate = value_24 <= 0 and 0 or collection_5.Radius * entry[index_8] * value_17 * amount
			end
		end

		if TornadoFoot then
			TornadoFoot_3 = TornadoFoot
			table.insert(capturedVar_u_18, TornadoFoot_3)
			value_21 = value_18 + Vector3.new(0, 2, 0)
			table.insert(capturedVar_u_19, CFrame.new(value_21))
		end

		if Skirt then
			Skirt.Rate = Kind > 0 and 0 or 50 * value_17 * amount
		end

		if sound then
			if not sound.IsPlaying then
				sound:Play()
			end

			sound.Volume = Tornado.Volume * value_17 * (1 - 0.4 * Indoors.share())
		end

		value_17 = Indoors.anyNear()

		for index_9, collection_6 in collectionState do
			collection_6.Angle = collection_6.Angle + Tornado.RideSpin * collection_6.Speed * value_16 * (1.6 - collection_6.Height / Tornado.Top)
			collection_6.Turn = collection_6.Turn * CFrame.Angles(collection_6.Spin.X * value_16, collection_6.Spin.Y * value_16, collection_6.Spin.Z * value_16)
			value_21 = collection_6.Height / Tornado.Top
			Share = (Tornado.BaseRadius + (Tornado.TopRadius - Tornado.BaseRadius) * value_21 ^ 1.8) * collection_6.Out + 3
			TornadoFoot_3 = amount_6 * 0.4 + value_21 * 2
			value_20 = math.sin(TornadoFoot_3)
			TornadoFoot_3 = amount_6 * 0.33 + value_21 * 2.5
			valueTable = math.cos(TornadoFoot_3)
			local value_25 = Vector3.new(value_20, 0, valueTable) * 6 * value_21
			value_20 = value_18 + value_19 * value_21 ^ 1.6 + value_25
			local value_26 = Tornado.Top * value_21 ^ 1.15
			local value_27 = value_20 + Vector3.new(0, value_26, 0)
			value_26 = math.cos(collection_6.Angle) * Share
			cFrame_2 = math.sin(collection_6.Angle) * Share
			local value_28 = value_27 + Vector3.new(value_26, 0, cFrame_2)

			if Kind <= value_21 then
				if value_17 then
					value_21 = Indoors.sheltered(value_28)
				else
					value_21 = value_17
				end

				local v_21 = not value_21
			else
				local flag_4 = false
			end

			table.insert(capturedVar_u_18, collection_6.Part)

			if cFrame_2 then
				local v_22 = CFrame.new(value_28) * collection_6.Turn
			else
				cFrame_2 = cFrame
			end

			table.insert(capturedVar_u_19, cFrame_2)
		end

		workspace:BulkMoveTo(capturedVar_u_18, capturedVar_u_19, Enum.BulkMoveMode.FireCFrameChanged)
	end
end

local function letGo() --[[ Line: 375 ]]
	--[[
	Upvalues:
		[1] = TornadoRide
		[2] = TornadoPull
	--]]
	if TornadoRide then
		TornadoRide:Destroy()
		TornadoRide = nil
	end

	if TornadoPull then
		TornadoPull:Destroy()
		TornadoPull = nil
	end
end

local function reset() --[[ Line: 386 ]]
	--[[
	Upvalues:
		[1] = TornadoRide
		[2] = TornadoPull
		[3] = text
		[4] = flag_2
	--]]
	if TornadoRide then
		TornadoRide:Destroy()
		TornadoRide = nil
	end

	if TornadoPull then
		TornadoPull:Destroy()
		TornadoPull = nil
	end

	text = "Free"
	flag_2 = nil
end

local function protected(param_2: userdata) --[[ Line: 392 ]]
	--[[
	Upvalues:
		[1] = localPlayer
	--]]
	if localPlayer:GetAttribute("GodMode") == true then
		return true
	end

	local flag_5 = workspace:GetServerTimeNow()
	local SpawnProtectedUntil = param_2:GetAttribute("SpawnProtectedUntil")
	local DuelGuardUntil = param_2:GetAttribute("DuelGuardUntil")

	if type(SpawnProtectedUntil) == "number" and flag_5 < SpawnProtectedUntil then
		SpawnProtectedUntil = true
	elseif type(DuelGuardUntil) == "number" then
		SpawnProtectedUntil = flag_5 < DuelGuardUntil
	else
		SpawnProtectedUntil = false
	end

	return SpawnProtectedUntil
end

local function mover(param_3: string, Parent: userdata, param_4: vector) --[[ Line: 402 ]]
	local force = Instance.new("LinearVelocity")
	force.Name = param_3
	force.Attachment0 = Parent
	force.RelativeTo = Enum.ActuatorRelativeTo.World
	force.ForceLimitMode = Enum.ForceLimitMode.PerAxis
	force.MaxAxesForce = param_4
	force.VectorVelocity = Vector3.new(0, 0, 0)
	force.Parent = Parent.Parent
	return force
end

local function throw(flag_6, position: userdata, param_5: userdata, param_6: number) --[[ Line: 414 ]]
	--[[
	Upvalues:
		[1] = TornadoRide
		[2] = TornadoPull
		[3] = WeatherPlan
		[4] = text
		[5] = amount_3
		[6] = flag_2
	--]]
	if TornadoRide then
		TornadoRide:Destroy()
		TornadoRide = nil
	end

	if TornadoPull then
		TornadoPull:Destroy()
		TornadoPull = nil
	end

	param_5.PlatformStand = false

	if flag_6 then
		position.AssemblyLinearVelocity = WeatherPlan.throw(flag_6, position.Position, param_6)
	end

	param_5:ChangeState(Enum.HumanoidStateType.Freefall)
	text = "Thrown"
	amount_3 = os.clock()
	flag_2 = nil
end

local function flingLimbs(flag_7, flag_8: number) --[[ Line: 427 ]]
	--[[
	Upvalues:
		[1] = amount_5
		[2] = Blood
		[3] = collectionData
		[4] = WeatherPlan
		[5] = Tornado
		[6] = random
	--]]
	local value_29 = os.clock()

	if amount_5 <= value_29 then
		amount_5 = value_29 + 0.2

		for index_10, Anchored in Blood.folder():GetChildren() do
			if Anchored.Name ~= "CutLimb" or (not Anchored:IsA("BasePart") or (Anchored.Anchored or (collectionData[Anchored] ~= nil or not WeatherPlan.catches(flag_7, Anchored.Position, flag_8, Tornado.DeadCatch)))) then
				continue
			end

			collectionData[Anchored] = WeatherPlan.catch(flag_7, Anchored.Position, flag_8, WeatherPlan.peak(random) * 0.6)
		end
	end

	for gui, collection_7 in collectionData do
		if gui.Parent == nil or gui.Anchored then
			collectionData[gui] = nil
		elseif WeatherPlan.thrownNow(collection_7, gui.Position, flag_8) then
			gui.AssemblyLinearVelocity = WeatherPlan.throw(flag_7, gui.Position, flag_8)
			collectionData[gui] = nil
		else
			gui.AssemblyLinearVelocity = WeatherPlan.ride(flag_7, collection_7, gui.Position, flag_8)
		end
	end
end

local function physics() --[[ Line: 450 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = Weather
		[3] = flingLimbs
		[4] = collectionData
		[5] = text
		[6] = TornadoPull
		[7] = TornadoRide
		[8] = flag_2
		[9] = WeatherPlan
		[10] = amount_3
		[11] = amount_4
		[12] = Tornado
		[13] = protected
		[14] = random
	--]]
	local character = localPlayer.Character
	local v_23

	if character then
		v_23 = character:FindFirstChildOfClass("Humanoid")
	else
		v_23 = character
	end

	local v_24

	if character then
		v_24 = character:FindFirstChild("HumanoidRootPart")
	else
		v_24 = character
	end

	local v_25

	if v_24 then
		v_25 = v_24:FindFirstChild("RootAttachment")
	else
		v_25 = v_24
	end

	local Kind_2 = Weather.plan()
	local flag_9 = (not Kind_2 or Kind_2.Kind ~= "Tornado") and 0 or Weather.strength()
	local flag_10 = workspace:GetServerTimeNow()

	if flag_9 > 0 and Kind_2 then
		flingLimbs(Kind_2, flag_10)
	elseif next(collectionData) then
		table.clear(collectionData)
	end

	if character == nil or (v_23 == nil or (v_24 == nil or (v_25 == nil or (v_23.Health <= 0 or v_24.Anchored)))) then
		if text ~= "Free" or TornadoPull then
			if TornadoRide then
				TornadoRide:Destroy()
				TornadoRide = nil
			end

			if TornadoPull then
				TornadoPull:Destroy()
				TornadoPull = nil
			end

			text = "Free"
			flag_2 = nil
		end

		return
	else
		local flag_11

		if text == "Caught" then
			if flag_9 <= 0 or (Kind_2 == nil or WeatherPlan.thrownNow(flag_2, v_24.Position, flag_10)) then
				if flag_9 <= 0 then
					Kind_2 = nil
				end

				if TornadoRide then
					TornadoRide:Destroy()
					TornadoRide = nil
				end

				if TornadoPull then
					TornadoPull:Destroy()
					TornadoPull = nil
				end

				v_23.PlatformStand = false

				if Kind_2 then
					v_24.AssemblyLinearVelocity = WeatherPlan.throw(Kind_2, v_24.Position, flag_10)
				end

				v_23:ChangeState(Enum.HumanoidStateType.Freefall)
				text = "Thrown"
				amount_3 = os.clock()
				flag_2 = nil
			elseif TornadoRide then
				TornadoRide.VectorVelocity = WeatherPlan.ride(Kind_2, flag_11, v_24.Position, flag_10)
			end
		elseif text == "Thrown" then
			flag_11 = os.clock() - amount_3

			if flag_11 > 0.3 and v_23.FloorMaterial ~= Enum.Material.Air or flag_11 > 8 then
				text = "Free"
				amount_4 = os.clock() + Tornado.Recatch
			end

			return
		else
			flag_11 = v_24:FindFirstChild("DashPush") ~= nil
			local v_26

			if flag_9 >= 0.6 and (Kind_2 and (amount_4 <= os.clock() and (not protected(character) and WeatherPlan.catches(Kind_2, v_24.Position, flag_10, Tornado.Catch)))) then
				if TornadoRide then
					TornadoRide:Destroy()
					TornadoRide = nil
				end

				if TornadoPull then
					TornadoPull:Destroy()
					TornadoPull = nil
				end

				text = "Caught"
				flag_2 = WeatherPlan.catch(Kind_2, v_24.Position, flag_10, WeatherPlan.peak(random))
				v_23.PlatformStand = true
				v_26 = Instance.new("LinearVelocity")
				v_26.Name = "TornadoRide"
				v_26.Attachment0 = v_25
				v_26.RelativeTo = Enum.ActuatorRelativeTo.World
				v_26.ForceLimitMode = Enum.ForceLimitMode.PerAxis
				v_26.MaxAxesForce = Vector3.new(1000000, 1000000, 1000000)
				v_26.VectorVelocity = Vector3.new(0, 0, 0)
				v_26.Parent = v_25.Parent
				TornadoRide = v_26
				TornadoRide.VectorVelocity = WeatherPlan.ride(Kind_2, flag_2, v_24.Position, flag_10)
				return
			else
				v_26 = (not Kind_2 or (flag_9 <= 0 or (flag_11 or protected(character)))) and Vector3.new(0, 0, 0) or WeatherPlan.pull(Kind_2, v_24.Position, flag_10, flag_9)

				if v_26.Magnitude > 0.05 then
					if TornadoPull == nil then
						local v_27 = v_24.AssemblyMass * 150
						v_24 = Vector3.new(v_27, 0, v_27)
						local TornadoPull_2 = Instance.new("LinearVelocity")
						TornadoPull_2.Name = "TornadoPull"
						TornadoPull_2.Attachment0 = v_25
						TornadoPull_2.RelativeTo = Enum.ActuatorRelativeTo.World
						TornadoPull_2.ForceLimitMode = Enum.ForceLimitMode.PerAxis
						TornadoPull_2.MaxAxesForce = v_24
						TornadoPull_2.VectorVelocity = Vector3.new(0, 0, 0)
						TornadoPull_2.Parent = v_25.Parent
						TornadoPull = TornadoPull_2
					end

					local X = v_23.MoveDirection * v_23.WalkSpeed
					v_23 = TornadoPull
					v_23.VectorVelocity = Vector3.new(X.X, 0, X.Z) + v_26
				elseif TornadoPull then
					TornadoPull:Destroy()
					TornadoPull = nil
				end
			end
		end
	end
end

local function start() --[[ Line: 512 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = TornadoRide
		[3] = TornadoPull
		[4] = text
		[5] = flag_2
		[6] = amount_4
		[7] = RunService
		[8] = draw
		[9] = physics
	--]]
	localPlayer.CharacterAdded:Connect(function() --[[ Line: 513 ]]
		--[[
		Upvalues:
			[1] = TornadoRide
			[2] = TornadoPull
			[3] = text
			[4] = flag_2
			[5] = amount_4
		--]]
		if TornadoRide then
			TornadoRide:Destroy()
			TornadoRide = nil
		end

		if TornadoPull then
			TornadoPull:Destroy()
			TornadoPull = nil
		end

		text = "Free"
		flag_2 = nil
		amount_4 = 0
	end)
	RunService.RenderStepped:Connect(draw)
	RunService.Heartbeat:Connect(physics)
end
v_1.start = start

return v_1
