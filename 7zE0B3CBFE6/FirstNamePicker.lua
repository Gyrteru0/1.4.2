-- [[ game.StarterPlayer.StarterPlayerScripts.Client.FirstNamePicker ]]
-- Decompiled with x2125.xyz
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TextService = game:GetService("TextService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Names = require(Shared.Names)
local ForgeStyle = require(script.Parent.ForgeStyle)
local t = require(script.Parent.Language).t
local vector2 = Vector2.new(80, 80)
local v_1 = {}
local state_table = nil
local entry = {}
local entryTable = {}

local function measure(value: number, callback: (...any) -> ...any) --[[ Line: 95 ]]
	--[[
	Upvalues:
		[1] = entry
		[2] = entryTable
		[3] = Names
		[4] = ForgeStyle
		[5] = TextService
	--]]
	if entry[value] then
		callback(entry[value])
		return
	elseif entryTable[value] then
		table.insert(entryTable[value], callback)
	else
		entryTable[value] = { callback }
		task.spawn(function() --[[ Line: 105 ]]
			--[[
			Upvalues:
				[1] = Names
				[2] = ForgeStyle
				[3] = value
				[4] = TextService
				[5] = entry
				[6] = entryTable
			--]]
			for index, entry_2 in Names.GIVEN do
				local GetTextBoundsParams = Instance.new("GetTextBoundsParams")
				GetTextBoundsParams.Text = entry_2
				GetTextBoundsParams.Font = ForgeStyle.TITLE
				GetTextBoundsParams.Size = value
				GetTextBoundsParams.Width = 10000
				local GetTextBoundsAsync, v_2 = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams)

				if not GetTextBoundsAsync then
					continue
				end

				local v_3 = math.max(v_3, v_2.X)
			end

			if 0 > 0 then
				entry[value] = math.ceil(v_3)
			end

			local collection = entryTable[value]
			entryTable[value] = nil

			for index_2, collection_2 in collection do
				task.spawn(collection_2, entry[value] or value * 2.35)
			end
		end)
	end
end

local function sizesFor(value_2: number) --[[ Line: 130 ]]
	--[[
	Upvalues:
		[1] = vector2
	--]]
	local value_3 = value_2 / 42
	return value_3 * 48, vector2 * value_3, value_3 * 12.5, value_3 * 10, value_3 * 2.4
end

local function insetFor(self: number) --[[ Line: 136 ]]
	--[[
	Upvalues:
		[1] = vector2
	--]]
	local value_4 = self / 42
	local value_5 = value_4 * 48
	local value_6 = vector2 * value_4
	value_6 = value_4 * 12.5
	value_6 = value_4 * 10
	local v_4 = value_4 * 2.4
	return value_5 / 2 - value_6 / 2
end
v_1.insetFor = insetFor

local function chevron(param: userdata, value_7: number, value_8: number, value_9: number, value_10: number, backgroundColor: UDim2) --[[ Line: 142 ]]
	local value_11 = value_9 * value_9 + value_8 * value_8
	local v_5 = math.sqrt(value_11) + value_10 / 2
	value_11 = math.atan2(value_8, value_9)
	local value_12 = math.deg(value_11)
	local v_6 = {}

	for index_3, entry_3 in { -1, 1 } do
		local frame = Instance.new("Frame")
		frame.Name = entry_3 < 0 and "Upper" or "Lower"
		frame.AnchorPoint = Vector2.new(0.5, 0.5)
		frame.BorderSizePixel = 0
		frame.BackgroundColor3 = backgroundColor
		frame.Size = UDim2.fromOffset(v_5, value_10)
		frame.Position = UDim2.new(0.5, 0, 0.5, entry_3 * value_8 / 2)
		frame.Rotation = entry_3 * value_12 * -value_7
		frame.Parent = param
		table.insert(v_6, frame)
	end

	return v_6
end

local function new(self_2: userdata, TextSize) --[[ Line: 162 ]]
	--[[
	Upvalues:
		[1] = vector2
		[2] = entry
		[3] = ForgeStyle
		[4] = chevron
		[5] = measure
		[6] = t
		[7] = Names
		[8] = state_table
	--]]
	local TextSize_2 = TextSize.TextSize
	local value_13 = TextSize_2 / 42
	local value_14 = value_13 * 48
	local X = vector2 * value_13
	local v_7 = value_13 * 12.5
	local v_8 = value_13 * 10
	local v_9 = value_13 * 2.4
	local value_15 = TextSize_2 + 10
	local value_16 = entry[TextSize_2] and entry[TextSize_2] + 12

	if not value_16 then
		local value_17 = TextSize_2 * 2.35
		local v_10 = math.ceil(value_17) + 12
	end

	local frame_2 = Instance.new("Frame")
	frame_2.Name = TextSize.Name or "FirstName"
	frame_2.BackgroundTransparency = 1
	frame_2.Position = TextSize.Position
	frame_2.Size = UDim2.fromOffset(value_14 * 2 + value_16, value_15)
	local Given = Instance.new("TextLabel")
	Given.Name = "Given"
	Given.BackgroundTransparency = 1
	Given.Position = UDim2.fromOffset(value_14, 0)
	Given.Size = UDim2.fromOffset(value_16, value_15)
	Given.FontFace = ForgeStyle.TITLE
	Given.TextSize = TextSize_2
	Given.TextColor3 = TextSize.Colour
	Given.Text = TextSize.Start
	Given.Parent = frame_2
	local entryState = {}
	local collectionTable = {}

	for index_4, entry_4 in { -1, 1 } do
		local button = Instance.new("TextButton")
		button.Name = entry_4 < 0 and "Back" or "Next"
		button.AutoButtonColor = false
		button.BackgroundTransparency = 1
		button.Text = ""
		button.AnchorPoint = Vector2.new(0.5, 0.5)
		button.Size = UDim2.fromOffset(X.X, X.Y)
		local v_11

		if entry_4 < 0 then
			v_11 = value_14 / 2
		else
			v_11 = value_14 * 1.5 + value_16
		end

		button.Position = UDim2.fromOffset(v_11, value_15 / 2)
		button.ZIndex = 2

		for index_5, entry_5 in chevron(button, entry_4, v_7, v_8, v_9, TextSize.Colour) do
			table.insert(collectionTable, entry_5)
		end

		button.Parent = frame_2
		entryState[entry_4] = button
	end

	measure(TextSize_2, function(value_18: number) --[[ Line: 205 ]]
		--[[
		Upvalues:
			[1] = value_16
			[2] = frame_2
			[3] = value_14
			[4] = value_15
			[5] = Given
			[6] = entryState
		--]]
		local value_19 = math.ceil(value_18) + 12
		frame_2.Size = UDim2.fromOffset(value_14 * 2 + value_19, value_15)
		Given.Size = UDim2.fromOffset(value_19, value_15)
		entryState[1].Position = UDim2.fromOffset(value_14 * 1.5 + value_19, value_15 / 2)
	end)
	local v_u_12 = TextSize.Start
	local v_u_13 = TextSize.Saved
	local flag = false
	local flag_2 = nil
	local flag_3 = nil

	local function sendNow() --[[ Line: 220 ]]
		--[[
		Upvalues:
			[1] = flag
			[2] = v_u_12
			[3] = v_u_13
			[4] = TextSize
			[5] = flag_3
			[6] = t
		--]]
		if flag then
			return
		end

		flag = true

		while v_u_12 ~= v_u_13 do
			local Start = v_u_12
			local flag_4, v_14 = TextSize.Save(Start)

			if not flag_4 then
				flag_3 = v_14 or t("Couldn\'t save. Try again.")

				if TextSize.Problem then
					TextSize.Problem(flag_3)
				end

				break
			end

			v_u_13 = Start

			if flag_3 and TextSize.Problem then
				TextSize.Problem("")
			end

			flag_3 = nil
		end

		flag = false
	end

	local function later() --[[ Line: 245 ]]
		--[[
		Upvalues:
			[1] = flag_2
			[2] = sendNow
		--]]
		local flag_5 = os.clock() + 0.5
		flag_2 = flag_5
		task.delay(0.5, function() --[[ Line: 248 ]]
			--[[
			Upvalues:
				[1] = flag_2
				[2] = flag_5
				[3] = sendNow
			--]]
			if flag_2 == flag_5 then
				flag_2 = nil
				sendNow()
			end
		end)
	end

	local function show(text: string) --[[ Line: 256 ]]
		--[[
		Upvalues:
			[1] = v_u_12
			[2] = Given
			[3] = TextSize
			[4] = flag_2
			[5] = sendNow
		--]]
		v_u_12 = text
		Given.Text = text

		if TextSize.Changed then
			TextSize.Changed(text)
		end

		local flag_6 = os.clock() + 0.5
		flag_2 = flag_6
		task.delay(0.5, function() --[[ Line: 248 ]]
			--[[
			Upvalues:
				[1] = flag_2
				[2] = flag_6
				[3] = sendNow
			--]]
			if flag_2 == flag_6 then
				flag_2 = nil
				sendNow()
			end
		end)
	end

	local stateTableState = {
		["max"] = nil,
		["show"] = nil,
		["get"] = nil,
		["isGiven"] = nil,
		["set"] = nil,
		["givenStep"] = nil,
		["step"] = nil,
		["Frame"] = frame_2,
		["get"] = function() --[[ Line: 268 ]]
			--[[
			Upvalues:
				[1] = v_u_12
			--]]
			return v_u_12
		end,
		["set"] = function(text_2: string) --[[ Line: 271 ]]
			--[[
			Upvalues:
				[1] = Names
				[2] = v_u_12
				[3] = Given
				[4] = TextSize
				[5] = flag_2
				[6] = sendNow
			--]]
			if Names.isGiven(text_2) then
				v_u_12 = text_2
				Given.Text = text_2

				if TextSize.Changed then
					TextSize.Changed(text_2)
				end

				local flag_7 = os.clock() + 0.5
				flag_2 = flag_7
				task.delay(0.5, function() --[[ Line: 248 ]]
					--[[
					Upvalues:
						[1] = flag_2
						[2] = flag_7
						[3] = sendNow
					--]]
					if flag_2 == flag_7 then
						flag_2 = nil
						sendNow()
					end
				end)
			end
		end,
		["step"] = function(param_2: number) --[[ Line: 276 ]]
			--[[
			Upvalues:
				[1] = Names
				[2] = v_u_12
				[3] = Given
				[4] = TextSize
				[5] = flag_2
				[6] = sendNow
			--]]
			local v_15 = Names.givenStep(v_u_12, param_2)
			v_u_12 = v_15
			Given.Text = v_15

			if TextSize.Changed then
				TextSize.Changed(v_15)
			end

			local flag_8 = os.clock() + 0.5
			flag_2 = flag_8
			task.delay(0.5, function() --[[ Line: 248 ]]
				--[[
				Upvalues:
					[1] = flag_2
					[2] = flag_8
					[3] = sendNow
				--]]
				if flag_2 == flag_8 then
					flag_2 = nil
					sendNow()
				end
			end)
		end,
		["setColour"] = function(backgroundColor_2: UDim2) --[[ Line: 279 ]]
			--[[
			Upvalues:
				[1] = Given
				[2] = collectionTable
			--]]
			Given.TextColor3 = backgroundColor_2

			for index_6, collection_3 in collectionTable do
				collection_3.BackgroundColor3 = backgroundColor_2
			end
		end,
		["flush"] = function() --[[ Line: 285 ]]
			--[[
			Upvalues:
				[1] = flag_2
				[2] = sendNow
				[3] = flag
				[4] = v_u_12
				[5] = v_u_13
				[6] = flag_3
			--]]
			flag_2 = nil
			sendNow()

			while flag do
				task.wait()
			end

			if v_u_12 == v_u_13 then
				return true, nil
			else
				return false, flag_3
			end
		end,
		["state"] = function() --[[ Line: 296 ]]
			--[[
			Upvalues:
				[1] = v_u_12
				[2] = v_u_13
				[3] = flag
				[4] = flag_2
				[5] = flag_3
				[6] = value_16
			--]]
			return {
				nil,
				["GIVEN"] = nil,
				["Instance"] = nil,
				["new"] = nil,
				["GetTextBoundsParams"] = nil,
				["Text"] = nil,
				["Shown"] = v_u_12,
				["Saved"] = v_u_13,
				["Sending"] = flag,
				["Waiting"] = flag_2 ~= nil,
				["Failed"] = flag_3,
				["Slot"] = value_16
			}
		end
	}
	entryState[-1].Activated:Connect(function() --[[ Line: 300 ]]
		--[[
		Upvalues:
			[1] = stateTableState
		--]]
		stateTableState.step(-1)
	end)
	entryState[1].Activated:Connect(function() --[[ Line: 303 ]]
		--[[
		Upvalues:
			[1] = stateTableState
		--]]
		stateTableState.step(1)
	end)
	frame_2.Destroying:Connect(function() --[[ Line: 306 ]]
		--[[
		Upvalues:
			[1] = state_table
			[2] = stateTableState
		--]]
		if state_table == stateTableState then
			state_table = nil
		end
	end)
	frame_2.Parent = self_2
	state_table = stateTableState

	if TextSize.SaveNow and v_u_12 ~= v_u_13 then
		task.spawn(sendNow)
	end

	return stateTableState
end
v_1.new = new

local function studio(self_3) --[[ Line: 320 ]]
	--[[
	Upvalues:
		[1] = state_table
	--]]
	local flushTable = state_table

	if flushTable == nil then
		return nil
	end

	if self_3 == "Next" then
		flushTable.step(1)
	elseif self_3 == "Back" then
		flushTable.step(-1)
	elseif self_3 == "Flush" then
		flushTable.flush()
	elseif type(self_3) == "string" then
		flushTable.set(self_3)
	end

	return flushTable.state()
end
v_1.studio = studio

for index_7, entry_6 in { 42, 44 } do
	measure(entry_6, function() --[[ Line: 340 ]] end)
end

return v_1
