-- [[ game.StarterPlayer.StarterPlayerScripts.Client.ShamisenLook ]]
-- Decompiled with x2125.xyz
local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
require(script.Parent.TempleExit)
local Shamisen = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("Shamisen"))
local ShamisenPose = require(script.Parent.ShamisenPose)
local Sounds = require(script.Parent.Sounds)
local UIState = require(script.Parent.UIState)
local slideTable = {}
local color = Color3.fromRGB(92, 48, 38)
local color_2 = Color3.fromRGB(62, 32, 26)
local color_3 = Color3.fromRGB(232, 220, 198)
local color_4 = Color3.fromRGB(205, 120, 52)
local color_5 = Color3.fromRGB(205, 160, 78)
local color_6 = Color3.fromRGB(214, 184, 122)
local color_7 = Color3.fromRGB(150, 116, 66)
local color_8 = Color3.fromRGB(122, 30, 30)
local color_9 = Color3.fromRGB(234, 224, 198)
local color_10 = Color3.fromRGB(140, 112, 72)
local color_11 = Color3.fromRGB(236, 212, 150)
local color_12 = Color3.fromRGB(20, 18, 18)
local config = {
	["lookAt"] = nil,
	["Angles"] = nil,
	["Magnitude"] = nil,
	["Vector3"] = nil,
	["PartType"] = nil,
	["Cylinder"] = nil,
	["rod"] = nil,
	["Wood"] = { color, Enum.Material.Wood },
	["Skins"] = { color_3, Enum.Material.SmoothPlastic },
	["Cover"] = { color_4, Enum.Material.SmoothPlastic },
	["Pegs"] = { color_6, Enum.Material.SmoothPlastic },
	["Brass"] = { color_5, Enum.Material.SmoothPlastic },
	["Cord"] = { color_8, Enum.Material.Fabric },
	["StringTails"] = { color_10, Enum.Material.SmoothPlastic }
}
local entry = { 0.026, 0.022, 0.018 }
local collection = {}
local collectionTable = setmetatable({}, {
	["BridgeY"] = "k"
})
local param = true
local ShamisenNotes = nil
local collectionState = {}
local entryTable = setmetatable({}, {
	["BridgeY"] = "k"
})
local v_u_1 = Shamisen.SOUND_SET

local function newPart(param_2: userdata, param_3: string, size: vector, cframe: userdata, color_13: CFrame, param_4, flag) --[[ Line: 122 ]]
	local part = Instance.new("Part")
	part.Name = param_3
	part.Size = size
	part.CFrame = cframe
	part.Color = color_13
	part.Material = param_4 or Enum.Material.SmoothPlastic
	part.TopSurface = Enum.SurfaceType.Smooth
	part.BottomSurface = Enum.SurfaceType.Smooth

	if flag then
		part.Shape = flag
	end

	part.Anchored = true
	part.CanCollide = false
	part.CanTouch = false
	part.CanQuery = false
	part.Massless = true
	part.Parent = param_2
	return part
end

local function rod(param_5: userdata, param_6: string, value: vector, value_2: vector, param_7: number, param_8: CFrame) --[[ Line: 144 ]]
	--[[
	Upvalues:
		[1] = newPart
	--]]
	local v_2 = CFrame.lookAt((value + value_2) / 2, value_2) * CFrame.Angles(0, (math.pi / 2), 0)
	return newPart(param_5, param_6, Vector3.new((value_2 - value).Magnitude, param_7, param_7), v_2, param_8, Enum.Material.SmoothPlastic, Enum.PartType.Cylinder)
end

local function finish(PrimaryPart: userdata) --[[ Line: 153 ]]
	local PrimaryPart_2 = PrimaryPart.PrimaryPart

	for index, position in PrimaryPart:GetDescendants() do
		if not position:IsA("BasePart") or position == PrimaryPart_2 then
			continue
		end

		local Weld = Instance.new("Weld")
		Weld.Part0 = PrimaryPart_2
		Weld.Part1 = position
		Weld.C0 = PrimaryPart_2.CFrame:ToObjectSpace(position.CFrame)
		Weld.Parent = position
	end

	for index_2, entry_2 in PrimaryPart:GetDescendants() do
		if not entry_2:IsA("BasePart") then
			continue
		end

		entry_2.Anchored = false
	end
end

local flag_2 = nil
local Bachi_2 = nil

local function addStrings(param_9: userdata, param_10: (...any) -> ...any) --[[ Line: 176 ]]
	--[[
	Upvalues:
		[1] = Shamisen
		[2] = rod
		[3] = color_10
		[4] = entry
	--]]
	for index_3, entry_3 in Shamisen.Size.Strings do
		local v_3 = Shamisen.SkinFront + 0.066
		local vector3 = Vector3.new(entry_3, Shamisen.BridgeY, v_3)
		v_3 = entry_3 * 0.6
		local v_4 = Shamisen.NeckFront + 0.022
		local vector3_2 = Vector3.new(v_3, Shamisen.NutY, v_4)
		rod(param_9, "Tail" .. index_3, param_10(entry_3), vector3, 0.016, color_10)
		rod(param_9, "String" .. index_3, vector3, vector3_2, entry[index_3], color_10)
	end
end

local function fromMeshes(param_11: userdata) --[[ Line: 190 ]]
	--[[
	Upvalues:
		[1] = color
		[2] = config
		[3] = addStrings
		[4] = Shamisen
	--]]
	local Shamisen_2 = Instance.new("Model")
	Shamisen_2.Name = "Shamisen"
	local Body = Instance.new("Part")
	Body.Name = "Body"
	Body.Size = Vector3.new(0.2, 0.2, 0.2)
	Body.CFrame = CFrame.identity
	Body.Color = color
	Body.Material = Enum.Material.SmoothPlastic
	Body.TopSurface = Enum.SurfaceType.Smooth
	Body.BottomSurface = Enum.SurfaceType.Smooth
	Body.Anchored = true
	Body.CanCollide = false
	Body.CanTouch = false
	Body.CanQuery = false
	Body.Massless = true
	Body.Parent = Shamisen_2
	Body.Transparency = 1
	Shamisen_2.PrimaryPart = Body

	for index_4, configTable in config do
		local flag_3 = param_11:FindFirstChild(index_4)

		if flag_3 == nil or not flag_3:IsA("MeshPart") then
			Shamisen_2:Destroy()
			return nil
		end

		local clonedFlag = flag_3:Clone()
		clonedFlag.Color = configTable[1]
		clonedFlag.Material = configTable[2]
		clonedFlag.Anchored = true
		clonedFlag.CanCollide = false
		clonedFlag.CanTouch = false
		clonedFlag.CanQuery = false
		clonedFlag.Massless = true
		clonedFlag.Parent = Shamisen_2
	end

	addStrings(Shamisen_2, function(value_3: number) --[[ Line: 213 ]]
		--[[
		Upvalues:
			[1] = Shamisen
		--]]
		local v_5 = value_3 * 0.5
		local v_6 = -Shamisen.Size.Body.Y / 2 - 0.025
		local v_7 = Shamisen.NeckFront + 0.01
		return Vector3.new(v_5, v_6, v_7)
	end)
	return Shamisen_2
end

local function fromParts() --[[ Line: 220 ]]
	--[[
	Upvalues:
		[1] = Shamisen
		[2] = color
		[3] = newPart
		[4] = color_3
		[5] = color_4
		[6] = color_2
		[7] = color_6
		[8] = color_7
		[9] = color_5
		[10] = addStrings
		[11] = color_8
		[12] = rod
	--]]
	local size_2 = Shamisen.Size
	local X = size_2.Body.X
	local Y = size_2.Body.Y
	local Z = size_2.Body.Z
	local X_2 = size_2.Neck.X
	local Y_2 = size_2.Neck.Y
	local Z_2 = size_2.Neck.Z
	local Head = size_2.Head
	local Shamisen_3 = Instance.new("Model")
	Shamisen_3.Name = "Shamisen"
	local material = Enum.Material.Wood
	local material_2 = Enum.Material.SmoothPlastic
	local value_4 = CFrame.Angles(0, (math.pi / 2), 0)
	local v_8 = X - 0.14
	local vector3_3 = Vector3.new(v_8, Y, Z)
	local Body_2 = Instance.new("Part")
	Body_2.Name = "Body"
	Body_2.Size = vector3_3
	Body_2.CFrame = CFrame.identity
	Body_2.Color = color
	Body_2.Material = material or Enum.Material.SmoothPlastic
	Body_2.TopSurface = Enum.SurfaceType.Smooth
	Body_2.BottomSurface = Enum.SurfaceType.Smooth
	Body_2.Anchored = true
	Body_2.CanCollide = false
	Body_2.CanTouch = false
	Body_2.CanQuery = false
	Body_2.Massless = true
	Body_2.Parent = Shamisen_3
	Shamisen_3.PrimaryPart = Body_2
	local v_9 = Y - 0.14
	local vector3_4 = Vector3.new(X, v_9, Z)
	local BodySides = Instance.new("Part")
	BodySides.Name = "BodySides"
	BodySides.Size = vector3_4
	BodySides.CFrame = CFrame.identity
	BodySides.Color = color
	BodySides.Material = material or Enum.Material.SmoothPlastic
	BodySides.TopSurface = Enum.SurfaceType.Smooth
	BodySides.BottomSurface = Enum.SurfaceType.Smooth
	BodySides.Anchored = true
	BodySides.CanCollide = false
	BodySides.CanTouch = false
	BodySides.CanQuery = false
	BodySides.Massless = true
	BodySides.Parent = Shamisen_3

	for index_5, X_3 in {
		Vector2.new(-1, -1),
		Vector2.new(-1, 1),
		Vector2.new(1, -1),
		Vector2.new(1, 1)
	} do
		newPart(Shamisen_3, "Corner", Vector3.new(Z, 0.14, 0.14), CFrame.new(X_3.X * (X / 2 - 0.07), X_3.Y * (Y / 2 - 0.07), 0) * value_4, color, material, Enum.PartType.Cylinder)
	end

	local v_10 = X - 0.07
	local v_11 = Y - 0.07
	local vector3_5 = Vector3.new(v_10, v_11, 0.02)
	local cFrame = CFrame.new(0, 0, Z / 2 + 0.006)
	local SkinFront = Instance.new("Part")
	SkinFront.Name = "SkinFront"
	SkinFront.Size = vector3_5
	SkinFront.CFrame = cFrame
	SkinFront.Color = color_3
	SkinFront.Material = Enum.Material.SmoothPlastic
	SkinFront.TopSurface = Enum.SurfaceType.Smooth
	SkinFront.BottomSurface = Enum.SurfaceType.Smooth
	SkinFront.Anchored = true
	SkinFront.CanCollide = false
	SkinFront.CanTouch = false
	SkinFront.CanQuery = false
	SkinFront.Massless = true
	SkinFront.Parent = Shamisen_3
	local v_12 = X - 0.07
	local v_13 = Y - 0.07
	local vector3_6 = Vector3.new(v_12, v_13, 0.02)
	local cFrame_2 = CFrame.new(0, 0, -Z / 2 - 0.006)
	local SkinBack = Instance.new("Part")
	SkinBack.Name = "SkinBack"
	SkinBack.Size = vector3_6
	SkinBack.CFrame = cFrame_2
	SkinBack.Color = color_3
	SkinBack.Material = Enum.Material.SmoothPlastic
	SkinBack.TopSurface = Enum.SurfaceType.Smooth
	SkinBack.BottomSurface = Enum.SurfaceType.Smooth
	SkinBack.Anchored = true
	SkinBack.CanCollide = false
	SkinBack.CanTouch = false
	SkinBack.CanQuery = false
	SkinBack.Massless = true
	SkinBack.Parent = Shamisen_3
	local v_14 = Y - 0.14
	local v_15 = Z + 0.03
	local vector3_7 = Vector3.new(0.03, v_14, v_15)
	local cFrame_3 = CFrame.new(-(X / 2 + 0.012), 0, 0)
	local Cover = Instance.new("Part")
	Cover.Name = "Cover"
	Cover.Size = vector3_7
	Cover.CFrame = cFrame_3
	Cover.Color = color_4
	Cover.Material = material_2 or Enum.Material.SmoothPlastic
	Cover.TopSurface = Enum.SurfaceType.Smooth
	Cover.BottomSurface = Enum.SurfaceType.Smooth
	Cover.Anchored = true
	Cover.CanCollide = false
	Cover.CanTouch = false
	Cover.CanQuery = false
	Cover.Massless = true
	Cover.Parent = Shamisen_3
	local vector3_8 = Vector3.new(0.09, v_14, 0.012)
	local cFrame_4 = CFrame.new(-(X / 2 - 0.03), 0, Z / 2 + 0.019)
	local CoverFront = Instance.new("Part")
	CoverFront.Name = "CoverFront"
	CoverFront.Size = vector3_8
	CoverFront.CFrame = cFrame_4
	CoverFront.Color = color_4
	CoverFront.Material = material_2 or Enum.Material.SmoothPlastic
	CoverFront.TopSurface = Enum.SurfaceType.Smooth
	CoverFront.BottomSurface = Enum.SurfaceType.Smooth
	CoverFront.Anchored = true
	CoverFront.CanCollide = false
	CoverFront.CanTouch = false
	CoverFront.CanQuery = false
	CoverFront.Massless = true
	CoverFront.Parent = Shamisen_3
	local vector3_9 = Vector3.new(0.09, v_14, 0.012)
	local cFrame_5 = CFrame.new(-(X / 2 - 0.03), 0, -Z / 2 - 0.019)
	local CoverBack = Instance.new("Part")
	CoverBack.Name = "CoverBack"
	CoverBack.Size = vector3_9
	CoverBack.CFrame = cFrame_5
	CoverBack.Color = color_4
	CoverBack.Material = material_2 or Enum.Material.SmoothPlastic
	CoverBack.TopSurface = Enum.SurfaceType.Smooth
	CoverBack.BottomSurface = Enum.SurfaceType.Smooth
	CoverBack.Anchored = true
	CoverBack.CanCollide = false
	CoverBack.CanTouch = false
	CoverBack.CanQuery = false
	CoverBack.Massless = true
	CoverBack.Parent = Shamisen_3

	for index_6, entry_4 in { -1, 1 } do
		local v_16 = Z + 0.04
		newPart(Shamisen_3, "CoverCorner", Vector3.new(v_16, 0.164, 0.164), CFrame.new(-(X / 2 - 0.07), entry_4 * (Y / 2 - 0.07), 0) * value_4, color_4, material_2, Enum.PartType.Cylinder)
	end

	local value_5 = Shamisen.NeckFront - Z_2 / 2
	local vector3_10 = Vector3.new(X_2, Y_2, Z_2)
	local cFrame_6 = CFrame.new(0, Y / 2 + Y_2 / 2, value_5)
	local Neck = Instance.new("Part")
	Neck.Name = "Neck"
	Neck.Size = vector3_10
	Neck.CFrame = cFrame_6
	Neck.Color = color
	Neck.Material = material or Enum.Material.SmoothPlastic
	Neck.TopSurface = Enum.SurfaceType.Smooth
	Neck.BottomSurface = Enum.SurfaceType.Smooth
	Neck.Anchored = true
	Neck.CanCollide = false
	Neck.CanTouch = false
	Neck.CanQuery = false
	Neck.Massless = true
	Neck.Parent = Shamisen_3
	local Hatomune = Instance.new("WedgePart")
	Hatomune.Name = "Hatomune"
	Hatomune.Size = Vector3.new(X_2, 0.26, 0.07)
	Hatomune.CFrame = CFrame.new(0, Y / 2 + 0.13, value_5 - Z_2 / 2 - 0.035)
	Hatomune.Color = color
	Hatomune.Material = material
	Hatomune.Anchored = true
	Hatomune.CanCollide = false
	Hatomune.CanTouch = false
	Hatomune.CanQuery = false
	Hatomune.Massless = true
	Hatomune.Parent = Shamisen_3
	local v_17 = X_2 * 0.7
	local v_18 = Z_2 * 0.8
	local vector3_11 = Vector3.new(v_17, 0.13, v_18)
	local cFrame_7 = CFrame.new(0, -Y / 2 - 0.065, value_5)
	local Nakago = Instance.new("Part")
	Nakago.Name = "Nakago"
	Nakago.Size = vector3_11
	Nakago.CFrame = cFrame_7
	Nakago.Color = color_2
	Nakago.Material = material or Enum.Material.SmoothPlastic
	Nakago.TopSurface = Enum.SurfaceType.Smooth
	Nakago.BottomSurface = Enum.SurfaceType.Smooth
	Nakago.Anchored = true
	Nakago.CanCollide = false
	Nakago.CanTouch = false
	Nakago.CanQuery = false
	Nakago.Massless = true
	Nakago.Parent = Shamisen_3
	local value_6 = Y / 2 + Y_2
	local value_7 = CFrame.new(0, value_6, value_5) * CFrame.Angles(-size_2.Tilt, 0, 0)
	local v_19 = X_2 * 1.3
	local v_20 = Z_2 * 1.3
	local vector3_12 = Vector3.new(v_19, Head, v_20)
	local v_21 = value_7 * CFrame.new(0, Head / 2, 0)
	local Tenjin = Instance.new("Part")
	Tenjin.Name = "Tenjin"
	Tenjin.Size = vector3_12
	Tenjin.CFrame = v_21
	Tenjin.Color = color
	Tenjin.Material = material or Enum.Material.SmoothPlastic
	Tenjin.TopSurface = Enum.SurfaceType.Smooth
	Tenjin.BottomSurface = Enum.SurfaceType.Smooth
	Tenjin.Anchored = true
	Tenjin.CanCollide = false
	Tenjin.CanTouch = false
	Tenjin.CanQuery = false
	Tenjin.Massless = true
	Tenjin.Parent = Shamisen_3
	local value_8 = value_7 * CFrame.new(0, Head, 0) * CFrame.Angles(-0.5934119456780721, 0, 0)
	local v_22 = X_2 * 1.3
	local v_23 = Z_2 * 1.3
	local vector3_13 = Vector3.new(v_22, 0.16, v_23)
	local v_24 = value_8 * CFrame.new(0, 0.08, 0)
	local Crown = Instance.new("Part")
	Crown.Name = "Crown"
	Crown.Size = vector3_13
	Crown.CFrame = v_24
	Crown.Color = color
	Crown.Material = material or Enum.Material.SmoothPlastic
	Crown.TopSurface = Enum.SurfaceType.Smooth
	Crown.BottomSurface = Enum.SurfaceType.Smooth
	Crown.Anchored = true
	Crown.CanCollide = false
	Crown.CanTouch = false
	Crown.CanQuery = false
	Crown.Massless = true
	Crown.Parent = Shamisen_3
	local v_25 = X_2 * 1.32
	local v_26 = Z_2 * 1.3
	local v_27 = Z_2 * 1.3
	newPart(Shamisen_3, "Cap", Vector3.new(v_25, v_26, v_27), value_8 * CFrame.new(0, 0.16, 0), color, material, Enum.PartType.Cylinder)

	for index_7, entryState in {
		{ 0.8, -1 },
		{ 0.58, 1 },
		{ 0.36, -1 }
	} do
		local value_9 = value_7 * CFrame.new(0, Head * entryState[1], 0)
		local value_10 = entryState[2]
		newPart(Shamisen_3, "Peg" .. index_7, Vector3.new(0.46, 0.055, 0.055), value_9 * CFrame.new(value_10 * 0.2, 0, 0), color_6, nil, Enum.PartType.Cylinder)
		newPart(Shamisen_3, "PegRing" .. index_7, Vector3.new(0.025, 0.075, 0.075), value_9 * CFrame.new(value_10 * 0.41, 0, 0), color_7, nil, Enum.PartType.Cylinder)
		local v_28 = "PegHead" .. index_7
		local v_29 = value_9 * CFrame.new(value_10 * 0.52, 0, 0)
		local part_2 = Instance.new("Part")
		part_2.Name = v_28
		part_2.Size = Vector3.new(0.2, 0.11, 0.05)
		part_2.CFrame = v_29
		part_2.Color = color_6
		part_2.Material = Enum.Material.SmoothPlastic
		part_2.TopSurface = Enum.SurfaceType.Smooth
		part_2.BottomSurface = Enum.SurfaceType.Smooth
		part_2.Anchored = true
		part_2.CanCollide = false
		part_2.CanTouch = false
		part_2.CanQuery = false
		part_2.Massless = true
		part_2.Parent = Shamisen_3
	end

	local cFrame_8 = CFrame.new(0, Shamisen.BridgeY, Shamisen.SkinFront + 0.031)
	local Bridge = Instance.new("Part")
	Bridge.Name = "Bridge"
	Bridge.Size = Vector3.new(0.26, 0.035, 0.062)
	Bridge.CFrame = cFrame_8
	Bridge.Color = color_5
	Bridge.Material = Enum.Material.SmoothPlastic
	Bridge.TopSurface = Enum.SurfaceType.Smooth
	Bridge.BottomSurface = Enum.SurfaceType.Smooth
	Bridge.Anchored = true
	Bridge.CanCollide = false
	Bridge.CanTouch = false
	Bridge.CanQuery = false
	Bridge.Massless = true
	Bridge.Parent = Shamisen_3
	addStrings(Shamisen_3, function(value_11: number) --[[ Line: 284 ]]
		--[[
		Upvalues:
			[1] = Y
			[2] = value_5
		--]]
		local v_30 = value_11 * 0.4
		local v_31 = -Y / 2 - 0.09
		local v_32 = value_5 + 0.06
		return Vector3.new(v_30, v_31, v_32)
	end)
	local cFrame_9 = CFrame.new(0, -Y / 2 - 0.1, value_5 + 0.03)
	local Cord = Instance.new("Part")
	Cord.Name = "Cord"
	Cord.Size = Vector3.new(0.17, 0.07, 0.11)
	Cord.CFrame = cFrame_9
	Cord.Color = color_8
	Cord.Material = Enum.Material.Fabric or Enum.Material.SmoothPlastic
	Cord.TopSurface = Enum.SurfaceType.Smooth
	Cord.BottomSurface = Enum.SurfaceType.Smooth
	Cord.Anchored = true
	Cord.CanCollide = false
	Cord.CanTouch = false
	Cord.CanQuery = false
	Cord.Massless = true
	Cord.Parent = Shamisen_3

	for index_8, entry_5 in { Vector3.new(-0.07, -0.05, 0.02), Vector3.new(0.06, -0.06, 0.03), Vector3.new(-0.02, -0.1, 0.02) } do
		newPart(Shamisen_3, "Knot" .. index_8, Vector3.new(0.065, 0.065, 0.065), cFrame_9 * CFrame.new(entry_5), color_8, v_1, Enum.PartType.Ball)
	end

	rod(Shamisen_3, "CordEnd1", (cFrame_9 * CFrame.new(-0.03, -0.1, 0.02)).Position, (cFrame_9 * CFrame.new(-0.07, -0.3, 0.05)).Position, 0.028, color_8)
	rod(Shamisen_3, "CordEnd2", (cFrame_9 * CFrame.new(0.03, -0.1, 0.02)).Position, (cFrame_9 * CFrame.new(0.05, -0.27, 0.06)).Position, 0.028, color_8)
	return Shamisen_3
end

local function template() --[[ Line: 300 ]]
	--[[
	Upvalues:
		[1] = flag_2
		[2] = ReplicatedStorage
		[3] = fromMeshes
		[4] = fromParts
		[5] = finish
	--]]
	if flag_2 then
		return flag_2
	end

	local ShamisenModel = ReplicatedStorage:FindFirstChild("ShamisenModel")
	local v_33

	if ShamisenModel then
		v_33 = fromMeshes(ShamisenModel)
	else
		v_33 = nil
	end

	local v_34 = v_33 or fromParts()
	finish(v_34)
	flag_2 = v_34
	return v_34
end

local function copy() --[[ Line: 316 ]]
	--[[
	Upvalues:
		[1] = flag_2
		[2] = ReplicatedStorage
		[3] = fromParts
		[4] = finish
		[5] = fromMeshes
	--]]
	if flag_2 ~= nil or ReplicatedStorage:FindFirstChild("ShamisenModel") ~= nil then
		if flag_2 then
			local flag_4 = flag_2
		else
			local ShamisenModel_2 = ReplicatedStorage:FindFirstChild("ShamisenModel")
			local v_35

			if ShamisenModel_2 then
				v_35 = fromMeshes(ShamisenModel_2)
			else
				v_35 = nil
			end

			local flag_4 = v_35 or fromParts()
			finish(flag_4)
			flag_2 = flag_4
		end

		return flag_4:Clone()
	end

	local flag_4 = fromParts()
	finish(flag_4)
	return flag_4
end
slideTable.copy = copy

local function bachiTemplate() --[[ Line: 327 ]]
	--[[
	Upvalues:
		[1] = Bachi_2
		[2] = color_12
		[3] = color_9
		[4] = finish
	--]]
	if Bachi_2 then
		return Bachi_2
	end

	local Bachi = Instance.new("Model")
	Bachi.Name = "Bachi"
	local v_36 = CFrame.new(0, 0.07, 0)
	local v_37 = Instance.new("Part")
	v_37.Name = "Grip"
	v_37.Size = Vector3.new(0.1, 0.17, 0.05)
	v_37.CFrame = v_36
	v_37.Color = color_12
	v_37.Material = Enum.Material.SmoothPlastic
	v_37.TopSurface = Enum.SurfaceType.Smooth
	v_37.BottomSurface = Enum.SurfaceType.Smooth
	v_37.Anchored = true
	v_37.CanCollide = false
	v_37.CanTouch = false
	v_37.CanQuery = false
	v_37.Massless = true
	v_37.Parent = Bachi
	Bachi.PrimaryPart = v_37
	v_37 = CFrame.new(0, -0.225, 0)
	v_36 = Instance.new("Part")
	v_36.Name = "Middle"
	v_36.Size = Vector3.new(0.09, 0.75, 0.03)
	v_36.CFrame = v_37
	v_36.Color = color_9
	v_36.Material = Enum.Material.SmoothPlastic
	v_36.TopSurface = Enum.SurfaceType.Smooth
	v_36.BottomSurface = Enum.SurfaceType.Smooth
	v_36.Anchored = true
	v_36.CanCollide = false
	v_36.CanTouch = false
	v_36.CanQuery = false
	v_36.Massless = true
	v_36.Parent = Bachi

	for index_9, entry_6 in {
		["IsA"] = nil,
		["Weld"] = nil,
		["Right"] = CFrame.fromMatrix(Vector3.new(0.1125, -0.225, 0), Vector3.new(0, 0, 1), Vector3.new(0, 1, 0), Vector3.new(-1, 0, 0)),
		["Left"] = CFrame.fromMatrix(Vector3.new(-0.1125, -0.225, 0), Vector3.new(0, 0, -1), Vector3.new(0, 1, 0), Vector3.new(1, 0, 0))
	} do
		v_36 = Instance.new("WedgePart")
		v_36.Name = index_9
		v_36.Size = Vector3.new(0.03, 0.75, 0.135)
		v_36.CFrame = entry_6
		v_36.Color = color_9
		v_36.Material = Enum.Material.SmoothPlastic
		v_36.Anchored = true
		v_36.CanCollide = false
		v_36.CanTouch = false
		v_36.CanQuery = false
		v_36.Massless = true
		v_36.Parent = Bachi
	end

	finish(Bachi)
	Bachi_2 = Bachi
	return Bachi
end

local function takeOff(param_12: userdata) --[[ Line: 361 ]]
	--[[
	Upvalues:
		[1] = collection
		[2] = collectionState
	--]]
	local Instrument = collection[param_12]

	if Instrument ~= nil then
		collection[param_12] = nil

		for index_10, entry_7 in Instrument.Strings do
			collectionState[entry_7] = nil
		end

		Instrument.Instrument:Destroy()
		Instrument.Bachi:Destroy()
	end
end

local function putOn(flag_5: userdata) --[[ Line: 374 ]]
	--[[
	Upvalues:
		[1] = collection
		[2] = flag_2
		[3] = ReplicatedStorage
		[4] = fromMeshes
		[5] = fromParts
		[6] = finish
		[7] = Shamisen
		[8] = bachiTemplate
		[9] = ShamisenPose
	--]]
	if collection[flag_5] then
		return
	else
		local Torso = flag_5:FindFirstChild("Torso")
		local RightArm = flag_5:FindFirstChild("Right Arm")

		if Torso ~= nil and (Torso:IsA("BasePart") and (RightArm ~= nil and RightArm:IsA("BasePart"))) then
			if flag_2 then
				local v_44 = flag_2
			else
				local v_45 = ReplicatedStorage:FindFirstChild("ShamisenModel")

				if v_45 then
					local v_43 = fromMeshes(v_45)
				else
					local v_43 = nil
				end

				local v_44 = v_43 or fromParts()
				finish(v_44)
				flag_2 = v_44
			end

			local v_43 = v_44:Clone()
			local v_44 = v_43.PrimaryPart
			v_44.CFrame = Torso.CFrame * Shamisen.frame()
			local v_45 = Instance.new("Weld")
			v_45.Name = "ShamisenHold"
			v_45.Part0 = Torso
			v_45.Part1 = v_44
			v_45.C0 = Shamisen.frame()
			v_45.Parent = v_44
			v_43.Name = "ShamisenLook"
			v_43.Parent = flag_5
			local ShamisenBachi = bachiTemplate():Clone()
			v_44 = ShamisenBachi.PrimaryPart
			Torso = ShamisenPose.posed(flag_5) or Shamisen.pose(Shamisen.Hold.Open, 0, true)
			local ShamisenBachi_2 = Instance.new("Weld")
			ShamisenBachi_2.Name = "ShamisenBachi"
			ShamisenBachi_2.Part0 = RightArm
			ShamisenBachi_2.Part1 = v_44
			ShamisenBachi_2.C0 = Torso.Bachi
			ShamisenBachi_2.C1 = CFrame.new(0, -0.07, 0)
			ShamisenBachi_2.Parent = v_44
			ShamisenBachi.Name = "ShamisenBachi"
			ShamisenBachi.Parent = flag_5
			local v_46 = {}

			for index_11 = 1, 3 do
				local flag_6 = v_43:FindFirstChild("String" .. index_11)

				if not (flag_6 and flag_6:IsA("BasePart")) then
					continue
				end

				v_46[index_11] = flag_6
			end

			collection[flag_5] = {
				["GetDescendants"] = nil,
				["Vector3"] = nil,
				["BasePart"] = nil,
				["IsA"] = nil,
				["Instrument"] = v_43,
				["Bachi"] = ShamisenBachi,
				["BachiWeld"] = ShamisenBachi_2,
				["Strings"] = v_46
			}
		end
	end
end

local function refresh(Parent: userdata) --[[ Line: 416 ]]
	--[[
	Upvalues:
		[1] = ShamisenPose
		[2] = putOn
		[3] = collection
		[4] = collectionState
		[5] = collectionTable
	--]]
	if ShamisenPose.playing(Parent) and (Parent.Parent and Parent:IsDescendantOf(workspace)) then
		putOn(Parent)
	else
		local Instrument_2 = collection[Parent]

		if Instrument_2 ~= nil then
			collection[Parent] = nil

			for index_12, entry_8 in Instrument_2.Strings do
				collectionState[entry_8] = nil
			end

			Instrument_2.Instrument:Destroy()
			Instrument_2.Bachi:Destroy()
		end

		Instrument_2 = collectionTable[Parent]

		if Instrument_2 then
			for index_13, Instrument_3 in Instrument_2 do
				Instrument_3.Sound:Stop()
			end

			collectionTable[Parent] = nil
		end
	end
end

local entryData = setmetatable({}, {
	["BridgeY"] = "k"
})

local function watch(AncestryChanged: userdata) --[[ Line: 432 ]]
	--[[
	Upvalues:
		[1] = entryData
		[2] = refresh
		[3] = Shamisen
		[4] = collection
		[5] = collectionState
	--]]
	if AncestryChanged:IsA("Model") then
		if entryData[AncestryChanged] then
		else
			entryData[AncestryChanged] = true
			AncestryChanged:GetAttributeChangedSignal(Shamisen.PLAYING):Connect(function() --[[ Line: 441 ]]
				--[[
				Upvalues:
					[1] = refresh
					[2] = AncestryChanged
				--]]
				refresh(AncestryChanged)
			end)
			AncestryChanged.AncestryChanged:Connect(function() --[[ Line: 444 ]]
				--[[
				Upvalues:
					[1] = AncestryChanged
					[2] = collection
					[3] = collectionState
				--]]
				if not AncestryChanged:IsDescendantOf(workspace) then
					local Instrument_4 = collection[AncestryChanged]

					if Instrument_4 == nil then
						return
					end

					collection[v_38] = nil

					for index_14, entry_9 in Instrument_4.Strings do
						collectionState[entry_9] = nil
					end

					Instrument_4.Instrument:Destroy()
					Instrument_4.Bachi:Destroy()
				end
			end)
		end

		refresh(AncestryChanged)
	else
		return
	end
end

local function shake(param_13: userdata, param_14: number) --[[ Line: 453 ]]
	--[[
	Upvalues:
		[1] = collection
		[2] = collectionState
	--]]
	local Strings = collection[param_13]

	if Strings then
		Strings = Strings.Strings[param_14]
	end

	if Strings then
		collectionState[Strings] = os.clock()
	end
end

local function soundAt(param_15: userdata) --[[ Line: 462 ]]
	--[[
	Upvalues:
		[1] = collection
	--]]
	local Torso_2 = collection[param_15]

	if Torso_2 and Torso_2.Instrument.PrimaryPart then
		return Torso_2.Instrument.PrimaryPart.Position
	else
		Torso_2 = param_15:FindFirstChild("Torso")

		if Torso_2 and Torso_2:IsA("BasePart") then
			return Torso_2.Position
		else
			return nil
		end
	end
end

local function notes() --[[ Line: 474 ]]
	--[[
	Upvalues:
		[1] = ShamisenNotes
		[2] = Shamisen
		[3] = UIState
	--]]
	local v_47 = ShamisenNotes

	if v_47 == nil or v_47.Parent == nil then
		v_47 = Instance.new("SoundGroup")
		v_47.Name = "ShamisenNotes"
		v_47.Volume = 1
		local Reverb = Shamisen.Ring.Reverb

		if Reverb then
			local ReverbSoundEffect = Instance.new("ReverbSoundEffect")
			ReverbSoundEffect.DecayTime = Reverb.DecayTime
			ReverbSoundEffect.Density = Reverb.Density
			ReverbSoundEffect.Diffusion = Reverb.Diffusion
			ReverbSoundEffect.DryLevel = Reverb.DryLevel
			ReverbSoundEffect.WetLevel = Reverb.WetLevel
			ReverbSoundEffect.Parent = v_47
		end

		v_47.Parent = UIState.worldGroup()
		ShamisenNotes = v_47
	end

	return v_47
end

local function muted(param_16: userdata) --[[ Line: 499 ]]
	--[[
	Upvalues:
		[1] = UIState
		[2] = Players
	--]]
	local flag_7

	if UIState.Settings.OthersShamisen == false then
		flag_7 = param_16 ~= Players.LocalPlayer.Character
	else
		flag_7 = false
	end

	return flag_7
end

local function play(self: userdata, param_17: number, param_18: number, param_19: number, value_12: number, param_20: boolean, param_21: boolean?) --[[ Line: 506 ]]
	--[[
	Upvalues:
		[1] = ShamisenPose
		[2] = collection
		[3] = collectionState
		[4] = UIState
		[5] = Players
		[6] = collectionTable
		[7] = TweenService
		[8] = Shamisen
		[9] = v_u_1
		[10] = Sounds
		[11] = param
		[12] = notes
	--]]
	ShamisenPose.note(self, param_19, param_20)
	local Strings_2 = collection[self]

	if Strings_2 then
		Strings_2 = Strings_2.Strings[param_17]
	end

	if Strings_2 then
		collectionState[Strings_2] = os.clock()
	end

	local flag_8

	if UIState.Settings.OthersShamisen == false then
		flag_8 = self ~= Players.LocalPlayer.Character
	else
		flag_8 = false
	end

	if flag_8 then
		return
	else
		local Instrument_5 = collection[self]
		local position_2

		if Instrument_5 and Instrument_5.Instrument.PrimaryPart then
			position_2 = Instrument_5.Instrument.PrimaryPart.Position
		else
			local Torso_3 = self:FindFirstChild("Torso")

			if Torso_3 and Torso_3:IsA("BasePart") then
				position_2 = Torso_3.Position
			else
				position_2 = nil
			end
		end

		if position_2 ~= nil then
			local entry_10 = collectionTable[self]

			if entry_10 == nil then
				local v_48 = {}
				collectionTable[self] = v_48
			end

			local sound = entry_10[param_17]

			if sound then
				local sound_2 = sound.Sound
				TweenService:Create(sound_2, TweenInfo.new(0.04), {
					["Parent"] = 0
				}):Play()
				task.delay(0.04, function() --[[ Line: 525 ]]
					--[[
					Upvalues:
						[1] = sound_2
					--]]
					sound_2:Stop()
				end)
				entry_10[param_17] = nil
			end

			local Id, v_49 = Shamisen.sampleFor(v_u_1, param_18)
			local sound_3 = Sounds.play(Id.Id, position_2, 0.9 * Id.Volume * math.clamp(value_12, 0, 1), 0, v_49, self)

			if sound_3 then
				local param_22 = param

				if param_22 then
					param_22 = param_21 == true
				end

				if param_22 then
					sound_3.SoundGroup = notes()
				end

				entry_10[param_17] = {
					["Anchored"] = nil,
					["ToObjectSpace"] = nil,
					["C0"] = nil,
					["finish"] = nil,
					["Strings"] = nil,
					["BridgeY"] = nil,
					["Sound"] = sound_3,
					["At"] = os.clock(),
					["Pitch"] = param_18,
					["Sample"] = Id,
					["Base"] = sound_3.Volume,
					["Rings"] = param_22
				}
			end
		end
	end
end
slideTable.play = play

local function slide(self_2: userdata, param_23: number, value_13: number, param_24: number) --[[ Line: 542 ]]
	--[[
	Upvalues:
		[1] = ShamisenPose
		[2] = collectionTable
		[3] = Shamisen
		[4] = TweenService
	--]]
	ShamisenPose.hold(self_2, param_24)
	local SampleTable = collectionTable[self_2]

	if SampleTable then
		SampleTable = SampleTable[param_23]
	end

	if SampleTable ~= nil and (os.clock() - SampleTable.At <= Shamisen.RingFor and SampleTable.Sound.IsPlaying) then
		SampleTable.Pitch = value_13
		local state_table = {
			["CanQuery"] = nil,
			["PlaybackSpeed"] = 2 ^ ((value_13 - SampleTable.Sample.Pitch) / 12)
		}
		TweenService:Create(SampleTable.Sound, TweenInfo.new(0.07, Enum.EasingStyle.Quad), state_table):Play()
	end
end
slideTable.slide = slide

local function playAt(param_25: userdata, value_14: number) --[[ Line: 556 ]]
	--[[
	Upvalues:
		[1] = entryTable
		[2] = Shamisen
	--]]
	local value_15 = workspace:GetServerTimeNow()
	local entry_11 = entryTable[param_25]

	if entry_11 == nil then
		local v_50 = {}
		entryTable[param_25] = v_50
	end

	local stateTableState = {
		["Part"] = nil,
		["Name"] = nil,
		["At"] = value_15,
		["Late"] = value_15 - value_14
	}
	table.insert(entry_11, stateTableState)
	local Delay = Shamisen.Delay

	for index_15 = #entry_11, 1, -1 do
		if value_15 - entry_11[index_15].At > Delay.Forget then
			table.remove(entry_11, index_15)
		else
			local v_51 = math.max(v_51, entry_11[index_15].Late)
		end
	end

	local value_16 = 0 + Delay.Spare
	local v_52 = value_14 + math.clamp(value_16, Delay.Least, Delay.Most) - value_15
	return math.max(0, v_52)
end

local function setSoundSet(self_3: string) --[[ Line: 578 ]]
	--[[
	Upvalues:
		[1] = Shamisen
		[2] = v_u_1
	--]]
	if Shamisen.SOUND_SETS[self_3] == nil then
		return false
	end

	v_u_1 = self_3
	return true
end
slideTable.setSoundSet = setSoundSet

local function soundSet() --[[ Line: 586 ]]
	--[[
	Upvalues:
		[1] = v_u_1
	--]]
	return v_u_1
end
slideTable.soundSet = soundSet

local function setRing(self_4: boolean) --[[ Line: 591 ]]
	--[[
	Upvalues:
		[1] = param
	--]]
	param = self_4
end
slideTable.setRing = setRing

local function ring() --[[ Line: 595 ]]
	--[[
	Upvalues:
		[1] = param
	--]]
	return param
end
slideTable.ring = ring

local function voices(self_5: userdata) --[[ Line: 600 ]]
	--[[
	Upvalues:
		[1] = collectionTable
	--]]
	local v_53 = {}

	for index_16, Pitch in collectionTable[self_5] or {} do
		local sound_4 = Pitch.Sound
		local v_54 = "String" .. index_16
		local stateTableData = {
			["new"] = nil,
			["Part"] = nil,
			["Name"] = nil,
			["Size"] = nil,
			["CFrame"] = nil,
			["Color"] = nil,
			["Enum"] = nil,
			["Pitch"] = Pitch.Pitch
		}
		local value_17 = sound_4.PlaybackSpeed * 1000 + 0.5
		stateTableData.Speed = math.floor(value_17) / 1000
		value_17 = sound_4.Volume * 1000 + 0.5
		stateTableData.Volume = math.floor(value_17) / 1000
		value_17 = Pitch.Base * 1000 + 0.5
		stateTableData.Base = math.floor(value_17) / 1000
		value_17 = (os.clock() - Pitch.At) * 100 + 0.5
		stateTableData.Age = math.floor(value_17) / 100
		stateTableData.Playing = sound_4.IsPlaying
		stateTableData.Group = not sound_4.SoundGroup and "none" or sound_4.SoundGroup.Name
		v_53[v_54] = stateTableData
	end

	return v_53
end
slideTable.voices = voices

local function silenceOthers() --[[ Line: 619 ]]
	--[[
	Upvalues:
		[1] = collectionTable
		[2] = UIState
		[3] = Players
		[4] = TweenService
	--]]
	for index_17, collection_2 in collectionTable do
		local flag_9

		if UIState.Settings.OthersShamisen == false then
			flag_9 = index_17 ~= Players.LocalPlayer.Character
		else
			flag_9 = false
		end

		if not flag_9 then
			continue
		end

		for index_18, collection_3 in collection_2 do
			local sound_5 = collection_3.Sound
			TweenService:Create(sound_5, TweenInfo.new(0.2), {
				["Material"] = 0
			}):Play()
			task.delay(0.2, function() --[[ Line: 627 ]]
				--[[
				Upvalues:
					[1] = sound_5
				--]]
				sound_5:Stop()
			end)
			collection_2[index_18] = nil
		end
	end
end

local function ring_2(value_18: number) --[[ Line: 636 ]]
	--[[
	Upvalues:
		[1] = collectionTable
		[2] = Shamisen
	--]]
	for index_19, collection_4 in collectionTable do
		for index_20, collection_5 in collection_4 do
			local sound_6 = collection_5.Sound

			if sound_6.Parent == nil then
				collection_4[index_20] = nil
			elseif collection_5.Rings then
				local v_55 = collection_5.Base * Shamisen.ringGain(value_18 - collection_5.At)
				sound_6.Volume = math.min(10, v_55)
			end
		end
	end
end

local function update() --[[ Line: 650 ]]
	--[[
	Upvalues:
		[1] = collection
		[2] = collectionState
		[3] = ShamisenPose
		[4] = ring_2
		[5] = entry
		[6] = color_10
		[7] = color_11
	--]]
	for Parent_2, collection_6 in collection do
		if Parent_2.Parent == nil then
			local Instrument_6 = collection[Parent_2]

			if Instrument_6 ~= nil then
				collection[Parent_2] = nil

				for index_21, entry_12 in Instrument_6.Strings do
					collectionState[entry_12] = nil
				end

				Instrument_6.Instrument:Destroy()
				Instrument_6.Bachi:Destroy()
			end
		else
			local Instrument_6 = ShamisenPose.posed(Parent_2)

			if Instrument_6 then
				collection_6.BachiWeld.C0 = Instrument_6.Bachi
			end
		end
	end

	local Instrument_6 = os.clock()
	ring_2(Instrument_6)

	for gui, collection_7 in collectionState do
		local value_19 = Instrument_6 - collection_7
		local value_20 = string.sub(gui.Name, 7)
		local value_21 = entry[tonumber(value_20) or 1] or entry[1]

		if value_19 > 0.45 or gui.Parent == nil then
			collectionState[gui] = nil
			gui.Size = Vector3.new(gui.Size.X, value_21, value_21)
			gui.Color = color_10
		else
			value_20 = 1 - value_19 / 0.45
			local value_22 = 1.2000000000000002 * value_20
			local value_23 = value_19 * 70
			value_19 = math.sin(value_23)
			value_23 = 1 + value_22 * (math.abs(value_19) * 0.4 + 0.6)
			value_19 = value_21 * value_23
			local v_56 = value_21 * value_23
			gui.Size = Vector3.new(gui.Size.X, value_19, v_56)
			gui.Color = color_10:Lerp(color_11, value_20)
		end
	end
end

local function wear(self_6: userdata) --[[ Line: 685 ]]
	--[[
	Upvalues:
		[1] = watch
	--]]
	watch(self_6)
end
slideTable.wear = wear

local function start() --[[ Line: 689 ]]
	--[[
	Upvalues:
		[1] = CollectionService
		[2] = watch
		[3] = collection
		[4] = collectionState
		[5] = RunService
		[6] = update
		[7] = UIState
		[8] = silenceOthers
		[9] = ReplicatedStorage
		[10] = Shamisen
		[11] = playAt
		[12] = slideTable
	--]]
	CollectionService:GetInstanceAddedSignal("Fighter"):Connect(watch)

	for index_22, entry_13 in CollectionService:GetTagged("Fighter") do
		watch(entry_13)
	end

	CollectionService:GetInstanceRemovedSignal("Fighter"):Connect(function(flag_10) --[[ Line: 694 ]]
		--[[
		Upvalues:
			[1] = collection
			[2] = collectionState
		--]]
		if flag_10:IsA("Model") then
			local Instrument_7 = collection[flag_10]

			if Instrument_7 == nil then
				return
			end

			collection[flag_10] = nil

			for index_23, entry_14 in Instrument_7.Strings do
				collectionState[entry_14] = nil
			end

			Instrument_7.Instrument:Destroy()
			Instrument_7.Bachi:Destroy()
		end
	end)
	RunService:BindToRenderStep("ShamisenLook", Enum.RenderPriority.Camera.Value + 2, update)
	UIState.changed(function(flag_11: string, flag_12) --[[ Line: 700 ]]
		--[[
		Upvalues:
			[1] = silenceOthers
		--]]
		if flag_11 == "OthersShamisen" and flag_12 == false then
			silenceOthers()
		end
	end)
	task.spawn(function() --[[ Line: 705 ]]
		--[[
		Upvalues:
			[1] = ReplicatedStorage
			[2] = Shamisen
			[3] = playAt
			[4] = slideTable
		--]]
		ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Shamisen").OnClientEvent:Connect(function(arguments: string, flag_13, flag_14, flag_15, flag_16, flag_17, param_26, flag_18, param_27) --[[ Line: 707 ]]
			--[[
			Upvalues:
				[1] = Shamisen
				[2] = playAt
				[3] = slideTable
			--]]
			if typeof(flag_13) == "Instance" and flag_13:IsA("Model") then
				if arguments == "Note" then
					if type(flag_17) == "number" and (type(flag_18) == "number" and Shamisen.validNote(flag_14, flag_15, flag_16, flag_17)) then
						task.delay(playAt(flag_13, flag_18), slideTable.play, flag_13, flag_14, flag_15, flag_16, flag_17, param_26 == true, param_27 == true)
					end
				else
					if arguments == "Slide" then
						if type(flag_17) ~= "number" or not Shamisen.validNote(flag_14, flag_15, flag_16) then
							return
						end

						task.delay(playAt(flag_13, flag_17), slideTable.slide, flag_13, flag_14, flag_15, flag_16)
					end

					return
				end
			else
				return
			end
		end)
	end)
end
slideTable.start = start

return slideTable
