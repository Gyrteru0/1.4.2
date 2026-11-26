-- [[ game.StarterPlayer.StarterPlayerScripts.Client.Shop ]]
-- Decompiled with x2125.xyz
local GuiService = game:GetService("GuiService")
local HttpService = game:GetService("HttpService")
local MarketplaceService = game:GetService("MarketplaceService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Appearance = require(Shared.Appearance)
local DrawStyles = require(Shared.DrawStyles)
local Economy = require(Shared.Economy)
local Outfits = require(Shared.Outfits)
local Names = require(Shared.Names)
local Shop = require(Shared.Shop)
local Shamisen = require(Shared.Shamisen)
local Lang = require(Shared.Lang)
local Ambience = require(script.Parent.Ambience)
local ConfirmBox = require(script.Parent.ConfirmBox)
local DayNight = require(script.Parent.DayNight)
local InputMode = require(script.Parent.InputMode)
local ItemIcon = require(script.Parent.ItemIcon)
local Keybinds = require(script.Parent.Keybinds)
local Language = require(script.Parent.Language)
local Loading = require(script.Parent.Loading)
local Market = require(script.Parent.Market)
local MenuScroll = require(script.Parent.MenuScroll)
local NewDots = require(script.Parent.NewDots)
local ScreenScale = require(script.Parent.ScreenScale)
local ShopPreview = require(script.Parent.ShopPreview)
local Sounds = require(script.Parent.Sounds)
local Weather = require(script.Parent.Weather)
local vector2 = Vector2.new(84, 96)
local state_table = {
	["showPicked"] = "Face",
	["Quests"] = "Upper",
	["runningEvent"] = "Upper",
	["Instance"] = "Upper",
	["new"] = "Body"
}
local color = Color3.fromRGB(26, 24, 22)
local color_2 = Color3.fromRGB(96, 92, 86)
local color_3 = Color3.fromRGB(245, 242, 235)
local color_4 = Color3.fromRGB(188, 34, 40)
local font = Font.new("rbxasset://fonts/families/JosefinSans.json", Enum.FontWeight.Light)
local font_2 = Font.new("rbxasset://fonts/families/JosefinSans.json", Enum.FontWeight.Regular)
local font_3 = Font.new("rbxasset://fonts/families/JosefinSans.json", Enum.FontWeight.SemiBold)
local mark = Lang.mark
local t = Language.t
local collection = {
	{
		["Fill"] = "Items",
		["shade"] = nil,
		["TweenInfo"] = 104,
		["Word"] = mark("ITEMS")
	},
	{
		["Fill"] = "Boosts",
		["shade"] = nil,
		["TweenInfo"] = 250,
		["Word"] = mark("BOOSTS & SPINS")
	}
}
local stateTableState = {
	["Quests"] = nil,
	["runningEvent"] = nil,
	["new"] = nil,
	["Instance"] = nil,
	["showPicked"] = nil,
	["Hair"] = mark("HAIR"),
	["HairColour"] = mark("HAIR COLOUR"),
	["Outfit"] = mark("OUTFIT"),
	["Accessory"] = mark("ACCESSORY"),
	["Face"] = mark("FACE")
}
local closeTable = {}
local Shop_2 = nil
local flag = false
local amount = 0
local amount_2 = 600
local amount_3 = 124
local param = nil
local stateTableData = nil
local Chosen_2 = nil
local entry = {}
local param_2 = "Items"

local function callback() --[[ Line: 218 ]]
	return {}
end

local function callback_2() --[[ Line: 221 ]] end

local function callback_3() --[[ Line: 222 ]] end

local function v_u_1() --[[ Line: 223 ]] end

local function callback_4() --[[ Line: 224 ]] end

local shopPreview = nil
local entryTable = {}
local entryState = {}

local function number(param_3: string) --[[ Line: 229 ]]
	--[[
	Upvalues:
		[1] = UserId
	--]]
	local v_2 = UserId:GetAttribute(param_3)
	return type(v_2) ~= "number" and 0 or v_2
end

local function restricted() --[[ Line: 236 ]]
	--[[
	Upvalues:
		[1] = UserId
	--]]
	return UserId:GetAttribute("PaidRandomRestricted") ~= false
end

local function ryoScale() --[[ Line: 242 ]]
	--[[
	Upvalues:
		[1] = Economy
		[2] = UserId
	--]]
	return Economy.ryoScale(function(param_4: string) --[[ Line: 243 ]]
		--[[
		Upvalues:
			[1] = UserId
		--]]
		return UserId:GetAttribute(param_4) == true
	end)
end

local function grouped(value: number) --[[ Line: 250 ]]
	local v_3 = value + 0.5
	local v_4 = math.floor(v_3)
	local v_5 = tostring(v_4)
	v_4 = string.reverse((string.gsub(string.reverse(v_5), "(%d%d%d)", "%1,")))
	return string.gsub(v_4, "^,", "")
end

local function owned() --[[ Line: 256 ]]
	--[[
	Upvalues:
		[1] = UserId
		[2] = HttpService
	--]]
	local v_6 = UserId:GetAttribute("Owned")
	local JSONDecode = type(v_6) ~= "string" and "{}" or v_6
	local v_7
	v_6, v_7 = pcall(HttpService.JSONDecode, HttpService, JSONDecode)
	return (not v_6 or type(v_7) ~= "table") and {} or v_7
end

local stateTableTable = {
	["task"] = nil,
	["spawn"] = nil,
	["Look"] = Outfits.DEFAULT,
	["Colours"] = Appearance.defaults(Players.LocalPlayer.UserId)
}

local function fetchMe() --[[ Line: 265 ]]
	--[[
	Upvalues:
		[1] = ReplicatedStorage
		[2] = stateTableTable
	--]]
	local v_8 = ReplicatedStorage:FindFirstChild("Remotes")

	if v_8 then
		v_8 = v_8:FindFirstChild("Identity")
	end

	if v_8 ~= nil and v_8:IsA("RemoteFunction") then
		local v_9, v_10 = pcall(v_8.InvokeServer, v_8, "Get")

		if v_9 and type(v_10) == "table" then
			v_9 = v_10.Look

			if type(v_9) == "table" then
				stateTableTable.Look = v_10.Look
			end

			v_9 = v_10.Colours

			if type(v_9) == "table" then
				stateTableTable.Colours = v_10.Colours
			end
		end
	end
end

local function showPicked(Style, param_5: boolean?) --[[ Line: 284 ]]
	--[[
	Upvalues:
		[1] = shopPreview
		[2] = stateTableTable
		[3] = Market
		[4] = state_table
	--]]
	local Item = Style.Item
	local flag_2

	if Style.Pass == nil then
		flag_2 = false
	else
		flag_2 = Style.Pass.Key == "Shamisen"
	end

	shopPreview.show({
		nil,
		["restricted"] = nil,
		["ryoScale"] = nil,
		["math"] = nil,
		["number"] = nil,
		["Item"] = Item,
		["Look"] = stateTableTable.Look,
		["Colours"] = stateTableTable.Colours,
		["Style"] = Style.Style,
		["Shamisen"] = flag_2
	})
	local v_11

	if Item then
		v_11 = state_table[Item.Kind] or "Body"
	else
		v_11 = flag_2 and "Kneel" or "Body"
	end

	Market.focus(v_11, param_5)
end

local function runningEvent() --[[ Line: 292 ]]
	--[[
	Upvalues:
		[1] = UserId
		[2] = HttpService
	--]]
	local v_12 = UserId:GetAttribute("Quests")
	local JSONDecode_2 = type(v_12) ~= "string" and "{}" or v_12
	local Event_2
	v_12, Event_2 = pcall(HttpService.JSONDecode, HttpService, JSONDecode_2)

	if v_12 and type(Event_2) == "table" then
		v_12 = Event_2.Event

		if type(v_12) == "table" then
			return Event_2.Event.Key
		end
	end

	return nil
end

local function text_2(param_6: userdata, text: string, value_2: number, param_7: userdata, textColor: userdata, param_8: number, param_9: number, flag_3: number?, param_10: number?) --[[ Line: 300 ]]
	local label = Instance.new("TextLabel")
	label.BackgroundTransparency = 1
	label.Position = UDim2.fromOffset(param_8, param_9)
	local uDim2

	if flag_3 then
		uDim2 = UDim2.fromOffset(flag_3, param_10 or value_2 + 6)
	else
		uDim2 = UDim2.new(1, -param_8, 0, param_10 or value_2 + 6)
	end

	label.Size = uDim2
	label.FontFace = param_7
	label.TextSize = value_2
	label.TextColor3 = textColor
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.TextYAlignment = Enum.TextYAlignment.Top
	label.TextWrapped = param_10 ~= nil
	label.Text = text
	label.Parent = param_6
	return label
end

local function button_2(param_11: userdata, param_12: string, flag_4: string, X: userdata) --[[ Line: 317 ]]
	--[[
	Upvalues:
		[1] = color_4
		[2] = color_3
		[3] = font_3
		[4] = color
		[5] = TweenService
	--]]
	local button = Instance.new("TextButton")
	button.Name = param_12
	button.AutoButtonColor = false
	local color_5

	if flag_4 == "Fill" then
		color_5 = color_4
	else
		color_5 = color_3
	end

	button.BackgroundColor3 = color_5
	button.BackgroundTransparency = flag_4 == "Fill" and 0 or 1
	button.BorderSizePixel = 0
	button.Size = UDim2.fromOffset(X.X, X.Y)
	button.FontFace = font_3
	button.TextSize = 15
	local color_6

	if flag_4 == "Fill" then
		color_6 = color_3
	else
		color_6 = color
	end

	button.TextColor3 = color_6
	button.Text = ""
	local uiStyle = Instance.new("UIStroke")
	uiStyle.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	local color_7

	if flag_4 == "Fill" then
		color_7 = color_4
	else
		color_7 = color
	end

	uiStyle.Color = color_7
	uiStyle.Thickness = 1
	uiStyle.Parent = button

	local function shade(value_3: boolean) --[[ Line: 335 ]]
		--[[
		Upvalues:
			[1] = flag_4
			[2] = button
		--]]
		return flag_4 ~= "Fill" and (value_3 and 0.9 or 1) or (button:GetAttribute("Dim") and 0.5 or 0) + (value_3 and 0.12 or 0)
	end

	button.MouseEnter:Connect(function() --[[ Line: 341 ]]
		--[[
		Upvalues:
			[1] = TweenService
			[2] = button
			[3] = flag_4
		--]]
		TweenService:Create(button, TweenInfo.new(0.12), {
			["PaidRandomRestricted"] = nil,
			["BackgroundTransparency"] = flag_4 ~= "Fill" and 0.9 or (button:GetAttribute("Dim") and 0.5 or 0) + 0.12
		}):Play()
	end)
	button.MouseLeave:Connect(function() --[[ Line: 344 ]]
		--[[
		Upvalues:
			[1] = TweenService
			[2] = button
			[3] = flag_4
		--]]
		TweenService:Create(button, TweenInfo.new(0.12), {
			["PaidRandomRestricted"] = nil,
			["BackgroundTransparency"] = flag_4 ~= "Fill" and 1 or (button:GetAttribute("Dim") and 0.5 or 0) + 0
		}):Play()
	end)
	button:GetAttributeChangedSignal("Dim"):Connect(function() --[[ Line: 347 ]]
		--[[
		Upvalues:
			[1] = button
			[2] = flag_4
		--]]
		button.BackgroundTransparency = flag_4 ~= "Fill" and 1 or (button:GetAttribute("Dim") and 0.5 or 0) + 0
	end)
	button.Parent = param_11
	return button
end

local function askPrice(flag_5: string, flag_6: number, flag_7) --[[ Line: 355 ]]
	--[[
	Upvalues:
		[1] = entryTable
		[2] = MarketplaceService
		[3] = entryState
		[4] = callback_3
	--]]
	if flag_6 ~= 0 and not entryTable[flag_5] then
		entryTable[flag_5] = -1
		task.spawn(function() --[[ Line: 360 ]]
			--[[
			Upvalues:
				[1] = MarketplaceService
				[2] = flag_6
				[3] = flag_7
				[4] = entryState
				[5] = flag_5
				[6] = entryTable
				[7] = callback_3
			--]]
			local v_14, v_15 = pcall(MarketplaceService.GetProductInfo, MarketplaceService, flag_6, flag_7)

			if v_14 and type(v_15) == "table" then
				if flag_7 == Enum.InfoType.GamePass then
					v_14 = entryState
					local flag_8 = flag_5

					if v_15.IsForSale == true then
						local flag_9 = type(v_15.PriceInRobux) == "number"
					else
						local flag_9 = false
					end

					v_14[flag_8] = flag_9
				end

				v_14 = v_15.PriceInRobux

				if type(v_14) == "number" then
					entryTable[flag_5] = v_15.PriceInRobux
				end
			end

			callback_3()
		end)
	end
end

local function robuxWords(Product) --[[ Line: 375 ]]
	--[[
	Upvalues:
		[1] = t
		[2] = entryTable
		[3] = MarketplaceService
		[4] = entryState
		[5] = callback_3
	--]]
	if Product.Pass then
		local Id = Product.Pass.Id

		if Id == 0 then
			return t("Not on sale yet")
		else
			local flag_10 = "Pass." .. Id
			local infoType = Enum.InfoType.GamePass

			if Id ~= 0 and not entryTable[flag_10] then
				entryTable[flag_10] = -1
				task.spawn(function() --[[ Line: 360 ]]
					--[[
					Upvalues:
						[1] = MarketplaceService
						[2] = Id
						[3] = infoType
						[4] = entryState
						[5] = flag_10
						[6] = entryTable
						[7] = callback_3
					--]]
					local v_16, v_17 = pcall(MarketplaceService.GetProductInfo, MarketplaceService, Id, infoType)

					if v_16 and type(v_17) == "table" then
						if infoType == Enum.InfoType.GamePass then
							v_16 = entryState
							local flag_11 = flag_10

							if v_17.IsForSale == true then
								local flag_12 = type(v_17.PriceInRobux) == "number"
							else
								local flag_12 = false
							end

							v_16[flag_11] = flag_12
						end

						v_16 = v_17.PriceInRobux

						if type(v_16) == "number" then
							entryTable[flag_10] = v_17.PriceInRobux
						end
					end

					callback_3()
				end)
			end

			local flag_13 = entryTable[flag_10]

			if entryState[flag_10] and (flag_13 and flag_13 >= 0) then
				return flag_13 .. " R$"
			else
				return entryState[flag_10] ~= false and "· · ·" or t("Not on sale yet")
			end
		end
	else
		local Product_2 = Product.Product or 0

		if Product_2 == 0 then
			return t("Not on sale yet")
		end

		local flag_14 = "Product." .. Product_2
		local infoType_2 = Enum.InfoType.Product

		if Product_2 ~= 0 and not entryTable[flag_14] then
			entryTable[flag_14] = -1
			task.spawn(function() --[[ Line: 360 ]]
				--[[
				Upvalues:
					[1] = MarketplaceService
					[2] = Product_2
					[3] = infoType_2
					[4] = entryState
					[5] = flag_14
					[6] = entryTable
					[7] = callback_3
				--]]
				local v_18, v_19 = pcall(MarketplaceService.GetProductInfo, MarketplaceService, Product_2, infoType_2)

				if v_18 and type(v_19) == "table" then
					if infoType_2 == Enum.InfoType.GamePass then
						v_18 = entryState
						local flag_15 = flag_14

						if v_19.IsForSale == true then
							local flag_16 = type(v_19.PriceInRobux) == "number"
						else
							local flag_16 = false
						end

						v_18[flag_15] = flag_16
					end

					v_18 = v_19.PriceInRobux

					if type(v_18) == "number" then
						entryTable[flag_14] = v_19.PriceInRobux
					end
				end

				callback_3()
			end)
		end

		local v_20 = entryTable[flag_14]
		return ((not v_20 or v_20 < 0) and (Product.Price or 0) or v_20) .. " R$"
	end
end

local function holdScene() --[[ Line: 397 ]]
	--[[
	Upvalues:
		[1] = stateTableData
		[2] = DayNight
		[3] = Weather
		[4] = Ambience
		[5] = Sounds
	--]]
	stateTableData = {
		nil,
		["GetAttribute"] = nil,
		["type"] = nil,
		["number"] = nil,
		["Hour"] = DayNight.heldHour(),
		["Calm"] = Weather.isCalm(),
		["Hidden"] = Ambience.isHidden(),
		["Wind"] = Sounds.windScaleNow()
	}
	DayNight.hold(17.75)
	Weather.calm(true)
	Ambience.hide(true)
	Sounds.setWindScale(0.4, 0.6)
end

local function releaseScene() --[[ Line: 405 ]]
	--[[
	Upvalues:
		[1] = stateTableData
		[2] = DayNight
		[3] = Weather
		[4] = Ambience
		[5] = Sounds
	--]]
	local HiddenTable = stateTableData
	stateTableData = nil

	if HiddenTable ~= nil then
		DayNight.hold(HiddenTable.Hour)
		Weather.calm(HiddenTable.Calm)
		Ambience.hide(HiddenTable.Hidden)
		Sounds.setWindScale(HiddenTable.Wind, 0.6)
	end
end

local function frameMarket() --[[ Line: 420 ]]
	--[[
	Upvalues:
		[1] = ScreenScale
		[2] = Market
		[3] = amount_2
		[4] = amount_3
	--]]
	local camera = workspace.CurrentCamera

	if camera ~= nil and camera.ViewportSize.Y >= 1 then
		local ViewportSize = ScreenScale.get()
		local value_4 = math.max(ViewportSize, 0.01)
		ViewportSize = camera.ViewportSize
		local v_21 = ViewportSize.X / ViewportSize.Y
		local state_table_2 = {
			["gsub"] = nil,
			["(%d%d%d)"] = 1,
			["^,"] = 0,
			["grouped"] = nil
		}
		local v_22 = (amount_2 + 35) * value_4 / ViewportSize.X
		state_table_2.Left = math.clamp(v_22, 0, 0.8)
		v_22 = 1 - (amount_3 + 16 + 6) * value_4 / ViewportSize.Y
		state_table_2.Bottom = math.clamp(v_22, 0.3, 1)
		Market.frameFor(v_21, state_table_2)
	end
end

local function isOpen() --[[ Line: 435 ]]
	--[[
	Upvalues:
		[1] = flag
	--]]
	return flag
end
closeTable.isOpen = isOpen

local function ownsCamera() --[[ Line: 439 ]]
	--[[
	Upvalues:
		[1] = flag
	--]]
	return flag
end
closeTable.ownsCamera = ownsCamera

local function update(self: number) --[[ Line: 444 ]]
	--[[
	Upvalues:
		[1] = amount
		[2] = Market
		[3] = InputMode
		[4] = shopPreview
	--]]
	amount = amount + self
	local v_23 = workspace.CurrentCamera
	v_23.CameraType = Enum.CameraType.Scriptable
	local flag_17, X_2 = Market.cameraFrame(amount, self)
	v_23.CFrame = flag_17
	v_23.FieldOfView = X_2

	if InputMode.isGamepad() then
		X_2 = require(script.Parent.Gamepad).push()
		flag_17 = math.abs(X_2.X)
		v_23 = X_2.Y

		if math.abs(v_23) < flag_17 then
			shopPreview.turn(X_2.X * 2.6 * self)
		end
	end

	shopPreview.update(self)
end
closeTable.update = update

local function open(self_2: ((...any) -> ...any)?, callback_5: ((...any) -> ...any)?) --[[ Line: 466 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = param
		[3] = Loading
		[4] = holdScene
		[5] = Market
		[6] = fetchMe
		[7] = amount
		[8] = Shop_2
		[9] = v_u_1
		[10] = callback_3
		[11] = callback_4
		[12] = Chosen_2
		[13] = showPicked
		[14] = Outfits
		[15] = entry
		[16] = callback_2
	--]]
	if flag then
		return
	end

	param = self_2
	local callback_6 = Loading.cover()
	task.wait(0.4)
	holdScene()
	task.wait()
	Market.show(true)
	fetchMe()
	amount = 0
	flag = true
	Shop_2.Enabled = true

	if callback_5 then
		callback_5()
	end

	v_u_1()
	callback_3()
	callback_4()

	if Chosen_2 then
		showPicked(Chosen_2, true)
	else
		for index, entry_2 in Outfits.ownable() do
			local flag_18 = entry[Outfits.keyOf(entry_2)]

			if not flag_18 then
				continue
			end

			callback_2(flag_18)
			break
		end
	end

	callback_6()
end
closeTable.open = open

local function close(self_3: boolean?) --[[ Line: 501 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = Loading
		[3] = Shop_2
		[4] = shopPreview
		[5] = Market
		[6] = stateTableData
		[7] = DayNight
		[8] = Weather
		[9] = Ambience
		[10] = Sounds
		[11] = param
	--]]
	if flag then
		if self_3 then
			local param_13 = nil
		else
			local param_13 = Loading.cover()
		end

		if param_13 then
			task.wait(0.4)
		end

		flag = false
		Shop_2.Enabled = false
		shopPreview.show(nil)
		Market.show(false)
		local HiddenState = stateTableData
		stateTableData = nil

		if HiddenState ~= nil then
			DayNight.hold(HiddenState.Hour)
			Weather.calm(HiddenState.Calm)
			Ambience.hide(HiddenState.Hidden)
			Sounds.setWindScale(HiddenState.Wind, 0.6)
		end

		workspace.CurrentCamera.FieldOfView = 70

		if param_13 then
			param_13()
		end

		local param_13 = param
		param = nil

		if param_13 and not self_3 then
			param_13()
		end
	end
end
closeTable.close = close

local function start() --[[ Line: 525 ]]
	--[[
	Upvalues:
		[1] = Shop_2
		[2] = ScreenScale
		[3] = shopPreview
		[4] = ShopPreview
		[5] = UserInputService
		[6] = text_2
		[7] = font_2
		[8] = color_3
		[9] = InputMode
		[10] = Language
		[11] = font
		[12] = color
		[13] = font_3
		[14] = param_2
		[15] = color_2
		[16] = MenuScroll
		[17] = callback_4
		[18] = flag
		[19] = GuiService
		[20] = UserId
		[21] = collection
		[22] = color_4
		[23] = NewDots
		[24] = closeTable
		[25] = button_2
		[26] = runningEvent
		[27] = owned
		[28] = mark
		[29] = Outfits
		[30] = ItemIcon
		[31] = vector2
		[32] = Lang
		[33] = t
		[34] = stateTableState
		[35] = entry
		[36] = callback_2
		[37] = Economy
		[38] = TweenService
		[39] = Shop
		[40] = robuxWords
		[41] = DrawStyles
		[42] = Keybinds
		[43] = grouped
		[44] = Shamisen
		[45] = callback_3
		[46] = ReplicatedStorage
		[47] = entryTable
		[48] = entryState
		[49] = ConfirmBox
		[50] = MarketplaceService
		[51] = Chosen_2
		[52] = showPicked
		[53] = Names
		[54] = v_u_1
		[55] = amount_2
		[56] = amount_3
		[57] = frameMarket
		[58] = callback
		[59] = RunService
	--]]
	Shop_2 = Instance.new("ScreenGui")
	Shop_2.Name = "Shop"
	Shop_2.ResetOnSpawn = false
	Shop_2.IgnoreGuiInset = true
	Shop_2.ClipToDeviceSafeArea = false
	Shop_2.DisplayOrder = 12
	Shop_2.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	Shop_2.Enabled = false
	ScreenScale.apply(Shop_2)
	shopPreview = ShopPreview.new()
	local DragArea = Instance.new("TextButton")
	DragArea.Name = "DragArea"
	DragArea.AutoButtonColor = false
	DragArea.BackgroundTransparency = 1
	DragArea.Text = ""
	DragArea.Size = UDim2.fromScale(1, 1)
	DragArea:SetAttribute("Quiet", true)
	DragArea:SetAttribute("PadSkip", true)
	DragArea.Parent = Shop_2
	local UserInputType = nil
	local amount_4 = 0
	DragArea.InputBegan:Connect(function(input) --[[ Line: 549 ]]
		--[[
		Upvalues:
			[1] = UserInputType
			[2] = amount_4
		--]]
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			UserInputType = input
			local X_3 = input.Position.X
		end
	end)
	UserInputService.InputChanged:Connect(function(delta) --[[ Line: 555 ]]
		--[[
		Upvalues:
			[1] = UserInputType
			[2] = shopPreview
			[3] = amount_4
		--]]
		if UserInputType ~= nil then
			local flag_19

			if v_1.UserInputType == Enum.UserInputType.MouseButton1 and delta.UserInputType == Enum.UserInputType.MouseMovement then
				flag_19 = true
			elseif v_1.UserInputType == Enum.UserInputType.Touch then
				flag_19 = delta == v_1
			else
				flag_19 = false
			end

			if flag_19 then
				shopPreview.turn((delta.Position.X - amount_4) * 0.012)
				local X_4 = delta.Position.X
			end
		end
	end)
	UserInputService.InputEnded:Connect(function(input_2) --[[ Line: 567 ]]
		--[[
		Upvalues:
			[1] = UserInputType
		--]]
		local UserInputType_2 = UserInputType

		if UserInputType_2 and (input_2 == UserInputType_2 or UserInputType_2.UserInputType == Enum.UserInputType.MouseButton1 and input_2.UserInputType == Enum.UserInputType.MouseButton1) then
			UserInputType = nil
		end
	end)
	local DragHint = text_2(Shop_2, "", 14, font_2, color_3, 0, 0, 200)
	DragHint.Name = "DragHint"
	DragHint.TextXAlignment = Enum.TextXAlignment.Right
	DragHint.TextStrokeTransparency = 0.5
	InputMode.padChanged(function(flag_20: boolean) --[[ Line: 580 ]]
		--[[
		Upvalues:
			[1] = Language
			[2] = DragHint
		--]]
		if flag_20 then
			Language.bind(DragHint, "Right stick to turn")
		else
			Language.bind(DragHint, "Drag to turn")
		end
	end)
	local Panel = Instance.new("Frame")
	Panel.Name = "Panel"
	Panel.BackgroundColor3 = color_3
	Panel.BackgroundTransparency = 0.25
	Panel.BorderSizePixel = 0
	Panel.Active = true
	local uiStyle_2 = Instance.new("UIGradient")
	uiStyle_2.Parent = Panel
	Panel.Parent = Shop_2
	local Heading = text_2(Shop_2, "", 40, font, color, 32, 16, 360)
	Heading.Name = "Heading"
	local frame = Instance.new("Frame")
	frame.BackgroundColor3 = color
	frame.BorderSizePixel = 0
	frame.Size = UDim2.fromOffset(140, 1)
	frame.Parent = Shop_2
	local Ryo = text_2(Shop_2, "", 17, font_3, color, 32, 30, 260)
	Ryo.Name = "Ryo"
	Ryo.TextXAlignment = Enum.TextXAlignment.Right
	local entryData = {}
	local BoostsTable = {}

	local function showTab(flag_21: string) --[[ Line: 612 ]]
		--[[
		Upvalues:
			[1] = param_2
			[2] = BoostsTable
			[3] = entryData
			[4] = color
			[5] = color_2
			[6] = MenuScroll
		--]]
		param_2 = flag_21

		for index_2, collection_2 in BoostsTable do
			collection_2.Visible = index_2 == flag_21
			local flag_22 = entryData[index_2]
			local color_8

			if index_2 == flag_21 then
				color_8 = color
			else
				color_8 = color_2
			end

			flag_22.TextColor3 = color_8
			flag_22:FindFirstChild("Rule").Visible = index_2 == flag_21
		end

		local flag_22 = BoostsTable[flag_21]

		if flag_22 then
			MenuScroll.top(flag_22)
		end
	end

	callback_4 = function() --[[ Line: 626 ]]
		--[[
		Upvalues:
			[1] = BoostsTable
			[2] = MenuScroll
		--]]
		for index_3, collection_3 in BoostsTable do
			MenuScroll.top(collection_3)
		end
	end

	local collectionTable = {}
	MenuScroll.scrolled(function() --[[ Line: 634 ]]
		--[[
		Upvalues:
			[1] = flag
			[2] = UserInputService
			[3] = GuiService
			[4] = UserId
			[5] = collectionTable
		--]]
		if flag then
			local X_5 = UserInputService:GetMouseLocation()
			local X_6 = GuiService:GetGuiInset()
			local entry_3 = {}

			for index_4, entry_4 in UserId:WaitForChild("PlayerGui"):GetGuiObjectsAtPosition(X_5.X - X_6.X, X_5.Y - X_6.Y) do
				entry_3[entry_4] = true
			end

			for index_5, collection_4 in collectionTable do
				if entry_3[collection_4.Button] then
					continue
				end

				collection_4.Leave()
			end
		end
	end)

	for index_6, collection_5 in collection do
		local button_3 = Instance.new("TextButton")
		button_3.Name = "Tab" .. collection_5.Key
		button_3.AutoButtonColor = false
		button_3.BackgroundTransparency = 1
		button_3.Size = UDim2.fromOffset(collection_5.Width, 28)
		button_3.FontFace = font_3
		button_3.TextSize = 16
		button_3.TextXAlignment = Enum.TextXAlignment.Left
		button_3.Text = ""
		local Rule = Instance.new("Frame")
		Rule.Name = "Rule"
		Rule.BorderSizePixel = 0
		Rule.BackgroundColor3 = color_4
		Rule.Position = UDim2.new(0, 0, 1, -2)
		Rule.Size = UDim2.new(0.7, 0, 0, 2)
		Rule.Parent = button_3
		button_3.Activated:Connect(function() --[[ Line: 667 ]]
			--[[
			Upvalues:
				[1] = showTab
				[2] = collection_5
			--]]
			showTab(collection_5.Key)
		end)
		button_3.Parent = Shop_2
		entryData[collection_5.Key] = button_3
		NewDots.place(NewDots.afterWord(button_3, 7), "Shop." .. collection_5.Key)
		local frame_2 = Instance.new("ScrollingFrame")
		frame_2.Name = collection_5.Key
		frame_2.BackgroundTransparency = 1
		frame_2.BorderSizePixel = 0
		frame_2.CanvasSize = UDim2.new()
		frame_2.Visible = false
		frame_2.Parent = Shop_2
		MenuScroll.attach(frame_2)
		BoostsTable[collection_5.Key] = frame_2
	end

	local Back = Instance.new("TextButton")
	Back.Name = "Back"
	Back.AutoButtonColor = false
	Back.BackgroundTransparency = 1
	Back.Size = UDim2.fromOffset(160, 36)
	Back.FontFace = font_2
	Back.TextSize = 24
	Back.TextColor3 = color
	Back.TextXAlignment = Enum.TextXAlignment.Left
	Language.bind(Back, "BACK")
	Back.Activated:Connect(function() --[[ Line: 694 ]]
		--[[
		Upvalues:
			[1] = closeTable
		--]]
		closeTable.close()
	end)
	Back.Parent = Shop_2
	local BuyBand = Instance.new("Frame")
	BuyBand.Name = "BuyBand"
	BuyBand.BackgroundColor3 = color_3
	BuyBand.BackgroundTransparency = 0.25
	BuyBand.BorderSizePixel = 0
	BuyBand.Active = true
	local uiStyle_3 = Instance.new("UIStroke")
	uiStyle_3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	uiStyle_3.Color = color
	uiStyle_3.Transparency = 0.8
	uiStyle_3.Thickness = 1
	uiStyle_3.Parent = BuyBand
	BuyBand.Parent = Shop_2
	local BuyBox = Instance.new("Frame")
	BuyBox.Name = "BuyBox"
	BuyBox.BackgroundTransparency = 1
	BuyBox.Parent = Shop_2
	local Kind = text_2(BuyBox, "", 12, font_3, color_2, 0, 0, nil)
	Kind.Name = "Kind"
	local Title_2 = text_2(BuyBox, "", 28, font, color, 0, 14, nil)
	Title_2.Name = "Title"
	Title_2.TextTruncate = Enum.TextTruncate.AtEnd
	local Line_4 = text_2(BuyBox, "", 14, font_2, color_2, 0, 50, nil, 36)
	Line_4.Name = "Line"
	local LineMeasure = Instance.new("TextLabel")
	LineMeasure.Name = "LineMeasure"
	LineMeasure.BackgroundTransparency = 1
	LineMeasure.TextTransparency = 1
	LineMeasure.TextWrapped = true
	LineMeasure.TextXAlignment = Enum.TextXAlignment.Left
	LineMeasure.FontFace = font_2
	LineMeasure.Visible = false
	LineMeasure.Parent = BuyBox
	local button_4 = button_2(BuyBox, "BuyRyo", "Outline", Vector2.new(210, 38))
	local button_5 = button_2(BuyBox, "BuyRobux", "Fill", Vector2.new(160, 38))
	local Status = text_2(BuyBox, "", 13, font_2, color, 0, 88, nil, 18)
	Status.Name = "Status"
	Status.TextYAlignment = Enum.TextYAlignment.Center
	local flag_23 = true
	local amount_5 = 210
	local amount_6 = 160
	local collectionState = {}
	local Items = BoostsTable.Items
	local flag_24 = runningEvent()
	local entry_5 = owned()
	local collectionData = {}

	for index_7, entry_6 in {
		{
			mark("HAIR"),
			{ "Hair", "HairColour" }
		},
		{
			mark("OUTFITS"),
			{ "Outfit" }
		},
		{
			mark("ACCESSORIES"),
			{ "Accessory" }
		},
		{
			mark("FACES"),
			{ "Face" }
		},
		{
			mark("SKINS"),
			{ "Sword", "Blood", "Effect" }
		}
	} do
		local collection_6 = {}

		for index_8, Event in Outfits.ownable() do
			if not table.find(entry_6[2], Event.Kind) or Event.Only ~= nil and Event.Only ~= "Robux" or (Event.Event and (Event.Event ~= flag_24 and not entry_5[Outfits.keyOf(Event)]) or not (Outfits.inShop(Event) or entry_5[Outfits.keyOf(Event)])) then
				continue
			end

			table.insert(collection_6, Event)
		end

		if #collection_6 == 0 then
			continue
		end

		local config = {
			["Instance"] = nil,
			["ownsCamera"] = nil,
			["Heading"] = text_2(Items, "", 13, font_3, color_2, 0, 0, 300),
			["Tiles"] = {}
		}
		Language.bind(config.Heading, entry_6[1])

		for index_9, collection_7 in collection_6 do
			local flag_25 = Outfits.keyOf(collection_7)
			local Button = ItemIcon.tile(collection_7, vector2)
			local Button_2 = Button.Button
			Button_2.Name = flag_25
			Button_2.Parent = Items
			table.insert(config.Tiles, Button_2)
			local state_table_3 = {
				["Position"] = nil,
				["MouseLeave"] = nil,
				["Connect"] = nil,
				["CFrame"] = nil,
				["BackgroundTransparency"] = nil,
				["FieldOfView"] = "Unlock",
				["require"] = nil,
				["script"] = nil,
				["Gamepad"] = nil,
				["push"] = nil,
				["InfoType"] = nil,
				["Key"] = flag_25,
				["Title"] = function() --[[ Line: 777 ]]
					--[[
					Upvalues:
						[1] = Lang
						[2] = t
						[3] = collection_7
					--]]
					return Lang.upper(t(collection_7.Name))
				end,
				["Kind"] = stateTableState[collection_7.Kind] or mark("LOOK"),
				["Item"] = collection_7
			}
			local Ryo_2

			if collection_7.Only == nil then
				Ryo_2 = collection_7.Ryo
			else
				Ryo_2 = nil
			end

			state_table_3.Ryo = Ryo_2
			state_table_3.Value = flag_25
			state_table_3.Product = collection_7.Product
			state_table_3.Price = collection_7.Price

			local function Chosen(self_4: boolean) --[[ Line: 787 ]]
				--[[
				Upvalues:
					[1] = Button
				--]]
				Button.Chosen.Enabled = self_4
			end
			state_table_3.Chosen = Chosen

			local function Line() --[[ Line: 790 ]]
				--[[
				Upvalues:
					[1] = UserId
					[2] = owned
					[3] = flag_25
					[4] = t
					[5] = collection_7
					[6] = Outfits
					[7] = Language
				--]]
				local Level = UserId:GetAttribute("Level")
				local Level_2 = type(Level) ~= "number" and 0 or Level

				if owned()[flag_25] then
					return t("Owned: equip it on the character screen.")
				elseif collection_7.Limited then
					Level = Outfits.shopUntilText(collection_7, Language.current())

					if Outfits.inShop(collection_7) then
						if Level then
							return t("Limited: only in the shop until {date}.", {
								["gsub"] = nil,
								["date"] = Level
							})
						else
							return t("Limited: only in the shop for a while.")
						end
					else
						return t("Limited: no longer in the shop.")
					end
				elseif collection_7.Only == "Robux" then
					return t("Only sold for Robux.")
				elseif Outfits.forSaleAt(collection_7, Level_2) then
					return t("Available to buy.")
				elseif collection_7.Product then
					return t("Available to buy with ryō from level {level}, or with Robux now.", {
						["table"] = nil,
						["level"] = collection_7.Level or 0
					})
				else
					return t("Available to buy with ryō from level {level}.", {
						["table"] = nil,
						["level"] = collection_7.Level or 0
					})
				end
			end
			state_table_3.Line = Line

			entry[flag_25] = state_table_3
			NewDots.item(NewDots.corner(Button_2), flag_25, "Shop.Items")
			NewDots.present("Shop.Items", flag_25, true)
			Button_2.Activated:Connect(function() --[[ Line: 812 ]]
				--[[
				Upvalues:
					[1] = MenuScroll
					[2] = NewDots
					[3] = flag_25
					[4] = callback_2
					[5] = state_table_3
				--]]
				if not MenuScroll.dragged() then
					NewDots.seen(flag_25, "Shop.Items")
					callback_2(state_table_3)
				end
			end)

			local function v_24() --[[ Line: 819 ]]
				--[[
				Upvalues:
					[1] = UserId
					[2] = owned
					[3] = flag_25
					[4] = Button
					[5] = t
					[6] = collection_7
					[7] = Outfits
					[8] = Economy
				--]]
				local Level_3 = UserId:GetAttribute("Level")
				local Level_4 = type(Level_3) ~= "number" and 0 or Level_3
				Level_3 = owned()[flag_25] == true
				local Word = Button.Word

				if Level_3 then
					Level_3 = t("OWNED")
				elseif collection_7.Event then
					Level_3 = t("EVENT")
				elseif collection_7.Limited then
					Level_3 = t("LIMITED")
				elseif collection_7.Only == "Robux" then
					Level_3 = t("ROBUX")
				elseif Outfits.forSaleAt(collection_7, Level_4) then
					Level_3 = Economy.format(collection_7.Ryo or 0)
				else
					Level_3 = t("LV {level}", {
						["JSONDecode"] = nil,
						["level"] = collection_7.Level or 0
					})
				end

				Word.Text = Level_3
			end

			table.insert(collectionData, v_24)
		end

		table.insert(collectionState, config)
	end

	local function layoutItems(value_5: number) --[[ Line: 834 ]]
		--[[
		Upvalues:
			[1] = BoostsTable
			[2] = vector2
			[3] = collectionState
		--]]
		local Items_2 = BoostsTable.Items
		local value_6 = (value_5 - 10 + 8) / (vector2.X + 8)
		local value_7 = math.floor(value_6)
		value_6 = math.max(3, value_7)

		for index_10, collection_8 in collectionState do
			collection_8.Heading.Position = UDim2.fromOffset(0, value_7)
			local value_8 = value_7 + 22

			for index_11, entry_7 in collection_8.Tiles do
				local v_25 = (index_11 - 1) % value_6 * (vector2.X + 8) + 2
				local value_9 = (index_11 - 1) / value_6
				entry_7.Position = UDim2.fromOffset(v_25, value_8 + math.floor(value_9) * (vector2.Y + 8) + 2)
			end

			local value_9 = #collection_8.Tiles / value_6
			value_7 = value_8 + (math.ceil(value_9) * (vector2.Y + 8) + 12)
		end

		Items_2.CanvasSize = UDim2.fromOffset(0, 0)
	end

	local collection_9 = {}

	local function row(param_14: userdata, param_15: number, Title_3, param_16: (...any) -> ...any) --[[ Line: 853 ]]
		--[[
		Upvalues:
			[1] = text_2
			[2] = font_2
			[3] = color
			[4] = TweenService
			[5] = color_4
			[6] = collectionTable
			[7] = collection_9
			[8] = NewDots
			[9] = MenuScroll
			[10] = callback_2
			[11] = entry
		--]]
		local button_6 = Instance.new("TextButton")
		button_6.Name = Title_3.Key
		button_6.AutoButtonColor = false
		button_6.BackgroundTransparency = 1
		button_6.Text = ""
		button_6.Position = UDim2.fromOffset(0, param_15)
		button_6.Size = UDim2.new(1, -12, 0, 34)
		local Caption = text_2(button_6, Title_3.Title(), 20, font_2, color, 0, 7, 320)
		Caption.Name = "Caption"
		local frame_3 = Instance.new("Frame")
		frame_3.BorderSizePixel = 0
		frame_3.BackgroundColor3 = color
		frame_3.Position = UDim2.fromOffset(0, 30)
		frame_3.Size = UDim2.fromOffset(0, 1)
		frame_3.Parent = button_6
		local Price = text_2(button_6, "", 17, font_2, color, 0, 9, 240)
		Price.Name = "Price"
		Price.AnchorPoint = Vector2.new(1, 0)
		Price.Position = UDim2.new(1, 0, 0, 9)
		Price.TextXAlignment = Enum.TextXAlignment.Right
		local param_17 = false
		local flag_26 = false

		local function draw() --[[ Line: 875 ]]
			--[[
			Upvalues:
				[1] = param_17
				[2] = flag_26
				[3] = TweenService
				[4] = Caption
				[5] = frame_3
				[6] = color_4
				[7] = color
			--]]
			local param_18 = param_17 or flag_26
			TweenService:Create(Caption, TweenInfo.new(0.15), {
				["PaidRandomRestricted"] = nil,
				["Position"] = UDim2.fromOffset(param_18 and 10 or 0, 7)
			}):Play()
			local frame_4 = frame_3
			local color_9

			if param_17 then
				color_9 = color_4
			else
				color_9 = color
			end

			frame_4.BackgroundColor3 = color_9
			TweenService:Create(frame_3, TweenInfo.new(0.2), {
				["(%d%d%d)"] = nil,
				["Size"] = UDim2.fromOffset(param_18 and 42 or 0, param_17 and 2 or 1)
			}):Play()
		end

		button_6.MouseEnter:Connect(function() --[[ Line: 881 ]]
			--[[
			Upvalues:
				[1] = flag_26
				[2] = draw
			--]]
			flag_26 = true
			draw()
		end)

		local function leave() --[[ Line: 885 ]]
			--[[
			Upvalues:
				[1] = flag_26
				[2] = draw
			--]]
			if flag_26 then
				flag_26 = false
				draw()
			end
		end

		button_6.MouseLeave:Connect(leave)
		table.insert(collectionTable, {
			["fetchMe"] = nil,
			["Item"] = nil,
			["Button"] = button_6,
			["Leave"] = leave
		})

		local function chosen(self_5: boolean) --[[ Line: 893 ]]
			--[[
			Upvalues:
				[1] = param_17
				[2] = draw
			--]]
			param_17 = self_5
			draw()
		end
		Title_3.Chosen = chosen

		table.insert(collection_9, function() --[[ Line: 897 ]]
			--[[
			Upvalues:
				[1] = Caption
				[2] = Title_3
				[3] = Price
				[4] = param_16
			--]]
			Caption.Text = Title_3.Title()
			Price.Text = param_16()
		end)
		NewDots.item(NewDots.afterWord(Caption), Title_3.Key, "Shop.Boosts")
		NewDots.present("Shop.Boosts", Title_3.Key, true)
		button_6.Activated:Connect(function() --[[ Line: 904 ]]
			--[[
			Upvalues:
				[1] = MenuScroll
				[2] = NewDots
				[3] = Title_3
				[4] = callback_2
			--]]
			if not MenuScroll.dragged() then
				NewDots.seen(Title_3.Key, "Shop.Boosts")
				callback_2(Title_3)
			end
		end)
		button_6.Parent = param_14
		entry[Title_3.Key] = Title_3
		return button_6
	end

	local collection_10 = {}
	local Boosts = BoostsTable.Boosts
	local amount_7 = 0
	local v_26 = text_2(Boosts, "", 13, font_3, color_2, 0, amount_7, 300)
	Language.bind(v_26, "RYŌ")
	local value_10 = amount_7 + 20
	local Name = Shop.pass("DoubleRyo")

	for index_12, Amount in Shop.ryoPacks() do
		local state_table_4 = {
			["Position"] = nil,
			["MouseLeave"] = nil,
			["Connect"] = nil,
			["script"] = nil,
			["Gamepad"] = nil,
			["InfoType"] = nil,
			["Key"] = "Ryo." .. (Amount.Amount or 0),
			["Title"] = function() --[[ Line: 936 ]]
				--[[
				Upvalues:
					[1] = Economy
					[2] = Amount
					[3] = UserId
				--]]
				return Economy.format((Amount.Amount or 0) * Economy.ryoScale(function(param_19: string) --[[ Line: 243 ]]
					--[[
					Upvalues:
						[1] = UserId
					--]]
					return UserId:GetAttribute(param_19) == true
				end))
			end,
			["Kind"] = mark("RYŌ"),
			["Product"] = Amount.Id,
			["Price"] = Amount.Price,
			["Line"] = function() --[[ Line: 942 ]]
				--[[
				Upvalues:
					[1] = t
					[2] = Name
					[3] = Economy
					[4] = UserId
					[5] = Amount
				--]]
				local v_27 = t("Ryō to spend on looks, rename spins, XP boosts and draw styles.")

				if Name and Economy.ryoScale(function(param_20: string) --[[ Line: 243 ]]
					--[[
					Upvalues:
						[1] = UserId
					--]]
					return UserId:GetAttribute(param_20) == true
				end) > 1 then
					return t("{amount}, doubled by the {pass} pass.", {
						["PaidRandomRestricted"] = nil,
						["restricted"] = nil,
						["amount"] = Economy.format(Amount.Amount or 0),
						["pass"] = t(Name.Name)
					}) .. " " .. v_27
				else
					return v_27
				end
			end
		}
		row(Boosts, value_10, state_table_4, function() --[[ Line: 950 ]]
			--[[
			Upvalues:
				[1] = robuxWords
				[2] = state_table_4
			--]]
			return robuxWords(state_table_4)
		end)
		value_10 = value_10 + 34
	end

	if Name then
		local state_table_5 = {
			["Position"] = nil,
			["MouseLeave"] = nil,
			["Connect"] = nil,
			["Visible"] = nil,
			["InfoType"] = nil,
			["Key"] = "Pass." .. Name.Key,
			["Title"] = function() --[[ Line: 958 ]]
				--[[
				Upvalues:
					[1] = t
					[2] = Lang
					[3] = Name
				--]]
				return t("{name} PASS", {
					["GetAttribute"] = nil,
					["name"] = Lang.upper(t(Name.Name))
				})
			end,
			["Kind"] = mark("GAME PASS"),
			["Pass"] = Name,
			["Line"] = function() --[[ Line: 963 ]]
				--[[
				Upvalues:
					[1] = UserId
					[2] = Name
					[3] = t
				--]]
				if UserId:GetAttribute(Name.Key) == true then
					return t("Owned: every ryō gain is doubled.")
				else
					return t(Name.Text)
				end
			end
		}
		row(Boosts, value_10, state_table_5, function() --[[ Line: 967 ]]
			--[[
			Upvalues:
				[1] = UserId
				[2] = Name
				[3] = t
				[4] = robuxWords
				[5] = state_table_5
			--]]
			if UserId:GetAttribute(Name.Key) == true then
				return t("OWNED")
			else
				return robuxWords(state_table_5)
			end
		end)
		value_10 = value_10 + 34
	end

	local value_11 = value_10 + 18
	local v_28 = text_2(Boosts, "", 13, font_3, color_2, 0, value_11, 300)
	Language.bind(v_28, "XP BOOSTS")
	local value_12 = value_11 + 20
	local Price_2 = Shop.boost()
	local state_table_6 = {
		["Position"] = "Boost",
		["MouseLeave"] = nil,
		["Connect"] = nil,
		["BackgroundTransparency"] = nil,
		["FieldOfView"] = "Boost",
		["script"] = nil,
		["Gamepad"] = nil,
		["InfoType"] = nil,
		["Title"] = function() --[[ Line: 979 ]]
			--[[
			Upvalues:
				[1] = t
				[2] = Economy
			--]]
			return t("{scale}X XP  ·  {minutes} MINUTES", {
				["GetAttribute"] = nil,
				["type"] = nil,
				["scale"] = Economy.Boost.Scale,
				["minutes"] = Economy.Boost.Minutes
			})
		end,
		["Kind"] = mark("XP BOOST"),
		["Ryo"] = Economy.Boost.Ryo
	}
	local Id_2

	if Price_2 then
		Id_2 = Price_2.Id
	else
		Id_2 = nil
	end

	state_table_6.Product = Id_2
	local Price_3

	if Price_2 then
		Price_3 = Price_2.Price
	else
		Price_3 = nil
	end

	state_table_6.Price = Price_3

	local function line() --[[ Line: 987 ]]
		--[[
		Upvalues:
			[1] = UserId
			[2] = t
			[3] = Economy
		--]]
		local BoostUntil = UserId:GetAttribute("BoostUntil")
		local value_13 = (type(BoostUntil) ~= "number" and 0 or BoostUntil) - workspace:GetServerTimeNow()
		local text_3

		if value_13 > 0 then
			local v_29 = {
				["string"] = nil
			}
			local v_30 = value_13 / 60
			text_3 = math.floor(v_30)
			v_30 = value_13 % 60
			v_29.time = string.format("%d:%02d", text_3, (math.floor(v_30)))
			text_3 = "  " .. t("{time} left.", v_29)
		else
			text_3 = ""
		end

		return t("Every XP gain times {scale} for {minutes} minutes. Stacks with XP passes. Duration stacks.", {
			["table"] = nil,
			["owned"] = nil,
			["scale"] = Economy.Boost.Scale,
			["minutes"] = Economy.Boost.Minutes
		}) .. text_3
	end
	state_table_6.Line = line

	row(Boosts, value_12, state_table_6, function() --[[ Line: 993 ]]
		--[[
		Upvalues:
			[1] = Economy
			[2] = state_table_6
			[3] = robuxWords
		--]]
		local v_31 = Economy.format(Economy.Boost.Ryo)

		if (state_table_6.Product or 0) ~= 0 then
			v_31 = v_31 .. "  ·  " .. robuxWords(state_table_6)
		end

		return v_31
	end)
	local value_14 = value_12 + 34

	for index_13, Name_2 in Shop.Passes do
		if DrawStyles.forPass(Name_2.Key) or (Name_2 == Name or Name_2.Key == "Shamisen") then
			continue
		end

		local state_table_7 = {
			["Position"] = nil,
			["MouseLeave"] = nil,
			["Connect"] = nil,
			["Visible"] = nil,
			["InfoType"] = nil,
			["Key"] = "Pass." .. Name_2.Key,
			["Title"] = function() --[[ Line: 1007 ]]
				--[[
				Upvalues:
					[1] = t
					[2] = Lang
					[3] = Name_2
				--]]
				return t("{name} PASS", {
					["GetAttribute"] = nil,
					["name"] = Lang.upper(t(Name_2.Name))
				})
			end,
			["Kind"] = mark("GAME PASS"),
			["Pass"] = Name_2,
			["Line"] = function() --[[ Line: 1012 ]]
				--[[
				Upvalues:
					[1] = UserId
					[2] = Name_2
					[3] = t
				--]]
				if UserId:GetAttribute(Name_2.Key) == true then
					return t("Owned: every XP gain is multiplied.")
				else
					return t(Name_2.Text)
				end
			end
		}
		row(Boosts, value_14, state_table_7, function() --[[ Line: 1016 ]]
			--[[
			Upvalues:
				[1] = UserId
				[2] = Name_2
				[3] = t
				[4] = robuxWords
				[5] = state_table_7
			--]]
			if UserId:GetAttribute(Name_2.Key) == true then
				return t("OWNED")
			else
				return robuxWords(state_table_7)
			end
		end)
		value_14 = value_14 + 34
	end

	local value_15 = value_14 + 18
	local v_32 = text_2(Boosts, "", 13, font_3, color_2, 0, value_15, 300)
	Language.bind(v_32, "DRAW STYLES")
	local value_16 = value_15 + 20

	for index_14, Name_3 in DrawStyles.STYLES do
		local Key

		if Name_3.Pass then
			Key = Shop.pass(Name_3.Pass)
		else
			Key = nil
		end

		if Key == nil then
			continue
		end

		local state_table_8 = {
			["Position"] = nil,
			["MouseLeave"] = nil,
			["Connect"] = nil,
			["Visible"] = nil,
			["shopUntilText"] = nil,
			["BackgroundTransparency"] = nil,
			["FieldOfView"] = nil,
			["require"] = nil,
			["InfoType"] = nil,
			["Key"] = "Pass." .. Key.Key,
			["Title"] = function() --[[ Line: 1035 ]]
				--[[
				Upvalues:
					[1] = t
					[2] = Name_3
				--]]
				return t(Name_3.Name)
			end
		}
		local v_33

		if Name_3.Ryo then
			v_33 = mark("DRAW STYLE")
		else
			v_33 = mark("DRAW STYLE  ·  GAME PASS")
		end

		state_table_8.Kind = v_33
		state_table_8.Pass = Key
		state_table_8.Style = Name_3.Key
		state_table_8.Ryo = Name_3.Ryo
		state_table_8.Action = Name_3.Ryo and "DrawStyle" or nil
		local Key_2

		if Name_3.Ryo then
			Key_2 = Name_3.Key
		else
			Key_2 = nil
		end

		state_table_8.Value = Key_2

		local function Line_2() --[[ Line: 1044 ]]
			--[[
			Upvalues:
				[1] = DrawStyles
				[2] = Name_3
				[3] = UserId
				[4] = t
			--]]
			if DrawStyles.usable(Name_3.Key, UserId) then
				return t("Owned: pick it on the character screen\'s LOADOUT page.")
			else
				return t(Name_3.Text) .. " " .. t("Permanent unlock.")
			end
		end
		state_table_8.Line = Line_2

		row(Boosts, value_16, state_table_8, function() --[[ Line: 1050 ]]
			--[[
			Upvalues:
				[1] = DrawStyles
				[2] = Name_3
				[3] = UserId
				[4] = t
				[5] = Economy
				[6] = robuxWords
				[7] = state_table_8
			--]]
			if DrawStyles.usable(Name_3.Key, UserId) then
				return t("OWNED")
			elseif Name_3.Ryo then
				return Economy.format(Name_3.Ryo) .. "  ·  " .. robuxWords(state_table_8)
			else
				return robuxWords(state_table_8)
			end
		end)
		value_16 = value_16 + 34
	end

	local Name_4 = Shop.pass("Shamisen")
	local collection_11, value_19

	if Name_4 then
		local value_17 = value_16 + 18
		local v_34 = text_2(Boosts, "", 13, font_3, color_2, 0, value_17, 300)
		Language.bind(v_34, "INSTRUMENTS")
		local value_18 = value_17 + 20
		local state_table_9 = {
			["Position"] = nil,
			["MouseLeave"] = nil,
			["Connect"] = nil,
			["Visible"] = nil,
			["InfoType"] = nil,
			["Key"] = "Pass." .. Name_4.Key,
			["Title"] = function() --[[ Line: 1075 ]]
				--[[
				Upvalues:
					[1] = t
					[2] = Lang
					[3] = Name_4
				--]]
				return t("{name} PASS", {
					["GetAttribute"] = nil,
					["name"] = Lang.upper(t(Name_4.Name))
				})
			end,
			["Kind"] = mark("GAME PASS"),
			["Pass"] = Name_4,
			["Line"] = function() --[[ Line: 1080 ]]
				--[[
				Upvalues:
					[1] = UserId
					[2] = Name_4
					[3] = Keybinds
					[4] = t
				--]]
				if UserId:GetAttribute(Name_4.Key) == true then
					return Keybinds.fill(t("Owned: {Shamisen} or SHAMISEN in the menu takes it out."))
				else
					return t(Name_4.Text)
				end
			end
		}
		collection_11 = { v_34, (row(Boosts, value_18, state_table_9, function() --[[ Line: 1084 ]]
				--[[
				Upvalues:
					[1] = UserId
					[2] = Name_4
					[3] = t
					[4] = robuxWords
					[5] = state_table_9
				--]]
				if UserId:GetAttribute(Name_4.Key) == true then
					return t("OWNED")
				else
					return robuxWords(state_table_9)
				end
			end)) }
		value_19 = value_18 + 34
	else
		value_19 = value_16
		collection_11 = {}
	end

	local capturedVar_u_35 = value_19 - value_16
	local entry_8 = {}

	for index_15, entry_9 in Boosts:GetChildren() do
		entry_8[entry_9] = true
	end

	local value_20 = value_19 + 18
	local v_36 = text_2(Boosts, "", 13, font_3, color_2, 0, value_20, 300)
	Language.bind(v_36, "RENAME SPINS")
	local value_21 = value_20 + 20
	local text_4 = text_2(Boosts, "", 15, font_3, color, 0, value_21, nil)
	local value_22 = value_21 + 22
	local capturedVar_u_37 = text_2(Boosts, "", 13, font_2, color_2, 0, value_22, nil, 36)
	capturedVar_u_37.RichText = true
	local value_23 = value_22 + 40
	local collection_12 = {}

	for index_16, Amount_2 in Economy.Spins do
		local v_38 = collection_12[Amount_2.Amount] or {}
		v_38.Pack = Amount_2
		v_38.Index = index_16
		collection_12[Amount_2.Amount] = v_38
	end

	for index_17, OffSale in Shop.Products do
		if OffSale.Kind ~= "Spins" or (not OffSale.Amount or OffSale.OffSale) then
			continue
		end

		local v_39 = collection_12[OffSale.Amount] or {}
		v_39.Product = OffSale
		collection_12[OffSale.Amount] = v_39
	end

	local collection_13 = {}

	for index_18 in collection_12 do
		table.insert(collection_13, index_18)
	end

	table.sort(collection_13, function(param_21, flag_27) --[[ Line: 1124 ]]
		--[[
		Upvalues:
			[1] = collection_12
		--]]
		local flag_28 = collection_12[param_21].Pack ~= nil

		if flag_28 == (collection_12[flag_27].Pack ~= nil) then
			return param_21 < flag_27
		else
			return flag_28
		end
	end)
	local value_24 = nil

	for index_19, collection_14 in collection_13 do
		local Product_3 = collection_12[collection_14]
		local Pack = Product_3.Pack
		local Product_4 = Product_3.Product
		local state_table_10 = {
			["Position"] = nil,
			["MouseLeave"] = nil,
			["Connect"] = nil,
			["BackgroundTransparency"] = nil,
			["FieldOfView"] = nil,
			["require"] = nil,
			["script"] = nil,
			["Gamepad"] = nil,
			["Shop.Items"] = true,
			["InfoType"] = nil
		}
		local v_40

		if Pack then
			v_40 = "Spins" .. Product_3.Index
		else
			v_40 = "Robux." .. Product_4.Id
		end

		state_table_10.Key = v_40

		local function Title() --[[ Line: 1137 ]]
			--[[
			Upvalues:
				[1] = collection_14
				[2] = t
				[3] = grouped
			--]]
			if collection_14 == 1 then
				return t("1 SPIN")
			else
				return t("{count} SPINS", {
					["number"] = nil,
					["count"] = grouped(collection_14)
				})
			end
		end
		state_table_10.Title = Title

		state_table_10.Kind = mark("RENAME SPINS")
		local Ryo_3

		if Pack then
			Ryo_3 = Pack.Ryo
		else
			Ryo_3 = nil
		end

		state_table_10.Ryo = Ryo_3
		state_table_10.Action = Pack and "Spins" or nil
		state_table_10.Value = Product_3.Index
		local Id_3

		if Product_4 then
			Id_3 = Product_4.Id
		else
			Id_3 = nil
		end

		state_table_10.Product = Id_3
		local Price_4

		if Product_4 then
			Price_4 = Product_4.Price
		else
			Price_4 = nil
		end

		state_table_10.Price = Price_4

		local function Line_3() --[[ Line: 1147 ]]
			--[[
			Upvalues:
				[1] = t
			--]]
			return t("Rolls a new family name at the odds shown. Used on the character screen.")
		end
		state_table_10.Line = Line_3

		local Name_5 = row(Boosts, value_23, state_table_10, function() --[[ Line: 1151 ]]
			--[[
			Upvalues:
				[1] = Pack
				[2] = Economy
				[3] = Product_4
				[4] = UserId
				[5] = robuxWords
				[6] = state_table_10
			--]]
			local v_41 = {}
			local _, _

			if Pack then
				table.insert(v_41, Economy.format(Pack.Ryo))
			end

			if Product_4 and UserId:GetAttribute("PaidRandomRestricted") == false then
				table.insert(v_41, robuxWords(state_table_10))
			end

			return table.concat(v_41, "  ·  ")
		end)
		table.insert(collection_10, Name_5)
		NewDots.present("Shop.Boosts", Name_5.Name, UserId:GetAttribute("PaidRandomRestricted") == false)
		value_24 = value_24 or value_23
		value_23 = value_23 + 34
	end

	local Visible = text_2(Boosts, "", 14, font_2, color_2, 0, value_24 or value_23, nil, 36)
	Language.bind(Visible, "Rename spins can\'t be bought on this account. They can still be obtained through levelling and daily quests.")
	local v_42 = (value_24 or value_23) + 40
	local value_25 = math.max(value_23, v_42)
	Boosts.CanvasSize = UDim2.fromOffset(0, value_25)
	local collection_15 = {}

	for index_20, position in Boosts:GetChildren() do
		if entry_8[position] or not position:IsA("GuiObject") then
			continue
		end

		collection_15[position] = position.Position.Y.Offset
	end

	local function placeInstruments() --[[ Line: 1178 ]]
		--[[
		Upvalues:
			[1] = collection_11
			[2] = Shamisen
			[3] = UserId
			[4] = capturedVar_u_35
			[5] = collection_15
			[6] = Boosts
			[7] = value_25
			[8] = NewDots
		--]]
		local flag_29

		if #collection_11 > 0 then
			flag_29 = Shamisen.shownTo(UserId)
		else
			flag_29 = false
		end

		for index_21, collection_16 in collection_11 do
			collection_16.Visible = flag_29
		end

		local value_26 = flag_29 and 0 or capturedVar_u_35

		for position_2, collection_17 in collection_15 do
			position_2.Position = UDim2.new(position_2.Position.X.Scale, position_2.Position.X.Offset, 0, collection_17 - value_26)
		end

		Boosts.CanvasSize = UDim2.fromOffset(0, value_25 - value_26)
		local Name_6 = collection_11[2]

		if Name_6 then
			NewDots.present("Shop.Boosts", Name_6.Name, flag_29)
		end
	end

	placeInstruments()

	local function instrumentsChanged() --[[ Line: 1194 ]]
		--[[
		Upvalues:
			[1] = placeInstruments
			[2] = flag
			[3] = callback_3
		--]]
		placeInstruments()

		if flag then
			callback_3()
		end
	end

	UserId:GetAttributeChangedSignal(Shamisen.PASS):Connect(instrumentsChanged)
	ReplicatedStorage:GetAttributeChangedSignal(Shamisen.ON_SALE):Connect(function() --[[ Line: 1201 ]]
		--[[
		Upvalues:
			[1] = Name_4
			[2] = entryTable
			[3] = entryState
			[4] = placeInstruments
			[5] = flag
			[6] = callback_3
		--]]
		if Name_4 then
			entryTable["Pass." .. Name_4.Id] = nil
			entryState["Pass." .. Name_4.Id] = nil
		end

		placeInstruments()

		if flag then
			callback_3()
		end
	end)
	local flag_30 = false

	local function buyWithRyo(Action, flag_31: boolean?) --[[ Line: 1215 ]]
		--[[
		Upvalues:
			[1] = flag_30
			[2] = UserId
			[3] = Status
			[4] = t
			[5] = Outfits
			[6] = Economy
			[7] = ConfirmBox
			[8] = ReplicatedStorage
			[9] = callback_3
		--]]
		if flag_30 or (Action.Ryo == nil or Action.Action == nil) then
			return
		elseif Action.Paid and UserId:GetAttribute("PaidRandomRestricted") ~= false then
			Status.Text = t("Rename spins can\'t be bought on this account.")
			return
		elseif Action.Item and not Outfits.inShop(Action.Item) then
			Status.Text = t("That\'s no longer in the shop.")
			return
		else
			local forSaleAt

			if Action.Item then
				forSaleAt = Outfits.forSaleAt
				local v_46 = Action.Item
				local v_45 = UserId:GetAttribute("Level")

				if not forSaleAt(v_46, type(v_45) ~= "number" and 0 or v_45) then
					Status.Text = t("Reach level {level} to buy it with ryō.", {
						[""] = nil,
						["level"] = Action.Item.Level or 0
					})
					return
				end
			end

			local v_45 = UserId:GetAttribute("Ryo")
			local v_46 = type(v_45) ~= "number" and 0 or v_45

			if v_46 < Action.Ryo then
				Status.Text = t("Not enough ryō: {amount} more to go.", {
					["{}"] = nil,
					["amount"] = Economy.format(Action.Ryo - v_46)
				})
				return
			else
				flag_30 = true

				if flag_31 or ConfirmBox.ask(t("Buy {name}?", {
					["FindFirstChild"] = nil,
					["name"] = Action.Title()
				}), t("Price: {price}. Balance: {have}.", {
					["InvokeServer"] = nil,
					["Get"] = nil,
					["price"] = Economy.format(Action.Ryo),
					["have"] = Economy.format(v_46)
				})) then
					Status.Text = t("Buying...")
					v_46 = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Store")
					local v_47, v_48 = pcall(v_46.InvokeServer, v_46, Action.Action, Action.Value)
					flag_30 = false

					if v_47 and type(v_48) == "table" then
						v_47 = v_48.Error

						if type(v_47) == "string" then
							Status.Text = t(v_48.Error)
						else
							v_47 = Status
							local v_49 = {
								["Quests"] = nil
							}
							v_49.what = t((tostring(v_48.Done)))
							v_47.Text = t("Bought: {what}.", v_49)
						end
					else
						Status.Text = t("No answer from the server. Try again.")
					end

					callback_3()
				else
					flag_30 = false
				end
			end
		end
	end

	local function buyWithRobux(Product_5) --[[ Line: 1254 ]]
		--[[
		Upvalues:
			[1] = UserId
			[2] = entryState
			[3] = MarketplaceService
			[4] = Status
			[5] = t
			[6] = Outfits
		--]]
		if Product_5.Pass then
			if UserId:GetAttribute(Product_5.Pass.Key) ~= true and (Product_5.Pass.Id ~= 0 and entryState["Pass." .. Product_5.Pass.Id]) then
				MarketplaceService:PromptGamePassPurchase(UserId, Product_5.Pass.Id)
			end

			return
		elseif (Product_5.Product or 0) == 0 then
			Status.Text = t("Not on sale for Robux yet.")
			return
		elseif Product_5.Item and not Outfits.inShop(Product_5.Item) then
			Status.Text = t("That\'s no longer in the shop.")
			return
		elseif not Product_5.Paid or UserId:GetAttribute("PaidRandomRestricted") == false then
			MarketplaceService:PromptProductPurchase(UserId, Product_5.Product)
		end
	end

	button_4.Activated:Connect(function() --[[ Line: 1274 ]]
		--[[
		Upvalues:
			[1] = Chosen_2
			[2] = buyWithRyo
		--]]
		if Chosen_2 then
			buyWithRyo(Chosen_2)
		end
	end)
	button_5.Activated:Connect(function() --[[ Line: 1279 ]]
		--[[
		Upvalues:
			[1] = Chosen_2
			[2] = buyWithRobux
		--]]
		if Chosen_2 then
			buyWithRobux(Chosen_2)
		end
	end)
	MarketplaceService.PromptProductPurchaseFinished:Connect(function(userId: number, productId: number, isPurchased: boolean) --[[ Line: 1284 ]]
		--[[
		Upvalues:
			[1] = Shop
			[2] = UserId
			[3] = flag
			[4] = Economy
			[5] = t
			[6] = Status
		--]]
		local Amount_3 = Shop.product(productId)

		if userId == UserId.UserId and (isPurchased and flag) then
			local flag_32

			if Amount_3 == nil then
				flag_32 = nil
			elseif Amount_3.Kind == "Ryo" then
				flag_32 = Economy.format((Amount_3.Amount or 0) * Economy.ryoScale(function(param_22: string) --[[ Line: 243 ]]
					--[[
					Upvalues:
						[1] = UserId
					--]]
					return UserId:GetAttribute(param_22) == true
				end))
			else
				flag_32 = t(Amount_3.Name)
			end

			local Status_2 = Status
			local v_50

			if flag_32 then
				v_50 = t("Bought: {what}.", {
					["reverse"] = nil,
					["what"] = flag_32
				})
			else
				v_50 = t("Bought.")
			end

			Status_2.Text = v_50
		end
	end)

	local function fitLine() --[[ Line: 1300 ]]
		--[[
		Upvalues:
			[1] = ScreenScale
			[2] = LineMeasure
			[3] = Line_4
		--]]
		local amount_8 = ScreenScale.get()
		local value_27 = math.max(amount_8, 0.01)
		LineMeasure.Size = UDim2.fromOffset(Line_4.Size.X.Offset, 4000)
		LineMeasure.Text = Line_4.Text
		amount_8 = 14
		LineMeasure.TextSize = amount_8

		while amount_8 > 11 and LineMeasure.TextBounds.Y / value_27 > Line_4.Size.Y.Offset + 0.5 do
			amount_8 = amount_8 - 1
			LineMeasure.TextSize = amount_8
		end

		Line_4.TextSize = amount_8
	end

	local function drawBox() --[[ Line: 1314 ]]
		--[[
		Upvalues:
			[1] = Chosen_2
			[2] = BuyBox
			[3] = Kind
			[4] = t
			[5] = Title_2
			[6] = Line_4
			[7] = fitLine
			[8] = owned
			[9] = DrawStyles
			[10] = UserId
			[11] = Outfits
			[12] = button_4
			[13] = Language
			[14] = Economy
			[15] = button_5
			[16] = robuxWords
			[17] = flag_23
			[18] = Status
			[19] = amount_5
			[20] = amount_6
		--]]
		local v_51 = Chosen_2
		BuyBox.Visible = v_51 ~= nil

		if v_51 == nil then
			return
		else
			Kind.Text = t(v_51.Kind)
			Title_2.Text = v_51.Title()
			Line_4.Text = v_51.Line()
			fitLine()

			if v_51.Item == nil or owned()[v_51.Key] ~= true then
				if v_51.Style == nil then
					local v_58 = false
				else
					local v_58 = DrawStyles.usable(v_51.Style, UserId)
				end
			else
				local v_58 = true
			end

			if v_51.Pass == nil or UserId:GetAttribute(v_51.Pass.Key) ~= true then
				if v_51.Style == nil then
					local flag_33 = false
				else
					local flag_33 = DrawStyles.usable(v_51.Style, UserId)
				end
			else
				local flag_33 = true
			end

			local flag_34 = v_51.Ryo ~= nil and not v_58
			local Status_3

			if flag_34 then
				local Paid = v_51.Paid

				if Paid then
					local v_55 = UserId:GetAttribute("PaidRandomRestricted") ~= false
				end

				flag_34 = not Paid

				if flag_34 then
					if v_51.Item == nil then
						flag_34 = true
					else
						local Level_5 = UserId:GetAttribute("Level")
						flag_34 = Outfits.forSaleAt(v_51.Item, type(Level_5) ~= "number" and 0 or Level_5)
					end
				end
			end

			button_4.Visible = flag_34
			button_4.Text = not v_51.Ryo and "" or Language.spaced(t("BUY")) .. "   " .. Economy.format(v_51.Ryo)
			local Level_5 = not v_58

			if Level_5 then
				if v_51.Pass == nil and v_51.Product == nil then
					Level_5 = false
				else
					local v_58 = v_51.Paid

					if v_58 then
						local v_57 = UserId:GetAttribute("PaidRandomRestricted") ~= false
					end

					Level_5 = not v_58

					if Level_5 then
						Level_5 = v_51.Item == nil and true or Outfits.inShop(v_51.Item)
					end
				end
			end

			button_5.Visible = Level_5
			local v_58 = button_5

			if flag_33 then
				local flag_33 = t("OWNED")
			else
				local flag_33 = robuxWords(v_51)
			end

			v_58.Text = flag_33
			v_58 = button_5.Text
			button_5:SetAttribute("Dim", string.sub(v_58, -2) ~= "R$")

			if flag_23 then
				local flag_33 = BuyBox.Size.X.Offset - 190
				local value_28 = flag_34 and Level_5 and 4 or 26
				button_4.Position = UDim2.fromOffset(flag_33, value_28)
				button_4.Size = UDim2.fromOffset(190, 38)
				v_51 = button_5

				if flag_34 then
					local v_59 = value_28 + 46
				end

				v_51.Position = UDim2.fromOffset(flag_33, value_28)
				button_5.Size = UDim2.fromOffset(190, 38)
				Status.Position = UDim2.fromOffset(0, 88)
				Status_3 = Status
				v_51 = flag_33 - 16
				Status_3.Size = UDim2.fromOffset(math.max(v_51, 60), 18)
			else
				button_4.Position = UDim2.fromOffset(0, 92)
				button_4.Size = UDim2.fromOffset(amount_5, 38)
				button_5.Position = UDim2.fromOffset(not flag_34 and 0 or amount_5 + 12, 92)
				button_5.Size = UDim2.fromOffset(amount_6, 38)
				Status_3 = (not flag_34 and 0 or amount_5 + 12) + (not Level_5 and 0 or amount_6 + 12)
				Status.Position = UDim2.fromOffset(Status_3 + 2, 92)
				Status.Size = UDim2.new(1, -(Status_3 + 2), 0, 38)
			end
		end
	end

	callback_2 = function(Chosen_3) --[[ Line: 1355 ]]
		--[[
		Upvalues:
			[1] = Chosen_2
			[2] = Status
			[3] = showPicked
			[4] = drawBox
		--]]
		if Chosen_2 and Chosen_2.Chosen then
			Chosen_2.Chosen(false)
		end

		Chosen_2 = Chosen_3

		if Chosen_3.Chosen then
			Chosen_3.Chosen(true)
		end

		Status.Text = ""
		showPicked(Chosen_3)
		drawBox()
	end

	callback_3 = function() --[[ Line: 1368 ]]
		--[[
		Upvalues:
			[1] = Ryo
			[2] = Economy
			[3] = UserId
			[4] = collectionData
			[5] = collection_9
			[6] = Visible
			[7] = collection_10
			[8] = NewDots
			[9] = text_4
			[10] = t
			[11] = drawBox
		--]]
		local v_60 = Ryo
		local v_61 = UserId:GetAttribute("Ryo")
		v_60.Text = Economy.format(type(v_61) ~= "number" and 0 or v_61)

		for index_22, collection_18 in collectionData do
			collection_18()
		end

		for index_23, collection_19 in collection_9 do
			collection_19()
		end

		v_61 = UserId:GetAttribute("PaidRandomRestricted") ~= false
		Visible.Visible = v_61

		for index_24, collection_20 in collection_10 do
			collection_20.Visible = not v_61
			NewDots.present("Shop.Boosts", collection_20.Name, not v_61)
		end

		local v_62 = UserId:GetAttribute("FreeSpins")
		v_60 = type(v_62) ~= "number" and 0 or v_62

		if v_61 then
			local amount_9 = 0
		else
			v_62 = UserId:GetAttribute("RenameSpins")
			v_61 = type(v_62) ~= "number" and 0 or v_62
		end

		text_4.Text = t("Spins: {count}", {
			["^,"] = nil,
			["count"] = v_60 + v_61
		})
		drawBox()
	end

	local function drawWords() --[[ Line: 1389 ]]
		--[[
		Upvalues:
			[1] = Heading
			[2] = Language
			[3] = t
			[4] = collection
			[5] = entryData
			[6] = capturedVar_u_37
			[7] = Names
			[8] = color
			[9] = flag
			[10] = callback_3
		--]]
		Heading.Text = Language.spaced(t("SHOP"))

		for index_25, collection_21 in collection do
			entryData[collection_21.Key].Text = Language.spaced(t(collection_21.Word))
		end

		capturedVar_u_37.Text = Names.oddsRich(color, Language.current())

		if flag then
			callback_3()
		end
	end

	drawWords()
	Language.changed(drawWords)

	v_u_1 = function() --[[ Line: 1407 ]]
		--[[
		Upvalues:
			[1] = ScreenScale
			[2] = InputMode
			[3] = amount_2
			[4] = Panel
			[5] = uiStyle_2
			[6] = GuiService
			[7] = Heading
			[8] = frame
			[9] = Ryo
			[10] = collection
			[11] = entryData
			[12] = Back
			[13] = BoostsTable
			[14] = layoutItems
			[15] = flag_23
			[16] = amount_3
			[17] = BuyBand
			[18] = BuyBox
			[19] = Kind
			[20] = Title_2
			[21] = Line_4
			[22] = amount_5
			[23] = amount_6
			[24] = drawBox
			[25] = DragArea
			[26] = DragHint
			[27] = frameMarket
		--]]
		local camera_2 = workspace.CurrentCamera
		local vector2_2 = ScreenScale.get()
		local Heading_2 = math.max(vector2_2, 0.01)

		if camera_2 then
			vector2_2 = camera_2.ViewportSize / Heading_2
		else
			vector2_2 = Vector2.new(1280, 720)
		end

		camera_2 = InputMode.isTouch()
		local amount_10 = vector2_2.X * 0.5
		local value_29 = math.floor(amount_10)
		amount_2 = math.max(600, value_29)
		Panel.Position = UDim2.fromOffset(-400, -400)
		Panel.Size = UDim2.new(0, amount_2 + 400 + 70, 1, 800)
		value_29 = amount_2 + 400 + 70
		uiStyle_2.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new((amount_2 + 400) / value_29, 0), NumberSequenceKeypoint.new(1, 1) })
		value_29 = amount_2 - 64
		amount_10 = 16

		if camera_2 then
			local Y = GuiService:GetGuiInset().Y
			local value_30 = math.max(GuiService.TopbarInset.Max.Y, Y) / Heading_2
			local value_31 = GuiService.TopbarInset.Min.X / Heading_2
			Heading.AnchorPoint = Vector2.new(0, 0.5)
			Heading.TextXAlignment = Enum.TextXAlignment.Left
			Heading.TextYAlignment = Enum.TextYAlignment.Center
			Heading.TextSize = 26
			Heading_2 = Heading
			local amount_11 = value_31 + 16
			Heading_2.Position = UDim2.fromOffset(math.max(32, amount_11), value_30 / 2)
			frame.Visible = false
			amount_11 = value_30 + 8
			Ryo.Position = UDim2.fromOffset(value_29 + 32 - 260, amount_11 + 4)
		else
			Heading.AnchorPoint = Vector2.zero
			Heading.TextXAlignment = Enum.TextXAlignment.Left
			Heading.TextYAlignment = Enum.TextYAlignment.Top
			Heading.TextSize = 40
			Heading.Position = UDim2.fromOffset(30, amount_10)
			frame.Visible = true
			frame.Position = UDim2.fromOffset(32, amount_10 + 54)
			Ryo.Position = UDim2.fromOffset(value_29 + 32 - 260, amount_10 + 18)
			local amount_11 = amount_10 + 70
		end

		amount_10 = 32

		for index_26, collection_22 in collection do
			value_30.Position = UDim2.fromOffset(amount_10, amount_11)
			amount_10 = amount_10 + (entryData[collection_22.Key].Size.X.Offset + 16)
		end

		local value_30 = amount_11 + 42
		local amount_11 = vector2_2.Y - 36 - 16
		Back.Position = UDim2.fromOffset(32, amount_11)

		for index_27, Boost in BoostsTable do
			Boost.Position = UDim2.fromOffset(32, value_30)
			Heading_2 = value_29 + 8
			local v_63 = amount_11 - 10 - value_30
			Boost.Size = UDim2.fromOffset(Heading_2, (math.max(100, v_63)))
		end

		layoutItems(value_29)
		value_29 = vector2_2.X - amount_2
		amount_11 = amount_2 + 70
		value_30 = vector2_2.X - amount_11 - 16
		amount_10 = value_30 - 32
		flag_23 = amount_10 >= 440
		local value_32 = flag_23 and 124 or 158
		Heading_2 = vector2_2.Y - 16 - value_32
		BuyBand.Position = UDim2.fromOffset(amount_11, Heading_2)
		BuyBand.Size = UDim2.fromOffset(value_30, value_32)
		BuyBox.Position = UDim2.fromOffset(amount_11 + 16, Heading_2 + 8)
		BuyBox.Size = UDim2.fromOffset(amount_10, value_32 - 16)

		if flag_23 then
			amount_11 = amount_10 - 190 - 16
		else
			amount_11 = amount_10
		end

		for index_28, size in { Kind, Title_2, Line_4 } do
			size.Size = UDim2.fromOffset(amount_11, size.Size.Y.Offset)
		end

		amount_11 = (amount_10 - 12) * 0.56
		value_30 = math.floor(amount_11)
		amount_5 = math.clamp(value_30, 120, 210)
		value_30 = amount_10 - 12 - amount_5
		amount_6 = math.clamp(value_30, 90, 160)
		drawBox()
		DragArea.Position = UDim2.fromOffset(amount_2, 0)
		DragArea.Size = UDim2.fromOffset(value_29, Heading_2)
		DragHint.Position = UDim2.fromOffset(vector2_2.X - 16 - 200, Heading_2 - 26)
		frameMarket()
	end

	ScreenScale.changed(function() --[[ Line: 1483 ]]
		--[[
		Upvalues:
			[1] = v_u_1
		--]]
		task.defer(v_u_1)
	end)
	InputMode.changed(function() --[[ Line: 1486 ]]
		--[[
		Upvalues:
			[1] = v_u_1
		--]]
		task.defer(v_u_1)
	end)
	GuiService:GetPropertyChangedSignal("TopbarInset"):Connect(v_u_1)
	workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(v_u_1)

	for index_29, entry_10 in {
		"Ryo",
		"Owned",
		"Level",
		"FreeSpins",
		"RenameSpins",
		"PaidRandomRestricted",
		"BoostUntil",
		"DoubleXP",
		"XPBoost",
		"DoubleRyo"
	} do
		UserId:GetAttributeChangedSignal(entry_10):Connect(function() --[[ Line: 1493 ]]
			--[[
			Upvalues:
				[1] = flag
				[2] = callback_3
			--]]
			if flag then
				callback_3()
			end
		end)
	end

	UserId:GetAttributeChangedSignal("PaidRandomRestricted"):Connect(function() --[[ Line: 1500 ]]
		--[[
		Upvalues:
			[1] = collection_10
			[2] = NewDots
			[3] = UserId
		--]]
		for index_30, collection_23 in collection_10 do
			NewDots.present("Shop.Boosts", collection_23.Name, UserId:GetAttribute("PaidRandomRestricted") == false)
		end
	end)
	task.spawn(function() --[[ Line: 1506 ]]
		--[[
		Upvalues:
			[1] = flag
			[2] = Chosen_2
			[3] = drawBox
		--]]
		while true do
			repeat
				task.wait(1)
			until flag and (Chosen_2 and Chosen_2.Key == "Boost")

			drawBox()
		end
	end)
	showTab("Items")
	Shop_2.Parent = UserId:WaitForChild("PlayerGui")

	callback = function() --[[ Line: 1517 ]]
		--[[
		Upvalues:
			[1] = flag
			[2] = param_2
			[3] = Chosen_2
			[4] = Kind
			[5] = Title_2
			[6] = Line_4
			[7] = button_4
			[8] = button_5
			[9] = Ryo
			[10] = text_4
			[11] = Status
			[12] = Visible
			[13] = amount_2
			[14] = shopPreview
		--]]
		local state_table_11 = {
			nil,
			["GetAttribute"] = nil,
			["type"] = nil,
			["number"] = nil,
			["PaidRandomRestricted"] = nil,
			["restricted"] = nil,
			["ryoScale"] = nil,
			["math"] = nil,
			["floor"] = nil,
			["tostring"] = nil,
			["string"] = nil,
			["reverse"] = nil,
			["gsub"] = nil,
			["(%d%d%d)"] = nil,
			["Shown"] = flag,
			["Tab"] = param_2
		}
		local v_64

		if Chosen_2 then
			v_64 = Chosen_2.Key
		else
			v_64 = nil
		end

		state_table_11.Selected = v_64
		state_table_11.Kind = Kind.Text
		state_table_11.Title = Title_2.Text
		state_table_11.Line = Line_4.Text

		if button_4.Visible then
			v_64 = button_4.Text
		else
			v_64 = nil
		end

		state_table_11.BuyRyo = v_64

		if button_5.Visible then
			v_64 = button_5.Text
		else
			v_64 = nil
		end

		state_table_11.BuyRobux = v_64
		state_table_11.Ryo = Ryo.Text
		state_table_11.Spins = text_4.Text
		state_table_11.Status = Status.Text
		state_table_11.Restricted = Visible.Visible
		state_table_11.PanelWidth = amount_2
		state_table_11.Preview = shopPreview.state()
		return state_table_11
	end

	if RunService:IsStudio() then
		local StudioShopInput = Instance.new("BindableFunction")
		StudioShopInput.Name = "StudioShopInput"

		local function OnInvoke(self_6: string?, flag_35) --[[ Line: 1538 ]]
			--[[
			Upvalues:
				[1] = BoostsTable
				[2] = showTab
				[3] = entry
				[4] = callback_2
				[5] = Chosen_2
				[6] = buyWithRyo
				[7] = shopPreview
				[8] = closeTable
				[9] = callback
			--]]
			local param_23 = flag_35 == "Spins" and "Boosts" or flag_35

			if self_6 == "Tab" and BoostsTable[param_23] then
				showTab(param_23)
			elseif self_6 == "Select" and entry[flag_35] then
				callback_2(entry[flag_35])
			elseif self_6 == "Buy" and Chosen_2 then
				task.spawn(buyWithRyo, Chosen_2)
				task.wait(0.2)
			elseif self_6 == "Ryo" and entry[flag_35] then
				task.spawn(buyWithRyo, entry[flag_35], true)
				task.wait(0.6)
			elseif self_6 == "Turn" and type(flag_35) == "number" then
				shopPreview.turn(flag_35)
			elseif self_6 == "Hold" then
				if flag_35 ~= "Ready" and flag_35 ~= "Drawn" then
					flag_35 = nil
				end

				shopPreview.hold(flag_35)
			elseif self_6 == "Posed" then
				shopPreview.posed(flag_35 ~= false)
			elseif self_6 == "Close" then
				task.spawn(closeTable.close)
			end

			return callback()
		end
		StudioShopInput.OnInvoke = OnInvoke

		StudioShopInput.Parent = ReplicatedStorage
	end
end
closeTable.start = start

return closeTable
