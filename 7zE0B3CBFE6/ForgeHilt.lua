-- [[ game.StarterPlayer.StarterPlayerScripts.Client.ForgeHilt ]]
-- Decompiled with x2125.xyz
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Body = require(Shared.Body)
local SwordConfig = require(Shared.SwordConfig)
local Blood = require(script.Parent.Blood)
local color = Color3.fromRGB(222, 210, 182)
local color_2 = Color3.fromRGB(196, 202, 210)
local collection = {
	"Habaki",
	"Seppa2",
	"Tsuba",
	"Seppa1"
}
local capturedVar_u_1 = {
	"Pommel",
	"Tsuka",
	"Fuchi",
	"Tsuba",
	"Seppa1",
	"Seppa2",
	"Habaki"
}
local collectionTable = { "Kabuto", "Sarute" }
local state_table = {
	["Instance"] = true,
	["Part"] = true,
	["Core"] = true,
	["Size"] = true,
	["X"] = true,
	["Y"] = true
}
local v_2 = {}
local amount = 0
local PommelTable = {}
local collectionState = {}

local function partOf(param: userdata, param_2: string) --[[ Line: 76 ]]
	local flag = param:FindFirstChild(param_2)

	if flag and flag:IsA("BasePart") then
		return flag
	else
		return nil
	end
end

local function cordPieces(param_3: userdata) --[[ Line: 82 ]]
	--[[
	Upvalues:
		[1] = state_table
	--]]
	local v_3 = {}

	for index, Name in param_3:GetChildren() do
		if not (state_table[Name.Name] and Name:IsA("BasePart")) then
			continue
		end

		table.insert(v_3, Name)
	end

	return v_3
end

local function hideKeep(Transparency: userdata, flag_2: boolean) --[[ Line: 94 ]]
	local ForgeKept = Transparency:GetAttribute("ForgeKept")

	if flag_2 then
		if type(ForgeKept) == "number" then
			Transparency.Transparency = ForgeKept
			Transparency:SetAttribute("ForgeKept", nil)
			return
		end
	else
		if ForgeKept == nil then
			Transparency:SetAttribute("ForgeKept", Transparency.Transparency)
		end

		Transparency.Transparency = 1
	end
end

local function showCord(param_4: userdata, flag_3: boolean) --[[ Line: 110 ]]
	--[[
	Upvalues:
		[1] = cordPieces
	--]]
	for index_2, Transparency_2 in cordPieces(param_4) do
		local ForgeKept_2 = Transparency_2:GetAttribute("ForgeKept")

		if flag_3 then
			if type(ForgeKept_2) == "number" then
				Transparency_2.Transparency = ForgeKept_2
				Transparency_2:SetAttribute("ForgeKept", nil)
			end
		else
			if ForgeKept_2 == nil then
				Transparency_2:SetAttribute("ForgeKept", Transparency_2.Transparency)
			end

			Transparency_2.Transparency = 1
		end

		for index_3, Transparency_3 in Transparency_2:GetChildren() do
			if not Transparency_3:IsA("Decal") then
				continue
			end

			ForgeKept_2 = Transparency_3:GetAttribute("ForgeKept")

			if flag_3 then
				if type(ForgeKept_2) == "number" then
					Transparency_3.Transparency = ForgeKept_2
					Transparency_3:SetAttribute("ForgeKept", nil)
				end
			else
				if ForgeKept_2 == nil then
					Transparency_3:SetAttribute("ForgeKept", Transparency_3.Transparency)
				end

				Transparency_3.Transparency = 1
			end
		end
	end
end

local function showTassel(param_5: userdata, param_6: boolean) --[[ Line: 123 ]]
	for index_4, Name_2 in param_5:GetChildren() do
		if Name_2.Name ~= "Tassel" or not Name_2:IsA("BasePart") then
			continue
		end

		Name_2.Transparency = param_6 and 0 or 1
	end
end

local function plain(param_7: userdata) --[[ Line: 131 ]]
	param_7.Anchored = true
	param_7.CanCollide = false
	param_7.CanQuery = false
	param_7.CanTouch = false
	param_7.CastShadow = false
end

local function coreFor(gui: userdata) --[[ Line: 141 ]]
	--[[
	Upvalues:
		[1] = color
		[2] = Blood
	--]]
	local Core = Instance.new("Part")
	Core.Name = "Core"
	local v_4 = gui.Size.Y * 0.92
	local v_5 = gui.Size.Z * 0.9
	Core.Size = Vector3.new(gui.Size.X, v_4, v_5)
	Core.CFrame = gui.CFrame
	Core.Color = color
	Core.Material = Enum.Material.SmoothPlastic
	local SpecialMesh = Instance.new("SpecialMesh")
	SpecialMesh.MeshType = Enum.MeshType.Cylinder
	SpecialMesh.Parent = Core
	Core.Anchored = true
	Core.CanCollide = false
	Core.CanQuery = false
	Core.CanTouch = false
	Core.CastShadow = false
	Core.Parent = Blood.folder()
	return Core
end

local function bandsFor(gui_2: userdata, color_3: CFrame) --[[ Line: 158 ]]
	--[[
	Upvalues:
		[1] = Blood
	--]]
	local v_6 = {}
	local value = gui_2.Size.X / 7

	for index_5 = 1, 7 do
		local CordBand = Instance.new("Part")
		CordBand.Name = "CordBand"
		local v_7 = value + 0.004
		local v_8 = gui_2.Size.Y + 0.012
		local v_9 = gui_2.Size.Z + 0.012
		CordBand.Size = Vector3.new(v_7, v_8, v_9)
		CordBand.CFrame = gui_2.CFrame * CFrame.new(-gui_2.Size.X / 2 + (index_5 - 0.5) * value, 0, 0)
		CordBand.Color = color_3
		CordBand.Material = Enum.Material.SmoothPlastic
		local SpecialMesh_2 = Instance.new("SpecialMesh")
		SpecialMesh_2.MeshType = Enum.MeshType.Cylinder
		SpecialMesh_2.Parent = CordBand
		CordBand.Anchored = true
		CordBand.CanCollide = false
		CordBand.CanQuery = false
		CordBand.CanTouch = false
		CordBand.CastShadow = false
		CordBand.Parent = Blood.folder()
		table.insert(v_6, CordBand)
	end

	return v_6
end

local function loose(param_8: userdata) --[[ Line: 180 ]]
	--[[
	Upvalues:
		[1] = Blood
	--]]
	local clonedParam = param_8:Clone()

	for index_6, entry in clonedParam:GetChildren() do
		if entry:IsA("DataModelMesh") then
			continue
		end

		entry:Destroy()
	end

	clonedParam.Anchored = true
	clonedParam.CanCollide = false
	clonedParam.CanQuery = false
	clonedParam.CanTouch = false
	clonedParam.CastShadow = false
	clonedParam.Transparency = 0
	clonedParam.LocalTransparencyModifier = 0
	clonedParam.Parent = Blood.folder()
	return clonedParam
end

local function spotOn(value_2: userdata, flag_4: string, X: vector) --[[ Line: 196 ]]
	local value_3 = CFrame.Angles(0, 0, (math.pi / 2))

	if flag_4 == "Pommel" then
		return value_2 * CFrame.new(-0.75, X.X / 2, 0.22) * value_3
	elseif flag_4 == "Fuchi" then
		return value_2 * CFrame.new(-0.75, X.X / 2, -0.12) * value_3
	elseif flag_4 == "Core" then
		return value_2 * CFrame.new(-0.06, X.Z / 2, -0.26) * CFrame.Angles((math.pi / 2), 0, 0)
	elseif flag_4 == "Tsuba" then
		return value_2 * CFrame.new(0.5, X.X / 2, 0.18) * value_3
	elseif flag_4 == "Seppa1" then
		return value_2 * CFrame.new(0.5, X.X / 2 + 0.06, 0.18) * value_3
	elseif flag_4 == "Seppa2" then
		return value_2 * CFrame.new(0.5, X.X / 2 + 0.075, 0.18) * value_3
	else
		return value_2 * CFrame.new(0.62, X.Z / 2, -0.25) * CFrame.Angles((math.pi / 2), 0, 0)
	end
end

local function glide(collection_2, value_4: number, value_5: number?) --[[ Line: 217 ]]
	--[[
	Upvalues:
		[1] = amount
		[2] = RunService
	--]]
	local entryTable = {}

	for index_7, collection_3 in collection_2 do
		entryTable[index_7] = collection_3.Part.CFrame
	end

	local value_6 = os.clock()

	while amount == amount do
		local value_7 = (os.clock() - value_6) / value_4
		local value_8 = math.clamp(value_7, 0, 1)
		value_7 = value_8 * value_8 * (3 - value_8 * 2)
		local value_9 = math.pi * value_8
		local value_10 = Vector3.new(0, 1, 0) * ((value_5 or 0) * math.sin(value_9))

		for index_8, collection_4 in collection_2 do
			if not collection_4.Part.Parent then
				continue
			end

			collection_4.Part.CFrame = entryTable[index_8]:Lerp(collection_4.Goal, value_7) + value_10
		end

		if value_8 >= 1 then
			return true
		end

		RunService.RenderStepped:Wait()
	end

	return false
end

local function pause(param_9: number) --[[ Line: 243 ]]
	--[[
	Upvalues:
		[1] = amount
	--]]
	task.wait(param_9)
	return amount == amount
end

local function clearPeeling() --[[ Line: 249 ]]
	--[[
	Upvalues:
		[1] = collectionState
	--]]
	for index_9, collection_5 in collectionState do
		collection_5:Destroy()
	end

	table.clear(collectionState)
end

local function prepare(self: userdata) --[[ Line: 259 ]]
	--[[
	Upvalues:
		[1] = Body
		[2] = SwordConfig
		[3] = color_2
	--]]
	local v_10 = self:FindFirstChild("Handle")

	if not (v_10 and v_10:IsA("BasePart")) then
		v_10 = nil
	end

	if v_10 == nil then
		return nil
	end

	local Blade1 = v_10.CFrame * Body.HANDLE_OFFSET:Inverse()
	v_10 = Instance.new("Part")
	v_10.Name = "Nakago"
	v_10.Size = Vector3.new(0.09, 1, 0.045)
	v_10.CFrame = Blade1 * CFrame.new(-0.035, SwordConfig.Blade.GuardOffset + 0.01 - 0.5, 0)
	Blade1 = self:FindFirstChild("Blade1")

	if not (Blade1 and Blade1:IsA("BasePart")) then
		Blade1 = nil
	end

	local v_11

	if Blade1 then
		v_11 = Blade1.Color
	else
		v_11 = color_2
	end

	v_10.Color = v_11

	if Blade1 then
		v_11 = Blade1.Material
	else
		v_11 = Enum.Material.Metal
	end

	v_10.Material = v_11
	v_10.Reflectance = not Blade1 and 0 or Blade1.Reflectance
	v_10.Anchored = true
	v_10.CanCollide = false
	v_10.CanQuery = false
	v_10.CanTouch = false
	v_10.CastShadow = false
	v_10.Parent = self
	return v_10
end
v_2.prepare = prepare

local function bare(self_2: userdata) --[[ Line: 282 ]]
	--[[
	Upvalues:
		[1] = capturedVar_u_1
		[2] = collectionTable
		[3] = showCord
		[4] = showTassel
	--]]
	for index_10, collection_6 in { capturedVar_u_1, collectionTable } do
		for index_11, collection_7 in collection_6 do
			local Transparency_4 = self_2:FindFirstChild(collection_7)

			if not (Transparency_4 and Transparency_4:IsA("BasePart")) then
				Transparency_4 = nil
			end

			if not Transparency_4 then
				continue
			end

			if Transparency_4:GetAttribute("ForgeKept") == nil then
				Transparency_4:SetAttribute("ForgeKept", Transparency_4.Transparency)
			end

			Transparency_4.Transparency = 1
		end
	end

	showCord(self_2, false)
	showTassel(self_2, false)
end
v_2.bare = bare

local function takeApart(self_3: userdata, value_11: userdata) --[[ Line: 297 ]]
	--[[
	Upvalues:
		[1] = amount
		[2] = loose
		[3] = PommelTable
		[4] = collectionTable
		[5] = showTassel
		[6] = glide
		[7] = collectionState
		[8] = bandsFor
		[9] = coreFor
		[10] = showCord
		[11] = RunService
		[12] = spotOn
		[13] = collection
	--]]
	local Handle = self_3:FindFirstChild("Handle")

	if not (Handle and Handle:IsA("BasePart")) then
		Handle = nil
	end

	if Handle == nil then
		return true
	end

	local amount_2 = amount
	local value_12 = -Handle.CFrame.UpVector

	local function lift(param_10: string) --[[ Line: 304 ]]
		--[[
		Upvalues:
			[1] = self_3
			[2] = loose
			[3] = PommelTable
		--]]
		local Transparency_5 = self_3:FindFirstChild(param_10)

		if not (Transparency_5 and Transparency_5:IsA("BasePart")) then
			Transparency_5 = nil
		end

		if Transparency_5 == nil then
			return nil
		end

		local v_12 = loose(Transparency_5)

		if Transparency_5:GetAttribute("ForgeKept") == nil then
			Transparency_5:SetAttribute("ForgeKept", Transparency_5.Transparency)
		end

		Transparency_5.Transparency = 1
		PommelTable[param_10] = v_12
		return v_12
	end

	local Pommel = self_3:FindFirstChild("Pommel")

	if not (Pommel and Pommel:IsA("BasePart")) then
		Pommel = nil
	end

	local gui_3

	if Pommel == nil then
		gui_3 = nil
	else
		gui_3 = loose(Pommel)

		if Pommel:GetAttribute("ForgeKept") == nil then
			Pommel:SetAttribute("ForgeKept", Pommel.Transparency)
		end

		Pommel.Transparency = 1
		PommelTable.Pommel = gui_3
	end

	local collectionData = {}

	for index_12, collection_8 in collectionTable do
		local Transparency_6 = self_3:FindFirstChild(collection_8)

		if not (Transparency_6 and Transparency_6:IsA("BasePart")) then
			Transparency_6 = nil
		end

		local position

		if Transparency_6 == nil then
			position = nil
		else
			position = loose(Transparency_6)

			if Transparency_6:GetAttribute("ForgeKept") == nil then
				Transparency_6:SetAttribute("ForgeKept", Transparency_6.Transparency)
			end

			Transparency_6.Transparency = 1
			PommelTable[collection_8] = position
		end

		if position and gui_3 then
			local stateTableState = {
				["GetAttribute"] = nil,
				["type"] = nil,
				["Part"] = position,
				["Offset"] = gui_3.CFrame:ToObjectSpace(position.CFrame)
			}
			table.insert(collectionData, stateTableState)
		elseif position then
			position.Transparency = 1
		end
	end

	showTassel(self_3, false)

	if gui_3 then
		local function withRiders(value_13: userdata) --[[ Line: 329 ]]
			--[[
			Upvalues:
				[1] = gui_3
				[2] = collectionData
			--]]
			local v_13 = {
				{
					nil,
					["FindFirstChild"] = nil,
					["Part"] = gui_3,
					["Goal"] = value_13
				}
			}

			for index_13, collection_9 in collectionData do
				local stateTableData = {
					nil,
					["FindFirstChild"] = nil,
					["Part"] = collection_9.Part,
					["Goal"] = value_13 * collection_9.Offset
				}
				table.insert(v_13, stateTableData)
			end

			return v_13
		end

		if not glide(withRiders(gui_3.CFrame + value_12 * 0.4), 0.35) then
			return false
		end

		local size = gui_3.Size
		local value_14 = CFrame.Angles(0, 0, (math.pi / 2))

		if not glide(withRiders(value_11 * CFrame.new(-0.75, size.X / 2, 0.22) * value_14), 0.5, 0.5) then
			return false
		end
	end

	local Tsuka = self_3:FindFirstChild("Tsuka")

	if not (Tsuka and Tsuka:IsA("BasePart")) then
		Tsuka = nil
	end

	for index_14, collection_10 in collectionState do
		collection_10:Destroy()
	end

	table.clear(collectionState)

	if Tsuka then
		for index_15, entry_2 in bandsFor(Tsuka, Tsuka.Color) do
			table.insert(collectionState, entry_2)
		end

		PommelTable.Core = coreFor(Tsuka)

		if Tsuka:GetAttribute("ForgeKept") == nil then
			Tsuka:SetAttribute("ForgeKept", Tsuka.Transparency)
		end

		Tsuka.Transparency = 1
	end

	showCord(self_3, false)
	local random = Random.new()
	local entryState = {}

	for index_16, collection_11 in collectionState do
		local v_14 = random:NextNumber(-1, 1)
		local v_15 = index_16 % 2 == 0 and 1 or -1
		local Unit = Handle.CFrame:VectorToWorldSpace((Vector3.new(v_14, 0, v_15))).Unit
		entryState[index_16] = {
			["folder"] = nil,
			["coreFor"] = nil,
			["CordBand"] = nil,
			["From"] = collection_11.CFrame,
			["Away"] = Unit * 0.9 + value_12 * 0.15,
			["Spin"] = random:NextNumber(-5, 5)
		}
	end

	local value_15 = os.clock()

	while #collectionState > 0 do
		if amount ~= amount_2 then
			return false
		end

		local value_16 = os.clock() - value_15

		for index_17, collection_12 in collectionState do
			local v_16 = (value_16 - (index_17 - 1) * 0.1) / 0.35
			local value_17 = math.clamp(v_16, 0, 1)
			local Away = entryState[index_17]
			local value_18 = Away.From + Away.Away * value_17
			local value_19 = math.pi * value_17
			collection_12.CFrame = (value_18 + Vector3.new(0, 1, 0) * (math.sin(value_19) * 0.35)) * CFrame.Angles(Away.Spin * value_17, 0, Away.Spin * 0.5 * value_17)
			collection_12.Transparency = value_17
		end

		if (#collectionState - 1) * 0.1 + 0.35 <= value_16 then
			break
		end

		RunService.RenderStepped:Wait()
	end

	for index_18, collection_13 in collectionState do
		collection_13:Destroy()
	end

	table.clear(collectionState)
	local Core_2 = PommelTable.Core
	local Fuchi = self_3:FindFirstChild("Fuchi")

	if not (Fuchi and Fuchi:IsA("BasePart")) then
		Fuchi = nil
	end

	local v_17

	if Fuchi == nil then
		v_17 = nil
	else
		v_17 = loose(Fuchi)

		if Fuchi:GetAttribute("ForgeKept") == nil then
			Fuchi:SetAttribute("ForgeKept", Fuchi.Transparency)
		end

		Fuchi.Transparency = 1
		PommelTable.Fuchi = v_17
	end

	local flagTable = {}

	for index_19, position_2 in { Core_2, v_17 } do
		if not position_2 then
			continue
		end

		local stateTableTable = {
			["GetAttribute"] = nil,
			["Goal"] = nil,
			["Part"] = position_2,
			["Goal"] = position_2.CFrame + value_12 * (Handle.Size.Y + 0.2)
		}
		table.insert(flagTable, stateTableTable)
	end

	if glide(flagTable, 0.5) then
		local flagState = {}

		for index_20, size_2 in {
			["CFrame"] = nil,
			["sin"] = nil,
			["Core"] = Core_2,
			["Fuchi"] = v_17
		} do
			if not size_2 then
				continue
			end

			local state_table_2 = {
				["GetAttribute"] = nil,
				["Goal"] = nil,
				["Part"] = size_2,
				["Goal"] = spotOn(value_11, index_20, size_2.Size)
			}
			table.insert(flagState, state_table_2)
		end

		if glide(flagState, 0.5, 0.5) then
			local flagData = {}
			local v_18 = {}

			for index_21, collection_14 in collection do
				local Transparency_7 = self_3:FindFirstChild(collection_14)

				if not (Transparency_7 and Transparency_7:IsA("BasePart")) then
					Transparency_7 = nil
				end

				local gui_4

				if Transparency_7 == nil then
					gui_4 = nil
				else
					gui_4 = loose(Transparency_7)

					if Transparency_7:GetAttribute("ForgeKept") == nil then
						Transparency_7:SetAttribute("ForgeKept", Transparency_7.Transparency)
					end

					Transparency_7.Transparency = 1
					PommelTable[collection_14] = gui_4
				end

				if not gui_4 then
					continue
				end

				local state_table_3 = {
					["GetAttribute"] = nil,
					["Goal"] = nil,
					["Part"] = gui_4,
					["Goal"] = gui_4.CFrame + value_12 * 1.25
				}
				table.insert(flagData, state_table_3)
				local state_table_4 = {
					["GetAttribute"] = nil,
					["Goal"] = nil,
					["Part"] = gui_4,
					["Goal"] = spotOn(value_11, collection_14, gui_4.Size)
				}
				table.insert(v_18, state_table_4)
			end

			if glide(flagData, 0.55) then
				return glide(v_18, 0.5, 0.5)
			else
				return false
			end
		else
			return false
		end
	else
		return false
	end
end
v_2.takeApart = takeApart

local function refit(self_4: userdata, value_20: userdata) --[[ Line: 428 ]]
	--[[
	Upvalues:
		[1] = PommelTable
		[2] = loose
		[3] = spotOn
		[4] = collection
		[5] = collectionTable
	--]]
	local function fresh(param_11: string) --[[ Line: 429 ]]
		--[[
		Upvalues:
			[1] = PommelTable
			[2] = self_4
			[3] = loose
			[4] = spotOn
			[5] = value_20
		--]]
		local size_3 = PommelTable[param_11]

		if size_3 then
			size_3:Destroy()
			PommelTable[param_11] = nil
		end

		size_3 = self_4:FindFirstChild(param_11)

		if not (size_3 and size_3:IsA("BasePart")) then
			size_3 = nil
		end

		if size_3 == nil then
			return nil, nil
		end

		local v_19 = loose(size_3)
		v_19.CFrame = spotOn(value_20, param_11, size_3.Size)
		PommelTable[param_11] = v_19
		return v_19, size_3
	end

	for index_22, collection_15 in collection do
		local flag_5 = PommelTable[collection_15]

		if flag_5 then
			flag_5:Destroy()
			PommelTable[collection_15] = nil
		end

		local size_4 = self_4:FindFirstChild(collection_15)

		if not (size_4 and size_4:IsA("BasePart")) then
			size_4 = nil
		end

		if size_4 == nil then
			continue
		end

		local v_20 = loose(size_4)
		v_20.CFrame = spotOn(value_20, collection_15, size_4.Size)
		PommelTable[collection_15] = v_20
	end

	local Fuchi_2 = PommelTable.Fuchi

	if Fuchi_2 then
		Fuchi_2:Destroy()
		PommelTable.Fuchi = nil
	end

	local Fuchi_3 = self_4:FindFirstChild("Fuchi")

	if not (Fuchi_3 and Fuchi_3:IsA("BasePart")) then
		Fuchi_3 = nil
	end

	if Fuchi_3 ~= nil then
		local v_21 = loose(Fuchi_3)
		local value_21 = CFrame.Angles(0, 0, (math.pi / 2))
		v_21.CFrame = value_20 * CFrame.new(-0.75, Fuchi_3.Size.X / 2, -0.12) * value_21
		PommelTable.Fuchi = v_21
	end

	local Pommel_2 = PommelTable.Pommel

	if Pommel_2 then
		Pommel_2:Destroy()
		PommelTable.Pommel = nil
	end

	local Pommel_3 = self_4:FindFirstChild("Pommel")

	if not (Pommel_3 and Pommel_3:IsA("BasePart")) then
		Pommel_3 = nil
	end

	local position_3

	if Pommel_3 == nil then
		position_3 = nil
		Pommel_3 = nil
	else
		position_3 = loose(Pommel_3)
		local value_22 = CFrame.Angles(0, 0, (math.pi / 2))
		position_3.CFrame = value_20 * CFrame.new(-0.75, Pommel_3.Size.X / 2, 0.22) * value_22
		PommelTable.Pommel = position_3
	end

	for index_23, collection_16 in collectionTable do
		local flag_6 = PommelTable[collection_16]

		if flag_6 then
			flag_6:Destroy()
			PommelTable[collection_16] = nil
		end

		local gui_5 = self_4:FindFirstChild(collection_16)

		if not (gui_5 and gui_5:IsA("BasePart")) then
			gui_5 = nil
		end

		local flag_7

		if gui_5 == nil then
			flag_7 = nil
			gui_5 = nil
		else
			flag_7 = loose(gui_5)
			flag_7.CFrame = spotOn(value_20, collection_16, gui_5.Size)
			PommelTable[collection_16] = flag_7
		end

		if flag_7 and (gui_5 and (position_3 and Pommel_3)) then
			flag_7.CFrame = position_3.CFrame * Pommel_3.CFrame:ToObjectSpace(gui_5.CFrame)
		elseif flag_7 then
			flag_7.Transparency = 1
		end
	end
end
v_2.refit = refit

local function putTogether(self_5: userdata, value_23: userdata) --[[ Line: 462 ]]
	--[[
	Upvalues:
		[1] = amount
		[2] = PommelTable
		[3] = loose
		[4] = spotOn
		[5] = collection
		[6] = glide
		[7] = coreFor
		[8] = showCord
		[9] = collectionState
		[10] = bandsFor
		[11] = RunService
		[12] = collectionTable
		[13] = showTassel
	--]]
	local Handle_2 = self_5:FindFirstChild("Handle")

	if not (Handle_2 and Handle_2:IsA("BasePart")) then
		Handle_2 = nil
	end

	if Handle_2 == nil then
		return true
	end

	local amount_3 = amount
	local value_24 = -Handle_2.CFrame.UpVector

	local function pieceFor(param_12: string) --[[ Line: 469 ]]
		--[[
		Upvalues:
			[1] = self_5
			[2] = PommelTable
			[3] = loose
			[4] = spotOn
			[5] = value_23
		--]]
		local part = self_5:FindFirstChild(param_12)

		if not (part and part:IsA("BasePart")) then
			part = nil
		end

		if part == nil then
			return nil, nil
		end

		local part_2 = PommelTable[param_12]

		if part_2 == nil or part_2.Parent == nil then
			part_2 = loose(part)
			part_2.CFrame = spotOn(value_23, param_12, part.Size)
			PommelTable[param_12] = part_2
		end

		part_2.Color = part.Color
		part_2.Material = part.Material
		part_2.Reflectance = part.Reflectance
		return part_2, part
	end

	local function fitted(param_13: string) --[[ Line: 486 ]]
		--[[
		Upvalues:
			[1] = self_5
			[2] = PommelTable
		--]]
		local flag_8 = self_5:FindFirstChild(param_13)

		if not (flag_8 and flag_8:IsA("BasePart")) then
			flag_8 = nil
		end

		if flag_8 then
			local ForgeKept_3 = flag_8:GetAttribute("ForgeKept")

			if type(ForgeKept_3) == "number" then
				flag_8.Transparency = ForgeKept_3
				flag_8:SetAttribute("ForgeKept", nil)
			end
		end

		flag_8 = PommelTable[param_13]

		if flag_8 then
			flag_8:Destroy()
			PommelTable[param_13] = nil
		end
	end

	local flag_9 = {}
	local flag_10 = {}

	for index_24, collection_17 in collection do
		local flag_11, v_22 = pieceFor(collection_17)

		if not (flag_11 and v_22) then
			continue
		end

		local state_table_5 = {
			["Name"] = nil,
			["table"] = nil,
			["Part"] = flag_11,
			["Goal"] = v_22.CFrame + value_24 * 1.25
		}
		table.insert(flag_9, state_table_5)
		local state_table_6 = {
			["Name"] = nil,
			["table"] = nil,
			["Part"] = flag_11,
			["Goal"] = v_22.CFrame
		}
		table.insert(flag_10, state_table_6)
	end

	if not (glide(flag_9, 0.5, 0.5) and glide(flag_10, 0.5)) then
		return false
	end

	for index_25, collection_18 in collection do
		local flag_12 = self_5:FindFirstChild(collection_18)

		if not (flag_12 and flag_12:IsA("BasePart")) then
			flag_12 = nil
		end

		if flag_12 then
			local ForgeKept_4 = flag_12:GetAttribute("ForgeKept")

			if type(ForgeKept_4) == "number" then
				flag_12.Transparency = ForgeKept_4
				flag_12:SetAttribute("ForgeKept", nil)
			end
		end

		local flag_13 = PommelTable[collection_18]

		if not flag_13 then
			continue
		end

		flag_13:Destroy()
		PommelTable[collection_18] = nil
	end

	local Tsuka_2 = self_5:FindFirstChild("Tsuka")

	if not (Tsuka_2 and Tsuka_2:IsA("BasePart")) then
		Tsuka_2 = nil
	end

	local flag_14 = {}
	local flag_15 = {}

	if Tsuka_2 then
		local Core_3 = PommelTable.Core

		if Core_3 == nil or Core_3.Parent == nil then
			Core_3 = coreFor(Tsuka_2)
			CFrame.Angles(0, 0, (math.pi / 2))
			Core_3.CFrame = value_23 * CFrame.new(-0.06, Core_3.Size.Z / 2, -0.26) * CFrame.Angles((math.pi / 2), 0, 0)
			PommelTable.Core = Core_3
		end

		local state_table_7 = {
			["Name"] = nil,
			["table"] = nil,
			["Part"] = Core_3,
			["Goal"] = Tsuka_2.CFrame + value_24 * (Handle_2.Size.Y + 0.2)
		}
		table.insert(flag_14, state_table_7)
		local state_table_8 = {
			["Name"] = nil,
			["table"] = nil,
			["Part"] = Core_3,
			["Goal"] = Tsuka_2.CFrame
		}
		table.insert(flag_15, state_table_8)
	end

	local flag_16, position_5 = pieceFor("Fuchi")

	if flag_16 and position_5 then
		local state_table_9 = {
			["Name"] = nil,
			["table"] = nil,
			["Part"] = flag_16,
			["Goal"] = position_5.CFrame + value_24 * (Handle_2.Size.Y + 0.2)
		}
		table.insert(flag_14, state_table_9)
		local state_table_10 = {
			["Name"] = nil,
			["table"] = nil,
			["Part"] = flag_16,
			["Goal"] = position_5.CFrame
		}
		table.insert(flag_15, state_table_10)
	end

	if not (glide(flag_14, 0.5, 0.5) and glide(flag_15, 0.45)) then
		return false
	end

	local Fuchi_4 = self_5:FindFirstChild("Fuchi")

	if not (Fuchi_4 and Fuchi_4:IsA("BasePart")) then
		Fuchi_4 = nil
	end

	if Fuchi_4 then
		local ForgeKept_5 = Fuchi_4:GetAttribute("ForgeKept")

		if type(ForgeKept_5) == "number" then
			Fuchi_4.Transparency = ForgeKept_5
			Fuchi_4:SetAttribute("ForgeKept", nil)
		end
	end

	local Fuchi_5 = PommelTable.Fuchi

	if Fuchi_5 then
		Fuchi_5:Destroy()
		PommelTable.Fuchi = nil
	end

	if Tsuka_2 == nil then
		showCord(self_5, true)
	end

	if Tsuka_2 then
		for index_26, collection_19 in collectionState do
			collection_19:Destroy()
		end

		table.clear(collectionState)

		for index_27, entry_3 in bandsFor(Tsuka_2, Tsuka_2.Color) do
			entry_3.Transparency = 1
			table.insert(collectionState, entry_3)
		end

		for index_28 = #collectionState, 1, -1 do
			if amount ~= amount_3 then
				return false
			end

			local v_24 = collectionState[index_28]
			v_24.Transparency = 0.75
			RunService.RenderStepped:Wait()
			v_24.Transparency = 0.5
			RunService.RenderStepped:Wait()
			v_24.Transparency = 0.25
			RunService.RenderStepped:Wait()
			v_24.Transparency = 0
			RunService.RenderStepped:Wait()
			task.wait(0.05)

			if amount == amount then
				continue
			end

			return false
		end

		local ForgeKept_6 = Tsuka_2:GetAttribute("ForgeKept")

		if type(ForgeKept_6) == "number" then
			Tsuka_2.Transparency = ForgeKept_6
			Tsuka_2:SetAttribute("ForgeKept", nil)
		end

		showCord(self_5, true)

		for index_29, collection_20 in collectionState do
			collection_20:Destroy()
		end

		table.clear(collectionState)

		if PommelTable.Core then
			PommelTable.Core:Destroy()
			PommelTable.Core = nil
		end
	end

	task.wait(0.1)

	if amount ~= amount then
		return false
	end

	local position_4, position_6 = pieceFor("Pommel")

	if position_4 and position_6 then
		local flag_17 = {
			{
				["Name"] = nil,
				["table"] = nil,
				["Part"] = position_4,
				["Goal"] = position_6.CFrame + value_24 * 0.4
			}
		}
		local flag_18 = {
			{
				["Name"] = nil,
				["table"] = nil,
				["Part"] = position_4,
				["Goal"] = position_6.CFrame
			}
		}

		for index_30, collection_21 in collectionTable do
			local flag_19, v_26 = pieceFor(collection_21)

			if not (flag_19 and v_26) then
				continue
			end

			flag_19.CFrame = position_4.CFrame * position_6.CFrame:ToObjectSpace(v_26.CFrame)
			local state_table_11 = {
				["Name"] = nil,
				["table"] = nil,
				["Part"] = flag_19,
				["Goal"] = v_26.CFrame + value_24 * 0.4
			}
			table.insert(flag_17, state_table_11)
			local state_table_12 = {
				["Name"] = nil,
				["table"] = nil,
				["Part"] = flag_19,
				["Goal"] = v_26.CFrame
			}
			table.insert(flag_18, state_table_12)
		end

		if not glide(flag_17, 0.5, 0.5) then
			return false
		end

		if not glide(flag_18, 0.3) then
			return false
		end
	end

	local Pommel_4 = self_5:FindFirstChild("Pommel")

	if not (Pommel_4 and Pommel_4:IsA("BasePart")) then
		Pommel_4 = nil
	end

	if Pommel_4 then
		local ForgeKept_7 = Pommel_4:GetAttribute("ForgeKept")

		if type(ForgeKept_7) == "number" then
			Pommel_4.Transparency = ForgeKept_7
			Pommel_4:SetAttribute("ForgeKept", nil)
		end
	end

	local Pommel_5 = PommelTable.Pommel

	if Pommel_5 then
		Pommel_5:Destroy()
		PommelTable.Pommel = nil
	end

	for index_31, collection_22 in collectionTable do
		local flag_20 = self_5:FindFirstChild(collection_22)

		if not (flag_20 and flag_20:IsA("BasePart")) then
			flag_20 = nil
		end

		if flag_20 then
			local ForgeKept_8 = flag_20:GetAttribute("ForgeKept")

			if type(ForgeKept_8) == "number" then
				flag_20.Transparency = ForgeKept_8
				flag_20:SetAttribute("ForgeKept", nil)
			end
		end

		local flag_21 = PommelTable[collection_22]

		if not flag_21 then
			continue
		end

		flag_21:Destroy()
		PommelTable[collection_22] = nil
	end

	showTassel(self_5, true)
	return true
end
v_2.putTogether = putTogether

local function clear() --[[ Line: 603 ]]
	--[[
	Upvalues:
		[1] = amount
		[2] = PommelTable
		[3] = collectionState
	--]]
	amount = amount + 1

	for index_32, Pommel_6 in PommelTable do
		Pommel_6:Destroy()
	end

	table.clear(PommelTable)

	for index_33, collection_23 in collectionState do
		collection_23:Destroy()
	end

	table.clear(collectionState)
end
v_2.clear = clear

return v_2
