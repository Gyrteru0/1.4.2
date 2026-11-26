-- [[ game.StarterPlayer.StarterPlayerScripts.Client.DojoBooks ]]
-- Decompiled with x2125.xyz
local Shared = game:GetService("ReplicatedStorage"):WaitForChild("Shared")
local Forging = require(Shared.Forging)
local Lang = require(Shared.Lang)
local Leveling = require(Shared.Leveling)
local Names = require(Shared.Names)
local SwordConfig = require(Shared.SwordConfig)
local InputMode = require(script.Parent.InputMode)
local Keybinds = require(script.Parent.Keybinds)
local Language = require(script.Parent.Language)
local mark = Lang.mark
local t = Language.t
local Poise = SwordConfig.Poise
local Wipe = SwordConfig.Sheath.Wipe
local StreakBuff = SwordConfig.StreakBuff

local function page(param: string, param_2: ((...any) -> ...any)?) --[[ Line: 71 ]]
	return {
		nil,
		["Text"] = nil,
		["Text"] = param,
		["Args"] = param_2
	}
end

local function num(value: number) --[[ Line: 76 ]]
	if value % 1 == 0 then
		return string.format("%d", value)
	else
		return string.format("%.1f", value)
	end
end

local function percent(value_2: number) --[[ Line: 80 ]]
	local value_3 = value_2 * 1000 + 0.5
	local value_4 = math.floor(value_3) / 10

	if value_4 % 1 == 0 then
		value_3 = string.format("%d", value_4)
	else
		value_3 = string.format("%.1f", value_4)
	end

	return value_3 .. "%"
end

local function rarityLines() --[[ Line: 85 ]]
	--[[
	Upvalues:
		[1] = Names
		[2] = t
	--]]
	local v_1 = {}

	for index, Amount in Names.RARITIES do
		local entry = Names.FAMILY[Amount.Name] or {}
		local flag = entry[1] and #entry[1].Boosts or 0
		local state_table = {
			["string"] = nil,
			["format"] = nil,
			["%d"] = nil,
			["count"] = flag
		}
		local value_5 = Amount.Amount * Names.STATS.Walk.Scale * 1000 + 0.5
		local value_6 = math.floor(value_5) / 10

		if value_6 % 1 == 0 then
			value_5 = string.format("%d", value_6)
		else
			value_5 = string.format("%.1f", value_6)
		end

		state_table.walk = value_5 .. "%"
		value_5 = Amount.Amount * Names.STATS.Recovery.Scale * 1000 + 0.5
		value_6 = math.floor(value_5) / 10

		if value_6 % 1 == 0 then
			value_5 = string.format("%d", value_6)
		else
			value_5 = string.format("%.1f", value_6)
		end

		state_table.other = value_5 .. "%"

		if flag == 0 then
			value_5 = t("no boost")
		elseif flag == 1 then
			value_5 = t("{count} boost: +{walk} walk speed or +{other} to another stat", state_table)
		else
			value_5 = t("{count} boosts, each +{walk} walk speed or +{other} to another stat", state_table)
		end

		flag = t(Amount.Name)
		value_6 = Names.percent(Amount.Chance)
		table.insert(v_1, string.format("<b>%s</b> (%s): %s", flag, value_6, value_5))
	end

	return table.concat(v_1, "\n")
end

local value_7 = Wipe.FetchTime + Wipe.PassTime * 2 + Wipe.TurnTime + Wipe.StowTime

local function breakArgs() --[[ Line: 101 ]]
	--[[
	Upvalues:
		[1] = Poise
	--]]
	local stateTableState = {
		nil,
		["Text"] = nil,
		["Args"] = nil
	}
	local BreakStagger = Poise.BreakStagger

	if BreakStagger % 1 == 0 then
		local Weakened = string.format("%d", BreakStagger)
	else
		local Weakened = string.format("%.1f", BreakStagger)
	end

	stateTableState.stagger = Weakened
	local Weakened = Poise.Weakened

	if Weakened % 1 == 0 then
		BreakStagger = string.format("%d", Weakened)
	else
		BreakStagger = string.format("%.1f", Weakened)
	end

	stateTableState.weakened = BreakStagger
	local value_8 = (1 - Poise.WeakenedWalk) * 1000 + 0.5
	local value_9 = math.floor(value_8) / 10

	if value_9 % 1 == 0 then
		value_8 = string.format("%d", value_9)
	else
		value_8 = string.format("%.1f", value_9)
	end

	stateTableState.slower = value_8 .. "%"
	return stateTableState
end

local function wipeArgs() --[[ Line: 105 ]]
	--[[
	Upvalues:
		[1] = value_7
	--]]
	local v_2 = { nil }
	local value_10 = value_7 * 2 + 0.5
	local value_11 = math.floor(value_10) / 2

	if value_11 % 1 == 0 then
		value_10 = string.format("%d", value_11)
	else
		value_10 = string.format("%.1f", value_11)
	end

	v_2.time = value_10
	return v_2
end

local function taken(value_12: number) --[[ Line: 110 ]]
	--[[
	Upvalues:
		[1] = Poise
	--]]
	local v_3 = value_12 * (1 - Poise.PlayerToughness) + 0.5
	return math.floor(v_3)
end

local function drawCutArgs() --[[ Line: 114 ]]
	--[[
	Upvalues:
		[1] = Poise
	--]]
	local v_4 = {
		nil,
		["Text"] = nil
	}
	local v_5 = Poise.DrawCutBlock * (1 - Poise.PlayerToughness) + 0.5
	v_4.block = math.floor(v_5)
	v_5 = Poise.Draw * (1 - Poise.PlayerToughness) + 0.5
	v_4.draw = math.floor(v_5)
	return v_4
end

local function capitalLines(param_3: string) --[[ Line: 127 ]]
	--[[
	Upvalues:
		[1] = Lang
	--]]
	local collection = string.split(param_3, "\n")

	for index_2, collection_2 in collection do
		local value_13 = string.sub(collection_2, 1, 3) == "<b>" and "<b>" or ""
		local value_14 = #value_13 + 1
		local flag_2 = string.sub(collection_2, value_14)

		if flag_2 == "" then
			value_14 = nil
		else
			value_14 = utf8.offset(flag_2, 2)
		end

		if not value_14 then
			continue
		end

		local flag_3 = value_14 - 1
		local flag_4 = string.sub(flag_2, 1, flag_3)
		flag_3 = Lang.upper(flag_4)

		if flag_3 ~= flag_4 then
			collection[index_2] = value_13 .. flag_3 .. string.sub(flag_2, value_14)
		end
	end

	return table.concat(collection, "\n")
end

local TopicsTable = {}
local stateTableData = {
	["%"] = nil,
	["STATS"] = nil,
	["WeakenedWalk"] = nil,
	["breakArgs"] = nil,
	["time"] = nil,
	["wipeArgs"] = nil,
	["PlayerToughness"] = nil,
	["taken"] = nil,
	["block"] = nil
}
local stateTableTable = {
	["DrawCutBlock"] = nil,
	["Draw"] = nil,
	["Title"] = mark("Names and boosts")
}
local v_6 = {}
local v_7, v_8 = mark("<b>Family name</b>: rolled once, at the forge.\n<b>First name</b>: reroll any time on the character screen (CHARACTER, on the title screen).\n\nRarer family names give stat boosts. Boosts are kept small, so fights are still won with the blade.")
local state_table_2 = {
	["Blood"] = nil,
	["Max"] = nil,
	["Text"] = v_7,
	["Args"] = v_8
}
local state_table_3 = {
	["Blood"] = nil,
	["Max"] = nil,
	["Text"] = mark("Rarity, odds and boosts:\n\n{rarities}\n\nThe rarest names belong to famous swordsmen and warlords. A Mythic name is a legend\'s own name, used in place of a family name. An Exotic name is a god\'s. Every spin is pure chance at these odds."),
	["Args"] = function() --[[ Line: 153 ]]
		--[[
		Upvalues:
			[1] = rarityLines
		--]]
		return {
			nil,
			["rarities"] = rarityLines()
		}
	end
}
local v_9, v_10 = mark("Boosts:\n\n<b>Walk speed</b>: faster movement.\n<b>Poise recovery</b>: poise refills faster.\n<b>Poise toughness</b>: all poise costs are lower.\n<b>Shorter stagger</b>: staggers from clashes, parries and kicks end sooner.\n<b>Faster dash recharge</b>: dash charges refill sooner.\n\nBoosts stack with forge upgrades.")
__set_list(v_6, 1, {state_table_2, state_table_3, {
	["Blood"] = nil,
	["Max"] = nil,
	["Text"] = v_9,
	["Args"] = v_10
}, {
	["Blood"] = nil,
	["Max"] = nil,
	["Text"] = mark("<b>Rename spins</b> reroll the family name. Get {spins} free spins every level, or buy more in the SHOP. Use them on the character screen. The old name can always be kept.\n\nBots have names too. The rarer a bot\'s name, the better it fights."),
	["Args"] = function() --[[ Line: 157 ]]
		--[[
		Upvalues:
			[1] = Leveling
		--]]
		return {
			nil,
			["spins"] = Leveling.SpinsPerLevel
		}
	end
}})
stateTableTable.Pages = v_6
stateTableData.Names = stateTableTable
local state_table_4 = {
	["DrawCutBlock"] = nil,
	["Draw"] = nil,
	["utf8"] = nil,
	["Title"] = mark("Poise")
}
local v_11 = {}
local v_12, v_13 = mark("<b>Poise</b> is a fighter\'s steadiness. The poise bar is the thin bar above the blood squares; an opponent\'s is under their name. It grows from the middle as poise is lost, turning from gold to red, and hides at full poise.")
__set_list(v_11, 1, {{
	["Blood"] = nil,
	["Max"] = nil,
	["Text"] = v_12,
	["Args"] = v_13
}, {
	["Blood"] = nil,
	["Max"] = nil,
	["Text"] = mark("Poise costs:\n\n<b>Draw-cut</b>: {draw}.  <b>Blade hit by a draw-cut</b>: {block}.\n<b>Hard swing</b>: {swing}.  <b>Dash</b>: {dash}.  <b>Kick</b>: {kick}.\n<b>Taking a cut</b>: {wound} (double from a draw-cut), plus blood loss.\n<b>Clashes</b>: more the harder the blade is knocked."),
	["Args"] = function() --[[ Line: 166 ]]
		--[[
		Upvalues:
			[1] = Poise
		--]]
		local state_table_5 = {
			nil,
			["Text"] = nil,
			["Args"] = nil,
			["page"] = nil,
			["string"] = nil,
			["format"] = nil
		}
		local v_14 = Poise.Draw * (1 - Poise.PlayerToughness) + 0.5
		state_table_5.draw = math.floor(v_14)
		v_14 = Poise.DrawCutBlock * (1 - Poise.PlayerToughness) + 0.5
		state_table_5.block = math.floor(v_14)
		v_14 = Poise.Swing * (1 - Poise.PlayerToughness) + 0.5
		state_table_5.swing = math.floor(v_14)
		v_14 = Poise.Dash * (1 - Poise.PlayerToughness) + 0.5
		state_table_5.dash = math.floor(v_14)
		v_14 = Poise.Kick * (1 - Poise.PlayerToughness) + 0.5
		state_table_5.kick = math.floor(v_14)
		v_14 = Poise.Wound * (1 - Poise.PlayerToughness) + 0.5
		state_table_5.wound = math.floor(v_14)
		return state_table_5
	end
}, {
	["Blood"] = nil,
	["Max"] = nil,
	["Text"] = mark("Poise refills after {delay} seconds with no poise lost, at {regen} per second. A still guard (L2 on a gamepad) refills it faster; low blood refills it slower.\n\nBelow half poise, blade and movement speed drop, and the blade is knocked aside more easily."),
	["Args"] = function() --[[ Line: 169 ]]
		--[[
		Upvalues:
			[1] = Poise
		--]]
		local v_15 = {
			nil,
			["Text"] = nil
		}
		local RegenDelay = Poise.RegenDelay
		local v_16

		if RegenDelay % 1 == 0 then
			v_16 = string.format("%d", RegenDelay)
		else
			v_16 = string.format("%.1f", RegenDelay)
		end

		v_15.delay = v_16
		v_15.regen = Poise.Regen
		return v_15
	end
}, {
	["Blood"] = nil,
	["Max"] = nil,
	["Text"] = mark("At zero, poise <b>breaks</b>: staggered for {stagger} seconds, then weakened for {weakened} seconds ({slower} slower, out of breath, the screen\'s edges darkening). Poise then refills to half.\n\nThe fastest way back to full poise is to <b>wipe the blade</b> ({Wipe}). See the next scroll."),
	["Args"] = breakArgs
}})
state_table_4.Pages = v_11
local v_17 = {
	[4] = {
		["Blood"] = nil,
		["Max"] = nil,
		["Text"] = mark("At zero, poise <b>breaks</b>: staggered for {stagger} seconds, then weakened for {weakened} seconds ({slower} slower, out of breath, the screen\'s edges darkening). Poise then refills to half.\n\nThe fastest way back to full poise is to <b>wipe the blade</b> (WIPE). See the next scroll."),
		["Args"] = breakArgs
	}
}
state_table_4.TouchPages = v_17
stateTableData.Poise = state_table_4
local state_table_6 = {
	["DrawCutBlock"] = nil,
	["Draw"] = nil,
	["utf8"] = nil,
	["Title"] = mark("Wiping the blade")
}
local v_18 = {}
local state_table_7 = {
	["Blood"] = nil,
	["Max"] = nil,
	["Text"] = mark("Cuts leave blood on the blade. With the blade drawn, press <b>{Wipe}</b> to wipe it with a cloth, one side then the other. A wipe takes about {time} seconds."),
	["Args"] = wipeArgs
}
local state_table_8 = {
	["Blood"] = nil,
	["Max"] = nil,
	["Text"] = mark("<b>Wiping restores poise.</b> During a wipe, poise refills at {times}x speed, and a finished wipe fills it to full.\n\nAfter a poise break, a finished wipe also ends the weakened state."),
	["Args"] = function() --[[ Line: 182 ]]
		--[[
		Upvalues:
			[1] = Poise
		--]]
		local v_19 = { nil }
		v_19.times = tostring(Poise.WipeRegen)
		return v_19
	end
}
local v_20, v_21 = mark("<b>Wiping leaves an opening.</b> Once a wipe starts, steering, guarding and cutting are locked until it ends, and a swing into the loose blade knocks it far aside. Losing poise mid-wipe cancels the full refill.\n\nBots punish wipes. Make some distance first.\n\nA later forge rank unlocks a quicker wipe.")
__set_list(v_18, 1, {state_table_7, state_table_8, {
	["Blood"] = nil,
	["Max"] = nil,
	["Text"] = v_20,
	["Args"] = v_21
}})
state_table_6.Pages = v_18
local v_22 = {
	{
		["Blood"] = nil,
		["Max"] = nil,
		["Text"] = mark("Cuts leave blood on the blade. With the blade drawn, tap <b>WIPE</b> to wipe it with a cloth, one side then the other. A wipe takes about {time} seconds."),
		["Args"] = wipeArgs
	}
}
state_table_6.TouchPages = v_22
stateTableData.Wiping = state_table_6
local state_table_9 = {
	["DrawCutBlock"] = nil,
	["Draw"] = nil,
	["utf8"] = nil,
	["Title"] = mark("Drawing the sword")
}
local v_23 = {}
local v_24, v_25 = mark("The sword starts sheathed, with a hand on the sheath, ready to draw.\n\n<b>{Lock}</b>: toggle lock-on. While locked on, the mouse picks the cut; its name shows at the bottom of the screen.\n<b>{NextTarget}</b>: switch target.\n<b>{Unequip}</b>: unequip the sword. <b>{Equip}</b>: equip it again.")
local state_table_10 = {
	["Blood"] = nil,
	["Max"] = nil,
	["Text"] = v_24,
	["Args"] = v_25
}
local v_26, v_27 = mark("Move the mouse to pick the cut, then hold {Draw} and swipe:\n\n<b>Down-left</b>, swipe up-right: low cut.\n<b>Left</b>, swipe right: horizontal slice.\n<b>Up-left</b>, swipe down-right: diagonal cut.\n<b>Up</b>, swipe down: vertical slice.\n\nA faster swipe makes a faster cut.\n\n<b>{CalmDraw}</b>: calm draw. The blade slides out slowly into a guard, with no cut.")
__set_list(v_23, 1, {state_table_10, {
	["Blood"] = nil,
	["Max"] = nil,
	["Text"] = v_26,
	["Args"] = v_27
}, {
	["Blood"] = nil,
	["Max"] = nil,
	["Text"] = mark("Draw-cuts are held firm. A blade hit by a draw-cut is knocked aside and loses {block} poise. Each draw-cut costs {draw} poise.\n\n<b>{Equip}</b>: put the blade away. The next draw is ready about a second later."),
	["Args"] = drawCutArgs
}})
state_table_9.Pages = v_23
local v_28 = {}
local v_29, v_30 = mark("The sword starts sheathed, with a hand on the sheath, ready to draw. While locked on, a slow drag on the right side of the screen moves the hand on the sheath, and a quick <b>flick</b> draws. The flick\'s direction picks the cut.\n\n<b>LOCKED ON</b>: tap to switch target, hold to turn lock-on off. <b>LOCK ON</b>: tap to turn it back on.\n<b>UNEQUIP</b>: hold to unequip the sword. <b>EQUIP</b>: tap to equip it again.")
local state_table_11 = {
	["Blood"] = nil,
	["Max"] = nil,
	["Text"] = v_29,
	["Args"] = v_30
}
local v_31, v_32 = mark("<b>Flick right</b>: horizontal slice.\n<b>Flick down</b>: vertical slice.\n<b>Flick up-right</b>: low cut.\n\n<b>CALM DRAW</b>: the blade slides out slowly into a guard, with no cut.")
__set_list(v_28, 1, {state_table_11, {
	["Blood"] = nil,
	["Max"] = nil,
	["Text"] = v_31,
	["Args"] = v_32
}, {
	["Blood"] = nil,
	["Max"] = nil,
	["Text"] = mark("Draw-cuts are held firm. A blade hit by a draw-cut is knocked aside and loses {block} poise. Each draw-cut costs {draw} poise.\n\n<b>SHEATHE</b>: put the blade away. The next draw is ready about a second later."),
	["Args"] = drawCutArgs
}})
state_table_9.TouchPages = v_28
stateTableData.Draws = state_table_9
local state_table_12 = {
	["DrawCutBlock"] = nil,
	["Draw"] = nil,
	["Title"] = mark("Clashes and parries")
}
local v_33 = {}
local v_34, v_35 = mark("Blades that meet push each other apart, and the firmer blade moves less. A hard swing knocks a still blade far aside, and that blade is slow to recover: an opening to attack.\n\nHit near the hands, a blade barely moves. Hit near the tip, it\'s knocked aside easily.")
local state_table_13 = {
	["Blood"] = nil,
	["Max"] = nil,
	["Text"] = v_34,
	["Args"] = v_35
}
local v_36, v_37 = mark("<b>Draw-cuts</b> hit hardest. A blade held still that meets a draw-cut, or the drawer while the blade comes out, is knocked aside, and the cut goes through.\n\n<b>A still guard</b> (L2 on a gamepad) parries other swings: the swing bounces off and the attacker is staggered.\n\n<b>Two swings meeting</b> both give way, and neither can cut for a moment.\n\nThe whole sword can clash, handle included.")
__set_list(v_33, 1, {state_table_13, {
	["Blood"] = nil,
	["Max"] = nil,
	["Text"] = v_36,
	["Args"] = v_37
}})
state_table_12.Pages = v_33
stateTableData.Clashes = state_table_12
local state_table_14 = {
	["DrawCutBlock"] = nil,
	["Draw"] = nil,
	["Title"] = mark("Cuts, wounds and bleeding")
}
local v_38 = {}
local v_39, v_40 = mark("A cut needs speed and a leading edge. Speed comes from the swing and from movement, so dashing past counts. A sudden change of direction hits with the flat.\n\nOnly a blade moving into a target counts. A blade left resting in a body sticks.")
local state_table_15 = {
	["Blood"] = nil,
	["Max"] = nil,
	["Text"] = v_39,
	["Args"] = v_40
}
local v_41, v_42 = mark("A fast, edge-first cut all the way through a limb <b>severs</b> it. Through the head or torso: <b>a kill</b>.\n\nAnything less is a <b>wound</b>: it bleeds and slows the limb. Deeper wounds are worse.\n\n<b>Stabs</b> never kill outright. A stab to the head, or a fast one to the body (dash or lunge in), takes a lot of blood at once. Other stabs wound.")
__set_list(v_38, 1, {state_table_15, {
	["Blood"] = nil,
	["Max"] = nil,
	["Text"] = v_41,
	["Args"] = v_42
}, {
	["Blood"] = nil,
	["Max"] = nil,
	["Text"] = mark("Every fighter has {squares} squares of blood. Wounds bleed for a few seconds, and so does a lost limb. With two limbs lost, the stumps bleed out. Losing both arms drops the katana.\n\nCombat is allowed in the arena and the forest, except in safe zones. Inside one, the screen shows <b>{safe}</b>."),
	["Args"] = function() --[[ Line: 120 ]]
		--[[
		Upvalues:
			[1] = SwordConfig
			[2] = t
		--]]
		local v_43 = {
			nil,
			["Text"] = nil
		}
		local v_44 = SwordConfig.Blood.Max / 10 + 0.5
		v_43.squares = math.floor(v_44)
		v_43.safe = t("Safe zone: combat forbidden")
		return v_43
	end
}})
state_table_14.Pages = v_38
stateTableData.Cuts = state_table_14
local config = {
	["DrawCutBlock"] = nil,
	["Draw"] = nil,
	["utf8"] = nil,
	["Title"] = mark("The forge and levels"),
	["Pages"] = {
		{
			["Blood"] = nil,
			["Max"] = nil,
			["Text"] = mark("XP rewards:\n\n<b>Wounding a player</b>: {wound}.\n<b>Severing a limb</b>: {sever}.\n<b>A kill</b>: {kill}.\n<b>Defeating a bot</b>: {botLeast} to {botMost}, more for rarer names.\n\nEach level needs a little more XP than the last. No level cap."),
			["Args"] = function() --[[ Line: 226 ]]
				--[[
				Upvalues:
					[1] = Leveling
				--]]
				return {
					nil,
					["Text"] = nil,
					["Args"] = nil,
					["page"] = nil,
					["string"] = nil,
					["wound"] = Leveling.XP.Wound,
					["sever"] = Leveling.XP.Sever,
					["kill"] = Leveling.XP.Kill,
					["botLeast"] = Leveling.XP.DummyKillByRarity.Common,
					["botMost"] = Leveling.XP.DummyKillByRarity.Exotic
				}
			end
		},
		{
			["Blood"] = nil,
			["Max"] = nil,
			["Text"] = mark("A new <b>forge rank</b> unlocks every {levels} levels. At the forge, south of the arena, press E at the anvil to heat, hammer and quench the blade. Each rank gives the blade a new look and a new upgrade.\n\nThe sword wall here shows every forge rank\'s blade.\n\n<b>Reforge</b> to switch back to any rank already forged."),
			["Args"] = function() --[[ Line: 230 ]]
				--[[
				Upvalues:
					[1] = Forging
				--]]
				return {
					nil,
					["levels"] = Forging.LevelsPerRank
				}
			end
		}
	}
}
local v_45 = {
	[2] = {
		["Blood"] = nil,
		["Max"] = nil,
		["Text"] = mark("A new <b>forge rank</b> unlocks every {levels} levels. At the forge, south of the arena, tap <b>Forge your blade</b> at the anvil to heat, hammer and quench the blade. Each rank gives the blade a new look and a new upgrade.\n\nThe sword wall here shows every forge rank\'s blade.\n\n<b>Reforge</b> to switch back to any rank already forged."),
		["Args"] = function() --[[ Line: 236 ]]
			--[[
			Upvalues:
				[1] = Forging
			--]]
			return {
				nil,
				["levels"] = Forging.LevelsPerRank
			}
		end
	}
}
config.TouchPages = v_45
stateTableData.Forge = config
local state_table_16 = {
	["DrawCutBlock"] = nil,
	["Draw"] = nil,
	["Title"] = mark("Kill streaks")
}
local v_46 = {}
local v_47, v_48 = mark("A <b>kill streak</b> counts kills in a row without dying, shown at the top right. Bleed-outs from a cut count, and so do bot kills. Dying ends the streak, but the best one is saved.")
__set_list(v_46, 1, {{
	["Blood"] = nil,
	["Max"] = nil,
	["Text"] = v_47,
	["Args"] = v_48
}, {
	["Blood"] = nil,
	["Max"] = nil,
	["Text"] = mark("The streak catches fire as it grows, and every ten kills earns a title. Every {every} kills up to {most}: +{share} walk speed and poise recovery (Mythic names +{mythic}, Exotic names +{exotic}).\n\nNo prizes: it\'s for the glory.\n\nAfter dying, <b>SPECTATE</b> watches other fighters and <b>RESPAWN</b> returns to the fight."),
	["Args"] = function() --[[ Line: 247 ]]
		--[[
		Upvalues:
			[1] = StreakBuff
		--]]
		local state_table_17 = {
			nil,
			["Text"] = nil,
			["Args"] = nil,
			["page"] = nil,
			["string"] = nil,
			["every"] = StreakBuff.Every,
			["most"] = StreakBuff.Every * StreakBuff.Steps
		}
		local value_15 = StreakBuff.Share * 1000 + 0.5
		local value_16 = math.floor(value_15) / 10

		if value_16 % 1 == 0 then
			value_15 = string.format("%d", value_16)
		else
			value_15 = string.format("%.1f", value_16)
		end

		state_table_17.share = value_15 .. "%"
		value_15 = (StreakBuff.Rarity.Mythic or StreakBuff.Share) * 1000 + 0.5
		value_16 = math.floor(value_15) / 10

		if value_16 % 1 == 0 then
			value_15 = string.format("%d", value_16)
		else
			value_15 = string.format("%.1f", value_16)
		end

		state_table_17.mythic = value_15 .. "%"
		value_15 = (StreakBuff.Rarity.Exotic or StreakBuff.Share) * 1000 + 0.5
		value_16 = math.floor(value_15) / 10

		if value_16 % 1 == 0 then
			value_15 = string.format("%d", value_16)
		else
			value_15 = string.format("%.1f", value_16)
		end

		state_table_17.exotic = value_15 .. "%"
		return state_table_17
	end
}})
state_table_16.Pages = v_46
stateTableData.Streaks = state_table_16
local state_table_18 = {
	["DrawCutBlock"] = nil,
	["Draw"] = nil,
	["Title"] = mark("To whomever cleansed this temple of evil spirits...")
}
local v_49 = {}
local v_50, v_51 = mark("An ancient tachi blade awaits hidden within these grounds. It is yours to claim now. You must find it, and reforge it to its former glory.")
__set_list(v_49, 1, {{
	["Blood"] = nil,
	["Max"] = nil,
	["Text"] = v_50,
	["Args"] = v_51
}})
state_table_18.Pages = v_49
stateTableData.TempleNote = state_table_18
TopicsTable.Topics = stateTableData

local function pages(self: string) --[[ Line: 273 ]]
	--[[
	Upvalues:
		[1] = TopicsTable
		[2] = InputMode
		[3] = capitalLines
		[4] = Keybinds
		[5] = t
	--]]
	local TouchPages = TopicsTable.Topics[self]

	if TouchPages == nil then
		return {}
	end

	local collection_3 = table.clone(TouchPages.Pages)

	if TouchPages.TouchPages and InputMode.isTouch() then
		for index_3, entry_2 in TouchPages.TouchPages do
			collection_3[index_3] = entry_2
		end
	end

	local v_52 = {}

	for index_4, collection_4 in collection_3 do
		local v_53

		if collection_4.Args then
			v_53 = collection_4.Args()
		else
			v_53 = nil
		end

		v_52[index_4] = capitalLines(Keybinds.fill(t(collection_4.Text, v_53)))
	end

	return v_52
end
TopicsTable.pages = pages

return TopicsTable
