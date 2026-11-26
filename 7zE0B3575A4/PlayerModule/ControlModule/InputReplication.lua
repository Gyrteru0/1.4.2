-- [[ game.StarterPlayer.PlayerModule.ControlModule.InputReplication ]]
-- Decompiled with x2125.xyz
local getUserFlag = require(script.Parent.Parent:WaitForChild("CommonUtils")).get("FlagUtil")
local flag = getUserFlag.getUserFlag("UserPlayerScriptsCCLIntegrationD") or getUserFlag.getUserFlag("UserPlayerScriptsCCLIntegrationDGA")
local capturedVar_u_1 = getUserFlag.getUserFlag("UserControlModuleDisabledUpdate")
local StarterPlayer = game:GetService("StarterPlayer")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local Workspace = game:GetService("Workspace")
local AvatarAbilitiesInterface = require(script.Parent:WaitForChild("AvatarAbilitiesInterface"))
local flag_2 = getUserFlag.getUserFlag("UserAbilitiesUserInterfaceB")
local flag_3 = flag_2 and "ControlState" or "PlayerControlState"
local calculatePlayerInputValuesTable = {}
calculatePlayerInputValuesTable.__index = calculatePlayerInputValuesTable

local function _calculatePlayerInputValues(self: userdata) --[[ Line: 16 ]]
	local v_2 = self.Character

	if v_2 == nil then
		return Vector3.new(0, 0, 0), Vector3.new(0, 0, 1), false
	end

	local Humanoid = v_2:FindFirstChild("Humanoid")

	if Humanoid == nil then
		return Vector3.new(0, 0, 0), Vector3.new(0, 0, 1), false
	end

	v_2 = self:FindFirstChild("InputContexts")

	if v_2 == nil then
		return Vector3.new(0, 0, 0), Vector3.new(0, 0, 1), false
	end

	local CharacterContext = v_2:FindFirstChild("CharacterContext")

	if CharacterContext == nil then
		return Vector3.new(0, 0, 0), Vector3.new(0, 0, 1), false
	end

	v_2 = CharacterContext.MoveAction
	local RotationAction = CharacterContext:FindFirstChild("RotationAction")

	if RotationAction == nil then
		local flag_4 = false
	else
		CharacterContext = RotationAction:GetState()
	end

	local function v_3(X: userdata) --[[ Line: 37 ]]
		return X.X == X.X and (X.Y == X.Y and X.X ~= (1 / 0)) and X.Y ~= (1 / 0)
	end

	v_3 = function(X_2: vector) --[[ Line: 46 ]]
		return X_2.X == X_2.X and (X_2.Y == X_2.Y and (X_2.Z == X_2.Z and (X_2.X ~= (1 / 0) and X_2.Y ~= (1 / 0)))) and X_2.Z ~= (1 / 0)
	end

	if v_2 == nil then
		local vector2 = Vector2.new(0, 0)
	else
		local v_4 = v_2:GetState()
	end

	local v_5 = self:GetCameraState().CFrame.LookVector

	if v_3.X ~= v_3.X or (v_3.Y ~= v_3.Y or v_3.X == (1 / 0)) or v_3.Y == (1 / 0) or (v_5.X ~= v_5.X or (v_5.Y ~= v_5.Y or (v_5.Z ~= v_5.Z or (v_5.X == (1 / 0) or v_5.Y == (1 / 0)))) or v_5.Z == (1 / 0) or v_5.Magnitude <= 0) then
		return Vector3.new(0, 0, 0), Vector3.new(0, 0, 1), false
	end

	if Humanoid and Humanoid:GetState() ~= Enum.HumanoidStateType.Swimming then
		local X_3 = v_5.X
		local v_7 = v_5.Z
		v_5 = Vector3.new(X_3, 0, v_7).Unit
	end

	local v_7 = v_5:Cross(Vector3.new(0, 1, 0)).Unit
	return v_5 * v_3.Y + v_7 * v_3.X, v_5, CharacterContext
end
calculatePlayerInputValuesTable._calculatePlayerInputValues = _calculatePlayerInputValues

local function CloneInputsIfAbsent(self_2: userdata) --[[ Line: 77 ]]
	--[[
	Upvalues:
		[1] = StarterPlayer
	--]]
	if not self_2:FindFirstChild("InputContexts") then
		local clonedInputContexts = StarterPlayer.PlayerModule.InputContexts:Clone()
		clonedInputContexts.CharacterContext.Enabled = true
		clonedInputContexts.CameraContext.Enabled = true
		clonedInputContexts.Parent = self_2
	end
end
calculatePlayerInputValuesTable.CloneInputsIfAbsent = CloneInputsIfAbsent

local function FireCustomInputs(self_3: userdata) --[[ Line: 88 ]]
	--[[
	Upvalues:
		[1] = UserGameSettings
	--]]
	local v_8 = self_3:FindFirstChild("InputContexts")

	if v_8 then
		local CharacterContext_2 = v_8:FindFirstChild("CharacterContext")

		if CharacterContext_2 then
			if v_8:FindFirstChild("CameraContext") then
				v_8 = CharacterContext_2:FindFirstChild("RotationAction")
				CharacterContext_2 = v_8 and v_8:FindFirstChild("RotationScriptableBinding")

				if CharacterContext_2 then
					CharacterContext_2:Fire(UserGameSettings.RotationType == Enum.RotationType.CameraRelative)
				end
			end
		else
			return
		end
	else
		return
	end
end
calculatePlayerInputValuesTable.FireCustomInputs = FireCustomInputs

local function SendInputToCCLCharacter(self_4: userdata) --[[ Line: 113 ]]
	--[[
	Upvalues:
		[1] = AvatarAbilitiesInterface
		[2] = calculatePlayerInputValuesTable
	--]]
	if self_4 then
		local v_9 = AvatarAbilitiesInterface.get(self_4)
		local InputContexts = self_4:FindFirstChild("InputContexts")

		if InputContexts then
			local CharacterContext_3 = InputContexts:FindFirstChild("CharacterContext")

			if CharacterContext_3 then
				for index, entry in v_9:GetAbilities() do
					InputContexts = CharacterContext_3:FindFirstChild(entry .. "Action")

					if not InputContexts then
						continue
					end

					v_9:SendInput(entry, InputContexts:GetState())
				end

				local v_10
				CharacterContext_3, InputContexts, v_10 = calculatePlayerInputValuesTable._calculatePlayerInputValues(self_4)
				v_9:SendInput("Move", CharacterContext_3)
				v_9:SendInput("CameraLookDirection", InputContexts)
				v_9:SendInput("CameraRelativeRotation", v_10)
			end
		else
			return
		end
	else
		return
	end
end
calculatePlayerInputValuesTable.SendInputToCCLCharacter = SendInputToCCLCharacter

local function SendInputToHumanoidForServerAuth(self_5: userdata) --[[ Line: 140 ]]
	--[[
	Upvalues:
		[1] = calculatePlayerInputValuesTable
	--]]
	local v_11 = self_5.Character

	if v_11 == nil then
		return
	else
		local Humanoid_2 = v_11:FindFirstChild("Humanoid")

		if Humanoid_2 == nil then
			return
		else
			v_11 = self_5:FindFirstChild("InputContexts")

			if v_11 == nil then
				return
			else
				local CharacterContext_4 = v_11:FindFirstChild("CharacterContext")

				if CharacterContext_4 ~= nil then
					v_11 = CharacterContext_4.JumpAction
					local flag_5, v_12
					CharacterContext_4, flag_5, v_12 = calculatePlayerInputValuesTable._calculatePlayerInputValues(self_5)
					Humanoid_2:Move(CharacterContext_4)
					Humanoid_2.AutoRotate = not v_12

					if v_12 and (Humanoid_2.SeatPart == nil and (Humanoid_2.RootPart ~= nil and not (Humanoid_2.Sit or Humanoid_2.RootPart:IsGrounded()))) then
						Humanoid_2.RootPart.CFrame = CFrame.new(Humanoid_2.RootPart.CFrame.Position, Humanoid_2.RootPart.CFrame.Position + flag_5)
					end

					if v_11 == nil then
						flag_5 = false
					else
						flag_5 = v_11:GetState()
					end

					Humanoid_2.Jump = flag_5
				end
			end
		end
	end
end
calculatePlayerInputValuesTable.SendInputToHumanoidForServerAuth = SendInputToHumanoidForServerAuth

local function setupPlayerControlState(self_6) --[[ Line: 180 ]]
	self_6:AddVector3Field("Move", Vector3.new(0, 0, 0), 1)
	self_6:AddBoolField("Jump", false)
	self_6:AddBoolField("RotateToLookDirection", false)
	self_6:AddUnitVector3Field("LookDirection", Vector3.new(0, 0, 1))
end
calculatePlayerInputValuesTable.setupPlayerControlState = setupPlayerControlState

local function watchForPlayerControlState(self_7: userdata) --[[ Line: 188 ]]
	--[[
	Upvalues:
		[1] = flag_3
		[2] = calculatePlayerInputValuesTable
	--]]
	local function watchCharacter(ChildAdded: userdata) --[[ Line: 189 ]]
		--[[
		Upvalues:
			[1] = flag_3
			[2] = calculatePlayerInputValuesTable
		--]]
		local function onPCSAdded(flag_6: userdata) --[[ Line: 190 ]]
			--[[
			Upvalues:
				[1] = flag_3
				[2] = calculatePlayerInputValuesTable
			--]]
			if flag_6:IsA(flag_3) then
				calculatePlayerInputValuesTable.setupPlayerControlState(flag_6)
			end
		end

		local flag_7 = ChildAdded:FindFirstChildOfClass(flag_3)

		if flag_7 then
			calculatePlayerInputValuesTable.setupPlayerControlState(flag_7)
		end

		ChildAdded.ChildAdded:Connect(onPCSAdded)
	end

	if self_7.Character then
		local character = self_7.Character

		local function onPCSAdded_2(flag_8: userdata) --[[ Line: 190 ]]
			--[[
			Upvalues:
				[1] = flag_3
				[2] = calculatePlayerInputValuesTable
			--]]
			if flag_8:IsA(flag_3) then
				calculatePlayerInputValuesTable.setupPlayerControlState(flag_8)
			end
		end

		local flag_9 = character:FindFirstChildOfClass(flag_3)

		if flag_9 then
			calculatePlayerInputValuesTable.setupPlayerControlState(flag_9)
		end

		character.ChildAdded:Connect(onPCSAdded_2)
	end

	self_7.CharacterAdded:Connect(watchCharacter)
end
calculatePlayerInputValuesTable.watchForPlayerControlState = watchForPlayerControlState

local function createPlayerControlState(self_8: userdata) --[[ Line: 208 ]]
	--[[
	Upvalues:
		[1] = flag_2
		[2] = flag_3
		[3] = calculatePlayerInputValuesTable
	--]]
	local function createForCharacter(flag_10: userdata) --[[ Line: 209 ]]
		--[[
		Upvalues:
			[1] = flag_2
			[2] = flag_3
			[3] = self_8
			[4] = calculatePlayerInputValuesTable
		--]]
		if flag_2 then
			if flag_10:FindFirstChildOfClass(flag_3) then
				return
			end
		elseif flag_10:FindFirstChild(flag_3) then
			return
		end

		local instance = Instance.new(flag_3)
		instance.Owner = self_8
		instance.Parent = flag_10
		calculatePlayerInputValuesTable.setupPlayerControlState(instance)
	end

	if self_8.Character then
		local character_2 = self_8.Character
		local instance_2

		if not flag_2 then
			if character_2:FindFirstChild(flag_3) then
				self_8.CharacterAdded:Connect(createForCharacter)
				return
			end

			instance_2 = Instance.new(flag_3)
			instance_2.Owner = self_8
			instance_2.Parent = character_2
			calculatePlayerInputValuesTable.setupPlayerControlState(instance_2)
			self_8.CharacterAdded:Connect(createForCharacter)
			return
		end

		if not character_2:FindFirstChildOfClass(flag_3) then
			instance_2 = Instance.new(flag_3)
			instance_2.Owner = self_8
			instance_2.Parent = character_2
			calculatePlayerInputValuesTable.setupPlayerControlState(instance_2)
			self_8.CharacterAdded:Connect(createForCharacter)
			return
		end
	end

	self_8.CharacterAdded:Connect(createForCharacter)
end
calculatePlayerInputValuesTable.createPlayerControlState = createPlayerControlState

local function writeInputToCS(self_9: userdata, data) --[[ Line: 231 ]]
	--[[
	Upvalues:
		[1] = capturedVar_u_1
		[2] = flag_2
		[3] = flag_3
		[4] = UserGameSettings
		[5] = Workspace
		[6] = flag
		[7] = AvatarAbilitiesInterface
	--]]
	local v_13 = not capturedVar_u_1
	assert(v_13)
	local data_2 = data.data
	local character_3 = self_9.Character

	if character_3 then
		local flag_11

		if flag_2 then
			flag_11 = character_3:FindFirstChildOfClass(flag_3)
		else
			flag_11 = character_3:FindFirstChild(flag_3)
		end

		if flag_11 then
			if data.humanoid then
				local isJumping = data_2.controlModule.isJumping
				local v_14 = UserGameSettings.RotationType == Enum.RotationType.CameraRelative
				local X_4 = Workspace.CurrentCamera and Workspace.CurrentCamera.CFrame.LookVector or Vector3.new(0, 0, 1)
				local vector3 = Vector3.new(X_4.X, 0, X_4.Z)
				local state_table = {
					["_calculatePlayerInputValues"] = nil,
					["PlayerModule"] = nil,
					["Clone"] = nil,
					["Move"] = data_2.controlModule.worldMoveVector,
					["RotateToLookDirection"] = v_14,
					["LookDirection"] = vector3.Magnitude <= 0.001 and Vector3.new(0, 0, 1) or vector3.Unit
				}

				if not (flag and AvatarAbilitiesInterface.get(self_9):isEnabled()) then
					state_table.Jump = isJumping
				end

				flag_11:UpdateFields(state_table)
			end
		else
			return
		end
	else
		return
	end
end
calculatePlayerInputValuesTable.writeInputToCS = writeInputToCS

local function processPCSInputs(self_10: userdata) --[[ Line: 271 ]]
	--[[
	Upvalues:
		[1] = flag_2
		[2] = flag_3
	--]]
	local character_4 = self_10.Character

	if character_4 == nil then
		return
	else
		local Humanoid_3 = character_4:FindFirstChild("Humanoid")

		if Humanoid_3 == nil then
			return
		else
			local Move

			if flag_2 then
				Move = character_4:FindFirstChildOfClass(flag_3)
			else
				Move = character_4:FindFirstChild(flag_3)
			end

			if Move ~= nil then
				character_4 = Move:GetState()
				Move = character_4.Move
				local RotateToLookDirection = character_4.RotateToLookDirection
				local LookDirection = character_4.LookDirection

				if Move then
					Humanoid_3:Move(Move)
				end

				Humanoid_3.AutoRotate = not RotateToLookDirection

				if RotateToLookDirection and (LookDirection ~= nil and (Humanoid_3.RootPart ~= nil and (not Humanoid_3.Sit and (Humanoid_3.SeatPart == nil and not Humanoid_3.RootPart:IsGrounded())))) then
					Humanoid_3.RootPart.CFrame = CFrame.new(Humanoid_3.RootPart.CFrame.Position, Humanoid_3.RootPart.CFrame.Position + LookDirection)
				end

				Humanoid_3.Jump = character_4.Jump or false
			end
		end
	end
end
calculatePlayerInputValuesTable.processPCSInputs = processPCSInputs

return calculatePlayerInputValuesTable
