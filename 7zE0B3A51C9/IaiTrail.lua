-- [[ game.StarterPlayer.StarterPlayerScripts.Client.IaiTrail ]]
-- Decompiled with x2125.xyz
local CollectionService = game:GetService("CollectionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local TempleExit = require(script.Parent.TempleExit)
local SwordConfig = require(Shared.SwordConfig)
local Body = require(Shared.Body)
local BodyAnimator = require(script.Parent.BodyAnimator)
local UIState = require(script.Parent.UIState)
local color = Color3.new(1, 1, 1)
local v_1 = {}
local collection = {}
local collectionTable = {}
local capturedVar_u_2 = {}
local capturedVar_u_3 = {}
local IaiTrails = nil
local entry = {}
local value = nil

local function makeFades(value_2: number) --[[ Line: 91 ]]
	--[[
	Upvalues:
		[1] = entry
		[2] = value
		[3] = collection
	--]]
	for index = 1, 24 do
		entry[index] = NumberSequence.new(value_2 + (1 - value_2) * (index - 0.5) / 24)
	end

	value = value_2

	for index_2, collection_2 in collection do
		for index_3, entry_2 in collection_2.Points do
			entry_2.Level = 0
		end
	end
end

local function takeAttachment() --[[ Line: 103 ]]
	--[[
	Upvalues:
		[1] = capturedVar_u_2
	--]]
	local v_4 = table.remove(capturedVar_u_2)

	if v_4 == nil then
		v_4 = Instance.new("Attachment")
		v_4.Name = "IaiTrailPoint"
		v_4.Parent = workspace.Terrain
	end

	return v_4
end

local function takeBeam(Light) --[[ Line: 113 ]]
	--[[
	Upvalues:
		[1] = capturedVar_u_3
		[2] = color
		[3] = IaiTrails
	--]]
	local v_5 = table.remove(capturedVar_u_3)

	if v_5 == nil then
		v_5 = Instance.new("Beam")
		v_5.Name = "IaiTrail"
		v_5.Color = ColorSequence.new(color)
		v_5.LightEmission = 0
		v_5.FaceCamera = false
		v_5.Segments = 1
		v_5.Parent = IaiTrails
	end

	v_5.Width0 = Light.Width
	v_5.Width1 = Light.Width
	v_5.LightInfluence = Light.Light
	v_5.Enabled = true
	return v_5
end

local function giveBeam(param: userdata) --[[ Line: 131 ]]
	--[[
	Upvalues:
		[1] = capturedVar_u_3
	--]]
	param.Enabled = false
	param.Attachment0 = nil
	param.Attachment1 = nil
	table.insert(capturedVar_u_3, param)
end

local function release(Points) --[[ Line: 137 ]]
	--[[
	Upvalues:
		[1] = capturedVar_u_3
		[2] = capturedVar_u_2
	--]]
	for index_4, attachment in Points.Points do
		if attachment.Beam then
			v_2.Enabled = false
			v_2.Attachment0 = nil
			v_2.Attachment1 = nil
			table.insert(capturedVar_u_3, attachment.Beam)
		end

		table.insert(capturedVar_u_2, attachment.Attachment)
	end

	table.clear(Points.Points)
	Points.Last = nil
end

local function dropOldest(Points_2) --[[ Line: 149 ]]
	--[[
	Upvalues:
		[1] = capturedVar_u_2
		[2] = capturedVar_u_3
	--]]
	local attachment_2 = table.remove(Points_2.Points, 1)

	if attachment_2 ~= nil then
		table.insert(capturedVar_u_2, attachment_2.Attachment)
		local Beam = Points_2.Points[1]

		if Beam and Beam.Beam then
			v_3.Enabled = false
			v_3.Attachment0 = nil
			v_3.Attachment1 = nil
			table.insert(capturedVar_u_3, Beam.Beam)
			Beam.Beam = nil
		end
	end
end

local function addPoint(Points_3, param_2: userdata, param_3: number, flag: boolean, param_4) --[[ Line: 164 ]]
	--[[
	Upvalues:
		[1] = capturedVar_u_2
		[2] = takeBeam
		[3] = capturedVar_u_3
	--]]
	local v_6 = table.remove(capturedVar_u_2)

	if v_6 == nil then
		v_6 = Instance.new("Attachment")
		v_6.Name = "IaiTrailPoint"
		v_6.Parent = workspace.Terrain
	end

	v_6.WorldCFrame = param_2
	local attachment_3 = Points_3.Points[#Points_3.Points]
	local state_table = {
		["takeAttachment"] = nil,
		["table"] = nil,
		["Beam"] = nil,
		["ColorSequence"] = 0,
		["At"] = param_3,
		["Attachment"] = v_6
	}

	if flag and attachment_3 then
		local attachment_4 = takeBeam(param_4)
		attachment_4.Attachment0 = attachment_3.Attachment
		attachment_4.Attachment1 = v_6
		state_table.Beam = attachment_4
	end

	table.insert(Points_3.Points, state_table)

	if #Points_3.Points > 400 then
		local attachment_4 = table.remove(Points_3.Points, 1)

		if attachment_4 == nil then
			return
		end

		table.insert(capturedVar_u_2, attachment_4.Attachment)
		local Beam_2 = Points_3.Points[1]

		if Beam_2 and Beam_2.Beam then
			v_6.Enabled = false
			v_6.Attachment0 = nil
			v_6.Attachment1 = nil
			table.insert(capturedVar_u_3, Beam_2.Beam)
			Beam_2.Beam = nil
		end
	end
end

local function screwSteps(value_3: userdata, value_4: userdata, value_5: number) --[[ Line: 184 ]]
	local v_7 = table.create(value_5)
	local position = value_4 * value_3:Inverse()
	local position_2, value_6 = position:ToAxisAngle()

	if value_6 > math.pi then
		value_6 = value_6 - (math.pi * 2)
	end

	if math.abs(value_6) < 0.0001 or position_2.Magnitude < 0.0001 then
		for index_5 = 1, value_5 do
			v_7[index_5] = value_3:Lerp(value_4, index_5 / value_5)
		end

		return v_7
	end

	local Unit = position_2.Unit
	position_2 = position.Position
	position = position_2:Dot(Unit)
	local value_7 = position_2 - Unit * position
	position_2 = Unit:Cross(value_7)
	local value_8 = value_6 / 2
	local value_9 = (value_7 + position_2 / math.tan(value_8)) / 2

	for index_6 = 1, value_5 - 1 do
		value_8 = index_6 / value_5
		v_7[index_6] = CFrame.new(value_9 + Unit * (position * value_8)) * CFrame.fromAxisAngle(Unit, value_6 * value_8) * CFrame.new(-value_9) * value_3
	end

	v_7[value_5] = value_4
	return v_7
end

local function follow(LastRoot, gui: userdata, value_10: userdata, Width, value_11: number) --[[ Line: 216 ]]
	--[[
	Upvalues:
		[1] = capturedVar_u_2
		[2] = capturedVar_u_3
		[3] = screwSteps
		[4] = addPoint
	--]]
	local size = gui.Size
	local v_8 = size.Z / 2
	local vector3 = Vector3.new(0, size.Y, v_8)
	local value_12 = Width.Width / 2
	local cFrame = CFrame.new(vector3 - Vector3.new(0, value_12, 0))
	local cframe = gui.CFrame
	local Last = LastRoot.Last
	local LastRoot_2 = LastRoot.LastRoot

	if LastRoot.Tip ~= gui then
		LastRoot.Tip = gui
		Last = nil
	end

	local v_9, v_10, Magnitude

	if Last == nil or (LastRoot_2 == nil or (cframe * vector3 - Last * vector3).Magnitude > 15) then
		LastRoot.Last = cframe
		LastRoot.LastRoot = value_10
		LastRoot.LastAt = value_11
		v_9 = cframe * cFrame
		v_10 = table.remove(capturedVar_u_2)

		if v_10 == nil then
			v_10 = Instance.new("Attachment")
			v_10.Name = "IaiTrailPoint"
			v_10.Parent = workspace.Terrain
		end

		v_10.WorldCFrame = v_9
		local v_11 = LastRoot.Points[#LastRoot.Points]
		table.insert(LastRoot.Points, {
			["takeBeam"] = nil,
			["LightEmission"] = nil,
			["Attachment0"] = nil,
			["insert"] = 0,
			["At"] = value_11,
			["Attachment"] = v_10
		})

		if #LastRoot.Points > 400 then
			v_10 = table.remove(LastRoot.Points, 1)

			if v_10 == nil then
				return
			end

			table.insert(capturedVar_u_2, v_10.Attachment)
			Magnitude = LastRoot.Points[1]

			if Magnitude and Magnitude.Beam then
				v_11.Enabled = false
				v_11.Attachment0 = nil
				v_11.Attachment1 = nil
				table.insert(capturedVar_u_3, Magnitude.Beam)
				Magnitude.Beam = nil
			end
		end

		return
	else
		Magnitude = (cframe * vector3 - Last * vector3).Magnitude
		vector3, v_10 = (cframe * Last:Inverse()):ToAxisAngle()
		local value_13 = (math.pi * 2) - v_10
		v_9 = math.min(v_10, value_13)
		v_10 = math.deg(v_9)

		if Magnitude >= 0.005 or v_10 >= 0.2 then
			v_9 = v_10 / 3
			v_10 = math.ceil(v_9)
			v_9 = Magnitude / 0.25
			local value_14 = math.ceil(v_9)
			v_9 = math.max(v_10, value_14)
			value_14 = math.clamp(v_9, 1, 48)
			local LastAt = LastRoot.LastAt

			for index_7, entry_3 in screwSteps(LastRoot_2:Inverse() * Last, value_10:Inverse() * cframe, value_14) do
				v_10 = index_7 / value_14

				if index_7 == value_14 then
					value_13 = value_10
				else
					local v_12 = LastRoot_2:Lerp(value_10, v_10)
				end

				addPoint(LastRoot, value_13 * entry_3 * cFrame, LastAt + (value_11 - LastAt) * v_10, true, Width)
			end

			LastRoot.Last = cframe
			LastRoot.LastRoot = value_10
			LastRoot.LastAt = value_11
		end
	end
end

local function fade(Points_4, value_15: number, value_16: number) --[[ Line: 247 ]]
	--[[
	Upvalues:
		[1] = capturedVar_u_2
		[2] = capturedVar_u_3
		[3] = entry
	--]]
	local PointsTable = Points_4.Points
	local attachment_5, Beam_3, Level

	while PointsTable[1] and value_15 < value_16 - PointsTable[1].At do
		attachment_5 = table.remove(Points_4.Points, 1)

		if attachment_5 == nil then
			continue
		end

		table.insert(capturedVar_u_2, attachment_5.Attachment)
		Level = Points_4.Points[1]

		if Level and Level.Beam then
			Beam_3.Enabled = false
			Beam_3.Attachment0 = nil
			Beam_3.Attachment1 = nil
			table.insert(capturedVar_u_3, Level.Beam)
			Level.Beam = nil
		end
	end

	for index_8 = 2, #PointsTable do
		Level = PointsTable[index_8]
		Beam_3 = Level.Beam

		if not Beam_3 then
			continue
		end

		attachment_5 = (value_16 - (PointsTable[index_8 - 1].At + Level.At) / 2) / value_15 * 24
		local v_13 = math.floor(attachment_5) + 1
		attachment_5 = math.clamp(v_13, 1, 24)

		if attachment_5 ~= Level.Level then
			Level.Level = attachment_5
			Beam_3.Transparency = entry[attachment_5]
		end
	end
end

local function refreshList() --[[ Line: 266 ]]
	--[[
	Upvalues:
		[1] = collectionTable
		[2] = CollectionService
		[3] = collection
		[4] = release
	--]]
	table.clear(collectionTable)
	local entryTable = {}

	for index_9, entry_4 in CollectionService:GetTagged("Fighter") do
		if not entry_4:IsA("Model") or entry_4:GetAttribute("DrawStyle") ~= "Iai" then
			continue
		end

		table.insert(collectionTable, entry_4)
		entryTable[entry_4] = true
	end

	for index_10, collection_3 in collection do
		if entryTable[index_10] then
			continue
		end

		release(collection_3)
		collection[index_10] = nil
	end
end

local function update() --[[ Line: 283 ]]
	--[[
	Upvalues:
		[1] = SwordConfig
		[2] = UIState
		[3] = value
		[4] = makeFades
		[5] = collectionTable
		[6] = Body
		[7] = BodyAnimator
		[8] = collection
		[9] = TempleExit
		[10] = release
		[11] = follow
		[12] = fade
	--]]
	local v_14 = workspace.CurrentCamera

	if v_14 ~= nil then
		local position_3 = v_14.CFrame.Position
		v_14 = SwordConfig.Iai.Trail
		local v_15 = v_14.Life / math.max(UIState.TimeScale, 0.05)
		local v_16 = os.clock()

		if value ~= v_14.Clear then
			makeFades(v_14.Clear)
		end

		for index_11, collection_4 in collectionTable do
			local v_17 = collection_4:FindFirstChild("Katana")
			local Kissaki

			if v_17 then
				Kissaki = v_17:FindFirstChild("Kissaki")
			else
				Kissaki = nil
			end

			v_17 = collection_4:FindFirstChildOfClass("Humanoid")
			local HumanoidRootPart = Kissaki ~= nil and Kissaki:IsA("BasePart") and (v_17 ~= nil and v_17.Health > 0 and (Body.isIai(collection_4) and BodyAnimator.cutting(collection_4)))

			if HumanoidRootPart then
				local v_18 = (Kissaki.Position - position_3).Magnitude < v_14.Range
			end

			v_17 = collection[collection_4]

			if TempleExit.hides(collection_4) then
				if v_17 then
					release(v_17)
					collection[collection_4] = nil
				end
			elseif HumanoidRootPart then
				if v_17 == nil then
					local config = {
						["Attachment0"] = nil,
						["Attachment1"] = nil,
						["giveBeam"] = nil,
						["clear"] = nil,
						["Last"] = nil,
						["Points"] = {},
						["LastAt"] = v_16
					}
					collection[collection_4] = config
				end

				HumanoidRootPart = collection_4:FindFirstChild("HumanoidRootPart")
				local v_19

				if HumanoidRootPart and HumanoidRootPart:IsA("BasePart") then
					v_19 = HumanoidRootPart.CFrame
				else
					v_19 = CFrame.identity
				end

				follow(v_17, Kissaki, v_19, v_14, v_16)
			elseif v_17 then
				v_17.Last = nil
			end
		end

		for index_12, collection_5 in collection do
			fade(collection_5, v_15, v_16)

			if #collection_5.Points ~= 0 or collection_5.Last ~= nil then
				continue
			end

			collection[index_12] = nil
		end
	end
end

local function start() --[[ Line: 328 ]]
	--[[
	Upvalues:
		[1] = IaiTrails
		[2] = refreshList
		[3] = RunService
		[4] = update
	--]]
	local IaiTrails_2 = Instance.new("Folder")
	IaiTrails_2.Name = "IaiTrails"
	IaiTrails_2.Parent = workspace
	IaiTrails = IaiTrails_2
	task.spawn(function() --[[ Line: 333 ]]
		--[[
		Upvalues:
			[1] = refreshList
		--]]
		while true do
			refreshList()
			task.wait(0.25)
		end
	end)
	RunService.RenderStepped:Connect(update)
end
v_1.start = start

return v_1
