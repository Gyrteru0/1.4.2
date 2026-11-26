-- [[ game.StarterPlayer.StarterPlayerScripts.Client.NameStyle ]]
-- Decompiled with x2125.xyz
local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TextChatService = game:GetService("TextChatService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local PlayerNames = require(Shared.PlayerNames)
local UIState = require(script.Parent.UIState)
local prefixForTable = {}
local collection = {}
local collectionTable = {}
local PrefixText = nil
local gmatch = nil

local function get() --[[ Line: 66 ]]
	--[[
	Upvalues:
		[1] = PlayerNames
		[2] = UIState
	--]]
	return PlayerNames.clean(UIState.Settings.PlayerNames)
end
prefixForTable.get = get

local function changed(self: (...any) -> ...any) --[[ Line: 70 ]]
	--[[
	Upvalues:
		[1] = collection
	--]]
	table.insert(collection, self)
end
prefixForTable.changed = changed

local function text(self_2: string?, param: string?) --[[ Line: 74 ]]
	--[[
	Upvalues:
		[1] = PlayerNames
		[2] = prefixForTable
	--]]
	return PlayerNames.text(self_2, param, prefixForTable.get())
end
prefixForTable.text = text

local function inBrackets(self_3: string?, param_2: string?) --[[ Line: 78 ]]
	--[[
	Upvalues:
		[1] = PlayerNames
		[2] = prefixForTable
	--]]
	return PlayerNames.inBrackets(self_3, param_2, prefixForTable.get())
end
prefixForTable.inBrackets = inBrackets

local function after(self_4: string, param_3: string?, param_4: string?) --[[ Line: 82 ]]
	--[[
	Upvalues:
		[1] = PlayerNames
		[2] = prefixForTable
	--]]
	return PlayerNames.after(self_4, param_3, param_4, prefixForTable.get())
end
prefixForTable.after = after

local function of(self_5: userdata) --[[ Line: 86 ]]
	--[[
	Upvalues:
		[1] = prefixForTable
	--]]
	return prefixForTable.text(self_5.DisplayName, self_5.Name)
end
prefixForTable.of = of

local function swapAll(param_5: string, collection_2) --[[ Line: 92 ]]
	local v_1 = {}

	while 1 <= #param_5 do
		local flag = nil
		local From = nil

		for index, collection_3 in collection_2 do
			local flag_2 = string.find(param_5, collection_3.From, v_3, true)

			if not flag_2 or flag ~= nil and (flag_2 >= flag and (flag_2 ~= flag or (not From or #collection_3.From <= #From.From))) then
				continue
			end

			From = collection_3
			flag = flag_2
		end

		if flag == nil or From == nil then
			local flag_2 = string.sub(param_5, v_3)
			table.insert(v_1, flag_2)
			break
		end

		local flag_2 = flag - 1
		local v_2 = string.sub(param_5, v_3, flag_2)
		table.insert(v_1, v_2)
		table.insert(v_1, From.To)
		local v_3 = flag + #From.From
	end

	return table.concat(v_1)
end

local function prefixFor(self_6: string, collection_4, param_6: string?) --[[ Line: 116 ]]
	--[[
	Upvalues:
		[1] = PlayerNames
		[2] = prefixForTable
		[3] = swapAll
	--]]
	local flagTable = {}
	local value

	for index_2, collection_5 in collection_4 do
		local DisplayName = collection_5.DisplayName

		if type(DisplayName) ~= "string" or DisplayName == "" then
			continue
		end

		local flag_3 = PlayerNames.text(DisplayName, collection_5.Name, param_6 or prefixForTable.get())

		if flag_3 ~= DisplayName then
			table.insert(flagTable, {
				["text"] = nil,
				["inBrackets"] = nil,
				["From"] = DisplayName,
				["To"] = flag_3
			})
		end
	end

	if #flagTable == 0 then
		return self_6
	end

	local DisplayName = {}

	while 1 <= #self_6 do
		value = string.find(self_6, "<", flag_3, true)
		local value_2

		if value then
			value_2 = string.find(self_6, ">", value, true)
		else
			value_2 = nil
		end

		if value == nil or value_2 == nil then
			local v_4 = string.sub(self_6, flag_3)
			table.insert(DisplayName, swapAll(v_4, flagTable))
			break
		end

		local v_5 = value - 1
		local v_6 = string.sub(self_6, flag_3, v_5)
		table.insert(DisplayName, swapAll(v_6, flagTable))
		v_6 = string.sub(self_6, value, value_2)
		table.insert(DisplayName, v_6)
		local flag_3 = value_2 + 1
	end

	return table.concat(DisplayName)
end
prefixForTable.prefixFor = prefixFor

local function onIncoming(TextChannel: userdata) --[[ Line: 148 ]]
	--[[
	Upvalues:
		[1] = prefixForTable
		[2] = PlayerNames
		[3] = Players
		[4] = PrefixText
		[5] = gmatch
	--]]
	local v_7 = TextChannel.TextSource

	if v_7 == nil or prefixForTable.get() == PlayerNames.DEFAULT then
		return nil
	end

	local v_8 = {}
	local flag_4 = Players:GetPlayerByUserId(v_7.UserId)

	if flag_4 then
		table.insert(v_8, flag_4)
	end

	v_7 = TextChannel.TextChannel

	if v_7 then
		local v_12 = v_7.Name

		if string.sub(v_12, 1, 11) == "RBXWhisper:" then
			v_12 = string.gmatch
			local v_11 = v_7.Name

			for index_3 in v_12(string.sub(v_11, 12), "%d+") do
				v_7 = Players:GetPlayerByUserId(tonumber(index_3) or 0)

				if not v_7 or v_7 == flag_4 then
					continue
				end

				table.insert(v_8, v_7)
			end
		end
	end

	local v_11 = TextChannel.PrefixText
	PrefixText = v_11
	local v_12 = prefixForTable.prefixFor(v_11, v_8)

	if v_12 == v_11 then
		gmatch = nil
		return nil
	end

	gmatch = v_12
	local TextChatMessageProperties = Instance.new("TextChatMessageProperties")
	TextChatMessageProperties.PrefixText = v_12
	return TextChatMessageProperties
end

local function drawLabel(gui: userdata) --[[ Line: 181 ]]
	--[[
	Upvalues:
		[1] = prefixForTable
		[2] = PlayerNames
	--]]
	local Account = gui:GetAttribute("Account")

	if type(Account) == "string" and Account ~= "" then
		local v_13 = prefixForTable.get()
		local GameName = gui:GetAttribute("GameName")
		local flag_5 = PlayerNames.after(type(GameName) ~= "string" and "" or GameName, gui:GetAttribute("Nickname"), Account, v_13)

		if gui.Text ~= flag_5 then
			gui.Text = flag_5
		end

		flag_5 = gui:GetAttribute("Size" .. v_13)

		if type(flag_5) == "number" and gui.TextSize ~= flag_5 then
			gui.TextSize = flag_5
		end
	end
end

local function watch(AttributeChanged: userdata) --[[ Line: 198 ]]
	--[[
	Upvalues:
		[1] = collectionTable
		[2] = drawLabel
	--]]
	if AttributeChanged:IsA("TextLabel") and not collectionTable[AttributeChanged] then
		local function redraw() --[[ Line: 202 ]]
			--[[
			Upvalues:
				[1] = drawLabel
				[2] = AttributeChanged
			--]]
			drawLabel(AttributeChanged)
		end

		collectionTable[AttributeChanged] = { AttributeChanged.AttributeChanged:Connect(redraw), AttributeChanged:GetPropertyChangedSignal("Text"):Connect(redraw), AttributeChanged:GetPropertyChangedSignal("TextSize"):Connect(redraw) }
		drawLabel(AttributeChanged)
	end
end

local function unwatch(param_7: userdata) --[[ Line: 213 ]]
	--[[
	Upvalues:
		[1] = collectionTable
	--]]
	local collection_6 = collectionTable[param_7]

	if collection_6 then
		collectionTable[param_7] = nil

		for index_4, collection_7 in collection_6 do
			collection_7:Disconnect()
		end
	end
end

local function set(self_7: string) --[[ Line: 223 ]]
	--[[
	Upvalues:
		[1] = PlayerNames
		[2] = prefixForTable
		[3] = UIState
		[4] = collectionTable
		[5] = drawLabel
		[6] = collection
	--]]
	local flag_6 = PlayerNames.clean(self_7)

	if prefixForTable.get() ~= flag_6 then
		UIState.set("PlayerNames", flag_6)

		for index_5 in collectionTable do
			drawLabel(index_5)
		end

		for index_6, collection_8 in collection do
			task.spawn(collection_8)
		end
	end
end
prefixForTable.set = set

local function start() --[[ Line: 237 ]]
	--[[
	Upvalues:
		[1] = TextChatService
		[2] = onIncoming
		[3] = CollectionService
		[4] = watch
		[5] = unwatch
		[6] = RunService
		[7] = prefixForTable
		[8] = collectionTable
		[9] = PrefixText
		[10] = gmatch
		[11] = ReplicatedStorage
	--]]
	TextChatService.OnIncomingMessage = onIncoming
	CollectionService:GetInstanceAddedSignal("PlayerNameText"):Connect(watch)
	CollectionService:GetInstanceRemovedSignal("PlayerNameText"):Connect(unwatch)

	for index_7, entry in CollectionService:GetTagged("PlayerNameText") do
		watch(entry)
	end

	if RunService:IsStudio() then
		local StudioNameStyleInput = Instance.new("BindableFunction")
		StudioNameStyleInput.Name = "StudioNameStyleInput"

		local function OnInvoke(self_8: string, param_8, param_9, param_10) --[[ Line: 247 ]]
			--[[
			Upvalues:
				[1] = prefixForTable
				[2] = collectionTable
				[3] = PrefixText
				[4] = gmatch
			--]]
			if self_8 == "Set" then
				prefixForTable.set(param_8)
			elseif self_8 == "Prefix" then
				return prefixForTable.prefixFor(param_8, param_9, param_10)
			end

			local v_14 = {}

			for label in collectionTable do
				local state_table = {
					["get"] = nil,
					["table"] = nil,
					["Text"] = label.Text,
					["TextSize"] = label.TextSize
				}
				table.insert(v_14, state_table)
			end

			return {
				["after"] = nil,
				["DisplayName"] = nil,
				["Name"] = nil,
				["of"] = nil,
				["Style"] = prefixForTable.get(),
				["Labels"] = v_14,
				["LastSeen"] = PrefixText,
				["LastSent"] = gmatch
			}
		end
		StudioNameStyleInput.OnInvoke = OnInvoke

		StudioNameStyleInput.Parent = ReplicatedStorage
	end
end
prefixForTable.start = start

return prefixForTable
