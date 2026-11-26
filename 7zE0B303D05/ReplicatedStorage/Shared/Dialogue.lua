-- [[ game.ReplicatedStorage.Shared.Dialogue ]]
-- Decompiled with x2125.xyz
local mark = require(script.Parent.Lang).mark
local Ghost = require(script.Parent.Ghost)
local Economy = require(script.Parent.Economy)
local state_table = {
	["Pace"] = 32,
	["Least"] = 0.6,
	["Reach"] = 9,
	["EndBeyond"] = 16,
	["LeastPerLine"] = 0.2,
	["Prompt"] = mark("Talk")
}
local v_1 = {}
local config = {
	["Economy"] = "Merchant",
	["EndBeyond"] = nil,
	["LeastPerLine"] = "Wax",
	["Prompt"] = nil,
	["Key"] = nil,
	["Merchant"] = nil,
	["Name"] = mark("TRAVELLING MERCHANT"),
	["Talks"] = {
		["Wax"] = nil,
		["Leave"] = nil,
		["Choices"] = nil,
		["Talk"] = nil,
		["First"] = {
			mark("Ah, a traveller. You\'ll forgive me if I don\'t get up."),
			mark("Three nights ago my horses caught wind of something up at that temple."),
			mark("They screamed, broke their harness and bolted into the trees. I haven\'t seen them since."),
			mark("So here I am, stranded with a wagon full of wax."),
			mark("There\'s something wrong with that temple, I\'d stay away if I were you, especially at night."),
			mark("Here, take some wax. It might be useful to give your blade some extra shine. Be careful around a flame though, this stuff can catch alight in the blink of an eye!")
		},
		["Again"] = { mark("Still here? So am I."), mark("And keep away from that temple at night.") },
		["Victory"] = { mark("Her? I don\'t know who you mean, but the nights have been quiet since you went up there."), mark("I\'ve seen a fire burning at the temple too. Something up there must have changed."), mark("Still, places like that don\'t stay quiet forever. Go stirring it up and that fire may go out.") },
		["Wax"] = { mark("Used it all already? There\'s plenty more in the wagon."), mark("Same tin, same price.") }
	},
	["Leave"] = mark("Leave")
}
local v_2 = {}
local stateTableState = {
	["Used it all already? There\'s plenty more in the wagon."] = "Again",
	["Same tin, same price."] = "WaxEmpty",
	["When"] = nil,
	["WaxEmpty"] = "Wax",
	["Pick"] = nil,
	["Pick"] = mark("Buy wax.")
}
local configTable = {
	["Buy wax."] = nil,
	["Question"] = nil,
	["Detail"] = nil,
	["Question"] = mark("Buy FLAMMABLE WAX for {price}?"),
	["Detail"] = mark("A tin of {uses} uses. Each lasts {minutes} minutes."),
	["Args"] = {
		["price"] = nil,
		["uses"] = nil,
		["minutes"] = nil,
		["price"] = string.gsub(Economy.format(Ghost.Wax.Price), " ", " "),
		["uses"] = Ghost.Wax.Charges,
		["minutes"] = Ghost.Wax.Lasts // 60
	}
}
stateTableState.Ask = configTable
local configState = {
	["Used it all already? There\'s plenty more in the wagon."] = "Again",
	["Same tin, same price."] = "GhostBeaten",
	["When"] = nil,
	["WaxEmpty"] = "Victory",
	["Pick"] = nil,
	["Pick"] = mark("I defeated her."),
	["Ask"] = {
		["Buy wax."] = nil,
		["Question"] = nil,
		["Question"] = mark("Face IZANAMI again?"),
		["Detail"] = mark("She rises again at night. THE TEMPLE\'s bonfire goes cold until she falls. Items and badges are kept.")
	}
}
__set_list(v_2, 1, {stateTableState, configState})
config.Choices = v_2
local configData = {
	["Economy"] = "Sensei",
	["EndBeyond"] = nil,
	["Prompt"] = nil,
	["Name"] = mark("OLD SENSEI"),
	["Talks"] = {
		["Reach"] = nil,
		["Beaten"] = nil,
		["If you haven\'t already, go back and speak with that merchant back there by the bonfire. He may have some useful items for your journey ahead."] = nil,
		["Back again, I see."] = nil,
		["You know, I\'ve heard rumours around these parts."] = nil,
		["That fire can be used to drive away spirits!"] = nil,
		["Leave"] = nil,
		["You see those flame stands up on the hill?"] = nil,
		["Maybe you could polish your blade with wax, and use those flames to set it alight."] = nil,
		["Merchant"] = { mark("If you haven\'t already, go back and speak with that merchant back there by the bonfire. He may have some useful items for your journey ahead.") },
		["Rumours"] = { mark("Back again, I see."), mark("You know, I\'ve heard rumours around these parts."), mark("That fire can be used to drive away spirits!") },
		["Stands"] = { mark("You see those flame stands up on the hill?"), mark("Maybe you could polish your blade with wax, and use those flames to set it alight."), mark("It may save your life!") },
		["Items"] = { mark("You can\'t attack spirits without setting your blade alight."), mark("Check your items in the pause menu."), mark("How do I know about the menu? I am old and wise and know many things, {name}.") },
		["Over"] = { mark("Maybe this fight isn\'t for you, and that\'s ok."), mark("Just keep trying the same thing over and over, I\'m sure it\'ll work out eventually kekw.") },
		["Reward"] = { mark("You\'ve reached the end! Enjoy this secret cosmetic!!!"), mark("Later, alligator.") },
		["Again"] = { mark("You came back to me again? Stop it, B..bbb...baka!") },
		["Baka"] = { mark("Baka!") },
		["Beaten"] = {
			mark("Congratulations! I didn\'t think you would actually make it!"),
			mark("Now that the pesky ghost has been dealt with, I can finally get back to my meditation."),
			mark("If you want to fight her again, head back to THE FOOT OF THE HILL bonfire and speak with the merchant."),
			mark("Also behind me you will find the sumo rings. You can challenge other players with kicks and try to knock them out of the ring!")
		}
	}
}
__set_list(v_1, 1, {config, configData})
state_table.People = v_1
local entry = {}

for index, Key in state_table.People do
	entry[Key.Key] = Key
end

local function get(self: string?) --[[ Line: 210 ]]
	--[[
	Upvalues:
		[1] = entry
	--]]
	if self then
		return entry[self]
	else
		return nil
	end
end
state_table.get = get

local function lines(self_2, param: string) --[[ Line: 216 ]]
	return self_2.Talks[param] or self_2.Talks.First
end
state_table.lines = lines

local function revealTime(self_3: string) --[[ Line: 222 ]]
	--[[
	Upvalues:
		[1] = state_table
	--]]
	local v_3 = (utf8.len(self_3) or #self_3) / state_table.Pace
	return math.max(state_table.Least, v_3)
end
state_table.revealTime = revealTime

return state_table
