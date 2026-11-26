-- [[ game.StarterPlayer.StarterPlayerScripts.Client.PadCursor ]]
-- Decompiled with x2125.xyz
local GamepadService = game:GetService("GamepadService")
local GuiService = game:GetService("GuiService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local InputMode = require(script.Parent.InputMode)
local Keybinds = require(script.Parent.Keybinds)
local UIState = require(script.Parent.UIState)
local color = Color3.fromRGB(196, 30, 34)
local state_table = {
	["Enabled"] = nil,
	["drawn"] = nil,
	["PlayerGui"] = nil,
	["FindFirstChildOfClass"] = nil,
	["DPadUp"] = Vector2.new(0, -1),
	["DPadDown"] = Vector2.new(0, 1),
	["DPadLeft"] = Vector2.new(-1, 0),
	["DPadRight"] = Vector2.new(1, 0)
}
local v_1 = {}
local localPlayer = Players.LocalPlayer
local zero = Vector2.zero
local zero_2 = Vector2.zero
local stateTableTable = nil
local flag = nil
local flag_2 = false
local flag_3 = nil
local param = nil
local Step = nil
local entry = setmetatable({}, {
	["onTop"] = "k"
})
local entryTable = {}
local PadCursorBlank = nil
local param_2 = nil
local Enabled = nil
local AbsolutePosition = nil
local uiStyle = nil
local collection = {}
local v_u_2 = nil
local param_3 = nil
local amount = 0
local flag_4 = true
local amount_2 = 0
local amount_3 = 0
local amount_4 = (-1 / 0)

local function shaped(delta: userdata) --[[ Line: 155 ]]
	local Magnitude = delta.Magnitude

	if Magnitude < 0.15 then
		return Vector2.zero
	end

	local value = delta / Magnitude
	local value_2 = (Magnitude - 0.15) / 0.85
	return value * math.min(value_2, 1) ^ 1.5
end

local function position() --[[ Line: 164 ]]
	return nil
end
v_1.position = position

local function setBack(self: (...any) -> ...any) --[[ Line: 169 ]]
	--[[
	Upvalues:
		[1] = param_2
	--]]
	param_2 = self
end
v_1.setBack = setBack

local function rectOf(AbsolutePosition_2: userdata) --[[ Line: 175 ]]
	local Parent = AbsolutePosition_2.Parent

	if AbsolutePosition_2:GetAttribute("PadSpan") and (Parent and Parent:IsA("GuiObject")) then
		return Parent.AbsolutePosition, Parent.AbsolutePosition + Parent.AbsoluteSize
	else
		return AbsolutePosition_2.AbsolutePosition, AbsolutePosition_2.AbsolutePosition + AbsolutePosition_2.AbsoluteSize
	end
end

local function middleOf(AbsolutePosition_3: userdata) --[[ Line: 183 ]]
	return AbsolutePosition_3.AbsolutePosition + AbsolutePosition_3.AbsoluteSize / 2
end

local function drawn(Parent_2: userdata) --[[ Line: 189 ]]
	while Parent_2 do
		if Parent_2:IsA("GuiObject") then
			if not Parent_2.Visible then
				return false
			end
		elseif Parent_2:IsA("ScreenGui") then
			local Enabled_2 = Parent_2.Enabled

			if Enabled_2 then
				local v_3 = Parent_2.Parent ~= nil
			end

			return Enabled_2
		end

		Parent_2 = Parent_2.Parent
	end

	return false
end

local function onTop(AbsolutePosition_4: userdata) --[[ Line: 207 ]]
	--[[
	Upvalues:
		[1] = localPlayer
	--]]
	local gui = localPlayer:FindFirstChildOfClass("PlayerGui")

	if gui == nil then
		return false
	end

	local X = AbsolutePosition_4.AbsolutePosition + AbsolutePosition_4.AbsoluteSize / 2

	for index, Active in gui:GetGuiObjectsAtPosition(X.X, X.Y) do
		if Active == AbsolutePosition_4 then
			return true
		end

		if not (Active:IsA("GuiButton") or (Active:IsA("TextBox") or Active.Active)) then
			continue
		end

		return Active:IsDescendantOf(AbsolutePosition_4)
	end

	return false
end

local function gather() --[[ Line: 225 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = GuiService
		[3] = Enabled
		[4] = onTop
	--]]
	local gui_2 = localPlayer:FindFirstChildOfClass("PlayerGui")
	local camera = workspace.CurrentCamera

	if gui_2 == nil or camera == nil then
		return {}
	end

	local ViewportSize = camera.ViewportSize
	local Y = GuiService:GetGuiInset()
	local collectionTable = {}

	local function walk(param_4: userdata, param_5: userdata, X_2: userdata, X_3: userdata, flag_5: userdata?) --[[ Line: 234 ]]
		--[[
		Upvalues:
			[1] = ViewportSize
			[2] = collectionTable
			[3] = walk
		--]]
		for index_2, gui_3 in param_4:GetChildren() do
			if gui_3:IsA("GuiObject") then
				if gui_3.Visible then
					local AbsolutePosition_5 = gui_3.AbsolutePosition
					local v_4 = gui_3.AbsoluteSize
					local X_4, flag_6, AbsolutePosition_6, v_5

					if (gui_3:IsA("GuiButton") or gui_3:IsA("TextBox")) and (gui_3.Selectable and (not gui_3:GetAttribute("PadSkip") and (v_4.X > 3 and (v_4.Y > 3 and v_4.X * v_4.Y < ViewportSize.X * ViewportSize.Y * 0.5)))) then
						X_4 = AbsolutePosition_5 + v_4 / 2

						if X_4.X >= X_2.X and (X_4.X <= X_3.X and X_4.Y >= X_2.Y) then
							flag_6 = X_4.Y <= X_3.Y
						else
							flag_6 = false
						end

						if flag_6 or flag_5 then
							local Parent_3 = gui_3.Parent

							if gui_3:GetAttribute("PadSpan") and (Parent_3 and Parent_3:IsA("GuiObject")) then
								AbsolutePosition_6 = Parent_3.AbsolutePosition
								v_5 = Parent_3.AbsolutePosition + Parent_3.AbsoluteSize
							else
								AbsolutePosition_6 = gui_3.AbsolutePosition
								v_5 = gui_3.AbsolutePosition + gui_3.AbsoluteSize
							end

							table.insert(collectionTable, {
								["middleOf"] = nil,
								["Visible"] = nil,
								["ScreenGui"] = nil,
								["Enabled"] = nil,
								["drawn"] = nil,
								["PlayerGui"] = nil,
								["Object"] = gui_3,
								["Min"] = AbsolutePosition_6,
								["Max"] = v_5,
								["Scroller"] = flag_5,
								["Hidden"] = not flag_6,
								["Screen"] = param_5
							})
						end
					end

					local v_6

					if gui_3.ClipsDescendants or gui_3:IsA("ScrollingFrame") then
						X_4 = math.max(X_2.X, AbsolutePosition_5.X)
						v_6 = Vector2.new(X_4, (math.max(X_2.Y, AbsolutePosition_5.Y)))
						local v_7 = AbsolutePosition_5.X + v_4.X
						X_4 = math.min(X_3.X, v_7)
						v_7 = AbsolutePosition_5.Y + v_4.Y
						local vector2 = Vector2.new(X_4, (math.min(X_3.Y, v_7)))
					else
						v_4 = X_3
						v_6 = X_2
					end

					if gui_3:IsA("ScrollingFrame") then
						v_5 = gui_3
					else
						v_5 = flag_5
					end

					walk(gui_3, param_5, v_6, v_4, v_5)
				end
			elseif gui_3:IsA("Folder") then
				walk(gui_3, param_5, X_2, X_3, flag_5)
			end
		end
	end

	for index_3, Enabled_3 in gui_2:GetChildren() do
		if not Enabled_3:IsA("ScreenGui") or (not Enabled_3.Enabled or Enabled_3 == Enabled) then
			continue
		end

		walk(Enabled_3, Enabled_3, Vector2.new(0, -Y.Y), Vector2.new(ViewportSize.X, ViewportSize.Y - Y.Y), nil)
	end

	local entryState = {}

	local function open(AbsoluteWindowSize: userdata) --[[ Line: 275 ]]
		--[[
		Upvalues:
			[1] = entryState
			[2] = gui_2
		--]]
		if entryState[AbsoluteWindowSize] == nil then
			local X_5 = AbsoluteWindowSize.AbsolutePosition + AbsoluteWindowSize.AbsoluteWindowSize / 2

			for index_4, Active_2 in gui_2:GetGuiObjectsAtPosition(X_5.X, X_5.Y) do
				if Active_2 == AbsoluteWindowSize or Active_2:IsDescendantOf(AbsoluteWindowSize) then
					local flag_7 = true
					break
				end

				if not (Active_2:IsA("GuiButton") or (Active_2:IsA("TextBox") or Active_2.Active)) then
					continue
				end

				break
			end

			entryState[AbsoluteWindowSize] = false
		end

		return entryState[AbsoluteWindowSize]
	end

	local v_8 = {}

	for index_5, collection_2 in collectionTable do
		local flag_8

		if collection_2.Hidden then
			if collection_2.Scroller == nil then
				flag_8 = false
			else
				flag_8 = open(collection_2.Scroller)
			end
		else
			flag_8 = onTop(collection_2.Object)
		end

		if not flag_8 then
			continue
		end

		table.insert(v_8, collection_2)
	end

	return v_8
end

local function score(X_6: userdata, X_7: userdata, X_8: userdata, X_9: userdata, X_10: userdata) --[[ Line: 310 ]]
	local X_11 = (X_8 + X_9) / 2 - (X_6 + X_7) / 2
	local value_3, v_9, value_4, v_10, value_5

	if X_10.X == 0 then
		value_3 = X_11.Y * X_10.Y

		if X_10.Y > 0 then
			v_9 = X_8.Y - X_7.Y
		else
			v_9 = X_6.Y - X_9.Y
		end

		value_4 = X_8.X - X_7.X
		v_10 = X_6.X - X_9.X
		value_5 = math.max(0, value_4, v_10)
		value_4 = math.abs(X_11.X)
	else
		value_3 = X_11.X * X_10.X

		if X_10.X > 0 then
			v_9 = X_8.X - X_7.X
		else
			v_9 = X_6.X - X_9.X
		end

		v_10 = X_8.Y - X_7.Y
		local v_11 = X_6.Y - X_9.Y
		value_5 = math.max(0, v_10, v_11)
		value_4 = math.abs(X_11.Y)
	end

	if value_3 <= 1 then
		return nil
	else
		value_3 = math.max(v_9, 0)

		if value_3 * 2 + 30 < value_5 then
			return nil
		else
			return value_3 + value_5 * 2.5 + value_4 * 0.05
		end
	end
end

local function reveal(AbsolutePosition_7: userdata, AbsoluteCanvasSize: userdata?) --[[ Line: 335 ]]
	if AbsoluteCanvasSize ~= nil then
		local v_12 = AbsolutePosition_7.Parent
		local AbsolutePosition_8, Y_2

		if AbsolutePosition_7:GetAttribute("PadSpan") and (v_12 and v_12:IsA("GuiObject")) then
			AbsolutePosition_8 = v_12.AbsolutePosition
			Y_2 = v_12.AbsolutePosition + v_12.AbsoluteSize
		else
			AbsolutePosition_8 = AbsolutePosition_7.AbsolutePosition
			Y_2 = AbsolutePosition_7.AbsolutePosition + AbsolutePosition_7.AbsoluteSize
		end

		v_12 = AbsoluteCanvasSize.AbsolutePosition.Y
		local value_6 = v_12 + AbsoluteCanvasSize.AbsoluteWindowSize.Y

		if AbsolutePosition_8.Y < v_12 + 8 then
			local value_7 = AbsolutePosition_8.Y - (v_12 + 8)
		elseif Y_2.Y > value_6 - 8 then
			local value_7 = Y_2.Y - (value_6 - 8)
		end

		if 0 ~= 0 then
			value_6 = AbsoluteCanvasSize.AbsoluteCanvasSize.Y - AbsoluteCanvasSize.AbsoluteWindowSize.Y
			Y_2 = math.max(value_6, 0)
			local v_13 = AbsoluteCanvasSize.CanvasPosition.Y + value_7
			AbsoluteCanvasSize.CanvasPosition = Vector2.new(AbsoluteCanvasSize.CanvasPosition.X, (math.clamp(v_13, 0, Y_2)))
		end
	end
end

local function endAdjust() --[[ Line: 354 ]]
	--[[
	Upvalues:
		[1] = Step
	--]]
	local Hold = Step
	Step = nil

	if Hold and Hold.Hold then
		task.spawn(Hold.Hold, false)
	end
end

local function remember(flag_9: userdata?) --[[ Line: 362 ]]
	--[[
	Upvalues:
		[1] = entryTable
	--]]
	if flag_9 ~= nil then
		local flag_10 = table.find(entryTable, flag_9)

		if flag_10 then
			table.remove(entryTable, flag_10)
		end

		table.insert(entryTable, flag_9)

		while #entryTable > 8 do
			table.remove(entryTable, 1)
		end
	end
end

local function highlight(flag_11: userdata?, param_6: userdata?) --[[ Line: 376 ]]
	--[[
	Upvalues:
		[1] = flag_3
		[2] = Step
		[3] = remember
		[4] = param
		[5] = amount_2
		[6] = PadCursorBlank
		[7] = reveal
	--]]
	if flag_11 ~= flag_3 then
		local PadCursorBlank_2 = Step
		Step = nil

		if PadCursorBlank_2 and PadCursorBlank_2.Hold then
			task.spawn(PadCursorBlank_2.Hold, false)
		end

		remember(flag_3)
		flag_3 = flag_11
		param = param_6

		if flag_11 == nil then
			amount_2 = os.clock() + 0.1
		end

		if flag_11 then
			if PadCursorBlank == nil then
				PadCursorBlank_2 = Instance.new("Frame")
				PadCursorBlank_2.Name = "PadCursorBlank"
				PadCursorBlank_2.BackgroundTransparency = 1
				PadCursorBlank_2.BorderSizePixel = 0
				PadCursorBlank_2.Size = UDim2.fromOffset(0, 0)
				PadCursorBlank = PadCursorBlank_2
			end

			flag_11.SelectionImageObject = PadCursorBlank
			flag_11.NextSelectionUp = flag_11
			flag_11.NextSelectionDown = flag_11
			flag_11.NextSelectionLeft = flag_11
			flag_11.NextSelectionRight = flag_11
			reveal(flag_11, param_6)
		end
	end
end

local function first(collectionState) --[[ Line: 404 ]]
	--[[
	Upvalues:
		[1] = entryTable
	--]]
	if #collectionState == 0 then
		return nil
	end

	local MinTable = {}

	for index_6, collection_3 in collectionState do
		MinTable[collection_3.Screen] = (MinTable[collection_3.Screen] or 0) + 1
	end

	local DisplayOrder = nil

	for DisplayOrder_2, collection_4 in MinTable do
		if DisplayOrder ~= nil and (MinTable[DisplayOrder] >= collection_4 and (collection_4 ~= MinTable[DisplayOrder] or DisplayOrder_2.DisplayOrder <= DisplayOrder.DisplayOrder)) then
			continue
		end

		DisplayOrder = DisplayOrder_2
	end

	for index_7 = #entryTable, 1, -1 do
		for index_8, collection_5 in collectionState do
			if collection_5.Object ~= entryTable[index_7] or collection_5.Screen ~= DisplayOrder then
				continue
			end

			return collection_5
		end
	end

	for index_9, collection_6 in collectionState do
		if collection_6.Screen ~= DisplayOrder or collection_6.Hidden then
			continue
		end

		if MinTable == nil or collection_6.Min.Y < MinTable.Min.Y - 4 then
			MinTable = collection_6
		else
			local flag_12 = collection_6.Min.Y - MinTable.Min.Y

			if math.abs(flag_12) <= 4 and collection_6.Min.X < MinTable.Min.X then
				MinTable = collection_6
			end
		end
	end

	return nil or collectionState[1]
end

local function move(param_7: userdata) --[[ Line: 439 ]]
	--[[
	Upvalues:
		[1] = gather
		[2] = flag_3
		[3] = drawn
		[4] = first
		[5] = highlight
		[6] = score
	--]]
	local collection_7 = gather()
	local AbsolutePosition_9 = flag_3
	local Scroller, v_14, v_15, v_16

	if AbsolutePosition_9 == nil or not drawn(AbsolutePosition_9) then
		Scroller = first(collection_7)

		if Scroller then
			v_15 = Scroller.Object
		else
			v_15 = nil
		end

		if Scroller then
			v_16 = Scroller.Scroller
		else
			v_16 = nil
		end

		highlight(v_15, v_16)
	else
		v_16 = AbsolutePosition_9.Parent

		if AbsolutePosition_9:GetAttribute("PadSpan") and (v_16 and v_16:IsA("GuiObject")) then
			v_15 = v_16.AbsolutePosition
			v_14 = v_16.AbsolutePosition + v_16.AbsoluteSize
		else
			v_15 = AbsolutePosition_9.AbsolutePosition
			v_14 = AbsolutePosition_9.AbsolutePosition + AbsolutePosition_9.AbsoluteSize
		end

		local flag_13 = (1 / 0)

		for index_10, collection_8 in collection_7 do
			if collection_8.Object == AbsolutePosition_9 then
				continue
			end

			local flag_14 = score(v_15, v_14, collection_8.Min, collection_8.Max, param_7)

			if flag_14 and flag_14 < flag_13 then
				Scroller = collection_8
				flag_13 = flag_14
			end
		end

		if nil then
			highlight(Scroller.Object, Scroller.Scroller)
		end
	end
end

local function toggleAdjust() --[[ Line: 464 ]]
	--[[
	Upvalues:
		[1] = flag_3
		[2] = entry
		[3] = amount_4
		[4] = Step
	--]]
	local Hold_2 = flag_3

	if Hold_2 then
		Hold_2 = entry[Hold_2]
	end

	if Hold_2 ~= nil and os.clock() - amount_4 >= 0.2 then
		amount_4 = os.clock()

		if Step then
			local Hold_3 = Step
			Step = nil

			if Hold_3 and Hold_3.Hold then
				task.spawn(Hold_3.Hold, false)
				return
			end
		else
			Step = Hold_2

			if Hold_2.Hold then
				task.spawn(Hold_2.Hold, true)
			end
		end
	end
end

local function adjuster(self_2: userdata, param_8: (...any) -> ...any, param_9: ((...any) -> ...any)?) --[[ Line: 484 ]]
	--[[
	Upvalues:
		[1] = entry
		[2] = flag_2
		[3] = flag_3
		[4] = InputMode
		[5] = toggleAdjust
	--]]
	entry[self_2] = {
		nil,
		["Magnitude"] = nil,
		["Step"] = param_8,
		["Hold"] = param_9
	}
	self_2.Activated:Connect(function() --[[ Line: 486 ]]
		--[[
		Upvalues:
			[1] = flag_2
			[2] = flag_3
			[3] = self_2
			[4] = InputMode
			[5] = toggleAdjust
		--]]
		if flag_2 and (flag_3 == self_2 and InputMode.isGamepad()) then
			toggleAdjust()
		end
	end)
end
v_1.adjuster = adjuster

local function isAdjusting() --[[ Line: 494 ]]
	--[[
	Upvalues:
		[1] = Step
	--]]
	return Step ~= nil
end
v_1.isAdjusting = isAdjusting

local function makeOverlay() --[[ Line: 498 ]]
	--[[
	Upvalues:
		[1] = color
		[2] = collection
		[3] = localPlayer
		[4] = Enabled
		[5] = AbsolutePosition
		[6] = uiStyle
	--]]
	local PadSelect = Instance.new("ScreenGui")
	PadSelect.Name = "PadSelect"
	PadSelect.ResetOnSpawn = false
	PadSelect.IgnoreGuiInset = true
	PadSelect.DisplayOrder = 250
	PadSelect.Enabled = false
	local Box = Instance.new("Frame")
	Box.Name = "Box"
	Box.BackgroundTransparency = 1
	Box.BorderSizePixel = 0
	Box.Active = false
	local uiStyle_2 = Instance.new("UIStroke")
	uiStyle_2.Color = color
	uiStyle_2.Thickness = 2
	uiStyle_2.LineJoinMode = Enum.LineJoinMode.Miter
	uiStyle_2.Parent = Box

	for index_11, entry_2 in { "‹", "›" } do
		local label = Instance.new("TextLabel")
		label.Name = index_11 == 1 and "Less" or "More"
		label.BackgroundTransparency = 1
		label.Text = entry_2
		label.Font = Enum.Font.GothamBold
		label.TextSize = 22
		label.TextColor3 = color
		label.Size = UDim2.fromOffset(16, 24)
		label.AnchorPoint = Vector2.new(index_11 == 1 and 1 or 0, 0.5)
		label.Position = UDim2.new(index_11 == 1 and 0 or 1, index_11 == 1 and -6 or 6, 0.5, -2)
		label.Visible = false
		label.Parent = Box
		collection[index_11] = label
	end

	Box.Parent = PadSelect
	PadSelect.Parent = localPlayer:WaitForChild("PlayerGui")
	Enabled = PadSelect
	AbsolutePosition = Box
	uiStyle = uiStyle_2
end

local function drawBox() --[[ Line: 536 ]]
	--[[
	Upvalues:
		[1] = Enabled
		[2] = AbsolutePosition
		[3] = uiStyle
		[4] = flag_3
		[5] = flag_2
		[6] = drawn
		[7] = param
		[8] = GuiService
		[9] = Step
		[10] = collection
	--]]
	if Enabled == nil or (AbsolutePosition == nil or uiStyle == nil) then
		return
	else
		local X_12 = flag_2

		if X_12 then
			if gui_4 == nil then
				X_12 = false
			else
				X_12 = drawn(gui_4)
			end
		end

		local v_17 = Vector2.zero
		local zero_3 = Vector2.zero

		if X_12 and flag_3 then
			local v_18 = gui_4.Parent

			if gui_4:GetAttribute("PadSpan") and (v_18 and v_18:IsA("GuiObject")) then
				v_17 = v_18.AbsolutePosition
				local v_19 = v_18.AbsolutePosition + v_18.AbsoluteSize
			else
				v_17 = gui_4.AbsolutePosition
				local v_20 = gui_4.AbsolutePosition + gui_4.AbsoluteSize
			end

			local gui_4 = param

			if gui_4 and gui_4.Parent then
				v_18 = gui_4.AbsolutePosition.Y
				local value_8 = v_18 + gui_4.AbsoluteWindowSize.Y

				if zero_3.Y < v_18 + 2 or v_17.Y > value_8 - 2 then
					X_12 = false
				end
			end
		end

		if v_2.Enabled ~= X_12 then
			v_2.Enabled = X_12
		end

		if X_12 then
			X_12 = GuiService:GetGuiInset()
			v_23.Position = UDim2.fromOffset(v_17.X - 4 + X_12.X, v_17.Y - 4 + X_12.Y)
			v_23.Size = UDim2.fromOffset(zero_3.X - v_17.X + 8, zero_3.Y - v_17.Y + 8)
			local v_21 = Step ~= nil
			v_27.Thickness = v_21 and 3 or 2

			for index_12, collection_9 in collection do
				collection_9.Visible = v_21
			end
		end
	end
end

local function isActive() --[[ Line: 571 ]]
	--[[
	Upvalues:
		[1] = InputMode
		[2] = UIState
		[3] = GuiService
	--]]
	local flag_15 = InputMode.isGamepad()

	if flag_15 then
		if UIState.ShowCursor == true then
			flag_15 = not GuiService.MenuIsOpen
		else
			flag_15 = false
		end
	end

	return flag_15
end

local function letGo() --[[ Line: 575 ]]
	--[[
	Upvalues:
		[1] = flag_2
		[2] = Step
		[3] = v_u_2
		[4] = param_3
		[5] = InputMode
		[6] = GuiService
		[7] = remember
		[8] = flag_3
		[9] = param
		[10] = drawBox
	--]]
	if flag_2 then
		flag_2 = false
		local Hold_4 = Step
		Step = nil

		if Hold_4 and Hold_4.Hold then
			task.spawn(Hold_4.Hold, false)
		end

		v_u_2 = nil
		param_3 = nil
		InputMode.setPadPointer(nil, false)

		if GuiService.SelectedObject ~= nil then
			GuiService.SelectedObject = nil
		end

		remember(flag_3)
		flag_3 = nil
		param = nil
		drawBox()
	end
end

local function scrollList() --[[ Line: 593 ]]
	--[[
	Upvalues:
		[1] = param
		[2] = localPlayer
		[3] = drawn
	--]]
	local gui_5 = param

	if gui_5 and (gui_5.Parent and gui_5.AbsoluteCanvasSize.Y > gui_5.AbsoluteWindowSize.Y + 1) then
		return gui_5
	end

	gui_5 = localPlayer:FindFirstChildOfClass("PlayerGui")
	local flag_16 = 0

	if gui_5 then
		for index_13, AbsoluteCanvasSize_2 in gui_5:GetDescendants() do
			if not AbsoluteCanvasSize_2:IsA("ScrollingFrame") or AbsoluteCanvasSize_2.AbsoluteCanvasSize.Y <= AbsoluteCanvasSize_2.AbsoluteWindowSize.Y + 1 then
				continue
			end

			local flag_17 = AbsoluteCanvasSize_2.AbsoluteWindowSize.X * AbsoluteCanvasSize_2.AbsoluteWindowSize.Y

			if flag_16 < flag_17 and drawn(AbsoluteCanvasSize_2) then
				local AbsoluteCanvasSize_3 = AbsoluteCanvasSize_2
				flag_16 = flag_17
			end
		end
	end

	return nil
end

local amount_5 = 0

local function noRobloxCursor() --[[ Line: 617 ]]
	--[[
	Upvalues:
		[1] = GamepadService
		[2] = InputMode
		[3] = amount_5
	--]]
	local function v_22() --[[ Line: 618 ]]
		--[[
		Upvalues:
			[1] = GamepadService
		--]]
		return GamepadService.GamepadCursorEnabled
	end

	local flag_18, flag_25 = pcall(v_22)
	local flag_19 = not flag_18 and InputMode.isGamepad()

	if flag_19 then
		flag_19 = amount_5 <= os.clock()
	end

	if flag_18 and flag_25 or flag_19 then
		amount_5 = os.clock() + 0.5

		local function v_24() --[[ Line: 627 ]]
			--[[
			Upvalues:
				[1] = GamepadService
			--]]
			GamepadService:DisableGamepadCursor()
		end

		pcall(v_24)
	end
end

local function update(self_3: number) --[[ Line: 633 ]]
	--[[
	Upvalues:
		[1] = noRobloxCursor
		[2] = InputMode
		[3] = UIState
		[4] = GuiService
		[5] = flag_2
		[6] = Step
		[7] = v_u_2
		[8] = param_3
		[9] = remember
		[10] = flag_3
		[11] = param
		[12] = drawBox
		[13] = amount_2
		[14] = UserInputService
		[15] = Keybinds
		[16] = drawn
		[17] = amount_3
		[18] = onTop
		[19] = first
		[20] = gather
		[21] = highlight
		[22] = stateTableTable
		[23] = zero
		[24] = flag_4
		[25] = amount
		[26] = move
		[27] = flag
		[28] = zero_2
		[29] = scrollList
	--]]
	noRobloxCursor()
	local Y_3 = InputMode.isGamepad()

	if Y_3 then
		if UIState.ShowCursor == true then
			Y_3 = not GuiService.MenuIsOpen
		else
			Y_3 = false
		end
	end

	local v_25

	if Y_3 then
		Y_3 = os.clock()

		if not flag_2 then
			flag_2 = true
			amount_2 = Y_3 + 0.1
		end

		local flag_20 = UserInputService:GetFocusedTextBox() ~= nil and true or Keybinds.isCapturing()
		local v_26

		if flag_3 and Step == nil then
			if Magnitude_2.Parent == nil or not drawn(Magnitude_2) then
				if flag_3 ~= nil then
					v_26 = Step
					Step = nil

					if v_26 and v_26.Hold then
						task.spawn(v_26.Hold, false)
					end

					remember(flag_3)
					flag_3 = nil
					param = nil
					amount_2 = os.clock() + 0.1
				end
			elseif amount_3 <= Y_3 then
				amount_3 = Y_3 + 0.25
				v_26 = param

				if v_26 and v_26.Parent then
					local v_36 = (Magnitude_2.AbsolutePosition + Magnitude_2.AbsoluteSize / 2).Y

					if v_26.AbsolutePosition.Y <= v_36 then
						v_25 = v_36 <= v_26.AbsolutePosition.Y + v_26.AbsoluteWindowSize.Y
					else
						v_25 = false
					end
				else
					v_25 = true
				end

				if v_25 and (not onTop(Magnitude_2) and flag_3 ~= nil) then
					v_25 = Step
					Step = nil

					if v_25 and v_25.Hold then
						task.spawn(v_25.Hold, false)
					end

					remember(flag_3)
					flag_3 = nil
					param = nil
					amount_2 = os.clock() + 0.1
				end
			end
		end

		if flag_3 == nil and (not flag_20 and amount_2 <= Y_3) then
			amount_2 = Y_3 + 0.12
			v_25 = first((gather()))

			if v_25 then
				highlight(v_25.Object, v_25.Scroller)
			end
		end

		v_25 = stateTableTable or zero

		if flag_20 then
			v_u_2 = nil
			param_3 = nil
		elseif Step then
			local Magnitude_2 = v_25.Magnitude

			if Magnitude_2 < 0.15 then
				local v_36 = Vector2.zero
			else
				v_26 = v_25 / Magnitude_2
				local v_40 = (Magnitude_2 - 0.15) / 0.85
				local v_36 = v_26 * math.min(v_40, 1) ^ 1.5
			end

			if v_36 ~= Vector2.zero then
				Step.Step(Vector2.new(v_36.X, -v_36.Y), self_3, false)
			end

			flag_4 = v_25.Magnitude < 0.3

			if v_u_2 and (param_3 ~= "Stick" and amount <= Y_3) then
				amount = Y_3 + 0.13
				Step.Step(v_u_2, 0, true)
			end
		else
			local v_36 = v_25.Magnitude

			if v_36 < 0.3 then
				flag_4 = true

				if param_3 == "Stick" then
					v_u_2 = nil
					param_3 = nil
				end
			elseif v_36 >= 0.55 and (flag_4 or param_3 == "Stick") then
				local v_40 = math.abs(v_25.X)
				v_36 = v_25.Y

				if math.abs(v_36) < v_40 then
					v_26 = Vector2.new(math.sign(v_25.X), 0)
				else
					v_26 = Vector2.new(0, -math.sign(v_25.Y))
				end

				if flag_4 or v_26 ~= v_u_2 then
					flag_4 = false
					v_u_2 = v_26
					param_3 = "Stick"
					amount = Y_3 + 0.4
					move(v_26)
				end
			end

			if v_u_2 and amount <= Y_3 then
				amount = Y_3 + 0.13
				move(v_u_2)
			end
		end

		Y_3 = flag

		if not Y_3 then
			local v_40 = zero_2.Magnitude

			if v_40 < 0.15 then
				local v_36 = Vector2.zero
			else
				local value_9 = v_26 / v_40
				v_26 = (v_40 - 0.15) / 0.85
				local v_36 = value_9 * math.min(v_26, 1) ^ 1.5
			end

			Y_3 = v_36.Y
		end

		local v_36 = Y_3 ~= 0 and (not flag_20 and scrollList())

		if v_36 then
			local v_37 = v_36.AbsoluteCanvasSize.Y - v_36.AbsoluteWindowSize.Y
			local v_38 = math.max(v_37, 0)
			local v_40 = v_36.CanvasPosition.Y - Y_3 * 900 * self_3
			v_36.CanvasPosition = Vector2.new(v_36.CanvasPosition.X, (math.clamp(v_40, 0, v_38)))
		end

		local v_40 = flag_3

		if GuiService.SelectedObject ~= v_40 then
			GuiService.SelectedObject = v_40
		end

		local camera_2 = workspace.CurrentCamera

		if camera_2 then
			local ViewportSize_2 = camera_2.ViewportSize
		else
			local vector2_2 = Vector2.new(1280, 720)
		end

		if v_40 then
			v_26 = v_40.AbsolutePosition + v_40.AbsoluteSize / 2 + GuiService:GetGuiInset()
		else
			v_26 = v_36 / 2
		end

		InputMode.setPadPointer(v_26, false)
		drawBox()
	else
		if flag_2 then
			flag_2 = false
			v_25 = Step
			Step = nil

			if v_25 and v_25.Hold then
				task.spawn(v_25.Hold, false)
			end

			v_u_2 = nil
			param_3 = nil
			InputMode.setPadPointer(nil, false)

			if GuiService.SelectedObject ~= nil then
				GuiService.SelectedObject = nil
			end

			remember(flag_3)
			flag_3 = nil
			param = nil
			drawBox()
		end

		if GuiService.SelectedObject ~= nil and (InputMode.isGamepad() and not GuiService.MenuIsOpen) then
			GuiService.SelectedObject = nil
		end
	end
end
v_1.update = update

local function press(param_10: string) --[[ Line: 737 ]]
	--[[
	Upvalues:
		[1] = state_table
		[2] = flag_2
		[3] = UserInputService
		[4] = Keybinds
		[5] = v_u_2
		[6] = param_3
		[7] = amount
		[8] = Step
		[9] = move
	--]]
	local flag_21 = state_table[param_10]

	if flag_21 == nil or (not flag_2 or (UserInputService:GetFocusedTextBox() ~= nil or Keybinds.isCapturing())) then
		return
	else
		v_u_2 = flag_21
		param_3 = param_10
		amount = os.clock() + 0.4

		if Step then
			Step.Step(flag_21, 0, true)
		else
			move(flag_21)
		end
	end
end

local function pressBack() --[[ Line: 751 ]]
	--[[
	Upvalues:
		[1] = flag_2
		[2] = Keybinds
		[3] = Step
		[4] = amount_4
		[5] = param_2
	--]]
	if flag_2 and not Keybinds.isCapturing() then
		if Step then
			local Hold_5 = Step
			Step = nil

			if Hold_5 and Hold_5.Hold then
				task.spawn(Hold_5.Hold, false)
			end

			amount_4 = os.clock()
		elseif param_2 then
			param_2()
		end
	else
		return
	end
end

local function start() --[[ Line: 763 ]]
	--[[
	Upvalues:
		[1] = GuiService
		[2] = makeOverlay
		[3] = GamepadService
		[4] = noRobloxCursor
		[5] = UserInputService
		[6] = InputMode
		[7] = zero
		[8] = zero_2
		[9] = v_u_2
		[10] = param_3
		[11] = flag_2
		[12] = UIState
		[13] = amount_2
		[14] = state_table
		[15] = press
		[16] = toggleAdjust
		[17] = Keybinds
		[18] = Step
		[19] = amount_4
		[20] = param_2
		[21] = RunService
		[22] = stateTableTable
		[23] = flag
		[24] = gather
		[25] = highlight
		[26] = flag_3
		[27] = entry
		[28] = AbsolutePosition
		[29] = Enabled
		[30] = ReplicatedStorage
	--]]
	local function v_41() --[[ Line: 764 ]]
		--[[
		Upvalues:
			[1] = GuiService
		--]]
		GuiService.AutoSelectGuiEnabled = false
	end

	pcall(v_41)
	task.spawn(makeOverlay)

	local function v_42() --[[ Line: 768 ]]
		--[[
		Upvalues:
			[1] = GamepadService
			[2] = noRobloxCursor
		--]]
		GamepadService:GetPropertyChangedSignal("GamepadCursorEnabled"):Connect(noRobloxCursor)
	end

	pcall(v_42)
	noRobloxCursor()
	UserInputService.InputChanged:Connect(function(input) --[[ Line: 772 ]]
		--[[
		Upvalues:
			[1] = InputMode
			[2] = zero
			[3] = zero_2
		--]]
		if InputMode.isPadInput(input) then
			if input.KeyCode == Enum.KeyCode.Thumbstick1 then
				local vector2_3 = Vector2.new(input.Position.X, input.Position.Y)
			elseif input.KeyCode == Enum.KeyCode.Thumbstick2 then
				local vector2_4 = Vector2.new(input.Position.X, input.Position.Y)
			end
		else
			return
		end
	end)
	UserInputService.GamepadDisconnected:Connect(function() --[[ Line: 782 ]]
		--[[
		Upvalues:
			[1] = zero
			[2] = zero_2
			[3] = v_u_2
			[4] = param_3
		--]]
		zero = Vector2.zero
		zero_2 = Vector2.zero
		v_u_2 = nil
		param_3 = nil
	end)
	UserInputService.InputBegan:Connect(function(input_2) --[[ Line: 786 ]]
		--[[
		Upvalues:
			[1] = InputMode
			[2] = flag_2
			[3] = UIState
			[4] = GuiService
			[5] = amount_2
			[6] = state_table
			[7] = press
			[8] = toggleAdjust
			[9] = Keybinds
			[10] = Step
			[11] = amount_4
			[12] = param_2
		--]]
		if InputMode.isPadInput(input_2) then
			local v_43

			if not flag_2 then
				v_43 = InputMode.isGamepad()

				if v_43 then
					if UIState.ShowCursor == true then
						v_43 = not GuiService.MenuIsOpen
					else
						v_43 = false
					end
				end

				if v_43 then
					flag_2 = true
					amount_2 = os.clock() + 0.1
				end
			end

			if flag_2 then
				v_43 = input_2.KeyCode.Name

				if state_table[v_43] then
					press(v_43)
					return
				elseif input_2.KeyCode == Enum.KeyCode.ButtonA then
					toggleAdjust()
				elseif input_2.KeyCode == Enum.KeyCode.ButtonB and flag_2 then
					if Keybinds.isCapturing() then
						return
					end

					if Step then
						v_43 = Step
						Step = nil

						if v_43 and v_43.Hold then
							task.spawn(v_43.Hold, false)
						end

						amount_4 = os.clock()
						return
					end

					if param_2 then
						param_2()
					end
				end
			else
				return
			end
		else
			return
		end
	end)
	UserInputService.InputEnded:Connect(function(input_3) --[[ Line: 806 ]]
		--[[
		Upvalues:
			[1] = zero
			[2] = zero_2
			[3] = InputMode
			[4] = param_3
			[5] = v_u_2
		--]]
		local Name = input_3.UserInputType.Name

		if string.sub(Name, 1, 7) == "Gamepad" then
			if input_3.KeyCode == Enum.KeyCode.Thumbstick1 then
				zero = Vector2.zero
			elseif input_3.KeyCode == Enum.KeyCode.Thumbstick2 then
				zero_2 = Vector2.zero
			end
		end

		if InputMode.isPadInput(input_3) and param_3 == input_3.KeyCode.Name then
			v_u_2 = nil
			param_3 = nil
		end
	end)

	if RunService:IsStudio() then
		local StudioPadCursorInput = Instance.new("BindableFunction")
		StudioPadCursorInput.Name = "StudioPadCursorInput"

		local function getStateTable(self_4: string, flag_22, flag_23) --[[ Line: 824 ]]
			--[[
			Upvalues:
				[1] = press
				[2] = v_u_2
				[3] = param_3
				[4] = stateTableTable
				[5] = flag
				[6] = gather
				[7] = highlight
				[8] = flag_3
				[9] = entry
				[10] = toggleAdjust
				[11] = flag_2
				[12] = Keybinds
				[13] = Step
				[14] = amount_4
				[15] = param_2
				[16] = GuiService
				[17] = AbsolutePosition
				[18] = Enabled
			--]]
			local flag_24

			if self_4 == "Move" then
				local v_51 = {
					["Magnitude"] = "DPadUp",
					["zero"] = "DPadDown",
					["min"] = "DPadLeft",
					["position"] = "DPadRight"
				}

				if v_51[flag_22] then
					press(v_51[flag_22])
					v_u_2 = nil
					param_3 = nil
				end
			elseif self_4 == "Stick" then
				if (flag_22 or 0) == 0 and (flag_23 or 0) == 0 then
					local v_51 = nil
				else
					local v_51 = Vector2.new(flag_22 or 0, flag_23 or 0)
				end

				stateTableTable = v_51
			elseif self_4 == "Scroll" then
				if (flag_22 or 0) == 0 then
					flag_22 = nil
				end

				flag = flag_22
			elseif self_4 == "Select" then
				for index_14, Scroller_2 in gather() do
					if Scroller_2.Object:GetFullName() ~= flag_22 then
						continue
					end

					highlight(Scroller_2.Object, Scroller_2.Scroller)
				end
			elseif self_4 == "A" then
				local v_51 = flag_3

				if v_51 and entry[v_51] then
					toggleAdjust()
				end
			elseif self_4 == "B" then
				if flag_2 and not Keybinds.isCapturing() then
					if Step then
						local v_51 = Step
						Step = nil

						if v_51 and v_51.Hold then
							task.spawn(v_51.Hold, false)
						end

						amount_4 = os.clock()
					elseif param_2 then
						param_2()
					end
				end
			elseif self_4 == "List" then
				local v_51 = {}

				for index_15, Hidden in gather() do
					local v_50 = Hidden.Object:GetFullName()
					local stateTableState = Hidden.Hidden and " (scrolled out)" or ""
					table.insert(v_51, string.format("%s  [%d, %d to %d, %d]%s", v_50, Hidden.Min.X, Hidden.Min.Y, Hidden.Max.X, Hidden.Max.Y, stateTableState))
				end

				return v_51
			end

			local v_51 = flag_3
			local stateTableState = {
				["new"] = nil,
				["max"] = nil,
				["Folder"] = nil,
				["walk"] = nil,
				["AbsoluteWindowSize"] = nil,
				["open"] = nil,
				["Active"] = flag_2
			}

			if v_51 then
				flag_24 = v_51:GetFullName()
			else
				flag_24 = false
			end

			stateTableState.Selected = flag_24

			if v_51 == nil then
				flag_24 = false
			else
				flag_24 = entry[v_51] ~= nil
			end

			stateTableState.Slider = flag_24
			stateTableState.Adjusting = Step ~= nil

			if GuiService.SelectedObject then
				flag_24 = GuiService.SelectedObject:GetFullName()
			else
				flag_24 = false
			end

			stateTableState.RobloxSelected = flag_24
			stateTableState.Box = AbsolutePosition and (Enabled and Enabled.Enabled) and {
				AbsolutePosition.AbsolutePosition.X,
				AbsolutePosition.AbsolutePosition.Y,
				AbsolutePosition.AbsoluteSize.X,
				AbsolutePosition.AbsoluteSize.Y
			} or false
			return stateTableState
		end
		StudioPadCursorInput.OnInvoke = getStateTable

		StudioPadCursorInput.Parent = ReplicatedStorage
	end
end
v_1.start = start

return v_1
