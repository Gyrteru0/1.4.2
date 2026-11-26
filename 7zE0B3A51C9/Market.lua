-- [[ game.StarterPlayer.StarterPlayerScripts.Client.Market ]]
-- Decompiled with x2125.xyz
local Lighting = game:GetService("Lighting")
local Shared = game:GetService("ReplicatedStorage"):WaitForChild("Shared")
local Appearance = require(Shared.Appearance)
local Outfits = require(Shared.Outfits)
local JapaneseText = require(script.Parent.JapaneseText)
local config = {
	["SurfaceType"] = nil,
	["Smooth"] = nil,
	["TopSurface"] = nil,
	["BottomSurface"] = nil,
	["Body"] = {
		["part"] = -0.2,
		["SurfaceGui"] = 5.8,
		["Face"] = 0.84,
		["PixelsPerStud"] = 0.03
	},
	["Kneel"] = {
		["part"] = -0.1,
		["SurfaceGui"] = 5,
		["Face"] = 0.8
	},
	["Upper"] = {
		["part"] = 2,
		["SurfaceGui"] = 5.9,
		["Face"] = 0.86
	},
	["Face"] = {
		["part"] = 3.85,
		["SurfaceGui"] = 5.3,
		["Face"] = 0.62
	}
}
local color = Color3.fromRGB(70, 48, 34)
local color_2 = Color3.fromRGB(112, 80, 54)
local color_3 = Color3.fromRGB(196, 162, 116)
local color_4 = Color3.fromRGB(26, 20, 16)
local color_5 = Color3.fromRGB(236, 228, 210)
local color_6 = Color3.fromRGB(150, 26, 32)
local color_7 = Color3.fromRGB(40, 54, 102)
local color_8 = Color3.fromRGB(48, 98, 62)
local color_9 = Color3.fromRGB(102, 80, 58)
local color_10 = Color3.fromRGB(136, 110, 82)
local color_11 = Color3.fromRGB(112, 88, 64)
local color_12 = Color3.fromRGB(196, 42, 36)
local color_13 = Color3.fromRGB(255, 176, 112)
local v_1 = {}
local Parent = nil
local v_u_2 = {
	["SpecialMesh"] = 1.7777777777777777,
	["FileMesh"] = 0.5,
	["Mesh"] = 1,
	["SurfaceGui"] = 0,
	["part"] = 0.8
}
local text = "Body"
local position = nil

local function part_2(param: userdata, param_2: string, size: vector, cframe: userdata, color_14: userdata, param_3) --[[ Line: 108 ]]
	local part = Instance.new("Part")
	part.Name = param_2
	part.Size = size
	part.CFrame = cframe
	part.Color = color_14
	part.Material = param_3 or Enum.Material.SmoothPlastic
	part.Anchored = true
	part.CanCollide = false
	part.CanTouch = false
	part.CanQuery = false
	part.TopSurface = Enum.SurfaceType.Smooth
	part.BottomSurface = Enum.SurfaceType.Smooth
	part.Parent = param
	return part
end

local function japanese(param_4: userdata, param_5, param_6: string, param_7: userdata, param_8: number?) --[[ Line: 127 ]]
	--[[
	Upvalues:
		[1] = JapaneseText
	--]]
	local flag = JapaneseText.build(param_6, param_7)

	if flag ~= nil then
		local Sign = Instance.new("SurfaceGui")
		Sign.Name = "Sign"
		Sign.Face = param_5
		Sign.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
		Sign.PixelsPerStud = 60
		Sign.LightInfluence = 1
		local ilabel = Instance.new("ImageLabel")
		ilabel.BackgroundTransparency = 1
		ilabel.AnchorPoint = Vector2.new(0.5, 0.5)
		ilabel.Position = UDim2.fromScale(0.5, 0.5)
		ilabel.Size = UDim2.fromScale(param_8 or 0.8, param_8 or 0.8)
		ilabel.ScaleType = Enum.ScaleType.Fit
		ilabel.ImageContent = Content.fromObject(flag)
		ilabel.Parent = Sign
		Sign.Parent = param_4
	end
end

local function goods(param_9: userdata, Texture, param_10: userdata, value: number, param_11: userdata?) --[[ Line: 152 ]]
	--[[
	Upvalues:
		[1] = part_2
	--]]
	local v_3 = part_2(param_9, "Goods", Vector3.new(0.2, 0.2, 0.2), param_10, param_11 or Color3.new(1, 1, 1))
	local SpecialMesh = Instance.new("SpecialMesh")
	SpecialMesh.MeshType = Enum.MeshType.FileMesh
	SpecialMesh.MeshId = Texture.Mesh or ""
	SpecialMesh.TextureId = Texture.Texture or ""
	SpecialMesh.Scale = (Texture.Scale or Vector3.new(1, 1, 1)) * value
	SpecialMesh.VertexColor = Texture.Tint or Vector3.new(1, 1, 1)
	SpecialMesh.Parent = v_3
	return v_3
end

local function pieceOf(Pieces) --[[ Line: 164 ]]
	if Pieces and Pieces.Pieces[1] then
		return Pieces.Pieces[1]
	else
		return nil
	end
end

local function ground(param_12: userdata, value_2: userdata) --[[ Line: 169 ]]
	--[[
	Upvalues:
		[1] = part_2
		[2] = color_9
		[3] = color_10
		[4] = color_11
	--]]
	part_2(param_12, "Dirt", Vector3.new(80, 1, 50), CFrame.new(0, -0.5, 6), color_9, Enum.Material.Ground)
	part_2(param_12, "Path", Vector3.new(80, 0.06, 7), CFrame.new(0, 0.03, 4.6), color_10, Enum.Material.Ground)

	for index, entry in { 3, 6 } do
		part_2(param_12, "Rut", Vector3.new(80, 0.08, 0.4), CFrame.new(0, 0.04, entry), color_11, Enum.Material.Ground)
	end

	local value_3, v_4

	for index_2 = 1, 40 do
		local v_5 = value_2:NextNumber(0.1, 0.26)
		value_3 = value_2:NextNumber(0.06, 0.14)
		v_4 = Vector3.new(v_5, value_3, value_2:NextNumber(0.1, 0.24))
		value_3 = value_2:NextInteger(86, 120)
		part_2(param_12, "Pebble", v_4, CFrame.new(value_2:NextNumber(-20, 16), v_4.Y / 2, value_2:NextNumber(-1, 10)) * CFrame.Angles(0, value_2:NextNumber(0, math.pi), 0), Color3.fromRGB(value_3, value_3 - 4, value_3 - 10), Enum.Material.Slate)
	end

	for index_3 = 1, 30 do
		v_4 = CFrame.new(value_2:NextNumber(-20, 16), 0, value_2:NextNumber(-6.6, -5.9))

		for index_4 = 1, 3 do
			value_3 = value_2:NextNumber(0.25, 0.6)
			part_2(param_12, "Grass", Vector3.new(0.05, value_3, 0.18), v_4 * CFrame.Angles(0, index_4 * 2.1, value_2:NextNumber(-0.35, 0.35)) * CFrame.new(0, value_3 / 2, 0), Color3.fromRGB(value_2:NextInteger(70, 90), value_2:NextInteger(92, 110), 50), Enum.Material.Grass)
		end
	end
end

local function wall(param_13: userdata, value_4: userdata) --[[ Line: 193 ]]
	--[[
	Upvalues:
		[1] = part_2
	--]]
	part_2(param_13, "Mortar", Vector3.new(78, 18, 1.4), CFrame.new(-7, 9, -7.5), Color3.fromRGB(58, 58, 60), Enum.Material.Slate)

	while 0 < 17.7 do
		local value_5 = value_4:NextNumber(0.8, 1.25)
		local value_6 = 18 - value_10
		local value_7 = math.min(value_5, value_6)
		value_6 = -44 + value_4:NextNumber(-0.8, 0)

		while value_6 < 30 do
			value_5 = value_4:NextNumber(1.1, 2.6)
			local value_8 = value_4:NextInteger(92, 132)
			local part_3 = part_2
			local value_9 = value_5 - 0.12
			local v_6 = value_7 - 0.12
			local v_7 = 1.2 + value_4:NextNumber(0, 0.3)
			local vector3 = Vector3.new(value_9, v_6, v_7)
			local cFrame = CFrame.new(value_6 + value_5 / 2, value_10 + value_7 / 2, -7 + value_4:NextNumber(-0.05, 0.12))
			local Angles = CFrame.Angles
			value_9 = value_4:NextNumber(-2, 2)
			part_3(param_13, "Stone", vector3, cFrame * Angles(0, 0, (math.rad(value_9))), Color3.fromRGB(value_8, value_8, value_8 + value_4:NextInteger(0, 8)), Enum.Material.Slate).CastShadow = true
			value_6 = value_6 + value_5
		end

		local value_10 = value_10 + value_7
	end
end

local function frame(param_14: userdata, value_11: number, value_12: number, param_15: userdata) --[[ Line: 214 ]]
	--[[
	Upvalues:
		[1] = part_2
		[2] = color
		[3] = color_2
	--]]
	for index_5, entry_2 in { value_11 + 0.2, value_12 - 0.2 } do
		part_2(param_14, "Post", Vector3.new(0.4, 7.6, 0.4), CFrame.new(entry_2, 3.8, -1.2), color, Enum.Material.Wood)
		part_2(param_14, "Post", Vector3.new(0.4, 8.4, 0.4), CFrame.new(entry_2, 4.2, -5.2), color, Enum.Material.Wood)
		part_2(param_14, "Beam", Vector3.new(0.35, 0.35, 3.8), CFrame.new(entry_2, 7.95, -3.2) * CFrame.Angles(0.19739555984988094, 0, 0), color, Enum.Material.Wood)
	end

	local value_13 = value_12 - value_11
	local part_4 = part_2
	local part_5 = value_13 + 0.4
	part_4(param_14, "FrontBeam", Vector3.new(part_5, 0.42, 0.42), CFrame.new((value_11 + value_12) / 2, 7.35, -1.2), color, Enum.Material.Wood)
	part_5 = part_2
	part_4 = value_13 + 0.4
	part_5(param_14, "BackBeam", Vector3.new(part_4, 0.42, 0.42), CFrame.new((value_11 + value_12) / 2, 8.15, -5.2), color, Enum.Material.Wood)
	part_5 = value_13 / 0.9 + 0.5
	part_4 = math.floor(part_5)
	part_5 = math.max(3, part_4)
	part_4 = (value_13 + 1.2) / part_5

	for index_6 = 0, part_5 - 1 do
		local value_14 = value_11 - 0.6 + part_4 * (index_6 + 0.5)
		local v_8 = param_15:Lerp(Color3.new(0, 0, 0), index_6 % 2 == 0 and 0 or 0.12)
		local part_6 = part_2
		local v_9 = part_4 - 0.04
		part_6(param_14, "Roof", Vector3.new(v_9, 0.2, 5.8), CFrame.new(value_14, 8.15, -2.9000000000000004) * CFrame.Angles(0.16514867741462697, 0, 0), v_8, Enum.Material.WoodPlanks).CastShadow = true
	end

	local part_6 = value_13 - 0.4
	part_2(param_14, "Counter", Vector3.new(part_6, 0.24, 1.9), CFrame.new((value_11 + value_12) / 2, 2.6, -2.25), color_2, Enum.Material.Wood)
	part_6 = value_13 - 0.4
	part_2(param_14, "CounterFront", Vector3.new(part_6, 2.5, 0.2), CFrame.new((value_11 + value_12) / 2, 1.25, -1.4), color, Enum.Material.WoodPlanks)
end

local function noren(param_16: userdata, collection, param_17: number, param_18: userdata, entityState) --[[ Line: 240 ]]
	--[[
	Upvalues:
		[1] = part_2
		[2] = japanese
		[3] = color_5
	--]]
	for index_7, collection_2 in collection do
		local v_10 = part_2(param_16, "Noren", Vector3.new(param_17, 1.15, 0.05), CFrame.new(collection_2, 6.6, -1.02), param_18, Enum.Material.Fabric)

		if not entityState[index_7] then
			continue
		end

		japanese(v_10, Enum.NormalId.Back, entityState[index_7], color_5, 0.62)
	end
end

local function lantern(param_19: userdata, value_15: vector) --[[ Line: 250 ]]
	--[[
	Upvalues:
		[1] = part_2
		[2] = color_4
		[3] = color_12
		[4] = japanese
		[5] = color_13
	--]]
	part_2(param_19, "String", Vector3.new(0.05, 0.7, 0.05), CFrame.new(value_15 + Vector3.new(0, 1.1, 0)), color_4)
	local v_11 = part_2(param_19, "Lantern", Vector3.new(1.05, 1.45, 1.05), CFrame.new(value_15), color_12, Enum.Material.SmoothPlastic)
	local v_12 = Instance.new("SpecialMesh")
	v_12.MeshType = Enum.MeshType.Sphere
	v_12.Parent = v_11
	japanese(v_11, Enum.NormalId.Back, "MarketFestival", color_4, 0.5)

	for index_8, entry_3 in { 0.72, -0.72 } do
		part_2(param_19, "LanternCap", Vector3.new(0.6, 0.14, 0.6), CFrame.new(value_15 + Vector3.new(0, entry_3, 0)), color_4)
	end

	v_12 = Instance.new("PointLight")
	v_12.Color = color_13
	v_12.Range = 9
	v_12.Brightness = 1.2
	v_12.Parent = v_11
end

local function tag(param_20: userdata, param_21: userdata) --[[ Line: 268 ]]
	--[[
	Upvalues:
		[1] = part_2
		[2] = color_5
		[3] = japanese
		[4] = color_4
	--]]
	japanese(part_2(param_20, "Tag", Vector3.new(0.5, 0.36, 0.04), param_21, color_5, Enum.Material.Fabric), Enum.NormalId.Back, "MarketRyo", color_4, 0.7)
end

local function stall(param_22: userdata) --[[ Line: 274 ]]
	--[[
	Upvalues:
		[1] = frame
		[2] = part_2
		[3] = color_3
		[4] = japanese
		[5] = color_4
		[6] = color
		[7] = noren
		[8] = color_6
		[9] = color_7
		[10] = color_2
		[11] = Outfits
		[12] = goods
		[13] = color_5
		[14] = Appearance
		[15] = lantern
	--]]
	frame(param_22, -4, 4, Color3.fromRGB(98, 70, 48))
	japanese(part_2(param_22, "Signboard", Vector3.new(4.6, 1, 0.16), CFrame.new(0, 8.35, -0.98), color_3, Enum.Material.Wood), Enum.NormalId.Back, "MarketSign", color_4, 0.82)
	part_2(param_22, "SignFrame", Vector3.new(4.9, 1.25, 0.12), CFrame.new(0, 8.35, -1.06), color, Enum.Material.Wood)
	noren(param_22, { -2.6, 0, 2.6 }, 2.5, color_6, { "MarketKo", "MarketMa", "MarketMono" })
	part_2(param_22, "NorenRod", Vector3.new(8.2, 0.1, 0.1), CFrame.new(0, 7.199999999999999, -1), color, Enum.Material.Wood)
	part_2(param_22, "Cloth", Vector3.new(7.8, 0.05, 2), CFrame.new(0, 2.74, -2.25), color_7, Enum.Material.Fabric)
	part_2(param_22, "ClothHang", Vector3.new(7.8, 0.75, 0.05), CFrame.new(0, 2.38, -1.25), color_7, Enum.Material.Fabric)
	part_2(param_22, "BackBoard", Vector3.new(7.4, 5.2, 0.2), CFrame.new(0, 5.200000000000001, -5), color_2, Enum.Material.WoodPlanks)
	local value_16 = CFrame.Angles(0, math.pi, 0)

	for index_9, entryTable in {
		{ "Oni", -2.1 },
		{ "Tengu", 0.15 },
		{ "Kitsune", 2.35 }
	} do
		local Pieces_2 = Outfits.accessory(entryTable[1])

		if Pieces_2 and Pieces_2.Pieces[1] then
			local Pieces_3 = Pieces_2.Pieces[1]
		else
			local Pieces_3 = nil
		end

		if not Pieces_3 then
			continue
		end

		goods(param_22, Pieces_3, CFrame.new(entryTable[2], 5.7, -4.6) * value_16, 1)
	end

	japanese(part_2(param_22, "MaskSign", Vector3.new(0.7, 1.6, 0.08), CFrame.new(-3.4, 5.7, -4.86), color_5, Enum.Material.Fabric), Enum.NormalId.Back, "MarketMasks", color_4, 0.86)
	part_2(param_22, "Shelf", Vector3.new(7.1, 0.16, 0.9), CFrame.new(0, 3.95, -4.5), color, Enum.Material.Wood)
	local Pieces_3 = Outfits.accessory("StrawHat")

	if Pieces_3 and Pieces_3.Pieces[1] then
		local Pieces_2 = Pieces_3.Pieces[1]
	else
		local Pieces_2 = nil
	end

	if Pieces_2 then
		Pieces_3 = Appearance.colour("Ochre")
		goods(param_22, Pieces_2, CFrame.new(-2.55, 4.25, -4.45) * CFrame.Angles(0, 0.4, 0), 0.55, Pieces_3)
		goods(param_22, Pieces_2, CFrame.new(-2.55, 4.37, -4.45) * CFrame.Angles(0, 1.1, 0), 0.55, Pieces_3)
		japanese(part_2(param_22, "Tag", Vector3.new(0.5, 0.36, 0.04), CFrame.new(-1.7, 4.2, -4.02), color_5, Enum.Material.Fabric), Enum.NormalId.Back, "MarketRyo", color_4, 0.7)
	end

	Pieces_3 = Outfits.accessory("NinjaMask")

	if Pieces_3 and Pieces_3.Pieces[1] then
		local Pieces_2 = Pieces_3.Pieces[1]
	else
		local Pieces_2 = nil
	end

	if Pieces_2 then
		part_2(param_22, "Stand", Vector3.new(0.7, 0.6, 0.7), CFrame.new(-0.45, 4.33, -4.5), color_3, Enum.Material.Wood)
		goods(param_22, Pieces_2, CFrame.new(-0.45, 5, -4.5) * value_16, 0.9, Appearance.colour("Charcoal"))
	end

	local Pieces_2 = Outfits.accessory("Kabuto")

	if Pieces_2 and Pieces_2.Pieces[1] then
		Pieces_3 = Pieces_2.Pieces[1]
	else
		Pieces_3 = nil
	end

	if Pieces_3 then
		part_2(param_22, "Stand", Vector3.new(0.9, 0.5, 0.9), CFrame.new(1.45, 4.28, -4.45), color, Enum.Material.Wood)
		goods(param_22, Pieces_3, CFrame.new(1.45, 5, -4.45) * value_16, 1, Appearance.colour("Charcoal"))
		japanese(part_2(param_22, "Tag", Vector3.new(0.5, 0.36, 0.04), CFrame.new(2.3, 4.2, -4.02), color_5, Enum.Material.Fabric), Enum.NormalId.Back, "MarketRyo", color_4, 0.7)
	end

	Pieces_3 = Outfits.accessory("Pumpkin")

	if Pieces_3 and Pieces_3.Pieces[1] then
		Pieces_2 = Pieces_3.Pieces[1]
	else
		Pieces_2 = nil
	end

	if Pieces_2 then
		for index_10, entry_4 in { -2.9, 2.9 } do
			goods(param_22, Pieces_2, CFrame.new(entry_4, 3.22, -2.6) * value_16, 0.4)
		end

		japanese(part_2(param_22, "Tag", Vector3.new(0.5, 0.36, 0.04), CFrame.new(-2.1, 2.9, -1.45) * CFrame.Angles(-0.3490658503988659, 0, 0), color_5, Enum.Material.Fabric), Enum.NormalId.Back, "MarketRyo", color_4, 0.7)
	end

	lantern(param_22, Vector3.new(-4.15, 6.4, -0.65))
	lantern(param_22, Vector3.new(4.15, 6.4, -0.65))
	part_2(param_22, "Pole", Vector3.new(0.16, 8.6, 0.16), CFrame.new(5.85, 4.3, -0.3), color, Enum.Material.Wood)
	part_2(param_22, "PoleArm", Vector3.new(1.1, 0.1, 0.1), CFrame.new(5.35, 8, -0.3), color, Enum.Material.Wood)
	japanese(part_2(param_22, "Banner", Vector3.new(0.9, 4.8, 0.04), CFrame.new(5.3, 5.55, -0.3), color_5, Enum.Material.Fabric), Enum.NormalId.Back, "MarketOpen", color_6, 0.86)
	part_2(param_22, "BannerEdge", Vector3.new(0.12, 4.8, 0.05), CFrame.new(5.69, 5.55, -0.3), color_6, Enum.Material.Fabric)
end

local function neighbours(param_23: userdata) --[[ Line: 338 ]]
	--[[
	Upvalues:
		[1] = frame
		[2] = noren
		[3] = color_7
		[4] = part_2
		[5] = color_8
		[6] = color_3
	--]]
	frame(param_23, -15.2, -6.3, Color3.fromRGB(86, 64, 46))
	noren(param_23, { -7.7, -10.6, -13.5 }, 2.8, color_7, {})

	for index_11 = 0, 3 do
		part_2(param_23, "Cup", Vector3.new(0.3, 0.32, 0.32), CFrame.new(-7.8 - index_11 * 0.55, 2.88, -2) * CFrame.Angles(0, 0, (math.pi / 2)), Color3.fromRGB(214, 206, 190), Enum.Material.SmoothPlastic).Shape = Enum.PartType.Cylinder
	end

	local value_17 = part_2(param_23, "Kettle", Vector3.new(0.8, 0.7, 0.8), CFrame.new(-10.2, 3.0700000000000003, -2.4), Color3.fromRGB(40, 38, 36), Enum.Material.Metal)
	local SpecialMesh_2 = Instance.new("SpecialMesh")
	SpecialMesh_2.MeshType = Enum.MeshType.Sphere
	SpecialMesh_2.Parent = value_17
	frame(param_23, 6.3, 15, Color3.fromRGB(92, 72, 50))
	noren(param_23, { 7.75, 10.65, 13.55 }, 2.8, color_8, {
		[1] = "MarketDango",
		[3] = "MarketDango"
	})
	local collectionTable = { Color3.fromRGB(236, 170, 190), Color3.fromRGB(240, 236, 226), Color3.fromRGB(150, 196, 120) }

	for index_12 = 0, 3 do
		value_17 = CFrame.new(index_12 * 0.5 + 7.15, 2.8000000000000003, -1.9) * CFrame.Angles(0, 0, 1.3962634015954636)
		part_2(param_23, "Skewer", Vector3.new(1.3, 0.05, 0.05), value_17, color_3, Enum.Material.Wood)

		for index_13, collection_3 in collectionTable do
			part_2(param_23, "Dango", Vector3.new(0.26, 0.26, 0.26), value_17 * CFrame.new(-0.35 + index_13 * 0.28, 0, 0), collection_3, Enum.Material.SmoothPlastic).Shape = Enum.PartType.Ball
		end
	end
end

local function build() --[[ Line: 365 ]]
	--[[
	Upvalues:
		[1] = ground
		[2] = wall
		[3] = stall
		[4] = neighbours
		[5] = part_2
	--]]
	local Market = Instance.new("Model")
	Market.Name = "Market"
	local random = Random.new(1906)
	ground(Market, random)
	wall(Market, random)
	stall(Market)
	neighbours(Market)
	random = part_2(Market, "Origin", Vector3.new(0.2, 0.2, 0.2), CFrame.identity, Color3.new(0, 0, 0))
	random.Transparency = 1
	Market.PrimaryPart = random
	return Market
end

local function faceSun() --[[ Line: 380 ]]
	--[[
	Upvalues:
		[1] = Lighting
	--]]
	local vector3_2 = Lighting:GetSunDirection()
	local X = vector3_2.X
	local Z = vector3_2.Z
	vector3_2 = Vector3.new(X, 0, Z)

	if vector3_2.Magnitude < 0.05 then
		return CFrame.new(Vector3.new(0, 1500, -3000))
	else
		return CFrame.lookAt(Vector3.new(0, 1500, -3000), Vector3.new(0, 1500, -3000) - vector3_2.Unit) * CFrame.Angles(0, -0.6981317007977318, 0)
	end
end

local function show(self: boolean) --[[ Line: 390 ]]
	--[[
	Upvalues:
		[1] = Parent
		[2] = build
		[3] = faceSun
		[4] = position
	--]]
	if self then
		local Parent_2 = Parent or build()
		Parent = Parent_2
		Parent_2:PivotTo(faceSun())
		Parent_2.Parent = workspace
		position = nil
	elseif Parent then
		Parent.Parent = nil
	end
end
v_1.show = show

local function frameFor(self_2: number, Bottom) --[[ Line: 405 ]]
	--[[
	Upvalues:
		[1] = v_u_2
	--]]
	v_u_2 = {
		nil,
		["Instance"] = nil,
		["new"] = nil,
		["Part"] = nil,
		["Name"] = nil,
		["Aspect"] = self_2,
		["Left"] = Bottom.Left,
		["Right"] = Bottom.Right,
		["Top"] = Bottom.Top,
		["Bottom"] = Bottom.Bottom
	}
end
v_1.frameFor = frameFor

local function focus(self_3: string, flag_2: boolean?) --[[ Line: 411 ]]
	--[[
	Upvalues:
		[1] = text
		[2] = config
		[3] = position
	--]]
	local self_4 = not config[self_3] and "Body" or self_3

	if flag_2 then
		position = nil
	end
end
v_1.focus = focus

local function shotFor(param_24: string) --[[ Line: 421 ]]
	--[[
	Upvalues:
		[1] = config
		[2] = v_u_2
	--]]
	local FeetUnder = config[param_24]
	local value_18 = v_u_2.Bottom - v_u_2.Top
	local value_19 = math.max(value_18, 0.05)
	value_18 = (FeetUnder.Top - FeetUnder.Bottom) / (FeetUnder.Fill * value_19 * 2 * 0.36397023426620234)
	value_19 = (v_u_2.Left + v_u_2.Right) / 2
	local v_13 = ((v_u_2.Top + v_u_2.Bottom) / 2 - 0.5) * 2 * 0.36397023426620234
	local value_20 = -math.atan(v_13)
	v_13 = (FeetUnder.Top + FeetUnder.Bottom) / 2

	if FeetUnder.FeetUnder then
		local value_21 = (v_u_2.Bottom + FeetUnder.FeetUnder - 0.5) * 2 * 0.36397023426620234
		local value_22 = value_20 + math.atan(value_21)
		v_13 = value_18 * math.tan(value_22)
	end

	return {
		["TopSurface"] = nil,
		["BottomSurface"] = nil,
		["Parent"] = nil,
		["part"] = nil,
		["X"] = 0 - (value_19 - 0.5) * 2 * value_18 * 0.36397023426620234 * v_u_2.Aspect,
		["Y"] = v_13,
		["Z"] = 2.5 + value_18,
		["Tilt"] = value_20
	}
end

local function cameraFrame(self_5: number, value_23: number?) --[[ Line: 444 ]]
	--[[
	Upvalues:
		[1] = shotFor
		[2] = text
		[3] = position
		[4] = Parent
	--]]
	local positionTable = shotFor(text)
	local Tilt = position
	local cFrame_2

	if Tilt ~= nil then
		local value_24 = -(value_23 or 0) * 5
		cFrame_2 = 1 - math.exp(value_24)
		positionTable = {
			["CFrame"] = nil,
			["Color"] = nil,
			["Enum"] = nil,
			["Material"] = nil,
			["X"] = Tilt.X + (positionTable.X - Tilt.X) * cFrame_2,
			["Y"] = Tilt.Y + (positionTable.Y - Tilt.Y) * cFrame_2,
			["Z"] = Tilt.Z + (positionTable.Z - Tilt.Z) * cFrame_2,
			["Tilt"] = Tilt.Tilt + (positionTable.Tilt - Tilt.Tilt) * cFrame_2
		}
	end

	position = positionTable

	if Parent then
		cFrame_2 = Parent:GetPivot()
	else
		cFrame_2 = CFrame.new(Vector3.new(0, 1500, -3000))
	end

	Tilt = self_5 * 0.21
	local value_24 = math.sin(Tilt) * 0.05
	Tilt = self_5 * 0.17 + 1
	local v_14 = math.sin(Tilt) * 0.05 * 0.6
	local vector3_3 = Vector3.new(value_24, v_14, 0)
	local value_25 = Vector3.new(positionTable.X, positionTable.Y, positionTable.Z) + vector3_3
	local Tilt_2 = positionTable.Tilt
	positionTable = -math.tan(Tilt_2)
	return cFrame_2 * CFrame.lookAt(value_25, value_25 + Vector3.new(0, positionTable, -1)), 40
end
v_1.cameraFrame = cameraFrame

local function cameraSpot() --[[ Line: 467 ]]
	--[[
	Upvalues:
		[1] = position
		[2] = Parent
	--]]
	local XTable = position

	if XTable == nil then
		return nil
	end

	local cFrame_3

	if Parent then
		cFrame_3 = Parent:GetPivot()
	else
		cFrame_3 = CFrame.new(Vector3.new(0, 1500, -3000))
	end

	return cFrame_3 * Vector3.new(XTable.X, XTable.Y, XTable.Z)
end
v_1.cameraSpot = cameraSpot

local function previewSpot() --[[ Line: 477 ]]
	--[[
	Upvalues:
		[1] = Parent
	--]]
	local cFrame_4

	if Parent then
		cFrame_4 = Parent:GetPivot()
	else
		cFrame_4 = CFrame.new(Vector3.new(0, 1500, -3000))
	end

	return cFrame_4 * CFrame.new(0, 0, 2.5)
end
v_1.previewSpot = previewSpot

local function folder() --[[ Line: 483 ]]
	--[[
	Upvalues:
		[1] = Parent
	--]]
	if Parent and Parent.Parent then
		return Parent
	else
		return nil
	end
end
v_1.folder = folder

return v_1
