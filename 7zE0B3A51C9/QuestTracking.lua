-- [[ game.StarterPlayer.StarterPlayerScripts.Client.QuestTracking ]]
-- Decompiled with x2125.xyz
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local Shared = game:GetService("ReplicatedStorage"):WaitForChild("Shared")
local Path = require(Shared.Path)
local Story = require(Shared.Story)
local Quests = require(Shared.Quests)
local UIState = require(script.Parent.UIState)
local localPlayer = Players.LocalPlayer
local publishedTable = {}
local entry = {}

local function attribute(param: string) --[[ Line: 80 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = entry
		[3] = HttpService
	--]]
	local flag = localPlayer:GetAttribute(param)

	if type(flag) ~= "string" then
		flag = nil
	end

	local Value = entry[param]

	if Value and Value.Raw == flag then
		return Value.Value
	end

	local flag_2

	if flag then
		local JSONDecode
		JSONDecode, flag_2 = pcall(HttpService.JSONDecode, HttpService, flag)

		if not JSONDecode or type(flag_2) ~= "table" then
			flag_2 = nil
		end
	else
		flag_2 = nil
	end

	entry[param] = {
		["Raw"] = nil,
		["Value"] = nil,
		["Raw"] = flag,
		["Value"] = flag_2
	}
	return flag_2
end

local function quests() --[[ Line: 97 ]]
	--[[
	Upvalues:
		[1] = attribute
	--]]
	return attribute("Quests")
end
publishedTable.quests = quests

local function path() --[[ Line: 102 ]]
	--[[
	Upvalues:
		[1] = attribute
	--]]
	local Step = attribute("Path")

	if Step then
		local Step_2 = Step.Step

		if type(Step_2) == "number" then
			return Step
		end
	end

	return nil
end
publishedTable.path = path

local function published() --[[ Line: 108 ]]
	--[[
	Upvalues:
		[1] = attribute
	--]]
	return attribute("Story")
end
publishedTable.published = published

local function storyStep(self: string) --[[ Line: 113 ]]
	--[[
	Upvalues:
		[1] = publishedTable
		[2] = Story
	--]]
	local entryTable = publishedTable.published()

	if entryTable == nil then
		return nil
	else
		return Story.at(entryTable[self])
	end
end
publishedTable.storyStep = storyStep

local function dailyId(self_2: string) --[[ Line: 123 ]]
	return "Daily:" .. self_2
end
publishedTable.dailyId = dailyId

local function longId(self_3: string, param_2: number) --[[ Line: 127 ]]
	return "Long:" .. self_3 .. ":" .. param_2
end
publishedTable.longId = longId

local function eventId(self_4: string, param_3: string) --[[ Line: 131 ]]
	return "Event:" .. self_4 .. ":" .. param_3
end
publishedTable.eventId = eventId

local function nextDaily(Active) --[[ Line: 136 ]]
	--[[
	Upvalues:
		[1] = Quests
	--]]
	for index, entry_2 in Active.Active or {} do
		if Active.Done and Active.Done[entry_2] or not Quests.daily(entry_2) then
			continue
		end

		return entry_2
	end

	return nil
end

local function eventQuest(Event, flag_3: string, flag_4: string) --[[ Line: 147 ]]
	--[[
	Upvalues:
		[1] = Quests
	--]]
	local Event_2 = Event.Event

	if type(Event_2) ~= "table" or Event_2.Key ~= flag_3 then
		return nil, nil
	end

	Event_2 = Quests.seasonal(flag_3)

	if Event_2 == nil then
		return nil, nil
	end

	for index_2, Key in Event_2.Quests do
		if Key.Key ~= flag_4 then
			continue
		end

		return Key, Event_2
	end

	return nil, nil
end

local function settle(LongTiers) --[[ Line: 165 ]]
	--[[
	Upvalues:
		[1] = UIState
		[2] = nextDaily
		[3] = publishedTable
		[4] = Quests
		[5] = eventQuest
	--]]
	local Tracking = UIState.Tracking

	if Tracking == nil or LongTiers == nil then
		return
	else
		local entryState = string.split(Tracking, ":")

		if entryState[1] ~= "Path" then
			local UIState_2, flag_6

			if entryState[1] == "Daily" then
				Tracking = entryState[2]

				if LongTiers.Done and LongTiers.Done[Tracking] then
					local flag_5 = nextDaily(LongTiers)
					UIState_2 = UIState

					if flag_5 then
						flag_6 = publishedTable.dailyId(flag_5)
					else
						flag_6 = nil
					end

					UIState_2.Tracking = flag_6
					return
				end

				if table.find(LongTiers.Active or {}, Tracking) == nil then
					UIState.Tracking = nil
					return
				end
			elseif entryState[1] == "Long" then
				Tracking = Quests.long(entryState[2])
				UIState_2 = tonumber(entryState[3])
				local flag_7 = (LongTiers.LongTiers or {})[entryState[2]] or 0

				if Tracking == nil or (UIState_2 == nil or (Tracking.Tiers[UIState_2] == nil or UIState_2 <= flag_7)) then
					UIState.Tracking = nil
					return
				end
			elseif entryState[1] == "Event" then
				flag_6 = eventQuest(LongTiers, entryState[2], entryState[3])
				local flag_8 = type(LongTiers.Event) == "table" and LongTiers.Event.Done

				if flag_8 then
					local v_1 = LongTiers.Event.Done[entryState[3]]
				end

				if flag_6 == nil or flag_8 then
					UIState.Tracking = nil
					return
				end
			else
				UIState.Tracking = nil
			end
		end
	end
end

local function storyTracked(param_4: string) --[[ Line: 201 ]]
	--[[
	Upvalues:
		[1] = Story
		[2] = localPlayer
		[3] = publishedTable
	--]]
	local Steps = Story.line(param_4)

	if Steps and not Story.unlocked(Steps, localPlayer:GetAttribute("Level")) then
		return nil
	end

	local value = publishedTable.storyStep(param_4)
	local Ryo

	if Steps and value then
		Ryo = Story.step(Steps, value)
	else
		Ryo = nil
	end

	return Steps ~= nil and (value ~= nil and Ryo ~= nil) and {
		["JSONDecode"] = nil,
		["pcall"] = "Story",
		["attribute"] = nil,
		["Quests"] = nil,
		["quests"] = nil,
		["Path"] = nil,
		["Step"] = nil,
		["number"] = nil,
		["path"] = nil,
		["Story"] = 0,
		["Id"] = "Story:" .. param_4 .. ":" .. value,
		["Key"] = param_4,
		["Quest"] = Ryo,
		["Event"] = Steps,
		["Tier"] = value,
		["Count"] = value - 1,
		["Goal"] = #Steps.Steps,
		["Ryo"] = Ryo.Ryo
	} or nil
end

local function current() --[[ Line: 216 ]]
	--[[
	Upvalues:
		[1] = publishedTable
		[2] = settle
		[3] = UIState
		[4] = Quests
		[5] = eventQuest
		[6] = Path
	--]]
	local state_table = publishedTable.quests()
	settle(state_table)
	local Tracking_2 = UIState.Tracking
	local Goal

	if Tracking_2 and (Tracking_2 ~= "Path" and state_table) then
		local entryData = string.split(Tracking_2, ":")
		local v_2, stateTableState

		if entryData[1] == "Daily" then
			Goal = Quests.daily(entryData[2])

			if Goal then
				v_2 = (state_table.Progress or {})[entryData[2]] or 0
				stateTableState = {
					["quests"] = nil,
					["Path"] = "Daily",
					["Step"] = nil,
					["number"] = nil,
					["path"] = nil,
					["Story"] = nil,
					["published"] = nil,
					["at"] = nil,
					["Id"] = Tracking_2,
					["Key"] = entryData[2],
					["Quest"] = Goal
				}
				stateTableState.Count = math.min(v_2, Goal.Goal)
				stateTableState.Goal = Goal.Goal
				stateTableState.Ryo = Goal.Ryo
				stateTableState.XP = Goal.XP
				return stateTableState
			end
		elseif entryData[1] == "Long" then
			stateTableState = Quests.long(entryData[2])
			Goal = entryData[3]
			local flag_9 = tonumber(Goal)

			if stateTableState and flag_9 then
				Goal = stateTableState.Tiers[flag_9]
			else
				Goal = nil
			end

			if stateTableState and (flag_9 and Goal) then
				v_2 = (state_table.Lifetime or {})[stateTableState.Event] or 0
				local stateTableData = {
					["quests"] = nil,
					["Path"] = "Long",
					["Step"] = nil,
					["number"] = nil,
					["nextDaily"] = nil,
					["path"] = nil,
					["Story"] = nil,
					["published"] = nil,
					["at"] = nil,
					["Id"] = Tracking_2,
					["Key"] = entryData[2],
					["Quest"] = stateTableState,
					["Tier"] = flag_9
				}
				stateTableData.Count = math.min(v_2, Goal.Goal)
				stateTableData.Goal = Goal.Goal
				stateTableData.Ryo = Goal.Ryo
				stateTableData.XP = Goal.XP
				return stateTableData
			end
		elseif entryData[1] == "Event" then
			local stateTableData
			Goal, stateTableData = eventQuest(state_table, entryData[2], entryData[3])

			if Goal then
				local flag_9 = (state_table.Event.Progress or {})[entryData[3]] or 0
				state_table = {
					["quests"] = nil,
					["Path"] = "Event",
					["Step"] = nil,
					["number"] = nil,
					["daily"] = nil,
					["path"] = nil,
					["Story"] = nil,
					["published"] = nil,
					["at"] = nil,
					["Id"] = Tracking_2,
					["Key"] = entryData[3],
					["Quest"] = Goal,
					["Event"] = stateTableData
				}
				state_table.Count = math.min(flag_9, Goal.Goal)
				state_table.Goal = Goal.Goal
				state_table.Ryo = Goal.Ryo
				state_table.XP = Goal.XP
				return state_table
			end
		end
	end

	state_table = publishedTable.path()

	if state_table then
		Goal = Path.step(state_table.Step)
	else
		Goal = nil
	end

	if not (state_table and Goal) then
		return nil
	end

	local stateTableData = {
		["quests"] = nil,
		["Path"] = "Path",
		["number"] = nil,
		["path"] = nil,
		["Story"] = nil,
		["published"] = nil,
		["at"] = nil,
		["Id"] = "Path:" .. state_table.Step,
		["Quest"] = Goal
	}
	stateTableData.Count = tonumber(state_table.Count) or 0
	stateTableData.Goal = Goal.Goal
	stateTableData.Ryo = Goal.Ryo
	stateTableData.XP = Goal.XP
	return stateTableData
end
publishedTable.current = current

local function isDone(self_5: string) --[[ Line: 253 ]]
	--[[
	Upvalues:
		[1] = Story
		[2] = publishedTable
	--]]
	local entry_3 = string.split(self_5, ":")
	local Step_3, Event_3, LongTiers_2

	if entry_3[1] == "Story" then
		Step_3 = Story.line(entry_3[2])
		Event_3 = publishedTable.storyStep(entry_3[2])
		LongTiers_2 = tonumber(entry_3[3])

		if Step_3 == nil or (Event_3 == nil or LongTiers_2 == nil) then
			Step_3 = false
		else
			Step_3 = LongTiers_2 < Event_3
		end

		return Step_3
	elseif entry_3[1] == "Path" then
		Step_3 = publishedTable.path()
		LongTiers_2 = entry_3[2]
		Event_3 = tonumber(LongTiers_2)

		if Step_3 == nil or Event_3 == nil then
			local flag_10 = false
		else
			local v_3 = Event_3 < Step_3.Step
		end

		return LongTiers_2
	else
		LongTiers_2 = publishedTable.quests()

		if LongTiers_2 == nil then
			return false
		elseif entry_3[1] == "Daily" then
			if LongTiers_2.Done == nil then
				Event_3 = false
			else
				Event_3 = LongTiers_2.Done[entry_3[2]] == true
			end

			return Event_3
		elseif entry_3[1] == "Long" then
			Event_3 = entry_3[3]
			Step_3 = tonumber(Event_3)

			if Step_3 == nil then
				local flag_11 = false
			else
				local v_4 = Step_3 <= ((LongTiers_2.LongTiers or {})[entry_3[2]] or 0)
			end

			return Event_3
		else
			if entry_3[1] ~= "Event" then
				return false
			end

			Event_3 = LongTiers_2.Event

			if type(Event_3) == "table" and (Event_3.Key == entry_3[2] and Event_3.Done ~= nil) then
				LongTiers_2 = Event_3.Done[entry_3[3]] == true
			else
				LongTiers_2 = false
			end

			return LongTiers_2
		end
	end
end
publishedTable.isDone = isDone

local function track(self_6: string?) --[[ Line: 283 ]]
	--[[
	Upvalues:
		[1] = UIState
	--]]
	UIState.Tracking = self_6
	UIState.TrackerHidden = nil
end
publishedTable.track = track

local function isTracked(self_7: string?) --[[ Line: 289 ]]
	--[[
	Upvalues:
		[1] = publishedTable
	--]]
	local Kind = publishedTable.current()

	if Kind == nil then
		return false
	elseif self_7 == nil or self_7 == "Path" then
		return Kind.Kind == "Path"
	else
		return Kind.Id == self_7
	end
end
publishedTable.isTracked = isTracked

local function story() --[[ Line: 302 ]]
	--[[
	Upvalues:
		[1] = Story
		[2] = storyTracked
	--]]
	for index_3, Key_2 in Story.LINES do
		local flag_12 = storyTracked(Key_2.Key)

		if not flag_12 then
			continue
		end

		return flag_12
	end

	return nil
end
publishedTable.story = story

local function storyHidden() --[[ Line: 313 ]]
	--[[
	Upvalues:
		[1] = UIState
		[2] = publishedTable
	--]]
	local StoryHidden = UIState.StoryHidden
	local Id = publishedTable.story()
	local flag_13

	if StoryHidden == nil or Id == nil then
		flag_13 = false
	else
		flag_13 = Id.Id == StoryHidden
	end

	return flag_13
end
publishedTable.storyHidden = storyHidden

local function hideStory() --[[ Line: 320 ]]
	--[[
	Upvalues:
		[1] = publishedTable
		[2] = UIState
	--]]
	local Id_2 = publishedTable.story()
	local UIState_3 = UIState
	local Id_3

	if Id_2 then
		Id_3 = Id_2.Id
	else
		Id_3 = nil
	end

	UIState_3.StoryHidden = Id_3
end
publishedTable.hideStory = hideStory

local function showStory() --[[ Line: 326 ]]
	--[[
	Upvalues:
		[1] = UIState
	--]]
	UIState.StoryHidden = nil
end
publishedTable.showStory = showStory

local function hidden() --[[ Line: 331 ]]
	--[[
	Upvalues:
		[1] = UIState
		[2] = publishedTable
	--]]
	local TrackerHidden = UIState.TrackerHidden

	if TrackerHidden == nil then
		return false
	end

	local Id_4 = publishedTable.current()
	local flag_14

	if Id_4 == nil then
		flag_14 = false
	else
		flag_14 = Id_4.Id == TrackerHidden
	end

	return flag_14
end
publishedTable.hidden = hidden

local function hide() --[[ Line: 341 ]]
	--[[
	Upvalues:
		[1] = publishedTable
		[2] = UIState
	--]]
	local Id_5 = publishedTable.current()
	local UIState_4 = UIState
	local Id_6

	if Id_5 then
		Id_6 = Id_5.Id
	else
		Id_6 = nil
	end

	UIState_4.TrackerHidden = Id_6
end
publishedTable.hide = hide

local function show() --[[ Line: 347 ]]
	--[[
	Upvalues:
		[1] = UIState
	--]]
	UIState.TrackerHidden = nil
end
publishedTable.show = show

return publishedTable
