-- [[ game.StarterPlayer.StarterPlayerScripts.Client.Guide ]]
-- Decompiled with x2125.xyz
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local ArenaLayout = require(Shared.ArenaLayout)
local BeginnerMark = require(Shared.BeginnerMark)
local Fighting = require(Shared.Fighting)
local Lang = require(Shared.Lang)
local BehindWarning = require(script.Parent.BehindWarning)
local CameraLock = require(script.Parent.CameraLock)
local Language = require(script.Parent.Language)
require(script.Parent.LevelUp)
local ScreenScale = require(script.Parent.ScreenScale)
local Shop = require(script.Parent.Shop)
local UIState = require(script.Parent.UIState)
local mark = Lang.mark
local t = Language.t
local UnderLevel = ArenaLayout.Beginners.UnderLevel
local capturedVar_u_1 = mark("THE FORGE")
local capturedVar_u_2 = mark("THE MAIN ARENA")
local color = Color3.fromRGB(196, 30, 34)
local color_2 = Color3.fromRGB(20, 18, 16)
local color_3 = Color3.fromRGB(240, 236, 226)
local color_4 = Color3.fromRGB(90, 84, 78)
local color_5 = Color3.fromRGB(225, 220, 208)
Font.new("rbxasset://fonts/families/JosefinSans.json", Enum.FontWeight.Regular)
local vector2 = Vector2.new(520, 232)
local localPlayer = Players.LocalPlayer
local v_3 = {}
local flag = false
local flag_2 = false
local amount = 0
local Level = nil
local flag_3 = nil
local flag_4 = false
local Marker = nil
local gui = nil
local gui_2 = nil
local gui_3 = nil
local capturedVar_u_4 = nil
local flag_5 = false
local flag_6 = nil
local SecondTable = {}
local SecondSmallTable = {}
local state_table = {
	["CornerRadius"] = false,
	["BeginnerMark"] = 0,
	["math"] = 0,
	["floor"] = 0,
	["Grow"] = false,
	["Outline"] = "",
	["OUTLINE"] = 0
}
local entry = {}

local function put(param: userdata, flag_7: string, flag_8) --[[ Line: 143 ]]
	--[[
	Upvalues:
		[1] = entry
	--]]
	local entryTable = entry[param]

	if entryTable == nil then
		local v_5 = {}
		entry[param] = v_5
	end

	if entryTable[flag_7] ~= flag_8 then
		entryTable[flag_7] = flag_8
		param[flag_7] = flag_8
	end
end

local function frame_2(param_2: userdata, param_3: string, X: userdata, X_2: userdata, backgroundColor: userdata, param_4: number?) --[[ Line: 156 ]]
	local frame = Instance.new("Frame")
	frame.Name = param_3
	frame.AnchorPoint = Vector2.new(0.5, 0.5)
	frame.Size = UDim2.fromOffset(X.X, X.Y)
	frame.Position = UDim2.fromOffset(X_2.X, X_2.Y)
	frame.BackgroundColor3 = backgroundColor
	frame.BorderSizePixel = 0
	frame.Rotation = param_4 or 0
	frame.Parent = param_2
	return frame
end

local function stroke(param_5: userdata, color_6: userdata, param_6: number) --[[ Line: 169 ]]
	local uiStyle = Instance.new("UIStroke")
	uiStyle.Color = color_6
	uiStyle.Thickness = param_6
	uiStyle.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	uiStyle.Parent = param_5
end

local function label_2(param_7: userdata, param_8: string, param_9: number, param_10, textColor: userdata) --[[ Line: 177 ]]
	local label = Instance.new("TextLabel")
	label.Name = param_8
	label.BackgroundTransparency = 1
	label.Font = param_10 or Enum.Font.GothamBold
	label.TextSize = param_9
	label.TextColor3 = textColor
	label.Text = ""
	label.Parent = param_7
	return label
end

local function chevronPicture(param_11: userdata, value: number, param_12: number) --[[ Line: 191 ]]
	--[[
	Upvalues:
		[1] = BehindWarning
		[2] = frame_2
		[3] = color
		[4] = color_2
	--]]
	local flag_9 = BehindWarning.arrowContent()

	if not flag_9 then
		local v_7 = frame_2(param_11, "Diamond", Vector2.new(value * 0.3, value * 0.3), Vector2.zero, color, 45)
		local uiStyle_2 = Instance.new("UIStroke")
		uiStyle_2.Color = color_2
		uiStyle_2.Thickness = 2
		uiStyle_2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		uiStyle_2.Parent = v_7
		return v_7
	end

	local v_7 = Instance.new("ImageLabel")
	v_7.Name = "Chevron"
	v_7.AnchorPoint = Vector2.new(0.5, 0.5)
	v_7.Size = UDim2.fromOffset(value, value)
	v_7.BackgroundTransparency = 1
	v_7.ImageContent = flag_9
	v_7.Rotation = param_12
	v_7.Parent = param_11
	return v_7
end

local function ring(param_13: userdata, param_14: userdata, value_2: number) --[[ Line: 210 ]]
	--[[
	Upvalues:
		[1] = frame_2
		[2] = color_5
		[3] = color_2
	--]]
	local v_8 = frame_2(param_13, "Ring", Vector2.new(value_2, value_2 * 0.24), param_14, color_5)
	local uiStyle_3 = Instance.new("UICorner")
	uiStyle_3.CornerRadius = UDim.new(0.5, 0)
	uiStyle_3.Parent = v_8
	local uiStyle_4 = Instance.new("UIStroke")
	uiStyle_4.Color = color_2
	uiStyle_4.Thickness = 3
	uiStyle_4.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	uiStyle_4.Parent = v_8
end

local function beginnerMark(param_15: userdata, X_3: userdata, value_3: number) --[[ Line: 219 ]]
	--[[
	Upvalues:
		[1] = BeginnerMark
	--]]
	local BeginnerMark_2 = Instance.new("Frame")
	BeginnerMark_2.Name = "BeginnerMark"
	BeginnerMark_2.BackgroundTransparency = 1
	BeginnerMark_2.AnchorPoint = Vector2.new(0.5, 0.5)
	local v_9 = value_3 / BeginnerMark.ASPECT + 0.5
	BeginnerMark_2.Size = UDim2.fromOffset(math.floor(v_9), value_3)
	BeginnerMark_2.Position = UDim2.fromOffset(X_3.X, X_3.Y)
	BeginnerMark_2.Parent = param_15

	for index, Outline in {
		{
			["ApplyStrokeMode"] = 0.12,
			["stroke"] = true
		},
		{
			["ApplyStrokeMode"] = 0,
			["stroke"] = false
		}
	} do
		for index_2, Height in BeginnerMark.strips(8) do
			local frame_3 = Instance.new("Frame")
			frame_3.BorderSizePixel = 0

			if Outline.Outline then
				local v_11 = BeginnerMark.OUTLINE
			else
				local v_11 = Height.Color
			end

			frame_3.BackgroundColor3 = v_11
			frame_3.Position = UDim2.fromScale((Height.X - 0.5) * (1 + Outline.Grow) + 0.5, (Height.Y - 0.5) * (1 + Outline.Grow) + 0.5)
			frame_3.Size = UDim2.fromScale(Height.Width * (1 + Outline.Grow) + 0.01, Height.Height * (1 + Outline.Grow))
			frame_3.ZIndex = Outline.Outline and 1 or 2
			frame_3.Parent = BeginnerMark_2
		end
	end
end

local function anvil(param_16: userdata, X_4: userdata) --[[ Line: 242 ]]
	--[[
	Upvalues:
		[1] = frame_2
		[2] = color_2
	--]]
	local X_5 = X_4.X
	local Y = X_4.Y
	frame_2(param_16, "Face", Vector2.new(40, 11), Vector2.new(X_5 + 6, Y - 12), color_2)
	frame_2(param_16, "Horn", Vector2.new(16, 8), Vector2.new(X_5 - 21, Y - 12), color_2)
	frame_2(param_16, "HornTip", Vector2.new(6, 6), Vector2.new(X_5 - 29, Y - 12), color_2, 45)
	frame_2(param_16, "Throat", Vector2.new(26, 5), Vector2.new(X_5 + 6, Y - 5), color_2)
	frame_2(param_16, "Waist", Vector2.new(12, 13), Vector2.new(X_5 + 6, Y + 3), color_2)
	frame_2(param_16, "Foot", Vector2.new(34, 7), Vector2.new(X_5 + 6, Y + 12), color_2)
end

local function torii(param_17: userdata, X_6: userdata) --[[ Line: 253 ]]
	--[[
	Upvalues:
		[1] = ring
		[2] = frame_2
		[3] = color
		[4] = color_2
	--]]
	local X_7 = X_6.X
	local Y_2 = X_6.Y
	ring(param_17, Vector2.new(X_7, Y_2 + 22), 74)

	for index_3, entry_2 in { -1, 1 } do
		frame_2(param_17, "Post", Vector2.new(5, 40), Vector2.new(X_7 + entry_2 * 15, Y_2 + 2), color)
	end

	local v_12 = frame_2(param_17, "Kasagi", Vector2.new(52, 6), Vector2.new(X_7, Y_2 - 19), color)
	local uiStyle_5 = Instance.new("UIStroke")
	uiStyle_5.Color = color_2
	uiStyle_5.Thickness = 1.5
	uiStyle_5.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	uiStyle_5.Parent = v_12
	frame_2(param_17, "Nuki", Vector2.new(40, 4), Vector2.new(X_7, Y_2 - 9), color)
end

local function pane(param_18: string, param_19: number) --[[ Line: 265 ]]
	--[[
	Upvalues:
		[1] = vector2
		[2] = capturedVar_u_4
		[3] = color_2
		[4] = color_4
		[5] = SecondSmallTable
	--]]
	local frame_4 = Instance.new("Frame")
	frame_4.Name = param_18
	frame_4.BackgroundTransparency = 1
	frame_4.AnchorPoint = Vector2.new(0.5, 0)
	frame_4.Size = UDim2.fromOffset(vector2.X / 2, 168)
	frame_4.Position = UDim2.fromOffset(param_19, 58)
	frame_4.Parent = capturedVar_u_4
	local v_13 = color_2
	local Line = Instance.new("TextLabel")
	Line.Name = "Line"
	Line.BackgroundTransparency = 1
	Line.Font = Enum.Font.GothamBold or Enum.Font.GothamBold
	Line.TextSize = 16
	Line.TextColor3 = v_13
	Line.Text = ""
	Line.Parent = frame_4
	Line.AnchorPoint = Vector2.new(0.5, 0)
	Line.Position = UDim2.new(0.5, 0, 0, 112)
	Line.Size = UDim2.new(1, -16, 0, 20)
	Line.TextScaled = true
	v_13 = Instance.new("UITextSizeConstraint")
	v_13.MaxTextSize = 16
	v_13.Parent = Line
	local Small = Instance.new("TextLabel")
	Small.Name = "Small"
	Small.BackgroundTransparency = 1
	Small.Font = Enum.Font.GothamMedium or Enum.Font.GothamBold
	Small.TextSize = 13
	Small.TextColor3 = color_4
	Small.Text = ""
	Small.Parent = frame_4
	Small.AnchorPoint = Vector2.new(0.5, 0)
	Small.Position = UDim2.new(0.5, 0, 0, 136)
	Small.Size = UDim2.new(1, -16, 0, 18)
	Small.TextScaled = true
	local UITextSizeConstraint = Instance.new("UITextSizeConstraint")
	UITextSizeConstraint.MaxTextSize = 13
	UITextSizeConstraint.Parent = Small
	SecondSmallTable[param_18 .. "Line"] = Line
	SecondSmallTable[param_18 .. "Small"] = Small
	return frame_4
end

local function fillWords() --[[ Line: 296 ]]
	--[[
	Upvalues:
		[1] = SecondSmallTable
		[2] = Language
		[3] = t
		[4] = UnderLevel
		[5] = flag_6
	--]]
	SecondSmallTable.Heading.Text = Language.spaced(t("PROMOTED"))
	local stateTableState = {
		["Vector2"] = nil,
		["level"] = UnderLevel
	}
	SecondSmallTable.FirstLine.Text = t("Under level {level} only", stateTableState)
	SecondSmallTable.FirstSmall.Text = t("You can\'t fight here now")
	local SecondLine = SecondSmallTable.SecondLine
	local v_14

	if flag_6 == false then
		v_14 = t("Fight in the main arena")
	else
		v_14 = t("Forge, then fight")
	end

	SecondLine.Text = v_14
	SecondSmallTable.SecondSmall.Text = t("Follow the red arrow")
end

local function drawSecond(flag_10: boolean) --[[ Line: 306 ]]
	--[[
	Upvalues:
		[1] = flag_6
		[2] = SecondTable
		[3] = vector2
		[4] = anvil
		[5] = chevronPicture
		[6] = torii
		[7] = fillWords
	--]]
	if flag_6 ~= flag_10 then
		flag_6 = flag_10
		local Second = SecondTable.Second

		for index_4, Name in Second:GetChildren() do
			if Name.Name == "Line" or Name.Name == "Small" then
				continue
			end

			Name:Destroy()
		end

		local value_4 = vector2.X / 4

		if flag_10 then
			anvil(Second, Vector2.new(value_4 - 70, 56))
			chevronPicture(Second, 54, 90).Position = UDim2.fromOffset(value_4 - 4, 52)
			torii(Second, Vector2.new(value_4 + 66, 50))
		else
			chevronPicture(Second, 54, 90).Position = UDim2.fromOffset(value_4 - 40, 52)
			torii(Second, Vector2.new(value_4 + 34, 50))
		end

		fillWords()
	end
end

local function build() --[[ Line: 331 ]]
	--[[
	Upvalues:
		[1] = Marker
		[2] = gui
		[3] = chevronPicture
		[4] = gui_2
		[5] = color_3
		[6] = color_2
		[7] = gui_3
		[8] = ScreenScale
		[9] = localPlayer
	--]]
	local GuideMarker = Instance.new("ScreenGui")
	GuideMarker.Name = "GuideMarker"
	GuideMarker.ResetOnSpawn = false
	GuideMarker.IgnoreGuiInset = true
	GuideMarker.DisplayOrder = 3
	Marker = Instance.new("Frame")
	Marker.Name = "Marker"
	Marker.BackgroundTransparency = 1
	Marker.AnchorPoint = Vector2.new(0.5, 0.5)
	Marker.Size = UDim2.fromOffset(100, 100)
	Marker.Visible = false
	Marker.Parent = GuideMarker
	gui = chevronPicture(Marker, 100, 180)
	gui.Position = UDim2.fromScale(0.5, 0.5)

	if not gui:IsA("ImageLabel") then
		gui.Size = UDim2.fromScale(0.3, 0.3)
	end

	local Marker_2 = Marker
	local Place = Instance.new("TextLabel")
	Place.Name = "Place"
	Place.BackgroundTransparency = 1
	Place.Font = Enum.Font.GothamBold or Enum.Font.GothamBold
	Place.TextSize = 15
	Place.TextColor3 = color_3
	Place.Text = ""
	Place.Parent = Marker_2
	gui_2 = Place
	gui_2.AnchorPoint = Vector2.new(0.5, 1)
	gui_2.Position = UDim2.fromScale(0.5, 0.24)
	gui_2.Size = UDim2.fromOffset(220, 18)
	gui_2.TextStrokeColor3 = color_2
	gui_2.TextStrokeTransparency = 0.3
	local Distance = Instance.new("TextLabel")
	Distance.Name = "Distance"
	Distance.BackgroundTransparency = 1
	Distance.Font = Enum.Font.GothamBold or Enum.Font.GothamBold
	Distance.TextSize = 16
	Distance.TextColor3 = color_3
	Distance.Text = ""
	Distance.Parent = Marker
	gui_3 = Distance
	gui_3.AnchorPoint = Vector2.new(0.5, 0)
	gui_3.Position = UDim2.new(0.5, 0, 1, -4)
	gui_3.Size = UDim2.fromOffset(90, 18)
	gui_3.TextStrokeColor3 = color_2
	gui_3.TextStrokeTransparency = 0.3
	ScreenScale.apply(Marker)
	GuideMarker.Parent = localPlayer:WaitForChild("PlayerGui")
end

local function forgeWanted() --[[ Line: 424 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = UnderLevel
	--]]
	local Level_2 = localPlayer:GetAttribute("Level")
	local ForgeRank = localPlayer:GetAttribute("ForgeRank")
	local ForgeVisited = localPlayer:GetAttribute("ForgeVisited")

	if type(Level_2) == "number" and (UnderLevel <= Level_2 and ForgeRank == 0) then
		ForgeRank = ForgeVisited == false
	else
		ForgeRank = false
	end

	return ForgeRank
end

local function anvilPoint() --[[ Line: 429 ]]
	--[[
	Upvalues:
		[1] = ArenaLayout
	--]]
	local v_15 = workspace:FindFirstChild("Arena")

	if v_15 then
		v_15 = v_15:FindFirstChild("Forge")
	end

	if v_15 then
		v_15 = v_15:FindFirstChild("Anvil")
	end

	if v_15 and v_15:IsA("BasePart") then
		return v_15.Position
	else
		return ArenaLayout.Forge.Position + Vector3.new(1.8, 2.85, 0.4)
	end
end

local function rootPart() --[[ Line: 439 ]]
	--[[
	Upvalues:
		[1] = localPlayer
	--]]
	local v_16 = localPlayer.Character
	local v_17

	if v_16 then
		v_17 = v_16:FindFirstChild("HumanoidRootPart")
	else
		v_17 = v_16
	end

	if v_16 then
		v_16 = v_16:FindFirstChildOfClass("Humanoid")
	end

	if v_17 and (v_17:IsA("BasePart") and (v_16 and v_16.Health > 0)) then
		return v_17
	else
		return nil
	end
end

local function promote() --[[ Line: 452 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = Fighting
		[3] = flag
		[4] = flag_2
		[5] = amount
	--]]
	local v_18 = localPlayer.Character
	local v_19

	if v_18 then
		v_19 = v_18:FindFirstChild("HumanoidRootPart")
	else
		v_19 = v_18
	end

	if v_18 then
		v_18 = v_18:FindFirstChildOfClass("Humanoid")
	end

	if not v_19 or (not v_19:IsA("BasePart") or (not v_18 or v_18.Health <= 0)) then
		v_19 = nil
	end

	if v_19 then
		v_18 = Fighting.placeOf(v_19.Position)
	else
		v_18 = nil
	end

	if v_19 and (v_18 == "Beginners" or v_18 == nil) then
		flag = false
		flag_2 = false
		amount = os.clock() + 1
	end
end

local function allowed() --[[ Line: 463 ]]
	--[[
	Upvalues:
		[1] = UIState
		[2] = Shop
		[3] = localPlayer
	--]]
	if not UIState.Playing or (UIState.MenuOpen or (UIState.Forging or (UIState.InDojo or UIState.Reading))) then
		return false
	end

	if UIState.Spectating or (UIState.ImpactFrame or (UIState.DevMenu or (UIState.EditingButtons or Shop.isOpen()))) then
		return false
	end

	local v_20

	if localPlayer:GetAttribute("Duel") == nil then
		v_20 = localPlayer.Character
		local v_21

		if v_20 then
			v_21 = v_20:FindFirstChild("HumanoidRootPart")
		else
			v_21 = v_20
		end

		if v_20 then
			v_20 = v_20:FindFirstChildOfClass("Humanoid")
		end

		if not v_21 or (not v_21:IsA("BasePart") or (not v_20 or v_20.Health <= 0)) then
			v_21 = nil
		end

		local v_22 = v_21 ~= nil
	else
		v_20 = false
	end

	return v_20
end

local function hideMarker() --[[ Line: 473 ]]
	--[[
	Upvalues:
		[1] = Marker
		[2] = entry
		[3] = state_table
	--]]
	local Visible = entry[Marker]

	if Visible == nil then
		local v_23 = {}
		entry[v_1] = v_23
	end

	if Visible.Visible ~= false then
		Visible.Visible = false
		v_1.Visible = false
	end

	state_table.Shown = false
end

local function drawMarker(param_20: vector, value_5: number, param_21: string) --[[ Line: 481 ]]
	--[[
	Upvalues:
		[1] = ScreenScale
		[2] = gui
		[3] = entry
		[4] = gui_2
		[5] = gui_3
		[6] = Marker
		[7] = t
		[8] = state_table
	--]]
	local camera = workspace.CurrentCamera
	local ViewportSize = camera.ViewportSize
	local X_8, state_table_2 = camera:WorldToViewportPoint(param_20)
	local vector2_2 = Vector2.new(X_8.X, X_8.Y)
	local value_6 = ViewportSize / 2
	local flag_11 = X_8.Z < 0
	X_8 = ScreenScale.get()
	local value_7 = 50 * X_8
	local flag_12 = state_table_2 and not flag_11

	if flag_12 then
		if value_7 <= vector2_2.X and (vector2_2.X <= ViewportSize.X - value_7 and value_7 <= vector2_2.Y) then
			flag_12 = vector2_2.Y <= ViewportSize.Y - value_7
		else
			flag_12 = false
		end
	end

	state_table_2 = 180
	local X_9

	if flag_12 then
		local v_26 = os.clock() * 3
		X_9 = vector2_2 - Vector2.new(0, ((math.sin(v_26) + 1) * 4 + 50) * X_8)
	else
		local v_26 = vector2_2 - value_6

		if flag_11 then
			v_26 = -v_26
		end

		if v_26.Magnitude < 1 then
			local vector2_3 = Vector2.new(0, 1)
		end

		local X_10 = value_6 - Vector2.new(value_7, value_7)
		local value_8 = math.abs(v_26.X)
		local value_9 = X_10.X / math.max(value_8, 0.001)
		local value_10 = math.abs(v_26.Y)
		local value_11 = X_10.Y / math.max(value_10, 0.001)
		X_9 = value_6 + v_26 * math.min(value_9, value_11)
		local Y_3 = v_26.Y
		local X_11 = v_26.X
		v_26 = math.atan2(Y_3, X_11)
		state_table_2 = math.deg(v_26) + 90
	end

	local v_26 = gui
	local guiTable = entry[v_26]

	if guiTable == nil then
		local v_27 = {}
		entry[v_26] = v_27
	end

	if guiTable.Rotation ~= state_table_2 then
		guiTable.Rotation = state_table_2
		v_26.Rotation = state_table_2
	end

	v_26 = gui_2
	guiTable = entry[v_26]

	if guiTable == nil then
		local v_28 = {}
		entry[v_26] = v_28
	end

	if guiTable.Visible ~= flag_12 then
		guiTable.Visible = flag_12
		v_26.Visible = flag_12
	end

	v_26 = gui_3
	guiTable = entry[v_26]

	if guiTable == nil then
		local v_29 = {}
		entry[v_26] = v_29
	end

	if guiTable.Visible ~= flag_12 then
		guiTable.Visible = flag_12
		v_26.Visible = flag_12
	end

	v_26 = Marker
	local value_8 = X_9.X / math.max(ViewportSize.X, 1)
	local Y_4 = ViewportSize.Y
	local flag_13 = UDim2.fromScale(value_8, X_9.Y / math.max(Y_4, 1))
	local positionTable = entry[v_26]

	if positionTable == nil then
		local v_30 = {}
		entry[v_26] = v_30
	end

	if positionTable.Position ~= flag_13 then
		positionTable.Position = flag_13
		v_26.Position = flag_13
	end

	v_26 = Marker
	local Visible_2 = entry[v_26]

	if Visible_2 == nil then
		local v_31 = {}
		entry[v_26] = v_31
	end

	if Visible_2.Visible ~= true then
		Visible_2.Visible = true
		v_26.Visible = true
	end

	v_26 = value_5 + 0.5
	local v_32 = math.floor(v_26)
	v_26 = gui_2
	positionTable = t(param_21)
	guiTable = entry[v_26]

	if guiTable == nil then
		local v_33 = {}
		entry[v_26] = v_33
	end

	if guiTable.Text ~= positionTable then
		guiTable.Text = positionTable
		v_26.Text = positionTable
	end

	v_26 = gui_3
	positionTable = t("{distance} m", {
		["BeginnerMark"] = nil,
		["distance"] = v_32
	})
	guiTable = entry[v_26]

	if guiTable == nil then
		local v_34 = {}
		entry[v_26] = v_34
	end

	if guiTable.Text ~= positionTable then
		guiTable.Text = positionTable
		v_26.Text = positionTable
	end

	v_26 = state_table
	positionTable = state_table
	guiTable = state_table
	local stateTableTable = state_table
	v_26.Shown = true
	positionTable.X = X_9.X
	guiTable.Y = X_9.Y
	stateTableTable.Rotation = state_table_2
	stateTableTable = state_table
	state_table_2 = state_table
	state_table.Edge = not flag_12
	stateTableTable.Name = param_21
	state_table_2.Distance = v_32
end

local function showCard(flag_14: boolean) --[[ Line: 519 ]]
	--[[
	Upvalues:
		[1] = flag_5
		[2] = capturedVar_u_4
		[3] = TweenService
	--]]
	if flag_14 ~= flag_5 then
		flag_5 = flag_14

		if flag_14 then
			capturedVar_u_4.Visible = true
		end

		local Completed = TweenService:Create(capturedVar_u_4, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
			["Size"] = nil,
			["GroupTransparency"] = flag_14 and 0 or 1
		})
		Completed.Completed:Connect(function() --[[ Line: 528 ]]
			--[[
			Upvalues:
				[1] = flag_5
				[2] = capturedVar_u_4
			--]]
			if not flag_5 then
				capturedVar_u_4.Visible = false
			end
		end)
		Completed:Play()
	end
end

local function update() --[[ Line: 536 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = Fighting
		[3] = flag
		[4] = flag_2
		[5] = UnderLevel
		[6] = flag_3
		[7] = anvilPoint
		[8] = capturedVar_u_1
		[9] = capturedVar_u_2
		[10] = flag_4
		[11] = CameraLock
		[12] = allowed
		[13] = drawMarker
		[14] = Marker
		[15] = entry
		[16] = state_table
	--]]
	local v_35 = localPlayer.Character

	if v_35 then
		local v_41 = v_35:FindFirstChild("HumanoidRootPart")
	else
		local v_41 = v_35
	end

	if v_35 then
		v_35 = v_35:FindFirstChildOfClass("Humanoid")
	end

	if not v_41 or (not v_41:IsA("BasePart") or (not v_35 or v_35.Health <= 0)) then
		local v_41 = nil
	end

	if v_41 then
		local position = v_41.Position
	else
		v_35 = nil
	end

	if v_35 then
		local v_41 = Fighting.placeOf(v_35)
	else
		local v_41 = nil
	end

	if v_35 then
		if v_41 == "Main" then
			flag = false
		end

		if v_41 ~= "Beginners" then
			flag_2 = false
		end
	end

	local v_41 = localPlayer:GetAttribute("Level")
	local ForgeRank_2 = localPlayer:GetAttribute("ForgeRank")
	local ForgeVisited_2 = localPlayer:GetAttribute("ForgeVisited")

	if type(v_41) == "number" and (UnderLevel <= v_41 and ForgeRank_2 == 0) then
		ForgeRank_2 = ForgeVisited_2 == false
	else
		ForgeRank_2 = false
	end

	flag_3 = ForgeRank_2 and "Forge" or (flag and "Ring" or nil)

	if flag_3 == "Forge" then
		ForgeRank_2 = anvilPoint()
	else
		ForgeRank_2 = flag_3 == "Ring" and Vector3.new(0, 0, 0) or nil
	end

	if flag_3 == "Forge" then
		ForgeVisited_2 = capturedVar_u_1
	else
		ForgeVisited_2 = capturedVar_u_2
	end

	flag_4 = false
	CameraLock.setPlace(nil)
	local value_12

	if ForgeRank_2 and (v_35 and allowed()) then
		value_12 = flag_3 == "Forge" and 5 or 6
		drawMarker(ForgeRank_2 + Vector3.new(0, value_12, 0), ((ForgeRank_2 - v_35) * Vector3.new(1, 0, 1)).Magnitude, ForgeVisited_2)
	else
		ForgeVisited_2 = entry[Marker]

		if ForgeVisited_2 == nil then
			local v_42 = {}
			entry[value_12] = v_42
		end

		if ForgeVisited_2.Visible ~= false then
			ForgeVisited_2.Visible = false
			value_12.Visible = false
		end

		state_table.Shown = false
	end
end

local function start() --[[ Line: 581 ]]
	--[[
	Upvalues:
		[1] = build
		[2] = Level
		[3] = localPlayer
		[4] = UnderLevel
		[5] = Fighting
		[6] = flag
		[7] = flag_2
		[8] = amount
		[9] = Language
		[10] = flag_5
		[11] = fillWords
		[12] = RunService
		[13] = update
		[14] = flag_3
		[15] = CameraLock
		[16] = flag_4
		[17] = state_table
		[18] = ReplicatedStorage
	--]]
	build()
	Level = localPlayer:GetAttribute("Level")
	localPlayer:GetAttributeChangedSignal("Level"):Connect(function() --[[ Line: 584 ]]
		--[[
		Upvalues:
			[1] = localPlayer
			[2] = Level
			[3] = UnderLevel
			[4] = Fighting
			[5] = flag
			[6] = flag_2
			[7] = amount
		--]]
		local Level_3 = localPlayer:GetAttribute("Level")

		if type(Level_3) == "number" then
			if type(Level) == "number" and (Level < UnderLevel and UnderLevel <= Level_3) then
				local v_43 = localPlayer.Character
				local v_44

				if v_43 then
					v_44 = v_43:FindFirstChild("HumanoidRootPart")
				else
					v_44 = v_43
				end

				if v_43 then
					v_43 = v_43:FindFirstChildOfClass("Humanoid")
				end

				if not v_44 or (not v_44:IsA("BasePart") or (not v_43 or v_43.Health <= 0)) then
					v_44 = nil
				end

				if v_44 then
					v_43 = Fighting.placeOf(v_44.Position)
				else
					v_43 = nil
				end

				if v_44 and (v_43 == "Beginners" or v_43 == nil) then
					flag = false
					flag_2 = false
					amount = os.clock() + 1
				end
			end
		end

		if type(Level_3) ~= "number" then
			Level_3 = Level
		end

		Level = Level_3
	end)
	localPlayer.CharacterAdded:Connect(function() --[[ Line: 591 ]]
		--[[
		Upvalues:
			[1] = flag
			[2] = flag_2
		--]]
		flag = false
		flag_2 = false
	end)
	Language.changed(function() --[[ Line: 595 ]]
		--[[
		Upvalues:
			[1] = flag_5
			[2] = fillWords
		--]]
		if flag_5 then
			fillWords()
		end
	end)
	RunService.RenderStepped:Connect(update)

	if RunService:IsStudio() then
		local StudioGuideInput = Instance.new("BindableFunction")
		StudioGuideInput.Name = "StudioGuideInput"

		local function OnInvoke(self: string?) --[[ Line: 605 ]]
			--[[
			Upvalues:
				[1] = localPlayer
				[2] = Fighting
				[3] = flag
				[4] = flag_2
				[5] = amount
				[6] = flag_3
				[7] = CameraLock
				[8] = flag_4
				[9] = flag_5
				[10] = state_table
			--]]
			if self == "Promote" then
				local v_45 = localPlayer.Character
				local v_46

				if v_45 then
					v_46 = v_45:FindFirstChild("HumanoidRootPart")
				else
					v_46 = v_45
				end

				if v_45 then
					v_45 = v_45:FindFirstChildOfClass("Humanoid")
				end

				if not v_46 or (not v_46:IsA("BasePart") or (not v_45 or v_45.Health <= 0)) then
					v_46 = nil
				end

				if v_46 then
					v_45 = Fighting.placeOf(v_46.Position)
				else
					v_45 = nil
				end

				if v_46 and (v_45 == "Beginners" or v_45 == nil) then
					flag = false
					flag_2 = false
					amount = os.clock() + 1
				end
			elseif self == "Clear" then
				flag = false
				flag_2 = false
			end

			return {
				["Parent"] = nil,
				["frame"] = nil,
				["UIStroke"] = nil,
				["Color"] = nil,
				["Thickness"] = nil,
				["Enum"] = nil,
				["ApplyStrokeMode"] = nil,
				["Leg"] = flag_3,
				["Locked"] = CameraLock.place(),
				["Near"] = flag_4,
				["Promoted"] = flag,
				["CardWanted"] = flag_2,
				["Card"] = flag_5,
				["Marker"] = table.clone(state_table)
			}
		end
		StudioGuideInput.OnInvoke = OnInvoke

		StudioGuideInput.Parent = ReplicatedStorage
	end
end
v_3.start = start

return v_3
