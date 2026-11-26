-- [[ game.StarterPlayer.PlayerModule.InputSampler ]]
-- Decompiled with x2125.xyz
local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local CommonUtils = require(script.Parent:WaitForChild("CommonUtils"))
require(script.Parent.Types)
local getUserFlag = CommonUtils.get("FlagUtil")
local flag = getUserFlag.getUserFlag("UserPlayerScriptsCCLIntegrationD") or getUserFlag.getUserFlag("UserPlayerScriptsCCLIntegrationDGA")
local flag_2 = getUserFlag.getUserFlag("UserPlayerScriptsPlayerControlState2") or getUserFlag.getUserFlag("UserPlayerScriptsPlayerControlState2GA")
local flag_3 = getUserFlag.getUserFlag("UserAbilitiesUserInterfaceB")
local flag_4 = getUserFlag.getUserFlag("UserControlModuleDisabledUpdate")
local flag_5 = getUserFlag.getUserFlag("UserPlayerModuleEngineAPI")
local AvatarAbilitiesInterface = require(script.Parent:WaitForChild("ControlModule"):WaitForChild("AvatarAbilitiesInterface"))
local flag_6

if flag then
	flag_6 = AvatarAbilitiesInterface.get(Players.LocalPlayer)
else
	flag_6 = nil
end

local capturedVar_u_1 = flag_3 and "ControlState" or "PlayerControlState"
local capturedVar_u_2 = {}
capturedVar_u_2.__index = capturedVar_u_2

local function new() --[[ Line: 53 ]]
	--[[
	Upvalues:
		[1] = capturedVar_u_2
	--]]
	return setmetatable({
		nil,
		["controlData"] = {
			["enabled"] = true,
			["worldMoveVector"] = false,
			["new"] = Vector3.new(0, 0, 0)
		}
	}, capturedVar_u_2)
end
capturedVar_u_2.new = new

local function Update(self, isServerAuthority) --[[ Line: 65 ]]
	--[[
	Upvalues:
		[1] = flag_4
		[2] = flag_2
		[3] = flag_5
		[4] = flag_3
		[5] = capturedVar_u_1
		[6] = UserGameSettings
		[7] = Workspace
		[8] = flag_6
	--]]
	if flag_4 then
		local player = isServerAuthority.engineInterface.player

		if player then
			local v_3

			if flag_2 then
				local character

				if flag_5 then
					character = isServerAuthority.engineInterface.character
				else
					character = player.Character
				end

				if character then
					local flag_7

					if flag_3 then
						flag_7 = character:FindFirstChildOfClass(capturedVar_u_1)
					else
						flag_7 = character:FindFirstChild(capturedVar_u_1)
					end

					if flag_7 then
						local humanoid

						if flag_5 then
							humanoid = isServerAuthority.engineInterface.humanoid
						else
							humanoid = character:FindFirstChildOfClass("Humanoid")
						end

						if humanoid then
							humanoid = UserGameSettings.RotationType == Enum.RotationType.CameraRelative
							character = Workspace.CurrentCamera and Workspace.CurrentCamera.CFrame.LookVector or Vector3.new(0, 0, 1)
							local vector3 = Vector3.new(character.X, 0, character.Z)
							local state_table = {
								["Magnitude"] = nil,
								["Unit"] = nil,
								["RotateToLookDirection"] = humanoid,
								["LookDirection"] = vector3.Magnitude <= 0.001 and Vector3.new(0, 0, 1) or vector3.Unit
							}

							if isServerAuthority.controlModule.enabled or self.controlData.enabled then
								state_table.Move = isServerAuthority.controlModule.worldMoveVector

								if not (flag_6 and flag_6:isEnabled()) then
									state_table.Jump = isServerAuthority.controlModule.isJumping
								end
							end

							self.controlData.enabled = isServerAuthority.controlModule.enabled
							self.controlData.isJumping = isServerAuthority.controlModule.isJumping
							self.controlData.worldMoveVector = isServerAuthority.controlModule.worldMoveVector
							flag_7:UpdateFields(state_table)
						end
					else
						return
					end
				else
					return
				end
			else
				if isServerAuthority.isServerAuthority then
					v_3 = player:FindFirstChild("InputContexts")

					if not v_3 then
						return
					end

					local CharacterContext = v_3:FindFirstChild("CharacterContext")

					if not CharacterContext then
						return
					end

					v_3 = CharacterContext:FindFirstChild("RotationAction")
					CharacterContext = v_3 and v_3:FindFirstChild("RotationScriptableBinding")

					if CharacterContext then
						CharacterContext:Fire(UserGameSettings.RotationType == Enum.RotationType.CameraRelative)
					end
				end

				return
			end
		else
			return
		end
	else
		return
	end
end
capturedVar_u_2.Update = Update

return capturedVar_u_2
