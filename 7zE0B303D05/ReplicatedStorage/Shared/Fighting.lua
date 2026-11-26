-- [[ game.ReplicatedStorage.Shared.Fighting ]]
-- Decompiled with x2125.xyz
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ArenaLayout = require(script.Parent.ArenaLayout)
local TempleGate = require(script.Parent.TempleGate)
local BeginnerMark = require(script.Parent.BeginnerMark)
local DojoLayout = require(script.Parent.DojoLayout)
local DuelLayout = require(script.Parent.DuelLayout)
local TrainingSchool = require(script.Parent.TrainingSchool)
local Outposts = require(script.Parent.Outposts)
local config = {
	["Peace"] = {
		["GetAttribute"] = 10,
		["IsStudio"] = 10,
		["Position"] = 120,
		["TempleGhost"] = 10,
		["FindFirstChild"] = 10,
		["onBossGround"] = 10,
		["inGhostFight"] = 0.5
	},
	["placeOf"] = function(flag: vector) --[[ Line: 153 ]]
		--[[
		Upvalues:
			[1] = TrainingSchool
			[2] = DuelLayout
			[3] = ArenaLayout
		--]]
		if TrainingSchool.inside(flag) then
			return nil
		end

		if not DuelLayout.inRing(flag) then
			return ArenaLayout.ringOf(flag)
		end

		return "Ring" .. tostring(DuelLayout.slotOf(flag))
	end
}
local state_table = {
	["peacefulNow"] = true,
	["GetPlayerFromCharacter"] = true
}

local function open(self: string?) --[[ Line: 165 ]]
	--[[
	Upvalues:
		[1] = state_table
	--]]
	return state_table[self or ""] == true
end
config.open = open

local function peacefulIn(self_2: string?) --[[ Line: 173 ]]
	return self_2 == "Forest"
end
config.peacefulIn = peacefulIn

local function mayFight(self_3: string?, param: number?, flag_2: string?, param_2: boolean?) --[[ Line: 177 ]]
	--[[
	Upvalues:
		[1] = state_table
		[2] = BeginnerMark
		[3] = config
	--]]
	if self_3 == nil then
		return false
	elseif flag_2 == nil then
		if self_3 == "Beginners" then
			return BeginnerMark.isBeginner(param)
		else
			return not (param_2 and config.peacefulIn(self_3))
		end
	else
		local flag_3

		if self_3 == flag_2 then
			flag_3 = true
		elseif flag_2 == "Main" then
			flag_3 = state_table[self_3] == true
		else
			flag_3 = false
		end

		return flag_3
	end
end
config.mayFight = mayFight

local function inGhostFight(flag_4: userdata, flag_5: userdata?, position: userdata?) --[[ Line: 205 ]]
	--[[
	Upvalues:
		[1] = RunService
		[2] = TempleGate
		[3] = ArenaLayout
	--]]
	if flag_5 then
		if flag_5:GetAttribute("GhostSealed") == true or flag_5:GetAttribute("GhostExiting") == true then
			return true
		end
	elseif RunService:IsStudio() and flag_4:GetAttribute("GhostSealed") == true then
		return true
	end

	local flag_6 = position ~= nil and not TempleGate.inside(position.Position)

	if flag_6 then
		if workspace:FindFirstChild("TempleGhost") == nil then
			flag_6 = false
		else
			flag_6 = ArenaLayout.onBossGround(position.Position)
		end
	end

	return flag_6
end

local function peacefulNow(flag_7: userdata) --[[ Line: 219 ]]
	if flag_7:GetAttribute("Peaceful") ~= true then
		return false
	end

	local PeaceSafeAt = flag_7:GetAttribute("PeaceSafeAt")
	return type(PeaceSafeAt) ~= "number" and true or PeaceSafeAt <= workspace:GetServerTimeNow()
end

local function of(self_4: userdata) --[[ Line: 227 ]]
	--[[
	Upvalues:
		[1] = Players
		[2] = config
		[3] = ArenaLayout
		[4] = TrainingSchool
		[5] = inGhostFight
		[6] = TempleGate
		[7] = Outposts
	--]]
	local HumanoidRootPart = self_4:FindFirstChild("HumanoidRootPart")
	local flag_8 = Players:GetPlayerFromCharacter(self_4)

	if flag_8 then
		local v_11 = flag_8:GetAttribute("Level")
	else
		local v_11 = nil
	end

	local Home

	if flag_8 then
		Home = nil
	else
		Home = self_4:GetAttribute("Home")
	end

	local Duel = self_4:GetAttribute("Duel")
	local stateTableState = {
		["placeOf"] = nil,
		[""] = nil,
		["open"] = nil,
		["Ring"] = nil,
		["tostring"] = nil,
		["ringOf"] = nil,
		["Forest"] = nil,
		["peacefulIn"] = nil,
		["Main"] = nil,
		["Beginners"] = nil,
		["isBeginner"] = nil,
		["mayFight"] = nil
	}
	local v_3

	if HumanoidRootPart then
		v_3 = config.placeOf(HumanoidRootPart.Position)
	else
		v_3 = nil
	end

	stateTableState.Place = v_3
	stateTableState.Grove = HumanoidRootPart and ArenaLayout.inShrineGrove(HumanoidRootPart.Position.X, HumanoidRootPart.Position.Z, 0) and true or nil
	stateTableState.School = HumanoidRootPart and TrainingSchool.inside(HumanoidRootPart.Position) and true or nil

	if type(v_11) ~= "number" then
		local v_11 = nil
	end

	stateTableState.Level = v_11

	if flag_8 then
		local v_11 = nil
	else
		local v_11 = type(Home) ~= "string" and "Main" or Home
	end

	stateTableState.Home = v_11

	if type(Duel) == "string" then
		local v_11 = Duel
	else
		local v_11 = nil
	end

	stateTableState.Duel = v_11

	if flag_8 then
		if flag_8:GetAttribute("Peaceful") == true then
			local v_11 = flag_8:GetAttribute("PeaceSafeAt")
			Home = type(v_11) ~= "number" and true or v_11 <= workspace:GetServerTimeNow()
		else
			Home = false
		end

		local v_11 = Home and true or nil
	else
		local v_11 = nil
	end

	stateTableState.Peaceful = v_11
	stateTableState.Ghost = inGhostFight(self_4, flag_8, HumanoidRootPart) and true or nil
	stateTableState.Exiting = flag_8 and flag_8:GetAttribute("GhostExiting") == true and true or nil
	stateTableState.Temple = HumanoidRootPart and TempleGate.inside(HumanoidRootPart.Position) and true or nil
	stateTableState.BossGround = HumanoidRootPart and ArenaLayout.onBossGround(HumanoidRootPart.Position) and true or nil

	if type(Duel) ~= "string" then
		Duel = nil
	end

	stateTableState.Outpost = Outposts.fightOf(self_4, flag_8, HumanoidRootPart, Duel)
	return stateTableState
end
config.of = of

local entry = {}
local flag_9 = nil

local function cached(self_5: userdata) --[[ Line: 251 ]]
	--[[
	Upvalues:
		[1] = flag_9
		[2] = RunService
		[3] = entry
		[4] = config
	--]]
	if flag_9 == nil then
		flag_9 = RunService.Heartbeat:Connect(function() --[[ Line: 253 ]]
			--[[
			Upvalues:
				[1] = entry
			--]]
			table.clear(entry)
		end)
	end

	local flag_10 = entry[self_5]

	if flag_10 == nil then
		flag_10 = config.of(self_5)
		entry[self_5] = flag_10
	end

	return flag_10
end
config.cached = cached

local function canFight(self_6) --[[ Line: 265 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	if self_6.Exiting then
		return false
	end

	if self_6.Duel ~= nil and (self_6.Home == nil and self_6.Place == "Beginners") then
		return true
	end

	local Peaceful = self_6.Peaceful

	if Peaceful then
		local v_12 = self_6.Duel == nil
	end

	return config.mayFight(self_6.Place, self_6.Level, self_6.Home, Peaceful)
end
config.canFight = canFight

local function together(Place, Place_2) --[[ Line: 276 ]]
	--[[
	Upvalues:
		[1] = state_table
	--]]
	local flag_11

	if (Place.Home == nil or Place.Home == "Main") and ((Place_2.Home == nil or Place_2.Home == "Main") and state_table[Place.Place or ""] == true) then
		flag_11 = state_table[Place_2.Place or ""] == true
	else
		flag_11 = false
	end

	return flag_11
end

local function samePlace(self_7: string?, flag_12: string?) --[[ Line: 283 ]]
	--[[
	Upvalues:
		[1] = state_table
	--]]
	local flag_13

	if self_7 == flag_12 then
		flag_13 = true
	elseif state_table[self_7 or ""] == true then
		flag_13 = state_table[flag_12 or ""] == true
	else
		flag_13 = false
	end

	return flag_13
end
config.samePlace = samePlace

local function separated(BossGround, BossGround_2) --[[ Line: 287 ]]
	local flag_14

	if BossGround.Temple == true and (BossGround_2.BossGround == true and BossGround_2.Temple ~= true) then
		flag_14 = true
	elseif BossGround_2.Temple == true and BossGround.BossGround == true then
		flag_14 = BossGround.Temple ~= true
	else
		flag_14 = false
	end

	return flag_14
end

local function canHit(self_8, BossGround_3) --[[ Line: 292 ]]
	--[[
	Upvalues:
		[1] = state_table
		[2] = config
	--]]
	local flag_15

	if self_8.Temple == true and (BossGround_3.BossGround == true and BossGround_3.Temple ~= true) then
		flag_15 = true
	elseif BossGround_3.Temple == true and self_8.BossGround == true then
		flag_15 = self_8.Temple ~= true
	else
		flag_15 = false
	end

	if flag_15 then
		return false
	end

	if self_8.Ghost or BossGround_3.Ghost then
		return false
	end

	if self_8.Place == "Boss" and (self_8.Home == nil and (BossGround_3.Home == nil and self_8.Duel == nil)) then
		return false
	end

	if self_8.Outpost ~= BossGround_3.Outpost then
		return false
	end

	if self_8.Place == nil then
		flag_15 = false
	elseif self_8.Place == BossGround_3.Place then
		flag_15 = self_8.Duel == BossGround_3.Duel and config.canFight(self_8)

		if flag_15 then
			flag_15 = config.canFight(BossGround_3)
		end
	else
		if (self_8.Home == nil or self_8.Home == "Main") and ((BossGround_3.Home == nil or BossGround_3.Home == "Main") and state_table[self_8.Place or ""] == true) then
			flag_15 = state_table[BossGround_3.Place or ""] == true
		else
			flag_15 = false
		end

		if flag_15 then
			flag_15 = self_8.Duel == BossGround_3.Duel and config.canFight(self_8)

			if flag_15 then
				flag_15 = config.canFight(BossGround_3)
			end
		end
	end

	return flag_15
end
config.canHit = canHit

local function canKick(self_9, BossGround_4) --[[ Line: 308 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local flag_16

	if self_9.Temple == true and (BossGround_4.BossGround == true and BossGround_4.Temple ~= true) then
		flag_16 = true
	elseif BossGround_4.Temple == true and self_9.BossGround == true then
		flag_16 = self_9.Temple ~= true
	else
		flag_16 = false
	end

	if flag_16 then
		return false
	end

	if self_9.Ghost or BossGround_4.Ghost then
		return false
	end

	if config.canHit(self_9, BossGround_4) then
		return true
	end

	if self_9.Place == nil and BossGround_4.Place == nil and (self_9.Grove == true and BossGround_4.Grove == true or self_9.School == true and BossGround_4.School == true) and (self_9.Home == nil and BossGround_4.Home == nil) then
		flag_16 = self_9.Duel == BossGround_4.Duel
	else
		flag_16 = false
	end

	return flag_16
end
config.canKick = canKick

local function kickBanned(self_10: vector) --[[ Line: 324 ]]
	--[[
	Upvalues:
		[1] = config
		[2] = ArenaLayout
		[3] = DojoLayout
		[4] = TrainingSchool
	--]]
	if config.placeOf(self_10) ~= nil then
		return false
	end

	local flag_17 = not (ArenaLayout.inShrineGrove(self_10.X, self_10.Z, 0) or DojoLayout.inDojo(self_10))

	if flag_17 then
		flag_17 = not TrainingSchool.inside(self_10)
	end

	return flag_17
end
config.kickBanned = kickBanned

local function protects(self_11) --[[ Line: 334 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local flag_18

	if self_11.Peaceful == true and self_11.Duel == nil then
		flag_18 = config.peacefulIn(self_11.Place)
	else
		flag_18 = false
	end

	return flag_18
end
config.protects = protects

local function swordWait(self_12: userdata, Duel_2, value: number?) --[[ Line: 345 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	if self_12:GetAttribute("Peaceful") ~= true or Duel_2.Duel ~= nil then
		return 0
	end

	if config.protects(Duel_2) then
		return (1 / 0)
	end

	local PeaceSwordAt = self_12:GetAttribute("PeaceSwordAt")

	if type(PeaceSwordAt) ~= "number" then
		return 0
	end

	local v_13 = PeaceSwordAt - (value or 0) - workspace:GetServerTimeNow()
	return math.max(0, v_13)
end
config.swordWait = swordWait

local function calmWait(self_13: userdata, value_2: number?) --[[ Line: 364 ]]
	local PeaceCalmAt = self_13:GetAttribute("PeaceCalmAt")

	if type(PeaceCalmAt) ~= "number" or self_13:GetAttribute("Peaceful") ~= true then
		return 0
	end

	local character = self_13.Character

	if character and type(character:GetAttribute("Duel")) == "string" then
		return 0
	end

	local v_14 = PeaceCalmAt - (value_2 or 0) - workspace:GetServerTimeNow()
	return math.max(0, v_14)
end
config.calmWait = calmWait

return config
