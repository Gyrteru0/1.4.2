-- [[ game.StarterPlayer.StarterPlayerScripts.Client.DevMenu ]]
-- Decompiled with x2125.xyz
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Forging = require(Shared.Forging)
local SwordConfig = require(Shared.SwordConfig)
local Weapons = require(Shared.Weapons)
local Names = require(Shared.Names)
local WeatherPlan = require(Shared.WeatherPlan)
local Cursor = require(script.Parent.Cursor)
local BodyAnimator = require(script.Parent.BodyAnimator)
local CursorShape = require(script.Parent.CursorShape)
local DayNight = require(script.Parent.DayNight)
local ForgeStyle = require(script.Parent.ForgeStyle)
local InputMode = require(script.Parent.InputMode)
local ScreenScale = require(script.Parent.ScreenScale)
local UIState = require(script.Parent.UIState)
local Weather = require(script.Parent.Weather)
local v_1 = {}
local keyCode = Enum.KeyCode.F2
local color = Color3.fromRGB(24, 22, 21)
local color_2 = Color3.fromRGB(52, 46, 42)
local collection = {
	{ "WeatherStorm", "SNOWSTORM", "Storm" },
	{ "WeatherRain", "RAIN", "Rain" },
	{ "WeatherThunder", "THUNDERSTORM", "Thunder" },
	{ "WeatherTornado", "TORNADO", "Tornado" },
	{ "WeatherFog", "FOG", "Fog" },
	{
		"WeatherBloodMoon",
		"BLOOD MOON",
		"BloodMoon",
		0
	},
	{
		"WeatherEclipse",
		"SOLAR ECLIPSE",
		"Eclipse",
		12
	},
	{ "WeatherClear", "CLEAR", "Clear" },
	{ "WeatherAuto", "BACK TO SCHEDULE", "Auto" }
}
local state_table = {
	["clamp"] = 600,
	["format"] = 600,
	["Level"] = 600,
	["ForgeUsing"] = 600,
	[" is the last one."] = 600,
	["Rank %d (%s) is ready at the forge."] = 600,
	["Rank"] = 1800
}
local stateTableState = {
	["clamp"] = "snowstorm",
	["format"] = "rain",
	["Level"] = "thunderstorm",
	["ForgeUsing"] = "tornado",
	[" is the last one."] = "fog"
}
local value = SwordConfig.Dummy.WalkSpeed / SwordConfig.Body.WalkSpeed
local localPlayer = Players.LocalPlayer
local StudioDev = nil
local DevMenu = nil
local Panel = nil
local WeatherPanel = nil
local param = false
local State = nil
local amount = 0
local Family = ""
local Family_2 = ""
local DescribeTable = {}
local collectionTable = {}
local Families = nil
local stateTableData = nil
local flag = false
local humanoid = SwordConfig.Body.WalkSpeed
local flag_2 = true
local flag_3 = nil
local UnlocksPanel = nil
local flag_4 = true
local flag_5 = nil
local collectionState = {}

local function placeUnlocks() --[[ Line: 203 ]]
	--[[
	Upvalues:
		[1] = UnlocksPanel
		[2] = flag_2
		[3] = param
		[4] = flag_4
	--]]
	if UnlocksPanel ~= nil then
		local flag_6 = (flag_2 and 180 or 0) + 400
		UnlocksPanel.Position = UDim2.new(1, -flag_6, 0.5, 0)
		flag_6 = UnlocksPanel
		local param_2 = param

		if param_2 then
			param_2 = flag_4
		end

		flag_6.Visible = param_2
	end
end

local font = Font.new(ForgeStyle.NUMBERS.Family, Enum.FontWeight.Bold)

local function label_2(param_3: userdata, param_4: string, param_5: number, param_6: number, param_7: number, param_8: number, param_9: userdata, param_10: number, textColor: userdata, param_11) --[[ Line: 214 ]]
	local label = Instance.new("TextLabel")
	label.Name = param_4
	label.BackgroundTransparency = 1
	label.Position = UDim2.fromOffset(param_5, param_6)
	label.Size = UDim2.fromOffset(param_7, param_8)
	label.FontFace = param_9
	label.TextSize = param_10
	label.TextColor3 = textColor
	label.TextXAlignment = param_11 or Enum.TextXAlignment.Left
	label.Text = ""
	label.Parent = param_3
	return label
end

local function button(param_12: userdata, param_13: string, flag_7: string, param_14: number, param_15: number, param_16: number, param_17: boolean, ActivatedCallback: (...any) -> ...any) --[[ Line: 231 ]]
	--[[
	Upvalues:
		[1] = ForgeStyle
	--]]
	local Activated = ForgeStyle.button(param_12, param_13, flag_7, param_17 and "Fill" or "Outline", UDim2.fromOffset(param_14, param_15), UDim2.fromOffset(param_16, 26))
	Activated.TextSize = 14

	if string.find(flag_7, "%d") or (flag_7 == "-" or flag_7 == "+") then
		Activated.FontFace = ForgeStyle.NUMBERS
	end

	Activated.Activated:Connect(ActivatedCallback)
	return Activated
end

local function rowName(text: string, param_18: number) --[[ Line: 242 ]]
	--[[
	Upvalues:
		[1] = label_2
		[2] = Panel
		[3] = ForgeStyle
	--]]
	local v_2 = label_2(Panel, text, 12, param_18, 100, 26, ForgeStyle.LABEL, 14, ForgeStyle.DIM)
	v_2.Text = text
	return v_2
end

local function showWalk(flag_8: number?) --[[ Line: 250 ]]
	--[[
	Upvalues:
		[1] = stateTableData
		[2] = humanoid
		[3] = flag
		[4] = value
	--]]
	if stateTableData ~= nil then
		local v_3 = (humanoid - 2) / 18
		local v_4 = math.clamp(v_3, 0, 1)
		v_8.Fill.Size = UDim2.new(v_4, 0, 1, 0)
		v_8.Knob.Position = UDim2.new(v_4, 0, 0.5, 0)

		if not flag_8 or flag then
			flag_8 = humanoid * value
		end

		v_8.Value.Text = string.format("%.1f  ·  bots %.1f", humanoid, flag_8)
	end
end

local function show() --[[ Line: 263 ]]
	--[[
	Upvalues:
		[1] = State
		[2] = DescribeTable
		[3] = Forging
		[4] = Names
		[5] = collectionTable
		[6] = Family
		[7] = Family_2
		[8] = flag
		[9] = humanoid
		[10] = showWalk
		[11] = flag_2
		[12] = WeatherPanel
		[13] = param
		[14] = flag_3
		[15] = flag_4
		[16] = UnlocksPanel
		[17] = flag_5
		[18] = collectionState
		[19] = ForgeStyle
	--]]
	if State ~= nil then
		local v_5 = DescribeTable.Level
		v_5.Text = tostring(v_9.Level)
		local v_6 = v_9.ForgeRank
		v_5 = v_9.ForgeUsing

		if Forging.MaxRank <= v_6 then
			local flag_9 = "Forge rank " .. v_6 .. " is the last one."
		else
			local flag_10 = Forging.levelFor(v_6 + 1)
			local Name = Forging.reward(v_6 + 1).Name

			if flag_10 <= v_9.Level then
				local flag_9 = string.format("Rank %d (%s) is ready at the forge.", v_6 + 1, Name)
			else
				local flag_9 = string.format("Next upgrade: rank %d (%s) at level %d.", v_6 + 1, Name, flag_10)
			end
		end

		DescribeTable.Upgrade.Text = string.format("XP %d / %d  ·  %s", v_9.XP, v_9.XPNext or 0, flag_9)
		DescribeTable.Rank.Text = string.format("%d  ·  %s", v_6, Forging.reward(v_6).Name)
		DescribeTable.Using.Text = string.format("%d  ·  %s", v_5, Forging.reward(v_5).Name)
		v_5 = Names.full(v_9.Family, v_9.Given)
		DescribeTable.Current.Text = v_5 == "" and "no name yet" or "now: " .. v_5
		DescribeTable.Current.TextColor3 = Names.colourOf(v_9.Family)

		for index, collection_2 in collectionTable do
			local v_7 = index == Family
			collection_2.Stroke.Enabled = v_7
			collection_2.Button.BackgroundTransparency = v_7 and 0 or 1
		end

		v_5, v_6 = Names.describe(Family)
		DescribeTable.Describe.Text = Family .. (v_5 == "" and "" or "  ·  " .. v_5)
		DescribeTable.Describe.TextColor3 = v_6
		DescribeTable.Given.Text = Family_2
		v_6 = DescribeTable.Free
		v_6.Text = tostring(v_9.FreeSpins)
		v_6 = DescribeTable.Bought
		v_6.Text = tostring(v_9.RenameSpins)
		DescribeTable.Streak.Text = "streak " .. v_9.LoginStreak
		v_6 = DescribeTable.Ryo
		v_6.Text = tostring(v_9.Ryo)

		if v_9.WalkSpeed and not flag then
			humanoid = v_9.WalkSpeed
		end

		showWalk(v_9.BotWalkSpeed)
		local QuestEventTable = {}
		v_5 = v_9.Refused

		for index_2, entry in type(v_5) ~= "table" and {} or v_9.Refused do
			QuestEventTable[entry] = true
		end

		flag_2 = not QuestEventTable.Weather
		v_5 = WeatherPanel
		local flag_9 = param

		if flag_9 then
			flag_9 = flag_2
		end

		v_5.Visible = flag_9

		if flag_3 then
			flag_3.Visible = not QuestEventTable.QuestEvent
		end

		flag_9 = QuestEventTable.UnlockAll and QuestEventTable.Passes

		if flag_9 then
			local TachiStage = QuestEventTable.TachiStage
		end

		flag_4 = not flag_9

		if UnlocksPanel ~= nil then
			local flag_11 = (flag_2 and 180 or 0) + 400
			UnlocksPanel.Position = UDim2.new(1, -flag_11, 0.5, 0)
			flag_11 = UnlocksPanel
			QuestEventTable = param

			if QuestEventTable then
				QuestEventTable = flag_4
			end

			flag_11.Visible = QuestEventTable
		end

		if flag_5 then
			flag_5.Text = v_9.AllPasses and "ALL PASSES: ON" or "ALL PASSES: OFF"
		end

		for index_3, collection_3 in collectionState do
			collection_3.BackgroundColor3 = ForgeStyle.BUTTON
			collection_3.BackgroundTransparency = v_9.TachiOwned and v_9.TachiStage == index_3 and 0 or 1
		end
	end
end

local function resetPicks() --[[ Line: 326 ]]
	--[[
	Upvalues:
		[1] = State
		[2] = Family
		[3] = Names
		[4] = Family_2
		[5] = collectionTable
		[6] = Families
		[7] = ScreenScale
	--]]
	local Family_3 = State

	if Family_3 and Names.get(Family_3.Family) then
		local v_12 = Family_3.Family
	else
		local v_12 = Names.FAMILY.Common[1].Name
	end

	Family = v_12

	if Family_3 and table.find(Names.GIVEN, Family_3.Given) then
		local v_12 = Family_3.Given
	else
		local v_12 = Names.GIVEN[1]
	end

	Family_2 = v_12
	local v_12 = collectionTable[Family]

	if Families and v_12 then
		Family_3 = Families
		local value_2 = v_12.Y - 20 - 8
		Family_3.CanvasPosition = Vector2.new(0, math.max(0, value_2) * ScreenScale.get())
	end
end

local function ask(flag_12: string, param_19, param_20) --[[ Line: 338 ]]
	--[[
	Upvalues:
		[1] = StudioDev
		[2] = DescribeTable
		[3] = amount
		[4] = State
		[5] = resetPicks
		[6] = show
	--]]
	if StudioDev == nil then
		DescribeTable.Message.Text = "The dev menu\'s remote isn\'t there yet (the server makes it in Studio as it starts)."
	else
		amount = amount + 1
		task.spawn(function() --[[ Line: 345 ]]
			--[[
			Upvalues:
				[1] = v_10
				[2] = flag_12
				[3] = param_19
				[4] = param_20
				[5] = amount
				[6] = DescribeTable
				[7] = State
				[8] = resetPicks
				[9] = show
			--]]
			local v_13, v_14 = pcall(v_10.InvokeServer, v_10, flag_12, param_19, param_20)
			amount = amount - 1

			if v_13 and type(v_14) == "table" then
				v_13 = v_14.State

				if type(v_13) == "table" and amount == 0 then
					State = v_14.State

					if flag_12 == "State" or (flag_12 == "Name" or flag_12 == "Restore") then
						resetPicks()
					end

					show()
				end

				v_13 = DescribeTable.Message
				v_13.Text = type(v_14.Message) ~= "string" and "" or v_14.Message
			else
				DescribeTable.Message.Text = "No answer from the server: " .. tostring(v_14)
			end
		end)
	end
end

local function step(flag_13: string, value_3: string, value_4: number) --[[ Line: 366 ]]
	--[[
	Upvalues:
		[1] = State
		[2] = Forging
		[3] = show
		[4] = StudioDev
		[5] = DescribeTable
		[6] = amount
		[7] = resetPicks
	--]]
	if State == nil then
		return
	else
		local v_15

		if flag_13 == "Level" then
			v_15 = 100
		elseif flag_13 == "Rank" then
			v_15 = Forging.MaxRank
		elseif flag_13 == "Using" then
			v_15 = v_11.ForgeRank
		else
			v_15 = flag_13 == "Ryo" and 999999 or 9999
		end

		local v_16 = flag_13 == "Level" and 1 or 0
		local v_17 = v_11[value_3] + value_4
		local flag_14 = math.clamp(v_17, v_16, v_15)

		if flag_14 == v_11[value_3] then
			return
		else
			v_11[value_3] = flag_14

			if flag_13 == "Rank" then
				v_11.ForgeUsing = flag_14
			end

			show()

			if flag_13 == "Spins" then
				local FreeSpins = v_11.FreeSpins
				local RenameSpins = v_11.RenameSpins

				if StudioDev == nil then
					DescribeTable.Message.Text = "The dev menu\'s remote isn\'t there yet (the server makes it in Studio as it starts)."
				else
					amount = amount + 1
					local text_2 = "Spins"
					task.spawn(function() --[[ Line: 345 ]]
						--[[
						Upvalues:
							[1] = v_20
							[2] = text_2
							[3] = FreeSpins
							[4] = RenameSpins
							[5] = amount
							[6] = DescribeTable
							[7] = State
							[8] = resetPicks
							[9] = show
						--]]
						local v_18, v_19 = pcall(v_20.InvokeServer, v_20, text_2, FreeSpins, RenameSpins)
						amount = amount - 1

						if v_18 and type(v_19) == "table" then
							v_18 = v_19.State

							if type(v_18) == "table" and amount == 0 then
								State = v_19.State

								if text_2 == "State" or (text_2 == "Name" or text_2 == "Restore") then
									resetPicks()
								end

								show()
							end

							v_18 = DescribeTable.Message
							v_18.Text = type(v_19.Message) ~= "string" and "" or v_19.Message
						else
							DescribeTable.Message.Text = "No answer from the server: " .. tostring(v_19)
						end
					end)
				end
			elseif StudioDev == nil then
				DescribeTable.Message.Text = "The dev menu\'s remote isn\'t there yet (the server makes it in Studio as it starts)."
			else
				amount = amount + 1
				local capturedVar_u_20 = nil
				task.spawn(function() --[[ Line: 345 ]]
					--[[
					Upvalues:
						[1] = v_25
						[2] = flag_13
						[3] = flag_14
						[4] = capturedVar_u_20
						[5] = amount
						[6] = DescribeTable
						[7] = State
						[8] = resetPicks
						[9] = show
					--]]
					local v_21, v_22 = pcall(v_25.InvokeServer, v_25, flag_13, flag_14, capturedVar_u_20)
					amount = amount - 1

					if v_21 and type(v_22) == "table" then
						v_21 = v_22.State

						if type(v_21) == "table" and amount == 0 then
							State = v_22.State

							if flag_13 == "State" or (flag_13 == "Name" or flag_13 == "Restore") then
								resetPicks()
							end

							show()
						end

						v_21 = DescribeTable.Message
						v_21.Text = type(v_22.Message) ~= "string" and "" or v_22.Message
					else
						DescribeTable.Message.Text = "No answer from the server: " .. tostring(v_22)
					end
				end)
			end
		end
	end
end

local function weatherNow() --[[ Line: 394 ]]
	--[[
	Upvalues:
		[1] = Weather
		[2] = stateTableState
		[3] = WeatherPlan
		[4] = DayNight
	--]]
	local flag_15 = workspace:GetServerTimeNow()
	local v_23 = {}
	local flag_16 = Weather.kind()

	if flag_16 then
		local flag_17 = stateTableState[flag_16] or flag_16
		flag_16 = Weather.strength() * 100 + 0.5
		local v_24 = math.floor(flag_16)
		table.insert(v_23, string.format("%s %d%%", flag_17, v_24))
	end

	if WeatherPlan.bloodMoonAt(flag_15) then
		table.insert(v_23, "blood moon")
	end

	if WeatherPlan.eclipseAt(flag_15) then
		table.insert(v_23, "eclipse")
	end

	flag_15 = DayNight.heldHour()
	return "Now: " .. (#v_23 <= 0 and "clear" or table.concat(v_23, ", ")) .. (not flag_15 and "" or string.format("  ·  %d:00 held", (math.floor(flag_15))))
end

local function setWeather(flag_18: string, flag_19: number?) --[[ Line: 414 ]]
	--[[
	Upvalues:
		[1] = ReplicatedStorage
		[2] = RunService
		[3] = DescribeTable
		[4] = DayNight
		[5] = state_table
		[6] = StudioDev
		[7] = amount
		[8] = State
		[9] = resetPicks
		[10] = show
	--]]
	local StudioWeather = ReplicatedStorage:FindFirstChild("StudioWeather")

	if StudioWeather == nil and RunService:IsStudio() then
		DescribeTable.Message.Text = "The StudioWeather remote isn\'t there yet (Server/Modules/Weather makes it in Studio)."
		return
	else
		if flag_19 then
			DayNight.hold(flag_19)
		elseif flag_18 == "Auto" then
			DayNight.hold(nil)
		end

		if StudioWeather == nil then
			local capturedVar_u_25 = state_table[flag_18]

			if StudioDev == nil then
				DescribeTable.Message.Text = "The dev menu\'s remote isn\'t there yet (the server makes it in Studio as it starts)."
			else
				amount = amount + 1
				local text_3 = "Weather"
				task.spawn(function() --[[ Line: 345 ]]
					--[[
					Upvalues:
						[1] = v_30
						[2] = text_3
						[3] = flag_18
						[4] = capturedVar_u_25
						[5] = amount
						[6] = DescribeTable
						[7] = State
						[8] = resetPicks
						[9] = show
					--]]
					local v_26, v_27 = pcall(v_30.InvokeServer, v_30, text_3, flag_18, capturedVar_u_25)
					amount = amount - 1

					if v_26 and type(v_27) == "table" then
						v_26 = v_27.State

						if type(v_26) == "table" and amount == 0 then
							State = v_27.State

							if text_3 == "State" or (text_3 == "Name" or text_3 == "Restore") then
								resetPicks()
							end

							show()
						end

						v_26 = DescribeTable.Message
						v_26.Text = type(v_27.Message) ~= "string" and "" or v_27.Message
					else
						DescribeTable.Message.Text = "No answer from the server: " .. tostring(v_27)
					end
				end)
			end
		else
			task.spawn(function() --[[ Line: 432 ]]
				--[[
				Upvalues:
					[1] = StudioWeather
					[2] = flag_18
					[3] = state_table
					[4] = DescribeTable
				--]]
				local InvokeServer, v_28 = pcall(StudioWeather.InvokeServer, StudioWeather, flag_18, state_table[flag_18])
				local Message = DescribeTable.Message

				if InvokeServer then
					InvokeServer = tostring(v_28)
				else
					InvokeServer = "No answer from the server: " .. tostring(v_28)
				end

				Message.Text = InvokeServer
			end)
			return
		end
	end
end

local function setOpen(flag_20: boolean) --[[ Line: 438 ]]
	--[[
	Upvalues:
		[1] = param
		[2] = UIState
		[3] = Panel
		[4] = WeatherPanel
		[5] = flag_2
		[6] = UnlocksPanel
		[7] = flag_4
		[8] = StudioDev
		[9] = DescribeTable
		[10] = amount
		[11] = State
		[12] = resetPicks
		[13] = show
		[14] = weatherNow
	--]]
	param = flag_20
	UIState.DevMenu = flag_20
	Panel.Visible = flag_20
	local WeatherPanel_2 = WeatherPanel
	local flag_21

	if flag_20 then
		flag_21 = flag_2
	else
		flag_21 = flag_20
	end

	WeatherPanel_2.Visible = flag_21

	if UnlocksPanel ~= nil then
		local v_29 = (flag_2 and 180 or 0) + 400
		UnlocksPanel.Position = UDim2.new(1, -v_29, 0.5, 0)
		local UnlocksPanel_2 = UnlocksPanel
		local param_21 = param

		if param_21 then
			param_21 = flag_4
		end

		UnlocksPanel_2.Visible = param_21
	end

	if flag_20 then
		if StudioDev == nil then
			DescribeTable.Message.Text = "The dev menu\'s remote isn\'t there yet (the server makes it in Studio as it starts)."
		else
			amount = amount + 1
			local text_4 = "State"
			local capturedVar_u_30 = nil
			local capturedVar_u_31 = nil
			task.spawn(function() --[[ Line: 345 ]]
				--[[
				Upvalues:
					[1] = v_31
					[2] = text_4
					[3] = capturedVar_u_30
					[4] = capturedVar_u_31
					[5] = amount
					[6] = DescribeTable
					[7] = State
					[8] = resetPicks
					[9] = show
				--]]
				local v_32, v_33 = pcall(v_31.InvokeServer, v_31, text_4, capturedVar_u_30, capturedVar_u_31)
				amount = amount - 1

				if v_32 and type(v_33) == "table" then
					v_32 = v_33.State

					if type(v_32) == "table" and amount == 0 then
						State = v_33.State

						if text_4 == "State" or (text_4 == "Name" or text_4 == "Restore") then
							resetPicks()
						end

						show()
					end

					v_32 = DescribeTable.Message
					v_32.Text = type(v_33.Message) ~= "string" and "" or v_33.Message
				else
					DescribeTable.Message.Text = "No answer from the server: " .. tostring(v_33)
				end
			end)
		end

		task.spawn(function() --[[ Line: 446 ]]
			--[[
			Upvalues:
				[1] = param
				[2] = DescribeTable
				[3] = weatherNow
			--]]
			while param do
				DescribeTable.Weather.Text = weatherNow()
				task.wait(0.5)
			end
		end)
	end
end

local function buildWeather() --[[ Line: 456 ]]
	--[[
	Upvalues:
		[1] = WeatherPanel
		[2] = ForgeStyle
		[3] = label_2
		[4] = collection
		[5] = button
		[6] = setWeather
		[7] = DescribeTable
		[8] = BodyAnimator
		[9] = CursorShape
		[10] = StudioDev
		[11] = amount
		[12] = State
		[13] = resetPicks
		[14] = show
		[15] = stateTableData
		[16] = showWalk
		[17] = humanoid
		[18] = flag
		[19] = UserInputService
		[20] = DevMenu
	--]]
	WeatherPanel = Instance.new("Frame")
	WeatherPanel.Name = "WeatherPanel"
	WeatherPanel.Visible = false
	WeatherPanel.AnchorPoint = Vector2.new(1, 0.5)
	WeatherPanel.Position = UDim2.new(1, -400, 0.5, 0)
	WeatherPanel.BackgroundColor3 = ForgeStyle.PANEL
	WeatherPanel.BackgroundTransparency = 0.04
	WeatherPanel.BorderSizePixel = 0
	local uiStyle = Instance.new("UIStroke")
	uiStyle.Color = ForgeStyle.OUTLINE
	uiStyle.Thickness = 1
	uiStyle.Parent = WeatherPanel
	label_2(WeatherPanel, "Title", 12, v_157, 148, 22, ForgeStyle.LABEL, 18, ForgeStyle.TEXT).Text = "WEATHER"
	local value_5 = 12 + 28

	for index_4, collectionData in collection do
		local capturedVar_u_34 = collectionData[4]
		button(WeatherPanel, collectionData[1], collectionData[2], 12, value_5, 148, collectionData[3] == "Auto", function() --[[ Line: 475 ]]
			--[[
			Upvalues:
				[1] = setWeather
				[2] = v_34
				[3] = capturedVar_u_34
			--]]
			setWeather(v_34, capturedVar_u_34)
		end)
		value_5 = value_5 + 32
	end

	DescribeTable.Weather = label_2(WeatherPanel, "Now", 12, value_5, 148, 46, ForgeStyle.NUMBERS, 12, ForgeStyle.TEXT)
	DescribeTable.Weather.TextWrapped = true
	DescribeTable.Weather.TextYAlignment = Enum.TextYAlignment.Top
	local value_6 = value_5 + 46
	label_2(WeatherPanel, "Note", 12, value_6, 148, 30, ForgeStyle.NUMBERS, 11, ForgeStyle.DIM).Text = "Every device and the server. Not saved."
	local value_7 = value_6 + 36
	label_2(WeatherPanel, "WalkTitle", 12, value_7, 148, 20, ForgeStyle.LABEL, 16, ForgeStyle.TEXT).Text = "WALK SPEED"
	local value_8 = value_7 + 22
	local v_35 = label_2(WeatherPanel, "WalkValue", 12, value_8, 148, 16, ForgeStyle.NUMBERS, 12, ForgeStyle.TEXT)
	local value_9 = value_8 + 22
	local WalkSlider = Instance.new("TextButton")
	WalkSlider.Name = "WalkSlider"
	WalkSlider.Text = ""
	WalkSlider.AutoButtonColor = false
	WalkSlider.BackgroundColor3 = Color3.fromRGB(58, 52, 48)
	WalkSlider.BorderSizePixel = 0
	WalkSlider.Position = UDim2.fromOffset(19, value_9 + 7 - 3)
	WalkSlider.Size = UDim2.fromOffset(134, 6)
	WalkSlider:SetAttribute("Quiet", true)
	WalkSlider.Parent = WeatherPanel
	local Fill = Instance.new("Frame")
	Fill.Name = "Fill"
	Fill.BackgroundColor3 = ForgeStyle.BUTTON
	Fill.BorderSizePixel = 0
	Fill.Parent = WalkSlider
	local Knob = Instance.new("Frame")
	Knob.Name = "Knob"
	Knob.AnchorPoint = Vector2.new(0.5, 0.5)
	Knob.Size = UDim2.fromOffset(14, 14)
	Knob.BackgroundColor3 = ForgeStyle.TEXT
	Knob.BorderSizePixel = 0
	local uiStyle_2 = Instance.new("UICorner")
	uiStyle_2.CornerRadius = UDim.new(0.5, 0)
	uiStyle_2.Parent = Knob
	Knob.Parent = WalkSlider
	local value_10 = value_9 + 18
	label_2(WeatherPanel, "WalkNote", 12, value_10, 148, 28, ForgeStyle.NUMBERS, 11, ForgeStyle.DIM).Text = string.format("%d to %d. This server only, not saved.", 2, 20)
	local value_11 = value_10 + 34
	local capturedVar_u_36 = nil
	capturedVar_u_36 = button(WeatherPanel, "RunStyle", "RUN: NEW", 12, value_11, 148, false, function() --[[ Line: 523 ]]
		--[[
		Upvalues:
			[1] = BodyAnimator
			[2] = capturedVar_u_36
		--]]
		BodyAnimator.setStyle(BodyAnimator.styleName() == "Run" and "Classic" or "Run")
		capturedVar_u_36.Text = BodyAnimator.styleName() == "Run" and "RUN: NEW" or "RUN: OLD"
	end)
	local value_12 = value_11 + 32
	local capturedVar_u_37 = nil
	capturedVar_u_37 = button(WeatherPanel, "Lively", "LIFE: ON", 12, value_12, 148, false, function() --[[ Line: 532 ]]
		--[[
		Upvalues:
			[1] = BodyAnimator
			[2] = capturedVar_u_37
		--]]
		BodyAnimator.setLively(not BodyAnimator.isLively())
		capturedVar_u_37.Text = BodyAnimator.isLively() and "LIFE: ON" or "LIFE: OFF"
	end)
	local value_13 = value_12 + 32
	local capturedVar_u_38 = nil
	capturedVar_u_38 = button(WeatherPanel, "CursorShape", "CURSOR SHAPE: OFF", 12, value_13, 148, false, function() --[[ Line: 542 ]]
		--[[
		Upvalues:
			[1] = CursorShape
			[2] = capturedVar_u_38
		--]]
		CursorShape.setShown(not CursorShape.isShown())
		capturedVar_u_38.Text = CursorShape.isShown() and "CURSOR SHAPE: ON" or "CURSOR SHAPE: OFF"
	end)
	local value_14 = value_13 + 32
	label_2(WeatherPanel, "BossTitle", 12, value_14, 148, 20, ForgeStyle.LABEL, 16, ForgeStyle.TEXT).Text = "BOSS"
	local value_15 = value_14 + 22
	button(WeatherPanel, "BossBreaker", "COMBO BREAKER", 12, value_15, 148, false, function() --[[ Line: 553 ]]
		--[[
		Upvalues:
			[1] = StudioDev
			[2] = DescribeTable
			[3] = amount
			[4] = State
			[5] = resetPicks
			[6] = show
		--]]
		if StudioDev == nil then
			DescribeTable.Message.Text = "The dev menu\'s remote isn\'t there yet (the server makes it in Studio as it starts)."
		else
			amount = amount + 1
			local text_5 = "BossBreaker"
			local capturedVar_u_39 = nil
			local capturedVar_u_40 = nil
			task.spawn(function() --[[ Line: 345 ]]
				--[[
				Upvalues:
					[1] = v_36
					[2] = text_5
					[3] = capturedVar_u_39
					[4] = capturedVar_u_40
					[5] = amount
					[6] = DescribeTable
					[7] = State
					[8] = resetPicks
					[9] = show
				--]]
				local v_41, v_42 = pcall(v_36.InvokeServer, v_36, text_5, capturedVar_u_39, capturedVar_u_40)
				amount = amount - 1

				if v_41 and type(v_42) == "table" then
					v_41 = v_42.State

					if type(v_41) == "table" and amount == 0 then
						State = v_42.State

						if text_5 == "State" or (text_5 == "Name" or text_5 == "Restore") then
							resetPicks()
						end

						show()
					end

					v_41 = DescribeTable.Message
					v_41.Text = type(v_42.Message) ~= "string" and "" or v_42.Message
				else
					DescribeTable.Message.Text = "No answer from the server: " .. tostring(v_42)
				end
			end)
		end
	end)
	local v_43 = value_15 + 38
	stateTableData = {
		["QuestEvent"] = nil,
		["Given"] = nil,
		["no name yet"] = nil,
		["UnlockAll"] = nil,
		["Track"] = WalkSlider,
		["Fill"] = Fill,
		["Knob"] = Knob,
		["Value"] = v_35
	}
	showWalk(nil)
	local amount_2 = 0
	local v_u_44 = humanoid

	local function follow(value_16: number) --[[ Line: 562 ]]
		--[[
		Upvalues:
			[1] = WalkSlider
			[2] = humanoid
			[3] = showWalk
			[4] = v_u_44
			[5] = amount_2
			[6] = StudioDev
			[7] = DescribeTable
			[8] = amount
			[9] = State
			[10] = resetPicks
			[11] = show
		--]]
		local value_17 = value_16 - WalkSlider.AbsolutePosition.X
		local value_18 = value_17 / math.max(WalkSlider.AbsoluteSize.X, 1)
		local value_19 = (math.clamp(value_18, 0, 1) * 18 + 2) * 2 + 0.5
		local flag_22 = math.floor(value_19) / 2
		showWalk(nil)

		if flag_22 ~= v_u_44 and os.clock() - amount_2 >= 0.15 then
			amount_2 = os.clock()
			v_u_44 = flag_22
			local flag_23 = flag_22

			if StudioDev == nil then
				DescribeTable.Message.Text = "The dev menu\'s remote isn\'t there yet (the server makes it in Studio as it starts)."
				return
			end

			amount = amount + 1
			local text_6 = "WalkSpeed"
			local capturedVar_u_45 = nil
			task.spawn(function() --[[ Line: 345 ]]
				--[[
				Upvalues:
					[1] = v_37
					[2] = text_6
					[3] = flag_23
					[4] = capturedVar_u_45
					[5] = amount
					[6] = DescribeTable
					[7] = State
					[8] = resetPicks
					[9] = show
				--]]
				local v_46, v_47 = pcall(v_37.InvokeServer, v_37, text_6, flag_23, capturedVar_u_45)
				amount = amount - 1

				if v_46 and type(v_47) == "table" then
					v_46 = v_47.State

					if type(v_46) == "table" and amount == 0 then
						State = v_47.State

						if text_6 == "State" or (text_6 == "Name" or text_6 == "Restore") then
							resetPicks()
						end

						show()
					end

					v_46 = DescribeTable.Message
					v_46.Text = type(v_47.Message) ~= "string" and "" or v_47.Message
				else
					DescribeTable.Message.Text = "No answer from the server: " .. tostring(v_47)
				end
			end)
		end
	end

	WalkSlider.InputBegan:Connect(function(input: userdata) --[[ Line: 571 ]]
		--[[
		Upvalues:
			[1] = flag
			[2] = follow
		--]]
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			flag = true
			follow(input.Position.X)
		end
	end)
	UserInputService.InputChanged:Connect(function(input_2: userdata) --[[ Line: 577 ]]
		--[[
		Upvalues:
			[1] = flag
			[2] = follow
		--]]
		if flag and (input_2.UserInputType == Enum.UserInputType.MouseMovement or input_2.UserInputType == Enum.UserInputType.Touch) then
			follow(input_2.Position.X)
		end
	end)
	UserInputService.InputEnded:Connect(function(input_3: userdata) --[[ Line: 582 ]]
		--[[
		Upvalues:
			[1] = flag
			[2] = humanoid
			[3] = v_u_44
			[4] = StudioDev
			[5] = DescribeTable
			[6] = amount
			[7] = State
			[8] = resetPicks
			[9] = show
		--]]
		if flag and (input_3.UserInputType == Enum.UserInputType.MouseButton1 or input_3.UserInputType == Enum.UserInputType.Touch) then
			flag = false

			if humanoid ~= v_u_44 then
				v_u_44 = humanoid
				local humanoid_2 = humanoid

				if StudioDev == nil then
					DescribeTable.Message.Text = "The dev menu\'s remote isn\'t there yet (the server makes it in Studio as it starts)."
					return
				end

				amount = amount + 1
				local text_7 = "WalkSpeed"
				local capturedVar_u_48 = nil
				task.spawn(function() --[[ Line: 345 ]]
					--[[
					Upvalues:
						[1] = v_38
						[2] = text_7
						[3] = humanoid_2
						[4] = capturedVar_u_48
						[5] = amount
						[6] = DescribeTable
						[7] = State
						[8] = resetPicks
						[9] = show
					--]]
					local v_49, v_50 = pcall(v_38.InvokeServer, v_38, text_7, humanoid_2, capturedVar_u_48)
					amount = amount - 1

					if v_49 and type(v_50) == "table" then
						v_49 = v_50.State

						if type(v_49) == "table" and amount == 0 then
							State = v_50.State

							if text_7 == "State" or (text_7 == "Name" or text_7 == "Restore") then
								resetPicks()
							end

							show()
						end

						v_49 = DescribeTable.Message
						v_49.Text = type(v_50.Message) ~= "string" and "" or v_50.Message
					else
						DescribeTable.Message.Text = "No answer from the server: " .. tostring(v_50)
					end
				end)
			end
		end
	end)
	WeatherPanel.Size = UDim2.fromOffset(172, v_43)
	WeatherPanel.Parent = DevMenu
end

local function buildUnlocks() --[[ Line: 599 ]]
	--[[
	Upvalues:
		[1] = UnlocksPanel
		[2] = ForgeStyle
		[3] = label_2
		[4] = button
		[5] = StudioDev
		[6] = DescribeTable
		[7] = amount
		[8] = State
		[9] = resetPicks
		[10] = show
		[11] = flag_5
		[12] = Weapons
		[13] = collectionState
		[14] = DevMenu
		[15] = flag_2
		[16] = param
		[17] = flag_4
	--]]
	UnlocksPanel = Instance.new("Frame")
	UnlocksPanel.Name = "UnlocksPanel"
	UnlocksPanel.Visible = false
	UnlocksPanel.AnchorPoint = Vector2.new(1, 0.5)
	UnlocksPanel.BackgroundColor3 = ForgeStyle.PANEL
	UnlocksPanel.BackgroundTransparency = 0.04
	UnlocksPanel.BorderSizePixel = 0
	local uiStyle_3 = Instance.new("UIStroke")
	uiStyle_3.Color = ForgeStyle.OUTLINE
	uiStyle_3.Thickness = 1
	uiStyle_3.Parent = UnlocksPanel
	label_2(UnlocksPanel, "Title", 12, v_158, 148, 22, ForgeStyle.LABEL, 18, ForgeStyle.TEXT).Text = "UNLOCKS"
	local value_20 = 12 + 28
	button(UnlocksPanel, "UnlockAll", "UNLOCK ALL", 12, value_20, 148, true, function() --[[ Line: 615 ]]
		--[[
		Upvalues:
			[1] = StudioDev
			[2] = DescribeTable
			[3] = amount
			[4] = State
			[5] = resetPicks
			[6] = show
		--]]
		if StudioDev == nil then
			DescribeTable.Message.Text = "The dev menu\'s remote isn\'t there yet (the server makes it in Studio as it starts)."
		else
			amount = amount + 1
			local text_8 = "UnlockAll"
			local capturedVar_u_51 = nil
			local capturedVar_u_52 = nil
			task.spawn(function() --[[ Line: 345 ]]
				--[[
				Upvalues:
					[1] = v_39
					[2] = text_8
					[3] = capturedVar_u_51
					[4] = capturedVar_u_52
					[5] = amount
					[6] = DescribeTable
					[7] = State
					[8] = resetPicks
					[9] = show
				--]]
				local v_53, v_54 = pcall(v_39.InvokeServer, v_39, text_8, capturedVar_u_51, capturedVar_u_52)
				amount = amount - 1

				if v_53 and type(v_54) == "table" then
					v_53 = v_54.State

					if type(v_53) == "table" and amount == 0 then
						State = v_54.State

						if text_8 == "State" or (text_8 == "Name" or text_8 == "Restore") then
							resetPicks()
						end

						show()
					end

					v_53 = DescribeTable.Message
					v_53.Text = type(v_54.Message) ~= "string" and "" or v_54.Message
				else
					DescribeTable.Message.Text = "No answer from the server: " .. tostring(v_54)
				end
			end)
		end
	end)
	local value_21 = value_20 + 32
	flag_5 = button(UnlocksPanel, "AllPasses", "ALL PASSES: OFF", 12, value_21, 148, false, function() --[[ Line: 619 ]]
		--[[
		Upvalues:
			[1] = State
			[2] = StudioDev
			[3] = DescribeTable
			[4] = amount
			[5] = resetPicks
			[6] = show
		--]]
		local flag_24

		if State == nil then
			flag_24 = false
		else
			flag_24 = v_40.AllPasses == true
		end

		local capturedVar_u_55 = not flag_24

		if StudioDev == nil then
			DescribeTable.Message.Text = "The dev menu\'s remote isn\'t there yet (the server makes it in Studio as it starts)."
		else
			amount = amount + 1
			local text_9 = "Passes"
			local capturedVar_u_56 = nil
			task.spawn(function() --[[ Line: 345 ]]
				--[[
				Upvalues:
					[1] = v_44
					[2] = text_9
					[3] = capturedVar_u_55
					[4] = capturedVar_u_56
					[5] = amount
					[6] = DescribeTable
					[7] = State
					[8] = resetPicks
					[9] = show
				--]]
				local v_57, v_58 = pcall(v_44.InvokeServer, v_44, text_9, capturedVar_u_55, capturedVar_u_56)
				amount = amount - 1

				if v_57 and type(v_58) == "table" then
					v_57 = v_58.State

					if type(v_57) == "table" and amount == 0 then
						State = v_58.State

						if text_9 == "State" or (text_9 == "Name" or text_9 == "Restore") then
							resetPicks()
						end

						show()
					end

					v_57 = DescribeTable.Message
					v_57.Text = type(v_58.Message) ~= "string" and "" or v_58.Message
				else
					DescribeTable.Message.Text = "No answer from the server: " .. tostring(v_58)
				end
			end)
		end
	end)
	local value_22 = value_21 + 32
	label_2(UnlocksPanel, "TachiTitle", 12, value_22, 148, 20, ForgeStyle.LABEL, 16, ForgeStyle.TEXT).Text = "TACHI STAGE"
	local value_23 = value_22 + 22
	local value_24 = Weapons.maxStage("Tachi")
	local value_25 = (148 - value_24 * 3) / (value_24 + 1)

	for index_5 = 0, value_24 do
		collectionState[index_5] = button(UnlocksPanel, "TachiStage" .. index_5, tostring(index_5), 12 + index_5 * (value_25 + 3), value_23, value_25, false, function() --[[ Line: 629 ]]
			--[[
			Upvalues:
				[1] = index_5
				[2] = StudioDev
				[3] = DescribeTable
				[4] = amount
				[5] = State
				[6] = resetPicks
				[7] = show
			--]]
			local index_6 = index_5

			if StudioDev == nil then
				DescribeTable.Message.Text = "The dev menu\'s remote isn\'t there yet (the server makes it in Studio as it starts)."
			else
				amount = amount + 1
				local text_10 = "TachiStage"
				local capturedVar_u_59 = nil
				task.spawn(function() --[[ Line: 345 ]]
					--[[
					Upvalues:
						[1] = v_45
						[2] = text_10
						[3] = index_6
						[4] = capturedVar_u_59
						[5] = amount
						[6] = DescribeTable
						[7] = State
						[8] = resetPicks
						[9] = show
					--]]
					local v_60, v_61 = pcall(v_45.InvokeServer, v_45, text_10, index_6, capturedVar_u_59)
					amount = amount - 1

					if v_60 and type(v_61) == "table" then
						v_60 = v_61.State

						if type(v_60) == "table" and amount == 0 then
							State = v_61.State

							if text_10 == "State" or (text_10 == "Name" or text_10 == "Restore") then
								resetPicks()
							end

							show()
						end

						v_60 = DescribeTable.Message
						v_60.Text = type(v_61.Message) ~= "string" and "" or v_61.Message
					else
						DescribeTable.Message.Text = "No answer from the server: " .. tostring(v_61)
					end
				end)
			end
		end)
	end

	local v_62 = value_23 + 38
	UnlocksPanel.Size = UDim2.fromOffset(172, v_62)
	UnlocksPanel.Parent = DevMenu

	if UnlocksPanel ~= nil then
		local v_63 = (flag_2 and 180 or 0) + 400
		UnlocksPanel.Position = UDim2.new(1, -v_63, 0.5, 0)
		local UnlocksPanel_3 = UnlocksPanel
		local param_22 = param

		if param_22 then
			param_22 = flag_4
		end

		UnlocksPanel_3.Visible = param_22
	end
end

local function buildList(param_23: number) --[[ Line: 641 ]]
	--[[
	Upvalues:
		[1] = color
		[2] = ForgeStyle
		[3] = Names
		[4] = label_2
		[5] = font
		[6] = color_2
		[7] = Family
		[8] = show
		[9] = collectionTable
		[10] = Panel
		[11] = Families
	--]]
	local Families_2 = Instance.new("ScrollingFrame")
	Families_2.Name = "Families"
	Families_2.Position = UDim2.fromOffset(12, param_23)
	Families_2.Size = UDim2.fromOffset(356, 86)
	Families_2.BackgroundColor3 = color
	Families_2.BorderSizePixel = 0
	Families_2.ScrollBarThickness = 6
	Families_2.ScrollBarImageColor3 = ForgeStyle.OUTLINE
	Families_2.ScrollingDirection = Enum.ScrollingDirection.Y

	for index_7, Chance in Names.RARITIES do
		local collection_4 = Names.FAMILY[Chance.Name]

		if collection_4 == nil or #collection_4 == 0 then
			continue
		end

		local v_64 = Names.colourOf(collection_4[1].Name)
		label_2(Families_2, Chance.Name, 6, value_28, 336, 20, font, 12, v_64).Text = string.upper(Chance.Name) .. "  ·  " .. Names.percent(Chance.Chance)
		local value_26 = value_28 + 20

		for index_8, collection_5 in collection_4 do
			local v_65 = value_26 + (index_8 - 1) // 4 * 23
			local button_2 = Instance.new("TextButton")
			button_2.Name = collection_5.Name
			button_2.AutoButtonColor = false
			button_2.Position = UDim2.fromOffset(4 + (index_8 - 1) % 4 * 87, v_65)
			button_2.Size = UDim2.fromOffset(84, 20)
			button_2.BackgroundColor3 = color_2
			button_2.BackgroundTransparency = 1
			button_2.BorderSizePixel = 0
			button_2.FontFace = ForgeStyle.BODY
			button_2.TextSize = 14
			button_2.TextColor3 = Names.colourOf(collection_5.Name)
			button_2.TextTruncate = Enum.TextTruncate.AtEnd
			button_2.Text = collection_5.Name
			button_2:SetAttribute("Quiet", true)
			local uiStyle_4 = Instance.new("UIStroke")
			uiStyle_4.Color = ForgeStyle.TEXT
			uiStyle_4.Thickness = 1
			uiStyle_4.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			uiStyle_4.Enabled = false
			uiStyle_4.Parent = button_2
			button_2.Activated:Connect(function() --[[ Line: 683 ]]
				--[[
				Upvalues:
					[1] = Family
					[2] = collection_5
					[3] = show
				--]]
				local Name_2 = collection_5.Name
				show()
			end)
			button_2.Parent = Families_2
			collectionTable[collection_5.Name] = {
				["%d  ·  %s"] = nil,
				["Using"] = nil,
				[""] = nil,
				["Button"] = button_2,
				["Stroke"] = uiStyle_4,
				["Y"] = v_65
			}
		end

		local value_27 = #collection_4 / 4
		local value_28 = value_26 + (math.ceil(value_27) * 23 + 6)
	end

	Families_2.CanvasSize = UDim2.fromOffset(0, 4)
	Families_2.Parent = Panel
	Families = Families_2
end

local function build() --[[ Line: 697 ]]
	--[[
	Upvalues:
		[1] = flag_2
		[2] = localPlayer
		[3] = DevMenu
		[4] = ScreenScale
		[5] = ForgeStyle
		[6] = InputMode
		[7] = setOpen
		[8] = param
		[9] = Panel
		[10] = label_2
		[11] = RunService
		[12] = button
		[13] = State
		[14] = show
		[15] = StudioDev
		[16] = DescribeTable
		[17] = amount
		[18] = resetPicks
		[19] = Forging
		[20] = buildList
		[21] = Names
		[22] = Family_2
		[23] = Family
		[24] = flag_3
		[25] = UIState
		[26] = WeatherPanel
		[27] = UnlocksPanel
		[28] = flag_4
		[29] = buildWeather
		[30] = buildUnlocks
	--]]
	flag_2 = localPlayer:GetAttribute("DevMenu") ~= "Tester"
	DevMenu = Instance.new("ScreenGui")
	DevMenu.Name = "DevMenu"
	DevMenu.ResetOnSpawn = false
	DevMenu.DisplayOrder = 55
	DevMenu.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	ScreenScale.apply(DevMenu)
	local button_3 = ForgeStyle.button(DevMenu, "DevButton", "DEV", "Outline", UDim2.new(1, -12, 1, -12), UDim2.fromOffset(46, 22))
	button_3.AnchorPoint = Vector2.new(1, 1)
	InputMode.changed(function(param_24: boolean) --[[ Line: 712 ]]
		--[[
		Upvalues:
			[1] = button_3
		--]]
		button_3.Position = UDim2.new(1, -12, 1, param_24 and -12 or -31)
	end)
	button_3.TextSize = 13
	button_3.BackgroundColor3 = ForgeStyle.PANEL
	button_3.BackgroundTransparency = 0.25
	button_3.Activated:Connect(function() --[[ Line: 718 ]]
		--[[
		Upvalues:
			[1] = setOpen
			[2] = param
		--]]
		setOpen(not param)
	end)
	Panel = Instance.new("Frame")
	Panel.Name = "Panel"
	Panel.Visible = false
	Panel.AnchorPoint = Vector2.new(1, 0.5)
	Panel.Position = UDim2.new(1, -12, 0.5, 0)
	Panel.Size = UDim2.fromOffset(380, 606)
	Panel.BackgroundColor3 = ForgeStyle.PANEL
	Panel.BackgroundTransparency = 0.04
	Panel.BorderSizePixel = 0
	local uiStyle_5 = Instance.new("UIStroke")
	uiStyle_5.Color = ForgeStyle.OUTLINE
	uiStyle_5.Thickness = 1
	uiStyle_5.Parent = Panel
	Panel.Parent = DevMenu
	label_2(Panel, "Title", 12, v_159, 200, 22, ForgeStyle.LABEL, 18, ForgeStyle.TEXT).Text = "DEV MENU"
	label_2(Panel, "Hint", 12, v_159, 356, 22, ForgeStyle.NUMBERS, 12, ForgeStyle.DIM, Enum.TextXAlignment.Right).Text = RunService:IsStudio() and "F2 opens and closes  ·  Studio only" or "F2 opens and closes  ·  Dev game only"
	local value_29 = 12 + 28
	label_2(Panel, "LEVEL", 12, value_29, 100, 26, ForgeStyle.LABEL, 14, ForgeStyle.DIM).Text = "LEVEL"
	button(Panel, "LevelDown5", "-5", 112, value_29, 40, false, function() --[[ Line: 748 ]]
		--[[
		Upvalues:
			[1] = State
			[2] = show
			[3] = StudioDev
			[4] = DescribeTable
			[5] = amount
			[6] = resetPicks
		--]]
		if State == nil then
			return
		else
			local v_66 = v_48.Level + -5
			local flag_25 = math.clamp(v_66, 1, 100)

			if flag_25 == v_48.Level then
				return
			else
				v_48.Level = flag_25
				show()

				if StudioDev == nil then
					DescribeTable.Message.Text = "The dev menu\'s remote isn\'t there yet (the server makes it in Studio as it starts)."
				else
					amount = amount + 1
					local text_11 = "Level"
					local capturedVar_u_67 = nil
					task.spawn(function() --[[ Line: 345 ]]
						--[[
						Upvalues:
							[1] = v_51
							[2] = text_11
							[3] = flag_25
							[4] = capturedVar_u_67
							[5] = amount
							[6] = DescribeTable
							[7] = State
							[8] = resetPicks
							[9] = show
						--]]
						local v_68, v_69 = pcall(v_51.InvokeServer, v_51, text_11, flag_25, capturedVar_u_67)
						amount = amount - 1

						if v_68 and type(v_69) == "table" then
							v_68 = v_69.State

							if type(v_68) == "table" and amount == 0 then
								State = v_69.State

								if text_11 == "State" or (text_11 == "Name" or text_11 == "Restore") then
									resetPicks()
								end

								show()
							end

							v_68 = DescribeTable.Message
							v_68.Text = type(v_69.Message) ~= "string" and "" or v_69.Message
						else
							DescribeTable.Message.Text = "No answer from the server: " .. tostring(v_69)
						end
					end)
				end
			end
		end
	end)
	button(Panel, "LevelDown", "-1", 156, value_29, 40, false, function() --[[ Line: 751 ]]
		--[[
		Upvalues:
			[1] = State
			[2] = show
			[3] = StudioDev
			[4] = DescribeTable
			[5] = amount
			[6] = resetPicks
		--]]
		if State == nil then
			return
		else
			local v_70 = v_52.Level + -1
			local flag_26 = math.clamp(v_70, 1, 100)

			if flag_26 == v_52.Level then
				return
			else
				v_52.Level = flag_26
				show()

				if StudioDev == nil then
					DescribeTable.Message.Text = "The dev menu\'s remote isn\'t there yet (the server makes it in Studio as it starts)."
				else
					amount = amount + 1
					local text_12 = "Level"
					local capturedVar_u_71 = nil
					task.spawn(function() --[[ Line: 345 ]]
						--[[
						Upvalues:
							[1] = v_55
							[2] = text_12
							[3] = flag_26
							[4] = capturedVar_u_71
							[5] = amount
							[6] = DescribeTable
							[7] = State
							[8] = resetPicks
							[9] = show
						--]]
						local v_72, v_73 = pcall(v_55.InvokeServer, v_55, text_12, flag_26, capturedVar_u_71)
						amount = amount - 1

						if v_72 and type(v_73) == "table" then
							v_72 = v_73.State

							if type(v_72) == "table" and amount == 0 then
								State = v_73.State

								if text_12 == "State" or (text_12 == "Name" or text_12 == "Restore") then
									resetPicks()
								end

								show()
							end

							v_72 = DescribeTable.Message
							v_72.Text = type(v_73.Message) ~= "string" and "" or v_73.Message
						else
							DescribeTable.Message.Text = "No answer from the server: " .. tostring(v_73)
						end
					end)
				end
			end
		end
	end)
	DescribeTable.Level = label_2(Panel, "LevelValue", 200, value_29, 80, 26, ForgeStyle.NUMBERS, 16, ForgeStyle.TEXT, Enum.TextXAlignment.Center)
	button(Panel, "LevelUp", "+1", 284, value_29, 40, false, function() --[[ Line: 755 ]]
		--[[
		Upvalues:
			[1] = State
			[2] = show
			[3] = StudioDev
			[4] = DescribeTable
			[5] = amount
			[6] = resetPicks
		--]]
		if State == nil then
			return
		else
			local v_74 = v_56.Level + 1
			local flag_27 = math.clamp(v_74, 1, 100)

			if flag_27 == v_56.Level then
				return
			else
				v_56.Level = flag_27
				show()

				if StudioDev == nil then
					DescribeTable.Message.Text = "The dev menu\'s remote isn\'t there yet (the server makes it in Studio as it starts)."
				else
					amount = amount + 1
					local text_13 = "Level"
					local capturedVar_u_75 = nil
					task.spawn(function() --[[ Line: 345 ]]
						--[[
						Upvalues:
							[1] = v_59
							[2] = text_13
							[3] = flag_27
							[4] = capturedVar_u_75
							[5] = amount
							[6] = DescribeTable
							[7] = State
							[8] = resetPicks
							[9] = show
						--]]
						local v_76, v_77 = pcall(v_59.InvokeServer, v_59, text_13, flag_27, capturedVar_u_75)
						amount = amount - 1

						if v_76 and type(v_77) == "table" then
							v_76 = v_77.State

							if type(v_76) == "table" and amount == 0 then
								State = v_77.State

								if text_13 == "State" or (text_13 == "Name" or text_13 == "Restore") then
									resetPicks()
								end

								show()
							end

							v_76 = DescribeTable.Message
							v_76.Text = type(v_77.Message) ~= "string" and "" or v_77.Message
						else
							DescribeTable.Message.Text = "No answer from the server: " .. tostring(v_77)
						end
					end)
				end
			end
		end
	end)
	button(Panel, "LevelUp5", "+5", 328, value_29, 40, false, function() --[[ Line: 758 ]]
		--[[
		Upvalues:
			[1] = State
			[2] = show
			[3] = StudioDev
			[4] = DescribeTable
			[5] = amount
			[6] = resetPicks
		--]]
		if State == nil then
			return
		else
			local v_78 = v_67.Level + 5
			local flag_28 = math.clamp(v_78, 1, 100)

			if flag_28 == v_67.Level then
				return
			else
				v_67.Level = flag_28
				show()

				if StudioDev == nil then
					DescribeTable.Message.Text = "The dev menu\'s remote isn\'t there yet (the server makes it in Studio as it starts)."
				else
					amount = amount + 1
					local text_14 = "Level"
					local capturedVar_u_79 = nil
					task.spawn(function() --[[ Line: 345 ]]
						--[[
						Upvalues:
							[1] = v_71
							[2] = text_14
							[3] = flag_28
							[4] = capturedVar_u_79
							[5] = amount
							[6] = DescribeTable
							[7] = State
							[8] = resetPicks
							[9] = show
						--]]
						local v_80, v_81 = pcall(v_71.InvokeServer, v_71, text_14, flag_28, capturedVar_u_79)
						amount = amount - 1

						if v_80 and type(v_81) == "table" then
							v_80 = v_81.State

							if type(v_80) == "table" and amount == 0 then
								State = v_81.State

								if text_14 == "State" or (text_14 == "Name" or text_14 == "Restore") then
									resetPicks()
								end

								show()
							end

							v_80 = DescribeTable.Message
							v_80.Text = type(v_81.Message) ~= "string" and "" or v_81.Message
						else
							DescribeTable.Message.Text = "No answer from the server: " .. tostring(v_81)
						end
					end)
				end
			end
		end
	end)
	local value_30 = value_29 + 30
	DescribeTable.Upgrade = label_2(Panel, "UpgradeLine", 12, value_30, 356, 32, ForgeStyle.NUMBERS, 12, ForgeStyle.DIM)
	DescribeTable.Upgrade.TextWrapped = true
	DescribeTable.Upgrade.TextYAlignment = Enum.TextYAlignment.Top
	local value_31 = value_30 + 38
	button(Panel, "UpgradeReady", "MAKE NEXT UPGRADE AVAILABLE", 12, value_31, 356, true, function() --[[ Line: 767 ]]
		--[[
		Upvalues:
			[1] = StudioDev
			[2] = DescribeTable
			[3] = amount
			[4] = State
			[5] = resetPicks
			[6] = show
		--]]
		if StudioDev == nil then
			DescribeTable.Message.Text = "The dev menu\'s remote isn\'t there yet (the server makes it in Studio as it starts)."
		else
			amount = amount + 1
			local text_15 = "UpgradeReady"
			local capturedVar_u_82 = nil
			local capturedVar_u_83 = nil
			task.spawn(function() --[[ Line: 345 ]]
				--[[
				Upvalues:
					[1] = v_75
					[2] = text_15
					[3] = capturedVar_u_82
					[4] = capturedVar_u_83
					[5] = amount
					[6] = DescribeTable
					[7] = State
					[8] = resetPicks
					[9] = show
				--]]
				local v_84, v_85 = pcall(v_75.InvokeServer, v_75, text_15, capturedVar_u_82, capturedVar_u_83)
				amount = amount - 1

				if v_84 and type(v_85) == "table" then
					v_84 = v_85.State

					if type(v_84) == "table" and amount == 0 then
						State = v_85.State

						if text_15 == "State" or (text_15 == "Name" or text_15 == "Restore") then
							resetPicks()
						end

						show()
					end

					v_84 = DescribeTable.Message
					v_84.Text = type(v_85.Message) ~= "string" and "" or v_85.Message
				else
					DescribeTable.Message.Text = "No answer from the server: " .. tostring(v_85)
				end
			end)
		end
	end)
	local value_32 = value_31 + 32
	label_2(Panel, "FORGE RANK", 12, value_32, 100, 26, ForgeStyle.LABEL, 14, ForgeStyle.DIM).Text = "FORGE RANK"
	button(Panel, "RankDown", "-", 112, value_32, 30, false, function() --[[ Line: 774 ]]
		--[[
		Upvalues:
			[1] = State
			[2] = Forging
			[3] = show
			[4] = StudioDev
			[5] = DescribeTable
			[6] = amount
			[7] = resetPicks
		--]]
		if State == nil then
			return
		else
			local v_86 = v_79.ForgeRank + -1
			local flag_29 = math.clamp(v_86, 0, Forging.MaxRank)

			if flag_29 == v_79.ForgeRank then
				return
			else
				v_79.ForgeRank = flag_29
				v_79.ForgeUsing = flag_29
				show()

				if StudioDev == nil then
					DescribeTable.Message.Text = "The dev menu\'s remote isn\'t there yet (the server makes it in Studio as it starts)."
				else
					amount = amount + 1
					local text_16 = "Rank"
					local capturedVar_u_87 = nil
					task.spawn(function() --[[ Line: 345 ]]
						--[[
						Upvalues:
							[1] = v_82
							[2] = text_16
							[3] = flag_29
							[4] = capturedVar_u_87
							[5] = amount
							[6] = DescribeTable
							[7] = State
							[8] = resetPicks
							[9] = show
						--]]
						local v_88, v_89 = pcall(v_82.InvokeServer, v_82, text_16, flag_29, capturedVar_u_87)
						amount = amount - 1

						if v_88 and type(v_89) == "table" then
							v_88 = v_89.State

							if type(v_88) == "table" and amount == 0 then
								State = v_89.State

								if text_16 == "State" or (text_16 == "Name" or text_16 == "Restore") then
									resetPicks()
								end

								show()
							end

							v_88 = DescribeTable.Message
							v_88.Text = type(v_89.Message) ~= "string" and "" or v_89.Message
						else
							DescribeTable.Message.Text = "No answer from the server: " .. tostring(v_89)
						end
					end)
				end
			end
		end
	end)
	DescribeTable.Rank = label_2(Panel, "RankValue", 146, value_32, 188, 26, ForgeStyle.NUMBERS, 14, ForgeStyle.TEXT, Enum.TextXAlignment.Center)
	button(Panel, "RankUp", "+", 338, value_32, 30, false, function() --[[ Line: 778 ]]
		--[[
		Upvalues:
			[1] = State
			[2] = Forging
			[3] = show
			[4] = StudioDev
			[5] = DescribeTable
			[6] = amount
			[7] = resetPicks
		--]]
		if State == nil then
			return
		else
			local v_90 = v_83.ForgeRank + 1
			local flag_30 = math.clamp(v_90, 0, Forging.MaxRank)

			if flag_30 == v_83.ForgeRank then
				return
			else
				v_83.ForgeRank = flag_30
				v_83.ForgeUsing = flag_30
				show()

				if StudioDev == nil then
					DescribeTable.Message.Text = "The dev menu\'s remote isn\'t there yet (the server makes it in Studio as it starts)."
				else
					amount = amount + 1
					local text_17 = "Rank"
					local capturedVar_u_91 = nil
					task.spawn(function() --[[ Line: 345 ]]
						--[[
						Upvalues:
							[1] = v_87
							[2] = text_17
							[3] = flag_30
							[4] = capturedVar_u_91
							[5] = amount
							[6] = DescribeTable
							[7] = State
							[8] = resetPicks
							[9] = show
						--]]
						local v_92, v_93 = pcall(v_87.InvokeServer, v_87, text_17, flag_30, capturedVar_u_91)
						amount = amount - 1

						if v_92 and type(v_93) == "table" then
							v_92 = v_93.State

							if type(v_92) == "table" and amount == 0 then
								State = v_93.State

								if text_17 == "State" or (text_17 == "Name" or text_17 == "Restore") then
									resetPicks()
								end

								show()
							end

							v_92 = DescribeTable.Message
							v_92.Text = type(v_93.Message) ~= "string" and "" or v_93.Message
						else
							DescribeTable.Message.Text = "No answer from the server: " .. tostring(v_93)
						end
					end)
				end
			end
		end
	end)
	local value_33 = value_32 + 32
	label_2(Panel, "RANK IN USE", 12, value_33, 100, 26, ForgeStyle.LABEL, 14, ForgeStyle.DIM).Text = "RANK IN USE"
	button(Panel, "UsingDown", "-", 112, value_33, 30, false, function() --[[ Line: 783 ]]
		--[[
		Upvalues:
			[1] = State
			[2] = show
			[3] = StudioDev
			[4] = DescribeTable
			[5] = amount
			[6] = resetPicks
		--]]
		if State == nil then
			return
		else
			local v_94 = v_91.ForgeUsing + -1
			local flag_31 = math.clamp(v_94, 0, v_91.ForgeRank)

			if flag_31 == v_91.ForgeUsing then
				return
			else
				v_91.ForgeUsing = flag_31
				show()

				if StudioDev == nil then
					DescribeTable.Message.Text = "The dev menu\'s remote isn\'t there yet (the server makes it in Studio as it starts)."
				else
					amount = amount + 1
					local text_18 = "Using"
					local capturedVar_u_95 = nil
					task.spawn(function() --[[ Line: 345 ]]
						--[[
						Upvalues:
							[1] = v_95
							[2] = text_18
							[3] = flag_31
							[4] = capturedVar_u_95
							[5] = amount
							[6] = DescribeTable
							[7] = State
							[8] = resetPicks
							[9] = show
						--]]
						local v_96, v_97 = pcall(v_95.InvokeServer, v_95, text_18, flag_31, capturedVar_u_95)
						amount = amount - 1

						if v_96 and type(v_97) == "table" then
							v_96 = v_97.State

							if type(v_96) == "table" and amount == 0 then
								State = v_97.State

								if text_18 == "State" or (text_18 == "Name" or text_18 == "Restore") then
									resetPicks()
								end

								show()
							end

							v_96 = DescribeTable.Message
							v_96.Text = type(v_97.Message) ~= "string" and "" or v_97.Message
						else
							DescribeTable.Message.Text = "No answer from the server: " .. tostring(v_97)
						end
					end)
				end
			end
		end
	end)
	DescribeTable.Using = label_2(Panel, "UsingValue", 146, value_33, 188, 26, ForgeStyle.NUMBERS, 14, ForgeStyle.TEXT, Enum.TextXAlignment.Center)
	button(Panel, "UsingUp", "+", 338, value_33, 30, false, function() --[[ Line: 787 ]]
		--[[
		Upvalues:
			[1] = State
			[2] = show
			[3] = StudioDev
			[4] = DescribeTable
			[5] = amount
			[6] = resetPicks
		--]]
		if State == nil then
			return
		else
			local v_98 = v_99.ForgeUsing + 1
			local flag_32 = math.clamp(v_98, 0, v_99.ForgeRank)

			if flag_32 == v_99.ForgeUsing then
				return
			else
				v_99.ForgeUsing = flag_32
				show()

				if StudioDev == nil then
					DescribeTable.Message.Text = "The dev menu\'s remote isn\'t there yet (the server makes it in Studio as it starts)."
				else
					amount = amount + 1
					local text_19 = "Using"
					local capturedVar_u_99 = nil
					task.spawn(function() --[[ Line: 345 ]]
						--[[
						Upvalues:
							[1] = v_119
							[2] = text_19
							[3] = flag_32
							[4] = capturedVar_u_99
							[5] = amount
							[6] = DescribeTable
							[7] = State
							[8] = resetPicks
							[9] = show
						--]]
						local v_100, v_101 = pcall(v_119.InvokeServer, v_119, text_19, flag_32, capturedVar_u_99)
						amount = amount - 1

						if v_100 and type(v_101) == "table" then
							v_100 = v_101.State

							if type(v_100) == "table" and amount == 0 then
								State = v_101.State

								if text_19 == "State" or (text_19 == "Name" or text_19 == "Restore") then
									resetPicks()
								end

								show()
							end

							v_100 = DescribeTable.Message
							v_100.Text = type(v_101.Message) ~= "string" and "" or v_101.Message
						else
							DescribeTable.Message.Text = "No answer from the server: " .. tostring(v_101)
						end
					end)
				end
			end
		end
	end)
	local value_34 = value_33 + 32
	label_2(Panel, "FamilyName", 12, value_34, 130, 18, ForgeStyle.LABEL, 14, ForgeStyle.DIM).Text = "FAMILY NAME"
	DescribeTable.Current = label_2(Panel, "Current", 142, value_34, 226, 18, ForgeStyle.BODY, 15, ForgeStyle.TEXT, Enum.TextXAlignment.Right)
	local value_35 = value_34 + 22
	buildList(value_35)
	local value_36 = value_35 + 90
	DescribeTable.Describe = label_2(Panel, "Describe", 12, value_36, 356, 44, ForgeStyle.NUMBERS, 12, ForgeStyle.TEXT)
	DescribeTable.Describe.TextWrapped = true
	DescribeTable.Describe.TextYAlignment = Enum.TextYAlignment.Top
	local value_37 = value_36 + 50
	label_2(Panel, "FIRST NAME", 12, value_37, 100, 26, ForgeStyle.LABEL, 14, ForgeStyle.DIM).Text = "FIRST NAME"

	local function turnGiven(value_38: number) --[[ Line: 805 ]]
		--[[
		Upvalues:
			[1] = Names
			[2] = Family_2
			[3] = show
		--]]
		local value_39 = table.find(Names.GIVEN, Family_2) or 1
		local v_102 = Names.GIVEN[(value_39 - 1 + value_38) % #Names.GIVEN + 1]
		show()
	end

	button(Panel, "GivenPrev", "◀", 112, value_37, 28, false, function() --[[ Line: 810 ]]
		--[[
		Upvalues:
			[1] = Names
			[2] = Family_2
			[3] = show
		--]]
		local value_40 = table.find(Names.GIVEN, Family_2) or 1
		local v_103 = Names.GIVEN[(value_40 - 1 + -1) % #Names.GIVEN + 1]
		show()
	end)
	DescribeTable.Given = label_2(Panel, "GivenValue", 144, value_37, 92, 26, ForgeStyle.BODY, 16, ForgeStyle.TEXT, Enum.TextXAlignment.Center)
	button(Panel, "GivenNext", "▶", 240, value_37, 28, false, function() --[[ Line: 814 ]]
		--[[
		Upvalues:
			[1] = Names
			[2] = Family_2
			[3] = show
		--]]
		local value_41 = table.find(Names.GIVEN, Family_2) or 1
		local v_104 = Names.GIVEN[(value_41 - 1 + 1) % #Names.GIVEN + 1]
		show()
	end)
	button(Panel, "ApplyName", "APPLY NAME", 272, value_37, 96, true, function() --[[ Line: 817 ]]
		--[[
		Upvalues:
			[1] = Family
			[2] = Family_2
			[3] = StudioDev
			[4] = DescribeTable
			[5] = amount
			[6] = State
			[7] = resetPicks
			[8] = show
		--]]
		local Family_4 = Family
		local Family_5 = Family_2

		if StudioDev == nil then
			DescribeTable.Message.Text = "The dev menu\'s remote isn\'t there yet (the server makes it in Studio as it starts)."
		else
			amount = amount + 1
			local text_20 = "Name"
			task.spawn(function() --[[ Line: 345 ]]
				--[[
				Upvalues:
					[1] = v_122
					[2] = text_20
					[3] = Family_4
					[4] = Family_5
					[5] = amount
					[6] = DescribeTable
					[7] = State
					[8] = resetPicks
					[9] = show
				--]]
				local v_105, v_106 = pcall(v_122.InvokeServer, v_122, text_20, Family_4, Family_5)
				amount = amount - 1

				if v_105 and type(v_106) == "table" then
					v_105 = v_106.State

					if type(v_105) == "table" and amount == 0 then
						State = v_106.State

						if text_20 == "State" or (text_20 == "Name" or text_20 == "Restore") then
							resetPicks()
						end

						show()
					end

					v_105 = DescribeTable.Message
					v_105.Text = type(v_106.Message) ~= "string" and "" or v_106.Message
				else
					DescribeTable.Message.Text = "No answer from the server: " .. tostring(v_106)
				end
			end)
		end
	end)
	local value_42 = value_37 + 32
	label_2(Panel, "FreeSpins", 12, value_42, 84, 26, ForgeStyle.LABEL, 14, ForgeStyle.DIM).Text = "FREE SPINS"
	button(Panel, "FreeDown", "-", 96, value_42, 26, false, function() --[[ Line: 824 ]]
		--[[
		Upvalues:
			[1] = State
			[2] = show
			[3] = StudioDev
			[4] = DescribeTable
			[5] = amount
			[6] = resetPicks
		--]]
		if State == nil then
			return
		else
			local v_107 = v_125.FreeSpins + -1
			local flag_33 = math.clamp(v_107, 0, 9999)

			if flag_33 == v_125.FreeSpins then
				return
			else
				v_125.FreeSpins = flag_33
				show()
				local FreeSpins_2 = v_125.FreeSpins
				local RenameSpins_2 = v_125.RenameSpins

				if StudioDev == nil then
					DescribeTable.Message.Text = "The dev menu\'s remote isn\'t there yet (the server makes it in Studio as it starts)."
				else
					amount = amount + 1
					local text_21 = "Spins"
					task.spawn(function() --[[ Line: 345 ]]
						--[[
						Upvalues:
							[1] = v_129
							[2] = text_21
							[3] = FreeSpins_2
							[4] = RenameSpins_2
							[5] = amount
							[6] = DescribeTable
							[7] = State
							[8] = resetPicks
							[9] = show
						--]]
						local v_108, v_109 = pcall(v_129.InvokeServer, v_129, text_21, FreeSpins_2, RenameSpins_2)
						amount = amount - 1

						if v_108 and type(v_109) == "table" then
							v_108 = v_109.State

							if type(v_108) == "table" and amount == 0 then
								State = v_109.State

								if text_21 == "State" or (text_21 == "Name" or text_21 == "Restore") then
									resetPicks()
								end

								show()
							end

							v_108 = DescribeTable.Message
							v_108.Text = type(v_109.Message) ~= "string" and "" or v_109.Message
						else
							DescribeTable.Message.Text = "No answer from the server: " .. tostring(v_109)
						end
					end)
				end
			end
		end
	end)
	DescribeTable.Free = label_2(Panel, "FreeValue", 124, value_42, 34, 26, ForgeStyle.NUMBERS, 14, ForgeStyle.TEXT, Enum.TextXAlignment.Center)
	button(Panel, "FreeUp", "+", 160, value_42, 26, false, function() --[[ Line: 828 ]]
		--[[
		Upvalues:
			[1] = State
			[2] = show
			[3] = StudioDev
			[4] = DescribeTable
			[5] = amount
			[6] = resetPicks
		--]]
		if State == nil then
			return
		else
			local v_110 = v_133.FreeSpins + 1
			local flag_34 = math.clamp(v_110, 0, 9999)

			if flag_34 == v_133.FreeSpins then
				return
			else
				v_133.FreeSpins = flag_34
				show()
				local FreeSpins_3 = v_133.FreeSpins
				local RenameSpins_3 = v_133.RenameSpins

				if StudioDev == nil then
					DescribeTable.Message.Text = "The dev menu\'s remote isn\'t there yet (the server makes it in Studio as it starts)."
				else
					amount = amount + 1
					local text_22 = "Spins"
					task.spawn(function() --[[ Line: 345 ]]
						--[[
						Upvalues:
							[1] = v_137
							[2] = text_22
							[3] = FreeSpins_3
							[4] = RenameSpins_3
							[5] = amount
							[6] = DescribeTable
							[7] = State
							[8] = resetPicks
							[9] = show
						--]]
						local v_111, v_112 = pcall(v_137.InvokeServer, v_137, text_22, FreeSpins_3, RenameSpins_3)
						amount = amount - 1

						if v_111 and type(v_112) == "table" then
							v_111 = v_112.State

							if type(v_111) == "table" and amount == 0 then
								State = v_112.State

								if text_22 == "State" or (text_22 == "Name" or text_22 == "Restore") then
									resetPicks()
								end

								show()
							end

							v_111 = DescribeTable.Message
							v_111.Text = type(v_112.Message) ~= "string" and "" or v_112.Message
						else
							DescribeTable.Message.Text = "No answer from the server: " .. tostring(v_112)
						end
					end)
				end
			end
		end
	end)
	label_2(Panel, "BoughtSpins", 198, value_42, 70, 26, ForgeStyle.LABEL, 14, ForgeStyle.DIM).Text = "BOUGHT"
	button(Panel, "BoughtDown", "-", 268, value_42, 26, false, function() --[[ Line: 832 ]]
		--[[
		Upvalues:
			[1] = State
			[2] = show
			[3] = StudioDev
			[4] = DescribeTable
			[5] = amount
			[6] = resetPicks
		--]]
		if State == nil then
			return
		else
			local v_113 = v_140.RenameSpins + -1
			local flag_35 = math.clamp(v_113, 0, 9999)

			if flag_35 == v_140.RenameSpins then
				return
			else
				v_140.RenameSpins = flag_35
				show()
				local FreeSpins_4 = v_140.FreeSpins
				local RenameSpins_4 = v_140.RenameSpins

				if StudioDev == nil then
					DescribeTable.Message.Text = "The dev menu\'s remote isn\'t there yet (the server makes it in Studio as it starts)."
				else
					amount = amount + 1
					local text_23 = "Spins"
					task.spawn(function() --[[ Line: 345 ]]
						--[[
						Upvalues:
							[1] = v_141
							[2] = text_23
							[3] = FreeSpins_4
							[4] = RenameSpins_4
							[5] = amount
							[6] = DescribeTable
							[7] = State
							[8] = resetPicks
							[9] = show
						--]]
						local v_114, v_115 = pcall(v_141.InvokeServer, v_141, text_23, FreeSpins_4, RenameSpins_4)
						amount = amount - 1

						if v_114 and type(v_115) == "table" then
							v_114 = v_115.State

							if type(v_114) == "table" and amount == 0 then
								State = v_115.State

								if text_23 == "State" or (text_23 == "Name" or text_23 == "Restore") then
									resetPicks()
								end

								show()
							end

							v_114 = DescribeTable.Message
							v_114.Text = type(v_115.Message) ~= "string" and "" or v_115.Message
						else
							DescribeTable.Message.Text = "No answer from the server: " .. tostring(v_115)
						end
					end)
				end
			end
		end
	end)
	DescribeTable.Bought = label_2(Panel, "BoughtValue", 296, value_42, 34, 26, ForgeStyle.NUMBERS, 14, ForgeStyle.TEXT, Enum.TextXAlignment.Center)
	button(Panel, "BoughtUp", "+", 332, value_42, 26, false, function() --[[ Line: 836 ]]
		--[[
		Upvalues:
			[1] = State
			[2] = show
			[3] = StudioDev
			[4] = DescribeTable
			[5] = amount
			[6] = resetPicks
		--]]
		if State == nil then
			return
		else
			local v_116 = v_144.RenameSpins + 1
			local flag_36 = math.clamp(v_116, 0, 9999)

			if flag_36 == v_144.RenameSpins then
				return
			else
				v_144.RenameSpins = flag_36
				show()
				local FreeSpins_5 = v_144.FreeSpins
				local RenameSpins_5 = v_144.RenameSpins

				if StudioDev == nil then
					DescribeTable.Message.Text = "The dev menu\'s remote isn\'t there yet (the server makes it in Studio as it starts)."
				else
					amount = amount + 1
					local text_24 = "Spins"
					task.spawn(function() --[[ Line: 345 ]]
						--[[
						Upvalues:
							[1] = v_145
							[2] = text_24
							[3] = FreeSpins_5
							[4] = RenameSpins_5
							[5] = amount
							[6] = DescribeTable
							[7] = State
							[8] = resetPicks
							[9] = show
						--]]
						local v_117, v_118 = pcall(v_145.InvokeServer, v_145, text_24, FreeSpins_5, RenameSpins_5)
						amount = amount - 1

						if v_117 and type(v_118) == "table" then
							v_117 = v_118.State

							if type(v_117) == "table" and amount == 0 then
								State = v_118.State

								if text_24 == "State" or (text_24 == "Name" or text_24 == "Restore") then
									resetPicks()
								end

								show()
							end

							v_117 = DescribeTable.Message
							v_117.Text = type(v_118.Message) ~= "string" and "" or v_118.Message
						else
							DescribeTable.Message.Text = "No answer from the server: " .. tostring(v_118)
						end
					end)
				end
			end
		end
	end)
	local value_43 = value_42 + 32
	label_2(Panel, "Daily", 12, value_43, 50, 26, ForgeStyle.LABEL, 14, ForgeStyle.DIM).Text = "DAILY"
	button(Panel, "DailyNext", "NEXT DAY", 62, value_43, 76, false, function() --[[ Line: 843 ]]
		--[[
		Upvalues:
			[1] = StudioDev
			[2] = DescribeTable
			[3] = amount
			[4] = State
			[5] = resetPicks
			[6] = show
		--]]
		if StudioDev == nil then
			DescribeTable.Message.Text = "The dev menu\'s remote isn\'t there yet (the server makes it in Studio as it starts)."
		else
			amount = amount + 1
			local text_25 = "Daily"
			local text_26 = "Tomorrow"
			local capturedVar_u_119 = nil
			task.spawn(function() --[[ Line: 345 ]]
				--[[
				Upvalues:
					[1] = v_148
					[2] = text_25
					[3] = text_26
					[4] = capturedVar_u_119
					[5] = amount
					[6] = DescribeTable
					[7] = State
					[8] = resetPicks
					[9] = show
				--]]
				local v_120, v_121 = pcall(v_148.InvokeServer, v_148, text_25, text_26, capturedVar_u_119)
				amount = amount - 1

				if v_120 and type(v_121) == "table" then
					v_120 = v_121.State

					if type(v_120) == "table" and amount == 0 then
						State = v_121.State

						if text_25 == "State" or (text_25 == "Name" or text_25 == "Restore") then
							resetPicks()
						end

						show()
					end

					v_120 = DescribeTable.Message
					v_120.Text = type(v_121.Message) ~= "string" and "" or v_121.Message
				else
					DescribeTable.Message.Text = "No answer from the server: " .. tostring(v_121)
				end
			end)
		end
	end)
	button(Panel, "DailyMissed", "MISSED A DAY", 142, value_43, 100, false, function() --[[ Line: 846 ]]
		--[[
		Upvalues:
			[1] = StudioDev
			[2] = DescribeTable
			[3] = amount
			[4] = State
			[5] = resetPicks
			[6] = show
		--]]
		if StudioDev == nil then
			DescribeTable.Message.Text = "The dev menu\'s remote isn\'t there yet (the server makes it in Studio as it starts)."
		else
			amount = amount + 1
			local text_27 = "Daily"
			local text_28 = "Missed"
			local capturedVar_u_122 = nil
			task.spawn(function() --[[ Line: 345 ]]
				--[[
				Upvalues:
					[1] = v_149
					[2] = text_27
					[3] = text_28
					[4] = capturedVar_u_122
					[5] = amount
					[6] = DescribeTable
					[7] = State
					[8] = resetPicks
					[9] = show
				--]]
				local v_123, v_124 = pcall(v_149.InvokeServer, v_149, text_27, text_28, capturedVar_u_122)
				amount = amount - 1

				if v_123 and type(v_124) == "table" then
					v_123 = v_124.State

					if type(v_123) == "table" and amount == 0 then
						State = v_124.State

						if text_27 == "State" or (text_27 == "Name" or text_27 == "Restore") then
							resetPicks()
						end

						show()
					end

					v_123 = DescribeTable.Message
					v_123.Text = type(v_124.Message) ~= "string" and "" or v_124.Message
				else
					DescribeTable.Message.Text = "No answer from the server: " .. tostring(v_124)
				end
			end)
		end
	end)
	button(Panel, "DailyReset", "RESET", 246, value_43, 58, false, function() --[[ Line: 849 ]]
		--[[
		Upvalues:
			[1] = StudioDev
			[2] = DescribeTable
			[3] = amount
			[4] = State
			[5] = resetPicks
			[6] = show
		--]]
		if StudioDev == nil then
			DescribeTable.Message.Text = "The dev menu\'s remote isn\'t there yet (the server makes it in Studio as it starts)."
		else
			amount = amount + 1
			local text_29 = "Daily"
			local text_30 = "Reset"
			local capturedVar_u_125 = nil
			task.spawn(function() --[[ Line: 345 ]]
				--[[
				Upvalues:
					[1] = v_152
					[2] = text_29
					[3] = text_30
					[4] = capturedVar_u_125
					[5] = amount
					[6] = DescribeTable
					[7] = State
					[8] = resetPicks
					[9] = show
				--]]
				local v_126, v_127 = pcall(v_152.InvokeServer, v_152, text_29, text_30, capturedVar_u_125)
				amount = amount - 1

				if v_126 and type(v_127) == "table" then
					v_126 = v_127.State

					if type(v_126) == "table" and amount == 0 then
						State = v_127.State

						if text_29 == "State" or (text_29 == "Name" or text_29 == "Restore") then
							resetPicks()
						end

						show()
					end

					v_126 = DescribeTable.Message
					v_126.Text = type(v_127.Message) ~= "string" and "" or v_127.Message
				else
					DescribeTable.Message.Text = "No answer from the server: " .. tostring(v_127)
				end
			end)
		end
	end)
	DescribeTable.Streak = label_2(Panel, "Streak", 308, value_43, 60, 26, ForgeStyle.NUMBERS, 12, ForgeStyle.DIM, Enum.TextXAlignment.Right)
	local value_44 = value_43 + 32
	label_2(Panel, "Ryo", 12, value_44, 50, 26, ForgeStyle.LABEL, 14, ForgeStyle.DIM).Text = "RYŌ"
	button(Panel, "RyoDown", "-100", 56, value_44, 44, false, function() --[[ Line: 857 ]]
		--[[
		Upvalues:
			[1] = State
			[2] = show
			[3] = StudioDev
			[4] = DescribeTable
			[5] = amount
			[6] = resetPicks
		--]]
		if State == nil then
			return
		else
			local v_128 = v_153.Ryo + -100
			local flag_37 = math.clamp(v_128, 0, 999999)

			if flag_37 == v_153.Ryo then
				return
			else
				v_153.Ryo = flag_37
				show()

				if StudioDev == nil then
					DescribeTable.Message.Text = "The dev menu\'s remote isn\'t there yet (the server makes it in Studio as it starts)."
				else
					amount = amount + 1
					local text_31 = "Ryo"
					local capturedVar_u_129 = nil
					task.spawn(function() --[[ Line: 345 ]]
						--[[
						Upvalues:
							[1] = v_154
							[2] = text_31
							[3] = flag_37
							[4] = capturedVar_u_129
							[5] = amount
							[6] = DescribeTable
							[7] = State
							[8] = resetPicks
							[9] = show
						--]]
						local v_130, v_131 = pcall(v_154.InvokeServer, v_154, text_31, flag_37, capturedVar_u_129)
						amount = amount - 1

						if v_130 and type(v_131) == "table" then
							v_130 = v_131.State

							if type(v_130) == "table" and amount == 0 then
								State = v_131.State

								if text_31 == "State" or (text_31 == "Name" or text_31 == "Restore") then
									resetPicks()
								end

								show()
							end

							v_130 = DescribeTable.Message
							v_130.Text = type(v_131.Message) ~= "string" and "" or v_131.Message
						else
							DescribeTable.Message.Text = "No answer from the server: " .. tostring(v_131)
						end
					end)
				end
			end
		end
	end)
	DescribeTable.Ryo = label_2(Panel, "RyoValue", 102, value_44, 58, 26, ForgeStyle.NUMBERS, 14, ForgeStyle.TEXT, Enum.TextXAlignment.Center)
	button(Panel, "RyoUp", "+100", 162, value_44, 44, false, function() --[[ Line: 861 ]]
		--[[
		Upvalues:
			[1] = State
			[2] = show
			[3] = StudioDev
			[4] = DescribeTable
			[5] = amount
			[6] = resetPicks
		--]]
		if State == nil then
			return
		else
			local v_132 = v_160.Ryo + 100
			local flag_38 = math.clamp(v_132, 0, 999999)

			if flag_38 == v_160.Ryo then
				return
			else
				v_160.Ryo = flag_38
				show()

				if StudioDev == nil then
					DescribeTable.Message.Text = "The dev menu\'s remote isn\'t there yet (the server makes it in Studio as it starts)."
				else
					amount = amount + 1
					local text_32 = "Ryo"
					local capturedVar_u_133 = nil
					task.spawn(function() --[[ Line: 345 ]]
						--[[
						Upvalues:
							[1] = v_161
							[2] = text_32
							[3] = flag_38
							[4] = capturedVar_u_133
							[5] = amount
							[6] = DescribeTable
							[7] = State
							[8] = resetPicks
							[9] = show
						--]]
						local v_134, v_135 = pcall(v_161.InvokeServer, v_161, text_32, flag_38, capturedVar_u_133)
						amount = amount - 1

						if v_134 and type(v_135) == "table" then
							v_134 = v_135.State

							if type(v_134) == "table" and amount == 0 then
								State = v_135.State

								if text_32 == "State" or (text_32 == "Name" or text_32 == "Restore") then
									resetPicks()
								end

								show()
							end

							v_134 = DescribeTable.Message
							v_134.Text = type(v_135.Message) ~= "string" and "" or v_135.Message
						else
							DescribeTable.Message.Text = "No answer from the server: " .. tostring(v_135)
						end
					end)
				end
			end
		end
	end)
	button(Panel, "RyoUpMore", "+1000", 210, value_44, 52, false, function() --[[ Line: 864 ]]
		--[[
		Upvalues:
			[1] = State
			[2] = show
			[3] = StudioDev
			[4] = DescribeTable
			[5] = amount
			[6] = resetPicks
		--]]
		if State == nil then
			return
		else
			local v_136 = v_162.Ryo + 1000
			local flag_39 = math.clamp(v_136, 0, 999999)

			if flag_39 == v_162.Ryo then
				return
			else
				v_162.Ryo = flag_39
				show()

				if StudioDev == nil then
					DescribeTable.Message.Text = "The dev menu\'s remote isn\'t there yet (the server makes it in Studio as it starts)."
				else
					amount = amount + 1
					local text_33 = "Ryo"
					local capturedVar_u_137 = nil
					task.spawn(function() --[[ Line: 345 ]]
						--[[
						Upvalues:
							[1] = v_163
							[2] = text_33
							[3] = flag_39
							[4] = capturedVar_u_137
							[5] = amount
							[6] = DescribeTable
							[7] = State
							[8] = resetPicks
							[9] = show
						--]]
						local v_138, v_139 = pcall(v_163.InvokeServer, v_163, text_33, flag_39, capturedVar_u_137)
						amount = amount - 1

						if v_138 and type(v_139) == "table" then
							v_138 = v_139.State

							if type(v_138) == "table" and amount == 0 then
								State = v_139.State

								if text_33 == "State" or (text_33 == "Name" or text_33 == "Restore") then
									resetPicks()
								end

								show()
							end

							v_138 = DescribeTable.Message
							v_138.Text = type(v_139.Message) ~= "string" and "" or v_139.Message
						else
							DescribeTable.Message.Text = "No answer from the server: " .. tostring(v_139)
						end
					end)
				end
			end
		end
	end)
	local value_45 = value_44 + 32
	label_2(Panel, "Quests", 12, value_45, 60, 26, ForgeStyle.LABEL, 14, ForgeStyle.DIM).Text = "QUESTS"
	button(Panel, "QuestDay", "NEW DAILIES", 76, value_45, 120, false, function() --[[ Line: 872 ]]
		--[[
		Upvalues:
			[1] = StudioDev
			[2] = DescribeTable
			[3] = amount
			[4] = State
			[5] = resetPicks
			[6] = show
		--]]
		if StudioDev == nil then
			DescribeTable.Message.Text = "The dev menu\'s remote isn\'t there yet (the server makes it in Studio as it starts)."
		else
			amount = amount + 1
			local text_34 = "QuestDay"
			local capturedVar_u_140 = nil
			local capturedVar_u_141 = nil
			task.spawn(function() --[[ Line: 345 ]]
				--[[
				Upvalues:
					[1] = v_164
					[2] = text_34
					[3] = capturedVar_u_140
					[4] = capturedVar_u_141
					[5] = amount
					[6] = DescribeTable
					[7] = State
					[8] = resetPicks
					[9] = show
				--]]
				local v_142, v_143 = pcall(v_164.InvokeServer, v_164, text_34, capturedVar_u_140, capturedVar_u_141)
				amount = amount - 1

				if v_142 and type(v_143) == "table" then
					v_142 = v_143.State

					if type(v_142) == "table" and amount == 0 then
						State = v_143.State

						if text_34 == "State" or (text_34 == "Name" or text_34 == "Restore") then
							resetPicks()
						end

						show()
					end

					v_142 = DescribeTable.Message
					v_142.Text = type(v_143.Message) ~= "string" and "" or v_143.Message
				else
					DescribeTable.Message.Text = "No answer from the server: " .. tostring(v_143)
				end
			end)
		end
	end)
	flag_3 = button(Panel, "QuestEvent", "EVENT ON / OFF", 202, value_45, 166, false, function() --[[ Line: 875 ]]
		--[[
		Upvalues:
			[1] = StudioDev
			[2] = DescribeTable
			[3] = amount
			[4] = State
			[5] = resetPicks
			[6] = show
		--]]
		if StudioDev == nil then
			DescribeTable.Message.Text = "The dev menu\'s remote isn\'t there yet (the server makes it in Studio as it starts)."
		else
			amount = amount + 1
			local text_35 = "QuestEvent"
			local capturedVar_u_144 = nil
			local capturedVar_u_145 = nil
			task.spawn(function() --[[ Line: 345 ]]
				--[[
				Upvalues:
					[1] = v_165
					[2] = text_35
					[3] = capturedVar_u_144
					[4] = capturedVar_u_145
					[5] = amount
					[6] = DescribeTable
					[7] = State
					[8] = resetPicks
					[9] = show
				--]]
				local v_146, v_147 = pcall(v_165.InvokeServer, v_165, text_35, capturedVar_u_144, capturedVar_u_145)
				amount = amount - 1

				if v_146 and type(v_147) == "table" then
					v_146 = v_147.State

					if type(v_146) == "table" and amount == 0 then
						State = v_147.State

						if text_35 == "State" or (text_35 == "Name" or text_35 == "Restore") then
							resetPicks()
						end

						show()
					end

					v_146 = DescribeTable.Message
					v_146.Text = type(v_147.Message) ~= "string" and "" or v_147.Message
				else
					DescribeTable.Message.Text = "No answer from the server: " .. tostring(v_147)
				end
			end)
		end
	end)
	flag_3.Visible = localPlayer:GetAttribute("DevMenu") ~= "Tester"
	local value_46 = value_45 + 32
	button(Panel, "Restore", "PUT MY SAVE BACK", 12, value_46, 230, true, function() --[[ Line: 882 ]]
		--[[
		Upvalues:
			[1] = StudioDev
			[2] = DescribeTable
			[3] = amount
			[4] = State
			[5] = resetPicks
			[6] = show
		--]]
		if StudioDev == nil then
			DescribeTable.Message.Text = "The dev menu\'s remote isn\'t there yet (the server makes it in Studio as it starts)."
		else
			amount = amount + 1
			local text_36 = "Restore"
			local capturedVar_u_148 = nil
			local capturedVar_u_149 = nil
			task.spawn(function() --[[ Line: 345 ]]
				--[[
				Upvalues:
					[1] = v_166
					[2] = text_36
					[3] = capturedVar_u_148
					[4] = capturedVar_u_149
					[5] = amount
					[6] = DescribeTable
					[7] = State
					[8] = resetPicks
					[9] = show
				--]]
				local v_150, v_151 = pcall(v_166.InvokeServer, v_166, text_36, capturedVar_u_148, capturedVar_u_149)
				amount = amount - 1

				if v_150 and type(v_151) == "table" then
					v_150 = v_151.State

					if type(v_150) == "table" and amount == 0 then
						State = v_151.State

						if text_36 == "State" or (text_36 == "Name" or text_36 == "Restore") then
							resetPicks()
						end

						show()
					end

					v_150 = DescribeTable.Message
					v_150.Text = type(v_151.Message) ~= "string" and "" or v_151.Message
				else
					DescribeTable.Message.Text = "No answer from the server: " .. tostring(v_151)
				end
			end)
		end
	end).Size = UDim2.fromOffset(230, 28)
	local capturedVar_u_152 = button(Panel, "Close", "CLOSE", 248, value_46, 120, false, function() --[[ Line: 886 ]]
		--[[
		Upvalues:
			[1] = param
			[2] = UIState
			[3] = Panel
			[4] = WeatherPanel
			[5] = UnlocksPanel
			[6] = flag_2
			[7] = flag_4
		--]]
		param = false
		UIState.DevMenu = false
		Panel.Visible = false
		WeatherPanel.Visible = false

		if UnlocksPanel ~= nil then
			local UnlocksPanel_4 = (flag_2 and 180 or 0) + 400
			UnlocksPanel.Position = UDim2.new(1, -UnlocksPanel_4, 0.5, 0)
			UnlocksPanel_4 = UnlocksPanel
			local param_25 = param

			if param_25 then
				param_25 = flag_4
			end

			UnlocksPanel_4.Visible = param_25
		end
	end)
	capturedVar_u_152.Size = UDim2.fromOffset(120, 28)
	pcall(function() --[[ Line: 890 ]]
		--[[
		Upvalues:
			[1] = capturedVar_u_152
		--]]
		capturedVar_u_152.Modal = true
	end)
	DescribeTable.Message = label_2(Panel, "Message", 12, value_46 + 34, 356, 34, ForgeStyle.NUMBERS, 12, ForgeStyle.TEXT)
	DescribeTable.Message.TextWrapped = true
	DescribeTable.Message.TextYAlignment = Enum.TextYAlignment.Top
	DescribeTable.Message.Text = RunService:IsStudio() and "Changes are saved to your Studio save. PUT MY SAVE BACK undoes them all." or "Changes are saved to the dev game\'s save only. PUT MY SAVE BACK undoes them all."
	buildWeather()
	buildUnlocks()
	DevMenu.Parent = localPlayer:WaitForChild("PlayerGui")
end

local flag_40 = false

local function begin() --[[ Line: 911 ]]
	--[[
	Upvalues:
		[1] = flag_40
		[2] = build
		[3] = CursorShape
		[4] = UserInputService
		[5] = keyCode
		[6] = setOpen
		[7] = param
		[8] = RunService
		[9] = UIState
		[10] = Cursor
		[11] = ReplicatedStorage
		[12] = StudioDev
		[13] = DescribeTable
		[14] = amount
		[15] = State
		[16] = resetPicks
		[17] = show
	--]]
	if not flag_40 then
		flag_40 = true
		build()
		CursorShape.start()
		UserInputService.InputBegan:Connect(function(input_4: userdata) --[[ Line: 918 ]]
			--[[
			Upvalues:
				[1] = keyCode
				[2] = UserInputService
				[3] = setOpen
				[4] = param
			--]]
			if input_4.KeyCode == keyCode and not UserInputService:GetFocusedTextBox() then
				setOpen(not param)
			end
		end)
		RunService:BindToRenderStep("DevMenuMouse", Enum.RenderPriority.Camera.Value + 2, function(param_26: number) --[[ Line: 926 ]]
			--[[
			Upvalues:
				[1] = param
				[2] = UserInputService
				[3] = UIState
				[4] = Cursor
			--]]
			if param then
				UserInputService.MouseBehavior = Enum.MouseBehavior.Default
				UIState.ShowCursor = true
				Cursor.update(param_26)
			end
		end)
		task.spawn(function() --[[ Line: 933 ]]
			--[[
			Upvalues:
				[1] = ReplicatedStorage
				[2] = StudioDev
				[3] = param
				[4] = DescribeTable
				[5] = amount
				[6] = State
				[7] = resetPicks
				[8] = show
			--]]
			local StudioDev_2 = ReplicatedStorage:WaitForChild("StudioDev", 120)

			if StudioDev_2 and StudioDev_2:IsA("RemoteFunction") then
				StudioDev = StudioDev_2

				if param then
					if StudioDev == nil then
						DescribeTable.Message.Text = "The dev menu\'s remote isn\'t there yet (the server makes it in Studio as it starts)."
						return
					end

					amount = amount + 1
					local text_37 = "State"
					local capturedVar_u_153 = nil
					local capturedVar_u_154 = nil
					task.spawn(function() --[[ Line: 345 ]]
						--[[
						Upvalues:
							[1] = v_167
							[2] = text_37
							[3] = capturedVar_u_153
							[4] = capturedVar_u_154
							[5] = amount
							[6] = DescribeTable
							[7] = State
							[8] = resetPicks
							[9] = show
						--]]
						local v_155, v_156 = pcall(v_167.InvokeServer, v_167, text_37, capturedVar_u_153, capturedVar_u_154)
						amount = amount - 1

						if v_155 and type(v_156) == "table" then
							v_155 = v_156.State

							if type(v_155) == "table" and amount == 0 then
								State = v_156.State

								if text_37 == "State" or (text_37 == "Name" or text_37 == "Restore") then
									resetPicks()
								end

								show()
							end

							v_155 = DescribeTable.Message
							v_155.Text = type(v_156.Message) ~= "string" and "" or v_156.Message
						else
							DescribeTable.Message.Text = "No answer from the server: " .. tostring(v_156)
						end
					end)
				end
			end
		end)
	end
end

local function start() --[[ Line: 944 ]]
	--[[
	Upvalues:
		[1] = ReplicatedStorage
		[2] = SwordConfig
		[3] = value
		[4] = RunService
		[5] = begin
		[6] = localPlayer
	--]]
	local function walkChanged() --[[ Line: 950 ]]
		--[[
		Upvalues:
			[1] = ReplicatedStorage
			[2] = SwordConfig
			[3] = value
		--]]
		local StudioWalkSpeed = ReplicatedStorage:GetAttribute("StudioWalkSpeed")

		if type(StudioWalkSpeed) == "number" then
			SwordConfig.Body.WalkSpeed = StudioWalkSpeed
			SwordConfig.Dummy.WalkSpeed = StudioWalkSpeed * value
		end
	end

	ReplicatedStorage:GetAttributeChangedSignal("StudioWalkSpeed"):Connect(walkChanged)
	local StudioWalkSpeed_2 = ReplicatedStorage:GetAttribute("StudioWalkSpeed")

	if type(StudioWalkSpeed_2) == "number" then
		SwordConfig.Body.WalkSpeed = StudioWalkSpeed_2
		SwordConfig.Dummy.WalkSpeed = StudioWalkSpeed_2 * value
	end

	if RunService:IsStudio() then
		begin()
	else
		local function check() --[[ Line: 967 ]]
			--[[
			Upvalues:
				[1] = localPlayer
				[2] = begin
			--]]
			if localPlayer:GetAttribute("DevMenu") ~= nil then
				begin()
			end
		end

		localPlayer:GetAttributeChangedSignal("DevMenu"):Connect(check)

		if localPlayer:GetAttribute("DevMenu") ~= nil then
			begin()
		end
	end
end
v_1.start = start

return v_1
