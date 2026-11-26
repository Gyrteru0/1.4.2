-- [[ game.StarterPlayer.StarterPlayerScripts.Client.FreeCam ]]
-- Decompiled with x2125.xyz
game:GetService("CollectionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Bounds = require(Shared.Bounds)
local Fighting = require(Shared.Fighting)
local SwordConfig = require(Shared.SwordConfig)
local CameraLock = require(script.Parent.CameraLock)
local Gamepad = require(script.Parent.Gamepad)
local HideUI = require(script.Parent.HideUI)
local Hud = require(script.Parent.Hud)
local InputMode = require(script.Parent.InputMode)
local Keybinds = require(script.Parent.Keybinds)
local Language = require(script.Parent.Language)
local ScreenScale = require(script.Parent.ScreenScale)
local SwordController = require(script.Parent.SwordController)
local TouchLook = require(script.Parent.TouchLook)
local UIState = require(script.Parent.UIState)
local WalkEase = require(script.Parent.WalkEase)
local GuiService = game:GetService("GuiService")
local StarterPlayer = game:GetService("StarterPlayer")
local t = Language.t
local localPlayer = Players.LocalPlayer
local state_table = {
	["JumpAction"] = 90,
	["InputAction"] = 35
}
local collection = {
	0.05,
	0.1,
	0.2,
	0.35,
	0.5,
	0.75,
	1,
	1.5,
	2
}
local font = Enum.Font.GothamMedium
local color = Color3.fromRGB(24, 22, 20)
local color_2 = Color3.fromRGB(240, 236, 226)
local keyCode = Enum.KeyCode.Space
local keyCode_2 = Enum.KeyCode.LeftControl
local collectionTable = { Enum.KeyCode.LeftShift, Enum.KeyCode.RightShift }
local toggleTable = {}
local flag = false
local flag_2 = 0
local vector3 = -0.2
local v_u_1 = Vector3.new(0, 0, 0)
local v_u_2 = Vector3.new(0, 0, 0)
local position = Vector3.new(0, 0, 0)
local flag_3 = false
local collectionState = {}
local vector3_2 = nil
local flag_4 = false
local flag_5 = false
local flag_6 = false
local Enabled = nil
local param = false
local param_2 = false
local flag_7 = false
local v_3 = math.rad(SwordConfig.Camera.FieldOfView) / 2
local value = math.tan(v_3)
local value_2 = math.rad(state_table.Widest) / 2
local v_4 = value / math.tan(value_2)
local capturedVar_u_5 = math.log(v_4)
local value_3 = math.rad(state_table.Narrowest) / 2
local v_6 = value / math.tan(value_3)
local capturedVar_u_7 = math.log(v_6)
local amount = 0
local amount_2 = 0
local amount_3 = 0
local FieldOfView = nil
local flag_8 = false
local flag_9 = false
local flag_10 = false
local flag_11 = false
local state_table_2 = nil
local value_4 = 1
local flag_12 = false
local FreeCamHint = nil
local vector2 = Vector2.new(190, 44)
local gui = nil
local amount_4 = (-1 / 0)
local gui_2 = nil
local flag_13 = true
local param_3 = nil
local Enabled_2 = nil
local FreeCam = nil
local Words = nil
local overlapParams = OverlapParams.new()
overlapParams.FilterType = Enum.RaycastFilterType.Exclude
overlapParams.RespectCanCollide = true
local raycastParams = RaycastParams.new()
raycastParams.FilterType = Enum.RaycastFilterType.Exclude
raycastParams.RespectCanCollide = true
raycastParams.IgnoreWater = true
local AfterFight = Fighting.Peace.AfterFight
local amount_5 = (-1 / 0)

local function living() --[[ Line: 289 ]]
	--[[
	Upvalues:
		[1] = localPlayer
	--]]
	local character = localPlayer.Character
	local v_8

	if character then
		v_8 = character:FindFirstChildOfClass("Humanoid")
	else
		v_8 = character
	end

	if v_8 == nil or v_8.Health <= 0 then
		return nil, nil
	else
		return character, v_8
	end
end

local function fighting(flag_14: userdata) --[[ Line: 300 ]]
	--[[
	Upvalues:
		[1] = t
		[2] = localPlayer
		[3] = amount_5
		[4] = AfterFight
	--]]
	local flag_15 = workspace:GetServerTimeNow()

	if flag_15 < (flag_14:GetAttribute("StaggerUntil") or 0) or flag_15 < (flag_14:GetAttribute("PoiseBrokenUntil") or 0) then
		return t("Free cam: not during a fight.")
	elseif flag_14:GetAttribute("Duel") == nil and (localPlayer:GetAttribute("GhostSealed") ~= true and localPlayer:GetAttribute("InDojo") ~= true) then
		if os.clock() - amount_5 < AfterFight then
			return t("Free cam: not during a fight.")
		else
			return nil
		end
	else
		return t("Free cam: not during a fight.")
	end
end

local function why() --[[ Line: 318 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = UIState
		[3] = t
		[4] = fighting
		[5] = SwordController
	--]]
	local character_2 = localPlayer.Character
	local v_9

	if character_2 then
		v_9 = character_2:FindFirstChildOfClass("Humanoid")
	else
		v_9 = character_2
	end

	if v_9 == nil or v_9.Health <= 0 then
		character_2 = nil
	end

	if character_2 == nil or not UIState.Playing then
		return t("Free cam: not now.")
	elseif UIState.Forging or (UIState.Shamisen or (UIState.Waxing or (UIState.Reading or UIState.Talking))) then
		return t("Free cam: not now.")
	else
		v_9 = fighting(character_2)

		if v_9 then
			return v_9
		elseif SwordController.swordSettled() then
			return nil
		else
			return t("Free cam: put the sword away first.")
		end
	end
end
toggleTable.why = why

local function isOn() --[[ Line: 336 ]]
	--[[
	Upvalues:
		[1] = flag
	--]]
	return flag
end
toggleTable.isOn = isOn

local function ownsCamera() --[[ Line: 340 ]]
	--[[
	Upvalues:
		[1] = flag
	--]]
	return flag
end
toggleTable.ownsCamera = ownsCamera

local function changed(self: (...any) -> ...any) --[[ Line: 344 ]]
	--[[
	Upvalues:
		[1] = collectionState
		[2] = flag
	--]]
	table.insert(collectionState, self)
	self(flag)
end
toggleTable.changed = changed

local function tell() --[[ Line: 349 ]]
	--[[
	Upvalues:
		[1] = collectionState
		[2] = flag
	--]]
	for index, collection_2 in collectionState do
		task.spawn(collection_2, flag)
	end
end

local function findJump() --[[ Line: 359 ]]
	--[[
	Upvalues:
		[1] = gui
		[2] = amount_4
		[3] = StarterPlayer
		[4] = localPlayer
	--]]
	if gui and gui.Parent then
		return gui
	end

	gui = nil

	if os.clock() - amount_4 < 1 then
		return nil
	end

	amount_4 = os.clock()
	local v_10 = StarterPlayer:FindFirstChild("PlayerModule")
	local collectionData = {}

	if v_10 then
		v_10 = v_10:FindFirstChild("InputContexts")
	end

	__set_list(collectionData, 1, {v_10, localPlayer:FindFirstChild("InputContexts")})

	for index_2, v_12 in collectionData do
		local v_12

		if v_12 then
			v_12 = v_12:FindFirstChild("CharacterContext")
		end

		if v_12 then
			v_12 = v_12:FindFirstChild("JumpAction") or v_12:FindFirstChild("Jump")
		end

		if not (v_12 and v_12:IsA("InputAction")) then
			continue
		end

		gui = v_12
		return v_12
	end

	return nil
end

local function jumpHeld(Jump: userdata) --[[ Line: 383 ]]
	--[[
	Upvalues:
		[1] = findJump
	--]]
	local Jump_2 = Jump.Jump

	if Jump_2 then
		Jump.Jump = false
	end

	local flag_16 = findJump()

	if flag_16 then
		local v_13, v_14 = pcall(function() --[[ Line: 390 ]]
			--[[
			Upvalues:
				[1] = flag_16
			--]]
			return flag_16:GetState()
		end)
		local Jump_3 = v_13 and v_14 == true and true or Jump_2
	end

	return Jump_2
end

local function touch(self_2: boolean, param_4: boolean) --[[ Line: 402 ]]
	--[[
	Upvalues:
		[1] = param
		[2] = param_2
	--]]
	param = self_2
	param_2 = param_4
end
toggleTable.touch = touch

local function setMenuClose(self_3: (...any) -> ...any) --[[ Line: 408 ]]
	--[[
	Upvalues:
		[1] = param_3
	--]]
	param_3 = self_3
end
toggleTable.setMenuClose = setMenuClose

local function setJump(flag_17: boolean) --[[ Line: 413 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = gui_2
		[3] = flag_13
	--]]
	if flag_17 then
		local v_15 = localPlayer.Character

		if v_15 then
			v_15 = v_15:FindFirstChildOfClass("Humanoid")
		end

		if v_15 == nil or v_15.Health <= 0 then
			v_15 = nil
		end

		if v_15 and gui_2 == nil then
			local v_16 = v_15:GetStateEnabled(Enum.HumanoidStateType.Jumping)
			v_15:SetStateEnabled(Enum.HumanoidStateType.Jumping, false)
			gui_2 = v_15
			return
		end
	elseif gui_2 then
		if gui_2.Parent then
			gui_2:SetStateEnabled(Enum.HumanoidStateType.Jumping, flag_13)
		end

		gui_2 = nil
	end
end

local function clearHint() --[[ Line: 430 ]]
	--[[
	Upvalues:
		[1] = Enabled
	--]]
	local Enabled_3 = Enabled
	Enabled = nil

	if Enabled_3 then
		Enabled_3:Destroy()
	end
end

local function fovOf(value_5: number) --[[ Line: 439 ]]
	--[[
	Upvalues:
		[1] = value
	--]]
	local value_6 = value / math.exp(value_5)
	local v_17 = math.atan(value_6) * 2
	return math.deg(v_17)
end

local function zoomOf(param_5: number) --[[ Line: 444 ]]
	--[[
	Upvalues:
		[1] = value
		[2] = capturedVar_u_5
		[3] = capturedVar_u_7
	--]]
	local value_7 = math.clamp(param_5, 1, 170)
	local value_8 = math.rad(value_7) / 2
	value_7 = value / math.tan(value_8)
	value_8 = math.log(value_7)
	return math.clamp(value_8, capturedVar_u_5, capturedVar_u_7)
end

local function clearReadout() --[[ Line: 450 ]]
	--[[
	Upvalues:
		[1] = FreeCamHint
	--]]
	local FreeCamHint_4 = FreeCamHint
	FreeCamHint = nil

	if FreeCamHint_4 then
		FreeCamHint_4:Destroy()
	end
end

local function readout() --[[ Line: 462 ]]
	--[[
	Upvalues:
		[1] = FreeCamHint
		[2] = localPlayer
		[3] = ScreenScale
		[4] = font
		[5] = color_2
		[6] = color
		[7] = t
		[8] = value_4
		[9] = TweenService
	--]]
	local FreeCamHint_5 = FreeCamHint
	FreeCamHint = nil

	if FreeCamHint_5 then
		FreeCamHint_5:Destroy()
	end

	local gui_3 = localPlayer:FindFirstChildOfClass("PlayerGui")

	if gui_3 ~= nil then
		local FreeCamHint_3 = Instance.new("ScreenGui")
		FreeCamHint_3.Name = "FreeCamHint"
		FreeCamHint_3.ResetOnSpawn = false
		FreeCamHint_3.IgnoreGuiInset = true
		FreeCamHint_3.DisplayOrder = 60
		ScreenScale.apply(FreeCamHint_3)
		local Speed = Instance.new("TextLabel")
		Speed.Name = "Speed"
		Speed.BackgroundTransparency = 1
		Speed.AnchorPoint = Vector2.new(0.5, 1)
		Speed.Position = UDim2.new(0.5, 0, 1, -188)
		Speed.Size = UDim2.new(1, -80, 0, 26)
		Speed.Font = font
		Speed.TextSize = 18
		Speed.TextYAlignment = Enum.TextYAlignment.Bottom
		Speed.TextColor3 = color_2
		Speed.TextStrokeColor3 = color
		Speed.TextStrokeTransparency = 0.6
		Speed.Text = t("SPEED {speed}", {
			["tell"] = nil,
			["speed"] = string.format("%.2f x", value_4)
		})
		Speed.Parent = FreeCamHint_3
		FreeCamHint_3.Parent = gui_3
		FreeCamHint = FreeCamHint_3
		task.delay(1.2, function() --[[ Line: 490 ]]
			--[[
			Upvalues:
				[1] = FreeCamHint
				[2] = FreeCamHint_3
				[3] = TweenService
				[4] = Speed
			--]]
			if FreeCamHint == FreeCamHint_3 then
				TweenService:Create(Speed, TweenInfo.new(0.4), {
					["Health"] = 1,
					["workspace"] = 1
				}):Play()
				task.delay(0.4, function() --[[ Line: 495 ]]
					--[[
					Upvalues:
						[1] = FreeCamHint
						[2] = FreeCamHint_3
					--]]
					if FreeCamHint == FreeCamHint_3 then
						FreeCamHint = nil
					end

					FreeCamHint_3:Destroy()
				end)
			end
		end)
	end
end

local function stepSpeed(value_9: number) --[[ Line: 506 ]]
	--[[
	Upvalues:
		[1] = collection
		[2] = value_4
		[3] = flag
		[4] = readout
	--]]
	local index_3 = 1

	for index_4, collection_3 in collection do
		local flag_18 = collection_3 - value_4
		local flag_19 = math.abs(flag_18)
		flag_18 = collection[index_3] - value_4

		if flag_19 >= math.abs(flag_18) then
			continue
		end

		index_3 = index_4
	end

	local flag_18 = index_3 + value_9
	index_3 = #collection
	local v_18 = collection[math.clamp(flag_18, 1, index_3)]

	if flag then
		readout()
	end
end

local function wheel(value_10: number, flag_20: boolean) --[[ Line: 521 ]]
	--[[
	Upvalues:
		[1] = flag_12
		[2] = stepSpeed
		[3] = amount_2
		[4] = capturedVar_u_5
		[5] = capturedVar_u_7
	--]]
	if flag_20 then
		flag_12 = true
		stepSpeed(value_10 > 0 and 1 or -1)
	else
		local v_19 = amount_2 + value_10 * 0.13976194237515863
		amount_2 = math.clamp(v_19, capturedVar_u_5, capturedVar_u_7)
	end
end

local function shiftDown() --[[ Line: 530 ]]
	--[[
	Upvalues:
		[1] = collectionTable
		[2] = UserInputService
	--]]
	for index_5, collection_4 in collectionTable do
		if not UserInputService:IsKeyDown(collection_4) then
			continue
		end

		return true
	end

	return false
end

local function hint() --[[ Line: 544 ]]
	--[[
	Upvalues:
		[1] = Enabled
		[2] = InputMode
		[3] = localPlayer
		[4] = ScreenScale
		[5] = font
		[6] = color_2
		[7] = color
		[8] = t
		[9] = Keybinds
		[10] = TweenService
	--]]
	local Enabled_4 = Enabled
	Enabled = nil

	if Enabled_4 then
		Enabled_4:Destroy()
	end

	if InputMode.isTouch() then
		return
	else
		local flag_21 = InputMode.isGamepad()
		local gui_4 = localPlayer:FindFirstChildOfClass("PlayerGui")

		if gui_4 ~= nil then
			local FreeCamHint_2 = Instance.new("ScreenGui")
			FreeCamHint_2.Name = "FreeCamHint"
			FreeCamHint_2.ResetOnSpawn = false
			FreeCamHint_2.IgnoreGuiInset = true
			FreeCamHint_2.DisplayOrder = 60
			ScreenScale.apply(FreeCamHint_2)
			local Line = Instance.new("TextLabel")
			Line.Name = "Line"
			Line.BackgroundTransparency = 1
			Line.AnchorPoint = Vector2.new(0.5, 1)
			Line.Position = UDim2.new(0.5, 0, 1, -96)
			Line.Size = UDim2.new(1, -80, 0, 88)
			Line.Font = font
			Line.TextSize = 15
			Line.TextWrapped = true
			Line.TextYAlignment = Enum.TextYAlignment.Bottom
			Line.TextColor3 = color_2
			Line.TextStrokeColor3 = color
			Line.TextStrokeTransparency = 0.6

			if flag_21 then
				Line.Text = t("Free cam: left stick flies, right stick looks, {up} up, {down} down, hold {fast} fast. FREE CAM on the menu to leave.", {
					["FindFirstChild"] = nil,
					["InputContexts"] = nil,
					["CharacterContext"] = nil,
					["up"] = Keybinds.padLabel("ButtonR2"),
					["down"] = Keybinds.padLabel("ButtonL2"),
					["fast"] = Keybinds.label("Dash")
				}) .. "\n" .. t("{closer} zoom in, {wider} zoom out, {faster} faster, {slower} slower.", {
					["touch"] = nil,
					["setMenuClose"] = nil,
					["Enum"] = nil,
					["HumanoidStateType"] = nil,
					["closer"] = Keybinds.label("NextTarget"),
					["wider"] = Keybinds.label("Lock"),
					["faster"] = Keybinds.label("Kick"),
					["slower"] = Keybinds.label("HipSwap")
				})
			else
				Line.Text = t("Free cam: movement keys fly, SPACE up, CTRL down, SHIFT fast. {key} to leave.", {
					["exp"] = nil,
					["key"] = Keybinds.label("FreeCam")
				}) .. "\n" .. t("Wheel: zoom. Hold left / right click: slow zoom in / out. SHIFT + wheel: speed.")
			end

			Line.Parent = FreeCamHint_2
			FreeCamHint_2.Parent = gui_4
			Enabled = FreeCamHint_2
			task.delay(8, function() --[[ Line: 594 ]]
				--[[
				Upvalues:
					[1] = Enabled
					[2] = FreeCamHint_2
					[3] = TweenService
					[4] = Line
				--]]
				if Enabled == FreeCamHint_2 then
					TweenService:Create(Line, TweenInfo.new(1), {
						["FindFirstChildOfClass"] = 1,
						["living"] = 1
					}):Play()
					task.delay(1, function() --[[ Line: 599 ]]
						--[[
						Upvalues:
							[1] = Enabled
							[2] = FreeCamHint_2
						--]]
						if Enabled == FreeCamHint_2 then
							Enabled = nil
						end

						FreeCamHint_2:Destroy()
					end)
				end
			end)
		end
	end
end

local function set(self_4: boolean) --[[ Line: 608 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = toggleTable
		[3] = t
		[4] = v_u_1
		[5] = v_u_2
		[6] = flag_2
		[7] = vector3
		[8] = position
		[9] = FieldOfView
		[10] = amount
		[11] = amount_2
		[12] = amount_3
		[13] = SwordController
		[14] = UIState
		[15] = WalkEase
		[16] = flag_6
		[17] = localPlayer
		[18] = gui_2
		[19] = flag_13
		[20] = flag_3
		[21] = HideUI
		[22] = hint
		[23] = param
		[24] = param_2
		[25] = flag_7
		[26] = Enabled
		[27] = FreeCamHint
		[28] = vector3_2
		[29] = flag_4
		[30] = flag_8
		[31] = flag_9
		[32] = flag_10
		[33] = flag_11
		[34] = state_table_2
		[35] = flag_12
		[36] = collectionState
	--]]
	if self_4 == flag then
		return nil
	end

	local v_20

	if self_4 then
		v_20 = toggleTable.why()

		if v_20 then
			return v_20
		end

		v_20 = workspace.CurrentCamera

		if v_20 == nil then
			return t("Free cam: not now.")
		end

		v_u_2 = v_20.CFrame.Position
		local LookVector = v_20.CFrame.LookVector
		local v_21 = -LookVector.X
		local v_22 = -LookVector.Z
		flag_2 = math.atan2(v_21, v_22)
		local v_23 = math.clamp(LookVector.Y, -1, 1)
		local v_24 = math.asin(v_23)
		vector3 = math.clamp(v_24, -1.45, 1.45)
		position = Vector3.new(0, 0, 0)
		FieldOfView = v_20.FieldOfView
		amount = 0
		amount_2 = 0
		amount_3 = 0
		SwordController.letGo()
		flag = true
		UIState.FreeCam = true
		WalkEase.hold(true)
		flag_6 = true
		local v_25 = localPlayer.Character

		if v_25 then
			v_25 = v_25:FindFirstChildOfClass("Humanoid")
		end

		if v_25 == nil or v_25.Health <= 0 then
			v_25 = nil
		end

		if v_25 and gui_2 == nil then
			local v_26 = v_25:GetStateEnabled(Enum.HumanoidStateType.Jumping)
			v_25:SetStateEnabled(Enum.HumanoidStateType.Jumping, false)
			gui_2 = v_25
		end

		flag_3 = HideUI.isOn()

		if not flag_3 then
			HideUI.set(true, true)
		end

		hint()
	else
		flag = false
		UIState.FreeCam = false
		WalkEase.hold(false)
		flag_6 = false

		if gui_2 then
			if gui_2.Parent then
				gui_2:SetStateEnabled(Enum.HumanoidStateType.Jumping, flag_13)
			end

			gui_2 = nil
		end

		param = false
		param_2 = false
		flag_7 = false

		if not flag_3 then
			HideUI.set(false)
		end

		v_20 = Enabled
		Enabled = nil

		if v_20 then
			v_20:Destroy()
		end

		v_20 = FreeCamHint
		FreeCamHint = nil

		if v_20 then
			v_20:Destroy()
		end

		vector3_2 = nil
		flag_4 = false
		flag_8 = false
		flag_9 = false
		flag_10 = false
		flag_11 = false
		state_table_2 = nil
		flag_12 = false
		amount = 0
		amount_2 = 0
		amount_3 = 0
		v_20 = workspace.CurrentCamera

		if v_20 and FieldOfView then
			v_20.FieldOfView = FieldOfView
		end

		FieldOfView = nil
	end

	for index_6, collection_5 in collectionState do
		task.spawn(collection_5, flag)
	end

	return nil
end
toggleTable.set = set

local function toggle(self_5: boolean?) --[[ Line: 674 ]]
	--[[
	Upvalues:
		[1] = toggleTable
		[2] = flag
		[3] = Hud
	--]]
	local flag_22 = toggleTable.set(not flag)

	if flag_22 and self_5 then
		Hud.notice(flag_22, 4)
	end

	return flag_22
end
toggleTable.toggle = toggle

local function look(self_6: userdata) --[[ Line: 682 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = LookSensitivity
		[3] = UIState
		[4] = amount
		[5] = flag_2
		[6] = vector3
	--]]
	if flag then
		local value_11 = LookSensitivity.LookSensitivity * UIState.mouseScale()
		local X = -amount
		local value_12 = math.exp(X)
		X = value_11 * math.min(1, value_12)
		flag_2 = flag_2 - self_6.X * X.X
		value_12 = vector3 - self_6.Y * X.Y
		vector3 = math.clamp(value_12, -1.45, 1.45)
	end
end
toggleTable.look = look

local function clearShare(value_13: vector, value_14: vector, RightVector: Vector2) --[[ Line: 700 ]]
	--[[
	Upvalues:
		[1] = CameraLock
		[2] = raycastParams
	--]]
	local position_2 = value_14 - value_13
	local Magnitude = position_2.Magnitude

	if Magnitude < 0.0001 then
		return 1
	end

	local v_27 = CameraLock.cameraSkip()

	for index_7, X_2 in CameraLock.CORNERS do
		local v_28 = value_13 + (RightVector.RightVector * (X_2.X * CameraLock.CLEAR_SPREAD.X) + RightVector.UpVector * (X_2.Y * CameraLock.CLEAR_SPREAD.Y))
		local v_29 = table.clone(v_27)

		for index_8 = 1, 8 do
			raycastParams.FilterDescendantsInstances = v_29
			local Distance = workspace:Raycast(v_28, position_2, raycastParams)

			if Distance == nil then
				break
			end

			if CameraLock.stopsCamera(Distance.Instance) then
				local value_15 = Distance.Distance - 0.8
				local v_30 = math.max(value_15, 0) / Magnitude
				local v_31 = math.min(v_31, v_30)
				break
			end

			table.insert(v_29, Distance.Instance)
		end
	end

	return 1
end

local function stuck(param_6: vector) --[[ Line: 738 ]]
	--[[
	Upvalues:
		[1] = overlapParams
		[2] = CameraLock
	--]]
	overlapParams.FilterDescendantsInstances = CameraLock.cameraSkip()

	for index_9, entry in workspace:GetPartBoundsInBox(CFrame.new(param_6), Vector3.new(0.25, 0.25, 0.25), overlapParams) do
		if not CameraLock.stopsCamera(entry) then
			continue
		end

		return true
	end

	return false
end

local function asked(RightVector_2: Vector2, param_7: boolean) --[[ Line: 749 ]]
	--[[
	Upvalues:
		[1] = vector3_2
		[2] = WalkEase
		[3] = param
		[4] = flag_4
		[5] = param_2
		[6] = InputMode
		[7] = Gamepad
		[8] = flag_7
		[9] = UserInputService
		[10] = keyCode
		[11] = keyCode_2
		[12] = collectionTable
		[13] = flag_12
	--]]
	local X_3 = vector3_2 or WalkEase.moveInput()
	local value_16 = param_7 and 1 or 0
	local value_17 = param and 1 or 0
	local flag_23 = flag_4 or param_2
	local Y

	if vector3_2 == nil and InputMode.isGamepad() then
		local Unit = Gamepad.trigger("ButtonR2")
		Y = Gamepad.trigger("ButtonL2")

		if Unit > 0.1 then
			local v_32 = math.max(value_16, Unit)
		end

		if Y > 0.1 then
			local v_33 = math.max(value_17, Y)
		end

		flag_23 = flag_23 or flag_7
	end

	if vector3_2 ~= nil or UserInputService:GetFocusedTextBox() then
		if vector3_2 then
			Y = X_3.Y
		else
			Y = value_16 - value_17
		end

		local Unit = RightVector_2.RightVector * X_3.X + RightVector_2.LookVector * -X_3.Z + Vector3.new(0, Y, 0)

		if Unit.Magnitude > 1 then
			local Unit_2 = Unit.Unit
		end

		return Unit, flag_23
	end

	value_16 = UserInputService:IsKeyDown(keyCode) and 1 or value_16
	value_17 = UserInputService:IsKeyDown(keyCode_2) and 1 or value_17

	for index_10, collection_6 in collectionTable do
		if not UserInputService:IsKeyDown(collection_6) then
			continue
		end

		if true then
			if not flag_12 then
				flag_23 = true
			end
		else
			flag_12 = false
		end

		if vector3_2 then
			Y = X_3.Y
		else
			Y = value_16 - value_17
		end

		local Unit = RightVector_2.RightVector * X_3.X + RightVector_2.LookVector * -X_3.Z + Vector3.new(0, Y, 0)

		if Unit.Magnitude > 1 then
			local Unit_2 = Unit.Unit
		end

		return Unit, flag_23
	end

	if false then
		if not flag_12 then
			flag_23 = true
		end
	else
		flag_12 = false
	end

	if vector3_2 then
		Y = X_3.Y
	else
		Y = value_16 - value_17
	end

	local Unit = RightVector_2.RightVector * X_3.X + RightVector_2.LookVector * -X_3.Z + Vector3.new(0, Y, 0)

	if Unit.Magnitude > 1 then
		local Unit_2 = Unit.Unit
	end

	return Unit, flag_23
end

local function endNow() --[[ Line: 791 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = UIState
		[3] = fighting
	--]]
	local character_3 = localPlayer.Character
	local v_34

	if character_3 then
		v_34 = character_3:FindFirstChildOfClass("Humanoid")
	else
		v_34 = character_3
	end

	if v_34 == nil or v_34.Health <= 0 then
		character_3 = nil
	end

	if character_3 == nil or not UIState.Playing then
		return nil
	elseif UIState.Forging or (UIState.Shamisen or UIState.Waxing) then
		return nil
	else
		return fighting(character_3)
	end
end

local function update(self_7: number) --[[ Line: 803 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = UIState
		[3] = toggleTable
		[4] = findJump
		[5] = fighting
		[6] = Hud
		[7] = t
		[8] = vector3
		[9] = flag_2
		[10] = asked
		[11] = state_table_2
		[12] = flag_8
		[13] = flag_10
		[14] = flag_9
		[15] = flag_11
		[16] = amount_2
		[17] = value_4
		[18] = capturedVar_u_5
		[19] = capturedVar_u_7
		[20] = amount_3
		[21] = amount
		[22] = position
		[23] = Bounds
		[24] = v_u_1
		[25] = clearShare
		[26] = flag_5
		[27] = stuck
		[28] = v_u_2
		[29] = value
		[30] = UserInputService
	--]]
	local camera = workspace.CurrentCamera

	if camera == nil then
		return
	else
		local character_4 = localPlayer.Character
		local v_35

		if character_4 then
			v_35 = character_4:FindFirstChildOfClass("Humanoid")
		else
			v_35 = character_4
		end

		if v_35 == nil or v_35.Health <= 0 then
			character_4 = nil
			v_35 = nil
		end

		if character_4 == nil or (not UIState.Playing or (UIState.Forging or (UIState.Shamisen or UIState.Waxing))) then
			toggleTable.set(false)
			return
		else
			local Jump_4

			if v_35 then
				Jump_4 = v_35.Jump

				if Jump_4 then
					v_35.Jump = false
				end

				local flag_24 = findJump()

				if flag_24 then
					local v_36, v_37 = pcall(function() --[[ Line: 390 ]]
						--[[
						Upvalues:
							[1] = flag_24
						--]]
						return flag_24:GetState()
					end)
					local Jump_5 = v_36 and v_37 == true and true or Jump_4
				end
			else
				Jump_4 = false
			end

			local character_5 = localPlayer.Character
			local v_38

			if character_5 then
				v_38 = character_5:FindFirstChildOfClass("Humanoid")
			else
				v_38 = character_5
			end

			if v_38 == nil or v_38.Health <= 0 then
				character_5 = nil
			end

			local flag_25

			if character_5 == nil or not UIState.Playing or (UIState.Forging or (UIState.Shamisen or UIState.Waxing)) then
				flag_25 = nil
			else
				flag_25 = fighting(character_5)
			end

			if flag_25 then
				toggleTable.set(false)
				Hud.notice(t("Free cam off: a fight started."), 4)
			else
				local LookVector_2 = CFrame.fromEulerAnglesYXZ(vector3, flag_2, 0)
				local position_3, flag_26 = asked(LookVector_2, Jump_4)

				if UIState.uiBlocked() then
					flag_26 = false
					position_3 = Vector3.new(0, 0, 0)
				end

				local v_39 = state_table_2 or ((flag_8 or flag_10) and 1 or 0) - ((flag_9 or flag_11) and 1 or 0)
				local value_18 = UIState.uiBlocked() and 0 or v_39

				if value_18 ~= 0 then
					local v_40 = amount_2 + value_18 * 0.4054651081081644 * value_4 * (flag_26 and 3 or 1) * self_7
					amount_2 = math.clamp(v_40, capturedVar_u_5, capturedVar_u_7)
				end

				local value_19 = math.min(self_7, 0.05)
				amount_3 = amount_3 + ((amount_2 - amount) * 49 - amount_3 * 14) * value_19
				local v_41 = amount + amount_3 * value_19
				amount = math.clamp(v_41, capturedVar_u_5, capturedVar_u_7)
				local position_4 = position
				local value_20 = position_3 * 60 * value_4 * (flag_26 and 3 or 1) - position
				local value_21 = self_7 * 8
				position = position_4 + value_20 * math.min(value_21, 1)
				local value_22 = Bounds.freeCamStop(v_u_1, v_u_1 + position * self_7)
				local value_23 = clearShare(v_u_1, value_22, LookVector_2)
				local position_5 = v_u_1 + (value_22 - v_u_1) * value_23

				if value_23 < 1 then
					position = position * value_23
				end

				flag_5 = stuck(position_5)

				if flag_5 then
					position_5 = v_u_2
					position = Vector3.new(0, 0, 0)
				else
					v_u_2 = position_5
				end

				v_u_1 = position_5
				camera.CameraType = Enum.CameraType.Scriptable
				camera.CFrame = CFrame.new(v_u_1) * LookVector_2
				camera.Focus = CFrame.new(v_u_1 + LookVector_2.LookVector * 10)
				local value_24 = value / math.exp(amount)
				local v_42 = math.atan(value_24) * 2
				camera.FieldOfView = math.deg(v_42)

				if not UIState.uiBlocked() then
					UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
				end
			end
		end
	end
end
toggleTable.update = update

local function studio() --[[ Line: 866 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = Bounds
		[3] = v_u_1
		[4] = stuck
		[5] = v_u_2
		[6] = position
		[7] = flag_2
		[8] = vector3
		[9] = vector3_2
		[10] = flag_4
		[11] = flag_12
		[12] = stepSpeed
		[13] = amount_2
		[14] = capturedVar_u_5
		[15] = capturedVar_u_7
		[16] = state_table_2
		[17] = value
		[18] = amount
		[19] = amount_3
		[20] = value_4
		[21] = toggleTable
		[22] = localPlayer
		[23] = UIState
		[24] = fighting
		[25] = amount_5
		[26] = AfterFight
		[27] = flag_6
		[28] = flag_5
		[29] = HideUI
		[30] = param
		[31] = param_2
		[32] = gui_2
		[33] = Enabled_2
		[34] = Enabled
		[35] = FieldOfView
		[36] = state_table
		[37] = flag_8
		[38] = flag_10
		[39] = flag_9
		[40] = flag_11
		[41] = collection
		[42] = FreeCamHint
		[43] = ReplicatedStorage
	--]]
	local StudioFreeCamInput = Instance.new("BindableFunction")
	StudioFreeCamInput.Name = "StudioFreeCamInput"

	local function getStateTable(self_8, value_25, flag_27, flag_28) --[[ Line: 869 ]]
		--[[
		Upvalues:
			[1] = flag
			[2] = Bounds
			[3] = v_u_1
			[4] = stuck
			[5] = v_u_2
			[6] = position
			[7] = flag_2
			[8] = vector3
			[9] = vector3_2
			[10] = flag_4
			[11] = flag_12
			[12] = stepSpeed
			[13] = amount_2
			[14] = capturedVar_u_5
			[15] = capturedVar_u_7
			[16] = state_table_2
			[17] = value
			[18] = amount
			[19] = amount_3
			[20] = value_4
			[21] = toggleTable
			[22] = localPlayer
			[23] = UIState
			[24] = fighting
			[25] = amount_5
			[26] = AfterFight
			[27] = flag_6
			[28] = flag_5
			[29] = HideUI
			[30] = param
			[31] = param_2
			[32] = gui_2
			[33] = Enabled_2
			[34] = Enabled
			[35] = FieldOfView
			[36] = state_table
			[37] = flag_8
			[38] = flag_10
			[39] = flag_9
			[40] = flag_11
			[41] = collection
			[42] = FreeCamHint
		--]]
		if self_8 == "Put" and (type(value_25) == "number" and (type(flag_27) == "number" and type(flag_28) == "number")) then
			if flag then
				local v_57 = Vector3.new(value_25, flag_27, flag_28)
				local character_6 = Bounds.freeCamWhy(v_57)

				if character_6 then
					return {
						["StaggerUntil"] = nil,
						["GetAttribute"] = nil,
						["PoiseBrokenUntil"] = nil,
						["Refused"] = character_6,
						["At"] = v_u_1,
						["On"] = flag
					}
				end

				if stuck(v_57) then
					return {
						["StaggerUntil"] = "Wall",
						["GetAttribute"] = nil,
						["PoiseBrokenUntil"] = nil,
						["At"] = v_u_1,
						["On"] = flag
					}
				end

				v_u_1 = v_57
				v_u_2 = v_57
				position = Vector3.new(0, 0, 0)
			end
		elseif self_8 == "Aim" and (type(value_25) == "number" and type(flag_27) == "number") then
			local v_57 = math.clamp(flag_27, -1.45, 1.45)
			flag_2 = value_25
			vector3 = v_57
		elseif self_8 == "Fly" then
			if type(value_25) == "number" then
				local v_57 = Vector3.new(value_25, flag_27 or 0, flag_28 or 0)
			else
				local v_57 = nil
			end

			vector3_2 = v_57
		elseif self_8 == "Fast" then
			flag_4 = value_25 == true
		elseif self_8 == "Wheel" and type(value_25) == "number" then
			if flag then
				if flag_27 == true then
					flag_12 = true
					stepSpeed(value_25 > 0 and 1 or -1)
				else
					local v_57 = amount_2 + value_25 * 0.13976194237515863
					amount_2 = math.clamp(v_57, capturedVar_u_5, capturedVar_u_7)
				end
			end
		elseif self_8 == "ZoomHold" then
			if type(value_25) == "number" then
				local stateTableState = math.clamp(value_25, -1, 1)
			else
				local stateTableState = nil
			end

			state_table_2 = stateTableState
		elseif self_8 == "Zoom" and type(value_25) == "number" then
			if flag then
				local stateTableState = math.clamp(value_25, 1, 170)
				local character_6 = math.rad(stateTableState) / 2
				stateTableState = value / math.tan(character_6)
				character_6 = math.log(stateTableState)
				amount_2 = math.clamp(character_6, capturedVar_u_5, capturedVar_u_7)

				if flag_27 == true then
					amount = amount_2
					amount_3 = 0
				end
			end
		elseif self_8 == "SpeedSet" and type(value_25) == "number" then
			value_4 = value_25
			stepSpeed(0)
		elseif self_8 == "SpeedStep" and type(value_25) == "number" then
			stepSpeed(value_25 > 0 and 1 or -1)
		elseif self_8 == true or (self_8 == false or self_8 == "Toggle") then
			if self_8 == "Toggle" then
				self_8 = not flag
			end

			local stateTableState = toggleTable.set(self_8)

			if stateTableState then
				return {
					["StaggerUntil"] = nil,
					["PoiseBrokenUntil"] = nil,
					["Refused"] = stateTableState,
					["On"] = flag
				}
			end
		end

		local stateTableState = {
			["PoiseBrokenUntil"] = nil,
			["CharacterContext"] = nil,
			["GetAttribute"] = nil,
			["JumpAction"] = nil,
			["Jump"] = nil,
			["InputAction"] = nil,
			["IsA"] = nil,
			["findJump"] = nil,
			["GetState"] = nil,
			["pcall"] = nil,
			["jumpHeld"] = nil,
			["touch"] = nil,
			["setMenuClose"] = nil,
			["Enum"] = nil,
			["HumanoidStateType"] = nil,
			["Jumping"] = nil,
			["GetStateEnabled"] = nil,
			["SetStateEnabled"] = nil,
			["setJump"] = nil,
			["Destroy"] = nil,
			["clearHint"] = nil,
			["math"] = nil,
			["exp"] = nil,
			["atan"] = nil,
			["why"] = nil,
			["deg"] = nil,
			["fovOf"] = nil,
			["clamp"] = nil,
			["rad"] = nil,
			["tan"] = nil,
			["On"] = flag
		}

		if flag then
			local character_6 = nil
		else
			local character_6 = toggleTable.why()
		end

		stateTableState.Why = character_6
		stateTableState.At = v_u_1
		stateTableState.Look = Vector2.new(flag_2, vector3)
		stateTableState.Speed = position
		stateTableState.Bound = Bounds.freeCamWhy(v_u_1)
		stateTableState.Ceiling = Bounds.FREE_CAM.Ceiling
		stateTableState.Fence = Bounds.fenceGap(v_u_1.X, v_u_1.Z)
		stateTableState.InsideFence = Bounds.insideFence(v_u_1.X, v_u_1.Z)

		if flag then
			local character_6 = localPlayer.Character

			if character_6 then
				local v_57 = character_6:FindFirstChildOfClass("Humanoid")
			else
				local v_57 = character_6
			end

			if v_57 == nil or v_57.Health <= 0 then
				character_6 = nil
			end

			if character_6 == nil or not UIState.Playing or (UIState.Forging or (UIState.Shamisen or UIState.Waxing)) then
				local v_57 = nil
			else
				local v_57 = fighting(character_6)
			end
		else
			local v_57 = nil
		end

		stateTableState.Ends = v_57
		stateTableState.Blocked = UIState.inputBlocked()
		stateTableState.Fought = os.clock() - amount_5
		stateTableState.AfterFight = AfterFight
		stateTableState.Held = flag_6
		stateTableState.Stuck = flag_5
		stateTableState.HudHidden = HideUI.isOn()
		stateTableState.Touch = {
			["Vector2"] = nil,
			["Reading"] = nil,
			["Down"] = param,
			["Fast"] = param_2
		}

		if gui_2 then
			local v_57 = gui_2:GetStateEnabled(Enum.HumanoidStateType.Jumping)
		else
			local v_57 = nil
		end

		stateTableState.Jumping = v_57

		if Enabled_2 == nil then
			local v_57 = false
		else
			local v_57 = Enabled_2.Enabled
		end

		stateTableState.Pill = v_57
		local v_57 = Enabled

		if v_57 then
			v_57 = Enabled:FindFirstChild("Line")
		end

		stateTableState.Hint = v_57 and v_57:IsA("TextLabel") and {
			["SPEED {speed}"] = nil,
			["speed"] = nil,
			["TextSize"] = nil,
			["Text"] = v_57.Text,
			["Transparency"] = v_57.TextTransparency,
			["Enabled"] = Enabled.Enabled
		} or false
		stateTableState.Forced = vector3_2

		if workspace.CurrentCamera then
			v_57 = workspace.CurrentCamera.FieldOfView
		else
			v_57 = nil
		end

		stateTableState.Fov = v_57
		v_57 = amount_2
		local character_6 = value / math.exp(v_57)
		v_57 = math.atan(character_6) * 2
		stateTableState.FovGoal = math.deg(v_57)
		stateTableState.FovWas = FieldOfView
		v_57 = amount
		stateTableState.Zoom = math.exp(v_57)
		stateTableState.ZoomLimits = state_table
		stateTableState.ZoomHeld = state_table_2 or ((flag_8 or flag_10) and 1 or 0) - ((flag_9 or flag_11) and 1 or 0)
		stateTableState.SpeedScale = value_4
		stateTableState.Speeds = collection
		v_57 = FreeCamHint

		if v_57 then
			v_57 = FreeCamHint:FindFirstChild("Speed")
		end

		stateTableState.Readout = v_57 and v_57:IsA("TextLabel") and {
			["SPEED {speed}"] = nil,
			["speed"] = nil,
			["Text"] = v_57.Text,
			["Transparency"] = v_57.TextTransparency
		} or false
		return stateTableState
	end
	StudioFreeCamInput.OnInvoke = getStateTable

	StudioFreeCamInput.Parent = ReplicatedStorage
end

local collection_7 = {
	"Victim",
	"Attacker",
	"Killer",
	"A",
	"B"
}

local function watchFights() --[[ Line: 974 ]]
	--[[
	Upvalues:
		[1] = ReplicatedStorage
		[2] = localPlayer
		[3] = collection_7
		[4] = amount_5
	--]]
	local Combat = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Combat")

	if Combat:IsA("RemoteEvent") then
		Combat.OnClientEvent:Connect(function(arguments, entityState) --[[ Line: 980 ]]
			--[[
			Upvalues:
				[1] = localPlayer
				[2] = collection_7
				[3] = amount_5
			--]]
			local character_7 = localPlayer.Character

			if character_7 ~= nil and type(entityState) == "table" then
				for index_11, collection_8 in collection_7 do
					if entityState[collection_8] ~= character_7 then
						continue
					end

					amount_5 = os.clock()
					return
				end
			end
		end)
	end
end

local function drawTop() --[[ Line: 1008 ]]
	--[[
	Upvalues:
		[1] = Enabled_2
		[2] = FreeCam
		[3] = InputMode
		[4] = UIState
		[5] = localPlayer
		[6] = ScreenScale
		[7] = vector2
		[8] = GuiService
	--]]
	if Enabled_2 == nil or FreeCam == nil then
		return
	else
		local amount_6 = InputMode.isGamepad()
		local v_58 = (InputMode.isTouch() or amount_6) and (UIState.MenuOpen and UIState.Playing)
		local character_8, v_59

		if v_58 then
			character_8 = localPlayer.Character

			if character_8 then
				v_59 = character_8:FindFirstChildOfClass("Humanoid")
			else
				v_59 = character_8
			end

			if v_59 == nil or v_59.Health <= 0 then
				character_8 = nil
			end

			v_58 = character_8 ~= nil
		end

		if v_1.Enabled ~= v_58 then
			v_1.Enabled = v_58
		end

		if v_58 then
			v_58 = localPlayer:FindFirstChildOfClass("PlayerGui")
			local v_60, AbsolutePosition, v_61

			if amount_6 then
				amount_6 = ScreenScale.get()

				if v_58 then
					v_58 = v_58:FindFirstChild("ShamisenTop")
				end

				character_8 = v_58 ~= nil and v_58:IsA("ScreenGui")

				if character_8 then
					local Enabled_5 = v_58.Enabled
				end

				v_1.IgnoreGuiInset = false
				v_2.AnchorPoint = Vector2.new(1, 0.5)
				v_60 = vector2.X * amount_6
				AbsolutePosition = math.floor(v_60)
				v_60 = vector2.Y * amount_6
				v_2.Size = UDim2.fromOffset(AbsolutePosition, (math.floor(v_60)))
				local v_62 = 28 * amount_6
				v_61 = -math.floor(v_62)

				if character_8 then
					local v_63 = (vector2.Y + 10) * amount_6
					amount_6 = math.floor(v_63)
				else
					amount_6 = 0
				end

				v_2.Position = UDim2.new(1, v_61, 0.5, amount_6)
				return
			else
				if v_58 then
					v_61 = v_58:FindFirstChild("TouchControls")
				else
					v_61 = v_58
				end

				for index_12, entry_2 in { "MENU", "BOARD" } do
					if v_61 then
						v_60 = v_61:FindFirstChild(entry_2, true)
					else
						v_60 = v_61
					end

					if not v_60 or (not v_60:IsA("GuiObject") or (not v_60.Visible or AbsolutePosition ~= nil and v_60.AbsolutePosition.X >= AbsolutePosition.AbsolutePosition.X)) then
						continue
					end

					AbsolutePosition = v_60
				end

				if nil then
					v_61 = AbsolutePosition.AbsoluteSize
				else
					v_61 = Vector2.new(66, 30)
				end

				if v_58 then
					v_58 = v_58:FindFirstChild("ShamisenTop")
				end

				v_60 = v_58 and (v_58:IsA("ScreenGui") and v_58.Enabled)

				if v_60 then
					v_60 = v_58:FindFirstChild("PutAway")
				end

				if v_60 and v_60:IsA("GuiObject") then
					if AbsolutePosition ~= nil then
						if v_60.AbsolutePosition.X >= AbsolutePosition.AbsolutePosition.X then
							v_60 = AbsolutePosition
						end
					end
				else
					v_60 = AbsolutePosition
				end

				if v_60 then
					AbsolutePosition = GuiService:GetGuiInset()
					local v_64 = v_60.AbsolutePosition.Y + AbsolutePosition.Y
					v_1.IgnoreGuiInset = true
					v_2.AnchorPoint = Vector2.new(1, 0)
					v_59 = v_61.X * 1.5
					v_2.Size = UDim2.fromOffset(math.floor(v_59), v_61.Y)
					v_2.Position = UDim2.fromOffset(v_60.AbsolutePosition.X - 8, v_64)
				else
					v_1.IgnoreGuiInset = false
					v_2.AnchorPoint = Vector2.new(1, 0)
					v_2.Size = UDim2.fromOffset(100, 30)
					v_2.Position = UDim2.new(1, -12, 0, 6)
				end
			end
		else
			return
		end
	end
end

local function makeTop() --[[ Line: 1062 ]]
	--[[
	Upvalues:
		[1] = TouchLook
		[2] = UIState
		[3] = param_3
		[4] = toggleTable
		[5] = t
		[6] = Language
		[7] = localPlayer
		[8] = Enabled_2
		[9] = FreeCam
		[10] = Words
		[11] = RunService
		[12] = drawTop
	--]]
	local FreeCamTop = Instance.new("ScreenGui")
	FreeCamTop.Name = "FreeCamTop"
	FreeCamTop.ResetOnSpawn = false
	FreeCamTop.DisplayOrder = 11
	FreeCamTop.Enabled = false
	local FreeCam_2 = Instance.new("TextButton")
	FreeCam_2.Name = "FreeCam"
	FreeCam_2.AutoButtonColor = false
	FreeCam_2.Text = ""
	FreeCam_2.AnchorPoint = Vector2.new(1, 0)
	FreeCam_2.Size = UDim2.fromOffset(100, 30)
	FreeCam_2.Position = UDim2.new(1, -12, 0, 6)
	TouchLook.dress(FreeCam_2, UDim.new(0, 8))
	local Words_2 = TouchLook.label(12)
	Words_2.Name = "Words"
	Words_2.Parent = FreeCam_2
	FreeCam_2.Activated:Connect(function() --[[ Line: 1079 ]]
		--[[
		Upvalues:
			[1] = FreeCamTop
			[2] = UIState
			[3] = param_3
			[4] = toggleTable
		--]]
		if FreeCamTop.Enabled then
			if UIState.MenuOpen and param_3 then
				param_3()
			end

			toggleTable.toggle(true)
		end
	end)
	FreeCam_2.Parent = FreeCamTop

	local function rewrite() --[[ Line: 1089 ]]
		--[[
		Upvalues:
			[1] = Words_2
			[2] = t
		--]]
		Words_2.Text = t("FREE CAM")
	end

	Language.changed(rewrite)
	Words_2.Text = t("FREE CAM")
	FreeCamTop.Parent = localPlayer:WaitForChild("PlayerGui")
	Enabled_2 = FreeCamTop
	FreeCam = FreeCam_2
	Words = Words_2
	RunService.Heartbeat:Connect(drawTop)
end

local function start() --[[ Line: 1099 ]]
	--[[
	Upvalues:
		[1] = watchFights
		[2] = makeTop
		[3] = UserInputService
		[4] = Keybinds
		[5] = toggleTable
		[6] = flag_7
		[7] = flag_10
		[8] = flag_11
		[9] = flag
		[10] = UIState
		[11] = stepSpeed
		[12] = collectionTable
		[13] = flag_12
		[14] = amount_2
		[15] = capturedVar_u_5
		[16] = capturedVar_u_7
		[17] = flag_8
		[18] = flag_9
		[19] = localPlayer
		[20] = amount_5
		[21] = RunService
		[22] = Bounds
		[23] = v_u_1
		[24] = stuck
		[25] = v_u_2
		[26] = position
		[27] = flag_2
		[28] = vector3
		[29] = vector3_2
		[30] = flag_4
		[31] = state_table_2
		[32] = value
		[33] = amount
		[34] = amount_3
		[35] = value_4
		[36] = fighting
		[37] = AfterFight
		[38] = flag_6
		[39] = flag_5
		[40] = HideUI
		[41] = param
		[42] = param_2
		[43] = gui_2
		[44] = Enabled_2
		[45] = Enabled
		[46] = FieldOfView
		[47] = state_table
		[48] = collection
		[49] = FreeCamHint
		[50] = ReplicatedStorage
	--]]
	task.spawn(watchFights)
	task.spawn(makeTop)
	UserInputService.InputBegan:Connect(function(input, flag_29) --[[ Line: 1102 ]]
		--[[
		Upvalues:
			[1] = Keybinds
			[2] = toggleTable
		--]]
		if not Keybinds.handled(input, flag_29) then
			if Keybinds.is(input, "FreeCam") then
				toggleTable.toggle(true)
			end
		end
	end)
	UserInputService.InputBegan:Connect(function(input_2, flag_30) --[[ Line: 1116 ]]
		--[[
		Upvalues:
			[1] = Keybinds
			[2] = flag_7
			[3] = flag_10
			[4] = flag_11
			[5] = flag
			[6] = UIState
			[7] = stepSpeed
		--]]
		if Keybinds.isPad(input_2) then
			if Keybinds.is(input_2, "Dash") then
				flag_7 = true
				return
			elseif Keybinds.is(input_2, "NextTarget") then
				flag_10 = true
				return
			elseif Keybinds.is(input_2, "Lock") then
				flag_11 = true
			elseif flag and not (UIState.uiBlocked() or Keybinds.handled(input_2, flag_30)) then
				if Keybinds.is(input_2, "Kick") then
					stepSpeed(1)
					return
				end

				if Keybinds.is(input_2, "HipSwap") then
					stepSpeed(-1)
				end
			end
		else
			return
		end
	end)
	UserInputService.InputEnded:Connect(function(input_3) --[[ Line: 1134 ]]
		--[[
		Upvalues:
			[1] = Keybinds
			[2] = flag_7
			[3] = flag_10
			[4] = flag_11
		--]]
		if Keybinds.isPad(input_3) then
			if Keybinds.is(input_3, "Dash") then
				flag_7 = false
				return
			elseif Keybinds.is(input_3, "NextTarget") then
				flag_10 = false
			elseif Keybinds.is(input_3, "Lock") then
				flag_11 = false
			end
		else
			return
		end
	end)
	UserInputService.InputChanged:Connect(function(input_4, flag_31) --[[ Line: 1151 ]]
		--[[
		Upvalues:
			[1] = flag
			[2] = UIState
			[3] = collectionTable
			[4] = UserInputService
			[5] = flag_12
			[6] = stepSpeed
			[7] = amount_2
			[8] = capturedVar_u_5
			[9] = capturedVar_u_7
		--]]
		if not flag or (flag_31 or input_4.UserInputType ~= Enum.UserInputType.MouseWheel) then
			return
		end

		if UIState.uiBlocked() or UIState.BoardShown == true then
			return
		end

		local value_26 = math.clamp(input_4.Position.Z, -3, 3)

		if value_26 == 0 then
			return
		end

		for index_13, collection_9 in collectionTable do
			if not UserInputService:IsKeyDown(collection_9) then
				continue
			end

			if true then
				flag_12 = true
				stepSpeed(value_26 > 0 and 1 or -1)
				return
			end

			local v_66 = amount_2 + value_26 * 0.13976194237515863
			amount_2 = math.clamp(v_66, capturedVar_u_5, capturedVar_u_7)
			return
		end

		if false then
			flag_12 = true
			stepSpeed(value_26 > 0 and 1 or -1)
			return
		end

		local v_66 = amount_2 + value_26 * 0.13976194237515863
		amount_2 = math.clamp(v_66, capturedVar_u_5, capturedVar_u_7)
	end)
	UserInputService.InputBegan:Connect(function(input_5, flag_32) --[[ Line: 1163 ]]
		--[[
		Upvalues:
			[1] = flag
			[2] = UIState
			[3] = Keybinds
			[4] = flag_8
			[5] = flag_9
		--]]
		if flag and not (flag_32 or (UIState.uiBlocked() or Keybinds.is(input_5, "FreeCam"))) then
			if input_5.UserInputType == Enum.UserInputType.MouseButton1 then
				flag_8 = true
			elseif input_5.UserInputType == Enum.UserInputType.MouseButton2 then
				flag_9 = true
			end
		else
			return
		end
	end)
	UserInputService.InputEnded:Connect(function(input_6) --[[ Line: 1173 ]]
		--[[
		Upvalues:
			[1] = flag_8
			[2] = flag_9
		--]]
		if input_6.UserInputType == Enum.UserInputType.MouseButton1 then
			flag_8 = false
		elseif input_6.UserInputType == Enum.UserInputType.MouseButton2 then
			flag_9 = false
		end
	end)
	localPlayer.CharacterAdded:Connect(function() --[[ Line: 1180 ]]
		--[[
		Upvalues:
			[1] = amount_5
			[2] = toggleTable
		--]]
		amount_5 = (-1 / 0)
		toggleTable.set(false)
	end)

	if RunService:IsStudio() then
		local StudioFreeCamInput_2 = Instance.new("BindableFunction")
		StudioFreeCamInput_2.Name = "StudioFreeCamInput"

		local function getStateTable_2(self_9, value_27, flag_33, flag_34) --[[ Line: 869 ]]
			--[[
			Upvalues:
				[1] = flag
				[2] = Bounds
				[3] = v_u_1
				[4] = stuck
				[5] = v_u_2
				[6] = position
				[7] = flag_2
				[8] = vector3
				[9] = vector3_2
				[10] = flag_4
				[11] = flag_12
				[12] = stepSpeed
				[13] = amount_2
				[14] = capturedVar_u_5
				[15] = capturedVar_u_7
				[16] = state_table_2
				[17] = value
				[18] = amount
				[19] = amount_3
				[20] = value_4
				[21] = toggleTable
				[22] = localPlayer
				[23] = UIState
				[24] = fighting
				[25] = amount_5
				[26] = AfterFight
				[27] = flag_6
				[28] = flag_5
				[29] = HideUI
				[30] = param
				[31] = param_2
				[32] = gui_2
				[33] = Enabled_2
				[34] = Enabled
				[35] = FieldOfView
				[36] = state_table
				[37] = flag_8
				[38] = flag_10
				[39] = flag_9
				[40] = flag_11
				[41] = collection
				[42] = FreeCamHint
			--]]
			if self_9 == "Put" and (type(value_27) == "number" and (type(flag_33) == "number" and type(flag_34) == "number")) then
				if flag then
					local v_81 = Vector3.new(value_27, flag_33, flag_34)
					local character_9 = Bounds.freeCamWhy(v_81)

					if character_9 then
						return {
							["StaggerUntil"] = nil,
							["GetAttribute"] = nil,
							["PoiseBrokenUntil"] = nil,
							["Refused"] = character_9,
							["At"] = v_u_1,
							["On"] = flag
						}
					end

					if stuck(v_81) then
						return {
							["StaggerUntil"] = "Wall",
							["GetAttribute"] = nil,
							["PoiseBrokenUntil"] = nil,
							["At"] = v_u_1,
							["On"] = flag
						}
					end

					v_u_1 = v_81
					v_u_2 = v_81
					position = Vector3.new(0, 0, 0)
				end
			elseif self_9 == "Aim" and (type(value_27) == "number" and type(flag_33) == "number") then
				local v_81 = math.clamp(flag_33, -1.45, 1.45)
				flag_2 = value_27
				vector3 = v_81
			elseif self_9 == "Fly" then
				if type(value_27) == "number" then
					local v_81 = Vector3.new(value_27, flag_33 or 0, flag_34 or 0)
				else
					local v_81 = nil
				end

				vector3_2 = v_81
			elseif self_9 == "Fast" then
				flag_4 = value_27 == true
			elseif self_9 == "Wheel" and type(value_27) == "number" then
				if flag then
					if flag_33 == true then
						flag_12 = true
						stepSpeed(value_27 > 0 and 1 or -1)
					else
						local v_81 = amount_2 + value_27 * 0.13976194237515863
						amount_2 = math.clamp(v_81, capturedVar_u_5, capturedVar_u_7)
					end
				end
			elseif self_9 == "ZoomHold" then
				if type(value_27) == "number" then
					local stateTableData = math.clamp(value_27, -1, 1)
				else
					local stateTableData = nil
				end

				state_table_2 = stateTableData
			elseif self_9 == "Zoom" and type(value_27) == "number" then
				if flag then
					local stateTableData = math.clamp(value_27, 1, 170)
					local character_9 = math.rad(stateTableData) / 2
					stateTableData = value / math.tan(character_9)
					character_9 = math.log(stateTableData)
					amount_2 = math.clamp(character_9, capturedVar_u_5, capturedVar_u_7)

					if flag_33 == true then
						amount = amount_2
						amount_3 = 0
					end
				end
			elseif self_9 == "SpeedSet" and type(value_27) == "number" then
				value_4 = value_27
				stepSpeed(0)
			elseif self_9 == "SpeedStep" and type(value_27) == "number" then
				stepSpeed(value_27 > 0 and 1 or -1)
			elseif self_9 == true or (self_9 == false or self_9 == "Toggle") then
				if self_9 == "Toggle" then
					self_9 = not flag
				end

				local stateTableData = toggleTable.set(self_9)

				if stateTableData then
					return {
						["StaggerUntil"] = nil,
						["PoiseBrokenUntil"] = nil,
						["Refused"] = stateTableData,
						["On"] = flag
					}
				end
			end

			local stateTableData = {
				["PoiseBrokenUntil"] = nil,
				["CharacterContext"] = nil,
				["GetAttribute"] = nil,
				["JumpAction"] = nil,
				["Jump"] = nil,
				["InputAction"] = nil,
				["IsA"] = nil,
				["findJump"] = nil,
				["GetState"] = nil,
				["pcall"] = nil,
				["jumpHeld"] = nil,
				["touch"] = nil,
				["setMenuClose"] = nil,
				["Enum"] = nil,
				["HumanoidStateType"] = nil,
				["Jumping"] = nil,
				["GetStateEnabled"] = nil,
				["SetStateEnabled"] = nil,
				["setJump"] = nil,
				["Destroy"] = nil,
				["clearHint"] = nil,
				["math"] = nil,
				["exp"] = nil,
				["atan"] = nil,
				["why"] = nil,
				["deg"] = nil,
				["fovOf"] = nil,
				["clamp"] = nil,
				["rad"] = nil,
				["tan"] = nil,
				["On"] = flag
			}

			if flag then
				local character_9 = nil
			else
				local character_9 = toggleTable.why()
			end

			stateTableData.Why = character_9
			stateTableData.At = v_u_1
			stateTableData.Look = Vector2.new(flag_2, vector3)
			stateTableData.Speed = position
			stateTableData.Bound = Bounds.freeCamWhy(v_u_1)
			stateTableData.Ceiling = Bounds.FREE_CAM.Ceiling
			stateTableData.Fence = Bounds.fenceGap(v_u_1.X, v_u_1.Z)
			stateTableData.InsideFence = Bounds.insideFence(v_u_1.X, v_u_1.Z)

			if flag then
				local character_9 = localPlayer.Character

				if character_9 then
					local v_81 = character_9:FindFirstChildOfClass("Humanoid")
				else
					local v_81 = character_9
				end

				if v_81 == nil or v_81.Health <= 0 then
					character_9 = nil
				end

				if character_9 == nil or not UIState.Playing or (UIState.Forging or (UIState.Shamisen or UIState.Waxing)) then
					local v_81 = nil
				else
					local v_81 = fighting(character_9)
				end
			else
				local v_81 = nil
			end

			stateTableData.Ends = v_81
			stateTableData.Blocked = UIState.inputBlocked()
			stateTableData.Fought = os.clock() - amount_5
			stateTableData.AfterFight = AfterFight
			stateTableData.Held = flag_6
			stateTableData.Stuck = flag_5
			stateTableData.HudHidden = HideUI.isOn()
			stateTableData.Touch = {
				["Vector2"] = nil,
				["Reading"] = nil,
				["Down"] = param,
				["Fast"] = param_2
			}

			if gui_2 then
				local v_81 = gui_2:GetStateEnabled(Enum.HumanoidStateType.Jumping)
			else
				local v_81 = nil
			end

			stateTableData.Jumping = v_81

			if Enabled_2 == nil then
				local v_81 = false
			else
				local v_81 = Enabled_2.Enabled
			end

			stateTableData.Pill = v_81
			local v_81 = Enabled

			if v_81 then
				v_81 = Enabled:FindFirstChild("Line")
			end

			stateTableData.Hint = v_81 and v_81:IsA("TextLabel") and {
				["SPEED {speed}"] = nil,
				["speed"] = nil,
				["TextSize"] = nil,
				["Text"] = v_81.Text,
				["Transparency"] = v_81.TextTransparency,
				["Enabled"] = Enabled.Enabled
			} or false
			stateTableData.Forced = vector3_2

			if workspace.CurrentCamera then
				v_81 = workspace.CurrentCamera.FieldOfView
			else
				v_81 = nil
			end

			stateTableData.Fov = v_81
			v_81 = amount_2
			local character_9 = value / math.exp(v_81)
			v_81 = math.atan(character_9) * 2
			stateTableData.FovGoal = math.deg(v_81)
			stateTableData.FovWas = FieldOfView
			v_81 = amount
			stateTableData.Zoom = math.exp(v_81)
			stateTableData.ZoomLimits = state_table
			stateTableData.ZoomHeld = state_table_2 or ((flag_8 or flag_10) and 1 or 0) - ((flag_9 or flag_11) and 1 or 0)
			stateTableData.SpeedScale = value_4
			stateTableData.Speeds = collection
			v_81 = FreeCamHint

			if v_81 then
				v_81 = FreeCamHint:FindFirstChild("Speed")
			end

			stateTableData.Readout = v_81 and v_81:IsA("TextLabel") and {
				["SPEED {speed}"] = nil,
				["speed"] = nil,
				["Text"] = v_81.Text,
				["Transparency"] = v_81.TextTransparency
			} or false
			return stateTableData
		end
		StudioFreeCamInput_2.OnInvoke = getStateTable_2

		StudioFreeCamInput_2.Parent = ReplicatedStorage
	end
end
toggleTable.start = start

return toggleTable
