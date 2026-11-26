-- [[ game.StarterPlayer.StarterPlayerScripts.Client.WorldWords ]]
-- Decompiled with x2125.xyz
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Await = require(script.Parent.Await)
local Shared = ReplicatedStorage:WaitForChild("Shared")
local ArenaLayout = require(Shared.ArenaLayout)
local Bonfires = require(Shared.Bonfires)
local Lang = require(Shared.Lang)
local Language = require(script.Parent.Language)
local mark = Lang.mark
local t = Language.t
local v_1 = {}
local config = {
	["arena"] = nil,
	["DescendantAdded"] = nil,
	["GetDescendants"] = nil,
	["TextLabel"] = { "Text" },
	["TextButton"] = { "Text" },
	["ProximityPrompt"] = { "ActionText", "ObjectText" }
}
local entry = {}

local function add(param: string, param_2: string, param_3, param_4: boolean?) --[[ Line: 52 ]]
	--[[
	Upvalues:
		[1] = entry
	--]]
	entry[param] = {
		nil,
		["Line"] = nil,
		["Args"] = nil,
		["Line"] = param_2,
		["Args"] = param_3,
		["Spaced"] = param_4
	}
end

for index, entry_2 in { mark("UNBROKEN"), mark("MOST DEADLY"), mark("SEASONED") } do
	entry[Lang.spaced(entry_2)] = {
		["Parent"] = nil,
		["Await"] = nil,
		["WaitForChild"] = true,
		["Line"] = entry_2
	}
end

for index_2, entry_3 in {
	mark("the longest kill streaks, all time"),
	mark("the most players cut down, all time"),
	mark("the highest levels"),
	mark("NAME"),
	mark("LV"),
	mark("STREAK"),
	mark("KILLS"),
	mark("DUMMIES"),
	mark("DEATHS"),
	mark("SUMO RING"),
	mark("Name"),
	mark("Level"),
	mark("Wins"),
	mark("Losses")
} do
	entry[entry_3] = {
		["Parent"] = nil,
		["Await"] = nil,
		["WaitForChild"] = nil,
		["Line"] = entry_3
	}
end

for index_3, entry_4 in {
	mark("Forge your blade"),
	mark("Anvil"),
	mark("鍛冶   FORGE"),
	mark("BEGINNERS"),
	mark("The first to fall\nin Akayuki"),
	mark("WORK IN PROGRESS"),
	mark("ENTRY AVAILABLE SOON")
} do
	entry[entry_4] = {
		["Parent"] = nil,
		["Await"] = nil,
		["WaitForChild"] = nil,
		["Line"] = entry_4
	}
end

local v_2, v_3, v_4 = mark("Rest")
entry.Rest = {
	["Parent"] = nil,
	["Await"] = nil,
	["WaitForChild"] = nil,
	["Line"] = v_2,
	["Args"] = v_3,
	["Spaced"] = v_4
}
local v_5, v_6, v_7 = mark("Light")
entry.Light = {
	["Parent"] = nil,
	["Await"] = nil,
	["WaitForChild"] = nil,
	["Line"] = v_5,
	["Args"] = v_6,
	["Spaced"] = v_7
}

for index_4, Name in Bonfires.List do
	entry[Name.Name] = {
		["Parent"] = nil,
		["Await"] = nil,
		["WaitForChild"] = nil,
		["Line"] = Name.Name
	}
end

local v_8, v_9, v_10 = mark("Go in")
entry["Go in"] = {
	["Parent"] = nil,
	["Await"] = nil,
	["WaitForChild"] = nil,
	["Line"] = v_8,
	["Args"] = v_9,
	["Spaced"] = v_10
}
local v_11, v_12, v_13 = mark("Go out")
entry["Go out"] = {
	["Parent"] = nil,
	["Await"] = nil,
	["WaitForChild"] = nil,
	["Line"] = v_11,
	["Args"] = v_12,
	["Spaced"] = v_13
}
local v_14, v_15, v_16 = mark("Small door")
entry["Small door"] = {
	["Parent"] = nil,
	["Await"] = nil,
	["WaitForChild"] = nil,
	["Line"] = v_14,
	["Args"] = v_15,
	["Spaced"] = v_16
}
entry["UNDER LEVEL " .. v_20] = {
	["Parent"] = nil,
	["Await"] = nil,
	["WaitForChild"] = nil,
	["Line"] = mark("UNDER LEVEL {level}"),
	["Args"] = {
		["ENTRY AVAILABLE SOON"] = nil,
		["level"] = ArenaLayout.Beginners.UnderLevel
	}
}
local collection = {}

local function wordsFor(param_5: string) --[[ Line: 109 ]]
	--[[
	Upvalues:
		[1] = entry
		[2] = Language
		[3] = t
	--]]
	local Spaced = entry[param_5]

	if Spaced.Spaced then
		return Language.spaced(t(Spaced.Line))
	else
		return t(Spaced.Line, Spaced.Args)
	end
end

local function show(param_6: userdata, param_7: string, English) --[[ Line: 117 ]]
	--[[
	Upvalues:
		[1] = entry
		[2] = Language
		[3] = t
	--]]
	local Spaced_2 = entry[English.English]
	local v_17

	if Spaced_2.Spaced then
		v_17 = Language.spaced(t(Spaced_2.Line))
	else
		v_17 = t(Spaced_2.Line, Spaced_2.Args)
	end

	English.Shown = v_17
	param_6[param_7] = English.Shown
end

local function keep(DestroyingTable: userdata, collection_2) --[[ Line: 125 ]]
	--[[
	Upvalues:
		[1] = collection
		[2] = entry
		[3] = Language
		[4] = t
	--]]
	local flag = collection[DestroyingTable]

	if flag then
		return flag
	end

	local entryTable = {}
	collection[DestroyingTable] = entryTable
	DestroyingTable.Destroying:Once(function() --[[ Line: 132 ]]
		--[[
		Upvalues:
			[1] = collection
			[2] = DestroyingTable
		--]]
		collection[DestroyingTable] = nil
	end)

	for index_5, collection_3 in collection_2 do
		DestroyingTable:GetPropertyChangedSignal(collection_3):Connect(function() --[[ Line: 136 ]]
			--[[
			Upvalues:
				[1] = DestroyingTable
				[2] = collection_3
				[3] = entryTable
				[4] = entry
				[5] = Language
				[6] = t
			--]]
			local Destroying = DestroyingTable[collection_3]
			local Shown = entryTable[collection_3]

			if not Shown or Destroying ~= Shown.Shown then
				entryTable[collection_3] = nil

				if entry[Destroying] then
					local state_table = {
						["Line"] = nil,
						"",
						["English"] = Destroying
					}
					entryTable[collection_3] = state_table
					Destroying = DestroyingTable
					local collection_4 = collection_3
					local Spaced_3 = entry[state_table.English]
					local v_18

					if Spaced_3.Spaced then
						v_18 = Language.spaced(t(Spaced_3.Line))
					else
						v_18 = t(Spaced_3.Line, Spaced_3.Args)
					end

					state_table.Shown = v_18
					Destroying[collection_4] = state_table.Shown
				end
			end
		end)
	end

	return entryTable
end

local function found(entityState: userdata) --[[ Line: 155 ]]
	--[[
	Upvalues:
		[1] = config
		[2] = collection
		[3] = entry
		[4] = Language
		[5] = t
		[6] = keep
	--]]
	local collection_5 = config[entityState.ClassName]

	if collection_5 ~= nil then
		for index_6, collection_6 in collection_5 do
			local EnglishTable = collection[entityState]

			if EnglishTable then
				EnglishTable = EnglishTable[collection_6]
			end

			local Spaced_4, stateTableState

			if EnglishTable then
				Spaced_4 = entry[EnglishTable.English]

				if Spaced_4.Spaced then
					stateTableState = Language.spaced(t(Spaced_4.Line))
				else
					stateTableState = t(Spaced_4.Line, Spaced_4.Args)
				end

				EnglishTable.Shown = stateTableState
				entityState[collection_6] = EnglishTable.Shown
			else
				EnglishTable = entityState[collection_6]

				if entry[EnglishTable] then
					stateTableState = {
						["Line"] = nil,
						["wordsFor"] = "",
						["English"] = EnglishTable
					}
					keep(entityState, collection_5)[collection_6] = stateTableState
					EnglishTable = entry[stateTableState.English]

					if EnglishTable.Spaced then
						Spaced_4 = Language.spaced(t(EnglishTable.Line))
					else
						Spaced_4 = t(EnglishTable.Line, EnglishTable.Args)
					end

					stateTableState.Shown = Spaced_4
					entityState[collection_6] = stateTableState.Shown
				end
			end
		end
	end
end

local function start() --[[ Line: 176 ]]
	--[[
	Upvalues:
		[1] = Await
		[2] = found
		[3] = Language
		[4] = collection
		[5] = entry
		[6] = t
	--]]
	task.spawn(function() --[[ Line: 177 ]]
		--[[
		Upvalues:
			[1] = Await
			[2] = found
		--]]
		local DescendantAdded = Await.arena()
		DescendantAdded.DescendantAdded:Connect(found)

		for index_7, entry_5 in DescendantAdded:GetDescendants() do
			found(entry_5)
		end
	end)
	Language.changed(function() --[[ Line: 184 ]]
		--[[
		Upvalues:
			[1] = collection
			[2] = entry
			[3] = Language
			[4] = t
		--]]
		for index_8, collection_7 in collection do
			for index_9, collection_8 in collection_7 do
				local Spaced_5 = entry[collection_8.English]
				local v_19

				if Spaced_5.Spaced then
					v_19 = Language.spaced(t(Spaced_5.Line))
				else
					v_19 = t(Spaced_5.Line, Spaced_5.Args)
				end

				collection_8.Shown = v_19
				index_8[index_9] = collection_8.Shown
			end
		end
	end)
end
v_1.start = start

return v_1
