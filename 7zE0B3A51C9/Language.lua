-- [[ game.StarterPlayer.StarterPlayerScripts.Client.Language ]]
-- Decompiled with x2125.xyz
local LocalizationService = game:GetService("LocalizationService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Lang = require(Shared.Lang)
local ScreenScale = require(script.Parent.ScreenScale)
local vector2 = Vector2.new(230, 38)
local color = Color3.fromRGB(26, 24, 22)
local color_2 = Color3.fromRGB(96, 92, 86)
local color_3 = Color3.fromRGB(245, 242, 235)
local color_4 = Color3.fromRGB(188, 34, 40)
local font = Font.new("rbxasset://fonts/families/JosefinSans.json", Enum.FontWeight.Light)
local font_2 = Font.new("rbxasset://fonts/families/JosefinSans.json", Enum.FontWeight.Regular)
local font_3 = Font.new("rbxasset://fonts/families/JosefinSans.json", Enum.FontWeight.SemiBold)
local localPlayer = Players.LocalPlayer
local isPickedTable = {}
local flag = nil
local collection = {}
local collectionTable = {}
local LanguagePicker = nil
local flag_2 = "English"
local flag_3 = nil
local Language = nil

local function guess() --[[ Line: 82 ]]
	--[[
	Upvalues:
		[1] = LocalizationService
		[2] = Lang
	--]]
	local function v_1() --[[ Line: 83 ]]
		--[[
		Upvalues:
			[1] = LocalizationService
		--]]
		return LocalizationService.RobloxLocaleId
	end

	local flag_4, v_2 = pcall(v_1)

	if not flag_4 then
		v_2 = nil
	end

	return Lang.guess(v_2)
end

local function current() --[[ Line: 89 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = localPlayer
		[3] = Lang
		[4] = guess
	--]]
	if flag then
		return flag
	else
		local Language_2 = localPlayer:GetAttribute("Language")

		if type(Language_2) == "string" and Lang.valid(Language_2) then
			return Language_2
		else
			return guess()
		end
	end
end
isPickedTable.current = current

local function t(self: string, param) --[[ Line: 101 ]]
	--[[
	Upvalues:
		[1] = Lang
		[2] = isPickedTable
	--]]
	return Lang.text(isPickedTable.current(), self, param)
end
isPickedTable.t = t

local function argsOf(flag_5) --[[ Line: 105 ]]
	if type(flag_5) == "function" then
		return flag_5()
	else
		return flag_5
	end
end

local function fire() --[[ Line: 109 ]]
	--[[
	Upvalues:
		[1] = collectionTable
		[2] = isPickedTable
		[3] = collection
	--]]
	for Parent, collection_2 in collectionTable do
		if Parent.Parent == nil then
			continue
		end

		local Args = collection_2.Args

		if type(Args) == "function" then
			Args = Args()
		end

		Parent.Text = isPickedTable.t(collection_2.English, Args)
	end

	for index, collection_3 in collection do
		task.spawn(collection_3)
	end
end

local function bind(self_2: userdata, param_2: string, flag_6) --[[ Line: 121 ]]
	--[[
	Upvalues:
		[1] = collectionTable
		[2] = isPickedTable
	--]]
	if collectionTable[self_2] == nil then
		self_2.Destroying:Once(function() --[[ Line: 123 ]]
			--[[
			Upvalues:
				[1] = collectionTable
				[2] = self_2
			--]]
			collectionTable[self_2] = nil
		end)
	end

	collectionTable[self_2] = {
		["pcall"] = nil,
		["guess"] = nil,
		["English"] = param_2,
		["Args"] = flag_6
	}

	if type(flag_6) == "function" then
		flag_6 = flag_6()
	end

	self_2.Text = isPickedTable.t(param_2, flag_6)
end
isPickedTable.bind = bind

local function spaced(self_3: string, param_3) --[[ Line: 135 ]]
	--[[
	Upvalues:
		[1] = Lang
		[2] = isPickedTable
	--]]
	return Lang.spaced(self_3, param_3, isPickedTable.current())
end
isPickedTable.spaced = spaced

local function changed(self_4: (...any) -> ...any) --[[ Line: 139 ]]
	--[[
	Upvalues:
		[1] = collection
	--]]
	table.insert(collection, self_4)
end
isPickedTable.changed = changed

local function set(self_5: string, flag_7: boolean?) --[[ Line: 146 ]]
	--[[
	Upvalues:
		[1] = Lang
		[2] = flag
		[3] = isPickedTable
		[4] = Language
		[5] = fire
	--]]
	if Lang.valid(self_5) and (self_5 ~= flag or flag_7) then
		local flag_8 = isPickedTable.current()
		flag = self_5

		if Language then
			Language:FireServer(self_5)
		end

		if isPickedTable.current() ~= flag_8 then
			fire()
		end
	end
end
isPickedTable.set = set

local function screenUp() --[[ Line: 162 ]]
	--[[
	Upvalues:
		[1] = LanguagePicker
	--]]
	return LanguagePicker ~= nil
end
isPickedTable.screenUp = screenUp

local function isPicked() --[[ Line: 167 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = flag
		[3] = Lang
	--]]
	local Language_3 = localPlayer:GetAttribute("Language")
	local flag_9

	if flag == nil then
		if type(Language_3) == "string" then
			flag_9 = Lang.valid(Language_3)
		else
			flag_9 = false
		end
	else
		flag_9 = true
	end

	return flag_9
end
isPickedTable.isPicked = isPicked

local function hidePicker() --[[ Line: 172 ]]
	--[[
	Upvalues:
		[1] = flag_3
		[2] = LanguagePicker
	--]]
	flag_3 = nil

	if LanguagePicker then
		LanguagePicker:Destroy()
		LanguagePicker = nil
	end
end

local function confirmPicker() --[[ Line: 181 ]]
	--[[
	Upvalues:
		[1] = LanguagePicker
		[2] = flag_3
		[3] = isPickedTable
		[4] = flag_2
		[5] = TweenService
	--]]
	if LanguagePicker ~= nil then
		LanguagePicker = nil
		flag_3 = nil
		isPickedTable.set(flag_2, true)
		local tweenInfo = TweenInfo.new(0.35)

		for index_2, entry in v_3:GetDescendants() do
			if entry:IsA("Frame") or entry:IsA("TextButton") then
				TweenService:Create(entry, tweenInfo, {
					["current"] = 1
				}):Play()
			end

			if entry:IsA("TextLabel") or entry:IsA("TextButton") then
				TweenService:Create(entry, tweenInfo, {
					["English"] = 1
				}):Play()
			end

			if not entry:IsA("UIStroke") then
				continue
			end

			TweenService:Create(entry, tweenInfo, {
				["task"] = 1
			}):Play()
		end

		task.delay(0.35, function() --[[ Line: 200 ]]
			--[[
			Upvalues:
				[1] = v_3
			--]]
			v_3:Destroy()
		end)
	end
end

local function showPicker() --[[ Line: 206 ]]
	--[[
	Upvalues:
		[1] = flag_3
		[2] = LanguagePicker
		[3] = flag_2
		[4] = isPickedTable
		[5] = ScreenScale
		[6] = color_3
		[7] = Lang
		[8] = vector2
		[9] = font
		[10] = color
		[11] = font_2
		[12] = color_2
		[13] = font_3
		[14] = color_4
		[15] = confirmPicker
		[16] = localPlayer
	--]]
	flag_3 = nil

	if LanguagePicker then
		LanguagePicker:Destroy()
		LanguagePicker = nil
	end

	local capturedVar_u_3 = not isPickedTable.isPicked() and "English" or isPickedTable.current()
	local LanguagePicker_2 = Instance.new("ScreenGui")
	LanguagePicker_2.Name = "LanguagePicker"
	LanguagePicker_2.DisplayOrder = 900
	LanguagePicker_2.IgnoreGuiInset = true
	LanguagePicker_2.ResetOnSpawn = false
	LanguagePicker_2.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	ScreenScale.apply(LanguagePicker_2)
	local Back = Instance.new("Frame")
	Back.Name = "Back"
	Back.Size = UDim2.fromScale(1, 1)
	Back.BackgroundColor3 = color_3
	Back.BorderSizePixel = 0
	Back.Active = true
	Back.Parent = LanguagePicker_2
	local value = #Lang.LANGUAGES > 5 and 2 or 1
	local v_4 = #Lang.LANGUAGES / value
	local value_2 = math.ceil(v_4)
	local value_3 = value * vector2.X + (value - 1) * 16
	local value_4 = value_2 * 46 + 190 + 26
	local v_5 = value_4 + 50
	local Column = Instance.new("Frame")
	Column.Name = "Column"
	Column.AnchorPoint = Vector2.new(0.5, 0.5)
	Column.Position = UDim2.fromScale(0.5, 0.5)
	Column.Size = UDim2.fromOffset(math.max(value_3, 620), v_5)
	Column.BackgroundTransparency = 1
	Column.Parent = Back
	local value_5 = math.max(value_3, 620) / 2

	local function text_2(param_4: string, text: string, param_5: number, param_6: userdata, textColor: userdata, param_7: number, param_8: number) --[[ Line: 240 ]]
		--[[
		Upvalues:
			[1] = value_5
			[2] = Column
		--]]
		local label = Instance.new("TextLabel")
		label.Name = param_4
		label.BackgroundTransparency = 1
		label.AnchorPoint = Vector2.new(0.5, 0)
		label.Position = UDim2.fromOffset(value_5, param_7)
		label.Size = UDim2.fromOffset(620, param_8)
		label.FontFace = param_6
		label.TextSize = param_5
		label.TextColor3 = textColor
		label.TextWrapped = true
		label.Text = text
		label.Parent = Column
		return label
	end

	text_2("Title", "A K A Y U K I :", 54, font, color, 0, 62)
	text_2("Subtitle", "S T E E L   B L O S S O M S   R E D", 18, font_2, color_2, 64, 26)
	local capturedVar_u_6 = text_2("Heading", "", 18, font_2, color, 112, 52)
	local Rule = Instance.new("Frame")
	Rule.Name = "Rule"
	Rule.AnchorPoint = Vector2.new(0.5, 0)
	Rule.Position = UDim2.fromOffset(value_5, 172)
	Rule.Size = UDim2.fromOffset(120, 1)
	Rule.BackgroundColor3 = color_2
	Rule.BackgroundTransparency = 0.5
	Rule.BorderSizePixel = 0
	Rule.Parent = Column
	local collectionState = {}
	local value_6 = value_5 - value_3 / 2

	for index_3, Name in Lang.LANGUAGES do
		local value_7 = (index_3 - 1) // value_2
		local value_8 = (index_3 - 1) % value_2
		local button = Instance.new("TextButton")
		button.Name = "Pick_" .. Name.Key
		button.AutoButtonColor = false
		button.BorderSizePixel = 0
		button.Position = UDim2.fromOffset(value_6 + value_7 * (vector2.X + 16), 190 + value_8 * 46)
		button.Size = UDim2.fromOffset(vector2.X, vector2.Y)
		button.FontFace = font_3
		button.TextSize = 18
		button.Text = Name.Name
		local uiStyle = Instance.new("UIStroke")
		uiStyle.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		uiStyle.Color = color
		uiStyle.Thickness = 1
		uiStyle.Parent = button
		button.Activated:Connect(function() --[[ Line: 289 ]]
			--[[
			Upvalues:
				[1] = capturedVar_u_3
				[2] = Name
				[3] = flag_3
			--]]
			local Key = Name.Key

			if flag_3 then
				flag_3()
			end
		end)
		button.Parent = Column
		collectionState[Name.Key] = button
	end

	local Continue = Instance.new("TextButton")
	Continue.Name = "Continue"
	Continue.AutoButtonColor = false
	Continue.AnchorPoint = Vector2.new(0.5, 0)
	Continue.Position = UDim2.fromOffset(value_5, value_4)
	Continue.Size = UDim2.fromOffset(vector2.X, 44)
	Continue.BackgroundColor3 = color_4
	Continue.BorderSizePixel = 0
	Continue.FontFace = font_3
	Continue.TextSize = 18
	Continue.TextColor3 = color_3
	Continue.Activated:Connect(confirmPicker)
	Continue.Parent = Column

	flag_3 = function() --[[ Line: 312 ]]
		--[[
		Upvalues:
			[1] = collectionState
			[2] = capturedVar_u_3
			[3] = color
			[4] = color_3
			[5] = capturedVar_u_6
			[6] = Lang
			[7] = Continue
		--]]
		for index_4, collection_4 in collectionState do
			local color_5 = index_4 == capturedVar_u_3
			local color_6

			if color_5 then
				color_6 = color
			else
				color_6 = color_3
			end

			collection_4.BackgroundColor3 = color_6

			if color_5 then
				color_5 = color_3
			else
				color_5 = color
			end

			collection_4.TextColor3 = color_5
		end

		capturedVar_u_6.Text = Lang.spaced(Lang.text(capturedVar_u_3, "LANGUAGE"), nil, capturedVar_u_3)
		Continue.Text = Lang.spaced(Lang.text(capturedVar_u_3, "CONTINUE"), nil, capturedVar_u_3)
	end

	flag_3()
	LanguagePicker_2.Parent = localPlayer:WaitForChild("PlayerGui")
	LanguagePicker = LanguagePicker_2
end

local function start() --[[ Line: 326 ]]
	--[[
	Upvalues:
		[1] = ReplicatedStorage
		[2] = Language
		[3] = flag
		[4] = isPickedTable
		[5] = localPlayer
		[6] = fire
		[7] = Lang
		[8] = showPicker
		[9] = RunService
		[10] = flag_2
		[11] = flag_3
		[12] = LanguagePicker
		[13] = confirmPicker
	--]]
	task.spawn(function() --[[ Line: 327 ]]
		--[[
		Upvalues:
			[1] = ReplicatedStorage
			[2] = Language
			[3] = flag
		--]]
		Language = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Language")

		if flag then
			Language:FireServer(flag)
		end
	end)
	local flag_10 = isPickedTable.current()
	localPlayer:GetAttributeChangedSignal("Language"):Connect(function() --[[ Line: 335 ]]
		--[[
		Upvalues:
			[1] = isPickedTable
			[2] = flag_10
			[3] = fire
		--]]
		local flag_11 = isPickedTable.current()

		if flag_11 ~= flag_10 then
			flag_10 = flag_11
			fire()
		end
	end)
	isPickedTable.changed(function() --[[ Line: 342 ]]
		--[[
		Upvalues:
			[1] = flag_10
			[2] = isPickedTable
		--]]
		flag_10 = isPickedTable.current()
	end)
	task.spawn(function() --[[ Line: 347 ]]
		--[[
		Upvalues:
			[1] = localPlayer
			[2] = Lang
			[3] = showPicker
		--]]
		while localPlayer:GetAttribute("Loaded") ~= true do
			task.wait(0.2)
		end

		local LanguageScreen = localPlayer:GetAttribute("LanguageScreen")

		if type(LanguageScreen) ~= "number" or LanguageScreen < Lang.SCREEN then
			showPicker()
		end
	end)

	if RunService:IsStudio() then
		local StudioLanguageInput = Instance.new("BindableFunction")
		StudioLanguageInput.Name = "StudioLanguageInput"

		local function OnInvoke(self_6: string, flag_12: string?) --[[ Line: 359 ]]
			--[[
			Upvalues:
				[1] = showPicker
				[2] = Lang
				[3] = flag_2
				[4] = flag_3
				[5] = LanguagePicker
				[6] = confirmPicker
				[7] = isPickedTable
				[8] = localPlayer
				[9] = flag
			--]]
			if self_6 == "Show" then
				showPicker()
			elseif self_6 == "Select" and (flag_12 and Lang.valid(flag_12)) then
				flag_2 = flag_12

				if flag_3 then
					flag_3()
				end
			elseif self_6 == "Pick" and (flag_12 and Lang.valid(flag_12)) then
				flag_2 = flag_12

				if LanguagePicker then
					confirmPicker()
				else
					isPickedTable.set(flag_12)
				end
			end

			return {
				["GetAttribute"] = nil,
				["type"] = nil,
				["string"] = nil,
				["valid"] = nil,
				["current"] = nil,
				["text"] = nil,
				["Current"] = isPickedTable.current(),
				["Saved"] = localPlayer:GetAttribute("Language"),
				["Picked"] = flag,
				["Showing"] = LanguagePicker ~= nil,
				["Selected"] = flag_2,
				["Languages"] = #Lang.LANGUAGES
			}
		end
		StudioLanguageInput.OnInvoke = OnInvoke

		StudioLanguageInput.Parent = ReplicatedStorage
	end
end
isPickedTable.start = start

return isPickedTable
