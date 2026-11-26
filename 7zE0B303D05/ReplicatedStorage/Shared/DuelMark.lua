-- [[ game.ReplicatedStorage.Shared.DuelMark ]]
-- Decompiled with x2125.xyz
local state_table = {
	["RED"] = Color3.fromRGB(188, 34, 40),
	["OUTLINE"] = Color3.fromRGB(24, 24, 22),
	["PICTURE"] = "DuelMark",
	["TEXT"] = "決闘",
	["PAD"] = 4,
	["visible"] = function(X: userdata) --[[ Line: 42 ]]
		--[[
		Upvalues:
			[1] = state_table
		--]]
		return Vector2.new((X.X - 2 * state_table.PAD) / X.X, (X.Y - 2 * state_table.PAD) / X.Y)
	end,
	["fights"] = function(Duel: userdata) --[[ Line: 47 ]]
		return type(Duel:GetAttribute("Duel")) == "string"
	end,
	["isDueling"] = function(Duel_2: userdata) --[[ Line: 52 ]]
		return type(Duel_2:GetAttribute("Duel")) == "string"
	end
}
return state_table
