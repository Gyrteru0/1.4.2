-- [[ game.ReplicatedStorage.Shared.Shop ]]
-- Decompiled with x2125.xyz
local Outfits = require(script.Parent.Outfits)
local mark = require(script.Parent.Lang).mark
local config = {
	["Products"] = {
		{
			["Amount"] = 3722733408,
			["table"] = "Ryo",
			["sort"] = "Ryō: 10,000",
			["ownable"] = 10000,
			["keyOf"] = 100
		},
		{
			["Amount"] = 3722733497,
			["table"] = "Ryo",
			["sort"] = "Ryō: 50,000",
			["ownable"] = 50000,
			["keyOf"] = 500
		},
		{
			["Amount"] = 3722733650,
			["table"] = "Ryo",
			["sort"] = "Ryō: 100,000",
			["ownable"] = 100000,
			["keyOf"] = 1000
		},
		{
			["Amount"] = 3720148371,
			["table"] = "Spins",
			["sort"] = nil,
			["ownable"] = 100,
			["keyOf"] = 90,
			["Name"] = mark("100 rename spins")
		},
		{
			["Amount"] = 3720148519,
			["table"] = "Spins",
			["sort"] = nil,
			["ownable"] = 500,
			["keyOf"] = 440,
			["Name"] = mark("500 rename spins")
		},
		{
			["Amount"] = 3720148857,
			["table"] = "Spins",
			["sort"] = nil,
			["ownable"] = 1000,
			["keyOf"] = 800,
			["Name"] = mark("1,000 rename spins")
		},
		{
			["Amount"] = 3720149003,
			["table"] = "Spins",
			["sort"] = nil,
			["ownable"] = 5000,
			["keyOf"] = 4000,
			["Name"] = mark("5,000 rename spins")
		},
		{
			["Amount"] = 3719910313,
			["table"] = "Support",
			["sort"] = nil,
			["keyOf"] = 100,
			["Outfit.Shinobi"] = true,
			["Name"] = mark("Support the game")
		},
		{
			["Amount"] = 3719911079,
			["table"] = "Support",
			["sort"] = nil,
			["keyOf"] = 500,
			["Outfit.Shinobi"] = true,
			["Name"] = mark("Support the game")
		},
		{
			["Amount"] = 3719911112,
			["table"] = "Support",
			["sort"] = nil,
			["keyOf"] = 1000,
			["Outfit.Shinobi"] = true,
			["Name"] = mark("Support the game")
		},
		{
			["Amount"] = 3722063241,
			["table"] = "Boost",
			["sort"] = nil,
			["keyOf"] = 5,
			["Outfit.Shinobi"] = true,
			["Name"] = mark("2x XP for 30 minutes")
		}
	},
	["RETIRED"] = {
		[3722061049] = "Hair.Fringe",
		[3722061184] = "Hair.Ponytail",
		[3722061344] = "Hair.Long",
		[3722061502] = "Hair.Wild",
		[3722061584] = "Hair.Slicked",
		[3722061948] = "Hair.Spiky",
		[3722062043] = "Hair.Beard",
		[3722062301] = "Outfit.Hakama",
		[3722062385] = "Outfit.Shinobi",
		[3722062468] = "Outfit.Yoroi",
		[3722062549] = "Accessory.Scarf",
		[3722062650] = "Accessory.StrawHat",
		[3722062732] = "Accessory.NinjaMask",
		[3722062805] = "Accessory.Kabuto",
		[3722062934] = "Face.Smirk",
		[3722063027] = "Face.Scarred",
		[3722063088] = "Face.Sly",
		[3722063154] = "Face.Wrath",
		[3722062214] = "HairColour.Moonlight",
		[3722062869] = "Accessory.Kitsune"
	},
	["Passes"] = {
		{
			["Amount"] = 2036494609,
			[105] = "DoubleXP",
			["sort"] = nil,
			[107] = nil,
			["Name"] = mark("2x XP"),
			["Text"] = mark("Doubles all XP earned. Stacks with other XP multipliers and passes.")
		},
		{
			["Amount"] = 2052203104,
			[105] = "XPBoost",
			["sort"] = nil,
			[107] = nil,
			["Name"] = mark("1.5x XP"),
			["Text"] = mark("Multiplies all XP by 1.5. Stacks with other XP multipliers and passes.")
		},
		{
			["Amount"] = 2061347924,
			[105] = "DoubleRyo",
			["sort"] = nil,
			[107] = nil,
			["keyOf"] = 999,
			["Name"] = mark("2x Ryō"),
			["Text"] = mark("Doubles every ryō gain: kills, quests, rewards and ryō packs.")
		},
		{
			["Amount"] = 2054040213,
			[105] = "DualWield",
			["sort"] = nil,
			[107] = nil,
			["keyOf"] = 500,
			["Name"] = mark("Dual Wield"),
			["Text"] = mark("A second katana at your right hip: draw both at once and fight with one in each hand.")
		},
		{
			["Amount"] = 2052420425,
			[105] = "Iai",
			["sort"] = nil,
			[107] = nil,
			["keyOf"] = 499,
			["Name"] = mark("Iai"),
			["Text"] = mark("Draw-cuts only. Cuts through blades, but a miss can be parried. 1.35x dash, 1.6x draw speed.")
		},
		{
			["Amount"] = 2089516157,
			[105] = "TachiOneHand",
			["sort"] = nil,
			[107] = nil,
			["keyOf"] = 500,
			["Name"] = mark("Tachi: One Hand"),
			["Text"] = mark("The tachi fought in one hand, the saya carried in the other. 1.12x walk speed, 1.2x dash. Unlocks the tachi.")
		},
		{
			["Amount"] = 2075757922,
			[105] = "Shamisen",
			[139] = true,
			["sort"] = nil,
			[107] = nil,
			["Name"] = mark("Shamisen"),
			["Text"] = mark("A playable three-string shamisen. Pluck with the mouse or a finger; 9 keys or pads set the notes. Heard by nearby players.")
		}
	},
	["product"] = function(flag: number) --[[ Line: 165 ]]
		--[[
		Upvalues:
			[1] = config
		--]]
		if flag == 0 then
			return nil
		end

		for index, Id in config.Products do
			if Id.Id ~= flag then
				continue
			end

			return Id
		end

		return nil
	end,
	["boost"] = function() --[[ Line: 178 ]]
		--[[
		Upvalues:
			[1] = config
		--]]
		for index_2, OffSale in config.Products do
			if OffSale.Kind ~= "Boost" or OffSale.OffSale then
				continue
			end

			return OffSale
		end

		return nil
	end,
	["ryoPacks"] = function() --[[ Line: 188 ]]
		--[[
		Upvalues:
			[1] = config
		--]]
		local v_1 = {}

		for index_3, OffSale_2 in config.Products do
			if OffSale_2.Kind ~= "Ryo" or OffSale_2.OffSale then
				continue
			end

			table.insert(v_1, OffSale_2)
		end

		table.sort(v_1, function(Amount, Amount_2) --[[ Line: 195 ]]
			return (Amount.Amount or 0) < (Amount_2.Amount or 0)
		end)
		return v_1
	end,
	["unlockFor"] = function(flag_2: number) --[[ Line: 203 ]]
		--[[
		Upvalues:
			[1] = Outfits
			[2] = config
		--]]
		if flag_2 == 0 then
			return nil
		end

		for index_4, Product in Outfits.ownable() do
			if Product.Product ~= flag_2 then
				continue
			end

			return Outfits.keyOf(Product)
		end

		return config.RETIRED[flag_2]
	end,
	["pass"] = function(flag_3: string) --[[ Line: 215 ]]
		--[[
		Upvalues:
			[1] = config
		--]]
		for index_5, Key in config.Passes do
			if Key.Key ~= flag_3 then
				continue
			end

			return Key
		end

		return nil
	end
}
return config
