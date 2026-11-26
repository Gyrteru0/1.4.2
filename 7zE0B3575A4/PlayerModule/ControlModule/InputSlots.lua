-- [[ game.StarterPlayer.PlayerModule.ControlModule.InputSlots ]]
-- Decompiled with x2125.xyz
local getUserFlag = require(script.Parent.Parent:WaitForChild("CommonUtils")).get("FlagUtil")
local StarterPlayer = game:GetService("StarterPlayer")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
UserSettings():GetService("UserGameSettings")
local UserInputService = game:GetService("UserInputService")
local InputReplication = require(script.Parent:WaitForChild("InputReplication"))
local flag = require(script.Parent:WaitForChild("AvatarAbilitiesInterface")).get(Players.LocalPlayer)
local flag_2 = getUserFlag.getUserFlag("UserPlayerScriptsPlayerControlState2") or getUserFlag.getUserFlag("UserPlayerScriptsPlayerControlState2GA")
local flag_3 = getUserFlag.getUserFlag("UserAbilitiesUserInterfaceB")
local flag_4 = getUserFlag.getUserFlag("UserPSUseBindToAnimation")
local capturedVar_u_1 = flag_3 and "ControlState" or "PlayerControlState"
local capturedVar_u_2 = {}
capturedVar_u_2.__index = capturedVar_u_2
local entry = {}
local entryTable = {}
local capturedVar_u_3 = {}
local amount = 0
local entryState = {}
local entryData = {}
local entry_2 = {}
local bindableEvent = Instance.new("BindableEvent")
local amount_2 = 0
local bindableEvent_2 = Instance.new("BindableEvent")

local function shallow_equal(collection, collectionTable) --[[ Line: 44 ]]
	if collection == collectionTable then
		return true
	end

	for index, collection_2 in collection do
		if collectionTable[index] == collection_2 then
			continue
		end

		return false
	end

	for index_2, collection_3 in collectionTable do
		if collection[index_2] ~= nil then
			continue
		end

		return false
	end

	return true
end

local function findInSparseTable(collection_4, flag_5) --[[ Line: 61 ]]
	for index_3, collection_5 in collection_4 do
		if collection_5 ~= flag_5 then
			continue
		end

		return index_3
	end

	return nil
end

local collectionState = { "ButtonAssetId", "ButtonPressedAssetId", "ButtonInvalidAssetId" }

local function updateAbilityActionMetadata() --[[ Line: 72 ]]
	--[[
	Upvalues:
		[1] = entryState
		[2] = entry
		[3] = flag
		[4] = collectionState
		[5] = entryData
	--]]
	for index_4 = 1, 11 do
		local flag_6 = entryState[index_4]

		if not flag_6 then
			continue
		end

		local flag_7 = entry[index_4]
		local flag_8

		if flag_7 == nil then
			flag_8 = false
		else
			flag_8 = flag_7 ~= ""
		end

		local flag_9 = not flag_8 and "" or flag_7
		local entry_3

		if flag_8 then
			entry_3 = flag:GetAbilityConfig(flag_7)
		else
			entry_3 = nil
		end

		local function updateAction(param) --[[ Line: 81 ]]
			--[[
			Upvalues:
				[1] = flag_8
				[2] = flag_9
				[3] = collectionState
				[4] = entry_3
			--]]
			param.Enabled = flag_8
			param.DisplayName = flag_9

			for index_5, collection_6 in collectionState do
				local v_4

				if entry_3 then
					v_4 = entry_3[collection_6]
				else
					v_4 = nil
				end

				param:SetAttribute(collection_6, type(v_4) ~= "string" and "" or v_4)
			end
		end

		updateAction(flag_6)
		local flag_10 = entryData[index_4]

		if flag_10 and flag_10 ~= flag_6 then
			updateAction(flag_10)
		end
	end
end

local function GetNumAbilitySlots() --[[ Line: 102 ]]
	return 11
end
capturedVar_u_2.GetNumAbilitySlots = GetNumAbilitySlots

local function GetNumOverflowSlots() --[[ Line: 106 ]]
	return 3
end
capturedVar_u_2.GetNumOverflowSlots = GetNumOverflowSlots

local function getOverflowScrollIndex() --[[ Line: 110 ]]
	--[[
	Upvalues:
		[1] = amount_2
	--]]
	return amount_2
end
capturedVar_u_2.getOverflowScrollIndex = getOverflowScrollIndex

local function setOverflowScrollIndex(self) --[[ Line: 114 ]]
	--[[
	Upvalues:
		[1] = amount_2
		[2] = entryTable
		[3] = bindableEvent_2
	--]]
	local amount_3 = amount_2
	local v_5 = #entryTable - 3
	local v_6 = math.min(v_5, self)
	amount_2 = math.max(0, v_6)

	if amount_2 ~= amount_3 then
		bindableEvent_2:Fire()
	end
end
capturedVar_u_2.setOverflowScrollIndex = setOverflowScrollIndex

local function getScrollIndexChangedEvent() --[[ Line: 122 ]]
	--[[
	Upvalues:
		[1] = bindableEvent_2
	--]]
	return bindableEvent_2.Event
end
capturedVar_u_2.getScrollIndexChangedEvent = getScrollIndexChangedEvent

local function setupSlotActions(self_2, flag_11, flag_12) --[[ Line: 126 ]]
	--[[
	Upvalues:
		[1] = flag_2
		[2] = flag_4
		[3] = RunService
		[4] = flag
		[5] = InputReplication
		[6] = entry
		[7] = entryTable
		[8] = UserInputService
		[9] = StarterPlayer
		[10] = capturedVar_u_3
		[11] = amount
		[12] = capturedVar_u_2
		[13] = updateAbilityActionMetadata
		[14] = bindableEvent
		[15] = flag_3
		[16] = capturedVar_u_1
		[17] = entryState
		[18] = entryData
		[19] = entry_2
		[20] = amount_2
	--]]
	local function getAbilityAction(flag_13) --[[ Line: 127 ]]
		--[[
		Upvalues:
			[1] = flag_2
			[2] = flag_11
			[3] = self_2
		--]]
		if flag_13 then
			local InputContexts

			if flag_2 and not flag_11 then
				InputContexts = script.Parent.Parent:FindFirstChild("InputContexts")
			else
				InputContexts = self_2:FindFirstChild("InputContexts")
			end

			if InputContexts then
				local CharacterContext = InputContexts:FindFirstChild("CharacterContext")

				if CharacterContext then
					return CharacterContext:FindFirstChild(flag_13 .. "Action")
				else
					return nil
				end
			else
				return nil
			end
		else
			return nil
		end
	end

	if not flag_2 then
		if flag_4 then
			RunService:BindToAnimation(function(param_2) --[[ Line: 148 ]]
				--[[
				Upvalues:
					[1] = flag
					[2] = InputReplication
					[3] = self_2
				--]]
				if flag:isEnabled() then
					InputReplication.FireCustomInputs(self_2)
					InputReplication.SendInputToCCLCharacter(self_2)
				end
			end, Enum.StepFrequency.Hz60)
		else
			RunService:BindToSimulation(function(param_3) --[[ Line: 155 ]]
				--[[
				Upvalues:
					[1] = flag
					[2] = InputReplication
					[3] = self_2
				--]]
				if flag:isEnabled() then
					InputReplication.FireCustomInputs(self_2)
					InputReplication.SendInputToCCLCharacter(self_2)
				end
			end, Enum.StepFrequency.Hz60)
		end
	end

	local capturedVar_u_7 = {}

	local function updateSlotMap() --[[ Line: 166 ]]
		--[[
		Upvalues:
			[1] = entry
			[2] = entryTable
			[3] = flag
			[4] = UserInputService
			[5] = StarterPlayer
			[6] = capturedVar_u_7
			[7] = capturedVar_u_3
			[8] = amount
			[9] = capturedVar_u_2
			[10] = updateAbilityActionMetadata
			[11] = bindableEvent
		--]]
		local v_8 = table.clone(entry)
		v_8 = table.clone(entryTable)
		v_8 = flag:GetAbilities()
		v_8 = UserInputService.PreferredInput == Enum.PreferredInput.Touch and 7 or 11
		local v_9, v_10
		local v_8, v_9, v_10 = entry, nil, nil
	end

	flag:GetAbilitiesChangedSignal():Connect(updateSlotMap)
	UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(updateSlotMap)
	updateSlotMap()

	local function UpdateAbilityInPCS(Character, param_4, param_5) --[[ Line: 285 ]]
		--[[
		Upvalues:
			[1] = flag_3
			[2] = capturedVar_u_1
		--]]
		local character = Character.Character

		if character then
			local flag_14

			if flag_3 then
				flag_14 = character:FindFirstChildOfClass(capturedVar_u_1)
			else
				flag_14 = character:FindFirstChild(capturedVar_u_1)
			end

			if flag_14 then
				flag_14:UpdateFields({
					[param_4] = param_5
				})
			end
		else
			return
		end
	end

	local capturedVar_u_11 = {}
	local capturedVar_u_12 = {}

	local function resolveHeldAbility(entityState, param_6, param_7, flag_15) --[[ Line: 306 ]]
		if flag_15 then
			entityState[param_6] = param_7
			return param_7
		else
			local flag_16 = entityState[param_6]
			entityState[param_6] = nil

			if flag_16 == nil then
				return param_7
			else
				return flag_16
			end
		end
	end

	local collectionData = {}
	local amount_4 = 0

	local function resolveAndWireActions() --[[ Line: 318 ]]
		--[[
		Upvalues:
			[1] = amount_4
			[2] = collectionData
			[3] = flag_2
			[4] = flag_11
			[5] = self_2
			[6] = entryState
			[7] = entryData
			[8] = capturedVar_u_11
			[9] = entry
			[10] = UpdateAbilityInPCS
			[11] = getAbilityAction
			[12] = updateAbilityActionMetadata
			[13] = entry_2
			[14] = capturedVar_u_12
			[15] = entryTable
			[16] = amount_2
			[17] = bindableEvent
		--]]
		amount_4 = amount_4 + 1

		for index_6, collection_7 in collectionData do
			collection_7:Disconnect()
		end

		table.clear(collectionData)
		local InputContexts_2

		if flag_2 and not flag_11 then
			InputContexts_2 = script.Parent.Parent:WaitForChild("InputContexts", (1 / 0))
		else
			InputContexts_2 = self_2:WaitForChild("InputContexts", (1 / 0))
		end

		local CharacterContext_2 = InputContexts_2:WaitForChild("CharacterContext")

		if amount_4 == amount_4 then
			local v_13 = script.Parent.Parent:FindFirstChild("InputContexts")

			if v_13 then
				v_13 = v_13:FindFirstChild("CharacterContext")
			end

			for index_7 = 1, 11 do
				local StateChanged = CharacterContext_2:WaitForChild("AbilityAction" .. tostring(index_7))

				if v_1 ~= amount_4 then
					return
				end

				entryState[index_7] = StateChanged
				local entry_4 = entryData
				local v_14

				if v_13 then
					v_14 = v_13:FindFirstChild("AbilityAction" .. tostring(index_7))
				else
					v_14 = nil
				end

				entry_4[index_7] = v_14

				local function StateChangedCallback(flag_17) --[[ Line: 352 ]]
					--[[
					Upvalues:
						[1] = capturedVar_u_11
						[2] = index_7
						[3] = entry
						[4] = flag_2
						[5] = UpdateAbilityInPCS
						[6] = self_2
						[7] = getAbilityAction
					--]]
					local entry_5 = capturedVar_u_11
					local index_8 = index_7
					local flag_18 = entry[index_7]
					local flag_19

					if flag_17 then
						entry_5[index_8] = flag_18
					else
						flag_19 = entry_5[index_8]
						entry_5[index_8] = nil

						if flag_19 ~= nil then
							flag_18 = flag_19
						end
					end

					if flag_2 then
						if flag_18 ~= nil and flag_18 ~= "" then
							UpdateAbilityInPCS(self_2, flag_18, flag_17)
							return
						end
					else
						flag_19 = getAbilityAction(flag_18)
						local flag_20 = flag_19 and flag_19:FindFirstChild("ScriptableBinding")

						if flag_20 then
							flag_20:Fire(flag_17)
						end
					end
				end

				table.insert(collectionData, StateChanged.StateChanged:Connect(StateChangedCallback))
			end

			updateAbilityActionMetadata()

			if flag_2 then
				for index_9 = 1, 3 do
					local StateChanged_2 = CharacterContext_2:WaitForChild("OverflowAction" .. tostring(index_9))

					if v_1 ~= amount_4 then
						return
					end

					entry_2[index_9] = StateChanged_2

					local function StateChangedCallback_2(flag_21) --[[ Line: 382 ]]
						--[[
						Upvalues:
							[1] = capturedVar_u_12
							[2] = index_9
							[3] = entryTable
							[4] = amount_2
							[5] = UpdateAbilityInPCS
							[6] = self_2
						--]]
						local entry_6 = capturedVar_u_12
						local index_10 = index_9
						local flag_22 = entryTable[index_9 + amount_2]

						if flag_21 then
							entry_6[index_10] = flag_22
						else
							local flag_23 = entry_6[index_10]
							entry_6[index_10] = nil

							if flag_23 ~= nil then
								flag_22 = flag_23
							end
						end

						if flag_22 ~= nil and flag_22 ~= "" then
							UpdateAbilityInPCS(self_2, flag_22, flag_21)
						end
					end

					table.insert(collectionData, StateChanged_2.StateChanged:Connect(StateChangedCallback_2))
				end
			end

			bindableEvent:Fire()
		end
	end

	task.spawn(resolveAndWireActions)

	if flag_12 then
		flag_12:subscribe("SERVER_AUTHORITY_CHANGED"):Connect(function(flag_24) --[[ Line: 403 ]]
			--[[
			Upvalues:
				[1] = flag_11
				[2] = resolveAndWireActions
			--]]
			if flag_24 ~= flag_11 then
				flag_11 = flag_24
				task.spawn(resolveAndWireActions)
			end
		end)
	end
end
capturedVar_u_2.setupSlotActions = setupSlotActions

local function GetSlotMapChangedSignal() --[[ Line: 413 ]]
	--[[
	Upvalues:
		[1] = bindableEvent
	--]]
	return bindableEvent.Event
end
capturedVar_u_2.GetSlotMapChangedSignal = GetSlotMapChangedSignal

local function GetSlotMap() --[[ Line: 417 ]]
	--[[
	Upvalues:
		[1] = entry
	--]]
	return entry
end
capturedVar_u_2.GetSlotMap = GetSlotMap

local function GetAbilitiesInOverflow() --[[ Line: 421 ]]
	--[[
	Upvalues:
		[1] = entryTable
	--]]
	return entryTable
end
capturedVar_u_2.GetAbilitiesInOverflow = GetAbilitiesInOverflow

local function GetActionInSlot(self_3) --[[ Line: 425 ]]
	--[[
	Upvalues:
		[1] = entryState
	--]]
	return entryState[self_3]
end
capturedVar_u_2.GetActionInSlot = GetActionInSlot

local function GetOverflowAction(self_4) --[[ Line: 429 ]]
	--[[
	Upvalues:
		[1] = entry_2
	--]]
	return entry_2[self_4]
end
capturedVar_u_2.GetOverflowAction = GetOverflowAction

return capturedVar_u_2
