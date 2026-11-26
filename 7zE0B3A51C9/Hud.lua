-- [[ game.StarterPlayer.StarterPlayerScripts.Client.Hud ]]
-- Decompiled with x2125.xyz
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local ArenaLayout = require(Shared.ArenaLayout)
local Body = require(Shared.Body)
local DojoLayout = require(Shared.DojoLayout)
local Fighting = require(Shared.Fighting)
local Forging = require(Shared.Forging)
local Names = require(Shared.Names)
local Economy = require(Shared.Economy)
local SwordConfig = require(Shared.SwordConfig)
local Weapons = require(Shared.Weapons)
local HipSwap = require(Shared.HipSwap)
local Lang = require(Shared.Lang)
local SavedSettings = require(Shared.SavedSettings)
local BladeBlood = require(script.Parent.BladeBlood)
local CameraLock = require(script.Parent.CameraLock)
local Dash = require(script.Parent.Dash)
local InputMode = require(script.Parent.InputMode)
local Keybinds = require(script.Parent.Keybinds)
local Language = require(script.Parent.Language)
local NameStyle = require(script.Parent.NameStyle)
local SwordController = require(script.Parent.SwordController)
local ScreenColour = require(script.Parent.ScreenColour)
local ScreenScale = require(script.Parent.ScreenScale)
local UIState = require(script.Parent.UIState)
local NewDots = require(script.Parent.NewDots)
local Ping = require(script.Parent.Ping)
local font = Enum.Font.GothamMedium
local color = Color3.fromRGB(24, 22, 20)
local color_2 = Color3.fromRGB(240, 236, 226)
local color_3 = Color3.fromRGB(232, 186, 110)
local color_4 = Color3.fromRGB(226, 190, 112)
local localPlayer = Players.LocalPlayer
local noticeTable = {}
local mark = Lang.mark
local t = Language.t
local config = {
	["UDim2"] = nil,
	["fromOffset"] = nil,
	["Size"] = nil,
	["BackgroundColor3"] = nil,
	["BackgroundTransparency"] = nil,
	["Low"] = { mark("low cut"), mark("swipe up-right"), mark("low draw") },
	["Side"] = { mark("cut across"), mark("swipe right"), mark("draw across") },
	["Diagonal"] = { mark("diagonal cut"), mark("swipe down-right"), mark("diagonal draw") },
	["High"] = { mark("downward cut"), mark("swipe down"), mark("downward draw") },
	["Front"] = { mark("calm draw"), "" }
}
local state_table = {
	["UDim2"] = nil,
	["fromOffset"] = nil,
	["Size"] = nil,
	["Low"] = mark("swipe up-left"),
	["Side"] = mark("swipe left"),
	["Diagonal"] = mark("swipe down-left")
}

local function nameOf(Given: userdata) --[[ Line: 215 ]]
	--[[
	Upvalues:
		[1] = CameraLock
		[2] = t
		[3] = Names
		[4] = Players
		[5] = NameStyle
	--]]
	if CameraLock.onStand() and Given == CameraLock.getTarget() then
		return t("fire stand")
	elseif CameraLock.onDummy() and Given == CameraLock.getTarget() then
		return t("TRAINING DUMMY")
	elseif CameraLock.onPole() and Given == CameraLock.getTarget() then
		return t("MAKIWARA")
	else
		local flag = Names.shown(Given)

		if flag then
			return t(flag)
		else
			flag = Names.full(Given:GetAttribute("Family"), Given:GetAttribute("Given"))

			if flag == "" then
				local flag_2 = Players:GetPlayerFromCharacter(Given)

				if flag_2 then
					return NameStyle.of(flag_2)
				else
					return Given.Name
				end
			else
				return flag
			end
		end
	end
end

local function drawHint(flag_3: string, flag_4: boolean) --[[ Line: 239 ]]
	--[[
	Upvalues:
		[1] = HipSwap
		[2] = Players
		[3] = InputMode
		[4] = t
		[5] = config
		[6] = Body
		[7] = state_table
		[8] = Keybinds
	--]]
	local flag_5 = HipSwap.mirrored(Players.LocalPlayer.Character)

	if InputMode.isTouch() then
		if flag_5 then
			return t("flick left or down to draw")
		else
			return t("flick right or down to draw")
		end
	else
		local entry = config[flag_3]
		local flag_6 = Body.isIai(Players.LocalPlayer.Character)

		if entry == nil or flag_6 and flag_3 == "Front" then
			return ""
		elseif entry[2] == "" then
			return t(entry[1])
		else
			if flag_5 and state_table[flag_3] then
				local v_1 = state_table[flag_3]
			else
				local v_2 = entry[2]
			end

			local v_3

			if entry[3] and not Body.drawCuts(Players.LocalPlayer.Character) then
				v_3 = entry[3]
			else
				v_3 = entry[1]
			end

			if flag_4 then
				return t(flag_5)
			elseif flag_6 then
				return t("{cut}  ·  hold {draw}, {swipe}  ·  {calm} to show blade", {
					["GetAttribute"] = nil,
					["Given"] = nil,
					[""] = nil,
					["GetPlayerFromCharacter"] = nil,
					["cut"] = t(v_3),
					["draw"] = Keybinds.label("Draw"),
					["swipe"] = t(flag_5),
					["calm"] = Keybinds.label("CalmDraw")
				})
			else
				return t("{cut}  ·  hold {draw}, {swipe}  ·  {calm} calm draw", {
					["GetAttribute"] = nil,
					["Given"] = nil,
					[""] = nil,
					["GetPlayerFromCharacter"] = nil,
					["cut"] = t(v_3),
					["draw"] = Keybinds.label("Draw"),
					["swipe"] = t(flag_5),
					["calm"] = Keybinds.label("CalmDraw")
				})
			end
		end
	end
end

local collection = {}
local gui = nil
local gui_2 = nil
local AimDot = nil
local AimDotOutline = nil
local color_5 = Color3.new(0, 0, 0)
local flag_7 = nil
local flag_8 = nil
local flag_9 = nil
local flag_10 = nil
local Enabled = nil
local gui_3 = nil
local frame = nil
local Ryo = nil
local Boost = nil
local Wax = nil
local color_6 = Color3.fromRGB(255, 170, 90)
local collectionTable = {}
local entryTable = {}
local UpgradeReady = nil
local gui_4 = nil
local gui_5 = nil
local Dash_2 = nil
local collectionState = {}
local capturedVar_u_4 = nil
local Track = nil

local function corner(param: userdata, param_2: number) --[[ Line: 297 ]]
	local uiStyle = Instance.new("UICorner")
	uiStyle.CornerRadius = UDim.new(0, param_2)
	uiStyle.Parent = param
end

local function buildPoiseBar(param_3: userdata, param_4: number, param_5: number, param_6: number, position: userdata) --[[ Line: 304 ]]
	--[[
	Upvalues:
		[1] = color
		[2] = color_3
	--]]
	local frame_2 = Instance.new("Frame")
	frame_2.AnchorPoint = Vector2.new(0.5, param_6)
	frame_2.Position = position
	frame_2.Size = UDim2.fromOffset(param_4, param_5)
	frame_2.BackgroundColor3 = color
	frame_2.BackgroundTransparency = 1
	frame_2.BorderSizePixel = 0
	frame_2.Parent = param_3
	local frame_3 = Instance.new("Frame")
	frame_3.AnchorPoint = Vector2.new(0.5, 0.5)
	frame_3.Position = UDim2.fromScale(0.5, 0.5)
	frame_3.Size = UDim2.fromScale(0, 1)
	frame_3.BackgroundColor3 = color_3
	frame_3.BackgroundTransparency = 1
	frame_3.BorderSizePixel = 0
	frame_3.Parent = frame_2
	return {
		["LocalPlayer"] = nil,
		["Character"] = nil,
		["isTouch"] = 0,
		["Track"] = frame_2,
		["Fill"] = frame_3
	}
end

local function updatePoiseBar(Shown, flag_11: userdata?, value: number) --[[ Line: 326 ]]
	--[[
	Upvalues:
		[1] = SwordConfig
		[2] = color_3
	--]]
	if flag_11 then
		local v_12 = flag_11:GetAttribute("Poise")
	else
		local v_12 = flag_11
	end

	if type(v_12) == "number" then
		local v_11 = v_12 / SwordConfig.Poise.Max
		local v_12 = 1 - math.clamp(v_11, 0, 1)
	else
		local v_12 = 0
	end

	if flag_11 then
		local v_11 = flag_11:GetAttribute("PoiseBrokenUntil")
	else
		local v_11 = flag_11
	end

	local Fill

	if type(v_11) == "number" then
		Fill = workspace:GetServerTimeNow() < v_11
	else
		Fill = false
	end

	local value_2 = (Fill and 1 or v_12) - Shown.Shown
	local v_12 = -value * 12
	Shown.Shown = Shown.Shown + value_2 * (1 - math.exp(v_12))
	Shown.Fill.Size = UDim2.fromScale(Shown.Shown, 1)

	if Fill then
		Fill = Shown.Fill
		value_2 = os.clock() * 10

		if math.floor(value_2) % 2 == 0 then
			local color_7 = Color3.new(1, 1, 1)
		else
			local color_8 = SwordConfig.Blood.Color
		end

		Fill.BackgroundColor3 = value_2
	else
		local Fill_2 = Shown.Fill
		v_12 = (Shown.Shown - 0.6) / 0.4
		Fill_2.BackgroundColor3 = color_3:Lerp(SwordConfig.Blood.Color, (math.clamp(v_12, 0, 1)))
	end

	if flag_11 == nil then
		local flag_12 = false
	else
		local v_13 = Shown.Shown > 0.01
	end

	Shown.Track.BackgroundTransparency = value_2 and 0.55 or 1
	Shown.Fill.BackgroundTransparency = value_2 and 0 or 1
end

local function buildPips(value_3: number) --[[ Line: 347 ]]
	--[[
	Upvalues:
		[1] = collectionState
		[2] = Dash_2
		[3] = color
		[4] = color_2
	--]]
	for index, collection_2 in collectionState do
		collection_2.Track:Destroy()
	end

	table.clear(collectionState)
	Dash_2.Size = UDim2.fromOffset(value_3 * 40, 5)

	for index_2 = 1, value_3 do
		local frame_4 = Instance.new("Frame")
		frame_4.Size = UDim2.fromOffset(34, 5)
		frame_4.BackgroundColor3 = color
		frame_4.BackgroundTransparency = 0.6
		frame_4.BorderSizePixel = 0
		frame_4.LayoutOrder = index_2
		local v_14 = Instance.new("UICorner")
		v_14.CornerRadius = UDim.new(0, 2)
		v_14.Parent = frame_4
		v_14 = Instance.new("Frame")
		v_14.Size = UDim2.fromScale(1, 1)
		v_14.BackgroundColor3 = color_2
		v_14.BorderSizePixel = 0
		local uiStyle_2 = Instance.new("UICorner")
		uiStyle_2.CornerRadius = UDim.new(0, 2)
		uiStyle_2.Parent = v_14
		v_14.Parent = frame_4
		frame_4.Parent = Dash_2
		collectionState[index_2] = {
			nil,
			["drawCuts"] = nil,
			["{cut}  ·  hold {draw}, {swipe}  ·  {calm} to show blade"] = 1,
			["Track"] = frame_4,
			["Fill"] = v_14
		}
	end
end

local function updatePips(value_4: userdata) --[[ Line: 372 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = SwordConfig
		[3] = collectionState
		[4] = buildPips
		[5] = Dash
		[6] = Weapons
		[7] = TweenService
		[8] = color_2
	--]]
	local v_15 = localPlayer:GetAttribute("DashMax")

	if type(v_15) ~= "number" then
		v_15 = SwordConfig.Dash.Charges
	end

	if #collectionState ~= v_15 then
		buildPips(v_15)
	end

	v_15 = Dash.ready()
	local DashRechargeAt = value_4:GetAttribute("DashRechargeAt")
	local DashRechargeAt_2

	if type(DashRechargeAt) == "number" and DashRechargeAt > 0 then
		DashRechargeAt_2 = (DashRechargeAt - workspace:GetServerTimeNow()) / (SwordConfig.Dash.Recharge * Weapons.dashRecharge(value_4))
		DashRechargeAt = 1 - math.clamp(DashRechargeAt_2, 0, 1)
	else
		DashRechargeAt = 0
	end

	for index_3, collection_3 in collectionState do
		DashRechargeAt_2 = index_3 <= v_15 and 1 or (index_3 ~= v_15 + 1 and 0 or DashRechargeAt)
		collection_3.Fill.Size = UDim2.fromScale(DashRechargeAt_2, 1)

		if DashRechargeAt_2 >= 1 and collection_3.Was < 1 then
			collection_3.Fill.BackgroundColor3 = Color3.new(1, 1, 1)
			collection_3.Fill.BackgroundTransparency = 0
			local stateTableState = {
				["{cut}  ·  hold {draw}, {swipe}  ·  {calm} to show blade"] = nil,
				["BackgroundColor3"] = color_2
			}
			TweenService:Create(collection_3.Fill, TweenInfo.new(0.3), stateTableState):Play()
		elseif DashRechargeAt_2 < 1 then
			collection_3.Fill.BackgroundTransparency = 0.5
		end

		collection_3.Was = DashRechargeAt_2
	end
end

local function label_2(param_7: userdata, text: string, param_8: number) --[[ Line: 399 ]]
	--[[
	Upvalues:
		[1] = font
		[2] = color_2
		[3] = color
	--]]
	local label = Instance.new("TextLabel")
	label.BackgroundTransparency = 1
	label.Font = font
	label.TextSize = param_8
	label.TextColor3 = color_2
	label.TextStrokeColor3 = color
	label.TextStrokeTransparency = 0.6
	label.Text = text
	label.Parent = param_7
	return label
end

local function popRyo(value_5: number) --[[ Line: 413 ]]
	--[[
	Upvalues:
		[1] = Enabled
		[2] = Ryo
		[3] = font
		[4] = color_2
		[5] = color
		[6] = color_4
		[7] = ScreenScale
		[8] = TweenService
	--]]
	if Enabled ~= nil and Ryo ~= nil then
		local v_16 = value_5 + 0.5
		local X = "+" .. math.floor(v_16)
		local label_3 = Instance.new("TextLabel")
		label_3.BackgroundTransparency = 1
		label_3.Font = font
		label_3.TextSize = 14
		label_3.TextColor3 = color_2
		label_3.TextStrokeColor3 = color
		label_3.TextStrokeTransparency = 0.6
		label_3.Text = X
		label_3.Parent = v_4
		label_3.AnchorPoint = Vector2.new(0, 1)
		label_3.TextXAlignment = Enum.TextXAlignment.Left
		label_3.TextColor3 = color_4
		label_3.Size = UDim2.fromOffset(60, 18)
		X = ScreenScale.get()
		local value_6 = Ryo.TextBounds.X / math.max(X, 0.01)
		X = Ryo.Position.X
		local uDim2 = UDim2.new(X.Scale, X.Offset + value_6 + 8, 1, -31)
		label_3.Position = uDim2
		TweenService:Create(label_3, TweenInfo.new(1.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
			["{cut}  ·  hold {draw}, {swipe}  ·  {calm} calm draw"] = nil,
			["fromOffset"] = 1,
			["of"] = 1,
			["Position"] = uDim2 - UDim2.fromOffset(0, 18)
		}):Play()
		task.delay(1.3, label_3.Destroy, label_3)
	end
end

local function upgradeReady() --[[ Line: 436 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = Forging
	--]]
	local Level = localPlayer:GetAttribute("Level")
	local ForgeRank = localPlayer:GetAttribute("ForgeRank")
	local flag_13 = (type(ForgeRank) ~= "number" and 0 or ForgeRank) + 1

	if flag_13 <= Forging.MaxRank and (type(Level) == "number" and Forging.levelFor(flag_13) <= Level) then
		return Forging.reward(flag_13)
	else
		return nil
	end
end

local function escape(param_9: string) --[[ Line: 446 ]]
	return param_9:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")
end

local function endSoon(Born, value_7: number) --[[ Line: 451 ]]
	local value_8 = os.clock() - Born.Born

	if value_7 < Born.Life - value_8 then
		Born.Life = value_8 + value_7
		Born.FadeOut = value_7
	end
end

local function addNotice(text_2: string, param_10: number, param_11: string?) --[[ Line: 461 ]]
	--[[
	Upvalues:
		[1] = Enabled
		[2] = font
		[3] = color_2
		[4] = color
		[5] = collectionTable
	--]]
	local v_17 = Enabled

	if v_17 == nil then
		return nil
	end

	local Notice = Instance.new("TextLabel")
	Notice.BackgroundTransparency = 1
	Notice.Font = font
	Notice.TextSize = 15
	Notice.TextColor3 = color_2
	Notice.TextStrokeColor3 = color
	Notice.TextStrokeTransparency = 0.6
	Notice.Text = text_2
	Notice.Parent = v_17
	Notice.Name = "Notice"
	Notice.AnchorPoint = Vector2.new(0.5, 0)
	Notice.Position = UDim2.new(0.5, 0, 0, 116)
	Notice.Size = UDim2.fromOffset(520, 20)
	Notice.RichText = true
	Notice.TextTransparency = 1
	Notice.TextStrokeTransparency = 1
	v_17 = {
		["{cut}  ·  hold {draw}, {swipe}  ·  {calm} to show blade"] = nil,
		["cut"] = nil,
		["draw"] = nil,
		["swipe"] = 0.8,
		["label"] = 0,
		["CalmDraw"] = nil,
		["Label"] = Notice,
		["Born"] = os.clock(),
		["Life"] = param_10,
		["Key"] = param_11
	}
	table.insert(collectionTable, v_17)
	local value_9 = #collectionTable - 3

	for index_4, collection_4 in collectionTable do
		if value_9 <= 0 then
			break
		end

		if collection_4.Key ~= nil then
			continue
		end

		value_9 = value_9 - 1
		local value_10 = os.clock() - collection_4.Born

		if collection_4.Life - value_10 > 0.25 then
			collection_4.Life = value_10 + 0.25
			collection_4.FadeOut = 0.25
		end
	end

	return v_17
end

local function topMiddleLeft() --[[ Line: 495 ]]
	--[[
	Upvalues:
		[1] = Enabled
		[2] = gui
		[3] = gui_2
		[4] = Track
	--]]
	local AbsoluteSize = Enabled

	if AbsoluteSize == nil or (gui == nil or gui_2 == nil) then
		return nil
	end

	local X_2 = nil

	local function reach(param_12: number) --[[ Line: 501 ]]
		--[[
		Upvalues:
			[1] = X_2
		--]]
		if X_2 then
			param_12 = math.min(X_2, param_12)
		end

		X_2 = param_12
	end

	if gui.Text ~= "" then
		local v_18 = gui.AbsolutePosition.X + (gui.AbsoluteSize.X - gui.TextBounds.X) / 2

		if X_2 then
			local X_3 = X_2
			X_2 = math.min(X_3, v_18)
		else
			X_2 = v_18
		end

		local X_4 = Track.Track.AbsolutePosition.X

		if X_2 then
			local X_5 = X_2
			X_2 = math.min(X_5, X_4)
		else
			X_2 = X_4
		end
	end

	local X_6

	if gui_2.Text == "" or gui_2.AbsolutePosition.Y >= AbsoluteSize.AbsoluteSize.Y / 2 then
		X_6 = X_2
	else
		local v_19 = gui_2.AbsolutePosition.X + (gui_2.AbsoluteSize.X - gui_2.TextBounds.X) / 2

		if X_2 then
			local X_7 = X_2
			X_2 = math.min(X_7, v_19)
			X_6 = X_2
		else
			X_6 = v_19
		end
	end

	return X_6
end
noticeTable.topMiddleLeft = topMiddleLeft

local function notice(self: string, value_11: number?) --[[ Line: 518 ]]
	--[[
	Upvalues:
		[1] = collectionTable
		[2] = addNotice
	--]]
	local flag_14 = self:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")

	for index_5, collection_5 in collectionTable do
		if collection_5.Key ~= nil or collection_5.Label.Text ~= flag_14 then
			continue
		end

		table.remove(collectionTable, index_5)
		table.insert(collectionTable, collection_5)
		collection_5.Born = os.clock() - 0.15
		collection_5.Life = (value_11 or 3.5) + 0.15
		collection_5.FadeOut = 0.8
		return
	end

	addNotice(flag_14, value_11 or 3.5)
end
noticeTable.notice = notice

local function keepLine(self_2: string, flag_15: string?) --[[ Line: 536 ]]
	--[[
	Upvalues:
		[1] = entryTable
		[2] = addNotice
	--]]
	local Label = entryTable[self_2]

	if not Label or Label.Label.Text ~= flag_15 then
		if Label then
			entryTable[self_2] = nil
			Label.Key = nil
			local value_12 = os.clock() - Label.Born

			if Label.Life - value_12 > 0.3 then
				Label.Life = value_12 + 0.3
				Label.FadeOut = 0.3
			end
		end

		if flag_15 then
			entryTable[self_2] = addNotice(flag_15, (1 / 0), self_2)
		end
	end
end
noticeTable.keepLine = keepLine

local function updateNotices(value_13: number) --[[ Line: 553 ]]
	--[[
	Upvalues:
		[1] = collectionTable
	--]]
	local value_14 = os.clock()
	local Label_2

	for index_6 = #collectionTable, 1, -1 do
		Label_2 = collectionTable[index_6]

		if value_14 - Label_2.Born < Label_2.Life then
			continue
		end

		Label_2.Label:Destroy()
		table.remove(collectionTable, index_6)
	end

	for index_7, collection_6 in collectionTable do
		Label_2 = value_14 - collection_6.Born
		local value_15 = (#collectionTable - index_7) * 20 - collection_6.Lift
		local value_16 = -value_13 * 14
		collection_6.Lift = collection_6.Lift + value_15 * (1 - math.exp(value_16))
		collection_6.Label.Position = UDim2.new(0.5, 0, 0, 116 - collection_6.Lift)
		value_16 = Label_2 / 0.15
		value_15 = math.clamp(value_16, 0, 1)
		value_16 = (collection_6.Life - Label_2) / collection_6.FadeOut
		Label_2 = value_15 * math.clamp(value_16, 0, 1)
		collection_6.Label.TextTransparency = 1 - Label_2
		collection_6.Label.TextStrokeTransparency = 1 - Label_2 * 0.4
	end
end

local function start() --[[ Line: 572 ]]
	--[[
	Upvalues:
		[1] = ScreenScale
		[2] = SwordConfig
		[3] = color
		[4] = collection
		[5] = gui
		[6] = font
		[7] = color_2
		[8] = capturedVar_u_4
		[9] = buildPoiseBar
		[10] = Track
		[11] = gui_2
		[12] = InputMode
		[13] = Dash_2
		[14] = gui_4
		[15] = t
		[16] = Keybinds
		[17] = Language
		[18] = gui_5
		[19] = NewDots
		[20] = gui_3
		[21] = frame
		[22] = Ryo
		[23] = Economy
		[24] = color_4
		[25] = Boost
		[26] = Wax
		[27] = color_6
		[28] = ReplicatedStorage
		[29] = popRyo
		[30] = noticeTable
		[31] = UpgradeReady
		[32] = mark
		[33] = Ping
		[34] = localPlayer
		[35] = AimDotOutline
		[36] = AimDot
		[37] = color_5
		[38] = Enabled
	--]]
	local KatanaUI = Instance.new("ScreenGui")
	KatanaUI.Name = "KatanaUI"
	KatanaUI.ResetOnSpawn = false
	KatanaUI.IgnoreGuiInset = true
	KatanaUI.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
	ScreenScale.apply(KatanaUI)
	local Blood = Instance.new("Frame")
	Blood.Name = "Blood"
	Blood.AnchorPoint = Vector2.new(0.5, 1)
	Blood.Position = UDim2.new(0.5, 0, 1, -28)
	Blood.Size = UDim2.fromOffset(440, 18)
	Blood.BackgroundTransparency = 1
	Blood.Parent = KatanaUI
	local uiStyle_3 = Instance.new("UIListLayout")
	uiStyle_3.FillDirection = Enum.FillDirection.Horizontal
	uiStyle_3.HorizontalAlignment = Enum.HorizontalAlignment.Center
	uiStyle_3.Padding = UDim.new(0, 4)
	uiStyle_3.Parent = Blood

	for index_8 = 1, 20 do
		local frame_5 = Instance.new("Frame")
		frame_5.Size = UDim2.fromOffset(18, 18)
		frame_5.BackgroundColor3 = SwordConfig.Blood.Color
		frame_5.BorderSizePixel = 0
		frame_5.LayoutOrder = index_8
		local uiStyle_4 = Instance.new("UIStroke")
		uiStyle_4.Color = color
		uiStyle_4.Transparency = 0.5
		uiStyle_4.Parent = frame_5
		frame_5.Parent = Blood
		collection[index_8] = frame_5
	end

	local label_4 = Instance.new("TextLabel")
	label_4.BackgroundTransparency = 1
	label_4.Font = font
	label_4.TextSize = 18
	label_4.TextColor3 = color_2
	label_4.TextStrokeColor3 = color
	label_4.TextStrokeTransparency = 0.6
	label_4.Text = ""
	label_4.Parent = KatanaUI
	gui = label_4
	gui.AnchorPoint = Vector2.new(0.5, 0)
	gui.Position = UDim2.new(0.5, 0, 0, 18)
	gui.Size = UDim2.fromOffset(400, 24)
	capturedVar_u_4 = buildPoiseBar(KatanaUI, 440, 4, 1, UDim2.new(0.5, 0, 1, -50))
	Track = buildPoiseBar(KatanaUI, 160, 3, 0, UDim2.new(0.5, 0, 0, 44))
	local label_5 = Instance.new("TextLabel")
	label_5.BackgroundTransparency = 1
	label_5.Font = font
	label_5.TextSize = 16
	label_5.TextColor3 = color_2
	label_5.TextStrokeColor3 = color
	label_5.TextStrokeTransparency = 0.6
	label_5.Text = ""
	label_5.Parent = KatanaUI
	gui_2 = label_5
	gui_2.Size = UDim2.fromOffset(300, 20)
	InputMode.changed(function(flag_16: boolean) --[[ Line: 617 ]]
		--[[
		Upvalues:
			[1] = gui_2
		--]]
		if flag_16 then
			local v_22 = Vector2.new(0.5, 0)
		else
			local v_22 = Vector2.new(0.5, 1)
		end

		uDim2_2.AnchorPoint = v_22
		local v_22 = gui_2

		if flag_16 then
			local uDim2_2 = UDim2.new(0.5, 0, 0, 54)
		else
			local uDim2_2 = UDim2.new(0.5, 0, 1, -72)
		end

		v_22.Position = gui_2
	end)
	Dash_2 = Instance.new("Frame")
	Dash_2.Name = "Dash"
	Dash_2.AnchorPoint = Vector2.new(0.5, 1)
	Dash_2.Position = UDim2.new(0.5, 0, 1, -60)
	Dash_2.BackgroundTransparency = 1
	Dash_2.Parent = KatanaUI
	local uiStyle_5 = Instance.new("UIListLayout")
	uiStyle_5.FillDirection = Enum.FillDirection.Horizontal
	uiStyle_5.HorizontalAlignment = Enum.HorizontalAlignment.Center
	uiStyle_5.Padding = UDim.new(0, 6)
	uiStyle_5.Parent = Dash_2
	local label_6 = Instance.new("TextLabel")
	label_6.BackgroundTransparency = 1
	label_6.Font = font
	label_6.TextSize = 13
	label_6.TextColor3 = color_2
	label_6.TextStrokeColor3 = color
	label_6.TextStrokeTransparency = 0.6
	label_6.Text = ""
	label_6.Parent = KatanaUI

	local function frontWords() --[[ Line: 637 ]]
		--[[
		Upvalues:
			[1] = gui_4
			[2] = t
			[3] = Keybinds
		--]]
		gui_4.Text = t("{key}   front view", {
			["onStand"] = nil,
			["key"] = Keybinds.label("FrontView")
		})
	end

	Keybinds.changed(frontWords)
	Language.changed(frontWords)
	gui_4.AnchorPoint = Vector2.new(0, 1)
	gui_4.Position = UDim2.new(0, 110, 1, -12)
	gui_4.Size = UDim2.fromOffset(140, 18)
	gui_4.TextXAlignment = Enum.TextXAlignment.Left
	gui_4.Visible = false
	local label_7 = Instance.new("TextLabel")
	label_7.BackgroundTransparency = 1
	label_7.Font = font
	label_7.TextSize = 13
	label_7.TextColor3 = color_2
	label_7.TextStrokeColor3 = color
	label_7.TextStrokeTransparency = 0.6
	label_7.Text = "V   slow motion"
	label_7.Parent = KatanaUI
	gui_5.AnchorPoint = Vector2.new(0, 1)
	gui_5.Position = UDim2.new(0, 240, 1, -12)
	gui_5.Size = UDim2.fromOffset(140, 18)
	gui_5.TextXAlignment = Enum.TextXAlignment.Left
	gui_5.Visible = false
	local label_8 = Instance.new("TextLabel")
	label_8.BackgroundTransparency = 1
	label_8.Font = font
	label_8.TextSize = 13
	label_8.TextColor3 = color_2
	label_8.TextStrokeColor3 = color
	label_8.TextStrokeTransparency = 0.6
	label_8.Text = ""
	label_8.Parent = KatanaUI

	local function helpWords() --[[ Line: 655 ]]
		--[[
		Upvalues:
			[1] = label_8
			[2] = t
			[3] = Keybinds
		--]]
		label_8.Text = t("{key}   menu", {
			["onStand"] = nil,
			["key"] = Keybinds.label("Menu")
		})
	end

	Keybinds.changed(helpWords)
	Language.changed(helpWords)
	label_8.AnchorPoint = Vector2.new(0, 1)
	label_8.Position = UDim2.new(0, 16, 1, -12)
	label_8.Size = UDim2.fromOffset(120, 18)
	label_8.TextXAlignment = Enum.TextXAlignment.Left
	label_8.TextTransparency = 0.35
	InputMode.changed(function(param_13: boolean) --[[ Line: 665 ]]
		--[[
		Upvalues:
			[1] = label_8
		--]]
		label_8.Visible = not param_13
	end)
	NewDots.place(NewDots.afterWord(label_8, 7), "Menu")
	local v_23 = t("LV {level}", {
		["PoiseBrokenUntil"] = 1
	})
	local label_9 = Instance.new("TextLabel")
	label_9.BackgroundTransparency = 1
	label_9.Font = font
	label_9.TextSize = 15
	label_9.TextColor3 = color_2
	label_9.TextStrokeColor3 = color
	label_9.TextStrokeTransparency = 0.6
	label_9.Text = v_23
	label_9.Parent = KatanaUI
	gui_3.AnchorPoint = Vector2.new(0, 1)
	gui_3.Position = UDim2.new(0, 16, 1, -40)
	gui_3.Size = UDim2.fromOffset(60, 18)
	gui_3.TextXAlignment = Enum.TextXAlignment.Left
	local frame_6 = Instance.new("Frame")
	frame_6.AnchorPoint = Vector2.new(0, 1)
	frame_6.Position = UDim2.new(0, 16, 1, -34)
	frame_6.Size = UDim2.fromOffset(110, 3)
	frame_6.BackgroundColor3 = color
	frame_6.BackgroundTransparency = 0.6
	frame_6.BorderSizePixel = 0
	frame_6.Parent = KatanaUI
	frame = Instance.new("Frame")
	frame.Size = UDim2.fromScale(0, 1)
	frame.BackgroundColor3 = color_2
	frame.BorderSizePixel = 0
	frame.Parent = frame_6
	local v_24 = Economy.format(0)
	local label_10 = Instance.new("TextLabel")
	label_10.BackgroundTransparency = 1
	label_10.Font = font
	label_10.TextSize = 15
	label_10.TextColor3 = color_2
	label_10.TextStrokeColor3 = color
	label_10.TextStrokeTransparency = 0.6
	label_10.Text = v_24
	label_10.Parent = KatanaUI
	Ryo.Name = "Ryo"
	Ryo.AnchorPoint = Vector2.new(0, 1)
	Ryo.Position = UDim2.new(0, 138, 1, -31)
	Ryo.Size = UDim2.fromOffset(110, 18)
	Ryo.TextXAlignment = Enum.TextXAlignment.Left
	Ryo.TextColor3 = color_4
	local label_11 = Instance.new("TextLabel")
	label_11.BackgroundTransparency = 1
	label_11.Font = font
	label_11.TextSize = 13
	label_11.TextColor3 = color_2
	label_11.TextStrokeColor3 = color
	label_11.TextStrokeTransparency = 0.6
	label_11.Text = ""
	label_11.Parent = KatanaUI
	Boost.Name = "Boost"
	Boost.AnchorPoint = Vector2.new(0, 1)
	Boost.Position = UDim2.new(0, 138, 1, -12)
	Boost.Size = UDim2.fromOffset(120, 18)
	Boost.TextXAlignment = Enum.TextXAlignment.Left
	Boost.TextColor3 = color_4
	local label_12 = Instance.new("TextLabel")
	label_12.BackgroundTransparency = 1
	label_12.Font = font
	label_12.TextSize = 13
	label_12.TextColor3 = color_2
	label_12.TextStrokeColor3 = color
	label_12.TextStrokeTransparency = 0.6
	label_12.Text = ""
	label_12.Parent = KatanaUI
	Wax.Name = "Wax"
	Wax.AnchorPoint = Vector2.new(0, 1)
	Wax.Position = UDim2.new(0, 138, 1, -50)
	Wax.Size = UDim2.fromOffset(120, 18)
	Wax.TextXAlignment = Enum.TextXAlignment.Left
	Wax.TextColor3 = color_6
	Wax.Visible = false
	task.spawn(function() --[[ Line: 714 ]]
		--[[
		Upvalues:
			[1] = ReplicatedStorage
			[2] = popRyo
			[3] = noticeTable
		--]]
		ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Progress").OnClientEvent:Connect(function(arguments: string, flag_17, flag_18) --[[ Line: 716 ]]
			--[[
			Upvalues:
				[1] = popRyo
				[2] = noticeTable
			--]]
			if arguments == "Ryo" and type(flag_17) == "number" then
				popRyo(flag_17)
			elseif arguments == "Notice" and type(flag_17) == "string" then
				if type(flag_18) ~= "number" then
					flag_18 = nil
				end

				noticeTable.notice(flag_17, flag_18)
			end
		end)
	end)
	UpgradeReady = Instance.new("Frame")
	UpgradeReady.Name = "UpgradeReady"
	UpgradeReady.AnchorPoint = Vector2.new(0, 1)
	UpgradeReady.Position = UDim2.new(0, 16, 1, -62)
	UpgradeReady.Size = UDim2.fromOffset(250, 24)
	UpgradeReady.BackgroundColor3 = Color3.fromRGB(176, 22, 32)
	UpgradeReady.BorderSizePixel = 0
	UpgradeReady.Visible = false
	UpgradeReady.Parent = KatanaUI
	local label_13 = Instance.new("TextLabel")
	label_13.BackgroundTransparency = 1
	label_13.Font = font
	label_13.TextSize = 13
	label_13.TextColor3 = color_2
	label_13.TextStrokeColor3 = color
	label_13.TextStrokeTransparency = 0.6
	label_13.Text = ""
	label_13.Parent = UpgradeReady
	Language.bind(label_13, mark("UPGRADE READY  ·  GO TO THE FORGE"))
	label_13.Font = Enum.Font.GothamBold
	label_13.Size = UDim2.fromScale(1, 1)
	label_13.TextStrokeTransparency = 1
	local Ping_2 = Instance.new("TextLabel")
	Ping_2.BackgroundTransparency = 1
	Ping_2.Font = font
	Ping_2.TextSize = 13
	Ping_2.TextColor3 = color_2
	Ping_2.TextStrokeColor3 = color
	Ping_2.TextStrokeTransparency = 0.6
	Ping_2.Text = ""
	Ping_2.Parent = KatanaUI
	Ping_2.Name = "Ping"
	Ping_2.AnchorPoint = Vector2.new(1, 1)
	Ping_2.Position = UDim2.new(0, 266, 1, -12)
	Ping_2.Size = UDim2.fromOffset(90, 18)
	Ping_2.TextXAlignment = Enum.TextXAlignment.Right
	Ping_2.Visible = false

	local function drawPing() --[[ Line: 752 ]]
		--[[
		Upvalues:
			[1] = Ping
			[2] = localPlayer
			[3] = Ping_2
			[4] = t
		--]]
		local flag_19 = Ping.of(localPlayer)
		Ping_2.Visible = flag_19 ~= nil

		if flag_19 then
			Ping_2.Text = t("{ping} ms", {
				["fire stand"] = nil,
				["ping"] = flag_19
			})
			Ping_2.TextColor3 = Ping.colourOf(flag_19)
		end
	end

	localPlayer:GetAttributeChangedSignal("Ping"):Connect(drawPing)
	Language.changed(drawPing)
	drawPing()
	local collectionData = {
		UpgradeReady,
		label_9,
		frame_6,
		label_10,
		label_11,
		label_12,
		label_8,
		label_6,
		label_7,
		Ping_2
	}
	local entryState = {}

	for index_9, collection_7 in collectionData do
		entryState[collection_7] = collection_7.Position.X.Offset
	end

	InputMode.changed(function(flag_20: boolean) --[[ Line: 772 ]]
		--[[
		Upvalues:
			[1] = collectionData
			[2] = entryState
		--]]
		for index_10, collection_8 in collectionData do
			local Y = collection_8.Position.Y
			local uDim2_3

			if flag_20 then
				uDim2_3 = UDim2.new(UDim.new(0, entryState[collection_8]), Y)
			else
				uDim2_3 = UDim2.new(UDim.new(1, entryState[collection_8] - 266 - 16), Y)
			end

			collection_8.Position = uDim2_3
		end
	end)
	AimDotOutline = Instance.new("Frame")
	AimDotOutline.Name = "AimDotOutline"
	AimDotOutline.AnchorPoint = Vector2.new(0.5, 0.5)
	AimDotOutline.Size = UDim2.fromOffset(12, 12)
	AimDotOutline.BorderSizePixel = 0
	AimDotOutline.ZIndex = 0
	AimDotOutline.Visible = false
	local uiStyle_6 = Instance.new("UICorner")
	uiStyle_6.CornerRadius = UDim.new(1, 0)
	uiStyle_6.Parent = AimDotOutline
	AimDotOutline.Parent = KatanaUI
	AimDot = Instance.new("Frame")
	AimDot.Name = "AimDot"
	AimDot.AnchorPoint = Vector2.new(0.5, 0.5)
	AimDot.Size = UDim2.fromOffset(9, 9)
	AimDot.BackgroundColor3 = color_5
	AimDot.BorderSizePixel = 0
	AimDot.Visible = false
	local uiStyle_7 = Instance.new("UICorner")
	uiStyle_7.CornerRadius = UDim.new(1, 0)
	uiStyle_7.Parent = AimDot
	AimDot.Parent = KatanaUI
	Enabled = KatanaUI
	KatanaUI.Parent = localPlayer:WaitForChild("PlayerGui")
end
noticeTable.start = start

local entryData = {}

local function put(param_14: userdata, flag_21: string, flag_22) --[[ Line: 811 ]]
	--[[
	Upvalues:
		[1] = entryData
	--]]
	local entry_2 = entryData[param_14]

	if entry_2 == nil then
		local v_25 = {}
		entryData[param_14] = v_25
	end

	if entry_2[flag_21] ~= flag_22 then
		entry_2[flag_21] = flag_22
		param_14[flag_21] = flag_22
	end
end

local Ryo_2 = nil
local capturedVar_u_26 = {}

local function safeZoneLine() --[[ Line: 830 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = t
	--]]
	local StreakSafeEndsAt = localPlayer:GetAttribute("StreakSafeEndsAt")
	local Streak = localPlayer:GetAttribute("Streak")

	if type(StreakSafeEndsAt) ~= "number" or (type(Streak) ~= "number" or Streak <= 0) then
		return t("Safe zone: combat forbidden")
	end

	local v_27 = {
		["MAKIWARA"] = nil
	}
	local v_28 = StreakSafeEndsAt - workspace:GetServerTimeNow()
	StreakSafeEndsAt = math.ceil(v_28)
	v_27.seconds = math.max(1, StreakSafeEndsAt)
	return t("Safe zone: streak lost in {seconds}s", v_27)
end

local function update(self_3: number) --[[ Line: 840 ]]
	--[[
	Upvalues:
		[1] = gui
		[2] = localPlayer
		[3] = updateNotices
		[4] = Enabled
		[5] = UIState
		[6] = SwordConfig
		[7] = collection
		[8] = entryData
		[9] = gui_4
		[10] = CameraLock
		[11] = gui_5
		[12] = gui_3
		[13] = t
		[14] = frame
		[15] = Ryo_2
		[16] = Ryo
		[17] = Economy
		[18] = Boost
		[19] = Wax
		[20] = UpgradeReady
		[21] = upgradeReady
		[22] = updatePips
		[23] = updatePoiseBar
		[24] = capturedVar_u_4
		[25] = Track
		[26] = SwordController
		[27] = InputMode
		[28] = Fighting
		[29] = nameOf
		[30] = Keybinds
		[31] = Names
		[32] = color_2
		[33] = DojoLayout
		[34] = safeZoneLine
		[35] = ArenaLayout
		[36] = drawHint
		[37] = BladeBlood
		[38] = gui_2
		[39] = AimDot
		[40] = flag_7
		[41] = flag_8
		[42] = SavedSettings
		[43] = flag_9
		[44] = flag_10
		[45] = capturedVar_u_26
		[46] = ScreenColour
		[47] = color_5
		[48] = AimDotOutline
	--]]
	if gui == nil then
		return
	else
		local character = localPlayer.Character

		if character then
			local v_31 = character:FindFirstChildOfClass("Humanoid")
		else
			local v_31 = character
		end

		if character then
			character:FindFirstChild("HumanoidRootPart")
		end

		local flag_23

		if v_31 == nil then
			flag_23 = false
		else
			flag_23 = v_31.Health > 0
		end

		updateNotices(self_3)
		local v_31 = Enabled
		local XP = flag_23 and not (UIState.uiBlocked() or UIState.Shamisen)

		if XP then
			XP = not UIState.HideUI
		end

		v_31.Enabled = XP

		if Enabled.Enabled then
			if character then
				local Blood_2 = character:GetAttribute("Blood")
			else
				local character_2 = character
			end

			if character then
				v_31 = character:GetAttribute("BloodMax")
			else
				v_31 = character
			end

			if type(XP) == "number" then
				if type(v_31) ~= "number" or v_31 <= 0 then
					v_31 = SwordConfig.Blood.Max
				end

				local v_37 = XP / v_31
			else
				local v_37 = 1
			end

			if character then
				local BloodColour = character:GetAttribute("BloodColour")
			else
				local character_3 = character
			end

			if typeof(XP) ~= "Color3" then
				local color_9 = SwordConfig.Blood.Color
			end

			for index_11, collection_9 in collection do
				v_31 = v_37 * 20 - (index_11 - 1)
				local v_38 = 1 - (math.clamp(v_31, 0, 1) * 0.85 + 0.15)
				local BackgroundTransparency = entryData[collection_9]

				if BackgroundTransparency == nil then
					local v_35 = {}
					entryData[collection_9] = v_35
				end

				if BackgroundTransparency.BackgroundTransparency ~= v_38 then
					BackgroundTransparency.BackgroundTransparency = v_38
					collection_9.BackgroundTransparency = v_38
				end

				local background_color = entryData[collection_9]

				if background_color == nil then
					local v_36 = {}
					entryData[collection_9] = v_36
				end

				if background_color.BackgroundColor3 == XP then
					continue
				end

				background_color.BackgroundColor3 = XP
				collection_9.BackgroundColor3 = XP
			end

			gui_4.Visible = CameraLock.isFrontView()
			gui_5.Visible = UIState.TimeScale < 1
			local v_37 = localPlayer:GetAttribute("Level")
			XP = localPlayer:GetAttribute("XP")
			local v_38 = localPlayer:GetAttribute("XPNext")
			v_31 = gui_3
			local v_39 = t("LV {level}", {
				["new"] = nil,
				["level"] = type(v_37) ~= "number" and 1 or v_37
			})
			v_37 = entryData[v_31]

			if v_37 == nil then
				local v_40 = {}
				entryData[v_31] = v_40
			end

			if v_37.Text ~= v_39 then
				v_37.Text = v_39
				v_31.Text = v_39
			end

			if type(XP) == "number" and (type(v_38) == "number" and v_38 > 0) then
				v_39 = XP / v_38
				v_38 = math.clamp(v_39, 0, 1)
			else
				v_38 = 0
			end

			v_39 = frame
			local flag_24 = UDim2.fromScale(v_38, 1)
			v_38 = entryData[v_39]

			if v_38 == nil then
				local v_41 = {}
				entryData[v_39] = v_41
			end

			if v_38.Size ~= flag_24 then
				v_38.Size = flag_24
				v_39.Size = flag_24
			end

			v_39 = localPlayer:GetAttribute("Ryo")
			local v_42 = type(v_39) ~= "number" and 0 or v_39

			if v_42 ~= Ryo_2 then
				Ryo_2 = v_42
				Ryo.Text = Economy.format(v_42)
			end

			v_42 = localPlayer:GetAttribute("BoostUntil")
			v_39 = type(v_42) ~= "number" and 0 or v_42 - workspace:GetServerTimeNow()
			Boost.Visible = v_39 > 0

			if v_39 > 0 then
				v_38 = t
				v_31 = {
					["BackgroundTransparency"] = nil,
					["BorderSizePixel"] = nil,
					["scale"] = Economy.Boost.Scale
				}
				local value_17 = v_39 / 60
				local v_45 = math.floor(value_17)
				value_17 = v_39 % 60
				v_31.time = string.format("%d:%02d", v_45, (math.floor(value_17)))
				v_45 = v_38("{scale}x XP  {time}", v_31)
				v_38 = entryData[Boost]

				if v_38 == nil then
					local v_44 = {}
					entryData[v_42] = v_44
				end

				if v_38.Text ~= v_45 then
					v_38.Text = v_45
					v_42.Text = v_45
				end
			end

			local v_45 = localPlayer:GetAttribute("WaxUntil")
			v_42 = type(v_45) ~= "number" and 0 or v_45 - workspace:GetServerTimeNow()
			Wax.Visible = v_42 > 0

			if v_42 > 0 then
				v_38 = t
				v_31 = {
					["BorderSizePixel"] = nil
				}
				local v_46 = v_42 / 60
				local v_47 = math.floor(v_46)
				v_46 = v_42 % 60
				v_31.time = string.format("%d:%02d", v_47, (math.floor(v_46)))
				local value_17 = v_38("WAX  {time}", v_31)
				v_38 = entryData[Wax]

				if v_38 == nil then
					local v_48 = {}
					entryData[v_45] = v_48
				end

				if v_38.Text ~= value_17 then
					v_38.Text = value_17
					v_45.Text = value_17
				end
			end

			UpgradeReady.Visible = upgradeReady() ~= nil
			v_45 = UpgradeReady
			local value_17 = os.clock() * 3
			v_45.BackgroundTransparency = (math.sin(value_17) * 0.5 + 0.5) * 0.2 + 0.15

			if character then
				updatePips(character)
			end

			v_45 = CameraLock.getTarget()
			updatePoiseBar(capturedVar_u_4, character, self_3)
			updatePoiseBar(Track, v_45, self_3)
			v_39, v_31, v_38, value_17 = SwordController.sheathState()
			v_37 = InputMode.isTouch()
			v_42 = CameraLock.place()
			local text_3 = Fighting.calmWait(localPlayer)
			local v_49 = gui

			if v_45 then
				local v_59 = nameOf(v_45)
			elseif text_3 > 0 then
				local guiTable = {
					["LayoutOrder"] = nil
				}
				local PeaceSafeAt = math.ceil(text_3)
				guiTable.seconds = math.max(1, PeaceSafeAt)
				local v_59 = t("Peaceful: lock-on back in {seconds}s", guiTable)
			elseif v_42 then
				local v_59 = t(v_42)
			elseif CameraLock.isSearching() then
				local v_59 = CameraLock.isForced() and "" or t("Lock-on: looking for an opponent")
			elseif v_37 then
				local v_59 = t("tap LOCK ON to lock on")
			else
				local v_59 = t("{key}  lock on", {
					["Play"] = nil,
					["key"] = Keybinds.label("Lock")
				})
			end

			local guiTable = entryData[v_49]

			if guiTable == nil then
				local v_56 = {}
				entryData[v_49] = v_56
			end

			if guiTable.Text ~= v_59 then
				guiTable.Text = v_59
				v_49.Text = v_59
			end

			if v_45 then
				local v_59 = v_45:GetAttribute("Family")
			else
				local v_59 = v_45
			end

			v_49 = gui

			if type(v_59) == "string" then
				guiTable = Names.colourOf(v_59)
			else
				guiTable = color_2
			end

			local v_59 = entryData[v_49]

			if v_59 == nil then
				local v_60 = {}
				entryData[v_49] = v_60
			end

			if v_59.TextColor3 ~= guiTable then
				v_59.TextColor3 = guiTable
				v_49.TextColor3 = guiTable
			end

			if character then
				local PoiseBrokenUntil = character:GetAttribute("PoiseBrokenUntil")
			else
				local character_4 = character
			end

			if character then
				v_49 = character:FindFirstChild("HumanoidRootPart")
			else
				v_49 = character
			end

			if character then
				local v_61 = Fighting.of(character)
			else
				v_59 = nil
			end

			local PvPAt = localPlayer:GetAttribute("PvPAt")
			local PeaceSafeAt = localPlayer:GetAttribute("PeaceSafeAt")
			local MoveToArenaAt, v_62, v_63

			if v_49 and (v_49:IsA("BasePart") and (v_59 and not (DojoLayout.inDojo(v_49.Position) or Fighting.canFight(v_59)))) then
				MoveToArenaAt = localPlayer:GetAttribute("MoveToArenaAt")

				if v_59.Peaceful and Fighting.peacefulIn(v_59.Place) then
					if type(PvPAt) == "number" then
						v_63 = {
							["LayoutOrder"] = nil
						}
						local v_64 = PvPAt - workspace:GetServerTimeNow()
						PvPAt = math.ceil(v_64)
						v_63.seconds = math.max(0, PvPAt)
						text_3 = t("Peaceful: PvP back in {seconds}s", v_63)
					elseif SwordController.lowered() then
						text_3 = t("Peaceful: sword lowered")
					else
						text_3 = t("Peaceful: sword sheathed")
					end
				elseif v_59.Place == "Beginners" then
					if type(MoveToArenaAt) == "number" then
						v_62 = {
							["LayoutOrder"] = nil
						}
						PvPAt = MoveToArenaAt - workspace:GetServerTimeNow()
						MoveToArenaAt = math.ceil(PvPAt)
						v_62.seconds = math.max(0, MoveToArenaAt)
						text_3 = t("Promoted! Moving to the main arena in {seconds}s", v_62)
					else
						text_3 = t("Promoted! The beginners\' ring is for under level {level}: fight in the main arena now.", {
							["new"] = nil,
							["level"] = ArenaLayout.Beginners.UnderLevel
						})
					end
				else
					text_3 = safeZoneLine()
				end
			elseif SwordController.swordWait() > 0 and SwordController.swordWait() < (1 / 0) then
				v_62 = {
					["LayoutOrder"] = nil
				}
				MoveToArenaAt = SwordController.swordWait()
				PvPAt = math.ceil(MoveToArenaAt)
				v_62.seconds = math.max(1, PvPAt)
				text_3 = t("Peaceful: sword back in {seconds}s", v_62)
			elseif SwordController.isStaggered() then
				text_3 = t("Staggered")
			elseif type(guiTable) == "number" and workspace:GetServerTimeNow() < guiTable then
				text_3 = t("Weakened")
			elseif v_59 and (Fighting.peacefulIn(v_59.Place) and (localPlayer:GetAttribute("Peaceful") == true and (type(PeaceSafeAt) == "number" and workspace:GetServerTimeNow() < PeaceSafeAt))) then
				local v_65 = {
					["LayoutOrder"] = nil
				}
				v_63 = PeaceSafeAt - workspace:GetServerTimeNow()
				PeaceSafeAt = math.ceil(v_63)
				v_65.seconds = math.max(1, PeaceSafeAt)
				text_3 = t("Peaceful in {seconds}s: you\'ve just been in a fight", v_65)
			elseif character and (type(character:GetAttribute("DuelGuardUntil")) == "number" and workspace:GetServerTimeNow() < character:GetAttribute("DuelGuardUntil")) then
				text_3 = ""
			elseif require(script.Parent.Outposts).line(character) then
				local v_66 = require(script.Parent.Outposts).line(character)
			elseif v_39 and (v_31 and v_45) then
				text_3 = drawHint(v_38, value_17)
			elseif v_39 and (v_31 and v_42 == nil) then
				if v_37 then
					if CameraLock.isOff() then
						text_3 = t("tap LOCK ON, then flick to draw")
					else
						text_3 = t("flick to draw once locked on")
					end
				else
					text_3 = t("{key}  lock on to draw", {
						["Play"] = nil,
						["key"] = Keybinds.label("Lock")
					})
				end
			elseif v_39 and (v_45 and not (SwordController.shedding() or SwordController.swapping())) then
				if v_37 then
					text_3 = t("tap EQUIP to take hold of the sword")
				else
					text_3 = t("{key}  take hold of the sword", {
						["Play"] = nil,
						["key"] = Keybinds.label("Equip")
					})
				end
			elseif not v_39 and (v_45 == nil and (character and BladeBlood.has(character))) then
				if v_37 then
					text_3 = t("tap WIPE to clean the blade")
				else
					text_3 = t("{key}  wipe the blade", {
						["Play"] = nil,
						["key"] = Keybinds.label("Wipe")
					})
				end
			end

			local v_67 = entryData[gui_2]

			if v_67 == nil then
				local v_68 = {}
				entryData[v_37] = v_68
			end

			if v_67.Text ~= "" then
				v_67.Text = text_3
				v_37.Text = text_3
			end

			local X_8 = SwordConfig.Effects.ShowAimDot and UIState.Settings.AimDot and (flag_23 and (v_45 ~= nil and (v_49 ~= nil and not SwordController.sheathState())))

			if X_8 then
				X_8 = not SwordController.lowered()
			end

			if X_8 and (v_49 and character) then
				X_8 = workspace.CurrentCamera:WorldToViewportPoint(v_49.CFrame * SwordController.aimDot())
				v_49 = workspace.CurrentCamera.ViewportSize

				if X_8.Z > 0 and (X_8.X >= 0 and (X_8.X <= v_49.X and X_8.Y >= 0)) then
					v_45 = X_8.Y <= v_49.Y
				else
					v_45 = false
				end

				AimDot.Visible = v_45
				local v_69 = X_8.X / math.max(v_49.X, 1)
				v_37 = v_49.Y
				local v_70 = UDim2.fromScale(v_69, X_8.Y / math.max(v_37, 1))
				AimDot.Position = v_70
				v_67 = UIState.Settings

				if v_67.AimDotColour ~= flag_7 then
					flag_8 = SavedSettings.colourOf(v_67.AimDotColour)
				end

				if v_67.AimDotOutline ~= flag_9 then
					flag_10 = SavedSettings.colourOf(v_67.AimDotOutline)
				end

				if v_45 then
					if flag_8 then
						AimDot.BackgroundColor3 = flag_8
					else
						capturedVar_u_26[1] = character
						character = ScreenColour.behind(X_8.X, X_8.Y, capturedVar_u_26)
						X_8 = color_5
						local v_71 = ScreenColour.inverse(character)
						local value_18 = -self_3 * 10
						color_5 = X_8:Lerp(v_71, 1 - math.exp(value_18))
						AimDot.BackgroundColor3 = color_5
					end
				end

				if v_45 then
					local v_72 = flag_10 ~= nil
				else
					v_67 = v_45
				end

				local Visible = entryData[AimDotOutline]

				if Visible == nil then
					local v_73 = {}
					entryData[X_8] = v_73
				end

				if Visible.Visible ~= v_67 then
					Visible.Visible = v_67
					X_8.Visible = v_67
				end

				if v_45 and flag_10 then
					AimDotOutline.Position = v_70
					local background_color_2 = entryData[AimDotOutline]

					if background_color_2 == nil then
						local v_74 = {}
						entryData[v_70] = v_74
					end

					if background_color_2.BackgroundColor3 ~= flag_10 then
						background_color_2.BackgroundColor3 = v_45
						v_70.BackgroundColor3 = v_45
						return
					end
				end
			else
				AimDot.Visible = false
				v_45 = entryData[AimDotOutline]

				if v_45 == nil then
					local v_75 = {}
					entryData[v_49] = v_75
				end

				if v_45.Visible ~= false then
					v_45.Visible = false
					v_49.Visible = false
				end
			end
		end
	end
end
noticeTable.update = update

return noticeTable
