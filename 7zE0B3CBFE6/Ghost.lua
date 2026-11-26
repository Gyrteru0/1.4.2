-- [[ game.StarterPlayer.StarterPlayerScripts.Client.Ghost ]]
-- Decompiled with x2125.xyz
local AssetService = game:GetService("AssetService")
local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local ArenaLayout = require(Shared.ArenaLayout)
local Ghost = require(Shared.Ghost)
local SwordConfig = require(Shared.SwordConfig)
local CameraLock = require(script.Parent.CameraLock)
local Sounds = require(script.Parent.Sounds)
local UIState = require(script.Parent.UIState)
local TempleExit = require(script.Parent.TempleExit)
local clawTable = {}
local color = Color3.fromRGB(70, 235, 120)
local color_2 = Color3.fromRGB(125, 220, 165)
local color_3 = Color3.fromRGB(95, 230, 150)
local color_4 = Color3.fromRGB(185, 35, 65)
local color_5 = Color3.fromRGB(14, 22, 18)
local color_6 = Color3.new(1, 1, 1)
local color_7 = Color3.new(0, 0, 0)
local config = {
	["NumberRange"] = 0.55,
	["Speed"] = 4,
	["SpreadAngle"] = nil,
	["Echo"] = {
		["Rotation"] = 0.07,
		["emitter"] = 0.84,
		["Speed"] = 2
	}
}
local configTable = {
	["ParticleFlipbookMode"] = 4.5,
	["FlipbookMode"] = 8,
	["FlipbookStartRandom"] = 40,
	["ColorSequenceKeypoint"] = 200,
	["smokeColours"] = nil,
	["strandColours"] = 8,
	["lineColours"] = nil,
	["emitter"] = 0.6,
	["Speed"] = 1.3,
	["ParticleEmitterShapeStyle"] = 0.36,
	["Speed"] = { 25, 45 },
	["Life"] = { 0.18, 0.32 }
}
local state_table = {
	["[ghost] her face couldn\'t be drawn, her old face instead: "] = true,
	["makeFaces"] = true,
	["Face"] = true,
	["TextureContent"] = true
}
local stateTableState = {
	["rbxassetid://16181283462"] = -0.6,
	["showFace"] = 0.3,
	["At"] = 0
}
local configState = {
	["Leg"] = 0.94,
	["Clear"] = nil,
	["Poses"] = {
		{
			["Base"] = Vector3.new(-2.79, 1.77, 0.89),
			["Hair"] = -0.837,
			["CFrame"] = 0.849,
			["HumanoidRootPart"] = -0.933,
			["BasePart"] = nil,
			["IsA"] = nil,
			["Model"] = Vector3.new(0.263, -0.858, 0.171),
			["Arm"] = {
				["rbxassetid://16181283462"] = -0.49,
				["showFace"] = -0.241,
				["MeshType"] = -2.455,
				["Decal"] = Vector3.new(0.92, -0.53, 0.26)
			},
			["Other"] = {
				["rbxassetid://16181283462"] = 0.227,
				["showFace"] = 0.148,
				["MeshType"] = 0.551,
				["Decal"] = Vector3.new(-0.24, -0.33, -0.07)
			}
		},
		{
			["Base"] = Vector3.new(-2.79, 1.77, 0.89),
			["Hair"] = -0.83,
			["CFrame"] = 1.247,
			["HumanoidRootPart"] = -1.04,
			["BasePart"] = nil,
			["IsA"] = nil,
			["Model"] = Vector3.new(0.263, -0.858, 0.171),
			["Arm"] = {
				["rbxassetid://16181283462"] = 1.089,
				["showFace"] = 0.748,
				["MeshType"] = -1.874,
				["Decal"] = Vector3.new(0.92, -0.53, 0.26)
			},
			["Other"] = {
				["rbxassetid://16181283462"] = 0.227,
				["showFace"] = 0.148,
				["MeshType"] = 0.551,
				["Decal"] = Vector3.new(-0.24, -0.33, -0.07)
			}
		},
		{
			["Base"] = Vector3.new(-2.55, 0.65, 0.31),
			["Hair"] = -0.83,
			["CFrame"] = 1.247,
			["HumanoidRootPart"] = -1.04,
			["BasePart"] = nil,
			["IsA"] = nil,
			["Model"] = Vector3.new(0.263, -0.858, 0.171),
			["Arm"] = {
				["rbxassetid://16181283462"] = 2.562,
				["showFace"] = 0.698,
				["MeshType"] = -0.894,
				["Decal"] = Vector3.new(0.44, 0.24, 0.69)
			},
			["Other"] = {
				["rbxassetid://16181283462"] = -0.254,
				["showFace"] = 0.397,
				["MeshType"] = 0.419,
				["Decal"] = Vector3.new(-0.24, -0.33, -0.07)
			}
		}
	}
}
local color_8 = Color3.fromRGB(232, 242, 255)
local color_9 = Color3.fromRGB(196, 22, 30)
local localPlayer = Players.LocalPlayer
local v_u_1 = nil
local v_u_2 = nil
local GhostSky = nil
local Drawn = nil

local function now() --[[ Line: 376 ]]
	return workspace:GetServerTimeNow()
end

local function part_2(param: string, size: vector, color_10: userdata, flag) --[[ Line: 380 ]]
	local part = Instance.new("Part")
	part.Name = param

	if flag then
		part.Shape = flag
	end

	part.Size = size
	part.Color = color_10
	part.Material = Enum.Material.Neon
	part.Anchored = true
	part.CanCollide = false
	part.CanQuery = false
	part.CanTouch = false
	part.CastShadow = false
	return part
end

local function emitter(param_2: userdata, param_3: string, param_4: userdata, param_5: number, entityState, entityStateTable, value: number) --[[ Line: 397 ]]
	local ParticleEmitter = Instance.new("ParticleEmitter")
	ParticleEmitter.Texture = param_3
	ParticleEmitter.Color = ColorSequence.new(param_4)
	ParticleEmitter.LightEmission = 0.8
	ParticleEmitter.LightInfluence = 0
	ParticleEmitter.Rate = param_5
	ParticleEmitter.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, entityState[1]), NumberSequenceKeypoint.new(1, entityState[2]) })
	ParticleEmitter.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.2, 0.55), NumberSequenceKeypoint.new(1, 1) })
	ParticleEmitter.Lifetime = NumberRange.new(entityStateTable[1], entityStateTable[2])
	ParticleEmitter.Speed = NumberRange.new(value * 0.5, value)
	ParticleEmitter.SpreadAngle = Vector2.new(25, 25)
	ParticleEmitter.RotSpeed = NumberRange.new(-30, 30)
	ParticleEmitter.Rotation = NumberRange.new(0, 360)
	ParticleEmitter.Parent = param_2
	return ParticleEmitter
end

local function flipbook(param_6: userdata, param_7: string, value_2: number) --[[ Line: 417 ]]
	param_6.Texture = param_7
	param_6.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid4x4
	param_6.FlipbookMode = Enum.ParticleFlipbookMode.Loop
	param_6.FlipbookFramerate = NumberRange.new(value_2 - 2, value_2 + 2)
	param_6.FlipbookStartRandom = true
end

local function smokeColours(param_8: userdata) --[[ Line: 428 ]]
	--[[
	Upvalues:
		[1] = color_6
		[2] = color_7
	--]]
	return ColorSequence.new({ ColorSequenceKeypoint.new(0, param_8:Lerp(color_6, 0.12)), ColorSequenceKeypoint.new(0.25, param_8), ColorSequenceKeypoint.new(1, param_8:Lerp(color_7, 0.75)) })
end

local function strandColours(param_9: userdata) --[[ Line: 432 ]]
	--[[
	Upvalues:
		[1] = color_6
	--]]
	return ColorSequence.new({ ColorSequenceKeypoint.new(0, param_9:Lerp(color_6, 0.4)), ColorSequenceKeypoint.new(0.4, param_9:Lerp(color_6, 0.1)), ColorSequenceKeypoint.new(1, param_9) })
end

local function lineColours(param_10: userdata) --[[ Line: 437 ]]
	--[[
	Upvalues:
		[1] = color_6
	--]]
	return ColorSequence.new(param_10:Lerp(color_6, 0.5), param_10:Lerp(color_6, 0.15))
end

local function auraEmitter(param_11: userdata, param_12: string, value_3: number?, param_13: number) --[[ Line: 445 ]]
	local ParticleEmitter_2 = Instance.new("ParticleEmitter")

	if value_3 then
		ParticleEmitter_2.Texture = param_12
		ParticleEmitter_2.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid4x4
		ParticleEmitter_2.FlipbookMode = Enum.ParticleFlipbookMode.Loop
		ParticleEmitter_2.FlipbookFramerate = NumberRange.new(value_3 - 2, value_3 + 2)
		ParticleEmitter_2.FlipbookStartRandom = true
	else
		ParticleEmitter_2.Texture = param_12
	end

	ParticleEmitter_2.LightInfluence = 0
	ParticleEmitter_2.Rate = param_13
	ParticleEmitter_2.Shape = Enum.ParticleEmitterShape.Box
	ParticleEmitter_2.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
	ParticleEmitter_2.SpreadAngle = Vector2.new(180, 180)
	ParticleEmitter_2.LockedToPart = true
	ParticleEmitter_2.Rotation = NumberRange.new(0, 360)
	ParticleEmitter_2.Parent = param_11
	return ParticleEmitter_2
end

local flagTable = nil
local capturedVar_u_3 = {}
local flag_2 = false
local flag_3 = false

local function soft(value_4: number, value_5: number) --[[ Line: 484 ]]
	local v_4 = 0.5 - value_4 / value_5
	return math.clamp(v_4, 0, 1)
end

local function faceInk(value_6: number, value_7: number, value_8: number) --[[ Line: 488 ]]
	local amount = 0

	for index, entry in { 0.355, 0.645 } do
		if value_7 >= 0.425 then
			local value_9 = (value_6 - entry) / 0.075
			local value_10 = (value_7 - 0.43) / 0.035
			local value_11 = 1 - value_8
			local value_12 = value_9 * value_9 + value_10 * value_10
			value_10 = math.sqrt(value_12) - 1
			value_12 = 0.5 - math.abs(value_10) * 0.035 / 0.014
			value_10 = value_11 * math.clamp(value_12, 0, 1)
			amount = math.max(amount, value_10)
		end

		local value_10 = math.max(value_8, 0.03) * 0.085
		local value_12 = (value_6 - entry) / 0.06
		local value_11 = (value_7 - 0.45) / value_10
		local value_9 = value_12 * value_12 + value_11 * value_11
		value_12 = 0.5 - (math.sqrt(value_9) - 1) * math.min(value_10, 0.06) / 0.012
		value_10 = value_8 * math.clamp(value_12, 0, 1)
		value_12 = math.max(amount, value_10)
		value_10 = (value_6 - entry) / 0.12
		value_9 = (value_7 - 0.445) / 0.14
		value_11 = value_8 * 0.5
		local value_13 = value_10 * value_10 + value_9 * value_9
		value_10 = 1 - math.sqrt(value_13)
		value_13 = value_11 * math.clamp(value_10, 0, 1) ^ 0.6
		amount = math.max(value_12, value_13)
	end

	local value_13 = value_8 * 0.08 + 0.06
	local value_12 = value_8 * 0.095 + 0.007
	local value_11 = (value_6 - 0.5) / value_13
	local value_10 = (value_7 - 0.7) / value_12
	local value_9 = value_11 * value_11 + value_10 * value_10
	value_11 = 0.5 - (math.sqrt(value_9) - 1) * math.min(value_12, 0.07) / 0.01
	value_9 = math.clamp(value_11, 0, 1)
	value_11 = math.max(amount, value_9)
	value_9 = (value_6 - 0.5) / (value_13 * 1.6)
	value_13 = (value_7 - 0.7) / (value_12 * 1.6 + 0.02)
	value_12 = value_8 * 0.45
	amount = value_9 * value_9 + value_13 * value_13
	value_13 = 1 - math.sqrt(amount)
	amount = value_12 * math.clamp(value_13, 0, 1) ^ 0.6
	return math.max(value_11, amount)
end

local function makeFaces() --[[ Line: 512 ]]
	--[[
	Upvalues:
		[1] = flag_2
		[2] = faceInk
		[3] = AssetService
		[4] = capturedVar_u_3
		[5] = flagTable
		[6] = flag_3
	--]]
	if flag_2 then
		return
	else
		flag_2 = true
		local capturedVar_u_5 = {}
		local vector2 = Vector2.new(192, 192)

		local function v_10() --[[ Line: 519 ]]
			--[[
			Upvalues:
				[1] = faceInk
				[2] = AssetService
				[3] = vector2
				[4] = capturedVar_u_3
				[5] = capturedVar_u_5
			--]]
			for index_2 = 1, 8 do
				local value_14 = (index_2 - 1) / 7
				local v_6 = value_14 * value_14 * (3 - value_14 * 2)
				value_14 = buffer.create(147456)

				for index_3 = 0, 191 do
					local v_7 = (index_3 + 0.5) / 192

					for index_4 = 0, 191 do
						local value_15 = faceInk((index_4 + 0.5) / 192, v_7, v_6)

						if value_15 <= 0 then
							continue
						end

						local v_8 = (index_3 * 192 + index_4) * 4 + 3
						local v_9 = value_15 * 255 + 0.5
						value_15 = math.floor(v_9)
						buffer.writeu8(value_14, v_8, value_15)
					end

					if index_3 % 32 ~= 31 then
						continue
					end

					task.wait()
				end

				v_6 = AssetService:CreateEditableImage({
					["ColorSequence"] = nil,
					["Size"] = vector2
				})
				v_6:WritePixelsBuffer(Vector2.zero, vector2, value_14)
				table.insert(capturedVar_u_3, v_6)
				capturedVar_u_5[index_2] = Content.fromObject(v_6)
			end
		end

		local flag_4, v_11 = pcall(v_10)

		if flag_4 then
			flagTable = capturedVar_u_5
		else
			flag_3 = true
			warn("[ghost] her face couldn\'t be drawn, her old face instead: " .. tostring(v_11))
		end
	end
end

local function showFace(FaceShown, value_16: number) --[[ Line: 553 ]]
	--[[
	Upvalues:
		[1] = flagTable
		[2] = flag_3
	--]]
	local flag_5

	if flagTable then
		local value_17 = value_16 * (#v_1 - 1) + 0.5
		local v_12 = math.floor(value_17) + 1
		local v_13 = #v_1
		flag_5 = math.clamp(v_12, 1, v_13)
	else
		flag_5 = flag_3 and -1 or 0
	end

	if FaceShown.FaceShown ~= flag_5 then
		FaceShown.FaceShown = flag_5

		if v_1 and flag_5 > 0 then
			if pcall(function() --[[ Line: 561 ]]
				--[[
				Upvalues:
					[1] = FaceShown
					[2] = v_1
					[3] = flag_5
				--]]
				FaceShown.Face.TextureContent = v_1[flag_5]
			end) then
				return
			end

			flag_3 = true
			flagTable = nil
		end

		FaceShown.Face.Texture = flag_3 and value_16 >= 1 and "rbxassetid://16181283462" or ""
	end
end

local function build(param_14: userdata, param_15: userdata?) --[[ Line: 573 ]]
	--[[
	Upvalues:
		[1] = color
		[2] = color_2
		[3] = makeFaces
		[4] = configTable
		[5] = color_6
		[6] = color_3
		[7] = color_5
		[8] = FogHeight
		[9] = ReplicatedStorage
		[10] = color_4
		[11] = auraEmitter
		[12] = smokeColours
		[13] = strandColours
		[14] = v_u_1
	--]]
	local HumanoidRootPart_2 = param_14:WaitForChild("HumanoidRootPart", 5)

	if HumanoidRootPart_2 == nil or not HumanoidRootPart_2:IsA("BasePart") then
		return nil
	end

	local GhostBody = Instance.new("Model")
	GhostBody.Name = "GhostBody"
	local collection = {}

	local function add(Name: userdata, param_16: Vector2, param_17: number, param_18: number?, param_19: number?) --[[ Line: 581 ]]
		--[[
		Upvalues:
			[1] = GhostBody
			[2] = collection
		--]]
		Name.Transparency = param_17
		Name.Parent = GhostBody
		local stateTableData = {
			["GetServerTimeNow"] = nil,
			["now"] = nil,
			["Instance"] = nil,
			["new"] = nil,
			["Part"] = nil,
			["Name"] = nil,
			["Shape"] = nil,
			["Size"] = nil,
			["Part"] = Name,
			["At"] = param_16,
			["Arm"] = param_18,
			["Leg"] = param_19,
			["Head"] = (Name.Name == "Head" or Name.Name == "HeadCore") and true or Name.Name == "Hair",
			["Clear"] = param_17,
			["Colour"] = Name.Color,
			["Base"] = Name.Color
		}
		table.insert(collection, stateTableData)
	end

	local function r6(value_18: number, value_19: number, value_20: number) --[[ Line: 586 ]]
		return CFrame.new(value_18 * 1.5, value_19 * 1.5, value_20 * 1.5)
	end

	local Torso = Instance.new("Part")
	Torso.Name = "Torso"
	Torso.Size = Vector3.new(3, 3, 1.5)
	Torso.Color = color
	Torso.Material = Enum.Material.Neon
	Torso.Anchored = true
	Torso.CanCollide = false
	Torso.CanQuery = false
	Torso.CanTouch = false
	Torso.CastShadow = false
	add(Torso, CFrame.new(0, 0, 0), 0.5)
	local Head = Instance.new("Part")
	Head.Name = "Head"
	Head.Size = Vector3.new(3, 1.5, 1.5)
	Head.Color = color_2
	Head.Material = Enum.Material.Neon
	Head.Anchored = true
	Head.CanCollide = false
	Head.CanQuery = false
	Head.CanTouch = false
	Head.CastShadow = false
	Head.Material = Enum.Material.SmoothPlastic
	local SpecialMesh = Instance.new("SpecialMesh")
	SpecialMesh.MeshType = Enum.MeshType.Head
	SpecialMesh.Scale = Vector3.new(1.25, 1.25, 1.25)
	SpecialMesh.Parent = Head
	local face = Instance.new("Decal")
	face.Name = "face"
	face.Face = Enum.NormalId.Front
	face.Parent = Head
	task.spawn(makeFaces)
	add(Head, CFrame.new(0, 2.25, 0), 0.86)
	local v_14 = Vector3.new(1, 1, 1) * configTable.Across
	local partType = Enum.PartType.Ball
	local Voice = Instance.new("Part")
	Voice.Name = "Voice"

	if partType then
		Voice.Shape = partType
	end

	Voice.Size = v_14
	Voice.Color = color
	Voice.Material = Enum.Material.Neon
	Voice.Anchored = true
	Voice.CanCollide = false
	Voice.CanQuery = false
	Voice.CanTouch = false
	Voice.CastShadow = false
	Voice.Transparency = 1
	Voice.CFrame = CFrame.new(HumanoidRootPart_2.Position)
	Voice.Parent = GhostBody
	local Lines = Instance.new("ParticleEmitter")
	Lines.Name = "Lines"
	Lines.Texture = "rbxasset://textures/particles/sparkles_main.dds"
	local color_11 = color
	Lines.Color = ColorSequence.new(color_11:Lerp(color_6, 0.5), color_11:Lerp(color_6, 0.15))
	Lines.LightEmission = 0.9
	Lines.Brightness = configTable.Bright
	Lines.LightInfluence = 0
	Lines.Orientation = Enum.ParticleOrientation.VelocityParallel
	Lines.Squash = NumberSequence.new(-3)
	Lines.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, configTable.Size * 0.5), NumberSequenceKeypoint.new(0.2, configTable.Size), NumberSequenceKeypoint.new(1, configTable.Size * 0.3) })
	local v_15 = {}
	local new = NumberSequenceKeypoint.new
	local v_16 = configTable.Clear + 0.3
	__set_list(v_15, 1, {new(0, (math.min(1, v_16))), NumberSequenceKeypoint.new(0.15, configTable.Clear), NumberSequenceKeypoint.new(0.7, configTable.Clear + 0.15), NumberSequenceKeypoint.new(1, 1)})
	Lines.Transparency = NumberSequence.new(v_15)
	Lines.Speed = NumberRange.new(configTable.Speed[1], configTable.Speed[2])
	Lines.Lifetime = NumberRange.new(configTable.Life[1], configTable.Life[2])
	Lines.Rate = configTable.Rate
	Lines.Shape = Enum.ParticleEmitterShape.Sphere
	Lines.ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface
	Lines.ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward
	Lines.SpreadAngle = Vector2.new(configTable.Stray, configTable.Stray)
	Lines.Drag = 1.5
	Lines.Enabled = false
	Lines.Parent = Voice
	local partType_2 = Enum.PartType.Ball
	local HeadCore = Instance.new("Part")
	HeadCore.Name = "HeadCore"

	if partType_2 then
		HeadCore.Shape = partType_2
	end

	HeadCore.Size = Vector3.new(1.425, 1.425, 1.425)
	HeadCore.Color = color_3
	HeadCore.Material = Enum.Material.Neon
	HeadCore.Anchored = true
	HeadCore.CanCollide = false
	HeadCore.CanQuery = false
	HeadCore.CanTouch = false
	HeadCore.CastShadow = false
	add(HeadCore, CFrame.new(0, 2.25, 0), 0.78)
	local Hair = Instance.new("Part")
	Hair.Name = "Hair"
	Hair.Size = Vector3.new(0.2, 0.2, 0.2)
	Hair.Color = color_5
	Hair.Material = Enum.Material.Neon
	Hair.Anchored = true
	Hair.CanCollide = false
	Hair.CanQuery = false
	Hair.CanTouch = false
	Hair.CastShadow = false
	Hair.Material = Enum.Material.SmoothPlastic
	local SpecialMesh_2 = Instance.new("SpecialMesh")
	SpecialMesh_2.MeshType = Enum.MeshType.FileMesh
	SpecialMesh_2.MeshId = "rbxassetid://7244263007"
	SpecialMesh_2.TextureId = "rbxassetid://7244004449"
	SpecialMesh_2.Scale = Vector3.new(1.5, 1.5, 1.5)
	SpecialMesh_2.Parent = Hair
	add(Hair, CFrame.new(0.006150000030174851, 1.1128500401973724, 0.21150000393390656), 0)

	for index_5, entry_2 in { -1, 1 } do
		local v_17 = entry_2 < 0 and "Left Arm" or "Right Arm"
		local part_3 = Instance.new("Part")
		part_3.Name = v_17
		part_3.Size = Vector3.new(1.5, 3, 1.5)
		part_3.Color = color
		part_3.Material = Enum.Material.Neon
		part_3.Anchored = true
		part_3.CanCollide = false
		part_3.CanQuery = false
		part_3.CanTouch = false
		part_3.CastShadow = false
		local value_21 = entry_2 * 1.5
		add(part_3, CFrame.new(value_21 * 1.5, 0, 0), 0.5, entry_2)
		local v_18 = entry_2 < 0 and "Left Leg" or "Right Leg"
		local part_4 = Instance.new("Part")
		part_4.Name = v_18
		part_4.Size = Vector3.new(1.5, 3, 1.5)
		part_4.Color = color
		part_4.Material = Enum.Material.Neon
		part_4.Anchored = true
		part_4.CanCollide = false
		part_4.CanQuery = false
		part_4.CanTouch = false
		part_4.CastShadow = false
		local value_22 = entry_2 * 0.5
		add(part_4, CFrame.new(value_22 * 1.5, -3, 0), 0.65, nil, entry_2)
	end

	local size_2 = ReplicatedStorage:FindFirstChild(FogHeight.Claws.Name)

	if size_2 and size_2:IsA("BasePart") then
		for index_6, entry_3 in { -1, 1 } do
			local Claws = size_2:Clone()
			Claws.Name = "Claws"
			Claws.Size = size_2.Size * 1.5
			Claws.Color = color_4
			Claws.Material = Enum.Material.Neon
			local identity

			if entry_3 > 0 then
				identity = CFrame.Angles(0, math.rad(v_2.RightTurn), 0)
			else
				identity = CFrame.identity
			end

			local value_23 = entry_3 * v_2.At.X
			add(Claws, CFrame.new(value_23 * 1.5, v_2.At.Y * 1.5, v_2.At.Z * 1.5) * identity, 0, entry_3)
		end
	end

	local Cape_2 = FogHeight.Cape
	local flag_6

	if Cape_2.Worn then
		flag_6 = ReplicatedStorage:FindFirstChild(Cape_2.Name)
	else
		flag_6 = nil
	end

	if flag_6 then
		for index_7, entry_4 in flag_6:GetChildren() do
			if not entry_4:IsA("BasePart") then
				continue
			end

			local Cape = entry_4:Clone()
			Cape.Name = "Cape"
			Cape.Size = Cape_2.Size * 1.5
			Cape.Color = color
			Cape.Material = Enum.Material.Neon
			add(Cape, CFrame.new(Cape_2.At.X * 1.5, Cape_2.At.Y * 1.5, Cape_2.At.Z * 1.5), Cape_2.Clear)
		end
	end

	local Cloth = FogHeight.Cloth
	local v_19 = {}

	for index_8, collection_2 in collection do
		local Name_2 = collection_2.Part.Name

		if Name_2 ~= "Torso" and (Name_2 ~= "Left Arm" and (Name_2 ~= "Right Arm" and (Name_2 ~= "Left Leg" and Name_2 ~= "Right Leg"))) then
			continue
		end

		for index_9, entry_5 in Enum.NormalId:GetEnumItems() do
			local Texture = Instance.new("Texture")
			Texture.Texture = Cloth.Texture
			Texture.Face = entry_5
			Texture.StudsPerTileU = Cloth.Tile * 1.5
			Texture.StudsPerTileV = Cloth.Tile * 1.5
			Texture.Color3 = Cloth.Colour
			Texture.Transparency = Cloth.Clear
			Texture.Parent = collection_2.Part
			table.insert(v_19, Texture)
		end
	end

	local Aura = Instance.new("Part")
	Aura.Name = "Aura"
	Aura.Size = Vector3.new(5.6, 7.4, 2)
	Aura.Color = color
	Aura.Material = Enum.Material.Neon
	Aura.Anchored = true
	Aura.CanCollide = false
	Aura.CanQuery = false
	Aura.CanTouch = false
	Aura.CastShadow = false
	Aura.Transparency = 1
	Aura.CFrame = CFrame.new(HumanoidRootPart_2.Position)
	Aura.Parent = GhostBody
	local AuraCore = Instance.new("Part")
	AuraCore.Name = "AuraCore"
	AuraCore.Size = Vector3.new(1.8, 2.2, 0.8)
	AuraCore.Color = color
	AuraCore.Material = Enum.Material.Neon
	AuraCore.Anchored = true
	AuraCore.CanCollide = false
	AuraCore.CanQuery = false
	AuraCore.CanTouch = false
	AuraCore.CastShadow = false
	AuraCore.Transparency = 1
	AuraCore.CFrame = CFrame.new(HumanoidRootPart_2.Position)
	AuraCore.Parent = GhostBody
	local part_5 = auraEmitter(AuraCore, "rbxasset://textures/particles/smoke_main.dds", nil, 45)
	part_5.Color = smokeColours(color)
	part_5.LightEmission = 0.85
	part_5.ZOffset = -3
	part_5.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1.9), NumberSequenceKeypoint.new(0.4, 2.7), NumberSequenceKeypoint.new(1, 3.1) })
	part_5.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1),
		NumberSequenceKeypoint.new(0.25, 0.4),
		NumberSequenceKeypoint.new(0.7, 0.6),
		NumberSequenceKeypoint.new(1, 1)
	})
	part_5.Lifetime = NumberRange.new(0.45, 0.8)
	part_5.Speed = NumberRange.new(0.2, 0.7)
	part_5.Acceleration = Vector3.new(0, 1.2, 0)
	part_5.RotSpeed = NumberRange.new(-40, 40)
	local part_6 = auraEmitter(Aura, "rbxassetid://80238687840513", 16, 4)
	part_6.Color = strandColours(color)
	part_6.LightEmission = 1
	part_6.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.4, 1.75), NumberSequenceKeypoint.new(1, 2.25) })
	part_6.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1),
		NumberSequenceKeypoint.new(0.2, 0.5),
		NumberSequenceKeypoint.new(0.7, 0.75),
		NumberSequenceKeypoint.new(1, 1)
	})
	part_6.Lifetime = NumberRange.new(0.5, 0.9)
	part_6.Speed = NumberRange.new(0.3, 1)
	part_6.Acceleration = Vector3.new(0, 1.8, 0)
	part_6.RotSpeed = NumberRange.new(-60, 60)
	local PointLight = Instance.new("PointLight")
	PointLight.Color = Color3.fromRGB(160, 255, 196)
	PointLight.Range = 18
	PointLight.Brightness = 1.6
	PointLight.Shadows = false
	PointLight.Parent = Aura
	GhostBody.Parent = param_15 or v_u_1
	return {
		["Model"] = param_14,
		["Root"] = HumanoidRootPart_2,
		["Drawn"] = GhostBody,
		["Pieces"] = collection,
		["Face"] = face,
		["Textures"] = v_19,
		["Smoke"] = part_5,
		["Strands"] = part_6,
		["Aura"] = Aura,
		["AuraCore"] = AuraCore,
		["Voice"] = Voice,
		["Lines"] = Lines,
		["ScreamUntil"] = 0,
		["Light"] = PointLight,
		["Seen"] = 0,
		["Facing"] = Vector3.new(0, 0, -1),
		["Act"] = nil,
		["Clock"] = os.clock(),
		["Velocity"] = Vector3.new(0, 0, 0),
		["Tip"] = 0,
		["Roll"] = 0,
		["Twist"] = 0,
		["Head"] = 0,
		["Legs"] = 0.15,
		["Rage"] = 0,
		["RageShown"] = 0,
		["LightBase"] = PointLight.Color,
		["TipV"] = 0,
		["RollV"] = 0,
		["TwistV"] = 0,
		["HeadV"] = 0,
		["LegsV"] = 0,
		["Yaw"] = math.pi,
		["YawV"] = 0,
		["Look"] = nil,
		["FadePlan"] = nil,
		["FadeNext"] = nil,
		["FadeShown"] = 0,
		["Move"] = nil,
		["Offset"] = Vector3.new(0, 0, 0),
		["OffsetV"] = Vector3.new(0, 0, 0),
		["FaceShown"] = 0,
		["Arms"] = {
			[-1] = {
				["Attachment"] = 0,
				["Once"] = 0.14,
				["onHead"] = 0,
				["voiceAt"] = 0,
				["TweenInfo"] = 0,
				["Create"] = 0,
				["Play"] = 0,
				["Sounds"] = 0
			},
			[1] = {
				["Attachment"] = 0,
				["Once"] = 0.14,
				["onHead"] = 0,
				["voiceAt"] = 0,
				["TweenInfo"] = 0,
				["Create"] = 0,
				["Play"] = 0,
				["Sounds"] = 0
			}
		}
	}
end

local function soundAt(param_20, param_21: vector, param_22: number, param_23: number?, param_24: number?) --[[ Line: 748 ]]
	--[[
	Upvalues:
		[1] = TempleExit
		[2] = Sounds
	--]]
	if TempleExit.active() then
		return nil
	else
		return Sounds.play(param_20, param_21, param_22, param_23 or 0.06, param_24)
	end
end

local function onHead(Parent: userdata?) --[[ Line: 762 ]]
	--[[
	Upvalues:
		[1] = Drawn
	--]]
	local Pieces = Drawn

	if Parent == nil or Pieces == nil then
		return Parent
	end

	local part_7 = nil

	for index_10, part_8 in Pieces.Pieces do
		if part_8.Part.Name ~= "Head" then
			continue
		end

		part_7 = part_8.Part
		break
	end

	if part_7 == nil or part_7.Parent == nil then
		return Parent
	end

	local Parent_2 = Parent.Parent
	Parent.Parent = part_7

	if Parent_2 and Parent_2:IsA("Attachment") then
		Parent_2:Destroy()
	end

	Parent.Ended:Once(function() --[[ Line: 782 ]]
		--[[
		Upvalues:
			[1] = Parent
		--]]
		Parent:Destroy()
	end)
	task.delay(12, function() --[[ Line: 785 ]]
		--[[
		Upvalues:
			[1] = Parent
		--]]
		if Parent.Parent then
			Parent:Destroy()
		end
	end)
	return Parent
end

local function voiceAt(param_25, param_26: vector, param_27: number, param_28: number?, param_29: number?) --[[ Line: 794 ]]
	--[[
	Upvalues:
		[1] = onHead
		[2] = soundAt
	--]]
	return onHead(soundAt(param_25, param_26, param_27, param_28, param_29))
end

local function scream(value_24: number, param_30: vector, param_31: number, value_25: number, value_26: number?, param_32: number?, value_27: number?) --[[ Line: 806 ]]
	--[[
	Upvalues:
		[1] = FogHeight
		[2] = onHead
		[3] = soundAt
		[4] = TweenService
	--]]
	local v_20 = value_25 - (FogHeight.Sounds.Onset[value_24] or 0) / (value_27 or 1)
	local value_28 = math.max(0, v_20)

	local function play() --[[ Line: 809 ]]
		--[[
		Upvalues:
			[1] = value_24
			[2] = param_30
			[3] = param_31
			[4] = param_32
			[5] = value_27
			[6] = onHead
			[7] = soundAt
			[8] = value_26
			[9] = value_28
			[10] = TweenService
		--]]
		local Parent_3 = onHead(soundAt(value_24, param_30, param_31, param_32, value_27))

		if Parent_3 and value_26 then
			local v_21 = value_26 - value_28
			task.delay(math.max(0, v_21), function() --[[ Line: 812 ]]
				--[[
				Upvalues:
					[1] = Parent_3
					[2] = TweenService
				--]]
				if Parent_3.Parent then
					TweenService:Create(Parent_3, TweenInfo.new(0.5), {
						["new"] = 0
					}):Play()
				end
			end)
		end
	end

	if value_28 > 0 then
		task.delay(value_28, play)
	else
		play()
	end
end

local function anchorAt(param_33: vector, param_34: number) --[[ Line: 828 ]]
	--[[
	Upvalues:
		[1] = color
		[2] = GhostSky
		[3] = v_u_1
	--]]
	local Burst = Instance.new("Part")
	Burst.Name = "Burst"
	Burst.Size = Vector3.new(0.2, 0.2, 0.2)
	Burst.Color = color
	Burst.Material = Enum.Material.Neon
	Burst.Anchored = true
	Burst.CanCollide = false
	Burst.CanQuery = false
	Burst.CanTouch = false
	Burst.CastShadow = false
	Burst.Transparency = 1
	Burst.CFrame = CFrame.new(param_33)
	Burst.Parent = GhostSky or v_u_1
	task.delay(param_34, function() --[[ Line: 833 ]]
		--[[
		Upvalues:
			[1] = Burst
		--]]
		Burst:Destroy()
	end)
	return Burst
end

local function puff(param_35: vector, param_36: userdata, value_29: number, entityStateState, value_30: number, value_31: number, size_3: vector?) --[[ Line: 846 ]]
	--[[
	Upvalues:
		[1] = anchorAt
		[2] = smokeColours
		[3] = strandColours
	--]]
	local capturedVar_u_22 = anchorAt(param_35, value_30 + 0.2)

	if size_3 then
		capturedVar_u_22.Size = size_3
	end

	local function shaped(gui: userdata) --[[ Line: 851 ]]
		--[[
		Upvalues:
			[1] = size_3
			[2] = capturedVar_u_22
		--]]
		gui.LightInfluence = 0
		gui.Rate = 0
		gui.SpreadAngle = Vector2.new(180, 180)
		gui.Rotation = NumberRange.new(0, 360)

		if size_3 then
			gui.Shape = Enum.ParticleEmitterShape.Sphere
			gui.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
			gui.ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward
		end

		gui.Parent = capturedVar_u_22
	end

	local ParticleEmitter_3 = Instance.new("ParticleEmitter")
	ParticleEmitter_3.Texture = "rbxassetid://72774613194583"
	ParticleEmitter_3.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid4x4
	ParticleEmitter_3.FlipbookMode = Enum.ParticleFlipbookMode.Loop
	ParticleEmitter_3.FlipbookFramerate = NumberRange.new(10, 14)
	ParticleEmitter_3.FlipbookStartRandom = true
	ParticleEmitter_3.Color = smokeColours(param_36)
	ParticleEmitter_3.LightEmission = 0.6
	ParticleEmitter_3.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, entityStateState[1] * 0.6), NumberSequenceKeypoint.new(0.25, entityStateState[1] + (entityStateState[2] - entityStateState[1]) * 0.6), NumberSequenceKeypoint.new(1, entityStateState[2]) })
	ParticleEmitter_3.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.65),
		NumberSequenceKeypoint.new(0.12, 0.4),
		NumberSequenceKeypoint.new(0.6, 0.7),
		NumberSequenceKeypoint.new(1, 1)
	})
	ParticleEmitter_3.Lifetime = NumberRange.new(value_30 * 0.6, value_30)
	ParticleEmitter_3.Speed = NumberRange.new(value_31 * 0.4, value_31 * 1.6)
	ParticleEmitter_3.Drag = 2.2
	ParticleEmitter_3.Acceleration = Vector3.new(0, 1.2, 0)
	ParticleEmitter_3.RotSpeed = NumberRange.new(-50, 50)
	shaped(ParticleEmitter_3)
	ParticleEmitter_3:Emit(value_29)
	local ParticleEmitter_4 = Instance.new("ParticleEmitter")
	ParticleEmitter_4.Texture = "rbxassetid://80238687840513"
	ParticleEmitter_4.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid4x4
	ParticleEmitter_4.FlipbookMode = Enum.ParticleFlipbookMode.Loop
	ParticleEmitter_4.FlipbookFramerate = NumberRange.new(14, 18)
	ParticleEmitter_4.FlipbookStartRandom = true
	ParticleEmitter_4.Color = strandColours(param_36)
	ParticleEmitter_4.LightEmission = 1
	ParticleEmitter_4.ZOffset = 0.5
	ParticleEmitter_4.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, entityStateState[1] * 0.4), NumberSequenceKeypoint.new(0.3, entityStateState[1] * 0.8), NumberSequenceKeypoint.new(1, entityStateState[2] * 0.8) })
	ParticleEmitter_4.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.7),
		NumberSequenceKeypoint.new(0.15, 0.15),
		NumberSequenceKeypoint.new(0.6, 0.45),
		NumberSequenceKeypoint.new(1, 1)
	})
	ParticleEmitter_4.Lifetime = NumberRange.new(value_30 * 0.35, value_30 * 0.7)
	ParticleEmitter_4.Speed = NumberRange.new(value_31 * 0.6, value_31 * 1.6)
	ParticleEmitter_4.Drag = 3
	ParticleEmitter_4.Acceleration = Vector3.new(0, 2.4, 0)
	ParticleEmitter_4.RotSpeed = NumberRange.new(-80, 80)
	shaped(ParticleEmitter_4)
	local v_23 = value_29 * 0.6
	ParticleEmitter_4:Emit((math.ceil(v_23)))
end

local function sparks(param_37: vector, param_38: userdata, param_39: number, value_32: number) --[[ Line: 897 ]]
	--[[
	Upvalues:
		[1] = color_6
		[2] = anchorAt
	--]]
	local ParticleEmitter_5 = Instance.new("ParticleEmitter")
	ParticleEmitter_5.Texture = "rbxasset://textures/particles/sparkles_main.dds"
	ParticleEmitter_5.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, param_38:Lerp(color_6, 0.75)), ColorSequenceKeypoint.new(0.35, param_38:Lerp(color_6, 0.25)), ColorSequenceKeypoint.new(1, param_38) })
	ParticleEmitter_5.LightEmission = 1
	ParticleEmitter_5.Brightness = 2.5
	ParticleEmitter_5.LightInfluence = 0
	ParticleEmitter_5.Rate = 0
	ParticleEmitter_5.SpreadAngle = Vector2.new(180, 180)
	ParticleEmitter_5.Speed = NumberRange.new(value_32 * 0.55, value_32 * 1.65)
	ParticleEmitter_5.Drag = 4
	ParticleEmitter_5.Acceleration = Vector3.new(0, -18, 0)
	ParticleEmitter_5.Lifetime = NumberRange.new(0.25, 0.5)
	ParticleEmitter_5.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.3), NumberSequenceKeypoint.new(1, 0) })
	ParticleEmitter_5.Squash = NumberSequence.new(-3)
	ParticleEmitter_5.Orientation = Enum.ParticleOrientation.VelocityParallel
	ParticleEmitter_5.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.6, 0.1), NumberSequenceKeypoint.new(1, 1) })
	ParticleEmitter_5.Parent = anchorAt(param_37, 0.7)
	ParticleEmitter_5:Emit(param_39)
end

local flagState = nil
local collectionTable = {}
local flag_7 = false

local function makeSlashFrames() --[[ Line: 951 ]]
	--[[
	Upvalues:
		[1] = flag_7
		[2] = FogHeight
		[3] = AssetService
		[4] = collectionTable
		[5] = flagState
	--]]
	if flag_7 then
		return
	else
		flag_7 = true
		local Slash_3 = FogHeight.Slash
		local capturedVar_u_24 = {}
		local vector2_2 = Vector2.new(16, 64)
		local capturedVar_u_25 = buffer.create(4096)

		local function v_29() --[[ Line: 960 ]]
			--[[
			Upvalues:
				[1] = Slash_3
				[2] = AssetService
				[3] = vector2_2
				[4] = capturedVar_u_25
				[5] = collectionTable
				[6] = capturedVar_u_24
			--]]
			for index_11 = 1, Slash_3.Frames do
				local value_33 = Slash_3.Time * (index_11 - 1) / (Slash_3.Frames - 1)
				local value_34 = (value_33 - Slash_3.BlackHold) / (Slash_3.BlackGone - Slash_3.BlackHold)
				local value_35 = 1 - math.clamp(value_34, 0, 1)
				value_34 = AssetService:CreateEditableImage({
					["Shape"] = nil,
					["Size"] = vector2_2
				})

				for index_12 = 0, 63 do
					local value_36 = 1 - (index_12 + 0.5) / 64
					local value_37 = (value_33 - Slash_3.Reveal * value_36) / 0.01 + 1
					local value_38 = math.clamp(value_37, 0, 1)
					value_37 = math.pi * value_36
					value_36 = math.sin(value_37) ^ 0.6 * 0.52

					for index_13 = 0, 15 do
						value_37 = (index_13 + 0.5) / 16 - 0.5
						local value_39 = math.abs(value_37) * 2 - 0.45
						value_37 = math.abs(value_39) / value_36
						local value_40 = value_37 >= 1 and 0 or (1 - value_37 * value_37) ^ 0.6 * value_38 * value_35 * Slash_3.Dark
						value_37 = (index_12 * 16 + index_13) * 4
						local v_26 = capturedVar_u_25
						buffer.writeu8(v_26, value_37, 0)
						v_26 = capturedVar_u_25
						local v_27 = value_37 + 1
						buffer.writeu8(v_26, v_27, 0)
						v_26 = value_37 + 2
						buffer.writeu8(capturedVar_u_25, v_26, 0)
						v_26 = value_37 + 3
						value_37 = value_40 * 255 + 0.5
						local v_28 = math.floor(value_37)
						buffer.writeu8(capturedVar_u_25, v_26, v_28)
					end
				end

				value_34:WritePixelsBuffer(Vector2.zero, vector2_2, capturedVar_u_25)
				table.insert(collectionTable, value_34)
				table.insert(capturedVar_u_24, Content.fromObject(value_34))

				if index_11 % 4 ~= 0 then
					continue
				end

				task.wait()
			end
		end

		local flag_8, v_30 = pcall(v_29)

		if flag_8 then
			flagState = capturedVar_u_24
		else
			warn("Ghost: her claw\'s black marks have no pictures on this device: " .. tostring(v_30))

			for index_14, collection_3 in collectionTable do
				collection_3:Destroy()
			end

			table.clear(collectionTable)
		end
	end
end

local function strokeAt(value_41: number, value_42: number) --[[ Line: 1003 ]]
	--[[
	Upvalues:
		[1] = FogHeight
	--]]
	local Slash_4 = FogHeight.Slash
	local value_43 = value_41 - Slash_4.Reveal * value_42
	local value_44 = value_43 / 0.01 + 1
	local value_45 = math.clamp(value_44, 0, 1)
	value_44 = (value_41 - Slash_4.RedHold) / (Slash_4.RedGone - Slash_4.RedHold)
	local value_46 = 1 - math.clamp(value_44, 0, 1)
	value_44 = -math.max(value_43, 0) / Slash_4.Cool
	local v_31 = math.exp(value_44)
	value_44 = -math.max(value_43, 0) / (Slash_4.Cool * 2.5)
	value_43 = math.exp(value_44)
	value_44 = Slash_4.Deep:Lerp(Slash_4.Red, value_43)
	return value_45 * value_46, value_44, value_44:Lerp(Slash_4.Hot, v_31)
end

local function strokeBeams(param_40: userdata, value_47: number) --[[ Line: 1024 ]]
	--[[
	Upvalues:
		[1] = FogHeight
	--]]
	local Slash_5 = FogHeight.Slash
	local value_48 = value_47 * 2.08
	local value_49 = value_47 * 1.5028

	local function attachment_2(value_50: number) --[[ Line: 1028 ]]
		--[[
		Upvalues:
			[1] = value_48
			[2] = value_49
			[3] = param_40
		--]]
		local attachment = Instance.new("Attachment")
		local v_32 = value_48 * math.sin(value_50)
		local v_33 = value_49 - value_48 * math.cos(value_50)
		local vector3 = Vector3.new(v_32, 0, v_33)
		v_33 = math.cos(value_50)
		v_32 = math.sin(value_50)
		local vector3_2 = Vector3.new(v_33, 0, v_32)
		v_33 = math.sin(value_50)
		v_32 = -math.cos(value_50)
		attachment.CFrame = CFrame.fromMatrix(vector3, vector3_2, (Vector3.new(v_33, 0, v_32)))
		attachment.Parent = param_40
		return attachment
	end

	local entryTable = {}
	local attachment_3 = Instance.new("Attachment")
	local v_34 = value_48 * -0.9238795325112867
	local v_35 = value_49 - value_48 * 0.38268343236508984
	attachment_3.CFrame = CFrame.fromMatrix(Vector3.new(v_34, 0, v_35), Vector3.new(0.38268343, 0, -0.9238795), Vector3.new(-0.9238795, 0, -0.38268343))
	attachment_3.Parent = param_40
	local attachment_4 = Instance.new("Attachment")
	local v_36 = value_48 * 0
	local v_37 = value_49 - value_48 * 1
	attachment_4.CFrame = CFrame.fromMatrix(Vector3.new(v_36, 0, v_37), Vector3.new(1, 0, 0), Vector3.new(0, 0, -1))
	attachment_4.Parent = param_40
	local attachment_5 = Instance.new("Attachment")
	local v_38 = value_48 * 0.9238795325112867
	local v_39 = value_49 - value_48 * 0.38268343236508984
	attachment_5.CFrame = CFrame.fromMatrix(Vector3.new(v_38, 0, v_39), Vector3.new(0.38268343, 0, 0.9238795), Vector3.new(0.9238795, 0, -0.38268343))
	attachment_5.Parent = param_40
	__set_list(entryTable, 1, {attachment_3, attachment_4, attachment_5})
	local v_40 = value_48 * 0.4044622448097899
	local v_41 = {}

	for index_15, entry_6 in { "Glow", "Core" } do
		for index_16 = 1, 2 do
			local Beam = Instance.new("Beam")
			Beam.Attachment0 = entryTable[index_16]
			Beam.Attachment1 = entryTable[index_16 + 1]
			Beam.CurveSize0 = v_40
			Beam.CurveSize1 = v_40
			Beam.FaceCamera = true
			Beam.Segments = 16
			Beam.LightEmission = 1
			Beam.LightInfluence = 0
			Beam.Brightness = Slash_5.Stroke[entry_6].Brightness
			Beam.ZOffset = entry_6 == "Core" and 0.1 or 0
			Beam.Width0 = 0
			Beam.Width1 = 0
			Beam.Transparency = NumberSequence.new(1)
			Beam.Parent = param_40
			local stateTableTable = {
				["NumberSequenceKeypoint"] = nil,
				["FlipbookStartRandom"] = nil,
				["flipbook"] = nil,
				["ColorSequenceKeypoint"] = nil,
				["Lerp"] = nil,
				["Beam"] = Beam,
				["From"] = (index_16 - 1) / 2,
				["To"] = index_16 / 2,
				["Layer"] = entry_6,
				["Scale"] = value_47
			}
			table.insert(v_41, stateTableTable)
		end
	end

	return v_41
end

local function strokesAt(collection_4, value_51: number) --[[ Line: 1062 ]]
	--[[
	Upvalues:
		[1] = FogHeight
		[2] = strokeAt
	--]]
	local Slash_6 = FogHeight.Slash
	local value_52 = value_51 - Slash_6.Reveal
	local value_53 = -math.max(value_52, 0) / (Slash_6.Cool * 2)
	value_52 = math.exp(value_53) * 0.4 + 0.6

	for index_17, collection_5 in collection_4 do
		local v_42 = {}
		local v_43 = {}

		for index_18 = 0, 11 do
			local value_54 = index_18 / 11
			local value_55, v_45, v_45 = strokeAt(value_51, collection_5.From + (collection_5.To - collection_5.From) * value_54)
			local v_46 = 1 - value_55 * (1 - v_3.Clear)
			table.insert(v_42, NumberSequenceKeypoint.new(value_54, v_46))
			local v_47 = collection_5.Layer == "Core"
			table.insert(v_43, ColorSequenceKeypoint.new(value_54, v_45))
		end

		collection_5.Beam.Transparency = NumberSequence.new(v_42)
		collection_5.Beam.Color = ColorSequence.new(v_43)
		local v_48 = Slash_6.Stroke.Width * Slash_6.Stroke[collection_5.Layer].Width * collection_5.Scale * value_52
		collection_5.Beam.Width0 = collection_5.From == 0 and 0 or v_48
		collection_5.Beam.Width1 = collection_5.From ~= 0 and 0 or v_48
	end
end

local value_56 = CFrame.Angles(0, 0, -(math.pi / 2))

local function facingCamera(value_57: vector, X: vector) --[[ Line: 1107 ]]
	local v_49 = workspace.CurrentCamera

	if v_49 then
		local vector3_3 = v_49.CFrame.Position - value_57
	else
		local vector3_3 = X
	end

	v_49 = vector3_3.X
	local Z = vector3_3.Z
	local vector3_3 = Vector3.new(v_49, 0, Z)

	if vector3_3.Magnitude < 0.05 then
		local vector3_4 = Vector3.new(X.X, 0, X.Z)
		local vector3_5 = vector3_4.Magnitude < 0.05 and Vector3.new(0, 0, 1) or vector3_4
	end

	return CFrame.lookAt(value_57, value_57 + vector3_3.Unit)
end

local function behind(gui_2: Vector2) --[[ Line: 1129 ]]
	--[[
	Upvalues:
		[1] = FogHeight
	--]]
	local camera = workspace.CurrentCamera

	if camera == nil then
		return gui_2
	end

	local position = camera.CFrame.Position
	return CFrame.new(position + (gui_2.Position - position) * FogHeight.Slash.Behind) * gui_2.Rotation
end

local function mirrored(XVector: Vector2) --[[ Line: 1141 ]]
	local function flip(X_2: vector) --[[ Line: 1142 ]]
		local v_50 = -X_2.X
		return Vector3.new(v_50, X_2.Y, X_2.Z)
	end

	local position_2 = XVector.Position
	local v_51 = -position_2.X
	local vector3_6 = Vector3.new(v_51, position_2.Y, position_2.Z)
	local XVector_2 = XVector.XVector
	local v_52 = -XVector_2.X
	local vector3_7 = Vector3.new(v_52, XVector_2.Y, XVector_2.Z)
	local YVector = XVector.YVector
	v_52 = -YVector.X
	local v_53 = -Vector3.new(v_52, YVector.Y, YVector.Z)
	local ZVector = XVector.ZVector
	v_52 = -ZVector.X
	return CFrame.fromMatrix(vector3_6, vector3_7, v_53, (Vector3.new(v_52, ZVector.Y, ZVector.Z)))
end

local function holder(param_41: string, cframe: Vector2, size_4: vector, param_42: number) --[[ Line: 1149 ]]
	--[[
	Upvalues:
		[1] = GhostSky
		[2] = v_u_1
	--]]
	local color_12, flag_58 = Color3.new(1, 1, 1)
	local part_9 = Instance.new("Part")
	part_9.Name = param_41

	if flag_58 then
		part_9.Shape = flag_58
	end

	part_9.Size = size_4
	part_9.Color = color_12
	part_9.Material = Enum.Material.Neon
	part_9.Anchored = true
	part_9.CanCollide = false
	part_9.CanQuery = false
	part_9.CanTouch = false
	part_9.CastShadow = false
	part_9.Transparency = 1
	part_9.CFrame = cframe
	part_9.Parent = GhostSky or v_u_1
	task.delay(param_42, function() --[[ Line: 1154 ]]
		--[[
		Upvalues:
			[1] = part_9
		--]]
		part_9:Destroy()
	end)
	return part_9
end

local function slashBurst(param_43: Vector2) --[[ Line: 1164 ]]
	--[[
	Upvalues:
		[1] = FogHeight
		[2] = holder
	--]]
	local Burst_2 = FogHeight.Slash.Burst
	local ParticleEmitter_6 = Instance.new("ParticleEmitter")
	ParticleEmitter_6.Texture = "rbxasset://textures/particles/sparkles_main.dds"
	ParticleEmitter_6.Color = ColorSequence.new(Burst_2.Colour, Burst_2.Fade)
	ParticleEmitter_6.LightEmission = 1
	ParticleEmitter_6.Brightness = Burst_2.Brightness
	ParticleEmitter_6.LightInfluence = 0
	ParticleEmitter_6.Rate = 0
	ParticleEmitter_6.Shape = Enum.ParticleEmitterShape.Box
	ParticleEmitter_6.EmissionDirection = Enum.NormalId.Top
	ParticleEmitter_6.SpreadAngle = Vector2.new(180, 0)
	ParticleEmitter_6.Speed = NumberRange.new(Burst_2.Speed[1], Burst_2.Speed[2])
	ParticleEmitter_6.Drag = Burst_2.Drag
	local v_55 = -Burst_2.Gravity
	ParticleEmitter_6.Acceleration = Vector3.new(0, v_55, 0)
	ParticleEmitter_6.Lifetime = NumberRange.new(Burst_2.Life[1], Burst_2.Life[2])
	ParticleEmitter_6.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, Burst_2.Size), NumberSequenceKeypoint.new(1, 0) })
	ParticleEmitter_6.Squash = NumberSequence.new(Burst_2.Stretch)
	ParticleEmitter_6.Orientation = Enum.ParticleOrientation.VelocityParallel
	ParticleEmitter_6.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.6, 0.1), NumberSequenceKeypoint.new(1, 1) })
	ParticleEmitter_6.Parent = holder("SlashBurst", param_43, Vector3.new(Burst_2.Spread, Burst_2.Spread, 0.05), Burst_2.Life[2] + 0.2)
	ParticleEmitter_6:Emit(Burst_2.Count)
end

local function slashHaze(value_58: Vector2) --[[ Line: 1189 ]]
	--[[
	Upvalues:
		[1] = FogHeight
		[2] = holder
	--]]
	local Haze = FogHeight.Slash.Haze
	local ParticleEmitter_7 = Instance.new("ParticleEmitter")
	ParticleEmitter_7.Texture = "rbxasset://textures/particles/smoke_main.dds"
	ParticleEmitter_7.Color = ColorSequence.new(Haze.Colour)
	ParticleEmitter_7.LightEmission = 1
	ParticleEmitter_7.Brightness = Haze.Brightness
	ParticleEmitter_7.LightInfluence = 0
	ParticleEmitter_7.Rate = 0
	ParticleEmitter_7.Speed = NumberRange.new(0)
	ParticleEmitter_7.Lifetime = NumberRange.new(Haze.Life)
	ParticleEmitter_7.Size = NumberSequence.new(Haze.Size, Haze.Size * 1.15)
	ParticleEmitter_7.Transparency = NumberSequence.new(Haze.Clear, 1)
	ParticleEmitter_7.Rotation = NumberRange.new(0, 360)
	ParticleEmitter_7.ZOffset = -1
	ParticleEmitter_7.Parent = holder("SlashHaze", value_58 * CFrame.new(0, 0, 0.3), Vector3.new(0.2, 0.2, 0.2), Haze.Life + 0.2)
	ParticleEmitter_7:Emit(Haze.Count)
end

local function slashSmoke(param_44: vector) --[[ Line: 1209 ]]
	--[[
	Upvalues:
		[1] = FogHeight
		[2] = holder
	--]]
	local Smoke = FogHeight.Slash.Smoke
	local ParticleEmitter_8 = Instance.new("ParticleEmitter")
	ParticleEmitter_8.Texture = "rbxasset://textures/particles/smoke_main.dds"
	ParticleEmitter_8.Color = ColorSequence.new(Smoke.Colour)
	ParticleEmitter_8.LightEmission = 0
	ParticleEmitter_8.LightInfluence = 0.3
	ParticleEmitter_8.Rate = 0
	ParticleEmitter_8.EmissionDirection = Enum.NormalId.Top
	ParticleEmitter_8.SpreadAngle = Vector2.new(25, 25)
	ParticleEmitter_8.Speed = NumberRange.new(Smoke.Rise * 0.5, Smoke.Rise)
	ParticleEmitter_8.Acceleration = Vector3.new(0, Smoke.Rise, 0)
	ParticleEmitter_8.Drag = 2
	ParticleEmitter_8.Lifetime = NumberRange.new(Smoke.Life[1], Smoke.Life[2])
	ParticleEmitter_8.Size = NumberSequence.new(Smoke.Size[1], Smoke.Size[2])
	ParticleEmitter_8.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.15, Smoke.Clear), NumberSequenceKeypoint.new(1, 1) })
	ParticleEmitter_8.Rotation = NumberRange.new(0, 360)
	ParticleEmitter_8.RotSpeed = NumberRange.new(-40, 40)
	ParticleEmitter_8.Parent = holder("SlashSmoke", CFrame.new(param_44), Vector3.new(0.4, 0.4, 0.4), Smoke.Life[2] + 0.2)
	ParticleEmitter_8:Emit(Smoke.PerClaw)
end

local function slash(gui_3: userdata, param_45: vector, flag_9: boolean, param_46: vector, value_59: vector?, param_47: Vector2?) --[[ Line: 1231 ]]
	--[[
	Upvalues:
		[1] = FogHeight
		[2] = flagState
		[3] = makeSlashFrames
		[4] = facingCamera
		[5] = mirrored
		[6] = GhostSky
		[7] = v_u_1
		[8] = holder
		[9] = strokeBeams
		[10] = RunService
		[11] = slashHaze
		[12] = slashBurst
		[13] = value_56
		[14] = slashSmoke
		[15] = strokesAt
	--]]
	local Slash_7 = FogHeight.Slash

	if flagState == nil then
		task.spawn(makeSlashFrames)
	end

	local amount_2 = 0

	local function along(XVector_3: Vector2) --[[ Line: 1247 ]]
		--[[
		Upvalues:
			[1] = value_59
			[2] = amount_2
		--]]
		if value_59 then
			local value_60 = value_59:Dot(XVector_3.XVector)
			local value_61 = value_59:Dot(XVector_3.YVector)

			if value_60 * value_60 + value_61 * value_61 > 0.04 * value_59:Dot(value_59) then
				local v_56 = -value_61
				amount_2 = math.atan2(value_60, v_56)
			end
		end

		return XVector_3 * CFrame.Angles(0, 0, amount_2)
	end

	local value_62 = along(param_47 or facingCamera(param_45, param_46))
	local value_63 = (#Slash_7.Claws - 1) * Slash_7.Stagger + Slash_7.Time
	local collectionState = {}

	for index_19, Scale in Slash_7.Claws do
		local At

		if flag_9 then
			At = mirrored(Scale.At)
		else
			At = Scale.At
		end

		local value_64 = CFrame.new(0, 0, Slash_7.Back) * At
		local v_57 = value_62 * At
		local value_65 = 1.1780972450961724 * (2 * Slash_7.Smoke.Along - 1)
		local value_66 = 2.08 * Scale.Scale
		local value_67 = 1.5028 * Scale.Scale
		local v_58 = value_66 * math.sin(value_65)
		local v_59 = value_67 - value_66 * math.cos(value_65)
		local vector3_8 = Vector3.new(v_58, 0, v_59)
		local SlashMark = gui_3:Clone()
		SlashMark.Name = "SlashMark"
		SlashMark.Anchored = true
		SlashMark.CanCollide = false
		SlashMark.CanQuery = false
		SlashMark.CanTouch = false
		SlashMark.CastShadow = false
		SlashMark.Material = Enum.Material.SmoothPlastic
		local value_68 = gui_3.Size * Scale.Scale * Slash_7.Grow * Slash_7.Behind
		SlashMark.Size = value_68 * Vector3.new(1, Slash_7.Thick, 1)
		local gui_4 = value_62 * value_64
		local camera_2 = workspace.CurrentCamera

		if camera_2 ~= nil then
			local position_3 = camera_2.CFrame.Position
			local v_60 = CFrame.new(position_3 + (gui_4.Position - position_3) * FogHeight.Slash.Behind) * gui_4.Rotation
		end

		SlashMark.CFrame = gui_4
		local color_13

		if entry_19 then
			color_13 = Color3.new(1, 1, 1)
		else
			color_13 = Color3.new(0, 0, 0)
		end

		SlashMark.Color = color_13
		SlashMark.Transparency = 1
		SlashMark.Parent = GhostSky or v_u_1
		local v_61 = holder("SlashStroke", v_57, Vector3.new(0.2, 0.2, 0.2), value_63 + 0.1)
		local state_table_2 = {
			["Volume"] = nil,
			["ShapeStyle"] = nil,
			["Shape"] = nil,
			["LockedToPart"] = nil,
			["auraEmitter"] = nil,
			["math"] = nil,
			["clamp"] = nil,
			["soft"] = 0,
			["Mark"] = SlashMark,
			["Holder"] = v_61,
			["At"] = At,
			["MarkAt"] = value_64,
			["Puff"] = vector3_8,
			["Strokes"] = strokeBeams(v_61, Scale.Scale),
			["Start"] = (index_19 - 1) * Slash_7.Stagger
		}
		table.insert(collectionState, state_table_2)
	end

	local PointLight_2 = Instance.new("PointLight")
	PointLight_2.Color = Slash_7.Light.Colour
	PointLight_2.Range = Slash_7.Light.Range
	PointLight_2.Brightness = 0
	PointLight_2.Shadows = false
	PointLight_2.Parent = holder("SlashLight", value_62, Vector3.new(0.2, 0.2, 0.2), value_63 + 0.1)
	local value_69 = os.clock()
	local flag_10 = false
	local flag_11 = false
	local flag_12 = false
	local capturedVar_u_62 = nil
	capturedVar_u_62 = RunService.RenderStepped:Connect(function() --[[ Line: 1296 ]]
		--[[
		Upvalues:
			[1] = value_69
			[2] = along
			[3] = param_47
			[4] = facingCamera
			[5] = param_45
			[6] = param_46
			[7] = collectionState
			[8] = FogHeight
			[9] = flag_10
			[10] = Slash_7
			[11] = slashHaze
			[12] = flag_11
			[13] = slashBurst
			[14] = value_56
			[15] = flag_12
			[16] = slashSmoke
			[17] = PointLight_2
			[18] = strokesAt
			[19] = entry_19
			[20] = value_63
			[21] = capturedVar_u_62
		--]]
		local value_70 = os.clock() - value_69
		local Light = along(param_47 or facingCamera(param_45, param_46))
		local Mark, gui_5

		for index_20, collection_6 in collectionState do
			collection_6.Holder.CFrame = Light * collection_6.At
			Mark = collection_6.Mark
			gui_5 = Light * collection_6.MarkAt
			local camera_3 = workspace.CurrentCamera

			if camera_3 ~= nil then
				local position_4 = camera_3.CFrame.Position
				local v_63 = CFrame.new(position_4 + (gui_5.Position - position_4) * FogHeight.Slash.Behind) * gui_5.Rotation
			end

			Mark.CFrame = gui_5
		end

		if not flag_10 and Slash_7.Haze.At <= value_70 then
			flag_10 = true
			slashHaze(Light)
		end

		if not flag_11 and Slash_7.Burst.At <= value_70 then
			flag_11 = true
			slashBurst(Light * value_56)
		end

		if not flag_12 and Slash_7.Smoke.At <= value_70 then
			flag_12 = true

			for index_21, collection_7 in collectionState do
				slashSmoke((Light * collection_7.At):PointToWorldSpace(collection_7.Puff))
			end
		end

		Light = Slash_7.Light

		if value_70 < Light.Peak then
			gui_5 = value_70 / Light.Peak
		else
			gui_5 = 1 - (value_70 - Light.Peak) / (Light.Gone - Light.Peak)
		end

		PointLight_2.Brightness = Light.Brightness * math.clamp(gui_5, 0, 1)

		for index_22, collection_8 in collectionState do
			gui_5 = value_70 - collection_8.Start
			strokesAt(collection_8.Strokes, (math.max(gui_5, -1)))
			local amount_3 = gui_5 / Slash_7.Time

			if entry_19 then
				if amount_3 >= 0 and amount_3 <= 1 then
					Mark = amount_3 * (#entry_19 - 1) + 0.5
					amount_3 = math.floor(Mark) + 1
				else
					amount_3 = 0
				end

				if amount_3 ~= collection_8.Shown then
					collection_8.Shown = amount_3

					if amount_3 > 0 then
						collection_8.Mark.TextureContent = entry_19[amount_3]
					end

					collection_8.Mark.Transparency = amount_3 > 0 and 0.02 or 1
				end
			else
				local Mark_2 = collection_8.Mark
				Mark = (gui_5 - Slash_7.BlackHold) / (Slash_7.BlackGone - Slash_7.BlackHold)
				Mark_2.Transparency = math.clamp(Mark, 0, 1) * 0.7 + 0.3
			end
		end

		if value_63 < value_70 then
			capturedVar_u_62:Disconnect()

			for index_23, collection_9 in collectionState do
				collection_9.Mark:Destroy()
			end
		end
	end)
end

local function swipeWay(Velocity, value_71: number) --[[ Line: 1355 ]]
	--[[
	Upvalues:
		[1] = FogHeight
		[2] = Ghost
	--]]
	local Look = Velocity.Look

	if Look == nil then
		return nil
	end

	local SwipeKind = Velocity.Model:GetAttribute("SwipeKind")
	local SwipeKind_2 = (type(SwipeKind) ~= "string" or not FogHeight.Chops[SwipeKind]) and "Swoop" or SwipeKind
	local Mark_3 = FogHeight.Chops[SwipeKind_2].Mark
	local value_72 = Mark_3 * Mark_3 * (3 - 2 * Mark_3)
	local value_73 = Look * CFrame.Angles(0, -value_71 * 0.35 + value_71 * 0.85 * value_72, 0) * CFrame.Angles(Velocity.Tip, 0, Velocity.Roll)

	local function tipAt(param_48: number) --[[ Line: 1365 ]]
		--[[
		Upvalues:
			[1] = Ghost
			[2] = SwipeKind_2
			[3] = value_73
			[4] = value_71
		--]]
		local v_64, v_65, v_66 = Ghost.chop(SwipeKind_2, param_48)
		return value_73:PointToWorldSpace(Ghost.clawPoint(value_71, v_64, v_65, v_66, 1))
	end

	local Faster = Velocity.Model:GetAttribute("Enraged") ~= true and 1 or FogHeight.Enrage.Faster
	local Swing

	if SwipeKind_2 == "Jumpscare" then
		Swing = FogHeight.Jumpscare.Swing
	else
		Swing = FogHeight.Claw.Swing
	end

	local value_74 = Swing * Faster
	local v_67 = Mark_3 + 0.15
	local v_68 = math.min(v_67, 1)
	local v_69, v_70, v_71 = Ghost.chop(SwipeKind_2, v_68)
	local value_75 = value_73:PointToWorldSpace(Ghost.clawPoint(value_71, v_69, v_70, v_71, 1))
	local v_72 = Mark_3 - 0.15
	local v_73 = math.max(v_72, 0)
	local value_76, value_284, value_285 = Ghost.chop(SwipeKind_2, v_73)
	return value_75 - value_73:PointToWorldSpace(Ghost.clawPoint(value_71, value_76, value_284, value_285, 1)) + Velocity.Velocity * value_74 * 0.3
end

local function clawsWay(Pieces_2, flag_13: number) --[[ Line: 1389 ]]
	for index_24, Arm in Pieces_2.Pieces do
		if Arm.Arm ~= flag_13 or Arm.Part.Name ~= "Claws" then
			continue
		end

		return Arm.Part.CFrame.UpVector
	end

	return nil
end

local function claw(self: vector, param_49: vector, flag_14: vector?, flag_15: boolean?, param_50: number?, flag_16: Vector2?, model) --[[ Line: 1410 ]]
	--[[
	Upvalues:
		[1] = Sounds
		[2] = FogHeight
		[3] = TempleExit
		[4] = facingCamera
		[5] = ReplicatedStorage
		[6] = Drawn
		[7] = clawsWay
		[8] = swipeWay
		[9] = slash
		[10] = color_9
		[11] = v_u_1
		[12] = TweenService
	--]]
	if flag_16 then
		Sounds.flat(FogHeight.Sounds.Whoosh, 1.4, 0.05)
		Sounds.flat(FogHeight.Sounds.Claw, 1.6, 0.04)
	else
		local Whoosh = FogHeight.Sounds.Whoosh

		if not TempleExit.active() then
			Sounds.play(Whoosh, self, 1.4, 0.05, nil)
		end

		if flag_15 then
			local SlashMiss = FogHeight.Sounds.SlashMiss

			if not TempleExit.active() then
				Sounds.play(SlashMiss, self, 1.4, 0.05, nil)
			end
		else
			local Claw = FogHeight.Sounds.Claw

			if not TempleExit.active() then
				Sounds.play(Claw, self, 1.6, 0.04, nil)
			end
		end
	end

	local XVector_4 = flag_16 or facingCamera(self, -param_49)
	local flag_17 = ReplicatedStorage:FindFirstChild(FogHeight.Slash.Name)

	if flag_17 and flag_17:IsA("MeshPart") then
		local model_2 = Drawn

		if model then
			local v_78 = clawsWay(model, model.Model:GetAttribute("SwipeArm") == -1 and -1 or 1)
		elseif flag_14 ~= nil and model_2 ~= nil then
			local param_51 = param_50 ~= 1 and param_50 ~= -1 and (model_2.Model:GetAttribute("SwipeArm") == 1 and 1 or -1) or param_50
			local v_77

			if model_2.Model:GetAttribute("SwipeKind") == "Overhead" then
				v_77 = clawsWay(model_2, param_51)
			else
				v_77 = nil
			end

			local v_78 = v_77 or swipeWay(model_2, param_51)
		end

		local flag_18

		if flag_14 == nil then
			flag_18 = false
		else
			flag_18 = flag_14:Dot(XVector_4.XVector) > 0
		end

		slash(flag_17, self, not flag_18, -param_49, nil, flag_16)
	else
		for index_25 = -1, 1 do
			task.delay((index_25 + 1) * 0.05, function() --[[ Line: 1452 ]]
				--[[
				Upvalues:
					[1] = color_9
					[2] = XVector_4
					[3] = index_25
					[4] = v_u_1
					[5] = TweenService
				--]]
				local Slash = Instance.new("Part")
				Slash.Name = "Slash"
				Slash.Size = Vector3.new(0.16, 3.6, 0.06)
				Slash.Color = color_9
				Slash.Material = Enum.Material.Neon
				Slash.Anchored = true
				Slash.CanCollide = false
				Slash.CanQuery = false
				Slash.CanTouch = false
				Slash.CastShadow = false
				Slash.CFrame = XVector_4 * CFrame.new(index_25 * 0.55, 0, 0) * CFrame.Angles(0, 0, 0.62)
				Slash.Transparency = 0
				Slash.Parent = v_u_1
				local color_14, v_79 = Color3.new(0, 0, 0)
				local Slash_2 = Instance.new("Part")
				Slash_2.Name = "Slash"

				if v_79 then
					Slash_2.Shape = v_79
				end

				Slash_2.Size = Vector3.new(0.3, 3.8, 0.05)
				Slash_2.Color = color_14
				Slash_2.Material = Enum.Material.Neon
				Slash_2.Anchored = true
				Slash_2.CanCollide = false
				Slash_2.CanQuery = false
				Slash_2.CanTouch = false
				Slash_2.CastShadow = false
				Slash_2.Material = Enum.Material.SmoothPlastic
				Slash_2.CFrame = Slash.CFrame * CFrame.new(0, 0, 0.04)
				Slash_2.Transparency = 0.3
				Slash_2.Parent = v_u_1

				for index_26, size_5 in { Slash, Slash_2 } do
					TweenService:Create(size_5, TweenInfo.new(0.55, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false, 0.12), {
						["LightInfluence"] = 1,
						["Name"] = nil,
						["Size"] = size_5.Size * Vector3.new(0.4, 1.15, 1)
					}):Play()
					task.delay(0.8, function() --[[ Line: 1464 ]]
						--[[
						Upvalues:
							[1] = size_5
						--]]
						size_5:Destroy()
					end)
				end
			end)
		end
	end
end
clawTable.claw = claw

local function fadeOf(flag_19: string?, value_77: number) --[[ Line: 1472 ]]
	--[[
	Upvalues:
		[1] = FogHeight
	--]]
	if flag_19 == "Hide" then
		local value_78 = value_77 / 0.3
		return math.clamp(value_78, 0, 1)
	end

	if flag_19 == "Blink" then
		local value_78 = value_77 / FogHeight.Blink.Out
		return math.clamp(value_78, 0, 1)
	end

	if flag_19 == "Appear" then
		local value_78 = value_77 / FogHeight.Blink.In
		return 1 - math.clamp(value_78, 0, 1)
	end

	if flag_19 == "Stalk" or flag_19 == "Lurk" then
		return 1
	end

	if flag_19 == "Charge" then
		local value_78 = value_77 / 0.12
		return 1 - math.clamp(value_78, 0, 1)
	end

	if flag_19 == "Vanish" then
		local value_78 = value_77 / 0.25
		return math.clamp(value_78, 0, 1)
	end

	if flag_19 == "Jumpscare" then
		local value_78 = value_77 / 0.05
		return 1 - math.clamp(value_78, 0, 1)
	end

	if flag_19 == "Wake" then
		local value_78 = value_77 / 1.2
		return 1 - math.clamp(value_78, 0, 1)
	end

	if flag_19 ~= "Fall" and flag_19 ~= "Fade" then
		return 0
	end

	local value_78 = value_77 / 2.5
	return math.clamp(value_78, 0, 1)
end

local function ease(param_52: number) --[[ Line: 1495 ]]
	local value_79 = math.clamp(param_52, 0, 1)
	return value_79 * value_79 * (3 - value_79 * 2)
end

local function lerp(value_80: number, value_81: number, value_82: number) --[[ Line: 1500 ]]
	return value_80 + (value_81 - value_80) * value_82
end

local function spring(value_83: number, value_84: number, value_85: number, value_86: number, value_87: number) --[[ Line: 1510 ]]
	local value_88 = value_83 - value_85
	local value_89 = -value_86 * value_87
	local value_90 = math.exp(value_89)
	value_89 = value_84 + value_86 * value_88
	return value_85 + (value_88 + value_89 * value_87) * value_90, (value_84 - value_86 * value_89 * value_87) * value_90
end

local function settle(value_91: vector, value_92: vector, value_93: number, value_94: number) --[[ Line: 1518 ]]
	local value_95 = -value_93 * value_94
	local value_96 = math.exp(value_95)
	value_95 = value_92 + value_91 * value_93
	return (value_91 + value_95 * value_94) * value_96, (value_92 - value_95 * (value_93 * value_94)) * value_96
end

local state_table_3 = {
	["Shadows"] = true,
	["Root"] = true,
	["Drawn"] = true,
	["Pieces"] = true,
	["TextureContent"] = true,
	["Textures"] = true
}
local random = Random.new()

local function fading(FadeShown, flag_20: string?, value_97: number) --[[ Line: 1536 ]]
	--[[
	Upvalues:
		[1] = FogHeight
		[2] = random
		[3] = state_table_3
	--]]
	local Fade = FogHeight.Fade
	local value_98 = os.clock()

	if FadeShown.FadeNext == nil then
		FadeShown.FadeNext = value_98 + random:NextNumber(Fade.Every[1], Fade.Every[2])
	end

	local v_80 = FadeShown.FadePlan

	if flag_20 == nil or state_table_3[flag_20] then
		if v_80 == nil then
			local FadeShown_2 = FadeShown.FadeNext <= value_98 and {
				["Shape"] = nil,
				["Size"] = nil,
				["Color"] = nil,
				["Start"] = value_98,
				["Depth"] = random:NextNumber(Fade.Depth[1], Fade.Depth[2]),
				["Hold"] = random:NextNumber(Fade.Hold[1], Fade.Hold[2])
			} or v_80
		end
	elseif v_80 then
		FadeShown.FadeNext = value_98 + random:NextNumber(Fade.Every[1], Fade.Every[2])
		v_80 = nil
	end

	local amount_4 = 0

	if v_80 then
		local value_99 = value_98 - v_80.Start
		local v_81, value_100

		if value_99 < Fade.Out then
			local v_82 = value_99 / Fade.Out
			value_100 = math.clamp(v_82, 0, 1)
			amount_4 = v_80.Depth * (value_100 * value_100 * (3 - value_100 * 2))
		elseif value_99 < Fade.Out + v_80.Hold then
			local Depth = v_80.Depth
		elseif value_99 < Fade.Out + v_80.Hold + Fade.In then
			v_81 = (value_99 - Fade.Out - v_80.Hold) / Fade.In
			value_99 = math.clamp(v_81, 0, 1)
			amount_4 = v_80.Depth * (1 - value_99 * value_99 * (3 - value_99 * 2))
		else
			FadeShown.FadeNext = value_98 + random:NextNumber(Fade.Every[1], Fade.Every[2])
			v_80 = nil
		end
	end

	FadeShown.FadePlan = v_80
	v_80 = FadeShown.FadeShown

	if v_80 > amount_4 then
		value_98 = v_80 - value_97 / Fade.In
		amount_4 = math.max(amount_4, value_98)
	end

	FadeShown.FadeShown = amount_4
	return amount_4
end

local function glowNow() --[[ Line: 1576 ]]
	--[[
	Upvalues:
		[1] = Drawn
		[2] = color
		[3] = FogHeight
	--]]
	local Rage = Drawn
	return color:Lerp(FogHeight.Enrage.Glow, not Rage and 0 or Rage.Rage)
end

local function recolour(LightBase) --[[ Line: 1581 ]]
	--[[
	Upvalues:
		[1] = FogHeight
		[2] = color
		[3] = color_3
		[4] = color_2
		[5] = smokeColours
		[6] = strandColours
		[7] = color_6
		[8] = color_8
	--]]
	local Enrage = FogHeight.Enrage
	local Rage_2 = LightBase.Rage

	for index_27, Base in LightBase.Pieces do
		local v_84 = Base.Base

		if v_84 == color then
			v_84 = color:Lerp(Enrage.Glow, Rage_2)
		elseif v_84 == color_3 then
			v_84 = color_3:Lerp(Enrage.Core, Rage_2)
		elseif v_84 == color_2 then
			v_84 = color_2:Lerp(Enrage.Pale, Rage_2)
		end

		Base.Colour = v_84
		Base.Part.Color = v_84
	end

	LightBase.Light.Color = LightBase.LightBase:Lerp(Enrage.Light, Rage_2)
	LightBase.Smoke.Color = smokeColours(color:Lerp(Enrage.Glow, Rage_2))
	LightBase.Strands.Color = strandColours(color:Lerp(Enrage.Glow, Rage_2))
	local v_84 = LightBase.Lines
	local v_85 = color:Lerp(Enrage.Glow, Rage_2)
	v_84.Color = ColorSequence.new(v_85:Lerp(color_6, 0.5), v_85:Lerp(color_6, 0.15))
	v_85 = FogHeight.Cloth.Colour:Lerp(color_8, Rage_2)

	for index_28, entry_7 in LightBase.Textures do
		entry_7.Color3 = v_85
	end

	LightBase.RageShown = Rage_2
end

local entryState = {}

local function afterimage(Pieces_3) --[[ Line: 1608 ]]
	--[[
	Upvalues:
		[1] = Drawn
		[2] = color
		[3] = FogHeight
		[4] = color_6
		[5] = GhostSky
		[6] = v_u_1
		[7] = entryState
	--]]
	local Afterimage = Instance.new("Model")
	Afterimage.Name = "Afterimage"
	local v_86 = {}

	for index_29, part_10 in Pieces_3.Pieces do
		local v_88 = part_10.Part.Name

		if v_88 == "HeadCore" or v_88 == "Cape" then
			continue
		end

		v_88 = part_10.Part:Clone()

		for index_30, entry_8 in v_88:GetChildren() do
			if entry_8:IsA("SpecialMesh") then
				continue
			end

			entry_8:Destroy()
		end

		v_88.Transparency = 0.5
		v_88.Parent = Afterimage
		table.insert(v_86, v_88)
	end

	local v_88 = Drawn
	local v_89 = color:Lerp(FogHeight.Enrage.Glow, not v_88 and 0 or v_88.Rage)
	v_88 = Instance.new("Highlight")
	v_88.DepthMode = Enum.HighlightDepthMode.Occluded
	v_88.FillColor = v_89:Lerp(color_6, 0.15)
	v_88.OutlineColor = v_89:Lerp(color_6, 0.6)
	v_88.FillTransparency = 0.25
	v_88.OutlineTransparency = 0
	v_88.Parent = Afterimage
	Afterimage.Parent = GhostSky or v_u_1
	local state_table_4 = {
		["now"] = nil,
		["ColorSequence"] = nil,
		["ParticleFlipbookLayout"] = nil,
		["Grid4x4"] = nil,
		["Model"] = Afterimage,
		["Glow"] = v_88,
		["Parts"] = v_86,
		["At"] = os.clock()
	}
	table.insert(entryState, state_table_4)
end

local function fadeAfterimages() --[[ Line: 1639 ]]
	--[[
	Upvalues:
		[1] = entryState
	--]]
	local value_101 = os.clock()

	for index_31 = #entryState, 1, -1 do
		local Parts = entryState[index_31]
		local value_102 = (value_101 - Parts.At) / 0.3

		if value_102 >= 1 or Parts.Model.Parent == nil then
			Parts.Model:Destroy()
			table.remove(entryState, index_31)
		else
			Parts.Glow.FillTransparency = 0.25 + 0.75 * value_102
			Parts.Glow.OutlineTransparency = 0 + 1 * value_102
			local v_90 = 0.5 + 0.5 * value_102

			for index_32, entry_9 in Parts.Parts do
				entry_9.Transparency = v_90
			end
		end
	end
end

local function spinNow(param_53: userdata, value_103: number) --[[ Line: 1664 ]]
	--[[
	Upvalues:
		[1] = Ghost
	--]]
	local SpinAt = param_53:GetAttribute("SpinAt")
	local SpinFor = param_53:GetAttribute("SpinFor")
	local SpinTurns = param_53:GetAttribute("SpinTurns")

	if type(SpinAt) == "number" and (type(SpinFor) == "number" and (type(SpinTurns) == "number" and SpinFor > 0)) then
		local value_104 = (value_103 - SpinAt) / SpinFor

		if value_104 <= 0 or value_104 >= 1 then
			return 0, false
		else
			return (math.pi * 2) * SpinTurns * Ghost.spin(value_104), true
		end
	else
		return 0, false
	end
end

local function overheadAt(value_105: number, value_106: number) --[[ Line: 1724 ]]
	--[[
	Upvalues:
		[1] = FogHeight
		[2] = configState
	--]]
	local Mark_4 = FogHeight.Chops.Overhead.Mark
	local v_91 = value_105 / Mark_4
	local value_107 = math.clamp(v_91, 0, 1) ^ 2
	local amount_5

	if Mark_4 < value_105 then
		local value_108 = (value_105 - Mark_4) / (configState.Last - Mark_4)
		value_107 = 1 - (1 - math.clamp(value_108, 0, 1)) ^ 2
		amount_5 = 2
	else
		amount_5 = 1
	end

	local Aside = configState.Poses[amount_5]
	local Aside_2 = configState.Poses[amount_5 + 1]

	local function limb(Shift, Shift_2) --[[ Line: 1731 ]]
		--[[
		Upvalues:
			[1] = value_107
			[2] = value_106
		--]]
		local X_3 = Shift.Shift:Lerp(Shift_2.Shift, value_107)
		local state_table_5 = {
			["GetServerTimeNow"] = nil,
			["now"] = nil,
			["Instance"] = 0,
			["Part"] = nil,
			nil
		}
		local Swing_2 = Shift.Swing
		local v_92 = value_107
		state_table_5.Swing = Swing_2 + (Shift_2.Swing - Swing_2) * v_92
		v_92 = Shift.Out
		Swing_2 = value_107
		state_table_5.Out = v_92 + (Shift_2.Out - v_92) * Swing_2
		v_92 = Shift.Spin
		Swing_2 = value_107
		state_table_5.Spin = v_92 + (Shift_2.Spin - v_92) * Swing_2
		local v_93 = value_106 * X_3.X
		state_table_5.Shift = Vector3.new(v_93, X_3.Y, X_3.Z)
		return state_table_5
	end

	local X_4 = Aside.Aside:Lerp(Aside_2.Aside, value_107)
	local X_5 = Aside.Head:Lerp(Aside_2.Head, value_107)
	local state_table_6 = {
		["Color"] = nil,
		["Neon"] = nil,
		["Anchored"] = nil,
		["CanCollide"] = nil,
		["Material"] = nil,
		["CanQuery"] = nil,
		["CanTouch"] = nil
	}
	local v_94 = value_106 * X_4.X
	state_table_6.Aside = Vector3.new(v_94, X_4.Y, X_4.Z)
	local Tip = Aside.Tip
	state_table_6.Tip = Tip + (Aside_2.Tip - Tip) * value_107
	local Twist = Aside.Twist
	state_table_6.Twist = value_106 * (Twist + (Aside_2.Twist - Twist) * value_107)
	local Roll = Aside.Roll
	state_table_6.Roll = value_106 * (Roll + (Aside_2.Roll - Roll) * value_107)
	local v_95 = value_106 * X_5.Y
	local v_96 = value_106 * X_5.Z
	state_table_6.Head = Vector3.new(X_5.X, v_95, v_96)
	state_table_6.Arm = limb(Aside.Arm, Aside_2.Arm)
	state_table_6.Other = limb(Aside.Other, Aside_2.Other)
	return state_table_6
end

local function pose(ScreamUntil) --[[ Line: 1745 ]]
	--[[
	Upvalues:
		[1] = Ghost
		[2] = CameraLock
		[3] = FogHeight
		[4] = spinNow
		[5] = recolour
		[6] = Players
		[7] = stateTableState
		[8] = overheadAt
		[9] = ArenaLayout
		[10] = fadeOf
		[11] = fading
		[12] = showFace
		[13] = state_table
		[14] = afterimage
		[15] = scream
		[16] = onHead
		[17] = soundAt
		[18] = puff
		[19] = Drawn
		[20] = color
		[21] = localPlayer
	--]]
	local model_3 = ScreamUntil.Model
	local MoveKind = model_3:GetAttribute("MoveKind")
	local MoveFrom = model_3:GetAttribute("MoveFrom")
	local MoveTo = model_3:GetAttribute("MoveTo")
	local MoveAt = model_3:GetAttribute("MoveAt")
	local MoveTime = model_3:GetAttribute("MoveTime")

	if type(MoveKind) == "string" and (typeof(MoveFrom) == "Vector3" and (typeof(MoveTo) == "Vector3" and (type(MoveAt) == "number" and type(MoveTime) == "number"))) then
		local MoveVelFrom = model_3:GetAttribute("MoveVelFrom")
		local MoveVelTo = model_3:GetAttribute("MoveVelTo")

		if typeof(MoveVelFrom) ~= "Vector3" then
			MoveVelFrom = nil
		end

		if typeof(MoveVelTo) ~= "Vector3" then
			MoveVelTo = nil
		end

		local MoveFloorFrom = model_3:GetAttribute("MoveFloorFrom")
		local MoveFloorTo = model_3:GetAttribute("MoveFloorTo")

		if type(MoveFloorFrom) ~= "number" then
			MoveFloorFrom = nil
		end

		if type(MoveFloorTo) ~= "number" then
			MoveFloorTo = nil
		end

		local value_109 = os.clock()
		local v_97 = value_109 - ScreamUntil.Clock
		local value_110 = math.clamp(v_97, 0, 0.1)
		ScreamUntil.Clock = value_109
		local value_111 = workspace:GetServerTimeNow()
		local value_112 = Ghost.at(MoveKind, MoveFrom, MoveTo, MoveAt, MoveTime, value_111, MoveVelFrom, MoveVelTo, MoveFloorFrom, MoveFloorTo)
		local value_113 = Ghost.velocity(MoveKind, MoveFrom, MoveTo, MoveAt, MoveTime, value_111, MoveVelFrom, MoveVelTo)
		local Offset = ScreamUntil.Offset
		local OffsetV = ScreamUntil.OffsetV
		local v_98 = value_110 * -14
		local value_114 = math.exp(v_98)
		local value_115 = OffsetV + Offset * 14
		local v_99 = (Offset + value_115 * value_110) * value_114
		local v_100 = (OffsetV - value_115 * (value_110 * 14)) * value_114
		ScreamUntil.Offset = v_99
		ScreamUntil.OffsetV = v_100
		local Move = ScreamUntil.Move

		if Move == nil or (Move.At ~= MoveAt or (Move.Kind ~= MoveKind or (Move.From ~= MoveFrom or (Move.To ~= MoveTo or (Move.FloorFrom ~= MoveFloorFrom or Move.FloorTo ~= MoveFloorTo))))) then
			if Move then
				local value_116 = Ghost.at(Move.Kind, Move.From, Move.To, Move.At, Move.Time, value_111, Move.V0, Move.V1, Move.FloorFrom, Move.FloorTo) - value_112

				if model_3:GetAttribute("MoveTeleportAt") == MoveAt then
					ScreamUntil.Offset = Vector3.new(0, 0, 0)
					ScreamUntil.OffsetV = Vector3.new(0, 0, 0)
				else
					ScreamUntil.Offset = ScreamUntil.Offset + value_116
					local position_5 = Ghost.velocity(Move.Kind, Move.From, Move.To, Move.At, Move.Time, value_111, Move.V0, Move.V1) - value_113

					if position_5.Magnitude < 25 then
						ScreamUntil.OffsetV = ScreamUntil.OffsetV + position_5
					end
				end
			end

			ScreamUntil.Move = {
				["Grid4x4"] = nil,
				["FlipbookLayout"] = nil,
				["ParticleFlipbookMode"] = nil,
				["ParticleFlipbookLayout"] = nil,
				["FlipbookFramerate"] = nil,
				["FlipbookStartRandom"] = nil,
				["flipbook"] = nil,
				["Loop"] = nil,
				["FlipbookMode"] = nil,
				["Kind"] = MoveKind,
				["From"] = MoveFrom,
				["To"] = MoveTo,
				["At"] = MoveAt,
				["Time"] = MoveTime,
				["V0"] = MoveVelFrom,
				["V1"] = MoveVelTo,
				["FloorFrom"] = MoveFloorFrom,
				["FloorTo"] = MoveFloorTo
			}
		end

		local X_6 = value_112 + ScreamUntil.Offset
		CameraLock.drawGhostAt(model_3, X_6)
		local v_101 = value_113 + ScreamUntil.OffsetV
		local value_117 = value_110 * -12
		ScreamUntil.Velocity = ScreamUntil.Velocity:Lerp(v_101, 1 - math.exp(value_117))
		local Act = model_3:GetAttribute("Act")
		local ActAt = model_3:GetAttribute("ActAt")
		local value_118 = value_111 - (type(ActAt) ~= "number" and 0 or ActAt)
		local v_102 = model_3:GetAttribute("Enraged") == true
		local Faster_2 = not v_102 and 1 or FogHeight.Enrage.Faster
		local value_119 = model_3:GetAttribute("SwipeArm") == 1 and 1 or -1
		local value_120, flag_21 = spinNow(model_3, value_111)

		if flag_21 then
			flag_21 = Act == "Circle" and true or Act == "Reach"
		end

		local value_121 = v_102 and 1 or 0

		if ScreamUntil.Rage ~= value_121 then
			local v_103 = ScreamUntil.Rage + (ScreamUntil.Rage < value_121 and 1 or -1) * value_110 / FogHeight.Enrage.Shift
			ScreamUntil.Rage = math.clamp(v_103, 0, 1)
		end

		local flag_22 = ScreamUntil.Rage - ScreamUntil.RageShown

		if math.abs(flag_22) > 0.004 then
			recolour(ScreamUntil)
		end

		local Target = model_3:GetAttribute("Target")
		local Character

		if type(Target) == "number" then
			Character = Players:GetPlayerByUserId(Target)
		else
			Character = nil
		end

		local position_6 = Character and Character.Character

		if position_6 then
			local HumanoidRootPart_3 = Character.Character:FindFirstChild("HumanoidRootPart")
		end

		local vector3_9 = Vector3.new(ScreamUntil.Velocity.X, 0, ScreamUntil.Velocity.Z)
		local v_104 = (vector3_9.Magnitude - 6) / 14
		local value_122 = math.clamp(v_104, 0, 1)
		local v_105 = ScreamUntil.Facing

		if position_6 and position_6:IsA("BasePart") then
			local v_106 = position_6.Position.X - X_6.X
			local v_107 = position_6.Position.Z - X_6.Z
			local vector3_10 = Vector3.new(v_106, 0, v_107)

			if vector3_10.Magnitude > 0.2 then
				v_105 = vector3_10.Unit
			end
		elseif vector3_9.Magnitude > 1 then
			v_105 = vector3_9.Unit
		end

		local SwipeKind_3 = model_3:GetAttribute("SwipeKind")
		local SwipeKind_4 = (type(SwipeKind_3) ~= "string" or not FogHeight.Chops[SwipeKind_3]) and "Swoop" or SwipeKind_3
		local flag_23

		if Act == "Jumpscare" then
			flag_23 = ScreamUntil.Act ~= "Jumpscare"
		else
			flag_23 = false
		end

		local flag_24

		if Act == "Circle" or (Act == "Reach" or (Act == "Dart" or (Act == "Roll" or (Act == "Dive" or (Act == "Glide" or (Act == "Wheel" or Act == "Swipe" and SwipeKind_4 == "Swoop")))))) then
			flag_24 = true
		elseif Act == "Charge" then
			flag_24 = vector3_9.Magnitude > 20
		else
			flag_24 = false
		end

		if flag_24 and vector3_9.Magnitude > 1 then
			v_105 = vector3_9.Unit
		elseif (Act == "Float" or (Act == "Rise" or Act == nil)) and vector3_9.Magnitude > 1 then
			v_105 = v_105:Lerp(vector3_9.Unit, value_122 * 0.8)
		end

		if v_105.Magnitude > 0.05 then
			local value_123 = math.atan2(v_105.X, v_105.Z)
			local value_124 = ScreamUntil.Yaw + (value_123 - ScreamUntil.Yaw + math.pi) % (math.pi * 2) - math.pi

			if flag_23 then
				ScreamUntil.Yaw = value_124
				ScreamUntil.YawV = 0
			else
				local YawV = ScreamUntil.YawV
				local value_125 = (flag_24 and 16 or 7) * 1.5
				local value_126 = ScreamUntil.Yaw - value_124
				local v_108 = -value_125 * value_110
				local value_127 = math.exp(v_108)
				local value_128 = YawV + value_125 * value_126
				local v_109 = value_124 + (value_126 + value_128 * value_110) * value_127
				local v_110 = (YawV - value_125 * value_128 * value_110) * value_127
				ScreamUntil.Yaw = v_109
				ScreamUntil.YawV = v_110
			end

			local v_111 = math.sin(ScreamUntil.Yaw)
			local v_112 = math.cos(ScreamUntil.Yaw)
			ScreamUntil.Facing = Vector3.new(v_111, 0, v_112)
		end

		local value_129 = vector3_9:Dot(ScreamUntil.Facing)
		local value_130 = vector3_9:Dot(ScreamUntil.Facing:Cross(Vector3.new(0, 1, 0)))
		local value_131 = value_129 / 22
		local amount_6 = -math.clamp(value_131, -0.4, 1) * 0.6
		local value_132 = value_130 / 22
		local amount_7 = -math.clamp(value_132, -1, 1) * 0.3

		if flag_24 or (Act == "Float" or Act == "Rise") then
			local value_133 = ScreamUntil.YawV * vector3_9.Magnitude * 0.008
			amount_7 = amount_7 + math.clamp(value_133, -0.55, 0.55)
		end

		local amount_8 = 0
		local value_134 = value_109 * 0.8
		local amount_9 = math.sin(value_134) * 0.05
		local v_113 = value_109 * 1.9
		local value_135 = math.sin(v_113)
		local collectionData = {}
		local state_table_7 = {
			["Position"] = nil,
			["Lines"] = nil,
			["rbxasset://textures/particles/sparkles_main.dds"] = 0
		}
		local value_136 = value_122 * -0.5499999999999999 + -0.05
		local value_137 = value_109 * 1.3 - 1
		state_table_7.Swing = value_136 + math.sin(value_137) * 0.12
		state_table_7.Out = value_122 * 0.25 + 0.14 + value_135 * 0.04
		collectionData[-1] = state_table_7
		local state_table_8 = {
			["Position"] = nil,
			["Lines"] = nil,
			["rbxasset://textures/particles/sparkles_main.dds"] = 0
		}
		local value_138 = value_122 * -0.5499999999999999 + -0.05
		local value_139 = value_109 * 1.3 + 1
		state_table_8.Swing = value_138 + math.sin(value_139) * 0.12
		state_table_8.Out = value_122 * 0.25 + 0.14 - value_135 * 0.04
		collectionData[1] = state_table_8
		local amount_10 = value_122 * 0.85 + 0.15
		local Aside_3 = Vector3.new(0, 0, 0)
		local amount_11 = 0
		local amount_12 = 0
		local amount_13 = 6
		local flag_25 = false

		if Act == "Serene" or (Act == "Wake" or Act == "Rouse") then
			local amount_14

			if Act == "Rouse" then
				local v_114 = value_118 / FogHeight.Serene.Rouse
				local value_140 = math.clamp(v_114, 0, 1)
				amount_14 = value_140 * value_140 * (3 - value_140 * 2)
			else
				amount_14 = 0
			end

			local value_141 = value_109 * 0.9
			local value_142 = math.sin(value_141) * (1 - amount_14)
			collectionData[-1] = {
				["Position"] = nil,
				["Lines"] = nil,
				["rbxasset://textures/particles/sparkles_main.dds"] = 0,
				["Swing"] = value_142 * 0.06 + 0.25,
				["Out"] = value_142 * 0.04 + 0.32 + amount_14 * 0.2
			}
			collectionData[1] = {
				["Position"] = nil,
				["Lines"] = nil,
				["rbxasset://textures/particles/sparkles_main.dds"] = 0,
				["Swing"] = 0.25 - value_142 * 0.06,
				["Out"] = 0.32 - value_142 * 0.04 + amount_14 * 0.2
			}
			amount_7 = value_142 * 0.05
			amount_9 = value_142 * 0.03 + -0.12 + amount_14 * 0.1
			amount_6 = 0.05
			amount_10 = 0.3
			local amount_15 = 4
		elseif Act == "Turn" then
			local v_115 = value_118 / FogHeight.Serene.Turn
			local value_143 = math.clamp(v_115, 0, 1)
			local value_144 = value_143 * value_143 * (3 - value_143 * 2)
			local amount_16

			if FogHeight.Serene.Turn <= value_118 then
				local value_145 = value_109 * 47
				amount_16 = math.sin(value_145) * 0.04
			else
				amount_16 = 0
			end

			collectionData[-1] = {
				["Position"] = nil,
				["Lines"] = nil,
				["rbxasset://textures/particles/sparkles_main.dds"] = 0,
				["Swing"] = value_144 * -1 + 0.25 + amount_16,
				["Out"] = value_144 * 0.78 + 0.32
			}
			collectionData[1] = {
				["Position"] = nil,
				["Lines"] = nil,
				["rbxasset://textures/particles/sparkles_main.dds"] = 0,
				["Swing"] = value_144 * -1 + 0.25 - amount_16,
				["Out"] = value_144 * 0.78 + 0.32
			}
			amount_6 = value_144 * 0.35
			amount_9 = value_144 * 0.67 + -0.12 + amount_16
			amount_7 = 0
			local amount_15 = 12
		elseif Act == "Wheel" then
			collectionData[-1] = {
				["Position"] = -0.35,
				["Lines"] = 1,
				["rbxasset://textures/particles/sparkles_main.dds"] = 0
			}
			collectionData[1] = {
				["Position"] = -0.35,
				["Lines"] = 1,
				["rbxasset://textures/particles/sparkles_main.dds"] = 0
			}
			amount_9 = 0.2
			amount_10 = 1
			local amount_15 = 7
		elseif Act == "Circle" and flag_21 then
			collectionData[-1] = {
				["Position"] = 0.35,
				["Lines"] = -0.12,
				["rbxasset://textures/particles/sparkles_main.dds"] = 0
			}
			collectionData[1] = {
				["Position"] = 0.35,
				["Lines"] = -0.12,
				["rbxasset://textures/particles/sparkles_main.dds"] = 0
			}
			local amount_15 = 12
		elseif Act == "Roll" then
			collectionData[-1] = {
				["Position"] = 0.35,
				["Lines"] = -0.15,
				["rbxasset://textures/particles/sparkles_main.dds"] = 0
			}
			collectionData[1] = {
				["Position"] = 0.35,
				["Lines"] = -0.15,
				["rbxasset://textures/particles/sparkles_main.dds"] = 0
			}
			local amount_15 = 14
		elseif Act == "Reach" then
			collectionData[value_119] = {
				["Position"] = 0.1,
				["Lines"] = 1.4,
				["rbxasset://textures/particles/sparkles_main.dds"] = 0.1
			}
			collectionData[-value_119] = {
				["Position"] = -0.5,
				["Lines"] = 0.55,
				["rbxasset://textures/particles/sparkles_main.dds"] = 0
			}
			amount_10 = 1
			local amount_15 = 9
		elseif Act == "Dive" then
			local Cock = (FogHeight.Chops[SwipeKind_4] or FogHeight.Chops.Swoop).Cock
			local amount_17

			if SwipeKind_4 == "Overhead" then
				local value_146 = (FogHeight.Claw.Swoop.DiveLead - FogHeight.Claw.Swing * FogHeight.Chops.Overhead.Mark) * Faster_2
				collectionData[value_119] = stateTableState
				collectionData[-value_119] = stateTableState
				amount_17 = 14

				if value_146 - 0.3 <= value_118 then
					local Aside_4 = overheadAt(0, value_119)
					local v_116 = -value_119
					collectionData[value_119] = Aside_4.Arm
					collectionData[v_116] = Aside_4.Other
					local Tip_2 = Aside_4.Tip
					local Twist_2 = Aside_4.Twist
					local Roll_2 = Aside_4.Roll
					Aside_3 = Aside_4.Aside
					local X_7 = Aside_4.Head.X
					local Y = Aside_4.Head.Y
					local Z_2 = Aside_4.Head.Z
					local amount_15 = amount_17
					amount_10 = 0
				else
					local amount_15 = amount_17
					amount_17 = amount_13
					amount_8 = 0
					amount_10 = 1
				end
			else
				collectionData[value_119] = {
					["Position"] = nil,
					["Lines"] = nil,
					["rbxasset://textures/particles/sparkles_main.dds"] = nil,
					["Acceleration"] = nil,
					["Swing"] = Cock.Swing,
					["Out"] = Cock.Out,
					["Turn"] = Cock.Turn,
					["Spin"] = (FogHeight.Chops[SwipeKind_4] or FogHeight.Chops.Swoop).Spin
				}
				collectionData[-value_119] = {
					["Position"] = 0.4,
					["Lines"] = 0.7,
					["rbxasset://textures/particles/sparkles_main.dds"] = 0
				}
				amount_8 = -value_119 * 0.35
				amount_17 = amount_13
				amount_10 = 1
				local amount_15 = 8
			end

			if SwipeKind_4 == "Swoop" then
				amount_7 = -value_119 * FogHeight.Claw.Lean
			end

			amount_13 = amount_17
		elseif Act == "Swipe" then
			local Swing_3

			if SwipeKind_4 == "Jumpscare" or SwipeKind_4 == "Hug" then
				Swing_3 = FogHeight.Jumpscare.Swing
			else
				Swing_3 = FogHeight.Claw.Swing
			end

			local v_117 = value_118 / (Swing_3 * Faster_2)
			local v_118 = math.clamp(v_117, 0, 1)
			local v_119, v_120, v_121 = Ghost.chop(SwipeKind_4, v_118)
			local state_table_9 = {
				["Position"] = nil,
				["Lines"] = nil,
				["rbxasset://textures/particles/sparkles_main.dds"] = nil,
				["Acceleration"] = nil,
				["Swing"] = v_119,
				["Out"] = v_121,
				["Turn"] = v_120
			}
			local Spin = FogHeight.Chops[SwipeKind_4]

			if Spin then
				Spin = FogHeight.Chops[SwipeKind_4].Spin
			end

			state_table_9.Spin = Spin
			collectionData[value_119] = state_table_9

			if SwipeKind_4 == "Hug" then
				collectionData[value_119].Spin = FogHeight.Chops.Hug.Spin
			end

			local v_122 = -value_119
			local state_table_10

			if SwipeKind_4 == "Hug" then
				state_table_10 = {
					["Position"] = nil,
					["Lines"] = nil,
					["rbxasset://textures/particles/sparkles_main.dds"] = nil,
					["Acceleration"] = nil,
					["Swing"] = v_119,
					["Out"] = v_121,
					["Turn"] = v_120,
					["Spin"] = FogHeight.Chops.Hug.Spin
				}
			else
				state_table_10 = SwipeKind_4 == "Jumpscare" and {
					["Position"] = 2,
					["Lines"] = 0.9,
					["rbxasset://textures/particles/sparkles_main.dds"] = 0
				} or (SwipeKind_4 ~= "Overhead" and {
					["Position"] = -0.5,
					["Lines"] = 0.5,
					["rbxasset://textures/particles/sparkles_main.dds"] = 0
				} or stateTableState)
			end

			collectionData[v_122] = state_table_10
			local value_147 = -value_119 * 0.35
			local value_148 = value_119 * 0.5
			local value_149 = math.clamp(v_118, 0, 1)
			local value_150 = value_149 * value_149 * (3 - value_149 * 2)
			amount_8 = value_147 + (value_148 - value_147) * value_150
			amount_10 = 1
			local amount_15 = 40

			if SwipeKind_4 == "Jumpscare" then
				amount_9 = -0.2
				amount_6 = 0.25
			elseif SwipeKind_4 == "Overhead" then
				local Aside_5 = overheadAt(v_118, value_119)
				local v_123 = -value_119
				collectionData[value_119] = Aside_5.Arm
				collectionData[v_123] = Aside_5.Other
				local Tip_3 = Aside_5.Tip
				local Twist_3 = Aside_5.Twist
				local Roll_3 = Aside_5.Roll
				Aside_3 = Aside_5.Aside
				local X_8 = Aside_5.Head.X
				local Y_2 = Aside_5.Head.Y
				local Z_3 = Aside_5.Head.Z
				flag_25 = true
				amount_10 = 0
			elseif SwipeKind_4 == "Hug" then
				amount_8 = 0
				amount_9 = -0.25
				amount_6 = 0.3
			else
				amount_7 = -value_119 * FogHeight.Claw.Lean
			end
		elseif Act == "Glide" then
			collectionData[-1] = {
				["Position"] = -0.75,
				["Lines"] = 0.6,
				["rbxasset://textures/particles/sparkles_main.dds"] = 0
			}
			collectionData[1] = {
				["Position"] = -0.75,
				["Lines"] = 0.6,
				["rbxasset://textures/particles/sparkles_main.dds"] = 0
			}
			amount_9 = 0.15
			amount_10 = 1
			local amount_15 = 6
		elseif Act == "Scream" then
			local value_151 = FogHeight.Scream.Wind * Faster_2

			if value_118 < value_151 then
				local v_124 = value_118 / value_151
				local value_152 = math.clamp(v_124, 0, 1)
				local value_153 = value_152 * value_152 * (3 - value_152 * 2)
				collectionData[-1] = {
					["Position"] = nil,
					["Lines"] = nil,
					["rbxasset://textures/particles/sparkles_main.dds"] = 0,
					["Swing"] = value_153 * 0.7 + 0,
					["Out"] = value_153 * -0.3 + 0.15
				}
				collectionData[1] = {
					["Position"] = nil,
					["Lines"] = nil,
					["rbxasset://textures/particles/sparkles_main.dds"] = 0,
					["Swing"] = value_153 * 0.7 + 0,
					["Out"] = value_153 * -0.3 + 0.15
				}
				amount_6 = value_153 * -0.3
				amount_9 = value_153 * -0.35
			else
				local value_154 = value_109 * 47
				local value_155 = math.sin(value_154) * 0.04
				collectionData[-1] = {
					["Position"] = nil,
					["Lines"] = 1.15,
					["rbxasset://textures/particles/sparkles_main.dds"] = 0,
					["Swing"] = value_155 + -0.7
				}
				collectionData[1] = {
					["Position"] = nil,
					["Lines"] = 1.15,
					["rbxasset://textures/particles/sparkles_main.dds"] = 0,
					["Swing"] = -0.7 - value_155
				}
				amount_9 = value_155 + 0.65
				amount_6 = 0.4
			end

			amount_7 = 0
			local amount_15 = 18
		elseif Act == "Gather" then
			local v_125 = value_118 / (FogHeight.Sneak.Gather * Faster_2)
			local value_156 = math.clamp(v_125, 0, 1)
			local value_157 = value_156 * value_156 * (3 - value_156 * 2)
			collectionData[-1] = {
				["Position"] = nil,
				["Lines"] = nil,
				["rbxasset://textures/particles/sparkles_main.dds"] = 0,
				["Swing"] = value_157 * 0.55 + 0.2,
				["Out"] = value_157 * -0.55 + 0.1
			}
			collectionData[1] = {
				["Position"] = nil,
				["Lines"] = nil,
				["rbxasset://textures/particles/sparkles_main.dds"] = 0,
				["Swing"] = value_157 * 0.55 + 0.2,
				["Out"] = value_157 * -0.55 + 0.1
			}
			amount_6 = value_157 * -0.45
			amount_9 = value_157 * -0.45
			amount_7 = 0
			local amount_15 = 12
		elseif Act == "Charge" then
			collectionData[-1] = stateTableState
			collectionData[1] = stateTableState
			amount_6 = -1.15
			amount_7 = 0
			amount_10 = 1
			local amount_15 = 18
		elseif Act == "Jumpscare" then
			local Cock_2 = (FogHeight.Chops[SwipeKind_4] or FogHeight.Chops.Jumpscare).Cock
			collectionData[value_119] = {
				["Position"] = nil,
				["Lines"] = nil,
				["rbxasset://textures/particles/sparkles_main.dds"] = nil,
				["Swing"] = Cock_2.Swing,
				["Out"] = Cock_2.Out,
				["Turn"] = Cock_2.Turn
			}

			if SwipeKind_4 == "Hug" then
				collectionData[value_119].Spin = FogHeight.Chops.Hug.Spin
			end

			collectionData[-value_119] = SwipeKind_4 == "Hug" and {
				["Position"] = nil,
				["Lines"] = nil,
				["rbxasset://textures/particles/sparkles_main.dds"] = nil,
				["Acceleration"] = nil,
				["Swing"] = Cock_2.Swing,
				["Out"] = Cock_2.Out,
				["Turn"] = Cock_2.Turn,
				["Spin"] = FogHeight.Chops.Hug.Spin
			} or {
				["Position"] = 2,
				["Lines"] = 0.9,
				["rbxasset://textures/particles/sparkles_main.dds"] = 0
			}
			amount_9 = -0.25
			amount_6 = 0.25
			amount_7 = 0
			amount_10 = 0.6
			local amount_15 = 30
		elseif Act == "Enrage" then
			local value_158 = value_109 * 53
			local value_159 = math.sin(value_158) * 0.07
			collectionData[-1] = {
				["Position"] = nil,
				["Lines"] = 1.3,
				["rbxasset://textures/particles/sparkles_main.dds"] = 0,
				["Swing"] = value_159 + -0.85
			}
			collectionData[1] = {
				["Position"] = nil,
				["Lines"] = 1.3,
				["rbxasset://textures/particles/sparkles_main.dds"] = 0,
				["Swing"] = -0.85 - value_159
			}
			amount_9 = value_159 + 0.75
			amount_6 = 0.5
			amount_7 = 0
			local amount_15 = 16
		elseif Act == "Reel" then
			local v_126 = value_118 / FogHeight.Claw.Reel
			local value_160 = math.clamp(v_126, 0, 1)
			local value_161 = 1 - value_160 * value_160 * (3 - value_160 * 2)
			collectionData[value_119] = {
				["Position"] = nil,
				["Lines"] = nil,
				["rbxasset://textures/particles/sparkles_main.dds"] = 0,
				["Swing"] = value_161 * 3 + 0.3,
				["Out"] = value_161 * 0.7 + 0.2
			}
			collectionData[-value_119] = {
				["Position"] = nil,
				["Lines"] = nil,
				["rbxasset://textures/particles/sparkles_main.dds"] = 0,
				["Swing"] = value_161 * -0.4 + 0,
				["Out"] = value_161 * 0.49999999999999994 + 0.2
			}
			amount_6 = value_161 * 0.5
			amount_9 = value_161 * 0.4
			amount_8 = -value_119 * 0.4 * value_161
			local amount_15 = 14
		end

		if flag_21 then
			amount_6 = amount_6 + (-0.12 - amount_6) * 0.85
			amount_7 = amount_7 * 0.2
			amount_10 = math.min(amount_10, 0.4)
		end

		local value_162 = 8 * 1.5

		if flag_23 then
			ScreamUntil.Tip = amount_6
			ScreamUntil.TipV = 0
			ScreamUntil.Roll = amount_7
			ScreamUntil.RollV = 0
			ScreamUntil.Twist = amount_8
			ScreamUntil.TwistV = 0
			ScreamUntil.Head = amount_9
			ScreamUntil.HeadV = 0
			ScreamUntil.Aside = Aside_3
			ScreamUntil.HeadYaw = amount_11
			ScreamUntil.HeadRoll = amount_12

			for index_33, collection_10 in collectionData do
				local v_127 = ScreamUntil.Arms[index_33]
				v_127.Swing = collection_10.Swing
				v_127.Out = collection_10.Out
				v_127.Turn = collection_10.Turn
				v_127.SwingV = 0
				v_127.OutV = 0
				v_127.TurnV = 0
				v_127.Spin = collection_10.Spin or 0
				v_127.SpinV = 0
				v_127.Shift = collection_10.Shift or Vector3.new(0, 0, 0)
			end
		else
			local TipV = ScreamUntil.TipV
			local value_163 = ScreamUntil.Tip - amount_6
			local v_128 = -value_162 * value_110
			local value_164 = math.exp(v_128)
			local value_165 = TipV + value_162 * value_163
			local v_129 = amount_6 + (value_163 + value_165 * value_110) * value_164
			local v_130 = (TipV - value_162 * value_165 * value_110) * value_164
			ScreamUntil.Tip = v_129
			ScreamUntil.TipV = v_130
			local RollV = ScreamUntil.RollV
			local value_166 = amount_13 * 1.5
			local value_167 = ScreamUntil.Roll - amount_7
			local v_131 = -value_166 * value_110
			local value_168 = math.exp(v_131)
			local value_169 = RollV + value_166 * value_167
			local v_132 = amount_7 + (value_167 + value_169 * value_110) * value_168
			local v_133 = (RollV - value_166 * value_169 * value_110) * value_168
			ScreamUntil.Roll = v_132
			ScreamUntil.RollV = v_133
			local TwistV = ScreamUntil.TwistV
			local value_170 = ScreamUntil.Twist - amount_8
			local v_134 = -value_162 * value_110
			local value_171 = math.exp(v_134)
			local value_172 = TwistV + value_162 * value_170
			local v_135 = amount_8 + (value_170 + value_172 * value_110) * value_171
			local v_136 = (TwistV - value_162 * value_172 * value_110) * value_171
			ScreamUntil.Twist = v_135
			ScreamUntil.TwistV = v_136
			local HeadV = ScreamUntil.HeadV
			local value_173 = ScreamUntil.Head - amount_9
			local v_137 = -value_162 * value_110
			local value_174 = math.exp(v_137)
			local value_175 = HeadV + value_162 * value_173
			local v_138 = amount_9 + (value_173 + value_175 * value_110) * value_174
			local v_139 = (HeadV - value_162 * value_175 * value_110) * value_174
			ScreamUntil.Head = v_138
			ScreamUntil.HeadV = v_139
			local value_176 = -value_162 * value_110
			local value_177 = 1 - math.exp(value_176)
			ScreamUntil.Aside = (ScreamUntil.Aside or Vector3.new(0, 0, 0)):Lerp(Aside_3, value_177)
			local HeadYaw = ScreamUntil.HeadYaw or 0
			ScreamUntil.HeadYaw = HeadYaw + (amount_11 - HeadYaw) * value_177
			local HeadRoll = ScreamUntil.HeadRoll or 0
			ScreamUntil.HeadRoll = HeadRoll + (amount_12 - HeadRoll) * value_177

			for index_34, collection_11 in collectionData do
				local SwingV = ScreamUntil.Arms[index_34]
				local SwingV_2 = SwingV.SwingV
				local Swing_4 = collection_11.Swing
				local value_178 = SwingV.Swing - Swing_4
				local v_140 = -value_162 * value_110
				local value_179 = math.exp(v_140)
				local value_180 = SwingV_2 + value_162 * value_178
				local v_141 = Swing_4 + (value_178 + value_180 * value_110) * value_179
				local v_142 = (SwingV_2 - value_162 * value_180 * value_110) * value_179
				SwingV.Swing = v_141
				SwingV.SwingV = v_142
				local OutV = SwingV.OutV
				local Out = collection_11.Out
				local value_181 = SwingV.Out - Out
				local v_143 = -value_162 * value_110
				local value_182 = math.exp(v_143)
				local value_183 = OutV + value_162 * value_181
				local v_144 = Out + (value_181 + value_183 * value_110) * value_182
				local v_145 = (OutV - value_162 * value_183 * value_110) * value_182
				SwingV.Out = v_144
				SwingV.OutV = v_145
				local TurnV = SwingV.TurnV
				local Turn = collection_11.Turn
				local value_184 = SwingV.Turn - Turn
				local v_146 = -value_162 * value_110
				local value_185 = math.exp(v_146)
				local value_186 = TurnV + value_162 * value_184
				local v_147 = Turn + (value_184 + value_186 * value_110) * value_185
				local v_148 = (TurnV - value_162 * value_186 * value_110) * value_185
				SwingV.Turn = v_147
				SwingV.TurnV = v_148
				local SpinV = SwingV.SpinV
				local Spin_2 = collection_11.Spin or 0
				local value_187 = SwingV.Spin - Spin_2
				local v_149 = -value_162 * value_110
				local value_188 = math.exp(v_149)
				local value_189 = SpinV + value_162 * value_187
				local v_150 = Spin_2 + (value_187 + value_189 * value_110) * value_188
				local v_151 = (SpinV - value_162 * value_189 * value_110) * value_188
				SwingV.Spin = v_150
				SwingV.SpinV = v_151
				SwingV.Shift = (SwingV.Shift or Vector3.new(0, 0, 0)):Lerp(collection_11.Shift or Vector3.new(0, 0, 0), value_177)
			end

			if Act == "Swipe" then
				local flag_26 = SwipeKind_4 == "Hug" and true or flag_25

				for index_35, collection_12 in collectionData do
					if index_35 ~= value_119 and not flag_26 then
						continue
					end

					v_5.Swing = collection_12.Swing
					v_5.Out = collection_12.Out
					v_5.Turn = collection_12.Turn
					v_5.Spin = collection_12.Spin or ScreamUntil.Arms[index_35].Spin
					v_5.Shift = collection_12.Shift or Vector3.new(0, 0, 0)
				end

				if flag_25 then
					ScreamUntil.Tip = amount_6
					ScreamUntil.TipV = 0
					ScreamUntil.Roll = amount_7
					ScreamUntil.RollV = 0
					ScreamUntil.Twist = amount_8
					ScreamUntil.TwistV = 0
					ScreamUntil.Head = amount_9
					ScreamUntil.HeadV = 0
					ScreamUntil.Aside = Aside_3
					ScreamUntil.HeadYaw = amount_11
					ScreamUntil.HeadRoll = amount_12
				end
			end
		end

		local value_190 = value_109 * 2.1
		local value_191 = math.sin(value_190) * 0.32 * (1 - value_122)
		local X_9 = X_6 + Vector3.new(0, value_191, 0)
		local value_192 = CFrame.lookAt(X_9, X_9 + ScreamUntil.Facing)
		ScreamUntil.Look = value_192
		local value_193 = (value_192 + value_192:VectorToWorldSpace(ScreamUntil.Aside or Vector3.new(0, 0, 0))) * CFrame.Angles(0, ScreamUntil.Twist, 0)
		local value_194 = value_109 * 0.7
		local value_195 = value_193 * CFrame.Angles(ScreamUntil.Tip, 0, ScreamUntil.Roll + math.sin(value_194) * 0.04) * CFrame.Angles(0, value_120, 0)
		local v_152 = (X_9.Y - ArenaLayout.groundAt(X_9.X, X_9.Z) - 1.5 - 0.4) / 3
		local v_153 = math.clamp(v_152, -1, 1)
		local v_154 = math.acos(v_153)
		local LegsV = ScreamUntil.LegsV
		local value_196 = ScreamUntil.Legs - amount_10
		local v_155 = value_110 * -9
		local value_197 = math.exp(v_155)
		local value_198 = LegsV + value_196 * 9
		local v_156 = amount_10 + (value_196 + value_198 * value_110) * value_197
		local v_157 = (LegsV - value_198 * 9 * value_110) * value_197
		ScreamUntil.Legs = v_156
		ScreamUntil.LegsV = v_157
		local v_158 = math.max(ScreamUntil.Legs, v_154)
		local v_159 = math.min(v_158, 1.4)
		local v_160 = fadeOf(Act, value_118)
		local v_161 = fading(ScreamUntil, Act, value_110)
		local value_199 = math.max(v_160, v_161)
		local amount_18

		if Act == "Wake" or (Act == "Serene" or Act == "Rouse") then
			amount_18 = 1
		elseif Act == "Turn" then
			local v_162 = value_118 / FogHeight.Serene.Eyes
			local value_200 = math.clamp(v_162, 0, 1)
			amount_18 = 1 - value_200 * value_200 * (3 - value_200 * 2)
		else
			amount_18 = 0
		end

		local amount_19

		if Act == "Turn" then
			local v_163 = (value_118 - FogHeight.Serene.Turn) / FogHeight.Serene.Claws
			local value_201 = math.clamp(v_163, 0, 1)
			amount_19 = 1 - value_201 * value_201 * (3 - value_201 * 2)
		else
			amount_19 = amount_18
		end

		local cFrame = CFrame.new(0, 1.5, 0)
		local v_164 = {}
		local v_165 = {}

		for index_36, Clear in ScreamUntil.Pieces do
			if Clear.Arm then
				local Arm_2 = Clear.Arm
				local Shift_3 = ScreamUntil.Arms[Arm_2]
				local cFrame_2 = CFrame.new(Arm_2 * Ghost.Shoulder.X, Ghost.Shoulder.Y, Ghost.Shoulder.Z)
				local v_166 = cFrame_2 * CFrame.new(Shift_3.Shift or Vector3.new(0, 0, 0)) * CFrame.Angles(Shift_3.Swing, Arm_2 * Shift_3.Turn, Arm_2 * Shift_3.Out) * CFrame.Angles(0, Arm_2 * Shift_3.Spin, 0) * cFrame_2:Inverse() * v_22
			elseif Clear.Leg then
				local Leg = Clear.Leg
				local cFrame_3 = CFrame.new(Leg * 0.5 * 1.5, -1.5, 0)
				local value_202 = -v_159
				local value_203 = value_109 * 1.7 + Leg * 1.3
				local value_204 = value_202 + math.sin(value_203) * 0.1
				local value_205 = value_109 * 1.1 + Leg
				local v_167 = cFrame_3 * CFrame.Angles(value_204, 0, Leg * (math.sin(value_205) * 0.03 + 0.04)) * cFrame_3:Inverse() * v_22
			elseif Clear.Head then
				local v_168 = cFrame * CFrame.Angles(ScreamUntil.Head, ScreamUntil.HeadYaw or 0, ScreamUntil.HeadRoll or 0) * cFrame:Inverse() * v_22
			end

			table.insert(v_164, Clear.Part)
			local v_169 = value_195 * Clear.At
			table.insert(v_165, v_169)

			if Clear.Part.Name == "Head" then
				local v_170 = value_195 * v_22
			end

			local part_11 = Clear.Part
			local value_206 = 1 - Clear.Clear
			local value_207

			if Clear.Part.Name == "Claws" then
				value_207 = math.max(value_199, amount_19)
			else
				value_207 = value_199
			end

			part_11.Transparency = Clear.Clear + value_206 * value_207
		end

		table.insert(v_164, ScreamUntil.Aura)
		local v_171 = value_195 * CFrame.new(0, -0.65, 0)
		table.insert(v_165, v_171)
		table.insert(v_164, ScreamUntil.AuraCore)
		local v_172 = value_195 * CFrame.new(0, -0.3, 0)
		table.insert(v_165, v_172)
		table.insert(v_164, ScreamUntil.Voice)
		table.insert(v_165, value_195)
		workspace:BulkMoveTo(v_164, v_165, Enum.BulkMoveMode.FireCFrameChanged)
		ScreamUntil.Face.Transparency = value_199
		showFace(ScreamUntil, 1 - amount_18)

		for index_37, entry_10 in ScreamUntil.Textures do
			entry_10.Transparency = FogHeight.Cloth.Clear + (1 - FogHeight.Cloth.Clear) * value_199
		end

		ScreamUntil.Light.Brightness = 1.6 * (1 - value_199)
		ScreamUntil.Smoke.Enabled = value_199 < 0.9
		ScreamUntil.Strands.Enabled = value_199 < 0.9

		if Act and (state_table[Act] and (model_3:GetAttribute("SwipeKind") == "Overhead" and (value_199 < 0.5 and (ScreamUntil.Velocity.Magnitude >= 50 and value_109 - (ScreamUntil.AfterAt or 0) >= 0.045)))) then
			ScreamUntil.AfterAt = value_109
			afterimage(ScreamUntil)
		end

		local Lines_2 = ScreamUntil.Lines
		local flag_27

		if value_199 < 0.9 then
			flag_27 = value_109 < ScreamUntil.ScreamUntil
		else
			flag_27 = false
		end

		Lines_2.Enabled = flag_27
		local ScreamSoon = model_3:GetAttribute("ScreamSoon")

		if type(ScreamSoon) == "number" and ScreamSoon ~= ScreamUntil.ScreamSeen then
			ScreamUntil.ScreamSeen = ScreamSoon
			ScreamUntil.ScreamFrom = ScreamSoon
			local Scream = FogHeight.Scream
			local value_208 = math.max(Scream.Early, Scream.OpeningEarly)
			local value_209 = Scream.Wind * Faster_2
			local capturedVar_u_173 = value_208 + math.max(value_209, FogHeight.Serene.Turn) + Scream.Hold * Faster_2
			local v_174 = ScreamSoon - workspace:GetServerTimeNow()
			task.delay(math.max(0, v_174), function() --[[ Line: 2175 ]]
				--[[
				Upvalues:
					[1] = ScreamUntil
					[2] = scream
					[3] = FogHeight
					[4] = capturedVar_u_173
				--]]
				if ScreamUntil.Model.Parent then
					scream(FogHeight.Sounds.Tell.Scream, ScreamUntil.Root.Position, 1.6, 0, capturedVar_u_173)
				end
			end)
		end

		local ClawScream = model_3:GetAttribute("ClawScream")

		if type(ClawScream) == "number" and ClawScream ~= ScreamUntil.ClawSeen then
			ScreamUntil.ClawSeen = ClawScream
			ScreamUntil.ClawFrom = ClawScream

			if workspace:GetServerTimeNow() - ClawScream < 1 then
				scream(FogHeight.Sounds.Tell.Claw, ScreamUntil.Root.Position, 1.4, 0, nil, 0.05)
			end
		end

		if Act ~= ScreamUntil.Act then
			ScreamUntil.Act = Act

			if Act == "Laugh" then
				onHead(soundAt(FogHeight.Sounds.Laugh, X_6, 1.3, nil, nil))
				return
			end

			if Act == "Fall" then
				onHead(soundAt(FogHeight.Sounds.Fall, X_6, 1.6, nil, nil))
				local Rage_3 = Drawn
				puff(X_6, color:Lerp(FogHeight.Enrage.Glow, not Rage_3 and 0 or Rage_3.Rage), 40, { 3, 7 }, 2.5, 8, Vector3.new(4, 7, 3))
				return
			end

			if Act == "Swipe" and (model_3:GetAttribute("SwipeKind") ~= "Jumpscare" and model_3:GetAttribute("SwipeKind") ~= "Hug") and workspace:GetServerTimeNow() - (ScreamUntil.ClawFrom or (-1 / 0)) > 3 then
				scream(FogHeight.Sounds.Tell.Claw, X_6, 1.4, 0, nil, 0.05)
				return
			end

			if (Act == "Scream" or Act == "Turn") and workspace:GetServerTimeNow() - (ScreamUntil.ScreamFrom or (-1 / 0)) > 3 then
				local Turn_2

				if Act == "Turn" then
					Turn_2 = FogHeight.Serene.Turn
				else
					Turn_2 = FogHeight.Scream.Wind * Faster_2
				end

				scream(FogHeight.Sounds.Tell.Scream, X_6, 1.6, Turn_2, Turn_2 + FogHeight.Scream.Hold * Faster_2)
				return
			end

			if Act == "Hide" then
				onHead(soundAt(FogHeight.Sounds.Pass, X_6, 1.2, nil, nil))
				local Rage_4 = Drawn
				puff(X_6, color:Lerp(FogHeight.Enrage.Glow, not Rage_4 and 0 or Rage_4.Rage), 22, { 2, 4.5 }, 1.4, 5, Vector3.new(4, 7, 3))
				return
			end

			if Act == "Lurk" then
				onHead(soundAt(FogHeight.Sounds.Vanish, X_6, 1.3, nil, nil))
				return
			end

			if Act == "Blink" then
				onHead(soundAt(FogHeight.Sounds.Pass, X_6, 1.2, nil, nil))
				local Rage_5 = Drawn
				puff(X_6, color:Lerp(FogHeight.Enrage.Glow, not Rage_5 and 0 or Rage_5.Rage), 22, { 2, 4.5 }, 1.4, 5, Vector3.new(4, 7, 3))
				return
			end

			if Act == "Appear" then
				local Rage_6 = Drawn
				puff(X_6, color:Lerp(FogHeight.Enrage.Glow, not Rage_6 and 0 or Rage_6.Rage), 14, { 1.5, 3.5 }, 0.9, 4, Vector3.new(4, 7, 3))
				return
			end

			if Act == "Charge" then
				scream(FogHeight.Sounds.Tell.Charge, X_6, 1.8, FogHeight.Sneak.Tell * Faster_2, nil, 0.03, 0.85)
				ScreamUntil.ClawFrom = workspace:GetServerTimeNow()
				local Rage_7 = Drawn
				puff(X_6, color:Lerp(FogHeight.Enrage.Glow, not Rage_7 and 0 or Rage_7.Rage), 12, { 1.5, 3 }, 0.8, 4, Vector3.new(4, 7, 3))
				return
			end

			if Act == "Vanish" then
				onHead(soundAt(FogHeight.Sounds.Vanish, X_6, 1.3, nil, nil))
				local Rage_8 = Drawn
				puff(X_6, color:Lerp(FogHeight.Enrage.Glow, not Rage_8 and 0 or Rage_8.Rage), 22, { 2, 4.5 }, 1.4, 5, Vector3.new(4, 7, 3))
				return
			end

			if Act == "Jumpscare" then
				onHead(soundAt(FogHeight.Sounds.Tell.Jumpscare, X_6, 2.4, 0.02, nil))
				local Rage_9 = Drawn
				puff(X_6, color:Lerp(FogHeight.Enrage.Glow, not Rage_9 and 0 or Rage_9.Rage), 16, { 1.5, 3.5 }, 0.8, 6, Vector3.new(4, 7, 3))

				if Target == localPlayer.UserId then
					CameraLock.shake(FogHeight.Jumpscare.Shake)
					CameraLock.punch(-5)
					return
				end
			elseif Act == "Enrage" then
				scream(FogHeight.Sounds.Enrage, X_6, 1.8, 0.4, FogHeight.Enrage.Hold, 0.02, 0.7)
				puff(X_6, FogHeight.Enrage.Glow, 36, { 2.5, 6 }, 1.6, 9, Vector3.new(4, 7, 3))
			end
		end
	end
end

local function screamDark(value_210: vector) --[[ Line: 2263 ]]
	--[[
	Upvalues:
		[1] = FogHeight
		[2] = localPlayer
		[3] = TweenService
	--]]
	local Scream_2 = FogHeight.Scream
	local v_175 = localPlayer.Character

	if v_175 then
		v_175 = v_175:FindFirstChild("HumanoidRootPart")
	end

	if v_175 ~= nil and (v_175:IsA("BasePart") and (v_175.Position - value_210).Magnitude <= Scream_2.Reach) then
		local GhostScreamDark = Instance.new("ColorCorrectionEffect")
		GhostScreamDark.Name = "GhostScreamDark"
		GhostScreamDark.Brightness = -Scream_2.Dark
		GhostScreamDark.Contrast = 0.1
		GhostScreamDark.Parent = game:GetService("Lighting")
		local Completed = TweenService:Create(GhostScreamDark, TweenInfo.new(Scream_2.DarkFor, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
			["CanQuery"] = 0,
			["CastShadow"] = 0
		})
		Completed.Completed:Once(function() --[[ Line: 2276 ]]
			--[[
			Upvalues:
				[1] = GhostScreamDark
			--]]
			GhostScreamDark:Destroy()
		end)
		Completed:Play()
	end
end

local flag_28 = nil
local amount_20 = nil
local flag_29 = false

local function makeRing() --[[ Line: 2291 ]]
	--[[
	Upvalues:
		[1] = flag_29
		[2] = AssetService
		[3] = amount_20
		[4] = flag_28
	--]]
	if not flag_29 then
		flag_29 = true
		local vector2_3 = Vector2.new(256, 256)

		local function v_177() --[[ Line: 2297 ]]
			--[[
			Upvalues:
				[1] = AssetService
				[2] = vector2_3
				[3] = amount_20
				[4] = flag_28
			--]]
			local v_176 = buffer.create(262144)

			for index_38 = 0, 255 do
				local value_211 = (index_38 + 0.5) / 256 * 2 - 1

				for index_39 = 0, 255 do
					local amount_21 = (index_39 + 0.5) / 256 * 2 - 1
					local value_212 = amount_21 * amount_21 + value_211 * value_211
					amount_21 = math.sqrt(value_212)

					if amount_21 < 0.99 then
						value_212 = -((amount_21 - 0.92) / 0.03) ^ 2
						local amount_22 = math.exp(value_212)

						if amount_21 < 0.92 then
							value_212 = (amount_21 - 0.5) / 0.42
							amount_21 = math.clamp(value_212, 0, 1) ^ 3 * 0.45
						else
							amount_21 = 0
						end

						value_212 = math.max(amount_22, amount_21)
						amount_22 = math.clamp(value_212, 0, 1)
					else
						local amount_22 = 0
					end

					value_212 = (index_38 * 256 + index_39) * 4
					buffer.writeu8(v_176, value_212, 255)
					amount_21 = value_212 + 1
					buffer.writeu8(v_176, amount_21, 255)
					amount_21 = value_212 + 2
					buffer.writeu8(v_176, amount_21, 255)
					amount_21 = value_212 + 3
					value_212 = amount_22 * 255 + 0.5
					local amount_22 = math.floor(value_212)
					buffer.writeu8(v_176, amount_21, amount_22)
				end

				if index_38 % 32 ~= 31 then
					continue
				end

				task.wait()
			end

			local amount_22 = AssetService:CreateEditableImage({
				["RotSpeed"] = nil,
				["Size"] = vector2_3
			})
			amount_22:WritePixelsBuffer(Vector2.zero, vector2_3, v_176)
			amount_20 = amount_22
			flag_28 = Content.fromObject(amount_22)
		end

		local flag_30, v_178 = pcall(v_177)

		if not flag_30 then
			warn("[ghost] her scream\'s ring couldn\'t be drawn, the spheres only: " .. tostring(v_178))
		end
	end
end

local function screamRing(value_213: vector, value_214: number, value_215: number, imageColor: userdata, param_54: number) --[[ Line: 2334 ]]
	--[[
	Upvalues:
		[1] = flag_28
		[2] = v_u_1
		[3] = RunService
	--]]
	if flag_28 ~= nil then
		local ScreamRing = Instance.new("Part")
		ScreamRing.Name = "ScreamRing"
		ScreamRing.Size = Vector3.new(2, 2, 0.05)
		ScreamRing.Color = imageColor
		ScreamRing.Material = Enum.Material.Neon
		ScreamRing.Anchored = true
		ScreamRing.CanCollide = false
		ScreamRing.CanQuery = false
		ScreamRing.CanTouch = false
		ScreamRing.CastShadow = false
		ScreamRing.Transparency = 1
		ScreamRing.CFrame = CFrame.new(value_213)
		ScreamRing.Parent = v_u_1
		local collection_13 = {}

		for index_40, entry_11 in { Enum.NormalId.Front, Enum.NormalId.Back } do
			local gui_6 = Instance.new("SurfaceGui")
			gui_6.Face = entry_11
			gui_6.LightInfluence = 0
			gui_6.Brightness = param_54
			gui_6.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize
			gui_6.CanvasSize = Vector2.new(256, 256)
			local ilabel = Instance.new("ImageLabel")
			ilabel.BackgroundTransparency = 1
			ilabel.Size = UDim2.fromScale(1, 1)
			ilabel.ImageContent = v_24
			ilabel.ImageColor3 = imageColor
			ilabel.Parent = gui_6
			gui_6.Parent = ScreamRing
			table.insert(collection_13, ilabel)
		end

		local value_216 = os.clock()
		local capturedVar_u_179 = nil
		capturedVar_u_179 = RunService.RenderStepped:Connect(function() --[[ Line: 2362 ]]
			--[[
			Upvalues:
				[1] = value_216
				[2] = value_215
				[3] = ScreamRing
				[4] = capturedVar_u_179
				[5] = value_214
				[6] = value_213
				[7] = collection_13
			--]]
			local value_217 = (os.clock() - value_216) / value_215

			if value_217 >= 1 or ScreamRing.Parent == nil then
				capturedVar_u_179:Disconnect()
				ScreamRing:Destroy()
			else
				local v_180 = 2 + (value_214 - 2) * (1 - (1 - value_217) ^ 5)
				ScreamRing.Size = Vector3.new(v_180, v_180, 0.05)
				local v_181 = workspace.CurrentCamera
				local position_7 = not v_181 and Vector3.new(0, 0, 1) or v_181.CFrame.Position - value_213
				v_181 = ScreamRing
				local cFrame_4

				if position_7.Magnitude > 0.1 then
					cFrame_4 = CFrame.lookAt(value_213, value_213 + position_7)
				else
					cFrame_4 = CFrame.new(value_213)
				end

				v_181.CFrame = cFrame_4

				for index_41, collection_14 in collection_13 do
					collection_14.ImageTransparency = value_217 * value_217
				end
			end
		end)
	end
end

local ScreamWave_2 = nil
local flag_31 = false

local function makeBall() --[[ Line: 2394 ]]
	--[[
	Upvalues:
		[1] = flag_31
		[2] = AssetService
		[3] = ScreamWave_2
	--]]
	if flag_31 then
		return
	else
		flag_31 = true
		local CreateEditableMesh, capturedVar_u_182 = pcall(AssetService.CreateEditableMesh, AssetService)

		if CreateEditableMesh and capturedVar_u_182 ~= nil then
			local function v_188() --[[ Line: 2404 ]]
				--[[
				Upvalues:
					[1] = capturedVar_u_182
					[2] = AssetService
				--]]
				local entryData = {}
				local entry_12 = {}
				local entry_13 = {}

				for index_42 = 0, 32 do
					local value_218 = math.pi * index_42 / 32
					entryData[index_42] = {}
					entry_12[index_42] = {}
					entry_13[index_42] = {}

					for index_43 = 0, 48 do
						local value_219 = (math.pi * 2) * index_43 / 48
						local v_183 = math.sin(value_218) * math.cos(value_219)
						local v_184 = math.cos(value_218)
						local v_185 = math.sin(value_218) * math.sin(value_219)
						local vector3_11 = Vector3.new(v_183, v_184, v_185)
						entryData[index_42][index_43] = capturedVar_u_182:AddVertex(vector3_11 * 0.5)
						entry_12[index_42][index_43] = capturedVar_u_182:AddNormal(vector3_11)
						entry_13[index_42][index_43] = capturedVar_u_182:AddUV(Vector2.new(index_43 / 48, index_42 / 32))
					end
				end

				local function face_2(entityStateData, entityState_2, entityState_3) --[[ Line: 2419 ]]
					--[[
					Upvalues:
						[1] = capturedVar_u_182
						[2] = entryData
						[3] = entry_12
						[4] = entry_13
					--]]
					local v_186 = capturedVar_u_182:AddTriangle(entryData[entityStateData[1]][entityStateData[2]], entryData[entityState_2[1]][entityState_2[2]], entryData[entityState_3[1]][entityState_3[2]])
					capturedVar_u_182:SetFaceNormals(v_186, { entry_12[entityStateData[1]][entityStateData[2]], entry_12[entityState_2[1]][entityState_2[2]], entry_12[entityState_3[1]][entityState_3[2]] })
					capturedVar_u_182:SetFaceUVs(v_186, { entry_13[entityStateData[1]][entityStateData[2]], entry_13[entityState_2[1]][entityState_2[2]], entry_13[entityState_3[1]][entityState_3[2]] })
				end

				for index_44 = 0, 31 do
					for index_45 = 0, 47 do
						if index_44 > 0 then
							face_2({ index_44, index_45 }, { index_44, index_45 + 1 }, { index_44 + 1, index_45 })
						end

						if index_44 >= 31 then
							continue
						end

						face_2({ index_44, index_45 + 1 }, { index_44 + 1, index_45 + 1 }, { index_44 + 1, index_45 })
					end
				end

				local flag_32, v_187 = AssetService:CreateDataModelContentAsync(Content.fromObject(capturedVar_u_182))

				if flag_32 ~= Enum.CreateContentResult.Success then
					error("baking failed: " .. tostring(flag_32))
				end

				return AssetService:CreateMeshPartAsync(v_187, {
					["Vector2"] = nil,
					["SpreadAngle"] = nil,
					["CollisionFidelity"] = Enum.CollisionFidelity.Box,
					["RenderFidelity"] = Enum.RenderFidelity.Precise
				})
			end

			local flag_33, ScreamWave = pcall(v_188)
			capturedVar_u_182:Destroy()

			if flag_33 then
				ScreamWave.Name = "ScreamWave"
				ScreamWave.Material = Enum.Material.ForceField
				ScreamWave.Anchored = true
				ScreamWave.CanCollide = false
				ScreamWave.CanQuery = false
				ScreamWave.CanTouch = false
				ScreamWave.CastShadow = false
				pcall(function() --[[ Line: 2453 ]]
					--[[
					Upvalues:
						[1] = ScreamWave
					--]]
					ScreamWave.DoubleSided = true
				end)
				ScreamWave_2 = ScreamWave
			else
				warn("[ghost] her scream\'s smooth ball couldn\'t be made, the plain one instead: " .. tostring(ScreamWave))
			end
		else
			warn("[ghost] her scream\'s smooth ball couldn\'t be made, the plain one instead: " .. tostring(capturedVar_u_182))
			return
		end
	end
end

local function headNow(param_55: vector) --[[ Line: 2460 ]]
	--[[
	Upvalues:
		[1] = Drawn
	--]]
	local Pieces_4 = Drawn

	if Pieces_4 and Pieces_4.Look then
		for index_46, part_12 in Pieces_4.Pieces do
			if part_12.Part.Name ~= "Head" or not part_12.Part.Parent then
				continue
			end

			return part_12.Part.Position
		end
	end

	return param_55
end

local function screamWave(value_220: vector) --[[ Line: 2479 ]]
	--[[
	Upvalues:
		[1] = FogHeight
		[2] = screamDark
		[3] = Drawn
		[4] = color
		[5] = color_6
		[6] = headNow
		[7] = ScreamWave_2
		[8] = v_u_1
		[9] = TweenService
		[10] = config
		[11] = screamRing
		[12] = puff
		[13] = configTable
		[14] = localPlayer
		[15] = CameraLock
	--]]
	local Scream_3 = FogHeight.Scream
	screamDark(value_220)
	local Rage_10 = Drawn
	local capturedVar_u_189 = color:Lerp(FogHeight.Enrage.Glow, not Rage_10 and 0 or Rage_10.Rage):Lerp(color_6, 0.25)
	local v_190 = headNow(value_220)
	local value_221 = Scream_3.Reach * 2
	local v_191

	if ScreamWave_2 then
		v_191 = ScreamWave_2:Clone()
		v_191.Color = capturedVar_u_189
		v_191.Size = Vector3.new(2, 2, 2)
	else
		local partType_3 = Enum.PartType.Ball
		v_191 = Instance.new("Part")
		v_191.Name = "ScreamWave"

		if partType_3 then
			v_191.Shape = partType_3
		end

		v_191.Size = Vector3.new(2, 2, 2)
		v_191.Color = capturedVar_u_189
		v_191.Material = Enum.Material.Neon
		v_191.Anchored = true
		v_191.CanCollide = false
		v_191.CanQuery = false
		v_191.CanTouch = false
		v_191.CastShadow = false
		v_191.Material = Enum.Material.ForceField
	end

	v_191.CFrame = CFrame.new(v_190)
	v_191.Parent = v_u_1
	TweenService:Create(v_191, TweenInfo.new(config.Time, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
		["Enum"] = nil,
		["Size"] = Vector3.new(1, 1, 1) * value_221
	}):Play()
	TweenService:Create(v_191, TweenInfo.new(config.Time, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
		["Box"] = 1
	}):Play()
	task.delay(config.Time + 0.05, v_191.Destroy, v_191)
	screamRing(v_190, value_221, config.Time, capturedVar_u_189, config.Bright)
	task.delay(config.Echo.After, function() --[[ Line: 2508 ]]
		--[[
		Upvalues:
			[1] = screamRing
			[2] = headNow
			[3] = value_220
			[4] = value_221
			[5] = config
			[6] = capturedVar_u_189
		--]]
		screamRing(headNow(value_220), value_221 * config.Echo.Size, config.Time, capturedVar_u_189, config.Echo.Bright)
	end)
	local Rage_11 = Drawn
	puff(v_190, color:Lerp(FogHeight.Enrage.Glow, not Rage_11 and 0 or Rage_11.Rage):Lerp(color_6, 0.6), 14, { 3, 8 }, 0.9, 14, Vector3.new(4, 7, 3))
	local Rage_12 = Drawn
	local v_192 = color:Lerp(FogHeight.Enrage.Glow, not Rage_12 and 0 or Rage_12.Rage):Lerp(color_6, 0.7)
	local ScreamFlash = Instance.new("Part")
	ScreamFlash.Name = "ScreamFlash"
	ScreamFlash.Size = Vector3.new(0.2, 0.2, 0.2)
	ScreamFlash.Color = v_192
	ScreamFlash.Material = Enum.Material.Neon
	ScreamFlash.Anchored = true
	ScreamFlash.CanCollide = false
	ScreamFlash.CanQuery = false
	ScreamFlash.CanTouch = false
	ScreamFlash.CastShadow = false
	ScreamFlash.Transparency = 1
	ScreamFlash.CFrame = CFrame.new(v_190)
	ScreamFlash.Parent = v_u_1
	local PointLight_3 = Instance.new("PointLight")
	PointLight_3.Color = v_192
	PointLight_3.Range = 24
	PointLight_3.Brightness = 3
	PointLight_3.Shadows = false
	PointLight_3.Parent = ScreamFlash
	TweenService:Create(PointLight_3, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
		["wait"] = 0
	}):Play()
	task.delay(0.6, ScreamFlash.Destroy, ScreamFlash)
	local Lines_3 = Drawn
	local value_222 = Scream_3.Hold * ((not Lines_3 or Lines_3.Model:GetAttribute("Enraged") ~= true) and 1 or FogHeight.Enrage.Faster)

	if Lines_3 and Lines_3.Look then
		Lines_3.ScreamUntil = os.clock() + value_222
		Lines_3.Lines:Emit(configTable.Burst)
	end

	local v_193 = localPlayer.Character

	if v_193 then
		v_193 = localPlayer.Character:FindFirstChild("HumanoidRootPart")
	end

	if v_193 and v_193:IsA("BasePart") then
		local Magnitude = (v_193.Position - value_220).Magnitude

		if Magnitude < Scream_3.Shake then
			local value_223 = 1 - Magnitude / Scream_3.Shake
			CameraLock.shake(Scream_3.ShakeMost * value_223)
			CameraLock.rumble(configTable.Rumble * value_223, value_222)
		end
	end
end

local function parried(value_224: vector) --[[ Line: 2546 ]]
	--[[
	Upvalues:
		[1] = sparks
		[2] = Sounds
		[3] = SwordConfig
		[4] = localPlayer
		[5] = CameraLock
	--]]
	sparks(value_224, Color3.fromRGB(255, 232, 190), 28, 24)
	Sounds.play(SwordConfig.Sounds.ClashHeavy, value_224, 1)
	local v_194 = localPlayer.Character

	if v_194 then
		v_194 = localPlayer.Character:FindFirstChild("HumanoidRootPart")
	end

	if v_194 and (v_194:IsA("BasePart") and (v_194.Position - value_224).Magnitude < 15) then
		CameraLock.shake(0.25)
	end
end

local GhostFog_2 = nil
local GhostWall_2 = nil

local function outline() --[[ Line: 2559 ]]
	--[[
	Upvalues:
		[1] = ArenaLayout
	--]]
	local Temple = ArenaLayout.Forest.Temple
	return Temple and Temple.BossArena or {}
end

local function fogOn(flag_34: boolean) --[[ Line: 2564 ]]
	--[[
	Upvalues:
		[1] = GhostFog_2
		[2] = ArenaLayout
		[3] = FogHeight
		[4] = emitter
		[5] = v_u_1
	--]]
	if flag_34 and GhostFog_2 == nil then
		local GhostFog = Instance.new("Folder")
		GhostFog.Name = "GhostFog"
		local Temple_2 = ArenaLayout.Forest.Temple
		local collection_15 = Temple_2 and Temple_2.BossArena or {}

		for index_47, collection_16 in collection_15 do
			local v_195 = (collection_15[index_47 % #collection_15 + 1] - collection_16).Magnitude / FogHeight.FogEvery + 0.5
			local v_196 = math.floor(v_195)
			local value_225 = math.max(1, v_196)

			for index_48 = 0, value_225 - 1 do
				local X_10 = collection_16:Lerp(v_25, (index_48 + 0.5) / value_225)
				local vector3_12 = Vector3.new(FogHeight.FogEvery, FogHeight.FogHeight, 6)
				local color_15, v_197 = Color3.new(1, 1, 1)
				local FogBox = Instance.new("Part")
				FogBox.Name = "FogBox"

				if v_197 then
					FogBox.Shape = v_197
				end

				FogBox.Size = vector3_12
				FogBox.Color = color_15
				FogBox.Material = Enum.Material.Neon
				FogBox.Anchored = true
				FogBox.CanCollide = false
				FogBox.CanQuery = false
				FogBox.CanTouch = false
				FogBox.CastShadow = false
				FogBox.Transparency = 1
				local v_198 = ArenaLayout.groundAt(X_10.X, X_10.Y) + FogHeight.FogHeight / 2 - 2
				local vector3_13 = Vector3.new(X_10.X, v_198, X_10.Y)
				local v_199 = ArenaLayout.groundAt(X_10.X, X_10.Y) + FogHeight.FogHeight / 2 - 2
				FogBox.CFrame = CFrame.lookAt(vector3_13, (Vector3.new(v_25.X, v_199, v_25.Y)))
				FogBox.Parent = GhostFog
				local v_200 = emitter(FogBox, "rbxasset://textures/particles/smoke_main.dds", Color3.fromRGB(196, 212, 204), 3, { 9, 16 }, { 7, 11 }, 0.6)
				v_200.LightEmission = 0
				v_200.LightInfluence = 0.7
				v_200.Shape = Enum.ParticleEmitterShape.Box
				v_200.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
				v_200.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.25, 0.35), NumberSequenceKeypoint.new(1, 1) })
				v_200:Emit(3)
			end
		end

		GhostFog.Parent = v_u_1
		GhostFog_2 = GhostFog
	elseif not flag_34 and GhostFog_2 then
		local GhostFog_3 = GhostFog_2
		GhostFog_2 = nil

		for index_49, entry_14 in GhostFog_3:GetDescendants() do
			if not entry_14:IsA("ParticleEmitter") then
				continue
			end

			entry_14.Enabled = false
		end

		task.delay(12, function() --[[ Line: 2598 ]]
			--[[
			Upvalues:
				[1] = GhostFog_3
			--]]
			GhostFog_3:Destroy()
		end)
	end
end

local function wallOn(flag_35: boolean) --[[ Line: 2604 ]]
	--[[
	Upvalues:
		[1] = GhostWall_2
		[2] = ArenaLayout
		[3] = FogHeight
		[4] = v_u_1
	--]]
	if flag_35 and GhostWall_2 == nil then
		local GhostWall = Instance.new("Folder")
		GhostWall.Name = "GhostWall"
		local Temple_3 = ArenaLayout.Forest.Temple
		local collection_17 = Temple_3 and Temple_3.BossArena or {}

		for index_50, collection_18 in collection_17 do
			Temple_3 = collection_17[index_50 % #collection_17 + 1]
			local X_11 = (collection_18 + Temple_3) / 2
			local Wall = ArenaLayout.groundAt(collection_18.X, collection_18.Y)
			local value_226 = math.min(Wall, ArenaLayout.groundAt(Temple_3.X, Temple_3.Y)) - 6
			local flag_36 = FogHeight.Wall + 6
			local color_16 = (Temple_3 - collection_18).Magnitude + 2
			local vector3_14 = Vector3.new(2, flag_36, color_16)
			color_16, flag_36 = Color3.new(1, 1, 1)
			Wall = Instance.new("Part")
			Wall.Name = "Wall"

			if flag_36 then
				Wall.Shape = flag_36
			end

			Wall.Size = vector3_14
			Wall.Color = color_16
			Wall.Material = Enum.Material.Neon
			Wall.Anchored = true
			Wall.CanCollide = false
			Wall.CanQuery = false
			Wall.CanTouch = false
			Wall.CastShadow = false
			Wall.Transparency = 1
			Wall.Material = Enum.Material.SmoothPlastic
			Wall.CanCollide = true
			flag_36 = value_226 + (FogHeight.Wall + 6) / 2
			local vector3_15 = Vector3.new(X_11.X, flag_36, X_11.Y)
			flag_36 = value_226 + (FogHeight.Wall + 6) / 2
			Wall.CFrame = CFrame.lookAt(vector3_15, (Vector3.new(Temple_3.X, flag_36, Temple_3.Y)))
			Wall.Parent = GhostWall
		end

		GhostWall.Parent = v_u_1
		GhostWall_2 = GhostWall
	elseif not flag_35 and GhostWall_2 then
		GhostWall_2:Destroy()
		GhostWall_2 = nil
	end
end

local Dark = Ghost.Fight.Dark
local flag_37 = RunService:IsStudio()
local amount_23 = 0
local GhostDark = nil
local collection_19 = {}
local value_227 = -1

local function edgeAlpha(value_228: number, value_229: number) --[[ Line: 2654 ]]
	--[[
	Upvalues:
		[1] = Dark
	--]]
	local value_230 = 1 - 2 * Dark.EdgeWidth
	local value_231 = value_228 * value_228 + value_229 * value_229
	local v_201 = (math.sqrt(value_231) - value_230) / (1 - value_230)
	value_231 = math.max(0, v_201)
	return 1 - (1 - Dark.Edges) ^ (value_231 * value_231)
end

local function buildEdges(param_56: userdata) --[[ Line: 2660 ]]
	--[[
	Upvalues:
		[1] = AssetService
		[2] = Dark
		[3] = collection_19
	--]]
	local function v_202() --[[ Line: 2661 ]]
		--[[
		Upvalues:
			[1] = AssetService
		--]]
		return AssetService:CreateEditableImage({
			nil,
			["Size"] = Vector2.new(256, 256)
		})
	end

	local flag_38, WritePixelsBuffer_2 = pcall(v_202)

	if flag_38 and WritePixelsBuffer_2 then
		local flag_39 = buffer.create(262144)

		for index_51 = 0, 255 do
			for index_52 = 0, 255 do
				local value_232 = (index_52 + 0.5) / 256 * 2 - 1
				local value_233 = (index_51 + 0.5) / 256 * 2 - 1
				local v_204 = (index_51 * 256 + index_52) * 4 + 3
				local value_234 = 1 - 2 * Dark.EdgeWidth
				local value_235 = value_232 * value_232 + value_233 * value_233
				local v_205 = (math.sqrt(value_235) - value_234) / (1 - value_234)
				local value_236 = math.max(0, v_205)
				local v_206 = (1 - (1 - Dark.Edges) ^ (value_236 * value_236)) * 255 + 0.5
				local v_207 = math.floor(v_206)
				buffer.writeu8(flag_39, v_204, v_207)
			end
		end

		local WritePixelsBuffer = WritePixelsBuffer_2.WritePixelsBuffer
		local zero = Vector2.zero
		local vector2_4 = Vector2.new(256, 256)

		if pcall(WritePixelsBuffer, WritePixelsBuffer_2, zero, vector2_4, flag_39) then
			local Oval = Instance.new("ImageLabel")
			Oval.Name = "Oval"
			Oval.BackgroundTransparency = 1
			Oval.Size = UDim2.fromScale(1, 1)
			Oval.ScaleType = Enum.ScaleType.Stretch
			Oval.ImageContent = Content.fromObject(WritePixelsBuffer_2)
			Oval.ImageTransparency = 1
			Oval.Parent = param_56
			table.insert(collection_19, {
				["lineColours"] = nil,
				["ParticleEmitterShape"] = "ImageTransparency",
				["Item"] = Oval
			})
			return
		end

		WritePixelsBuffer_2:Destroy()
	end

	local EdgeWidth = Dark.EdgeWidth

	for index_53, entry_15 in { true, false } do
		local Band = Instance.new("Frame")
		Band.Name = "Band"
		Band.Position = UDim2.fromScale(0, entry_15 and 0 or 1 - EdgeWidth)
		Band.Size = UDim2.fromScale(1, EdgeWidth)
		Band.BackgroundColor3 = Color3.new(0, 0, 0)
		Band.BackgroundTransparency = 1
		Band.BorderSizePixel = 0
		local uiStyle = Instance.new("UIGradient")
		uiStyle.Rotation = entry_15 and 90 or 270
		uiStyle.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1 - Dark.Edges), NumberSequenceKeypoint.new(0.45, 1 - Dark.Edges * 0.3), NumberSequenceKeypoint.new(1, 1) })
		uiStyle.Parent = Band
		Band.Parent = param_56
		table.insert(collection_19, {
			["lineColours"] = nil,
			["ParticleEmitterShape"] = "BackgroundTransparency",
			["Item"] = Band
		})
	end
end

local function edges(value_237: number) --[[ Line: 2709 ]]
	--[[
	Upvalues:
		[1] = GhostDark
		[2] = localPlayer
		[3] = buildEdges
		[4] = value_227
		[5] = collection_19
	--]]
	if GhostDark == nil then
		local gui_7 = localPlayer:FindFirstChildOfClass("PlayerGui")

		if value_237 <= 0 or gui_7 == nil then
			return
		end

		local v_209 = Instance.new("ScreenGui")
		v_209.Name = "GhostDark"
		v_209.IgnoreGuiInset = true
		v_209.ScreenInsets = Enum.ScreenInsets.None
		v_209.ClipToDeviceSafeArea = false
		v_209.ResetOnSpawn = false
		v_209.DisplayOrder = -1
		buildEdges(v_209)
		v_209.Parent = gui_7
		GhostDark = v_209
	end

	local v_209 = GhostDark
	local gui_7 = value_237 - value_227

	if math.abs(gui_7) >= 0.005 then
		value_227 = value_237
		v_209.Enabled = value_237 > 0
		v_209 = 1 - math.clamp(value_237, 0, 1)

		for index_54, collection_20 in collection_19 do
			collection_20.Item[collection_20.Fade] = v_209
		end
	end
end

local function darken(value_238: number) --[[ Line: 2740 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = TempleExit
		[3] = flag_37
		[4] = ReplicatedStorage
		[5] = Dark
		[6] = amount_23
		[7] = UIState
		[8] = edges
	--]]
	local v_210 = localPlayer:GetAttribute("GhostSealed") == true and not TempleExit.active() and 1 or 0
	local StudioGhostDark

	if flag_37 then
		StudioGhostDark = ReplicatedStorage:GetAttribute("StudioGhostDark")

		if type(StudioGhostDark) ~= "number" then
			StudioGhostDark = v_210
		end
	else
		StudioGhostDark = v_210
	end

	local value_239 = value_238 / Dark.Ease
	local v_211, v_212

	if amount_23 < StudioGhostDark then
		v_211 = amount_23 + value_239
		v_212 = math.min(StudioGhostDark, v_211)
	else
		v_211 = amount_23 - value_239
		v_212 = math.max(StudioGhostDark, v_211)
	end

	amount_23 = v_212
	UIState.GhostDark = amount_23
	edges(amount_23)
end

local function hauntClaw(param_57: vector, param_58: vector, flag_40: boolean?, value_240: number?, param_59: number?, param_60) --[[ Line: 2775 ]]
	--[[
	Upvalues:
		[1] = Ghost
		[2] = localPlayer
		[3] = GhostSky
		[4] = v_u_2
		[5] = clawTable
		[6] = facingCamera
	--]]
	local camera_4 = workspace.CurrentCamera

	if camera_4 ~= nil then
		local v_213 = Ghost.Haunt.Slash
		local v_214 = localPlayer.Character

		if v_214 then
			v_214 = v_214:FindFirstChild("HumanoidRootPart")
		end

		if not flag_40 and (v_213 and (v_214 and v_214:IsA("BasePart"))) then
			local X_12 = v_214.Position - camera_4.CFrame.Position
			local vector3_16 = Vector3.new(X_12.X, 0, X_12.Z)

			if vector3_16.Magnitude > 0.5 then
				local value_241 = v_214.Position + vector3_16.Unit * (value_240 or v_213.Ahead)
				local param_61 = param_59 or v_213.Up
				param_57 = value_241 + Vector3.new(0, param_61, 0)
			end
		end

		GhostSky = v_u_2
		local X_12 = facingCamera(param_57, -param_58)
		v_213, v_214 = pcall(clawTable.claw, param_57, param_58, nil, false, nil, X_12, param_60)
		GhostSky = nil

		if not v_213 then
			warn("[ghost] the haunting\'s claw: " .. tostring(v_214))
		end
	end
end

local BodyTable = nil
local Sky = Ghost.Haunt.Sky
local collection_21 = {
	0,
	30,
	-30,
	60,
	-60,
	90,
	-90,
	120,
	-120,
	150,
	-150,
	180
}
local collection_22 = {
	0.5,
	0.7,
	0.85,
	0.93,
	0.98
}

local function flat(X_13: vector) --[[ Line: 2861 ]]
	return Vector3.new(X_13.X, 0, X_13.Z)
end

local function skyClock(HoldAt) --[[ Line: 2867 ]]
	return HoldAt.HoldAt or workspace:GetServerTimeNow()
end

local function skySeen(value_242: vector, value_243: vector, param_62: userdata) --[[ Line: 2873 ]]
	--[[
	Upvalues:
		[1] = v_u_2
		[2] = v_u_1
		[3] = CollectionService
	--]]
	local v_215 = { param_62, v_u_2, v_u_1 }

	for index_55, entry_16 in CollectionService:GetTagged("Fighter") do
		table.insert(v_215, entry_16)
	end

	local v_216 = workspace:FindFirstChild("KatanaFX")

	if v_216 then
		table.insert(v_215, v_216)
	end

	v_216 = RaycastParams.new()
	v_216.FilterType = Enum.RaycastFilterType.Exclude

	for index_56 = 1, 8 do
		v_216.FilterDescendantsInstances = v_215
		local Instance = workspace:Raycast(value_242, value_243 - value_242, v_216)

		if Instance == nil then
			return true
		end

		local Instance_2 = Instance.Instance

		if Instance_2:IsA("Terrain") or Instance_2:IsA("BasePart") and Instance_2.Transparency < 0.9 then
			return false
		end

		table.insert(v_215, Instance_2)
	end

	return false
end

local function skyCurve(Y_3: vector, Y_4: vector, value_244: number) --[[ Line: 2905 ]]
	local X_14 = Y_4 - Y_3
	local vector3_17 = Vector3.new(X_14.X, 0, X_14.Z)
	local Magnitude_2 = vector3_17.Magnitude
	local value_245 = Magnitude_2 <= 0.1 and Vector3.new(0, 0, -1) or vector3_17 / Magnitude_2
	local value_246 = Y_3.Y - Y_4.Y
	local value_247 = 1 - math.clamp(value_244, 0, 1)
	local value_248 = math.acos(value_247)
	value_247 = value_248 * 2
	local value_249 = Y_3 + value_245 * (Magnitude_2 * (value_247 - math.sin(value_247)) / math.pi)
	local value_250 = value_246 * (1 - math.cos(value_247)) / 2
	local v_217 = value_249 - Vector3.new(0, value_250, 0)
	value_250 = value_245 * (4 * Magnitude_2 / math.pi * math.sin(value_248))
	local value_251 = value_246 * 2 * math.cos(value_248)
	return v_217, value_250 - Vector3.new(0, value_251, 0)
end

local function skyPace(param_63: number) --[[ Line: 2919 ]]
	--[[
	Upvalues:
		[1] = Sky
	--]]
	local value_252 = math.clamp(param_63, 0, 1)
	local value_253 = math.max(Sky.Power, 1)
	return value_252 ^ value_253, value_253 * value_252 ^ (value_253 - 1)
end

local function skyPlace(value_254: vector, flag_41: userdata) --[[ Line: 2930 ]]
	--[[
	Upvalues:
		[1] = collection_21
		[2] = Sky
		[3] = skySeen
		[4] = collection_22
		[5] = skyCurve
	--]]
	local camera_5 = workspace.CurrentCamera

	if camera_5 then
		local LookVector = camera_5.CFrame.LookVector
		local vector3_18 = Vector3.new(LookVector.X, 0, LookVector.Z)
	else
		local LookVector = Vector3.new(0, 0, 0)
	end

	local Unit = LookVector.Magnitude <= 0.05 and Vector3.new(0, 0, -1) or LookVector.Unit
	local LookVector = value_254 + Vector3.new(0, 2, 0)
	local value_255 = nil

	for index_57, collection_23 in collection_21 do
		local value_256 = CFrame.Angles(0, math.rad(collection_23), 0):VectorToWorldSpace(Unit)
		local value_257 = value_254 + value_256 * Sky.Distance
		local flag_42 = value_257 + Vector3.new(0, Sky.Height, 0)

		if not skySeen(LookVector, flag_42, flag_41) then
			continue
		end

		value_255 = value_255 or value_256
		local value_258 = value_254 + value_256 * Sky.Ahead
		local flag_43 = value_258 + Vector3.new(0, Sky.Over, 0)

		for index_58, collection_24 in collection_22 do
			if skySeen(LookVector, skyCurve(flag_42, flag_43, collection_24), flag_41) then
				continue
			end

			local flag_44 = false
			break
		end

		if true then
			local value_259 = value_256
		end
	end

	local value_256 = nil or (value_255 or Unit)
	value_255 = value_254 + value_256 * Sky.Distance
	return value_255 + Vector3.new(0, Sky.Height, 0), value_256
end

local function skyTarget(ClawAt, flag_45: number) --[[ Line: 2962 ]]
	--[[
	Upvalues:
		[1] = Sky
	--]]
	local HumanoidRootPart_4 = ClawAt.Victim:FindFirstChild("HumanoidRootPart")

	if flag_45 < ClawAt.ClawAt and (HumanoidRootPart_4 and HumanoidRootPart_4:IsA("BasePart")) then
		local X_15 = ClawAt.Hover - HumanoidRootPart_4.Position
		local vector3_19 = Vector3.new(X_15.X, 0, X_15.Z)

		if vector3_19.Magnitude > 1 then
			ClawAt.Back = vector3_19.Unit
		end

		local value_260 = HumanoidRootPart_4.Position + ClawAt.Back * Sky.Ahead
		ClawAt.End = value_260 + Vector3.new(0, Sky.Over, 0)
	end

	return ClawAt.End
end

local function skyAt(ClawAt_2, value_261: number) --[[ Line: 2975 ]]
	--[[
	Upvalues:
		[1] = skyTarget
		[2] = Sky
		[3] = skyCurve
	--]]
	if value_261 < ClawAt_2.DiveAt then
		return ClawAt_2.Hover, Vector3.new(0, 0, 0)
	end

	local Y_5 = skyTarget(ClawAt_2, value_261)
	local v_218 = ClawAt_2.ClawAt - ClawAt_2.DiveAt
	local value_262 = math.max(v_218, 0.05)

	if value_261 < ClawAt_2.ClawAt then
		v_218 = (value_261 - ClawAt_2.DiveAt) / value_262
		local X_16 = math.clamp(v_218, 0, 1)
		local Hover = math.max(Sky.Power, 1)
		local v_219 = X_16 ^ Hover
		local After = Hover * X_16 ^ (Hover - 1)
		Hover, X_16 = skyCurve(ClawAt_2.Hover, Y_5, v_219)
		return Hover, X_16 * (After / value_262)
	end

	local After = Sky.After
	local Hover = ClawAt_2.Hover
	local X_16 = Y_5 - Hover
	local vector3_20 = Vector3.new(X_16.X, 0, X_16.Z)
	local Magnitude_3 = vector3_20.Magnitude
	local value_263 = Magnitude_3 <= 0.1 and Vector3.new(0, 0, -1) or vector3_20 / Magnitude_3
	local value_264 = Hover.Y - Y_5.Y
	local value_265 = Hover + value_263 * (Magnitude_3 * math.pi / math.pi)
	local value_266 = value_264 * 2 / 2
	local v_220 = value_265 - Vector3.new(0, value_266, 0)
	local value_267 = value_263 * (4 * Magnitude_3 / math.pi * 1)
	local value_268 = value_264 * 2 * 6.123233995736766e-17
	local X_17 = value_267 - Vector3.new(0, value_268, 0)
	value_267 = math.clamp(1, 0, 1)
	local value_269 = math.max(Sky.Power, 1)
	local value_270 = value_267 ^ value_269
	value_270 = value_269 * value_267 ^ (value_269 - 1)
	local X_18 = X_17.X
	local Z_4 = X_17.Z
	X_17 = Vector3.new(X_18, 0, Z_4) * (value_270 / value_262 * After.Keep)
	local value_271 = X_17 + Vector3.new(0, After.Up, 0)
	local v_221 = -After.Slow * (value_261 - ClawAt_2.ClawAt)
	local value_272 = math.exp(v_221)
	return Y_5 + value_271 * ((1 - value_272) / After.Slow), value_271 * value_272
end

local function skyLook(ClawAt_3) --[[ Line: 2997 ]]
	--[[
	Upvalues:
		[1] = BodyTable
		[2] = Sky
		[3] = skyAt
		[4] = SwordConfig
	--]]
	if BodyTable ~= ClawAt_3 or (not ClawAt_3.Ready or ClawAt_3.Ending) then
		return nil
	end

	local HoldAt_2 = ClawAt_3.HoldAt or workspace:GetServerTimeNow()

	if HoldAt_2 < ClawAt_3.LockAt or ClawAt_3.ClawAt + Sky.LockAfter < HoldAt_2 then
		return nil
	end

	local v_222 = skyAt(ClawAt_3, HoldAt_2)
	local FieldOfView = SwordConfig.Camera.FieldOfView
	local value_273 = (HoldAt_2 - ClawAt_3.LockAt) / Sky.ZoomIn
	local value_274 = math.clamp(value_273, 0, 1)
	value_273 = value_274 * value_274 * (3 - value_274 * 2)

	if ClawAt_3.DiveAt < HoldAt_2 then
		value_274 = HoldAt_2 - ClawAt_3.DiveAt
		local value_275 = ClawAt_3.ClawAt - ClawAt_3.DiveAt
		local v_223 = value_274 / math.max(value_275, 0.05)
		value_274 = math.clamp(v_223, 0, 1)
		value_273 = value_273 * (1 - value_274 * value_274)
	end

	return v_222, FieldOfView + (Sky.Zoom - FieldOfView) * value_273
end

local function skyVoice(Screamed, flag_46: number, value_276: vector) --[[ Line: 3019 ]]
	--[[
	Upvalues:
		[1] = Sky
		[2] = Sounds
		[3] = Ghost
	--]]
	local Scream_4 = Sky.Scream

	if type(Scream_4) == "table" then
		local Voice_2 = Screamed.Voice

		if Voice_2 == nil and (not Screamed.Screamed and (Screamed.StartAt + Scream_4.At <= flag_46 and flag_46 < Screamed.ClawAt)) then
			Screamed.Screamed = true
			local v_224 = Sounds.flat(Ghost.Haunt.Sounds.Scream, Scream_4.Volume * Scream_4.Least, 0)
			Screamed.Voice = v_224
		end

		if Voice_2 and Voice_2.Parent then
			local Magnitude_4 = (Screamed.Hover - Screamed.End).Magnitude

			if Magnitude_4 > 1 then
				local Magnitude_5 = 1 - (value_276 - Screamed.End).Magnitude / Magnitude_4
				local v_225 = math.clamp(Magnitude_5, 0, 1)
			else
				local amount_24 = 1
			end

			local Magnitude_5 = Screamed.ClawAt <= flag_46 and 1 or Magnitude_4
			Voice_2.Volume = Scream_4.Volume * (Scream_4.Least + (1 - Scream_4.Least) * Magnitude_5 ^ Scream_4.Curve)
		end
	end
end

local function skyOver(StartAt, flag_47: boolean?) --[[ Line: 3042 ]]
	--[[
	Upvalues:
		[1] = BodyTable
		[2] = CameraLock
		[3] = UIState
		[4] = TweenService
	--]]
	if BodyTable == StartAt then
		BodyTable = nil
		CameraLock.force(nil)
	end

	if UIState.SkyDive == StartAt.StartAt then
		UIState.SkyDive = nil
	end

	local v_226 = StartAt.Body

	if v_226 then
		StartAt.Body = nil
		v_226.Drawn:Destroy()
		v_226.Model:Destroy()
		CameraLock.drawGhostAt(nil)
	end

	v_226 = StartAt.Voice

	if v_226 and flag_47 then
		StartAt.Voice = nil

		if v_226.Parent then
			TweenService:Create(v_226, TweenInfo.new(0.5), {
				["Anchored"] = 0
			}):Play()
			task.delay(0.6, v_226.Destroy, v_226)
		end
	end
end

local function skyFrame(Cancelled) --[[ Line: 3068 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = skyAt
		[3] = skyOver
		[4] = FogHeight
		[5] = TweenService
		[6] = skyVoice
		[7] = GhostSky
		[8] = v_u_2
		[9] = pose
	--]]
	if Cancelled.Ready then
		local HoldAt_3 = Cancelled.HoldAt or workspace:GetServerTimeNow()
		local pose_2 = workspace:GetServerTimeNow() - HoldAt_3

		if Cancelled.Ending == nil then
			local v_228 = Cancelled.Victim:FindFirstChildOfClass("Humanoid")

			if localPlayer.Character == Cancelled.Victim and v_228 ~= nil then
				local Ending = v_228.Health > 0
			else
				local Ending = false
			end

			if Cancelled.Cancelled or not Ending and HoldAt_3 < Cancelled.ClawAt - 0.1 then
				Cancelled.Ending = HoldAt_3
				Cancelled.Held = skyAt(Cancelled, HoldAt_3)
			end
		end

		local Ending = Cancelled.Ending
		local v_228 = Cancelled.Body

		if v_228 == nil then
			skyOver(Cancelled, Ending ~= nil)
		else
			local value_277 = FogHeight.Claw.Swing * FogHeight.Chops.Overhead.Mark
			local Held = Cancelled.Held
			local position_8 = Vector3.new(0, 0, 0)
			local text, v_229

			if Ending then
				text = "Hide"
				v_229 = Cancelled.Voice

				if v_229 then
					Cancelled.Voice = nil

					if v_229.Parent then
						TweenService:Create(v_229, TweenInfo.new(0.5), {
							["NumberRange"] = 0
						}):Play()
						task.delay(0.6, v_229.Destroy, v_229)
					end
				end

				v_229 = Ending
			else
				Held, position_8 = skyAt(Cancelled, HoldAt_3)
				skyVoice(Cancelled, HoldAt_3, Held)

				if Cancelled.ClawAt + value_277 <= HoldAt_3 then
					v_229 = Cancelled.ClawAt + value_277
					text = "Hide"
				elseif Cancelled.ClawAt - value_277 <= HoldAt_3 then
					v_229 = Cancelled.ClawAt - value_277
					text = "Swipe"
				elseif Cancelled.ClawAt - FogHeight.Claw.Swoop.DiveLead <= HoldAt_3 then
					v_229 = Cancelled.ClawAt - FogHeight.Claw.Swoop.DiveLead
					text = "Dive"
				elseif Cancelled.DiveAt <= HoldAt_3 then
					v_229 = Cancelled.DiveAt - 0.2
					text = "Charge"
				elseif Cancelled.TurnAt <= HoldAt_3 then
					v_229 = Cancelled.TurnAt
					text = "Turn"
				else
					v_229 = Cancelled.WakeAt
					text = "Wake"
				end
			end

			local model_4 = v_228.Model

			if text ~= Cancelled.Act or pose_2 ~= 0 then
				Cancelled.Act = text
				model_4:SetAttribute("ActAt", v_229 + pose_2)
				model_4:SetAttribute("Act", text)
			end

			model_4:SetAttribute("MoveFrom", Held)
			model_4:SetAttribute("MoveTo", Held + position_8)
			model_4:SetAttribute("MoveAt", HoldAt_3 + pose_2)
			model_4:SetAttribute("MoveTeleportAt", HoldAt_3 + pose_2)
			GhostSky = v_u_2
			pose_2, position_8 = pcall(pose, v_228)
			GhostSky = nil

			if not pose_2 then
				error(position_8, 0)
			end

			if text == "Hide" and v_229 + 0.6 < HoldAt_3 then
				skyOver(Cancelled, Ending ~= nil)
			end
		end
	else
		return
	end
end

local function skyStep() --[[ Line: 3144 ]]
	--[[
	Upvalues:
		[1] = BodyTable
		[2] = skyFrame
		[3] = skyOver
	--]]
	if BodyTable ~= nil then
		local skyFrame_2, v_230 = pcall(skyFrame, v_44)

		if not skyFrame_2 then
			warn("[ghost] the night dive stopped: " .. tostring(v_230))
			skyOver(v_44, true)
		end
	end
end

local function skyStart(value_278: number, flag_48: userdata) --[[ Line: 3157 ]]
	--[[
	Upvalues:
		[1] = Sky
		[2] = BodyTable
		[3] = skyOver
		[4] = Ghost
		[5] = localPlayer
		[6] = skyPlace
		[7] = color
		[8] = v_u_2
		[9] = build
		[10] = makeSlashFrames
		[11] = CameraLock
		[12] = skyLook
		[13] = UIState
	--]]
	if type(Sky) == "table" and Sky.On ~= false then
		if BodyTable then
			skyOver(v_54, true)
		end

		local value_279 = value_278 + Ghost.Haunt.ClawAt

		if workspace:GetServerTimeNow() <= value_279 - 1 then
			local state_table_11 = {
				["Color"] = nil,
				["Enum"] = nil,
				["new"] = nil,
				["Material"] = nil,
				["Neon"] = nil,
				["Anchored"] = nil,
				["CanCollide"] = nil,
				["CanQuery"] = nil,
				["Victim"] = flag_48,
				["StartAt"] = value_278,
				["ClawAt"] = value_279,
				["PlaceAt"] = value_278 + Sky.WakeAt - 1,
				["WakeAt"] = value_278 + Sky.WakeAt,
				["LockAt"] = value_278 + Sky.LockAt,
				["TurnAt"] = value_278 + Sky.TurnAt,
				["DiveAt"] = value_278 + Sky.DiveAt
			}
			BodyTable = state_table_11
			task.spawn(function() --[[ Line: 3176 ]]
				--[[
				Upvalues:
					[1] = state_table_11
					[2] = flag_48
					[3] = BodyTable
					[4] = localPlayer
					[5] = skyPlace
					[6] = Sky
					[7] = color
					[8] = v_u_2
					[9] = build
					[10] = makeSlashFrames
					[11] = CameraLock
					[12] = skyLook
					[13] = UIState
					[14] = skyOver
				--]]
				local flag_49 = state_table_11.PlaceAt - workspace:GetServerTimeNow()

				if flag_49 > 0 then
					task.wait(flag_49)
				end

				local HumanoidRootPart_5 = flag_48:FindFirstChild("HumanoidRootPart")

				if BodyTable == state_table_11 and (not state_table_11.Cancelled and (localPlayer.Character == flag_48 and (HumanoidRootPart_5 ~= nil and HumanoidRootPart_5:IsA("BasePart")))) then
					local function v_233() --[[ Line: 3188 ]]
						--[[
						Upvalues:
							[1] = skyPlace
							[2] = HumanoidRootPart_5
							[3] = flag_48
							[4] = state_table_11
							[5] = Sky
							[6] = color
							[7] = localPlayer
							[8] = v_u_2
							[9] = build
							[10] = makeSlashFrames
							[11] = CameraLock
							[12] = skyLook
							[13] = UIState
						--]]
						local v_231, v_232 = skyPlace(HumanoidRootPart_5.Position, flag_48)
						local state_table_12 = state_table_11
						state_table_11.Hover = v_231
						state_table_12.Back = v_232
						local state_table_13 = state_table_11
						local value_280 = HumanoidRootPart_5.Position + v_232 * Sky.Ahead
						state_table_13.End = value_280 + Vector3.new(0, Sky.Over, 0)
						local SkyGhost = Instance.new("Model")
						SkyGhost.Name = "SkyGhost"
						local HumanoidRootPart = Instance.new("Part")
						HumanoidRootPart.Name = "HumanoidRootPart"
						HumanoidRootPart.Size = Vector3.new(2, 2, 1)
						HumanoidRootPart.Color = color
						HumanoidRootPart.Material = Enum.Material.Neon
						HumanoidRootPart.Anchored = true
						HumanoidRootPart.CanCollide = false
						HumanoidRootPart.CanQuery = false
						HumanoidRootPart.CanTouch = false
						HumanoidRootPart.CastShadow = false
						HumanoidRootPart.Transparency = 1
						HumanoidRootPart.CFrame = CFrame.new(v_231)
						HumanoidRootPart.Parent = SkyGhost
						SkyGhost:SetAttribute("MoveKind", "Sky")
						SkyGhost:SetAttribute("MoveTime", 1)
						SkyGhost:SetAttribute("SwipeKind", "Overhead")
						SkyGhost:SetAttribute("SwipeArm", 1)
						SkyGhost:SetAttribute("Target", localPlayer.UserId)
						SkyGhost.Parent = v_u_2
						state_table_11.Body = build(SkyGhost, v_u_2)

						if state_table_11.Body == nil then
							SkyGhost:Destroy()
							error("her body couldn\'t be built", 0)
						end

						task.spawn(makeSlashFrames)
						CameraLock.force(function() --[[ Line: 3210 ]]
							--[[
							Upvalues:
								[1] = skyLook
								[2] = state_table_11
							--]]
							return skyLook(state_table_11)
						end)
						UIState.SkyDive = state_table_11.StartAt
						state_table_11.Ready = true
					end

					local flag_50, v_234 = pcall(v_233)

					if not flag_50 then
						warn("[ghost] the night dive couldn\'t start: " .. tostring(v_234))
						skyOver(state_table_11, true)
					end
				elseif BodyTable == state_table_11 then
					BodyTable = nil
				end
			end)
		end
	else
		return
	end
end

if flag_37 then
	local StudioSkyDiveInput = Instance.new("BindableFunction")
	StudioSkyDiveInput.Name = "StudioSkyDiveInput"

	local function getStateTable(self_2, value_281, flag_51) --[[ Line: 3235 ]]
		--[[
		Upvalues:
			[1] = localPlayer
			[2] = skyStart
			[3] = Sky
			[4] = BodyTable
			[5] = UIState
			[6] = skyOver
			[7] = hauntClaw
			[8] = skyAt
		--]]
		local v_235, v_236

		if self_2 == "Play" then
			v_235 = localPlayer.Character

			if v_235 then
				skyStart(workspace:GetServerTimeNow() - Sky.WakeAt + 1 + (type(value_281) ~= "number" and 1 or value_281), v_235)
			end
		elseif self_2 == "Hold" then
			if BodyTable then
				v_236 = v_235.HoldAt

				if type(value_281) == "number" then
					v_235.HoldAt = v_235.StartAt + value_281
				elseif v_236 then
					local v_244 = workspace:GetServerTimeNow() - v_236

					for index_59, entry_17 in {
						"StartAt",
						"ClawAt",
						"PlaceAt",
						"WakeAt",
						"LockAt",
						"TurnAt",
						"DiveAt"
					} do
						v_235[entry_17] = v_235[entry_17] + v_244
					end

					if UIState.SkyDive ~= nil then
						UIState.SkyDive = v_235.StartAt
					end

					v_235.HoldAt = nil
				end
			end
		elseif self_2 == "Stop" then
			if BodyTable then
				skyOver(v_235, true)
			end
		elseif self_2 == "Claw" then
			v_235 = localPlayer.Character

			if v_235 then
				v_235 = v_235:FindFirstChild("HumanoidRootPart")
			end

			if v_235 and v_235:IsA("BasePart") then
				local v_244 = v_235.CFrame.LookVector
				local Voice_3 = v_235.Position + v_244 * 2.2 + Vector3.new(0, 0.6, 0)
				local v_239 = -v_244
				local v_240 = value_281 == "Before"

				if type(value_281) == "number" then
					local v_243 = value_281
				else
					local v_243 = nil
				end

				if type(flag_51) ~= "number" then
					flag_51 = nil
				end

				if value_281 == "Before" or not BodyTable then
					local Body = nil
				else
					local Body = BodyTable.Body
				end

				hauntClaw(Voice_3, v_239, v_240, v_243, flag_51, Body)
			end
		end

		local Body = BodyTable

		if Body == nil then
			return {
				["Vector2"] = false
			}
		end

		local v_243 = Body.HoldAt or workspace:GetServerTimeNow()
		local Voice_3 = Body.Voice
		local v_244 = {
			["Vector2"] = true,
			["emitter"] = nil,
			["ParticleFlipbookLayout"] = nil,
			["Grid4x4"] = nil,
			["FlipbookLayout"] = nil,
			["ParticleFlipbookMode"] = nil,
			["Loop"] = nil,
			["NumberSequenceKeypoint"] = nil,
			["FlipbookMode"] = nil,
			["Ready"] = Body.Ready == true,
			["Seconds"] = v_243 - Body.StartAt,
			["Held"] = Body.HoldAt ~= nil,
			["Act"] = Body.Act,
			["Ending"] = Body.Ending ~= nil,
			["Hover"] = Body.Hover
		}

		if Body.Ready then
			v_236 = skyAt(Body, v_243)
		else
			v_236 = nil
		end

		v_244.Position = v_236

		if Voice_3 and Voice_3.Parent then
			v_236 = Voice_3.Volume
		else
			v_236 = nil
		end

		v_244.Volume = v_236
		return v_244
	end
	StudioSkyDiveInput.OnInvoke = getStateTable

	StudioSkyDiveInput.Parent = ReplicatedStorage
end

local function watchModel(AncestryChanged: userdata) --[[ Line: 3294 ]]
	--[[
	Upvalues:
		[1] = makeSlashFrames
		[2] = makeRing
		[3] = makeBall
		[4] = build
		[5] = Drawn
		[6] = CameraLock
	--]]
	if AncestryChanged:IsA("Model") and AncestryChanged:GetAttribute("TempleGhost") == true then
		task.spawn(makeSlashFrames)
		task.spawn(makeRing)
		task.spawn(makeBall)
		task.spawn(function() --[[ Line: 3301 ]]
			--[[
			Upvalues:
				[1] = build
				[2] = AncestryChanged
				[3] = Drawn
				[4] = CameraLock
			--]]
			local Drawn_2 = build(AncestryChanged)

			if Drawn_2 ~= nil then
				if Drawn then
					Drawn.Drawn:Destroy()
				end

				Drawn = Drawn_2
				AncestryChanged.AncestryChanged:Connect(function() --[[ Line: 3310 ]]
					--[[
					Upvalues:
						[1] = AncestryChanged
						[2] = Drawn
						[3] = Drawn_2
						[4] = CameraLock
					--]]
					if AncestryChanged.Parent == nil and Drawn == Drawn_2 then
						Drawn_2.Drawn:Destroy()
						Drawn = nil
						CameraLock.drawGhostAt(nil)
					end
				end)
			end
		end)
	end
end

local function start() --[[ Line: 3320 ]]
	--[[
	Upvalues:
		[1] = v_u_1
		[2] = v_u_2
		[3] = watchModel
		[4] = RunService
		[5] = darken
		[6] = Drawn
		[7] = TempleExit
		[8] = pose
		[9] = skyStep
		[10] = fadeAfterimages
		[11] = fogOn
		[12] = ReplicatedStorage
		[13] = wallOn
		[14] = localPlayer
		[15] = hauntClaw
		[16] = BodyTable
		[17] = clawTable
		[18] = makeSlashFrames
		[19] = skyStart
		[20] = sparks
		[21] = color
		[22] = FogHeight
		[23] = puff
		[24] = onHead
		[25] = soundAt
		[26] = color_6
		[27] = Sounds
		[28] = screamWave
		[29] = parried
	--]]
	v_u_1 = Instance.new("Folder")
	v_u_1.Name = "GhostDrawn"
	v_u_1.Parent = workspace
	v_u_2 = Instance.new("Folder")
	v_u_2.Name = "GhostSky"
	v_u_2.Parent = workspace

	for index_60, entry_18 in workspace:GetChildren() do
		watchModel(entry_18)
	end

	workspace.ChildAdded:Connect(function(child) --[[ Line: 3330 ]]
		--[[
		Upvalues:
			[1] = watchModel
		--]]
		task.defer(watchModel, child)
	end)
	RunService.RenderStepped:Connect(function(deltaTime: number) --[[ Line: 3333 ]]
		--[[
		Upvalues:
			[1] = darken
			[2] = Drawn
			[3] = TempleExit
			[4] = pose
			[5] = skyStep
			[6] = fadeAfterimages
		--]]
		darken(deltaTime)
		local model_5 = Drawn

		if model_5 and (model_5.Model.Parent and not TempleExit.active()) then
			pose(model_5)
		end

		skyStep()
		fadeAfterimages()
	end)

	local function fightChanged() --[[ Line: 3342 ]]
		--[[
		Upvalues:
			[1] = fogOn
			[2] = ReplicatedStorage
		--]]
		fogOn(ReplicatedStorage:GetAttribute("GhostFight") == "On")
	end

	ReplicatedStorage:GetAttributeChangedSignal("GhostFight"):Connect(fightChanged)
	fogOn(ReplicatedStorage:GetAttribute("GhostFight") == "On")

	local function sealedChanged() --[[ Line: 3347 ]]
		--[[
		Upvalues:
			[1] = wallOn
			[2] = localPlayer
			[3] = TempleExit
		--]]
		local flag_52

		if localPlayer:GetAttribute("GhostSealed") == true then
			flag_52 = not TempleExit.active()
		else
			flag_52 = false
		end

		wallOn(flag_52)
	end

	localPlayer:GetAttributeChangedSignal("GhostSealed"):Connect(sealedChanged)
	localPlayer:GetAttributeChangedSignal("GhostExiting"):Connect(sealedChanged)
	local flag_53

	if localPlayer:GetAttribute("GhostSealed") == true then
		flag_53 = not TempleExit.active()
	else
		flag_53 = false
	end

	wallOn(flag_53)
	task.spawn(function() --[[ Line: 3353 ]]
		--[[
		Upvalues:
			[1] = ReplicatedStorage
			[2] = localPlayer
			[3] = hauntClaw
			[4] = BodyTable
			[5] = TempleExit
			[6] = clawTable
			[7] = makeSlashFrames
			[8] = skyStart
			[9] = sparks
			[10] = Drawn
			[11] = color
			[12] = FogHeight
			[13] = puff
			[14] = onHead
			[15] = soundAt
			[16] = color_6
			[17] = RunService
			[18] = Sounds
			[19] = screamWave
			[20] = parried
		--]]
		ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Ghost").OnClientEvent:Connect(function(arguments, flag_54, flag_55, flag_56, param_64, flag_57) --[[ Line: 3355 ]]
			--[[
			Upvalues:
				[1] = localPlayer
				[2] = hauntClaw
				[3] = BodyTable
				[4] = TempleExit
				[5] = clawTable
				[6] = makeSlashFrames
				[7] = skyStart
				[8] = sparks
				[9] = Drawn
				[10] = color
				[11] = FogHeight
				[12] = puff
				[13] = onHead
				[14] = soundAt
				[15] = color_6
				[16] = RunService
				[17] = Sounds
				[18] = screamWave
				[19] = parried
			--]]
			if arguments == "HauntClaw" and (typeof(flag_54) == "Vector3" and typeof(flag_55) == "Vector3") then
				if flag_56 == localPlayer.UserId then
					local Body_2

					if BodyTable then
						Body_2 = BodyTable.Body
					else
						Body_2 = nil
					end

					hauntClaw(flag_54, flag_55, nil, nil, nil, Body_2)
				elseif not TempleExit.active() then
					clawTable.claw(flag_54, flag_55)
				end
			elseif arguments == "Haunt" then
				task.spawn(makeSlashFrames)

				if type(flag_54) == "number" and (typeof(flag_55) == "Instance" and (flag_55:IsA("Model") and flag_55 == localPlayer.Character)) then
					skyStart(flag_54, flag_55)
				end

				return
			elseif arguments == "HauntEnd" then
				local StartAtTable = BodyTable

				if StartAtTable and StartAtTable.StartAt == flag_54 then
					StartAtTable.Cancelled = true
				end

				return
			elseif TempleExit.active() then
				return
			elseif typeof(flag_54) == "Vector3" then
				if arguments == "Hit" then
					local Rage_13 = Drawn
					sparks(flag_54, color:Lerp(FogHeight.Enrage.Glow, not Rage_13 and 0 or Rage_13.Rage), 26, 18)
					local Rage_14 = Drawn
					puff(flag_54, color:Lerp(FogHeight.Enrage.Glow, not Rage_14 and 0 or Rage_14.Rage), 8, { 1.5, 3 }, 0.8, 4)
					onHead(soundAt(FogHeight.Sounds.Screech, flag_54, 0.7, 0.1, 1.25))

					if Drawn then
						local value_282 = os.clock()
						v_62.FlashAt = value_282
						task.spawn(function() --[[ Line: 3397 ]]
							--[[
							Upvalues:
								[1] = v_62
								[2] = value_282
								[3] = color_6
								[4] = RunService
							--]]
							while v_62.FlashAt == value_282 and v_62.Drawn.Parent do
								local value_283 = (os.clock() - value_282) / 0.22

								if value_283 >= 1 then
									break
								end

								local v_245 = (1 - value_283) ^ 2

								for index_61, Colour in v_62.Pieces do
									Colour.Part.Color = Colour.Colour:Lerp(color_6, v_245)
								end

								RunService.RenderStepped:Wait()
							end

							if v_62.FlashAt == value_282 then
								for index_62, Colour_2 in v_62.Pieces do
									Colour_2.Part.Color = Colour_2.Colour
								end
							end
						end)
						return
					end
				else
					if arguments == "Pass" then
						local Rage_15 = Drawn
						puff(flag_54, color:Lerp(FogHeight.Enrage.Glow, not Rage_15 and 0 or Rage_15.Rage), 5, { 1, 2.2 }, 0.9, 2)
						local Pass = FogHeight.Sounds.Pass

						if not TempleExit.active() then
							Sounds.play(Pass, flag_54, 0.8, 0.06, nil)
						end
					end

					if arguments == "Struck" then
						local Rage_16 = Drawn
						puff(flag_54, color:Lerp(FogHeight.Enrage.Glow, not Rage_16 and 0 or Rage_16.Rage), 12, { 1.5, 3.5 }, 1.1, 5)
						return
					end

					if arguments == "Claw" and typeof(flag_55) == "Vector3" then
						if typeof(flag_56) ~= "Vector3" then
							flag_56 = nil
						end

						local v_246 = param_64 == "Slash"

						if type(flag_57) ~= "number" then
							flag_57 = nil
						end

						clawTable.claw(flag_54, flag_55, flag_56, v_246, flag_57)
						return
					end

					if arguments == "ClawHit" then
						local Claw_2 = FogHeight.Sounds.Claw

						if not TempleExit.active() then
							Sounds.play(Claw_2, flag_54, 1.6, 0.04, nil)
						end
					end

					if arguments == "Scream" then
						screamWave(flag_54)
						return
					end

					if arguments == "Parried" then
						parried(flag_54)
					end
				end
			end
		end)
	end)
end
clawTable.start = start

return clawTable
