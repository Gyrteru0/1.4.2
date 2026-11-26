-- [[ game.StarterPlayer.StarterPlayerScripts.Client.MenuScroll ]]
-- Decompiled with x2125.xyz
local UserInputService = game:GetService("UserInputService")
local ScreenScale = require(script.Parent.ScreenScale)
local v_1 = {}
local color = Color3.fromRGB(96, 92, 86)
local collection = {}
local collectionTable = {}
local amount = 0
local collectionState = {}
local amount_2 = 0
local Magnitude = (-1 / 0)
local state_table = nil

local function scaleNow() --[[ Line: 137 ]]
	--[[
	Upvalues:
		[1] = ScreenScale
	--]]
	local v_2 = ScreenScale.get()
	return math.max(v_2, 0.01)
end

local function isPointer(UserInputType: userdata) --[[ Line: 141 ]]
	return UserInputType.UserInputType == Enum.UserInputType.MouseButton1 and true or UserInputType.UserInputType == Enum.UserInputType.Touch
end

local function placeThumb(Scrolls) --[[ Line: 147 ]]
	--[[
	Upvalues:
		[1] = ScreenScale
	--]]
	local Thumb_2 = Scrolls.Thumb

	if Thumb_2 == nil or not Scrolls.Scrolls then
		return
	else
		local frame = Scrolls.Frame
		local Y = frame.AbsoluteWindowSize.Y
		local Y_2 = frame.AbsoluteCanvasSize.Y

		if Y >= 1 and Y_2 > Y then
			local value = ScreenScale.get()
			local value_2 = math.max(value, 0.01) * 24 / Y
			value = Y / Y_2
			local v_3 = math.max(value_2, value)
			value_2 = math.min(1, v_3)
			v_3 = frame.CanvasPosition.Y / (Y_2 - Y)
			local value_3 = math.clamp(v_3, 0, 1)
			Thumb_2.Size = UDim2.new(0, 3, value_2, 0)
			Thumb_2.Position = UDim2.new(0, 6, value_3 * (1 - value_2), 0)
		end
	end
end

local function showStrip(Scrolls_2) --[[ Line: 163 ]]
	local Strip = Scrolls_2.Strip

	if Strip then
		local v_4 = Scrolls_2.Scrolls

		if v_4 then
			v_4 = Scrolls_2.Frame.Visible
		end

		Strip.Visible = v_4
	end
end

local function redraw(Resized) --[[ Line: 171 ]]
	--[[
	Upvalues:
		[1] = ScreenScale
		[2] = placeThumb
	--]]
	local v_5 = Resized.Frame
	local flag = Resized.Below + 2
	local value_4 = ScreenScale.get()
	local value_5 = 2 + Resized.Layout.AbsoluteContentSize.Y / math.max(value_4, 0.01)
	local flag_2 = flag + 0.01 < value_5
	Resized.Scrolls = flag_2
	local v_6

	if Resized.Hug and not flag_2 then
		local v_7 = value_5 - 0.01
		v_6 = math.ceil(v_7)
		flag = math.max(0, v_6)
	end

	if flag ~= Resized.Height then
		Resized.Height = flag
		v_5.Size = UDim2.fromOffset(Resized.Width + 8, flag)
		v_6 = Resized.Strip

		if v_6 then
			v_6.Size = UDim2.fromOffset(16, flag)
		end

		v_6 = Resized.Resized

		if v_6 then
			task.defer(v_6, flag)
		end
	end

	if flag_2 then
		v_6 = value_5 + 16 - 0.01
		value_5 = math.ceil(v_6)
		v_5.CanvasSize = UDim2.fromOffset(0, value_5)
		v_6 = value_5 - flag
		value_5 = ScreenScale.get()
		local flag_3 = v_6 * math.max(value_5, 0.01)

		if flag_3 < v_5.CanvasPosition.Y then
			Resized.Last = Vector2.new(0, flag_3)
			v_5.CanvasPosition = Vector2.new(0, flag_3)
		end
	else
		v_5.CanvasSize = UDim2.fromOffset(0, flag)

		if v_5.CanvasPosition ~= Vector2.zero then
			Resized.Last = Vector2.zero
			v_5.CanvasPosition = Vector2.zero
		end
	end

	if flag_2 then
		local v_8 = not Resized.Held
	else
		flag = flag_2
	end

	v_5.ScrollingEnabled = flag
	v_5.ClipsDescendants = flag_2
	local Strip_2 = Resized.Strip

	if Strip_2 then
		v_5 = Resized.Scrolls

		if v_5 then
			v_5 = Resized.Frame.Visible
		end

		Strip_2.Visible = v_5
	end

	placeThumb(Resized)
end

local function refreshAttached(Scrolls_3) --[[ Line: 213 ]]
	--[[
	Upvalues:
		[1] = placeThumb
	--]]
	local v_9 = Scrolls_3.Frame
	Scrolls_3.Scrolls = v_9.AbsoluteCanvasSize.Y > v_9.AbsoluteWindowSize.Y + 0.5
	v_9 = Scrolls_3.Strip

	if v_9 then
		local v_10 = Scrolls_3.Scrolls

		if v_10 then
			v_10 = Scrolls_3.Frame.Visible
		end

		v_9.Visible = v_10
	end

	placeThumb(Scrolls_3)
end

local function toThumb(Strip_3, value_6: number) --[[ Line: 221 ]]
	local frame_2 = Strip_3.Frame
	local amount_3 = Strip_3.Strip.AbsoluteSize.Y * (1 - Strip_3.Thumb.Size.Y.Scale)
	local v_11 = frame_2.AbsoluteCanvasSize.Y - frame_2.AbsoluteWindowSize.Y
	local value_7 = math.max(0, v_11)

	if amount_3 > 0 then
		v_11 = value_6 / amount_3
		amount_3 = math.clamp(v_11, 0, 1)
	else
		amount_3 = 0
	end

	frame_2.CanvasPosition = Vector2.new(0, amount_3 * value_7)
end

local function scrollOf(Parent: userdata) --[[ Line: 230 ]]
	--[[
	Upvalues:
		[1] = collection
	--]]
	while Parent do
		local flag_4 = Parent:IsA("ScrollingFrame") and collection[Parent]

		if flag_4 then
			return flag_4
		end

		Parent = Parent.Parent
	end

	return nil
end

local function track(Strip_4) --[[ Line: 246 ]]
	--[[
	Upvalues:
		[1] = collection
		[2] = amount
		[3] = ScreenScale
		[4] = placeThumb
		[5] = collectionTable
	--]]
	local frame_3 = Strip_4.Frame
	collection[frame_3] = Strip_4
	frame_3:GetPropertyChangedSignal("CanvasPosition"):Connect(function() --[[ Line: 249 ]]
		--[[
		Upvalues:
			[1] = frame_3
			[2] = amount
			[3] = Strip_4
			[4] = ScreenScale
			[5] = placeThumb
			[6] = collectionTable
		--]]
		local CanvasPosition = frame_3.CanvasPosition
		local amount_4 = amount
		local value_8 = ScreenScale.get()
		amount = amount_4 + (CanvasPosition - Strip_4.Last).Magnitude / math.max(value_8, 0.01)
		Strip_4.Last = CanvasPosition
		placeThumb(Strip_4)

		for index, collection_2 in collectionTable do
			task.spawn(collection_2)
		end
	end)
	frame_3.Destroying:Connect(function() --[[ Line: 258 ]]
		--[[
		Upvalues:
			[1] = collection
			[2] = frame_3
			[3] = Strip_4
		--]]
		collection[frame_3] = nil
		local Strip_5 = Strip_4.Strip

		if Strip_5 then
			Strip_5:Destroy()
		end
	end)
end

local function makeBar(Scrolls_4, param: string, param_2: userdata?) --[[ Line: 269 ]]
	--[[
	Upvalues:
		[1] = color
		[2] = toThumb
		[3] = state_table
		[4] = ScreenScale
		[5] = placeThumb
	--]]
	local frame_4 = Scrolls_4.Frame
	local frame_5 = Instance.new("Frame")
	frame_5.Name = param .. "ScrollBar"
	frame_5.Active = true
	frame_5.BackgroundTransparency = 1
	frame_5.BorderSizePixel = 0
	frame_5.Visible = false
	local Rule = Instance.new("Frame")
	Rule.Name = "Rule"
	Rule.BackgroundColor3 = param_2 or color
	Rule.BackgroundTransparency = 0.75
	Rule.BorderSizePixel = 0
	Rule.Position = UDim2.fromOffset(7, 0)
	Rule.Size = UDim2.new(0, 1, 1, 0)
	Rule.Parent = frame_5
	local Thumb = Instance.new("Frame")
	Thumb.Name = "Thumb"
	Thumb.BackgroundColor3 = param_2 or color
	Thumb.BorderSizePixel = 0
	Thumb.Position = UDim2.fromOffset(6, 0)
	Thumb.Size = UDim2.new(0, 3, 0, 24)
	Thumb.Parent = frame_5
	Scrolls_4.Strip = frame_5
	Scrolls_4.Thumb = Thumb
	frame_5.InputBegan:Connect(function(delta: userdata) --[[ Line: 293 ]]
		--[[
		Upvalues:
			[1] = Scrolls_4
			[2] = frame_5
			[3] = Thumb
			[4] = toThumb
			[5] = state_table
		--]]
		if Scrolls_4.Scrolls and (delta.UserInputType == Enum.UserInputType.MouseButton1 or delta.UserInputType == Enum.UserInputType.Touch) then
			local Y_3 = frame_5.AbsoluteSize.Y
			local value_9 = Thumb.Size.Y.Scale * Y_3
			local value_10 = Thumb.Position.Y.Scale * Y_3
			local value_11 = delta.Position.Y - frame_5.AbsolutePosition.Y

			if value_11 < value_10 or value_10 + value_9 < value_11 then
				local v_12 = value_11 - value_9 / 2
				value_11 = Y_3 - value_9
				value_9 = math.max(0, value_11)
				value_10 = math.clamp(v_12, 0, value_9)
				toThumb(Scrolls_4, value_10)
			end

			state_table = {
				["UDim2"] = nil,
				["new"] = nil,
				["Size"] = nil,
				["Position"] = nil,
				["Scroll"] = Scrolls_4,
				["Input"] = delta,
				["From"] = delta.Position.Y,
				["ThumbFrom"] = value_10
			}
		end
	end)
	frame_5.InputChanged:Connect(function(delta_2: userdata) --[[ Line: 307 ]]
		--[[
		Upvalues:
			[1] = Scrolls_4
			[2] = frame_4
			[3] = ScreenScale
		--]]
		if Scrolls_4.Scrolls and delta_2.UserInputType == Enum.UserInputType.MouseWheel then
			local frame_6 = frame_4.AbsoluteCanvasSize.Y - frame_4.AbsoluteWindowSize.Y
			local v_13 = math.max(0, frame_6)
			frame_6 = frame_4
			local value_12 = delta_2.Position.Z * 40
			local value_13 = ScreenScale.get()
			local v_14 = frame_4.CanvasPosition.Y - value_12 * math.max(value_13, 0.01)
			frame_6.CanvasPosition = Vector2.new(0, (math.clamp(v_14, 0, v_13)))
		end
	end)
	frame_4:GetPropertyChangedSignal("Visible"):Connect(function() --[[ Line: 313 ]]
		--[[
		Upvalues:
			[1] = Scrolls_4
		--]]
		local Strip_6 = Scrolls_4.Strip

		if Strip_6 then
			local v_15 = v_28.Scrolls

			if v_15 then
				v_15 = v_28.Frame.Visible
			end

			Strip_6.Visible = v_15
		end
	end)

	for index_2, entry in { "AbsoluteCanvasSize", "AbsoluteWindowSize" } do
		frame_4:GetPropertyChangedSignal(entry):Connect(function() --[[ Line: 319 ]]
			--[[
			Upvalues:
				[1] = Scrolls_4
				[2] = placeThumb
			--]]
			if Scrolls_4.Kind == "Attached" then
				local Scrolls_5 = Scrolls_4
				local v_16 = Scrolls_5.Frame
				Scrolls_5.Scrolls = v_16.AbsoluteCanvasSize.Y > v_16.AbsoluteWindowSize.Y + 0.5
				v_16 = Scrolls_5.Strip

				if v_16 then
					local v_17 = Scrolls_5.Scrolls

					if v_17 then
						v_17 = Scrolls_5.Frame.Visible
					end

					v_16.Visible = v_17
				end

				placeThumb(Scrolls_5)
			else
				placeThumb(Scrolls_4)
			end
		end)
	end

	return frame_5
end

local function list(self: userdata, param_3: string, value_14: number, value_15: number, param_4: number, param_5) --[[ Line: 330 ]]
	--[[
	Upvalues:
		[1] = track
		[2] = makeBar
		[3] = redraw
	--]]
	local Resized_2 = param_5 or {}
	local frame_7 = Instance.new("ScrollingFrame")
	frame_7.Name = param_3
	frame_7.BackgroundTransparency = 1
	frame_7.BorderSizePixel = 0
	frame_7.Position = UDim2.fromOffset(value_14 - 8, value_15 - 2)
	frame_7.Size = UDim2.fromOffset(8 + (Resized_2.Width or 800), 552)
	frame_7.CanvasSize = UDim2.new()
	frame_7.ClipsDescendants = false
	frame_7.ScrollBarThickness = 0
	frame_7.ScrollBarImageTransparency = 1
	frame_7.ScrollingDirection = Enum.ScrollingDirection.Y
	frame_7.VerticalScrollBarInset = Enum.ScrollBarInset.None
	frame_7.ElasticBehavior = Enum.ElasticBehavior.WhenScrollable
	frame_7.ScrollingEnabled = false
	frame_7.Selectable = false
	local uiStyle = Instance.new("UIPadding")
	uiStyle.PaddingLeft = UDim.new(0, 8)
	uiStyle.PaddingTop = UDim.new(0, 2)
	uiStyle.Parent = frame_7
	local uiStyle_2 = Instance.new("UIListLayout")
	uiStyle_2.Padding = UDim.new(0, param_4)
	uiStyle_2.SortOrder = Enum.SortOrder.LayoutOrder
	uiStyle_2.Parent = frame_7
	local stateTableState = {
		["redraw"] = "List",
		["AbsoluteSize"] = nil,
		["Scale"] = nil,
		["toThumb"] = nil,
		["IsA"] = nil,
		["Y"] = nil,
		["Parent"] = nil,
		["scrollOf"] = nil,
		["Magnitude"] = 552,
		["Destroy"] = 550,
		["Connect"] = false,
		["track"] = false,
		["AbsolutePosition"] = nil,
		["Frame"] = frame_7,
		["Layout"] = uiStyle_2,
		["Width"] = Resized_2.Width or 800,
		["Hug"] = Resized_2.Hug == true,
		["Resized"] = Resized_2.Resized,
		["Last"] = Vector2.zero
	}
	track(stateTableState)
	local gui = makeBar(stateTableState, param_3, Resized_2.Colour)
	gui.Position = UDim2.fromOffset(value_14 - 24, value_15 - 2)
	gui.Size = UDim2.fromOffset(16, 552)
	uiStyle_2:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function() --[[ Line: 375 ]]
		--[[
		Upvalues:
			[1] = redraw
			[2] = stateTableState
		--]]
		redraw(stateTableState)
	end)
	gui.Parent = self
	frame_7.Parent = self
	redraw(stateTableState)
	return frame_7
end
v_1.list = list

local function fit(self_2: userdata, value_16: number) --[[ Line: 385 ]]
	--[[
	Upvalues:
		[1] = collection
		[2] = redraw
	--]]
	local Kind = collection[self_2]

	if Kind ~= nil and Kind.Kind == "List" then
		local v_18 = value_16 + 0.01
		local v_19 = math.floor(v_18)
		Kind.Below = math.max(0, v_19)
		redraw(Kind)
	end
end
v_1.fit = fit

local function height(self_3: userdata) --[[ Line: 396 ]]
	--[[
	Upvalues:
		[1] = collection
	--]]
	local Height = collection[self_3]

	if not Height then
		return 0
	end

	local v_20 = Height.Height - 2
	return math.max(0, v_20)
end
v_1.height = height

local function attach(self_4: userdata, param_6: userdata?) --[[ Line: 402 ]]
	--[[
	Upvalues:
		[1] = collection
		[2] = track
		[3] = makeBar
		[4] = placeThumb
	--]]
	if collection[self_4] then
		return self_4
	end

	self_4.ScrollBarThickness = 0
	self_4.ScrollBarImageTransparency = 1
	self_4.VerticalScrollBarInset = Enum.ScrollBarInset.None
	local stateTableData = {
		["MouseButton1"] = "Attached",
		["isPointer"] = nil,
		["Thumb"] = nil,
		["Frame"] = nil,
		["AbsoluteWindowSize"] = nil,
		["Y"] = 0,
		["min"] = false,
		["clamp"] = nil,
		["UDim2"] = 0,
		["new"] = 0,
		["Size"] = false,
		["Position"] = false,
		["placeThumb"] = nil,
		["Frame"] = self_4,
		["Last"] = self_4.CanvasPosition
	}
	track(stateTableData)
	local gui_2 = makeBar(stateTableData, self_4.Name, param_6)

	local function place() --[[ Line: 428 ]]
		--[[
		Upvalues:
			[1] = self_4
			[2] = gui_2
		--]]
		local position = self_4.Position
		local size = self_4.Size
		gui_2.AnchorPoint = Vector2.new(0, self_4.AnchorPoint.Y)
		gui_2.Position = UDim2.new(position.X.Scale, position.X.Offset - 24, position.Y.Scale, position.Y.Offset)
		gui_2.Size = UDim2.new(0, 16, size.Y.Scale, size.Y.Offset)
		gui_2.ZIndex = self_4.ZIndex
		gui_2.Parent = self_4.Parent
	end

	for index_3, entry_2 in {
		"Position",
		"Size",
		"AnchorPoint",
		"ZIndex",
		"Parent"
	} do
		self_4:GetPropertyChangedSignal(entry_2):Connect(place)
	end

	place()
	local frame_8 = stateTableData.Frame
	stateTableData.Scrolls = frame_8.AbsoluteCanvasSize.Y > frame_8.AbsoluteWindowSize.Y + 0.5
	local Strip_7 = stateTableData.Strip

	if Strip_7 then
		local v_21 = stateTableData.Scrolls

		if v_21 then
			v_21 = stateTableData.Frame.Visible
		end

		Strip_7.Visible = v_21
	end

	placeThumb(stateTableData)
	return self_4
end
v_1.attach = attach

local function watch(self_5: userdata) --[[ Line: 446 ]]
	--[[
	Upvalues:
		[1] = collection
		[2] = track
	--]]
	if collection[self_5] == nil then
		track({
			"Watched",
			["math"] = nil,
			["max"] = nil,
			["UserInputType"] = nil,
			["Enum"] = nil,
			["MouseButton1"] = 0,
			["isPointer"] = false,
			["Scrolls"] = nil,
			["Frame"] = 0,
			["AbsoluteWindowSize"] = 0,
			["Y"] = false,
			["AbsoluteCanvasSize"] = false,
			["min"] = nil,
			["Frame"] = self_5,
			["Last"] = self_5.CanvasPosition
		})
	end

	return self_5
end
v_1.watch = watch

local function top(self_6: userdata) --[[ Line: 468 ]]
	--[[
	Upvalues:
		[1] = collection
		[2] = placeThumb
	--]]
	local flag_5 = collection[self_6]

	if flag_5 ~= nil then
		flag_5.Last = Vector2.zero
		self_6.CanvasPosition = Vector2.zero
		placeThumb(flag_5)
	end
end
v_1.top = top

local function placeOf(UserInputType_2: userdata) --[[ Line: 479 ]]
	--[[
	Upvalues:
		[1] = UserInputService
	--]]
	if UserInputType_2.UserInputType == Enum.UserInputType.Touch then
		return Vector2.new(UserInputType_2.Position.X, UserInputType_2.Position.Y)
	else
		return UserInputService:GetMouseLocation()
	end
end

local function travel() --[[ Line: 488 ]]
	--[[
	Upvalues:
		[1] = Magnitude
		[2] = amount_2
		[3] = collectionState
		[4] = UserInputService
		[5] = ScreenScale
	--]]
	local amount_5 = os.clock() - Magnitude > 0.3 and 0 or amount_2

	for UserInputType_3, collection_3 in collectionState do
		if UserInputType_3.UserInputType == Enum.UserInputType.Touch then
			local vector2 = Vector2.new(UserInputType_3.Position.X, UserInputType_3.Position.Y)
		else
			local vector2 = UserInputService:GetMouseLocation()
		end

		local Magnitude_2 = (vector2 - collection_3).Magnitude
		local vector2 = ScreenScale.get()
		local v_22 = Magnitude_2 / math.max(vector2, 0.01)
		local v_23 = math.max(amount_5, v_22)
	end

	return amount_5
end

local function dragged() --[[ Line: 503 ]]
	--[[
	Upvalues:
		[1] = amount
		[2] = travel
	--]]
	local flag_6

	if amount > 6 then
		flag_6 = travel() > 6
	else
		flag_6 = false
	end

	return flag_6
end
v_1.dragged = dragged

local function scrolls(Parent_2: userdata) --[[ Line: 508 ]]
	--[[
	Upvalues:
		[1] = collection
	--]]
	while true do
		local Scrolls_6 = not Parent_2 or Parent_2:IsA("ScrollingFrame") and collection[Parent_2]

		if Scrolls_6 then
			break
		end

		Parent_2 = Parent_2.Parent
	end

	local Scrolls_7

	if Scrolls_6 == nil then
		Scrolls_7 = false
	else
		Scrolls_7 = Scrolls_6.Scrolls
	end

	return Scrolls_7
end
v_1.scrolls = scrolls

local function holding(Parent_3: userdata, param_7: boolean) --[[ Line: 514 ]]
	--[[
	Upvalues:
		[1] = collection
	--]]
	while true do
		local Scrolls_8 = not Parent_3 or Parent_3:IsA("ScrollingFrame") and collection[Parent_3]

		if Scrolls_8 then
			break
		end

		Parent_3 = Parent_3.Parent
	end

	if Scrolls_8 and Scrolls_8.Kind == "List" then
		Scrolls_8.Held = param_7
		local frame_9 = Scrolls_8.Frame
		local Scrolls_9 = Scrolls_8.Scrolls

		if Scrolls_9 then
			local v_24 = not param_7
		end

		frame_9.ScrollingEnabled = Scrolls_9
	end
end
v_1.holding = holding

local function scrolled(self_7: (...any) -> ...any) --[[ Line: 523 ]]
	--[[
	Upvalues:
		[1] = collectionTable
	--]]
	table.insert(collectionTable, self_7)
end
v_1.scrolled = scrolled

local function state(self_8: userdata) --[[ Line: 528 ]]
	--[[
	Upvalues:
		[1] = collection
		[2] = ScreenScale
		[3] = amount
	--]]
	local Scrolls_10 = collection[self_8]

	if Scrolls_10 == nil then
		return nil
	end

	local value_17 = ScreenScale.get()
	local value_18 = math.max(value_17, 0.01)
	value_17 = self_8.AbsoluteWindowSize.Y / value_18
	local value_19 = self_8.AbsoluteCanvasSize.Y / value_18
	local Strip_8 = Scrolls_10.Strip
	local Thumb_3 = Scrolls_10.Thumb
	local Layout = Scrolls_10.Layout
	local stateTableTable = {
		["Scrolls"] = nil,
		["Frame"] = nil,
		["AbsoluteWindowSize"] = nil,
		["Y"] = nil,
		["AbsoluteCanvasSize"] = nil,
		["min"] = nil,
		["CanvasPosition"] = nil,
		["clamp"] = nil,
		["UDim2"] = nil,
		["new"] = nil,
		["Size"] = nil,
		["Position"] = nil,
		["Kind"] = Scrolls_10.Kind,
		["Scrolls"] = Scrolls_10.Scrolls,
		["Window"] = value_17
	}

	if Layout then
		local v_25 = 2 + Layout.AbsoluteContentSize.Y / value_18
	else
		Scrolls_10 = nil
	end

	stateTableTable.Rows = Scrolls_10
	stateTableTable.Canvas = value_19
	stateTableTable.Scrolled = self_8.CanvasPosition.Y / value_18
	local v_26 = value_19 - value_17
	stateTableTable.Most = math.max(0, v_26)
	stateTableTable.Enabled = self_8.ScrollingEnabled

	if Strip_8 == nil then
		local flag_7 = false
	else
		local Visible = Strip_8.Visible
	end

	stateTableTable.BarShown = v_26

	if Strip_8 and Thumb_3 then
		v_26 = Thumb_3.Position.Y.Scale * Strip_8.AbsoluteSize.Y / value_18
	else
		v_26 = nil
	end

	stateTableTable.ThumbTop = v_26

	if Strip_8 and Thumb_3 then
		v_26 = Thumb_3.Size.Y.Scale * Strip_8.AbsoluteSize.Y / value_18
	else
		v_26 = nil
	end

	stateTableTable.ThumbLength = v_26
	stateTableTable.Dragged = amount
	return stateTableTable
end
v_1.state = state

local function scrollTo(self_9: userdata, value_20: number) --[[ Line: 555 ]]
	--[[
	Upvalues:
		[1] = collection
	--]]
	if collection[self_9] ~= nil then
		local v_27 = self_9.AbsoluteCanvasSize.Y - self_9.AbsoluteWindowSize.Y
		local value_21 = math.max(0, v_27)
		self_9.CanvasPosition = Vector2.new(0, math.clamp(value_20, 0, 1) * value_21)
	end
end
v_1.scrollTo = scrollTo

UserInputService.InputBegan:Connect(function(input: userdata) --[[ Line: 564 ]]
	--[[
	Upvalues:
		[1] = collectionState
		[2] = amount
		[3] = amount_2
		[4] = Magnitude
		[5] = UserInputService
	--]]
	if input.UserInputType == Enum.UserInputType.MouseButton1 and true or input.UserInputType == Enum.UserInputType.Touch then
		collectionState[input] = nil

		for UserInputState in collectionState do
			local v_29 = UserInputState.UserInputState

			if v_29 ~= Enum.UserInputState.End and v_29 ~= Enum.UserInputState.Cancel then
				continue
			end

			collectionState[UserInputState] = nil
		end

		amount = 0
		amount_2 = 0
		Magnitude = (-1 / 0)
		local v_29 = collectionState
		local vector2_2

		if input.UserInputType == Enum.UserInputType.Touch then
			vector2_2 = Vector2.new(input.Position.X, input.Position.Y)
		else
			vector2_2 = UserInputService:GetMouseLocation()
		end

		v_29[input] = vector2_2
	end
end)
UserInputService.InputChanged:Connect(function(delta_3: userdata) --[[ Line: 581 ]]
	--[[
	Upvalues:
		[1] = state_table
		[2] = toThumb
	--]]
	if state_table ~= nil then
		local flag_8

		if v_30.Input.UserInputType == Enum.UserInputType.Touch then
			flag_8 = delta_3 == v_30.Input
		else
			flag_8 = delta_3.UserInputType == Enum.UserInputType.MouseMovement
		end

		if flag_8 then
			toThumb(v_30.Scroll, v_30.ThumbFrom + (delta_3.Position.Y - v_30.From))
		end
	end
end)
UserInputService.InputEnded:Connect(function(input_2: userdata) --[[ Line: 592 ]]
	--[[
	Upvalues:
		[1] = collectionState
		[2] = amount_2
		[3] = Magnitude
		[4] = UserInputService
		[5] = ScreenScale
		[6] = state_table
	--]]
	local value_22 = collectionState[input_2]

	if value_22 then
		if input_2.UserInputType == Enum.UserInputType.Touch then
			local vector2_3 = Vector2.new(input_2.Position.X, input_2.Position.Y)
		else
			local vector2_3 = UserInputService:GetMouseLocation()
		end

		local v_32 = (vector2_3 - value_22).Magnitude
		local vector2_3 = ScreenScale.get()
		local v_31 = v_32 / math.max(vector2_3, 0.01)
		v_32 = os.clock()
		amount_2 = v_31
		Magnitude = v_32
	end

	collectionState[input_2] = nil
	local v_32 = state_table

	if v_32 and (input_2 == v_32.Input or input_2.UserInputType == Enum.UserInputType.MouseButton1 and v_32.Input.UserInputType == Enum.UserInputType.MouseButton1) then
		state_table = nil
	end
end)
ScreenScale.changed(function() --[[ Line: 606 ]]
	--[[
	Upvalues:
		[1] = collection
		[2] = redraw
	--]]
	for index_4, collection_4 in collection do
		if collection_4.Kind ~= "List" then
			continue
		end

		redraw(collection_4)
	end
end)
return v_1
