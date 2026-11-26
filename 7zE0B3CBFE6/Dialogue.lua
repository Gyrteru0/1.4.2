-- [[ game.StarterPlayer.StarterPlayerScripts.Client.Dialogue ]]
-- Decompiled with x2125.xyz
local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Dialogue = require(Shared.Dialogue)
local SwordConfig = require(Shared.SwordConfig)
local ConfirmBox = require(script.Parent.ConfirmBox)
local InputMode = require(script.Parent.InputMode)
local Language = require(script.Parent.Language)
local ScreenScale = require(script.Parent.ScreenScale)
local Sounds = require(script.Parent.Sounds)
local UIState = require(script.Parent.UIState)
local t = Language.t
local Sounds_2 = SwordConfig.Sounds
local flag = "Shade"
local keyCode = Enum.KeyCode.E
local color = Color3.fromRGB(26, 24, 22)
local color_2 = Color3.fromRGB(245, 242, 235)
local color_3 = Color3.fromRGB(188, 34, 40)
local color_4 = Color3.fromRGB(240, 96, 92)
local font = Font.new("rbxasset://fonts/families/JosefinSans.json", Enum.FontWeight.Regular)
local font_2 = Font.new("rbxasset://fonts/families/JosefinSans.json", Enum.FontWeight.SemiBold)
local localPlayer = Players.LocalPlayer
local nextTable = {}
local ChoosingTable = nil
local Dialogue_2 = nil
local Dialogue_3 = nil
local Box = nil
local Shade = nil
local label = nil
local label_2 = nil
local Measure = nil
local Key = nil
local Diamond = nil
local Choices = nil
local collection = {}

local function graphemes(param: string) --[[ Line: 160 ]]
	for index in utf8.graphemes(param) do
		local value = value + 1
	end

	return 0
end

local function pointOf(PrimaryPart: userdata) --[[ Line: 168 ]]
	local TalkPoint = PrimaryPart:FindFirstChild("TalkPoint") or (PrimaryPart:FindFirstChild("Head") or PrimaryPart.PrimaryPart)

	if TalkPoint and TalkPoint:IsA("BasePart") then
		return TalkPoint
	else
		return nil
	end
end

local function style() --[[ Line: 174 ]]
	--[[
	Upvalues:
		[1] = Box
		[2] = label
		[3] = label_2
		[4] = Shade
		[5] = flag
		[6] = color_4
		[7] = color_2
		[8] = color_3
		[9] = color
		[10] = Key
		[11] = Diamond
		[12] = Choices
	--]]
	local uiStyle = Box:FindFirstChildOfClass("UIStroke")
	local uiStyle_2 = label:FindFirstChildOfClass("UIStroke")
	local uiStyle_3 = label_2:FindFirstChildOfClass("UIStroke")
	Box.AnchorPoint = Vector2.new(0.5, 1)
	Shade.Visible = flag == "Shade"
	local label_3, color_5, _, label_4

	if flag == "Shade" then
		Box.Size = UDim2.new(1, 0, 0, 146)
		Box.Position = UDim2.new(0.5, 0, 1, 0)
		Box.BackgroundTransparency = 1
		uiStyle.Enabled = false
		label.TextColor3 = color_4
		label_2.TextColor3 = color_2
		uiStyle_2.Enabled = false
		uiStyle_3.Enabled = false
		label_3 = label
		color_5 = label_2
		label_3.TextXAlignment = Enum.TextXAlignment.Left
		color_5.TextXAlignment = Enum.TextXAlignment.Left
	elseif flag == "Subtitle" then
		Box.Size = UDim2.fromOffset(760, 118)
		Box.Position = UDim2.new(0.5, 0, 1, -34)
		Box.BackgroundTransparency = 1
		uiStyle.Enabled = false
		label.TextColor3 = color_4
		label_2.TextColor3 = color_2
		uiStyle_2.Enabled = true
		uiStyle_3.Enabled = true
		label_4 = label
		color_5 = label_2
		label_4.TextXAlignment = Enum.TextXAlignment.Center
		color_5.TextXAlignment = Enum.TextXAlignment.Center
	else
		Box.Size = UDim2.fromOffset(760, 118)
		Box.Position = UDim2.new(0.5, 0, 1, -34)
		Box.BackgroundColor3 = color_2
		Box.BackgroundTransparency = 0.04
		uiStyle.Enabled = true
		label.TextColor3 = color_3
		label_2.TextColor3 = color
		uiStyle_2.Enabled = false
		uiStyle_3.Enabled = false
		uiStyle_3 = label
		uiStyle_2 = label_2
		uiStyle_3.TextXAlignment = Enum.TextXAlignment.Left
		uiStyle_2.TextXAlignment = Enum.TextXAlignment.Left
	end

	label.Size = UDim2.fromOffset(704, 18)
	label_2.Size = UDim2.fromOffset(704, 75)
	label.Position = UDim2.new(0.5, -352, 0, 16)
	label_2.Position = UDim2.new(0.5, -352, 0, 40)

	if flag == "Paper" then
		color_5 = color
	else
		color_5 = color_2
	end

	Key.Position = UDim2.new(0.5, 338, 1, -16)
	Diamond.Position = Key.Position
	Diamond.BackgroundColor3 = color_5
	Key:FindFirstChildOfClass("UIStroke").Color = color_5
	Key:FindFirstChildOfClass("TextLabel").TextColor3 = color_5
	Choices.Size = UDim2.fromOffset(704, 24)
	Choices.Position = UDim2.new(0.5, -352, 0, 113)
end

local function build() --[[ Line: 227 ]]
	--[[
	Upvalues:
		[1] = Dialogue_3
		[2] = ScreenScale
		[3] = Box
		[4] = Shade
		[5] = color
		[6] = label
		[7] = font_2
		[8] = label_2
		[9] = font
		[10] = Measure
		[11] = Key
		[12] = Diamond
		[13] = Choices
		[14] = collection
		[15] = style
		[16] = localPlayer
	--]]
	Dialogue_3 = Instance.new("ScreenGui")
	Dialogue_3.Name = "Dialogue"
	Dialogue_3.ResetOnSpawn = false
	Dialogue_3.IgnoreGuiInset = true
	Dialogue_3.DisplayOrder = 20
	Dialogue_3.Enabled = false
	Dialogue_3.ClipToDeviceSafeArea = false
	ScreenScale.apply(Dialogue_3)
	Box = Instance.new("CanvasGroup")
	Box.Name = "Box"
	Box.BorderSizePixel = 0
	Box.Active = false
	Shade = Instance.new("Frame")
	Shade.Name = "Shade"
	Shade.AnchorPoint = Vector2.new(0.5, 1)
	Shade.Position = UDim2.new(0.5, 0, 1, 300)
	Shade.Size = UDim2.new(1, 600, 0, 446)
	Shade.BackgroundColor3 = Color3.new(0, 0, 0)
	Shade.BackgroundTransparency = 1
	Shade.BorderSizePixel = 0
	Shade.Active = false
	Shade.ZIndex = 0
	Shade.Parent = Dialogue_3

	local function shadeFade() --[[ Line: 252 ]]
		--[[
		Upvalues:
			[1] = Shade
			[2] = Box
		--]]
		Shade.BackgroundTransparency = 1 - 0.72 * (1 - Box.GroupTransparency)
	end

	Box:GetPropertyChangedSignal("GroupTransparency"):Connect(shadeFade)
	Shade.BackgroundTransparency = 1 - 0.72 * (1 - Box.GroupTransparency)
	local uiStyle_4 = Instance.new("UIStroke")
	uiStyle_4.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	uiStyle_4.Color = color
	uiStyle_4.Thickness = 1
	uiStyle_4.Transparency = 0.55
	uiStyle_4.Parent = Box

	local function label_6(param_2: string, param_3: userdata, param_4: number) --[[ Line: 263 ]]
		--[[
		Upvalues:
			[1] = Box
		--]]
		local label_5 = Instance.new("TextLabel")
		label_5.Name = param_2
		label_5.BackgroundTransparency = 1
		label_5.FontFace = param_3
		label_5.TextSize = param_4
		label_5.TextWrapped = true
		label_5.TextYAlignment = Enum.TextYAlignment.Top
		label_5.Text = ""
		local uiStyle_5 = Instance.new("UIStroke")
		uiStyle_5.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
		uiStyle_5.Color = Color3.new(0, 0, 0)
		uiStyle_5.Thickness = 1.6
		uiStyle_5.Transparency = 0.25
		uiStyle_5.Parent = label_5
		label_5.Parent = Box
		return label_5
	end

	label = label_6("Name", font_2, 13)
	label_2 = label_6("Line", font, 21)
	label_2.LineHeight = 1.15
	Measure = Instance.new("TextLabel")
	Measure.Name = "Measure"
	Measure.BackgroundTransparency = 1
	Measure.TextTransparency = 1
	Measure.TextWrapped = true
	Measure.Visible = false
	Measure.Parent = Dialogue_3
	Key = Instance.new("Frame")
	Key.Name = "Key"
	Key.AnchorPoint = Vector2.new(0.5, 0.5)
	Key.Size = UDim2.fromOffset(20, 20)
	Key.BackgroundTransparency = 1
	local uiStyle_6 = Instance.new("UIStroke")
	uiStyle_6.Thickness = 1
	uiStyle_6.Parent = Key
	local uiStyle_7 = Instance.new("UICorner")
	uiStyle_7.CornerRadius = UDim.new(0, 3)
	uiStyle_7.Parent = Key
	local label_7 = Instance.new("TextLabel")
	label_7.BackgroundTransparency = 1
	label_7.Size = UDim2.fromScale(1, 1)
	label_7.FontFace = font_2
	label_7.TextSize = 12
	label_7.Text = "E"
	label_7.Parent = Key
	Key.Parent = Box
	Diamond = Instance.new("Frame")
	Diamond.Name = "Diamond"
	Diamond.AnchorPoint = Vector2.new(0.5, 0.5)
	Diamond.Size = UDim2.fromOffset(9, 9)
	Diamond.Rotation = 45
	Diamond.BorderSizePixel = 0
	Diamond.Parent = Box
	Choices = Instance.new("Frame")
	Choices.Name = "Choices"
	Choices.BackgroundTransparency = 1
	Choices.Visible = false
	local uiStyle_8 = Instance.new("UIListLayout")
	uiStyle_8.FillDirection = Enum.FillDirection.Horizontal
	uiStyle_8.Padding = UDim.new(0, 36)
	uiStyle_8.SortOrder = Enum.SortOrder.LayoutOrder
	uiStyle_8.VerticalAlignment = Enum.VerticalAlignment.Center
	uiStyle_8.Parent = Choices

	for index_2 = 1, 3 do
		local button = Instance.new("TextButton")
		button.Name = "Option" .. index_2
		button.LayoutOrder = index_2
		button.AutoButtonColor = false
		button.BackgroundTransparency = 1
		button.AutomaticSize = Enum.AutomaticSize.X
		button.Size = UDim2.fromOffset(0, 24)
		button.FontFace = font_2
		button.TextSize = 18
		button.Text = ""
		button.Parent = Choices
		collection[index_2] = button
	end

	Choices.Parent = Box
	Box.Parent = Dialogue_3
	style()
	Dialogue_3.Parent = localPlayer:WaitForChild("PlayerGui")
end

local function fitLine() --[[ Line: 353 ]]
	--[[
	Upvalues:
		[1] = Dialogue_3
		[2] = Measure
		[3] = label_2
	--]]
	local UIScale = Dialogue_3:FindFirstChildOfClass("UIScale")
	local Scale = (not UIScale or UIScale.Scale <= 0) and 1 or UIScale.Scale
	Measure.FontFace = label_2.FontFace
	Measure.LineHeight = label_2.LineHeight
	Measure.Size = UDim2.fromOffset(label_2.Size.X.Offset, 4000)
	Measure.Text = label_2.Text
	UIScale = 21
	Measure.TextSize = UIScale

	while UIScale > 14 and Measure.TextBounds.Y / Scale > 75 do
		UIScale = UIScale - 1
		Measure.TextSize = UIScale
	end

	label_2.TextSize = UIScale
end

local function showLine() --[[ Line: 369 ]]
	--[[
	Upvalues:
		[1] = ChoosingTable
		[2] = label
		[3] = Language
		[4] = t
		[5] = localPlayer
		[6] = label_2
		[7] = fitLine
		[8] = Key
		[9] = Diamond
	--]]
	if ChoosingTable ~= nil then
		label.Text = Language.spaced(t(Person.Person.Name))
		local text = table.clone(Person.Person.Args or {})
		text.name = localPlayer.DisplayName
		label_2.Text = t(Person.Lines[Person.Index], text)
		fitLine()
		label_2.MaxVisibleGraphemes = 0
		text = label_2.Text

		for index_3 in utf8.graphemes(text) do
			local value_2 = value_2 + 1
		end

		Person.Total = 0
		Person.LineAt = os.clock()
		local Person = Diamond
		Key.Visible = false
		Person.Visible = false
	end
end

local function revealShare(LineAt) --[[ Line: 386 ]]
	--[[
	Upvalues:
		[1] = Dialogue
	--]]
	if LineAt.Hold then
		return LineAt.Hold
	end

	local v_1 = (os.clock() - LineAt.LineAt) / Dialogue.revealTime(LineAt.Lines[LineAt.Index])
	return math.clamp(v_1, 0, 1)
end

local function lightChoices(Options) --[[ Line: 394 ]]
	--[[
	Upvalues:
		[1] = collection
		[2] = color_4
		[3] = color_2
		[4] = t
	--]]
	local Person_2 = Options.Person

	for index_4, collection_2 in collection do
		local flag_2 = Options.Options[index_4]
		collection_2.Visible = flag_2 ~= nil

		if flag_2 == nil then
			continue
		end

		local Pick

		if flag_2 > 0 then
			Pick = Person_2.Choices[flag_2]
		else
			Pick = nil
		end

		local flag_3 = Options.Lit == index_4

		if flag_3 then
			local color_6 = color_4
		else
			local color_6 = color_2
		end

		collection_2.TextColor3 = color_6
		collection_2.TextTransparency = flag_3 and 0 or 0.3
		local color_6 = flag_3 and "›  " or "   "
		local v_2

		if Pick then
			v_2 = Pick.Pick
		else
			v_2 = Person_2.Leave or "Leave"
		end

		collection_2.Text = color_6 .. t(v_2, Person_2.Args)
	end
end

local function showChoices(param_5) --[[ Line: 410 ]]
	--[[
	Upvalues:
		[1] = UIState
		[2] = Key
		[3] = Diamond
		[4] = lightChoices
		[5] = Choices
	--]]
	param_5.Choosing = true
	param_5.Lit = 1
	UIState.Choosing = true
	local Diamond_2 = Diamond
	Key.Visible = false
	Diamond_2.Visible = false
	lightChoices(param_5)
	Choices.Visible = true
end

local function hideChoices() --[[ Line: 419 ]]
	--[[
	Upvalues:
		[1] = Choices
		[2] = UIState
	--]]
	Choices.Visible = false
	UIState.Choosing = false
end

local function available(param_6: userdata) --[[ Line: 424 ]]
	--[[
	Upvalues:
		[1] = localPlayer
	--]]
	local SenseiSpot = param_6:GetAttribute("SenseiSpot")
	local flag_4

	if SenseiSpot == nil then
		flag_4 = true
	elseif SenseiSpot == localPlayer:GetAttribute("Sensei") then
		flag_4 = localPlayer:GetAttribute("SenseiCanTalk") == true
	else
		flag_4 = false
	end

	return flag_4
end

local function close(param_7: string, param_8: boolean?) --[[ Line: 429 ]]
	--[[
	Upvalues:
		[1] = ChoosingTable
		[2] = Choices
		[3] = UIState
		[4] = Dialogue_2
		[5] = TweenService
		[6] = Box
		[7] = Dialogue_3
		[8] = localPlayer
	--]]
	if ChoosingTable ~= nil then
		ChoosingTable = nil
		Choices.Visible = false
		UIState.Choosing = false

		if Dialogue_2 then
			Dialogue_2:FireServer(param_7, v_14.Key, param_8)
		end

		TweenService:Create(Box, TweenInfo.new(0.2), {
			["IsA"] = 1
		}):Play()
		task.delay(0.2, function() --[[ Line: 440 ]]
			--[[
			Upvalues:
				[1] = ChoosingTable
				[2] = Dialogue_3
			--]]
			if ChoosingTable == nil then
				Dialogue_3.Enabled = false
			end
		end)
		task.delay(0.15, function() --[[ Line: 445 ]]
			--[[
			Upvalues:
				[1] = ChoosingTable
				[2] = UIState
			--]]
			if ChoosingTable == nil then
				UIState.Talking = false
			end
		end)
		task.delay(0.4, function() --[[ Line: 450 ]]
			--[[
			Upvalues:
				[1] = v_14
				[2] = ChoosingTable
				[3] = localPlayer
			--]]
			if v_14.Prompt and (ChoosingTable == nil or ChoosingTable.Prompt ~= v_14.Prompt) then
				local Prompt = v_14.Prompt
				local SenseiSpot_2 = v_14.Model:GetAttribute("SenseiSpot")
				local flag_5

				if SenseiSpot_2 == nil then
					flag_5 = true
				elseif SenseiSpot_2 == localPlayer:GetAttribute("Sensei") then
					flag_5 = localPlayer:GetAttribute("SenseiCanTalk") == true
				else
					flag_5 = false
				end

				Prompt.Enabled = flag_5
			end
		end)
	end
end

local function pick(flag_6: number) --[[ Line: 459 ]]
	--[[
	Upvalues:
		[1] = ChoosingTable
		[2] = Sounds
		[3] = Sounds_2
		[4] = close
		[5] = Choices
		[6] = Dialogue_2
	--]]
	local Choosing = ChoosingTable

	if Choosing == nil or (not Choosing.Choosing or Choosing.Options[flag_6] == nil) then
		return
	else
		Sounds.flat(Sounds_2.UIClick, Sounds_2.UIVolume * 0.4, 0.04)
		local flag_7 = Choosing.Options[flag_6]

		if flag_7 == 0 then
			close("Done")
			return
		else
			Choosing.Choosing = false
			Choosing.Picked = true
			Choices.Visible = false

			if Dialogue_2 then
				Dialogue_2:FireServer("Choose", Choosing.Key, flag_7)
			end

			local Then = Choosing.Person.Choices[flag_7]

			if Then and Then.Then == nil then
				close("Left")
			else
				task.delay(4, function() --[[ Line: 481 ]]
					--[[
					Upvalues:
						[1] = ChoosingTable
						[2] = Choosing
						[3] = close
					--]]
					if ChoosingTable == Choosing then
						close("Left")
					end
				end)
			end
		end
	end
end

local function ask(Person_3) --[[ Line: 489 ]]
	--[[
	Upvalues:
		[1] = UIState
		[2] = Key
		[3] = Diamond
		[4] = ConfirmBox
		[5] = t
		[6] = ChoosingTable
		[7] = close
	--]]
	local Ask = Person_3.Person.Choices[Person_3.Asks]
	Person_3.Asking = true
	UIState.Choosing = true
	local Diamond_3 = Diamond
	Key.Visible = false
	Diamond_3.Visible = false
	task.spawn(function() --[[ Line: 494 ]]
		--[[
		Upvalues:
			[1] = ConfirmBox
			[2] = t
			[3] = Ask
			[4] = ChoosingTable
			[5] = Person_3
			[6] = close
		--]]
		local v_3 = ConfirmBox.ask(t(Ask.Ask.Question, Ask.Ask.Args), t(Ask.Ask.Detail, Ask.Ask.Args))

		if ChoosingTable == Person_3 then
			close("Answer", v_3)
		end
	end)
end

local function next(self: boolean?) --[[ Line: 505 ]]
	--[[
	Upvalues:
		[1] = ChoosingTable
		[2] = pick
		[3] = Dialogue
		[4] = label_2
		[5] = Sounds
		[6] = Sounds_2
		[7] = UIState
		[8] = Key
		[9] = Diamond
		[10] = lightChoices
		[11] = Choices
		[12] = ConfirmBox
		[13] = t
		[14] = close
		[15] = showLine
	--]]
	local Choosing_2 = ChoosingTable

	if Choosing_2 == nil or (Choosing_2.Picked or Choosing_2.Asking) then
		return
	elseif Choosing_2.Choosing then
		if self then
			pick(Choosing_2.Lit)
		end

		return
	else
		local Hold

		if Choosing_2.Hold then
			Hold = Choosing_2.Hold
		else
			local v_4 = (os.clock() - Choosing_2.LineAt) / Dialogue.revealTime(Choosing_2.Lines[Choosing_2.Index])
			Hold = math.clamp(v_4, 0, 1)
		end

		if Hold < 1 and label_2.MaxVisibleGraphemes ~= -1 then
			Choosing_2.Hold = nil
			Choosing_2.LineAt = os.clock() - Dialogue.revealTime(Choosing_2.Lines[Choosing_2.Index])
			return
		else
			Sounds.flat(Sounds_2.UIClick, Sounds_2.UIVolume * 0.4, 0.04)

			if Choosing_2.Index >= #Choosing_2.Lines then
				if Choosing_2.Offer then
					Choosing_2.Choosing = true
					Choosing_2.Lit = 1
					UIState.Choosing = true
					local Diamond_4 = Diamond
					Key.Visible = false
					Diamond_4.Visible = false
					lightChoices(Choosing_2)
					Choices.Visible = true
					return
				elseif Choosing_2.Asks == nil then
					close("Done")
				else
					local Ask_2 = Choosing_2.Person.Choices[Choosing_2.Asks]
					Choosing_2.Asking = true
					UIState.Choosing = true
					local Diamond_5 = Diamond
					Key.Visible = false
					Diamond_5.Visible = false
					task.spawn(function() --[[ Line: 494 ]]
						--[[
						Upvalues:
							[1] = ConfirmBox
							[2] = t
							[3] = Ask_2
							[4] = ChoosingTable
							[5] = Choosing_2
							[6] = close
						--]]
						local v_5 = ConfirmBox.ask(t(Ask_2.Ask.Question, Ask_2.Ask.Args), t(Ask_2.Ask.Detail, Ask_2.Ask.Args))

						if ChoosingTable == Choosing_2 then
							close("Answer", v_5)
						end
					end)
				end
			else
				Choosing_2.Index = Choosing_2.Index + 1
				Choosing_2.Hold = nil
				showLine()
				return
			end
		end
	end
end
nextTable.next = next

local function begin(param_9: string, flag_8: string, flag_9: userdata, flag_10) --[[ Line: 537 ]]
	--[[
	Upvalues:
		[1] = Dialogue
		[2] = localPlayer
		[3] = ChoosingTable
		[4] = Choices
		[5] = UIState
		[6] = Box
		[7] = Dialogue_3
		[8] = TweenService
		[9] = showLine
	--]]
	local Choices_2 = Dialogue.get(param_9)

	if Choices_2 == nil or (typeof(flag_9) ~= "Instance" or not flag_9:IsA("Model")) then
		return
	else
		local v_6 = flag_9:GetAttribute("SenseiSpot")
		local flag_11

		if v_6 == nil then
			flag_11 = true
		elseif v_6 == localPlayer:GetAttribute("Sensei") then
			flag_11 = localPlayer:GetAttribute("SenseiCanTalk") == true
		else
			flag_11 = false
		end

		if flag_11 then
			if ChoosingTable then
				ChoosingTable = nil
				Choices.Visible = false
				UIState.Choosing = false
			end

			flag_11 = {}

			for index_5, Then_2 in Choices_2.Choices or {} do
				if flag_10 and (table.find(flag_10, index_5) and #flag_11 < 2) then
					table.insert(flag_11, index_5)
				end

				if flag_8 ~= Then_2.Then then
					continue
				end

				v_6 = index_5
			end

			table.insert(flag_11, 0)
			local Talk = flag_9:FindFirstChild("Talk", true)
			local state_table = {
				["TextColor3"] = nil,
				["Enum"] = nil,
				["TextXAlignment"] = nil,
				["Left"] = 1,
				["fromOffset"] = nil,
				["FindFirstChild"] = nil,
				["Center"] = nil,
				["BackgroundColor3"] = 0,
				["Paper"] = nil,
				["Color"] = nil,
				["TextLabel"] = nil,
				["style"] = nil,
				["FindFirstChildOfClass"] = false,
				["shadeFade"] = 1,
				["Instance"] = false,
				["Name"] = false,
				["Key"] = param_9,
				["Person"] = Choices_2,
				["Lines"] = Dialogue.lines(Choices_2, flag_8),
				["LineAt"] = os.clock(),
				["Model"] = flag_9
			}

			if not (Talk and Talk:IsA("ProximityPrompt")) then
				Talk = nil
			end

			state_table.Prompt = Talk
			state_table.Which = flag_8
			state_table.Offer = #flag_11 > 1
			state_table.Options = flag_11
			state_table.Asks = nil
			ChoosingTable = state_table

			if state_table.Prompt then
				state_table.Prompt.Enabled = false
			end

			Box.GroupTransparency = 1
			Dialogue_3.Enabled = not UIState.HideUI
			TweenService:Create(Box, TweenInfo.new(0.2), {
				["ApplyStrokeMode"] = 0
			}):Play()
			showLine()
			UIState.Talking = true
		end
	end
end

local function update() --[[ Line: 590 ]]
	--[[
	Upvalues:
		[1] = ChoosingTable
		[2] = Dialogue_3
		[3] = UIState
		[4] = localPlayer
		[5] = Dialogue
		[6] = close
		[7] = label_2
		[8] = Key
		[9] = Diamond
		[10] = lightChoices
		[11] = Choices
		[12] = InputMode
	--]]
	if ChoosingTable ~= nil then
		local v_7 = Dialogue_3
		local flag_12 = not UIState.HideUI

		if flag_12 then
			flag_12 = not UIState.ImpactFrame
		end

		v_7.Enabled = flag_12
		local v_8 = localPlayer.Character

		if v_8 then
			v_7 = v_8:FindFirstChildOfClass("Humanoid")
		else
			v_7 = v_8
		end

		if v_8 then
			v_8 = v_8:FindFirstChild("HumanoidRootPart")
		end

		local v_9 = v_15.Model
		local position = v_9:FindFirstChild("TalkPoint") or (v_9:FindFirstChild("Head") or v_9.PrimaryPart)

		if not (position and position:IsA("BasePart")) then
			position = nil
		end

		if v_7 ~= nil and (v_7.Health > 0 and (v_8 ~= nil and (v_8:IsA("BasePart") and (position ~= nil and v_15.Model.Parent ~= nil)))) then
			v_7 = v_15.Model:GetAttribute("SenseiSpot")

			if v_7 == nil then
				local flag_13 = true
			elseif v_7 == localPlayer:GetAttribute("Sensei") then
				local v_10 = localPlayer:GetAttribute("SenseiCanTalk") == true
			else
				local flag_14 = false
			end

			if v_9 and (not UIState.MenuOpen and (not UIState.InDojo and (v_8.Position - position.Position).Magnitude <= Dialogue.EndBeyond)) then
				if v_15.Hold then
					local Hold_2 = v_15.Hold
				else
					local v_11 = (os.clock() - v_15.LineAt) / Dialogue.revealTime(v_15.Lines[v_15.Index])
					local v_12 = math.clamp(v_11, 0, 1)
				end

				if position >= 1 then
					label_2.MaxVisibleGraphemes = -1

					if v_15.Offer and (not v_15.Choosing and (not v_15.Picked and v_15.Index >= #v_15.Lines)) then
						v_15.Choosing = true
						v_15.Lit = 1
						UIState.Choosing = true
						v_9 = Diamond
						Key.Visible = false
						v_9.Visible = false
						lightChoices(v_15)
						Choices.Visible = true
					end

					v_9 = InputMode.isTouch()
					local flag_15 = not (v_15.Choosing or v_15.Picked)

					if flag_15 then
						flag_15 = not v_15.Asking
					end

					v_7 = Key
					local flag_16

					if flag_15 then
						flag_16 = not v_9
					else
						flag_16 = flag_15
					end

					v_7.Visible = flag_16
					Diamond.Visible = flag_15 and v_9
				else
					v_9 = label_2
					local v_13 = v_15.Total * position
					v_9.MaxVisibleGraphemes = math.floor(v_13)
				end
			end
		end

		close("Left")
	end
end

local function dressPrompts() --[[ Line: 622 ]]
	--[[
	Upvalues:
		[1] = CollectionService
		[2] = Dialogue
		[3] = t
	--]]
	for index_6, entry in CollectionService:GetTagged("Person") do
		local Name = Dialogue.get((entry:GetAttribute("Person")))
		local Talk_2 = entry:FindFirstChild("Talk", true)

		if not (Name and (Talk_2 and Talk_2:IsA("ProximityPrompt"))) then
			continue
		end

		Talk_2.ActionText = t(Dialogue.Prompt)
		Talk_2.ObjectText = t(Name.Name)
	end
end

local function studioHook() --[[ Line: 633 ]]
	--[[
	Upvalues:
		[1] = nextTable
		[2] = close
		[3] = flag
		[4] = style
		[5] = ChoosingTable
		[6] = pick
		[7] = label_2
		[8] = fitLine
		[9] = UIState
		[10] = label
		[11] = collection
		[12] = ReplicatedStorage
	--]]
	local StudioDialogueInput = Instance.new("BindableFunction")
	StudioDialogueInput.Name = "StudioDialogueInput"

	local function getStateTable(self_2: string, text_2) --[[ Line: 636 ]]
		--[[
		Upvalues:
			[1] = nextTable
			[2] = close
			[3] = flag
			[4] = style
			[5] = ChoosingTable
			[6] = pick
			[7] = label_2
			[8] = fitLine
			[9] = UIState
			[10] = label
			[11] = collection
		--]]
		if self_2 == "Next" then
			nextTable.next()
		elseif self_2 == "End" then
			close("Left")
		elseif self_2 == "Look" and (text_2 == "Paper" or (text_2 == "Shade" or text_2 == "Subtitle")) then
			flag = text_2
			style()
		elseif self_2 == "Hold" and ChoosingTable then
			local v_18 = ChoosingTable

			if type(text_2) == "number" then
				local v_17 = math.clamp(text_2, 0, 1)
			else
				local v_17 = nil
			end

			v_18.Hold = v_17

			if text_2 == nil then
				ChoosingTable.LineAt = os.clock()
			end
		elseif self_2 == "Choose" and (ChoosingTable and (ChoosingTable.Choosing and type(text_2) == "number")) then
			pick(text_2)
		elseif self_2 == "Fit" and (ChoosingTable and type(text_2) == "string") then
			label_2.Text = text_2
			label_2.MaxVisibleGraphemes = -1
			fitLine()
		end

		local v_17 = ChoosingTable
		local v_18 = {
			["Left"] = nil,
			["FindFirstChild"] = nil,
			["Subtitle"] = nil,
			["fromOffset"] = nil,
			["Center"] = nil,
			["BackgroundColor3"] = nil,
			["Paper"] = nil,
			["Enum"] = nil,
			["Color"] = nil,
			["TextLabel"] = nil,
			["style"] = 75,
			["shadeFade"] = nil,
			["BackgroundTransparency"] = nil,
			["Instance"] = nil,
			["Name"] = nil,
			["FontFace"] = nil,
			["Talking"] = UIState.Talking,
			["Look"] = flag
		}
		local v_19

		if v_17 then
			v_19 = v_17.Key
		else
			v_19 = v_17
		end

		v_18.Person = v_19

		if v_17 then
			v_19 = v_17.Index
		else
			v_19 = v_17
		end

		v_18.Index = v_19
		v_18.Lines = v_17 and #v_17.Lines or v_17
		v_18.Shown = label_2.MaxVisibleGraphemes

		if v_17 then
			v_19 = v_17.Total
		else
			v_19 = v_17
		end

		v_18.Total = v_19
		v_18.Text = label_2.Text
		v_18.Name = label.Text
		v_18.Size = label_2.TextSize

		if v_17 then
			v_19 = v_17.Which
		else
			v_19 = v_17
		end

		v_18.Talk = v_19

		if v_17 then
			v_19 = v_17.Choosing
		else
			v_19 = v_17
		end

		v_18.Choosing = v_19

		if v_17 and v_17.Choosing then
			v_19 = {}

			for index_7 = 1, #v_17.Options do
				table.insert(v_19, collection[index_7].Text)
			end
		else
			v_19 = nil
		end

		v_18.Choices = v_19

		if v_17 then
			v_19 = v_17.Lit
		else
			v_19 = v_17
		end

		v_18.Lit = v_19

		if v_17 then
			v_17 = v_17.Asking
		end

		v_18.Asking = v_17
		return v_18
	end
	StudioDialogueInput.OnInvoke = getStateTable

	StudioDialogueInput.Parent = ReplicatedStorage
end

local function start() --[[ Line: 686 ]]
	--[[
	Upvalues:
		[1] = build
		[2] = Dialogue_2
		[3] = ReplicatedStorage
		[4] = begin
		[5] = collection
		[6] = pick
		[7] = ChoosingTable
		[8] = lightChoices
		[9] = UserInputService
		[10] = keyCode
		[11] = nextTable
		[12] = Language
		[13] = CollectionService
		[14] = dressPrompts
		[15] = RunService
		[16] = update
		[17] = close
		[18] = flag
		[19] = style
		[20] = label_2
		[21] = fitLine
		[22] = UIState
		[23] = label
	--]]
	build()
	task.spawn(function() --[[ Line: 688 ]]
		--[[
		Upvalues:
			[1] = Dialogue_2
			[2] = ReplicatedStorage
			[3] = begin
		--]]
		Dialogue_2 = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Dialogue")
		Dialogue_2.OnClientEvent:Connect(function(arguments, flag_17, flag_18, param_10, flag_19) --[[ Line: 690 ]]
			--[[
			Upvalues:
				[1] = begin
			--]]
			if arguments == "Talk" and (type(flag_17) == "string" and type(flag_18) == "string") then
				if type(flag_19) ~= "table" then
					flag_19 = nil
				end

				begin(flag_17, flag_18, param_10, flag_19)
			end
		end)
	end)

	for index_8, collection_3 in collection do
		collection_3.Activated:Connect(function() --[[ Line: 697 ]]
			--[[
			Upvalues:
				[1] = pick
				[2] = index_8
			--]]
			pick(index_8)
		end)
		collection_3.MouseEnter:Connect(function() --[[ Line: 700 ]]
			--[[
			Upvalues:
				[1] = ChoosingTable
				[2] = index_8
				[3] = lightChoices
			--]]
			local ChoosingState = ChoosingTable

			if ChoosingState and (ChoosingState.Choosing and ChoosingState.Lit ~= index_8) then
				ChoosingState.Lit = index_8
				lightChoices(ChoosingState)
			end
		end)
	end

	UserInputService.InputBegan:Connect(function(input, flag_20) --[[ Line: 708 ]]
		--[[
		Upvalues:
			[1] = ChoosingTable
			[2] = lightChoices
			[3] = keyCode
			[4] = nextTable
		--]]
		local ChoosingData = ChoosingTable

		if ChoosingData and ChoosingData.Choosing then
			local KeyCode = input.KeyCode
			local value_3 = (KeyCode == Enum.KeyCode.Left or (KeyCode == Enum.KeyCode.Up or KeyCode == Enum.KeyCode.DPadLeft)) and true or KeyCode == Enum.KeyCode.DPadUp

			if value_3 or ((KeyCode == Enum.KeyCode.Right or (KeyCode == Enum.KeyCode.Down or KeyCode == Enum.KeyCode.DPadRight)) and true or KeyCode == Enum.KeyCode.DPadDown) then
				local v_20 = ChoosingData.Lit + (value_3 and -1 or 1)
				value_3 = #ChoosingData.Options
				ChoosingData.Lit = math.clamp(v_20, 1, value_3)
				lightChoices(ChoosingData)
				return
			end
		end

		if ChoosingTable and (not flag_20 and (input.KeyCode == keyCode or input.KeyCode == Enum.KeyCode.ButtonX)) then
			nextTable.next(true)
		end
	end)
	Language.changed(function() --[[ Line: 724 ]]
		--[[
		Upvalues:
			[1] = ChoosingTable
			[2] = lightChoices
		--]]
		local ChoosingTable_2 = ChoosingTable

		if ChoosingTable_2 and ChoosingTable_2.Choosing then
			lightChoices(ChoosingTable_2)
		end
	end)
	UserInputService.TouchTap:Connect(function(touchPositions, flag_21) --[[ Line: 730 ]]
		--[[
		Upvalues:
			[1] = ChoosingTable
			[2] = nextTable
		--]]
		if ChoosingTable ~= nil and not flag_21 then
			local camera = workspace.CurrentCamera
			local X = not camera and 0 or camera.ViewportSize.X

			for index_9, collection_4 in touchPositions do
				if collection_4.X <= X * 0.5 then
					continue
				end

				nextTable.next()
				return
			end
		end
	end)
	CollectionService:GetInstanceAddedSignal("Person"):Connect(function() --[[ Line: 743 ]]
		--[[
		Upvalues:
			[1] = dressPrompts
		--]]
		task.wait(0.5)
		dressPrompts()
	end)
	task.spawn(function() --[[ Line: 747 ]]
		--[[
		Upvalues:
			[1] = dressPrompts
		--]]
		task.wait(1)
		dressPrompts()
	end)
	Language.changed(dressPrompts)
	RunService.Heartbeat:Connect(update)

	if RunService:IsStudio() then
		local StudioDialogueInput_2 = Instance.new("BindableFunction")
		StudioDialogueInput_2.Name = "StudioDialogueInput"

		local function getStateTable_2(self_3: string, text_3) --[[ Line: 636 ]]
			--[[
			Upvalues:
				[1] = nextTable
				[2] = close
				[3] = flag
				[4] = style
				[5] = ChoosingTable
				[6] = pick
				[7] = label_2
				[8] = fitLine
				[9] = UIState
				[10] = label
				[11] = collection
			--]]
			if self_3 == "Next" then
				nextTable.next()
			elseif self_3 == "End" then
				close("Left")
			elseif self_3 == "Look" and (text_3 == "Paper" or (text_3 == "Shade" or text_3 == "Subtitle")) then
				flag = text_3
				style()
			elseif self_3 == "Hold" and ChoosingTable then
				local v_25 = ChoosingTable

				if type(text_3) == "number" then
					local v_24 = math.clamp(text_3, 0, 1)
				else
					local v_24 = nil
				end

				v_25.Hold = v_24

				if text_3 == nil then
					ChoosingTable.LineAt = os.clock()
				end
			elseif self_3 == "Choose" and (ChoosingTable and (ChoosingTable.Choosing and type(text_3) == "number")) then
				pick(text_3)
			elseif self_3 == "Fit" and (ChoosingTable and type(text_3) == "string") then
				label_2.Text = text_3
				label_2.MaxVisibleGraphemes = -1
				fitLine()
			end

			local v_24 = ChoosingTable
			local v_25 = {
				["Left"] = nil,
				["FindFirstChild"] = nil,
				["Subtitle"] = nil,
				["fromOffset"] = nil,
				["Center"] = nil,
				["BackgroundColor3"] = nil,
				["Paper"] = nil,
				["Enum"] = nil,
				["Color"] = nil,
				["TextLabel"] = nil,
				["style"] = 75,
				["shadeFade"] = nil,
				["BackgroundTransparency"] = nil,
				["Instance"] = nil,
				["Name"] = nil,
				["FontFace"] = nil,
				["Talking"] = UIState.Talking,
				["Look"] = flag
			}
			local v_26

			if v_24 then
				v_26 = v_24.Key
			else
				v_26 = v_24
			end

			v_25.Person = v_26

			if v_24 then
				v_26 = v_24.Index
			else
				v_26 = v_24
			end

			v_25.Index = v_26
			v_25.Lines = v_24 and #v_24.Lines or v_24
			v_25.Shown = label_2.MaxVisibleGraphemes

			if v_24 then
				v_26 = v_24.Total
			else
				v_26 = v_24
			end

			v_25.Total = v_26
			v_25.Text = label_2.Text
			v_25.Name = label.Text
			v_25.Size = label_2.TextSize

			if v_24 then
				v_26 = v_24.Which
			else
				v_26 = v_24
			end

			v_25.Talk = v_26

			if v_24 then
				v_26 = v_24.Choosing
			else
				v_26 = v_24
			end

			v_25.Choosing = v_26

			if v_24 and v_24.Choosing then
				v_26 = {}

				for index_10 = 1, #v_24.Options do
					table.insert(v_26, collection[index_10].Text)
				end
			else
				v_26 = nil
			end

			v_25.Choices = v_26

			if v_24 then
				v_26 = v_24.Lit
			else
				v_26 = v_24
			end

			v_25.Lit = v_26

			if v_24 then
				v_24 = v_24.Asking
			end

			v_25.Asking = v_24
			return v_25
		end
		StudioDialogueInput_2.OnInvoke = getStateTable_2

		StudioDialogueInput_2.Parent = ReplicatedStorage
	end
end
nextTable.start = start

return nextTable
