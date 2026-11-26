-- [[ game.StarterPlayer.StarterPlayerScripts.Client.NewDots ]]
-- Decompiled with x2125.xyz
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local WhatsNew = require(Shared.WhatsNew)
local Outfits = require(Shared.Outfits)
local DrawStyles = require(Shared.DrawStyles)
local Shamisen = require(Shared.Shamisen)
local ScreenScale = require(script.Parent.ScreenScale)
local InputMode = require(script.Parent.InputMode)
local color = Color3.fromRGB(196, 30, 34)
local state_table = {
	["Shop.Items"] = true,
	["Shop.Boosts"] = true
}
local localPlayer = Players.LocalPlayer
local isNewTable = {}
local collection = {}
local entry = {}
local collectionTable = {}
local collectionState = {}
local entryTable = {}
local collectionData = {}
local collection_2 = {}
local collection_3 = {}
local NewSeen = nil
local flag = false

local function decode(flag_2) --[[ Line: 96 ]]
	--[[
	Upvalues:
		[1] = HttpService
	--]]
	if type(flag_2) == "string" then
		local JSONDecode, v_1 = pcall(HttpService.JSONDecode, HttpService, flag_2)

		if JSONDecode then
			return v_1
		else
			return nil
		end
	else
		return nil
	end
end

local function present_2(flag_3: string, param: string) --[[ Line: 105 ]]
	--[[
	Upvalues:
		[1] = WhatsNew
		[2] = InputMode
		[3] = localPlayer
		[4] = ReplicatedStorage
		[5] = state_table
		[6] = entryTable
		[7] = DrawStyles
		[8] = Outfits
		[9] = Shamisen
	--]]
	local Owner = WhatsNew.listed(param)

	if Owner and (Owner.Touch and not InputMode.isTouch()) then
		return false
	end

	if Owner and (Owner.Keys and InputMode.isTouch()) then
		return false
	end

	if Owner and (Owner.Has and localPlayer:GetAttribute(Owner.Has) ~= true) then
		return false
	end

	if Owner and (Owner.Owner and ReplicatedStorage:GetAttribute("PrivateServerOwner") ~= localPlayer.UserId) then
		return false
	end

	if state_table[flag_3] then
		if entryTable[flag_3] == nil then
			Owner = false
		else
			Owner = entryTable[flag_3][param] == true
		end

		return Owner
	end

	if flag_3 ~= "Character.Loadout" then
		Owner = Outfits.byKey(param)
		return (not Owner or Owner.Pass ~= Shamisen.PASS) and true or Shamisen.shownTo(localPlayer)
	end

	Owner = string.match(param, "^DrawStyle%.(.+)$")
	local flag_4

	if Owner then
		flag_4 = DrawStyles.get(Owner)
	else
		flag_4 = nil
	end

	if flag_4 == nil then
		Owner = false
	else
		Owner = DrawStyles.shown(flag_4, localPlayer)
	end

	return Owner
end

local function markUp(Under: string) --[[ Line: 136 ]]
	--[[
	Upvalues:
		[1] = collection_3
		[2] = WhatsNew
	--]]
	while Under do
		collection_3[Under] = true
		local Title = WhatsNew.PLACES[Under]

		if Title == nil or Title.Title then
			break
		end

		Under = Title.Under
	end
end

local function compute() --[[ Line: 149 ]]
	--[[
	Upvalues:
		[1] = collection_2
		[2] = collection_3
		[3] = localPlayer
		[4] = HttpService
		[5] = Outfits
		[6] = WhatsNew
		[7] = collectionTable
		[8] = collectionState
		[9] = present_2
		[10] = collectionData
	--]]
	collection_2 = {}
	collection_3 = {}

	if localPlayer:GetAttribute("Loaded") ~= true then
		return
	end

	local Level = localPlayer:GetAttribute("Level")
	local Owned = localPlayer:GetAttribute("Owned")
	local v_2

	if type(Owned) == "string" then
		local JSONDecode_2
		JSONDecode_2, v_2 = pcall(HttpService.JSONDecode, HttpService, Owned)

		if not JSONDecode_2 then
			v_2 = nil
		end
	else
		v_2 = nil
	end

	local flag_5 = Outfits.withPasses(type(v_2) ~= "table" and {} or v_2, localPlayer)

	local function add(param_2: string, Under_2: string) --[[ Line: 157 ]]
		--[[
		Upvalues:
			[1] = collection_2
			[2] = collection_3
			[3] = WhatsNew
		--]]
		local v_3 = collection_2[param_2] or {}
		v_3[Under_2] = true
		collection_2[param_2] = v_3

		while Under_2 do
			collection_3[Under_2] = true
			local Title_2 = WhatsNew.PLACES[Under_2]

			if Title_2 == nil or Title_2.Title then
				break
			end

			Under_2 = Title_2.Under
		end
	end

	for index, Id in WhatsNew.ITEMS do
		if collectionTable[Id.Id] or collectionState[Id.Id] then
			continue
		end

		for index_2, Under_3 in WhatsNew.placesOf(Id.Id) do
			if not present_2(Under_3, Id.Id) then
				continue
			end

			local v_4 = collection_2[Id.Id] or {}
			v_4[Under_3] = true
			collection_2[v_13] = v_4

			while Under_3 do
				collection_3[Under_3] = true
				local Title_3 = WhatsNew.PLACES[Under_3]

				if Title_3 == nil or Title_3.Title then
					break
				end

				local Under_3 = Title_3.Under
			end
		end
	end

	for index_3, entry_2 in WhatsNew.looks() do
		local flag_6 = Outfits.keyOf(entry_2)

		if collectionTable[flag_6] or collectionState[flag_6] or not WhatsNew.available(entry_2, type(Level) ~= "number" and 1 or Level, flag_5) then
			continue
		end

		local Under_4 = WhatsNew.lookPlace(entry_2)

		if Under_4 then
			local v_5 = collection_2[flag_6] or {}
			v_5[Under_4] = true
			collection_2[flag_6] = v_5

			while Under_4 do
				collection_3[Under_4] = true
				local Title_4 = WhatsNew.PLACES[Under_4]

				if Title_4 == nil or Title_4.Title then
					break
				end

				Under_4 = Title_4.Under
			end
		end
	end

	for Under_5, collection_4 in collectionData do
		for index_4, collection_5 in collection_4 do
			local collection_6, v_6 = pcall(collection_5)

			if not (collection_6 and v_6) then
				continue
			end

			while true do
				if not Under_5 then
					break
				end

				collection_3[Under_5] = true
				local Title_5 = WhatsNew.PLACES[Under_5]

				if Title_5 == nil or Title_5.Title then
					break
				end

				local Under_5 = Title_5.Under
			end
		end
	end
end

local function draw() --[[ Line: 194 ]]
	--[[
	Upvalues:
		[1] = collection
		[2] = entry
	--]]
	local v_7 = {}

	for index_5, collection_7 in collection do
		local Dot = collection_7.Dot

		if Dot.Parent == nil then
			entry[Dot] = nil
		else
			table.insert(v_7, collection_7)
			local Shows, flag_7 = pcall(collection_7.Shows)

			if Shows then
				Shows = flag_7 == true
			end

			flag_7 = Shows and entry[Dot]

			if flag_7 then
				flag_7()
			end

			if Dot.Visible ~= Shows then
				Dot.Visible = Shows
			end
		end
	end

	collection = v_7
end

local function refresh() --[[ Line: 218 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = compute
		[3] = draw
	--]]
	if not flag then
		flag = true
		task.defer(function() --[[ Line: 223 ]]
			--[[
			Upvalues:
				[1] = flag
				[2] = compute
				[3] = draw
			--]]
			flag = false
			compute()
			draw()
		end)
	end
end

local function make(param_3: number) --[[ Line: 231 ]]
	--[[
	Upvalues:
		[1] = color
	--]]
	local NewDot = Instance.new("Frame")
	NewDot.Name = "NewDot"
	NewDot.Size = UDim2.fromOffset(param_3, param_3)
	NewDot.BackgroundColor3 = color
	NewDot.BorderSizePixel = 0
	NewDot.Visible = false
	local uiStyle = Instance.new("UICorner")
	uiStyle.CornerRadius = UDim.new(1, 0)
	uiStyle.Parent = NewDot
	return NewDot
end

local function corner(self: userdata) --[[ Line: 246 ]]
	--[[
	Upvalues:
		[1] = make
	--]]
	local gui = make(9)
	gui.AnchorPoint = Vector2.new(0.5, 0.5)
	gui.Position = UDim2.new(1, -2, 0, 3)
	gui.ZIndex = 8
	gui.Parent = self
	return gui
end
isNewTable.corner = corner

local function afterCaption(self_2: userdata) --[[ Line: 256 ]]
	--[[
	Upvalues:
		[1] = make
	--]]
	local gui_2 = make(9)
	gui_2.AnchorPoint = Vector2.new(0, 0.5)
	gui_2.Position = UDim2.new(1, 8, 0.5, -1)
	gui_2.Parent = self_2
	return gui_2
end
isNewTable.afterCaption = afterCaption

local function drawnSize(AbsoluteSize: userdata) --[[ Line: 265 ]]
	--[[
	Upvalues:
		[1] = ScreenScale
	--]]
	local Offset = AbsoluteSize.Size.X.Offset
	local value = Offset <= 0 and 0 or AbsoluteSize.AbsoluteSize.X / Offset

	if value <= 0 then
		value = ScreenScale.get()
	end

	return AbsoluteSize.TextBounds / math.max(value, 0.01)
end

local function afterWord(self_3: userdata, param_4: number?) --[[ Line: 277 ]]
	--[[
	Upvalues:
		[1] = make
		[2] = ScreenScale
		[3] = entry
	--]]
	local param_5 = param_4 or 9
	local value_2 = param_5 <= 7 and 3 or 8
	local gui_3 = make(param_5)
	gui_3.AnchorPoint = Vector2.new(0, 0.5)

	local function place_2() --[[ Line: 282 ]]
		--[[
		Upvalues:
			[1] = self_3
			[2] = ScreenScale
			[3] = value_2
			[4] = gui_3
		--]]
		local gui_4 = self_3
		local Offset_2 = gui_4.Size.X.Offset
		local value_3 = Offset_2 <= 0 and 0 or gui_4.AbsoluteSize.X / Offset_2

		if value_3 <= 0 then
			value_3 = ScreenScale.get()
		end

		local X = gui_4.TextBounds / math.max(value_3, 0.01)
		local v_8 = X.X + value_2 + 0.5
		gui_4 = math.floor(v_8)

		if self_3.TextYAlignment == Enum.TextYAlignment.Top then
			local value_4 = X.Y / 2 + 0.5
			local v_9 = UDim2.fromOffset(gui_4, math.floor(value_4) - 1)
		else
			local uDim2 = UDim2.new(0, gui_4, 0.5, -1)
		end

		if gui_3.Position ~= X then
			gui_3.Position = X
		end
	end

	place_2()
	self_3:GetPropertyChangedSignal("TextBounds"):Connect(place_2)
	self_3:GetPropertyChangedSignal("AbsoluteSize"):Connect(place_2)
	entry[gui_3] = place_2
	gui_3.Parent = self_3
	return gui_3
end
isNewTable.afterWord = afterWord

local function isNew(self_4: string, param_6: string?) --[[ Line: 300 ]]
	--[[
	Upvalues:
		[1] = collection_2
	--]]
	local entryState = collection_2[self_4]

	if entryState == nil then
		return false
	else
		return param_6 == nil and true or entryState[param_6] == true
	end
end
isNewTable.isNew = isNew

local function has(self_5: string) --[[ Line: 309 ]]
	--[[
	Upvalues:
		[1] = collection_3
	--]]
	return collection_3[self_5] == true
end
isNewTable.has = has

local function bind(self_6: userdata, param_7: (...any) -> ...any) --[[ Line: 314 ]]
	--[[
	Upvalues:
		[1] = collection
	--]]
	local collection_8 = collection
	table.insert(collection_8, {
		nil,
		["type"] = nil,
		["Dot"] = self_6,
		["Shows"] = param_7
	})
	local param_8
	param_8, collection_8 = pcall(param_7)

	if param_8 then
		param_8 = collection_8 == true
	end

	self_6.Visible = param_8
end
isNewTable.bind = bind

local function item(self_7: userdata, param_9: string, param_10: string?) --[[ Line: 321 ]]
	--[[
	Upvalues:
		[1] = isNewTable
	--]]
	isNewTable.bind(self_7, function() --[[ Line: 322 ]]
		--[[
		Upvalues:
			[1] = isNewTable
			[2] = param_9
			[3] = param_10
		--]]
		return isNewTable.isNew(param_9, param_10)
	end)
end
isNewTable.item = item

local function place(self_8: userdata, flag_8: string, param_11: ((...any) -> ...any)?) --[[ Line: 328 ]]
	--[[
	Upvalues:
		[1] = isNewTable
		[2] = collection_3
	--]]
	isNewTable.bind(self_8, function() --[[ Line: 329 ]]
		--[[
		Upvalues:
			[1] = collection_3
			[2] = flag_8
			[3] = param_11
		--]]
		local flag_9

		if collection_3[flag_8] == true then
			flag_9 = param_11 == nil and true or param_11()
		else
			flag_9 = false
		end

		return flag_9
	end)
end
isNewTable.place = place

local function seen(self_9: string, flag_10: string?) --[[ Line: 336 ]]
	--[[
	Upvalues:
		[1] = collectionState
		[2] = isNewTable
		[3] = compute
		[4] = draw
		[5] = NewSeen
	--]]
	if not collectionState[self_9] and isNewTable.isNew(self_9, flag_10) then
		collectionState[self_9] = true
		compute()
		draw()

		if NewSeen then
			NewSeen:FireServer(self_9)
		end
	end
end
isNewTable.seen = seen

local function present(self_10: string, flag_11: string, flag_12: boolean) --[[ Line: 349 ]]
	--[[
	Upvalues:
		[1] = entryTable
		[2] = flag
		[3] = compute
		[4] = draw
	--]]
	local entryData = entryTable[self_10] or {}
	entryTable[self_10] = entryData

	if entryData[flag_11] == true ~= flag_12 then
		entryData[flag_11] = flag_12 and true or nil

		if flag then
			return
		end

		flag = true
		task.defer(function() --[[ Line: 223 ]]
			--[[
			Upvalues:
				[1] = flag
				[2] = compute
				[3] = draw
			--]]
			flag = false
			compute()
			draw()
		end)
	end
end
isNewTable.present = present

local function addSource(self_11: string, param_12: (...any) -> ...any) --[[ Line: 359 ]]
	--[[
	Upvalues:
		[1] = collectionData
		[2] = flag
		[3] = compute
		[4] = draw
	--]]
	collectionData[self_11] = collectionData[self_11] or {}
	table.insert(collectionData[self_11], param_12)

	if not flag then
		flag = true
		task.defer(function() --[[ Line: 223 ]]
			--[[
			Upvalues:
				[1] = flag
				[2] = compute
				[3] = draw
			--]]
			flag = false
			compute()
			draw()
		end)
	end
end
isNewTable.addSource = addSource

isNewTable.refresh = refresh

local function readSeen() --[[ Line: 368 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = HttpService
		[3] = collectionTable
		[4] = collectionState
	--]]
	local NewSeen_2 = localPlayer:GetAttribute("NewSeen")
	local collection_9

	if type(NewSeen_2) == "string" then
		local JSONDecode_3
		JSONDecode_3, collection_9 = pcall(HttpService.JSONDecode, HttpService, NewSeen_2)

		if not JSONDecode_3 then
			collection_9 = nil
		end
	else
		collection_9 = nil
	end

	collectionTable = {}

	if type(collection_9) == "table" then
		for index_6, collection_10 in collection_9 do
			if type(collection_10) ~= "string" then
				continue
			end

			collectionTable[collection_10] = true
			collectionState[collection_10] = nil
		end
	end
end

local function start() --[[ Line: 381 ]]
	--[[
	Upvalues:
		[1] = readSeen
		[2] = localPlayer
		[3] = flag
		[4] = compute
		[5] = draw
		[6] = Shamisen
		[7] = refresh
		[8] = ReplicatedStorage
		[9] = InputMode
		[10] = NewSeen
		[11] = RunService
		[12] = isNewTable
		[13] = collection_2
		[14] = collection_3
		[15] = collectionState
		[16] = collection
		[17] = collectionTable
	--]]
	readSeen()
	localPlayer:GetAttributeChangedSignal("NewSeen"):Connect(function() --[[ Line: 383 ]]
		--[[
		Upvalues:
			[1] = readSeen
			[2] = flag
			[3] = compute
			[4] = draw
		--]]
		readSeen()

		if not flag then
			flag = true
			task.defer(function() --[[ Line: 223 ]]
				--[[
				Upvalues:
					[1] = flag
					[2] = compute
					[3] = draw
				--]]
				flag = false
				compute()
				draw()
			end)
		end
	end)

	for index_7, entry_3 in {
		"Owned",
		"Level",
		"Loaded",
		"Quests",
		"QuestsSeen",
		Shamisen.PASS
	} do
		localPlayer:GetAttributeChangedSignal(entry_3):Connect(refresh)
	end

	ReplicatedStorage:GetAttributeChangedSignal(Shamisen.ON_SALE):Connect(refresh)
	ReplicatedStorage:GetAttributeChangedSignal("PrivateServerOwner"):Connect(refresh)
	InputMode.changed(function() --[[ Line: 392 ]]
		--[[
		Upvalues:
			[1] = flag
			[2] = compute
			[3] = draw
		--]]
		if not flag then
			flag = true
			task.defer(function() --[[ Line: 223 ]]
				--[[
				Upvalues:
					[1] = flag
					[2] = compute
					[3] = draw
				--]]
				flag = false
				compute()
				draw()
			end)
		end
	end)
	compute()
	draw()
	task.spawn(function() --[[ Line: 397 ]]
		--[[
		Upvalues:
			[1] = NewSeen
			[2] = ReplicatedStorage
		--]]
		NewSeen = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("NewSeen")
	end)
	task.spawn(function() --[[ Line: 400 ]]
		--[[
		Upvalues:
			[1] = flag
			[2] = compute
			[3] = draw
		--]]
		while true do
			repeat
				task.wait(60)
			until not flag

			flag = true
			task.defer(function() --[[ Line: 223 ]]
				--[[
				Upvalues:
					[1] = flag
					[2] = compute
					[3] = draw
				--]]
				flag = false
				compute()
				draw()
			end)
		end
	end)

	if RunService:IsStudio() then
		local StudioNewDotsInput = Instance.new("BindableFunction")
		StudioNewDotsInput.Name = "StudioNewDotsInput"

		local function OnInvoke(self_12: string?, flag_13, flag_14) --[[ Line: 409 ]]
			--[[
			Upvalues:
				[1] = isNewTable
				[2] = collection_2
				[3] = collection_3
				[4] = collectionState
				[5] = collection
				[6] = collectionTable
			--]]
			if self_12 == "Seen" and type(flag_13) == "string" then
				if type(flag_14) ~= "string" then
					flag_14 = nil
				end

				isNewTable.seen(flag_13, flag_14)
			end

			local v_10 = {}
			local v_11 = {}
			local v_12 = {}

			for index_8, collection_11 in collection_2 do
				local valueTable = {}

				for index_9 in collection_11 do
					table.insert(valueTable, index_9)
				end

				table.sort(valueTable)
				v_10[index_8] = valueTable
			end

			for index_10 in collection_3 do
				table.insert(v_11, index_10)
			end

			table.sort(v_11)

			for index_11 in collectionState do
				table.insert(v_12, index_11)
			end

			for index_12, collection_12 in collection do
				if collection_12.Dot.Parent == nil or not collection_12.Dot.Visible then
					continue
				end

				local valueTable = valueTable + 1
			end

			for index_13 in collectionTable do
				local value_5 = value_5 + 1
			end

			return {
				["UserId"] = nil,
				["Character.Loadout"] = nil,
				nil,
				["match"] = nil,
				["^DrawStyle%.(.+)$"] = nil,
				["get"] = nil,
				["New"] = v_10,
				["Has"] = v_11,
				["Seen"] = 0,
				["Clicked"] = v_12,
				["Bound"] = #collection,
				["Showing"] = 0
			}
		end
		StudioNewDotsInput.OnInvoke = OnInvoke

		StudioNewDotsInput.Parent = ReplicatedStorage
	end
end
isNewTable.start = start

return isNewTable
