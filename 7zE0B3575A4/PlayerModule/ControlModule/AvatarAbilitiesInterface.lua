-- [[ game.StarterPlayer.PlayerModule.ControlModule.AvatarAbilitiesInterface ]]
-- Decompiled with x2125.xyz
local Players = game:GetService("Players")
local getUserFlag = require(script.Parent.Parent:WaitForChild("CommonUtils")).get("FlagUtil")
local flag = getUserFlag.getUserFlag("UserPlayerScriptsCCLIntegrationD") or getUserFlag.getUserFlag("UserPlayerScriptsCCLIntegrationDGA")
local flag_2 = getUserFlag.getUserFlag("UserPlayerScriptsPlayerControlState2") or getUserFlag.getUserFlag("UserPlayerScriptsPlayerControlState2GA")
local flag_3 = getUserFlag.getUserFlag("UserPlayerScriptsTaskDeferSimulation")
local flag_4 = getUserFlag.getUserFlag("UserPlayerScriptsImportWaitForAbilitiesFolder")
local flag_5 = getUserFlag.getUserFlag("UserAbilitiesUserInterfaceD")
local capturedVar_u_1

if flag_4 then
	capturedVar_u_1 = nil
else
	local function waitForChildren(ChildAdded: userdata, collection, flag_6: number?) --[[ Line: 26 ]]
		if #collection == 0 then
			return nil
		end

		for index, collection_2 in collection do
			local flag_7 = ChildAdded:FindFirstChild(collection_2)

			if not flag_7 then
				continue
			end

			return flag_7
		end

		local capturedVar_u_2 = coroutine.running()
		local flag_8 = false

		local function settle(param: userdata?) --[[ Line: 45 ]]
			--[[
			Upvalues:
				[1] = flag_8
				[2] = Name
				[3] = capturedVar_u_2
			--]]
			if not flag_8 then
				flag_8 = true
				Name = param
				task.spawn(capturedVar_u_2)
			end
		end

		local v_3 = ChildAdded.ChildAdded:Connect(function(Name_2: userdata) --[[ Line: 58 ]]
			--[[
			Upvalues:
				[1] = collection
				[2] = flag_8
				[3] = Name
				[4] = capturedVar_u_2
			--]]
			if table.find(collection, Name_2.Name) then
				if flag_8 then
					return
				end

				flag_8 = true
				Name = Name_2
				task.spawn(capturedVar_u_2)
			end
		end)
		local flag_9

		if flag_6 then
			flag_9 = task.delay(flag_6, function() --[[ Line: 65 ]]
				--[[
				Upvalues:
					[1] = flag_8
					[2] = Name
					[3] = capturedVar_u_2
				--]]
				if not flag_8 then
					flag_8 = true
					Name = nil
					task.spawn(capturedVar_u_2)
				end
			end)
		else
			flag_9 = nil
		end

		coroutine.yield()
		v_3:Disconnect()

		if flag_9 and coroutine.status(flag_9) == "suspended" then
			task.cancel(flag_9)
		end

		return nil
	end

	capturedVar_u_1 = function(flag_10: userdata, value: number?) --[[ Line: 89 ]]
		--[[
		Upvalues:
			[1] = waitForChildren
		--]]
		if flag_10 then
			local value_2

			if value then
				value_2 = time() + value
			else
				value_2 = nil
			end

			local function getRemainingTime() --[[ Line: 96 ]]
				--[[
				Upvalues:
					[1] = value_2
				--]]
				if not value_2 then
					return nil
				end

				local v_4 = value_2 - time()
				return math.max(v_4, 0)
			end

			local v_5 = { "AbilityManagerActor", "Abilities" }
			local v_6

			if value_2 then
				local v_7 = value_2 - time()
				v_6 = math.max(v_7, 0)
			else
				v_6 = nil
			end

			local Name_3 = waitForChildren(flag_10, v_5, v_6)

			if Name_3 then
				if Name_3.Name == "Abilities" then
					if Name_3:IsA("Folder") then
						return Name_3
					else
						return nil
					end
				else
					local flag_11

					if value_2 then
						local v_8 = value_2 - time()
						flag_11 = math.max(v_8, 0)
					else
						flag_11 = nil
					end

					local Abilities

					if flag_11 then
						Abilities = Name_3:WaitForChild("Abilities", flag_11)
					else
						Abilities = Name_3:WaitForChild("Abilities")
					end

					if Abilities and Abilities:IsA("Folder") then
						return Abilities
					else
						return nil
					end
				end
			else
				return nil
			end
		else
			return nil
		end
	end
end

if not flag then
	local Players_2 = game:GetService("Players")
	local v_9 = {}
	local AbilityManagerActor = nil
	local humanoid = nil
	local bindableEvent = Instance.new("BindableEvent")
	local flag_12 = nil
	local flag_13 = false

	local function characterAdded(ChildAdded_2) --[[ Line: 524 ]]
		--[[
		Upvalues:
			[1] = AbilityManagerActor
			[2] = humanoid
			[3] = flag_12
			[4] = bindableEvent
		--]]
		AbilityManagerActor = nil
		humanoid = nil

		if flag_12 then
			flag_12:Disconnect()
			flag_12 = nil
		end

		if ChildAdded_2 then
			AbilityManagerActor = ChildAdded_2:FindFirstChild("AbilityManagerActor")
			humanoid = ChildAdded_2:FindFirstChildOfClass("Humanoid")

			while not humanoid do
				ChildAdded_2.ChildAdded:wait()
				humanoid = ChildAdded_2:FindFirstChildOfClass("Humanoid")
			end

			bindableEvent:Fire()
			flag_12 = humanoid:GetPropertyChangedSignal("EvaluateStateMachine"):Connect(function() --[[ Line: 543 ]]
				--[[
				Upvalues:
					[1] = bindableEvent
				--]]
				bindableEvent:Fire()
			end)
		end
	end

	local function lazyInit() --[[ Line: 549 ]]
		--[[
		Upvalues:
			[1] = flag_13
			[2] = Players_2
			[3] = characterAdded
		--]]
		if not flag_13 then
			flag_13 = true
			local localPlayer = Players_2.LocalPlayer

			if localPlayer then
				localPlayer.characterAdded:Connect(characterAdded)

				if localPlayer.Character then
					characterAdded(localPlayer.Character)
				end
			end
		end
	end

	local function isEnabled() --[[ Line: 564 ]]
		--[[
		Upvalues:
			[1] = flag_13
			[2] = Players_2
			[3] = characterAdded
			[4] = AbilityManagerActor
			[5] = humanoid
		--]]
		if not flag_13 then
			flag_13 = true
			local localPlayer_2 = Players_2.LocalPlayer

			if localPlayer_2 then
				localPlayer_2.characterAdded:Connect(characterAdded)

				if localPlayer_2.Character then
					characterAdded(localPlayer_2.Character)
				end
			end
		end

		local localPlayer_2 = AbilityManagerActor ~= nil and humanoid

		if localPlayer_2 then
			localPlayer_2 = not humanoid.EvaluateStateMachine
		end

		return localPlayer_2
	end
	v_9.isEnabled = isEnabled

	local function GetEnabledChangedSignal() --[[ Line: 569 ]]
		--[[
		Upvalues:
			[1] = flag_13
			[2] = Players_2
			[3] = characterAdded
			[4] = bindableEvent
		--]]
		if not flag_13 then
			flag_13 = true
			local localPlayer_3 = Players_2.LocalPlayer

			if localPlayer_3 then
				localPlayer_3.characterAdded:Connect(characterAdded)

				if localPlayer_3.Character then
					characterAdded(localPlayer_3.Character)
				end
			end
		end

		return bindableEvent.Event
	end
	v_9.GetEnabledChangedSignal = GetEnabledChangedSignal

	return v_9
end

local newTable = {}
newTable.__index = newTable
local entry = {}
Players.PlayerRemoving:Connect(function(player) --[[ Line: 129 ]]
	--[[
	Upvalues:
		[1] = entry
	--]]
	wait(1)
	local flag_14 = entry[player.UserId]

	if flag_14 then
		flag_14:destroy()
		entry[player.UserId] = nil
	end
end)

local function createAbilitiesByInputNameTable(param_2) --[[ Line: 139 ]]
	local v_10 = {}

	for index_2, entry_2 in param_2:GetChildren() do
		local flag_15 = entry_2:IsA("Configuration") and entry_2:GetAttribute("InputName")

		if not flag_15 then
			continue
		end

		v_10[flag_15] = entry_2
	end

	return v_10
end

local function notifyAbilitiesChanged(ChildRemoved, capCallback) --[[ Line: 152 ]]
	local capturedVar_u_11 = ChildRemoved.ChildAdded:Connect(function(flag_16) --[[ Line: 153 ]]
		--[[
		Upvalues:
			[1] = capCallback
		--]]
		if flag_16:IsA("Configuration") then
			capCallback(flag_16, "added")
		end
	end)
	local capturedVar_u_12 = ChildRemoved.ChildRemoved:Connect(function(flag_17) --[[ Line: 158 ]]
		--[[
		Upvalues:
			[1] = capCallback
		--]]
		if flag_17:IsA("Configuration") then
			capCallback(flag_17, "removed")
		end
	end)
	return function() --[[ Line: 163 ]]
		--[[
		Upvalues:
			[1] = capturedVar_u_11
			[2] = capturedVar_u_12
		--]]
		capturedVar_u_11:Disconnect()
		capturedVar_u_12:Disconnect()
	end
end

local function _new(self) --[[ Line: 169 ]]
	--[[
	Upvalues:
		[1] = newTable
		[2] = flag_2
		[3] = flag_3
	--]]
	local capturedVar_u_13 = setmetatable({}, newTable)
	capturedVar_u_13._player = self
	capturedVar_u_13._data = {}
	capturedVar_u_13._character = nil
	capturedVar_u_13._humanoid = nil
	capturedVar_u_13._enabledChangedEvent = Instance.new("BindableEvent")
	capturedVar_u_13._abilitiesChangedEvent = Instance.new("BindableEvent")
	capturedVar_u_13._evaluateStateMachineChangedConnection = nil
	capturedVar_u_13._abilityChangedEvents = {}
	capturedVar_u_13._abilityChangedConnections = {}
	capturedVar_u_13._abilitiesByInputName = {}
	capturedVar_u_13._disconnectAbilitiesChanged = nil

	if flag_2 and not flag_3 then
		task.spawn(function() --[[ Line: 186 ]]
			--[[
			Upvalues:
				[1] = capturedVar_u_13
				[2] = self
			--]]
			capturedVar_u_13._characterAddedConnection = self.CharacterAdded:Connect(function(param_3) --[[ Line: 187 ]]
				--[[
				Upvalues:
					[1] = capturedVar_u_13
				--]]
				capturedVar_u_13:_onCharacterAdded(param_3)
			end)
		end)
	else
		capturedVar_u_13._characterAddedConnection = self.CharacterAdded:Connect(function(param_4) --[[ Line: 192 ]]
			--[[
			Upvalues:
				[1] = capturedVar_u_13
			--]]
			capturedVar_u_13:_onCharacterAdded(param_4)
		end)
	end

	if self.Character then
		capturedVar_u_13:_onCharacterAdded(self.Character)
	end

	return capturedVar_u_13
end
newTable._new = _new

local rbxAvatarAbilities = nil

local function _avatarAbilities() --[[ Line: 206 ]]
	--[[
	Upvalues:
		[1] = rbxAvatarAbilities
	--]]
	if not rbxAvatarAbilities then
		local v_14 = game:GetService("ReplicatedStorage"):FindFirstChild("Packages")
		local AvatarAbilities

		if v_14 then
			AvatarAbilities = v_14:FindFirstChild("AvatarAbilities")
		else
			AvatarAbilities = nil
		end

		if AvatarAbilities then
			v_14 = require(AvatarAbilities)
		else
			v_14 = nil
		end

		if not v_14 then
			rbxAvatarAbilities = require("@rbx/AvatarAbilities")
		end
	end

	return rbxAvatarAbilities
end
newTable._avatarAbilities = _avatarAbilities

local function get(self_2) --[[ Line: 219 ]]
	--[[
	Upvalues:
		[1] = entry
		[2] = newTable
	--]]
	if not self_2 or self_2.UserId == 0 then
		return nil
	end

	local flag_18 = entry[self_2.UserId]

	if not flag_18 then
		flag_18 = newTable._new(self_2)
		entry[self_2.UserId] = flag_18
	end

	return flag_18
end
newTable.get = get

local function _hookUpAbilityChangedEvent(self_3, flag_19, flag_20) --[[ Line: 231 ]]
	local flag_21 = self_3._abilitiesByInputName[flag_19]

	if flag_21 then
		local SyncedState = flag_21:FindFirstChild("SyncedState")

		if SyncedState then
			if not self_3._abilityChangedConnections[flag_20] then
				self_3._abilityChangedConnections[flag_20] = {}
			end

			if self_3._abilityChangedConnections[flag_20][flag_19] then
				self_3._abilityChangedConnections[flag_20][flag_19]:Disconnect()
				self_3._abilityChangedConnections[flag_20][flag_19] = nil
			end

			self_3._abilityChangedConnections[flag_20][flag_19] = SyncedState:GetAttributeChangedSignal(flag_20):Connect(function() --[[ Line: 251 ]]
				--[[
				Upvalues:
					[1] = self_3
					[2] = flag_20
					[3] = flag_19
				--]]
				self_3._abilityChangedEvents[flag_20][flag_19]:Fire()
			end)
		end
	else
		return
	end
end
newTable._hookUpAbilityChangedEvent = _hookUpAbilityChangedEvent

local function _onCharacterAdded(self_4, ChildAdded_3) --[[ Line: 256 ]]
	--[[
	Upvalues:
		[1] = flag_4
		[2] = capturedVar_u_1
		[3] = notifyAbilitiesChanged
		[4] = createAbilitiesByInputNameTable
	--]]
	self_4._humanoid = nil
	self_4._character = ChildAdded_3
	self_4._abilitiesByInputName = {}
	self_4._data = {}

	if self_4._disconnectAbilitiesChanged then
		self_4._disconnectAbilitiesChanged()
		self_4._disconnectAbilitiesChanged = nil
	end

	for index_3, collection_3 in self_4._abilityChangedConnections do
		for index_4, collection_4 in collection_3 do
			collection_4:Disconnect()
		end
	end

	self_4._abilityChangedConnections = {}

	if self_4._evaluateStateMachineChangedConnection then
		self_4._evaluateStateMachineChangedConnection:Disconnect()
		self_4._evaluateStateMachineChangedConnection = nil
	end

	if self_4._character then
		local function isStale() --[[ Line: 283 ]]
			--[[
			Upvalues:
				[1] = self_4
				[2] = ChildAdded_3
			--]]
			return self_4._character ~= ChildAdded_3
		end

		task.spawn(function() --[[ Line: 288 ]]
			--[[
			Upvalues:
				[1] = flag_4
				[2] = self_4
				[3] = ChildAdded_3
				[4] = capturedVar_u_1
				[5] = notifyAbilitiesChanged
				[6] = createAbilitiesByInputNameTable
			--]]
			local flag_22

			if flag_4 then
				flag_22 = self_4._avatarAbilities().waitForAbilitiesFolder(ChildAdded_3)
			else
				flag_22 = capturedVar_u_1(ChildAdded_3)
			end

			if flag_22 and self_4._character == ChildAdded_3 then
				self_4._humanoid = ChildAdded_3:FindFirstChildOfClass("Humanoid")

				while not self_4._humanoid do
					ChildAdded_3.ChildAdded:Wait()

					if self_4._character ~= ChildAdded_3 then
						return
					end

					self_4._humanoid = ChildAdded_3:FindFirstChildOfClass("Humanoid")
				end

				if self_4._evaluateStateMachineChangedConnection then
					self_4._evaluateStateMachineChangedConnection:Disconnect()
					self_4._evaluateStateMachineChangedConnection = nil
				end

				local function enabledChanged() --[[ Line: 313 ]]
					--[[
					Upvalues:
						[1] = self_4
						[2] = notifyAbilitiesChanged
						[3] = flag_22
						[4] = createAbilitiesByInputNameTable
					--]]
					if self_4._disconnectAbilitiesChanged then
						self_4._disconnectAbilitiesChanged()
						self_4._disconnectAbilitiesChanged = nil
					end

					if self_4:isEnabled() then
						self_4._disconnectAbilitiesChanged = notifyAbilitiesChanged(flag_22, function(flag_23, flag_24) --[[ Line: 320 ]]
							--[[
							Upvalues:
								[1] = self_4
							--]]
							local InputName = flag_23:GetAttribute("InputName")

							if InputName then
								if flag_24 == "added" then
									self_4._abilitiesByInputName[InputName] = flag_23

									for index_5, entryTable in self_4._abilityChangedEvents do
										if not entryTable[InputName] then
											continue
										end

										self_4:_hookUpAbilityChangedEvent(InputName, index_5)
									end
								elseif self_4._abilitiesByInputName[InputName] == flag_23 then
									self_4._abilitiesByInputName[InputName] = nil

									for index_6, entryState in self_4._abilityChangedConnections do
										local flag_25 = entryState[InputName]

										if not flag_25 then
											continue
										end

										flag_25:Disconnect()
										entryState[InputName] = nil
									end
								end

								self_4._abilitiesChangedEvent:Fire()
							end
						end)
						self_4._abilitiesByInputName = createAbilitiesByInputNameTable(flag_22)
						self_4._abilitiesChangedEvent:Fire()

						for index_7, collection_5 in self_4._abilityChangedEvents do
							for index_8, collection_6 in collection_5 do
								collection_6:Fire()
								self_4:_hookUpAbilityChangedEvent(index_8, index_7)
							end
						end
					end

					self_4._enabledChangedEvent:Fire()
				end

				self_4._evaluateStateMachineChangedConnection = self_4._humanoid:GetPropertyChangedSignal("EvaluateStateMachine"):Connect(function() --[[ Line: 370 ]]
					--[[
					Upvalues:
						[1] = enabledChanged
					--]]
					enabledChanged()
				end)
				enabledChanged()
			end
		end)
	end
end
newTable._onCharacterAdded = _onCharacterAdded

local function isEnabled_2(self_5) --[[ Line: 377 ]]
	local flag_26

	if self_5._humanoid == nil then
		flag_26 = false
	else
		flag_26 = not self_5._humanoid.EvaluateStateMachine
	end

	return flag_26
end
newTable.isEnabled = isEnabled_2

local function getEnabledChangedSignal(self_6) --[[ Line: 381 ]]
	return self_6._enabledChangedEvent.Event
end
newTable.GetEnabledChangedSignal = getEnabledChangedSignal

local function SendInput(self_7, flag_27, flag_28) --[[ Line: 385 ]]
	if self_7:isEnabled() then
		if flag_28 ~= self_7._data[flag_27] then
			self_7._data[flag_27] = flag_28
			self_7._avatarAbilities().setAbilityManagerCommand(self_7._character, flag_27, flag_28)
		end
	end
end
newTable.SendInput = SendInput

local function GetAbilityAttribute(self_8, param_5, param_6, param_7) --[[ Line: 396 ]]
	local flag_29 = self_8._abilitiesByInputName[param_5]

	if flag_29 then
		local SyncedState_2 = flag_29:FindFirstChild("SyncedState")

		if SyncedState_2 then
			flag_29 = SyncedState_2:GetAttribute(param_6)

			if flag_29 == nil then
				return param_7
			else
				return flag_29
			end
		else
			return param_7
		end
	else
		return param_7
	end
end
newTable.GetAbilityAttribute = GetAbilityAttribute

local function GetAbilityAttributeChangedSignal(self_9, flag_30, flag_31) --[[ Line: 412 ]]
	if not self_9._abilityChangedEvents[flag_31] then
		self_9._abilityChangedEvents[flag_31] = {}
	end

	if self_9._abilityChangedEvents[flag_31][flag_30] then
		return self_9._abilityChangedEvents[flag_31][flag_30].Event
	end

	local bindableEvent_2 = Instance.new("BindableEvent")
	self_9._abilityChangedEvents[flag_31][flag_30] = bindableEvent_2
	self_9:_hookUpAbilityChangedEvent(flag_30, flag_31)
	return bindableEvent_2.Event
end
newTable.GetAbilityAttributeChangedSignal = GetAbilityAttributeChangedSignal

local function GetAbilityUIState(self_10, param_8) --[[ Line: 428 ]]
	return self_10:GetAbilityAttribute(param_8, "UIState", nil)
end
newTable.GetAbilityUIState = GetAbilityUIState

local function GetAbilityUIStateChangedSignal(self_11, param_9) --[[ Line: 432 ]]
	return self_11:GetAbilityAttributeChangedSignal(param_9, "UIState")
end
newTable.GetAbilityUIStateChangedSignal = GetAbilityUIStateChangedSignal

if not flag_5 then
	local function GetAbilityActive(self_12, param_10) --[[ Line: 437 ]]
		return self_12:GetAbilityAttribute(param_10, "Active", false)
	end
	newTable.GetAbilityActive = GetAbilityActive

	local function GetAbilityActiveChangedSignal(self_13, param_11) --[[ Line: 441 ]]
		return self_13:GetAbilityAttributeChangedSignal(param_11, "Active")
	end
	newTable.GetAbilityActiveChangedSignal = GetAbilityActiveChangedSignal

	local function GetAbilityValid(self_14, param_12) --[[ Line: 445 ]]
		return self_14:GetAbilityAttribute(param_12, "IsValid", true)
	end
	newTable.GetAbilityValid = GetAbilityValid

	local function GetAbilityValidChangedSignal(self_15, param_13) --[[ Line: 449 ]]
		return self_15:GetAbilityAttributeChangedSignal(param_13, "IsValid")
	end
	newTable.GetAbilityValidChangedSignal = GetAbilityValidChangedSignal
end

local function GetAbilities(self_16) --[[ Line: 454 ]]
	local v_15 = {}

	for index_9 in self_16._abilitiesByInputName do
		table.insert(v_15, index_9)
	end

	return v_15
end
newTable.GetAbilities = GetAbilities

local function GetAbilitiesChangedSignal(self_17) --[[ Line: 462 ]]
	return self_17._abilitiesChangedEvent.Event
end
newTable.GetAbilitiesChangedSignal = GetAbilitiesChangedSignal

local function GetAbilityConfig(self_18, param_14) --[[ Line: 466 ]]
	local v_16 = { -1 }
	local flag_32 = self_18._abilitiesByInputName[param_14]

	if not flag_32 then
		return v_16
	end

	local ActionSlot = flag_32:GetAttribute("ActionSlot")
	return ActionSlot and {
		nil,
		["Connect"] = nil,
		["delay"] = nil,
		["yield"] = nil,
		["Slot"] = tonumber(ActionSlot),
		["ButtonAssetId"] = flag_32:GetAttribute("CustomIcon"),
		["ButtonPressedAssetId"] = flag_32:GetAttribute("CustomIconActive"),
		["ButtonInvalidAssetId"] = flag_32:GetAttribute("CustomIconInvalid")
	} or v_16
end
newTable.GetAbilityConfig = GetAbilityConfig

local function destroy(self_19) --[[ Line: 492 ]]
	if self_19._characterAddedConnection then
		self_19._characterAddedConnection:Disconnect()
		self_19._characterAddedConnection = nil
	end

	if self_19._evaluateStateMachineChangedConnection then
		self_19._evaluateStateMachineChangedConnection:Disconnect()
		self_19._evaluateStateMachineChangedConnection = nil
	end

	if self_19._disconnectAbilitiesChanged then
		self_19._disconnectAbilitiesChanged()
		self_19._disconnectAbilitiesChanged = nil
	end

	for index_10, collection_7 in self_19._abilityChangedConnections do
		for index_11, collection_8 in collection_7 do
			collection_8:Disconnect()
		end
	end

	self_19._abilityChangedConnections = {}
end
newTable.destroy = destroy

return newTable
