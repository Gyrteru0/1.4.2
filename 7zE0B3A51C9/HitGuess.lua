-- [[ game.StarterPlayer.StarterPlayerScripts.Client.HitGuess ]]
-- Decompiled with x2125.xyz
local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Body = require(Shared.Body)
local DojoLayout = require(Shared.DojoLayout)
local Fighting = require(Shared.Fighting)
local Geometry = require(Shared.Geometry)
local Pose = require(Shared.Pose)
local Shamisen = require(Shared.Shamisen)
local SwordConfig = require(Shared.SwordConfig)
local Weapons = require(Shared.Weapons)
local RemotePoses = require(script.Parent.RemotePoses)
local BodyMotion = require(script.Parent.BodyMotion)
local Blade = SwordConfig.Blade
local Cuts = SwordConfig.Cuts
local Effects = SwordConfig.Effects
local v_1 = Blade.HitSamples / 2
local capturedVar_u_2 = math.ceil(v_1)
local capturedVar_u_3 = Blade.HitSamples + #Blade.HandlePoints

local function alwaysSpeed(param: number) --[[ Line: 129 ]]
	--[[
	Upvalues:
		[1] = Cuts
	--]]
	return math.max(param, Cuts.LethalSpeed, Cuts.SeverSpeed)
end

local flag = 1 / SwordConfig.Net.SendRate
local collection = { "SpawnProtectedUntil", "DuelGuardUntil" }
local collectionTable = { "DuelHoldUntil", "DuelGuardUntil" }
local localPlayer = Players.LocalPlayer
local capturedVar_u_4 = {}
local flag_2 = true
local flag_3 = nil
local entry_5 = {}
local entry = {}
local collectionState = {}
local param_2 = nil
local capturedVar_u_5 = nil
local BladeBase = nil
local WipeRaise = nil
local collectionData = setmetatable({}, {
	["Sever"] = "k"
})
local entryTable = setmetatable({}, {
	["Sever"] = "k"
})
local entryState = setmetatable({}, {
	["Sever"] = "k"
})
local flag_4 = (-1 / 0)
local amount = 0
local HitStopKill = 0
local flag_5 = nil
local collection_2 = {}
local collection_3 = {}
local collection_4 = {}
local collection_5 = {}
local state_table = {
	["HitStopCut"] = 0,
	["addFeel"] = 0,
	["markWait"] = 0,
	["Model"] = 0
}
local param_3 = nil
local amount_2 = 0
local entryData = setmetatable({}, {
	["Sever"] = "k"
})
local stateTableState = {
	["Kind"] = 0,
	["Stab"] = 0,
	["HitSamples"] = 0,
	["Position"] = 0,
	["Direction"] = 0,
	["At"] = 0,
	["Spray"] = 0,
	["Felt"] = 0,
	["Claimed"] = 0
}
local AllTable = setmetatable({}, {
	["Sever"] = "k"
})

local function why(param_4, param_5: string) --[[ Line: 238 ]]
	--[[
	Upvalues:
		[1] = param_3
		[2] = AllTable
	--]]
	if param_3 ~= nil then
		local flag_6 = AllTable[param_4]

		if flag_6 == nil then
			local v_6 = {}
			AllTable[param_4] = v_6
		end

		flag_6[param_5] = os.clock()
	end
end

local amount_3 = 0
local localPlayer_2 = 0
local Confirmed = 0

local function bladePoints(value: vector, value_2: vector, flag_7: boolean?) --[[ Line: 253 ]]
	--[[
	Upvalues:
		[1] = Blade
		[2] = SwordConfig
	--]]
	local v_7 = table.create(Blade.HitSamples + #Blade.HandlePoints)

	for index = 1, Blade.HitSamples do
		v_7[index] = value:Lerp(value_2, 0.05 + (index - 1) * 0.95 / (Blade.HitSamples - 1))
	end

	local Unit = (value - value_2).Unit
	local v_8

	for index_2, entry_2 in Blade.HandlePoints do
		v_8 = value + Unit * entry_2
		table.insert(v_7, v_8)
	end

	if flag_7 then
		for index_3, entry_3 in SwordConfig.Iai.BackPoints do
			v_8 = value + Unit * entry_3
			table.insert(v_7, v_8)
		end
	end

	return v_7
end

local function widthAlong(X: vector, X_2: vector) --[[ Line: 271 ]]
	local value_3 = math.abs(X.X) * X_2.X
	local value_4 = value_3 + math.abs(X.Y) * X_2.Y
	return (value_4 + math.abs(X.Z) * X_2.Z) * 2
end

local function depthAlong(value_5: vector, value_6: vector, value_7: number) --[[ Line: 277 ]]
	return (value_5:Dot(value_6) + value_7 / 2) / value_7
end

local function passedThrough(entityState: vector, value_8: vector, entityStateTable: vector) --[[ Line: 284 ]]
	--[[
	Upvalues:
		[1] = Geometry
	--]]
	local positionTable = value_8 - entityState
	local Magnitude = positionTable.Magnitude

	if Magnitude < 1e-6 or Geometry.insideLocal(value_8, entityStateTable) then
		return false
	end

	local amount_4 = (1 / 0)
	local amount_5 = (1 / 0)
	local flag_8

	for index_4, entry_4 in { "X", "Y", "Z" } do
		local value_9 = entityState[entry_4]
		local value_10 = positionTable[entry_4]
		local value_11 = entityStateTable[entry_4]

		if math.abs(value_10) < 1e-6 then
			if value_11 < math.abs(value_9) then
				return false
			end
		else
			flag_8 = (-value_11 - value_9) / value_10
			local flag_9 = (value_11 - value_9) / value_10

			if flag_9 >= flag_8 then
				flag_9, flag_8 = flag_8, flag_9 -- parallel
			end

			local value_12 = math.max(value_12, flag_9)
			amount_5 = math.min(amount_5, flag_8)
			flag_8 = 2 * value_11 * Magnitude / math.abs(value_10)
			amount_4 = math.min(amount_4, flag_8)
		end
	end

	if (-1 / 0) <= amount_5 and (amount_5 >= 0 and amount_5 <= 1) then
		flag_8 = (amount_5 - value_12) * Magnitude >= 0.5 * amount_4
	else
		flag_8 = false
	end

	return flag_8
end

local function cutDepth(value_13: vector, value_14: vector, value_15: vector, value_16: number, flag_10: vector) --[[ Line: 311 ]]
	--[[
	Upvalues:
		[1] = passedThrough
	--]]
	if passedThrough(value_13, value_14, flag_10) and (value_14 - value_13):Dot(value_15) > 0 then
		return 1
	end

	local v_9 = (value_14:Dot(value_15) + value_16 / 2) / value_16
	return math.min(v_9, 0.99)
end

local function classify(param_6: string, param_7: number, param_8: number, flag_11: boolean, param_9: number?) --[[ Line: 320 ]]
	--[[
	Upvalues:
		[1] = Cuts
	--]]
	local v_10 = param_6 == "Torso" and true or param_6 == "Head"

	if flag_11 then
		return param_6 == "Head" and Cuts.StabHeadLethalSpeed <= param_7 and "Kill" or (param_6 == "Torso" and Cuts.StabLethalSpeed <= param_7 and "Kill" or (Cuts.StabWoundSpeed <= param_7 and "Wound" or nil))
	end

	local v_11 = param_9 == nil and true or Cuts.SeverDepth <= param_9
	return v_10 and (Cuts.LethalSpeed <= param_7 and Cuts.LethalEdge <= param_8) and (v_11 and "Kill" or "Wound") or (not v_10 and (Cuts.SeverSpeed <= param_7 and Cuts.SeverEdge <= param_8) and (v_11 and "Sever" or "Wound") or (Cuts.WoundSpeed <= param_7 and Cuts.WoundEdge <= param_8 and "Wound" or nil))
end

local function feelOf(flag_12: string?) --[[ Line: 345 ]]
	--[[
	Upvalues:
		[1] = Effects
	--]]
	if flag_12 == "Kill" then
		return Effects.HitStopKill, Effects.ShakeOnCut * 1.6
	elseif flag_12 == "Sever" then
		return Effects.HitStopCut, Effects.ShakeOnCut
	elseif flag_12 == "Wound" then
		return Effects.HitStopCut * 0.6, Effects.ShakeOnCut * 0.5
	else
		return 0, 0
	end
end

local function addFeel(flag_13: string?) --[[ Line: 356 ]]
	--[[
	Upvalues:
		[1] = Effects
		[2] = amount
		[3] = HitStopKill
		[4] = flag_5
	--]]
	local v_12, ShakeOnCut

	if flag_13 == "Kill" then
		v_12 = Effects.HitStopKill
		ShakeOnCut = Effects.ShakeOnCut * 1.6
	elseif flag_13 == "Sever" then
		v_12 = Effects.HitStopCut
		ShakeOnCut = Effects.ShakeOnCut
	elseif flag_13 == "Wound" then
		v_12 = Effects.HitStopCut * 0.6
		ShakeOnCut = Effects.ShakeOnCut * 0.5
	else
		ShakeOnCut = 0
		v_12 = 0
	end

	if ShakeOnCut > 0 then
		local v_13 = math.max(amount, v_12)
		v_12 = math.max(HitStopKill, ShakeOnCut)
		amount = v_13
		HitStopKill = v_12
		flag_5 = flag_5 or os.clock()
	end
end

local function markWait(param_10: userdata, param_11: string, param_12: number) --[[ Line: 365 ]]
	--[[
	Upvalues:
		[1] = entryTable
	--]]
	local flag_14 = entryTable[param_10]

	if flag_14 == nil then
		local v_14 = {}
		entryTable[param_10] = v_14
	end

	flag_14[param_11] = param_12
end

local function guessed(Direction, param_13: string) --[[ Line: 375 ]]
	--[[
	Upvalues:
		[1] = collection_2
		[2] = collection_3
		[3] = state_table
		[4] = collection_4
	--]]
	local config = {
		nil,
		["LethalSpeed"] = nil,
		["SeverSpeed"] = nil,
		["math"] = nil,
		["max"] = nil,
		["alwaysSpeed"] = nil,
		["os"] = nil,
		["clock"] = nil,
		["why"] = nil,
		["table"] = nil,
		["create"] = nil,
		["HitSamples"] = nil,
		["HandlePoints"] = nil,
		["Model"] = Direction.Model,
		["Limb"] = Direction.Limb,
		["Kind"] = param_13,
		["Stab"] = Direction.Stab,
		["Position"] = Direction.Point,
		["Direction"] = Direction.Direction,
		["At"] = os.clock(),
		["Spray"] = param_13 == "Wound" and 9 or 0,
		["Felt"] = param_13 == "Wound",
		["Claimed"] = {},
		["Speed"] = Direction.Speed,
		["Edge"] = Direction.Edge,
		["Point"] = Direction.Index
	}
	table.insert(collection_2, config)
	table.insert(collection_3, config)

	if #collection_3 > 20 then
		table.remove(collection_3, 1)
	end

	state_table.Guessed = state_table.Guessed + 1

	for index_5, collection_6 in collection_4 do
		task.spawn(collection_6, config)
	end

	return config
end

local function settle(param_14: userdata, param_15: string, Depth) --[[ Line: 404 ]]
	--[[
	Upvalues:
		[1] = collectionData
		[2] = flag_4
		[3] = Cuts
		[4] = Body
		[5] = param_3
		[6] = entryTable
		[7] = entryState
		[8] = Effects
		[9] = amount
		[10] = HitStopKill
		[11] = flag_5
	--]]
	local flag_15 = collectionData[param_14]

	if flag_15 then
		flag_15[param_15] = nil

		if next(flag_15) == nil then
			collectionData[param_14] = nil
		end
	end

	flag_15 = os.clock()
	flag_4 = flag_15
	local Speed = Depth.Speed
	local Edge = Depth.Edge
	local Depth_2 = Depth.Depth
	local flag_16 = param_15 == "Torso" and true or param_15 == "Head"
	local Depth_3 = Depth_2 == nil and true or Cuts.SeverDepth <= Depth_2

	if flag_16 and (Cuts.LethalSpeed <= Speed and Cuts.LethalEdge <= Edge) then
		local v_15 = Depth_3 and "Kill" or "Wound"
	elseif flag_16 or (Cuts.SeverSpeed > Speed or Cuts.SeverEdge > Edge) then
		local v_16 = Cuts.WoundSpeed <= Speed and Cuts.WoundEdge <= Edge and "Wound" or nil
	else
		local v_17 = Depth_3 and "Sever" or "Wound"
	end

	Depth_3 = Depth_2 == "Sever" and Body.readCuts(param_14)[param_15] ~= nil and "Wound" or Depth_2

	if param_3 and Depth.Probe then
		param_3("Settle", {
			["widthAlong"] = nil,
			["Dot"] = nil,
			["clock"] = nil,
			["Id"] = Depth.Probe,
			["Result"] = Depth_3 or (Depth.Speed >= Cuts.WoundSpeed and "Flat" or "None"),
			["Depth"] = Depth.Depth
		})
	end

	if Depth_3 or Depth.Speed >= Cuts.WoundSpeed then
		Depth_2 = entryTable[param_14]

		if Depth_2 == nil then
			local v_18 = {}
			entryTable[param_14] = v_18
		end

		Depth_2[param_15] = flag_15
	end

	if Depth_3 == "Kill" then
		entryState[param_14] = flag_15
	end

	if Depth_3 == "Kill" then
		local HitStopKill_2 = Effects.HitStopKill
		local v_19 = Effects.ShakeOnCut * 1.6
	elseif Depth_3 == "Sever" then
		local HitStopCut = Effects.HitStopCut
		local ShakeOnCut_2 = Effects.ShakeOnCut
	elseif Depth_3 == "Wound" then
		local v_20 = Effects.HitStopCut * 0.6
		local v_21 = Effects.ShakeOnCut * 0.5
	else
		local amount_6 = 0
		local amount_7 = 0
	end

	if Depth_2 > 0 then
		local v_22 = math.max(amount, flag_15)
		local v_23 = math.max(HitStopKill, Depth_2)
		amount = v_22
		HitStopKill = v_23
		flag_5 = flag_5 or os.clock()
	end
end

local function killed(param_16: userdata, value_17: number) --[[ Line: 431 ]]
	--[[
	Upvalues:
		[1] = entryState
	--]]
	local value_18 = entryState[param_16]
	local flag_17

	if value_18 == nil then
		flag_17 = false
	else
		flag_17 = value_17 - value_18 < 1
	end

	return flag_17
end

local function probeHit(VictimAt, param_17: string) --[[ Line: 437 ]]
	--[[
	Upvalues:
		[1] = param_3
		[2] = amount_2
	--]]
	local param_18 = param_3

	if param_18 == nil then
		return nil
	end

	amount_2 = amount_2 + 1
	param_18("Hit", {
		["SeverSpeed"] = nil,
		["math"] = nil,
		["max"] = nil,
		["alwaysSpeed"] = nil,
		["os"] = nil,
		["clock"] = nil,
		["why"] = nil,
		["table"] = nil,
		["create"] = nil,
		["HitSamples"] = nil,
		["HandlePoints"] = nil,
		["Id"] = amount_2,
		["Kind"] = param_17,
		["Victim"] = VictimAt.Model,
		["Limb"] = VictimAt.Limb,
		["Stab"] = VictimAt.Stab,
		["Speed"] = VictimAt.Speed,
		["Edge"] = VictimAt.Edge,
		["Point"] = VictimAt.Point,
		["VictimAt"] = VictimAt.VictimAt,
		["Tip"] = VictimAt.Tip,
		["MyAt"] = VictimAt.MyAt
	})
	return amount_2
end

local function settleStalled() --[[ Line: 459 ]]
	--[[
	Upvalues:
		[1] = collectionData
		[2] = flag
		[3] = Cuts
		[4] = settle
	--]]
	local value_19 = os.clock()

	for index_6, collection_7 in collectionData do
		for index_7, collection_8 in collection_7 do
			if flag > value_19 - collection_8.DeeperAt and value_19 - collection_8.Started <= Cuts.CutTime then
				continue
			end

			settle(index_6, index_7, collection_8)
		end
	end
end

local function feelWhenClear() --[[ Line: 470 ]]
	--[[
	Upvalues:
		[1] = flag_5
		[2] = collectionData
		[3] = flag_4
		[4] = amount
		[5] = HitStopKill
		[6] = collection_5
	--]]
	if flag_5 ~= nil then
		local amount_8 = os.clock()
		local HitStopKill_3

		if next(collectionData) == nil then
			HitStopKill_3 = amount_8 - flag_4 >= 0.05
		else
			HitStopKill_3 = false
		end

		if HitStopKill_3 or amount_8 - v_2 >= 0.3 then
			amount_8 = not HitStopKill_3 and 0 or amount
			HitStopKill_3 = HitStopKill
			amount = 0
			HitStopKill = 0
			flag_5 = nil

			for index_8, collection_9 in collection_5 do
				task.spawn(collection_9, amount_8, HitStopKill_3)
			end
		end
	end
end

local function expire() --[[ Line: 486 ]]
	--[[
	Upvalues:
		[1] = collection_2
		[2] = state_table
	--]]
	local value_20 = os.clock()

	for index_9 = #collection_2, 1, -1 do
		local Claimed = collection_2[index_9]

		if value_20 - Claimed.At <= 1.6 then
			continue
		end

		table.remove(collection_2, index_9)

		if next(Claimed.Claimed) == nil then
			state_table.Unconfirmed = state_table.Unconfirmed + 1
		end
	end
end

local function reset() --[[ Line: 499 ]]
	--[[
	Upvalues:
		[1] = entry_5
		[2] = entry
		[3] = collectionState
		[4] = param_2
		[5] = capturedVar_u_5
		[6] = BladeBase
		[7] = WipeRaise
		[8] = collectionData
		[9] = entryTable
		[10] = entryState
		[11] = flag_4
		[12] = amount
		[13] = HitStopKill
		[14] = flag_5
	--]]
	table.clear(entry_5)
	table.clear(entry)
	table.clear(collectionState)
	param_2 = nil
	capturedVar_u_5 = nil
	BladeBase = nil
	WipeRaise = nil
	table.clear(collectionData)
	table.clear(entryTable)
	table.clear(entryState)
	flag_4 = (-1 / 0)
	amount = 0
	HitStopKill = 0
	flag_5 = nil
end

local function hittable(flag_18, flag_19: userdata, flag_20: number) --[[ Line: 513 ]]
	--[[
	Upvalues:
		[1] = Fighting
		[2] = collection
		[3] = Players
	--]]
	if not Fighting.canHit(flag_18, Fighting.cached(flag_19)) then
		return false
	end

	for index_10, collection_10 in collection do
		local flag_21 = flag_19:GetAttribute(collection_10)

		if type(flag_21) ~= "number" or flag_20 >= flag_21 then
			continue
		end

		return false
	end

	local flag_21 = Players:GetPlayerFromCharacter(flag_19)

	if flag_21 then
		local v_24 = flag_21:GetAttribute("GodMode") == true
	end

	return not flag_21
end

local function leashNow() --[[ Line: 536 ]]
	--[[
	Upvalues:
		[1] = ReplicatedStorage
		[2] = SwordConfig
		[3] = localPlayer
		[4] = RemotePoses
	--]]
	local v_25 = ReplicatedStorage:GetAttribute("StudioDodgeLeash")

	if type(v_25) ~= "number" then
		v_25 = SwordConfig.Net.DodgeLeash
	end

	local DodgeLeashBots = SwordConfig.Net.DodgeLeashBots or ReplicatedStorage:GetAttribute("StudioDodgeLeashBots") == true
	local GetNetworkPing, value_39 = pcall(localPlayer.GetNetworkPing, localPlayer)
	return v_25, DodgeLeashBots, (RemotePoses.viewDelay() or 0.15) + ((not GetNetworkPing or (type(value_39) ~= "number" or value_39 ~= value_39)) and 0.1 or math.max(value_39, 0) / 2)
end

local function bladeOf(BladeBase_2, flag_22: number) --[[ Line: 546 ]]
	if flag_22 == 2 then
		local Second = BladeBase_2.Second

		if Second == nil then
			return false, Vector3.new(0, 0, 0), Vector3.new(0, 0, 0), Vector3.new(0, 0, 0), Vector3.new(0, 0, 0)
		else
			return Second.HasSword, Second.BladeBase, Second.BladeTip, Second.Edge, Second.Dir
		end
	else
		return BladeBase_2.HasSword, BladeBase_2.BladeBase, BladeBase_2.BladeTip, BladeBase_2.Edge, BladeBase_2.Dir
	end
end

local function onContact(self: (...any) -> ...any) --[[ Line: 559 ]]
	--[[
	Upvalues:
		[1] = collection_4
	--]]
	table.insert(collection_4, self)
end
capturedVar_u_4.onContact = onContact

local function onFeel(self_2: (...any) -> ...any) --[[ Line: 565 ]]
	--[[
	Upvalues:
		[1] = collection_5
	--]]
	table.insert(collection_5, self_2)
end
capturedVar_u_4.onFeel = onFeel

local function onProbe(self_3: ((...any) -> ...any)?) --[[ Line: 571 ]]
	--[[
	Upvalues:
		[1] = param_3
	--]]
	param_3 = self_3
end
capturedVar_u_4.onProbe = onProbe

local function whys(self_4: userdata) --[[ Line: 577 ]]
	--[[
	Upvalues:
		[1] = AllTable
	--]]
	return AllTable[self_4], AllTable.All
end
capturedVar_u_4.whys = whys

local function posed() --[[ Line: 583 ]]
	--[[
	Upvalues:
		[1] = param_2
		[2] = capturedVar_u_5
	--]]
	return param_2, capturedVar_u_5
end
capturedVar_u_4.posed = posed

local function near() --[[ Line: 588 ]]
	--[[
	Upvalues:
		[1] = collectionState
	--]]
	return collectionState
end
capturedVar_u_4.near = near

local function frame(self_5: userdata, delta: userdata, flag_23: boolean) --[[ Line: 595 ]]
	--[[
	Upvalues:
		[1] = flag_3
		[2] = reset
		[3] = entry
		[4] = entry_5
		[5] = collectionState
		[6] = leashNow
		[7] = CollectionService
		[8] = RemotePoses
		[9] = Body
		[10] = Weapons
		[11] = Shamisen
		[12] = BodyMotion
		[13] = stateTableState
		[14] = Players
	--]]
	if flag_3 ~= self_5 then
		flag_3 = self_5
		reset()
	end

	entry_5, entry = entry, entry_5 -- parallel
	table.clear(entry_5)
	table.clear(collectionState)

	if flag_23 then
		local v_27 = workspace:GetServerTimeNow()
		local v_28, v_29, v_30 = leashNow()

		for index_11, entry_6 in CollectionService:GetTagged("Fighter") do
			if entry_6 == self_5 or not entry_6:IsA("Model") then
				continue
			end

			local HumanoidRootPart = entry_6:FindFirstChild("HumanoidRootPart")
			local humanoid = entry_6:FindFirstChildOfClass("Humanoid")

			if HumanoidRootPart ~= nil and (humanoid ~= nil and (humanoid.Health > 0 and (HumanoidRootPart.Position - delta.Position).Magnitude <= 14)) then
				humanoid = RemotePoses.get(entry_6, v_27)

				if humanoid ~= nil then
					local ArmsLeft = Body.readCuts(entry_6)
					local entry_7 = Body.solve(humanoid, Body.holding(entry_6, ArmsLeft), Body.bladeLength(entry_6), Weapons.of(entry_6), entry_6:GetAttribute("DrawStyle"))

					if entry_6:GetAttribute(Shamisen.PLAYING) then
						entry_7 = Shamisen.kneeling(entry_7)
					end

					local collection_11 = Body.hitBoxes(CFrame.identity, entry_7, ArmsLeft)
					entry_7 = table.create(#collection_11)

					for index_12, collection_12 in collection_11 do
						entry_7[index_12] = collection_12.CFrame
					end

					if Body.motionOn() then
						ArmsLeft = BodyMotion.of(entry_6)
						local flag_24

						if ArmsLeft then
							flag_24 = RemotePoses.stride(entry_6, v_27)
						else
							flag_24 = nil
						end

						if ArmsLeft and flag_24 then
							local v_33 = stateTableState
							v_33.Dash = ArmsLeft.Dash
							v_33.Run = ArmsLeft.Run
							v_33.Body = ArmsLeft.Body
							v_33.Ahead = ArmsLeft.Ahead
							v_33.Across = ArmsLeft.Across
							v_33.Swing = ArmsLeft.Swing
							v_33.Phase = flag_24
							v_33.Arms = ArmsLeft.Arms
							v_33.ArmsLeft = ArmsLeft.ArmsLeft
						else
							local v_33 = ArmsLeft
						end

						entry_7 = Body.motionBoxes(entry_7, collection_11, v_33)
					end

					for index_13, collection_13 in collection_11 do
						collection_13.CFrame = entry_7[index_13]
						ArmsLeft = collection_13.CFrame.Position.Magnitude + collection_13.Half.Magnitude
						local v_33 = math.max(v_33, ArmsLeft)
						collection_13.CFrame = humanoid * collection_13.CFrame
					end

					if v_29 or Players:GetPlayerFromCharacter(entry_6) ~= nil then
						ArmsLeft = v_28 < HumanoidRootPart.AssemblyLinearVelocity.Magnitude * v_30
					else
						ArmsLeft = false
					end

					local stateTableData = {
						["why"] = nil,
						["Model"] = nil,
						["Limb"] = nil,
						["Kind"] = nil,
						["Stab"] = nil,
						["Position"] = nil,
						["Model"] = entry_6,
						["Root"] = HumanoidRootPart.CFrame,
						["Boxes"] = collection_11,
						["Relative"] = entry_7,
						["Radius"] = 0,
						["Leashed"] = ArmsLeft
					}
					entry_5[entry_6] = stateTableData
					table.insert(collectionState, stateTableData)
				end
			end
		end
	end
end
capturedVar_u_4.frame = frame

local function sweepBetween(param_19: userdata, Sheathed, WipeRaise_2, delta_2: userdata, delta_3: userdata, value_21: number, entityStateState, value_22: vector?) --[[ Line: 668 ]]
	--[[
	Upvalues:
		[1] = Pose
		[2] = param_3
		[3] = AllTable
		[4] = SwordConfig
		[5] = Body
		[6] = collectionState
		[7] = DojoLayout
		[8] = collectionTable
		[9] = Fighting
		[10] = entry
		[11] = hittable
		[12] = Weapons
		[13] = WipeRaise
		[14] = BladeBase
		[15] = bladePoints
		[16] = Cuts
		[17] = collectionData
		[18] = capturedVar_u_3
		[19] = Geometry
		[20] = passedThrough
		[21] = Blade
		[22] = capturedVar_u_2
		[23] = entryData
		[24] = probeHit
		[25] = entryTable
		[26] = entryState
		[27] = guessed
		[28] = Effects
		[29] = amount
		[30] = HitStopKill
		[31] = flag_5
		[32] = settle
	--]]
	local v_34 = param_19:GetAttribute("DrawStyle") == "Iai"

	if Sheathed.Sheathed and (not WipeRaise_2.Sheathed and WipeRaise_2.Cutting) then
		Sheathed = Pose.cutStart(WipeRaise_2)
	elseif Sheathed.Sheathed or (WipeRaise_2.Sheathed or Sheathed.Cutting ~= WipeRaise_2.Cutting) then
		if param_3 ~= nil then
			local v_37 = AllTable.All

			if v_37 == nil then
				local v_36 = {}
				AllTable.All = v_36
			end

			v_37["drawing or sheathing"] = os.clock()
		end
	end

	local v_37 = SwordConfig.Iai.FlickCuts and (v_34 and (WipeRaise_2.Wipe > 0 and (WipeRaise_2.OneHand and not WipeRaise_2.Dual)))

	if v_37 then
		v_37 = Body.hands(Body.readCuts(param_19)) == "Both"
	end

	if WipeRaise_2.Guard or WipeRaise_2.Wipe > 0 and not v_37 or WipeRaise_2.WipeRaise then
		if param_3 ~= nil then
			local All = AllTable.All

			if All == nil then
				local v_38 = {}
				AllTable.All = v_38
			end

			All["guard or wipe"] = os.clock()
		end
	end

	if #collectionState == 0 or ((delta_3.Position - delta_2.Position).Magnitude > 8 or DojoLayout.inDojo(delta_3.Position)) then
		return
	end

	v_37 = workspace:GetServerTimeNow()

	for index_14, collection_14 in collectionTable do
		local v_41 = param_19:GetAttribute(collection_14)

		if type(v_41) ~= "number" or v_37 >= v_41 then
			continue
		end

		if param_3 ~= nil then
			v_41 = AllTable.All

			if v_41 == nil then
				local v_40 = {}
				AllTable.All = v_40
			end

			v_41["1v1 hold"] = os.clock()
		end
	end

	local v_41 = Fighting.cached(param_19)

	if not Fighting.canFight(v_41) then
		if param_3 ~= nil then
			local v_44 = AllTable.All

			if v_44 == nil then
				local v_43 = {}
				AllTable.All = v_43
			end

			v_44["can\'t fight here"] = os.clock()
		end
	end

	local v_44 = Body.holding(param_19, Body.readCuts(param_19))

	if v_44 == "None" then
		return
	end

	local v_45 = 0
	local collection_15 = {}

	for index_15, collection_16 in collectionState do
		local v_52 = entry[collection_16.Model]

		if v_52 == nil or collection_16.Leashed and param_3 == nil or not hittable(v_41, collection_16.Model, v_37) then
			if param_3 and v_52 ~= nil then
				local v_55 = collection_16.Model

				if param_3 ~= nil then
					local v_54 = AllTable[v_55]

					if v_54 == nil then
						local v_49 = {}
						AllTable[v_55] = v_49
					end

					v_54["can\'t be hit (protected or the place\'s rules)"] = os.clock()
				end
			end
		else
			if (v_52.Root.Position - collection_16.Root.Position).Magnitude < 8 then
				local v_54 = v_52.Root
			else
				local v_54 = collection_16.Root
			end

			v_45 = math.max(v_45, (collection_16.Root.Position - v_54.Position).Magnitude)
			local stateTableTable = {
				["classify"] = nil,
				["HitStopKill"] = nil,
				["ShakeOnCut"] = nil,
				["Seen"] = collection_16,
				["From"] = v_54,
				["To"] = collection_16.Root
			}
			table.insert(collection_15, stateTableTable)
		end
	end

	if #collection_15 == 0 then
		return
	end

	local v_52 = v_45 + (delta_3.Position - delta_2.Position).Magnitude
	v_45 = Pose.turn(Sheathed, WipeRaise_2)
	v_41 = 0.035
	local v_53 = v_45 / v_41
	v_45 = math.ceil(v_53)
	v_53 = v_52 / 0.2
	v_52 = math.ceil(v_53)
	v_53 = math.max(v_45, v_52)
	v_52 = 1
	v_45 = 48
	v_41 = math.clamp(v_53, v_52, v_45)
	v_52 = value_21 / v_41
	v_45 = Body.bladeLength(param_19)
	v_53 = Weapons.of(param_19)
	local v_54 = param_19:GetAttribute("DrawStyle")
	local v_55 = v_34 and (Sheathed.Cutting and WipeRaise_2.Cutting)

	if v_55 then
		v_55 = WipeRaise_2.Arc > Sheathed.Arc
	end

	local v_56 = WipeRaise_2.Dual and 2 or 1
	local BladeBase_3

	if WipeRaise == Sheathed and BladeBase then
		BladeBase_3 = BladeBase
	else
		BladeBase_3 = Body.solve(Sheathed, v_44, v_45, v_53, v_54)
	end

	local entry_8 = {}
	local v_57, v_58, v_59

	for index_16 = 1, v_56 do
		if index_16 == 2 then
			v_57 = BladeBase_3.Second

			if v_57 == nil then
				local v_69 = false
				local v_68 = Vector3.new(0, 0, 0)
				v_58 = Vector3.new(0, 0, 0)
			else
				local v_69 = v_57.HasSword
				local v_68 = v_57.BladeBase
				v_58 = v_57.BladeTip
				v_59 = v_57.Edge
				v_59 = v_57.Dir
			end
		else
			local v_69 = BladeBase_3.HasSword
			local v_68 = BladeBase_3.BladeBase
			v_58 = BladeBase_3.BladeTip
			v_59 = BladeBase_3.Edge
			v_59 = BladeBase_3.Dir
		end

		if not v_69 then
			continue
		end

		local v_69 = delta_2 * v_68
		local v_68 = delta_2 * v_58
		entry_8[index_16] = {
			["next"] = nil,
			["Depth"] = nil,
			["readCuts"] = nil,
			["Base"] = v_69,
			["Tip"] = v_68,
			["Points"] = bladePoints(v_69, v_68, v_34)
		}
	end

	local v_68 = os.clock()
	local v_69 = {}

	for index_17 = 1, v_41 do
		v_58 = index_17 / v_41
		v_59 = (index_17 - 1) / v_41
		v_57 = delta_2:Lerp(delta_3, v_58)
		local v_70

		if index_17 == v_41 then
			v_70 = WipeRaise_2
		else
			v_70 = Pose.lerp(Sheathed, WipeRaise_2, v_58)
		end

		BladeBase_3 = Body.solve(v_70, v_44, v_45, v_53, v_54)

		for index_18 = 1, v_56 do
			v_70 = entry_8[index_18]
			local v_71, v_72, v_73, v_74, v_75

			if index_18 == 2 then
				local v_76 = BladeBase_3.Second

				if v_76 == nil then
					v_71 = false
					v_72 = Vector3.new(0, 0, 0)
					v_73 = Vector3.new(0, 0, 0)
					v_74 = Vector3.new(0, 0, 0)
					v_75 = Vector3.new(0, 0, 0)
				else
					v_71 = v_76.HasSword
					v_72 = v_76.BladeBase
					v_73 = v_76.BladeTip
					v_74 = v_76.Edge
					v_75 = v_76.Dir
				end
			else
				v_71 = BladeBase_3.HasSword
				v_72 = BladeBase_3.BladeBase
				v_73 = BladeBase_3.BladeTip
				v_74 = BladeBase_3.Edge
				v_75 = BladeBase_3.Dir
			end

			if v_70 == nil or not v_71 then
				continue
			end

			v_71 = v_70.Points
			local v_77 = v_57 * v_72
			v_72 = v_57 * v_73
			v_73 = bladePoints(v_77, v_72, v_34)
			local v_78, v_79

			if entityStateState then
				v_78 = entityStateState[index_18]

				if Sheathed.Cutting and WipeRaise_2.Arc > Sheathed.Arc then
					v_79 = true
				elseif v_78 == nil or v_78.Magnitude < Cuts.StaggeredSpeed then
					v_79 = false
				else
					v_79 = (v_72 - v_70.Tip):Dot(v_78) > 0
				end

				if v_79 then
				else
					if param_3 ~= nil then
						v_79 = AllTable.All

						if v_79 == nil then
							local v_80 = {}
							AllTable.All = v_80
						end

						v_79.staggered = os.clock()
					end

					entry_8[index_18] = {
						["next"] = nil,
						["Depth"] = nil,
						["readCuts"] = nil,
						["Base"] = v_77,
						["Tip"] = v_72,
						["Points"] = v_73
					}
				end
			else
				v_79 = v_73[1]
				v_78 = v_73[1]

				for index_19, BladeTip in v_73 do
					v_79 = v_79:Min(BladeTip):Min(v_71[index_19])
					v_78 = v_78:Max(BladeTip):Max(v_71[index_19])
				end

				local value_23 = (v_79 + v_78) / 2
				local value_24 = (v_78 - v_79).Magnitude / 2 + 1.5
				v_79 = v_57:VectorToWorldSpace(v_74)
				v_74 = v_57:VectorToWorldSpace(v_75)
				v_75 = {}
				local v_81, v_82, v_83, v_84, v_85, v_86

				for index_20, collection_17 in collection_15 do
					v_78 = collection_17.Seen
					local position = collection_17.From:Lerp(collection_17.To, v_59)
					local position_2 = collection_17.From:Lerp(collection_17.To, v_58)
					v_81 = (position_2.Position - position.Position).Magnitude

					if ((position.Position + position_2.Position) / 2 - value_23).Magnitude > value_24 + v_78.Radius + v_81 / 2 then
						continue
					end

					v_81 = collectionData[v_78.Model]

					for index_21, entry_9 in v_78.Relative do
						v_82 = v_78.Boxes[index_21]
						v_83 = v_82.Half
						v_84 = v_82.Limb
						local v_87 = position * entry_9
						v_85 = position_2 * entry_9

						if v_81 then
							v_86 = v_81[v_84]
						else
							v_86 = v_81
						end

						for index_22, BladeTip_2 in v_73 do
							local value_25 = v_87:PointToObjectSpace(v_71[index_22])
							local value_26 = v_85:PointToObjectSpace(BladeTip_2)
							local v_88

							if v_55 then
								v_88 = capturedVar_u_3 < index_22
							else
								v_88 = v_55
							end

							local flag_25 = v_88 == true
							local v_89, v_90, v_91

							if v_86 then
								if Geometry.insideLocal(value_26, v_83) or Geometry.segmentBoxLocal(value_25, value_26, v_83) ~= nil then
									if flag_25 then
										v_86.Depth = 1
										v_86.DeeperAt = v_68
										v_86.Edge = math.max(v_86.Edge, 1)
										v_86.Speed = math.max(v_86.Speed, Cuts.LethalSpeed, Cuts.SeverSpeed)
									else
										v_90 = v_86.Way
										v_89 = v_86.Width

										if passedThrough(value_25, value_26, v_83) and (value_26 - value_25):Dot(v_90) > 0 then
											v_88 = 1
										else
											v_91 = (value_26:Dot(v_90) + v_89 / 2) / v_89
											v_88 = math.min(v_91, 0.99)
										end

										if v_86.Depth < v_88 then
											v_86.Depth = v_88
											v_86.DeeperAt = v_68
										end
									end
								end
							elseif v_55 or not Geometry.insideLocal(value_25, v_83) then
								v_88 = Geometry.segmentBoxLocal(value_25, value_26, v_83)

								if v_88 ~= nil then
									v_91 = (value_26 - value_25).Magnitude
									v_90 = v_91 / v_52
									v_89 = Blade.HitSamples < index_22
									local v_92 = value_26 - value_25
									local v_93, v_94, v_95

									if v_89 then
										v_93 = v_87:PointToObjectSpace(v_71[capturedVar_u_2])
										v_94 = v_85:PointToObjectSpace(v_73[capturedVar_u_2])
										v_95 = (v_94 - v_93).Magnitude / v_52
										v_90 = math.max(v_90, v_95)

										if (v_94 - v_93).Magnitude > 0.0001 then
											v_92 = v_94 - v_93
										end
									end

									if flag_25 then
										v_90 = math.max(v_90, Cuts.LethalSpeed, Cuts.SeverSpeed)
									end

									if v_91 < 0.0001 or v_90 < Cuts.StabWoundSpeed then
										if param_3 and param_3 ~= nil then
											v_94 = AllTable[v_3]

											if v_94 == nil then
												local v_96 = {}
												AllTable[v_3] = v_96
											end

											v_94["too slow"] = os.clock()
										end
									else
										v_94 = v_85:VectorToWorldSpace(v_92.Unit)
										local flag_26 = not v_89

										if flag_26 then
											flag_26 = (index_22 - 1) / (Blade.HitSamples - 1) >= Cuts.StabTipFrom
										end

										if flag_26 then
											flag_26 = v_74:Dot(v_94) >= Cuts.StabAlign
										end

										v_89 = flag_25 and 1 or v_79:Dot(v_94)

										if value_22 then
											v_93 = value_22 - v_74 * value_22:Dot(v_74)

											if v_93.Magnitude > 0.1 then
												local v_97 = math.max(v_89, v_93.Unit:Dot(v_94))
											end
										end

										if entityStateState and (flag_26 or (v_90 < Cuts.StaggeredSpeed or v_89 < Cuts.StaggeredEdge)) then
											if param_3 and param_3 ~= nil then
												v_95 = AllTable[v_3]

												if v_95 == nil then
													local v_98 = {}
													AllTable[v_3] = v_98
												end

												v_95.staggered = os.clock()
											end
										else
											v_95 = v_75[v_3]

											if v_95 == nil then
												local v_99 = {}
												v_75[v_3] = v_99
											end

											v_93 = v_95[v_84]
											local v_100 = v_93 == nil or flag_25 and not v_93.Always or (flag_25 ~= v_93.Always or flag_26 and not v_93.Stab)

											if not v_100 then
												if flag_26 == v_93.Stab then
													v_100 = v_93.Speed < v_90
												else
													v_100 = false
												end
											end

											if v_100 then
												local X_3 = (value_26 - value_25) / v_91
												local v_101 = math.abs(X_3.X) * v_83.X
												local v_108 = v_101 + math.abs(X_3.Y) * v_83.Y
												local value_27 = (v_108 + math.abs(X_3.Z) * v_83.Z) * 2
												local state_table_2 = {
													["Wound"] = nil,
													["Started"] = nil,
													["SeverDepth"] = nil,
													["onContact"] = nil,
													["Depth"] = nil,
													["onFeel"] = nil,
													["onProbe"] = nil,
													["cached"] = nil,
													["GetAttribute"] = nil,
													["Unconfirmed"] = nil,
													["All"] = nil,
													["whys"] = nil,
													["clear"] = nil,
													["spawn"] = nil,
													["Second"] = nil,
													["posed"] = nil,
													["leashNow"] = nil,
													["Model"] = v_3,
													["Limb"] = v_84,
													["Leashed"] = v_78.Leashed,
													["VictimAt"] = position_2.Position,
													["Tip"] = v_72,
													["MyAt"] = v_57.Position
												}

												if v_93 then
													local v_103 = math.min(v_93.Enter, v_88)
												else
													v_93 = v_88
												end

												state_table_2.Enter = v_93
												state_table_2.Way = X_3
												state_table_2.Width = value_27

												if flag_25 or passedThrough(value_25, value_26, v_83) and (value_26 - value_25):Dot(X_3) > 0 then
													local amount_9 = 1
												else
													local v_104 = (value_26:Dot(X_3) + value_27 / 2) / value_27
													local v_105 = math.min(v_104, 0.99)
												end

												state_table_2.Depth = v_93
												state_table_2.Point = v_85 * value_25:Lerp(value_26, v_88)
												state_table_2.Direction = v_94
												state_table_2.Speed = v_90
												state_table_2.Edge = v_89
												state_table_2.Stab = flag_26
												state_table_2.Index = index_22
												state_table_2.Always = flag_25
												v_95[v_84] = state_table_2
											end
										end
									end
								end
							elseif param_3 and param_3 ~= nil then
								local v_108 = AllTable[v_3]

								if v_108 == nil then
									local v_107 = {}
									AllTable[v_3] = v_107
								end

								v_108["the blade was already inside"] = os.clock()
							end
						end
					end
				end

				local v_108 = {}

				for index_23, Dir in v_75 do
					v_86 = v_69[index_23]

					if v_86 == nil then
						local v_109 = {}
						v_69[index_23] = v_109
					end

					for index_24, Dir_2 in Dir do
						if v_86[index_24] and (not Dir_2.Always or v_86[index_24] == "Always") then
							continue
						end

						v_86[index_24] = Dir_2.Always and "Always" or true
						table.insert(v_108, Dir_2)
					end
				end

				table.sort(v_108, function(Enter, Enter_2) --[[ Line: 917 ]]
					return Enter.Enter < Enter_2.Enter
				end)

				for index_25, collection_18 in v_108 do
					if collection_18.Leashed then
						v_86 = entryData[collection_18.Model]

						if v_86 == nil or v_68 - v_86 >= Cuts.SameLimbCooldown then
							entryData[collection_18.Model] = v_68
							probeHit(collection_18, "Leashed")
						end
					else
						v_86 = entryTable[collection_18.Model]

						if v_86 then
							v_86 = v_86[collection_18.Limb]
						end

						if v_86 and (v_68 - v_86 < Cuts.SameLimbCooldown and not collection_18.Always) then
							local model = collection_18.Model
							local value_28 = entryState[collection_18.Model]

							if value_28 == nil then
								v_85 = false
							else
								v_85 = v_68 - value_28 < 1
							end

							v_84 = v_85 and "already killed here" or "same limb a moment ago"

							if param_3 ~= nil then
								v_83 = AllTable[model]

								if v_83 == nil then
									local v_111 = {}
									AllTable[model] = v_111
								end

								v_83[v_84] = os.clock()
							end
						else
							v_82 = entryState[collection_18.Model]

							if v_82 == nil then
								v_81 = false
							else
								v_81 = v_68 - v_82 < 1
							end

							if v_81 then
								local model_2 = collection_18.Model
								local flag_27 = entryState[collection_18.Model]

								if flag_27 == nil then
									v_85 = false
								else
									v_85 = v_68 - value_28 < 1
								end

								v_84 = v_85 and "already killed here" or "same limb a moment ago"

								if param_3 ~= nil then
									v_83 = AllTable[model]

									if v_83 == nil then
										local v_111 = {}
										AllTable[model] = v_111
									end

									v_83[v_84] = os.clock()
								end
							elseif collection_18.Stab then
								v_84 = collection_18.Limb
								v_83 = collection_18.Speed
								v_86 = collection_18.Edge

								if v_84 ~= "Torso" then
									local v_112 = v_84 == "Head"
								end

								local flag_28 = v_84 == "Head" and Cuts.StabHeadLethalSpeed <= v_83 and "Kill" or (v_84 == "Torso" and Cuts.StabLethalSpeed <= v_83 and "Kill" or (Cuts.StabWoundSpeed <= v_83 and "Wound" or nil))

								if flag_28 then
									v_83 = collection_18.Limb
									v_85 = entryTable[collection_18.Model]

									if v_85 == nil then
										local v_113 = {}
										entryTable[flag_29] = v_113
									end

									v_85[v_83] = v_68
									guessed(collection_18, "Wound")

									if flag_28 == "Kill" then
										local HitStopKill_4 = Effects.HitStopKill
										local v_114 = Effects.ShakeOnCut * 1.6
									elseif flag_28 == "Sever" then
										local HitStopCut_2 = Effects.HitStopCut
										local ShakeOnCut_3 = Effects.ShakeOnCut
									elseif flag_28 == "Wound" then
										local v_115 = Effects.HitStopCut * 0.6
										local v_116 = Effects.ShakeOnCut * 0.5
									else
										local amount_10 = 0
										local amount_11 = 0
									end

									if v_83 > 0 then
										local v_117 = math.max(amount, v_85)
										local v_118 = math.max(HitStopKill, v_83)
										amount = v_117
										HitStopKill = v_118
										flag_5 = flag_5 or os.clock()
									end

									if flag_28 == "Kill" then
										entryState[collection_18.Model] = v_68
									end

									local flag_29 = probeHit(collection_18, "Wound")

									if param_3 and flag_29 then
										param_3("Settle", {
											["identity"] = nil,
											["motionOn"] = nil,
											["Id"] = flag_29,
											["Result"] = flag_28
										})
									end
								end
							else
								if collection_18.Speed >= Cuts.WoundSpeed then
									local v_119 = collection_18.Edge >= Cuts.WoundEdge and "Wound" or "Flat"
									guessed(collection_18, v_119)
								else
									local text = "Unshown"
								end

								v_84 = collectionData[collection_18.Model]

								if v_84 == nil then
									local v_120 = {}
									collectionData[collection_18.Model] = v_120
								end

								v_84[collection_18.Limb] = {
									["Across"] = nil,
									["cached"] = nil,
									["GetAttribute"] = nil,
									["Unconfirmed"] = nil,
									["Swing"] = nil,
									["expire"] = nil,
									["clear"] = nil,
									["spawn"] = nil,
									["Probe"] = probeHit(collection_18, v_86),
									["Way"] = collection_18.Way,
									["Width"] = collection_18.Width,
									["Depth"] = collection_18.Depth,
									["Started"] = v_68,
									["DeeperAt"] = v_68,
									["Speed"] = collection_18.Speed,
									["Edge"] = collection_18.Edge
								}
							end
						end
					end
				end

				for index_26, collection_19 in collectionData do
					for index_27, collection_20 in collection_19 do
						if collection_20.Depth < Cuts.SeverDepth then
							continue
						end

						settle(index_26, index_27, collection_20)
					end
				end

				entry_8[index_18] = {
					["next"] = nil,
					["Depth"] = nil,
					["readCuts"] = nil,
					["Base"] = v_77,
					["Tip"] = v_72,
					["Points"] = v_73
				}
			end
		end
	end

	BladeBase = BladeBase_3
	WipeRaise = WipeRaise_2
end

local function sweep(self_6: userdata, flag_30, position_3: userdata, flag_31: number, flag_32: boolean, param_20, param_21: vector?) --[[ Line: 1001 ]]
	--[[
	Upvalues:
		[1] = param_2
		[2] = capturedVar_u_5
		[3] = flag_2
		[4] = flag_3
		[5] = sweepBetween
		[6] = param_3
		[7] = AllTable
		[8] = settleStalled
		[9] = feelWhenClear
		[10] = expire
	--]]
	local LookVector = position_3.CFrame.LookVector
	local cFrame = CFrame.new(position_3.Position)
	local value_29 = -LookVector.X
	local value_30 = -LookVector.Z
	local v_121 = cFrame * CFrame.fromOrientation(0, math.atan2(value_29, value_30), 0)
	value_30 = param_2
	value_29 = capturedVar_u_5
	param_2 = flag_30
	capturedVar_u_5 = v_121

	if flag_2 and (flag_30 and (value_30 and (value_29 and (not flag_32 and (flag_31 > 0 and flag_3 == self_6))))) then
		sweepBetween(self_6, value_30, flag_30, value_29, v_121, flag_31, param_20, param_21)
	elseif flag_32 and (flag_30 and param_3 ~= nil) then
		local All_2 = AllTable.All

		if All_2 == nil then
			local v_122 = {}
			AllTable.All = v_122
		end

		All_2["a clash guessed, or held low"] = os.clock()
	end

	settleStalled()
	feelWhenClear()
	expire()
end
capturedVar_u_4.sweep = sweep

local function claim(self_7: userdata?, value_31: string?, value_32: string) --[[ Line: 1022 ]]
	--[[
	Upvalues:
		[1] = flag_2
		[2] = localPlayer
		[3] = collection_2
		[4] = state_table
		[5] = Confirmed
		[6] = localPlayer_2
		[7] = amount_3
	--]]
	if self_7 == nil or not flag_2 then
		return nil
	else
		local value_33 = os.clock()
		local v_123 = localPlayer
		local v_124, value_34 = pcall(localPlayer.GetNetworkPing, v_123)
		v_123 = ((not v_124 or (type(value_34) ~= "number" or value_34 ~= value_34)) and 0.3 or math.max(value_34, 0)) + 0.6
		value_34 = math.clamp(v_123, 0.6, 1.6)
		v_123 = -1
		local ConfirmedTable

		for index_28, collection_21 in collection_2 do
			if collection_21.Model ~= self_7 or (value_34 < value_33 - collection_21.At or collection_21.Claimed[value_32]) then
				continue
			end

			local value_35 = next(collection_21.Claimed) == nil
			local flag_33

			if value_32 == "Kill" then
				flag_33 = collection_21.Claimed.Cut ~= nil and true or collection_21.Claimed.Wound ~= nil
			else
				flag_33 = false
			end

			if value_35 or flag_33 then
				value_35 = collection_21.Limb == "Torso" and true or collection_21.Limb == "Head"
				ConfirmedTable = (flag_33 and 2 or 0) + (value_31 and collection_21.Limb == value_31 and 1 or (value_32 == "Kill" and value_35 and 1 or 0))

				if v_123 < ConfirmedTable then
					v_124 = collection_21
					v_123 = ConfirmedTable
				end
			end
		end

		if nil == nil then
			state_table.Unguessed = state_table.Unguessed + 1
			return nil
		else
			if next(v_124.Claimed) == nil then
				ConfirmedTable = state_table
				ConfirmedTable.Confirmed = ConfirmedTable.Confirmed + 1
				ConfirmedTable = value_33 - v_124.At
				v_123 = math.max(localPlayer_2, ConfirmedTable)
				Confirmed = ConfirmedTable
				localPlayer_2 = v_123
				amount_3 = amount_3 + ConfirmedTable
			end

			v_124.Claimed[value_32] = value_33
			return v_124
		end
	end
end
capturedVar_u_4.claim = claim

local function sprayLeft(self_8, value_36: number) --[[ Line: 1063 ]]
	if self_8 == nil then
		return value_36
	end

	local value_37 = math.min(self_8.Spray, value_36)
	self_8.Spray = self_8.Spray - value_37
	return value_36 - value_37
end
capturedVar_u_4.sprayLeft = sprayLeft

local function state() --[[ Line: 1072 ]]
	--[[
	Upvalues:
		[1] = collection_3
		[2] = collectionData
		[3] = collection_2
		[4] = flag_2
		[5] = state_table
		[6] = Confirmed
		[7] = amount_3
		[8] = localPlayer_2
	--]]
	local amount_12 = os.clock()
	local v_125 = {}

	for index_29, collection_22 in collection_3 do
		local state_table_3 = {}

		for index_30, entry_10 in collection_22.Claimed do
			local state_table_4 = (entry_10 - collection_22.At) * 1000 + 0.5
			state_table_3[index_30] = math.floor(state_table_4)
		end

		local state_table_4 = {
			["create"] = nil,
			["HitSamples"] = nil,
			["HandlePoints"] = nil,
			["Lerp"] = nil,
			["Unit"] = nil,
			["insert"] = nil,
			["Iai"] = nil,
			["BackPoints"] = nil,
			["math"] = nil,
			["Victim"] = collection_22.Model.Name,
			["Limb"] = collection_22.Limb,
			["Kind"] = collection_22.Kind,
			["Stab"] = collection_22.Stab
		}
		local value_38 = collection_22.Speed + 0.5
		state_table_4.Speed = math.floor(value_38)
		value_38 = collection_22.Edge * 100 + 0.5
		state_table_4.Edge = math.floor(value_38) / 100
		state_table_4.Point = collection_22.Point
		value_38 = (amount_12 - collection_22.At) * 100 + 0.5
		state_table_4.Ago = math.floor(value_38) / 100
		state_table_4.Claimed = state_table_3
		table.insert(v_125, state_table_4)
	end

	for index_31, collection_23 in collectionData do
		for index_32 in collection_23 do
			local state_table_4 = state_table_4 + 1
		end
	end

	amount_12 = 0

	for index_33, collection_24 in collection_2 do
		if next(collection_24.Claimed) ~= nil then
			continue
		end

		amount_12 = amount_12 + 1
	end

	local state_table_3 = {
		["min"] = nil,
		["passedThrough"] = nil,
		["cutDepth"] = nil,
		["Torso"] = nil,
		["Head"] = nil,
		["StabHeadLethalSpeed"] = nil,
		["Kill"] = nil,
		["StabLethalSpeed"] = nil,
		["StabWoundSpeed"] = nil,
		["On"] = flag_2,
		["Guessed"] = state_table.Guessed,
		["Confirmed"] = state_table.Confirmed,
		["Unconfirmed"] = state_table.Unconfirmed,
		["Unguessed"] = state_table.Unguessed,
		["Waiting"] = amount_12,
		["Cutting"] = 0
	}
	local state_table_5 = {
		["SeverDepth"] = nil,
		["LethalEdge"] = nil,
		["SeverEdge"] = nil
	}
	amount_12 = Confirmed * 1000 + 0.5
	state_table_5.Last = math.floor(amount_12)

	if state_table.Confirmed > 0 then
		amount_12 = amount_3 / state_table.Confirmed * 1000 + 0.5
		local value_38 = math.floor(amount_12)
	else
		local value_38 = nil
	end

	state_table_5.Average = value_38
	local value_38 = localPlayer_2 * 1000 + 0.5
	state_table_5.Most = math.floor(value_38)
	state_table_3.Wait = state_table_5
	state_table_3.Recent = v_125
	return state_table_3
end

local function start() --[[ Line: 1121 ]]
	--[[
	Upvalues:
		[1] = RunService
		[2] = flag_2
		[3] = reset
		[4] = state_table
		[5] = amount_3
		[6] = localPlayer_2
		[7] = Confirmed
		[8] = collection_3
		[9] = state
		[10] = ReplicatedStorage
		[11] = capturedVar_u_4
	--]]
	if RunService:IsStudio() then
		local StudioHitGuessInput = Instance.new("BindableFunction")
		StudioHitGuessInput.Name = "StudioHitGuessInput"

		local function OnInvoke(self_9) --[[ Line: 1127 ]]
			--[[
			Upvalues:
				[1] = flag_2
				[2] = reset
				[3] = state_table
				[4] = amount_3
				[5] = localPlayer_2
				[6] = Confirmed
				[7] = collection_3
				[8] = state
			--]]
			if self_9 == "Off" then
				flag_2 = false
				reset()
			elseif self_9 == "On" then
				flag_2 = true
			elseif self_9 == "Reset" then
				local state_table_6 = state_table
				local state_table_7 = state_table
				local state_table_8 = state_table
				state_table.Guessed = 0
				state_table_6.Confirmed = 0
				state_table_7.Unconfirmed = 0
				state_table_8.Unguessed = 0
				amount_3 = 0
				localPlayer_2 = 0
				Confirmed = 0
				table.clear(collection_3)
			end

			return state()
		end
		StudioHitGuessInput.OnInvoke = OnInvoke

		StudioHitGuessInput.Parent = ReplicatedStorage
		require(script.Parent.HitProbe).start(capturedVar_u_4)
	end
end
capturedVar_u_4.start = start

return capturedVar_u_4
