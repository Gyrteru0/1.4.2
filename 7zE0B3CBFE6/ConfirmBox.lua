-- [[ game.StarterPlayer.StarterPlayerScripts.Client.ConfirmBox ]]
-- Decompiled with x2125.xyz
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Language = require(script.Parent.Language)
local ScreenScale = require(script.Parent.ScreenScale)
local t = Language.t
local color = Color3.fromRGB(26, 24, 22)
local color_2 = Color3.fromRGB(96, 92, 86)
local color_3 = Color3.fromRGB(245, 242, 235)
local font = Font.new("rbxasset://fonts/families/JosefinSans.json", Enum.FontWeight.Light)
local font_2 = Font.new("rbxasset://fonts/families/JosefinSans.json", Enum.FontWeight.SemiBold)
local font_3 = Font.new("rbxasset://fonts/families/JosefinSans.json", Enum.FontWeight.Regular)
local localPlayer = Players.LocalPlayer
local v_1 = {}
local ConfirmBox = nil
local Card = nil
local Question = nil
local Detail = nil
local Measure = nil
local button = nil
local button_2 = nil
local bindableEvent = nil

local function text_2(param: userdata, text: string, param_2: number, param_3: userdata, textColor: userdata, param_4: number, param_5: number) --[[ Line: 56 ]]
	local label = Instance.new("TextLabel")
	label.BackgroundTransparency = 1
	label.Position = UDim2.fromOffset(24, param_4)
	label.Size = UDim2.fromOffset(332, param_5)
	label.FontFace = param_3
	label.TextSize = param_2
	label.TextColor3 = textColor
	label.TextWrapped = true
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.TextYAlignment = Enum.TextYAlignment.Top
	label.Text = text
	label.Parent = param
	return label
end

local function button_4(param_6: userdata, param_7: string, text_3: string, flag: boolean, param_8: number) --[[ Line: 72 ]]
	--[[
	Upvalues:
		[1] = color
		[2] = color_3
		[3] = font_2
		[4] = TweenService
	--]]
	local button_3 = Instance.new("TextButton")
	button_3.Name = param_7
	button_3.AutoButtonColor = false
	local color_4

	if flag then
		color_4 = color
	else
		color_4 = color_3
	end

	button_3.BackgroundColor3 = color_4
	button_3.BackgroundTransparency = 0
	button_3.BorderSizePixel = 0
	button_3.Position = UDim2.fromOffset(param_8, 110)
	button_3.Size = UDim2.fromOffset(150, 38)
	button_3.FontFace = font_2
	button_3.TextSize = 16
	local color_5

	if flag then
		color_5 = color_3
	else
		color_5 = color
	end

	button_3.TextColor3 = color_5
	button_3.Text = text_3
	local uiStyle = Instance.new("UIStroke")
	uiStyle.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	uiStyle.Color = color
	uiStyle.Thickness = 1
	uiStyle.Parent = button_3
	button_3.MouseEnter:Connect(function() --[[ Line: 90 ]]
		--[[
		Upvalues:
			[1] = TweenService
			[2] = button_3
		--]]
		TweenService:Create(button_3, TweenInfo.new(0.12), {
			["BackgroundTransparency"] = 0.12
		}):Play()
	end)
	button_3.MouseLeave:Connect(function() --[[ Line: 93 ]]
		--[[
		Upvalues:
			[1] = TweenService
			[2] = button_3
		--]]
		TweenService:Create(button_3, TweenInfo.new(0.12), {
			["BackgroundTransparency"] = 0
		}):Play()
	end)
	button_3.Parent = param_6
	return button_3
end

local function answer(param_9: boolean) --[[ Line: 100 ]]
	--[[
	Upvalues:
		[1] = bindableEvent
		[2] = ConfirmBox
	--]]
	if bindableEvent ~= nil then
		bindableEvent = nil
		ConfirmBox.Enabled = false
		v_6:Fire(param_9)
	end
end

local function fit() --[[ Line: 114 ]]
	--[[
	Upvalues:
		[1] = button
		[2] = button_2
		[3] = Measure
		[4] = Detail
		[5] = Card
	--]]
	if button ~= nil and button_2 ~= nil then
		local Y = Measure.TextBounds.Y

		if Y > 0 and Detail.Text ~= "" then
			local value = Detail.TextBounds.Y / Y + 0.5
			local v_2 = math.floor(value)
		else
			local amount = 0
		end

		local value = Y - 2
		local value_2 = math.max(0, value) * 17
		Card.Size = UDim2.fromOffset(380, value_2 + 168)
		button.Position = UDim2.fromOffset(24, value_2 + 110)
		button_2.Position = UDim2.fromOffset(206, value_2 + 110)
	end
end

local function ask(self: string, param_10: string?, param_11: boolean?) --[[ Line: 128 ]]
	--[[
	Upvalues:
		[1] = bindableEvent
		[2] = ConfirmBox
		[3] = Question
		[4] = Detail
		[5] = button
		[6] = Language
		[7] = t
		[8] = button_2
		[9] = fit
	--]]
	local v_3 = bindableEvent

	if v_3 ~= nil then
		bindableEvent = nil
		ConfirmBox.Enabled = false
		v_3:Fire(false)
	end

	v_3 = Instance.new("BindableEvent")
	bindableEvent = v_3
	Question.Text = self
	Detail.RichText = param_11 == true
	Detail.Text = param_10 or ""
	button.Text = Language.spaced(t("YES"))
	button_2.Text = Language.spaced(t("NO"))
	ConfirmBox.Enabled = true
	fit()
	local v_4 = v_3.Event:Wait()
	v_3:Destroy()
	return v_4 == true
end
v_1.ask = ask

local function isUp() --[[ Line: 144 ]]
	--[[
	Upvalues:
		[1] = bindableEvent
	--]]
	return bindableEvent ~= nil
end
v_1.isUp = isUp

local function no() --[[ Line: 150 ]]
	--[[
	Upvalues:
		[1] = bindableEvent
		[2] = ConfirmBox
	--]]
	if bindableEvent ~= nil then
		bindableEvent = nil
		ConfirmBox.Enabled = false
		v_7:Fire(false)
	end
end
v_1.no = no

local function start() --[[ Line: 154 ]]
	--[[
	Upvalues:
		[1] = ConfirmBox
		[2] = ScreenScale
		[3] = bindableEvent
		[4] = Card
		[5] = color_3
		[6] = Question
		[7] = text_2
		[8] = font
		[9] = color
		[10] = Detail
		[11] = font_3
		[12] = color_2
		[13] = Measure
		[14] = fit
		[15] = button
		[16] = button_4
		[17] = button_2
		[18] = localPlayer
		[19] = RunService
		[20] = ReplicatedStorage
	--]]
	ConfirmBox = Instance.new("ScreenGui")
	ConfirmBox.Name = "ConfirmBox"
	ConfirmBox.ResetOnSpawn = false
	ConfirmBox.IgnoreGuiInset = true
	ConfirmBox.DisplayOrder = 70
	ConfirmBox.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	ConfirmBox.Enabled = false
	ScreenScale.apply(ConfirmBox)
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
	Backdrop.Activated:Connect(function() --[[ Line: 176 ]]
		--[[
		Upvalues:
			[1] = bindableEvent
			[2] = ConfirmBox
		--]]
		if bindableEvent ~= nil then
			bindableEvent = nil
			ConfirmBox.Enabled = false
			v_8:Fire(false)
		end
	end)
	Backdrop.Parent = ConfirmBox
	Card = Instance.new("Frame")
	Card.Name = "Card"
	Card.Active = true
	Card.AnchorPoint = Vector2.new(0.5, 0.5)
	Card.Position = UDim2.fromScale(0.5, 0.5)
	Card.Size = UDim2.fromOffset(380, 168)
	Card.BackgroundColor3 = color_3
	Card.BorderSizePixel = 0
	Card.Parent = ConfirmBox
	Question = text_2(Card, "", 24, font, color, 20, 58)
	Question.Name = "Question"
	Detail = text_2(Card, "", 14, font_3, color_2, 76, 170)
	Detail.Name = "Detail"
	Measure = text_2(Card, "Ag", 14, font_3, color_2, 76, 34)
	Measure.Name = "Measure"
	Measure.TextWrapped = false
	Measure.TextTransparency = 1
	Detail:GetPropertyChangedSignal("TextBounds"):Connect(fit)
	Measure:GetPropertyChangedSignal("TextBounds"):Connect(fit)
	button = button_4(Card, "Yes", "", true, 24)
	button.Activated:Connect(function() --[[ Line: 201 ]]
		--[[
		Upvalues:
			[1] = bindableEvent
			[2] = ConfirmBox
		--]]
		if bindableEvent ~= nil then
			bindableEvent = nil
			ConfirmBox.Enabled = false
			v_9:Fire(true)
		end
	end)
	button_2 = button_4(Card, "No", "", false, 206)
	button_2.Activated:Connect(function() --[[ Line: 205 ]]
		--[[
		Upvalues:
			[1] = bindableEvent
			[2] = ConfirmBox
		--]]
		if bindableEvent ~= nil then
			bindableEvent = nil
			ConfirmBox.Enabled = false
			v_10:Fire(false)
		end
	end)
	ConfirmBox.Parent = localPlayer:WaitForChild("PlayerGui")

	if RunService:IsStudio() then
		local StudioConfirmInput = Instance.new("BindableFunction")
		StudioConfirmInput.Name = "StudioConfirmInput"

		local function OnInvoke(self_2: string?) --[[ Line: 213 ]]
			--[[
			Upvalues:
				[1] = bindableEvent
				[2] = ConfirmBox
				[3] = Question
				[4] = Detail
			--]]
			local v_5

			if self_2 == "Yes" then
				if bindableEvent ~= nil then
					bindableEvent = nil
					ConfirmBox.Enabled = false
					v_5:Fire(true)
				end
			elseif self_2 == "No" then
				if bindableEvent ~= nil then
					bindableEvent = nil
					ConfirmBox.Enabled = false
					v_5:Fire(false)
				end
			end

			return {
				["BackgroundTransparency"] = nil,
				["UDim2"] = nil,
				["fromOffset"] = nil,
				["Shown"] = bindableEvent ~= nil,
				["Question"] = Question.Text,
				["Detail"] = Detail.Text
			}
		end
		StudioConfirmInput.OnInvoke = OnInvoke

		StudioConfirmInput.Parent = ReplicatedStorage
	end
end
v_1.start = start

return v_1
