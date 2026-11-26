-- [[ game.StarterPlayer.StarterPlayerScripts.Client.Blood ]]
-- Decompiled with x2125.xyz
local CollectionService = game:GetService("CollectionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Body = require(Shared.Body)
local SwordConfig = require(Shared.SwordConfig)
local UIState = require(script.Parent.UIState)
local Blood = SwordConfig.Blood
local Effects = SwordConfig.Effects
local sprayTable = {}
local v_u_1 = nil
local entry = {}
local flag = {}
local collection = {}
local entryTable = {}
local entryState = {}
local raycastParams = RaycastParams.new()
raycastParams.FilterType = Enum.RaycastFilterType.Exclude
local collectionTable = {}
local flag_2 = true
local random = Random.new()

local function folder() --[[ Line: 104 ]]
	--[[
	Upvalues:
		[1] = v_u_1
	--]]
	return v_u_1
end
sprayTable.folder = folder

local function newCubePart() --[[ Line: 108 ]]
	--[[
	Upvalues:
		[1] = flag
	--]]
	local part = table.remove(flag)

	if part then
		return part
	end

	part = Instance.new("Part")
	part.Anchored = true
	part.CanCollide = false
	part.CanQuery = false
	part.CanTouch = false
	part.CastShadow = false
	part.TopSurface = Enum.SurfaceType.Smooth
	part.BottomSurface = Enum.SurfaceType.Smooth
	return part
end

local function releaseCube(part_2) --[[ Line: 124 ]]
	--[[
	Upvalues:
		[1] = flag
	--]]
	part_2.Part.Parent = nil

	if #flag < 300 then
		table.insert(flag, part_2.Part)
	else
		part_2.Part:Destroy()
	end
end

local function floorBelow(Y: vector) --[[ Line: 134 ]]
	--[[
	Upvalues:
		[1] = flag_2
		[2] = v_u_1
		[3] = collectionTable
		[4] = raycastParams
	--]]
	if flag_2 and v_u_1 then
		flag_2 = false
		local positionTable = { v_u_1 }

		for index in collectionTable do
			table.insert(positionTable, index)
		end

		raycastParams.FilterDescendantsInstances = positionTable
	end

	local positionTable = workspace:Raycast(Y, Vector3.new(0, -60, 0), raycastParams)

	if positionTable then
		return positionTable.Position.Y
	else
		return Y.Y - 60
	end
end

local function randomUnit() --[[ Line: 147 ]]
	--[[
	Upvalues:
		[1] = random
	--]]
	local v_2 = random:NextNumber(-1, 1)
	local v_3 = random:NextNumber(-1, 1)
	local vector3 = Vector3.new(v_2, v_3, random:NextNumber(-1, 1))
	return vector3.Magnitude <= 0.01 and Vector3.new(0, 1, 0) or vector3.Unit
end

local function tint(param: CFrame, value: number) --[[ Line: 152 ]]
	local v_4, v_5, value_25 = param:ToHSV()
	local v_7 = value_25 * value
	return Color3.fromHSV(v_4, v_5, (math.clamp(v_7, 0, 1)))
end

local function spray(self: vector, Unit: vector, param_2: number, value_2: number, param_3) --[[ Line: 157 ]]
	--[[
	Upvalues:
		[1] = UIState
		[2] = floorBelow
		[3] = entry
		[4] = Effects
		[5] = flag
		[6] = random
		[7] = Blood
		[8] = v_u_1
	--]]
	local part_3 = param_3 or {}

	if UIState.Settings.Blood or not part_3.IsBlood and (part_3.Color ~= nil or part_3.PoolColor ~= nil) then
		local v_8 = floorBelow(self + Vector3.new(0, 0.5, 0))
		local Unit_2 = Unit.Magnitude <= 0.01 and Vector3.new(0, 1, 0) or Unit.Unit

		for index_2 = 1, param_2 do
			if #entry >= Effects.MaxCubes then
				local part_4 = table.remove(entry, 1)
				part_4.Part.Parent = nil

				if #flag < 300 then
					table.insert(flag, part_4.Part)
				else
					part_4.Part:Destroy()
				end
			end

			local part_4 = random:NextNumber(-1, 1)
			local v_9 = random:NextNumber(-1, 1)
			local random_2 = random
			local vector3_2 = Vector3.new(part_4, v_9, random_2:NextNumber(-1, 1))
			local Unit_3 = vector3_2.Magnitude <= 0.01 and Vector3.new(0, 1, 0) or vector3_2.Unit
			random_2 = (part_3.Size or 0.22) * random:NextNumber(0.7, 1.3)
			part_4 = table.remove(flag)

			if not part_4 then
				local part_5 = Instance.new("Part")
				part_5.Anchored = true
				part_5.CanCollide = false
				part_5.CanQuery = false
				part_5.CanTouch = false
				part_5.CastShadow = false
				part_5.TopSurface = Enum.SurfaceType.Smooth
				part_5.BottomSurface = Enum.SurfaceType.Smooth
			end

			part_4.Size = Vector3.new(1, 1, 1) * random_2
			local color = part_3.Color or Blood.Color
			local value_3 = random:NextNumber(0.8, 1.1)
			local v_10, state_table, v_11 = color:ToHSV()
			local v_12 = v_11 * value_3
			part_4.Color = Color3.fromHSV(v_10, state_table, (math.clamp(v_12, 0, 1)))
			part_4.Material = part_3.Material or Enum.Material.SmoothPlastic
			part_4.Transparency = 0
			part_4.Parent = v_u_1
			state_table = {
				["Smooth"] = nil,
				["CFrame"] = nil,
				["Angles"] = nil,
				["spray"] = nil,
				["BloodColour"] = nil,
				["floorBelow"] = nil,
				["GetAttribute"] = 0,
				["BloodMatte"] = nil,
				["Neon"] = nil,
				["Lerp"] = nil,
				["Instance"] = nil,
				["of"] = nil,
				["Part"] = part_4,
				["Position"] = self + Unit_3 * 0.12,
				["Velocity"] = (Unit_2 * 0.75 + Unit_3 * 0.55 + Vector3.new(0, 0.2, 0)).Unit * value_2 * random:NextNumber(0.4, 1.2),
				["Spin"] = CFrame.Angles(random:NextNumber(0, 6.28), random:NextNumber(0, 6.28), 0),
				["Floor"] = v_8,
				["Size"] = random_2,
				["Life"] = part_3.Life or 4,
				["Gravity"] = part_3.Gravity or 1,
				["Pool"] = part_3.Pool ~= false,
				["PoolColor"] = part_3.PoolColor,
				["PoolMaterial"] = part_3.PoolMaterial
			}
			table.insert(entry, state_table)
		end
	end
end
sprayTable.spray = spray

local function of(self_2: userdata?) --[[ Line: 198 ]]
	local BloodColour

	if self_2 then
		BloodColour = self_2:GetAttribute("BloodColour")
	else
		BloodColour = nil
	end

	if typeof(BloodColour) ~= "Color3" then
		return nil
	end

	local material

	if self_2 and self_2:GetAttribute("BloodMatte") == true then
		material = Enum.Material.SmoothPlastic
	else
		material = Enum.Material.Neon
	end

	return {
		["Enum"] = nil,
		["SurfaceType"] = nil,
		["Anchored"] = nil,
		["Smooth"] = nil,
		["TopSurface"] = true,
		["Color"] = BloodColour,
		["PoolColor"] = BloodColour:Lerp(Color3.new(0, 0, 0), 0.3),
		["Material"] = material,
		["PoolMaterial"] = material
	}
end
sprayTable.of = of

local function sized(param_4, size: number) --[[ Line: 214 ]]
	local v_13 = not param_4 and {} or table.clone(param_4)
	v_13.Size = size
	return v_13
end

local function pour(self_3: userdata, param_5: userdata, value_4: number, param_6: userdata?) --[[ Line: 223 ]]
	--[[
	Upvalues:
		[1] = UIState
		[2] = sprayTable
		[3] = entryTable
	--]]
	if UIState.Settings.Blood then
		local v_14 = sprayTable.of(param_6 or self_3:FindFirstAncestorOfClass("Model"))
		local v_15 = not v_14 and {} or table.clone(v_14)
		v_15.Size = 0.16
		local stateTableState = {
			["CanTouch"] = nil,
			["CastShadow"] = nil,
			["Enum"] = nil,
			["SurfaceType"] = 0,
			["TopSurface"] = nil,
			["Part"] = self_3,
			["Offset"] = param_5,
			["Until"] = os.clock() + value_4,
			["Options"] = v_15
		}
		table.insert(entryTable, stateTableState)
	end
end
sprayTable.pour = pour

local function addPool(X: vector, value_5: number, flag_3: CFrame?, param_7) --[[ Line: 231 ]]
	--[[
	Upvalues:
		[1] = collection
		[2] = Effects
		[3] = Blood
		[4] = random
		[5] = v_u_1
	--]]
	local value_6 = value_5 * 2.2

	for index_3, collection_2 in collection do
		local value_7 = collection_2.Goal * 0.5 + 0.3

		if collection_2.Colour ~= flag_3 then
			continue
		end

		local flag_4 = collection_2.Position.X - X.X

		if math.abs(flag_4) < value_7 then
			flag_4 = collection_2.Position.Z - X.Z

			if math.abs(flag_4) < value_7 and collection_2.Goal < Effects.PoolMaxSize then
				value_7 = collection_2.Goal * collection_2.Goal + value_6 * value_6 * 0.5
				local Pool = math.sqrt(value_7)
				collection_2.Goal = math.min(Effects.PoolMaxSize, Pool)
				collection_2.Born = os.clock()
				return
			end
		end
	end

	if #collection >= Effects.MaxPools then
		table.remove(collection, 1).Part:Destroy()
	end

	local Pool = Instance.new("Part")
	Pool.Name = "Pool"
	Pool.Anchored = true
	Pool.CanCollide = false
	Pool.CanQuery = false
	Pool.CanTouch = false
	Pool.CastShadow = false
	Pool.Material = param_7 or Enum.Material.SmoothPlastic
	local flag_4 = flag_3 or Blood.PoolColor
	local value_7 = random:NextNumber(0.85, 1.1)
	local stateTableData, v_16, value_26 = flag_4:ToHSV()
	local value_8 = value_26 * value_7
	Pool.Color = Color3.fromHSV(stateTableData, v_16, (math.clamp(value_8, 0, 1)))
	Pool.Size = Vector3.new(0.05, 0.04, 0.05)
	value_8 = #collection % 12 * 0.002 + 0.025
	Pool.CFrame = CFrame.new(X + Vector3.new(0, value_8, 0)) * CFrame.Angles(0, random:NextNumber(0, (math.pi / 2)), 0)
	Pool.Parent = v_u_1
	stateTableData = {
		["Raycast"] = nil,
		["new"] = nil,
		["Age"] = 0.05,
		["remove"] = nil,
		["insert"] = nil,
		["Instance"] = nil,
		["Part"] = Pool,
		["Position"] = X,
		["Goal"] = value_6,
		["Born"] = os.clock(),
		["Colour"] = flag_3
	}
	table.insert(collection, stateTableData)
end

local function dripFrom(param_8: userdata, value_9: string, value_10: number, value_11: number, callback: (...any) -> ...any) --[[ Line: 262 ]]
	--[[
	Upvalues:
		[1] = entryState
	--]]
	local entryData = entryState[param_8]

	if entryData == nil then
		local v_18 = {}
		entryState[param_8] = v_18
	end

	local value_12 = (entryData[value_9] or 0) + value_10 * value_11

	while value_12 >= 1 do
		value_12 = value_12 - 1
		callback()
	end

	entryData[value_9] = value_12
end

local function dripFromFighters(param_9: number) --[[ Line: 276 ]]
	--[[
	Upvalues:
		[1] = CollectionService
		[2] = sprayTable
		[3] = Body
		[4] = dripFrom
		[5] = random
	--]]
	local camera = workspace.CurrentCamera
	local flag_5 = workspace:GetServerTimeNow()

	for index_4, entry_2 in CollectionService:GetTagged("Fighter") do
		local humanoid = entry_2:FindFirstChildOfClass("Humanoid")
		local HumanoidRootPart = entry_2:FindFirstChild("HumanoidRootPart")

		if humanoid == nil or (HumanoidRootPart == nil or (humanoid.Health <= 0 or (HumanoidRootPart.Position - camera.CFrame.Position).Magnitude > 150)) then
			continue
		end

		local capturedVar_u_19 = sprayTable.of(entry_2)

		for index_5, entry_3 in Body.LIMBS do
			local position = entry_2:FindFirstChild(Body.PART_NAMES[entry_3])

			if position == nil then
				continue
			end

			local value_13 = entry_2:GetAttribute("Cut_" .. entry_3)
			local flag_6 = entry_2:GetAttribute("StumpBleed_" .. entry_3)

			if type(value_13) == "number" and (type(flag_6) == "number" and flag_5 < flag_6) then
				local value_14 = entry_2:GetAttribute("CutAt_" .. entry_3)
				local flag_7 = entry_2:GetAttribute("CutNormal_" .. entry_3)
				dripFrom(entry_2, entry_3, 16, param_9, function() --[[ Line: 298 ]]
					--[[
					Upvalues:
						[1] = position
						[2] = value_14
						[3] = flag_7
						[4] = sprayTable
						[5] = capturedVar_u_19
						[6] = value_13
					--]]
					local cframe = position.CFrame
					local value_15 = value_14

					if typeof(value_15) == "Vector3" then
						if typeof(flag_7) == "Vector3" then
							local v_23 = cframe * value_14
							local value_16 = cframe:VectorToWorldSpace(-flag_7)
							local v_21 = capturedVar_u_19
							local v_22 = not v_21 and {} or table.clone(v_21)
							v_22.Size = 0.17
							sprayTable.spray(v_23, value_16, 1, 5, v_22)
							return
						end
					end

					local value_16 = 1 - 2 * value_13
					local v_23 = cframe * Vector3.new(0, value_16, 0)
					value_16 = -cframe.UpVector
					cframe = capturedVar_u_19
					value_15 = not cframe and {} or table.clone(cframe)
					value_15.Size = 0.17
					sprayTable.spray(v_23, value_16, 1, 5, value_15)
				end)
			end

			local flag_8 = entry_2:GetAttribute("Hurt_" .. entry_3)

			if type(flag_8) == "number" and flag_5 < flag_8 then
				dripFrom(entry_2, "Hurt" .. entry_3, 3, param_9, function() --[[ Line: 310 ]]
					--[[
					Upvalues:
						[1] = position
						[2] = random
						[3] = sprayTable
						[4] = capturedVar_u_19
					--]]
					local value_17 = random:NextNumber(-0.3, 0.3)
					local value_18 = random:NextNumber(-0.6, 0.6)
					local random_3 = random
					local v_24 = position.CFrame * Vector3.new(value_17, value_18, random_3:NextNumber(-0.3, 0.3))
					value_18 = capturedVar_u_19
					local v_25 = not value_18 and {} or table.clone(value_18)
					v_25.Size = 0.13
					sprayTable.spray(v_24, Vector3.new(-0, -1, -0), 1, 1.5, v_25)
				end)
			end

			local flag_9 = entry_2:GetAttribute("Bleed_" .. entry_3)

			if type(flag_9) == "number" and flag_5 < flag_9 then
				dripFrom(entry_2, "Bleed" .. entry_3, 6, param_9, function() --[[ Line: 320 ]]
					--[[
					Upvalues:
						[1] = position
						[2] = random
						[3] = sprayTable
						[4] = capturedVar_u_19
					--]]
					local value_19 = random:NextNumber(-0.3, 0.3)
					local value_20 = random:NextNumber(-0.6, 0.6)
					local random_4 = random
					local v_26 = position.CFrame * Vector3.new(value_19, value_20, random_4:NextNumber(-0.3, 0.3))
					value_20 = capturedVar_u_19
					local v_27 = not value_20 and {} or table.clone(value_20)
					v_27.Size = 0.16
					sprayTable.spray(v_26, Vector3.new(-0, -1, -0), 1, 2.5, v_27)
				end)
			end
		end
	end
end

local function update(value_21: number) --[[ Line: 329 ]]
	--[[
	Upvalues:
		[1] = entry
		[2] = addPool
		[3] = flag
		[4] = collection
		[5] = Effects
		[6] = entryTable
		[7] = sprayTable
		[8] = dripFromFighters
	--]]
	local flagTable = {}
	local valueTable = {}
	local value_22 = workspace.Gravity * 0.6
	local gui, value_24

	for index_6 = #entry, 1, -1 do
		gui = entry[index_6]
		gui.Age = gui.Age + value_21
		local value_23 = value_22 * gui.Gravity * value_21
		gui.Velocity = gui.Velocity - Vector3.new(0, value_23, 0)
		gui.Position = gui.Position + gui.Velocity * value_21
		local _

		if gui.Position.Y - gui.Size / 2 <= gui.Floor then
			if gui.Pool then
				addPool(Vector3.new(gui.Position.X, gui.Floor, gui.Position.Z), gui.Size, gui.PoolColor, gui.PoolMaterial)
			end

			gui.Part.Parent = nil

			if #flag < 300 then
				table.insert(flag, gui.Part)
			else
				gui.Part:Destroy()
			end

			table.remove(entry, index_6)
		elseif gui.Age >= gui.Life then
			gui.Part.Parent = nil

			if #flag < 300 then
				table.insert(flag, gui.Part)
			else
				gui.Part:Destroy()
			end

			table.remove(entry, index_6)
		else
			table.insert(flagTable, gui.Part)
			local v_28 = CFrame.new(gui.Position) * gui.Spin
			table.insert(valueTable, v_28)
		end
	end

	if #flagTable > 0 then
		workspace:BulkMoveTo(flagTable, valueTable, Enum.BulkMoveMode.FireCFrameChanged)
	end

	valueTable = os.clock()

	for index_7 = #collection, 1, -1 do
		local Born = collection[index_7]

		if Born.Size < Born.Goal then
			value_22 = Born.Size + value_21 * 5
			Born.Size = math.min(Born.Goal, value_22)
			local part_6 = Born.Part
			part_6.Size = Vector3.new(Born.Size, 0.04, Born.Size)
		end

		value_24 = valueTable - Born.Born

		if Effects.PoolLife >= value_24 then
			continue
		end

		gui = (value_24 - Effects.PoolLife) / 2

		if gui >= 1 then
			Born.Part:Destroy()
			table.remove(collection, index_7)
		else
			Born.Part.Transparency = gui
		end
	end

	for index_8 = #entryTable, 1, -1 do
		gui = entryTable[index_8]

		if gui.Until < valueTable or gui.Part.Parent == nil then
			table.remove(entryTable, index_8)
		else
			gui.Carry = gui.Carry + value_21 * 16

			while gui.Carry >= 1 do
				gui.Carry = gui.Carry - 1
				local UpVector = gui.Part.CFrame * gui.Offset
				sprayTable.spray(UpVector.Position, UpVector.UpVector, 1, 4, gui.Options)
			end
		end
	end

	dripFromFighters(value_21)
end

local function start() --[[ Line: 394 ]]
	--[[
	Upvalues:
		[1] = v_u_1
		[2] = CollectionService
		[3] = collectionTable
		[4] = flag_2
		[5] = entryState
		[6] = RunService
		[7] = update
	--]]
	v_u_1 = Instance.new("Folder")
	v_u_1.Name = "KatanaFX"
	v_u_1.Parent = workspace

	for index_9, entry_4 in CollectionService:GetTagged("Fighter") do
		collectionTable[entry_4] = true
	end

	CollectionService:GetInstanceAddedSignal("Fighter"):Connect(function(param_10) --[[ Line: 401 ]]
		--[[
		Upvalues:
			[1] = collectionTable
			[2] = flag_2
		--]]
		collectionTable[param_10] = true
		flag_2 = true
	end)
	CollectionService:GetInstanceRemovedSignal("Fighter"):Connect(function(param_11) --[[ Line: 405 ]]
		--[[
		Upvalues:
			[1] = entryState
			[2] = collectionTable
			[3] = flag_2
		--]]
		entryState[param_11] = nil
		collectionTable[param_11] = nil
		flag_2 = true
	end)
	RunService.Heartbeat:Connect(update)
end
sprayTable.start = start

return sprayTable
