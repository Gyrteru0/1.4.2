-- [[ game.StarterPlayer.PlayerModule.CameraModule ]]
-- Decompiled with x2125.xyz
local newTable = {}
newTable.__index = newTable
local capturedVar_u_1 = {
	"CameraMinZoomDistance",
	"CameraMaxZoomDistance",
	"CameraMode",
	"DevCameraOcclusionMode",
	"DevComputerCameraMode",
	"DevTouchCameraMode",
	"DevComputerMovementMode",
	"DevTouchMovementMode",
	"DevEnableMouseLock"
}
local capturedVar_u_2 = {
	"ComputerCameraMovementMode",
	"ComputerMovementMode",
	"ControlMode",
	"GamepadCameraSensitivity",
	"MouseSensitivity",
	"RotationType",
	"TouchCameraMovementMode",
	"TouchMovementMode"
}
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local VRService = game:GetService("VRService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local CommonUtils = require(script.Parent:WaitForChild("CommonUtils"))
local new_2 = CommonUtils.get("ConnectionUtil")
local getUserFlag = CommonUtils.get("FlagUtil")
local CameraUtils = require(script:WaitForChild("CameraUtils"))
require(script:WaitForChild("CameraInput"))
local ClassicCamera = require(script:WaitForChild("ClassicCamera"))
local OrbitalCamera = require(script:WaitForChild("OrbitalCamera"))
local LegacyCamera = require(script:WaitForChild("LegacyCamera"))
local VehicleCamera = require(script:WaitForChild("VehicleCamera"))
local VRCamera = require(script:WaitForChild("VRCamera"))
local VRVehicleCamera = require(script:WaitForChild("VRVehicleCamera"))
local Invisicam = require(script:WaitForChild("Invisicam"))
local Poppercam = require(script:WaitForChild("Poppercam"))
local TransparencyController = require(script:WaitForChild("TransparencyController"))
local MouseLockController = require(script:WaitForChild("MouseLockController"))
local entry = {}
local entryTable = {}

if Players.LocalPlayer then
	assert(Players.LocalPlayer, "Strict typing check")
	local PlayerScripts = Players.LocalPlayer:WaitForChild("PlayerScripts")
	PlayerScripts:RegisterTouchCameraMovementMode(Enum.TouchCameraMovementMode.Default)
	PlayerScripts:RegisterTouchCameraMovementMode(Enum.TouchCameraMovementMode.Follow)
	PlayerScripts:RegisterTouchCameraMovementMode(Enum.TouchCameraMovementMode.Classic)
	PlayerScripts:RegisterComputerCameraMovementMode(Enum.ComputerCameraMovementMode.Default)
	PlayerScripts:RegisterComputerCameraMovementMode(Enum.ComputerCameraMovementMode.Follow)
	PlayerScripts:RegisterComputerCameraMovementMode(Enum.ComputerCameraMovementMode.Classic)
	PlayerScripts:RegisterComputerCameraMovementMode(Enum.ComputerCameraMovementMode.CameraToggle)
	local flag = getUserFlag.getUserFlag("UserPlayerConnectionMemoryLeak")
	local flag_2 = getUserFlag.getUserFlag("UserPSFixCameraControllerReset")
	local flag_3 = getUserFlag.getUserFlag("UserPlayerModuleEngineAPI")
	local flag_4 = getUserFlag.getUserFlag("UserVRFixCameraCloseArticulation")
	local capturedVar_u_3 = CommonUtils.get("VRFirstPersonState")

	local function new() --[[ Line: 156 ]]
		--[[
		Upvalues:
			[1] = TransparencyController
			[2] = flag
			[3] = new_2
			[4] = newTable
			[5] = flag_3
			[6] = Players
			[7] = MouseLockController
			[8] = capturedVar_u_1
			[9] = capturedVar_u_2
			[10] = UserGameSettings
			[11] = UserInputService
		--]]
		local state_table = {
			nil,
			["OnPlayerAdded"] = nil,
			["activeTransparencyController"] = TransparencyController.new()
		}
		local new_2_2

		if flag then
			new_2_2 = new_2.new()
		else
			new_2_2 = nil
		end

		state_table.connectionUtil = new_2_2
		local activeTransparencyController = setmetatable(state_table, newTable)
		activeTransparencyController.activeCameraController = nil
		activeTransparencyController.activeOcclusionModule = nil
		activeTransparencyController.activeMouseLockController = nil
		activeTransparencyController.currentComputerCameraMovementMode = nil
		activeTransparencyController.cameraSubjectChangedConn = nil
		activeTransparencyController.cameraTypeChangedConn = nil

		if not flag_3 then
			for index, entry_2 in pairs(Players:GetPlayers()) do
				activeTransparencyController:OnPlayerAdded(entry_2)
			end

			Players.PlayerAdded:Connect(function(player) --[[ Line: 180 ]]
				--[[
				Upvalues:
					[1] = activeTransparencyController
				--]]
				activeTransparencyController:OnPlayerAdded(player)
			end)

			if flag then
				Players.PlayerRemoving:Connect(function(player_2) --[[ Line: 185 ]]
					--[[
					Upvalues:
						[1] = activeTransparencyController
					--]]
					activeTransparencyController:OnPlayerRemoving(player_2)
				end)
			end
		end

		activeTransparencyController.activeTransparencyController:Enable(true)
		activeTransparencyController.activeMouseLockController = MouseLockController.new()
		assert(activeTransparencyController.activeMouseLockController, "Strict typing check")
		local flag_5 = activeTransparencyController.activeMouseLockController:GetBindableToggleEvent()

		if flag_5 then
			flag_5:Connect(function() --[[ Line: 198 ]]
				--[[
				Upvalues:
					[1] = activeTransparencyController
				--]]
				activeTransparencyController:OnMouseLockToggled()
			end)
		end

		activeTransparencyController:ActivateCameraController()
		activeTransparencyController:ActivateOcclusionModule(Players.LocalPlayer.DevCameraOcclusionMode)
		activeTransparencyController:OnCurrentCameraChanged()

		for index_2, entry_3 in pairs(capturedVar_u_1) do
			Players.LocalPlayer:GetPropertyChangedSignal(entry_3):Connect(function() --[[ Line: 208 ]]
				--[[
				Upvalues:
					[1] = activeTransparencyController
					[2] = entry_3
				--]]
				activeTransparencyController:OnLocalPlayerCameraPropertyChanged(entry_3)
			end)
		end

		for index_3, entry_4 in pairs(capturedVar_u_2) do
			UserGameSettings:GetPropertyChangedSignal(entry_4):Connect(function() --[[ Line: 214 ]]
				--[[
				Upvalues:
					[1] = activeTransparencyController
					[2] = entry_4
				--]]
				activeTransparencyController:OnUserGameSettingsPropertyChanged(entry_4)
			end)
		end

		game.Workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function() --[[ Line: 218 ]]
			--[[
			Upvalues:
				[1] = activeTransparencyController
			--]]
			activeTransparencyController:OnCurrentCameraChanged()
		end)
		UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(function() --[[ Line: 221 ]]
			--[[
			Upvalues:
				[1] = activeTransparencyController
			--]]
			activeTransparencyController:OnPreferredInputChanged()
		end)
		return activeTransparencyController
	end
	newTable.new = new

	local function GetCameraMovementModeFromSettings(self) --[[ Line: 228 ]]
		--[[
		Upvalues:
			[1] = Players
			[2] = CameraUtils
			[3] = UserInputService
			[4] = UserGameSettings
		--]]
		if Players.LocalPlayer.CameraMode == Enum.CameraMode.LockFirstPerson then
			return CameraUtils.ConvertCameraModeEnumToStandard(Enum.ComputerCameraMovementMode.Classic)
		else
			local flag_6, v_4

			if UserInputService.PreferredInput == Enum.PreferredInput.Touch then
				flag_6 = CameraUtils.ConvertCameraModeEnumToStandard(Players.LocalPlayer.DevTouchCameraMode)
				v_4 = CameraUtils.ConvertCameraModeEnumToStandard(UserGameSettings.TouchCameraMovementMode)
			else
				flag_6 = CameraUtils.ConvertCameraModeEnumToStandard(Players.LocalPlayer.DevComputerCameraMode)
				v_4 = CameraUtils.ConvertCameraModeEnumToStandard(UserGameSettings.ComputerCameraMovementMode)
			end

			if flag_6 == Enum.DevComputerCameraMovementMode.UserChoice then
				return v_4
			else
				return flag_6
			end
		end
	end
	newTable.GetCameraMovementModeFromSettings = GetCameraMovementModeFromSettings

	local function ActivateOcclusionModule(self_2, flag_7) --[[ Line: 253 ]]
		--[[
		Upvalues:
			[1] = Poppercam
			[2] = Invisicam
			[3] = entryTable
			[4] = Players
		--]]
		local v_5

		if flag_7 == Enum.DevCameraOcclusionMode.Zoom then
			v_5 = Poppercam
		else
			if flag_7 ~= Enum.DevCameraOcclusionMode.Invisicam then
				warn("CameraScript ActivateOcclusionModule called with unsupported mode")
				return
			end

			v_5 = Invisicam
		end

		self_2.occlusionMode = flag_7

		if self_2.activeOcclusionModule and self_2.activeOcclusionModule:GetOcclusionMode() == flag_7 then
			if not self_2.activeOcclusionModule:GetEnabled() then
				self_2.activeOcclusionModule:Enable(true)
			end
		else
			local activeOcclusionModule = self_2.activeOcclusionModule
			self_2.activeOcclusionModule = entryTable[v_5]

			if not self_2.activeOcclusionModule then
				self_2.activeOcclusionModule = v_5.new()

				if self_2.activeOcclusionModule then
					entryTable[v_5] = self_2.activeOcclusionModule
				end
			end

			if self_2.activeOcclusionModule then
				if self_2.activeOcclusionModule:GetOcclusionMode() ~= flag_7 then
					warn("CameraScript ActivateOcclusionModule mismatch: ", self_2.activeOcclusionModule:GetOcclusionMode(), "~=", flag_7)
				end

				if activeOcclusionModule then
					if activeOcclusionModule == self_2.activeOcclusionModule then
						warn("CameraScript ActivateOcclusionModule failure to detect already running correct module")
					else
						activeOcclusionModule:Enable(false)
					end
				end

				if flag_7 == Enum.DevCameraOcclusionMode.Invisicam then
					if Players.LocalPlayer.Character then
						self_2.activeOcclusionModule:CharacterAdded(Players.LocalPlayer.Character, Players.LocalPlayer)
					end
				else
					for index_4, Character in pairs(Players:GetPlayers()) do
						if not (Character and Character.Character) then
							continue
						end

						self_2.activeOcclusionModule:CharacterAdded(Character.Character, Character)
					end

					self_2.activeOcclusionModule:OnCameraSubjectChanged(game.Workspace.CurrentCamera.CameraSubject)
				end

				self_2.activeOcclusionModule:Enable(true)
			end
		end
	end
	newTable.ActivateOcclusionModule = ActivateOcclusionModule

	local function ShouldUseVehicleCamera(self_3) --[[ Line: 337 ]]
		local camera = workspace.CurrentCamera

		if not camera then
			return false
		end

		local CameraType = camera.CameraType
		local CameraSubject = camera.CameraSubject
		local flag_8 = CameraType == Enum.CameraType.Custom and true or CameraType == Enum.CameraType.Follow
		local flag_9 = CameraSubject and CameraSubject:IsA("VehicleSeat") or false
		local flag_10 = self_3.occlusionMode ~= Enum.DevCameraOcclusionMode.Invisicam

		if flag_9 then
			if not flag_8 then
				flag_10 = flag_8
			end
		else
			flag_10 = flag_9
		end

		return flag_10
	end
	newTable.ShouldUseVehicleCamera = ShouldUseVehicleCamera

	local function ActivateCameraController(self_4) --[[ Line: 353 ]]
		--[[
		Upvalues:
			[1] = LegacyCamera
			[2] = VRService
			[3] = VRCamera
			[4] = ClassicCamera
			[5] = OrbitalCamera
			[6] = VRVehicleCamera
			[7] = VehicleCamera
			[8] = entry
			[9] = flag_2
		--]]
		local CameraType_2 = workspace.CurrentCamera.CameraType
		local computerCameraMovementMode = self_4:GetCameraMovementModeFromSettings()
		local v_6 = nil

		if CameraType_2 == Enum.CameraType.Scriptable then
			if self_4.activeCameraController then
				self_4.activeCameraController:Enable(false)
				self_4.activeCameraController = nil
			end
		else
			if CameraType_2 == Enum.CameraType.Custom then
				computerCameraMovementMode = self_4:GetCameraMovementModeFromSettings()
			elseif CameraType_2 == Enum.CameraType.Track then
				computerCameraMovementMode = Enum.ComputerCameraMovementMode.Classic
			elseif CameraType_2 == Enum.CameraType.Follow then
				computerCameraMovementMode = Enum.ComputerCameraMovementMode.Follow
			elseif CameraType_2 == Enum.CameraType.Orbital then
				computerCameraMovementMode = Enum.ComputerCameraMovementMode.Orbital
			elseif CameraType_2 == Enum.CameraType.Attach or (CameraType_2 == Enum.CameraType.Watch or CameraType_2 == Enum.CameraType.Fixed) then
				v_6 = LegacyCamera
			else
				warn("CameraScript encountered an unhandled Camera.CameraType value: ", CameraType_2)
			end

			if not v_6 then
				if VRService.VREnabled then
					v_6 = VRCamera
				elseif computerCameraMovementMode == Enum.ComputerCameraMovementMode.Classic or (computerCameraMovementMode == Enum.ComputerCameraMovementMode.Follow or (computerCameraMovementMode == Enum.ComputerCameraMovementMode.Default or computerCameraMovementMode == Enum.ComputerCameraMovementMode.CameraToggle)) then
					v_6 = ClassicCamera
				else
					if computerCameraMovementMode ~= Enum.ComputerCameraMovementMode.Orbital then
						warn("ActivateCameraController did not select a module.")
						return
					end

					v_6 = OrbitalCamera
				end
			end

			if self_4:ShouldUseVehicleCamera() then
				if VRService.VREnabled then
					v_6 = VRVehicleCamera
				else
					v_6 = VehicleCamera
				end
			end

			local new_3

			if entry[v_6] then
				new_3 = entry[v_6]

				if flag_2 then
					if new_3.Reset and self_4.activeCameraController ~= new_3 then
						new_3:Reset()
					end
				elseif new_3.Reset then
					new_3:Reset()
				end
			else
				new_3 = v_6.new()
				entry[v_6] = new_3
			end

			if self_4.activeCameraController then
				if self_4.activeCameraController == new_3 then
					if not self_4.activeCameraController:GetEnabled() then
						self_4.activeCameraController:Enable(true)
					end
				else
					if new_3.HandleSubjectDistance then
						new_3:HandleSubjectDistance(self_4.activeCameraController)
					end

					self_4.activeCameraController:Enable(false)
					self_4.activeCameraController = new_3
					self_4.activeCameraController:Enable(true)
				end
			elseif new_3 ~= nil then
				self_4.activeCameraController = new_3
				assert(self_4.activeCameraController, "Strict typing check")
				self_4.activeCameraController:Enable(true)
			end

			if self_4.activeCameraController then
				self_4.activeCameraController:SetCameraMovementMode(computerCameraMovementMode)
				self_4.activeCameraController:SetCameraType(CameraType_2)
			end
		end
	end
	newTable.ActivateCameraController = ActivateCameraController

	local function OnCameraSubjectChanged(self_5) --[[ Line: 464 ]]
		local camera_2 = workspace.CurrentCamera
		local CameraSubject_2

		if camera_2 then
			CameraSubject_2 = camera_2.CameraSubject
		else
			CameraSubject_2 = nil
		end

		if self_5.activeTransparencyController then
			self_5.activeTransparencyController:SetSubject(CameraSubject_2)
		end

		if self_5.activeOcclusionModule then
			self_5.activeOcclusionModule:OnCameraSubjectChanged(CameraSubject_2)
		end

		self_5:ActivateCameraController()
	end
	newTable.OnCameraSubjectChanged = OnCameraSubjectChanged

	local function OnCameraTypeChanged(self_6, flag_11) --[[ Line: 479 ]]
		--[[
		Upvalues:
			[1] = UserInputService
			[2] = CameraUtils
		--]]
		if flag_11 == Enum.CameraType.Scriptable and UserInputService.MouseBehavior == Enum.MouseBehavior.LockCenter then
			CameraUtils.restoreMouseBehavior()
		end

		self_6:ActivateCameraController()
	end
	newTable.OnCameraTypeChanged = OnCameraTypeChanged

	local function OnCurrentCameraChanged(self_7) --[[ Line: 491 ]]
		local camera_3 = game.Workspace.CurrentCamera

		if camera_3 then
			if self_7.cameraSubjectChangedConn then
				self_7.cameraSubjectChangedConn:Disconnect()
			end

			if self_7.cameraTypeChangedConn then
				self_7.cameraTypeChangedConn:Disconnect()
			end

			self_7.cameraSubjectChangedConn = camera_3:GetPropertyChangedSignal("CameraSubject"):Connect(function() --[[ Line: 505 ]]
				--[[
				Upvalues:
					[1] = self_7
				--]]
				self_7:OnCameraSubjectChanged()
			end)
			self_7.cameraTypeChangedConn = camera_3:GetPropertyChangedSignal("CameraType"):Connect(function() --[[ Line: 509 ]]
				--[[
				Upvalues:
					[1] = self_7
					[2] = camera_3
				--]]
				self_7:OnCameraTypeChanged(camera_3.CameraType)
			end)
			self_7:OnCameraSubjectChanged()
			self_7:OnCameraTypeChanged(camera_3.CameraType)
		end
	end
	newTable.OnCurrentCameraChanged = OnCurrentCameraChanged

	local function OnLocalPlayerCameraPropertyChanged(self_8, flag_12: string) --[[ Line: 517 ]]
		--[[
		Upvalues:
			[1] = Players
		--]]
		if flag_12 == "CameraMode" then
			if Players.LocalPlayer.CameraMode ~= Enum.CameraMode.LockFirstPerson then
				if Players.LocalPlayer.CameraMode == Enum.CameraMode.Classic then
					self_8:ActivateCameraController()
				else
					warn("Unhandled value for property player.CameraMode: ", Players.LocalPlayer.CameraMode)
				end
			end

			if not self_8.activeCameraController or self_8.activeCameraController:GetModuleName() ~= "ClassicCamera" then
				self_8:ActivateCameraController()
			end

			if self_8.activeCameraController then
				self_8.activeCameraController:UpdateForDistancePropertyChange()
				return
			end
		else
			if flag_12 == "DevComputerCameraMode" or flag_12 == "DevTouchCameraMode" then
				self_8:ActivateCameraController()
				return
			end

			if flag_12 == "DevCameraOcclusionMode" then
				self_8:ActivateOcclusionModule(Players.LocalPlayer.DevCameraOcclusionMode)
				return
			end

			if flag_12 == "CameraMinZoomDistance" or flag_12 == "CameraMaxZoomDistance" then
				if self_8.activeCameraController then
					self_8.activeCameraController:UpdateForDistancePropertyChange()
					return
				end
			else
				if flag_12 == "DevTouchMovementMode" then
					return
				end

				if flag_12 == "DevComputerMovementMode" then
					return
				end

				local v_7 = flag_12 == "DevEnableMouseLock"
			end
		end
	end
	newTable.OnLocalPlayerCameraPropertyChanged = OnLocalPlayerCameraPropertyChanged

	local function OnUserGameSettingsPropertyChanged(self_9, flag_13: string) --[[ Line: 555 ]]
		if flag_13 == "ComputerCameraMovementMode" then
			self_9:ActivateCameraController()
		end
	end
	newTable.OnUserGameSettingsPropertyChanged = OnUserGameSettingsPropertyChanged

	local function OnPreferredInputChanged(self_10) --[[ Line: 561 ]]
		self_10:ActivateCameraController()
	end
	newTable.OnPreferredInputChanged = OnPreferredInputChanged

	local function Update(self_11, param, param_2) --[[ Line: 571 ]]
		--[[
		Upvalues:
			[1] = flag_4
			[2] = VRService
			[3] = capturedVar_u_3
		--]]
		if self_11.activeCameraController then
			self_11.activeCameraController:UpdateMouseBehavior()
			local v_8, v_9 = self_11.activeCameraController:Update(param_2)

			if flag_4 and (VRService.VREnabled and self_11.activeCameraController.IsInFirstPerson) then
				capturedVar_u_3.inFirstPerson = self_11.activeCameraController:IsInFirstPerson()
			end

			local camera_4 = game.Workspace.CurrentCamera

			if self_11.activeOcclusionModule and not self_11.activeCameraController.skipOcclusion then
				v_8, v_9 = self_11.activeOcclusionModule:Update(param_2, v_8, v_9, param)
			end

			camera_4.CFrame = v_8
			camera_4.Focus = v_9

			if self_11.activeTransparencyController then
				self_11.activeTransparencyController:Update(param_2)
				return
			end
		elseif flag_4 and VRService.VREnabled then
			capturedVar_u_3.inFirstPerson = false
		end
	end
	newTable.Update = Update

	if not flag_3 then
		local function OnCharacterAdded(self_12, param_3: userdata, param_4: userdata) --[[ Line: 607 ]]
			if self_12.activeOcclusionModule then
				self_12.activeOcclusionModule:CharacterAdded(param_3, param_4)
			end
		end
		newTable.OnCharacterAdded = OnCharacterAdded

		local function OnCharacterRemoving(self_13, param_5, param_6) --[[ Line: 613 ]]
			if self_13.activeOcclusionModule then
				self_13.activeOcclusionModule:CharacterRemoving(param_5, param_6)
			end
		end
		newTable.OnCharacterRemoving = OnCharacterRemoving

		local function OnPlayerAdded(self_14, CharacterRemoving: userdata) --[[ Line: 619 ]]
			--[[
			Upvalues:
				[1] = flag
			--]]
			if flag then
				if self_14.connectionUtil then
					self_14.connectionUtil:trackConnection(("%*CharacterAdded"):format(CharacterRemoving.UserId), CharacterRemoving.CharacterAdded:Connect(function(character) --[[ Line: 625 ]]
						--[[
						Upvalues:
							[1] = self_14
							[2] = CharacterRemoving
						--]]
						self_14:OnCharacterAdded(character, CharacterRemoving)
					end))
					self_14.connectionUtil:trackConnection(("%*CharacterRemoving"):format(CharacterRemoving.UserId), CharacterRemoving.CharacterRemoving:Connect(function(character_2) --[[ Line: 631 ]]
						--[[
						Upvalues:
							[1] = self_14
							[2] = CharacterRemoving
						--]]
						self_14:OnCharacterRemoving(character_2, CharacterRemoving)
					end))
					return
				end
			else
				CharacterRemoving.CharacterAdded:Connect(function(character_3) --[[ Line: 637 ]]
					--[[
					Upvalues:
						[1] = self_14
						[2] = CharacterRemoving
					--]]
					self_14:OnCharacterAdded(character_3, CharacterRemoving)
				end)
				CharacterRemoving.CharacterRemoving:Connect(function(character_4) --[[ Line: 640 ]]
					--[[
					Upvalues:
						[1] = self_14
						[2] = CharacterRemoving
					--]]
					self_14:OnCharacterRemoving(character_4, CharacterRemoving)
				end)
			end
		end
		newTable.OnPlayerAdded = OnPlayerAdded

		local function OnPlayerRemoving(self_15, UserId: userdata) --[[ Line: 646 ]]
			if self_15.connectionUtil then
				self_15.connectionUtil:disconnect((("%*CharacterAdded"):format(UserId.UserId)))
				self_15.connectionUtil:disconnect((("%*CharacterRemoving"):format(UserId.UserId)))
			end
		end
		newTable.OnPlayerRemoving = OnPlayerRemoving
	end

	local function OnMouseLockToggled(self_16) --[[ Line: 655 ]]
		if self_16.activeMouseLockController then
			local v_10 = self_16.activeMouseLockController:GetIsMouseLocked()
			local v_11 = self_16.activeMouseLockController:GetMouseLockOffset()

			if self_16.activeCameraController then
				self_16.activeCameraController:SetIsMouseLocked(v_10)
				self_16.activeCameraController:SetMouseLockOffset(v_11)
			end
		end
	end
	newTable.OnMouseLockToggled = OnMouseLockToggled

	if RunService:IsClient() then
		return newTable.new()
	else
		return newTable
	end
else
	return {}
end
