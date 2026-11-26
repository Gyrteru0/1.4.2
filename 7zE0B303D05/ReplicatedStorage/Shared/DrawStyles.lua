-- [[ game.ReplicatedStorage.Shared.DrawStyles ]]
-- Decompiled with x2125.xyz
local HttpService = game:GetService("HttpService")
local mark = require(script.Parent.Lang).mark
local Weapons = require(script.Parent.Weapons)
local config = {
	["STYLES"] = {
		{
			["Owned"] = "Single",
			["type"] = nil,
			["string"] = nil,
			["JSONDecode"] = nil,
			["pcall"] = 1,
			["Name"] = mark("KATANA: SINGLE"),
			["Text"] = mark("One katana at the left hip."),
			["Short"] = mark("One katana at the left hip.")
		},
		{
			["Owned"] = "Dual",
			["type"] = nil,
			["string"] = nil,
			["JSONDecode"] = nil,
			["pcall"] = 2,
			["shown"] = "DualWield",
			["clean"] = 20000,
			["Name"] = mark("KATANA: DUAL"),
			["Text"] = mark("A katana at each hip, drawn together, one in each hand."),
			["Short"] = mark("A katana at each hip, one in each hand.")
		},
		{
			["Owned"] = "Iai",
			["type"] = nil,
			["string"] = nil,
			["JSONDecode"] = nil,
			["pcall"] = 1,
			["shown"] = "Iai",
			["clean"] = 30000,
			["Name"] = mark("KATANA: IAI"),
			["Text"] = mark("Draw-cuts only. High risk, high reward: cuts through blades, but a miss can be parried. Longer dash, faster draw. On a kill: poise back and a faster sheathe."),
			["Short"] = mark("Draw-cuts only. High risk, high reward: cuts through blades, but a miss can be parried. Longer dash, faster draw. On a kill: poise back and a faster sheathe.")
		},
		{
			["Owned"] = "Tachi",
			["type"] = nil,
			["string"] = nil,
			["JSONDecode"] = nil,
			["pcall"] = 1,
			["Text"] = "Tachi",
			["Short"] = true,
			["KATANA: SINGLE"] = nil,
			["Name"] = mark("TACHI"),
			["Text"] = mark("The older, longer sword, slung edge down at your hip. Slower and heavier than the katana: its hits take more poise and bleed more."),
			["Short"] = mark("Longer and heavier than the katana: slower, but its hits take more poise and bleed more."),
			["Riddle"] = mark("Crimson rime. A keening at vespers. Kindled steel unsheathes me.")
		},
		{
			["Owned"] = "TachiOne",
			["type"] = nil,
			["string"] = nil,
			["JSONDecode"] = nil,
			["pcall"] = 1,
			["Text"] = "Tachi",
			["shown"] = "TachiOneHand",
			["clean"] = 30000,
			["KATANA: IAI"] = "Tachi",
			["Draw-cuts only. High risk, high reward: cuts through blades, but a miss can be parried. Longer dash, faster draw. On a kill: poise back and a faster sheathe."] = "Tachi",
			["Tachi"] = true,
			["Name"] = mark("TACHI: ONE HAND"),
			["Text"] = mark("The tachi fought in one hand, the saya carried in the other. Quicker on foot, longer dash. Fast wipe: 1/3 poise back. K swaps sword hand."),
			["Short"] = mark("One hand on the tachi, the saya in the other. Quicker on foot, longer dash. K swaps sword hand.")
		}
	},
	["DEFAULT"] = "Single",
	["oneHanded"] = function(param) --[[ Line: 114 ]]
		--[[
		Upvalues:
			[1] = config
		--]]
		local OneHand = config.get(param)
		local flag

		if OneHand == nil then
			flag = false
		else
			flag = OneHand.OneHand == true
		end

		return flag
	end,
	["get"] = function(flag_2) --[[ Line: 119 ]]
		--[[
		Upvalues:
			[1] = config
		--]]
		for index, Key in config.STYLES do
			if Key.Key ~= flag_2 then
				continue
			end

			return Key
		end

		return nil
	end,
	["isWeapon"] = function(param_2) --[[ Line: 137 ]]
		--[[
		Upvalues:
			[1] = config
		--]]
		local Weapon = config.get(param_2)

		if Weapon == nil then
			return false
		end

		for index_2, Weapon_2 in config.STYLES do
			if Weapon_2.Weapon ~= Weapon.Weapon then
				continue
			end

			return Weapon_2 == Weapon
		end

		return false
	end,
	["forPass"] = function(flag_3: string) --[[ Line: 151 ]]
		--[[
		Upvalues:
			[1] = config
		--]]
		for index_3, Pass in config.STYLES do
			if Pass.Pass ~= flag_3 then
				continue
			end

			return Pass
		end

		return nil
	end,
	["ownedKey"] = function(param_3: string) --[[ Line: 162 ]]
		return "DrawStyle." .. param_3
	end
}
local Owned = nil
local HttpServiceTable = {}

local function ownedOf(param_4: userdata) --[[ Line: 168 ]]
	--[[
	Upvalues:
		[1] = Owned
		[2] = HttpService
		[3] = HttpServiceTable
	--]]
	local Owned_2 = param_4:GetAttribute("Owned")

	if type(Owned_2) ~= "string" then
		return {}
	end

	if Owned_2 ~= Owned then
		local HttpService_2 = HttpService
		local JSONDecode, v_1 = pcall(HttpService.JSONDecode, HttpService_2, Owned_2)
		HttpService_2 = (not JSONDecode or type(v_1) ~= "table") and {} or v_1
		Owned = Owned_2
		HttpServiceTable = HttpService_2
	end

	return HttpServiceTable
end

local function usable(self, flag_4: userdata) --[[ Line: 185 ]]
	--[[
	Upvalues:
		[1] = config
		[2] = Weapons
		[3] = ownedOf
	--]]
	local Weapon_3 = config.get(self)

	if Weapon_3 == nil then
		return false
	elseif Weapon_3.Weapon and not Weapons.releasedFor(Weapon_3.Weapon, flag_4) then
		return false
	elseif Weapon_3.Found then
		return ownedOf(flag_4)[config.ownedKey(Weapon_3.Key)] == true
	else
		return Weapon_3.Pass == nil and Weapon_3.Ryo == nil and true or (Weapon_3.Pass ~= nil and flag_4:GetAttribute(Weapon_3.Pass) == true and true or ownedOf(flag_4)[config.ownedKey(Weapon_3.Key)] == true)
	end
end
config.usable = usable

local function shown(self_2, param_5: userdata?) --[[ Line: 207 ]]
	--[[
	Upvalues:
		[1] = Weapons
	--]]
	return self_2.Weapon == nil and true or Weapons.releasedFor(self_2.Weapon, param_5)
end
config.shown = shown

local function clean(self_3, flag_5: userdata) --[[ Line: 213 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	if config.usable(self_3, flag_5) then
		return self_3
	else
		return config.DEFAULT
	end
end
config.clean = clean

return config
