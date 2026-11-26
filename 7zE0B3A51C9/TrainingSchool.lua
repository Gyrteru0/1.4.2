-- [[ game.StarterPlayer.StarterPlayerScripts.Client.TrainingSchool ]]
-- Decompiled with x2125.xyz
local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local TrainingSchool = require(Shared.TrainingSchool)
local v_1 = {}
local localPlayer = Players.LocalPlayer
local collection = {}
local collectionTable = {}
local flag = false
local collectionState = {}
local RingOutWall = nil

local function ringWall(flag_2: boolean) --[[ Line: 60 ]]
	--[[
	Upvalues:
		[1] = RingOutWall
		[2] = TrainingSchool
	--]]
	if flag_2 == (RingOutWall ~= nil) then
		return
	elseif flag_2 then
		local RingOutWall_2 = Instance.new("Folder")
		RingOutWall_2.Name = "RingOutWall"
		local value = TrainingSchool.RingRadius + 0.3
		local v_2 = (math.pi * 2) * value / 48 * 1.08

		for index, X in TrainingSchool.RingCentres do
			local value_2 = TrainingSchool.Room * CFrame.new(X.X, 7, X.Y)

			for index_2 = 1, 48 do
				local value_3 = (index_2 - 1) / 48 * 2 * math.pi
				local Wall = Instance.new("Part")
				Wall.Name = "Wall"
				Wall.Anchored = true
				Wall.CanCollide = true
				Wall.CanQuery = false
				Wall.CanTouch = false
				Wall.CastShadow = false
				Wall.Transparency = 1
				Wall.Size = Vector3.new(v_2, 14, 0.6)
				Wall.CFrame = value_2 * CFrame.Angles(0, value_3, 0) * CFrame.new(0, 0, -value)
				Wall.Parent = RingOutWall_2
			end
		end

		RingOutWall_2.Parent = workspace
		RingOutWall = RingOutWall_2
	else
		RingOutWall:Destroy()
		RingOutWall = nil
	end
end

local function findDoors() --[[ Line: 95 ]]
	--[[
	Upvalues:
		[1] = collection
		[2] = TrainingSchool
		[3] = CollectionService
		[4] = collectionTable
	--]]
	if #collection > 0 then
		return true
	end

	local v_3 = workspace:FindFirstChild("Arena")

	if v_3 then
		v_3 = v_3:FindFirstChild("Temple")
	end

	local Temple

	if v_3 then
		Temple = v_3:FindFirstChild("Building" .. TrainingSchool.Hall)
	else
		Temple = v_3
	end

	if Temple == nil then
		return false
	end

	local flag_3 = -TrainingSchool.Room.LookVector
	local collectionData = {}

	for index_3, entry in CollectionService:GetTagged("Plaque") do
		if not entry:IsA("BasePart") or (not entry:IsDescendantOf(v_3) or entry:IsDescendantOf(Temple)) then
			continue
		end

		table.insert(collectionData, entry)
	end

	for index_4, part in Temple:GetDescendants() do
		if part:IsA("BasePart") and part.Name == "DoorSeam" then
			table.insert(collectionTable, part)
		elseif part:IsA("BasePart") and (part.Name == "Door" and part.CanCollide) then
			for index_5, Name in Temple:GetDescendants() do
				if not Name:IsA("BasePart") or Name.Name ~= "DoorSeam" then
					continue
				end

				v_3 = (Name.Position - part.Position):Dot(part.CFrame.RightVector)
				break
			end

			local position = 0 > 0 and -1 or 1
			local value_4 = part.CFrame * CFrame.new(position * part.Size.X / 2, 0, 0)

			for index_6, entry_2 in { (math.pi / 2), -(math.pi / 2) } do
				local config = value_4 * CFrame.Angles(0, entry_2, 0) * value_4:ToObjectSpace(part.CFrame)

				if position ~= nil and (config.Position - part.Position):Dot(flag_3) <= (position.Position - part.Position):Dot(flag_3) then
					continue
				end

				position = config
			end

			local config = {
				["IsA"] = nil,
				["IsDescendantOf"] = nil,
				["table"] = nil,
				["insert"] = nil,
				["Part"] = part,
				["Shut"] = part.CFrame,
				["Open"] = nil,
				["Charms"] = {}
			}

			for index_7, collection_2 in collectionData do
				if (collection_2.Position - part.Position).Magnitude > 6 then
					continue
				end

				local X_2 = part.CFrame:PointToObjectSpace(collection_2.Position).X

				if math.abs(X_2) <= part.Size.X / 2 + 0.3 then
					local state_table = {
						["IsA"] = nil,
						["IsDescendantOf"] = nil,
						["Shut"] = nil,
						["Part"] = collection_2,
						["Shut"] = collection_2.CFrame,
						["Rel"] = part.CFrame:ToObjectSpace(collection_2.CFrame)
					}
					table.insert(config.Charms, state_table)
				end
			end

			table.insert(collection, config)
		end
	end

	return #collection > 0
end

local function setDoors(flag_4: boolean) --[[ Line: 145 ]]
	--[[
	Upvalues:
		[1] = findDoors
		[2] = flag
		[3] = collection
		[4] = collectionTable
	--]]
	if findDoors() and flag_4 ~= flag then
		flag = flag_4

		for index_8, collection_3 in collection do
			local v_4

			if flag_4 then
				v_4 = collection_3.Open
			else
				v_4 = collection_3.Shut
			end

			collection_3.Part.CFrame = v_4
			collection_3.Part.CanCollide = not flag_4

			for index_9, Shut in collection_3.Charms do
				local part_2 = Shut.Part
				local Shut_2

				if flag_4 then
					Shut_2 = v_4 * Shut.Rel
				else
					Shut_2 = Shut.Shut
				end

				part_2.CFrame = Shut_2
			end
		end

		for index_10, collection_4 in collectionTable do
			collection_4.LocalTransparencyModifier = flag_4 and 1 or 0
		end
	end
end

local function watchDummy(flag_5: userdata) --[[ Line: 163 ]]
	--[[
	Upvalues:
		[1] = collectionState
	--]]
	if flag_5:IsA("Model") then
		flag_5:GetAttributeChangedSignal("KickedAt"):Connect(function() --[[ Line: 167 ]]
			--[[
			Upvalues:
				[1] = flag_5
				[2] = collectionState
			--]]
			local KickedWay = flag_5:GetAttribute("KickedWay")
			local v_5 = flag_5:GetAttribute("Foot")

			if typeof(KickedWay) == "Vector3" and typeof(v_5) == "CFrame" then
				local Pivot = collectionState[flag_5]
				local collection_5 = collectionState
				local flag_6 = flag_5
				local stateTableState = {
					["RingRadius"] = nil,
					["RingCentres"] = nil,
					["Instance"] = nil,
					["Room"] = nil,
					["At"] = os.clock(),
					["Way"] = KickedWay,
					["Foot"] = v_5
				}

				if Pivot then
					v_5 = Pivot.Pivot
				else
					v_5 = flag_5:GetPivot()
				end

				stateTableState.Pivot = v_5
				collection_5[flag_6] = stateTableState
			end
		end)
	end
end

local function step() --[[ Line: 178 ]]
	--[[
	Upvalues:
		[1] = collectionState
		[2] = ringWall
		[3] = TrainingSchool
		[4] = localPlayer
	--]]
	local value_5 = os.clock()

	for Parent, collection_6 in collectionState do
		local value_6 = value_5 - collection_6.At

		if value_6 >= 1.1 or Parent.Parent == nil then
			Parent:PivotTo(collection_6.Pivot)
			collectionState[Parent] = nil
		else
			local vector3 = Vector3.new(collection_6.Way.X, 0, collection_6.Way.Z)

			if vector3.Magnitude >= 0.01 then
				local Foot = (Vector3.new(0, 1, 0)):Cross(vector3.Unit)
				local value_7 = math.min(vector3.Magnitude, 1.6) * 0.2792526803190927
				local value_8 = -value_6 * 4
				local value_9 = value_7 * math.exp(value_8)
				value_7 = value_6 * 13
				value_6 = value_9 * math.cos(value_7)
				local value_10 = CFrame.fromAxisAngle(Foot, value_6)
				Foot = collection_6.Foot
				Parent:PivotTo(CFrame.new(Foot.Position) * value_10 * CFrame.new(-Foot.Position) * collection_6.Pivot)
			end
		end
	end

	ringWall(TrainingSchool.ringBlocked(localPlayer))
end

local function start() --[[ Line: 200 ]]
	--[[
	Upvalues:
		[1] = setDoors
		[2] = TrainingSchool
		[3] = localPlayer
		[4] = findDoors
		[5] = CollectionService
		[6] = watchDummy
		[7] = collectionState
		[8] = RunService
		[9] = step
		[10] = flag
		[11] = collection
		[12] = RingOutWall
		[13] = ReplicatedStorage
	--]]
	local function refreshDoors() --[[ Line: 201 ]]
		--[[
		Upvalues:
			[1] = setDoors
			[2] = TrainingSchool
			[3] = localPlayer
		--]]
		setDoors(TrainingSchool.canAccess(localPlayer))
	end

	localPlayer:GetAttributeChangedSignal("GhostBeaten"):Connect(refreshDoors)
	task.spawn(function() --[[ Line: 205 ]]
		--[[
		Upvalues:
			[1] = findDoors
			[2] = setDoors
			[3] = TrainingSchool
			[4] = localPlayer
		--]]
		for index_11 = 1, 120 do
			if findDoors() then
				break
			end

			task.wait(1)
		end

		setDoors(TrainingSchool.canAccess(localPlayer))
	end)
	CollectionService:GetInstanceAddedSignal("TrainingDummy"):Connect(watchDummy)

	for index_12, entry_3 in CollectionService:GetTagged("TrainingDummy") do
		if not entry_3:IsA("Model") then
			continue
		end

		entry_3:GetAttributeChangedSignal("KickedAt"):Connect(function() --[[ Line: 167 ]]
			--[[
			Upvalues:
				[1] = entry_3
				[2] = collectionState
			--]]
			local KickedWay_2 = entry_3:GetAttribute("KickedWay")
			local v_6 = entry_3:GetAttribute("Foot")

			if typeof(KickedWay_2) == "Vector3" and typeof(v_6) == "CFrame" then
				local Pivot_2 = collectionState[entry_3]
				local collection_7 = collectionState
				local entry_4 = entry_3
				local stateTableData = {
					["RingRadius"] = nil,
					["RingCentres"] = nil,
					["Instance"] = nil,
					["Room"] = nil,
					["At"] = os.clock(),
					["Way"] = KickedWay_2,
					["Foot"] = v_6
				}

				if Pivot_2 then
					v_6 = Pivot_2.Pivot
				else
					v_6 = entry_3:GetPivot()
				end

				stateTableData.Pivot = v_6
				collection_7[entry_4] = stateTableData
			end
		end)
	end

	RunService.RenderStepped:Connect(step)

	if RunService:IsStudio() then
		local StudioTrainingInput = Instance.new("BindableFunction")
		StudioTrainingInput.Name = "StudioTrainingInput"

		local function getStateTable() --[[ Line: 223 ]]
			--[[
			Upvalues:
				[1] = localPlayer
				[2] = collectionState
				[3] = TrainingSchool
				[4] = flag
				[5] = collection
				[6] = RingOutWall
			--]]
			local v_7 = localPlayer.Character

			if v_7 then
				v_7 = v_7:FindFirstChild("HumanoidRootPart")
			end

			for index_13 in collectionState do
				local value_11 = value_11 + 1
			end

			local stateTableTable = {
				["Folder"] = nil,
				["RingOutWall"] = nil,
				["Name"] = nil,
				["RingRadius"] = nil,
				["RingCentres"] = nil,
				["Room"] = nil,
				["CFrame"] = nil,
				["Access"] = TrainingSchool.canAccess(localPlayer),
				["DoorsOpen"] = flag,
				["Leaves"] = #collection
			}
			local flag_7

			if v_7 == nil then
				flag_7 = false
			else
				flag_7 = TrainingSchool.inside(v_7.Position)
			end

			stateTableTable.Inside = flag_7
			stateTableTable.RingWall = RingOutWall ~= nil
			stateTableTable.RingBlocked = TrainingSchool.ringBlocked(localPlayer)
			stateTableTable.Rocking = 0
			return stateTableTable
		end
		StudioTrainingInput.OnInvoke = getStateTable

		StudioTrainingInput.Parent = ReplicatedStorage
	end
end
v_1.start = start

return v_1
