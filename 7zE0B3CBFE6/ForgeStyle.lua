-- [[ game.StarterPlayer.StarterPlayerScripts.Client.ForgeStyle ]]
-- Decompiled with x2125.xyz
local state_table = {
	["PANEL"] = Color3.fromRGB(10, 9, 9),
	["TEXT"] = Color3.fromRGB(236, 230, 218),
	["DIM"] = Color3.fromRGB(150, 142, 132),
	["BUTTON"] = Color3.fromRGB(150, 24, 30),
	["OUTLINE"] = Color3.fromRGB(120, 112, 104),
	["WARNING"] = Color3.fromRGB(235, 90, 86),
	["BLEED"] = 300,
	["TITLE"] = Font.new("rbxasset://fonts/families/RomanAntique.json", Enum.FontWeight.Regular),
	["BODY"] = Font.new("rbxasset://fonts/families/RomanAntique.json", Enum.FontWeight.Regular),
	["LABEL"] = Font.new("rbxasset://fonts/families/RomanAntique.json", Enum.FontWeight.Bold),
	["NUMBERS"] = Font.new("rbxasset://fonts/families/Merriweather.json", Enum.FontWeight.Regular),
	["panel"] = function(param: userdata, param_2: string, value: number) --[[ Line: 38 ]]
		--[[
		Upvalues:
			[1] = state_table
		--]]
		local BLEED = state_table.BLEED
		local value_2 = value + BLEED
		local frame = Instance.new("Frame")
		frame.Name = param_2
		frame.AnchorPoint = Vector2.new(1, 0)
		frame.Position = UDim2.new(1, BLEED, 0, -BLEED)
		frame.Size = UDim2.new(0, value_2, 1, BLEED * 2)
		frame.BackgroundColor3 = state_table.PANEL
		frame.BackgroundTransparency = 1
		frame.BorderSizePixel = 0
		local v_1 = Instance.new("UIGradient")
		v_1.Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 1),
			NumberSequenceKeypoint.new(value * 0.25 / value_2, 0.12),
			NumberSequenceKeypoint.new(value / value_2, 0),
			NumberSequenceKeypoint.new(1, 0)
		})
		v_1.Parent = frame
		v_1 = Instance.new("CanvasGroup")
		v_1.BackgroundTransparency = 1
		v_1.Position = UDim2.fromOffset(0, BLEED)
		v_1.Size = UDim2.new(0, value, 1, -BLEED * 2)
		v_1.GroupTransparency = 1
		v_1.Parent = frame
		frame.Parent = param
		return frame, v_1
	end,
	["button"] = function(param_3: userdata, param_4: string, text: string, flag: string, position: userdata, size: userdata) --[[ Line: 72 ]]
		--[[
		Upvalues:
			[1] = state_table
		--]]
		local button = Instance.new("TextButton")
		button.Name = param_4
		button.AutoButtonColor = false
		button.Position = position
		button.Size = size
		button.BorderSizePixel = 0
		button.FontFace = state_table.LABEL
		button.TextSize = 17
		button.TextColor3 = state_table.TEXT
		button.Text = text

		if flag == "Outline" then
			button.BackgroundTransparency = 1
			local uiStyle = Instance.new("UIStroke")
			uiStyle.Color = state_table.OUTLINE
			uiStyle.Thickness = 1
			uiStyle.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			uiStyle.Parent = button
		else
			button.BackgroundColor3 = state_table.BUTTON
		end

		button.Parent = param_3
		return button
	end,
	["tickBox"] = function(param_5: userdata, param_6: string, text_2: string, position_2: userdata, flag_2: boolean, capCallback: (...any) -> ...any) --[[ Line: 99 ]]
		--[[
		Upvalues:
			[1] = state_table
		--]]
		local button_2 = Instance.new("TextButton")
		button_2.Name = param_6
		button_2.AutoButtonColor = false
		button_2.BackgroundTransparency = 1
		button_2.Position = position_2
		button_2.Size = UDim2.fromOffset(170, 22)
		button_2.Text = ""
		local Box = Instance.new("Frame")
		Box.Name = "Box"
		Box.BackgroundTransparency = 1
		Box.Position = UDim2.fromOffset(0, 3)
		Box.Size = UDim2.fromOffset(16, 16)
		Box.Parent = button_2
		local uiStyle_2 = Instance.new("UIStroke")
		uiStyle_2.Color = state_table.OUTLINE
		uiStyle_2.Thickness = 1
		uiStyle_2.Parent = Box
		local Tick = Instance.new("Frame")
		Tick.Name = "Tick"
		Tick.BackgroundColor3 = state_table.BUTTON
		Tick.BorderSizePixel = 0
		Tick.Position = UDim2.fromOffset(3, 3)
		Tick.Size = UDim2.fromOffset(10, 10)
		Tick.Parent = Box
		local label = Instance.new("TextLabel")
		label.BackgroundTransparency = 1
		label.Position = UDim2.fromOffset(26, 0)
		label.Size = UDim2.new(1, -26, 1, 0)
		label.FontFace = state_table.LABEL
		label.TextSize = 13
		label.TextXAlignment = Enum.TextXAlignment.Left
		label.Text = text_2
		label.Parent = button_2

		local function show() --[[ Line: 133 ]]
			--[[
			Upvalues:
				[1] = Tick
				[2] = flag_2
				[3] = label
				[4] = state_table
			--]]
			Tick.Visible = flag_2
			local label_2 = label
			local v_2

			if flag_2 then
				v_2 = state_table.TEXT
			else
				v_2 = state_table.DIM
			end

			label_2.TextColor3 = v_2
		end

		Tick.Visible = flag_2
		local v_3

		if flag_2 then
			v_3 = state_table.TEXT
		else
			v_3 = state_table.DIM
		end

		label.TextColor3 = v_3
		button_2.Activated:Connect(function() --[[ Line: 138 ]]
			--[[
			Upvalues:
				[1] = flag_2
				[2] = Tick
				[3] = label
				[4] = state_table
				[5] = capCallback
			--]]
			flag_2 = not flag_2
			Tick.Visible = flag_2
			local label_3 = label
			local v_4

			if flag_2 then
				v_4 = state_table.TEXT
			else
				v_4 = state_table.DIM
			end

			label_3.TextColor3 = v_4
			capCallback(flag_2)
		end)
		button_2.Parent = param_5
		return button_2
	end
}
return state_table
