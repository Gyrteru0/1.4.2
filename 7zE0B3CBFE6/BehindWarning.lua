-- [[ game.StarterPlayer.StarterPlayerScripts.Client.BehindWarning ]]
-- Decompiled with x2125.xyz
local AssetService = game:GetService("AssetService")
local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Fighting = require(ReplicatedStorage:WaitForChild("Shared").Fighting)
local ScreenScale = require(script.Parent.ScreenScale)
local Invisible = require(script.Parent.Invisible)
local UIState = require(script.Parent.UIState)
local color = Color3.fromRGB(196, 30, 34)
local color_2 = Color3.fromRGB(20, 18, 16)
local localPlayer = Players.LocalPlayer
local v_1 = {}
local BehindWarning = nil
local entry = {}
local capturedVar_u_2 = {}
local Name = nil
local collection = {}

local function param() --[[ Line: 95 ]]
	return nil
end

local amount = 0
local entryTable = {}

local function bar(param_2: userdata, X: userdata, backgroundColor: userdata, param_3: number, param_4: number) --[[ Line: 101 ]]
	local frame = Instance.new("Frame")
	frame.AnchorPoint = Vector2.new(0.5, 0.5)
	frame.Size = UDim2.fromOffset(X.X, X.Y)
	frame.BackgroundColor3 = backgroundColor
	frame.BackgroundTransparency = param_3
	frame.BorderSizePixel = 0
	frame.ZIndex = param_4
	frame.Parent = param_2
	return frame
end

local function arrowImage(param_5: userdata?) --[[ Line: 115 ]]
	--[[
	Upvalues:
		[1] = color
		[2] = entryTable
		[3] = AssetService
		[4] = color_2
	--]]
	local B = param_5 or color
	local v_3 = B:ToHex()
	local flag = entryTable[v_3]

	if flag ~= nil then
		return flag or nil
	end

	entryTable[v_3] = false

	local function v_4() --[[ Line: 123 ]]
		--[[
		Upvalues:
			[1] = AssetService
		--]]
		return AssetService:CreateEditableImage({
			nil,
			["Size"] = Vector2.new(128, 128)
		})
	end

	local flag_2, WritePixelsBuffer_2 = pcall(v_4)

	if not flag_2 or WritePixelsBuffer_2 == nil then
		return nil
	end

	local vector2 = Vector2.new(64, 20)
	local collectionTable = {
		{
			["X"] = nil,
			["Y"] = 0.7,
			["Along"] = Vector2.new(0.5591929034707469, 0.8290375725550416)
		},
		{
			["X"] = nil,
			["Y"] = 2.3,
			["Along"] = Vector2.new(-0.5591929034707469, 0.8290375725550416)
		}
	}
	local flag_3 = buffer.create(65536)

	for index = 0, 127 do
		for index_2 = 0, 127 do
			local X_2 = Vector2.new(index_2 + 0.5, index + 0.5) - vector2
			local amount_2 = 0

			for index_3, collection_2 in collectionTable do
				local v_6 = X_2:Dot(collection_2.Along) / 70
				local value = math.clamp(v_6, 0, 1)
				local position = X_2 - collection_2.Along * (value * 70)
				local value_2 = value ^ 0.9 * -6.8 + 9
				local v_7 = value_2 - position.Magnitude + 0.5
				local value_3 = math.clamp(v_7, 0, 1)

				if value > 0.55 then
					local value_4 = (X_2.X * collection_2.Along.Y - X_2.Y * collection_2.Along.X) / value_2
					local value_5 = (value - 0.55) / 0.45
					local value_6 = value_5 * 0.5 * value_5
					local value_7 = value_4 * 7 + collection_2.Seed
					value_3 = value_3 * (1 - value_6 * (math.sin(value_7) * 0.5 + 0.5))
				end

				amount_2 = math.max(amount_2, value_3)
				local v_8 = value_2 + 3 - position.Magnitude + 0.5
				local v_9 = math.clamp(v_8, 0, 1)
				local v_10 = math.max(v_10, v_9)
			end

			local value_8 = 0 * 0.75 * (1 - amount_2)
			local value_9 = amount_2 + value_8
			local value_10 = (index * 128 + index_2) * 4

			if value_9 <= 0 then
				continue
			end

			local value_11 = Vector3.new(B.R, B.G, B.B) * amount_2
			local X_3 = (value_11 + Vector3.new(color_2.R, color_2.G, color_2.B) * value_8) / value_9
			local v_11 = X_3.X * 255 + 0.5
			local v_12 = math.floor(v_11)
			buffer.writeu8(flag_3, value_10, v_12)
			local v_13 = value_10 + 1
			local v_14 = X_3.Y * 255 + 0.5
			local v_15 = math.floor(v_14)
			buffer.writeu8(flag_3, v_13, v_15)
			local v_16 = value_10 + 2
			local v_17 = X_3.Z * 255 + 0.5
			local v_18 = math.floor(v_17)
			buffer.writeu8(flag_3, v_16, v_18)
			local v_19 = value_10 + 3
			local v_20 = math.min(value_9, 1) * 255 + 0.5
			local v_21 = math.floor(v_20)
			buffer.writeu8(flag_3, v_19, v_21)
		end
	end

	local WritePixelsBuffer = WritePixelsBuffer_2.WritePixelsBuffer
	local zero = Vector2.zero
	local vector2_2 = Vector2.new(128, 128)

	if not pcall(WritePixelsBuffer, WritePixelsBuffer_2, zero, vector2_2, flag_3) then
		WritePixelsBuffer_2:Destroy()
		return nil
	end

	local v_22 = Content.fromObject(WritePixelsBuffer_2)
	entryTable[v_3] = v_22
	return v_22
end

local function chevronAt(param_6: number) --[[ Line: 174 ]]
	--[[
	Upvalues:
		[1] = entry
		[2] = arrowImage
		[3] = BehindWarning
		[4] = color_2
		[5] = color
	--]]
	local flag_4 = entry[param_6]
	local state_table = arrowImage()

	if flag_4 ~= nil or not state_table then
		if flag_4 == nil then
			local Chevron_2 = Instance.new("CanvasGroup")
			Chevron_2.Name = "Chevron"
			Chevron_2.AnchorPoint = Vector2.new(0.5, 0.5)
			Chevron_2.Size = UDim2.fromOffset(68, 68)
			Chevron_2.BackgroundTransparency = 1
			Chevron_2.Visible = false
			Chevron_2.Parent = BehindWarning
			local v_23 = {}

			for index_4 = 1, 2 do
				local stateTableState = {
					["Seed"] = nil,
					["buffer"] = nil
				}
				local v_24 = Vector2.new(33, 10)
				local v_25 = Instance.new("Frame")
				v_25.AnchorPoint = Vector2.new(0.5, 0.5)
				v_25.Size = UDim2.fromOffset(v_24.X, v_24.Y)
				v_25.BackgroundColor3 = color_2
				v_25.BackgroundTransparency = 0.2
				v_25.BorderSizePixel = 0
				v_25.ZIndex = 1
				v_25.Parent = Chevron_2
				stateTableState.Edge = v_25
				v_25 = Vector2.new(30, 7)
				v_24 = Instance.new("Frame")
				v_24.AnchorPoint = Vector2.new(0.5, 0.5)
				v_24.Size = UDim2.fromOffset(v_25.X, v_25.Y)
				v_24.BackgroundColor3 = color
				v_24.BackgroundTransparency = 0
				v_24.BorderSizePixel = 0
				v_24.ZIndex = 2
				v_24.Parent = Chevron_2
				stateTableState.Red = v_24
				table.insert(v_23, stateTableState)
			end

			local stateTableData = {
				["ToHex"] = nil,
				["floor"] = nil,
				["Group"] = Chevron_2,
				["Arms"] = v_23
			}
			entry[param_6] = stateTableData
		end

		return flag_4
	end

	local Chevron = Instance.new("ImageLabel")
	Chevron.Name = "Chevron"
	Chevron.AnchorPoint = Vector2.new(0.5, 0.5)
	Chevron.Size = UDim2.fromOffset(56, 56)
	Chevron.BackgroundTransparency = 1
	Chevron.ImageContent = state_table
	Chevron.Visible = false
	Chevron.Parent = BehindWarning
	state_table = {
		["ToHex"] = nil,
		["Group"] = Chevron
	}
	entry[param_6] = state_table
	return state_table
end

local function hideFrom(param_7: number) --[[ Line: 209 ]]
	--[[
	Upvalues:
		[1] = entry
	--]]
	for index_5 = param_7, #entry do
		entry[index_5].Group.Visible = false
	end
end

local function place(param_8: number, param_9: number, param_10: number) --[[ Line: 217 ]]
	--[[
	Upvalues:
		[1] = chevronAt
	--]]
	local vector2_3 = Vector2.new(math.sin(param_9), -math.cos(param_9))
	local X_4 = -vector2_3
	local Group = chevronAt(param_8)
	Group.Group.Visible = true
	local Arms = Group.Arms
	local Group_2

	if Arms == nil then
		Group_2 = Group.Group
		Group_2.Position = UDim2.new(0.5 + vector2_3.X * 0.4, -vector2_3.X * 19.25, 0.5 + vector2_3.Y * 0.34, -vector2_3.Y * 19.25)
		Group_2.Rotation = math.deg(param_9)
		Group_2.ImageTransparency = param_10
	else
		Group_2 = Group.Group
		Group_2.Position = UDim2.fromScale(0.5 + vector2_3.X * 0.4, 0.5 + vector2_3.Y * 0.34)
		Group_2.GroupTransparency = param_10

		for index_6, Arm in Arms do
			local value_12 = index_6 == 1 and 0.5934119456780721 or -0.5934119456780721
			vector2_3 = Vector2.new(X_4.X * math.cos(value_12) - X_4.Y * math.sin(value_12), X_4.X * math.sin(value_12) + X_4.Y * math.cos(value_12))
			local X_5 = Vector2.new(34, 34) + vector2_3 * 13.25

			for index_7, gui in { Arm.Edge, Arm.Red } do
				gui.Position = UDim2.fromOffset(X_5.X, X_5.Y)
				local v_26 = math.atan2(vector2_3.Y, vector2_3.X)
				gui.Rotation = math.deg(v_26)
			end
		end
	end
end

local function update(value_13: number) --[[ Line: 246 ]]
	--[[
	Upvalues:
		[1] = amount
		[2] = capturedVar_u_2
		[3] = collection
		[4] = Name
		[5] = localPlayer
		[6] = BehindWarning
		[7] = UIState
		[8] = entry
		[9] = Fighting
		[10] = param
		[11] = CollectionService
		[12] = Invisible
		[13] = place
	--]]
	amount = amount + value_13
	table.clear(capturedVar_u_2)
	table.clear(collection)
	Name = nil
	local Magnitude = (1 / 0)
	local character = localPlayer.Character
	local v_27

	if character then
		v_27 = character:FindFirstChildOfClass("Humanoid")
	else
		v_27 = character
	end

	local v_28

	if character then
		v_28 = character:FindFirstChild("HumanoidRootPart")
	else
		v_28 = character
	end

	local camera = workspace.CurrentCamera
	local flag_5 = BehindWarning.Enabled and (UIState.Playing and not UIState.MenuOpen and not (UIState.InDojo or UIState.ImpactFrame))

	if flag_5 then
		if UIState.Spectating == nil and (v_27 ~= nil and v_27.Health > 0) then
			flag_5 = v_28 ~= nil
		else
			flag_5 = false
		end
	end

	if flag_5 and (v_28 ~= nil and camera ~= nil) then
		local LookVector = camera.CFrame.LookVector
		local vector3 = Vector3.new(LookVector.X, 0, LookVector.Z)
		local X_6 = vector3.Magnitude <= 0.001 and Vector3.new(0, 0, 1) or vector3.Unit
		local v_29 = -X_6.Z
		local vector3_2 = Vector3.new(v_29, 0, X_6.X)
		local v_30 = Fighting.of(character)
		v_27 = param()

		for index_8, Name_2 in CollectionService:GetTagged("Fighter") do
			if Name_2 == character or (not Name_2:IsA("Model") or Invisible.hides(Name_2)) then
				continue
			end

			local flag_6 = Name_2:GetAttribute("LockedOnto") == localPlayer.UserId
			local humanoid = Name_2:FindFirstChildOfClass("Humanoid")
			local HumanoidRootPart = Name_2:FindFirstChild("HumanoidRootPart")

			if humanoid ~= nil and (humanoid.Health > 0 and HumanoidRootPart ~= nil) then
				humanoid = HumanoidRootPart.Position - v_28.Position
				local vector3_3 = Vector3.new(humanoid.X, 0, humanoid.Z)
				local Magnitude_2 = vector3_3.Magnitude

				if Magnitude_2 <= 112 and Magnitude_2 >= 0.001 then
					local flag_7 = vector3_3:Dot(vector3_2)
					local flag_8 = vector3_3:Dot(X_6)
					local v_31 = math.atan2(flag_7, flag_8)
					flag_8 = math.abs(v_31) >= 1.7453292519943295

					if Magnitude_2 <= 20 and Name_2 ~= v_27 then
						local v_32 = Fighting.canHit(v_30, Fighting.of(Name_2))
					else
						local flag_9 = false
					end

					if flag_7 or flag_6 and flag_8 then
						if flag_8 then
							flag_8 = value_14 < 4
						end

						if flag_8 then
							local value_14 = value_14 + 1
							local value_15 = (Magnitude_2 - 20) / 40
							local value_16 = 1 - math.clamp(value_15, 0, 1)
							value_15 = amount * (Magnitude_2 <= 12 and 9 or 4)
							local value_17 = math.sin(value_15) * 0.5 + 0.5
							local v_33 = 0.65 - value_16 * 0.5 - value_17 * 0.15
							place(value_14, v_31, (math.clamp(v_33, 0.05, 0.9)))
						end

						local stateTableTable = {
							["ImageTransparency"] = nil,
							["fromScale"] = nil,
							["GroupTransparency"] = nil,
							["atan2"] = nil,
							["Name"] = Name_2.Name
						}
						local value_17 = Magnitude_2 * 10
						stateTableTable.Distance = math.floor(value_17) / 10
						value_17 = math.deg(v_31)
						stateTableTable.Bearing = math.floor(value_17)
						stateTableTable.Drawn = flag_8
						table.insert(capturedVar_u_2, stateTableTable)
						table.insert(collection, {
							["writeu8"] = nil,
							["fromScale"] = nil,
							["atan2"] = nil,
							["Model"] = Name_2,
							["Distance"] = Magnitude_2,
							["Drawn"] = flag_8
						})

						if Magnitude_2 < Magnitude then
							Name = Name_2
							Magnitude = Magnitude_2
						end
					end
				end
			end
		end

		for index_9 = 0 + 1, #entry do
			entry[index_9].Group.Visible = false
		end
	else
		for index_10 = 1, #entry do
			entry[index_10].Group.Visible = false
		end
	end
end

local function arrowContent(self: userdata?) --[[ Line: 324 ]]
	--[[
	Upvalues:
		[1] = arrowImage
	--]]
	return arrowImage(self)
end
v_1.arrowContent = arrowContent

local function followTarget(self_2: (...any) -> ...any) --[[ Line: 328 ]]
	--[[
	Upvalues:
		[1] = param
	--]]
	param = self_2
end
v_1.followTarget = followTarget

local function nearest() --[[ Line: 333 ]]
	--[[
	Upvalues:
		[1] = Name
	--]]
	local Parent = Name

	if Parent and Parent.Parent then
		return Parent
	else
		return nil
	end
end
v_1.nearest = nearest

local function shown(self_3: boolean?) --[[ Line: 340 ]]
	--[[
	Upvalues:
		[1] = collection
	--]]
	local collectionState = {}

	for index_11, collection_3 in collection do
		if not collection_3.Drawn and self_3 then
			continue
		end

		table.insert(collectionState, collection_3)
	end

	table.sort(collectionState, function(Distance, Distance_2) --[[ Line: 347 ]]
		return Distance.Distance < Distance_2.Distance
	end)
	local v_34 = {}

	for index_12, collection_4 in collectionState do
		if not collection_4.Model.Parent then
			continue
		end

		table.insert(v_34, collection_4.Model)
	end

	return v_34
end
v_1.shown = shown

local function start() --[[ Line: 359 ]]
	--[[
	Upvalues:
		[1] = BehindWarning
		[2] = ScreenScale
		[3] = localPlayer
		[4] = RunService
		[5] = update
		[6] = capturedVar_u_2
		[7] = ReplicatedStorage
	--]]
	BehindWarning = Instance.new("ScreenGui")
	BehindWarning.Name = "BehindWarning"
	BehindWarning.ResetOnSpawn = false
	BehindWarning.IgnoreGuiInset = true
	BehindWarning.DisplayOrder = 4
	ScreenScale.apply(BehindWarning)
	BehindWarning.Parent = localPlayer:WaitForChild("PlayerGui")
	RunService.RenderStepped:Connect(update)

	if RunService:IsStudio() then
		local StudioBehindInput = Instance.new("BindableFunction")
		StudioBehindInput.Name = "StudioBehindInput"

		local function OnInvoke() --[[ Line: 371 ]]
			--[[
			Upvalues:
				[1] = capturedVar_u_2
			--]]
			return table.clone(capturedVar_u_2)
		end
		StudioBehindInput.OnInvoke = OnInvoke

		StudioBehindInput.Parent = ReplicatedStorage
	end
end
v_1.start = start

return v_1
