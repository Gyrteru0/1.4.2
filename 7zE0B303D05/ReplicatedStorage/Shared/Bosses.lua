-- [[ game.ReplicatedStorage.Shared.Bosses ]]
-- Decompiled with x2125.xyz
local EVENTSTable = {}
local config = {
	["StandTime"] = nil,
	["Halloween2026"] = {
		["Name"] = require(script.Parent.Lang).mark("Pumpkin Samurai"),
		["Quest"] = "PumpkinSamurai",
		["Ryo"] = 1000,
		["XP"] = 500,
		["Spins"] = 10,
		["Drops"] = {
			{
				["Item"] = "Sword.BlueMoon",
				["dropOf"] = 0.3333333333333333
			},
			{
				["Item"] = "Blood.Acid",
				["dropOf"] = 0.3333333333333333
			}
		},
		["Rank"] = 10,
		["Blade"] = {
			["Pumpkin Samurai"] = true
		},
		["Look"] = {
			["Ryo"] = "None",
			["Spins"] = "Black",
			["Blood.Acid"] = "Yoroi",
			["BlueMuramasa"] = "Pumpkin",
			["Hair"] = "Black",
			["None"] = "Smile"
		},
		["Body"] = "Black",
		["Skill"] = 1,
		["Knobs"] = {
			["Pumpkin"] = 0.33,
			["Face"] = 0.9,
			["Look"] = 0.85,
			["Skill"] = 0.32,
			["GuardChance"] = 0.6,
			["WindUp"] = 0.675,
			["DodgeChance"] = 0.9,
			["PunishWipe"] = 0.63,
			["DashBackChance"] = 0.54,
			["Knobs"] = 200
		},
		["Solo"] = {
			["Pumpkin"] = 0.7,
			["PunishWipe"] = 0.35,
			["DashBackChance"] = 0.3,
			["WindUp"] = 0.4,
			["Shallow"] = 0.5,
			["Face"] = 1,
			["Look"] = 0.95,
			["Skill"] = 0.3,
			["GuardChance"] = 0.55,
			["DodgeChance"] = 1
		},
		["Hunts"] = true,
		["Blood"] = 50000,
		["CrowdFrom"] = 2,
		["CrowdWalk"] = 1.35,
		["Unseverable"] = true,
		["HitLoss"] = {
			["Dashes"] = 40,
			["RestAfter"] = 80,
			["RegenDelay"] = 150,
			["HealOnHit"] = 100,
			["Decor"] = 300,
			["Marker"] = 600
		},
		["BloodColour"] = Color3.fromRGB(80, 255, 96),
		["CutStrength"] = 2,
		["PoiseToughness"] = 0.7,
		["Walk"] = 0,
		["Turn"] = 35,
		["Dashes"] = 5,
		["RespawnTime"] = 60,
		["RestAfter"] = 30,
		["WakeWithin"] = 80,
		["RegenDelay"] = 5,
		["RegenRate"] = 0,
		["HealOnHit"] = 200,
		["Decor"] = { "DeadTrees" },
		["Mist"] = Color3.fromRGB(214, 206, 226),
		["Marker"] = Color3.fromRGB(255, 136, 30),
		["Music"] = 127648968320882,
		["MusicVolume"] = 1,
		["Breaker"] = {
			[119] = 10,
			[121] = 30,
			[123] = 110,
			[125] = 0.55,
			[126] = 0.5,
			[127] = 24,
			[129] = 0.15,
			[131] = 0.35,
			[132] = 0.25,
			[134] = 0.45,
			[136] = 1,
			[137] = 0.14,
			[139] = 1.75,
			[141] = 0.45,
			[142] = 30,
			[143] = 60,
			[145] = 150,
			[146] = 0.8
		}
	}
}
EVENTSTable.EVENTS = config

for index, entry in EVENTSTable.EVENTS do
	entry.Event = index
end

local function forEvent(self: string?) --[[ Line: 287 ]]
	--[[
	Upvalues:
		[1] = EVENTSTable
	--]]
	if self then
		return EVENTSTable.EVENTS[self]
	else
		return nil
	end
end
EVENTSTable.forEvent = forEvent

local function breakerPose(self_2, value: number) --[[ Line: 296 ]]
	if value < 0 or self_2.StandAt + self_2.StandTime <= value then
		return 0, 0, 0
	end

	local function ease(value_2: number, value_3: number) --[[ Line: 300 ]]
		--[[
		Upvalues:
			[1] = value
		--]]
		local v_1 = (value - value_2) / value_3
		local value_4 = math.clamp(v_1, 0, 1)
		return value_4 * value_4 * (3 - value_4 * 2)
	end

	local v_2 = (value - self_2.StandAt) / self_2.StandTime
	local value_5 = math.clamp(v_2, 0, 1)
	local value_6 = 1 - value_5 * value_5 * (3 - value_5 * 2)
	local v_3 = (value - (self_2.SmashAt - self_2.SmashTime)) / self_2.SmashTime
	local value_7 = math.clamp(v_3, 0, 1)
	local v_4 = (value - self_2.KneelAt) / self_2.KneelTime
	local value_8 = math.clamp(v_4, 0, 1)
	local v_5 = value_8 * value_8 * (3 - value_8 * 2) * value_6
	local v_6 = (value - self_2.RaiseAt) / self_2.RaiseTime
	local value_9 = math.clamp(v_6, 0, 1)
	return v_5, value_9 * value_9 * (3 - value_9 * 2) * value_6, value_7 * value_7
end
EVENTSTable.breakerPose = breakerPose

local function dropOf(self_3: string) --[[ Line: 311 ]]
	--[[
	Upvalues:
		[1] = EVENTSTable
	--]]
	for index_2, Drops in EVENTSTable.EVENTS do
		for index_3, Chance in Drops.Drops or {} do
			if Chance.Item ~= self_3 then
				continue
			end

			return Drops, Chance.Chance
		end
	end

	return nil, nil
end
EVENTSTable.dropOf = dropOf

return EVENTSTable
