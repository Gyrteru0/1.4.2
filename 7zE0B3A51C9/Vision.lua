-- [[ game.StarterPlayer.StarterPlayerScripts.Client.Vision ]]
-- Decompiled with x2125.xyz
local AssetService = game:GetService("AssetService")
local Lighting = game:GetService("Lighting")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local SwordConfig = require(Shared.SwordConfig)
local Sounds = require(script.Parent.Sounds)
local UIState = require(script.Parent.UIState)
local JapaneseText = require(script.Parent.JapaneseText)
local Language = require(script.Parent.Language)
local NameStyle = require(script.Parent.NameStyle)
local ScreenScale = require(script.Parent.ScreenScale)
local t = Language.t
local color = Color3.fromRGB(245, 245, 245)
local color_2 = Color3.fromRGB(10, 10, 12)
local font = Font.new("rbxasset://fonts/families/JosefinSans.json", Enum.FontWeight.Light)
local font_2 = Font.new("rbxasset://fonts/families/JosefinSans.json", Enum.FontWeight.Regular)
local localPlayer = Players.LocalPlayer
local v_1 = {}
local v_u_2 = nil
local value = 0
local amount = 0
local amount_2 = 0
local flag = nil

local function eased(value_2: number, value_3: number, value_4: number) --[[ Line: 104 ]]
	local value_5 = value_2 + (value_3 - value_2) * value_4
	local flag_2 = value_3 - value_5

	if math.abs(flag_2) < 0.0001 then
		return value_3
	else
		return value_5
	end
end

local collection = {}
local Death = nil
local collectionTable = {}
local WritePixelsBuffer = nil
local Vignette_2 = nil
local amount_3 = 0
local entry = { 2.4, 1.02 }
local frame = nil
local v_u_3 = nil
local text = "ImageTransparency"
local text_2 = "ImageColor3"
local flag_3 = true
local UIScale = nil
local uiStyle = nil
local flag_4 = false
local flag_5 = nil
local character = nil
local value_6 = nil
local Killer = nil
local collectionState = {}
local config = nil

local function tween(param: userdata, param_2: number, param_3, param_4, param_5) --[[ Line: 134 ]]
	--[[
	Upvalues:
		[1] = TweenService
	--]]
	local v_4 = TweenService:Create(param, TweenInfo.new(param_2, param_4 or Enum.EasingStyle.Quad, param_5 or Enum.EasingDirection.Out), param_3)
	v_4:Play()
	return v_4
end

local function soundHere(param_6) --[[ Line: 141 ]]
	--[[
	Upvalues:
		[1] = Sounds
	--]]
	Sounds.flat(param_6, 0.9, 0.04)
end

local function buildVignette(param_7: userdata) --[[ Line: 150 ]]
	--[[
	Upvalues:
		[1] = AssetService
		[2] = WritePixelsBuffer
		[3] = collectionTable
	--]]
	local function v_5() --[[ Line: 151 ]]
		--[[
		Upvalues:
			[1] = AssetService
		--]]
		return AssetService:CreateEditableImage({
			nil,
			["Size"] = Vector2.new(256, 256)
		})
	end

	local flag_6, WritePixelsBuffer_3 = pcall(v_5)

	if flag_6 and WritePixelsBuffer_3 then
		local flag_7 = buffer.create(262144)

		for index = 0, 255 do
			for index_2 = 0, 255 do
				local value_7 = (index_2 + 0.5) / 256 * 2 - 1
				local value_8 = (index + 0.5) / 256 * 2 - 1
				local value_9 = value_7 * value_7 + value_8 * value_8
				local v_7 = (math.sqrt(value_9) - 0.4) / 0.85
				local value_10 = math.clamp(v_7, 0, 1)
				local v_8 = (index * 256 + index_2) * 4 + 3
				local v_9 = value_10 * value_10 * (3 - value_10 * 2) * 255 + 0.5
				local v_10 = math.floor(v_9)
				buffer.writeu8(flag_7, v_8, v_10)
			end
		end

		local WritePixelsBuffer_2 = WritePixelsBuffer_3.WritePixelsBuffer
		local zero = Vector2.zero
		local vector2 = Vector2.new(256, 256)

		if not pcall(WritePixelsBuffer_2, WritePixelsBuffer_3, zero, vector2, flag_7) then
			WritePixelsBuffer_3:Destroy()
			flag_6 = false
		end
	end

	if flag_6 and WritePixelsBuffer_3 then
		WritePixelsBuffer = WritePixelsBuffer_3
		local ilabel = Instance.new("ImageLabel")
		ilabel.BackgroundTransparency = 1
		ilabel.Size = UDim2.fromScale(1, 1)
		ilabel.ScaleType = Enum.ScaleType.Stretch
		ilabel.ImageContent = Content.fromObject(WritePixelsBuffer_3)
		ilabel.ImageTransparency = 1
		ilabel.Parent = param_7
		table.insert(collectionTable, {
			["UIGradient"] = nil,
			["Rotation"] = "ImageTransparency",
			["Item"] = ilabel
		})
	else
		for index_3, entry_2 in { true, false } do
			local frame_2 = Instance.new("Frame")
			frame_2.BackgroundColor3 = Color3.new(0, 0, 0)
			frame_2.BackgroundTransparency = 1
			frame_2.BorderSizePixel = 0
			frame_2.Position = UDim2.fromScale(0, entry_2 and 0 or 0.62)
			frame_2.Size = UDim2.fromScale(1, 0.38)
			local uiStyle_2 = Instance.new("UIGradient")
			uiStyle_2.Rotation = entry_2 and 90 or -90
			uiStyle_2.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.55, 0.65), NumberSequenceKeypoint.new(1, 1) })
			uiStyle_2.Parent = frame_2
			frame_2.Parent = param_7
			table.insert(collectionTable, {
				["UIGradient"] = nil,
				["Rotation"] = "BackgroundTransparency",
				["Item"] = frame_2
			})
		end
	end
end

local function showDeath(flag_8: boolean) --[[ Line: 201 ]]
	--[[
	Upvalues:
		[1] = flag_4
		[2] = flag_5
		[3] = collectionTable
		[4] = TweenService
		[5] = SwordConfig
		[6] = Sounds
		[7] = frame
		[8] = flag_3
		[9] = v_u_3
		[10] = text_2
		[11] = UIState
		[12] = Lighting
		[13] = color
		[14] = color_2
		[15] = text
		[16] = uiStyle
		[17] = UIScale
		[18] = collectionState
		[19] = config
	--]]
	if flag_8 == flag_4 then
		return
	else
		flag_4 = flag_8

		if flag_5 then
			flag_5:Cancel()
			flag_5 = nil
		end

		local v_11 = flag_8 and 1.4 or 0.6

		for index_4, collection_2 in collectionTable do
			local Item = collection_2.Item
			local v_12 = {
				[collection_2.Fade] = flag_8 and 0 or 1
			}
			TweenService:Create(Item, TweenInfo.new(v_11, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v_12):Play()
		end

		if flag_8 then
			Sounds.flat(SwordConfig.Sounds.Death, 0.9, 0.04)
			frame.BackgroundTransparency = 0.35
			TweenService:Create(frame, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
				["clamp"] = 1
			}):Play()
			local value_11 = flag_3 and 1 or 0.34 * workspace.CurrentCamera.ViewportSize.Y / 100
			local text_3 = text_2
			local color_3

			if UIState.Haunted == nil and Lighting:GetSunDirection().Y <= 0 then
				color_3 = color_2
			else
				color_3 = color
			end

			v_2[text_3] = color_3
			v_2[text] = 0.3
			uiStyle.Offset = Vector2.new(0, -0.6)
			UIScale.Scale = value_11 * 1.35
			v_u_3.Rotation = -3
			task.delay(0.25, function() --[[ Line: 231 ]]
				--[[
				Upvalues:
					[1] = flag_4
					[2] = uiStyle
					[3] = TweenService
					[4] = v_u_3
					[5] = UIScale
					[6] = value_11
					[7] = flag_5
				--]]
				if flag_4 then
					local v_13 = {
						nil,
						["Offset"] = Vector2.new(0, 0.55)
					}
					local easingStyle = Enum.EasingStyle.Sine
					local easingDirection = Enum.EasingDirection.InOut
					TweenService:Create(uiStyle, TweenInfo.new(0.75, easingStyle or Enum.EasingStyle.Quad, easingDirection or Enum.EasingDirection.Out), v_13):Play()
					TweenService:Create(v_u_3, TweenInfo.new(0.75, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
						["sqrt"] = 0
					}):Play()
					local state_table = {
						["writeu8"] = nil,
						["Scale"] = value_11
					}
					local Completed = TweenService:Create(UIScale, TweenInfo.new(0.6, Enum.EasingStyle.Quint or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), state_table)
					Completed:Play()
					Completed.Completed:Once(function() --[[ Line: 237 ]]
						--[[
						Upvalues:
							[1] = flag_4
							[2] = flag_5
							[3] = UIScale
							[4] = value_11
							[5] = TweenService
						--]]
						if flag_4 then
							local v_14 = {
								nil,
								["Scale"] = value_11 * 1.08
							}
							local v_15 = TweenService:Create(UIScale, TweenInfo.new(6, Enum.EasingStyle.Linear or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v_14)
							v_15:Play()
							flag_5 = v_15
						end
					end)
				end
			end)
			local v_16 = v_u_3[text_2]

			for index_5, collection_3 in collectionState do
				collection_3.TextTransparency = 1
				collection_3.TextColor3 = v_16
			end

			task.delay(1.1, function() --[[ Line: 249 ]]
				--[[
				Upvalues:
					[1] = config
					[2] = flag_4
					[3] = collectionState
					[4] = TweenService
				--]]
				local At = config

				if flag_4 and (At ~= nil and os.clock() - At.At <= 4) then
					for index_6, collection_4 in collectionState do
						collection_4.Text = At.Text[index_6] or ""
						local stateTableState = {
							["Enum"] = nil,
							["TextTransparency"] = index_6 == 2 and 0.05 or 0.3
						}
						TweenService:Create(collection_4, TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), stateTableState):Play()
					end
				end
			end)
		else
			config = nil
			local v_17 = {
				[text] = 1
			}
			TweenService:Create(v_u_3, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v_17):Play()

			for index_7, collection_5 in collectionState do
				TweenService:Create(collection_5, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					["BorderSizePixel"] = 1
				}):Play()
			end
		end
	end
end

local function onKilledBy(TheyKilledYou) --[[ Line: 269 ]]
	--[[
	Upvalues:
		[1] = t
		[2] = NameStyle
		[3] = config
	--]]
	if type(TheyKilledYou) == "table" then
		local Family = TheyKilledYou.Family

		if type(Family) == "string" then
			Family = TheyKilledYou.Family
		else
			Family = nil
		end

		local v_18 = TheyKilledYou.Given

		if type(v_18) == "string" then
			v_18 = TheyKilledYou.Given
		else
			v_18 = nil
		end

		local Shown = TheyKilledYou.Shown

		if type(Shown) == "string" then
			Shown = t(TheyKilledYou.Shown)
		else
			local v_19 = not Family and "" or Family .. (not v_18 and "" or " " .. v_18)
		end

		v_18 = TheyKilledYou.Username

		if type(v_18) == "string" then
			Shown = NameStyle.after(Shown, TheyKilledYou.Nickname, TheyKilledYou.Username)
		elseif Shown == "" then
			Shown = t("someone")
		end

		local TheyKilledYou_2 = type(TheyKilledYou.TheyKilledYou) ~= "number" and 1 or TheyKilledYou.TheyKilledYou
		local v_20 = t("YOU   {yours} : {theirs}   THEM", {
			["Vector2"] = nil,
			["CreateEditableImage"] = nil,
			["yours"] = type(TheyKilledYou.YouKilledThem) ~= "number" and 0 or TheyKilledYou.YouKilledThem,
			["theirs"] = TheyKilledYou_2
		})
		config = {
			["buffer"] = nil,
			["create"] = nil,
			["Text"] = { t("KILLED BY"), Shown, v_20 },
			["At"] = os.clock()
		}
	end
end

local function update(value_12: number) --[[ Line: 289 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = UIState
		[3] = value_6
		[4] = character
		[5] = SwordConfig
		[6] = Sounds
		[7] = value
		[8] = amount
		[9] = amount_2
		[10] = v_u_2
		[11] = flag
		[12] = Lighting
		[13] = collection
		[14] = showDeath
		[15] = Vignette_2
		[16] = amount_3
		[17] = entry
	--]]
	local character_2 = localPlayer.Character
	local v_21

	if character_2 then
		v_21 = character_2:FindFirstChildOfClass("Humanoid")
	else
		v_21 = character_2
	end

	local Playing = UIState.Playing

	if Playing then
		if character_2 == nil then
			local flag_9 = false
		else
			local v_22 = v_21 ~= nil
		end
	end

	if Playing then
		if v_21.Health <= 0 then
			v_21 = amount_7 == nil
		else
			v_21 = false
		end
	else
		v_21 = Playing
	end

	if v_21 then
		value_6 = value_6 or os.clock()
	else
		value_6 = nil
	end

	local Haunted = UIState.Haunted

	if v_21 then
		if Haunted == nil then
			local v_33 = false
		else
			local v_33 = os.clock() - value_6 < Haunted
		end
	else
		local v_33 = v_21
	end

	if v_33 then
		v_21 = false
	end

	if character_2 ~= character and (Playing and not v_21) then
		character = character_2
		Sounds.flat(SwordConfig.Sounds.Respawn, 0.9, 0.04)
	end

	local v_26 = UIState.Spectating or character_2

	if v_26 then
		local v_34 = v_26:GetAttribute("Blood")
	else
		local v_34 = v_26
	end

	if v_26 then
		v_26 = v_26:GetAttribute("BloodMax")
	end

	if type(v_34) == "number" then
		if type(v_26) ~= "number" or v_26 <= 0 then
			local Max = SwordConfig.Blood.Max
		end

		local value_13 = v_34 / v_26
		local v_34 = math.clamp(value_13, 0, 1)
	else
		local v_34 = 1
	end

	local value_13 = 0
	local amount_4 = 0
	local amount_5 = 0

	if v_21 then
		local v_31 = Haunted == nil and -2.15 or 0
		amount_5 = 0
		value_13 = -1
	elseif (Playing or amount_7) and not v_33 then
		local v_33 = 1 - v_34
		value_13 = -SwordConfig.Effects.InjuryDrain * v_33
		amount_4 = v_33 * 0.06
		amount_5 = v_33 * -0.03
	end

	local v_33 = -value_12 * (v_21 and 2.5 or 4)
	local v_34 = 1 - math.exp(v_33)
	v_33 = value
	local amount_6 = v_33 + (value_13 - v_33) * v_34
	v_33 = value_13 - amount_6

	if math.abs(v_33) >= 0.0001 then
		value_13 = amount_6
	end

	amount_6 = amount
	v_33 = amount_6 + (amount_4 - amount_6) * v_34
	amount_6 = amount_4 - v_33

	if math.abs(amount_6) < 0.0001 then
		v_33 = amount_4
	end

	amount_4 = amount_2
	amount_6 = amount_4 + (amount_5 - amount_4) * v_34
	v_34 = amount_5 - amount_6

	if math.abs(v_34) < 0.0001 then
		amount_6 = amount_5
	end

	if value_13 ~= value then
		value = value_13
		v_u_2.Saturation = value_13
	end

	if v_33 ~= amount then
		amount = v_33
		v_u_2.Contrast = v_33
	end

	if amount_6 ~= amount_2 then
		amount_2 = amount_6
		v_u_2.Brightness = amount_6
	end

	local gui = (value ~= 0 or amount ~= 0) and true or amount_2 ~= 0

	if gui ~= flag and not UIState.ImpactFrame then
		flag = gui
		v_u_2.Enabled = gui
	end

	if v_21 then
		for index_8, Enabled in Lighting:GetChildren() do
			if not Enabled:IsA("ColorCorrectionEffect") or (Enabled == v_u_2 or (Enabled.Name == "ImpactFrame" or not Enabled.Enabled)) then
				continue
			end

			Enabled.Enabled = false
			collection[Enabled] = true
		end
	elseif next(collection) then
		for index_9 in collection do
			index_9.Enabled = true
		end

		table.clear(collection)
	end

	showDeath(v_21)

	if Vignette_2 then
		v_33 = 0

		if Playing and (not v_21 and (amount_7 == nil and character_2)) then
			local PoiseBrokenUntil = character_2:GetAttribute("PoiseBrokenUntil")
			local Poise = character_2:GetAttribute("Poise")

			if type(PoiseBrokenUntil) == "number" and workspace:GetServerTimeNow() < PoiseBrokenUntil then
				v_33 = 1
			elseif type(Poise) == "number" then
				local value_14 = (0.5 - Poise / SwordConfig.Poise.Max) / 0.5
				v_33 = math.clamp(value_14, 0, 1) * 0.3
			end
		end

		local amount_7 = amount_3
		local value_15 = v_33 - amount_3
		local value_16 = -value_12 * (amount_3 < v_33 and 6 or 2.5)
		amount_3 = amount_7 + value_15 * (1 - math.exp(value_16))

		if v_33 >= 1 then
			v_33 = os.clock() * 7
			local v_35 = (math.sin(v_33) + 1) * 0.025
		else
			local amount_8 = 0
		end

		v_33 = entry[1] + (entry[2] - entry[1]) * amount_3 + amount_7
		gui.Size = UDim2.fromScale(v_33, v_33)
		v_33 = amount_3 * 1.4
		gui.ImageTransparency = 1 - math.clamp(v_33, 0, 1) * 0.94
		gui.Visible = amount_3 > 0.005
	end
end

local function start() --[[ Line: 393 ]]
	--[[
	Upvalues:
		[1] = v_u_2
		[2] = Lighting
		[3] = Death
		[4] = buildVignette
		[5] = WritePixelsBuffer
		[6] = entry
		[7] = localPlayer
		[8] = Vignette_2
		[9] = frame
		[10] = JapaneseText
		[11] = v_u_3
		[12] = text
		[13] = text_2
		[14] = flag_3
		[15] = UIScale
		[16] = uiStyle
		[17] = Killer
		[18] = ScreenScale
		[19] = font_2
		[20] = font
		[21] = collectionState
		[22] = ReplicatedStorage
		[23] = onKilledBy
		[24] = t
		[25] = config
		[26] = RunService
		[27] = update
	--]]
	v_u_2 = Instance.new("ColorCorrectionEffect")
	v_u_2.Name = "InjuryGrade"
	v_u_2.Parent = Lighting
	Death = Instance.new("ScreenGui")
	Death.Name = "Death"
	Death.IgnoreGuiInset = true
	Death.ScreenInsets = Enum.ScreenInsets.None
	Death.ClipToDeviceSafeArea = false
	Death.ResetOnSpawn = false
	Death.DisplayOrder = -1
	buildVignette(Death)

	if WritePixelsBuffer then
		local Weakened = Instance.new("ScreenGui")
		Weakened.Name = "Weakened"
		Weakened.IgnoreGuiInset = true
		Weakened.ScreenInsets = Enum.ScreenInsets.None
		Weakened.ClipToDeviceSafeArea = false
		Weakened.ResetOnSpawn = false
		Weakened.DisplayOrder = -2
		local Vignette = Instance.new("ImageLabel")
		Vignette.Name = "Vignette"
		Vignette.BackgroundTransparency = 1
		Vignette.AnchorPoint = Vector2.new(0.5, 0.5)
		Vignette.Position = UDim2.fromScale(0.5, 0.5)
		Vignette.Size = UDim2.fromScale(entry[1], entry[1])
		Vignette.ScaleType = Enum.ScaleType.Stretch
		Vignette.ImageContent = Content.fromObject(WritePixelsBuffer)
		Vignette.ImageTransparency = 1
		Vignette.Visible = false
		Vignette.Parent = Weakened
		Weakened.Parent = localPlayer:WaitForChild("PlayerGui")
		Vignette_2 = Vignette
	end

	frame = Instance.new("Frame")
	frame.Size = UDim2.fromScale(1, 1)
	frame.BackgroundColor3 = Color3.fromRGB(150, 20, 24)
	frame.BackgroundTransparency = 1
	frame.BorderSizePixel = 0
	frame.ZIndex = 3
	frame.Parent = Death
	local flag_10 = JapaneseText.build("Death", Color3.new(1, 1, 1))

	if flag_10 then
		local ilabel_2 = Instance.new("ImageLabel")
		ilabel_2.ImageContent = Content.fromObject(flag_10)
		ilabel_2.ImageTransparency = 1
		ilabel_2.ScaleType = Enum.ScaleType.Fit
		ilabel_2.SizeConstraint = Enum.SizeConstraint.RelativeYY
		local X = JapaneseText.sizeOf("Death")
		ilabel_2.Size = UDim2.fromScale(0.34 * X.X / X.Y, 0.34)
		v_u_3 = ilabel_2
	else
		local label = Instance.new("TextLabel")
		label.Size = UDim2.fromOffset(120, 120)
		label.Text = "死"
		label.TextSize = 100
		label.TextStrokeTransparency = 1
		label.TextTransparency = 1
		label.FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Bold)
		v_u_3 = label
		text = "TextTransparency"
		text_2 = "TextColor3"
		flag_3 = false
	end

	v_u_3.BackgroundTransparency = 1
	v_u_3.AnchorPoint = Vector2.new(0.5, 0.5)
	v_u_3.Position = UDim2.fromScale(0.5, 0.5)
	v_u_3.ZIndex = 2
	UIScale = Instance.new("UIScale")
	UIScale.Parent = v_u_3
	uiStyle = Instance.new("UIGradient")
	uiStyle.Rotation = 90
	uiStyle.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0),
		NumberSequenceKeypoint.new(0.46, 0),
		NumberSequenceKeypoint.new(0.54, 1),
		NumberSequenceKeypoint.new(1, 1)
	})
	uiStyle.Offset = Vector2.new(0, -0.6)
	uiStyle.Parent = v_u_3
	v_u_3.Parent = Death
	Killer = Instance.new("Frame")
	Killer.Name = "Killer"
	Killer.BackgroundTransparency = 1
	Killer.AnchorPoint = Vector2.new(0.5, 0)
	Killer.Position = UDim2.fromScale(0.5, 0.7108)
	Killer.Size = UDim2.fromOffset(900, 110)
	Killer.ZIndex = 2
	ScreenScale.apply(Killer)
	Killer.Parent = Death

	for index_10, entryTable in {
		{ 16, font_2, 0 },
		{ 40, font, 22 },
		{ 17, font_2, 70 }
	} do
		local label_2 = Instance.new("TextLabel")
		label_2.BackgroundTransparency = 1
		label_2.Size = UDim2.new(1, 0, 0, entryTable[1] + 6)
		label_2.Position = UDim2.fromOffset(0, entryTable[3])
		label_2.FontFace = entryTable[2]
		label_2.TextSize = entryTable[1]
		label_2.TextTransparency = 1
		label_2.Text = ""
		label_2.ZIndex = 2
		label_2.Parent = Killer
		collectionState[index_10] = label_2
	end

	Death.Parent = localPlayer:WaitForChild("PlayerGui")
	task.spawn(function() --[[ Line: 510 ]]
		--[[
		Upvalues:
			[1] = ReplicatedStorage
			[2] = onKilledBy
			[3] = localPlayer
			[4] = t
			[5] = config
		--]]
		local Remotes = ReplicatedStorage:WaitForChild("Remotes")
		Remotes:WaitForChild("KilledBy").OnClientEvent:Connect(onKilledBy)
		Remotes:WaitForChild("Combat").OnClientEvent:Connect(function(arguments, Killer_2) --[[ Line: 515 ]]
			--[[
			Upvalues:
				[1] = localPlayer
				[2] = t
				[3] = config
			--]]
			if arguments == "BledOut" and (type(Killer_2) == "table" and (Killer_2.Victim == localPlayer.Character and Killer_2.Killer == nil)) then
				local v_36

				if Killer_2.Cause == "River" then
					v_36 = t("You fell in the river")
				elseif Killer_2.Cause == "Tornado" then
					v_36 = t("The tornado threw you")
				elseif Killer_2.Cause == "Paranormal" then
					v_36 = t("Killed by the paranormal")
				else
					v_36 = t("You bled out")
				end

				config = {
					["soundHere"] = nil,
					["Size"] = nil,
					["Text"] = { "", v_36, "" },
					["At"] = os.clock()
				}
			end
		end)
	end)
	RunService.RenderStepped:Connect(update)
end
v_1.start = start

return v_1
