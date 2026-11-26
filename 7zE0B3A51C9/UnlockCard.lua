-- [[ game.StarterPlayer.StarterPlayerScripts.Client.UnlockCard ]]
-- Decompiled with x2125.xyz
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Outfits = require(Shared.Outfits)
local DrawStyles = require(Shared.DrawStyles)
local Ghost = require(Shared.Ghost)
local Lang = require(Shared.Lang)
local ItemIcon = require(script.Parent.ItemIcon)
local Language = require(script.Parent.Language)
local ScreenScale = require(script.Parent.ScreenScale)
local mark = Lang.mark
local t = Language.t
local vector2 = Vector2.new(360, 112)
local vector2_2 = Vector2.new(29, 36)
local color = Color3.fromRGB(26, 24, 22)
local color_2 = Color3.fromRGB(96, 92, 86)
local color_3 = Color3.fromRGB(245, 242, 235)
local font = Font.new("rbxasset://fonts/families/JosefinSans.json", Enum.FontWeight.Light)
local font_2 = Font.new("rbxasset://fonts/families/JosefinSans.json", Enum.FontWeight.SemiBold)
local font_3 = Font.new("rbxasset://fonts/families/JosefinSans.json", Enum.FontWeight.Regular)
local state_table = {
	["item"] = nil,
	["Frame"] = nil,
	["Card"] = nil,
	["Vector2"] = nil,
	["AnchorPoint"] = nil,
	["X"] = nil,
	["Y"] = nil,
	["BackgroundColor3"] = nil,
	["BorderSizePixel"] = nil,
	["Color3"] = nil,
	["Hair"] = mark("A new hair. Wear it on the character screen."),
	["HairColour"] = mark("A new hair colour. Wear it on the character screen."),
	["Outfit"] = mark("A new outfit. Wear it on the character screen."),
	["Accessory"] = mark("A new accessory. Wear it on the character screen."),
	["Face"] = mark("A new face. Wear it on the character screen."),
	["Sword"] = mark("A new weapon skin. Wear it on the character screen."),
	["Blood"] = mark("A new blood skin. Wear it on the character screen."),
	["Effect"] = mark("A new weapon effect. Wear it on the character screen."),
	["DrawStyle"] = mark("A new draw style. Pick it on the character screen\'s LOADOUT page."),
	["Weapon"] = mark("A new weapon. Pick it on the character screen\'s LOADOUT page.")
}
local capturedVar_u_1 = mark("A new look. Wear it on the character screen.")
local localPlayer = Players.LocalPlayer
local showTable = {}
local UnlockCard = nil
local flag = {}
local flag_2 = false

local function text_2(param: userdata, text: string, value: number, param_2: userdata, textColor: userdata, param_3: number, param_4: number, param_5: number) --[[ Line: 72 ]]
	local label = Instance.new("TextLabel")
	label.BackgroundTransparency = 1
	label.Position = UDim2.fromOffset(param_3, param_4)
	label.Size = UDim2.fromOffset(param_5, value + 6)
	label.FontFace = param_2
	label.TextSize = value
	label.TextColor3 = textColor
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.Text = text
	label.Parent = param
	return label
end

local function showNext() --[[ Line: 86 ]]
	--[[
	Upvalues:
		[1] = flag_2
		[2] = flag
		[3] = Outfits
		[4] = DrawStyles
		[5] = Ghost
		[6] = showNext
		[7] = vector2
		[8] = color_3
		[9] = ItemIcon
		[10] = text_2
		[11] = Language
		[12] = t
		[13] = font_2
		[14] = color_2
		[15] = font
		[16] = color
		[17] = vector2_2
		[18] = state_table
		[19] = capturedVar_u_1
		[20] = font_3
		[21] = TweenService
		[22] = UnlockCard
	--]]
	if flag_2 or #flag == 0 then
		return
	else
		local flag_3 = table.remove(flag, 1)
		local v_2 = Outfits.byKey(flag_3)
		local Swords

		if string.sub(flag_3, 1, 10) == "DrawStyle." then
			Swords = DrawStyles.get((string.sub(flag_3, 11)))
		else
			Swords = nil
		end

		local Kind = Swords and {
			["TextColor3"] = "DrawStyle",
			["TextXAlignment"] = nil,
			["Left"] = nil,
			["Text"] = nil,
			["Parent"] = nil,
			["Key"] = Swords.Key,
			["Name"] = Swords.Name,
			["Swords"] = Swords.Swords,
			["Weapon"] = Swords.Weapon
		} or v_2

		if Kind == nil then
			Kind = Ghost.item(flag_3)
		end

		if Kind == nil then
			showNext()
		else
			flag_2 = true
			local Card = Instance.new("Frame")
			Card.Name = "Card"
			Card.AnchorPoint = Vector2.new(0.5, 0)
			Card.Position = UDim2.new(0.5, 0, 0, 150)
			Card.Size = UDim2.fromOffset(vector2.X, vector2.Y)
			Card.BackgroundColor3 = color_3
			Card.BorderSizePixel = 0
			local frame = Instance.new("Frame")
			frame.BackgroundColor3 = Color3.fromRGB(40, 38, 36)
			frame.BorderSizePixel = 0
			frame.Position = UDim2.fromOffset(12, 12)
			frame.Size = UDim2.fromOffset(vector2.Y - 24, vector2.Y - 24)
			frame.Parent = Card
			local itemIcon = ItemIcon.new(Kind, frame, UDim2.fromScale(1, 1))
			local value_2 = vector2.Y + 2
			local v_3 = vector2.X - value_2 - 12
			local collection = {}
			local v_4 = text_2(Card, Language.spaced(t("UNLOCKED")), 13, font_2, color_2, value_2, 12, v_3)
			local v_5 = text_2(Card, t(Kind.Name), 26, font, color, value_2, vector2_2.X, v_3)
			local Use

			if Kind.Kind == "Item" then
				Use = Kind.Use
			else
				Use = state_table[Kind.Kind == "DrawStyle" and DrawStyles.isWeapon(Kind.Key) and "Weapon" or (Kind.Kind or "")] or capturedVar_u_1
			end

			__set_list(collection, 1, {v_4, v_5, (text_2(Card, t(Use), 13, font_3, color_2, value_2, 66, v_3))})
			v_1.Size = UDim2.fromOffset(v_3, vector2_2.Y)
			v_1.TextWrapped = true
			v_1.TextScaled = true
			local UITextSizeConstraint = Instance.new("UITextSizeConstraint")
			UITextSizeConstraint.MaxTextSize = 26
			UITextSizeConstraint.Parent = collection[2]
			collection[3].TextWrapped = true
			collection[3].TextYAlignment = Enum.TextYAlignment.Top
			collection[3].Size = UDim2.fromOffset(v_3, 36)
			local NumberValue = Instance.new("NumberValue")
			NumberValue.Value = 1
			NumberValue.Changed:Connect(itemIcon.setFade)

			local function fade(param_6: number) --[[ Line: 143 ]]
				--[[
				Upvalues:
					[1] = TweenService
					[2] = Card
					[3] = frame
					[4] = NumberValue
					[5] = collection
				--]]
				local tweenInfo = TweenInfo.new(0.4)
				TweenService:Create(Card, tweenInfo, {
					["BackgroundTransparency"] = nil,
					["BackgroundTransparency"] = param_6
				}):Play()
				TweenService:Create(frame, tweenInfo, {
					["BackgroundTransparency"] = nil,
					["BackgroundTransparency"] = param_6
				}):Play()
				TweenService:Create(NumberValue, tweenInfo, {
					["Size"] = nil,
					["Value"] = param_6
				}):Play()

				for index, collection_2 in collection do
					TweenService:Create(collection_2, tweenInfo, {
						["TextSize"] = nil,
						["TextTransparency"] = param_6
					}):Play()
				end
			end

			Card.BackgroundTransparency = 1
			frame.BackgroundTransparency = 1
			itemIcon.setFade(1)

			for index_2, collection_3 in collection do
				collection_3.TextTransparency = 1
			end

			Card.Parent = UnlockCard
			fade(0)
			task.delay(4, function() --[[ Line: 160 ]]
				--[[
				Upvalues:
					[1] = fade
					[2] = Card
					[3] = NumberValue
					[4] = flag_2
					[5] = showNext
				--]]
				fade(1)
				task.wait(0.4)
				Card:Destroy()
				NumberValue:Destroy()
				flag_2 = false
				showNext()
			end)
		end
	end
end

local function show(self: string) --[[ Line: 171 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = showNext
	--]]
	table.insert(flag, self)
	showNext()
end
showTable.show = show

local function start() --[[ Line: 176 ]]
	--[[
	Upvalues:
		[1] = UnlockCard
		[2] = ScreenScale
		[3] = localPlayer
		[4] = ReplicatedStorage
		[5] = showTable
		[6] = RunService
	--]]
	UnlockCard = Instance.new("ScreenGui")
	UnlockCard.Name = "UnlockCard"
	UnlockCard.ResetOnSpawn = false
	UnlockCard.IgnoreGuiInset = true
	UnlockCard.DisplayOrder = 49
	ScreenScale.apply(UnlockCard)
	UnlockCard.Parent = localPlayer:WaitForChild("PlayerGui")
	task.spawn(function() --[[ Line: 184 ]]
		--[[
		Upvalues:
			[1] = ReplicatedStorage
			[2] = showTable
		--]]
		ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Progress").OnClientEvent:Connect(function(arguments: string, flag_4) --[[ Line: 186 ]]
			--[[
			Upvalues:
				[1] = showTable
			--]]
			if arguments == "Unlocked" and type(flag_4) == "string" then
				showTable.show(flag_4)
			end
		end)
	end)

	if RunService:IsStudio() then
		local StudioUnlockInput = Instance.new("BindableFunction")
		StudioUnlockInput.Name = "StudioUnlockInput"

		local function OnInvoke(self_2: string) --[[ Line: 195 ]]
			--[[
			Upvalues:
				[1] = showTable
			--]]
			showTable.show(self_2)
			return true
		end
		StudioUnlockInput.OnInvoke = OnInvoke

		StudioUnlockInput.Parent = ReplicatedStorage
	end
end
showTable.start = start

return showTable
