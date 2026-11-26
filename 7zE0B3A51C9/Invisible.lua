-- [[ game.StarterPlayer.StarterPlayerScripts.Client.Invisible ]]
-- Decompiled with x2125.xyz
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local CollectionService = game:GetService("CollectionService")
local flag = RunService:IsStudio()
local state_table = {
	["Character"] = true,
	["HasTag"] = true,
	["GetPlayerFromCharacter"] = true,
	["hides"] = true
}
local localPlayer = Players.LocalPlayer
local isPlayerTable = {}
local collection = {}
local entry = {}
local amount = 0
local amount_2 = 0

local function fadeOwnBody(self: number, param: number?) --[[ Line: 88 ]]
	--[[
	Upvalues:
		[1] = amount
		[2] = amount_2
	--]]
	amount = math.clamp(self, 0, 1)
	amount_2 = math.clamp(param or self, 0, 1)
end
isPlayerTable.fadeOwnBody = fadeOwnBody

local function isPlayer(self_2: userdata?) --[[ Line: 94 ]]
	--[[
	Upvalues:
		[1] = localPlayer
	--]]
	local flag_2

	if self_2 == nil or self_2 == localPlayer then
		flag_2 = false
	else
		flag_2 = self_2:GetAttribute("Invisible") == true
	end

	return flag_2
end
isPlayerTable.isPlayer = isPlayer

local function hides(self_3: userdata?) --[[ Line: 99 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = CollectionService
		[3] = Players
		[4] = isPlayerTable
		[5] = flag
	--]]
	if self_3 == nil or self_3 == localPlayer.Character then
		return false
	end

	if CollectionService:HasTag(self_3, "InvisibleBody") then
		return true
	end

	local flag_3 = Players:GetPlayerFromCharacter(self_3)

	if flag_3 then
		return isPlayerTable.isPlayer(flag_3)
	end

	flag_3 = flag

	if flag_3 then
		local v_1 = self_3:GetAttribute("Invisible") == true
	end

	return flag_3
end
isPlayerTable.hides = hides

local function modifierOn(LocalTransparencyModifier: userdata) --[[ Line: 113 ]]
	--[[
	Upvalues:
		[1] = entry
	--]]
	local LocalTransparencyModifier_2 = entry[LocalTransparencyModifier.ClassName]

	if LocalTransparencyModifier_2 == nil then
		LocalTransparencyModifier_2 = pcall(function() --[[ Line: 116 ]]
			--[[
			Upvalues:
				[1] = LocalTransparencyModifier
			--]]
			return LocalTransparencyModifier.LocalTransparencyModifier
		end)
		entry[LocalTransparencyModifier.ClassName] = LocalTransparencyModifier_2
	end

	return LocalTransparencyModifier_2
end

local function groupOf(flag_4: userdata, Parent: userdata) --[[ Line: 129 ]]
	--[[
	Upvalues:
		[1] = state_table
	--]]
	while Parent and Parent ~= flag_4 do
		if state_table[Parent.Name] then
			return "Weapon"
		end

		if Parent.Name == "Outfit" and Parent.Parent == flag_4 then
			return "Dress"
		end

		Parent = Parent.Parent
	end

	return "Skin"
end

local function weaponPiece(param_2: userdata, param_3: userdata) --[[ Line: 144 ]]
	--[[
	Upvalues:
		[1] = groupOf
	--]]
	return groupOf(param_2, param_3) == "Weapon"
end

local function hidingOf(Fade, LocalTransparencyModifier_3: userdata) --[[ Line: 152 ]]
	--[[
	Upvalues:
		[1] = groupOf
		[2] = entry
	--]]
	local FadeTable = Fade.Fade

	if FadeTable then
		if not (LocalTransparencyModifier_3:IsA("BasePart") or (LocalTransparencyModifier_3:IsA("Decal") or LocalTransparencyModifier_3:IsA("Texture"))) then
			return nil, nil
		end

		local capturedVar_u_2 = groupOf(Fade.Root, LocalTransparencyModifier_3)
		return "LocalTransparencyModifier", function(param_4) --[[ Line: 157 ]]
			--[[
			Upvalues:
				[1] = FadeTable
				[2] = capturedVar_u_2
			--]]
			return math.max(param_4, FadeTable[capturedVar_u_2])
		end
	elseif LocalTransparencyModifier_3:IsA("Sound") or LocalTransparencyModifier_3:IsA("AudioDeviceInput") then
		return "Volume", function() --[[ Line: 164 ]]
			return 0
		end
	elseif LocalTransparencyModifier_3:IsA("Light") or (LocalTransparencyModifier_3:IsA("Highlight") or LocalTransparencyModifier_3:IsA("LayerCollector")) then
		return "Enabled", function() --[[ Line: 168 ]]
			return false
		end
	else
		local LocalTransparencyModifier_4 = entry[LocalTransparencyModifier_3.ClassName]

		if LocalTransparencyModifier_4 == nil then
			LocalTransparencyModifier_4 = pcall(function() --[[ Line: 116 ]]
				--[[
				Upvalues:
					[1] = LocalTransparencyModifier_3
				--]]
				return LocalTransparencyModifier_3.LocalTransparencyModifier
			end)
			entry[LocalTransparencyModifier_3.ClassName] = LocalTransparencyModifier_4
		end

		if LocalTransparencyModifier_4 then
			return "LocalTransparencyModifier", function() --[[ Line: 172 ]]
				return 1
			end
		else
			return nil, nil
		end
	end
end

local function putBack(ParentTable: userdata, Connection) --[[ Line: 179 ]]
	Connection.Connection:Disconnect()

	if ParentTable.Parent and ParentTable[Connection.Property] == Connection.Wrote then
		ParentTable[Connection.Property] = Connection.Own
	end
end

local function watch(Weapon, stateMap: userdata) --[[ Line: 191 ]]
	--[[
	Upvalues:
		[1] = groupOf
		[2] = hidingOf
	--]]
	if Weapon.Items[stateMap] then
		return
	elseif Weapon.Fade and not Weapon.Weapon and groupOf(Weapon.Root, stateMap) == "Weapon" then
		return
	else
		local flag_5, capturedVar_u_3 = hidingOf(Weapon, stateMap)

		if flag_5 ~= nil and capturedVar_u_3 ~= nil then
			local stateTableState = {
				["Invisible"] = nil,
				["GetAttribute"] = nil,
				["isPlayer"] = nil,
				["InvisibleBody"] = nil,
				["HasTag"] = nil,
				["Property"] = flag_5,
				["Own"] = stateMap[flag_5]
			}
			Weapon.Items[stateMap] = stateTableState

			local function apply(flag_6: boolean?) --[[ Line: 211 ]]
				--[[
				Upvalues:
					[1] = stateMap
					[2] = flag_5
					[3] = stateTableState
					[4] = capturedVar_u_3
				--]]
				local flag_7 = stateMap[flag_5]
				local Own

				if stateTableState.Wrote == nil then
					Own = false
				else
					Own = flag_7 == stateTableState.Wrote
				end

				if Own and not flag_6 then
					return
				else
					if not Own then
						stateTableState.Own = flag_7
					end

					Own = stateTableState.Own
					local Own_2 = capturedVar_u_3(Own)

					if type(Own) == "number" and type(Own_2) == "number" then
						local flag_8 = Own_2 - Own

						if math.abs(flag_8) < 1e-6 then
							Own_2 = Own
						end
					end

					if Own_2 == flag_7 then
						if Own_2 == Own then
							stateTableState.Wrote = nil
						end
					else
						stateMap[flag_5] = Own_2
						stateTableState.Wrote = stateMap[flag_5]
					end
				end
			end

			stateTableState.Apply = apply
			stateTableState.Connection = stateMap:GetPropertyChangedSignal(flag_5):Connect(apply)
			apply()

			if not Weapon.Fade and (stateMap:IsA("ParticleEmitter") or stateMap:IsA("Trail")) then
				stateMap:Clear()
			end
		end
	end
end

local function release(param_5: userdata) --[[ Line: 240 ]]
	--[[
	Upvalues:
		[1] = collection
	--]]
	local Connections = collection[param_5]

	if Connections ~= nil then
		collection[param_5] = nil

		for index, entry_2 in Connections.Connections do
			entry_2:Disconnect()
		end

		for ParentState, Connection_2 in Connections.Items do
			Connection_2.Connection:Disconnect()

			if not ParentState.Parent or ParentState[Connection_2.Property] ~= Connection_2.Wrote then
				continue
			end

			ParentState[Connection_2.Property] = Connection_2.Own
		end
	end
end

local function sameKind(Weapon_2, Weapon_3) --[[ Line: 257 ]]
	if Weapon_2.Fade == nil == (Weapon_3 == nil) then
		return Weapon_3 == nil and true or Weapon_2.Weapon == (Weapon_3.Weapon > 0)
	else
		return false
	end
end

local function conceal(DescendantRemoving: userdata, Weapon_4) --[[ Line: 264 ]]
	--[[
	Upvalues:
		[1] = collection
		[2] = release
		[3] = watch
	--]]
	local Items = collection[DescendantRemoving]

	if Items then
		local flag_9

		if Items.Fade == nil == (Weapon_4 == nil) then
			flag_9 = Weapon_4 == nil and true or v_2.Weapon == (Weapon_4.Weapon > 0)
		else
			flag_9 = false
		end

		if flag_9 then
			local Fade_2 = Items.Fade

			if Weapon_4 and (Fade_2 and (Fade_2.Skin ~= Weapon_4.Skin or (Fade_2.Dress ~= Weapon_4.Dress or Fade_2.Weapon ~= Weapon_4.Weapon))) then
				Fade_2.Skin = Weapon_4.Skin
				Fade_2.Dress = Weapon_4.Dress
				Fade_2.Weapon = Weapon_4.Weapon

				for index_2, Apply in Items.Items do
					Apply.Apply(true)
				end
			end

			return
		end
	end

	release(DescendantRemoving)
	local stateTableData = {
		["isPlayer"] = nil,
		nil,
		["math"] = nil,
		["Invisible"] = nil,
		["Character"] = nil,
		["Root"] = DescendantRemoving,
		["Fade"] = Weapon_4
	}
	local flag_10

	if Weapon_4 == nil then
		flag_10 = false
	else
		flag_10 = Weapon_4.Weapon > 0
	end

	stateTableData.Weapon = flag_10
	stateTableData.Items = {}
	stateTableData.Connections = {}
	local ConnectionsTable = stateTableData
	collection[DescendantRemoving] = ConnectionsTable
	watch(ConnectionsTable, DescendantRemoving)

	for index_3, entry_3 in DescendantRemoving:GetDescendants() do
		watch(ConnectionsTable, entry_3)
	end

	local function DescendantAddedCallback(param_6) --[[ Line: 286 ]]
		--[[
		Upvalues:
			[1] = watch
			[2] = ConnectionsTable
		--]]
		watch(ConnectionsTable, param_6)
	end

	table.insert(ConnectionsTable.Connections, DescendantRemoving.DescendantAdded:Connect(DescendantAddedCallback))

	local function DescendantRemovingCallback(ParentData) --[[ Line: 289 ]]
		--[[
		Upvalues:
			[1] = ConnectionsTable
		--]]
		local Connection_3 = ConnectionsTable.Items[ParentData]

		if Connection_3 then
			ConnectionsTable.Items[ParentData] = nil
			Connection_3.Connection:Disconnect()

			if ParentData.Parent and ParentData[Connection_3.Property] == Connection_3.Wrote then
				ParentData[Connection_3.Property] = Connection_3.Own
			end
		end
	end

	table.insert(ConnectionsTable.Connections, DescendantRemoving.DescendantRemoving:Connect(DescendantRemovingCallback))
end

local function update() --[[ Line: 299 ]]
	--[[
	Upvalues:
		[1] = Players
		[2] = isPlayerTable
		[3] = localPlayer
		[4] = amount
		[5] = amount_2
		[6] = CollectionService
		[7] = flag
		[8] = collection
		[9] = release
		[10] = conceal
	--]]
	local collectionTable = {}

	for index_4, Character in Players:GetPlayers() do
		if not isPlayerTable.isPlayer(Character) then
			continue
		end

		if Character.Character then
			collectionTable[Character.Character] = false
		end

		for index_5, entry_4 in Character:GetChildren() do
			if not entry_4:IsA("AudioDeviceInput") then
				continue
			end

			collectionTable[entry_4] = false
		end
	end

	local character = localPlayer.Character
	local stateTableTable

	if character then
		local v_4 = localPlayer:GetAttribute("Invisible") == true and 0.6 or 0
		local flag_11 = math.max(v_4, amount)

		if flag_11 > 0 then
			stateTableTable = {
				["LocalTransparencyModifier"] = nil,
				["ClassName"] = nil,
				["pcall"] = nil
			}
			stateTableTable.Skin = math.max(v_4, amount_2)
			stateTableTable.Dress = flag_11
			stateTableTable.Weapon = v_4
			collectionTable[character] = stateTableTable
		end
	end

	for index_6, entry_5 in CollectionService:GetTagged("InvisibleBody") do
		if collectionTable[entry_5] ~= nil or entry_5 == localPlayer.Character then
			continue
		end

		collectionTable[entry_5] = false
	end

	if flag then
		for index_7, entry_6 in CollectionService:GetTagged("Fighter") do
			if collectionTable[entry_6] ~= nil or not isPlayerTable.hides(entry_6) then
				continue
			end

			collectionTable[entry_6] = false
		end
	end

	for Parent_2 in collection do
		if collectionTable[Parent_2] ~= nil and Parent_2.Parent ~= nil then
			continue
		end

		release(Parent_2)
	end

	for index_8, collection_2 in collectionTable do
		if collection_2 == false then
			local collection_2 = nil
		end

		conceal(index_8, collection_2)
	end
end

local function start() --[[ Line: 348 ]]
	--[[
	Upvalues:
		[1] = RunService
		[2] = update
	--]]
	RunService:BindToRenderStep("InvisibleBodies", Enum.RenderPriority.Last.Value, update)
end
isPlayerTable.start = start

local function state() --[[ Line: 354 ]]
	--[[
	Upvalues:
		[1] = collection
	--]]
	local v_5 = {}

	for index_9, collection_3 in collection do
		for index_10 in collection_3.Items do
			local value = value + 1
		end

		local Fade_3 = collection_3.Fade
		local v_6 = index_9:GetFullName()
		local state_table_2 = {
			["clamp"] = nil,
			["Invisible"] = nil,
			["GetAttribute"] = nil,
			nil
		}
		local v_7

		if Fade_3 then
			v_7 = Fade_3.Dress
		else
			v_7 = false
		end

		state_table_2.Fade = v_7

		if Fade_3 then
			v_7 = Fade_3.Skin
		else
			v_7 = false
		end

		state_table_2.Skin = v_7

		if Fade_3 then
			v_7 = Fade_3.Weapon
		else
			v_7 = false
		end

		state_table_2.Weapon = v_7
		state_table_2.Items = 0
		v_5[v_6] = state_table_2
	end

	return v_5
end
isPlayerTable.state = state

return isPlayerTable
