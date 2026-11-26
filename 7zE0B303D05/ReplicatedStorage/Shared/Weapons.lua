-- [[ game.ReplicatedStorage.Shared.Weapons ]]
-- Decompiled with x2125.xyz
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local SwordConfig = require(script.Parent.SwordConfig)
local mark = require(script.Parent.Lang).mark
local config = {
	["DEFAULT"] = "Katana",
	["Katana"] = {
		["type"] = "Katana",
		["number"] = nil,
		["feel"] = nil,
		["Length"] = SwordConfig.Blade.Length,
		["Curve"] = SwordConfig.Blade.Curve
	}
}
local configTable = {
	["type"] = "Tachi",
	["number"] = 3.45,
	["feel"] = 0.32,
	["math"] = nil,
	["max"] = nil,
	["maxStage"] = true,
	["step"] = true,
	["Rank"] = nil,
	["Level"] = nil,
	["blockedBy"] = nil,
	["floor"] = nil,
	["clamp"] = nil,
	["looksAt"] = 5,
	["lookKey"] = nil,
	["lengthAt"] = true,
	["Worn"] = {
		["skinKey"] = Vector3.new(-0.9, -1.2, -0.75),
		["skinLooks"] = Vector3.new(0.25, 0.32, -0.9),
		["Bleed"] = Vector3.new(-0, -1, -0),
		["Bleeding"] = 0,
		["Time"] = 0.05,
		["WeaponStage"] = 0.6
	},
	["Front"] = {
		["skinKey"] = Vector3.new(0.15, -0.45, -1.25),
		["skinLooks"] = Vector3.new(1, 0, 0),
		["Bleed"] = nil,
		["Bleeding"] = 0,
		["Time"] = 0,
		["WeaponStage"] = 1.4,
		["Edge"] = (Vector3.new(0, -1, -1)).Unit
	},
	["Feel"] = {
		["setmetatable"] = 0.84,
		["Slide"] = 0.85,
		["DashRecharge"] = 1.2,
		["dashRecharge"] = 1.2,
		["DashCharges"] = 1.15,
		["PoiseRegenBonus"] = 1.3,
		["HealOnHit"] = 0.9090909090909091,
		["PoiseTough"] = 1,
		["PoiseRegen"] = 1.05,
		["game"] = 1.2
	},
	["TwoStep"] = {
		["GetService"] = 0,
		["RunService"] = 0.32,
		["require"] = 0.24,
		["Bleeding"] = 0.28,
		["SwordConfig"] = 1,
		["Lang"] = 40,
		["DEFAULT"] = 0.4,
		["Blade"] = 0.25,
		["Worn"] = 0.9,
		["TipOnCurve"] = 0.08,
		["Mouth"] = 0.25
	},
	["BlocksDraws"] = {
		["Edge"] = 0.35,
		["Lean"] = 0.5,
		["Unit"] = 0.35,
		["Swing"] = 8
	},
	["Bleeding"] = {
		["HitPoise"] = 0.06666666666666667,
		["Cut"] = 10
	},
	["Stages"] = {
		[0] = {
			["Ready"] = true
		},
		[1] = {
			["Ready"] = false
		},
		[2] = {
			["CutSpeed"] = true
		},
		[3] = {
			["Clear"] = true
		},
		[4] = {
			["Cost"] = true
		},
		[5] = {
			["IaiSwing"] = true,
			["Rusted"] = true
		},
		[6] = {
			["Silvered"] = true,
			["Lacquered"] = true
		},
		[7] = {
			["Purple"] = true
		}
	}
}
local v_1 = {
	[0] = {
		["WhorlGuard"] = "SABIMI",
		["Name"] = nil,
		["SABIMI"] = nil,
		["number"] = 3.2,
		["Upgrade"] = 1,
		["PoiseRegenBonus"] = 1.3,
		["Rusted, the cord rotten"] = 0,
		["Line"] = mark("Rusted, the cord rotten"),
		["Upgrade"] = mark("Blade length 3.20 studs, bleeds 9% blood per cut")
	},
	[1] = {
		["WhorlGuard"] = "TOGI",
		["Name"] = nil,
		["Blade length 3.25 studs, bleeds 11% blood per cut"] = 2,
		["Black silk on the handle and cords"] = 505,
		["SABIMI"] = nil,
		["number"] = 3.25,
		["Upgrade"] = 1,
		["PoiseRegenBonus"] = 1.6,
		["Rusted, the cord rotten"] = 0,
		["Line"] = mark("Rust polished away"),
		["Upgrade"] = mark("Blade length 3.25 studs, bleeds 11% blood per cut")
	},
	[2] = {
		["WhorlGuard"] = "KUROITO",
		["Name"] = nil,
		["Blade length 3.25 studs, bleeds 11% blood per cut"] = 4,
		["Black silk on the handle and cords"] = 5000,
		["SABIMI"] = nil,
		["number"] = 3.3,
		["Upgrade"] = 1,
		["PoiseRegenBonus"] = 1.9,
		["Rusted, the cord rotten"] = 0.1,
		["Line"] = mark("Black silk on the handle and cords"),
		["Upgrade"] = mark("Blade length 3.30 studs, bleeds 13% blood per cut, 10% faster poise recovery")
	},
	[3] = {
		["WhorlGuard"] = "SHIROGANE",
		["Name"] = nil,
		["Blade length 3.25 studs, bleeds 11% blood per cut"] = 6,
		["Black silk on the handle and cords"] = 10000,
		["SABIMI"] = nil,
		["number"] = 3.35,
		["Upgrade"] = 2,
		["PoiseRegenBonus"] = 2.2,
		["Rusted, the cord rotten"] = 0.1,
		["Line"] = mark("Bright silver fittings"),
		["Upgrade"] = mark("Blade length 3.35 studs, bleeds 15% blood per cut, store 2 dashes")
	},
	[4] = {
		["WhorlGuard"] = "URUSHI",
		["Name"] = nil,
		["Blade length 3.25 studs, bleeds 11% blood per cut"] = 8,
		["Black silk on the handle and cords"] = 15000,
		["SABIMI"] = nil,
		["number"] = 3.4,
		["Upgrade"] = 2,
		["PoiseRegenBonus"] = 2.6,
		["Rusted, the cord rotten"] = 0.2,
		["Line"] = mark("Black lacquered sheath"),
		["Upgrade"] = mark("Blade length 3.40 studs, bleeds 17% blood per cut, 20% faster poise recovery")
	},
	[5] = {
		["WhorlGuard"] = "SHIDEN",
		["Name"] = nil,
		[171] = 60,
		["Black silk on the handle and cords"] = 20000,
		["SABIMI"] = nil,
		["number"] = 3.45,
		["Upgrade"] = 2,
		["PoiseRegenBonus"] = 3,
		["Rusted, the cord rotten"] = 0.3,
		[176] = 0.2,
		["Line"] = mark("Temper line polished, purple silk"),
		["Upgrade"] = mark("Blade length 3.45 studs, bleeds 20% blood per cut, 30% faster poise recovery, 20% poise toughness")
	},
	[6] = {
		["WhorlGuard"] = "SHINUCHI",
		["Name"] = nil,
		[171] = 70,
		["Black silk on the handle and cords"] = 25000,
		["SABIMI"] = nil,
		["number"] = 3.45,
		["Upgrade"] = 2,
		["PoiseRegenBonus"] = 3,
		["Rusted, the cord rotten"] = 0.3,
		[176] = 0.2,
		["game"] = 0.2,
		[183] = 1.15,
		[184] = 0.1,
		["Line"] = mark("Sheath lacquered purple"),
		["Upgrade"] = mark("Blade length 3.45 studs, bleeds 20% blood per cut, 30% faster poise recovery, 20% poise toughness, harder to deflect, 15% faster draw, 10% faster dash recharge")
	},
	[7] = {
		["WhorlGuard"] = "IKAZUCHI",
		["Name"] = nil,
		[171] = 80,
		["Black silk on the handle and cords"] = 30000,
		["SABIMI"] = nil,
		["number"] = 3.45,
		["Upgrade"] = 3,
		["PoiseRegenBonus"] = 3,
		["Rusted, the cord rotten"] = 0.3,
		[176] = 0.2,
		["game"] = 0.2,
		[183] = 1.15,
		[184] = 0.1,
		["Line"] = mark("Fittings and blade spine in darkened steel"),
		["Upgrade"] = mark("Blade length 3.45 studs, bleeds 20% blood per cut, 30% faster poise recovery, 20% poise toughness, harder to deflect, 15% faster draw, 10% faster dash recharge, store 3 dashes")
	}
}
configTable.Restore = v_1
config.Tachi = configTable
config.ALL = { config.Katana, config.Tachi }

local function get(self) --[[ Line: 434 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	for index, Key in config.ALL do
		if Key.Key ~= self then
			continue
		end

		return Key
	end

	return config.Katana
end
config.get = get

local function released(self_2: string) --[[ Line: 450 ]]
	--[[
	Upvalues:
		[1] = config
		[2] = RunService
		[3] = ReplicatedStorage
	--]]
	if config.get(self_2).Live ~= false then
		return true
	end

	local flag = RunService:IsStudio()

	if flag then
		flag = ReplicatedStorage:GetAttribute("StudioWeaponsLive") ~= true
	end

	return flag
end
config.released = released

local function releasedFor(self_3: string, flag_2: userdata?) --[[ Line: 462 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local flag_3 = config.released(self_3)

	if not flag_3 then
		if flag_2 == nil then
			flag_3 = false
		else
			flag_3 = flag_2:GetAttribute("DevMenu") ~= nil
		end
	end

	return flag_3
end
config.releasedFor = releasedFor

local function of(Weapon: userdata?) --[[ Line: 467 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	if Weapon then
		Weapon = Weapon:GetAttribute("Weapon")
	end

	return config.get(Weapon).Key
end
config.of = of

local function feel(self_4: string, param: string) --[[ Line: 475 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local Feel = config.get(self_4).Feel

	if Feel then
		Feel = Feel[param]
	end

	return type(Feel) ~= "number" and 1 or Feel
end
config.feel = feel

local function twoStep(self_5: string) --[[ Line: 484 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	return config.get(self_5).TwoStep
end
config.twoStep = twoStep

local function blocksDraws(self_6: string) --[[ Line: 490 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	return config.get(self_6).BlocksDraws
end
config.blocksDraws = blocksDraws

local function maxStage(self_7: string) --[[ Line: 495 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	for index_2 in config.get(self_7).Stages or {} do
		local v_2 = math.max(v_2, index_2)
	end

	return 0
end
config.maxStage = maxStage

local function step(self_8: string, param_2: number) --[[ Line: 507 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local Restore = config.get(self_8).Restore

	if Restore then
		return Restore[param_2]
	else
		return nil
	end
end
config.step = step

local function blockedBy(self_9: string, param_3: number, flag_4: number, flag_5: number) --[[ Line: 517 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local Level = config.step(self_9, param_3)

	if Level == nil then
		return nil, nil
	elseif Level.Rank and flag_4 < Level.Rank then
		return "Rank", Level.Rank
	elseif Level.Level and flag_5 < Level.Level then
		return "Level", Level.Level
	else
		return nil, nil
	end
end
config.blockedBy = blockedBy

local function looksAt(self_10: string, param_4: number) --[[ Line: 533 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local v_3 = {}
	local Stages = config.get(self_10).Stages or {}
	local v_4 = math.floor(param_4)
	local maxStage_2 = config.maxStage

	for index_3 = 0, math.clamp(v_4, 0, maxStage_2(self_10)) do
		for index_4, entry in Stages[index_3] or {} do
			v_3[index_4] = entry
		end
	end

	return v_3
end
config.looksAt = looksAt

local function lookKey(self_11: string, param_5: number) --[[ Line: 547 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local v_5 = math.floor(param_5)
	local v_6 = math.clamp(v_5, 0, config.maxStage(self_11))
	return self_11 .. tostring(v_6)
end
config.lookKey = lookKey

local function skinKey(self_12: string, param_6: string, flag_6: number?) --[[ Line: 564 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	if flag_6 then
		local flag_7 = config.maxStage(self_12)
		local v_7 = math.floor(flag_6)
		local flag_8 = math.clamp(v_7, 0, flag_7)

		if flag_8 < flag_7 and config.lengthAt(self_12, flag_8) ~= config.lengthAt(self_12, flag_7) then
			return self_12 .. tostring(flag_8) .. "+" .. param_6
		end
	end

	return self_12 .. "+" .. param_6
end
config.skinKey = skinKey

local function skinLooks(self_13: string, collection) --[[ Line: 580 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local v_8 = config.looksAt(self_13, config.get(self_13).SkinStage or config.maxStage(self_13))

	for index_5, collection_2 in collection do
		v_8[index_5] = collection_2
	end

	return v_8
end
config.skinLooks = skinLooks

local function lengthAt(self_14: string, flag_9: number?) --[[ Line: 591 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local Length

	if flag_9 then
		local v_9 = math.floor(flag_9)
		Length = config.step(self_14, (math.clamp(v_9, 0, config.maxStage(self_14))))
	else
		Length = nil
	end

	if Length and Length.Length then
		return Length.Length
	else
		return config.get(self_14).Length
	end
end
config.lengthAt = lengthAt

local function bleedAt(self_15: string, flag_10: number?) --[[ Line: 599 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local Bleed

	if flag_10 then
		local v_10 = math.floor(flag_10)
		Bleed = config.step(self_15, (math.clamp(v_10, 0, config.maxStage(self_15))))
	else
		Bleed = nil
	end

	if Bleed and Bleed.Bleed then
		return Bleed.Bleed
	else
		return config.feel(self_15, "Bleed")
	end
end
config.bleedAt = bleedAt

local function bleedShareAt(self_16: string, value: number?) --[[ Line: 609 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local Bleeding = config.get(self_16).Bleeding

	if Bleeding == nil then
		return nil, nil
	else
		return Bleeding.Share * config.bleedAt(self_16, value), Bleeding.Time
	end
end
config.bleedShareAt = bleedShareAt

local function stageOf(WeaponStage: userdata?) --[[ Line: 620 ]]
	if WeaponStage then
		WeaponStage = WeaponStage:GetAttribute("WeaponStage")
	end

	return type(WeaponStage) ~= "number" and 0 or WeaponStage
end
config.stageOf = stageOf

local function stepAt(param_7: string, param_8: number?) --[[ Line: 626 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local v_11 = math.floor(param_8 or 0)
	return config.step(param_7, (math.clamp(v_11, 0, config.maxStage(param_7))))
end

local function firmAt(self_17: string, param_9: number?) --[[ Line: 634 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local v_12 = math.floor(param_9 or 0)
	local Firm = config.step(self_17, (math.clamp(v_12, 0, config.maxStage(self_17))))
	return not (Firm and Firm.Firm) and 0 or Firm.Firm
end
config.firmAt = firmAt

local function drawSpeedAt(self_18: string, param_10: number?) --[[ Line: 641 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local v_13 = math.floor(param_10 or 0)
	local Draw = config.step(self_18, (math.clamp(v_13, 0, config.maxStage(self_18))))
	return (not Draw or (not Draw.Draw or Draw.Draw <= 0)) and 1 or Draw.Draw
end
config.drawSpeedAt = drawSpeedAt

local state_table = {
	["RunService"] = true,
	["require"] = true,
	["Bleeding"] = true
}
local entryTable = {}

local function twoStepAt(self_19: string, param_11: number?) --[[ Line: 655 ]]
	--[[
	Upvalues:
		[1] = config
		[2] = entryTable
		[3] = state_table
	--]]
	local TwoStep = config.get(self_19).TwoStep
	local value_2 = config.drawSpeedAt(self_19, param_11)

	if TwoStep == nil or value_2 == 1 then
		return TwoStep
	end

	local v_14 = config.get(self_19).Key .. "x" .. tostring(value_2)
	local flag_11 = entryTable[v_14]

	if flag_11 == nil then
		local stateTableState = {
			["GetAttribute"] = nil,
			["__index"] = function(self_20, key) --[[ Line: 665 ]]
				--[[
				Upvalues:
					[1] = TwoStep
					[2] = state_table
					[3] = value_2
				--]]
				local value_3 = TwoStep[key]

				if state_table[key] and type(value_3) == "number" then
					return value_3 / value_2
				else
					return value_3
				end
			end
		}
		flag_11 = setmetatable({}, stateTableState)
		entryTable[v_14] = flag_11
	end

	return flag_11
end
config.twoStepAt = twoStepAt

local function slideOf(self_21: userdata?) --[[ Line: 679 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local value_4 = config.of(self_21)
	return config.feel(value_4, "Slide") * config.drawSpeedAt(value_4, config.stageOf(self_21))
end
config.slideOf = slideOf

local function dashRecharge(self_22: userdata?) --[[ Line: 688 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local v_15 = config.of(self_22)
	local v_16 = config.stageOf(self_22)
	local value_5 = math.floor(v_16 or 0)
	local DashRegen = config.step(v_15, (math.clamp(value_5, 0, config.maxStage(v_15))))
	value_5 = config.feel(v_15, "DashRecharge")

	if DashRegen and DashRegen.DashRegen then
		value_5 = value_5 / (1 + DashRegen.DashRegen)
	end

	return value_5
end
config.dashRecharge = dashRecharge

local function rewardsAt(self_23: string, param_12: number?) --[[ Line: 703 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	if config.get(self_23).Restore == nil then
		return nil
	end

	local v_17 = math.floor(param_12 or 0)
	local PoiseRegen = config.step(self_23, (math.clamp(v_17, 0, config.maxStage(self_23))))
	return {
		["DevMenu"] = nil,
		["releasedFor"] = 0,
		["Weapon"] = nil,
		["of"] = nil,
		["Feel"] = 0,
		["type"] = 0,
		["number"] = nil,
		["DashCharges"] = not (PoiseRegen and PoiseRegen.Dashes) and 1 or PoiseRegen.Dashes,
		["PoiseRegenBonus"] = not (PoiseRegen and PoiseRegen.PoiseRegen) and 0 or PoiseRegen.PoiseRegen,
		["QuickWipe"] = (config.get(self_23).Feel or {}).QuickWipe == 1,
		["PoiseTough"] = not (PoiseRegen and PoiseRegen.PoiseTough) and 0 or PoiseRegen.PoiseTough
	}
end
config.rewardsAt = rewardsAt

return config
