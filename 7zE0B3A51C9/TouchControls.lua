-- [[ game.StarterPlayer.StarterPlayerScripts.Client.TouchControls ]]
-- Decompiled with x2125.xyz
local GuiService = game:GetService("GuiService")
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Controls = require(Shared.Controls)
local Lang = require(Shared.Lang)
local Tutorial = require(Shared.Tutorial)
local HipSwap = require(Shared.HipSwap)
local CameraLock = require(script.Parent.CameraLock)
local Dash = require(script.Parent.Dash)
local Duels = require(script.Parent.Duels)
local Fly = require(script.Parent.Fly)
local FreeCam = require(script.Parent.FreeCam)
local InputMode = require(script.Parent.InputMode)
local Kick = require(script.Parent.Kick)
local Language = require(script.Parent.Language)
local ScreenScale = require(script.Parent.ScreenScale)
local SwordController = require(script.Parent.SwordController)
local TouchLook = require(script.Parent.TouchLook)
local UIState = require(script.Parent.UIState)
local NewDots = require(script.Parent.NewDots)
local INK = TouchLook.INK
local PAPER = TouchLook.PAPER
local RED = TouchLook.RED
local FONT = TouchLook.FONT
local state_table = {
	["PlayerGui"] = nil,
	["FindFirstChild"] = nil,
	["TouchGui"] = nil,
	["DASH"] = Vector2.new(-77, 0),
	["SHEATH"] = Vector2.new(-147, 0),
	["SWAP"] = Vector2.new(0, -84)
}
local stateTableState = {
	["Name"] = nil,
	["[Tt]humbstick"] = nil,
	["find"] = nil,
	["SECOND"] = Vector2.new(40, 84),
	["KICK"] = Vector2.new(104, 84),
	["DUEL"] = Vector2.new(168, 84)
}
local size = TouchLook.BUTTONS.MENU.Size
local vector2 = Vector2.new(-109, -29)
local t = Language.t
local capturedVar_u_1 = Lang.mark("Drag a button to move it. − and + resize the selected button.")
local localPlayer = Players.LocalPlayer
local editLayoutTable = {}
local TouchControls = nil
local UIScale = nil
local SECONDTable = {}
local param = nil
local param_2 = nil
local param_3 = nil
local flag = nil
local gui = nil
local amount = (-1 / 0)
local UserInputState = nil
local amount_2 = 0
local zero = Vector2.zero
local amount_3 = 0
local v_u_2 = Vector2.zero
local entry = {}
local flag_2 = false
local zero_2 = Vector2.zero
local collection = {}
local param_4 = false
local flag_3 = false
local stateTableData = {
	["End"] = (-1 / 0),
	["Cancel"] = nil,
	["At"] = Vector2.zero
}
local stateTableTable = nil
local capturedVar_u_3 = {}
local SizesTable = nil
local param_5 = nil
local state_table_2 = nil
local param_6 = nil
local state_table_3 = nil
local EditBar = nil
local collectionTable = {}

local function screenHeight() --[[ Line: 343 ]]
	local camera = workspace.CurrentCamera

	if not camera then
		return 390
	end

	return math.max(camera.ViewportSize.Y, 1)
end

local function screenWidth() --[[ Line: 348 ]]
	local camera_2 = workspace.CurrentCamera

	if not camera_2 then
		return 780
	end

	return math.max(camera_2.ViewportSize.X, 1)
end

local function takeDelta() --[[ Line: 359 ]]
	--[[
	Upvalues:
		[1] = zero_2
		[2] = UIState
	--]]
	local zero_3 = zero_2
	zero_2 = Vector2.zero

	if zero_3 == Vector2.zero then
		return zero_3
	else
		return zero_3 * UIState.Settings.TouchSensitivity / UIState.mouseScale()
	end
end
editLayoutTable.takeDelta = takeDelta

local function setMenuToggle(self: (...any) -> ...any) --[[ Line: 369 ]]
	--[[
	Upvalues:
		[1] = param
	--]]
	param = self
end
editLayoutTable.setMenuToggle = setMenuToggle

local function setBoardToggle(self_2: (...any) -> ...any) --[[ Line: 373 ]]
	--[[
	Upvalues:
		[1] = param_2
	--]]
	param_2 = self_2
end
editLayoutTable.setBoardToggle = setBoardToggle

local function setChatToggle(self_3: (...any) -> ...any) --[[ Line: 377 ]]
	--[[
	Upvalues:
		[1] = param_3
	--]]
	param_3 = self_3
end
editLayoutTable.setChatToggle = setChatToggle

local function alive() --[[ Line: 381 ]]
	--[[
	Upvalues:
		[1] = localPlayer
	--]]
	local v_4 = localPlayer.Character

	if v_4 then
		v_4 = v_4:FindFirstChildOfClass("Humanoid")
	end

	local flag_4

	if v_4 == nil then
		flag_4 = false
	else
		flag_4 = v_4.Health > 0
	end

	return flag_4
end

local function checkFlick() --[[ Line: 388 ]]
	--[[
	Upvalues:
		[1] = flag_2
		[2] = SwordController
		[3] = entry
		[4] = v_u_2
		[5] = UIState
	--]]
	if flag_2 then
		return
	else
		local Time, value = SwordController.sheathState()

		if Time and value then
			value = os.clock()

			while entry[1] and value - entry[1].Time > 0.14 do
				table.remove(entry, 1)
			end

			Time = entry[1]

			if Time == nil then
				return
			else
				local position = v_u_2 - Time.Position
				local camera_3 = workspace.CurrentCamera
				local value_2

				if camera_3 then
					local v_5 = math.max(camera_3.ViewportSize.Y, 1)
				else
					local amount_4 = 390
				end

				if position.Magnitude >= camera_3 * 0.1 / UIState.Settings.DrawSensitivity then
					value_2 = position.Magnitude / camera_3
					local value_3 = value - Time.Time
					value = (value_2 / math.max(value_3, 0.016666666666666666) - 0.8) / 2.7
					value_2 = math.clamp(value, 0, 1)

					if SwordController.flick(position, value_2) then
						flag_2 = true
					end
				end
			end
		else
			return
		end
	end
end

local function letGoThrust() --[[ Line: 417 ]]
	--[[
	Upvalues:
		[1] = flag_3
		[2] = SwordController
	--]]
	if flag_3 then
		flag_3 = false
		SwordController.holdThrust(false)
	end
end

local function walksInstead(X: userdata) --[[ Line: 440 ]]
	--[[
	Upvalues:
		[1] = localPlayer
	--]]
	local v_6 = localPlayer:FindFirstChild("PlayerGui")

	if v_6 then
		v_6 = v_6:FindFirstChild("TouchGui")
	end

	if v_6 == nil then
		return false
	end

	for index, AbsolutePosition in v_6:GetDescendants() do
		if not (AbsolutePosition:IsA("GuiObject") and (AbsolutePosition.Visible and AbsolutePosition.Name:find("[Tt]humbstick"))) then
			continue
		end

		local AbsolutePosition_2 = AbsolutePosition.AbsolutePosition
		local AbsoluteSize = AbsolutePosition.AbsoluteSize

		if X.X >= AbsolutePosition_2.X and (X.X <= AbsolutePosition_2.X + AbsoluteSize.X and (X.Y >= AbsolutePosition_2.Y and X.Y <= AbsolutePosition_2.Y + AbsoluteSize.Y)) then
			return true
		end
	end

	return false
end

local function beginSteering(param_7: userdata, param_8: userdata, param_9: boolean) --[[ Line: 458 ]]
	--[[
	Upvalues:
		[1] = UserInputState
		[2] = amount_2
		[3] = zero
		[4] = v_u_2
		[5] = amount_3
		[6] = flag_2
		[7] = param_4
		[8] = entry
	--]]
	UserInputState = param_7
	amount_2 = os.clock()
	zero = param_8
	v_u_2 = param_8
	amount_3 = 0
	flag_2 = false
	param_4 = param_9
	table.clear(entry)
	local state_table_4 = {
		["max"] = nil,
		["screenHeight"] = nil,
		["Time"] = amount_2,
		["Position"] = param_8
	}
	table.insert(entry, state_table_4)
end

local function onTouchStarted(position_2: userdata, flag_5: boolean) --[[ Line: 469 ]]
	--[[
	Upvalues:
		[1] = SizesTable
		[2] = collection
		[3] = UserInputState
		[4] = flag_3
		[5] = SwordController
		[6] = InputMode
		[7] = TouchControls
		[8] = UIState
		[9] = walksInstead
		[10] = beginSteering
		[11] = stateTableData
	--]]
	if SizesTable then
		return
	else
		local vector2_2 = Vector2.new(position_2.Position.X, position_2.Position.Y)
		local Magnitude = os.clock()

		while collection[1] and Magnitude - collection[1].Time > 1 do
			table.remove(collection, 1)
		end

		local v_7 = collection
		table.insert(v_7, {
			["screenWidth"] = nil,
			["TouchSensitivity"] = nil,
			["Time"] = Magnitude,
			["At"] = vector2_2
		})
		v_7 = UserInputState

		if v_7 then
			v_7 = UserInputState.UserInputState
		end

		if v_7 == Enum.UserInputState.End or v_7 == Enum.UserInputState.Cancel then
			UserInputState = nil

			if flag_3 then
				flag_3 = false
				SwordController.holdThrust(false)
			end
		end

		if flag_5 or (UserInputState or (not InputMode.isTouch() or (not TouchControls.Enabled or UIState.Shamisen))) then
			return
		else
			v_7 = vector2_2.X
			local camera_4 = workspace.CurrentCamera

			if camera_4 then
				local v_8 = math.max(camera_4.ViewportSize.X, 1)
			else
				local amount_5 = 780
			end

			if v_7 >= camera_4 * 0.4 and not walksInstead(vector2_2) then
				beginSteering(position_2, vector2_2, false)

				if Magnitude - stateTableData.Time < 0.35 then
					Magnitude = (vector2_2 - stateTableData.At).Magnitude
					local camera_5 = workspace.CurrentCamera

					if camera_5 then
						local v_9 = math.max(camera_5.ViewportSize.Y, 1)
					else
						local amount_6 = 390
					end

					if Magnitude < camera_5 * 0.12 then
						stateTableData.Time = (-1 / 0)
						flag_3 = SwordController.holdThrust(true)
					end
				end
			end
		end
	end
end

local function onTouchMoved(position_3: userdata) --[[ Line: 498 ]]
	--[[
	Upvalues:
		[1] = UserInputState
		[2] = stateTableTable
		[3] = beginSteering
		[4] = v_u_2
		[5] = amount_3
		[6] = zero
		[7] = entry
		[8] = zero_2
		[9] = checkFlick
	--]]
	local vector2_3 = Vector2.new(position_3.Position.X, position_3.Position.Y)

	if UserInputState == nil and (stateTableTable and (os.clock() < stateTableTable.Until and (vector2_3 - stateTableTable.At).Magnitude < 90)) then
		beginSteering(position_3, stateTableTable.At, true)
		stateTableTable = nil
	end

	if position_3 == UserInputState then
		local value_4 = vector2_3 - v_u_2
		v_u_2 = vector2_3
		local v_10 = amount_3
		amount_3 = math.max(v_10, (vector2_3 - zero).Magnitude)
		local v_11 = entry
		v_10 = {
			["takeDelta"] = nil,
			["ViewportSize"] = nil,
			["Time"] = os.clock(),
			["Position"] = vector2_3
		}
		table.insert(v_11, v_10)
		v_11 = zero_2
		local camera_6 = workspace.CurrentCamera

		if camera_6 then
			local v_12 = math.max(camera_6.ViewportSize.Y, 1)
		else
			local amount_7 = 390
		end

		local v_13 = v_11 + value_4 * (720 / camera_6) * 6
		checkFlick()
	end
end

local function onTouchEnded(delta: userdata) --[[ Line: 517 ]]
	--[[
	Upvalues:
		[1] = stateTableTable
		[2] = UserInputState
		[3] = entry
		[4] = flag_3
		[5] = SwordController
		[6] = amount_2
		[7] = amount_3
		[8] = flag_2
		[9] = param_4
		[10] = stateTableData
	--]]
	if stateTableTable and (Vector2.new(delta.Position.X, delta.Position.Y) - stateTableTable.At).Magnitude < 90 then
		stateTableTable = nil
	end

	if delta == UserInputState then
		UserInputState = nil
		table.clear(entry)
		local flag_6 = flag_3

		if flag_3 then
			flag_3 = false
			SwordController.holdThrust(false)
		end

		if os.clock() - amount_2 < 0.25 then
			local v_14 = workspace.CurrentCamera
			local vector2_4

			if v_14 then
				local v_15 = math.max(v_14.ViewportSize.Y, 1)
			else
				local amount_8 = 390
			end

			if amount_3 < v_14 * 0.04 and not (flag_2 or (param_4 or flag_6)) then
				SwordController.tapThrust()
				v_14 = stateTableData
				local state_table_5 = stateTableData
				flag_6 = os.clock()
				vector2_4 = Vector2.new(delta.Position.X, delta.Position.Y)
				v_14.Time = flag_6
				state_table_5.At = vector2_4
			end
		end
	end
end

local function callback(Action, flag_7: userdata?) --[[ Line: 537 ]]
	--[[
	Upvalues:
		[1] = RED
		[2] = UserInputState
		[3] = Fly
		[4] = FreeCam
		[5] = stateTableTable
	--]]
	Action.Frame.BackgroundColor3 = RED
	Action.Down = true

	if Action.Hold then
		Action.PressedAt = os.clock()
		Action.Held = false
	else
		Action.Action()
	end

	if Action.Steers and (flag_7 and (UserInputState == nil and not (Fly.flying() or FreeCam.isOn()))) then
		stateTableTable = {
			["TouchSensitivity"] = nil,
			["mouseScale"] = nil,
			["At"] = flag_7,
			["Until"] = os.clock() + 0.5
		}
	end
end

local function pressedHere(AbsolutePosition_3: userdata, value_5: number) --[[ Line: 551 ]]
	--[[
	Upvalues:
		[1] = collection
	--]]
	local AbsolutePosition_4 = AbsolutePosition_3.AbsolutePosition
	local AbsoluteSize_2 = AbsolutePosition_3.AbsoluteSize

	for index_2, collection_2 in collection do
		local X_2 = collection_2.Time - value_5

		if math.abs(X_2) > 0.12 then
			continue
		end

		X_2 = collection_2.At - AbsolutePosition_4

		if X_2.X >= -4 and (X_2.Y >= -4 and (X_2.X <= AbsoluteSize_2.X + 4 and X_2.Y <= AbsoluteSize_2.Y + 4)) then
			return collection_2.At
		end
	end

	return nil
end

local function makeButton(param_10: string, flag_8: string?, param_11: number, param_12: number, capCallback: (...any) -> ...any, flag_9: ((...any) -> ...any)?) --[[ Line: 569 ]]
	--[[
	Upvalues:
		[1] = TouchLook
		[2] = Language
		[3] = SizesTable
		[4] = state_table_3
		[5] = param_5
		[6] = collectionTable
		[7] = callback
		[8] = INK
		[9] = TouchControls
		[10] = SECONDTable
	--]]
	local button = Instance.new("TextButton")
	button.Name = param_10
	button.AnchorPoint = Vector2.new(0.5, 0.5)
	button.Size = UDim2.fromOffset(param_11, param_11)
	button.AutoButtonColor = false
	button.Text = ""
	button:SetAttribute("Quiet", true)
	local v_16 = TouchLook.dress(button, UDim.new(0.5, 0))
	local capturedVar_u_17 = TouchLook.label(param_12)
	local state_table_6 = nil

	local function fit() --[[ Line: 581 ]]
		--[[
		Upvalues:
			[1] = TouchLook
			[2] = capturedVar_u_17
			[3] = state_table_6
			[4] = button
		--]]
		TouchLook.fit(capturedVar_u_17, state_table_6.TextSize, button.Size.X.Offset)
	end

	state_table_6 = {
		["Health"] = nil,
		["alive"] = nil,
		["sheathState"] = nil,
		["os"] = nil,
		["clock"] = nil,
		["Time"] = nil,
		["remove"] = false,
		["Magnitude"] = nil,
		["Settings"] = 1,
		["clamp"] = nil,
		["flick"] = nil,
		["Frame"] = button,
		["Label"] = capturedVar_u_17,
		["Stroke"] = v_16,
		["Action"] = capCallback,
		["Hold"] = flag_9,
		["TextSize"] = param_12,
		["Small"] = TouchLook.SMALL,
		["Fit"] = fit
	}
	capturedVar_u_17:GetPropertyChangedSignal("Text"):Connect(fit)

	if flag_8 then
		Language.bind(capturedVar_u_17, flag_8)
	else
		capturedVar_u_17.Text = ""
	end

	capturedVar_u_17.Parent = button
	button.InputBegan:Connect(function(input) --[[ Line: 594 ]]
		--[[
		Upvalues:
			[1] = SizesTable
			[2] = state_table_3
			[3] = param_10
			[4] = param_5
			[5] = collectionTable
			[6] = state_table_6
			[7] = callback
		--]]
		if SizesTable and (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1) then
			state_table_3 = {
				["max"] = nil,
				["screenHeight"] = nil,
				["Name"] = param_10,
				["Input"] = input
			}
			param_5 = param_10
			return
		elseif input.UserInputType == Enum.UserInputType.Touch then
			collectionTable[state_table_6] = os.clock()
		elseif input.UserInputType == Enum.UserInputType.MouseButton1 then
			callback(state_table_6)
		end
	end)
	button.InputEnded:Connect(function(input_2) --[[ Line: 608 ]]
		--[[
		Upvalues:
			[1] = SizesTable
			[2] = button
			[3] = INK
			[4] = collectionTable
			[5] = state_table_6
			[6] = flag_9
			[7] = capCallback
		--]]
		if not SizesTable then
			if input_2.UserInputType == Enum.UserInputType.Touch or input_2.UserInputType == Enum.UserInputType.MouseButton1 then
				button.BackgroundColor3 = INK
				collectionTable[state_table_6] = nil
				state_table_6.Down = false

				if flag_9 and (state_table_6.PressedAt and not state_table_6.Held) then
					capCallback()
				end

				state_table_6.PressedAt = nil
			end
		end
	end)
	button.Parent = TouchControls
	SECONDTable[param_10] = state_table_6
	return state_table_6
end

local function makePill(param_13: string, param_14: string, param_15: (...any) -> ...any) --[[ Line: 628 ]]
	--[[
	Upvalues:
		[1] = SECONDState
		[2] = makeButton
	--]]
	local Radius = SECONDState[param_13]
	local Fit = makeButton(param_13, param_14, 0, Radius.Text, param_15)
	Fit.Frame.AnchorPoint = Vector2.new(1, 0.5)
	Fit.Frame.Size = UDim2.fromOffset(Radius.Size.X, Radius.Size.Y)
	Fit.Frame:FindFirstChildOfClass("UICorner").CornerRadius = Radius.Radius
	Fit.Fit()
	return Fit
end

local function fit_2() --[[ Line: 639 ]]
	--[[
	Upvalues:
		[1] = UIScale
	--]]
	local UIScale_2 = UIScale
	local camera_7 = workspace.CurrentCamera

	if camera_7 then
		local v_18 = math.max(camera_7.ViewportSize.Y, 1)
	else
		local amount_9 = 390
	end

	local v_19 = camera_7 / 390
	UIScale_2.Scale = math.clamp(v_19, 0.9, 1.4)
end

local function toLocal(value_6: userdata) --[[ Line: 645 ]]
	--[[
	Upvalues:
		[1] = TouchControls
	--]]
	return value_6 - TouchControls.AbsolutePosition
end

local function defaultJump() --[[ Line: 651 ]]
	--[[
	Upvalues:
		[1] = TouchControls
	--]]
	local camera_8 = workspace.CurrentCamera

	if camera_8 then
		local v_22 = camera_8.ViewportSize
	else
		local v_22 = Vector2.new(780, 390)
	end

	local X_3 = v_22.X
	local Y = v_22.Y
	local v_22 = math.min(X_3, Y) <= 500
	local value_7 = v_22 and 70 or 120

	if v_22 then
		local vector2_5 = Vector2.new(value_7 * 1.5 - 10, value_7 + 20)
	else
		local vector2_6 = Vector2.new(value_7 * 1.5 - 10, value_7 * 1.75)
	end

	return TouchControls.AbsoluteSize - v_22 + Vector2.new(value_7, value_7) / 2, value_7 / 2
end

local function jumpButton() --[[ Line: 662 ]]
	--[[
	Upvalues:
		[1] = gui
		[2] = amount
		[3] = localPlayer
		[4] = TouchControls
	--]]
	local v_23

	if gui == nil or gui.Parent == nil then
		gui = nil

		if os.clock() - amount < 1 then
			return nil, 0
		end

		amount = os.clock()
		v_23 = localPlayer.PlayerGui:FindFirstChild("TouchGui")

		if v_23 then
			v_23 = v_23:FindFirstChild("JumpButton", true)
		end

		if v_23 and v_23:IsA("GuiObject") then
			gui = v_23
		end
	end

	if gui == nil or gui.AbsoluteSize.X < 1 then
		return nil, 0
	else
		v_23 = gui.AbsolutePosition + gui.AbsoluteSize / 2 - TouchControls.AbsolutePosition

		if v_23.X < TouchControls.AbsoluteSize.X / 2 or v_23.Y < TouchControls.AbsoluteSize.Y / 2 then
			return nil, 0
		else
			return v_23, gui.AbsoluteSize.X / 2
		end
	end
end

local function layout(param_16) --[[ Line: 687 ]]
	--[[
	Upvalues:
		[1] = jumpButton
		[2] = defaultJump
		[3] = UIScale
		[4] = state_table
		[5] = stateTableState
	--]]
	local value_8, value_9 = jumpButton()

	if value_8 == nil then
		value_8, value_9 = defaultJump()
	end

	local X_4 = value_9 / 35
	value_9 = math.max(X_4, UIScale.Scale)

	for index_3, state_table_7 in state_table do
		X_4 = (value_8 + state_table_7 * value_9) / v_1
		local v_24 = math.round(X_4.X)
		param_16[index_3] = UDim2.fromOffset(v_24, (math.round(X_4.Y)))
	end

	for index_4, state_table_8 in stateTableState do
		param_16[index_4] = UDim2.fromOffset(state_table_8.X, state_table_8.Y)
	end
end

local function sizeIn(Sizes, param_17: string) --[[ Line: 705 ]]
	local SizesState = Sizes.Sizes
	local v_25

	if type(SizesState) == "table" then
		v_25 = SizesState[param_17]
	else
		v_25 = nil
	end

	return type(v_25) ~= "number" and 1 or v_25
end

local callback_2 = nil

local function dressSize(param_18: string, size_2: number) --[[ Line: 718 ]]
	--[[
	Upvalues:
		[1] = SECONDTable
		[2] = TouchLook
		[3] = callback_2
	--]]
	local Label = SECONDTable[param_18]
	local v_26, uiStyle, flag_40, flag_41 = TouchLook.sized(param_18, size_2)
	Label.Size = size_2
	Label.TextSize = uiStyle
	Label.Fit()
	uiStyle = Label.Frame:FindFirstChildOfClass("UICorner")

	if uiStyle and uiStyle.CornerRadius ~= flag_40 then
		uiStyle.CornerRadius = flag_40
	end

	if Label.Small ~= flag_41 then
		Label.Small = flag_41
		TouchLook.smallSize(Label.Label, flag_41)
		callback_2()
	end
end

local function placeTopRight(WIPE, CHAT) --[[ Line: 743 ]]
	--[[
	Upvalues:
		[1] = UIScale
		[2] = ScreenScale
		[3] = GuiService
		[4] = size
		[5] = TouchControls
		[6] = vector2
	--]]
	local Scale = UIScale.Scale
	local value_10 = ScreenScale.get()
	local Y_2 = GuiService:GetGuiInset()
	local value_11

	if Y_2.Y > 20 then
		value_11 = -Y_2.Y / 2
	else
		value_11 = 8 + size.Y / 2 * Scale
	end

	local value_12 = TouchControls.AbsoluteSize.X - 236 * value_10
	local value_13 = value_12 / Scale
	local v_29 = math.round(value_13)
	value_13 = value_11 / Scale
	WIPE.MENU = UDim2.fromOffset(v_29, (math.round(value_13)))
	value_13 = value_12 / Scale
	value_12 = math.round(value_13) - size.X - 8
	value_13 = value_11 / Scale
	WIPE.BOARD = UDim2.fromOffset(value_12, (math.round(value_13)))
	local X_5 = GuiService.TopbarInset.Min.X
	local X_6 = X_5 <= 0 and 104 or X_5
	local value_14 = (Vector2.new(X_6, 0) - TouchControls.AbsolutePosition).X + (8 + CHAT.CHAT.X) * Scale
	value_12 = value_14 / Scale
	value_14 = math.round(value_12)
	value_12 = value_11 / Scale
	WIPE.CHAT = UDim2.fromOffset(value_14, (math.round(value_12)))
	value_14 = TouchControls.AbsoluteSize.X - 170 * value_10
	local value_15 = 224 * value_10 - Y_2.Y + CHAT.WIPE.Y * Scale / 2
	value_10 = value_14 / Scale
	value_14 = math.round(value_10)
	value_10 = value_15 / Scale
	WIPE.WIPE = UDim2.fromOffset(value_14, (math.round(value_10)))
	WIPE.LOCK = WIPE.WIPE + UDim2.fromOffset(vector2.X, vector2.Y)
end

local function applyLayout(collection_3, param_19, entityState) --[[ Line: 769 ]]
	--[[
	Upvalues:
		[1] = TouchControls
		[2] = UIScale
		[3] = SECONDTable
	--]]
	local AbsoluteSize_3 = TouchControls.AbsoluteSize
	local Scale_2 = UIScale.Scale

	for index_5, collectionState in collection_3 do
		local frame = SECONDTable[index_5]

		if not frame then
			continue
		end

		local X_7 = (frame.Frame.AnchorPoint - Vector2.new(0.5, 0.5)) * entityState[index_5]
		local v_30 = collectionState[1] * AbsoluteSize_3.X / Scale_2 + X_7.X
		local v_31 = math.round(v_30)
		v_30 = collectionState[2] * AbsoluteSize_3.Y / Scale_2 + X_7.Y
		param_19[index_5] = UDim2.fromOffset(v_31, (math.round(v_30)))
	end
end

local function placeAll(Sizes_2) --[[ Line: 798 ]]
	--[[
	Upvalues:
		[1] = SECONDTable
		[2] = TouchLook
		[3] = layout
		[4] = placeTopRight
		[5] = applyLayout
		[6] = dressSize
	--]]
	local entryTable = {}
	local entryState = {}
	local v_32, SizesData

	for index_6 in SECONDTable do
		SizesData = Sizes_2.Sizes

		if type(SizesData) == "table" then
			local collection_4 = SizesData[index_6]
		else
			local collection_4 = nil
		end

		entryState[index_6] = TouchLook.sized(index_6, type(collection_4) ~= "number" and 1 or collection_4)
	end

	layout(entryTable)
	placeTopRight(entryTable, entryState)
	applyLayout(Sizes_2, entryTable, entryState)
	local flag_11

	for index_7, collection_5 in SECONDTable do
		v_32 = collection_5.Frame
		SizesData = entryTable[index_7]

		if SizesData and v_32.Position ~= SizesData then
			v_32.Position = SizesData
		end

		local flag_10 = UDim2.fromOffset(entryState[index_7].X, entryState[index_7].Y)

		if v_32.Size ~= flag_10 then
			v_32.Size = flag_10
		end

		local size_3 = collection_5.Size
		v_32 = Sizes_2.Sizes

		if type(v_32) == "table" then
			flag_11 = v_32[index_7]
		else
			flag_11 = nil
		end

		if size_3 == (type(flag_11) ~= "number" and 1 or flag_11) then
			continue
		end

		local collection_4 = collection_4 or {}
		table.insert(collection_4, index_7)
	end

	if nil then
		for index_8, collection_6 in collection_4 do
			local Sizes_3 = Sizes_2.Sizes

			if type(Sizes_3) == "table" then
				flag_11 = Sizes_3[collection_6]
			else
				flag_11 = nil
			end

			dressSize(collection_6, type(flag_11) ~= "number" and 1 or flag_11)
		end
	end
end

local capturedVar_u_33 = {}

local function placeButtons(flag_12) --[[ Line: 840 ]]
	--[[
	Upvalues:
		[1] = jumpButton
		[2] = TouchControls
		[3] = UIScale
		[4] = ScreenScale
		[5] = GuiService
		[6] = capturedVar_u_33
		[7] = placeAll
	--]]
	local flag_13, flag_42 = jumpButton()
	local v_35 = workspace.CurrentCamera
	local ViewportSize

	if v_35 then
		ViewportSize = v_35.ViewportSize
	else
		ViewportSize = nil
	end

	v_35 = TouchControls.AbsoluteSize
	local AbsolutePosition_5 = TouchControls.AbsolutePosition
	local Scale_3 = UIScale.Scale
	local flag_14 = ScreenScale.get()
	local flag_15 = GuiService:GetGuiInset()
	local TopbarInset = GuiService.TopbarInset
	local ViewportTable = capturedVar_u_33

	if ViewportTable.Layout ~= flag_12 or (ViewportTable.Middle ~= flag_13 or (ViewportTable.Radius ~= flag_42 or (ViewportTable.Viewport ~= ViewportSize or (ViewportTable.Size ~= v_35 or (ViewportTable.Corner ~= AbsolutePosition_5 or (ViewportTable.Scale ~= Scale_3 or (ViewportTable.Screen ~= flag_14 or (ViewportTable.Inset ~= flag_15 or ViewportTable.Topbar ~= TopbarInset)))))))) then
		ViewportTable.Layout = flag_12
		ViewportTable.Middle = flag_13
		ViewportTable.Radius = flag_42
		ViewportTable.Viewport = ViewportSize
		ViewportTable.Size = v_35
		ViewportTable.Corner = AbsolutePosition_5
		ViewportTable.Scale = Scale_3
		ViewportTable.Screen = flag_14
		ViewportTable.Inset = flag_15
		ViewportTable.Topbar = TopbarInset
		placeAll(flag_12)
	end
end

local function shareAt(X_8: vector) --[[ Line: 857 ]]
	--[[
	Upvalues:
		[1] = TouchControls
	--]]
	local X_9 = (Vector2.new(X_8.X, X_8.Y) - TouchControls.AbsolutePosition) / TouchControls.AbsoluteSize
	local v_36 = {}
	local v_37 = math.clamp(X_9.X, 0.03, 0.97)
	local Y_3 = X_9.Y
	__set_list(v_36, 1, {v_37, (math.clamp(Y_3, 0.03, 0.97))})
	return v_36
end

local function onDragMoved(UserInputType: userdata) --[[ Line: 863 ]]
	--[[
	Upvalues:
		[1] = state_table_3
		[2] = SizesTable
		[3] = shareAt
	--]]
	if state_table_3 ~= nil and SizesTable ~= nil then
		local flag_16

		if UserInputType.UserInputType == Enum.UserInputType.Touch then
			flag_16 = UserInputType == v_2.Input
		else
			flag_16 = false
		end

		local flag_17

		if UserInputType.UserInputType == Enum.UserInputType.MouseMovement then
			flag_17 = v_2.Input.UserInputType == Enum.UserInputType.MouseButton1
		else
			flag_17 = false
		end

		if flag_16 or flag_17 then
			v_3[v_2.Name] = shareAt(UserInputType.Position)
		end
	end
end

local function onDragEnded(UserInputType_2: userdata) --[[ Line: 876 ]]
	--[[
	Upvalues:
		[1] = state_table_3
		[2] = state_table_2
	--]]
	local InputTable = state_table_3

	if InputTable and (UserInputType_2 == InputTable.Input or UserInputType_2.UserInputType == Enum.UserInputType.MouseButton1) then
		state_table_3 = nil
	end

	InputTable = state_table_2

	if InputTable and (UserInputType_2 == InputTable.Input or UserInputType_2.UserInputType == Enum.UserInputType.MouseButton1) then
		state_table_2 = nil
	end
end

local function stepSize(value_16: number) --[[ Line: 892 ]]
	--[[
	Upvalues:
		[1] = SizesTable
		[2] = param_5
		[3] = Controls
	--]]
	local Sizes_4 = SizesTable
	local param_20 = param_5

	if Sizes_4 == nil or param_20 == nil then
		return nil
	end

	local Sizes_5 = Sizes_4.Sizes

	if type(Sizes_5) == "table" then
		local flag_18 = Sizes_5[param_20]
	else
		local flag_18 = nil
	end

	local flag_19 = type(flag_18) ~= "number" and 1 or flag_18
	local flag_18 = Controls.touchSize(param_20, flag_19 + value_16 * Controls.TouchSizes.Step)

	if flag_18 ~= flag_19 then
		local v_38 = Sizes_4.Sizes
		local flag_20 = type(v_38) ~= "table" and {} or table.clone(Sizes_4.Sizes)

		if flag_18 == 1 then
			v_38 = nil
		else
			v_38 = flag_18
		end

		flag_20[param_20] = v_38

		if not next(flag_20) then
			flag_20 = nil
		end

		Sizes_4.Sizes = flag_20
	end

	return flag_18
end

local Size = nil
local capturedVar_u_39 = nil
local capturedVar_u_40 = nil

local function drawSizeRow(Sizes_6) --[[ Line: 914 ]]
	--[[
	Upvalues:
		[1] = param_5
		[2] = SECONDTable
		[3] = state_table_2
		[4] = stepSize
		[5] = Controls
		[6] = Size
		[7] = capturedVar_u_39
		[8] = capturedVar_u_40
		[9] = RED
		[10] = PAPER
		[11] = TouchLook
	--]]
	local param_21 = param_5

	if param_21 and not SECONDTable[param_21].Frame.Visible then
		param_21 = nil
		param_5 = nil
	end

	local UserInputState_2

	if state_table_2 then
		UserInputState_2 = Sizes_7.Input.UserInputState

		if param_21 == nil or (UserInputState_2 == Enum.UserInputState.End or UserInputState_2 == Enum.UserInputState.Cancel) then
			state_table_2 = nil
		elseif os.clock() >= Sizes_7.Next then
			Sizes_7.Next = os.clock() + 0.09
			stepSize(Sizes_7.Way)
		end
	end

	local EDGE, v_41, text

	if param_21 then
		local Sizes_7 = Sizes_6.Sizes

		if type(Sizes_7) == "table" then
			UserInputState_2 = Sizes_7[param_21]
		else
			UserInputState_2 = nil
		end

		local UserInputState_3 = type(UserInputState_2) ~= "number" and 1 or UserInputState_2
		UserInputState_2, EDGE = Controls.touchSizeRange(param_21)
		v_41 = UserInputState_3 * 100 + 0.5
		text = string.format("%d%%", (math.floor(v_41)))
		local v_42 = UserInputState_2 + 0.001 < UserInputState_3

		if UserInputState_3 < EDGE - 0.001 then
			EDGE = true
		else
			EDGE = false
		end
	else
		text = ""
		v_41 = false
		EDGE = false
	end

	if Size.Text ~= text then
		Size.Text = text
	end

	for TextTransparency, entry_2 in {
		[capturedVar_u_39] = v_41,
		[capturedVar_u_40] = EDGE
	} do
		text = entry_2 and 0 or 0.65

		if TextTransparency.TextTransparency == text then
			continue
		end

		TextTransparency.TextTransparency = text
	end

	for index_9, collection_7 in SECONDTable do
		text = index_9 == param_21

		if text then
			v_41 = RED
		else
			v_41 = PAPER
		end

		EDGE = text and 3 or TouchLook.EDGE

		if collection_7.Stroke.Color ~= v_41 then
			collection_7.Stroke.Color = v_41
		end

		if collection_7.Stroke.Thickness == EDGE then
			continue
		end

		collection_7.Stroke.Thickness = EDGE
	end
end

local function finishEditing(flag_21: boolean) --[[ Line: 958 ]]
	--[[
	Upvalues:
		[1] = SizesTable
		[2] = ReplicatedStorage
		[3] = capturedVar_u_3
		[4] = Controls
		[5] = state_table_3
		[6] = param_5
		[7] = state_table_2
		[8] = SECONDTable
		[9] = PAPER
		[10] = TouchLook
		[11] = EditBar
		[12] = UIState
		[13] = param_6
	--]]
	if SizesTable ~= nil then
		if flag_21 then
			task.spawn(function() --[[ Line: 964 ]]
				--[[
				Upvalues:
					[1] = ReplicatedStorage
					[2] = v_17
				--]]
				local TouchLayout = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("TouchLayout")
				local camera_9 = workspace.CurrentCamera

				if camera_9 then
					local v_43 = math.min(camera_9.ViewportSize.X, camera_9.ViewportSize.Y)
				else
					local amount_10 = 400
				end

				TouchLayout:FireServer(v_17, camera_9 > 600 and "Tablet" or "Phone")
			end)
			capturedVar_u_3 = Controls.cleanTouch(v_17)
		end

		SizesTable = nil
		state_table_3 = nil
		param_5 = nil
		state_table_2 = nil

		for index_10, collection_8 in SECONDTable do
			collection_8.Stroke.Color = PAPER
			collection_8.Stroke.Thickness = TouchLook.EDGE
		end

		EditBar.Visible = false
		UIState.EditingButtons = false
		local param_22 = param_6
		param_6 = nil

		if param_22 then
			param_22()
		end
	end
end

local function editLayout(self_4: ((...any) -> ...any)?) --[[ Line: 989 ]]
	--[[
	Upvalues:
		[1] = SizesTable
		[2] = capturedVar_u_3
		[3] = param_5
		[4] = state_table_2
		[5] = param_6
		[6] = EditBar
		[7] = UIState
	--]]
	SizesTable = table.clone(capturedVar_u_3)
	param_5 = nil
	state_table_2 = nil
	param_6 = self_4
	EditBar.Visible = true
	UIState.EditingButtons = true
end
editLayoutTable.editLayout = editLayout

local function showButton(frame_2, flag_22: boolean) --[[ Line: 999 ]]
	--[[
	Upvalues:
		[1] = INK
		[2] = collectionTable
	--]]
	if frame_2.Frame.Visible ~= flag_22 then
		frame_2.Frame.Visible = flag_22

		if not flag_22 then
			frame_2.PressedAt = nil
			frame_2.Down = false
			frame_2.Frame.BackgroundColor3 = INK
			collectionTable[frame_2] = nil
		end
	end
end

local function inLesson() --[[ Line: 1014 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = UIState
		[3] = Tutorial
	--]]
	local TutorialStep = localPlayer:GetAttribute("TutorialStep")
	local InDojo = UIState.InDojo

	if InDojo then
		if type(TutorialStep) == "number" then
			local v_44 = TutorialStep <= #Tutorial.Steps
		else
			local flag_23 = false
		end
	end

	return InDojo
end

local function movable(flag_24: string) --[[ Line: 1024 ]]
	--[[
	Upvalues:
		[1] = Controls
		[2] = HipSwap
		[3] = UIState
	--]]
	if table.find(Controls.TouchButtons, flag_24) == nil then
		return false
	elseif flag_24 == "SWAP" then
		return HipSwap.released()
	else
		return flag_24 ~= "CHAT" and true or UIState.ChatAllowed
	end
end

local state_table_9 = {}
local state_table_10 = {}

callback_2 = function() --[[ Line: 1041 ]]
	--[[
	Upvalues:
		[1] = SECONDTable
		[2] = TouchLook
		[3] = state_table_9
		[4] = state_table_10
	--]]
	local v_45

	if SECONDTable.SHEATH then
		v_45 = SECONDTable.SHEATH.Small
	else
		v_45 = TouchLook.SMALL
	end

	local v_46

	if SECONDTable.LOCK then
		v_46 = SECONDTable.LOCK.Small
	else
		v_46 = TouchLook.SMALL
	end

	state_table_9 = {
		["Y"] = nil,
		["math"] = nil,
		["max"] = nil,
		["Drawn"] = TouchLook.text("SHEATHE", v_45),
		["Ready"] = TouchLook.text("UNEQUIP", v_45),
		["Sheathed"] = TouchLook.text("EQUIP", v_45)
	}
	state_table_10 = {
		["Settings"] = nil,
		["TouchSensitivity"] = nil,
		["On"] = TouchLook.text("LOCKED ON", v_46),
		["Off"] = TouchLook.text("LOCK ON", v_46)
	}
end

local entryData = {}
local amount_11 = (-1 / 0)
local flag_25 = false
local collectionData = {}

local function camJump(flag_26: boolean) --[[ Line: 1066 ]]
	--[[
	Upvalues:
		[1] = collectionData
		[2] = localPlayer
	--]]
	if flag_26 then
		if next(collectionData) then
			return
		else
			local v_47 = localPlayer:FindFirstChildOfClass("PlayerGui")

			if v_47 then
				v_47 = v_47:FindFirstChild("TouchGui")
			end

			if v_47 then
				v_47 = v_47:FindFirstChild("JumpButton", true)
			end

			if v_47 ~= nil then
				for index_11, ImageTransparency in { v_47, table.unpack(v_47:GetDescendants()) } do
					if not (ImageTransparency:IsA("ImageButton") or ImageTransparency:IsA("ImageLabel")) then
						continue
					end

					collectionData[ImageTransparency] = ImageTransparency.ImageTransparency
					ImageTransparency.ImageTransparency = 1
				end
			end
		end
	else
		for Parent, collection_9 in collectionData do
			if not Parent.Parent then
				continue
			end

			Parent.ImageTransparency = collection_9
		end

		table.clear(collectionData)
		return
	end
end

local function setWords(flag_27: userdata, flag_28: string) --[[ Line: 1092 ]]
	--[[
	Upvalues:
		[1] = entryData
		[2] = TouchLook
	--]]
	if entryData[flag_27] ~= flag_28 then
		entryData[flag_27] = flag_28
		TouchLook.show(flag_27, flag_28)
	end
end

local function update() --[[ Line: 1100 ]]
	--[[
	Upvalues:
		[1] = UserInputState
		[2] = entry
		[3] = flag_3
		[4] = SwordController
		[5] = SizesTable
		[6] = capturedVar_u_33
		[7] = TouchControls
		[8] = SECONDTable
		[9] = Controls
		[10] = HipSwap
		[11] = UIState
		[12] = drawSizeRow
		[13] = placeAll
		[14] = Fly
		[15] = localPlayer
		[16] = InputMode
		[17] = INK
		[18] = collectionTable
		[19] = FreeCam
		[20] = collectionData
		[21] = placeButtons
		[22] = capturedVar_u_3
		[23] = pressedHere
		[24] = callback
		[25] = Tutorial
		[26] = flag_25
		[27] = amount_11
		[28] = camJump
		[29] = state_table_9
		[30] = entryData
		[31] = TouchLook
		[32] = Dash
		[33] = Kick
		[34] = Duels
		[35] = CameraLock
		[36] = state_table_10
		[37] = RED
		[38] = PAPER
		[39] = flag
	--]]
	local v_48 = UserInputState

	if v_48 then
		v_48 = UserInputState.UserInputState
	end

	if v_48 == Enum.UserInputState.End or v_48 == Enum.UserInputState.Cancel then
		UserInputState = nil
		table.clear(entry)

		if flag_3 then
			flag_3 = false
			SwordController.holdThrust(false)
		end
	end

	local v_49, v_50

	if SizesTable then
		capturedVar_u_33.Layout = nil
		TouchControls.Enabled = true

		for index_12, SHEATH in SECONDTable do
			v_49 = SHEATH.Frame

			if table.find(Controls.TouchButtons, index_12) == nil then
				v_50 = false
			elseif index_12 == "SWAP" then
				v_50 = HipSwap.released()
			else
				v_50 = index_12 ~= "CHAT" and true or UIState.ChatAllowed
			end

			v_49.Visible = v_50
			SHEATH.PressedAt = nil
		end

		drawSizeRow(v_48)
		placeAll(v_48)
		Fly.touch(false, false)
		return
	else
		v_48 = UIState.Playing

		if v_48 then
			v_50 = localPlayer.Character

			if v_50 then
				v_50 = v_50:FindFirstChildOfClass("Humanoid")
			end

			if v_50 == nil then
				local flag_29 = false
			else
				local v_51 = v_50.Health > 0
			end

			if v_48 then
				local v_52 = UIState.Spectating == nil
			end
		end

		v_50 = InputMode.isTouch()

		if v_50 then
			if v_48 then
				local v_53 = not UIState.uiBlocked()
			end
		else
			v_48 = v_50
		end

		v_50 = TouchControls

		if v_48 then
			v_49 = not UIState.ImpactFrame
		else
			v_49 = v_48
		end

		v_50.Enabled = v_49

		if TouchControls.Enabled then
			placeButtons(capturedVar_u_3)

			for frame_3, collection_10 in collectionTable do
				v_50 = pressedHere(frame_3.Frame, collection_10)

				if v_50 then
					collectionTable[frame_3] = nil
					callback(frame_3, v_50)
				elseif os.clock() - collection_10 > 0.12 then
					collectionTable[frame_3] = nil
				end
			end

			for index_13, SHEATH_2 in SECONDTable do
				if not SHEATH_2.Hold or (not SHEATH_2.PressedAt or SHEATH_2.Held) then
					continue
				end

				v_50 = (os.clock() - SHEATH_2.PressedAt) / 0.45
				SHEATH_2.Stroke.Thickness = math.min(v_50, 1) * 3 + 1.5

				if v_50 >= 1 then
					SHEATH_2.Held = true
					SHEATH_2.Hold()
				end
			end

			v_50 = not SwordController.sheathState()
			v_49 = localPlayer:GetAttribute("TutorialStep")
			local InDojo_2 = UIState.InDojo

			if InDojo_2 then
				if type(v_49) == "number" then
					local v_54 = v_49 <= #Tutorial.Steps
				else
					local flag_30 = false
				end
			end

			v_49 = not UIState.HideUI

			if v_49 then
				v_49 = not UIState.Shamisen
			end

			local SHEATH_3 = SECONDTable.SHEATH
			local v_55 = SwordController.canEquip()
			local flag_31 = Fly.flying()
			local flag_32 = FreeCam.isOn()

			if flag_32 and (InputMode.pointerDown() or (UserInputState ~= nil or (SHEATH_3.Down == true or (SECONDTable.DASH.Down == true or not flag_25)))) then
				amount_11 = os.clock()
			end

			flag_25 = flag_32

			if flag_32 then
				local v_67 = os.clock() - amount_11 < 3
			else
				local v_67 = flag_32
			end

			local v_58 = camJump

			if flag_32 then
				local v_61 = not v_67
			else
				local v_61 = flag_32
			end

			v_58(v_61)
			local v_61 = SHEATH_3.Label

			if flag_32 then
				v_58 = "↓"
			elseif v_50 then
				v_58 = state_table_9.Drawn
			elseif v_55 then
				v_58 = state_table_9.Sheathed
			else
				v_58 = state_table_9.Ready
			end

			if entryData[v_61] ~= v_58 then
				entryData[v_61] = v_58
				TouchLook.show(v_61, v_58)
			end

			if v_67 then
				v_61 = v_67
			elseif v_49 then
				local flag_33 = flag_31 or (v_55 or SwordController.canLetGo())
			else
				v_61 = v_49
			end

			if SHEATH_3.Frame.Visible ~= v_61 then
				SHEATH_3.Frame.Visible = v_61

				if not v_61 then
					SHEATH_3.PressedAt = nil
					SHEATH_3.Down = false
					SHEATH_3.Frame.BackgroundColor3 = INK
					collectionTable[SHEATH_3] = nil
				end
			end

			v_61 = UIState.ChatOpen
			v_55 = SECONDTable.SECOND
			v_58 = v_49 and (SwordController.canCalmDraw() or SwordController.halfDrawing())

			if v_58 then
				v_58 = not InDojo_2

				if v_58 then
					v_58 = not v_61
				end
			end

			if v_55.Frame.Visible ~= v_58 then
				v_55.Frame.Visible = v_58

				if not v_58 then
					v_55.PressedAt = nil
					v_55.Down = false
					v_55.Frame.BackgroundColor3 = INK
					collectionTable[v_55] = nil
				end
			end

			v_55 = SwordController.calmHold
			local v_62 = SECONDTable.SECOND.Frame.Visible

			if v_62 then
				local v_63 = SECONDTable.SECOND.Down == true
			end

			v_55(v_62)
			v_62 = SECONDTable.WIPE

			if v_49 then
				v_55 = SwordController.canWipe()
			else
				v_55 = v_49
			end

			if v_62.Frame.Visible ~= v_55 then
				v_62.Frame.Visible = v_55

				if not v_55 then
					v_62.PressedAt = nil
					v_62.Down = false
					v_62.Frame.BackgroundColor3 = INK
					collectionTable[v_62] = nil
				end
			end

			v_62 = SECONDTable.DASH

			if v_67 then
				v_55 = v_67
			elseif v_49 then
				local flag_34 = flag_31 or Dash.canDash()
			else
				v_55 = v_49
			end

			if v_62.Frame.Visible ~= v_55 then
				v_62.Frame.Visible = v_55

				if not v_55 then
					v_62.PressedAt = nil
					v_62.Down = false
					v_62.Frame.BackgroundColor3 = INK
					collectionTable[v_62] = nil
				end
			end

			if flag_31 then
				local v_64 = SHEATH_3.Down == true
			else
				v_55 = flag_31
			end

			if flag_31 then
				flag_31 = SECONDTable.DASH.Down == true
			end

			Fly.touch(v_55, flag_31)

			if flag_32 then
				flag_31 = SHEATH_3.Down == true
			else
				flag_31 = flag_32
			end

			if flag_32 then
				local v_65 = SECONDTable.DASH.Down == true
			else
				v_55 = flag_32
			end

			FreeCam.touch(flag_31, v_55)
			v_62 = SECONDTable.KICK
			flag_31 = v_49 and not (InDojo_2 or v_61)

			if flag_31 then
				flag_31 = Kick.canKick()
			end

			if v_62.Frame.Visible ~= flag_31 then
				v_62.Frame.Visible = flag_31

				if not flag_31 then
					v_62.PressedAt = nil
					v_62.Down = false
					v_62.Frame.BackgroundColor3 = INK
					collectionTable[v_62] = nil
				end
			end

			v_62 = SECONDTable.DUEL
			flag_31 = v_49 and not (InDojo_2 or v_61)

			if flag_31 then
				flag_31 = Duels.canBowButton()
			end

			if v_62.Frame.Visible ~= flag_31 then
				v_62.Frame.Visible = flag_31

				if not flag_31 then
					v_62.PressedAt = nil
					v_62.Down = false
					v_62.Frame.BackgroundColor3 = INK
					collectionTable[v_62] = nil
				end
			end

			v_62 = SECONDTable.SWAP
			flag_31 = v_49 and not InDojo_2

			if flag_31 then
				flag_31 = SwordController.canHipSwap()
			end

			if v_62.Frame.Visible ~= flag_31 then
				v_62.Frame.Visible = flag_31

				if not flag_31 then
					v_62.PressedAt = nil
					v_62.Down = false
					v_62.Frame.BackgroundColor3 = INK
					collectionTable[v_62] = nil
				end
			end

			v_62 = SECONDTable.LOCK

			if v_49 then
				v_49 = not InDojo_2
			end

			if v_62.Frame.Visible ~= v_49 then
				v_62.Frame.Visible = v_49

				if not v_49 then
					v_62.PressedAt = nil
					v_62.Down = false
					v_62.Frame.BackgroundColor3 = INK
					collectionTable[v_62] = nil
				end
			end

			if InDojo_2 and CameraLock.isOff() then
				CameraLock.toggle()
			end

			local flag_35 = not CameraLock.isOff()
			local v_66 = v_62.Label

			if flag_35 then
				local On = state_table_10.On
			else
				local Off = state_table_10.Off
			end

			if entryData[v_66] ~= flag_31 then
				entryData[v_66] = flag_31
				TouchLook.show(v_66, flag_31)
			end

			local Stroke = v_62.Stroke

			if flag_35 or v_62.PressedAt then
				v_66 = RED
			else
				v_66 = PAPER
			end

			Stroke.Color = v_66

			if v_62.PressedAt == nil then
				v_62.Stroke.Thickness = flag_35 and 3 or 1.5
			end

			if SHEATH_3.PressedAt == nil then
				SHEATH_3.Stroke.Thickness = 1.5
			end

			SECONDTable.MENU.Frame.Visible = not flag_32 or v_67
			local v_67 = SECONDTable.BOARD.Frame
			flag_32 = not UIState.InDojo

			if flag_32 then
				flag_32 = not UIState.HideUI
			end

			v_67.Visible = flag_32
			v_67 = SECONDTable.CHAT.Frame
			flag_32 = UIState.ChatAllowed and not UIState.HideUI

			if flag_32 then
				flag_32 = not UIState.Shamisen
			end

			v_67.Visible = flag_32

			if flag then
				flag.Visible = UIState.ChatUnread
			end

			return
		elseif not v_48 then
			if UserInputState then
				UserInputState = nil
				table.clear(entry)
			end

			if flag_3 then
				flag_3 = false
				SwordController.holdThrust(false)
			end

			for index_14, SECOND in SECONDTable do
				SECOND.PressedAt = nil
				SECOND.Down = false
				SECOND.Frame.BackgroundColor3 = INK
			end

			table.clear(collectionTable)
			Fly.touch(false, false)
			FreeCam.touch(false, false)

			for Parent_2, collection_11 in collectionData do
				if not Parent_2.Parent then
					continue
				end

				Parent_2.ImageTransparency = collection_11
			end

			table.clear(collectionData)
			SECONDTable.MENU.Frame.Visible = true
		end
	end
end

local function start() --[[ Line: 1235 ]]
	--[[
	Upvalues:
		[1] = TouchControls
		[2] = UIScale
		[3] = callback_2
		[4] = Language
		[5] = makeButton
		[6] = capturedVar_u_88
		[7] = SECONDState
		[8] = Dash
		[9] = Kick
		[10] = Fly
		[11] = FreeCam
		[12] = SwordController
		[13] = state_table_9
		[14] = entryData
		[15] = TouchLook
		[16] = Duels
		[17] = CameraLock
		[18] = state_table_10
		[19] = makePill
		[20] = param
		[21] = NewDots
		[22] = SECONDTable
		[23] = param_2
		[24] = param_3
		[25] = flag
		[26] = EditBar
		[27] = INK
		[28] = FONT
		[29] = PAPER
		[30] = capturedVar_u_1
		[31] = stepSize
		[32] = state_table_2
		[33] = capturedVar_u_39
		[34] = capturedVar_u_40
		[35] = Size
		[36] = RED
		[37] = finishEditing
		[38] = SizesTable
		[39] = UserInputService
		[40] = onDragMoved
		[41] = onDragEnded
		[42] = localPlayer
		[43] = HttpService
		[44] = capturedVar_u_3
		[45] = Controls
		[46] = fit_2
		[47] = onTouchStarted
		[48] = onTouchMoved
		[49] = onTouchEnded
		[50] = RunService
		[51] = update
		[52] = editLayoutTable
		[53] = param_5
		[54] = callback
		[55] = collectionTable
		[56] = UserInputState
		[57] = jumpButton
		[58] = ReplicatedStorage
	--]]
	TouchControls = Instance.new("ScreenGui")
	TouchControls.Name = "TouchControls"
	TouchControls.ResetOnSpawn = false
	TouchControls.DisplayOrder = 5
	TouchControls.Enabled = false
	UIScale = Instance.new("UIScale")
	UIScale.Parent = TouchControls
	callback_2()
	Language.changed(callback_2)
	makeButton("DASH", capturedVar_u_88("DASH"), SECONDState.DASH.Size.X, SECONDState.DASH.Text, function() --[[ Line: 1247 ]]
		--[[
		Upvalues:
			[1] = Dash
		--]]
		Dash.tryDash()
	end).Steers = true
	makeButton("KICK", capturedVar_u_88("KICK"), SECONDState.KICK.Size.X, SECONDState.KICK.Text, function() --[[ Line: 1251 ]]
		--[[
		Upvalues:
			[1] = Kick
		--]]
		Kick.tryKick()
	end)
	local Label_2 = makeButton("SHEATH", nil, SECONDState.SHEATH.Size.X, SECONDState.SHEATH.Text, function() --[[ Line: 1254 ]]
		--[[
		Upvalues:
			[1] = Fly
			[2] = FreeCam
			[3] = SwordController
		--]]
		if not (Fly.flying() or FreeCam.isOn()) then
			SwordController.equip()
		end
	end, function() --[[ Line: 1258 ]]
		--[[
		Upvalues:
			[1] = Fly
			[2] = FreeCam
			[3] = SwordController
		--]]
		if not (Fly.flying() or FreeCam.isOn()) then
			SwordController.letGo()
		end
	end).Label
	local Sheathed = state_table_9.Sheathed

	if entryData[Label_2] ~= Sheathed then
		entryData[Label_2] = Sheathed
		TouchLook.show(Label_2, Sheathed)
	end

	makeButton("SECOND", capturedVar_u_88("CALM\nDRAW"), SECONDState.SECOND.Size.X, SECONDState.SECOND.Text, function() --[[ Line: 1264 ]]
		--[[
		Upvalues:
			[1] = SwordController
		--]]
		SwordController.calmDraw()
	end)
	makeButton("WIPE", capturedVar_u_88("WIPE"), SECONDState.WIPE.Size.X, SECONDState.WIPE.Text, function() --[[ Line: 1267 ]]
		--[[
		Upvalues:
			[1] = SwordController
		--]]
		SwordController.wipe()
	end)
	makeButton("DUEL", capturedVar_u_88("BOW"), SECONDState.DUEL.Size.X, SECONDState.DUEL.Text, function() --[[ Line: 1270 ]]
		--[[
		Upvalues:
			[1] = Duels
		--]]
		Duels.bow()
	end)
	makeButton("SWAP", capturedVar_u_88("HIP\nSWAP"), SECONDState.SWAP.Size.X, SECONDState.SWAP.Text, function() --[[ Line: 1273 ]]
		--[[
		Upvalues:
			[1] = SwordController
		--]]
		SwordController.hipSwap()
	end)
	local Label_3 = makeButton("LOCK", nil, 0, SECONDState.LOCK.Text, function() --[[ Line: 1277 ]]
		--[[
		Upvalues:
			[1] = CameraLock
		--]]
		if CameraLock.isOff() then
			CameraLock.toggle()
		else
			CameraLock.cycle()
		end
	end, function() --[[ Line: 1283 ]]
		--[[
		Upvalues:
			[1] = CameraLock
		--]]
		if not CameraLock.isOff() then
			CameraLock.toggle()
		end
	end)
	local Label_4 = Label_3.Label
	local On_2 = state_table_10.On

	if entryData[Label_4] ~= On_2 then
		entryData[Label_4] = On_2
		TouchLook.show(Label_4, On_2)
	end

	Label_3.Frame.Size = UDim2.fromOffset(SECONDState.LOCK.Size.X, SECONDState.LOCK.Size.Y)
	Label_3.Frame:FindFirstChildOfClass("UICorner").CornerRadius = SECONDState.LOCK.Radius
	Label_3.Fit()
	makePill("MENU", capturedVar_u_88("MENU"), function() --[[ Line: 1293 ]]
		--[[
		Upvalues:
			[1] = param
		--]]
		if param then
			param()
		end
	end)
	NewDots.place(NewDots.corner(SECONDTable.MENU.Frame), "Menu")
	makePill("BOARD", capturedVar_u_88("BOARD"), function() --[[ Line: 1301 ]]
		--[[
		Upvalues:
			[1] = param_2
		--]]
		if param_2 then
			param_2()
		end
	end)
	makePill("CHAT", capturedVar_u_88("CHAT"), function() --[[ Line: 1307 ]]
		--[[
		Upvalues:
			[1] = param_3
		--]]
		if param_3 then
			param_3()
		end
	end)
	flag = NewDots.corner(SECONDTable.CHAT.Frame)
	EditBar = Instance.new("Frame")
	EditBar.Name = "EditBar"
	EditBar.AnchorPoint = Vector2.new(0.5, 0)
	EditBar.Position = UDim2.new(0.5, 0, 0, 8)
	EditBar.Size = UDim2.fromOffset(330, 124)
	EditBar.BackgroundColor3 = INK
	EditBar.BackgroundTransparency = 0.15
	EditBar.Visible = false
	local uiStyle_2 = Instance.new("UICorner")
	uiStyle_2.CornerRadius = UDim.new(0, 10)
	uiStyle_2.Parent = EditBar
	local label = Instance.new("TextLabel")
	label.BackgroundTransparency = 1
	label.Position = UDim2.fromOffset(10, 6)
	label.Size = UDim2.fromOffset(310, 30)
	label.FontFace = FONT
	label.TextSize = 13
	label.TextColor3 = PAPER
	label.TextWrapped = true
	label.TextScaled = true
	local UITextSizeConstraint = Instance.new("UITextSizeConstraint")
	UITextSizeConstraint.MaxTextSize = 13
	UITextSizeConstraint.MinTextSize = 8
	UITextSizeConstraint.Parent = label
	Language.bind(label, capturedVar_u_1)
	label.Parent = EditBar

	local function sizeButton(param_23: string, text_2: string, param_24: number, param_25: number) --[[ Line: 1344 ]]
		--[[
		Upvalues:
			[1] = INK
			[2] = FONT
			[3] = PAPER
			[4] = stepSize
			[5] = state_table_2
			[6] = EditBar
		--]]
		local button_2 = Instance.new("TextButton")
		button_2.Name = param_23
		button_2.AutoButtonColor = false
		button_2.Position = UDim2.fromOffset(param_24, 40)
		button_2.Size = UDim2.fromOffset(100, 36)
		button_2.BackgroundColor3 = INK
		button_2.BackgroundTransparency = 0.3
		button_2.FontFace = FONT
		button_2.TextSize = 24
		button_2.TextColor3 = PAPER
		button_2.Text = text_2
		button_2:SetAttribute("Quiet", true)
		local uiStyle_3 = Instance.new("UICorner")
		uiStyle_3.CornerRadius = UDim.new(0, 8)
		uiStyle_3.Parent = button_2
		local uiStyle_4 = Instance.new("UIStroke")
		uiStyle_4.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		uiStyle_4.Color = PAPER
		uiStyle_4.Transparency = 0.4
		uiStyle_4.Parent = button_2
		button_2.InputBegan:Connect(function(input_3) --[[ Line: 1365 ]]
			--[[
			Upvalues:
				[1] = stepSize
				[2] = param_25
				[3] = state_table_2
			--]]
			if input_3.UserInputType == Enum.UserInputType.Touch or input_3.UserInputType == Enum.UserInputType.MouseButton1 then
				stepSize(param_25)
				state_table_2 = {
					["max"] = nil,
					["screenHeight"] = nil,
					["X"] = nil,
					["Way"] = param_25,
					["Input"] = input_3,
					["Next"] = os.clock() + 0.4
				}
			end
		end)
		button_2.Parent = EditBar
		return button_2
	end

	capturedVar_u_39 = sizeButton("Smaller", "−", 12, -1)
	capturedVar_u_40 = sizeButton("Bigger", "+", 218, 1)
	Size = Instance.new("TextLabel")
	Size.Name = "Size"
	Size.BackgroundTransparency = 1
	Size.Position = UDim2.fromOffset(116, 40)
	Size.Size = UDim2.fromOffset(98, 36)
	Size.FontFace = FONT
	Size.TextSize = 16
	Size.TextColor3 = PAPER
	Size.Text = ""
	Size.Parent = EditBar

	local function barButton(param_26: string, param_27: string, flag_36: boolean, param_28: number, ActivatedCallback: (...any) -> ...any) --[[ Line: 1386 ]]
		--[[
		Upvalues:
			[1] = RED
			[2] = INK
			[3] = FONT
			[4] = PAPER
			[5] = Language
			[6] = EditBar
		--]]
		local button_3 = Instance.new("TextButton")
		button_3.Name = param_26
		button_3.AutoButtonColor = false
		button_3.Position = UDim2.fromOffset(param_28, 82)
		button_3.Size = UDim2.fromOffset(145, 34)

		if flag_36 then
			local v_70 = RED
		else
			local v_70 = INK
		end

		button_3.BackgroundColor3 = v_70
		button_3.BackgroundTransparency = flag_36 and 0 or 0.3
		button_3.FontFace = FONT
		button_3.TextSize = 14
		button_3.TextColor3 = PAPER
		Language.bind(button_3, param_27)
		local v_70 = Instance.new("UICorner")
		v_70.CornerRadius = UDim.new(0, 8)
		v_70.Parent = button_3
		v_70 = Instance.new("UIStroke")
		v_70.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		v_70.Color = PAPER
		v_70.Transparency = 0.4
		v_70.Parent = button_3
		button_3.Activated:Connect(ActivatedCallback)
		button_3.Parent = EditBar
	end

	barButton("Done", capturedVar_u_88("DONE"), true, 12, function() --[[ Line: 1409 ]]
		--[[
		Upvalues:
			[1] = finishEditing
		--]]
		finishEditing(true)
	end)
	barButton("Reset", capturedVar_u_88("RESET"), false, 173, function() --[[ Line: 1412 ]]
		--[[
		Upvalues:
			[1] = SizesTable
		--]]
		if SizesTable then
			SizesTable = {}
		end
	end)
	EditBar.Parent = TouchControls
	UserInputService.InputChanged:Connect(onDragMoved)
	UserInputService.TouchMoved:Connect(onDragMoved)
	UserInputService.InputEnded:Connect(onDragEnded)
	UserInputService.TouchEnded:Connect(onDragEnded)

	local function readLayout() --[[ Line: 1422 ]]
		--[[
		Upvalues:
			[1] = localPlayer
			[2] = HttpService
			[3] = capturedVar_u_3
			[4] = Controls
		--]]
		local v_71 = localPlayer:GetAttribute("TouchLayout")
		local TouchLayout_2 = type(v_71) ~= "string" and "{}" or v_71
		local v_72
		v_71, v_72 = pcall(HttpService.JSONDecode, HttpService, TouchLayout_2)

		if not v_71 then
			v_72 = nil
		end

		capturedVar_u_3 = Controls.cleanTouch(v_72)
	end

	local TouchLayout_3 = localPlayer:GetAttribute("TouchLayout")
	local TouchLayout_4 = type(TouchLayout_3) ~= "string" and "{}" or TouchLayout_3
	local JSONDecode, v_73 = pcall(HttpService.JSONDecode, HttpService, TouchLayout_4)

	if not JSONDecode then
		v_73 = nil
	end

	capturedVar_u_3 = Controls.cleanTouch(v_73)
	localPlayer:GetAttributeChangedSignal("TouchLayout"):Connect(readLayout)
	TouchControls.Parent = localPlayer:WaitForChild("PlayerGui")
	local UIScale_3 = UIScale
	local camera_10 = workspace.CurrentCamera
	local amount_12

	if camera_10 then
		amount_12 = math.max(camera_10.ViewportSize.Y, 1)
	else
		amount_12 = 390
	end

	local v_74 = amount_12 / 390
	UIScale_3.Scale = math.clamp(v_74, 0.9, 1.4)

	local function watchCamera() --[[ Line: 1432 ]]
		--[[
		Upvalues:
			[1] = fit_2
			[2] = UIScale
		--]]
		local v_75 = workspace.CurrentCamera

		if v_75 then
			v_75:GetPropertyChangedSignal("ViewportSize"):Connect(fit_2)
		end

		v_75 = UIScale
		local camera_11 = workspace.CurrentCamera

		if camera_11 then
			local v_76 = math.max(camera_11.ViewportSize.Y, 1)
		else
			local amount_13 = 390
		end

		local v_77 = camera_11 / 390
		v_75.Scale = math.clamp(v_77, 0.9, 1.4)
	end

	workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(watchCamera)
	local camera_12 = workspace.CurrentCamera

	if camera_12 then
		camera_12:GetPropertyChangedSignal("ViewportSize"):Connect(fit_2)
	end

	local UIScale_4 = UIScale
	local camera_13 = workspace.CurrentCamera
	local amount_14

	if camera_13 then
		amount_14 = math.max(camera_13.ViewportSize.Y, 1)
	else
		amount_14 = 390
	end

	local v_78 = amount_14 / 390
	UIScale_4.Scale = math.clamp(v_78, 0.9, 1.4)
	UserInputService.TouchStarted:Connect(onTouchStarted)
	UserInputService.TouchMoved:Connect(onTouchMoved)
	UserInputService.TouchEnded:Connect(onTouchEnded)
	RunService.RenderStepped:Connect(update)

	if RunService:IsStudio() then
		local StudioTouchControlsInput = Instance.new("BindableFunction")
		StudioTouchControlsInput.Name = "StudioTouchControlsInput"
		local state_table_11 = nil

		local function getFrame(self_5: string, flag_37: string?, flag_38: number?, flag_39: number?) --[[ Line: 1451 ]]
			--[[
			Upvalues:
				[1] = editLayoutTable
				[2] = SizesTable
				[3] = finishEditing
				[4] = SECONDTable
				[5] = param_5
				[6] = stepSize
				[7] = Controls
				[8] = callback
				[9] = INK
				[10] = collectionTable
				[11] = state_table_11
				[12] = onTouchStarted
				[13] = onTouchMoved
				[14] = onTouchEnded
				[15] = UserInputState
				[16] = TouchLook
				[17] = jumpButton
				[18] = TouchControls
				[19] = UIScale
				[20] = capturedVar_u_3
				[21] = Size
			--]]
			if self_5 == "Edit" then
				editLayoutTable.editLayout()
				return true
			end

			if self_5 == "Move" and (SizesTable and (flag_37 and (flag_38 and flag_39))) then
				SizesTable[flag_37] = { flag_38, flag_39 }
				return true
			end

			if self_5 == "Done" then
				finishEditing(true)
				return true
			end

			if self_5 == "Reset" and SizesTable then
				SizesTable = {}
				return true
			end

			if self_5 == "Select" and (SizesTable and (flag_37 and SECONDTable[flag_37])) then
				param_5 = flag_37
				return true
			end

			if (self_5 == "Bigger" or self_5 == "Smaller") and SizesTable then
				return stepSize(self_5 == "Bigger" and 1 or -1)
			end

			if self_5 == "Size" and (SizesTable and (flag_37 and (SECONDTable[flag_37] and type(flag_38) == "number"))) then
				param_5 = flag_37
				local v_85 = Controls.touchSize(flag_37, flag_38)
				local v_86 = SizesTable.Sizes
				local XTable = type(v_86) ~= "table" and {} or table.clone(SizesTable.Sizes)

				if v_85 == 1 then
					v_86 = nil
				else
					v_86 = v_85
				end

				XTable[flag_37] = v_86
				v_86 = SizesTable

				if not next(XTable) then
					XTable = nil
				end

				v_86.Sizes = XTable
				return v_85
			end

			if self_5 == "Press" and (flag_37 and SECONDTable[flag_37]) then
				SECONDTable[flag_37].Action()
				return true
			end

			if self_5 == "Down" and (flag_37 and SECONDTable[flag_37]) then
				local v_85 = SECONDTable[flag_37]

				if flag_38 == true then
					callback(v_85)
				else
					v_85.Frame.BackgroundColor3 = INK
					collectionTable[v_85] = nil
					v_85.Down = false
				end

				return true
			end

			if self_5 == "Hold" and (flag_37 and (SECONDTable[flag_37] and SECONDTable[flag_37].Hold)) then
				SECONDTable[flag_37].Hold()
				return true
			end

			if self_5 == "Touch" then
				if flag_37 == "Began" then
					state_table_11 = {
						["table"] = nil,
						["Position"] = Vector3.new(flag_38 or 0, flag_39 or 0, 0)
					}
					onTouchStarted(state_table_11, false)
				elseif flag_37 == "Dash" then
					local v_85 = SECONDTable.DASH.Frame
					local XTable = v_85.AbsolutePosition + v_85.AbsoluteSize / 2
					local v_83 = {
						["table"] = nil
					}
					v_83.Position = Vector3.new(XTable.X, XTable.Y, 0)
					state_table_11 = v_83
					callback(SECONDTable.DASH, XTable)
				elseif state_table_11 then
					local XTable = state_table_11
					local v_85 = flag_38 or state_table_11.Position.X
					local flagTable = flag_39 or state_table_11.Position.Y
					XTable.Position = Vector3.new(v_85, flagTable, 0)

					if flag_37 == "Moved" then
						onTouchMoved(state_table_11)
					else
						onTouchEnded(state_table_11)
						state_table_11 = nil
					end
				end

				return UserInputState ~= nil
			end

			local flagTable = {}

			for index_15, SECOND_2 in SECONDTable do
				if not SECOND_2.Frame.Visible then
					continue
				end

				flagTable[index_15] = TouchLook.shown(SECOND_2.Label)
			end

			local XTable, v_85 = jumpButton()
			local v_86 = {}
			local v_87 = {}

			for index_16, SECOND_3 in SECONDTable do
				local frame_4 = SECOND_3.Frame
				local Small = SECOND_3.Label:FindFirstChild("Small")
				v_86[index_16] = SECOND_3.Size
				local config = {
					["X"] = nil,
					["find"] = nil,
					["AbsolutePosition"] = nil,
					["AbsoluteSize"] = nil,
					["walksInstead"] = nil,
					["clear"] = nil,
					["Name"] = nil,
					["GuiObject"] = nil,
					["Size"] = SECOND_3.Size,
					["Points"] = { frame_4.Size.X.Offset, frame_4.Size.Y.Offset },
					["At"] = { frame_4.AbsolutePosition.X, frame_4.AbsolutePosition.Y },
					["Drawn"] = { frame_4.AbsoluteSize.X, frame_4.AbsoluteSize.Y },
					["TextSize"] = SECOND_3.Label.TextSize,
					["TextMost"] = SECOND_3.TextSize
				}
				local TextSize

				if Small and Small.Visible then
					TextSize = Small.TextSize
				else
					TextSize = nil
				end

				config.Small = TextSize
				config.Visible = frame_4.Visible
				v_87[index_16] = config
			end

			return {
				["new"] = nil,
				["At"] = nil,
				["UserInputState"] = nil,
				["Enum"] = nil,
				["End"] = nil,
				["Cancel"] = nil,
				["isTouch"] = nil,
				["Enabled"] = nil,
				["Shamisen"] = nil,
				["TouchSensitivity"] = nil,
				["onTouchStarted"] = nil,
				["Until"] = nil,
				["Enabled"] = TouchControls.Enabled,
				["Shown"] = flagTable,
				["Scale"] = UIScale.Scale,
				["JumpFound"] = XTable ~= nil,
				["JumpRadius"] = v_85,
				["Editing"] = SizesTable ~= nil,
				["Layout"] = SizesTable or capturedVar_u_3,
				["Saved"] = capturedVar_u_3,
				["Selected"] = param_5,
				["Sizes"] = v_86,
				["Buttons"] = v_87,
				["Readout"] = Size.Text
			}
		end
		StudioTouchControlsInput.OnInvoke = getFrame

		StudioTouchControlsInput.Parent = ReplicatedStorage
	end
end
editLayoutTable.start = start

return editLayoutTable
