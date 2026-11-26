-- [[ game.StarterPlayer.StarterPlayerScripts.Client.Codes ]]
-- Decompiled with x2125.xyz
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Lang = require(Shared.Lang)
local Language = require(script.Parent.Language)
local mark = Lang.mark
local t = Language.t
local v_1 = {}

local function label_2(param: userdata, param_2: number, param_3: userdata, textColor: userdata, param_4: number) --[[ Line: 50 ]]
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

local function fill(self: userdata, param_5: userdata, Regular) --[[ Line: 66 ]]
	--[[
	Upvalues:
		[1] = label_2
		[2] = Language
		[3] = mark
		[4] = t
		[5] = ReplicatedStorage
		[6] = RunService
	--]]
	local Hint = label_2(param_5, 14, Regular.Regular, Regular.Soft, 1)
	Hint.Name = "Hint"
	Language.bind(Hint, mark("Type a code and press REDEEM. Each code works once."))
	local Entry = Instance.new("Frame")
	Entry.Name = "Entry"
	Entry.BackgroundTransparency = 1
	Entry.Size = UDim2.fromOffset(300, 48)
	Entry.LayoutOrder = 2
	local CodeBox = Instance.new("TextBox")
	CodeBox.Name = "CodeBox"
	CodeBox.BackgroundTransparency = 1
	CodeBox.ClearTextOnFocus = false
	CodeBox.Text = ""
	CodeBox.TextSize = 24
	CodeBox.FontFace = Regular.Regular
	CodeBox.TextColor3 = Regular.Ink
	CodeBox.PlaceholderColor3 = Regular.Soft
	CodeBox.TextXAlignment = Enum.TextXAlignment.Left
	CodeBox.TextTruncate = Enum.TextTruncate.AtEnd
	CodeBox.Position = UDim2.fromOffset(0, 8)
	CodeBox.Size = UDim2.fromOffset(300, 34)

	local function placeholder() --[[ Line: 90 ]]
		--[[
		Upvalues:
			[1] = CodeBox
			[2] = t
		--]]
		CodeBox.PlaceholderText = t("ENTER CODE")
	end

	CodeBox.PlaceholderText = t("ENTER CODE")
	Language.changed(placeholder)
	CodeBox.Parent = Entry
	local capturedVar_u_2 = Regular.Line(Entry, 300, UDim2.fromOffset(0, 44))
	capturedVar_u_2.BackgroundColor3 = Regular.Soft
	CodeBox.Focused:Connect(function() --[[ Line: 98 ]]
		--[[
		Upvalues:
			[1] = capturedVar_u_2
			[2] = Regular
		--]]
		capturedVar_u_2.BackgroundColor3 = Regular.Ink
	end)
	CodeBox:GetPropertyChangedSignal("Text"):Connect(function() --[[ Line: 101 ]]
		--[[
		Upvalues:
			[1] = CodeBox
		--]]
		if #CodeBox.Text > 40 then
			local CodeBox_2 = CodeBox
			CodeBox_2.Text = string.sub(CodeBox.Text, 1, 40)
		end
	end)
	Entry.Parent = param_5
	local Status = label_2(param_5, 15, Regular.Regular, Regular.Soft, 4)
	Status.Name = "Status"
	local flag = false

	local function say(text: string, flag_2: boolean) --[[ Line: 112 ]]
		--[[
		Upvalues:
			[1] = Status
			[2] = Regular
			[3] = flag
		--]]
		Status.Text = text
		local Status_2 = Status
		local v_3

		if flag_2 then
			v_3 = Regular.Red
		else
			v_3 = Regular.Ink
		end

		Status_2.TextColor3 = v_3
		flag = flag_2
	end

	local flag_3 = false

	local function redeem() --[[ Line: 119 ]]
		--[[
		Upvalues:
			[1] = flag_3
			[2] = CodeBox
			[3] = t
			[4] = Status
			[5] = Regular
			[6] = flag
			[7] = ReplicatedStorage
		--]]
		if flag_3 then
			return
		elseif string.gsub(CodeBox.Text, "%s", "") == "" then
			Status.Text = t("Type a code first.")
			Status.TextColor3 = Regular.Red
			flag = true
			return
		else
			flag_3 = true
			Status.Text = t("Checking...")
			Status.TextColor3 = Regular.Ink
			flag = false
			Status.TextColor3 = Regular.Soft
			local Codes = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Codes")
			local v_4, v_5 = pcall(Codes.InvokeServer, Codes, "Redeem", CodeBox.Text)
			flag_3 = false

			if v_4 and type(v_5) == "table" then
				v_4 = v_5.Error

				if type(v_4) == "string" then
					Status.Text = t(v_5.Error)
					Status.TextColor3 = Regular.Red
					flag = true
				else
					local v_6 = {
						["Ink"] = nil
					}
					v_6.reward = type(v_5.Done) ~= "string" and "" or v_5.Done
					Status.Text = t("Redeemed: {reward}", v_6)
					Status.TextColor3 = Regular.Ink
					flag = false
					CodeBox.Text = ""
				end
			else
				Status.Text = t("No answer from the server. Try again.")
				Status.TextColor3 = Regular.Red
				flag = true
				return
			end
		end
	end

	CodeBox.FocusLost:Connect(function(enterPressed: boolean) --[[ Line: 144 ]]
		--[[
		Upvalues:
			[1] = capturedVar_u_2
			[2] = Regular
			[3] = redeem
		--]]
		capturedVar_u_2.BackgroundColor3 = Regular.Soft

		if enterPressed then
			task.spawn(redeem)
		end
	end)
	Regular.Item(param_5, mark("REDEEM"), 3, function() --[[ Line: 150 ]]
		--[[
		Upvalues:
			[1] = redeem
		--]]
		task.spawn(redeem)
	end)
	Regular.Item(param_5, mark("BACK"), 99, function() --[[ Line: 153 ]]
		--[[
		Upvalues:
			[1] = CodeBox
			[2] = Regular
		--]]
		CodeBox:ReleaseFocus()
		Regular.Back()
	end)
	self:GetPropertyChangedSignal("Visible"):Connect(function() --[[ Line: 159 ]]
		--[[
		Upvalues:
			[1] = self
			[2] = flag_3
			[3] = CodeBox
			[4] = Status
			[5] = Regular
			[6] = flag
		--]]
		if self.Visible and not flag_3 then
			CodeBox.Text = ""
			Status.Text = ""
			Status.TextColor3 = Regular.Ink
			flag = false
		elseif not self.Visible then
			CodeBox:ReleaseFocus()
		end
	end)

	if RunService:IsStudio() then
		local StudioCodesInput = Instance.new("BindableFunction")
		StudioCodesInput.Name = "StudioCodesInput"

		local function OnInvoke(self_2: string, text_2) --[[ Line: 171 ]]
			--[[
			Upvalues:
				[1] = CodeBox
				[2] = redeem
				[3] = self
				[4] = Status
				[5] = flag
			--]]
			if self_2 == "Redeem" and type(text_2) == "string" then
				CodeBox.Text = text_2
				redeem()
			end

			return {
				[""] = nil,
				["BackgroundTransparency"] = nil,
				["Text"] = nil,
				["TextSize"] = nil,
				["Shown"] = self.Visible,
				["Text"] = CodeBox.Text,
				["Status"] = Status.Text,
				["Error"] = flag
			}
		end
		StudioCodesInput.OnInvoke = OnInvoke

		StudioCodesInput.Parent = ReplicatedStorage
	end
end
v_1.fill = fill

return v_1
