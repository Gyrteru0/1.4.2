-- [[ game.StarterPlayer.StarterPlayerScripts.Client.ShamisenPage ]]
-- Decompiled with x2125.xyz
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Lang = require(Shared.Lang)
local Shamisen = require(Shared.Shamisen)
local InputMode = require(script.Parent.InputMode)
local Keybinds = require(script.Parent.Keybinds)
local Language = require(script.Parent.Language)
local MenuScroll = require(script.Parent.MenuScroll)
local Shamisen_2 = require(script.Parent.Shamisen)
local UIState = require(script.Parent.UIState)
local mark = Lang.mark
local t = Language.t
local refreshTable = {}
local capturedVar_u_1 = mark("PLUCK KEYS")
local capturedVar_u_2 = mark("OCTAVE / LET RING")
local state_table = {
	["TextColor3"] = nil,
	["os"] = nil,
	["Hold"] = mark("HOLD"),
	["Toggle"] = mark("TOGGLE")
}
local capturedVar_u_3 = nil
local collection = {}

local function refresh() --[[ Line: 91 ]]
	--[[
	Upvalues:
		[1] = capturedVar_u_3
		[2] = Language
		[3] = Shamisen_2
		[4] = mark
		[5] = collection
	--]]
	local Caption = capturedVar_u_3

	if Caption then
		Caption = Caption:FindFirstChild("Caption")
	end

	if Caption and Caption:IsA("TextLabel") then
		local v_4

		if Shamisen_2.isPlaying() then
			v_4 = mark("PUT AWAY")
		else
			v_4 = mark("SHAMISEN")
		end

		Language.bind(Caption, v_4)
	end

	for index, collection_2 in collection do
		collection_2()
	end
end
refreshTable.refresh = refresh

local function build(self) --[[ Line: 102 ]]
	--[[
	Upvalues:
		[1] = Shamisen_2
		[2] = mark
		[3] = capturedVar_u_3
		[4] = Shamisen
		[5] = collection
		[6] = UIState
		[7] = capturedVar_u_1
		[8] = capturedVar_u_2
		[9] = state_table
		[10] = t
		[11] = Lang
		[12] = Keybinds
		[13] = MenuScroll
		[14] = UserInputService
		[15] = Language
		[16] = InputMode
		[17] = refreshTable
	--]]
	Shamisen_2.setMenuClose(self.Close)
	local v_5, v_6 = self.Subpage("Shamisen", mark("SHAMISEN"), 4, 84)
	local Hint = self.Text(v_5, "", 13, self.Regular, self.Red)
	Hint.Name = "Hint"
	Hint.Position = UDim2.fromOffset(0, 62)
	capturedVar_u_3 = self.Item(v_6, mark("SHAMISEN"), 1, function() --[[ Line: 109 ]]
		--[[
		Upvalues:
			[1] = self
			[2] = Shamisen_2
		--]]
		self.Close()
		Shamisen_2.toggle()
	end)
	local v_7 = {}
	local v_8 = {}

	for index_2, Name in Shamisen.TUNINGS do
		table.insert(v_7, Name.Key)
		v_8[Name.Key] = Name.Name
	end

	local v_9 = mark("TUNING")

	local function v_10(param: string) --[[ Line: 120 ]]
		--[[
		Upvalues:
			[1] = UIState
		--]]
		UIState.set("ShamisenTuning", param)
	end

	local function v_11() --[[ Line: 122 ]]
		--[[
		Upvalues:
			[1] = UIState
		--]]
		return UIState.Settings.ShamisenTuning
	end

	table.insert(collection, self.Choice(v_6, v_9, 2, v_7, v_8, UIState.Settings.ShamisenTuning, v_10, v_11, true))
	local v_12 = {}
	local v_13 = {}

	for index_3, Name_2 in Shamisen.SCALES do
		table.insert(v_12, Name_2.Key)
		v_13[Name_2.Key] = Name_2.Name
	end

	local v_14 = mark("POSITIONS")

	local function v_15(param_2: string) --[[ Line: 130 ]]
		--[[
		Upvalues:
			[1] = UIState
		--]]
		UIState.set("ShamisenScale", param_2)
	end

	local function v_16() --[[ Line: 132 ]]
		--[[
		Upvalues:
			[1] = UIState
		--]]
		return UIState.Settings.ShamisenScale
	end

	table.insert(collection, self.Choice(v_6, v_14, 3, v_12, v_13, UIState.Settings.ShamisenScale, v_15, v_16, true))
	local callback = self.Toggle(v_6, capturedVar_u_1, 4, UIState.Settings.ShamisenPluckKeys == true, function(param_3: boolean) --[[ Line: 139 ]]
		--[[
		Upvalues:
			[1] = UIState
		--]]
		UIState.set("ShamisenPluckKeys", param_3)
	end)
	local flag = v_6:FindFirstChild(capturedVar_u_1)

	local function v_17() --[[ Line: 143 ]]
		--[[
		Upvalues:
			[1] = callback
			[2] = UIState
		--]]
		callback(UIState.Settings.ShamisenPluckKeys == true)
	end

	table.insert(collection, v_17)

	local function holdNow() --[[ Line: 150 ]]
		--[[
		Upvalues:
			[1] = UIState
		--]]
		return UIState.Settings.ShamisenToggleKeys == true and "Toggle" or "Hold"
	end

	local v_18 = UIState.Settings.ShamisenToggleKeys == true and "Toggle" or "Hold"

	local function v_19(param_4: string) --[[ Line: 153 ]]
		--[[
		Upvalues:
			[1] = UIState
		--]]
		UIState.set("ShamisenToggleKeys", param_4 == "Toggle")
	end

	table.insert(collection, self.Choice(v_6, capturedVar_u_2, 5, { "Hold", "Toggle" }, state_table, v_18, v_19, holdNow))
	local flag_2 = v_6:FindFirstChild(capturedVar_u_2)
	local Keys = Instance.new("Frame")
	Keys.Name = "Keys"
	Keys.BackgroundTransparency = 1
	Keys.LayoutOrder = 6
	Keys.Size = UDim2.fromOffset(380, 190)
	local collectionTable = {}
	local flag_3 = nil
	local entry = {}

	local function showKeys() --[[ Line: 168 ]]
		--[[
		Upvalues:
			[1] = collectionTable
			[2] = flag_3
			[3] = t
			[4] = self
			[5] = entry
			[6] = Lang
			[7] = Keybinds
		--]]
		for index_4, collection_3 in collectionTable do
			if flag_3 == index_4 then
				collection_3.Text = t("PRESS A KEY")
				collection_3.TextColor3 = self.Red
			elseif entry[index_4] and os.clock() < entry[index_4] then
				collection_3.Text = t("CAN\'T USE")
				collection_3.TextColor3 = self.Red
			else
				collection_3.Text = Lang.upper(Keybinds.label(index_4))
				collection_3.TextColor3 = self.Ink
			end
		end
	end

	local function keyButton(flag_4: string, X: userdata, position: Vector2) --[[ Line: 182 ]]
		--[[
		Upvalues:
			[1] = self
			[2] = MenuScroll
			[3] = flag_3
			[4] = showKeys
			[5] = Keybinds
			[6] = Keys
			[7] = collectionTable
		--]]
		local button = Instance.new("TextButton")
		button.Name = flag_4
		button.BackgroundTransparency = 1
		button.AutoButtonColor = false
		button.Size = UDim2.fromOffset(X.X, X.Y)
		button.Position = position
		button.FontFace = self.Bold
		button.TextSize = 14
		button.TextScaled = true
		local UITextSizeConstraint = Instance.new("UITextSizeConstraint")
		UITextSizeConstraint.MaxTextSize = 14
		UITextSizeConstraint.Parent = button
		button.TextColor3 = self.Ink
		local uiStyle = Instance.new("UIStroke")
		uiStyle.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		uiStyle.Color = self.Ink
		uiStyle.Transparency = 0.55
		uiStyle.Thickness = 1
		uiStyle.Parent = button
		local uiStyle_2 = Instance.new("UIPadding")
		uiStyle_2.PaddingLeft = UDim.new(0, 3)
		uiStyle_2.PaddingRight = UDim.new(0, 3)
		uiStyle_2.Parent = button
		button.Activated:Connect(function() --[[ Line: 206 ]]
			--[[
			Upvalues:
				[1] = MenuScroll
				[2] = flag_3
				[3] = flag_4
				[4] = showKeys
				[5] = Keybinds
			--]]
			if MenuScroll.dragged() then
				return
			elseif flag_3 == flag_4 then
				flag_3 = nil
				showKeys()
				task.delay(0.15, function() --[[ Line: 213 ]]
					--[[
					Upvalues:
						[1] = flag_3
						[2] = Keybinds
					--]]
					if flag_3 == nil then
						Keybinds.capture(false)
					end
				end)
			else
				flag_3 = flag_4
				Keybinds.capture(true)
				showKeys()
			end
		end)
		button.Parent = Keys
		collectionTable[flag_4] = button
		return button
	end

	for index_5 = 1, Shamisen.POSITIONS do
		local value = (index_5 - 1) // 3
		local value_2 = (index_5 - 1) % 3
		keyButton("Position" .. index_5, Vector2.new(34, 34), UDim2.fromOffset(value_2 * 40, value * 40))
	end

	local value_3 = Shamisen.POSITIONS // Shamisen.SPOTS
	local collectionState = {}

	for index_6 = 0, value_3 - 1 do
		local v_20 = value_3 - index_6
		collectionState[v_20] = keyButton("Pluck" .. v_20, Vector2.new(34, 34), UDim2.fromOffset(Keys.Size.X.Offset - 34 - 0, index_6 * 40))
	end

	keyButton("Octave", Vector2.new(114, 26), UDim2.fromOffset(0, 126))
	local capturedVar_u_21 = self.Text(Keys, "", 15, self.Regular, self.Soft)
	capturedVar_u_21.Position = UDim2.fromOffset(130, 130)
	keyButton("Sustain", Vector2.new(114, 26), UDim2.fromOffset(0, 160))
	local capturedVar_u_22 = self.Text(Keys, "", 15, self.Regular, self.Soft)
	capturedVar_u_22.Position = UDim2.fromOffset(130, 164)
	Keys.Parent = v_6
	UserInputService.InputBegan:Connect(function(input: userdata) --[[ Line: 256 ]]
		--[[
		Upvalues:
			[1] = flag_3
			[2] = Keybinds
			[3] = entry
			[4] = showKeys
		--]]
		if flag_3 ~= nil and input.UserInputType == Enum.UserInputType.Keyboard then
			local Name_3 = input.KeyCode.Name

			if Name_3 ~= "Escape" and not Keybinds.set(v_1, Name_3) then
				entry[v_1] = os.clock() + 1.2
				task.delay(1.25, showKeys)
			end

			flag_3 = nil
			showKeys()
			task.delay(0.15, function() --[[ Line: 268 ]]
				--[[
				Upvalues:
					[1] = flag_3
					[2] = Keybinds
				--]]
				if flag_3 == nil then
					Keybinds.capture(false)
				end
			end)
		end
	end)
	local capturedVar_u_23 = self.Item(v_6, mark("RESET TO DEFAULTS"), 7, function() --[[ Line: 274 ]]
		--[[
		Upvalues:
			[1] = Keybinds
		--]]
		Keybinds.resetShamisen()
	end)
	self.Item(v_6, mark("BACK"), 99, function() --[[ Line: 277 ]]
		--[[
		Upvalues:
			[1] = flag_3
			[2] = Keybinds
			[3] = showKeys
			[4] = self
		--]]
		if flag_3 then
			flag_3 = nil
			Keybinds.capture(false)
			showKeys()
		end

		self.Show("Settings")
	end)

	local function rewrite() --[[ Line: 286 ]]
		--[[
		Upvalues:
			[1] = UIState
			[2] = collectionState
			[3] = capturedVar_u_21
			[4] = t
			[5] = capturedVar_u_22
			[6] = showKeys
		--]]
		local v_24 = UIState.Settings.ShamisenPluckKeys == true

		for index_7, collection_4 in collectionState do
			collection_4.Visible = v_24
		end

		capturedVar_u_21.Text = t("octave up")
		capturedVar_u_22.Text = t("let ring")
		showKeys()
	end

	Keybinds.changed(rewrite)
	Language.changed(rewrite)
	UIState.changed(function(flag_5: string) --[[ Line: 298 ]]
		--[[
		Upvalues:
			[1] = flag_3
			[2] = UIState
			[3] = Keybinds
			[4] = collectionState
			[5] = capturedVar_u_21
			[6] = t
			[7] = capturedVar_u_22
			[8] = showKeys
		--]]
		if flag_5 == "ShamisenPluckKeys" then
			if flag_3 and (string.match(flag_3, "^Pluck%d$") and UIState.Settings.ShamisenPluckKeys ~= true) then
				flag_3 = nil
				Keybinds.capture(false)
			end

			local v_25 = UIState.Settings.ShamisenPluckKeys == true

			for index_8, collection_5 in collectionState do
				collection_5.Visible = v_25
			end

			capturedVar_u_21.Text = t("octave up")
			capturedVar_u_22.Text = t("let ring")
			showKeys()
		end
	end)
	InputMode.changed(function(flag_6: boolean) --[[ Line: 308 ]]
		--[[
		Upvalues:
			[1] = Keys
			[2] = capturedVar_u_23
			[3] = flag
			[4] = flag_2
			[5] = Language
			[6] = Hint
			[7] = mark
		--]]
		Keys.Visible = not flag_6
		capturedVar_u_23.Visible = not flag_6

		if flag and flag:IsA("GuiObject") then
			flag.Visible = not flag_6
		end

		if flag_2 and flag_2:IsA("GuiObject") then
			flag_2.Visible = not flag_6
		end

		local v_26

		if flag_6 then
			v_26 = mark("The pads on the left hold the positions; swipe the strings on the right.")
		else
			v_26 = mark("Click a key to change it, then press the new key (Esc keeps it).")
		end

		Language.bind(Hint, v_26)
	end)
	local v_27 = UIState.Settings.ShamisenPluckKeys == true

	for index_9, collection_6 in collectionState do
		collection_6.Visible = v_27
	end

	capturedVar_u_21.Text = t("octave up")
	capturedVar_u_22.Text = t("let ring")
	showKeys()
	refreshTable.refresh()
	v_5.Visible = false
	return v_5
end
refreshTable.build = build

local function owned() --[[ Line: 326 ]]
	--[[
	Upvalues:
		[1] = Players
		[2] = Shamisen
	--]]
	return Players.LocalPlayer:GetAttribute(Shamisen.PASS) == true
end
refreshTable.owned = owned

return refreshTable
