-- [[ game.StarterPlayer.StarterPlayerScripts.Client.ColourWheel ]]
-- Decompiled with x2125.xyz
local AssetService = game:GetService("AssetService")
local UserInputService = game:GetService("UserInputService")
local v_1 = {}
local color = Color3.fromRGB(26, 24, 22)
local color_2 = Color3.fromRGB(245, 242, 235)
local vector2 = Vector2.new(10, 14)
local WritePixelsBuffer = nil
local flag = nil
local flag_2 = false
local param = false
local collection = {}

local function rgb(value: number, value_2: number, value_3: number) --[[ Line: 62 ]]
	local value_4 = value * 6
	local value_5 = math.floor(value_4)
	value_4 = value * 6 - value_5
	local v_2 = value_3 * (1 - value_2)
	local v_3 = value_3 * (1 - value_4 * value_2)
	local v_4 = value_3 * (1 - (1 - value_4) * value_2)
	value_4 = value_5 % 6

	if value_4 == 0 then
		return value_3, v_4, v_2
	elseif value_4 == 1 then
		return v_3, value_3, v_2
	elseif value_4 == 2 then
		return v_2, value_3, v_4
	elseif value_4 == 3 then
		return v_2, v_3, value_3
	elseif value_4 == 4 then
		return v_4, v_2, value_3
	else
		return value_3, v_2, v_3
	end
end

local function picture() --[[ Line: 82 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = flag_2
		[3] = AssetService
		[4] = WritePixelsBuffer
	--]]
	if flag or flag_2 then
		return flag
	else
		local function v_5() --[[ Line: 86 ]]
			--[[
			Upvalues:
				[1] = AssetService
			--]]
			return AssetService:CreateEditableImage({
				nil,
				["Size"] = Vector2.new(256, 256)
			})
		end

		local flag_3, v_6 = pcall(v_5)

		if flag_3 and v_6 ~= nil then
			local flag_4 = buffer.create(262144)

			for index = 0, 255 do
				local value_6 = (index + 0.5 - 128) / 128

				for index_2 = 0, 255 do
					local value_7 = (index_2 + 0.5 - 128) / 128
					local v_7 = value_7 * value_7 + value_6 * value_6
					local value_8 = math.sqrt(v_7)
					local v_8 = (1 - value_8) * 128 + 0.5
					local value_9 = math.clamp(v_8, 0, 1)

					if value_9 <= 0 then
						continue
					end

					local value_10 = -value_6
					local value_11 = math.atan2(value_10, value_7) / (math.pi * 2) % 1
					local value_12 = math.min(value_8, 1)
					local v_9 = value_11 * 6
					local value_13 = math.floor(v_9)
					local value_14 = value_11 * 6 - value_13
					local amount = (1 - value_12) * 1
					local amount_2 = (1 - value_14 * value_12) * 1
					local amount_3 = (1 - (1 - value_14) * value_12) * 1
					local flag_5 = value_13 % 6

					if flag_5 == 0 then
						amount_2 = amount
						amount = amount_3
						amount_3 = 1
					elseif flag_5 == 1 then
						amount_3 = amount_2
						amount_2 = amount
						amount = 1
					elseif flag_5 == 2 then
						amount_2 = amount_3
						amount_3 = amount
						amount = 1
					elseif flag_5 == 3 then
						amount_3 = amount
						amount = amount_2
						amount_2 = 1
					elseif flag_5 == 4 then
						amount_2 = 1
					else
						amount_3 = 1
					end

					local value_15 = (index * 256 + index_2) * 4
					local v_10 = amount_3 * 255 + 0.5
					local v_11 = math.floor(v_10)
					buffer.writeu8(flag_4, value_15, v_11)
					local v_12 = value_15 + 1
					local v_13 = amount * 255 + 0.5
					local v_14 = math.floor(v_13)
					buffer.writeu8(flag_4, v_12, v_14)
					local v_15 = value_15 + 2
					local v_16 = amount_2 * 255 + 0.5
					local v_17 = math.floor(v_16)
					buffer.writeu8(flag_4, v_15, v_17)
					local v_18 = value_15 + 3
					local v_19 = value_9 * 255 + 0.5
					local v_20 = math.floor(v_19)
					buffer.writeu8(flag_4, v_18, v_20)
				end
			end

			local WritePixelsBuffer_2 = v_6.WritePixelsBuffer
			local zero = Vector2.zero
			local vector2_2 = Vector2.new(256, 256)

			if pcall(WritePixelsBuffer_2, v_6, zero, vector2_2, flag_4) then
				WritePixelsBuffer = v_6
				flag = Content.fromObject(v_6)
				return flag
			else
				v_6:Destroy()
				flag_2 = true
				return nil
			end
		else
			flag_2 = true
			return nil
		end
	end
end

local function round(param_2: userdata) --[[ Line: 121 ]]
	local uiStyle = Instance.new("UICorner")
	uiStyle.CornerRadius = UDim.new(1, 0)
	uiStyle.Parent = param_2
end

local function edge(param_3: userdata, color_3: userdata, param_4: number) --[[ Line: 127 ]]
	local uiStyle_2 = Instance.new("UIStroke")
	uiStyle_2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	uiStyle_2.Color = color_3
	uiStyle_2.Thickness = param_4
	uiStyle_2.Parent = param_3
	return uiStyle_2
end

local function hues() --[[ Line: 137 ]]
	local v_21 = {}

	for index_3 = 0, 6 do
		local v_22 = index_3 / 6
		local v_23 = index_3 / 6 % 1
		table.insert(v_21, ColorSequenceKeypoint.new(v_22, Color3.fromHSV(v_23, 1, 1)))
	end

	return ColorSequence.new(v_21)
end

local function follow(user_input: userdata, capCallback: (...any) -> ...any, flag_6: ((...any) -> ...any)?) --[[ Line: 148 ]]
	--[[
	Upvalues:
		[1] = UserInputService
	--]]
	local UserInputType = nil
	user_input.InputBegan:Connect(function(input) --[[ Line: 150 ]]
		--[[
		Upvalues:
			[1] = flag_6
			[2] = UserInputType
			[3] = capCallback
		--]]
		local UserInputType_2 = input.UserInputType

		if UserInputType_2 == Enum.UserInputType.MouseButton1 or UserInputType_2 == Enum.UserInputType.Touch then
			local vector2_3 = Vector2.new(input.Position.X, input.Position.Y)

			if not flag_6 or flag_6(vector2_3) then
				UserInputType = input
				capCallback(vector2_3)
			end
		else
			return
		end
	end)
	UserInputService.InputChanged:Connect(function(input_2) --[[ Line: 162 ]]
		--[[
		Upvalues:
			[1] = UserInputType
			[2] = capCallback
		--]]
		if UserInputType ~= nil then
			local flag_7

			if v_30.UserInputType == Enum.UserInputType.MouseButton1 then
				flag_7 = input_2.UserInputType == Enum.UserInputType.MouseMovement
			else
				flag_7 = false
			end

			if flag_7 or input_2 == v_30 then
				capCallback(Vector2.new(input_2.Position.X, input_2.Position.Y))
			end
		end
	end)
	UserInputService.InputEnded:Connect(function(input_3) --[[ Line: 172 ]]
		--[[
		Upvalues:
			[1] = UserInputType
		--]]
		local UserInputType_3 = UserInputType

		if UserInputType_3 and (input_3 == UserInputType_3 or UserInputType_3.UserInputType == Enum.UserInputType.MouseButton1 and input_3.UserInputType == Enum.UserInputType.MouseButton1) then
			UserInputType = nil
		end
	end)
end

local function wheel(self: userdata, param_5: number, capCallback_2: (...any) -> ...any) --[[ Line: 188 ]]
	--[[
	Upvalues:
		[1] = color
		[2] = color_2
		[3] = param
		[4] = picture
		[5] = hues
		[6] = collection
		[7] = follow
	--]]
	local Wheel = Instance.new("TextButton")
	Wheel.Name = "Wheel"
	Wheel.Text = ""
	Wheel.AutoButtonColor = false
	Wheel.BackgroundTransparency = 1
	Wheel.Size = UDim2.fromOffset(param_5, param_5)
	Wheel.Parent = self
	local text = ""
	local collectionTable = {}
	local Rim = Instance.new("Frame")
	Rim.Name = "Rim"
	Rim.BackgroundTransparency = 1
	Rim.Size = UDim2.fromScale(1, 1)
	Rim.ZIndex = 4
	local uiStyle_3 = Instance.new("UICorner")
	uiStyle_3.CornerRadius = UDim.new(1, 0)
	uiStyle_3.Parent = Rim
	local uiStyle_4 = Instance.new("UIStroke")
	uiStyle_4.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	uiStyle_4.Color = color
	uiStyle_4.Thickness = 1
	uiStyle_4.Parent = Rim
	Rim.Parent = Wheel
	local Knob_2 = Instance.new("Frame")
	Knob_2.Name = "Knob"
	Knob_2.AnchorPoint = Vector2.new(0.5, 0.5)
	Knob_2.Size = UDim2.fromOffset(14, 14)
	Knob_2.BackgroundColor3 = color_2
	Knob_2.ZIndex = 5
	local uiStyle_5 = Instance.new("UICorner")
	uiStyle_5.CornerRadius = UDim.new(1, 0)
	uiStyle_5.Parent = Knob_2
	local uiStyle_6 = Instance.new("UIStroke")
	uiStyle_6.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	uiStyle_6.Color = color
	uiStyle_6.Thickness = 2
	uiStyle_6.Parent = Knob_2
	local Colour = Instance.new("Frame")
	Colour.Name = "Colour"
	Colour.AnchorPoint = Vector2.new(0.5, 0.5)
	Colour.Position = UDim2.fromScale(0.5, 0.5)
	Colour.Size = UDim2.fromOffset(8, 8)
	Colour.BorderSizePixel = 0
	Colour.ZIndex = 6
	local uiStyle_7 = Instance.new("UICorner")
	uiStyle_7.CornerRadius = UDim.new(1, 0)
	uiStyle_7.Parent = Colour
	Colour.Parent = Knob_2
	Knob_2.Parent = Wheel
	local state_table = {
		["ColorSequence"] = 0,
		["UserInputType"] = 0,
		["MouseButton1"] = 1,
		["Position"] = false
	}
	local Picture = nil
	local Veil = nil

	local function place() --[[ Line: 233 ]]
		--[[
		Upvalues:
			[1] = state_table
			[2] = Knob_2
			[3] = text
			[4] = Colour
			[5] = Picture
			[6] = collectionTable
			[7] = Veil
			[8] = uiStyle_4
		--]]
		local Knob_3 = Knob_2
		local Knob_4

		if text == "" then
			Knob_4 = false
		else
			Knob_4 = not state_table.Faded
		end

		Knob_3.Visible = Knob_4
		Colour.BackgroundColor3 = Color3.fromHSV(state_table.H, state_table.S, state_table.V)

		if text == "Square" then
			Knob_2.Position = UDim2.fromScale(v_31, 1 - v_32)
		else
			Knob_4 = Knob_2
			local value_16 = v_31 * (math.pi * 2)
			local value_17 = 0.5 + math.cos(value_16) * v_32 * 0.5
			value_16 = v_31 * (math.pi * 2)
			Knob_4.Position = UDim2.fromScale(value_17, 0.5 - math.sin(value_16) * v_32 * 0.5)
		end

		local value_17 = state_table.Faded and 0.6 or 0

		if Picture then
			Picture.ImageColor3 = Color3.new(v_33, v_33, v_33)
			Picture.ImageTransparency = value_17
		end

		for index_4, collection_2 in collectionTable do
			if collection_2 == Picture or collection_2 == Veil then
				continue
			end

			collection_2.BackgroundTransparency = value_17
		end

		if Veil then
			Veil.BackgroundTransparency = 1 - (1 - v_33) * (1 - value_17)
		end

		uiStyle_4.Transparency = value_17
	end

	local function build() --[[ Line: 259 ]]
		--[[
		Upvalues:
			[1] = collectionTable
			[2] = Picture
			[3] = Veil
			[4] = param
			[5] = picture
			[6] = text
			[7] = Wheel
			[8] = uiStyle_3
			[9] = Rim
			[10] = hues
			[11] = place
		--]]
		for index_5, collection_3 in collectionTable do
			collection_3:Destroy()
		end

		table.clear(collectionTable)
		Picture = nil
		Veil = nil
		local v_24

		if param then
			v_24 = nil
		else
			v_24 = picture()
		end

		local v_25

		if v_24 then
			text = "Wheel"
			v_25 = Instance.new("ImageLabel")
			v_25.Name = "Picture"
			v_25.BackgroundTransparency = 1
			v_25.Size = UDim2.fromScale(1, 1)
			v_25.ImageContent = v_24
			v_25.ZIndex = 1
			v_25.Parent = Wheel
			Picture = v_25
			table.insert(collectionTable, v_25)
			uiStyle_3.Parent = Rim
		else
			text = "Square"
			v_25 = Instance.new("Frame")
			v_25.Name = "Hues"
			v_25.BackgroundColor3 = Color3.new(1, 1, 1)
			v_25.BorderSizePixel = 0
			v_25.Size = UDim2.fromScale(1, 1)
			v_25.ZIndex = 1
			v_24 = Instance.new("UIGradient")
			v_24.Color = hues()
			v_24.Parent = v_25
			v_25.Parent = Wheel
			v_24 = Instance.new("Frame")
			v_24.Name = "Whites"
			v_24.BackgroundColor3 = Color3.new(1, 1, 1)
			v_24.BorderSizePixel = 0
			v_24.Size = UDim2.fromScale(1, 1)
			v_24.ZIndex = 2
			local v_26 = Instance.new("UIGradient")
			v_26.Rotation = 90
			v_26.Transparency = NumberSequence.new(1, 0)
			v_26.Parent = v_24
			v_24.Parent = Wheel
			v_26 = Instance.new("Frame")
			v_26.Name = "Veil"
			v_26.BackgroundColor3 = Color3.new(0, 0, 0)
			v_26.BorderSizePixel = 0
			v_26.Size = UDim2.fromScale(1, 1)
			v_26.ZIndex = 3
			v_26.Parent = Wheel
			Veil = v_26
			table.insert(collectionTable, v_25)
			table.insert(collectionTable, v_24)
			table.insert(collectionTable, v_26)
			uiStyle_3.Parent = nil
		end

		place()
	end

	local function v_27() --[[ Line: 316 ]]
		--[[
		Upvalues:
			[1] = text
			[2] = build
		--]]
		if text ~= "" then
			build()
		end
	end

	table.insert(collection, v_27)

	local function share(value_18: userdata) --[[ Line: 322 ]]
		--[[
		Upvalues:
			[1] = Wheel
		--]]
		local AbsoluteSize = Wheel.AbsoluteSize
		local value_19 = value_18 - Wheel.AbsolutePosition
		local value_20 = math.max(AbsoluteSize.X, 1)
		return value_19 / Vector2.new(value_20, (math.max(AbsoluteSize.Y, 1)))
	end

	local function pick(value_21: userdata) --[[ Line: 326 ]]
		--[[
		Upvalues:
			[1] = Wheel
			[2] = text
			[3] = capCallback_2
		--]]
		local AbsoluteSize_2 = Wheel.AbsoluteSize
		local value_22 = value_21 - Wheel.AbsolutePosition
		local value_23 = math.max(AbsoluteSize_2.X, 1)
		local X = value_22 / Vector2.new(value_23, (math.max(AbsoluteSize_2.Y, 1)))

		if text == "Square" then
			local v_28 = math.clamp(X.X, 0, 1)
			capCallback_2(v_28, 1 - math.clamp(X.Y, 0, 1))
		else
			value_23 = X.X * 2 - 1
			local value_24 = X.Y * 2 - 1
			local value_25 = -value_24
			value_22 = math.atan2(value_25, value_23) / (math.pi * 2) % 1
			value_25 = value_23 * value_23 + value_24 * value_24
			value_23 = math.sqrt(value_25)
			capCallback_2(value_22, (math.min(value_23, 1)))
		end
	end

	follow(Wheel, pick, function(value_26: userdata) --[[ Line: 335 ]]
		--[[
		Upvalues:
			[1] = text
			[2] = Wheel
		--]]
		if text == "" then
			return false
		end

		if text == "Square" then
			return true
		end

		local AbsoluteSize_3 = Wheel.AbsoluteSize
		local value_27 = value_26 - Wheel.AbsolutePosition
		local value_28 = math.max(AbsoluteSize_3.X, 1)
		local X_2 = value_27 / Vector2.new(value_28, (math.max(AbsoluteSize_3.Y, 1)))
		value_28 = X_2.X * 2 - 1
		local value_29 = X_2.Y * 2 - 1
		return value_28 * value_28 + value_29 * value_29 <= 1.0816000000000001
	end)
	return {
		["writeu8"] = nil,
		["InputChanged"] = nil,
		["InputEnded"] = nil,
		["follow"] = nil,
		["H"] = nil,
		["Frame"] = Wheel,
		["set"] = function(param_6: number, param_7: number, param_8: number, param_9: boolean) --[[ Line: 349 ]]
			--[[
			Upvalues:
				[1] = state_table
				[2] = place
			--]]
			local stateTableTable = state_table
			local stateTableState = state_table
			local stateTableData = state_table
			state_table.H = param_6
			stateTableTable.S = param_7
			stateTableState.V = param_8
			stateTableData.Faded = param_9
			place()
		end,
		["show"] = function() --[[ Line: 353 ]]
			--[[
			Upvalues:
				[1] = text
				[2] = build
			--]]
			if text == "" then
				build()
			end
		end,
		["pressAt"] = function(value_30: userdata) --[[ Line: 358 ]]
			--[[
			Upvalues:
				[1] = text
				[2] = Wheel
				[3] = pick
			--]]
			local flag_8

			if text == "" then
				flag_8 = false
			elseif text == "Square" then
				flag_8 = true
			else
				local AbsoluteSize_4 = Wheel.AbsoluteSize
				local value_31 = value_30 - Wheel.AbsolutePosition
				local value_32 = math.max(AbsoluteSize_4.X, 1)
				local X_3 = value_31 / Vector2.new(value_32, (math.max(AbsoluteSize_4.Y, 1)))
				value_32 = X_3.X * 2 - 1
				local value_33 = X_3.Y * 2 - 1
				flag_8 = value_32 * value_32 + value_33 * value_33 <= 1.0816000000000001
			end

			if flag_8 then
				pick(value_30)
			end
		end,
		["state"] = function() --[[ Line: 363 ]]
			--[[
			Upvalues:
				[1] = text
				[2] = Wheel
				[3] = Knob_2
			--]]
			return {
				nil,
				["math"] = nil,
				["floor"] = nil,
				["rgb"] = nil,
				["Size"] = nil,
				["Shape"] = text,
				["Position"] = Wheel.AbsolutePosition,
				["Size"] = Wheel.AbsoluteSize,
				["Knob"] = Knob_2.AbsolutePosition + Knob_2.AbsoluteSize / 2,
				["KnobShown"] = Knob_2.Visible
			}
		end
	}
end
v_1.wheel = wheel

local function bar(self_2: userdata, param_10: number, capCallback_3: (...any) -> ...any) --[[ Line: 382 ]]
	--[[
	Upvalues:
		[1] = color
		[2] = vector2
		[3] = color_2
		[4] = follow
	--]]
	local Bar = Instance.new("TextButton")
	Bar.Name = "Bar"
	Bar.Text = ""
	Bar.AutoButtonColor = false
	Bar.BackgroundTransparency = 1
	Bar.Size = UDim2.fromOffset(param_10, 20)
	Bar.Parent = self_2
	local Track = Instance.new("Frame")
	Track.Name = "Track"
	Track.BackgroundColor3 = Color3.new(1, 1, 1)
	Track.BorderSizePixel = 0
	Track.Position = UDim2.fromOffset(0, 6)
	Track.Size = UDim2.new(1, 0, 0, 8)
	local uiStyle_8 = Instance.new("UIGradient")
	uiStyle_8.Parent = Track
	local uiStyle_9 = Instance.new("UIStroke")
	uiStyle_9.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	uiStyle_9.Color = color
	uiStyle_9.Thickness = 1
	uiStyle_9.Parent = Track
	Track.Parent = Bar
	local Knob = Instance.new("Frame")
	Knob.Name = "Knob"
	Knob.AnchorPoint = Vector2.new(0.5, 0.5)
	Knob.Size = UDim2.fromOffset(vector2.X, vector2.Y)
	Knob.BackgroundColor3 = color
	Knob.BorderSizePixel = 0
	Knob.ZIndex = 2
	local uiStyle_10 = Instance.new("UIStroke")
	uiStyle_10.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	uiStyle_10.Color = color_2
	uiStyle_10.Thickness = 1
	uiStyle_10.Parent = Knob
	Knob.Parent = Bar

	local function at(X_4: userdata) --[[ Line: 412 ]]
		--[[
		Upvalues:
			[1] = Bar
			[2] = capCallback_3
		--]]
		local value_34 = X_4.X - Bar.AbsolutePosition.X
		local v_29 = value_34 / math.max(Bar.AbsoluteSize.X, 1)
		capCallback_3((math.clamp(v_29, 0, 1)))
	end

	follow(Bar, at)
	return {
		["writeu8"] = nil,
		["insert"] = nil,
		["ColorSequence"] = nil,
		["hues"] = nil,
		["Frame"] = Bar,
		["set"] = function(param_11: number, param_12: number, param_13: number, param_14: boolean) --[[ Line: 420 ]]
			--[[
			Upvalues:
				[1] = uiStyle_8
				[2] = Knob
				[3] = Track
				[4] = uiStyle_9
			--]]
			uiStyle_8.Color = ColorSequence.new(Color3.new(0, 0, 0), Color3.fromHSV(param_11, param_12, 1))
			Knob.Position = UDim2.new(param_13, 0, 0, 10)
			Knob.Visible = not param_14
			Track.BackgroundTransparency = param_14 and 0.6 or 0
			uiStyle_9.Transparency = param_14 and 0.6 or 0
		end,
		["pressAt"] = at,
		["state"] = function() --[[ Line: 428 ]]
			--[[
			Upvalues:
				[1] = Bar
				[2] = Knob
			--]]
			return {
				nil,
				["math"] = nil,
				["floor"] = nil,
				["rgb"] = nil,
				["Position"] = Bar.AbsolutePosition,
				["Size"] = Bar.AbsoluteSize,
				["Knob"] = Knob.AbsolutePosition + Knob.AbsoluteSize / 2,
				["KnobShown"] = Knob.Visible
			}
		end
	}
end
v_1.bar = bar

local function useSquare(self_3: boolean) --[[ Line: 441 ]]
	--[[
	Upvalues:
		[1] = param
		[2] = collection
	--]]
	param = self_3

	for index_6, collection_4 in collection do
		collection_4()
	end
end
v_1.useSquare = useSquare

return v_1
