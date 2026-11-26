-- [[ game.StarterPlayer.StarterPlayerScripts.Client.Moderation ]]
-- Decompiled with x2125.xyz
local GuiService = game:GetService("GuiService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local ConfirmBox = require(script.Parent.ConfirmBox)
local Cursor = require(script.Parent.Cursor)
local Language = require(script.Parent.Language)
local ScreenScale = require(script.Parent.ScreenScale)
local UIState = require(script.Parent.UIState)
local t = Language.t
local color = Color3.fromRGB(26, 24, 22)
local color_2 = Color3.fromRGB(96, 92, 86)
local color_3 = Color3.fromRGB(245, 242, 235)
local color_4 = Color3.fromRGB(188, 34, 40)
local font = Font.new("rbxasset://fonts/families/JosefinSans.json", Enum.FontWeight.Light)
local font_2 = Font.new("rbxasset://fonts/families/JosefinSans.json", Enum.FontWeight.SemiBold)
local font_3 = Font.new("rbxasset://fonts/families/JosefinSans.json", Enum.FontWeight.Regular)
local localPlayer = Players.LocalPlayer
local v_1 = {}
local Warning = nil
local text = nil
local text_2 = nil
local text_3 = nil
local text_4 = nil
local OK = nil
local Moderation = nil
local amount = (-1 / 0)
local param = false
local amount_2 = 0
local flag = false

local function canOK() --[[ Line: 71 ]]
	--[[
	Upvalues:
		[1] = Warning
		[2] = amount
	--]]
	local Enabled = Warning.Enabled

	if Enabled then
		local v_2 = os.clock() - amount >= 3
	end

	return Enabled
end

local function words() --[[ Line: 76 ]]
	--[[
	Upvalues:
		[1] = text
		[2] = Language
		[3] = t
		[4] = text_2
		[5] = param
		[6] = text_4
		[7] = OK
	--]]
	text.Text = Language.spaced(t("WARNING"))
	local text_5 = text_2
	local v_3

	if param then
		v_3 = t("From a moderator")
	else
		v_3 = t("From the developer")
	end

	text_5.Text = v_3
	text_4.Text = t("Breaking the rules again can lead to a ban.")
	OK.Text = Language.spaced(t("OK"))
end

local function drawButton() --[[ Line: 83 ]]
	--[[
	Upvalues:
		[1] = Warning
		[2] = amount
		[3] = OK
		[4] = UserInputService
		[5] = GuiService
	--]]
	local Enabled_2 = Warning.Enabled

	if Enabled_2 then
		local v_4 = os.clock() - amount >= 3
	end

	OK.Active = Enabled_2
	OK.BackgroundTransparency = Enabled_2 and 0 or 0.6
	OK.TextTransparency = Enabled_2 and 0 or 0.35

	if Enabled_2 and (UserInputService.GamepadEnabled and GuiService.SelectedObject == nil) then
		GuiService.SelectedObject = OK
	end
end

local function freeMouse(flag_2: boolean) --[[ Line: 94 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = RunService
		[3] = UserInputService
		[4] = UIState
		[5] = Cursor
		[6] = Warning
		[7] = amount_2
	--]]
	if flag_2 and not flag then
		flag = true
		RunService:BindToRenderStep("ModerationMouse", Enum.RenderPriority.Camera.Value + 2, function(param_2: number) --[[ Line: 97 ]]
			--[[
			Upvalues:
				[1] = UserInputService
				[2] = UIState
				[3] = Cursor
			--]]
			UserInputService.MouseBehavior = Enum.MouseBehavior.Default
			UIState.ShowCursor = true
			Cursor.update(param_2)
		end)
	elseif not flag_2 and (flag and (not Warning.Enabled and amount_2 == 0)) then
		flag = false
		RunService:UnbindFromRenderStep("ModerationMouse")
	end
end

local function show(text_6: string, param_3: boolean) --[[ Line: 108 ]]
	--[[
	Upvalues:
		[1] = param
		[2] = text_3
		[3] = words
		[4] = amount
		[5] = Warning
		[6] = OK
		[7] = UserInputService
		[8] = GuiService
		[9] = flag
		[10] = RunService
		[11] = UIState
		[12] = Cursor
		[13] = drawButton
	--]]
	param = param_3
	text_3.Text = text_6
	words()
	amount = os.clock()
	Warning.Enabled = true
	local Enabled_3 = Warning.Enabled

	if Enabled_3 then
		local v_5 = os.clock() - amount >= 3
	end

	OK.Active = Enabled_3
	OK.BackgroundTransparency = Enabled_3 and 0 or 0.6
	OK.TextTransparency = Enabled_3 and 0 or 0.35

	if Enabled_3 and (UserInputService.GamepadEnabled and GuiService.SelectedObject == nil) then
		GuiService.SelectedObject = OK
	end

	if not flag then
		flag = true
		RunService:BindToRenderStep("ModerationMouse", Enum.RenderPriority.Camera.Value + 2, function(param_4: number) --[[ Line: 97 ]]
			--[[
			Upvalues:
				[1] = UserInputService
				[2] = UIState
				[3] = Cursor
			--]]
			UserInputService.MouseBehavior = Enum.MouseBehavior.Default
			UIState.ShowCursor = true
			Cursor.update(param_4)
		end)
	end

	task.delay(3.05, drawButton)
end

local function close() --[[ Line: 119 ]]
	--[[
	Upvalues:
		[1] = Warning
		[2] = amount
		[3] = GuiService
		[4] = OK
		[5] = flag
		[6] = amount_2
		[7] = RunService
	--]]
	local Enabled_4 = Warning.Enabled

	if Enabled_4 then
		local v_6 = os.clock() - amount >= 3
	end

	if not Enabled_4 then
		return false
	end

	Warning.Enabled = false

	if GuiService.SelectedObject == OK then
		GuiService.SelectedObject = nil
	end

	if flag and (not Warning.Enabled and amount_2 == 0) then
		flag = false
		RunService:UnbindFromRenderStep("ModerationMouse")
	end

	return true
end

local function ask(param_5: string, param_6: string, param_7: string?) --[[ Line: 132 ]]
	--[[
	Upvalues:
		[1] = amount_2
		[2] = flag
		[3] = RunService
		[4] = UserInputService
		[5] = UIState
		[6] = Cursor
		[7] = ConfirmBox
		[8] = Warning
		[9] = Moderation
	--]]
	amount_2 = amount_2 + 1

	if not flag then
		flag = true
		RunService:BindToRenderStep("ModerationMouse", Enum.RenderPriority.Camera.Value + 2, function(param_8: number) --[[ Line: 97 ]]
			--[[
			Upvalues:
				[1] = UserInputService
				[2] = UIState
				[3] = Cursor
			--]]
			UserInputService.MouseBehavior = Enum.MouseBehavior.Default
			UIState.ShowCursor = true
			Cursor.update(param_8)
		end)
	end

	local v_7 = ConfirmBox.ask(param_6, param_7)
	amount_2 = amount_2 - 1

	if flag and (not Warning.Enabled and amount_2 == 0) then
		flag = false
		RunService:UnbindFromRenderStep("ModerationMouse")
	end

	if Moderation then
		Moderation:FireServer("Answer", param_5, v_7)
	end
end

local function label_2(param_9: userdata, param_10: string, param_11: number, param_12: userdata, textColor: userdata, param_13: number) --[[ Line: 143 ]]
	local label = Instance.new("TextLabel")
	label.Name = param_10
	label.BackgroundTransparency = 1
	label.Size = UDim2.fromOffset(352, 0)
	label.AutomaticSize = Enum.AutomaticSize.Y
	label.FontFace = param_12
	label.TextSize = param_11
	label.TextColor3 = textColor
	label.TextWrapped = true
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.TextYAlignment = Enum.TextYAlignment.Top
	label.Text = ""
	label.LayoutOrder = param_13
	label.Parent = param_9
	return label
end

local function start() --[[ Line: 161 ]]
	--[[
	Upvalues:
		[1] = Warning
		[2] = ScreenScale
		[3] = color_3
		[4] = text
		[5] = label_2
		[6] = font_2
		[7] = color_4
		[8] = text_2
		[9] = font_3
		[10] = color_2
		[11] = text_3
		[12] = font
		[13] = color
		[14] = text_4
		[15] = OK
		[16] = close
		[17] = words
		[18] = Language
		[19] = localPlayer
		[20] = ReplicatedStorage
		[21] = Moderation
		[22] = param
		[23] = amount
		[24] = UserInputService
		[25] = GuiService
		[26] = flag
		[27] = RunService
		[28] = UIState
		[29] = Cursor
		[30] = drawButton
		[31] = ask
		[32] = amount_2
	--]]
	Warning = Instance.new("ScreenGui")
	Warning.Name = "Warning"
	Warning.ResetOnSpawn = false
	Warning.IgnoreGuiInset = true
	Warning.DisplayOrder = 75
	Warning.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	Warning.Enabled = false
	ScreenScale.apply(Warning)
	local Backdrop = Instance.new("TextButton")
	Backdrop.Name = "Backdrop"
	Backdrop.AutoButtonColor = false
	Backdrop.Text = ""
	Backdrop.BackgroundColor3 = Color3.new(0, 0, 0)
	Backdrop.BackgroundTransparency = 0.45
	Backdrop.BorderSizePixel = 0
	Backdrop.Size = UDim2.fromScale(1, 1)
	Backdrop.Modal = true
	Backdrop.Selectable = false
	Backdrop:SetAttribute("Quiet", true)
	Backdrop.Parent = Warning
	local Card = Instance.new("Frame")
	Card.Name = "Card"
	Card.Active = true
	Card.AnchorPoint = Vector2.new(0.5, 0.5)
	Card.Position = UDim2.fromScale(0.5, 0.5)
	Card.Size = UDim2.fromOffset(400, 0)
	Card.AutomaticSize = Enum.AutomaticSize.Y
	Card.BackgroundColor3 = color_3
	Card.BorderSizePixel = 0
	Card.Parent = Warning
	local uiStyle = Instance.new("UIPadding")
	uiStyle.PaddingLeft = UDim.new(0, 24)
	uiStyle.PaddingRight = UDim.new(0, 24)
	uiStyle.PaddingTop = UDim.new(0, 22)
	uiStyle.PaddingBottom = UDim.new(0, 22)
	uiStyle.Parent = Card
	local uiStyle_2 = Instance.new("UIListLayout")
	uiStyle_2.FillDirection = Enum.FillDirection.Vertical
	uiStyle_2.HorizontalAlignment = Enum.HorizontalAlignment.Center
	uiStyle_2.SortOrder = Enum.SortOrder.LayoutOrder
	uiStyle_2.Padding = UDim.new(0, 8)
	uiStyle_2.Parent = Card
	text = label_2(Card, "Heading", 24, font_2, color_4, 1)
	text_2 = label_2(Card, "From", 14, font_3, color_2, 2)
	text_3 = label_2(Card, "Reason", 20, font, color, 3)
	text_4 = label_2(Card, "Rule", 14, font_3, color_2, 4)
	local Gap = Instance.new("Frame")
	Gap.Name = "Gap"
	Gap.BackgroundTransparency = 1
	Gap.Size = UDim2.fromOffset(352, 4)
	Gap.LayoutOrder = 5
	Gap.Parent = Card
	OK = Instance.new("TextButton")
	OK.Name = "OK"
	OK.AutoButtonColor = false
	OK.BackgroundColor3 = color
	OK.BorderSizePixel = 0
	OK.Size = UDim2.fromOffset(150, 38)
	OK.FontFace = font_2
	OK.TextSize = 16
	OK.TextColor3 = color_3
	OK.LayoutOrder = 6
	OK.Parent = Card
	OK.Activated:Connect(close)
	words()
	Language.changed(function() --[[ Line: 233 ]]
		--[[
		Upvalues:
			[1] = Warning
			[2] = words
		--]]
		if Warning.Enabled then
			words()
		end
	end)
	Warning.Parent = localPlayer:WaitForChild("PlayerGui")
	task.spawn(function() --[[ Line: 240 ]]
		--[[
		Upvalues:
			[1] = ReplicatedStorage
			[2] = Moderation
			[3] = param
			[4] = text_3
			[5] = words
			[6] = amount
			[7] = Warning
			[8] = OK
			[9] = UserInputService
			[10] = GuiService
			[11] = flag
			[12] = RunService
			[13] = UIState
			[14] = Cursor
			[15] = drawButton
			[16] = ask
		--]]
		local Moderation_2 = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Moderation", 60)

		if Moderation_2 ~= nil and Moderation_2:IsA("RemoteEvent") then
			Moderation = Moderation_2
			Moderation_2.OnClientEvent:Connect(function(arguments, text_7, flag_3, flag_4) --[[ Line: 246 ]]
				--[[
				Upvalues:
					[1] = param
					[2] = text_3
					[3] = words
					[4] = amount
					[5] = Warning
					[6] = OK
					[7] = UserInputService
					[8] = GuiService
					[9] = flag
					[10] = RunService
					[11] = UIState
					[12] = Cursor
					[13] = drawButton
					[14] = ask
				--]]
				if arguments == "Warning" and type(text_7) == "string" then
					param = flag_3 == true
					text_3.Text = text_7
					words()
					amount = os.clock()
					Warning.Enabled = true
					local Enabled_5 = Warning.Enabled

					if Enabled_5 then
						local v_8 = os.clock() - amount >= 3
					end

					OK.Active = Enabled_5
					OK.BackgroundTransparency = Enabled_5 and 0 or 0.6
					OK.TextTransparency = Enabled_5 and 0 or 0.35

					if Enabled_5 and (UserInputService.GamepadEnabled and GuiService.SelectedObject == nil) then
						GuiService.SelectedObject = OK
					end

					if not flag then
						flag = true
						RunService:BindToRenderStep("ModerationMouse", Enum.RenderPriority.Camera.Value + 2, function(param_14: number) --[[ Line: 97 ]]
							--[[
							Upvalues:
								[1] = UserInputService
								[2] = UIState
								[3] = Cursor
							--]]
							UserInputService.MouseBehavior = Enum.MouseBehavior.Default
							UIState.ShowCursor = true
							Cursor.update(param_14)
						end)
					end

					task.delay(3.05, drawButton)
				elseif arguments == "Ask" and (type(text_7) == "string" and type(flag_3) == "string") then
					if type(flag_4) ~= "string" then
						flag_4 = nil
					end

					task.spawn(ask, text_7, flag_3, flag_4)
				end
			end)
		end
	end)

	if RunService:IsStudio() then
		local StudioModerationInput = Instance.new("BindableFunction")
		StudioModerationInput.Name = "StudioModerationInput"

		local function getStateTable(self: string?) --[[ Line: 258 ]]
			--[[
			Upvalues:
				[1] = Warning
				[2] = amount
				[3] = GuiService
				[4] = OK
				[5] = flag
				[6] = amount_2
				[7] = RunService
				[8] = text
				[9] = text_2
				[10] = text_3
				[11] = text_4
			--]]
			local Enabled_6

			if self == "OK" then
				Enabled_6 = Warning.Enabled

				if Enabled_6 then
					local v_9 = os.clock() - amount >= 3
				end

				if Enabled_6 then
					Warning.Enabled = false

					if GuiService.SelectedObject == OK then
						GuiService.SelectedObject = nil
					end

					if flag and (not Warning.Enabled and amount_2 == 0) then
						flag = false
						RunService:UnbindFromRenderStep("ModerationMouse")
						local flag_5 = true
					else
						local flag_6 = true
					end
				else
					local flag_7 = false
				end
			else
				Enabled_6 = nil
			end

			local state_table = {
				["From the developer"] = nil,
				["Breaking the rules again can lead to a ban."] = nil,
				["OK"] = nil,
				["words"] = nil,
				["Active"] = nil,
				["BackgroundTransparency"] = nil,
				["TextTransparency"] = nil,
				["GamepadEnabled"] = nil,
				["SelectedObject"] = nil,
				["Shown"] = Warning.Enabled,
				["Heading"] = text.Text,
				["From"] = text_2.Text,
				["Reason"] = text_3.Text,
				["Rule"] = text_4.Text,
				["Button"] = OK.Text
			}
			local Enabled_7 = Warning.Enabled

			if Enabled_7 then
				local v_10 = os.clock() - amount >= 3
			end

			state_table.CanOK = Enabled_7
			state_table.Asking = amount_2
			state_table.Pressed = Enabled_6
			return state_table
		end
		StudioModerationInput.OnInvoke = getStateTable

		StudioModerationInput.Parent = ReplicatedStorage
	end
end
v_1.start = start

return v_1
