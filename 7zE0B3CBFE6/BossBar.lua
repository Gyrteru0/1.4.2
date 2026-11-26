-- [[ game.StarterPlayer.StarterPlayerScripts.Client.BossBar ]]
-- Decompiled with x2125.xyz
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TextService = game:GetService("TextService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local ArenaLayout = require(Shared.ArenaLayout)
local Lang = require(Shared.Lang)
local Names = require(Shared.Names)
local Language = require(script.Parent.Language)
local ScreenScale = require(script.Parent.ScreenScale)
local Outposts = require(script.Parent.Outposts)
local Shop = require(script.Parent.Shop)
local UIState = require(script.Parent.UIState)
local font = Font.new("rbxasset://fonts/families/JosefinSans.json", Enum.FontWeight.Regular)
local capturedVar_u_1 = Font.fromEnum(Enum.Font.GothamMedium)
local color = Color3.fromRGB(240, 236, 226)
local color_2 = Color3.fromRGB(24, 22, 20)
local color_3 = Color3.fromRGB(176, 12, 20)
local localPlayer = Players.LocalPlayer
local t = Language.t
local v_2 = {}
local Bar = nil
local Name = nil
local Blood = nil
local Fill = nil
local Trail = nil
local flag = 1
local flag_2 = 1
local amount = 0
local flag_3 = nil
local DisplayName = nil
local Blood_2 = nil
local BloodMax = nil

local function commas(param: number) --[[ Line: 83 ]]
	local v_3 = tostring(param)

	repeat
		local v_4
		v_3, v_4 = v_3:gsub("^(%d+)(%d%d%d)", "%1,%2")
	until v_4 == 0

	return v_3
end

local function measure(text: string, param_2: userdata, size: number) --[[ Line: 96 ]]
	--[[
	Upvalues:
		[1] = TextService
	--]]
	local GetTextBoundsParams = Instance.new("GetTextBoundsParams")
	GetTextBoundsParams.Text = text
	GetTextBoundsParams.Font = param_2
	GetTextBoundsParams.Size = size
	GetTextBoundsParams.Width = 100000
	local GetTextBoundsAsync, X_5 = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams)

	if GetTextBoundsAsync then
		return X_5.X
	else
		return nil
	end
end

local amount_2 = 0

local function fitName(param_3: string, text_2: string) --[[ Line: 110 ]]
	--[[
	Upvalues:
		[1] = amount_2
		[2] = font
		[3] = TextService
		[4] = capturedVar_u_1
		[5] = Name
	--]]
	amount_2 = amount_2 + 1
	local amount_3 = amount_2
	task.spawn(function() --[[ Line: 113 ]]
		--[[
		Upvalues:
			[1] = param_3
			[2] = font
			[3] = TextService
			[4] = text_2
			[5] = capturedVar_u_1
			[6] = amount_3
			[7] = amount_2
			[8] = Name
		--]]
		local v_6 = param_3
		local font_2 = font
		local GetTextBoundsParams_2 = Instance.new("GetTextBoundsParams")
		GetTextBoundsParams_2.Text = v_6
		GetTextBoundsParams_2.Font = font_2
		GetTextBoundsParams_2.Size = 13
		GetTextBoundsParams_2.Width = 100000
		v_6 = TextService
		local v_7, X_2 = pcall(TextService.GetTextBoundsAsync, v_6, GetTextBoundsParams_2)

		if v_7 then
			v_7 = X_2.X
		else
			v_7 = nil
		end

		local GetTextBoundsParams_3 = Instance.new("GetTextBoundsParams")
		GetTextBoundsParams_3.Text = text_2
		GetTextBoundsParams_3.Font = capturedVar_u_1
		GetTextBoundsParams_3.Size = 11
		GetTextBoundsParams_3.Width = 100000
		local X
		v_6, X = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams_3)

		if v_6 then
			v_6 = X.X
		else
			v_6 = nil
		end

		if amount_3 == amount_2 and (v_7 ~= nil and v_6 ~= nil) then
			X = 380 - v_6 - 12
			Name.Size = UDim2.new(0, X, 0, 15)
			v_6 = Name

			if X < v_7 then
				X_2 = 13 * X / v_7
				X = math.floor(X_2)
				X_2 = math.max(9, X)
			else
				X_2 = 13
			end

			v_6.TextSize = X_2
		end
	end)
end

local function build() --[[ Line: 125 ]]
	--[[
	Upvalues:
		[1] = ScreenScale
		[2] = Bar
		[3] = Name
		[4] = font
		[5] = color
		[6] = color_2
		[7] = Blood
		[8] = Trail
		[9] = Fill
		[10] = color_3
		[11] = localPlayer
	--]]
	local BossBar = Instance.new("ScreenGui")
	BossBar.Name = "BossBar"
	BossBar.ResetOnSpawn = false
	BossBar.IgnoreGuiInset = true
	BossBar.DisplayOrder = 3
	ScreenScale.apply(BossBar)
	Bar = Instance.new("Frame")
	Bar.Name = "Bar"
	Bar.BackgroundTransparency = 1
	Bar.AnchorPoint = Vector2.new(0.5, 1)
	Bar.Position = UDim2.new(0.5, 0, 1, -112)
	Bar.Size = UDim2.fromOffset(380, 23)
	Bar.Visible = false
	Bar.Parent = BossBar
	Name = Instance.new("TextLabel")
	Name.Name = "Name"
	Name.BackgroundTransparency = 1
	Name.Size = UDim2.new(0.7, 0, 0, 15)
	Name.FontFace = font
	Name.TextSize = 13
	Name.TextColor3 = color
	Name.TextStrokeColor3 = color_2
	Name.TextStrokeTransparency = 0.4
	Name.TextXAlignment = Enum.TextXAlignment.Left
	Name.Parent = Bar
	Blood = Instance.new("TextLabel")
	Blood.Name = "Blood"
	Blood.BackgroundTransparency = 1
	Blood.AnchorPoint = Vector2.new(1, 0)
	Blood.Position = UDim2.new(1, 0, 0, 1)
	Blood.Size = UDim2.new(0.3, 0, 0, 14)
	Blood.Font = Enum.Font.GothamMedium
	Blood.TextSize = 11
	Blood.TextColor3 = color
	Blood.TextTransparency = 0.15
	Blood.TextStrokeColor3 = color_2
	Blood.TextStrokeTransparency = 0.5
	Blood.TextXAlignment = Enum.TextXAlignment.Right
	Blood.Parent = Bar
	local Back = Instance.new("Frame")
	Back.Name = "Back"
	Back.AnchorPoint = Vector2.new(0, 1)
	Back.Position = UDim2.fromScale(0, 1)
	Back.Size = UDim2.new(1, 0, 0, 6)
	Back.BackgroundColor3 = color_2
	Back.BackgroundTransparency = 0.35
	Back.BorderSizePixel = 0
	Back.ClipsDescendants = true
	Back.Parent = Bar
	local uiStyle = Instance.new("UIStroke")
	uiStyle.Color = color_2
	uiStyle.Thickness = 1
	uiStyle.Transparency = 0.2
	uiStyle.Parent = Back
	Trail = Instance.new("Frame")
	Trail.Name = "Trail"
	Trail.BackgroundColor3 = color
	Trail.BackgroundTransparency = 0.25
	Trail.BorderSizePixel = 0
	Trail.Size = UDim2.fromScale(1, 1)
	Trail.Parent = Back
	Fill = Instance.new("Frame")
	Fill.Name = "Fill"
	Fill.BackgroundColor3 = color_3
	Fill.BorderSizePixel = 0
	Fill.Size = UDim2.fromScale(1, 1)
	Fill.Parent = Back
	BossBar.Parent = localPlayer:WaitForChild("PlayerGui")
end

local function standing(Parent: userdata) --[[ Line: 197 ]]
	if Parent.Parent ~= workspace or (not Parent:IsA("Model") or (Parent:GetAttribute("Boss") ~= true or Parent:GetAttribute("Fading") == true)) then
		return false
	end

	local humanoid = Parent:FindFirstChildOfClass("Humanoid")
	local flag_4

	if humanoid == nil then
		flag_4 = false
	else
		flag_4 = humanoid.Health > 0
	end

	return flag_4
end

local flag_5 = nil
local amount_4 = (-1 / 0)

local function bossModel() --[[ Line: 212 ]]
	--[[
	Upvalues:
		[1] = flag_5
		[2] = standing
		[3] = amount_4
	--]]
	if flag_5 and standing(flag_5) then
		return flag_5
	end

	if flag_5 then
		flag_5 = nil
		amount_4 = (-1 / 0)
	end

	if os.clock() - amount_4 < 1 then
		return nil
	end

	amount_4 = os.clock()

	for index, entry in workspace:GetChildren() do
		if not standing(entry) then
			continue
		end

		return entry
	end

	return nil
end

local function playing() --[[ Line: 233 ]]
	--[[
	Upvalues:
		[1] = UIState
		[2] = Shop
		[3] = localPlayer
	--]]
	if UIState.Playing and not (UIState.MenuOpen or (UIState.Forging or (UIState.InDojo or UIState.Reading))) then
		if UIState.ImpactFrame or (UIState.DevMenu or (UIState.EditingButtons or Shop.isOpen())) then
			return false
		else
			return localPlayer:GetAttribute("Duel") == nil
		end
	else
		return false
	end
end

local function update(value: number) --[[ Line: 243 ]]
	--[[
	Upvalues:
		[1] = playing
		[2] = bossModel
		[3] = UIState
		[4] = localPlayer
		[5] = ArenaLayout
		[6] = Outposts
		[7] = Bar
		[8] = flag_3
		[9] = flag
		[10] = flag_2
		[11] = amount
		[12] = Fill
		[13] = Trail
		[14] = t
		[15] = Names
		[16] = DisplayName
		[17] = Name
		[18] = Language
		[19] = Lang
		[20] = commas
		[21] = amount_2
		[22] = font
		[23] = TextService
		[24] = capturedVar_u_1
		[25] = Blood_2
		[26] = BloodMax
		[27] = Blood
	--]]
	local Name_2

	if playing() then
		Name_2 = bossModel()
	else
		Name_2 = nil
	end

	local character = UIState.Spectating or localPlayer.Character
	local v_8

	if character then
		v_8 = character:FindFirstChild("HumanoidRootPart")
	else
		v_8 = character
	end

	local v_9

	if Name_2 then
		v_9 = Name_2:FindFirstChild("HumanoidRootPart")
	else
		v_9 = Name_2
	end

	local flag_6 = v_8 and v_8:IsA("BasePart")

	if flag_6 then
		flag_6 = ArenaLayout.ringOf(v_8.Position)
	end

	local flag_7 = v_8 and (v_8:IsA("BasePart") and (v_9 and v_9:IsA("BasePart")))

	if flag_7 then
		if flag_6 == "Boss" or flag_6 ~= "Forest" and (v_8.Position - v_9.Position).Magnitude <= 70 then
			flag_7 = true
		elseif localPlayer:GetAttribute("GhostSealed") == true then
			flag_7 = Name_2:GetAttribute("TempleGhost") == true
		else
			flag_7 = false
		end
	end

	if flag_7 and (Name_2:GetAttribute("TempleGhost") == true and localPlayer:GetAttribute("GhostSealed") ~= true) then
		flag_7 = false
	end

	local flag_8

	if Name_2 == nil or not flag_7 then
		if playing() and character then
			Name_2 = Outposts.holderBody(character)
		else
			Name_2 = nil
		end

		flag_8 = Name_2 ~= nil

		if Name_2 == nil then
			Bar.Visible = false
			flag_3 = nil
			return
		end
	else
		flag_8 = false
	end

	local BloodMax_2 = Name_2:GetAttribute("BloodMax")
	local v_10 = Name_2:GetAttribute("Blood")
	local BloodMax_3 = (type(BloodMax_2) ~= "number" or BloodMax_2 <= 0) and 100 or BloodMax_2

	if type(v_10) ~= "number" then
		v_10 = BloodMax_3
	end

	local v_11 = v_10 / BloodMax_3
	local flag_9 = math.clamp(v_11, 0, 1)

	if flag_3 ~= Name_2 then
		flag_3 = Name_2
		flag = flag_9
		flag_2 = flag_9
	end

	if flag_9 < flag_2 then
		amount = os.clock()
	end

	flag_2 = flag_9

	if flag < flag_9 then
		flag = flag_9
	elseif os.clock() - amount >= 0.6 then
		local v_12 = flag - value * 0.35
		flag = math.max(flag_9, v_12)
	end

	Fill.Size = UDim2.fromScale(flag_9, 1)
	Trail.Size = UDim2.fromScale(flag, 1)
	local humanoid_2

	if flag_8 then
		humanoid_2 = Name_2:FindFirstChildOfClass("Humanoid")
	else
		humanoid_2 = nil
	end

	local DisplayName_2

	if humanoid_2 and humanoid_2.DisplayName ~= "" then
		DisplayName_2 = humanoid_2.DisplayName
	else
		DisplayName_2 = t(Names.shown(Name_2) or Name_2.Name)
	end

	if DisplayName_2 ~= DisplayName then
		DisplayName = DisplayName_2
		Name.Text = Language.spaced(Lang.upper(DisplayName_2))
		local v_13 = commas((math.floor(BloodMax_3)))
		local text_3 = Name.Text
		local capturedVar_u_14 = t("{count} / {goal}", {
			["TextXAlignment"] = nil,
			["Left"] = nil,
			["count"] = v_13,
			["goal"] = v_13
		})
		amount_2 = amount_2 + 1
		local amount_5 = amount_2
		task.spawn(function() --[[ Line: 113 ]]
			--[[
			Upvalues:
				[1] = text_3
				[2] = font
				[3] = TextService
				[4] = capturedVar_u_14
				[5] = capturedVar_u_1
				[6] = amount_5
				[7] = amount_2
				[8] = Name
			--]]
			local v_15 = text_3
			local font_3 = font
			local GetTextBoundsParams_4 = Instance.new("GetTextBoundsParams")
			GetTextBoundsParams_4.Text = v_15
			GetTextBoundsParams_4.Font = font_3
			GetTextBoundsParams_4.Size = 13
			GetTextBoundsParams_4.Width = 100000
			v_15 = TextService
			local v_16, X_4 = pcall(TextService.GetTextBoundsAsync, v_15, GetTextBoundsParams_4)

			if v_16 then
				v_16 = X_4.X
			else
				v_16 = nil
			end

			local GetTextBoundsParams_5 = Instance.new("GetTextBoundsParams")
			GetTextBoundsParams_5.Text = capturedVar_u_14
			GetTextBoundsParams_5.Font = capturedVar_u_1
			GetTextBoundsParams_5.Size = 11
			GetTextBoundsParams_5.Width = 100000
			local X_3
			v_15, X_3 = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams_5)

			if v_15 then
				v_15 = X_3.X
			else
				v_15 = nil
			end

			if amount_5 == amount_2 and (v_16 ~= nil and v_15 ~= nil) then
				X_3 = 380 - v_15 - 12
				Name.Size = UDim2.new(0, X_3, 0, 15)
				v_15 = Name

				if X_3 < v_16 then
					X_4 = 13 * X_3 / v_16
					X_3 = math.floor(X_4)
					X_4 = math.max(9, X_3)
				else
					X_4 = 13
				end

				v_15.TextSize = X_4
			end
		end)
	end

	if v_10 ~= Blood_2 or BloodMax_3 ~= BloodMax then
		Blood_2 = v_10
		BloodMax = BloodMax_3
		Blood.Text = t("{count} / {goal}", {
			["TextXAlignment"] = nil,
			["Left"] = nil,
			["count"] = commas((math.ceil(v_10))),
			["goal"] = commas((math.floor(BloodMax_3)))
		})
	end

	Bar.Visible = true
end

local function start() --[[ Line: 305 ]]
	--[[
	Upvalues:
		[1] = build
		[2] = amount_4
		[3] = Language
		[4] = Blood_2
		[5] = RunService
		[6] = update
	--]]
	build()
	workspace.ChildAdded:Connect(function() --[[ Line: 308 ]]
		--[[
		Upvalues:
			[1] = amount_4
		--]]
		amount_4 = (-1 / 0)
	end)
	Language.changed(function() --[[ Line: 311 ]]
		--[[
		Upvalues:
			[1] = Blood_2
		--]]
		Blood_2 = nil
	end)
	RunService.RenderStepped:Connect(update)
end
v_2.start = start

return v_2
