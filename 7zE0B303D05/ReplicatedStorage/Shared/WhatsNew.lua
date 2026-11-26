-- [[ game.ReplicatedStorage.Shared.WhatsNew ]]
-- Decompiled with x2125.xyz
local Outfits = require(script.Parent.Outfits)
local DrawStyles = require(script.Parent.DrawStyles)
local Shop = require(script.Parent.Shop)
local Weapons = require(script.Parent.Weapons)
local Christmas = require(script.Parent.Christmas)
local config = {
	["ITEMS"] = {
		{
			["looks"] = "DrawStyle.Tachi",
			["lookPlace"] = "Character.Loadout",
			["Weapon"] = "1.4.0"
		},
		{
			["looks"] = "Pass.Shamisen",
			["lookPlace"] = "Shop.Boosts",
			["Weapon"] = "1.3.8"
		},
		{
			["looks"] = "Setting.AIM DOT",
			["lookPlace"] = "Settings.Interface",
			["Weapon"] = "1.3.9"
		},
		{
			["looks"] = "Setting.TOUCH SENSITIVITY",
			["lookPlace"] = "Settings.Sensitivity",
			["Weapon"] = "1.3.9",
			["math"] = true
		},
		{
			["looks"] = "Setting.OTHERS\' SHAMISEN",
			["lookPlace"] = "Settings.Sound",
			["Weapon"] = "1.3.9"
		},
		{
			["looks"] = "Setting.1V1 REQUESTS",
			["lookPlace"] = "Settings.Interface",
			["Weapon"] = "1.3.9"
		},
		{
			["looks"] = "Setting.CHAT SIZE",
			["lookPlace"] = "Settings.Interface",
			["Weapon"] = "1.3.9"
		},
		{
			["looks"] = "Setting.CHAT TEXT SIZE",
			["lookPlace"] = "Settings.Interface",
			["Weapon"] = "1.3.9"
		},
		{
			["looks"] = "Setting.DRAW SENSITIVITY",
			["lookPlace"] = "Settings.Sensitivity",
			["Weapon"] = "1.4.0"
		},
		{
			["looks"] = "Setting.GRAPHICS",
			["lookPlace"] = "Settings.Graphics",
			["Weapon"] = "1.4.0"
		},
		{
			["looks"] = "Setting.RESET TO DEFAULTS",
			["lookPlace"] = "Settings",
			["Weapon"] = "1.4.1"
		},
		{
			["looks"] = "Setting.SEE THROUGH BODY",
			["lookPlace"] = "Settings.Camera",
			["Weapon"] = "1.4.1"
		},
		{
			["looks"] = "Setting.OCTAVE / LET RING",
			["lookPlace"] = "Settings.Shamisen",
			["Weapon"] = "1.4.2",
			["Amount"] = true,
			["Id"] = "Shamisen"
		},
		{
			["looks"] = "Setting.BOTS",
			["lookPlace"] = "Settings.PrivateServer",
			["Weapon"] = "1.4.2",
			["Character"] = true
		},
		{
			["looks"] = "Setting.TEXT SIZE",
			["lookPlace"] = "Settings.Interface",
			["Weapon"] = "1.4.2"
		},
		{
			["looks"] = "Setting.BRIGHTNESS",
			["lookPlace"] = "Settings.Graphics",
			["Weapon"] = "1.4.1"
		},
		{
			["looks"] = "Hair.LowBun",
			["lookPlace"] = "Character.Hair",
			["Weapon"] = "1.4.0"
		},
		{
			["looks"] = "Hair.ShortTail",
			["lookPlace"] = "Character.Hair",
			["Weapon"] = "1.4.0"
		},
		{
			["looks"] = "Hair.LowPonytail",
			["lookPlace"] = "Character.Hair",
			["Weapon"] = "1.4.0"
		},
		{
			["looks"] = "Hair.FlowerBun",
			["lookPlace"] = "Character.Hair",
			["Weapon"] = "1.4.0"
		},
		{
			["looks"] = "Hair.Kanzashi",
			["lookPlace"] = "Character.Hair",
			["Weapon"] = "1.4.0"
		},
		{
			["looks"] = "Hair.Hime",
			["lookPlace"] = "Character.Hair",
			["Weapon"] = "1.4.0"
		},
		{
			["looks"] = "Hair.Veiled",
			["lookPlace"] = "Character.Hair",
			["Weapon"] = "1.4.0"
		},
		{
			["looks"] = "Face.Stoic",
			["lookPlace"] = "Character.Face",
			["Weapon"] = "1.4.0"
		},
		{
			["looks"] = "Face.RedScar",
			["lookPlace"] = "Character.Face",
			["Weapon"] = "1.4.0"
		},
		{
			["looks"] = "Accessory.Shamisen",
			["lookPlace"] = "Character.Accessory",
			["Weapon"] = "1.3.9"
		}
	},
	["PLACES"] = {
		["Menu"] = {},
		["Character"] = {
			["Settings"] = "Menu",
			["1.4.1"] = true
		},
		["Character.Appearance"] = {
			["Settings"] = "Character"
		},
		["Character.Hair"] = {
			["Settings"] = "Character.Appearance"
		},
		["Character.Outfit"] = {
			["Settings"] = "Character.Appearance"
		},
		["Character.Accessory"] = {
			["Settings"] = "Character.Appearance"
		},
		["Character.Face"] = {
			["Settings"] = "Character.Appearance"
		},
		["Character.Sword"] = {
			["Settings"] = "Character.Appearance"
		},
		["Character.Blood"] = {
			["Settings"] = "Character.Appearance"
		},
		["Character.Effect"] = {
			["Settings"] = "Character.Appearance"
		},
		["Character.Name"] = {
			["Settings"] = "Character"
		},
		["Character.Loadout"] = {
			["Settings"] = "Character"
		},
		["Shop"] = {
			["Settings"] = "Menu",
			["1.4.1"] = true
		},
		["Shop.Items"] = {
			["Settings"] = "Shop"
		},
		["Shop.Boosts"] = {
			["Settings"] = "Shop"
		},
		["Settings"] = {
			["Settings"] = "Menu"
		},
		["Settings.Graphics"] = {
			["Settings"] = "Settings"
		},
		["Settings.Sound"] = {
			["Settings"] = "Settings"
		},
		["Settings.Camera"] = {
			["Settings"] = "Settings"
		},
		["Settings.Controls"] = {
			["Settings"] = "Settings"
		},
		["Settings.Sensitivity"] = {
			["Settings"] = "Settings.Controls"
		},
		["Settings.Interface"] = {
			["Settings"] = "Settings"
		},
		["Settings.Warnings"] = {
			["Settings"] = "Settings.Interface"
		},
		["Settings.AimDot"] = {
			["Settings"] = "Settings.Interface"
		},
		["Settings.Shamisen"] = {
			["Settings"] = "Settings"
		},
		["Settings.PrivateServer"] = {
			["Settings"] = "Settings"
		}
	}
}
local collection = {
	Outfits.HAIR,
	Outfits.HAIR_COLOURS,
	Outfits.OUTFITS,
	Outfits.ACCESSORIES,
	Outfits.FACES,
	Outfits.SWORDS,
	Outfits.BLOODS,
	Outfits.EFFECTS
}
local state_table = {
	["Character.Appearance"] = "Character.Hair",
	["Character.Outfit"] = "Character.Hair",
	["Character.Sword"] = "Character.Outfit",
	["Character.Blood"] = "Character.Accessory",
	["Character.Effect"] = "Character.Face",
	["Character.Name"] = "Character.Sword",
	["Shop.Items"] = "Character.Blood",
	["Settings.Controls"] = "Character.Effect"
}
local entry = {}

for index, Id in config.ITEMS do
	entry[Id.Id] = Id
end

local function listed(self: string) --[[ Line: 163 ]]
	--[[
	Upvalues:
		[1] = entry
	--]]
	return entry[self]
end
config.listed = listed

local function placesOf(self_2: string) --[[ Line: 168 ]]
	--[[
	Upvalues:
		[1] = entry
	--]]
	local In = entry[self_2]

	if In == nil then
		return {}
	end

	return type(In.In) ~= "table" and { In.In } or In.In
end
config.placesOf = placesOf

local function under(p_1: string, flag: string) --[[ Line: 177 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	while p_1 do
		if p_1 == flag then
			return true
		end

		local Under = config.PLACES[p_1]

		if Under then
			p_1 = Under.Under
		else
			p_1 = nil
		end
	end

	return false
end
config.under = under

local function looks() --[[ Line: 190 ]]
	--[[
	Upvalues:
		[1] = collection
	--]]
	local v_2 = {}

	for index_2, collection_2 in collection do
		for index_3, collection_3 in collection_2 do
			table.insert(v_2, collection_3)
		end
	end

	return v_2
end
config.looks = looks

local function lookPlace(self_3) --[[ Line: 201 ]]
	--[[
	Upvalues:
		[1] = state_table
	--]]
	return state_table[self_3.Kind]
end
config.lookPlace = lookPlace

local function available(self_4, param: number?, param_2) --[[ Line: 209 ]]
	--[[
	Upvalues:
		[1] = Christmas
		[2] = Weapons
		[3] = Outfits
	--]]
	if Christmas.hides(self_4) then
		return false
	elseif self_4.Weapon and not Weapons.released(self_4.Weapon) then
		return false
	else
		return Outfits.unlocked(self_4, param, param_2) or Outfits.forSaleAt(self_4, param)
	end
end
config.available = available

local function isNew(self_5: string, param_3: number?, param_4) --[[ Line: 222 ]]
	--[[
	Upvalues:
		[1] = entry
		[2] = Outfits
		[3] = state_table
		[4] = config
	--]]
	if entry[self_5] then
		return true
	end

	local Kind = Outfits.byKey(self_5)
	local flag_2

	if Kind == nil or state_table[Kind.Kind] == nil then
		flag_2 = false
	else
		flag_2 = config.available(Kind, param_3, param_4)
	end

	return flag_2
end
config.isNew = isNew

local function keeps(self_6) --[[ Line: 233 ]]
	--[[
	Upvalues:
		[1] = entry
		[2] = Outfits
	--]]
	local flag_3

	if type(self_6) == "string" then
		flag_3 = entry[self_6] ~= nil and true or Outfits.byKey(self_6) ~= nil
	else
		flag_3 = false
	end

	return flag_3
end
config.keeps = keeps

local function baseline(self_7: number?, flag_4) --[[ Line: 239 ]]
	--[[
	Upvalues:
		[1] = config
		[2] = Outfits
		[3] = entry
	--]]
	local v_3 = {}

	for index_4, entry_2 in config.looks() do
		local flag_5 = Outfits.keyOf(entry_2)

		if entry[flag_5] ~= nil or not config.available(entry_2, self_7, flag_4) then
			continue
		end

		table.insert(v_3, flag_5)
	end

	return v_3
end
config.baseline = baseline

local function laterThan(flag_6: string?, param_5: string) --[[ Line: 255 ]]
	if type(flag_6) ~= "string" then
		return false
	end

	local entryTable = string.split(flag_6, ".")
	local entryState = string.split(param_5, ".")
	local v_4 = #entryTable
	local v_5 = #entryState

	for index_5 = 1, math.max(v_4, v_5) do
		local flag_7 = tonumber(entryTable[index_5]) or 0
		local flag_8 = tonumber(entryState[index_5]) or 0

		if flag_7 == flag_8 then
			continue
		end

		return flag_8 < flag_7
	end

	return false
end

local function afterDots(param_6: string) --[[ Line: 271 ]]
	--[[
	Upvalues:
		[1] = entry
		[2] = laterThan
	--]]
	local Since = entry[param_6]
	local flag_9

	if Since == nil then
		flag_9 = false
	else
		flag_9 = laterThan(Since.Since, "1.3.7")
	end

	return flag_9
end

local function signature(collection_4) --[[ Line: 278 ]]
	table.sort(collection_4)

	for index_6, collection_5 in collection_4 do
		for index_7 = 1, #collection_5 do
			local value = (value * 33 + string.byte(collection_5, index_7)) % 4294967296
		end

		local value = (value * 33 + 59) % 4294967296
	end

	return string.format("%d:%08x", #collection_4, 5381)
end

local function characterKeys() --[[ Line: 291 ]]
	--[[
	Upvalues:
		[1] = config
		[2] = Weapons
		[3] = Christmas
		[4] = Outfits
		[5] = entry
		[6] = laterThan
		[7] = DrawStyles
	--]]
	local v_6 = {}
	local Since_2, Since_3

	for index_8, Weapon in config.looks() do
		if Weapon.Weapon ~= nil and not Weapons.released(Weapon.Weapon) or (Christmas.hides(Weapon) or Weapon.Only == "Secret") then
			continue
		end

		Since_2 = entry[Outfits.keyOf(Weapon)]

		if Since_2 == nil then
			Since_3 = false
		else
			Since_3 = laterThan(Since_2.Since, "1.3.7")
		end

		if not Since_3 then
			table.insert(v_6, Outfits.keyOf(Weapon))
		end
	end

	for index_9, Key in DrawStyles.STYLES do
		if not DrawStyles.shown(Key) then
			continue
		end

		Since_3 = entry[DrawStyles.ownedKey(Key.Key)]

		if Since_3 == nil then
			Since_2 = false
		else
			Since_2 = laterThan(Since_3.Since, "1.3.7")
		end

		if not Since_2 then
			table.insert(v_6, DrawStyles.ownedKey(Key.Key))
		end
	end

	return v_6
end

local function shopKeys() --[[ Line: 307 ]]
	--[[
	Upvalues:
		[1] = Outfits
		[2] = entry
		[3] = laterThan
		[4] = Shop
	--]]
	local v_7 = {}
	local Since_4, Since_5

	for index_10, Product in Outfits.ownable() do
		if not (Product.Ryo or Product.Product) or Product.Only ~= nil then
			continue
		end

		Since_4 = entry[Outfits.keyOf(Product)]

		if Since_4 == nil then
			Since_5 = false
		else
			Since_5 = laterThan(Since_4.Since, "1.3.7")
		end

		if not Since_5 then
			table.insert(v_7, Outfits.keyOf(Product))
		end
	end

	for index_11, Key_2 in Shop.Passes do
		Since_5 = entry["Pass." .. Key_2.Key]

		if Since_5 == nil then
			Since_4 = false
		else
			Since_4 = laterThan(Since_5.Since, "1.3.7")
		end

		if Since_4 then
			continue
		end

		Since_4 = "Pass." .. Key_2.Key
		table.insert(v_7, Since_4)
	end

	for index_12, OffSale in Shop.Products do
		if OffSale.OffSale then
			continue
		end

		Since_4 = "Product." .. OffSale.Kind .. "." .. (OffSale.Amount or OffSale.Id)
		table.insert(v_7, Since_4)
	end

	return v_7
end

local function character() --[[ Line: 328 ]]
	--[[
	Upvalues:
		[1] = signature
		[2] = characterKeys
	--]]
	return signature((characterKeys()))
end
config.character = character

local function shop() --[[ Line: 333 ]]
	--[[
	Upvalues:
		[1] = signature
		[2] = shopKeys
	--]]
	return signature((shopKeys()))
end
config.shop = shop

local function carriedOver(self_8, flag_10) --[[ Line: 340 ]]
	--[[
	Upvalues:
		[1] = config
		[2] = characterKeys
		[3] = shopKeys
	--]]
	local v_8 = {}
	local flag_11

	if type(self_8) == "string" then
		flag_11 = self_8 == config.character()
	else
		flag_11 = false
	end

	local flag_12

	if type(flag_10) == "string" then
		flag_12 = flag_10 == config.shop()
	else
		flag_12 = false
	end

	local entryData = {}
	local entry_3 = {}

	if flag_11 then
		for index_13, entry_4 in characterKeys() do
			entryData[entry_4] = true
		end
	end

	if flag_12 then
		for index_14, entry_5 in shopKeys() do
			entry_3[entry_5] = true
		end
	end

	for index_15, Id_2 in config.ITEMS do
		for index_16, entry_6 in config.placesOf(Id_2.Id) do
			if not (entryData[Id_2.Id] and config.under(entry_6, "Character") or entry_3[Id_2.Id] and config.under(entry_6, "Shop")) then
				continue
			end

			table.insert(v_8, Id_2.Id)
			break
		end
	end

	return v_8
end
config.carriedOver = carriedOver

return config
