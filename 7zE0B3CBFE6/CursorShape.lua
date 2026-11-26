-- [[ game.StarterPlayer.StarterPlayerScripts.Client.CursorShape ]]
-- Decompiled with x2125.xyz
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local SwordConfig = require(Shared.SwordConfig)
local AimChart = require(script.Parent.AimChart)
local ScreenScale = require(script.Parent.ScreenScale)
local SwordController = require(script.Parent.SwordController)
local setShownTable = {}
local config = {
	["LightInfluence"] = nil,
	["ColorSequence"] = nil,
	["Color"] = nil,
	["NumberSequence"] = nil,
	["Transparency"] = nil,
	["Ball"] = { Color3.fromRGB(30, 80, 255), 0, 0.035 },
	["Edge"] = { Color3.fromRGB(220, 0, 0), 0, 0.08 },
	["Across"] = { Color3.fromRGB(255, 0, 200), 0, 0.07 },
	["UpDown"] = { Color3.fromRGB(0, 190, 90), 0, 0.07 },
	["Diagonal"] = { Color3.fromRGB(150, 60, 255), 0, 0.07 }
}
local collection = {
	Vector2.new(1, 0),
	Vector2.new(-1, 0),
	Vector2.new(0, 1),
	Vector2.new(0, -1),
	Vector2.new(1, 1).Unit,
	Vector2.new(-1, 1).Unit,
	Vector2.new(1, -1).Unit,
	Vector2.new(-1, -1).Unit
}
local entry = {
	"Across",
	"Across",
	"UpDown",
	"UpDown",
	"Diagonal",
	"Diagonal",
	"Diagonal",
	"Diagonal"
}
local localPlayer = Players.LocalPlayer
local flag = false
local CursorShape = nil
local Anchor = nil
local CursorShapeKey = nil
local collectionTable = {}
local collectionState = {}
local flag_2 = ""
local amount = 0
local flag_3 = nil

local function point(position: vector, flag_4) --[[ Line: 67 ]]
	--[[
	Upvalues:
		[1] = Anchor
	--]]
	local attachment = Instance.new("Attachment")
	attachment.Position = position
	attachment.Parent = Anchor

	if flag_4 then
		table.insert(flag_4, attachment)
	end

	return attachment
end

local function line(param: string, param_2: userdata, param_3: userdata, flag_5) --[[ Line: 77 ]]
	--[[
	Upvalues:
		[1] = config
		[2] = Anchor
	--]]
	local entryTable = config[param]
	local Beam = Instance.new("Beam")
	Beam.Attachment0 = param_2
	Beam.Attachment1 = param_3
	Beam.Width0 = entryTable[3]
	Beam.Width1 = entryTable[3]
	Beam.FaceCamera = true
	Beam.Segments = 1
	Beam.LightEmission = 0
	Beam.LightInfluence = 0
	Beam.Color = ColorSequence.new(entryTable[1])
	Beam.Transparency = NumberSequence.new(entryTable[2])
	Beam.Parent = Anchor

	if flag_5 then
		table.insert(flag_5, Beam)
	end

	return Beam
end

local function build() --[[ Line: 94 ]]
	--[[
	Upvalues:
		[1] = CursorShape
		[2] = Anchor
		[3] = ScreenScale
		[4] = localPlayer
		[5] = CursorShapeKey
	--]]
	local v_1 = Instance.new("Folder")
	v_1.Name = "CursorShape"
	local v_2 = Instance.new("Part")
	v_2.Name = "Anchor"
	v_2.Anchored = true
	v_2.CanCollide = false
	v_2.CanQuery = false
	v_2.CanTouch = false
	v_2.CastShadow = false
	v_2.Transparency = 1
	v_2.Size = Vector3.new(1, 1, 1)
	v_2.Parent = v_1
	CursorShape = v_1
	Anchor = v_2
	v_1.Parent = workspace
	v_1 = Instance.new("ScreenGui")
	v_1.Name = "CursorShapeKey"
	v_1.ResetOnSpawn = false
	v_1.DisplayOrder = 3
	v_2 = Instance.new("TextLabel")
	v_2.Name = "Key"
	v_2.AnchorPoint = Vector2.new(0, 0.5)
	v_2.Position = UDim2.new(0, 16, 0.5, 0)
	v_2.Size = UDim2.fromOffset(290, 168)
	v_2.BackgroundColor3 = Color3.new(0, 0, 0)
	v_2.BackgroundTransparency = 0.45
	v_2.BorderSizePixel = 0
	v_2.Font = Enum.Font.GothamMedium
	v_2.TextSize = 13
	v_2.TextColor3 = Color3.new(1, 1, 1)
	v_2.TextXAlignment = Enum.TextXAlignment.Left
	v_2.TextYAlignment = Enum.TextYAlignment.Top
	v_2.TextWrapped = true
	v_2.RichText = true
	v_2.Text = table.concat({
		"<b>CURSOR SHAPE</b> (dev menu)",
		"<font color=\"#5A82FF\">Blue</font>: where the blade\'s tip goes; the dot sits on the tip.",
		"<font color=\"#FF3C3C\">Red</font>: the edge of the reach; crosses at top and bottom centre.",
		"From the dot, where a straight mouse line takes it: <font color=\"#FF50DC\">left and right</font>, <font color=\"#2ED27A\">up and down</font>, <font color=\"#A878FF\">diagonals</font>."
	}, "\n")
	local uiStyle = Instance.new("UIPadding")
	local uDim = UDim.new(0, 8)
	local uDim_2 = UDim.new(0, 8)
	uiStyle.PaddingLeft = uDim
	uiStyle.PaddingRight = uDim_2
	uDim_2 = UDim.new(0, 6)
	uDim = UDim.new(0, 6)
	uiStyle.PaddingTop = uDim_2
	uiStyle.PaddingBottom = uDim
	uiStyle.Parent = v_2
	v_2.Parent = v_1
	ScreenScale.apply(v_1)
	v_1.Parent = localPlayer:WaitForChild("PlayerGui")
	CursorShapeKey = v_1
end

local function dotLine(param_4, value: userdata, value_2: userdata, param_5: boolean) --[[ Line: 145 ]]
	--[[
	Upvalues:
		[1] = AimChart
		[2] = collectionTable
		[3] = Anchor
		[4] = line
	--]]
	local value_3 = math.deg((value_2 - value).Magnitude) / 6
	local attachment_2 = math.ceil(value_3)
	value_3 = math.max(attachment_2, 1)
	attachment_2 = nil

	for index = 0, value_3 do
		local X = value:Lerp(value_2, index / value_3)
		local v_3 = AimChart.drawPoint(param_4, X.X, X.Y)
		local attachment_3 = Instance.new("Attachment")
		attachment_3.Position = v_3
		attachment_3.Parent = Anchor

		if collectionTable then
			table.insert(X, attachment_3)
		end

		if attachment_2 then
			line(param_5 and "Edge" or "Ball", attachment_2, attachment_3, collectionTable)
		end

		attachment_2 = attachment_3
	end
end

local function each(value_4: number, value_5: number, value_6: number, callback: (...any) -> ...any) --[[ Line: 159 ]]
	local value_7 = math.deg(value_4) / value_6

	for index_2 = math.ceil(value_7) * value_6, math.deg(value_5), value_6 do
		local flag_6 = math.rad(index_2)

		if value_4 + 0.001 >= flag_6 or flag_6 >= value_5 - 0.001 then
			continue
		end

		callback(flag_6)
	end
end

local function makeGrid(PitchMax) --[[ Line: 168 ]]
	--[[
	Upvalues:
		[1] = collectionTable
		[2] = each
		[3] = dotLine
		[4] = AimChart
		[5] = SwordConfig
		[6] = line
		[7] = Anchor
	--]]
	for index_3, collection_2 in collectionTable do
		collection_2:Destroy()
	end

	table.clear(collectionTable)
	local Chart = PitchMax.Chart
	local YawMin = PitchMax.YawMin
	local YawMax = PitchMax.YawMax
	local PitchMin = PitchMax.PitchMin
	local PitchMax_2 = PitchMax.PitchMax
	each(YawMin, YawMax, 15, function(param_6) --[[ Line: 175 ]]
		--[[
		Upvalues:
			[1] = dotLine
			[2] = Chart
			[3] = PitchMin
			[4] = PitchMax_2
		--]]
		dotLine(Chart, Vector2.new(param_6, PitchMin), Vector2.new(param_6, PitchMax_2), false)
	end)
	each(PitchMin, PitchMax_2, 10, function(param_7) --[[ Line: 178 ]]
		--[[
		Upvalues:
			[1] = dotLine
			[2] = Chart
			[3] = YawMin
			[4] = YawMax
		--]]
		dotLine(Chart, Vector2.new(YawMin, param_7), Vector2.new(YawMax, param_7), false)
	end)
	dotLine(Chart, Vector2.new(YawMin, PitchMin), Vector2.new(YawMin, PitchMax_2), true)
	dotLine(Chart, Vector2.new(YawMax, PitchMin), Vector2.new(YawMax, PitchMax_2), true)
	dotLine(Chart, Vector2.new(YawMin, PitchMin), Vector2.new(YawMax, PitchMin), true)
	dotLine(Chart, Vector2.new(YawMin, PitchMax_2), Vector2.new(YawMax, PitchMax_2), true)

	if PitchMax.Shift == 0 then
		for index_4, entry_2 in { PitchMax_2, PitchMin } do
			local value_8 = AimChart.drawPoint(Chart, SwordConfig.Steer.EdgeCentre, entry_2)

			for index_5, entry_3 in { Vector3.new(1, 0, 0), Vector3.new(0, 1, 0), Vector3.new(0, 0, 1) } do
				local v_4 = value_8 - entry_3 * 0.3
				local attachment_4 = Instance.new("Attachment")
				attachment_4.Position = v_4
				attachment_4.Parent = Anchor

				if collectionTable then
					table.insert(v_8, attachment_4)
				end

				local v_5 = value_8 + entry_3 * 0.3
				local attachment_5 = Instance.new("Attachment")
				attachment_5.Position = v_5
				attachment_5.Parent = Anchor

				if collectionTable then
					table.insert(v_9, attachment_5)
				end

				line("Edge", attachment_4, attachment_5, collectionTable)
			end
		end
	end
end

local function drawPaths(flag_7: boolean) --[[ Line: 196 ]]
	--[[
	Upvalues:
		[1] = collectionState
		[2] = collection
		[3] = Anchor
		[4] = line
		[5] = entry
		[6] = SwordController
	--]]
	local configTable

	if #collectionState == 0 then
		for index_6 in collection do
			configTable = {
				["Instance"] = nil,
				["new"] = nil,
				["Points"] = {},
				["Beams"] = {}
			}

			for index_7 = 0, 30 do
				local Points = configTable.Points
				local v_6 = index_7 + 1
				local attachment_6 = Instance.new("Attachment")
				attachment_6.Position = Vector3.new(0, 0, 0)
				attachment_6.Parent = Anchor
				Points[v_6] = attachment_6

				if index_7 <= 0 then
					continue
				end

				configTable.Beams[index_7] = line(entry[index_6], configTable.Points[index_7], configTable.Points[index_7 + 1])
			end

			collectionState[index_6] = configTable
		end
	end

	if flag_7 then
		configTable = SwordController.cursorPaths(collection, 12, 30)
	else
		configTable = nil
	end

	for index_8, collection_3 in collectionState do
		for index_9, entry_4 in collection_3.Beams do
			entry_4.Enabled = flag_7
		end

		if not configTable then
			continue
		end

		for index_10, entry_5 in collection_3.Points do
			entry_5.Position = configTable[index_8][index_10]
		end
	end
end

local function step() --[[ Line: 222 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = Anchor
		[3] = SwordController
		[4] = flag_2
		[5] = makeGrid
		[6] = amount
		[7] = drawPaths
	--]]
	local v_7 = localPlayer.Character

	if v_7 then
		v_7 = v_7:FindFirstChild("HumanoidRootPart")
	end

	if Anchor and (v_7 and v_7:IsA("BasePart")) then
		Anchor.CFrame = v_7.CFrame
		v_7 = SwordController.cursorShape()
		local flag_8 = string.format("%s %.4f %.4f %.4f %.4f %.4f", tostring(v_7.Chart), v_7.Shift, v_7.YawMin, v_7.YawMax, v_7.PitchMin, v_7.PitchMax)

		if flag_8 ~= flag_2 then
			flag_2 = flag_8
			makeGrid(v_7)
		end

		if os.clock() - amount >= 0.05 then
			amount = os.clock()
			drawPaths(v_7.Out)
		end
	end
end

local function setShown(self: boolean) --[[ Line: 242 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = Anchor
		[3] = build
		[4] = CursorShape
		[5] = CursorShapeKey
		[6] = flag_3
		[7] = RunService
		[8] = step
	--]]
	if self == flag then
		return
	else
		flag = self

		if self and Anchor == nil then
			build()
		end

		if CursorShape then
			local CursorShape_2 = CursorShape
			local workspace

			if self then
				workspace = workspace
			else
				workspace = nil
			end

			CursorShape_2.Parent = workspace
		end

		if CursorShapeKey then
			CursorShapeKey.Enabled = self
		end

		if self then
			flag_3 = RunService.RenderStepped:Connect(step)
		elseif flag_3 then
			flag_3:Disconnect()
			flag_3 = nil
		end
	end
end
setShownTable.setShown = setShown

local function isShown() --[[ Line: 264 ]]
	--[[
	Upvalues:
		[1] = flag
	--]]
	return flag
end
setShownTable.isShown = isShown

local function start() --[[ Line: 271 ]]
	--[[
	Upvalues:
		[1] = RunService
		[2] = setShownTable
		[3] = flag
		[4] = collectionTable
		[5] = ReplicatedStorage
	--]]
	if RunService:IsStudio() then
		local StudioCursorShapeInput = Instance.new("BindableFunction")
		StudioCursorShapeInput.Name = "StudioCursorShapeInput"

		local function OnInvoke(self_2: boolean?) --[[ Line: 277 ]]
			--[[
			Upvalues:
				[1] = setShownTable
				[2] = flag
				[3] = collectionTable
			--]]
			if self_2 ~= nil then
				setShownTable.setShown(self_2)
			end

			return {
				["Instance"] = nil,
				["new"] = nil,
				["Shown"] = flag,
				["GridPieces"] = #collectionTable
			}
		end
		StudioCursorShapeInput.OnInvoke = OnInvoke

		StudioCursorShapeInput.Parent = ReplicatedStorage
	end
end
setShownTable.start = start

return setShownTable
