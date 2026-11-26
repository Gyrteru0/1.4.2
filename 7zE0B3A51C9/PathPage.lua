-- [[ game.StarterPlayer.StarterPlayerScripts.Client.PathPage ]]
-- Decompiled with x2125.xyz
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local Shared = game:GetService("ReplicatedStorage"):WaitForChild("Shared")
local Economy = require(Shared.Economy)
local Outfits = require(Shared.Outfits)
local Path = require(Shared.Path)
local Lang = require(Shared.Lang)
local ForgeStyle = require(script.Parent.ForgeStyle)
local ItemIcon = require(script.Parent.ItemIcon)
local Language = require(script.Parent.Language)
local MenuScroll = require(script.Parent.MenuScroll)
local QuestTracking = require(script.Parent.QuestTracking)
local mark = Lang.mark
local t = Language.t
local color = Color3.fromRGB(196, 30, 34)
local vector2 = Vector2.new(64, 78)
local vector2_2 = Vector2.new(50, 50)
local localPlayer = Players.LocalPlayer
local v_1 = {}

local function label_2(param: userdata, text: string, value: number, param_2: userdata, textColor: userdata, param_3: number, param_4: number, param_5: number, param_6: boolean?) --[[ Line: 59 ]]
	local label = Instance.new("TextLabel")
	label.BackgroundTransparency = 1
	label.Position = UDim2.fromOffset(param_3, param_4)
	label.Size = UDim2.fromOffset(param_5, value + 6)
	label.FontFace = param_2
	label.TextSize = value
	label.TextColor3 = textColor
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.TextYAlignment = Enum.TextYAlignment.Top
	label.TextWrapped = param_6 == true
	label.Text = text
	label.Parent = param
	return label
end

local function pathOf() --[[ Line: 76 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = HttpService
	--]]
	local Path_2 = localPlayer:GetAttribute("Path")

	if type(Path_2) ~= "string" then
		return nil
	end

	local v_2, Step = pcall(HttpService.JSONDecode, HttpService, Path_2)

	if v_2 and type(Step) == "table" then
		v_2 = Step.Step

		if type(v_2) == "number" then
			return Step
		end
	end

	return nil
end

local state_table = {
	["insert"] = nil,
	["Spins"] = nil,
	["1 free spin"] = nil,
	["{count} free spins"] = nil,
	["Outfit"] = mark("{name} armour"),
	["Sword"] = mark("{name} weapon skin"),
	["Blood"] = mark("{name} skin"),
	["Effect"] = mark("{name} weapon effect")
}

local function rewardWords(Unlocks) --[[ Line: 91 ]]
	--[[
	Upvalues:
		[1] = Economy
		[2] = t
		[3] = Outfits
		[4] = state_table
	--]]
	local v_4 = {}
	local v_5, Kind

	if Unlocks.Ryo then
		table.insert(v_4, Economy.format(Unlocks.Ryo))
	end

	if Unlocks.Spins then
		if Unlocks.Spins == 1 then
			Kind = t("1 free spin")
		else
			Kind = t("{count} free spins", {
				["FontFace"] = nil,
				["count"] = Unlocks.Spins
			})
		end

		table.insert(v_4, Kind)
	end

	for index, entry in Unlocks.Unlocks or {} do
		Kind = Outfits.byKey(entry)

		if not Kind then
			continue
		end

		v_5 = t(Kind.Name)
		local flag = state_table[Kind.Kind or ""]

		if flag then
			v_5 = t(flag, {
				["Top"] = nil,
				["name"] = v_5
			})
		end

		table.insert(v_4, v_5)
	end

	return table.concat(v_4, "  ·  ")
end

local function firstLook(Unlocks_2) --[[ Line: 111 ]]
	--[[
	Upvalues:
		[1] = Outfits
	--]]
	local flag_2

	if Unlocks_2.Unlocks then
		flag_2 = Unlocks_2.Unlocks[1]
	else
		flag_2 = nil
	end

	if flag_2 then
		return Outfits.byKey(flag_2)
	else
		return nil
	end
end

local function ryoTile(X: userdata) --[[ Line: 117 ]]
	--[[
	Upvalues:
		[1] = ForgeStyle
	--]]
	local button = Instance.new("TextButton")
	button.AutoButtonColor = false
	button.BackgroundColor3 = ForgeStyle.PANEL
	button.BackgroundTransparency = 0.2
	button.BorderSizePixel = 0
	button.Size = UDim2.fromOffset(X.X, X.Y)
	button.FontFace = ForgeStyle.NUMBERS
	local v_6 = X.Y * 0.42
	button.TextSize = math.floor(v_6)
	button.TextColor3 = ForgeStyle.TEXT
	button.Text = "両"
	local uiStyle = Instance.new("UIStroke")
	uiStyle.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	uiStyle.Color = ForgeStyle.DIM
	uiStyle.Thickness = 1
	uiStyle.Parent = button
	uiStyle = Instance.new("UIStroke")
	uiStyle.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	uiStyle.Color = ForgeStyle.TEXT
	uiStyle.Thickness = 2
	uiStyle.Enabled = false
	uiStyle.Parent = button
	return {
		["count"] = nil,
		["Unlocks"] = nil,
		["Button"] = button,
		["Chosen"] = uiStyle
	}
end

local function firstOf(value_2: number) --[[ Line: 143 ]]
	--[[
	Upvalues:
		[1] = Path
	--]]
	for index_2 = 1, value_2 - 1 do
		local value_3 = value_3 + #Path.CHAPTERS[index_2].Steps
	end

	return 1
end

local function build(self: userdata, Regular, value_4: number, capCallback: ((...any) -> ...any)?) --[[ Line: 156 ]]
	--[[
	Upvalues:
		[1] = vector2
		[2] = label_2
		[3] = Path
		[4] = color
		[5] = MenuScroll
		[6] = Language
		[7] = Outfits
		[8] = vector2_2
		[9] = ItemIcon
		[10] = ryoTile
		[11] = localPlayer
		[12] = HttpService
		[13] = t
		[14] = rewardWords
		[15] = QuestTracking
		[16] = Economy
	--]]
	local value_5 = value_4 - vector2.X - 12
	local Kicker = label_2(self, "", 13, Regular.Bold, Regular.Soft, 0, 0, value_5)
	Kicker.Name = "Kicker"
	local Title = label_2(self, "", 24, Regular.Light, Regular.Ink, -1, 17, value_5)
	Title.Name = "Title"
	local Line = label_2(self, "", 14, Regular.Regular, Regular.Soft, 0, 50, value_5, true)
	Line.Name = "Line"
	Line.Size = UDim2.fromOffset(value_5, 20)
	local gui = Regular.Line(self, value_5 - 40, UDim2.fromOffset(0, 76))
	gui.BackgroundColor3 = Regular.Soft
	gui.BackgroundTransparency = 0.7
	local capturedVar_u_7 = Regular.Line(self, 0, UDim2.fromOffset(0, 76))
	local text_2 = label_2(self, "", 12, Regular.Regular, Regular.Soft, value_5 - 34, 69, 34)
	text_2.TextXAlignment = Enum.TextXAlignment.Right
	local Reward = label_2(self, "", 13, Regular.Regular, Regular.Soft, 0, 84, value_5, true)
	Reward.Name = "Reward"
	Reward.Size = UDim2.fromOffset(value_5, 36)
	local RewardPicture = Instance.new("Frame")
	RewardPicture.Name = "RewardPicture"
	RewardPicture.BackgroundTransparency = 1
	RewardPicture.Position = UDim2.fromOffset(value_4 - vector2.X, 2)
	RewardPicture.Size = UDim2.fromOffset(vector2.X, vector2.Y)
	RewardPicture.Parent = self
	local Measure = label_2(self, "Ag", 15, Regular.Regular, Regular.Ink, 0, 0, 200)
	Measure.Name = "Measure"
	Measure.TextTransparency = 1

	for index_3, Steps in Path.CHAPTERS do
		local v_8 = #Steps.Steps
		local v_9 = math.max(v_9, v_8)
	end

	local collection = {}

	for index_4 = 1, 0 do
		local frame = Instance.new("Frame")
		frame.Name = "Step" .. index_4
		frame.BackgroundTransparency = 1
		frame.Size = UDim2.fromOffset(value_4, 24)
		frame.Parent = self
		local Box = Instance.new("Frame")
		Box.Name = "Box"
		Box.Position = UDim2.fromOffset(1, 5)
		Box.Size = UDim2.fromOffset(9, 9)
		Box.BorderSizePixel = 0
		Box.Parent = frame
		local uiStyle_2 = Instance.new("UIStroke")
		uiStyle_2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		uiStyle_2.Thickness = 1
		uiStyle_2.Parent = Box
		local What = label_2(frame, "", 15, Regular.Regular, Regular.Ink, 20, 0, value_4 - 20 - 64, true)
		What.Name = "What"
		local Count = label_2(frame, "", 13, Regular.Bold, Regular.Ink, value_4 - 60, 2, 60)
		Count.Name = "Count"
		Count.TextXAlignment = Enum.TextXAlignment.Right
		local Pays = label_2(frame, "", 13, Regular.Regular, Regular.Soft, 20, 20, value_4 - 20)
		Pays.Name = "Pays"
		local gui_2 = Regular.Line(frame, value_4 - 20, UDim2.fromOffset(20, 40))
		gui_2.BackgroundColor3 = Regular.Soft
		gui_2.BackgroundTransparency = 0.7
		local v_10 = Regular.Line(frame, 0, UDim2.fromOffset(20, 40))
		v_10.BackgroundColor3 = color
		local Tracked = label_2(frame, "", 13, Regular.Bold, Regular.Ink, value_4 - 90, 20, 90)
		Tracked.Name = "Tracked"
		Tracked.TextXAlignment = Enum.TextXAlignment.Right
		local Press = Instance.new("TextButton")
		Press.Name = "Press"
		Press.BackgroundTransparency = 1
		Press.AutoButtonColor = false
		Press.Text = ""
		Press.Size = UDim2.fromScale(1, 1)
		Press.Visible = false
		Press.Activated:Connect(function() --[[ Line: 231 ]]
			--[[
			Upvalues:
				[1] = capCallback
				[2] = MenuScroll
			--]]
			if capCallback and not MenuScroll.dragged() then
				capCallback()
			end
		end)
		Press.Parent = frame
		collection[index_4] = {
			["Button"] = nil,
			["name"] = nil,
			["Chosen"] = nil,
			["BorderSizePixel"] = nil,
			["Y"] = nil,
			["JSONDecode"] = nil,
			["ryoTile"] = nil,
			["CHAPTERS"] = nil,
			["Steps"] = nil,
			["両"] = nil,
			["Holder"] = frame,
			["Box"] = Box,
			["Edge"] = uiStyle_2,
			["What"] = What,
			["Count"] = Count,
			["Reward"] = Pays,
			["Track"] = gui_2,
			["Fill"] = v_10,
			["Tag"] = Tracked,
			["Press"] = Press
		}
	end

	local StripKicker = label_2(self, "", 12, Regular.Bold, Regular.Soft, 0, 0, value_4)
	StripKicker.Name = "StripKicker"
	Language.bind(StripKicker, "ALL CHAPTERS  ·  click one to see its steps")
	local v_u_11 = nil

	local function callback() --[[ Line: 245 ]] end

	local collectionTable = {}

	for index_5, Reward_2 in Path.CHAPTERS do
		local Reward_3 = Reward_2.Reward
		local flag_3

		if Reward_3.Unlocks then
			flag_3 = Reward_3.Unlocks[1]
		else
			flag_3 = nil
		end

		local flag_4

		if flag_3 then
			flag_4 = Outfits.byKey(flag_3)
		else
			flag_4 = nil
		end

		local frame_2 = Instance.new("Frame")
		frame_2.Name = "Chapter" .. index_5
		frame_2.BackgroundTransparency = 1
		frame_2.Size = UDim2.fromOffset(vector2_2.X, vector2_2.Y + 16)
		frame_2.Parent = self
		local Button

		if flag_4 then
			Button = ItemIcon.tile(flag_4, vector2_2 + Vector2.new(0, 18), {
				["linesOf"] = "Short"
			})
			Button.Name.Visible = false
			Button.Icon.Frame.Size = UDim2.fromOffset(vector2_2.X, vector2_2.Y)
			Button.Button.Size = UDim2.fromOffset(vector2_2.X, vector2_2.Y)
		else
			Button = ryoTile(vector2_2)
		end

		Button.Button.Parent = frame_2
		Button.Button.Activated:Connect(function() --[[ Line: 264 ]]
			--[[
			Upvalues:
				[1] = MenuScroll
				[2] = v_u_11
				[3] = index_5
				[4] = callback
			--]]
			if not MenuScroll.dragged() then
				local index_6

				if v_u_11 == index_5 then
					index_6 = nil
				else
					index_6 = index_5
				end

				v_u_11 = index_6
				callback()
			end
		end)
		local Caption = label_2(frame_2, "", 11, Regular.Bold, Regular.Soft, 0, vector2_2.Y + 2, vector2_2.X)
		Caption.Name = "Caption"
		Caption.TextXAlignment = Enum.TextXAlignment.Center
		collectionTable[index_5] = {
			["Button"] = nil,
			["chapters"] = nil,
			["Your path hasn\'t loaded yet."] = nil,
			["Holder"] = frame_2,
			["Tile"] = Button,
			["Caption"] = Caption
		}
	end

	local flag_5 = nil

	local function setReward(flag_6: string) --[[ Line: 278 ]]
		--[[
		Upvalues:
			[1] = flag_5
			[2] = RewardPicture
			[3] = Outfits
			[4] = ItemIcon
			[5] = vector2
			[6] = ryoTile
		--]]
		if flag_6 ~= flag_5 then
			flag_5 = flag_6
			RewardPicture:ClearAllChildren()
			local flag_7

			if flag_6 == "" then
				flag_7 = nil
			else
				flag_7 = Outfits.byKey(flag_6)
			end

			local Button_2

			if flag_7 then
				Button_2 = ItemIcon.tile(flag_7, vector2, {
					["BackgroundTransparency"] = "Short"
				})
			else
				Button_2 = ryoTile(vector2)
			end

			Button_2.Button.Active = false
			Button_2.Button:SetAttribute("Quiet", true)
			Button_2.Button.Parent = RewardPicture
		end
	end

	local function linesOf(TextBounds: userdata) --[[ Line: 291 ]]
		--[[
		Upvalues:
			[1] = Measure
		--]]
		local v_12 = TextBounds.TextBounds.Y / math.max(Measure.TextBounds.Y, 1) + 0.5
		local v_13 = math.floor(v_12)
		return math.max(1, v_13)
	end

	local function PathCallback() --[[ Line: 295 ]]
		--[[
		Upvalues:
			[1] = localPlayer
			[2] = HttpService
			[3] = Path
			[4] = v_u_11
			[5] = Language
			[6] = Kicker
			[7] = t
			[8] = Title
			[9] = Line
			[10] = capturedVar_u_7
			[11] = value_5
			[12] = text_2
			[13] = Reward
			[14] = rewardWords
			[15] = setReward
			[16] = collection
			[17] = color
			[18] = Regular
			[19] = value_4
			[20] = Measure
			[21] = QuestTracking
			[22] = Economy
			[23] = StripKicker
			[24] = collectionTable
			[25] = vector2_2
			[26] = self
		--]]
		local v_14 = localPlayer:GetAttribute("Path")
		local Chapter, flag_8, v_15, Count_2

		if type(v_14) == "string" then
			v_15, Count_2 = pcall(HttpService.JSONDecode, HttpService, v_14)

			if v_15 and type(Count_2) == "table" then
				v_15 = Count_2.Step

				if type(v_15) ~= "number" then
					Count_2 = nil
				end
			else
				Count_2 = nil
			end
		else
			Count_2 = nil
		end

		if Count_2 then
			v_15 = Path.step(Count_2.Step)
		else
			v_15 = nil
		end

		if Count_2 == nil then
			flag_8 = false
		else
			flag_8 = v_15 == nil
		end

		if v_15 then
			Chapter = v_15.Chapter
		else
			Chapter = #Path.CHAPTERS
		end

		v_14 = v_u_11 or Chapter
		local Reward_4 = Path.CHAPTERS[v_14]
		local amount = 1

		for index_7 = 1, v_14 - 1 do
			amount = amount + #Path.CHAPTERS[index_7].Steps
		end

		local amount_2 = 0

		for index_8 = 1, #Reward_4.Steps do
			if not flag_8 and (v_15 == nil or amount + index_8 - 1 >= v_15.Number) then
				continue
			end

			amount_2 = amount_2 + 1
		end

		local v_16 = Language.current()

		if Count_2 == nil then
			Kicker.Text = t("THE PATH OF THE SWORD")
			Title.Text = ""
			Line.Text = t("Your path hasn\'t loaded yet.")
		else
			local flag_9 = t("CHAPTER {chapter} OF {chapters}", {
				["type"] = nil,
				["string"] = nil,
				["chapter"] = v_14,
				["chapters"] = #Path.CHAPTERS
			})

			if flag_8 then
				local flag_10 = t("THE PATH IS WALKED")
			elseif v_14 < Chapter then
				local flag_10 = t("DONE")
			elseif Chapter < v_14 then
				local flag_10 = t("STILL TO COME")
			else
				local flag_10 = nil
			end

			local Ryo = Kicker

			if flag_10 then
				flag_9 = flag_9 .. "  ·  " .. flag_10
			end

			Ryo.Text = flag_9
			Title.Text = Language.spaced(t(Reward_4.Name))
			Line.Text = t(Reward_4.Line)
		end

		local Ryo = capturedVar_u_7
		local flag_10 = (value_5 - 40) * amount_2 / #Reward_4.Steps + 0.5
		Ryo.Size = UDim2.fromOffset(math.floor(flag_10), 1)
		text_2.Text = t("{count} / {goal}", {
			["name"] = nil,
			["concat"] = nil,
			["count"] = amount_2,
			["goal"] = #Reward_4.Steps
		})
		Reward.Text = t("Reward: {reward}", {
			["firstLook"] = nil,
			["reward"] = rewardWords(Reward_4.Reward)
		})
		setReward(not Reward_4.Reward.Unlocks and "" or Reward_4.Reward.Unlocks[1])
		amount_2 = 128

		for index_9, collection_2 in collection do
			Ryo = Reward_4.Steps[index_9]
			local Holder = collection_2.Holder

			if Count_2 == nil then
				local flag_11 = false
			else
				local v_17 = Ryo ~= nil
			end

			Holder.Visible = flag_9

			if not (Ryo and Count_2) then
				continue
			end

			local v_18 = amount + index_9 - 1

			if flag_8 then
				local flag_9 = flag_8
			elseif v_15 == nil then
				local flag_12 = false
			else
				local v_19 = v_18 < v_15.Number
			end

			local flag_13

			if v_15 == nil then
				flag_13 = false
			else
				flag_13 = v_18 == v_15.Number
			end

			local v_20 = collection_2.Box

			if flag_13 then
				local v_23 = color
			else
				local v_23 = Regular.Soft
			end

			v_20.BackgroundColor3 = v_23
			collection_2.Box.BackgroundTransparency = (flag_9 or flag_13) and 0 or 1
			local v_23 = collection_2.Edge

			if flag_13 then
				v_20 = color
			else
				v_20 = Regular.Soft
			end

			v_23.Color = v_20
			collection_2.What.Text = Path.describe(Ryo, v_16)
			v_23 = collection_2.What

			if flag_13 then
				v_20 = Regular.Bold
			else
				v_20 = Regular.Regular
			end

			v_23.FontFace = v_20
			v_23 = collection_2.What

			if flag_13 then
				v_20 = Regular.Ink
			else
				v_20 = Regular.Soft
			end

			v_23.TextColor3 = v_20
			collection_2.What.TextTransparency = (flag_9 or flag_13) and 0 or 0.3
			collection_2.What.Size = UDim2.fromOffset(value_4 - 20 - (flag_13 and 64 or 0), 76)
			local value_6 = collection_2.What.TextBounds.Y / math.max(Measure.TextBounds.Y, 1) + 0.5
			local v_24 = math.floor(value_6)
			value_6 = math.max(1, v_24)
			collection_2.What.Size = UDim2.fromOffset(collection_2.What.Size.X.Offset, value_6 * 19)
			local v_25

			if flag_13 then
				v_25 = tonumber(Count_2.Count) or 0
			else
				v_25 = 0
			end

			local v_26
			local flag_9
			flag_9, v_26 = Path.progressText(Ryo, v_25, true, v_16)
			collection_2.Count.Text = not flag_13 and "" or flag_9
			collection_2.Reward.Visible = flag_13
			collection_2.Track.Visible = flag_13
			collection_2.Fill.Visible = flag_13
			collection_2.Press.Visible = flag_13

			if flag_13 then
				flag_9 = QuestTracking.isTracked(nil)
			else
				flag_9 = flag_13
			end

			if flag_9 then
				v_25 = QuestTracking.hidden()
			else
				v_25 = flag_9
			end

			local Tag = collection_2.Tag

			if v_25 then
				local Tag_2 = t("SHOW")
			else
				local Tag_2 = not flag_9 and "" or t("TRACKED")
			end

			Tag.Text = Tag_2
			local Tag_2 = collection_2.Tag

			if v_25 then
				v_25 = color
			else
				v_25 = Regular.Ink
			end

			Tag_2.TextColor3 = v_25
			local value_7 = value_6 * 19 + 6

			if flag_13 then
				collection_2.Reward.Text = Economy.format(Ryo.Ryo) .. "  ·  " .. t("{xp} XP", {
					["chapters"] = nil,
					["xp"] = Ryo.XP
				})
				collection_2.Reward.Position = UDim2.fromOffset(20, value_6 * 19 + 1)
				collection_2.Tag.Position = UDim2.fromOffset(value_4 - 90, value_6 * 19 + 1)
				collection_2.Track.Position = UDim2.fromOffset(20, value_6 * 19 + 21)
				collection_2.Fill.Position = collection_2.Track.Position
				local Fill = collection_2.Fill
				flag_13 = (value_4 - 20) * v_26 + 0.5
				Fill.Size = UDim2.fromOffset(math.floor(flag_13), 1)
				value_7 = value_7 + 24
			end

			collection_2.Holder.Position = UDim2.fromOffset(0, amount_2)
			collection_2.Holder.Size = UDim2.fromOffset(value_4, value_7)
			amount_2 = amount_2 + value_7
		end

		local Tag_2 = amount_2 + 14
		StripKicker.Position = UDim2.fromOffset(0, Tag_2)
		amount_2 = Tag_2 + 20

		for index_10, collection_3 in collectionTable do
			collection_3.Holder.Position = UDim2.fromOffset((index_10 - 1) * (vector2_2.X + 4), amount_2)
			local Caption_2 = collection_3.Caption

			if flag_8 or index_10 < Chapter then
				v_16 = t("DONE")
			elseif index_10 == Chapter then
				v_16 = t("NOW")
			else
				v_16 = t("CH. {chapter}", {
					["type"] = nil,
					["chapter"] = index_10
				})
			end

			Caption_2.Text = v_16
			Caption_2 = collection_3.Caption

			if index_10 == Chapter and not flag_8 then
				v_16 = color
			else
				v_16 = Regular.Soft
			end

			Caption_2.TextColor3 = v_16

			if not collection_3.Tile then
				continue
			end

			collection_3.Tile.Chosen.Enabled = index_10 == v_14
		end

		self.CanvasSize = UDim2.fromOffset(0, amount_2 + vector2_2.Y + 22)
	end

	localPlayer:GetAttributeChangedSignal("Path"):Connect(PathCallback)
	self:GetPropertyChangedSignal("Visible"):Connect(function() --[[ Line: 385 ]]
		--[[
		Upvalues:
			[1] = self
			[2] = PathCallback
		--]]
		if self.Visible then
			task.defer(PathCallback)
		end
	end)
	PathCallback()
	return {
		["Line"] = nil,
		["{count} / {goal}"] = nil,
		["goal"] = nil,
		["refresh"] = PathCallback,
		["view"] = function(flag_14: number?) --[[ Line: 394 ]]
			--[[
			Upvalues:
				[1] = v_u_11
				[2] = Path
				[3] = PathCallback
			--]]
			if not (flag_14 and Path.CHAPTERS[flag_14]) then
				flag_14 = nil
			end

			v_u_11 = flag_14
			PathCallback()
		end,
		["state"] = function() --[[ Line: 398 ]]
			--[[
			Upvalues:
				[1] = collection
				[2] = collectionTable
				[3] = Kicker
				[4] = Title
				[5] = Line
				[6] = text_2
				[7] = Reward
				[8] = v_u_11
			--]]
			local v_27 = {}
			local text_3

			for index_11, collection_4 in collection do
				if not collection_4.Holder.Visible then
					continue
				end

				local stateTableState = {
					["new"] = nil,
					["TextLabel"] = nil,
					["BackgroundTransparency"] = nil,
					["UDim2"] = nil,
					["fromOffset"] = nil,
					["What"] = collection_4.What.Text,
					["Count"] = collection_4.Count.Text,
					["Now"] = collection_4.Reward.Visible
				}

				if collection_4.Reward.Visible then
					text_3 = collection_4.Reward.Text
				else
					text_3 = nil
				end

				stateTableState.Pays = text_3

				if collection_4.Reward.Visible then
					text_3 = collection_4.Tag.Text
				else
					text_3 = nil
				end

				stateTableState.Tag = text_3
				table.insert(v_27, stateTableState)
			end

			local stateTableState = {}

			for index_12, collection_5 in collectionTable do
				table.insert(stateTableState, collection_5.Caption.Text)
			end

			return {
				["Left"] = nil,
				["TextYAlignment"] = nil,
				["Top"] = nil,
				["TextWrapped"] = nil,
				["FontFace"] = nil,
				["Text"] = nil,
				["Parent"] = nil,
				["label"] = nil,
				["Kicker"] = Kicker.Text,
				["Title"] = Title.Text,
				["Line"] = Line.Text,
				["Progress"] = text_2.Text,
				["Reward"] = Reward.Text,
				["Steps"] = v_27,
				["Strip"] = stateTableState,
				["Viewing"] = v_u_11
			}
		end
	}
end
v_1.build = build

return v_1
