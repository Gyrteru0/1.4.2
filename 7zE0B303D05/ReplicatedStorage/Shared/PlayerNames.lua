-- [[ game.ReplicatedStorage.Shared.PlayerNames ]]
-- Decompiled with x2125.xyz
local mark = require(script.Parent.Lang).mark
local config = {
	["STYLES"] = { "Nickname", "Account", "Both" },
	["DEFAULT"] = "Nickname",
	["NAMES"] = {
		["both"] = nil,
		["Account"] = nil,
		["Both"] = nil,
		["Nickname"] = mark("NICKNAME"),
		["Account"] = mark("ACCOUNT NAME"),
		["Both"] = mark("NICKNAME (@ACCOUNT NAME)")
	},
	["CHAT_COLOURS"] = { "Rarity", "Roblox" },
	["CHAT_COLOUR_DEFAULT"] = "Rarity",
	["CHAT_COLOUR_NAMES"] = {
		["require"] = nil,
		["script"] = nil,
		["Rarity"] = mark("BY RARITY"),
		["Roblox"] = mark("ROBLOX DEFAULT")
	},
	["clean"] = function(flag) --[[ Line: 64 ]]
		--[[
		Upvalues:
			[1] = config
		--]]
		if type(flag) == "string" and config.NAMES[flag] then
			return flag
		else
			return config.DEFAULT
		end
	end
}

local function both(flag_2: string?, flag_3: string?) --[[ Line: 69 ]]
	if type(flag_2) ~= "string" or flag_2 == "" then
		flag_2 = nil
	end

	if type(flag_3) ~= "string" or flag_3 == "" then
		flag_3 = nil
	end

	return flag_2 or (flag_3 or ""), flag_3 or (flag_2 or "")
end

local function text(self: string?, flag_4: string?, param: string?) --[[ Line: 75 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	if type(self) ~= "string" or self == "" then
		self = nil
	end

	if type(flag_4) ~= "string" or flag_4 == "" then
		flag_4 = nil
	end

	local self_2 = self or (flag_4 or "")
	local flag_5 = flag_4 or (self or "")
	local flag_6 = config.clean(param)

	if flag_5 == "" then
		return ""
	elseif flag_6 == "Account" then
		return flag_5
	elseif flag_6 == "Both" then
		return self_2 .. " (@" .. flag_5 .. ")"
	else
		return self_2
	end
end
config.text = text

local function inBrackets(self_3: string?, flag_7: string?, flag_8: string?) --[[ Line: 88 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local self_4

	if type(self_3) == "string" and self_3 ~= "" then
		self_4 = self_3
	else
		self_4 = nil
	end

	local flag_9

	if type(flag_7) == "string" and flag_7 ~= "" then
		flag_9 = flag_7
	else
		flag_9 = nil
	end

	local self_5 = self_4 or (flag_9 or "")
	local flag_10 = flag_9 or (self_4 or "")

	if flag_10 == "" or config.clean(flag_8) ~= "Both" then
		return config.text(self_3, flag_7, flag_8)
	else
		return self_5 .. " @" .. flag_10
	end
end
config.inBrackets = inBrackets

local function after(self_6: string, param_2: string?, param_3: string?, param_4: string?) --[[ Line: 96 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local flag_11 = config.inBrackets(param_2, param_3, param_4)

	if self_6 == "" then
		return config.text(param_2, param_3, param_4)
	elseif flag_11 == "" then
		return self_6
	else
		return self_6 .. " (" .. flag_11 .. ")"
	end
end
config.after = after

return config
