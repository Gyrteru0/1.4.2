-- [[ game.StarterPlayer.StarterPlayerScripts.Client.TempleExit ]]
-- Decompiled with x2125.xyz
local Players = game:GetService("Players")
local CollectionService = game:GetService("CollectionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local ArenaLayout = require(ReplicatedStorage.Shared.ArenaLayout)
local TempleExit = require(ReplicatedStorage.Shared.TempleExit)
local Invisible = require(script.Parent.Invisible)
local suppressesTable = {}
local localPlayer = Players.LocalPlayer
local collection = {}
local collectionTable = {}

local function inArena(Character: userdata, param: boolean?) --[[ Line: 50 ]]
	--[[
	Upvalues:
		[1] = ArenaLayout
	--]]
	local v_1 = Character.Character
	local v_2

	if v_1 then
		v_2 = v_1:FindFirstChild("HumanoidRootPart")
	else
		v_2 = v_1
	end

	if v_1 then
		v_1 = v_1:FindFirstChildOfClass("Humanoid")
	end

	local flag = ((not param or v_1 ~= nil and v_1.Health > 0) and true or false) and (v_2 ~= nil and v_2:IsA("BasePart"))

	if flag then
		local v_3 = Character:GetAttribute("GhostSealed") == true and true or ArenaLayout.onBossGround(v_2.Position)
	end

	return flag
end

local function beaten(param_2: userdata) --[[ Line: 60 ]]
	return param_2:GetAttribute("GhostBeaten") == true
end

local function fightUp() --[[ Line: 65 ]]
	--[[
	Upvalues:
		[1] = ReplicatedStorage
	--]]
	return ReplicatedStorage:GetAttribute("GhostFight") == "On"
end

local function waiting(param_3: userdata) --[[ Line: 71 ]]
	local GhostWaitUntil = param_3:GetAttribute("GhostWaitUntil")

	if type(GhostWaitUntil) == "number" and workspace:GetServerTimeNow() < GhostWaitUntil then
		GhostWaitUntil = param_3:GetAttribute("GhostSealed") ~= true
	else
		GhostWaitUntil = false
	end

	return GhostWaitUntil
end

local function exiting(Character_2: userdata) --[[ Line: 77 ]]
	--[[
	Upvalues:
		[1] = TempleExit
	--]]
	local v_4 = Character_2.Character
	local v_5

	if v_4 then
		v_5 = v_4:FindFirstChild("HumanoidRootPart")
	else
		v_5 = v_4
	end

	if v_4 then
		v_4 = v_4:FindFirstChildOfClass("Humanoid")
	end

	local flag_2 = (v_4 == nil or v_4.Health <= 0 or (v_5 == nil or not v_5:IsA("BasePart"))) and true or false or (Character_2:GetAttribute("GhostBeaten") ~= true or TempleExit.inside(v_5.Position))

	if not flag_2 then
		v_4 = Character_2:GetAttribute("GhostWaitUntil")

		if type(v_4) == "number" and workspace:GetServerTimeNow() < v_4 then
			flag_2 = Character_2:GetAttribute("GhostSealed") ~= true
		else
			flag_2 = false
		end

		if not flag_2 then
			if Character_2:GetAttribute("GhostExiting") == true and Character_2:GetAttribute("GhostSealed") ~= true then
				flag_2 = TempleExit.within(v_5.Position)
			else
				flag_2 = false
			end
		end
	end

	return flag_2
end

local function active() --[[ Line: 86 ]]
	--[[
	Upvalues:
		[1] = exiting
		[2] = localPlayer
	--]]
	return exiting(localPlayer)
end
suppressesTable.active = active

local function templeHides(flag_3: userdata) --[[ Line: 90 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = ReplicatedStorage
		[3] = Players
		[4] = suppressesTable
		[5] = TempleExit
		[6] = ArenaLayout
		[7] = exiting
		[8] = inArena
	--]]
	if flag_3 == localPlayer.Character or ReplicatedStorage:GetAttribute("GhostFight") ~= "On" then
		return false
	end

	local flag_4 = Players:GetPlayerFromCharacter(flag_3)

	if flag_4 ~= nil then
		if suppressesTable.active() then
			local HumanoidRootPart = not exiting(flag_4)

			if HumanoidRootPart then
				return inArena(flag_4)
			end
		else
			local HumanoidRootPart = inArena(localPlayer, true)

			if HumanoidRootPart then
				HumanoidRootPart = exiting(flag_4)
			end
		end

		return HumanoidRootPart
	end

	local HumanoidRootPart = flag_3:FindFirstChild("HumanoidRootPart")
	local flag_5 = suppressesTable.active() and (HumanoidRootPart ~= nil and (HumanoidRootPart:IsA("BasePart") and not TempleExit.inside(HumanoidRootPart.Position)))

	if flag_5 then
		local v_6 = ArenaLayout.onBossGround(HumanoidRootPart.Position)
	end

	return flag_5
end

local function hides(self: userdata) --[[ Line: 104 ]]
	--[[
	Upvalues:
		[1] = Invisible
		[2] = templeHides
	--]]
	return Invisible.hides(self) or templeHides(self)
end
suppressesTable.hides = hides

local function suppresses(self_2: vector?, flag_6: userdata?) --[[ Line: 108 ]]
	--[[
	Upvalues:
		[1] = Invisible
		[2] = Players
		[3] = suppressesTable
		[4] = ReplicatedStorage
		[5] = TempleExit
		[6] = ArenaLayout
	--]]
	if flag_6 and Invisible.hides(flag_6) then
		return true
	end

	if flag_6 and Players:GetPlayerFromCharacter(flag_6) then
		return suppressesTable.hides(flag_6)
	end

	local flag_7 = suppressesTable.active() and (ReplicatedStorage:GetAttribute("GhostFight") == "On" and (self_2 ~= nil and not TempleExit.inside(self_2)))

	if flag_7 then
		flag_7 = ArenaLayout.onBossGround(self_2)
	end

	return flag_7
end
suppressesTable.suppresses = suppresses

local function effectHidden(entityState) --[[ Line: 118 ]]
	--[[
	Upvalues:
		[1] = suppressesTable
	--]]
	for index, entry in {
		"Model",
		"Attacker",
		"Victim",
		"A",
		"B",
		"Body"
	} do
		local flag_8 = entityState[entry]

		if typeof(flag_8) ~= "Instance" or not flag_8:IsA("Model") then
			continue
		end

		if suppressesTable.hides(flag_8) then
			return true
		end

		local flag_9 = flag_9 or flag_8
	end

	local position = entityState.Position

	if typeof(position) == "Vector3" then
		position = entityState.Position
	else
		position = nil
	end

	return suppressesTable.suppresses(position, nil)
end
suppressesTable.effectHidden = effectHidden

local function property(flag_10: userdata) --[[ Line: 132 ]]
	if flag_10:IsA("BasePart") or flag_10:IsA("Decal") then
		return "Transparency", 1
	elseif flag_10:IsA("AudioDeviceInput") then
		return "Volume", 0
	elseif flag_10:IsA("ParticleEmitter") then
		return "Transparency", NumberSequence.new(1)
	elseif flag_10:IsA("Beam") or (flag_10:IsA("Trail") or (flag_10:IsA("Light") or (flag_10:IsA("Fire") or (flag_10:IsA("Sparkles") or (flag_10:IsA("BillboardGui") or (flag_10:IsA("SurfaceGui") or flag_10:IsA("Highlight"))))))) then
		return "Enabled", false
	elseif flag_10:IsA("Sound") then
		return "Volume", 0
	else
		return nil, nil
	end
end

local function release(param_4: userdata) --[[ Line: 148 ]]
	--[[
	Upvalues:
		[1] = collection
	--]]
	local Connections = collection[param_4]

	if Connections ~= nil then
		collection[param_4] = nil

		for index_2, entry_2 in Connections.Connections do
			entry_2:Disconnect()
		end

		for Parent, Connection in Connections.Items do
			Connection.Connection:Disconnect()

			if not Parent.Parent then
				continue
			end

			Parent[Connection.Property] = Connection.Value
		end
	end
end

local function conceal(DescendantRemoving: userdata) --[[ Line: 166 ]]
	--[[
	Upvalues:
		[1] = collection
		[2] = property
	--]]
	if not collection[DescendantRemoving] then
		local config = {
			nil,
			["Character"] = nil,
			["Items"] = {},
			["Connections"] = {}
		}
		collection[DescendantRemoving] = config

		local function add(stateMap: userdata) --[[ Line: 172 ]]
			--[[
			Upvalues:
				[1] = property
				[2] = config
			--]]
			local flag_11, capturedVar_u_7 = property(stateMap)

			if flag_11 == nil or config.Items[stateMap] then
				return
			else
				local state_table = {
					["Character"] = nil,
					["HumanoidRootPart"] = nil,
					["Property"] = flag_11,
					["Value"] = stateMap[flag_11]
				}
				config.Items[stateMap] = state_table
				state_table.Connection = stateMap:GetPropertyChangedSignal(flag_11):Connect(function() --[[ Line: 180 ]]
					--[[
					Upvalues:
						[1] = stateMap
						[2] = flag_11
						[3] = capturedVar_u_7
						[4] = state_table
					--]]
					local flag_12 = stateMap[flag_11] == capturedVar_u_7

					if typeof(capturedVar_u_7) == "NumberSequence" then
						flag_12 = true

						for index_3, Envelope in v_7.Keypoints do
							if Envelope.Value == 1 and Envelope.Envelope == 0 then
								continue
							end

							flag_12 = false
							break
						end
					end

					if not flag_12 then
						state_table.Value = v_7
						stateMap[flag_11] = capturedVar_u_7
					end
				end)
				stateMap[flag_11] = capturedVar_u_7

				if stateMap:IsA("ParticleEmitter") then
					stateMap:Clear()
				elseif stateMap:IsA("Trail") then
					stateMap:Clear()
				end
			end
		end

		add(DescendantRemoving)

		for index_4, entry_3 in DescendantRemoving:GetDescendants() do
			add(entry_3)
		end

		table.insert(config.Connections, DescendantRemoving.DescendantAdded:Connect(add))
		table.insert(config.Connections, DescendantRemoving.DescendantRemoving:Connect(function(descendant: userdata) --[[ Line: 209 ]]
			--[[
			Upvalues:
				[1] = config
			--]]
			local Connection_2 = config.Items[descendant]

			if Connection_2 then
				config.Items[descendant] = nil
				Connection_2.Connection:Disconnect()
				descendant[Connection_2.Property] = Connection_2.Value
			end
		end))
	end
end

local function track(self_3: userdata, flag_13: userdata?, flag_14: vector?) --[[ Line: 221 ]]
	--[[
	Upvalues:
		[1] = collectionTable
		[2] = suppressesTable
		[3] = collection
		[4] = conceal
	--]]
	collectionTable[self_3] = {
		nil,
		["Character"] = nil,
		["Model"] = flag_13,
		["Position"] = flag_14
	}

	if suppressesTable.suppresses(flag_14, flag_13) then
		local Parent_2 = self_3.Parent

		while Parent_2 do
			if collection[Parent_2] then
				return
			end

			Parent_2 = Parent_2.Parent
		end

		conceal(self_3)
	end
end
suppressesTable.track = track

local function update() --[[ Line: 235 ]]
	--[[
	Upvalues:
		[1] = Players
		[2] = templeHides
		[3] = suppressesTable
		[4] = ReplicatedStorage
		[5] = CollectionService
		[6] = ArenaLayout
		[7] = collectionTable
		[8] = collection
		[9] = release
		[10] = conceal
	--]]
	local collectionState = {}
	local v_8

	for index_5, Character_3 in Players:GetPlayers() do
		v_8 = Character_3.Character

		if not (v_8 and templeHides(v_8)) then
			continue
		end

		collectionState[v_8] = true

		for index_6, entry_4 in Character_3:GetChildren() do
			if not entry_4:IsA("AudioDeviceInput") then
				continue
			end

			collectionState[entry_4] = true
		end
	end

	if suppressesTable.active() and ReplicatedStorage:GetAttribute("GhostFight") == "On" then
		for index_7, entry_5 in CollectionService:GetTagged("Fighter") do
			if not (entry_5:IsA("Model") and templeHides(entry_5)) then
				continue
			end

			collectionState[entry_5] = true
		end

		v_8 = workspace:FindFirstChild("GhostDrawn")

		if v_8 then
			collectionState[v_8] = true
		end

		v_8 = workspace:FindFirstChild("TempleGhost")

		if v_8 then
			collectionState[v_8] = true
		end

		v_8 = workspace:FindFirstChild("KatanaFX")

		for index_8, position_2 in not v_8 and {} or v_8:GetChildren() do
			if not (position_2:IsA("BasePart") and ArenaLayout.onBossGround(position_2.Position)) then
				continue
			end

			collectionState[position_2] = true
		end
	end

	for Parent_3, collection_2 in collectionTable do
		if Parent_3.Parent == nil then
			collectionTable[Parent_3] = nil
		elseif suppressesTable.suppresses(collection_2.Position, collection_2.Model) then
			collectionState[Parent_3] = true
		end
	end

	for Parent_4 in collectionState do
		v_8 = Parent_4.Parent

		while v_8 do
			if collectionState[v_8] then
				collectionState[Parent_4] = nil
				break
			end

			v_8 = v_8.Parent
		end
	end

	for index_9 in collection do
		if collectionState[index_9] then
			continue
		end

		release(index_9)
	end

	for index_10 in collectionState do
		conceal(index_10)
	end
end

local function start() --[[ Line: 298 ]]
	--[[
	Upvalues:
		[1] = RunService
		[2] = update
		[3] = localPlayer
		[4] = collection
		[5] = release
	--]]
	RunService:BindToRenderStep("TempleExitVisibility", Enum.RenderPriority.Last.Value, update)
	localPlayer:GetAttributeChangedSignal("GhostExiting"):Connect(update)
	localPlayer.CharacterRemoving:Connect(function() --[[ Line: 302 ]]
		--[[
		Upvalues:
			[1] = collection
			[2] = release
		--]]
		for index_11 in collection do
			release(index_11)
		end
	end)
end
suppressesTable.start = start

return suppressesTable
