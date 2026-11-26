-- [[ game.StarterPlayer.StarterPlayerScripts.Client.Cursor ]]
-- Decompiled with x2125.xyz
local GuiService = game:GetService("GuiService")
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local PadCursor = require(script.Parent.PadCursor)
local ScreenColour = require(script.Parent.ScreenColour)
local ScreenScale = require(script.Parent.ScreenScale)
local UIState = require(script.Parent.UIState)
local entry = {
	[Enum.UserInputType.Touch] = true,
	[Enum.UserInputType.Gamepad1] = true,
	[Enum.UserInputType.Gamepad2] = true,
	[Enum.UserInputType.Gamepad3] = true,
	[Enum.UserInputType.Gamepad4] = true
}
local v_1 = {}
local localPlayer = Players.LocalPlayer
local Cursor = nil
local Dot = nil
local color = Color3.new(1, 1, 1)
local MouseEnabled = UserInputService.MouseEnabled

local function colourAt(Keypoints: userdata, value: number) --[[ Line: 58 ]]
	local KeypointsTable = Keypoints.Keypoints

	for index = 2, #KeypointsTable do
		local Value = KeypointsTable[index]

		if value > Value.Time then
			continue
		end

		local Value_2 = KeypointsTable[index - 1]
		local amount = Value.Time - Value_2.Time

		if amount > 0 then
			local v_2 = (value - Value_2.Time) / amount
			amount = math.clamp(v_2, 0, 1)
		else
			amount = 1
		end

		return Value_2.Value:Lerp(Value.Value, amount)
	end

	return KeypointsTable[#KeypointsTable].Value
end

local function numberAt(Keypoints_2: userdata, value_2: number) --[[ Line: 71 ]]
	local KeypointsState = Keypoints_2.Keypoints

	for index_2 = 2, #KeypointsState do
		local Value_3 = KeypointsState[index_2]

		if value_2 > Value_3.Time then
			continue
		end

		local Value_4 = KeypointsState[index_2 - 1]
		local amount_2 = Value_3.Time - Value_4.Time
		local value_3 = Value_3.Value - Value_4.Value

		if amount_2 > 0 then
			local v_3 = (value_2 - Value_4.Time) / amount_2
			amount_2 = math.clamp(v_3, 0, 1)
		else
			amount_2 = 1
		end

		return Value_4.Value + value_3 * amount_2
	end

	return KeypointsState[#KeypointsState].Value
end

local function gradientAt(AbsolutePosition: userdata, Transparency: userdata, value_4: number, value_5: number) --[[ Line: 89 ]]
	--[[
	Upvalues:
		[1] = colourAt
		[2] = numberAt
	--]]
	local AbsoluteSize = AbsolutePosition.AbsoluteSize
	local X = AbsolutePosition.AbsolutePosition + AbsoluteSize / 2
	local value_6 = value_4 - X.X
	local value_7 = value_5 - X.Y
	local value_8 = math.rad(AbsolutePosition.AbsoluteRotation)
	local value_9 = math.cos(value_8)
	local value_10 = math.sin(value_8)
	value_8 = value_6 * value_9 + value_7 * value_10
	local value_11 = value_8 / math.max(AbsoluteSize.X, 1)
	local value_12 = value_7 * value_9 - value_6 * value_10
	local value_13 = value_12 / math.max(AbsoluteSize.Y, 1)
	local value_14 = math.rad(Transparency.Rotation)
	local Offset = Transparency.Offset
	value_7 = 0.5 + (value_11 - Offset.X) * math.cos(value_14) + (value_13 - Offset.Y) * math.sin(value_14)
	value_11 = math.clamp(value_7, 0, 1)
	return colourAt(Transparency.Color, value_11), numberAt(Transparency.Transparency, value_11)
end

local function guiBehind(value_15: number, value_16: number, param: userdata) --[[ Line: 105 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = GuiService
		[3] = Cursor
		[4] = gradientAt
	--]]
	local gui = localPlayer:FindFirstChildOfClass("PlayerGui")

	if gui == nil then
		return param
	end

	local B = GuiService:GetGuiInset()
	local v_4 = value_15 - B.X
	local v_5 = value_16 - B.Y
	local GetGuiObjectsAtPosition, entryTable = pcall(gui.GetGuiObjectsAtPosition, gui, v_4, v_5)

	if not GetGuiObjectsAtPosition then
		return param
	end

	for index_3 = #entryTable, 1, -1 do
		GetGuiObjectsAtPosition = entryTable[index_3]

		if GetGuiObjectsAtPosition.BackgroundTransparency >= 1 or GetGuiObjectsAtPosition:IsDescendantOf(Cursor) then
			continue
		end

		local uiStyle = GetGuiObjectsAtPosition:FindFirstChildOfClass("UIGradient")

		if uiStyle and uiStyle.Enabled then
			local B_2, v_7 = gradientAt(GetGuiObjectsAtPosition, uiStyle, v_4, v_5)
			local color_2 = Color3.new(B.R * B_2.R, B.G * B_2.G, B.B * B_2.B)
			local v_8 = 1 - (1 - gui) * (1 - v_7)
		end

		param = param:Lerp(GetGuiObjectsAtPosition.BackgroundColor3, 1 - GetGuiObjectsAtPosition.BackgroundTransparency)
	end

	return param
end

local function start() --[[ Line: 134 ]]
	--[[
	Upvalues:
		[1] = Cursor
		[2] = ScreenScale
		[3] = Dot
		[4] = color
		[5] = localPlayer
		[6] = UserInputService
		[7] = entry
		[8] = MouseEnabled
	--]]
	Cursor = Instance.new("ScreenGui")
	Cursor.Name = "Cursor"
	Cursor.ResetOnSpawn = false
	Cursor.IgnoreGuiInset = true
	Cursor.DisplayOrder = 1000
	ScreenScale.apply(Cursor)
	Dot = Instance.new("Frame")
	Dot.Name = "Dot"
	Dot.AnchorPoint = Vector2.new(0.5, 0.5)
	Dot.Size = UDim2.fromOffset(9, 9)
	Dot.BackgroundColor3 = color
	Dot.BorderSizePixel = 0
	Dot.Active = false
	Dot.Interactable = false
	Dot.Visible = false
	local uiStyle_2 = Instance.new("UICorner")
	uiStyle_2.CornerRadius = UDim.new(0.5, 0)
	uiStyle_2.Parent = Dot
	Dot.Parent = Cursor
	Cursor.Parent = localPlayer:WaitForChild("PlayerGui")
	UserInputService.LastInputTypeChanged:Connect(function(lastInputType) --[[ Line: 156 ]]
		--[[
		Upvalues:
			[1] = entry
			[2] = MouseEnabled
		--]]
		if entry[lastInputType] then
			local flag = false
		elseif lastInputType.Name:sub(1, 5) == "Mouse" then
			local flag_2 = true
		end
	end)
end
v_1.start = start

local function update(self: number) --[[ Line: 166 ]]
	--[[
	Upvalues:
		[1] = UserInputService
		[2] = Dot
		[3] = PadCursor
		[4] = UIState
		[5] = MouseEnabled
		[6] = GuiService
		[7] = guiBehind
		[8] = ScreenColour
		[9] = color
	--]]
	UserInputService.MouseIconEnabled = false

	if Dot == nil then
		return
	else
		local ViewportSize = PadCursor.position()
		local v_9 = UIState.ShowCursor and ((MouseEnabled or ViewportSize ~= nil) and not GuiService.MenuIsOpen)
		local Dot_2

		if v_9 then
			if ViewportSize == nil and UserInputService.MouseBehavior == Enum.MouseBehavior.LockCenter then
				v_9 = false
			else
				Dot_2 = UIState.HideUI and UIState.Playing

				if Dot_2 then
					Dot_2 = not UIState.inputBlocked()
				end

				v_9 = not Dot_2
			end
		end

		Dot.Visible = v_9

		if v_9 then
			v_9 = ViewportSize or UserInputService:GetMouseLocation()
			ViewportSize = workspace.CurrentCamera.ViewportSize
			Dot_2 = Dot
			local value_17 = v_9.X / math.max(ViewportSize.X, 1)
			Dot_2.Position = UDim2.fromScale(value_17, v_9.Y / math.max(ViewportSize.Y, 1))
			value_17 = guiBehind(v_9.X, v_9.Y, ScreenColour.behind(v_9.X, v_9.Y))
			v_9 = color
			local v_10 = ScreenColour.inverse(value_17)
			value_17 = -self * 18
			color = v_9:Lerp(v_10, 1 - math.exp(value_17))
			Dot.BackgroundColor3 = color
		end
	end
end
v_1.update = update

return v_1
