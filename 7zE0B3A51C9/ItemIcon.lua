-- [[ game.StarterPlayer.StarterPlayerScripts.Client.ItemIcon ]]
-- Decompiled with x2125.xyz
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Forging = require(Shared.Forging)
local Ghost = require(Shared.Ghost)
local Outfits = require(Shared.Outfits)
local Quests = require(Shared.Quests)
local SwordConfig = require(Shared.SwordConfig)
local Weapons = require(Shared.Weapons)
local BodyLooks = require(script.Parent.BodyLooks)
local Dress = require(script.Parent.Dress)
local ForgeStyle = require(script.Parent.ForgeStyle)
local Language = require(script.Parent.Language)
local ScreenScale = require(script.Parent.ScreenScale)
local SnowflakePicture = require(script.Parent.SnowflakePicture)
local color = Color3.fromRGB(214, 190, 168)
local color_2 = Color3.fromRGB(70, 70, 74)
local color_3 = Color3.fromRGB(168, 168, 174)
local color_4 = Color3.fromRGB(230, 228, 224)
local color_5 = Color3.fromRGB(92, 92, 96)
local color_6 = Color3.fromRGB(232, 48, 56)
local color_7 = Color3.fromRGB(150, 70, 235)
local color_8 = Color3.fromRGB(16, 15, 17)
local config = {
	["Model"] = nil,
	["Mannequin"] = nil,
	["Torso"] = nil,
	["Head"] = nil,
	["SpecialMesh"] = nil,
	["Head"] = { Vector3.new(1.1, 1.85, -3.1), Vector3.new(0, 1.55, 0), 34 },
	["Bust"] = { Vector3.new(1.6, 1.3, -5), Vector3.new(0, 0.9, 0), 36 },
	["Body"] = { Vector3.new(2.4, 0.6, -9.5), Vector3.new(0, -0.2, 0), 40 },
	["Back"] = { Vector3.new(0.3, 1, 5.4), Vector3.new(-0.6, 0.65, 0), 40 },
	["Hat"] = { Vector3.new(1.3, 2.9, -5), Vector3.new(0, 2.65, 0), 40 }
}
local colourOfTable = {
	["colourOf"] = function(Event) --[[ Line: 119 ]]
		--[[
		Upvalues:
			[1] = Outfits
			[2] = color_6
			[3] = Quests
			[4] = color_7
			[5] = color_8
		--]]
		local Colour = Outfits.specialOf(Event)

		if Colour == "Limited" then
			return color_6
		elseif Colour == "Event" then
			Colour = Quests.seasonal(Event.Event)

			if Colour and Colour.Colour then
				return Colour.Colour
			else
				return color_7
			end
		elseif Event.Only == "Secret" then
			return color_8
		else
			return nil
		end
	end
}

local function mannequin_2() --[[ Line: 134 ]]
	--[[
	Upvalues:
		[1] = color_2
		[2] = color
	--]]
	local Mannequin = Instance.new("Model")
	Mannequin.Name = "Mannequin"

	local function part_2(param: string, size: vector, param_2: vector, color_9: userdata) --[[ Line: 137 ]]
		--[[
		Upvalues:
			[1] = Mannequin
		--]]
		local part = Instance.new("Part")
		part.Name = param
		part.Size = size
		part.CFrame = CFrame.new(param_2)
		part.Color = color_9
		part.Anchored = true
		part.CanCollide = false
		part.Material = Enum.Material.SmoothPlastic
		part.TopSurface = Enum.SurfaceType.Smooth
		part.BottomSurface = Enum.SurfaceType.Smooth
		part.Parent = Mannequin
		return part
	end

	local v_1 = part_2("Torso", Vector3.new(2, 2, 1), Vector3.new(0, 0, 0), color_2)
	local v_2 = part_2("Head", Vector3.new(2, 1, 1), Vector3.new(0, 1.5, 0), color)
	local SpecialMesh = Instance.new("SpecialMesh")
	SpecialMesh.MeshType = Enum.MeshType.Head
	SpecialMesh.Scale = Vector3.new(1.25, 1.25, 1.25)
	SpecialMesh.Parent = v_2
	part_2("Left Arm", Vector3.new(1, 2, 1), Vector3.new(-1.5, 0, 0), color_2)
	part_2("Right Arm", Vector3.new(1, 2, 1), Vector3.new(1.5, 0, 0), color_2)
	part_2("Left Leg", Vector3.new(1, 2, 1), Vector3.new(-0.5, -2, 0), color_2)
	part_2("Right Leg", Vector3.new(1, 2, 1), Vector3.new(0.5, -2, 0), color_2)
	part_2("HumanoidRootPart", Vector3.new(2, 2, 1), Vector3.new(0, 0, 0), color_2).Transparency = 1
	Mannequin.PrimaryPart = v_1
	local humanoid = Instance.new("Humanoid")
	humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
	humanoid.Parent = Mannequin
	return Mannequin
end

local function lookFor_2(Kind, AccessoryColour) --[[ Line: 172 ]]
	--[[
	Upvalues:
		[1] = Outfits
	--]]
	local v_3 = table.clone(Outfits.DEFAULT)
	v_3.HairColour = AccessoryColour and AccessoryColour.HairColour or "Black"
	v_3.AccessoryColour = AccessoryColour and AccessoryColour.AccessoryColour or "Black"

	if Kind.Kind == "Accessory" and (AccessoryColour and AccessoryColour.Hair) then
		v_3.Hair = AccessoryColour.Hair
	end

	if Kind.Kind == "Hair" then
		v_3.Hair = Kind.Key
	elseif Kind.Kind == "HairColour" then
		v_3.Hair = "Short"
		v_3.HairColour = Kind.Name
	elseif Kind.Kind == "Outfit" then
		v_3.Outfit = Kind.Key
	elseif Kind.Kind == "Accessory" and Kind.Slot == "Back" then
		v_3.Back = Kind.Key
	elseif Kind.Kind == "Accessory" and Kind.Slot == "Hat" then
		v_3.Hat = Kind.Key
	elseif Kind.Kind == "Accessory" then
		v_3.Accessory = Kind.Key
	elseif Kind.Kind == "Face" then
		v_3.Face = Kind.Key
	end

	return v_3
end

local function framingFor(Pieces) --[[ Line: 198 ]]
	if Pieces.Kind == "Outfit" then
		return "Body"
	end

	if Pieces.Slot == "Back" then
		return "Back"
	end

	if Pieces.Slot == "Hat" then
		return "Hat"
	end

	for index, part_3 in Pieces.Pieces or {} do
		if part_3.Part == "Head" then
			continue
		end

		return "Bust"
	end

	return "Head"
end

local entry = {
	["DEFAULT"] = true
}
local value = CFrame.fromMatrix(Vector3.new(0, SwordConfig.Blade.GuardOffset, 0), Vector3.new(1, 0, 0), Vector3.new(-0, -1, -0)):Inverse()
local collection = {
	{
		0,
		0.3,
		0,
		0.42,
		0.3,
		0.5
	},
	{
		-0.5,
		0.9,
		0.2,
		0.3,
		0.8,
		0.1
	},
	{
		0.45,
		1.3,
		-0.1,
		0.26,
		0.2,
		0.9
	},
	{
		-0.15,
		1.7,
		-0.3,
		0.22,
		1.1,
		0.4
	},
	{
		0.3,
		2.1,
		0.25,
		0.18,
		0.5,
		1.2
	},
	{
		-0.7,
		0.25,
		-0.5,
		0.2,
		0,
		0.3
	},
	{
		0.8,
		0.2,
		0.6,
		0.16,
		0.4,
		0.7
	}
}

local function block(param_3: userdata, size_2: vector, cframe: Vector2, color_10: userdata, param_4) --[[ Line: 234 ]]
	local part_4 = Instance.new("Part")
	part_4.Size = size_2
	part_4.CFrame = cframe
	part_4.Color = color_10
	part_4.Material = param_4
	part_4.Anchored = true
	part_4.CanCollide = false
	part_4.TopSurface = Enum.SurfaceType.Smooth
	part_4.BottomSurface = Enum.SurfaceType.Smooth
	part_4.Parent = param_3
	return part_4
end

local function lookKeyOf(Weapon) --[[ Line: 252 ]]
	--[[
	Upvalues:
		[1] = Players
		[2] = Weapons
		[3] = Forging
	--]]
	local v_4 = Players.LocalPlayer:GetAttribute("ForgeUsing")

	if type(v_4) ~= "number" then
		v_4 = v_5:GetAttribute("ForgeRank")
	end

	local ForgeUsing = type(v_4) ~= "number" and 0 or v_4

	if Weapon.Weapon then
		v_4 = v_5:GetAttribute(Weapon.Weapon .. "Using")
	else
		v_4 = nil
	end

	if type(v_4) ~= "number" then
		if Weapon.Weapon then
			v_4 = v_5:GetAttribute(Weapon.Weapon .. "Stage")
		else
			v_4 = nil
		end
	end

	if Weapon.Weapon and (Weapon.Kind == "Sword" and Weapon.Blade) then
		return Weapons.skinKey(Weapon.Weapon, Weapon.Key)
	elseif Weapon.Weapon then
		return Weapons.lookKey(Weapon.Weapon, type(v_4) ~= "number" and 0 or v_4)
	elseif Weapon.Blade then
		return Forging.skinKey(Weapon.Blade, ForgeUsing)
	else
		return Forging.lookKey(ForgeUsing)
	end
end

local function drawSword(Parent: userdata, camera: userdata, param_5, flag: boolean?) --[[ Line: 273 ]]
	--[[
	Upvalues:
		[1] = lookKeyOf
		[2] = ReplicatedStorage
		[3] = BodyLooks
	--]]
	local capturedVar_u_5 = lookKeyOf(param_5)
	camera.FieldOfView = 40
	task.spawn(function() --[[ Line: 276 ]]
		--[[
		Upvalues:
			[1] = ReplicatedStorage
			[2] = capturedVar_u_5
			[3] = BodyLooks
			[4] = Parent
			[5] = camera
			[6] = flag
		--]]
		local v_6 = ReplicatedStorage:WaitForChild("KatanaLooks", 30)

		if v_6 then
			v_6 = v_6:WaitForChild(capturedVar_u_5, 30)
		end

		if v_6 then
			BodyLooks.whole(v_6, 30)
		end

		if v_6 then
			v_6 = v_6:WaitForChild("Katana", 5)
		end

		if v_6 ~= nil and Parent.Parent ~= nil then
			local clonedKatanaLooks = v_6:Clone()
			local RightVector
			RightVector, v_6 = clonedKatanaLooks:GetBoundingBox()
			local entryTable = { RightVector.RightVector, RightVector.UpVector, RightVector.LookVector }
			local entryState = { v_6.X, v_6.Y, v_6.Z }
			v_6 = 1
			local amount = 1
			local v_7 = entryState[2] > entryState[v_6] and 2 or v_6
			local amount_2 = entryState[2] < entryState[amount] and 2 or amount
			local KatanaLooks = entryState[3] > entryState[v_7] and 3 or v_7
			v_7 = entryState[3] < entryState[amount_2] and 3 or amount_2
			local value_2 = 6 - KatanaLooks - v_7
			local value_3 = entryState[KatanaLooks] / 0.8735285622388856
			camera.CFrame = CFrame.lookAt(RightVector.Position + entryTable[v_7] * value_3, RightVector.Position, (entryTable[KatanaLooks] + entryTable[value_2]).Unit)

			if flag then
				local clonedClonedKatanaLooks = clonedKatanaLooks:Clone()
				local cFrame = CFrame.new(RightVector.Position)
				clonedKatanaLooks:PivotTo(cFrame * CFrame.fromAxisAngle(entryTable[v_7], 0.4886921905584123) * cFrame:Inverse() * clonedKatanaLooks:GetPivot())
				clonedClonedKatanaLooks:PivotTo(cFrame * CFrame.fromAxisAngle(entryTable[v_7], -0.4886921905584123) * cFrame:Inverse() * clonedClonedKatanaLooks:GetPivot())
				clonedClonedKatanaLooks.Parent = Parent
			end

			clonedKatanaLooks.Parent = Parent
		end
	end)
end

local function isBladePart(param_6: string) --[[ Line: 315 ]]
	return (param_6:sub(1, 5) == "Blade" or param_6 == "Kissaki") and true or param_6 == "Hamon"
end

local function drawSheathed(Parent_2: userdata, camera_2: userdata, param_7) --[[ Line: 326 ]]
	--[[
	Upvalues:
		[1] = lookKeyOf
		[2] = ReplicatedStorage
		[3] = BodyLooks
		[4] = value
	--]]
	local capturedVar_u_8 = lookKeyOf(param_7)
	camera_2.FieldOfView = 40
	task.spawn(function() --[[ Line: 329 ]]
		--[[
		Upvalues:
			[1] = ReplicatedStorage
			[2] = capturedVar_u_8
			[3] = BodyLooks
			[4] = Parent_2
			[5] = value
			[6] = camera_2
		--]]
		local v_9 = ReplicatedStorage:WaitForChild("KatanaLooks", 30)

		if v_9 then
			v_9 = v_9:WaitForChild(capturedVar_u_8, 30)
		end

		if v_9 then
			BodyLooks.whole(v_9, 30)
		end

		local v_10

		if v_9 then
			v_10 = v_9:WaitForChild("Katana", 5)
		else
			v_10 = v_9
		end

		if v_9 then
			v_9 = v_9:WaitForChild("Saya", 5)
		end

		if v_10 ~= nil and (v_9 ~= nil and Parent_2.Parent ~= nil) then
			local Sheathed = Instance.new("Model")
			Sheathed.Name = "Sheathed"

			for index_2, Transparency in v_9:GetChildren() do
				if not Transparency:IsA("BasePart") or Transparency.Transparency >= 1 then
					continue
				end

				local v_13 = Transparency:Clone()
				v_13.CFrame = value * Transparency.CFrame
				v_13.Parent = Sheathed
			end

			for index_3, Transparency_2 in v_10:GetChildren() do
				if not Transparency_2:IsA("BasePart") or Transparency_2.Transparency >= 1 then
					continue
				end

				local v_13 = Transparency_2.Name

				if v_13:sub(1, 5) ~= "Blade" and v_13 ~= "Kissaki" and v_13 ~= "Hamon" then
					Transparency_2:Clone().Parent = Sheathed
				end
			end

			Sheathed.WorldPivot = CFrame.identity
			Sheathed.Parent = Parent_2
			local v_13
			v_13, v_10 = Sheathed:GetBoundingBox()
			local value_4 = v_10.Y / 0.8735285622388856
			camera_2.CFrame = CFrame.lookAt(v_13.Position - Vector3.new(0, 0, 1) * value_4, v_13.Position, (Vector3.new(1, 1, 0)).Unit)
		end
	end)
end

local function drawBlood(param_8: userdata, camera_3: userdata, Blood) --[[ Line: 366 ]]
	--[[
	Upvalues:
		[1] = SwordConfig
		[2] = collection
	--]]
	local Blood_2 = Blood.Blood or SwordConfig.Blood.Color
	local PoolColor

	if Blood.Blood then
		PoolColor = Blood.Blood:Lerp(Color3.new(0, 0, 0), 0.3)
	else
		PoolColor = SwordConfig.Blood.PoolColor
	end

	local material

	if Blood.Blood and Blood.Glow ~= false then
		material = Enum.Material.Neon
	else
		material = Enum.Material.SmoothPlastic
	end

	local part_5 = CFrame.new(0, 0.04, 0) * CFrame.Angles(0, 0.3490658503988659, 0)
	local part_6 = Instance.new("Part")
	part_6.Size = Vector3.new(2.4, 0.08, 2.4)
	part_6.CFrame = part_5
	part_6.Color = PoolColor
	part_6.Material = material
	part_6.Anchored = true
	part_6.CanCollide = false
	part_6.TopSurface = Enum.SurfaceType.Smooth
	part_6.BottomSurface = Enum.SurfaceType.Smooth
	part_6.Parent = param_8

	for index_4, collectionTable in collection do
		local v_14 = Vector3.new(1, 1, 1) * collectionTable[4]
		PoolColor = CFrame.new(collectionTable[1], collectionTable[2], collectionTable[3]) * CFrame.Angles(collectionTable[5], collectionTable[6], 0)
		part_5 = Instance.new("Part")
		part_5.Size = v_14
		part_5.CFrame = PoolColor
		part_5.Color = Blood_2
		part_5.Material = material
		part_5.Anchored = true
		part_5.CanCollide = false
		part_5.TopSurface = Enum.SurfaceType.Smooth
		part_5.BottomSurface = Enum.SurfaceType.Smooth
		part_5.Parent = param_8
	end

	camera_3.FieldOfView = 40
	camera_3.CFrame = CFrame.lookAt(Vector3.new(2.6, 3.2, -4.2), Vector3.new(0, 0.9, 0))
end

local state_table = {
	["lookAt"] = 0.8,
	["Position"] = 0.5,
	["Unit"] = 0.14,
	["Inverse"] = 28,
	["PivotTo"] = nil,
	["FieldOfView"] = nil,
	["task"] = nil,
	["spawn"] = 16,
	["Metal"] = Color3.fromRGB(168, 170, 172),
	["Rim"] = Color3.fromRGB(198, 200, 203),
	["Inside"] = Color3.fromRGB(120, 122, 126)
}

local function drawItem(param_9: userdata, camera_4: userdata, param_10) --[[ Line: 397 ]]
	--[[
	Upvalues:
		[1] = state_table
		[2] = Ghost
	--]]
	local value_5 = CFrame.Angles(0, 0, (math.pi / 2))

	local function cylinder(param_11: number, param_12: number, value_6: Vector2, color_11: userdata, param_13) --[[ Line: 399 ]]
		--[[
		Upvalues:
			[1] = param_9
			[2] = value_5
		--]]
		local vector3 = Vector3.new(param_11, param_12, param_12)
		local v_15 = value_6 * value_5
		local part_7 = Instance.new("Part")
		part_7.Size = vector3
		part_7.CFrame = v_15
		part_7.Color = color_11
		part_7.Material = param_13
		part_7.Anchored = true
		part_7.CanCollide = false
		part_7.TopSurface = Enum.SurfaceType.Smooth
		part_7.BottomSurface = Enum.SurfaceType.Smooth
		part_7.Parent = param_9
		part_7.Shape = Enum.PartType.Cylinder
		return part_7
	end

	local Radius = state_table.Radius
	local Height = state_table.Height
	local value_7 = Height - state_table.Sunk
	local Lump = Ghost.Wax.Lump
	local v_16 = Radius * 2
	local cFrame_2 = CFrame.new(0, value_7 / 2, 0)
	local vector3_2 = Vector3.new(value_7, v_16, v_16)
	local v_17 = cFrame_2 * value_5
	local part_8 = Instance.new("Part")
	part_8.Size = vector3_2
	part_8.CFrame = v_17
	part_8.Color = state_table.Metal
	part_8.Material = Enum.Material.Metal
	part_8.Anchored = true
	part_8.CanCollide = false
	part_8.TopSurface = Enum.SurfaceType.Smooth
	part_8.BottomSurface = Enum.SurfaceType.Smooth
	part_8.Parent = param_9
	part_8.Shape = Enum.PartType.Cylinder
	local v_18 = Radius * 2 + 0.04
	local cFrame_3 = CFrame.new(0, 0.03, 0)
	local vector3_3 = Vector3.new(0.06, v_18, v_18)
	local v_19 = cFrame_3 * value_5
	local part_9 = Instance.new("Part")
	part_9.Size = vector3_3
	part_9.CFrame = v_19
	part_9.Color = state_table.Rim
	part_9.Material = Enum.Material.Metal
	part_9.Anchored = true
	part_9.CanCollide = false
	part_9.TopSurface = Enum.SurfaceType.Smooth
	part_9.BottomSurface = Enum.SurfaceType.Smooth
	part_9.Parent = param_9
	part_9.Shape = Enum.PartType.Cylinder

	for index_5 = 0, state_table.Slats - 1 do
		local value_8 = CFrame.Angles(0, index_5 / state_table.Slats * math.pi * 2, 0)
		local v_20 = Radius * 2 * math.pi / state_table.Slats + 0.02
		local vector3_4 = Vector3.new(v_20, state_table.Sunk, 0.06)
		local v_21 = value_8 * CFrame.new(0, value_7 + state_table.Sunk / 2, Radius - 0.03)
		local part_10 = Instance.new("Part")
		part_10.Size = vector3_4
		part_10.CFrame = v_21
		part_10.Color = state_table.Metal
		part_10.Material = Enum.Material.Metal
		part_10.Anchored = true
		part_10.CanCollide = false
		part_10.TopSurface = Enum.SurfaceType.Smooth
		part_10.BottomSurface = Enum.SurfaceType.Smooth
		part_10.Parent = param_9
		local v_22 = (Radius - 0.06) * 2 * math.pi / state_table.Slats + 0.02
		local vector3_5 = Vector3.new(v_22, state_table.Sunk, 0.01)
		local v_23 = value_8 * CFrame.new(0, value_7 + state_table.Sunk / 2, Radius - 0.065)
		local part_11 = Instance.new("Part")
		part_11.Size = vector3_5
		part_11.CFrame = v_23
		part_11.Color = state_table.Inside
		part_11.Material = Enum.Material.Metal
		part_11.Anchored = true
		part_11.CanCollide = false
		part_11.TopSurface = Enum.SurfaceType.Smooth
		part_11.BottomSurface = Enum.SurfaceType.Smooth
		part_11.Parent = param_9
		local v_24 = (Radius + 0.03) * 2 * math.pi / state_table.Slats + 0.02
		local vector3_6 = Vector3.new(v_24, 0.05, 0.09)
		local v_25 = value_8 * CFrame.new(0, Height - 0.01, Radius - 0.015)
		local part_12 = Instance.new("Part")
		part_12.Size = vector3_6
		part_12.CFrame = v_25
		part_12.Color = state_table.Rim
		part_12.Material = Enum.Material.Metal
		part_12.Anchored = true
		part_12.CanCollide = false
		part_12.TopSurface = Enum.SurfaceType.Smooth
		part_12.BottomSurface = Enum.SurfaceType.Smooth
		part_12.Parent = param_9
	end

	local v_26 = (Radius - 0.05) * 2
	local cFrame_4 = CFrame.new(0, value_7, 0)
	local vector3_7 = Vector3.new(0.03, v_26, v_26)
	local v_27 = cFrame_4 * value_5
	local part_13 = Instance.new("Part")
	part_13.Size = vector3_7
	part_13.CFrame = v_27
	part_13.Color = Lump
	part_13.Material = Enum.Material.SmoothPlastic
	part_13.Anchored = true
	part_13.CanCollide = false
	part_13.TopSurface = Enum.SurfaceType.Smooth
	part_13.BottomSurface = Enum.SurfaceType.Smooth
	part_13.Parent = param_9
	part_13.Shape = Enum.PartType.Cylinder
	local v_28 = CFrame.new(0.28, value_7 + 0.017, 0.24) * CFrame.Angles(0, 0.6, 0)
	local v_29 = Lump:Lerp(Color3.fromRGB(200, 120, 50), 0.22)
	local part_14 = Instance.new("Part")
	part_14.Size = Vector3.new(0.5, 0.02, 0.16)
	part_14.CFrame = v_28
	part_14.Color = v_29
	part_14.Material = Enum.Material.SmoothPlastic
	part_14.Anchored = true
	part_14.CanCollide = false
	part_14.TopSurface = Enum.SurfaceType.Smooth
	part_14.BottomSurface = Enum.SurfaceType.Smooth
	part_14.Parent = param_9
	local cFrame_5 = CFrame.new(-0.5, Height, 0)
	local value_9 = cFrame_5 * CFrame.Angles(0, 0, (math.rad(state_table.LidTilt))) * CFrame.new(0, 0.05, 0)
	local v_30 = Radius * 2 + 0.1
	local value_10 = value_9 * CFrame.new(0, 0.1, 0)
	local vector3_8 = Vector3.new(0.2, v_30, v_30)
	local v_31 = value_10 * value_5
	local part_15 = Instance.new("Part")
	part_15.Size = vector3_8
	part_15.CFrame = v_31
	part_15.Color = state_table.Metal
	part_15.Material = Enum.Material.Metal
	part_15.Anchored = true
	part_15.CanCollide = false
	part_15.TopSurface = Enum.SurfaceType.Smooth
	part_15.BottomSurface = Enum.SurfaceType.Smooth
	part_15.Parent = param_9
	part_15.Shape = Enum.PartType.Cylinder
	local v_32 = Radius * 2 - 0.1
	local value_11 = value_9 * CFrame.new(0, 0.205, 0)
	local vector3_9 = Vector3.new(0.02, v_32, v_32)
	local v_33 = value_11 * value_5
	local part_16 = Instance.new("Part")
	part_16.Size = vector3_9
	part_16.CFrame = v_33
	part_16.Color = state_table.Rim
	part_16.Material = Enum.Material.Metal
	part_16.Anchored = true
	part_16.CanCollide = false
	part_16.TopSurface = Enum.SurfaceType.Smooth
	part_16.BottomSurface = Enum.SurfaceType.Smooth
	part_16.Parent = param_9
	part_16.Shape = Enum.PartType.Cylinder
	camera_4.FieldOfView = 40
	camera_4.CFrame = CFrame.lookAt(Vector3.new(1.75, 2.65, -2.85), Vector3.new(-0.15, 0.32, 0))
end

local function drawEffect(param_14: userdata, camera_5: userdata, Flakes) --[[ Line: 435 ]]
	--[[
	Upvalues:
		[1] = SnowflakePicture
		[2] = SwordConfig
	--]]
	local Petals = Flakes.Petals
	local part_18, part_17, v_34, value_13, v_35

	if typeof(Petals) == "Color3" then
		Petals = Flakes.Petals
		local value_12 = CFrame.new(0, 1.05, 0) * CFrame.Angles(0, 0, -0.24434609527920614)
		local color_12 = Color3.fromRGB(206, 210, 216)
		part_17 = Instance.new("Part")
		part_17.Size = Vector3.new(2.6, 0.06, 0.03)
		part_17.CFrame = value_12
		part_17.Color = color_12
		part_17.Material = Enum.Material.SmoothPlastic
		part_17.Anchored = true
		part_17.CanCollide = false
		part_17.TopSurface = Enum.SurfaceType.Smooth
		part_17.BottomSurface = Enum.SurfaceType.Smooth
		part_17.Parent = param_14
		local v_36 = Flakes.Frost

		if typeof(v_36) == "Color3" then
			for index_6, entry_2 in {
				-1,
				-0.45,
				0.1,
				0.65,
				1.1
			} do
				v_36 = SnowflakePicture.card(0.2, Flakes.Frost, index_6 % SnowflakePicture.VARIANTS + 1)

				if not v_36 then
					continue
				end

				local cFrame_6 = CFrame.new((value_12 * CFrame.new(entry_2, 0, -0.05)).Position)
				v_34 = index_6 * 23
				v_36.CFrame = cFrame_6 * CFrame.Angles(0, 0, (math.rad(v_34))) * CFrame.Angles(-(math.pi / 2), 0, 0)
				v_36.Parent = param_14
			end
		end

		for index_7, entryData in {
			{
				-0.95,
				0.95,
				0.13,
				25
			},
			{
				-0.4,
				0.75,
				0.12,
				-30
			},
			{
				0.3,
				0.7,
				0.13,
				40
			},
			{
				0.85,
				0.5,
				0.11,
				15
			},
			{
				-0.7,
				0.35,
				0.12,
				-10
			},
			{
				0.05,
				0.3,
				0.11,
				60
			},
			{
				0.55,
				0.05,
				0.1,
				-45
			},
			{
				-0.3,
				-0.1,
				0.1,
				20
			},
			{
				0.2,
				-0.35,
				0.09,
				-20
			}
		} do
			if index_7 % 3 == 0 then
				v_36 = Petals:Lerp(Color3.new(), 0.2)
			else
				v_36 = Petals
			end

			if Flakes.Flakes then
				value_12 = SnowflakePicture.card(entryData[3] * 3.4, v_36, index_7 % SnowflakePicture.VARIANTS + 1)
			else
				value_12 = nil
			end

			if value_12 then
				v_34 = CFrame.new(entryData[1], entryData[2], -0.1)
				value_12.CFrame = v_34 * CFrame.Angles(0, 0, (math.rad(entryData[4]))) * CFrame.Angles(-(math.pi / 2), 0, 0)
				value_12.Parent = param_14
			else
				local vector3_10 = Vector3.new(entryData[3], entryData[3], 0.02)
				local v_37 = CFrame.new(entryData[1], entryData[2], -0.1)
				value_13 = math.rad(entryData[4])
				v_35 = v_37 * CFrame.Angles(value_13, 0, (math.rad(entryData[4])))
				v_37 = Instance.new("Part")
				v_37.Size = vector3_10
				v_37.CFrame = v_35
				v_37.Color = v_36
				v_37.Material = Enum.Material.SmoothPlastic
				v_37.Anchored = true
				v_37.CanCollide = false
				v_37.TopSurface = Enum.SurfaceType.Smooth
				v_37.BottomSurface = Enum.SurfaceType.Smooth
				v_37.Parent = param_14
			end
		end

		camera_5.FieldOfView = 40
		camera_5.CFrame = CFrame.lookAt(Vector3.new(0, 0.55, -4.6), Vector3.new(0, 0.55, 0))
		return
	else
		v_34 = Flakes.Trail or SwordConfig.Blood.Color

		if Flakes.Trail == nil then
			camera_5.FieldOfView = 40
			camera_5.CFrame = CFrame.lookAt(Vector3.new(0, 0.6, -4.6), Vector3.new(0, 0.6, 0))
		else
			for index_8 = 0, 16 do
				local value_14 = index_8 / 16
				value_13 = value_14 * 136 + -68
				part_17 = math.rad(value_13)
				value_13 = math.pi * value_14
				v_35 = math.sin(value_13) * 0.24 + 0.05
				local vector3_11 = Vector3.new(0.32, v_35, 0.04)
				local v_38 = CFrame.new(0, -0.5, 0) * CFrame.Angles(0, 0, part_17) * CFrame.new(0, 1.45, 0)
				part_18 = Instance.new("Part")
				part_18.Size = vector3_11
				part_18.CFrame = v_38
				part_18.Color = v_34
				part_18.Material = Enum.Material.Neon
				part_18.Anchored = true
				part_18.CanCollide = false
				part_18.TopSurface = Enum.SurfaceType.Smooth
				part_18.BottomSurface = Enum.SurfaceType.Smooth
				part_18.Parent = param_14
				local value_15 = math.pi * value_14
				part_18.Transparency = (1 - math.sin(value_15)) * 0.5 + 0.1
			end

			for index_9, entry_3 in {
				{
					-0.6,
					0.55,
					0.11,
					20
				},
				{
					-0.15,
					0.25,
					0.09,
					-35
				},
				{
					0.35,
					0.4,
					0.1,
					50
				},
				{
					0.75,
					0.05,
					0.08,
					10
				},
				{
					0.1,
					-0.15,
					0.07,
					-15
				}
			} do
				local vector3_12 = Vector3.new(entry_3[3], entry_3[3], 0.02)
				local cFrame_7 = CFrame.new(entry_3[1], entry_3[2], -0.1)
				value_13 = cFrame_7 * CFrame.Angles(0, 0, (math.rad(entry_3[4])))
				v_35 = v_34:Lerp(Color3.new(1, 1, 1), 0.25)
				local part_19 = Instance.new("Part")
				part_19.Size = vector3_12
				part_19.CFrame = value_13
				part_19.Color = v_35
				part_19.Material = Enum.Material.Neon
				part_19.Anchored = true
				part_19.CanCollide = false
				part_19.TopSurface = Enum.SurfaceType.Smooth
				part_19.BottomSurface = Enum.SurfaceType.Smooth
				part_19.Parent = param_14
			end

			camera_5.FieldOfView = 40
			camera_5.CFrame = CFrame.lookAt(Vector3.new(0, 0.55, -4.6), Vector3.new(0, 0.55, 0))
		end
	end
end

local function padlock(param_15: userdata) --[[ Line: 486 ]]
	local Lock = Instance.new("Frame")
	Lock.Name = "Lock"
	Lock.BackgroundTransparency = 1
	Lock.AnchorPoint = Vector2.new(1, 0)
	Lock.Position = UDim2.new(1, -5, 0, 5)
	Lock.Size = UDim2.fromOffset(14, 17)
	Lock.ZIndex = 5
	Lock.Visible = false
	local frame = Instance.new("Frame")
	frame.BackgroundTransparency = 1
	frame.Position = UDim2.fromOffset(3, 0)
	frame.Size = UDim2.fromOffset(8, 10)
	frame.ZIndex = 5
	local uiStyle = Instance.new("UIStroke")
	uiStyle.Color = Color3.fromRGB(230, 226, 218)
	uiStyle.Thickness = 2
	uiStyle.Parent = frame
	uiStyle = Instance.new("UICorner")
	uiStyle.CornerRadius = UDim.new(0.5, 0)
	uiStyle.Parent = frame
	frame.Parent = Lock
	frame = Instance.new("Frame")
	frame.BackgroundColor3 = Color3.fromRGB(230, 226, 218)
	frame.BorderSizePixel = 0
	frame.Position = UDim2.fromOffset(0, 7)
	frame.Size = UDim2.fromOffset(14, 10)
	frame.ZIndex = 6
	uiStyle = Instance.new("UICorner")
	uiStyle.CornerRadius = UDim.new(0, 2)
	uiStyle.Parent = frame
	uiStyle = Instance.new("UIStroke")
	uiStyle.Color = Color3.fromRGB(20, 18, 16)
	uiStyle.Thickness = 1
	uiStyle.Parent = frame
	frame.Parent = Lock
	Lock.Parent = param_15
	return Lock
end

local function new(self, param_16: userdata, size_3: CFrame, param_17: CFrame?, param_18) --[[ Line: 526 ]]
	--[[
	Upvalues:
		[1] = colourOfTable
		[2] = color_3
		[3] = color_4
		[4] = entry
		[5] = lookKeyOf
		[6] = ReplicatedStorage
		[7] = BodyLooks
		[8] = value
		[9] = drawBlood
		[10] = drawEffect
		[11] = drawItem
		[12] = config
		[13] = framingFor
		[14] = mannequin_2
		[15] = Dress
		[16] = lookFor_2
		[17] = padlock
		[18] = color_5
	--]]
	local Icon = Instance.new("Frame")
	Icon.Name = "Icon"
	Icon.BackgroundTransparency = 1
	Icon.Size = size_3
	Icon.Position = param_17 or UDim2.new()
	local flag_2 = colourOfTable.colourOf(self)
	local View = Instance.new("ViewportFrame")
	View.Name = "View"
	View.BackgroundTransparency = flag_2 and 0 or 1
	local color_13

	if flag_2 then
		color_13 = flag_2:Lerp(Color3.new(0, 0, 0), 0.37)
	else
		color_13 = Color3.new(0, 0, 0)
	end

	View.BackgroundColor3 = color_13
	View.BorderSizePixel = 0
	View.Size = UDim2.fromScale(1, 1)
	View.Ambient = color_3
	View.LightColor = color_4
	View.LightDirection = Vector3.new(-0.6, -0.8, 0.5)
	View.Parent = Icon
	local WorldModel = Instance.new("WorldModel")
	WorldModel.Parent = View
	local camera_6 = Instance.new("Camera")
	camera_6.Parent = View
	View.CurrentCamera = camera_6
	local flag_3 = nil

	if self.Kind == "DrawStyle" and entry[self.Key] then
		local capturedVar_u_39 = lookKeyOf(self)
		camera_6.FieldOfView = 40
		task.spawn(function() --[[ Line: 329 ]]
			--[[
			Upvalues:
				[1] = ReplicatedStorage
				[2] = capturedVar_u_39
				[3] = BodyLooks
				[4] = WorldModel
				[5] = value
				[6] = camera_6
			--]]
			local v_40 = ReplicatedStorage:WaitForChild("KatanaLooks", 30)

			if v_40 then
				v_40 = v_40:WaitForChild(capturedVar_u_39, 30)
			end

			if v_40 then
				BodyLooks.whole(v_40, 30)
			end

			local v_41

			if v_40 then
				v_41 = v_40:WaitForChild("Katana", 5)
			else
				v_41 = v_40
			end

			if v_40 then
				v_40 = v_40:WaitForChild("Saya", 5)
			end

			if v_41 ~= nil and (v_40 ~= nil and WorldModel.Parent ~= nil) then
				local Sheathed_2 = Instance.new("Model")
				Sheathed_2.Name = "Sheathed"

				for index_10, Transparency_3 in v_40:GetChildren() do
					if not Transparency_3:IsA("BasePart") or Transparency_3.Transparency >= 1 then
						continue
					end

					local v_44 = Transparency_3:Clone()
					v_44.CFrame = value * Transparency_3.CFrame
					v_44.Parent = Sheathed_2
				end

				for index_11, Transparency_4 in v_41:GetChildren() do
					if not Transparency_4:IsA("BasePart") or Transparency_4.Transparency >= 1 then
						continue
					end

					local v_44 = Transparency_4.Name

					if v_44:sub(1, 5) ~= "Blade" and v_44 ~= "Kissaki" and v_44 ~= "Hamon" then
						Transparency_4:Clone().Parent = Sheathed_2
					end
				end

				Sheathed_2.WorldPivot = CFrame.identity
				Sheathed_2.Parent = WorldModel
				local v_44
				v_44, v_41 = Sheathed_2:GetBoundingBox()
				local value_16 = v_41.Y / 0.8735285622388856
				camera_6.CFrame = CFrame.lookAt(v_44.Position - Vector3.new(0, 0, 1) * value_16, v_44.Position, (Vector3.new(1, 1, 0)).Unit)
			end
		end)
	elseif self.Kind == "Sword" or self.Kind == "DrawStyle" then
		local flag_4

		if self.Kind == "DrawStyle" then
			flag_4 = self.Swords == 2
		else
			flag_4 = false
		end

		local capturedVar_u_45 = lookKeyOf(self)
		camera_6.FieldOfView = 40
		task.spawn(function() --[[ Line: 276 ]]
			--[[
			Upvalues:
				[1] = ReplicatedStorage
				[2] = capturedVar_u_45
				[3] = BodyLooks
				[4] = WorldModel
				[5] = camera_6
				[6] = flag_4
			--]]
			local v_46 = ReplicatedStorage:WaitForChild("KatanaLooks", 30)

			if v_46 then
				v_46 = v_46:WaitForChild(capturedVar_u_45, 30)
			end

			if v_46 then
				BodyLooks.whole(v_46, 30)
			end

			if v_46 then
				v_46 = v_46:WaitForChild("Katana", 5)
			end

			if v_46 ~= nil and WorldModel.Parent ~= nil then
				local clonedKatanaLooks_2 = v_46:Clone()
				local RightVector_2
				RightVector_2, v_46 = clonedKatanaLooks_2:GetBoundingBox()
				local entry_4 = { RightVector_2.RightVector, RightVector_2.UpVector, RightVector_2.LookVector }
				local entry_5 = { v_46.X, v_46.Y, v_46.Z }
				v_46 = 1
				local amount_3 = 1
				local v_47 = entry_5[2] > entry_5[v_46] and 2 or v_46
				local amount_4 = entry_5[2] < entry_5[amount_3] and 2 or amount_3
				local KatanaLooks_2 = entry_5[3] > entry_5[v_47] and 3 or v_47
				v_47 = entry_5[3] < entry_5[amount_4] and 3 or amount_4
				local value_17 = 6 - KatanaLooks_2 - v_47
				local value_18 = entry_5[KatanaLooks_2] / 0.8735285622388856
				camera_6.CFrame = CFrame.lookAt(RightVector_2.Position + entry_4[v_47] * value_18, RightVector_2.Position, (entry_4[KatanaLooks_2] + entry_4[value_17]).Unit)

				if flag_4 then
					local clonedClonedKatanaLooks_2 = clonedKatanaLooks_2:Clone()
					local cFrame_8 = CFrame.new(RightVector_2.Position)
					clonedKatanaLooks_2:PivotTo(cFrame_8 * CFrame.fromAxisAngle(entry_4[v_47], 0.4886921905584123) * cFrame_8:Inverse() * clonedKatanaLooks_2:GetPivot())
					clonedClonedKatanaLooks_2:PivotTo(cFrame_8 * CFrame.fromAxisAngle(entry_4[v_47], -0.4886921905584123) * cFrame_8:Inverse() * clonedClonedKatanaLooks_2:GetPivot())
					clonedClonedKatanaLooks_2.Parent = WorldModel
				end

				clonedKatanaLooks_2.Parent = WorldModel
			end
		end)
	elseif self.Kind == "Blood" then
		drawBlood(WorldModel, camera_6, self)
	elseif self.Kind == "Effect" then
		drawEffect(WorldModel, camera_6, self)
	elseif self.Kind == "Item" then
		drawItem(WorldModel, camera_6, self)
	else
		local entry_6 = config[framingFor(self)]
		camera_6.CFrame = CFrame.lookAt(entry_6[1], entry_6[2])
		camera_6.FieldOfView = entry_6[3]
		flag_3 = mannequin_2()

		if self.Kind == "Face" then
			local face_2 = Instance.new("Decal")
			face_2.Name = "face"
			face_2.Face = Enum.NormalId.Front
			face_2.Parent = flag_3:FindFirstChild("Head")
		end

		Dress.dress(flag_3, (lookFor_2(self, param_18)))
		flag_3.Parent = WorldModel
	end

	local capturedVar_u_48 = padlock(Icon)
	Icon.Parent = param_16
	return {
		["Event"] = nil,
		["Short"] = nil,
		["Outfit"] = nil,
		["Slot"] = nil,
		["Frame"] = Icon,
		["setLocked"] = function(flag_5: boolean) --[[ Line: 580 ]]
			--[[
			Upvalues:
				[1] = View
				[2] = color_5
				[3] = capturedVar_u_48
			--]]
			local View_2 = View
			local color_14

			if flag_5 then
				color_14 = color_5
			else
				color_14 = Color3.new(1, 1, 1)
			end

			View_2.ImageColor3 = color_14
			capturedVar_u_48.Visible = flag_5
		end,
		["setColours"] = function(param_19) --[[ Line: 584 ]]
			--[[
			Upvalues:
				[1] = flag_3
				[2] = Dress
				[3] = lookFor_2
				[4] = self
			--]]
			if flag_3 then
				Dress.dress(flag_3, (lookFor_2(self, param_19)))
			end
		end,
		["setFade"] = function(param_20: number) --[[ Line: 589 ]]
			--[[
			Upvalues:
				[1] = View
				[2] = flag_2
			--]]
			View.ImageTransparency = param_20

			if flag_2 then
				View.BackgroundTransparency = param_20
			end
		end
	}
end
colourOfTable.new = new

local function mannequin(self_2, param_21) --[[ Line: 601 ]]
	--[[
	Upvalues:
		[1] = mannequin_2
		[2] = Dress
		[3] = lookFor_2
	--]]
	local v_49 = mannequin_2()

	if self_2.Kind == "Face" then
		local face = Instance.new("Decal")
		face.Name = "face"
		face.Face = Enum.NormalId.Front
		face.Parent = v_49:FindFirstChild("Head")
	end

	Dress.dress(v_49, (lookFor_2(self_2, param_21)))
	return v_49
end
colourOfTable.mannequin = mannequin

local function lookFor(self_3, param_22) --[[ Line: 614 ]]
	--[[
	Upvalues:
		[1] = lookFor_2
	--]]
	return lookFor_2(self_3, param_22)
end
colourOfTable.lookFor = lookFor

local function framing(self_4) --[[ Line: 618 ]]
	--[[
	Upvalues:
		[1] = config
		[2] = framingFor
	--]]
	local entry_7 = config[framingFor(self_4)]
	return entry_7[1], entry_7[2], entry_7[3]
end
colourOfTable.framing = framing

local function tile(self_5, X: userdata, param_23) --[[ Line: 631 ]]
	--[[
	Upvalues:
		[1] = ForgeStyle
		[2] = colourOfTable
		[3] = Language
		[4] = ScreenScale
	--]]
	local button = Instance.new("TextButton")
	button.AutoButtonColor = false
	button.Text = ""
	button.BackgroundColor3 = ForgeStyle.PANEL
	button.BackgroundTransparency = 0.2
	button.BorderSizePixel = 0
	button.Size = UDim2.fromOffset(X.X, X.Y)
	local uiStyle_2 = Instance.new("UIStroke")
	uiStyle_2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	uiStyle_2.Color = ForgeStyle.DIM
	uiStyle_2.Thickness = 1
	uiStyle_2.Parent = button
	local uiStyle_3 = Instance.new("UIStroke")
	uiStyle_3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	uiStyle_3.Color = ForgeStyle.TEXT
	uiStyle_3.Thickness = 2
	uiStyle_3.Enabled = false
	uiStyle_3.Parent = button
	local colourOfTable_2 = colourOfTable.new(self_5, button, UDim2.fromOffset(X.X, X.Y - 18), nil, param_23)

	local function text_2(text: string, param_24: number, param_25: number, param_26: number, param_27: number, param_28: number) --[[ Line: 651 ]]
		--[[
		Upvalues:
			[1] = ForgeStyle
			[2] = button
		--]]
		local label = Instance.new("TextLabel")
		label.BackgroundTransparency = 1
		label.Position = UDim2.fromOffset(param_25, param_26)
		label.Size = UDim2.fromOffset(param_27, param_28)
		label.FontFace = ForgeStyle.LABEL
		label.TextSize = param_24
		label.TextColor3 = ForgeStyle.TEXT
		label.TextXAlignment = Enum.TextXAlignment.Left
		label.Text = text
		label.Parent = button
		return label
	end

	local ItemName = text_2("", 12, 0, X.Y - 19, X.X, 18)
	ItemName.Name = "ItemName"
	Language.bind(ItemName, self_5.Name)
	ItemName.TextXAlignment = Enum.TextXAlignment.Center
	ItemName.TextWrapped = true
	ItemName.TextScaled = true
	local UITextSizeConstraint = Instance.new("UITextSizeConstraint")
	UITextSizeConstraint.Parent = ItemName

	local function cap() --[[ Line: 677 ]]
		--[[
		Upvalues:
			[1] = ItemName
			[2] = ScreenScale
			[3] = UITextSizeConstraint
		--]]
		local Offset = ItemName.Size.X.Offset
		local value_19 = Offset <= 0 and 0 or ItemName.AbsoluteSize.X / Offset

		if value_19 <= 0 then
			value_19 = ScreenScale.get()
		end

		local flag_6 = 11.25 * value_19
		local v_50 = math.round(flag_6)
		flag_6 = math.max(1, v_50)

		if UITextSizeConstraint.MaxTextSize ~= flag_6 then
			UITextSizeConstraint.MaxTextSize = flag_6
		end
	end

	local Offset_2 = ItemName.Size.X.Offset
	local value_20 = Offset_2 <= 0 and 0 or ItemName.AbsoluteSize.X / Offset_2

	if value_20 <= 0 then
		value_20 = ScreenScale.get()
	end

	local v_51 = 11.25 * value_20
	local v_52 = math.round(v_51)
	local flag_7 = math.max(1, v_52)

	if UITextSizeConstraint.MaxTextSize ~= flag_7 then
		UITextSizeConstraint.MaxTextSize = flag_7
	end

	ItemName:GetPropertyChangedSignal("AbsoluteSize"):Connect(cap)
	local Word = text_2("", 11, 5, 4, X.X - 26, 14)
	Word.Name = "Word"
	Word.TextStrokeTransparency = 0.3
	local flag_8 = colourOfTable.colourOf(self_5)
	Word.TextColor3 = flag_8 or ForgeStyle.TEXT

	if flag_8 then
		Word.TextStrokeTransparency = 1
		local Outline = Instance.new("UIStroke")
		Outline.Name = "Outline"
		Outline.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
		Outline.Color = flag_8:Lerp(Color3.new(1, 1, 1), 0.5)
		Outline.Thickness = 1
		Outline.Parent = Word
	end

	Word.ZIndex = 6
	return {
		["framingFor"] = nil,
		["block"] = nil,
		["MeshType"] = nil,
		["Accessory"] = nil,
		["LocalPlayer"] = nil,
		["Button"] = button,
		["Icon"] = colourOfTable_2,
		["Name"] = ItemName,
		["Word"] = Word,
		["Chosen"] = uiStyle_3
	}
end
colourOfTable.tile = tile

return colourOfTable
