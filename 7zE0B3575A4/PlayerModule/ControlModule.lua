-- [[ game.StarterPlayer.PlayerModule.ControlModule ]]
-- Decompiled with x2125.xyz
local newTable = {}
newTable.__index = newTable
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local Workspace = game:GetService("Workspace")
local StarterPlayer = game:GetService("StarterPlayer")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local VRService = game:GetService("VRService")
local ContextActionService = game:GetService("ContextActionService")
local CommonUtils = require(script.Parent:WaitForChild("CommonUtils"))
local getUserFlag = CommonUtils.get("FlagUtil")
local flag = getUserFlag.getUserFlag("UserVRFixCameraCloseArticulation")
local flag_2 = getUserFlag.getUserFlag("UserPlayerScriptsCCLIntegrationD") or getUserFlag.getUserFlag("UserPlayerScriptsCCLIntegrationDGA")
local flag_3 = getUserFlag.getUserFlag("UserPlayerScriptsBindActivateOnIAS")
local flag_4 = getUserFlag.getUserFlag("UserPlayerScriptsPlayerControlState2") or getUserFlag.getUserFlag("UserPlayerScriptsPlayerControlState2GA")
local flag_5 = getUserFlag.getUserFlag("UserPlayerScriptsTaskDeferSimulation")
local flag_6 = getUserFlag.getUserFlag("UserPlayerScriptsFixSAuthRenderStepMove")
local flag_7 = getUserFlag.getUserFlag("UserPlayerScriptsSupportMicroGamepad")
local capturedVar_u_1 = getUserFlag.getUserFlag("UserAbilitiesUserInterfaceA")
local flag_8 = getUserFlag.getUserFlag("UserAbilitiesUserInterfaceC")
local flag_9 = getUserFlag.getUserFlag("UserPSUseBindToAnimation")
local flag_10 = getUserFlag.getUserFlag("UserServerAuthorityDontSetAutoRotate")
local flag_11 = getUserFlag.getUserFlag("UserPlayerModuleEngineAPI")
local flag_12 = getUserFlag.getUserFlag("UserControlModuleDisabledUpdate")
local ActionController = require(script:WaitForChild("ActionController"))
local InputReplication

if flag_2 or flag_4 then
	InputReplication = require(script:WaitForChild("InputReplication"))
else
	InputReplication = nil
end

local InputSlots

if flag_2 then
	InputSlots = require(script:WaitForChild("InputSlots"))
else
	InputSlots = nil
end

local DynamicThumbstick

if RunService:IsClient() then
	DynamicThumbstick = require(script:WaitForChild("DynamicThumbstick"))
else
	DynamicThumbstick = nil
end

local ClassicThumbstick = require(script:WaitForChild("ClassicThumbstick"))
local ClickToMoveController = require(script:WaitForChild("ClickToMoveController"))
local TouchJump = require(script:WaitForChild("TouchJump"))
local TouchAbilities

if flag_2 then
	TouchAbilities = require(script:WaitForChild("TouchAbilities"))
else
	TouchAbilities = nil
end

local AbilitiesOverflowMenu

if flag_2 then
	AbilitiesOverflowMenu = require(script:WaitForChild("AbilitiesOverflowMenu"))
else
	AbilitiesOverflowMenu = nil
end

local AbilitiesKeybindBar

if flag_2 then
	AbilitiesKeybindBar = require(script:WaitForChild("AbilitiesKeybindBar"))
else
	AbilitiesKeybindBar = nil
end

local VehicleController = require(script:WaitForChild("VehicleController"))
local AvatarAbilitiesInterface, flag_13

if flag_2 then
	AvatarAbilitiesInterface = require(script:WaitForChild("AvatarAbilitiesInterface"))
	flag_13 = AvatarAbilitiesInterface.get(Players.LocalPlayer)
else
	flag_13 = nil
	AvatarAbilitiesInterface = nil
end

local CameraRotationAction = script.Parent:WaitForChild("InputContexts"):WaitForChild("CameraContext"):WaitForChild("CameraRotationAction")
local contextActionPriority = Enum.ContextActionPriority.Medium.Value
local inFirstPerson = CommonUtils.get("VRFirstPersonState")
local entry = {
	[Enum.TouchMovementMode.DPad] = DynamicThumbstick,
	[Enum.DevTouchMovementMode.DPad] = DynamicThumbstick,
	[Enum.TouchMovementMode.Thumbpad] = DynamicThumbstick,
	[Enum.DevTouchMovementMode.Thumbpad] = DynamicThumbstick,
	[Enum.TouchMovementMode.Thumbstick] = ClassicThumbstick,
	[Enum.DevTouchMovementMode.Thumbstick] = ClassicThumbstick,
	[Enum.TouchMovementMode.DynamicThumbstick] = DynamicThumbstick,
	[Enum.DevTouchMovementMode.DynamicThumbstick] = DynamicThumbstick,
	[Enum.TouchMovementMode.ClickToMove] = ClickToMoveController,
	[Enum.DevTouchMovementMode.ClickToMove] = ClickToMoveController,
	[Enum.TouchMovementMode.Default] = DynamicThumbstick,
	[Enum.ComputerMovementMode.Default] = ActionController,
	[Enum.ComputerMovementMode.KeyboardMouse] = ActionController,
	[Enum.DevComputerMovementMode.KeyboardMouse] = ActionController,
	[Enum.DevComputerMovementMode.Scriptable] = nil,
	[Enum.ComputerMovementMode.ClickToMove] = ClickToMoveController,
	[Enum.DevComputerMovementMode.ClickToMove] = ClickToMoveController
}

local function new() --[[ Line: 123 ]]
	--[[
	Upvalues:
		[1] = newTable
		[2] = RunService
		[3] = Players
		[4] = VehicleController
		[5] = flag_11
		[6] = UserGameSettings
		[7] = flag_2
		[8] = flag_13
		[9] = GuiService
		[10] = UserInputService
		[11] = flag_3
		[12] = ContextActionService
	--]]
	local playerGuiAddedConn = setmetatable({}, newTable)

	if RunService:IsServer() then
		return playerGuiAddedConn
	end

	playerGuiAddedConn.controllers = {}
	playerGuiAddedConn.activeControlModule = nil
	playerGuiAddedConn.activeController = nil
	playerGuiAddedConn.touchJumpController = nil
	playerGuiAddedConn.touchAbilitiesController = nil
	playerGuiAddedConn.abilitiesOverflowController = nil
	playerGuiAddedConn.abilitiesKeybindBarController = nil
	playerGuiAddedConn.moveFunction = Players.LocalPlayer.Move
	playerGuiAddedConn.humanoid = nil
	playerGuiAddedConn.controlsEnabled = true
	playerGuiAddedConn.enabled = false
	playerGuiAddedConn.humanoidSeatedConn = nil
	playerGuiAddedConn.vehicleController = nil
	playerGuiAddedConn.touchControlFrame = nil
	playerGuiAddedConn.abilitiesGui = nil
	playerGuiAddedConn.abilitiesFrame = nil
	playerGuiAddedConn.currentTorsoAngle = 0
	playerGuiAddedConn.inputMoveVector = Vector3.new(0, 0, 0)
	playerGuiAddedConn.renderedRotationOverride = nil
	playerGuiAddedConn.vehicleController = VehicleController.new()

	if not flag_11 then
		Players.LocalPlayer.CharacterAdded:Connect(function(character) --[[ Line: 161 ]]
			--[[
			Upvalues:
				[1] = playerGuiAddedConn
			--]]
			playerGuiAddedConn:OnCharacterAdded(character)
		end)
		Players.LocalPlayer.CharacterRemoving:Connect(function(character_2) --[[ Line: 164 ]]
			--[[
			Upvalues:
				[1] = playerGuiAddedConn
			--]]
			playerGuiAddedConn:OnCharacterRemoving(character_2)
		end)

		if Players.LocalPlayer.Character then
			playerGuiAddedConn:OnCharacterAdded(Players.LocalPlayer.Character)
		end
	end

	UserGameSettings:GetPropertyChangedSignal("TouchMovementMode"):Connect(function() --[[ Line: 172 ]]
		--[[
		Upvalues:
			[1] = playerGuiAddedConn
		--]]
		playerGuiAddedConn:UpdateMovementMode()
	end)
	Players.LocalPlayer:GetPropertyChangedSignal("DevTouchMovementMode"):Connect(function() --[[ Line: 175 ]]
		--[[
		Upvalues:
			[1] = playerGuiAddedConn
		--]]
		playerGuiAddedConn:UpdateMovementMode()
	end)
	UserGameSettings:GetPropertyChangedSignal("ComputerMovementMode"):Connect(function() --[[ Line: 179 ]]
		--[[
		Upvalues:
			[1] = playerGuiAddedConn
		--]]
		playerGuiAddedConn:UpdateMovementMode()
	end)
	Players.LocalPlayer:GetPropertyChangedSignal("DevComputerMovementMode"):Connect(function() --[[ Line: 182 ]]
		--[[
		Upvalues:
			[1] = playerGuiAddedConn
		--]]
		playerGuiAddedConn:UpdateMovementMode()
	end)

	if flag_2 then
		flag_13:GetEnabledChangedSignal():Connect(function() --[[ Line: 186 ]]
			--[[
			Upvalues:
				[1] = playerGuiAddedConn
			--]]
			playerGuiAddedConn:UpdateAbilitiesControllers()
		end)
	end

	playerGuiAddedConn.playerGui = nil
	playerGuiAddedConn.touchGui = nil
	playerGuiAddedConn.playerGuiAddedConn = nil
	GuiService:GetPropertyChangedSignal("TouchControlsEnabled"):Connect(function() --[[ Line: 197 ]]
		--[[
		Upvalues:
			[1] = playerGuiAddedConn
		--]]
		playerGuiAddedConn:UpdateMovementMode()
		playerGuiAddedConn:UpdateActiveControlModuleEnabled()
	end)
	UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(function() --[[ Line: 202 ]]
		--[[
		Upvalues:
			[1] = playerGuiAddedConn
		--]]
		playerGuiAddedConn:UpdateMovementMode()
	end)
	playerGuiAddedConn.playerGui = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")

	if not playerGuiAddedConn.playerGui then
		playerGuiAddedConn.playerGuiAddedConn = Players.LocalPlayer.ChildAdded:Connect(function(flag_14) --[[ Line: 208 ]]
			--[[
			Upvalues:
				[1] = playerGuiAddedConn
				[2] = flag_2
			--]]
			if flag_14:IsA("PlayerGui") then
				playerGuiAddedConn.playerGui = flag_14
				playerGuiAddedConn.playerGuiAddedConn:Disconnect()
				playerGuiAddedConn.playerGuiAddedConn = nil
				playerGuiAddedConn:UpdateMovementMode()

				if flag_2 then
					playerGuiAddedConn:UpdateAbilitiesControllers()
				end
			end
		end)
	end

	if flag_3 then
		ContextActionService:BindActivate(Enum.UserInputType.Gamepad1, Enum.KeyCode.ButtonR2)
	end

	return playerGuiAddedConn
end
newTable.new = new

local function _fireCustomInputs(param: userdata) --[[ Line: 229 ]]
	--[[
	Upvalues:
		[1] = flag_12
		[2] = UserGameSettings
	--]]
	local InputContexts = not flag_12
	assert(InputContexts)
	InputContexts = param:FindFirstChild("InputContexts")

	if InputContexts == nil then
		return
	else
		local CharacterContext = InputContexts:FindFirstChild("CharacterContext")

		if CharacterContext ~= nil then
			local RotationAction = CharacterContext:FindFirstChild("RotationAction")
			CharacterContext = RotationAction and RotationAction:FindFirstChild("RotationScriptableBinding")

			if CharacterContext then
				CharacterContext:Fire(UserGameSettings.RotationType == Enum.RotationType.CameraRelative)
			end
		end
	end
end

local function restoreSimulatedRotation(self) --[[ Line: 250 ]]
	local renderedRotationOverride = self.renderedRotationOverride

	if renderedRotationOverride ~= nil then
		if renderedRotationOverride.rootPart.Parent ~= nil then
			renderedRotationOverride.rootPart.CFrame = CFrame.new(renderedRotationOverride.rootPart.CFrame.Position) * renderedRotationOverride.simulatedRotation
		end

		self.renderedRotationOverride = nil
	end
end
newTable.restoreSimulatedRotation = restoreSimulatedRotation

local function applyRenderedRotation(self_2) --[[ Line: 261 ]]
	--[[
	Upvalues:
		[1] = Workspace
	--]]
	local camera = Workspace.CurrentCamera
	local v_2 = self_2.humanoid
	local v_3

	if v_2 then
		v_3 = v_2.RootPart
	else
		v_3 = v_2
	end

	if camera == nil or (v_3 == nil or (v_2.Sit or (v_2.SeatPart ~= nil or (v_3:IsGrounded() or v_2:GetState() == Enum.HumanoidStateType.Swimming)))) then
		return
	else
		v_2 = camera.CFrame.LookVector
		local vector3 = Vector3.new(v_2.X, 0, v_2.Z)

		if vector3.Magnitude >= 0.001 then
			if self_2.renderedRotationOverride ~= nil and self_2.renderedRotationOverride.rootPart ~= v_3 then
				self_2:restoreSimulatedRotation()
			end

			if self_2.renderedRotationOverride == nil then
				self_2.renderedRotationOverride = {
					["Move"] = nil,
					["humanoid"] = nil,
					["rootPart"] = v_3,
					["simulatedRotation"] = v_3.CFrame.Rotation
				}
			end

			local position = v_3.CFrame.Position
			v_3.CFrame = CFrame.lookAt(position, position + vector3)
		end
	end
end
newTable.applyRenderedRotation = applyRenderedRotation

local function _cloneInputs(param_2: userdata) --[[ Line: 293 ]]
	--[[
	Upvalues:
		[1] = StarterPlayer
	--]]
	local clonedInputContexts = StarterPlayer.PlayerModule.InputContexts:Clone()
	clonedInputContexts.CharacterContext.Enabled = true
	clonedInputContexts.CameraContext.Enabled = true
	clonedInputContexts.Parent = param_2
end

local function InitializeServerAuthority(self_3) --[[ Line: 300 ]]
	--[[
	Upvalues:
		[1] = RunService
		[2] = flag_2
		[3] = Players
		[4] = InputReplication
		[5] = StarterPlayer
		[6] = _cloneInputs
		[7] = flag_4
		[8] = flag_5
		[9] = AvatarAbilitiesInterface
		[10] = flag_9
		[11] = flag_10
		[12] = flag_12
		[13] = _fireCustomInputs
		[14] = UserGameSettings
		[15] = flag_13
	--]]
	if RunService:IsServer() then
		if flag_2 then
			for index, entry_2 in Players:GetPlayers() do
				InputReplication.CloneInputsIfAbsent(entry_2)
			end

			Players.PlayerAdded:Connect(InputReplication.CloneInputsIfAbsent)
		else
			for index_2, entry_3 in Players:GetPlayers() do
				local clonedInputContexts_2 = StarterPlayer.PlayerModule.InputContexts:Clone()
				clonedInputContexts_2.CharacterContext.Enabled = true
				clonedInputContexts_2.CameraContext.Enabled = true
				clonedInputContexts_2.Parent = entry_3
			end

			Players.PlayerAdded:Connect(_cloneInputs)
		end

		if flag_4 then
			for index_3, entry_4 in Players:GetPlayers() do
				InputReplication.createPlayerControlState(entry_4)
			end

			Players.PlayerAdded:Connect(InputReplication.createPlayerControlState)
		end

		if flag_2 and flag_5 then
			for index_4, entry_5 in Players:GetPlayers() do
				AvatarAbilitiesInterface.get(entry_5)
			end

			Players.PlayerAdded:Connect(function(player) --[[ Line: 325 ]]
				--[[
				Upvalues:
					[1] = AvatarAbilitiesInterface
				--]]
				AvatarAbilitiesInterface.get(player)
			end)
		end

		if flag_9 then
			RunService:BindToAnimation(function(param_3) --[[ Line: 331 ]]
				--[[
				Upvalues:
					[1] = Players
					[2] = self_3
				--]]
				for index_5, entry_6 in Players:GetPlayers() do
					self_3:ProcessInputs(entry_6, param_3)
				end
			end, Enum.StepFrequency.Hz60)
		else
			RunService:BindToSimulation(function(param_4) --[[ Line: 337 ]]
				--[[
				Upvalues:
					[1] = Players
					[2] = self_3
				--]]
				for index_6, entry_7 in Players:GetPlayers() do
					self_3:ProcessInputs(entry_7, param_4)
				end
			end, Enum.StepFrequency.Hz60)
		end
	else
		if flag_4 then
			InputReplication.watchForPlayerControlState(Players.LocalPlayer)
		end

		if flag_10 then
			RunService.PreAnimation:Connect(function() --[[ Line: 349 ]]
				--[[
				Upvalues:
					[1] = self_3
				--]]
				self_3:restoreSimulatedRotation()
			end)
		end

		RunService:BindToRenderStep("CameraInput", Enum.RenderPriority.Last.Value, function() --[[ Line: 354 ]]
			--[[
			Upvalues:
				[1] = flag_12
				[2] = flag_4
				[3] = InputReplication
				[4] = Players
				[5] = self_3
				[6] = flag_2
				[7] = _fireCustomInputs
				[8] = flag_10
				[9] = UserGameSettings
				[10] = flag_13
			--]]
			if not flag_12 then
				if flag_4 then
					InputReplication.writeInputToCS(Players.LocalPlayer, self_3)
				elseif flag_2 then
					InputReplication.FireCustomInputs(Players.LocalPlayer)
				else
					_fireCustomInputs(Players.LocalPlayer)
				end
			end

			if flag_10 and (UserGameSettings.RotationType == Enum.RotationType.CameraRelative and not (flag_2 and flag_13:isEnabled())) then
				self_3:applyRenderedRotation()
			end
		end)

		if flag_9 then
			RunService:BindToAnimation(function(param_5) --[[ Line: 374 ]]
				--[[
				Upvalues:
					[1] = self_3
					[2] = Players
				--]]
				self_3:ProcessInputs(Players.LocalPlayer, param_5)
			end, Enum.StepFrequency.Hz60)
		else
			RunService:BindToSimulation(function(param_6) --[[ Line: 378 ]]
				--[[
				Upvalues:
					[1] = self_3
					[2] = Players
				--]]
				self_3:ProcessInputs(Players.LocalPlayer, param_6)
			end, Enum.StepFrequency.Hz60)
		end
	end

	if self_3.data and self_3.data.eventBus then
		self_3.data.isServerAuthority = true
		self_3.data.eventBus:publish("SERVER_AUTHORITY_CHANGED", true)
	end
end
newTable.InitializeServerAuthority = InitializeServerAuthority

local function NormalizeAngle(value) --[[ Line: 390 ]]
	local value_2 = (value + 12.566370614359172) % (math.pi * 2)

	if value_2 > math.pi then
		value_2 = value_2 - (math.pi * 2)
	end

	return value_2
end

local function AverageAngle(value_3, value_4) --[[ Line: 398 ]]
	local value_5 = (value_4 - value_3 + 12.566370614359172) % (math.pi * 2)

	if value_5 > math.pi then
		value_5 = value_5 - (math.pi * 2)
	end

	local value_6 = (value_3 + value_5 / 2 + 12.566370614359172) % (math.pi * 2)

	if value_6 > math.pi then
		value_6 = value_6 - (math.pi * 2)
	end

	return value_6
end

local function GetEstimatedVRTorsoFrame(self_4) --[[ Line: 403 ]]
	--[[
	Upvalues:
		[1] = VRService
	--]]
	local position_2 = VRService:GetUserCFrame(Enum.UserCFrame.Head)
	local v_4, X, value_7 = position_2:ToEulerAnglesYXZ()
	value_7 = -X

	if VRService:GetUserCFrameEnabled(Enum.UserCFrame.RightHand) and VRService:GetUserCFrameEnabled(Enum.UserCFrame.LeftHand) then
		X = VRService:GetUserCFrame(Enum.UserCFrame.LeftHand)
		v_4 = VRService:GetUserCFrame(Enum.UserCFrame.RightHand)
		local X_2 = position_2.Position - X.Position
		X = position_2.Position - v_4.Position
		v_4 = X_2.X
		local v_5 = X_2.Z
		X_2 = -math.atan2(v_4, v_5)
		v_5 = X.X
		v_4 = X.Z
		X = (-math.atan2(v_5, v_4) - X_2 + 12.566370614359172) % (math.pi * 2)

		if X > math.pi then
			X = X - (math.pi * 2)
		end

		local value_8 = (X_2 + X / 2 + 12.566370614359172) % (math.pi * 2)

		if value_8 > math.pi then
			value_8 = value_8 - (math.pi * 2)
		end

		X_2 = (value_7 - self_4.currentTorsoAngle + 12.566370614359172) % (math.pi * 2)

		if X_2 > math.pi then
			X_2 = X_2 - (math.pi * 2)
		end

		X = (value_8 - self_4.currentTorsoAngle + 12.566370614359172) % (math.pi * 2)

		if X > math.pi then
			X = X - (math.pi * 2)
		end

		if X > -(math.pi / 2) then
			local v_6 = X < (math.pi / 2)
		else
			local flag_15 = false
		end

		if not value_8 then
			X = X_2
		end

		value_8 = math.min(X, X_2)
		local v_7 = math.max(X, X_2)
		X_2 = 0

		if value_8 > 0 then
			v_7 = value_8
		elseif v_7 >= 0 then
			v_7 = X_2
		end

		self_4.currentTorsoAngle = v_7 + self_4.currentTorsoAngle
	else
		self_4.currentTorsoAngle = value_7
	end

	return CFrame.new(position_2.Position) * CFrame.fromEulerAnglesYXZ(0, -self_4.currentTorsoAngle, 0)
end
newTable.GetEstimatedVRTorsoFrame = GetEstimatedVRTorsoFrame

local function GetActiveController(self_5) --[[ Line: 448 ]]
	return self_5.activeController
end
newTable.GetActiveController = GetActiveController

local function UpdateAbilitiesControllers(self_6) --[[ Line: 452 ]]
	--[[
	Upvalues:
		[1] = UserInputService
		[2] = ClickToMoveController
		[3] = ClassicThumbstick
		[4] = DynamicThumbstick
		[5] = flag_13
		[6] = TouchJump
		[7] = TouchAbilities
		[8] = capturedVar_u_1
		[9] = flag_8
		[10] = AbilitiesOverflowMenu
		[11] = AbilitiesKeybindBar
	--]]
	local flag_16 = self_6.enabled and self_6.touchControlFrame

	if flag_16 then
		if UserInputService.PreferredInput == Enum.PreferredInput.Touch then
			flag_16 = (self_6.activeControlModule == ClickToMoveController or self_6.activeControlModule == ClassicThumbstick) and true or self_6.activeControlModule == DynamicThumbstick
		else
			flag_16 = false
		end
	end

	if flag_16 then
		local flag_17 = not flag_13:isEnabled()
	else
		local flag_17 = flag_16
	end

	if flag_16 then
		flag_16 = flag_13:isEnabled()
	end

	if flag_17 then
		if not self_6.controllers[TouchJump] then
			self_6.controllers[TouchJump] = TouchJump.new(self_6.data)
		end

		self_6.touchJumpController = self_6.controllers[TouchJump]
		self_6.touchJumpController:Enable(true, self_6.touchControlFrame)
	elseif self_6.touchJumpController then
		if flag_16 then
			self_6.touchJumpController:Destroy()
			self_6.controllers[TouchJump] = nil
			self_6.touchJumpController = nil
		else
			self_6.touchJumpController:Enable(false)
		end
	end

	if flag_16 then
		if not self_6.controllers[TouchAbilities] then
			self_6.controllers[TouchAbilities] = TouchAbilities.new(self_6.touchControlFrame)
		end

		self_6.touchAbilitiesController = self_6.controllers[TouchAbilities]
		self_6.touchAbilitiesController:Enable(true)
	elseif self_6.touchAbilitiesController then
		if flag_17 then
			self_6.touchAbilitiesController:Destroy()
			self_6.controllers[TouchAbilities] = nil
			self_6.touchAbilitiesController = nil
		else
			self_6.touchAbilitiesController:Enable(false)
		end
	end

	local flag_17 = self_6.enabled and (capturedVar_u_1 and flag_8)

	if flag_17 then
		flag_17 = flag_13:isEnabled()
	end

	if flag_17 then
		if not self_6.abilitiesGui then
			self_6:CreateAbilitiesGuiContainer()
		end

		if self_6.abilitiesGui then
			if not self_6.controllers[AbilitiesOverflowMenu] then
				self_6.controllers[AbilitiesOverflowMenu] = AbilitiesOverflowMenu.new(self_6.abilitiesFrame)
			end

			self_6.abilitiesOverflowController = self_6.controllers[AbilitiesOverflowMenu]
			self_6.abilitiesOverflowController:Enable(true)

			if AbilitiesKeybindBar then
				if not self_6.controllers[AbilitiesKeybindBar] then
					self_6.controllers[AbilitiesKeybindBar] = AbilitiesKeybindBar.new(self_6.abilitiesGui)
				end

				self_6.abilitiesKeybindBarController = self_6.controllers[AbilitiesKeybindBar]
				self_6.abilitiesKeybindBarController:Enable(true)
			end

			self_6.abilitiesGui.Enabled = true
			return
		end
	else
		if self_6.abilitiesOverflowController then
			self_6.abilitiesOverflowController:Enable(false)
		end

		if self_6.abilitiesKeybindBarController then
			self_6.abilitiesKeybindBarController:Enable(false)
		end

		if self_6.abilitiesGui then
			self_6.abilitiesGui.Enabled = false
		end
	end
end
newTable.UpdateAbilitiesControllers = UpdateAbilitiesControllers

local function UpdateActiveControlModuleEnabled(self_7) --[[ Line: 533 ]]
	--[[
	Upvalues:
		[1] = flag_2
		[2] = flag_13
		[3] = Players
		[4] = UserInputService
		[5] = ClickToMoveController
		[6] = ClassicThumbstick
		[7] = DynamicThumbstick
		[8] = TouchJump
		[9] = GuiService
	--]]
	local function callback() --[[ Line: 535 ]]
		--[[
		Upvalues:
			[1] = flag_2
			[2] = self_7
			[3] = flag_13
			[4] = Players
		--]]
		if flag_2 then
			self_7.enabled = false
		end

		self_7.activeController:Enable(false)

		if flag_2 then
			self_7:UpdateAbilitiesControllers()
		elseif self_7.touchJumpController then
			self_7.touchJumpController:Enable(false)
		end

		if self_7.moveFunction and not (flag_2 and flag_13:isEnabled()) then
			self_7.moveFunction(Players.LocalPlayer, Vector3.new(0, 0, 0), true)
		end
	end

	local function callback_2() --[[ Line: 555 ]]
		--[[
		Upvalues:
			[1] = flag_2
			[2] = self_7
			[3] = UserInputService
			[4] = ClickToMoveController
			[5] = ClassicThumbstick
			[6] = DynamicThumbstick
			[7] = TouchJump
			[8] = Players
		--]]
		if flag_2 then
			self_7.enabled = true
			self_7:UpdateAbilitiesControllers()
		elseif self_7.touchControlFrame and (UserInputService.PreferredInput == Enum.PreferredInput.Touch and (self_7.activeControlModule == ClickToMoveController or (self_7.activeControlModule == ClassicThumbstick or self_7.activeControlModule == DynamicThumbstick))) then
			if not self_7.controllers[TouchJump] then
				self_7.controllers[TouchJump] = TouchJump.new(self_7.data)
			end

			self_7.touchJumpController = self_7.controllers[TouchJump]
			self_7.touchJumpController:Enable(true, self_7.touchControlFrame)
		elseif self_7.touchJumpController then
			self_7.touchJumpController:Enable(false)
		end

		if self_7.activeControlModule == ClickToMoveController then
			self_7.activeController:Enable(true, Players.LocalPlayer.DevComputerMovementMode == Enum.DevComputerMovementMode.UserChoice, self_7.touchJumpController)
			return
		elseif self_7.touchControlFrame then
			self_7.activeController:Enable(true, self_7.touchControlFrame)
		else
			self_7.activeController:Enable(true)
		end
	end

	if self_7.activeController then
		if self_7.controlsEnabled then
			if GuiService.TouchControlsEnabled or (UserInputService.PreferredInput ~= Enum.PreferredInput.Touch or self_7.activeControlModule ~= ClickToMoveController and (self_7.activeControlModule ~= ClassicThumbstick and self_7.activeControlModule ~= DynamicThumbstick)) then
				callback_2()
			else
				callback()
			end
		else
			callback()
			return
		end
	else
		return
	end
end
newTable.UpdateActiveControlModuleEnabled = UpdateActiveControlModuleEnabled

local function Enable(self_8, param_7: boolean?) --[[ Line: 628 ]]
	--[[
	Upvalues:
		[1] = flag_12
	--]]
	if flag_12 then
		warn("ControlModule:Enable() and ControlModule:Disable() are deprecated and will be removed soon; set require(\"@rbx/PlayerModule\").ControlModule.Enabled instead")
		return
	else
		local param_8 = param_7 == nil and true or param_7

		if self_8.controlsEnabled == param_8 then
			return
		else
			self_8.controlsEnabled = param_8

			if self_8.activeController then
				self_8:UpdateActiveControlModuleEnabled()
			end
		end
	end
end
newTable.Enable = Enable

local function Disable(self_9) --[[ Line: 651 ]]
	self_9:Enable(false)
end
newTable.Disable = Disable

local function SelectComputerMovementModule(self_10) --[[ Line: 656 ]]
	--[[
	Upvalues:
		[1] = flag_7
		[2] = UserInputService
		[3] = ActionController
		[4] = Players
		[5] = UserGameSettings
		[6] = ClickToMoveController
		[7] = entry
	--]]
	if flag_7 then
		local function v_8() --[[ Line: 659 ]]
			--[[
			Upvalues:
				[1] = v_1
				[2] = UserInputService
			--]]
			v_1 = UserInputService.PreferredInput == Enum.PreferredInput.MicroGamepad
		end

		pcall(v_8)
	end

	if UserInputService.PreferredInput == Enum.PreferredInput.KeyboardAndMouse or (UserInputService.PreferredInput == Enum.PreferredInput.Gamepad or false) then
		local DevComputerMovementMode = Players.LocalPlayer.DevComputerMovementMode

		if DevComputerMovementMode == Enum.DevComputerMovementMode.UserChoice then
			if UserGameSettings.ComputerMovementMode == Enum.ComputerMovementMode.ClickToMove then
				local ClickToMoveController_2 = ClickToMoveController
			end
		else
			local ClickToMoveController_2 = entry[DevComputerMovementMode]

			if not ClickToMoveController_2 and DevComputerMovementMode ~= Enum.DevComputerMovementMode.Scriptable then
				warn("No character control module is associated with DevComputerMovementMode ", DevComputerMovementMode)
			end
		end

		if ActionController then
			return ClickToMoveController_2, true
		elseif DevComputerMovementMode == Enum.DevComputerMovementMode.Scriptable then
			return nil, true
		else
			return nil, false
		end
	else
		return nil, false
	end
end
newTable.SelectComputerMovementModule = SelectComputerMovementModule

local function SelectTouchModule(self_11) --[[ Line: 705 ]]
	--[[
	Upvalues:
		[1] = Players
		[2] = entry
		[3] = UserGameSettings
	--]]
	local DevTouchMovementMode = Players.LocalPlayer.DevTouchMovementMode
	local v_9

	if DevTouchMovementMode == Enum.DevTouchMovementMode.UserChoice then
		v_9 = entry[UserGameSettings.TouchMovementMode]
	else
		if DevTouchMovementMode == Enum.DevTouchMovementMode.Scriptable then
			return nil, true
		end

		v_9 = entry[DevTouchMovementMode]
	end

	return v_9, true
end
newTable.SelectTouchModule = SelectTouchModule

local function calculateRawMoveVector(self_12, RootPart: userdata, X_3: vector) --[[ Line: 718 ]]
	--[[
	Upvalues:
		[1] = Workspace
		[2] = VRService
		[3] = CameraRotationAction
	--]]
	local camera_2 = Workspace.CurrentCamera

	if not camera_2 then
		return X_3
	end

	local gui

	if VRService.VREnabled and RootPart.RootPart then
		gui = self_12:GetEstimatedVRTorsoFrame()

		if (camera_2.Focus.Position - v_19.Position).Magnitude < 3 then
			local v_10 = v_19 * gui
		else
			local v_11 = camera_2.CFrame * (gui.Rotation + gui.Position * camera_2.HeadScale)
		end
	end

	if RootPart:GetState() ~= Enum.HumanoidStateType.Swimming then
		local v_12, v_13, v_14, v_15
		local v_16, value_11, value_10, vector3_2, value_9, value_11
		v_12, v_13, v_16, value_11, value_10, vector3_2, v_14, gui, value_9, camera_2, v_15, value_11 = v_19:GetComponents()

		if value_9 >= 1 or value_9 <= -1 then
			vector3_2 = -value_10 * math.sign(value_9)
		end

		value_9 = value_11 * value_11 + vector3_2 * vector3_2
		value_10 = math.sqrt(value_9)
		value_9 = (value_11 * X_3.X + vector3_2 * X_3.Z) / value_10
		v_16 = (value_11 * X_3.Z - vector3_2 * X_3.X) / value_10
		return Vector3.new(value_9, 0, v_16)
	end

	if not VRService.VREnabled then
		return v_19:VectorToWorldSpace(X_3)
	end

	local vector3_2 = Vector3.new(X_3.X, 0, X_3.Z)

	if vector3_2.Magnitude < 0.01 then
		return Vector3.new(0, 0, 0)
	end

	local v_17 = not (CameraRotationAction and CameraRotationAction.Enabled) and 0 or -CameraRotationAction:GetState().Y / 2.31
	local v_18 = -vector3_2.X
	local value_11 = -vector3_2.Z
	local value_12 = math.atan2(v_18, value_11)
	local value_10
	value_11, value_10, v_18 = camera_2.CFrame:ToEulerAnglesYXZ()
	value_11 = value_12 + value_10
	return CFrame.fromEulerAnglesYXZ(v_17, value_11, 0).LookVector
end
newTable.calculateRawMoveVector = calculateRawMoveVector

local function initialize(self_13, param_9) --[[ Line: 779 ]]
	--[[
	Upvalues:
		[1] = flag_11
		[2] = ActionController
		[3] = flag_2
		[4] = InputSlots
	--]]
	self_13.data = param_9
	self_13:UpdateMovementMode()

	if not flag_11 then
		ActionController.initializeActions(self_13.data)
	end

	if flag_2 then
		InputSlots.setupSlotActions(self_13.data.engineInterface.player, self_13.data.isServerAuthority, self_13.data.eventBus)
	end
end
newTable.initialize = initialize

local function Update(self_14, engineInterface, param_10) --[[ Line: 792 ]]
	--[[
	Upvalues:
		[1] = flag_11
		[2] = flag_12
		[3] = ActionController
		[4] = VRService
	--]]
	assert(engineInterface.engineInterface.player)
	local controlModule = engineInterface.controlModule
	local engineInterface_2 = engineInterface.engineInterface

	if flag_11 then
		local v_20 = engineInterface_2.humanoid

		if engineInterface_2.characterChanged then
			self_14:OnCharacterChanged(v_20)
		end

		if not (flag_12 or v_20) then
			return
		end
	else
		assert(engineInterface_2.character)

		if not (flag_12 or self_14.humanoid) then
			return
		end
	end

	local v_20 = engineInterface.playerModule.ControlModule.Enabled

	if flag_12 then
		controlModule.enabled = v_20

		if v_20 == self_14.controlsEnabled then
			if not v_20 then
				return
			end
		else
			self_14.controlsEnabled = v_20
			self_14:UpdateActiveControlModuleEnabled()
		end
	end

	if v_20 then
		if flag_12 and not self_14.humanoid then
			return
		else
			ActionController.initializeActions(engineInterface)

			if not flag_12 or controlModule.actions.MoveAction and controlModule.actions.JumpAction then
				if self_14.activeController and (self_14.activeController.enabled and self_14.humanoid) then
					ActionController.update(engineInterface)
					self_14:GetClickToMoveController():Update(engineInterface, param_10)
					local v_21 = -controlModule.moveVector.Y
					local vector3_3 = Vector3.new(controlModule.moveVector.X, 0, v_21)

					if self_14.vehicleController then
						vector3_3, v_20 = self_14.vehicleController:Update(vector3_3, true)
						_ = v_20
					end

					v_20 = self_14:calculateRawMoveVector(self_14.humanoid, vector3_3)
					self_14.inputMoveVector = v_20

					if VRService.VREnabled then
						v_20 = self_14:updateVRMoveVector(v_20)
					end

					controlModule.worldMoveVector = v_20
					self_14:characterMove(engineInterface)
				end
			end
		end
	else
		controlModule.isJumping = false
		controlModule.moveVector = Vector2.new()
		controlModule.worldMoveVector = Vector3.new()
		ActionController.update(engineInterface)
		self_14.inputMoveVector = Vector3.new()

		if self_14.vehicleController then
			self_14.vehicleController:Update(Vector3.new(), true)
		end

		self_14:characterMove(engineInterface)
		return
	end
end
newTable.Update = Update

local function characterMove(self_15, isServerAuthority) --[[ Line: 883 ]]
	--[[
	Upvalues:
		[1] = flag_12
		[2] = flag_4
		[3] = flag_2
		[4] = flag_13
		[5] = InputReplication
		[6] = Players
		[7] = flag_6
	--]]
	if not flag_12 or self_15.humanoid then
		local controlModule_2 = isServerAuthority.controlModule

		if flag_4 then
			if not isServerAuthority.isServerAuthority then
				if not (flag_2 and flag_13:isEnabled()) then
					self_15.moveFunction(Players.LocalPlayer, controlModule_2.worldMoveVector, false)
					self_15.humanoid.Jump = controlModule_2.isJumping
					return
				end

				if not flag_12 then
					InputReplication.writeInputToCS(Players.LocalPlayer, self_15)
					return
				end
			end
		elseif not (flag_6 and isServerAuthority.isServerAuthority or flag_2 and flag_13:isEnabled()) then
			self_15.moveFunction(Players.LocalPlayer, controlModule_2.worldMoveVector, false)
			self_15.humanoid.Jump = controlModule_2.isJumping
		end
	end
end
newTable.characterMove = characterMove

local function updateVRMoveVector(self_16, position_3) --[[ Line: 913 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = inFirstPerson
		[3] = VRService
	--]]
	local camera_3 = workspace.CurrentCamera
	local position_4 = camera_3.Focus.Position - camera_3.CFrame.Position

	if flag then
		local inFirstPerson_2 = inFirstPerson.inFirstPerson
	else
		local inFirstPerson_2 = position_4.Magnitude < 5
	end

	if position_3.Magnitude ~= 0 or (not inFirstPerson_2 or (not VRService.AvatarGestures or (not self_16.humanoid or self_16.humanoid.Sit))) then
		return position_3
	end

	local inFirstPerson_2 = VRService:GetUserCFrame(Enum.UserCFrame.Head)
	position_4 = inFirstPerson_2.Rotation + inFirstPerson_2.Position * camera_3.HeadScale
	inFirstPerson_2 = -0.7 * self_16.humanoid.RootPart.Size.Y / 2
	local x = (camera_3.CFrame * position_4 * CFrame.new(0, inFirstPerson_2, 0)).Position - self_16.humanoid.RootPart.CFrame.Position
	local vector3_4 = Vector3.new(x.x, 0, x.z)

	if flag then
		local Magnitude = (camera_3.Focus.Position - camera_3.CFrame.Position).Magnitude
		local flag_18 = 4 * camera_3.HeadScale

		if math.max(flag_18, 1) < Magnitude then
			return position_3
		end
	end

	return vector3_4
end
newTable.updateVRMoveVector = updateVRMoveVector

local function OnHumanoidSeated(self_17, flag_19: boolean, flag_20: userdata) --[[ Line: 963 ]]
	if flag_19 then
		if flag_20 and flag_20:IsA("VehicleSeat") then
			if not self_17.vehicleController then
				self_17.vehicleController = self_17.vehicleController.new()
			end

			self_17.vehicleController:Enable(true, flag_20)
			return
		end
	elseif self_17.vehicleController then
		self_17.vehicleController:Enable(false, flag_20)
	end
end
newTable.OnHumanoidSeated = OnHumanoidSeated

if flag_11 then
	local function OnCharacterChanged(self_18, Seated) --[[ Line: 979 ]]
		self_18.humanoid = Seated
		self_18:UpdateMovementMode()

		if Seated then
			if self_18.humanoidSeatedConn then
				self_18.humanoidSeatedConn:Disconnect()
				self_18.humanoidSeatedConn = nil
			end

			self_18.humanoidSeatedConn = Seated.Seated:Connect(function(param_11, param_12) --[[ Line: 990 ]]
				--[[
				Upvalues:
					[1] = self_18
				--]]
				self_18:OnHumanoidSeated(param_11, param_12)
			end)
		end
	end
	newTable.OnCharacterChanged = OnCharacterChanged
else
	local function OnCharacterAdded(self_19, ChildAdded) --[[ Line: 995 ]]
		self_19.humanoid = ChildAdded:FindFirstChildOfClass("Humanoid")

		while not self_19.humanoid do
			ChildAdded.ChildAdded:wait()
			self_19.humanoid = ChildAdded:FindFirstChildOfClass("Humanoid")
		end

		if self_19.humanoidSeatedConn then
			self_19.humanoidSeatedConn:Disconnect()
			self_19.humanoidSeatedConn = nil
		end

		self_19.humanoidSeatedConn = self_19.humanoid.Seated:Connect(function(param_13, param_14) --[[ Line: 1006 ]]
			--[[
			Upvalues:
				[1] = self_19
			--]]
			self_19:OnHumanoidSeated(param_13, param_14)
		end)
		self_19:UpdateMovementMode()
	end
	newTable.OnCharacterAdded = OnCharacterAdded

	local function OnCharacterRemoving(self_20, param_15) --[[ Line: 1013 ]]
		self_20.humanoid = nil
		self_20:UpdateMovementMode()
	end
	newTable.OnCharacterRemoving = OnCharacterRemoving
end

local function UpdateTouchGuiVisibility(self_21) --[[ Line: 1020 ]]
	--[[
	Upvalues:
		[1] = GuiService
		[2] = UserInputService
	--]]
	local flag_21 = self_21.humanoid and GuiService.TouchControlsEnabled

	if flag_21 then
		flag_21 = UserInputService.PreferredInput == Enum.PreferredInput.Touch
	end

	if flag_21 and not self_21.touchGui then
		self_21:CreateTouchGuiContainer()
	end

	if self_21.touchGui then
		self_21.touchGui.Enabled = flag_21 and true or false
	end
end
newTable.UpdateTouchGuiVisibility = UpdateTouchGuiVisibility

local function SwitchToController(self_22, new_2) --[[ Line: 1041 ]]
	if new_2 then
		if not self_22.controllers[new_2] then
			self_22.controllers[new_2] = new_2.new(self_22.data)
		end

		if self_22.activeController ~= self_22.controllers[new_2] then
			if self_22.activeController then
				self_22.activeController:Enable(false)
			end

			self_22.activeController = self_22.controllers[new_2]
			self_22.activeControlModule = new_2
			self_22:UpdateActiveControlModuleEnabled()
		end
	else
		if self_22.activeController then
			self_22.activeController:Enable(false)
		end

		self_22.activeController = nil
		self_22.activeControlModule = nil
	end
end
newTable.SwitchToController = SwitchToController

local function UpdateMovementMode(self_23) --[[ Line: 1081 ]]
	--[[
	Upvalues:
		[1] = UserInputService
	--]]
	self_23:UpdateTouchGuiVisibility()

	if UserInputService.PreferredInput == Enum.PreferredInput.Touch then
		local v_22, v_23 = self_23:SelectTouchModule()

		if v_23 and self_23.touchControlFrame then
			self_23:SwitchToController(v_22)
			return
		end
	else
		self_23:SwitchToController((self_23:SelectComputerMovementModule()))
	end
end
newTable.UpdateMovementMode = UpdateMovementMode

local function CreateTouchGuiContainer(self_24) --[[ Line: 1097 ]]
	--[[
	Upvalues:
		[1] = flag_2
		[2] = flag_8
	--]]
	if self_24.playerGui then
		if self_24.touchGui then
			self_24.touchGui:Destroy()
		end

		self_24.touchGui = Instance.new("ScreenGui")
		self_24.touchGui.Name = "TouchGui"
		self_24.touchGui.ResetOnSpawn = false
		self_24.touchGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

		if flag_2 and flag_8 then
			self_24.touchGui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
		end

		self_24.touchGui.ClipToDeviceSafeArea = false
		self_24.touchControlFrame = Instance.new("Frame")
		self_24.touchControlFrame.Name = "TouchControlFrame"
		self_24.touchControlFrame.Size = UDim2.new(1, 0, 1, 0)
		self_24.touchControlFrame.BackgroundTransparency = 1
		self_24.touchControlFrame.Parent = self_24.touchGui
		self_24.touchGui.Parent = self_24.playerGui
	end
end
newTable.CreateTouchGuiContainer = CreateTouchGuiContainer

local function CreateAbilitiesGuiContainer(self_25) --[[ Line: 1128 ]]
	if self_25.playerGui then
		if self_25.abilitiesGui then
			self_25.abilitiesGui:Destroy()
		end

		self_25.abilitiesGui = Instance.new("ScreenGui")
		self_25.abilitiesGui.Name = "AbilitiesGui"
		self_25.abilitiesGui.ResetOnSpawn = false
		self_25.abilitiesGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		self_25.abilitiesGui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
		self_25.abilitiesGui.ClipToDeviceSafeArea = false
		self_25.abilitiesFrame = Instance.new("Frame")
		self_25.abilitiesFrame.Name = "AbilitiesFrame"
		self_25.abilitiesFrame.Size = UDim2.new(1, 0, 1, 0)
		self_25.abilitiesFrame.BackgroundTransparency = 1
		self_25.abilitiesFrame.Parent = self_25.abilitiesGui
		self_25.abilitiesGui.Parent = self_25.playerGui
	end
end
newTable.CreateAbilitiesGuiContainer = CreateAbilitiesGuiContainer

local function GetClickToMoveController(self_26) --[[ Line: 1153 ]]
	--[[
	Upvalues:
		[1] = ClickToMoveController
	--]]
	if not self_26.controllers[ClickToMoveController] then
		self_26.controllers[ClickToMoveController] = ClickToMoveController.new()
	end

	return self_26.controllers[ClickToMoveController]
end
newTable.GetClickToMoveController = GetClickToMoveController

local function ProcessInputs(self_27, Character: userdata, param_16: number) --[[ Line: 1160 ]]
	--[[
	Upvalues:
		[1] = flag_2
		[2] = AvatarAbilitiesInterface
		[3] = flag_4
		[4] = InputReplication
	--]]
	if flag_2 then
		if not AvatarAbilitiesInterface.get(Character):isEnabled() then
			if flag_4 then
				InputReplication.processPCSInputs(Character)
			else
				InputReplication.SendInputToHumanoidForServerAuth(Character)
			end
		end
	else
		if flag_4 then
			InputReplication.processPCSInputs(Character)
			return
		end

		local v_24 = Character.Character

		if v_24 == nil then
			return
		end

		local Humanoid = v_24:FindFirstChild("Humanoid")

		if Humanoid == nil then
			return
		end

		v_24 = Character:FindFirstChild("InputContexts")

		if v_24 == nil then
			return
		end

		local CharacterContext_2 = v_24:FindFirstChild("CharacterContext")

		if CharacterContext_2 == nil then
			return
		end

		v_24 = CharacterContext_2.MoveAction
		local RotationAction_2 = CharacterContext_2.RotationAction
		local JumpAction = CharacterContext_2.JumpAction

		local function v_25(X_4: userdata) --[[ Line: 1196 ]]
			return X_4.X == X_4.X and (X_4.Y == X_4.Y and X_4.X ~= (1 / 0)) and X_4.Y ~= (1 / 0)
		end

		v_25 = function(X_5: vector) --[[ Line: 1205 ]]
			return X_5.X == X_5.X and (X_5.Y == X_5.Y and (X_5.Z == X_5.Z and (X_5.X ~= (1 / 0) and X_5.Y ~= (1 / 0)))) and X_5.Z ~= (1 / 0)
		end

		if v_24 == nil then
			local vector2 = Vector2.new(0, 0)
		else
			local v_26 = v_24:GetState()
		end

		local v_27 = Character:GetCameraState().CFrame.LookVector

		if v_25.X == v_25.X and (v_25.Y == v_25.Y and v_25.X ~= (1 / 0)) and v_25.Y ~= (1 / 0) and (v_27.X == v_27.X and (v_27.Y == v_27.Y and (v_27.Z == v_27.Z and (v_27.X ~= (1 / 0) and v_27.Y ~= (1 / 0)))) and v_27.Z ~= (1 / 0) and v_27.Magnitude > 0) then
			if Humanoid:GetState() ~= Enum.HumanoidStateType.Swimming then
				local X_6 = v_27.X
				local v_29 = v_27.Z
				v_27 = Vector3.new(X_6, 0, v_29).Unit
			end

			local v_29 = v_27:Cross(Vector3.new(0, 1, 0)).Unit
			Humanoid:Move(v_27 * v_25.Y + v_29 * v_25.X)

			if RotationAction_2:GetState() then
				Humanoid.AutoRotate = false

				if Humanoid.SeatPart == nil and (Humanoid.RootPart ~= nil and not (Humanoid.Sit or Humanoid.RootPart:IsGrounded())) then
					Humanoid.RootPart.CFrame = CFrame.new(Humanoid.RootPart.CFrame.Position, Humanoid.RootPart.CFrame.Position + v_27)
				end
			else
				Humanoid.AutoRotate = true
			end
		end

		if JumpAction == nil then
			local flag_22 = false
		else
			local v_30 = JumpAction:GetState()
		end

		Humanoid.Jump = v_27
	end
end
newTable.ProcessInputs = ProcessInputs

if RunService:IsClient() then
	return newTable.new()
else
	return newTable
end
