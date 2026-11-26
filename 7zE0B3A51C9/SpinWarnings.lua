-- [[ game.StarterPlayer.StarterPlayerScripts.Client.SpinWarnings ]]
-- Decompiled with x2125.xyz
local Shared = game:GetService("ReplicatedStorage"):WaitForChild("Shared")
local Lang = require(Shared.Lang)
local Names = require(Shared.Names)
local ConfirmBox = require(script.Parent.ConfirmBox)
local Language = require(script.Parent.Language)
local UIState = require(script.Parent.UIState)
local t = Language.t
local color = Color3.fromRGB(26, 24, 22)
local worthTable = {}

local function rarityRank(flag: string) --[[ Line: 66 ]]
	--[[
	Upvalues:
		[1] = Names
	--]]
	for index, Name in Names.RARITIES do
		if Name.Name ~= flag then
			continue
		end

		return index
	end

	return 0
end

for index_2, Name_2 in Names.RARITIES do
	if Name_2.Name ~= "Legendary" then
		continue
	end

	break
end

local index_2 = 0

for index_3, Name_3 in Names.RARITIES do
	if Name_3.Name ~= "Exotic" then
		continue
	end

	local function rank(flag_2: string?) --[[ Line: 79 ]]
		--[[
		Upvalues:
			[1] = Names
		--]]
		local Rarity

		if flag_2 then
			Rarity = Names.get(flag_2)
		else
			Rarity = nil
		end

		if not Rarity then
			return 0
		end

		local Rarity_2 = Rarity.Rarity

		for index_4, Name_4 in Names.RARITIES do
			if Name_4.Name ~= Rarity_2 then
				continue
			end

			return index_4
		end

		return 0
	end

	local function named(param: string) --[[ Line: 85 ]]
		--[[
		Upvalues:
			[1] = Names
			[2] = Lang
			[3] = t
			[4] = color
		--]]
		local Rarity_3 = Names.get(param)
		local v_1 = not Rarity_3 and "" or Lang.upper(t(Rarity_3.Rarity))
		Rarity_3 = Names.colourOf(param):Lerp(color, 0.4)
		local v_2 = string.format("%s (%s)", string.upper(param), v_1)
		v_1 = string.gsub(v_2, "&", "&amp;")
		v_2 = string.gsub(v_1, "<", "&lt;")
		v_1 = string.gsub(v_2, ">", "&gt;")
		return string.format("<font color=\"#%s\">%s</font>", Rarity_3:ToHex(), v_1)
	end

	local function listed(entityState) --[[ Line: 97 ]]
		--[[
		Upvalues:
			[1] = named
		--]]
		local v_3 = {}
		local v_4 = #entityState

		for index_5 = 1, math.min(v_4, 3) do
			table.insert(v_3, named(entityState[index_5]))
		end

		return table.concat(v_3, " · ")
	end

	local function worth(self, flag_3: string?, param_2) --[[ Line: 105 ]]
		--[[
		Upvalues:
			[1] = UIState
			[2] = Names
			[3] = index_3
			[4] = index_2
		--]]
		local v_5 = param_2 or UIState.Settings

		if flag_3 then
			v_5 = Names.get(flag_3)
		else
			v_5 = nil
		end

		if not v_5 then
		end

		local v_6 = v_5.Rarity

		for index_6, Name_5 in Names.RARITIES do
			if Name_5.Name == v_6 then
			end
		end

		local index_6 = 0
		local v_7
		local v_5, v_7, v_6 = self, nil, nil
		local v_8 = {}
		local flag_4 = false
		local v_9 = {}
		local v_10, v_11
		v_10, v_9 = v_5(v_7, v_11)
if v_10 ~= nil then
	v_11 = v_10
end
	end
	worthTable.worth = worth

	local function ask(self_2: string, param_3, param_4: string?) --[[ Line: 132 ]]
		--[[
		Upvalues:
			[1] = worthTable
			[2] = t
			[3] = listed
			[4] = ConfirmBox
			[5] = Names
			[6] = index_3
		--]]
		local value, v_12 = worthTable.worth(param_3, param_4)

		if #value == 0 then
			return true
		end

		if #value > 3 then
			local v_15 = t("{names} and {count} more will be lost.", {
				["rarityRank"] = nil,
				["get"] = nil,
				["names"] = listed(value),
				["count"] = #value - 3
			})
		else
			local v_15 = t("{names} will be lost.", {
				["rarityRank"] = nil,
				["names"] = listed(value)
			})
		end

		if not ConfirmBox.ask(self_2, v_15, true) then
			return false
		end

		if not v_12 then
			return true
		end

		local v_15, v_16
		local v_12, v_15, v_16 = value, nil, nil
		v_16 = {}
	end
	worthTable.ask = ask

	return worthTable
end

local index_3 = 0
return
