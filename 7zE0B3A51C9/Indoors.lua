-- [[ game.StarterPlayer.StarterPlayerScripts.Client.Indoors ]]
-- Decompiled with x2125.xyz
local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
require(Shared.ArenaLayout)
local Water = require(Shared.SwordConfig).Sounds.Nature.Water
local shelteredTable = {}
local collection = {}
local collectionTable = {}
local raycastParams = RaycastParams.new()
raycastParams.FilterType = Enum.RaycastFilterType.Include
raycastParams.IgnoreWater = true
local flag = true
local flag_2 = false
local Name = nil
local Name_2 = nil
local amount = 0
local amount_2 = 0
local value = (-1 / 0)
local value_2 = (-1 / 0)
local collectionState = {}
local amount_3 = 0
local amount_4 = 0
local amount_5 = 0

local function smooth(value_3: number) --[[ Line: 107 ]]
	return value_3 * value_3 * (3 - value_3 * 2)
end

local function reach(gui: userdata, param: vector) --[[ Line: 112 ]]
	local cframe = gui.CFrame
	local size = gui.Size
	local value_4 = cframe.RightVector:Dot(param)
	local value_5 = math.abs(value_4) * size.X / 2
	value_4 = cframe.UpVector:Dot(param)
	local value_6 = value_5 + math.abs(value_4) * size.Y / 2
	value_5 = cframe.LookVector:Dot(param)
	return value_6 + math.abs(value_5) * size.Z / 2
end

local function room_2(Name_3: userdata, param_2: vector, X: vector, value_7: number, value_8: number, param_3: number, param_4: number, param_5: boolean) --[[ Line: 118 ]]
	local Unit = Vector3.new(X.X, 0, X.Z).Unit
	local position = {
		["math"] = nil,
		["abs"] = nil,
		["X"] = nil,
		["UpVector"] = nil,
		["Y"] = nil,
		["LookVector"] = nil,
		["Z"] = nil,
		["reach"] = nil,
		["Vector3"] = nil,
		["new"] = nil,
		["Unit"] = nil,
		["Model"] = Name_3,
		["Name"] = Name_3.Name,
		["Centre"] = param_2,
		["Right"] = Unit
	}
	local v_1 = -Unit.Z
	position.Back = Vector3.new(v_1, 0, Unit.X)
	position.HalfX = value_7
	position.HalfZ = value_8
	position.Bottom = param_3
	position.Top = param_4
	local v_2 = value_7 * value_7 + value_8 * value_8
	position.Radius = math.sqrt(v_2)
	position.ByPlan = param_5
	return position
end

local entry = setmetatable({}, {
	["room"] = "k"
})
local flag_3 = false

local function boundsOf(param_6: userdata) --[[ Line: 141 ]]
	--[[
	Upvalues:
		[1] = entry
		[2] = flag_3
	--]]
	local At = entry[param_6]
	local value_9 = os.clock()

	if At == nil or value_9 - At.At >= 20 and not flag_3 then
		flag_3 = flag_3 or At ~= nil
		local v_3, v_4 = param_6:GetBoundingBox()
		local state_table = {
			["Dot"] = nil,
			["math"] = nil,
			["Size"] = nil,
			["Frame"] = v_3,
			["Size"] = v_4,
			["At"] = value_9
		}
		entry[param_6] = state_table
	end

	return At.Frame, At.Size
end

local function boxRoom(param_7: userdata, param_8: boolean) --[[ Line: 154 ]]
	--[[
	Upvalues:
		[1] = boundsOf
		[2] = room_2
	--]]
	local RightVector, X_9 = boundsOf(param_7)
	return room_2(param_7, RightVector.Position, RightVector.RightVector, X_9.X / 2, X_9.Z / 2, RightVector.Position.Y - X_9.Y / 2, RightVector.Position.Y + X_9.Y / 2, param_8)
end

local entryTable = setmetatable({}, {
	["room"] = "k"
})

local function floorRooms(param_9: userdata) --[[ Line: 163 ]]
	--[[
	Upvalues:
		[1] = boundsOf
		[2] = entry
		[3] = entryTable
		[4] = reach
		[5] = room_2
	--]]
	local Y, Y_3 = boundsOf(param_9)
	local At_2 = entry[param_9].At
	local Rooms = entryTable[param_9]

	if Rooms and Rooms.At == At_2 then
		return Rooms.Rooms
	end

	local collectionData = {}
	local v_7

	for index, Parent in param_9:GetDescendants() do
		if not Parent:IsA("BasePart") or Parent.Name ~= "Floor" and Parent.Name ~= "Ceiling" then
			continue
		end

		v_7 = Parent.Parent
		collectionData[v_7] = collectionData[v_7] or {}
		table.insert(collectionData[v_7], Parent)
	end

	local collection_2 = {}
	local amount_7

	for Name_4, collection_3 in collectionData do
		v_7 = nil

		for index_2, collection_4 in collection_3 do
			if collection_4.Name ~= "Floor" then
				continue
			end

			v_7 = collection_4
			break
		end

		if v_7 == nil then
			continue
		end

		local cframe_2 = v_7.CFrame
		v_7 = Vector3.new(1, 1, 1) * (1 / 0)
		local X_2 = Vector3.new(-1, -1, -1) * (1 / 0)
		local amount_6 = (-1 / 0)

		for index_3, collection_5 in collection_3 do
			if collection_5.Name == "Floor" then
				amount_7 = cframe_2:PointToObjectSpace(collection_5.Position)
				local v_8 = reach(collection_5, cframe_2.RightVector)
				local v_9 = reach(collection_5, cframe_2.UpVector)
				local v_10 = reach(collection_5, cframe_2.LookVector)
				local vector3 = Vector3.new(v_8, v_9, v_10)
				v_7 = v_7:Min(amount_7 - vector3)
				X_2 = X_2:Max(amount_7 + vector3)
			else
				local vector3 = collection_5.Position.Y + reach(collection_5, Vector3.new(0, 1, 0))
				amount_6 = math.max(amount_6, vector3)
			end
		end

		if amount_6 == (-1 / 0) then
			amount_6 = Y.Y + Y_3.Y / 2
		end

		local vector3 = cframe_2:PointToWorldSpace((v_7 + X_2) / 2)
		amount_7 = room_2(param_9, vector3, cframe_2.RightVector, (X_2.X - v_7.X) / 2, (X_2.Z - v_7.Z) / 2, vector3.Y - (X_2.Y - v_7.Y) / 2, amount_6, Name_4.Name ~= "GateHall")
		table.insert(collection_2, amount_7)
	end

	for index_4, collection_6 in collection_2 do
		amount_7 = (1 / 0)

		for index_5, collection_7 in collection_2 do
			if collection_7.Bottom <= collection_6.Top then
				continue
			end

			amount_7 = math.min(amount_7, collection_7.Bottom)
		end

		if amount_7 >= (1 / 0) then
			continue
		end

		collection_6.Top = amount_7
	end

	entryTable[param_9] = {
		nil,
		["smooth"] = nil,
		["At"] = At_2,
		["Rooms"] = collection_2
	}
	return collection_2
end

local function findRooms() --[[ Line: 214 ]]
	--[[
	Upvalues:
		[1] = flag_3
		[2] = floorRooms
		[3] = CollectionService
		[4] = boundsOf
		[5] = room_2
		[6] = collection
		[7] = raycastParams
	--]]
	flag_3 = false
	local collection_8 = {}
	local v_11 = workspace:FindFirstChild("Arena")
	local v_12

	if v_11 then
		v_12 = v_11:FindFirstChild("Temple")
	else
		v_12 = v_11
	end

	local Name_6

	if v_12 then
		for index_6, Name_5 in v_12:GetChildren() do
			if not Name_5:IsA("Model") then
				continue
			end

			Name_6 = Name_5.Name

			if string.sub(Name_6, 1, 8) == "Building" or Name_5.Name == "Gate" then
				for index_7, entry_2 in floorRooms(Name_5) do
					table.insert(collection_8, entry_2)
				end
			end
		end
	end

	if v_11 then
		v_11 = v_11:FindFirstChild("Forge")
	end

	for index_8, entry_3 in CollectionService:GetTagged("Building") do
		if not entry_3:IsA("Model") or (not entry_3:IsDescendantOf(workspace) or v_12 and entry_3:IsDescendantOf(v_12)) or (entry_3 == v_11 or v_11 and entry_3:IsDescendantOf(v_11)) then
			continue
		end

		local v_13
		Name_6, v_13 = boundsOf(entry_3)
		local v_15 = room_2(entry_3, Name_6.Position, Name_6.RightVector, v_13.X / 2, v_13.Z / 2, Name_6.Position.Y - v_13.Y / 2, Name_6.Position.Y + v_13.Y / 2, true)
		table.insert(collection_8, v_15)
	end

	collection = collection_8
	local v_15 = {}

	for index_9, collection_9 in collection_8 do
		table.insert(v_15, collection_9.Model)
	end

	raycastParams.FilterDescendantsInstances = v_15
end

local function inPlan(Centre, value_10: number, value_11: number, value_12: number) --[[ Line: 241 ]]
	local value_13 = value_10 - Centre.Centre.X
	local value_14 = value_11 - Centre.Centre.Z
	local flag_4 = value_13 * Centre.Right.X + value_14 * Centre.Right.Z

	if math.abs(flag_4) <= Centre.HalfX + value_12 then
		flag_4 = value_13 * Centre.Back.X + value_14 * Centre.Back.Z
		local v_16 = math.abs(flag_4) <= Centre.HalfZ + value_12
	else
		local flag_5 = false
	end

	return value_14
end

local function wallsRound(flag_6: vector) --[[ Line: 247 ]]
	--[[
	Upvalues:
		[1] = raycastParams
	--]]
	for index_10 = 1, 8 do
		local v_17 = index_10 / 8 * math.pi * 2
		local value_15 = math.cos(v_17)
		local value_16 = math.sin(v_17)

		if not workspace:Raycast(flag_6, Vector3.new(value_15, 0, value_16) * 40, raycastParams) then
			continue
		end

		local value_17 = value_17 + 1
	end

	return 0
end

local function at(X_3: vector, value_18) --[[ Line: 260 ]]
	--[[
	Upvalues:
		[1] = raycastParams
		[2] = collection
		[3] = inPlan
		[4] = wallsRound
		[5] = Water
	--]]
	local Instance = workspace:Raycast(X_3, Vector3.new(0, 60, 0), raycastParams)

	if Instance == nil then
		return nil
	end

	for index_11, collection_10 in collection do
		if X_3.Y < collection_10.Bottom - 4 or X_3.Y > collection_10.Top or (not (inPlan(collection_10, X_3.X, X_3.Z, value_18 == collection_10 and 0 or -0.15) and Instance.Instance:IsDescendantOf(collection_10.Model)) or not collection_10.ByPlan and wallsRound(X_3) < Water.IndoorWalls - (value_18 == collection_10 and 1 or 0)) then
			continue
		end

		return collection_10
	end

	return nil
end

local function inside(self: vector) --[[ Line: 275 ]]
	--[[
	Upvalues:
		[1] = shelteredTable
		[2] = flag
		[3] = value_2
		[4] = findRooms
		[5] = at
	--]]
	shelteredTable.start()

	if not flag then
		return false
	end

	if os.clock() - value_2 >= 2 then
		value_2 = os.clock()
		findRooms()
	end

	return at(self, nil) ~= nil
end
shelteredTable.inside = inside

local function look(X_4: vector) --[[ Line: 287 ]]
	--[[
	Upvalues:
		[1] = value_2
		[2] = findRooms
		[3] = amount_3
		[4] = collectionTable
		[5] = flag
		[6] = collection
		[7] = Name
		[8] = Name_2
		[9] = at
		[10] = Players
		[11] = amount_2
		[12] = collectionState
	--]]
	local value_19 = os.clock()

	if value_19 - value_2 >= 2 then
		value_2 = value_19
		findRooms()
		amount_3 = (os.clock() - value_19) * 1000
		value_19 = os.clock()
	end

	table.clear(collectionTable)

	for index_12, Centre_2 in not flag and {} or collection do
		local value_20 = X_4.X - Centre_2.Centre.X
		local value_21 = X_4.Z - Centre_2.Centre.Z
		local v_21 = value_20 * value_20 + value_21 * value_21

		if math.sqrt(v_21) - Centre_2.Radius > 250 then
			continue
		end

		table.insert(collectionTable, Centre_2)
	end

	if flag then
		Name = at(X_4, Name)
		local v_21 = Players.LocalPlayer.Character

		if v_21 then
			v_21 = v_21:FindFirstChild("HumanoidRootPart")
		end

		if v_21 then
			local value_21 = at(v_21.Position + Vector3.new(0, 1.5, 0), Name_2)
		else
			local value_21 = nil
		end

		Name_2 = value_21
	else
		Name = nil
		Name_2 = nil
	end

	local v_20 = (Name or Name_2) and 1 or 0
	local v_21 = (os.clock() - value_19) * 1000
	table.insert(collectionState, v_21)

	if #collectionState > 20 then
		table.remove(collectionState, 1)
	end
end

local function update(value_22: number) --[[ Line: 317 ]]
	--[[
	Upvalues:
		[1] = amount_5
		[2] = amount_4
		[3] = value
		[4] = look
		[5] = amount
		[6] = amount_2
	--]]
	amount_5 = amount_4
	amount_4 = 0
	local camera = workspace.CurrentCamera

	if camera ~= nil then
		local value_23 = os.clock()

		if value_23 - value >= 0.2 then
			value = value_23
			look(camera.CFrame.Position)
		end

		if amount < amount_2 then
			local v_22 = amount + value_22 / 0.6
			local flag_7 = math.min(v_22, amount_2)
		else
			value_23 = amount - value_22 / 0.6
			local flag_7 = math.max(value_23, amount_2)
		end

		amount = flag_7
		local flag_7 = amount - amount_2

		if math.abs(flag_7) < 0.001 then
			amount = amount_2
		end
	end
end

local function share() --[[ Line: 335 ]]
	--[[
	Upvalues:
		[1] = amount
	--]]
	local amount_8 = amount
	return amount_8 * amount_8 * (3 - amount_8 * 2)
end
shelteredTable.share = share

local function room() --[[ Line: 340 ]]
	--[[
	Upvalues:
		[1] = Name
		[2] = Name_2
	--]]
	return Name or Name_2
end
shelteredTable.room = room

local function viewRoom() --[[ Line: 345 ]]
	--[[
	Upvalues:
		[1] = Name
	--]]
	return Name
end
shelteredTable.viewRoom = viewRoom

local function sheltered(self_2: vector, flag_8: number?) --[[ Line: 350 ]]
	--[[
	Upvalues:
		[1] = amount_4
		[2] = collectionTable
		[3] = inPlan
	--]]
	amount_4 = amount_4 + 1

	for index_13, collection_11 in collectionTable do
		if self_2.Y < collection_11.Bottom - 4 or (self_2.Y > collection_11.Top or not inPlan(collection_11, self_2.X, self_2.Z, flag_8 or 0)) then
			continue
		end

		return true
	end

	return false
end
shelteredTable.sheltered = sheltered

local function intersects(self_3: vector, Y_2: vector) --[[ Line: 363 ]]
	--[[
	Upvalues:
		[1] = collectionTable
	--]]
	local X_5 = (self_3 + Y_2) / 2
	local X_6 = (Y_2 - self_3) / 2

	for index_14, collection_12 in collectionTable do
		if Y_2.Y < collection_12.Bottom - 4 or self_3.Y > collection_12.Top then
			continue
		end

		local value_24 = X_5.X - collection_12.Centre.X
		local value_25 = X_5.Z - collection_12.Centre.Z
		local v_23 = value_24 * collection_12.Right.X + value_25 * collection_12.Right.Z
		local flag_9 = math.abs(v_23)
		v_23 = value_24 * collection_12.Back.X + value_25 * collection_12.Back.Z
		value_25 = math.abs(v_23)
		value_24 = math.abs(collection_12.Right.X) * X_6.X
		local value_26 = value_24 + math.abs(collection_12.Right.Z) * X_6.Z
		value_24 = math.abs(collection_12.Back.X) * X_6.X
		local value_27 = value_24 + math.abs(collection_12.Back.Z) * X_6.Z

		if flag_9 <= collection_12.HalfX + value_26 and value_25 <= collection_12.HalfZ + value_27 then
			return true
		end
	end

	return false
end
shelteredTable.intersects = intersects

local function anyNear() --[[ Line: 378 ]]
	--[[
	Upvalues:
		[1] = collectionTable
	--]]
	return #collectionTable > 0
end
shelteredTable.anyNear = anyNear

local function exit(self_4, X_7: vector, X_8: vector) --[[ Line: 384 ]]
	local value_28 = X_7.X - self_4.Centre.X
	local value_29 = X_7.Z - self_4.Centre.Z
	local v_24 = value_28 * self_4.Right.X + value_29 * self_4.Right.Z
	local v_25 = value_28 * self_4.Back.X + value_29 * self_4.Back.Z
	value_29 = X_8.X * self_4.Right.X + X_8.Z * self_4.Right.Z
	value_28 = X_8.X * self_4.Back.X + X_8.Z * self_4.Back.Z
	local amount_9 = (1 / 0)

	for index_15, entryState in {
		{ v_24, value_29, self_4.HalfX },
		{ v_25, value_28, self_4.HalfZ }
	} do
		local value_30 = entryState[1]
		local value_31 = entryState[2]
		local value_32 = entryState[3]

		if math.abs(value_31) < 1e-6 then
			if value_32 < math.abs(value_30) then
				return 0
			end
		else
			local v_26 = (-value_32 - value_30) / value_31
			local v_27 = (value_32 - value_30) / value_31
			local v_28 = math.min(v_26, v_27)
			local v_29 = math.max(v_29, v_28)
			v_28 = math.max(v_26, v_27)
			amount_9 = math.min(amount_9, v_28)
		end
	end

	return math.max((-1 / 0), 0) >= amount_9 and 0 or amount_9
end
shelteredTable.exit = exit

local function start() --[[ Line: 403 ]]
	--[[
	Upvalues:
		[1] = flag_2
		[2] = RunService
		[3] = update
		[4] = flag
		[5] = shelteredTable
		[6] = collectionState
		[7] = collection
		[8] = collectionTable
		[9] = Name
		[10] = Name_2
		[11] = amount_3
		[12] = amount_5
		[13] = ReplicatedStorage
	--]]
	if not flag_2 and RunService:IsRunning() then
		flag_2 = true
		RunService.RenderStepped:Connect(update)

		if RunService:IsStudio() then
			local StudioIndoorsInput = Instance.new("BindableFunction")
			StudioIndoorsInput.Name = "StudioIndoorsInput"

			local function getStateTable(self_5: string?) --[[ Line: 412 ]]
				--[[
				Upvalues:
					[1] = flag
					[2] = shelteredTable
					[3] = collectionState
					[4] = collection
					[5] = collectionTable
					[6] = Name
					[7] = Name_2
					[8] = amount_3
					[9] = amount_5
				--]]
				if self_5 == "Off" then
					flag = false
				elseif self_5 == "On" then
					flag = true
				elseif self_5 == "Bench" then
					local position_2 = workspace.CurrentCamera.CFrame.Position
					local amount_10 = os.clock()

					for index_16 = 1, 10000 do
						local stateTableState = index_16 % 37 - 18
						local valueTable = index_16 % 11 - 5
						local valueState = index_16 % 23 - 11
						shelteredTable.sheltered(position_2 + Vector3.new(stateTableState, valueTable, valueState))
					end

					return (os.clock() - amount_10) * 100
				end

				local amount_10 = 0

				for index_17, collection_13 in collectionState do
					amount_10 = amount_10 + collection_13
				end

				local valueState = {}
				local valueTable = {}

				for index_18, collection_14 in collection do
					table.insert(valueState, collection_14.Name)
				end

				for index_19, collection_15 in collectionTable do
					table.insert(valueTable, collection_15.Name)
				end

				local stateTableState = {
					["smooth"] = nil,
					["Top"] = nil,
					["Radius"] = nil,
					["ByPlan"] = nil,
					["sqrt"] = nil,
					["room"] = nil,
					["os"] = nil,
					["clock"] = nil,
					["At"] = nil,
					["On"] = flag
				}

				if Name then
					local Name_7 = Name.Name
				else
					local Name_7 = nil
				end

				stateTableState.Camera = Name_7

				if Name_2 then
					local Name_7 = Name_2.Name
				else
					local Name_7 = nil
				end

				stateTableState.Body = Name_7
				local Name_7 = shelteredTable.share() * 100
				stateTableState.Share = math.round(Name_7) / 100
				stateTableState.Rooms = valueState
				stateTableState.Near = valueTable

				if #collectionState > 0 then
					local value_33 = amount_10 / #collectionState * 1000
					amount_10 = math.round(value_33) / 1000
				else
					amount_10 = nil
				end

				stateTableState.LookMs = amount_10
				amount_10 = amount_3 * 1000
				stateTableState.RoomsMs = math.round(amount_10) / 1000
				stateTableState.Calls = amount_5
				return stateTableState
			end
			StudioIndoorsInput.OnInvoke = getStateTable

			StudioIndoorsInput.Parent = ReplicatedStorage
		end
	end
end
shelteredTable.start = start

return shelteredTable
