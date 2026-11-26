-- [[ game.StarterPlayer.StarterPlayerScripts.Client.Items ]]
-- Decompiled with x2125.xyz
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Ghost = require(Shared.Ghost)
local Lang = require(Shared.Lang)
local ItemIcon = require(script.Parent.ItemIcon)
local Language = require(script.Parent.Language)
local UIState = require(script.Parent.UIState)
local WaxApply = require(script.Parent.WaxApply)
local mark = Lang.mark
local vector2 = Vector2.new(96, 112)
local v_1 = {}
local localPlayer = Players.LocalPlayer

local function ownedItems() --[[ Line: 68 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = HttpService
		[3] = Ghost
	--]]
	local v_2 = {}
	local Owned = localPlayer:GetAttribute("Owned")
	local entry

	if type(Owned) == "string" then
		local JSONDecode
		JSONDecode, entry = pcall(HttpService.JSONDecode, HttpService, Owned)

		if JSONDecode then
			if type(entry) ~= "table" then
				entry = v_2
			end
		else
			entry = v_2
		end
	else
		entry = v_2
	end

	v_2 = {}

	for index, Owned_2 in Ghost.items() do
		if not entry[Owned_2.Owned] then
			continue
		end

		table.insert(v_2, Owned_2)
	end

	return v_2
end

local function label_2(param: userdata, param_2: number, param_3: userdata, textColor: userdata, param_4: number) --[[ Line: 86 ]]
	local label = Instance.new("TextLabel")
	label.BackgroundTransparency = 1
	label.Text = ""
	label.TextSize = param_2
	label.FontFace = param_3
	label.TextColor3 = textColor
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.TextWrapped = true
	label.AutomaticSize = Enum.AutomaticSize.Y
	label.Size = UDim2.fromOffset(300, 0)
	label.LayoutOrder = param_4
	label.Parent = param
	return label
end

local function fill(self: userdata, param_5: userdata, Regular) --[[ Line: 102 ]]
	--[[
	Upvalues:
		[1] = vector2
		[2] = label_2
		[3] = Language
		[4] = mark
		[5] = WaxApply
		[6] = Ghost
		[7] = localPlayer
		[8] = UIState
		[9] = ownedItems
		[10] = ItemIcon
		[11] = RunService
		[12] = ReplicatedStorage
	--]]
	local Grid = Instance.new("Frame")
	Grid.Name = "Grid"
	Grid.BackgroundTransparency = 1
	Grid.Size = UDim2.fromOffset(300, vector2.Y)
	Grid.LayoutOrder = 1
	local uiStyle = Instance.new("UIGridLayout")
	uiStyle.CellSize = UDim2.fromOffset(vector2.X, vector2.Y)
	uiStyle.CellPadding = UDim2.fromOffset(8, 8)
	uiStyle.SortOrder = Enum.SortOrder.LayoutOrder
	uiStyle.Parent = Grid
	Grid.Parent = param_5
	local Empty = label_2(param_5, 15, Regular.Regular, Regular.Soft, 2)
	Empty.Name = "Empty"
	Language.bind(Empty, mark("No items yet."))
	local Gap = Instance.new("Frame")
	Gap.Name = "Gap"
	Gap.BackgroundTransparency = 1
	Gap.Size = UDim2.fromOffset(300, 2)
	Gap.LayoutOrder = 3
	Gap.Parent = param_5
	local Tag = label_2(param_5, 13, Regular.Bold, Regular.Soft, 4)
	Tag.Name = "Tag"
	local Use = label_2(param_5, 16, Regular.Regular, Regular.Ink, 5)
	Use.Name = "Use"
	local Status = label_2(param_5, 16, Regular.Bold, Regular.Ink, 6)
	Status.Name = "Status"
	Status.Visible = false

	local function applyNow() --[[ Line: 136 ]]
		--[[
		Upvalues:
			[1] = Regular
			[2] = WaxApply
		--]]
		if Regular.Close then
			Regular.Close()
		end

		WaxApply.apply()
	end

	local Apply = Regular.Item(param_5, mark("APPLY"), 7, applyNow)
	Apply.Name = "Apply"
	Apply.Visible = false
	Regular.Item(param_5, mark("BACK"), 99, function() --[[ Line: 146 ]]
		--[[
		Upvalues:
			[1] = Regular
		--]]
		Regular.Back()
	end)
	local collection = {}
	local entryTable = {}
	local flag = nil

	local function showPicked() --[[ Line: 154 ]]
		--[[
		Upvalues:
			[1] = flag
			[2] = Ghost
			[3] = collection
			[4] = localPlayer
			[5] = Language
			[6] = Tag
			[7] = Use
			[8] = Status
			[9] = Apply
			[10] = UIState
		--]]
		if flag then
			local WaxLeft = Ghost.item(flag)
		else
			local WaxLeft = nil
		end

		local WaxLeft_2

		for index_2, collection_2 in collection do
			collection_2.Chosen.Enabled = index_2 == flag

			if index_2 ~= Ghost.Wax.Key then
				continue
			end

			WaxLeft_2 = localPlayer:GetAttribute("WaxLeft")
			collection_2.Word.Text = Language.t("{count} LEFT", {
				["ownedItems"] = nil,
				["count"] = type(WaxLeft_2) ~= "number" and 0 or WaxLeft_2
			})
			collection_2.Word.Visible = true
		end

		Tag.Visible = WaxLeft ~= nil
		Use.Visible = WaxLeft ~= nil
		Tag.Text = not WaxLeft and "" or Language.t(WaxLeft.Tag)
		Use.Text = not WaxLeft and "" or Language.t(WaxLeft.Use) .. (not WaxLeft.More and "" or "\n" .. Language.t(WaxLeft.More))

		if WaxLeft == nil then
			WaxLeft_2 = false
		else
			WaxLeft_2 = WaxLeft.Owned == Ghost.Wax.Key
		end

		local WaxLeft = localPlayer:GetAttribute("WaxLeft")
		local v_3 = localPlayer:GetAttribute("WaxUntil")
		local value = type(v_3) ~= "number" and 0 or v_3 - workspace:GetServerTimeNow()

		if WaxLeft_2 and value > 0 then
			v_3 = Status
			local ApplyTable = {
				["Size"] = nil
			}
			local v_4 = value / 60
			local v_5 = math.ceil(v_4)
			ApplyTable.minutes = math.max(1, v_5)
			v_3.Text = Language.t("Waxed: {minutes} min left.", ApplyTable)
		elseif WaxLeft_2 and (type(WaxLeft) ~= "number" or WaxLeft <= 0) then
			Status.Text = Language.t("Empty. The TRAVELLING MERCHANT sells more.")
		else
			Status.Text = ""
		end

		Status.Visible = Status.Text ~= ""
		local ApplyTable = Apply

		if WaxLeft_2 then
			if UIState.Playing == true and type(WaxLeft) == "number" then
				WaxLeft_2 = WaxLeft > 0
			else
				WaxLeft_2 = false
			end
		end

		ApplyTable.Visible = WaxLeft_2
	end

	local function pick(flag_2: string) --[[ Line: 184 ]]
		--[[
		Upvalues:
			[1] = collection
			[2] = flag
			[3] = showPicked
		--]]
		if collection[flag_2] then
			flag = flag_2
			showPicked()
		end
	end

	local function redraw() --[[ Line: 191 ]]
		--[[
		Upvalues:
			[1] = ownedItems
			[2] = entryTable
			[3] = collection
			[4] = ItemIcon
			[5] = vector2
			[6] = flag
			[7] = showPicked
			[8] = Grid
			[9] = Empty
		--]]
		local collection_3 = ownedItems()
		table.clear(entryTable)
		local entryState = {}

		for index_3, collection_4 in collection_3 do
			entryState[collection_4.Owned] = true
			table.insert(entryTable, collection_4.Owned)
			local Button = collection[collection_4.Owned]

			if Button == nil then
				Button = ItemIcon.tile(collection_4, vector2)
				Button.Button.Name = "Item_" .. collection_4.Key
				local Owned_3 = collection_4.Owned
				Button.Button.Activated:Connect(function() --[[ Line: 203 ]]
					--[[
					Upvalues:
						[1] = Owned_3
						[2] = collection
						[3] = flag
						[4] = showPicked
					--]]
					if collection[Owned_3] then
						flag = v_8
						showPicked()
					end
				end)
				Button.Button.Parent = Grid
				collection[Owned_3] = Button
			end

			Button.Button.LayoutOrder = index_3
		end

		for index_4, collection_5 in collection do
			if entryState[index_4] then
				continue
			end

			collection_5.Button:Destroy()
			collection[index_4] = nil
		end

		local value_2 = #collection_3
		local v_6 = value_2 / 3
		local v_7 = math.ceil(v_6)
		local value_3 = math.max(1, v_7)
		Grid.Size = UDim2.fromOffset(300, value_3 * vector2.Y + (value_3 - 1) * 8)
		Grid.Visible = value_2 > 0
		Empty.Visible = value_2 == 0

		if flag == nil or collection[flag] == nil then
			flag = entryTable[1]
		end

		showPicked()
	end

	self:GetPropertyChangedSignal("Visible"):Connect(function() --[[ Line: 229 ]]
		--[[
		Upvalues:
			[1] = self
			[2] = flag
			[3] = redraw
		--]]
		if self.Visible then
			flag = nil
			redraw()
		end
	end)
	localPlayer:GetAttributeChangedSignal("Owned"):Connect(function() --[[ Line: 235 ]]
		--[[
		Upvalues:
			[1] = self
			[2] = redraw
		--]]
		if self.Visible then
			redraw()
		end
	end)

	for index_5, entry_2 in { "WaxLeft", "WaxUntil" } do
		localPlayer:GetAttributeChangedSignal(entry_2):Connect(function() --[[ Line: 241 ]]
			--[[
			Upvalues:
				[1] = self
				[2] = showPicked
			--]]
			if self.Visible then
				showPicked()
			end
		end)
	end

	task.spawn(function() --[[ Line: 248 ]]
		--[[
		Upvalues:
			[1] = self
			[2] = flag
			[3] = Ghost
			[4] = showPicked
		--]]
		while true do
			repeat
				task.wait(1)
			until self.Visible and flag == Ghost.Wax.Key

			showPicked()
		end
	end)
	Language.changed(showPicked)
	redraw()

	if RunService:IsStudio() then
		local StudioItemsInput = Instance.new("BindableFunction")
		StudioItemsInput.Name = "StudioItemsInput"

		local function getStateTable(self_2: string, flag_3) --[[ Line: 262 ]]
			--[[
			Upvalues:
				[1] = collection
				[2] = flag
				[3] = showPicked
				[4] = Apply
				[5] = Regular
				[6] = WaxApply
				[7] = self
				[8] = entryTable
				[9] = Tag
				[10] = Use
				[11] = Empty
				[12] = Status
			--]]
			if self_2 == "Pick" and type(flag_3) == "string" then
				if collection[flag_3] then
					flag = flag_3
					showPicked()
				end
			elseif self_2 == "Apply" and Apply.Visible then
				if Regular.Close then
					Regular.Close()
				end

				WaxApply.apply()
			end

			local state_table = {
				["items"] = nil,
				["insert"] = nil,
				["ownedItems"] = nil,
				["Instance"] = nil,
				["new"] = nil,
				["TextLabel"] = nil,
				["BackgroundTransparency"] = nil,
				[""] = nil,
				["string"] = nil,
				["Shown"] = self.Visible,
				["Owned"] = table.clone(entryTable),
				["Picked"] = flag
			}
			local text

			if Tag.Visible then
				text = Tag.Text
			else
				text = nil
			end

			state_table.Tag = text

			if Use.Visible then
				text = Use.Text
			else
				text = nil
			end

			state_table.Use = text
			state_table.Empty = Empty.Visible

			if Status.Visible then
				text = Status.Text
			else
				text = nil
			end

			state_table.Status = text

			if flag and collection[flag] then
				text = collection[flag].Word.Text
			else
				text = nil
			end

			state_table.Word = text
			state_table.Apply = Apply.Visible
			return state_table
		end
		StudioItemsInput.OnInvoke = getStateTable

		StudioItemsInput.Parent = ReplicatedStorage
	end
end
v_1.fill = fill

return v_1
