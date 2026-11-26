-- [[ game.StarterPlayer.StarterPlayerScripts.Client.Falls ]]
-- Decompiled with x2125.xyz
local AssetService = game:GetService("AssetService")
local Lighting = game:GetService("Lighting")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local color = Color3.fromRGB(32, 51, 62)
local material = Enum.Material.Plastic
local localPlayer = Players.LocalPlayer
local containsTable = {}
local capturedVar_u_1 = {}
local Stream = nil
local collection = {}
local flag = true
local gui = nil
local flag_2 = nil
local flag_3 = nil
local Unit = Vector3.new(1, 0, 0)
local amount = 0
local amount_2 = 0
local flag_4 = false
local flag_5 = false

local function currentSheets() --[[ Line: 88 ]]
	--[[
	Upvalues:
		[1] = Stream
		[2] = collection
		[3] = flag
		[4] = capturedVar_u_1
	--]]
	local v_2 = workspace:FindFirstChild("Arena")

	if v_2 then
		v_2 = v_2:FindFirstChild("Stream")
	end

	if v_2 ~= Stream then
		for index, collection_2 in collection do
			collection_2:Disconnect()
		end

		table.clear(collection)
		Stream = v_2
		flag = true

		if v_2 then
			for index_2, entry in { v_2.ChildAdded, v_2.ChildRemoved } do
				local function entryCallback() --[[ Line: 97 ]]
					--[[
					Upvalues:
						[1] = flag
					--]]
					flag = true
				end

				table.insert(collection, entry:Connect(entryCallback))
			end
		end
	end

	if not flag then
		return capturedVar_u_1
	end

	flag = false
	table.clear(capturedVar_u_1)

	if v_2 then
		for index_3, Name in v_2:GetChildren() do
			if Name.Name ~= "Falls" or not Name:IsA("BasePart") then
				continue
			end

			table.insert(capturedVar_u_1, Name)
		end
	end

	return capturedVar_u_1
end

local function sheets() --[[ Line: 116 ]]
	--[[
	Upvalues:
		[1] = currentSheets
	--]]
	return currentSheets()
end
containsTable.sheets = sheets

local function contains(self: vector) --[[ Line: 120 ]]
	--[[
	Upvalues:
		[1] = currentSheets
	--]]
	for index_4, gui_2 in currentSheets() do
		local v_3 = gui_2:GetAttribute("WaterBehind")
		local PoolTop = gui_2:GetAttribute("PoolTop")
		local WaterTop = gui_2:GetAttribute("WaterTop")

		if type(v_3) ~= "number" or (type(PoolTop) ~= "number" or (type(WaterTop) ~= "number" or (self.Y <= PoolTop + 3 or self.Y >= WaterTop - 5))) then
			continue
		end

		WaterTop = gui_2.CFrame:PointToObjectSpace(self)

		if WaterTop.X < 2 and WaterTop.X > -(v_3 + 2) then
			v_3 = WaterTop.Z

			if math.abs(v_3) < gui_2.Size.Z / 2 + 2 then
				return true
			end
		end
	end

	return false
end
containsTable.contains = contains

local function distance(self_2: vector) --[[ Line: 137 ]]
	--[[
	Upvalues:
		[1] = currentSheets
	--]]
	for index_5, gui_3 in currentSheets() do
		local WaterBehind = gui_3:GetAttribute("WaterBehind")
		local PoolTop_2 = gui_3:GetAttribute("PoolTop")
		local WaterTop_2 = gui_3:GetAttribute("WaterTop")

		if type(WaterBehind) ~= "number" or (type(PoolTop_2) ~= "number" or type(WaterTop_2) ~= "number") then
			continue
		end

		local X = gui_3.CFrame:PointToObjectSpace(self_2)
		local v_4 = -WaterBehind - X.X
		WaterBehind = math.max(X.X, v_4, 0)
		local Z = X.Z
		X = math.abs(Z) - gui_3.Size.Z / 2
		local value = math.max(X, 0)
		X = self_2.Y - WaterTop_2
		WaterTop_2 = PoolTop_2 - self_2.Y
		PoolTop_2 = math.max(X, WaterTop_2, 0)
		X = WaterBehind * WaterBehind + value * value + PoolTop_2 * PoolTop_2
		value = math.sqrt(X)
		local v_5 = math.min(v_5, value)
	end

	return (1 / 0)
end
containsTable.distance = distance

local function letGo() --[[ Line: 152 ]]
	--[[
	Upvalues:
		[1] = gui
	--]]
	if gui then
		gui:Destroy()
		gui = nil
	end
end

local function update() --[[ Line: 159 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = containsTable
		[3] = gui
	--]]
	local v_6 = localPlayer.Character
	local v_7

	if v_6 then
		v_7 = v_6:FindFirstChildOfClass("Humanoid")
	else
		v_7 = v_6
	end

	if v_6 then
		v_6 = v_6:FindFirstChild("HumanoidRootPart")
	end

	if v_7 == nil or (v_6 == nil or (v_7.Health <= 0 or (v_6.Anchored or (v_7:GetState() ~= Enum.HumanoidStateType.Swimming or not containsTable.contains(v_6.Position))))) then
		if gui then
			gui:Destroy()
			gui = nil
		end

		return
	elseif gui and gui.Parent == v_6 then
		return
	else
		if gui then
			gui:Destroy()
			gui = nil
		end

		v_7 = v_6:FindFirstChild("RootAttachment")

		if v_7 ~= nil then
			local FallsPull = Instance.new("LinearVelocity")
			FallsPull.Name = "FallsPull"
			FallsPull.Attachment0 = v_7
			FallsPull.RelativeTo = Enum.ActuatorRelativeTo.World
			FallsPull.ForceLimitMode = Enum.ForceLimitMode.PerAxis
			FallsPull.MaxAxesForce = Vector3.new(0, 100000, 0)
			FallsPull.VectorVelocity = Vector3.new(0, -30, 0)
			FallsPull.Parent = v_6
			gui = FallsPull
		end
	end
end

local function endsOf(gui_4: userdata) --[[ Line: 187 ]]
	local value_2 = -gui_4.Size.Z / 2
	local vector3 = gui_4.CFrame * Vector3.new(0, 0, value_2)
	local value_3 = gui_4.Size.Z / 2
	local X_2 = gui_4.CFrame * Vector3.new(0, 0, value_3)
	local X_3 = vector3.X
	local Z_2 = vector3.Z
	vector3 = Vector3.new(X_3, 0, Z_2)
	return vector3, Vector3.new(X_2.X, 0, X_2.Z)
end

local function chain(collection_3) --[[ Line: 196 ]]
	local gui_5 = nil
	local vector3_3, X_4, vector3_2, v_8

	for index_6, collection_4 in collection_3 do
		local valueTable = -collection_4.Size.Z / 2
		local vector3Table = collection_4.CFrame * Vector3.new(0, 0, valueTable)
		local value_4 = collection_4.Size.Z / 2
		X_4 = collection_4.CFrame * Vector3.new(0, 0, value_4)
		local X_5 = vector3Table.X
		local Z_3 = vector3Table.Z
		vector3Table = Vector3.new(X_5, 0, Z_3)
		Vector3.new(X_4.X, 0, X_4.Z)

		for index_7, collection_5 in collection_3 do
			local value_5 = -collection_5.Size.Z / 2
			vector3_2 = collection_5.CFrame * Vector3.new(0, 0, value_5)
			local value_6 = collection_5.Size.Z / 2
			v_8 = collection_5.CFrame * Vector3.new(0, 0, value_6)
			Vector3.new(vector3_2.X, 0, vector3_2.Z)
			local X_6 = v_8.X
			local Z_4 = v_8.Z
			v_8 = Vector3.new(X_6, 0, Z_4)

			if collection_5 == collection_4 or (v_8 - vector3Table).Magnitude >= 0.05 then
				continue
			end

			local flag_6 = true
		end

		if false then
			continue
		end

		gui_5 = collection_4
	end

	local valueTable = {}
	local vector3Table = {}

	while gui_5 and not vector3Table[gui_5] do
		vector3Table[gui_5] = true
		table.insert(valueTable, gui_5)
		X_4 = -gui_5.Size.Z / 2
		vector3_3 = gui_5.CFrame * Vector3.new(0, 0, X_4)
		X_4 = gui_5.Size.Z / 2
		vector3_2 = gui_5.CFrame * Vector3.new(0, 0, X_4)
		Vector3.new(vector3_3.X, 0, vector3_3.Z)
		v_8 = vector3_2.X
		local Z_5 = vector3_2.Z
		vector3_2 = Vector3.new(v_8, 0, Z_5)
		gui_5 = nil

		for index_8, collection_6 in collection_3 do
			if vector3Table[collection_6] then
				continue
			end

			local value_7 = -collection_6.Size.Z / 2
			vector3_3 = collection_6.CFrame * Vector3.new(0, 0, value_7)
			value_7 = collection_6.Size.Z / 2
			local X_7 = collection_6.CFrame * Vector3.new(0, 0, value_7)
			v_8 = vector3_3.X
			local Z_6 = vector3_3.Z
			vector3_3 = Vector3.new(v_8, 0, Z_6)
			Vector3.new(X_7.X, 0, X_7.Z)

			if (vector3_3 - vector3_2).Magnitude < 0.05 then
				gui_5 = collection_6
			end
		end
	end

	if #valueTable == #collection_3 then
		return valueTable
	else
		return nil
	end
end

local function makeCover(entityState) --[[ Line: 235 ]]
	--[[
	Upvalues:
		[1] = AssetService
		[2] = flag_5
		[3] = material
		[4] = color
	--]]
	local value_8 = entityState[1]:GetAttribute("WaterTop") - 0.3
	local capturedVar_u_9 = entityState[1]:GetAttribute("PoolTop") - 1
	local collectionTable = {}
	local entryTable = {}

	for index_9 = 0, #entityState do
		local gui_6 = entityState[index_9]
		local gui_7 = entityState[index_9 + 1]
		local vector3_4

		if gui_7 then
			local value_9 = -gui_7.Size.Z / 2
			local X_8 = gui_7.CFrame * Vector3.new(0, 0, value_9)
			local value_10 = gui_7.Size.Z / 2
			local X_9 = gui_7.CFrame * Vector3.new(0, 0, value_10)
			vector3_4 = Vector3.new(X_8.X, 0, X_8.Z)
			Vector3.new(X_9.X, 0, X_9.Z)
		else
			local value_11 = -gui_6.Size.Z / 2
			local X_10 = gui_6.CFrame * Vector3.new(0, 0, value_11)
			local value_12 = gui_6.Size.Z / 2
			local X_11 = gui_6.CFrame * Vector3.new(0, 0, value_12)
			Vector3.new(X_10.X, 0, X_10.Z)
			vector3_4 = Vector3.new(X_11.X, 0, X_11.Z)
		end

		local X_12 = Vector3.new(0, 0, 0)

		if gui_6 then
			X_12 = X_12 + gui_6.CFrame.XVector
		end

		if gui_7 then
			X_12 = X_12 + gui_7.CFrame.XVector
		end

		local Unit_2 = Vector3.new(X_12.X, 0, X_12.Z).Unit
		local value_13 = Unit_2:Dot((gui_7 or gui_6).CFrame.XVector)
		local v_10 = vector3_4 + Unit_2 * (0.12 / math.max(value_13, 0.5))
		table.insert(collectionTable, v_10)
		table.insert(entryTable, Unit_2)
	end

	local value_14 = Vector3.new(1, 1, 1) * (1 / 0)
	local value_15 = Vector3.new(-1, -1, -1) * (1 / 0)

	for index_10, collection_7 in collectionTable do
		value_14 = value_14:Min((Vector3.new(collection_7.X, capturedVar_u_9, collection_7.Z)))
		value_15 = value_15:Max((Vector3.new(collection_7.X, value_8, collection_7.Z)))
	end

	local value_16 = (value_14 + value_15) / 2
	local CreateEditableMesh, flag_12 = pcall(AssetService.CreateEditableMesh, AssetService)

	if not CreateEditableMesh then
		flag_5 = true
		warn("Falls: this device can\'t make meshes, so the falls have no morning cover (" .. tostring(flag_12) .. ")")
		return nil
	end

	if flag_12 == nil then
		return nil
	end

	local function v_12() --[[ Line: 275 ]]
		--[[
		Upvalues:
			[1] = collectionTable
			[2] = flag_12
			[3] = capturedVar_u_9
			[4] = value_16
			[5] = value_8
			[6] = entryTable
			[7] = AssetService
		--]]
		local entryState = {}
		local entryData = {}
		local entry_2 = {}

		for index_11, collection_8 in collectionTable do
			local flag_7 = flag_12
			local value_17 = capturedVar_u_9
			entryState[index_11] = flag_7:AddVertex(Vector3.new(collection_8.X, value_17, collection_8.Z) - value_16)
			entryData[index_11] = flag_12:AddVertex(Vector3.new(collection_8.X, value_8, collection_8.Z) - value_16)
			entry_2[index_11] = flag_12:AddNormal(entryTable[index_11])
		end

		for index_12 = 1, #collectionTable - 1 do
			flag_12:SetFaceNormals(flag_12:AddTriangle(entryState[index_12 + 1], entryState[index_12], entryData[index_12]), { entry_2[index_12 + 1], entry_2[index_12], entry_2[index_12] })
			flag_12:SetFaceNormals(flag_12:AddTriangle(entryState[index_12 + 1], entryData[index_12], entryData[index_12 + 1]), { entry_2[index_12 + 1], entry_2[index_12], entry_2[index_12 + 1] })
		end

		entry_2, entryData = AssetService:CreateDataModelContentAsync(Content.fromObject(flag_12))

		if entry_2 ~= Enum.CreateContentResult.Success then
			error("baking failed: " .. tostring(entry_2))
		end

		return AssetService:CreateMeshPartAsync(entryData)
	end

	local flag_8, FallsCover = pcall(v_12)
	flag_12:Destroy()

	if not flag_8 then
		flag_5 = true
		warn("Falls: couldn\'t make the falls\' morning cover (" .. tostring(FallsCover) .. ")")
		return nil
	end

	FallsCover.Name = "FallsCover"
	FallsCover.Anchored = true
	FallsCover.CanCollide = false
	FallsCover.CanQuery = false
	FallsCover.CanTouch = false
	FallsCover.CastShadow = false
	FallsCover.Material = material
	FallsCover.Color = color
	FallsCover.Transparency = 1
	FallsCover.CFrame = CFrame.new(value_16)
	FallsCover.Parent = workspace
	return FallsCover
end

local function coverShare() --[[ Line: 319 ]]
	--[[
	Upvalues:
		[1] = Lighting
		[2] = Unit
	--]]
	local Y = Lighting:GetSunDirection()
	local v_13 = (Y.Y - 0.2) / 0.07
	local value_18 = math.clamp(v_13, 0, 1)
	v_13 = (Y:Dot(Unit) - 0.35) / 0.20000000000000007
	Y = math.clamp(v_13, 0, 1)
	v_13 = (Lighting.Brightness - 1.2) / 0.5
	local value_19 = math.clamp(v_13, 0, 1)
	return value_18 * Y * value_19
end

local function updateCover(value_20: number) --[[ Line: 327 ]]
	--[[
	Upvalues:
		[1] = amount_2
		[2] = currentSheets
		[3] = flag_3
		[4] = flag_2
		[5] = amount
		[6] = flag_4
		[7] = flag_5
		[8] = chain
		[9] = makeCover
		[10] = Unit
		[11] = Lighting
	--]]
	amount_2 = amount_2 + value_20

	if amount_2 < 0.2 then
		return
	else
		local amount_3 = amount_2
		amount_2 = 0
		local entry_3 = currentSheets()

		if entry_3[1] == flag_3 then
			if flag_2 == nil then
				return
			else
				local Y_2 = Lighting:GetSunDirection()
				local v_14 = (Y_2.Y - 0.2) / 0.07
				local value_21 = math.clamp(v_14, 0, 1)
				local v_15 = (Y_2:Dot(Unit) - 0.35) / 0.20000000000000007
				local value_22 = math.clamp(v_15, 0, 1)
				local v_16 = (Lighting.Brightness - 1.2) / 0.5
				local value_23 = math.clamp(v_16, 0, 1)
				local value_24 = value_21 * value_22 * value_23

				if value_24 ~= amount then
					local amount_4 = amount
					local value_25 = value_24 - amount
					local value_26 = -amount_3 / 1.5
					local value_27 = amount_3 / 1.5
					amount = amount_4 + math.clamp(value_25, value_26, value_27)
					flag_2.Transparency = 1 - amount
				end
			end
		else
			if flag_2 then
				flag_2:Destroy()
				flag_2 = nil
			end

			flag_3 = nil
			amount = 0
			local collection_9

			if entry_3[1] and not (flag_4 or flag_5) then
				collection_9 = chain(entry_3)
			else
				collection_9 = nil
			end

			if collection_9 then
				local flag_9 = entry_3[1]
				local X_13 = Vector3.new(0, 0, 0)

				for index_13, collection_10 in collection_9 do
					X_13 = X_13 + collection_10.CFrame.XVector * collection_10.Size.Z
				end

				flag_4 = true
				task.spawn(function() --[[ Line: 350 ]]
					--[[
					Upvalues:
						[1] = makeCover
						[2] = collection_9
						[3] = flag_4
						[4] = currentSheets
						[5] = flag_9
						[6] = flag_2
						[7] = flag_3
						[8] = Unit
						[9] = X_13
					--]]
					local flag_10 = makeCover(collection_9)
					flag_4 = false

					if flag_10 and currentSheets()[1] == flag_9 then
						local flag_11 = flag_9
						flag_2 = flag_10
						flag_3 = flag_11
						Unit = Vector3.new(X_13.X, 0, X_13.Z).Unit
					elseif flag_10 then
						flag_10:Destroy()
					end
				end)
			end

			return
		end
	end
end

local function start() --[[ Line: 374 ]]
	--[[
	Upvalues:
		[1] = RunService
		[2] = update
		[3] = updateCover
	--]]
	RunService.Heartbeat:Connect(function(deltaTime: number) --[[ Line: 375 ]]
		--[[
		Upvalues:
			[1] = update
			[2] = updateCover
		--]]
		update()
		updateCover(deltaTime)
	end)
end
containsTable.start = start

return containsTable
