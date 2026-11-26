-- [[ game.StarterPlayer.StarterPlayerScripts.Client.PadGlyph ]]
-- Decompiled with x2125.xyz
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TextService = game:GetService("TextService")
local UserInputService = game:GetService("UserInputService")
local Controls = require(ReplicatedStorage:WaitForChild("Shared").Controls)
local v_1 = {}
local flag = utf8.char(57344)
local capturedVar_u_2 = utf8.char(57345)
local value = utf8.char(160)
local collection = {}

local function token(self: string) --[[ Line: 55 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = capturedVar_u_2
	--]]
	return flag .. self .. capturedVar_u_2
end
v_1.token = token

local entry = {}

for index in Controls.PadAllowed do
	entry[string.lower(index)] = index
end

entry.buttona = "ButtonA"
entry.thumbstick1 = "Thumbstick1"
entry.thumbstick2 = "Thumbstick2"

local function isToken(self_2: string) --[[ Line: 68 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = capturedVar_u_2
	--]]
	return string.match(self_2, "^" .. flag .. "%w+" .. capturedVar_u_2 .. "$") ~= nil
end
v_1.isToken = isToken

local function playStation() --[[ Line: 72 ]]
	--[[
	Upvalues:
		[1] = UserInputService
	--]]
	local GetStringForKeyCode, v_3 = pcall(UserInputService.GetStringForKeyCode, UserInputService, Enum.KeyCode.ButtonA)

	if GetStringForKeyCode then
		GetStringForKeyCode = v_3 == "ButtonCross"
	end

	return GetStringForKeyCode
end

local function pictureOf(param: string) --[[ Line: 77 ]]
	--[[
	Upvalues:
		[1] = UserInputService
	--]]
	local function v_4() --[[ Line: 78 ]]
		--[[
		Upvalues:
			[1] = UserInputService
			[2] = param
		--]]
		return UserInputService:GetImageForKeyCode(Enum.KeyCode[param])
	end

	local v_5, v_6 = pcall(v_4)
	return (not v_5 or type(v_6) ~= "string") and "" or v_6
end

local function inWords(param_2: string) --[[ Line: 85 ]]
	--[[
	Upvalues:
		[1] = UserInputService
		[2] = flag
		[3] = capturedVar_u_2
		[4] = Controls
		[5] = entry
	--]]
	local GetStringForKeyCode_2, v_7 = pcall(UserInputService.GetStringForKeyCode, UserInputService, Enum.KeyCode.ButtonA)

	if GetStringForKeyCode_2 then
		GetStringForKeyCode_2 = v_7 == "ButtonCross"
	end

	return string.gsub(param_2, flag .. "(%w+)" .. capturedVar_u_2, function(param_3: string) --[[ Line: 87 ]]
		--[[
		Upvalues:
			[1] = Controls
			[2] = entry
			[3] = GetStringForKeyCode_2
		--]]
		return Controls.padLabel(entry[string.lower(param_3)] or param_3, GetStringForKeyCode_2)
	end)
end

local function scaleOf(Parent: userdata) --[[ Line: 93 ]]
	while Parent do
		local UIScale = Parent:FindFirstChildOfClass("UIScale")

		if UIScale then
			local value_2 = value_2 * UIScale.Scale
		end

		if Parent:IsA("LayerCollector") then
			break
		end

		Parent = Parent.Parent
	end

	return 1
end

local function measure(FontFace: userdata, text: string, param_4: number) --[[ Line: 127 ]]
	--[[
	Upvalues:
		[1] = collection
		[2] = TextService
		[3] = scaleOf
	--]]
	local Probe = collection[FontFace]

	if Probe then
		Probe = Probe.Probe
	end

	if Probe ~= nil then
		Probe.TextWrapped = param_4 < 100000
		Probe.Size = UDim2.fromOffset(param_4 >= 100000 and 8000 or param_4, 4000)
		Probe.Text = text
		local v_9 = Probe.TextBounds
		Probe = scaleOf(FontFace)
		return v_9 / math.max(Probe, 0.01)
	end

	local v_9 = Instance.new("GetTextBoundsParams")
	v_9.Text = text
	v_9.Font = FontFace.FontFace
	v_9.Size = FontFace.TextSize
	v_9.Width = param_4
	v_9.RichText = FontFace.RichText
	return TextService:GetTextBoundsAsync(v_9)
end

local function makeProbe(FontFace_2: userdata) --[[ Line: 145 ]]
	local PadGlyphProbe = Instance.new("TextLabel")
	PadGlyphProbe.Name = "PadGlyphProbe"
	PadGlyphProbe.BackgroundTransparency = 1
	PadGlyphProbe.TextTransparency = 1
	PadGlyphProbe.Active = false
	PadGlyphProbe.Position = UDim2.fromOffset(-20000, -20000)
	PadGlyphProbe.FontFace = FontFace_2.FontFace
	PadGlyphProbe.TextSize = FontFace_2.TextSize
	PadGlyphProbe.RichText = FontFace_2.RichText
	PadGlyphProbe.TextXAlignment = Enum.TextXAlignment.Left
	PadGlyphProbe.TextYAlignment = Enum.TextYAlignment.Top
	PadGlyphProbe.Text = ""
	PadGlyphProbe.Parent = FontFace_2
	return PadGlyphProbe
end

local function piece(param_5: string, value_3: number, param_6: number, flag_2: boolean) --[[ Line: 164 ]]
	local v_10 = string.sub(param_5, value_3, param_6)

	if not flag_2 then
		return v_10
	end

	local entryTable = {}

	local function walk(param_7: string) --[[ Line: 170 ]]
		--[[
		Upvalues:
			[1] = entryTable
		--]]
		for index_2, entry_2, flag_14 in string.gmatch(param_7, "<(/?)(%a+)([^>]*)>") do
			if index_2 == "/" then
				for index_3 = #entryTable, 1, -1 do
					if string.match(entryTable[index_3], "^<(%a+)") ~= entry_2 then
						continue
					end

					table.remove(entryTable, index_3)
					break
				end
			elseif string.sub(flag_14, -1) ~= "/" then
				local v_12 = "<" .. entry_2 .. flag_14 .. ">"
				table.insert(entryTable, v_12)
			end
		end
	end

	local v_13 = value_3 - 1
	walk((string.sub(param_5, 1, v_13)))
	local v_14 = table.concat(entryTable)
	walk(v_10)

	for index_4 = #entryTable, 1, -1 do
		local v_15 = v_15 .. "</" .. string.match(entryTable[index_4], "^<(%a+)") .. ">"
	end

	return v_14 .. v_10 .. ""
end

local function clear(Images) --[[ Line: 194 ]]
	for index_5, entry_3 in Images.Images do
		entry_3:Destroy()
	end

	table.clear(Images.Images)
end

local function place(color: userdata, Version, flag_3: number) --[[ Line: 203 ]]
	--[[
	Upvalues:
		[1] = UserInputService
		[2] = flag
		[3] = capturedVar_u_2
		[4] = Controls
		[5] = entry
		[6] = scaleOf
		[7] = makeProbe
		[8] = measure
		[9] = value
		[10] = piece
		[11] = RunService
	--]]
	local function fallBack() --[[ Line: 205 ]]
		--[[
		Upvalues:
			[1] = Version
			[2] = flag_3
			[3] = capturedVar_u_48
			[4] = UserInputService
			[5] = flag
			[6] = capturedVar_u_2
			[7] = Controls
			[8] = entry
			[9] = color
		--]]
		if Version.Version == flag_3 then
			local Images_2 = Version

			for index_6, entry_4 in Images_2.Images do
				entry_4:Destroy()
			end

			table.clear(Images_2.Images)
			Version.Words = true
			local Version_2 = Version
			local GetStringForKeyCode_3, v_16 = pcall(UserInputService.GetStringForKeyCode, UserInputService, Enum.KeyCode.ButtonA)

			if GetStringForKeyCode_3 then
				GetStringForKeyCode_3 = v_16 == "ButtonCross"
			end

			Version_2.Written = string.gsub(capturedVar_u_48, flag .. "(%w+)" .. capturedVar_u_2, function(param_8: string) --[[ Line: 87 ]]
				--[[
				Upvalues:
					[1] = Controls
					[2] = entry
					[3] = GetStringForKeyCode_3
				--]]
				return Controls.padLabel(entry[string.lower(param_8)] or param_8, GetStringForKeyCode_3)
			end)
			color.Text = Version.Written
		end
	end

	local flag_4 = string.match(Version.Raw, "^%s*" .. flag .. "(%w+)" .. capturedVar_u_2 .. "%s*$")

	if flag_4 then
		local flag_5 = entry[string.lower(flag_4)]
		local text_2

		if flag_5 then
			local function v_17() --[[ Line: 78 ]]
				--[[
				Upvalues:
					[1] = UserInputService
					[2] = flag_5
				--]]
				return UserInputService:GetImageForKeyCode(Enum.KeyCode[flag_5])
			end

			local v_18, v_19 = pcall(v_17)
			text_2 = (not v_18 or type(v_19) ~= "string") and "" or v_19
		else
			text_2 = ""
		end

		if text_2 == "" then
			return fallBack()
		end

		Version.Words = false
		Version.Written = " "
		color.Text = " "
		local X = color.AbsoluteSize / scaleOf(color)
		local uiStyle = color:FindFirstChildOfClass("UIPadding")
		local value_4 = not uiStyle and 0 or uiStyle.PaddingLeft.Offset + uiStyle.PaddingLeft.Scale * X.X
		local value_5 = not uiStyle and 0 or uiStyle.PaddingRight.Offset + uiStyle.PaddingRight.Scale * X.X
		local value_6 = X.Y * 0.95
		local value_7 = X.X - value_4 - value_5
		local v_20 = math.min(value_6, value_7) + 0.5
		local v_21 = math.floor(v_20)
		local v_22 = math.max(8, v_21)
		local PadGlyph_2 = Instance.new("ImageLabel")
		PadGlyph_2.Name = "PadGlyph"
		PadGlyph_2.BackgroundTransparency = 1
		PadGlyph_2.Image = text_2
		PadGlyph_2.ScaleType = Enum.ScaleType.Fit
		PadGlyph_2.Size = UDim2.fromOffset(v_22, v_22)
		local TextXAlignment = color.TextXAlignment
		PadGlyph_2.AnchorPoint = Vector2.new(TextXAlignment == Enum.TextXAlignment.Left and 0 or (TextXAlignment == Enum.TextXAlignment.Right and 1 or 0.5), 0.5)
		PadGlyph_2.Position = UDim2.new(PadGlyph_2.AnchorPoint.X, 0, 0.5, 0)
		PadGlyph_2.ImageTransparency = color.TextTransparency
		PadGlyph_2.ImageColor3 = color.TextColor3
		PadGlyph_2.ZIndex = color.ZIndex + 1
		PadGlyph_2.Active = false

		for index_7, entry_5 in Version.Images do
			entry_5:Destroy()
		end

		table.clear(Version.Images)
		PadGlyph_2.Parent = color
		table.insert(Version.Images, PadGlyph_2)
	else
		if color.TextScaled then
			return fallBack()
		end

		local RichText = color.RichText
		local v_23 = color.TextSize * 1.35 + 0.5
		local value_8 = math.floor(v_23)

		if Version.Probe then
			Version.Probe:Destroy()
		end

		local flag_6 = makeProbe(color)
		Version.Probe = flag_6

		local function v_43() --[[ Line: 260 ]]
			--[[
			Upvalues:
				[1] = measure
				[2] = color
				[3] = value
				[4] = value_8
				[5] = capturedVar_u_48
				[6] = flag
				[7] = capturedVar_u_2
				[8] = entry
				[9] = UserInputService
				[10] = Version
				[11] = flag_3
				[12] = scaleOf
				[13] = RichText
				[14] = piece
			--]]
			local X_2 = measure(color, "|", 100000).X
			local value_9 = (measure(color, "|" .. string.rep(value, 10) .. "|", 100000).X - 2 * X_2) / 10

			if value_9 <= 0 then
				error("no width for a space")
			end

			local v_24 = (value_8 + 2) / value_9
			local v_25 = math.ceil(v_24)
			local value_10 = string.rep(value, (math.max(1, v_25)))
			local v_26 = value_9 * #value_10 / #value
			local amount = 1
			local text_3 = ""
			local collectionTable = {}

			while true do
				while true do
					local value_11, v_27, v_28 = string.find(capturedVar_u_48, flag .. "(%w+)" .. capturedVar_u_2, amount)

					if value_11 == nil then
						local value_12 = text_3 .. string.sub(capturedVar_u_48, amount)

						if Version.Version ~= flag_3 then
							return
						end

						Version.Words = false
						Version.Written = value_12
						color.Text = value_12
						local value_13 = scaleOf(color)
						local X_3 = color.AbsoluteSize / value_13
						local uiStyle_2 = color:FindFirstChildOfClass("UIPadding")
						local value_14 = not uiStyle_2 and 0 or uiStyle_2.PaddingLeft.Offset + uiStyle_2.PaddingLeft.Scale * X_3.X
						local value_15 = not uiStyle_2 and 0 or uiStyle_2.PaddingRight.Offset + uiStyle_2.PaddingRight.Scale * X_3.X
						local value_16 = not uiStyle_2 and 0 or uiStyle_2.PaddingTop.Offset + uiStyle_2.PaddingTop.Scale * X_3.Y
						local value_17 = not uiStyle_2 and 0 or uiStyle_2.PaddingBottom.Offset + uiStyle_2.PaddingBottom.Scale * X_3.Y
						local vector2 = Vector2.new(X_3.X - value_14 - value_15, X_3.Y - value_16 - value_17)
						local amount_2

						if color.TextWrapped then
							amount_2 = math.max(vector2.X, 1)
						else
							amount_2 = 100000
						end

						local Y = measure(color, "Ag", 100000).Y
						local Y_2 = measure(color, value_12, amount_2)
						local amount_3

						if color.TextYAlignment == Enum.TextYAlignment.Top then
							amount_3 = 0
						elseif color.TextYAlignment == Enum.TextYAlignment.Bottom then
							amount_3 = vector2.Y - Y_2.Y
						else
							amount_3 = (vector2.Y - Y_2.Y) / 2
						end

						local collectionState = { 0 }
						local flag_7 = false

						for index_8 = 1, #value_12 do
							local flag_8 = string.byte(value_12, index_8)

							if RichText and flag_8 == 60 then
								flag_7 = true
							elseif RichText and flag_8 == 62 then
								flag_7 = false
							elseif not flag_7 and (flag_8 == 32 or flag_8 == 10) then
								table.insert(collectionState, index_8)
							end
						end

						local function tallTo(value_18: number) --[[ Line: 326 ]]
							--[[
							Upvalues:
								[1] = value_12
								[2] = measure
								[3] = color
								[4] = piece
								[5] = RichText
								[6] = amount_2
							--]]
							while value_18 > 1 do
								if not string.find(string.sub(value_12, value_18, value_18), "[ \n]") then
									break
								end

								value_18 = value_18 - 1
							end

							return measure(color, piece(value_12, 1, value_18, RichText) .. "|", amount_2).Y
						end

						local collectionData = {}

						for index_9, collection_2 in collectionTable do
							local value_19 = collection_2.At + #value_10 - 1
							local Y_3 = measure(color, piece(value_12, 1, value_19, RichText) .. "|", amount_2).Y
							local v_29 = 1

							for index_10, collection_3 in collectionState do
								if collection_3 >= collection_2.At then
									continue
								end

								v_29 = index_10
							end

							local index_11 = v_29
							local amount_4 = 1

							while amount_4 < v_29 do
								local value_20 = (amount_4 + v_29) // 2
								local flag_9

								if value_20 < index_11 then
									flag_9 = collectionState[value_20 + 1] - 1
								else
									flag_9 = value_19
								end

								if tallTo(flag_9) >= Y_3 - 0.5 then
									v_29 = value_20
								else
									amount_4 = value_20 + 1
								end
							end

							local value_21 = collectionState[amount_4] + 1
							local v_30 = collection_2.At - 1
							local value_22 = string.find(string.reverse((string.sub(value_12, value_21, v_30))), "\n", 1, true)

							if value_22 then
								value_21 = collection_2.At - value_22 + 1
							end

							local value_23 = measure(color, piece(value_12, value_21, collection_2.At - 1, RichText) .. "|", 100000).X - X_2
							local v_31 = measure(color, piece(value_12, value_21, value_19, RichText) .. "|", 100000).X - X_2 - value_23
							local value_24 = math.max(v_31, v_26)

							if color.TextXAlignment ~= Enum.TextXAlignment.Left then
								local collection_4 = {}

								for index_12, collection_5 in collectionState do
									if value_19 >= collection_5 - 1 then
										continue
									end

									local v_32 = collection_5 - 1
									table.insert(collection_4, v_32)
								end

								local v_33 = #value_12
								table.insert(collection_4, v_33)

								for index_13, collection_6 in collection_4 do
									local find = string.find
									local flag_10 = value_19 + 1

									if find(string.sub(value_12, flag_10, collection_6), "\n", 1, true) or tallTo(collection_6) > Y_3 + 0.5 then
										break
									end

									local collection_7 = collection_6
								end

								local value_25 = measure(color, piece(value_12, value_21, value_19, RichText) .. "|", 100000).X - X_2
								local value_26 = vector2.X - value_25

								if color.TextXAlignment == Enum.TextXAlignment.Center then
									value_26 = value_26 / 2
								end

								value_23 = value_23 + value_26
							end

							local PadGlyph = Instance.new("ImageLabel")
							PadGlyph.Name = "PadGlyph"
							PadGlyph.BackgroundTransparency = 1
							local Button = collection_2.Button

							local function v_34() --[[ Line: 78 ]]
								--[[
								Upvalues:
									[1] = UserInputService
									[2] = Button
								--]]
								return UserInputService:GetImageForKeyCode(Enum.KeyCode[Button])
							end

							local v_35, v_36 = pcall(v_34)
							PadGlyph.Image = (not v_35 or type(v_36) ~= "string") and "" or v_36
							PadGlyph.ScaleType = Enum.ScaleType.Fit
							PadGlyph.Size = UDim2.fromOffset(value_8, value_8)
							local v_37 = value_23 + (value_24 - value_8) / 2 + 0.5
							local v_38 = math.floor(v_37)
							local v_39 = amount_3 + Y_3 - Y + (Y - value_8) / 2 + 0.5
							PadGlyph.Position = UDim2.fromOffset(v_38, (math.floor(v_39)))
							PadGlyph.ImageTransparency = color.TextTransparency
							PadGlyph.ImageColor3 = color.TextColor3
							PadGlyph.ZIndex = color.ZIndex + 1
							PadGlyph.Active = false
							table.insert(collectionData, PadGlyph)
						end

						if Version.Version == flag_3 then
							local Images_3 = Version

							for index_14, entry_6 in Images_3.Images do
								entry_6:Destroy()
							end

							table.clear(Images_3.Images)

							for index_15, collection_8 in collectionData do
								collection_8.Parent = color
								table.insert(Version.Images, collection_8)
							end
						else
							for index_16, collection_9 in collectionData do
								collection_9:Destroy()
							end
						end
					end

					local v_40 = value_11 - 1
					local value_27 = text_3 .. string.sub(capturedVar_u_48, amount, v_40)
					local flag_11 = entry[string.lower(v_28)]

					if flag_11 == nil then
						break
					end

					local function v_41() --[[ Line: 78 ]]
						--[[
						Upvalues:
							[1] = UserInputService
							[2] = flag_11
						--]]
						return UserInputService:GetImageForKeyCode(Enum.KeyCode[flag_11])
					end

					local flag_12, v_42 = pcall(v_41)

					if ((not flag_12 or type(v_42) ~= "string") and "" or v_42) == "" then
						error("no picture for " .. tostring(v_28))
					end

					local state_table = {
						["Instance"] = nil,
						["new"] = nil,
						["At"] = #value_27 + 1,
						["Button"] = flag_11
					}
					table.insert(collectionTable, state_table)
					text_3 = value_27 .. value_10
					amount = v_27 + 1
				end

				error("no picture for " .. tostring(v_28))
				local state_table = {
					["Instance"] = nil,
					["new"] = nil,
					["At"] = #value_27 + 1,
					["Button"] = flag_11
				}
				table.insert(collectionTable, state_table)
				text_3 = value_27 .. value_10
				amount = v_27 + 1
			end
		end

		local flag_13, v_44 = pcall(v_43)

		if Version.Probe == flag_6 then
			Version.Probe = nil
		end

		flag_6:Destroy()

		if not flag_13 then
			if RunService:IsStudio() then
				warn("[pad glyph] " .. color:GetFullName() .. ": " .. tostring(v_44))
			end

			if Version.Version ~= flag_3 then
				return
			end

			for index_17, entry_7 in Version.Images do
				entry_7:Destroy()
			end

			table.clear(Version.Images)
			Version.Words = true
			local GetStringForKeyCode_4, v_45 = pcall(UserInputService.GetStringForKeyCode, UserInputService, Enum.KeyCode.ButtonA)

			if GetStringForKeyCode_4 then
				GetStringForKeyCode_4 = v_45 == "ButtonCross"
			end

			Version.Written = string.gsub(capturedVar_u_48, flag .. "(%w+)" .. capturedVar_u_2, function(param_9: string) --[[ Line: 87 ]]
				--[[
				Upvalues:
					[1] = Controls
					[2] = entry
					[3] = GetStringForKeyCode_4
				--]]
				return Controls.padLabel(entry[string.lower(param_9)] or param_9, GetStringForKeyCode_4)
			end)
			color.Text = Version.Written
		end
	end
end

local function refresh(color_2: userdata) --[[ Line: 421 ]]
	--[[
	Upvalues:
		[1] = collection
		[2] = flag
		[3] = place
	--]]
	local Version_3 = collection[color_2]
	local text_4 = color_2.Text

	if Version_3 and text_4 == Version_3.Written then
		return
	elseif Version_3 and (Version_3.Written and text_4 == Version_3.Raw) then
		color_2.Text = Version_3.Written
		return
	elseif string.find(text_4, flag, 1, true) then
		if Version_3 == nil then
			local config = {
				["string"] = nil,
				["token"] = nil,
				["ButtonA"] = 0,
				["$"] = nil,
				["GetImageForKeyCode"] = false,
				[""] = nil,
				["Raw"] = text_4,
				["Images"] = {},
				["Connections"] = {}
			}
			collection[color_2] = config
			local AbsoluteSize = color_2:GetPropertyChangedSignal("AbsoluteSize")

			local function AbsoluteSizeCallback() --[[ Line: 443 ]]
				--[[
				Upvalues:
					[1] = config
					[2] = place
					[3] = color_2
				--]]
				if config.Written and not config.Words then
					config.Version = config.Version + 1
					task.spawn(place, color_2, config, config.Version)
				end
			end

			table.insert(config.Connections, AbsoluteSize:Connect(AbsoluteSizeCallback))
			local TextTransparency = color_2:GetPropertyChangedSignal("TextTransparency")
			table.insert(config.Connections, TextTransparency:Connect(function() --[[ Line: 449 ]]
				--[[
				Upvalues:
					[1] = config
					[2] = color_2
				--]]
				for index_18, entry_8 in config.Images do
					entry_8.ImageTransparency = color_2.TextTransparency
				end
			end))
			local TextColor3 = color_2:GetPropertyChangedSignal("TextColor3")
			table.insert(config.Connections, TextColor3:Connect(function() --[[ Line: 454 ]]
				--[[
				Upvalues:
					[1] = config
					[2] = color_2
				--]]
				for index_19, entry_9 in config.Images do
					entry_9.ImageColor3 = color_2.TextColor3
				end
			end))
			color_2.Destroying:Connect(function() --[[ Line: 459 ]]
				--[[
				Upvalues:
					[1] = collection
					[2] = color_2
				--]]
				collection[color_2] = nil
			end)
		end

		Version_3.Raw = text_4
		Version_3.Version = Version_3.Version + 1
		task.spawn(place, color_2, Version_3, Version_3.Version)
	elseif Version_3 then
		for index_20, entry_10 in Version_3.Images do
			entry_10:Destroy()
		end

		table.clear(Version_3.Images)
		Version_3.Raw = text_4
		Version_3.Written = nil
		Version_3.Version = Version_3.Version + 1
	end
end

local function watch(Name: userdata) --[[ Line: 469 ]]
	--[[
	Upvalues:
		[1] = refresh
	--]]
	if Name.Name ~= "PadGlyphProbe" then
		if Name:IsA("TextLabel") or Name:IsA("TextButton") then
			Name:GetPropertyChangedSignal("Text"):Connect(function() --[[ Line: 474 ]]
				--[[
				Upvalues:
					[1] = refresh
					[2] = Name
				--]]
				refresh(Name)
			end)
			refresh(Name)
		end
	end
end

local function start() --[[ Line: 481 ]]
	--[[
	Upvalues:
		[1] = Players
		[2] = watch
		[3] = collection
		[4] = flag
		[5] = place
		[6] = UserInputService
		[7] = RunService
		[8] = ReplicatedStorage
	--]]
	local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
	PlayerGui.DescendantAdded:Connect(watch)

	for index_21, entry_11 in PlayerGui:GetDescendants() do
		watch(entry_11)
	end

	local function again() --[[ Line: 488 ]]
		--[[
		Upvalues:
			[1] = collection
			[2] = flag
			[3] = place
		--]]
		for index_22, collection_10 in collection do
			if not (collection_10.Written and string.find(collection_10.Raw, flag, 1, true)) then
				continue
			end

			collection_10.Version = collection_10.Version + 1
			task.spawn(place, index_22, collection_10, collection_10.Version)
		end
	end

	UserInputService.GamepadConnected:Connect(again)
	UserInputService.GamepadDisconnected:Connect(again)

	if RunService:IsStudio() then
		local StudioPadGlyphInput = Instance.new("BindableFunction")
		StudioPadGlyphInput.Name = "StudioPadGlyphInput"

		local function OnInvoke() --[[ Line: 501 ]]
			--[[
			Upvalues:
				[1] = collection
			--]]
			local v_46 = {}

			for index_23, collection_11 in collection do
				if not collection_11.Written then
					continue
				end

				if collection_11.Words then
					local value_28 = value_28 + 1
				else
					local value_29 = value_29 + 1
				end

				local v_47 = {}

				for index_24, gui in collection_11.Images do
					local stateTableState = {
						["^"] = nil,
						["%w+"] = nil,
						["$"] = nil,
						["isToken"] = nil,
						["X"] = gui.Position.X.Offset,
						["Y"] = gui.Position.Y.Offset,
						["Size"] = gui.Size.X.Offset,
						["Image"] = gui.Image
					}
					table.insert(v_47, stateTableState)
				end

				local stateTableState = {
					["playStation"] = nil,
					["GetImageForKeyCode"] = nil,
					["token"] = nil,
					["type"] = nil,
					["Path"] = index_23:GetFullName(),
					["Text"] = collection_11.Written,
					["Words"] = collection_11.Words,
					["Spots"] = v_47
				}
				table.insert(v_46, stateTableState)
			end

			return {
				["padLabel"] = nil,
				["token"] = nil,
				["lower"] = nil,
				["Pictures"] = 0,
				["Words"] = 0,
				["Labels"] = v_46
			}
		end
		StudioPadGlyphInput.OnInvoke = OnInvoke

		StudioPadGlyphInput.Parent = ReplicatedStorage
	end
end
v_1.start = start

return v_1
