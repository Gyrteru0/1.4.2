-- [[ game.ReplicatedStorage.Shared.Names ]]
-- Decompiled with x2125.xyz
local Lang = require(script.Parent.Lang)
local mark = require(script.Parent.Lang).mark
local RARITIESTable = {
	["RARITIES"] = {
		{
			["names"] = nil,
			["type"] = 0.50849,
			["isGiven"] = 0,
			["givenStep"] = nil,
			["Name"] = mark("Common"),
			["Colour"] = Color3.fromRGB(196, 190, 178)
		},
		{
			["names"] = nil,
			["type"] = 0.28,
			["isGiven"] = 0.03,
			["givenStep"] = nil,
			["Name"] = mark("Uncommon"),
			["Colour"] = Color3.fromRGB(120, 170, 130)
		},
		{
			["names"] = nil,
			["type"] = 0.14,
			["isGiven"] = 0.03,
			["givenStep"] = nil,
			["Name"] = mark("Rare"),
			["Colour"] = Color3.fromRGB(110, 150, 210)
		},
		{
			["names"] = nil,
			["type"] = 0.065,
			["isGiven"] = 0.04,
			["givenStep"] = nil,
			["Name"] = mark("Epic"),
			["Colour"] = Color3.fromRGB(170, 120, 210)
		},
		{
			["names"] = nil,
			["type"] = 0.006,
			["isGiven"] = 0.05,
			["givenStep"] = nil,
			["Name"] = mark("Legendary"),
			["Colour"] = Color3.fromRGB(214, 40, 48)
		},
		{
			["names"] = nil,
			["type"] = 0.0005,
			["isGiven"] = 0.05,
			["givenStep"] = nil,
			["Name"] = mark("Mythic"),
			["Colour"] = Color3.fromRGB(226, 34, 120)
		},
		{
			["names"] = nil,
			["type"] = 0.00001,
			["isGiven"] = 0.1,
			["givenStep"] = nil,
			["Name"] = mark("Exotic"),
			["Colour"] = Color3.fromRGB(255, 196, 64)
		}
	}
}
local config = {
	["odds"] = nil,
	["Colour"] = nil,
	["Lerp"] = nil,
	["<font color=\"#%s\">%s %s</font>"] = nil,
	["ToHex"] = nil,
	["Walk"] = {
		["Color3"] = nil,
		["fromRGB"] = 1,
		["Label"] = mark("walk speed")
	},
	["Recovery"] = {
		["Color3"] = nil,
		["fromRGB"] = 2,
		["Label"] = mark("poise recovery")
	},
	["Poise"] = {
		["Color3"] = nil,
		["fromRGB"] = 2,
		["Label"] = mark("poise toughness")
	},
	["Stagger"] = {
		["Color3"] = nil,
		["fromRGB"] = 2,
		["Label"] = mark("shorter stagger")
	},
	["Dash"] = {
		["Color3"] = nil,
		["fromRGB"] = 2,
		["Label"] = mark("faster dash recharge")
	}
}
RARITIESTable.STATS = config

local function names(param: string, collection) --[[ Line: 83 ]]
	local v_1 = {}

	for index, collectionTable in collection do
		local state_table = {
			nil,
			["Name"] = nil,
			["Rarity"] = nil,
			["Boosts"] = nil,
			["Name"] = collectionTable[1],
			["Rarity"] = param,
			["Boosts"] = collectionTable[2] or {},
			["Famous"] = collectionTable[3]
		}
		table.insert(v_1, state_table)
	end

	return v_1
end

RARITIESTable.FAMILY = {
	["current"] = nil,
	["FAMILY"] = nil,
	["find"] = nil,
	["Scale"] = nil,
	["gsub"] = nil,
	["%"] = nil,
	["concat"] = nil,
	["Common"] = names("Common", {
		{ "Sato" },
		{ "Suzuki" },
		{ "Takahashi" },
		{ "Tanaka" },
		{ "Watanabe" },
		{ "Ito" },
		{ "Nakamura" },
		{ "Kobayashi" },
		{ "Kato" },
		{ "Yoshida" },
		{ "Yamada" },
		{ "Yamaguchi" },
		{ "Matsumoto" },
		{ "Inoue" },
		{ "Kimura" },
		{ "Hayashi" },
		{ "Shimizu" },
		{ "Yamazaki" },
		{ "Abe" },
		{ "Ikeda" },
		{ "Hashimoto" },
		{ "Ishikawa" },
		{ "Ogawa" },
		{ "Hasegawa" },
		{ "Fujita" },
		{ "Goto" },
		{ "Murakami" },
		{ "Endo" },
		{ "Aoki" },
		{ "Nishimura" }
	}),
	["Uncommon"] = names("Uncommon", {
		{
			"Ota",
			{ "Walk" }
		},
		{
			"Miura",
			{ "Poise" }
		},
		{
			"Okamoto",
			{ "Stagger" }
		},
		{
			"Matsuda",
			{ "Dash" }
		},
		{
			"Nakajima",
			{ "Recovery" }
		},
		{
			"Harada",
			{ "Walk" }
		},
		{
			"Ono",
			{ "Poise" }
		},
		{
			"Tamura",
			{ "Stagger" }
		},
		{
			"Takeuchi",
			{ "Dash" }
		},
		{
			"Kaneko",
			{ "Recovery" }
		},
		{
			"Wada",
			{ "Walk" }
		},
		{
			"Nakano",
			{ "Poise" }
		},
		{
			"Ishii",
			{ "Stagger" }
		},
		{
			"Ueda",
			{ "Dash" }
		},
		{
			"Morita",
			{ "Recovery" }
		},
		{
			"Hara",
			{ "Walk" }
		},
		{
			"Shibata",
			{ "Poise" }
		},
		{
			"Kudo",
			{ "Stagger" }
		},
		{
			"Yokoyama",
			{ "Dash" }
		},
		{
			"Miyazaki",
			{ "Recovery" }
		}
	}),
	["Rare"] = names("Rare", {
		{
			"Shimazu",
			{ "Poise", "Stagger" }
		},
		{
			"Chosokabe",
			{ "Walk", "Dash" }
		},
		{
			"Hojo",
			{ "Recovery", "Poise" }
		},
		{
			"Imagawa",
			{ "Walk", "Recovery" }
		},
		{
			"Asakura",
			{ "Stagger", "Dash" }
		},
		{
			"Azai",
			{ "Walk", "Poise" }
		},
		{
			"Maeda",
			{ "Poise", "Recovery" }
		},
		{
			"Kuroda",
			{ "Dash", "Recovery" }
		},
		{
			"Ii",
			{ "Walk", "Stagger" }
		},
		{
			"Sakakibara",
			{ "Poise", "Dash" }
		},
		{
			"Naoe",
			{ "Recovery", "Stagger" }
		},
		{
			"Katakura",
			{ "Walk", "Dash" }
		},
		{
			"Yamagata",
			{ "Poise", "Stagger" }
		},
		{
			"Baba",
			{ "Walk", "Recovery" }
		},
		{
			"Akechi",
			{ "Dash", "Stagger" }
		},
		{
			"Mogami",
			{ "Poise", "Walk" }
		}
	}),
	["Epic"] = names("Epic", {
		{
			"Hijikata",
			{ "Walk", "Stagger" },
			"Hijikata Toshizo"
		},
		{
			"Okita",
			{ "Walk", "Dash" },
			"Okita Soji"
		},
		{
			"Kondo",
			{ "Poise", "Recovery" },
			"Kondo Isami"
		},
		{
			"Saito",
			{ "Dash", "Stagger" },
			"Saito Hajime"
		},
		{
			"Kamiizumi",
			{ "Recovery", "Walk" },
			"Kamiizumi Nobutsuna"
		},
		{
			"Tsukahara",
			{ "Poise", "Stagger" },
			"Tsukahara Bokuden"
		},
		{
			"Iizasa",
			{ "Recovery", "Poise" },
			"Iizasa Choisai"
		},
		{
			"Yagyu",
			{ "Walk", "Recovery" },
			"Yagyu Munenori"
		},
		{
			"Kawakami",
			{ "Dash", "Walk" },
			"Kawakami Gensai"
		},
		{
			"Sakamoto",
			{ "Stagger", "Recovery" },
			"Sakamoto Ryoma"
		},
		{
			"Sanada",
			{ "Poise", "Dash" },
			"Sanada Yukimura"
		},
		{
			"Honda",
			{ "Poise", "Stagger" },
			"Honda Tadakatsu"
		}
	}),
	["Legendary"] = names("Legendary", {
		{
			"Miyamoto",
			{ "Walk", "Recovery" },
			"Miyamoto Musashi"
		},
		{
			"Sasaki",
			{ "Dash", "Walk" },
			"Sasaki Kojiro"
		},
		{
			"Oda",
			{ "Poise", "Dash" },
			"Oda Nobunaga"
		},
		{
			"Tokugawa",
			{ "Recovery", "Poise" },
			"Tokugawa Ieyasu"
		},
		{
			"Takeda",
			{ "Poise", "Stagger" },
			"Takeda Shingen"
		},
		{
			"Uesugi",
			{ "Recovery", "Stagger" },
			"Uesugi Kenshin"
		},
		{
			"Date",
			{ "Walk", "Dash" },
			"Date Masamune"
		},
		{
			"Minamoto",
			{ "Walk", "Stagger" },
			"Minamoto no Yoshitsune"
		}
	}),
	["Mythic"] = names("Mythic", {
		{
			"Musashi",
			{ "Walk", "Recovery", "Poise" },
			"Miyamoto Musashi"
		},
		{
			"Kojiro",
			{ "Dash", "Walk", "Stagger" },
			"Sasaki Kojiro"
		},
		{
			"Hajime",
			{ "Dash", "Stagger", "Poise" },
			"Saito Hajime"
		},
		{
			"Nobunaga",
			{ "Poise", "Dash", "Recovery" },
			"Oda Nobunaga"
		},
		{
			"Kenshin",
			{ "Recovery", "Stagger", "Walk" },
			"Uesugi Kenshin"
		},
		{
			"Masamune",
			{ "Poise", "Recovery", "Stagger" },
			"Goro Masamune, the greatest swordsmith"
		},
		{
			"Yoshitsune",
			{ "Walk", "Dash", "Recovery" },
			"Minamoto no Yoshitsune"
		},
		{
			"Bokuden",
			{ "Poise", "Stagger", "Dash" },
			"Tsukahara Bokuden"
		},
		{
			"Uchida",
			{ "Dash", "Recovery", "Walk" }
		}
	}),
	["Exotic"] = names("Exotic", {
		{
			"Susanoo",
			{ "Walk", "Poise", "Stagger" },
			"Susanoo, the storm god who slew the serpent Orochi"
		},
		{
			"Hachiman",
			{ "Poise", "Recovery", "Dash" },
			"Hachiman, the god of war and of the samurai"
		},
		{
			"Raijin",
			{ "Dash", "Walk", "Recovery" },
			"Raijin, the god of thunder"
		},
		{
			"Fujin",
			{ "Walk", "Dash", "Stagger" },
			"Fujin, the god of wind"
		},
		{
			"Tsukuyomi",
			{ "Recovery", "Stagger", "Poise" },
			"Tsukuyomi, the god of the moon"
		},
		{
			"Amaterasu",
			{ "Recovery", "Poise", "Walk" },
			"Amaterasu, the goddess of the sun"
		}
	})
}
RARITIESTable.GIVEN = {
	"Akane",
	"Akemi",
	"Akira",
	"Aoi",
	"Arata",
	"Ayame",
	"Chie",
	"Chiyo",
	"Daiki",
	"Daisuke",
	"Eiji",
	"Emi",
	"Fuyumi",
	"Goro",
	"Hana",
	"Hanzo",
	"Haru",
	"Haruka",
	"Haruto",
	"Hayato",
	"Hideo",
	"Hinata",
	"Hiroshi",
	"Hotaru",
	"Ichiro",
	"Isamu",
	"Isao",
	"Izumi",
	"Jin",
	"Jiro",
	"Kaede",
	"Kaito",
	"Kasumi",
	"Kazuki",
	"Kenji",
	"Kenta",
	"Kiku",
	"Kiyoshi",
	"Koharu",
	"Koji",
	"Kotaro",
	"Mai",
	"Makoto",
	"Masaru",
	"Mei",
	"Midori",
	"Minoru",
	"Misaki",
	"Miyuki",
	"Momiji",
	"Nanami",
	"Osamu",
	"Ren",
	"Riku",
	"Rin",
	"Ryota",
	"Ryu",
	"Saburo",
	"Sakura",
	"Sayuri",
	"Shin",
	"Shiro",
	"Shizuka",
	"Shota",
	"Sosuke",
	"Sota",
	"Suzu",
	"Tadashi",
	"Takeru",
	"Takeshi",
	"Takumi",
	"Tatsuya",
	"Tetsu",
	"Tomoe",
	"Toru",
	"Tsubaki",
	"Yui",
	"Yuki",
	"Yumi",
	"Yuto"
}
table.sort(RARITIESTable.GIVEN)
local entry = {}

for index_2, entry_2 in RARITIESTable.GIVEN do
	entry[entry_2] = index_2
end

local function isGiven(self) --[[ Line: 194 ]]
	--[[
	Upvalues:
		[1] = entry
	--]]
	local flag

	if type(self) == "string" then
		flag = entry[self] ~= nil
	else
		flag = false
	end

	return flag
end
RARITIESTable.isGiven = isGiven

local function givenStep(self_2: string?, value: number) --[[ Line: 201 ]]
	--[[
	Upvalues:
		[1] = RARITIESTable
		[2] = entry
	--]]
	local value_2 = #RARITIESTable.GIVEN
	local value_3

	if self_2 then
		value_3 = entry[self_2]
	else
		value_3 = nil
	end

	if value_3 == nil then
		return RARITIESTable.GIVEN[value >= 0 and 1 or value_2]
	else
		return RARITIESTable.GIVEN[(value_3 - 1 + value) % value_2 + 1]
	end
end
RARITIESTable.givenStep = givenStep

local entryTable = {}

for index_3, collection_2 in RARITIESTable.FAMILY do
	for index_4, collection_3 in collection_2 do
		entryTable[collection_3.Name] = collection_3
	end
end

RARITIESTable.RENAMED = {
	["Shizuka"] = "Uchida"
}

local function current(self_3: string) --[[ Line: 227 ]]
	--[[
	Upvalues:
		[1] = RARITIESTable
	--]]
	return RARITIESTable.RENAMED[self_3] or self_3
end
RARITIESTable.current = current

local function get(self_4: string) --[[ Line: 232 ]]
	--[[
	Upvalues:
		[1] = entryTable
		[2] = RARITIESTable
	--]]
	return entryTable[self_4] or entryTable[RARITIESTable.RENAMED[self_4] or ""]
end
RARITIESTable.get = get

local function rarity(self_5: string) --[[ Line: 236 ]]
	--[[
	Upvalues:
		[1] = RARITIESTable
	--]]
	for index_5, Name in RARITIESTable.RARITIES do
		if Name.Name ~= self_5 then
			continue
		end

		return Name
	end

	return nil
end
RARITIESTable.rarity = rarity

local function roll(self_6: userdata, entityState) --[[ Line: 248 ]]
	--[[
	Upvalues:
		[1] = RARITIESTable
	--]]
	local value_4 = self_6:NextNumber()

	for index_6, Chance in RARITIESTable.RARITIES do
		if entityState then
			local ChanceTable = entityState[Chance.Name] or 0
		else
			local ChanceTable = Chance.Chance
		end

		if value_4 < ChanceTable then
			local Chance_2 = Chance
			break
		end

		value_4 = value_4 - ChanceTable
	end

	local ChanceTable = RARITIESTable.FAMILY[RARITIESTable.RARITIES[1].Name]
	return ChanceTable[self_6:NextInteger(1, #ChanceTable)]
end
RARITIESTable.roll = roll

local function reroll(self_7: userdata, flag_2: string?) --[[ Line: 266 ]]
	--[[
	Upvalues:
		[1] = RARITIESTable
	--]]
	local Rarity = RARITIESTable.roll(self_7)

	if Rarity.Name == flag_2 then
		local entryState = RARITIESTable.FAMILY[Rarity.Rarity]

		if #entryState > 1 then
			Rarity = entryState[(table.find(entryState, Rarity) + self_7:NextInteger(0, #entryState - 2)) % #entryState + 1]
		end
	end

	return Rarity
end
RARITIESTable.reroll = reroll

local function boosts(self_8: string?) --[[ Line: 279 ]]
	--[[
	Upvalues:
		[1] = entryTable
		[2] = RARITIESTable
	--]]
	local entryData = {}

	if self_8 then
		self_8 = entryTable[self_8]
	end

	local Amount

	if self_8 then
		Amount = RARITIESTable.rarity(self_8.Rarity)
	else
		Amount = self_8
	end

	if self_8 and Amount then
		for index_7, entry_3 in self_8.Boosts do
			entryData[entry_3] = (entryData[entry_3] or 0) + Amount.Amount * RARITIESTable.STATS[entry_3].Scale
		end
	end

	return entryData
end
RARITIESTable.boosts = boosts

local function percent(self_9: number) --[[ Line: 293 ]]
	local v_2 = string.format("%.3f", self_9 * 100)
	local v_3 = string.gsub(v_2, "0+$", "")
	return string.gsub(v_3, "%.$", "") .. "%"
end
RARITIESTable.percent = percent

local function odds(self_10: string?) --[[ Line: 301 ]]
	--[[
	Upvalues:
		[1] = RARITIESTable
		[2] = Lang
	--]]
	local v_4 = {}

	for index_8, Chance_3 in RARITIESTable.RARITIES do
		local v_5 = Lang.text(self_10, Chance_3.Name) .. " " .. RARITIESTable.percent(Chance_3.Chance)
		table.insert(v_4, v_5)
	end

	return table.concat(v_4, " · ")
end
RARITIESTable.odds = odds

local function oddsRich(self_11: userdata?, param_2: string?) --[[ Line: 315 ]]
	--[[
	Upvalues:
		[1] = RARITIESTable
		[2] = Lang
	--]]
	local v_6 = {}

	for index_9, Chance_4 in RARITIESTable.RARITIES do
		if self_11 then
			local Colour = Chance_4.Colour:Lerp(self_11, 0.4)
		else
			local Colour = Chance_4.Colour
		end

		local v_7 = Colour:ToHex()
		local Colour = Lang.text(param_2, Chance_4.Name)
		table.insert(v_6, string.format("<font color=\"#%s\">%s %s</font>", v_7, Colour, RARITIESTable.percent(Chance_4.Chance)))
	end

	return table.concat(v_6, " · ")
end
RARITIESTable.oddsRich = oddsRich

local function describe(self_12: string?, param_3: string?) --[[ Line: 326 ]]
	--[[
	Upvalues:
		[1] = entryTable
		[2] = RARITIESTable
		[3] = Lang
	--]]
	local Boosts

	if self_12 then
		Boosts = entryTable[self_12]
	else
		Boosts = self_12
	end

	local Colour_2

	if Boosts then
		Colour_2 = RARITIESTable.rarity(Boosts.Rarity)
	else
		Colour_2 = Boosts
	end

	if Boosts == nil or Colour_2 == nil then
		return "", Color3.fromRGB(120, 114, 106)
	else
		local v_8 = { Lang.upper(Lang.text(param_3, Colour_2.Name)) }
		local _

		if Boosts.Famous then
			local stateTableState = {
				["GIVEN"] = nil,
				["famous"] = Boosts.Famous
			}
			table.insert(v_8, Lang.text(param_3, "the name of {famous}", stateTableState))
		end

		local stateTableState = RARITIESTable.boosts(self_12)

		for index_10, entry_4 in Boosts.Boosts do
			local stateTableData = {
				["NextNumber"] = nil,
				["Chance"] = nil
			}
			local v_9 = (stateTableState[entry_4] or 0) * 100 + 0.5
			stateTableData.amount = math.floor(v_9)
			stateTableData.stat = Lang.text(param_3, RARITIESTable.STATS[entry_4].Label)
			table.insert(v_8, Lang.text(param_3, "+{amount}% {stat}", stateTableData))
		end

		local stateTableData = table.concat(v_8, "  ·  ")

		if Colour_2.Name == "Common" then
			return stateTableData, Color3.fromRGB(120, 114, 106)
		else
			return stateTableData, Colour_2.Colour
		end
	end
end
RARITIESTable.describe = describe

RARITIESTable.PLAIN = Color3.fromRGB(236, 232, 224)

local function colourOf(self_13: string?) --[[ Line: 350 ]]
	--[[
	Upvalues:
		[1] = entryTable
		[2] = RARITIESTable
	--]]
	if self_13 then
		self_13 = entryTable[self_13]
	end

	if self_13 then
		self_13 = RARITIESTable.rarity(self_13.Rarity)
	end

	if self_13 then
		return self_13.Colour
	else
		return RARITIESTable.PLAIN
	end
end
RARITIESTable.colourOf = colourOf

local function full(self_14: string?, flag_3: string?) --[[ Line: 357 ]]
	if self_14 and self_14 ~= "" then
		if flag_3 and flag_3 ~= "" then
			return self_14 .. " " .. flag_3
		else
			return self_14
		end
	else
		return flag_3 or ""
	end
end
RARITIESTable.full = full

local function shown(self_15: userdata?) --[[ Line: 368 ]]
	local ShownName

	if self_15 then
		ShownName = self_15:GetAttribute("ShownName")
	else
		ShownName = nil
	end

	if type(ShownName) == "string" and ShownName ~= "" then
		return ShownName
	else
		return nil
	end
end
RARITIESTable.shown = shown

return RARITIESTable
