-- [[ game.ReplicatedStorage.Shared.Economy ]]
-- Decompiled with x2125.xyz
local config = {
	["NAME"] = "RYŌ",
	["SYMBOL"] = "両",
	["Earn"] = {
		["max"] = 15,
		["tostring"] = 5,
		["reverse"] = 5,
		["gsub"] = 40,
		["%1,"] = 250,
		[""] = 1000,
		[" "] = 0.1,
		["RYŌ"] = 5
	},
	["Spins"] = {
		{
			["Kill"] = 1,
			["DummyKill"] = 25
		},
		{
			["Kill"] = 10,
			["DummyKill"] = 225
		},
		{
			["Kill"] = 100,
			["DummyKill"] = 2250
		}
	},
	["Boost"] = {
		["Minutes"] = 30,
		["Boost"] = 2,
		["DummyKill"] = 1000
	},
	["ryoScale"] = function(param: (...any) -> ...any) --[[ Line: 86 ]]
		return param("DoubleRyo") and 2 or 1
	end,
	["format"] = function(value: number) --[[ Line: 91 ]]
		--[[
		Upvalues:
			[1] = config
		--]]
		local v_1 = math.max(value, 0) + 0.5
		local v_2 = math.floor(v_1)
		local v_3 = tostring(v_2)
		v_2 = string.reverse((string.gsub(string.reverse(v_3), "(%d%d%d)", "%1,")))
		v_3 = string.gsub(v_2, "^,", "")
		return config.SYMBOL .. " " .. v_3
	end
}
return config
