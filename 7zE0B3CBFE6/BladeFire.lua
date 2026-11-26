-- [[ game.StarterPlayer.StarterPlayerScripts.Client.BladeFire ]]
-- Decompiled with x2125.xyz
local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local TempleExit = require(script.Parent.TempleExit)
local Ghost = require(Shared.Ghost)
local Hud = require(script.Parent.Hud)
local Language = require(script.Parent.Language)
local Sounds = require(script.Parent.Sounds)
local t = Language.t
local v_1 = {}
local Wax = Ghost.Wax
local localPlayer = Players.LocalPlayer
local fromRGB = Color3.fromRGB
local collection = {
	{
		["LightInfluence"] = "Base",
		["Size"] = "rbxassetid://72774613194583",
		["Transparency"] = -1,
		["Lifetime"] = nil,
		["Rate"] = 0.4,
		["SpreadAngle"] = nil,
		["Acceleration"] = nil,
		["Rotation"] = nil,
		["RotSpeed"] = 40,
		["Enum"] = nil,
		["ParticleEmitterShape"] = nil,
		["Box"] = Vector3.new(0, 1.5, 0),
		["Volume"] = nil,
		["ShapeStyle"] = nil,
		["ShapePartial"] = nil,
		["ParticleFlipbookLayout"] = 1,
		["FlipbookLayout"] = nil,
		["Color"] = {
			{ 0, fromRGB(255, 154, 38) },
			{ 0.355, fromRGB(67, 8, 3) },
			{ 1, fromRGB(0, 0, 0) }
		},
		["Size"] = {
			{ 0, 0.601 },
			{ 0.499, 1.04 },
			{ 1, 1.42 }
		},
		["Transparency"] = {
			{ 0, 1 },
			{ 0.25, 0.6 },
			{ 1, 1 }
		},
		["Lifetime"] = { 0.9, 1.4 },
		["Speed"] = { 0.2, 0.5 },
		["SpreadAngle"] = Vector2.new(180, 180),
		["Rotation"] = { 0, 360 },
		["RotSpeed"] = { -20, 20 },
		["Shape"] = Enum.ParticleEmitterShape.Cylinder,
		["Framerate"] = { 8, 12 }
	},
	{
		["LightInfluence"] = "Wisps",
		["Size"] = "rbxassetid://80238687840513",
		["Transparency"] = 0,
		["Lifetime"] = nil,
		["Rate"] = 1,
		["SpreadAngle"] = nil,
		["Acceleration"] = nil,
		["Rotation"] = nil,
		["RotSpeed"] = 20,
		["Enum"] = nil,
		["ParticleEmitterShape"] = nil,
		["Box"] = Vector3.new(0, 3, 0),
		["Volume"] = nil,
		["ShapeStyle"] = nil,
		["ShapePartial"] = nil,
		["ParticleFlipbookLayout"] = 0,
		["FlipbookLayout"] = nil,
		["Color"] = {
			{ 0, fromRGB(255, 124, 80) },
			{ 0.4, fromRGB(255, 110, 25) },
			{ 1, fromRGB(190, 35, 5) }
		},
		["Size"] = {
			{ 0, 0.328 },
			{ 0.406, 0.601 },
			{ 1, 0.929 }
		},
		["Transparency"] = {
			{ 0, 0.6 },
			{ 0.15, 0.1 },
			{ 0.7, 0.35 },
			{ 1, 1 }
		},
		["Lifetime"] = { 0.5, 0.8 },
		["Speed"] = { 0.4, 0.5 },
		["SpreadAngle"] = Vector2.new(60, 60),
		["Rotation"] = { -30, 30 },
		["RotSpeed"] = { -60, 60 },
		["Shape"] = Enum.ParticleEmitterShape.Cylinder,
		["Framerate"] = { 16, 24 }
	},
	{
		["LightInfluence"] = "WispsFront",
		["Size"] = "rbxassetid://80238687840513",
		["Transparency"] = 0,
		["Part"] = 5,
		["Lifetime"] = nil,
		["Rate"] = 1,
		["SpreadAngle"] = nil,
		["Acceleration"] = nil,
		["Rotation"] = nil,
		["RotSpeed"] = 20,
		["Enum"] = nil,
		["ParticleEmitterShape"] = nil,
		["Box"] = Vector3.new(0, 3, 0),
		["Volume"] = nil,
		["ShapeStyle"] = nil,
		["ShapePartial"] = nil,
		["ParticleFlipbookLayout"] = 0,
		["FlipbookLayout"] = nil,
		["Color"] = {
			{ 0, fromRGB(255, 190, 80) },
			{ 0.533, fromRGB(255, 110, 25) },
			{ 1, fromRGB(190, 35, 5) }
		},
		["Size"] = {
			{ 0, 0.328 },
			{ 0.406, 0.601 },
			{ 1, 0.929 }
		},
		["Transparency"] = {
			{ 0, 0.6 },
			{ 0.15, 0.1 },
			{ 0.7, 0.35 },
			{ 1, 1 }
		},
		["Lifetime"] = { 0.5, 0.8 },
		["Speed"] = { 0.4, 0.9 },
		["SpreadAngle"] = Vector2.new(60, 60),
		["Rotation"] = { -30, 30 },
		["RotSpeed"] = { -60, 60 },
		["Shape"] = Enum.ParticleEmitterShape.Cylinder,
		["Framerate"] = { 16, 24 }
	}
}
local state_table = {
	["Lifetime"] = nil,
	["BladeFireLight"] = 12,
	["Part"] = 2,
	["Color"] = fromRGB(255, 130, 50)
}
local stateTableState = {
	["BladeFireOutline"] = nil,
	["GetChildren"] = nil,
	["Clone"] = 0.9,
	["DataModelMesh"] = 0,
	["Destroy"] = 0.7,
	["Outline"] = 0.8,
	["OutlineColor"] = fromRGB(255, 203, 140),
	["FillColor"] = fromRGB(255, 140, 40)
}
local collectionTable = {}
local gui = nil

local function fireFolder() --[[ Line: 187 ]]
	--[[
	Upvalues:
		[1] = gui
	--]]
	if gui == nil or gui.Parent == nil then
		local BladeFires = Instance.new("Folder")
		BladeFires.Name = "BladeFires"
		BladeFires.Parent = workspace
		gui = BladeFires
	end

	return gui
end

local function isBladePart(Name: userdata) --[[ Line: 197 ]]
	local part = Name:IsA("BasePart")

	if part then
		local v_2 = (Name.Name:sub(1, 5) == "Blade" or Name.Name == "Kissaki") and true or Name.Name == "Hamon"
	end

	return part
end

local function numbers(collection_2) --[[ Line: 201 ]]
	local v_3 = {}

	for index, collectionState in collection_2 do
		table.insert(v_3, NumberSequenceKeypoint.new(collectionState[1], collectionState[2]))
	end

	return NumberSequence.new(v_3)
end

local function colours(collection_3) --[[ Line: 209 ]]
	local v_4 = {}

	for index_2, collectionData in collection_3 do
		table.insert(v_4, ColorSequenceKeypoint.new(collectionData[1], collectionData[2]))
	end

	return ColorSequence.new(v_4)
end

local function emitter(color, param: userdata) --[[ Line: 217 ]]
	--[[
	Upvalues:
		[1] = colours
		[2] = numbers
	--]]
	local ParticleEmitter = Instance.new("ParticleEmitter")
	ParticleEmitter.Name = color.Name
	ParticleEmitter.Texture = color.Texture
	ParticleEmitter.ZOffset = color.ZOffset or 0
	ParticleEmitter.Brightness = color.Brightness or 1
	ParticleEmitter.Color = colours(color.Color)
	ParticleEmitter.LightEmission = color.LightEmission or 0
	ParticleEmitter.LightInfluence = 0
	ParticleEmitter.Size = numbers(color.Size)
	ParticleEmitter.Transparency = numbers(color.Transparency)
	ParticleEmitter.Lifetime = NumberRange.new(color.Lifetime[1], color.Lifetime[2])
	ParticleEmitter.Rate = color.Rate
	ParticleEmitter.Speed = NumberRange.new(color.Speed[1], color.Speed[2])
	ParticleEmitter.SpreadAngle = color.SpreadAngle
	ParticleEmitter.Acceleration = color.Acceleration
	ParticleEmitter.Rotation = NumberRange.new(color.Rotation[1], color.Rotation[2])
	ParticleEmitter.RotSpeed = NumberRange.new(color.RotSpeed[1], color.RotSpeed[2])
	ParticleEmitter.Shape = color.Shape or Enum.ParticleEmitterShape.Box
	ParticleEmitter.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
	ParticleEmitter.ShapePartial = color.ShapePartial or 1
	ParticleEmitter.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid4x4
	ParticleEmitter.FlipbookMode = Enum.ParticleFlipbookMode.Loop
	ParticleEmitter.FlipbookFramerate = NumberRange.new(color.Framerate[1], color.Framerate[2])
	ParticleEmitter.FlipbookStartRandom = true
	ParticleEmitter.Parent = param
	return ParticleEmitter
end

local function loose(param_2: userdata) --[[ Line: 246 ]]
	param_2.Anchored = false
	param_2.Massless = true
	param_2.CanCollide = false
	param_2.CanQuery = false
	param_2.CanTouch = false
	param_2.CastShadow = false
end

local function weld(param_3: userdata, param_4: userdata, param_5: userdata) --[[ Line: 255 ]]
	local Weld = Instance.new("Weld")
	Weld.Part0 = param_3
	Weld.Part1 = param_4
	Weld.C0 = param_5
	Weld.Parent = param_4
end

local function kindle(Parent: userdata, param_6: userdata) --[[ Line: 264 ]]
	--[[
	Upvalues:
		[1] = collection
		[2] = emitter
		[3] = state_table
		[4] = stateTableState
		[5] = TempleExit
	--]]
	local Blade1 = Parent:FindFirstChild("Blade1")
	local Kissaki = Parent:FindFirstChild("Kissaki")

	if not (Blade1 and (Blade1:IsA("BasePart") and (Kissaki and Kissaki:IsA("BasePart")))) then
		return nil
	end

	local value = -Blade1.Size.Y / 2
	local value_2 = Blade1.CFrame * Vector3.new(0, value, 0)
	value = Kissaki.Position + Kissaki.CFrame.UpVector * (Kissaki.Size.Y / 2)
	local Magnitude = (value - value_2).Magnitude

	if Magnitude < 0.1 then
		return nil
	end

	local Unit = (value - value_2).Unit
	local v_5 = Blade1.CFrame.RightVector
	local Unit_2 = v_5 - Unit * v_5:Dot(Unit)

	if Unit_2.Magnitude > 0.001 then
		v_5 = Unit_2.Unit
	else
		v_5 = Unit:Cross(Vector3.new(0, 0, 1)).Unit
	end

	local Weld_2 = CFrame.fromMatrix((value_2 + value) / 2, v_5, Unit)
	local FireVolume = Instance.new("Part")
	FireVolume.Name = "FireVolume"
	local v_6 = Magnitude * 0.965
	FireVolume.Size = Vector3.new(0.12, v_6, 0.06)
	FireVolume.Transparency = 1
	FireVolume.Anchored = false
	FireVolume.Massless = true
	FireVolume.CanCollide = false
	FireVolume.CanQuery = false
	FireVolume.CanTouch = false
	FireVolume.CastShadow = false
	FireVolume.CFrame = Weld_2
	v_6 = Blade1.CFrame:ToObjectSpace(Weld_2)
	Weld_2 = Instance.new("Weld")
	Weld_2.Part0 = Blade1
	Weld_2.Part1 = FireVolume
	Weld_2.C0 = v_6
	Weld_2.Parent = FireVolume
	local v_7 = {}

	for index_3, collection_4 in collection do
		v_6 = emitter(collection_4, FireVolume)
		table.insert(v_7, v_6)
	end

	local BladeFireLight = Instance.new("PointLight")
	BladeFireLight.Name = "BladeFireLight"
	BladeFireLight.Color = state_table.Color
	BladeFireLight.Range = state_table.Range
	BladeFireLight.Brightness = state_table.Brightness
	BladeFireLight.Shadows = false
	BladeFireLight.Parent = FireVolume
	local BladeFireOutline = Instance.new("Model")
	BladeFireOutline.Name = "BladeFireOutline"
	local v_8 = {}

	for index_4, Name_2 in Parent:GetChildren() do
		local part_2 = Name_2:IsA("BasePart")

		if part_2 then
			local v_9 = (Name_2.Name:sub(1, 5) == "Blade" or Name_2.Name == "Kissaki") and true or Name_2.Name == "Hamon"
		end

		if not part_2 then
			continue
		end

		local clonedName = Name_2:Clone()

		for index_5, entry in clonedName:GetChildren() do
			if entry:IsA("DataModelMesh") then
				continue
			end

			entry:Destroy()
		end

		clonedName.Name = "Outline" .. Name_2.Name
		clonedName.Anchored = false
		clonedName.Massless = true
		clonedName.CanCollide = false
		clonedName.CanQuery = false
		clonedName.CanTouch = false
		clonedName.CastShadow = false
		clonedName.CFrame = Name_2.CFrame
		local Weld_3 = Instance.new("Weld")
		Weld_3.Part0 = Name_2
		Weld_3.Part1 = clonedName
		Weld_3.C0 = CFrame.identity
		Weld_3.Parent = clonedName
		clonedName.Parent = BladeFireOutline
		table.insert(v_8, clonedName)
	end

	local BladeFireOutline_2 = Instance.new("Highlight")
	BladeFireOutline_2.Name = "BladeFireOutline"
	BladeFireOutline_2.Adornee = BladeFireOutline
	BladeFireOutline_2.FillColor = stateTableState.FillColor
	BladeFireOutline_2.FillTransparency = stateTableState.FillTransparency
	BladeFireOutline_2.OutlineColor = stateTableState.OutlineColor
	BladeFireOutline_2.DepthMode = Enum.HighlightDepthMode.Occluded
	BladeFireOutline_2.Parent = BladeFireOutline
	FireVolume.Parent = param_6
	BladeFireOutline.Parent = param_6
	TempleExit.track(FireVolume, Parent.Parent)
	TempleExit.track(BladeFireOutline, Parent.Parent)
	return {
		["UpVector"] = nil,
		["Magnitude"] = nil,
		["Unit"] = nil,
		["RightVector"] = nil,
		["Dot"] = nil,
		["CanTouch"] = nil,
		["Weld"] = nil,
		["Cross"] = nil,
		["fromMatrix"] = nil,
		["Part"] = 0,
		["Katana"] = Parent,
		["First"] = Blade1,
		["Volume"] = FireVolume,
		["Emitters"] = v_7,
		["Light"] = BladeFireLight,
		["Outline"] = BladeFireOutline,
		["Highlight"] = BladeFireOutline_2,
		["Copies"] = v_8,
		["Tip"] = Kissaki
	}
end

local collection_5 = {
	{
		["DepthMode"] = "BladeFire",
		["Katana"] = "Katana"
	},
	{
		["DepthMode"] = "BladeFire2",
		["Katana"] = "Katana2"
	}
}

local function lit(param_7: userdata, param_8: string) --[[ Line: 350 ]]
	local flag = param_7:GetAttribute(param_8)
	local flag_2

	if type(flag) == "number" then
		flag_2 = flag > 0
	else
		flag_2 = false
	end

	return flag_2
end

local function light(param_9: userdata) --[[ Line: 356 ]]
	--[[
	Upvalues:
		[1] = collectionTable
		[2] = collection_5
		[3] = gui
		[4] = kindle
	--]]
	local Fires = collectionTable[param_9] or {
		nil,
		["Fires"] = {}
	}
	collectionTable[param_9] = Fires
	local gui_2 = nil
	local BladeFire2

	for index_6, collection_6 in collection_5 do
		BladeFire2 = Fires.Fires[collection_6.Katana]
		local flag_3 = param_9:GetAttribute(collection_6.Attribute)
		local flag_4

		if type(flag_3) == "number" then
			flag_4 = flag_3 > 0
		else
			flag_4 = false
		end

		if flag_4 and BladeFire2 == nil then
			flag_3 = param_9:FindFirstChild(collection_6.Katana)

			if flag_3 and flag_3:IsA("Model") then
				if not gui_2 then
					if gui == nil or gui.Parent == nil then
						local BladeFires_2 = Instance.new("Folder")
						BladeFires_2.Name = "BladeFires"
						BladeFires_2.Parent = workspace
						gui = BladeFires_2
					end

					gui_2 = gui
				end

				Fires.Fires[collection_6.Katana] = kindle(flag_3, gui_2)
			end
		elseif not flag_4 and BladeFire2 then
			Fires.Fires[collection_6.Katana] = nil
			BladeFire2.Volume:Destroy()
			BladeFire2.Outline:Destroy()
		end
	end

	if next(Fires.Fires) == nil then
		local BladeFire = param_9:GetAttribute("BladeFire")

		if type(BladeFire) == "number" then
			BladeFire2 = BladeFire > 0
		else
			BladeFire2 = false
		end

		if not BladeFire2 then
			BladeFire2 = param_9:GetAttribute("BladeFire2")

			if type(BladeFire2) == "number" then
				local v_10 = BladeFire2 > 0
			else
				local flag_5 = false
			end

			if not BladeFire then
				collectionTable[param_9] = nil
			end
		end
	end
end

local function douse(param_10: userdata) --[[ Line: 380 ]]
	--[[
	Upvalues:
		[1] = collectionTable
	--]]
	local Fires_2 = collectionTable[param_10]

	if Fires_2 ~= nil then
		collectionTable[param_10] = nil

		for index_7, Outline in Fires_2.Fires do
			Outline.Volume:Destroy()
			Outline.Outline:Destroy()
		end
	end
end

local function where(param_11: userdata) --[[ Line: 392 ]]
	local HumanoidRootPart = param_11:FindFirstChild("HumanoidRootPart")

	if HumanoidRootPart and HumanoidRootPart:IsA("BasePart") then
		return HumanoidRootPart.Position
	else
		return nil
	end
end

local function watch(AncestryChanged: userdata) --[[ Line: 397 ]]
	--[[
	Upvalues:
		[1] = collection_5
		[2] = light
		[3] = Sounds
		[4] = Wax
		[5] = localPlayer
		[6] = Hud
		[7] = t
		[8] = douse
	--]]
	if AncestryChanged:IsA("Model") then
		for index_8, collection_7 in collection_5 do
			local flag_6 = AncestryChanged:GetAttribute(collection_7.Attribute)

			local function changed() --[[ Line: 404 ]]
				--[[
				Upvalues:
					[1] = AncestryChanged
					[2] = collection_7
					[3] = flag_6
					[4] = light
					[5] = Sounds
					[6] = Wax
					[7] = localPlayer
					[8] = Hud
					[9] = t
					[10] = index_8
				--]]
				local flag_7 = AncestryChanged:GetAttribute(collection_7.Attribute)
				local flag_8

				if type(flag_7) == "number" then
					flag_8 = flag_7 > 0
				else
					flag_8 = false
				end

				if type(flag_6) == "number" then
					local v_13 = flag_6 > 0
				else
					local v_13 = false
				end

				flag_6 = flag_7

				if flag_8 ~= v_13 then
					light(AncestryChanged)
					local v_13 = AncestryChanged:FindFirstChild(collection_7.Katana)

					if v_13 then
						v_13 = v_13:FindFirstChild("Blade1")
					end

					local position

					if v_13 and v_13:IsA("BasePart") then
						position = v_13.Position
					else
						v_13 = AncestryChanged:FindFirstChild("HumanoidRootPart")

						if v_13 and v_13:IsA("BasePart") then
							position = v_13.Position
						else
							position = nil
						end
					end

					if AncestryChanged:FindFirstChild("Katana2") == nil then
						v_13 = false
					else
						v_13 = AncestryChanged:GetAttribute("DrawStyle") == "Dual"
					end

					if flag_8 then
						if position then
							Sounds.play(Wax.Catch, position, Wax.CatchVolume, 0.05, nil, AncestryChanged)
						end

						if AncestryChanged == localPlayer.Character then
							if AncestryChanged:GetAttribute("BladeFireEndless") == true then
								Hud.notice(t("Your blade is alight until the fight ends."), 4)
								return
							elseif v_13 then
								local v_14

								if index_8 == 1 then
									v_14 = t("Right blade alight: {hits} hits.", {
										["Texture"] = nil,
										["hits"] = flag_7
									})
								else
									v_14 = t("Left blade alight: {hits} hits.", {
										["Texture"] = nil,
										["hits"] = flag_7
									})
								end

								Hud.notice(v_14, 4)
							else
								Hud.notice(t("Your blade is alight: {hits} hits.", {
									["Texture"] = nil,
									["hits"] = flag_7
								}), 4)
							end
						end
					else
						if position then
							Sounds.play(Wax.Out, position, Wax.OutVolume, 0.05, nil, AncestryChanged)
						end

						if AncestryChanged == localPlayer.Character then
							if v_13 then
								if index_8 == 1 then
									position = t("Right blade extinguished.")
								else
									position = t("Left blade extinguished.")
								end

								Hud.notice(position, 4)
								return
							end

							Hud.notice(t("Blade extinguished."), 4)
						end
					end
				end
			end

			AncestryChanged:GetAttributeChangedSignal(collection_7.Attribute):Connect(changed)
		end

		light(AncestryChanged)
		AncestryChanged.AncestryChanged:Connect(function() --[[ Line: 446 ]]
			--[[
			Upvalues:
				[1] = AncestryChanged
				[2] = douse
			--]]
			if AncestryChanged.Parent == nil then
				douse(AncestryChanged)
			end
		end)
	end
end

local function start() --[[ Line: 453 ]]
	--[[
	Upvalues:
		[1] = CollectionService
		[2] = watch
		[3] = RunService
		[4] = stateTableState
		[5] = collectionTable
		[6] = collection
		[7] = douse
		[8] = light
	--]]
	CollectionService:GetInstanceAddedSignal("Fighter"):Connect(watch)

	for index_9, entry_2 in CollectionService:GetTagged("Fighter") do
		watch(entry_2)
	end

	local collection_8 = {}
	local amount = 0
	RunService.Heartbeat:Connect(function(deltaTime: number) --[[ Line: 461 ]]
		--[[
		Upvalues:
			[1] = stateTableState
			[2] = collectionTable
			[3] = collection
			[4] = collection_8
			[5] = amount
			[6] = douse
			[7] = light
		--]]
		local v_15 = os.clock()
		local value_3 = v_15 / math.max(0.05, stateTableState.PulseSeconds) * 2 * math.pi
		local value_4 = 0.5 - math.cos(value_3) * 0.5
		value_3 = stateTableState.PulseFrom + (stateTableState.PulseTo - stateTableState.PulseFrom) * value_4

		for index_10, collection_9 in collectionTable do
			local v_16

			if next(collection_9.Fires) == nil then
				local flag_9 = true
			else
				v_15 = index_10:GetAttribute("BladeFire")

				if type(v_15) == "number" then
					v_16 = v_15 > 0
				else
					v_16 = false
				end

				if v_16 and collection_9.Fires.Katana == nil then
					local flag_10 = true
				else
					v_16 = index_10:GetAttribute("BladeFire2")

					if type(v_16) == "number" then
						local v_17 = v_16 > 0
					else
						local flag_11 = false
					end

					if value_4 then
						local v_18 = collection_9.Fires.Katana2 == nil
					end
				end
			end

			for index_11, Highlight in collection_9.Fires do
				v_16 = Highlight.First

				if v_16.Parent == nil or Highlight.Volume.Parent == nil then
					local flag_12 = true
				else
					if v_16.Transparency < 0.9 then
						v_15 = v_16.LocalTransparencyModifier < 0.9
					else
						v_15 = false
					end

					if v_15 ~= Highlight.Shown then
						Highlight.Shown = v_15

						for index_12, entry_3 in Highlight.Emitters do
							entry_3.Enabled = v_15
						end

						Highlight.Light.Enabled = v_15
						Highlight.Highlight.Enabled = v_15

						for index_13, entry_4 in Highlight.Copies do
							entry_4.LocalTransparencyModifier = v_15 and 0 or 1
						end
					end

					if v_15 then
						Highlight.Highlight.OutlineTransparency = value_3
						v_15 = Highlight.Tip.Position
						local value_5 = (not Highlight.LastTip or deltaTime <= 0) and 0 or (v_15 - Highlight.LastTip).Magnitude / deltaTime
						Highlight.LastTip = v_15
						local v_19 = (value_5 - 4) / 21
						local value_6 = math.clamp(v_19, 0, 1)
						local value_7 = value_6 - Highlight.Moving
						value_6 = deltaTime * 12
						local flag_13 = Highlight.Moving + value_7 * math.min(1, value_6)
						local flag_14 = flag_13 < 0.01 and 0 or flag_13
						flag_13 = flag_14 - Highlight.Moving

						if math.abs(flag_13) > 0.01 or flag_14 == 0 and Highlight.Moving ~= 0 then
							Highlight.Moving = flag_14

							for index_14, entry_5 in Highlight.Emitters do
								local Lifetime = collection[index_14]
								value_6 = flag_14 * -0.7 + 1
								entry_5.Lifetime = NumberRange.new(Lifetime.Lifetime[1] * value_6, Lifetime.Lifetime[2] * value_6)
								entry_5.Rate = Lifetime.Rate * (flag_14 * 3 + 1)
							end
						end
					else
						Highlight.LastTip = nil
					end
				end
			end

			if not value_4 then
				continue
			end

			table.insert(collection_8, index_10)
		end

		if #collection_8 > 0 and os.clock() - amount > 1 then
			amount = os.clock()

			for index_15, collection_10 in collection_8 do
				douse(collection_10)
				light(collection_10)
			end
		end

		table.clear(collection_8)
	end)
end
v_1.start = start

return v_1
