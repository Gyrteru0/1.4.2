-- [[ game.StarterPlayer.StarterPlayerScripts.Client.QuestTracker ]]
-- Decompiled with x2125.xyz
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local ArenaLayout = require(Shared.ArenaLayout)
local Bosses = require(Shared.Bosses)
local Quests = require(Shared.Quests)
local Lang = require(Shared.Lang)
local BehindWarning = require(script.Parent.BehindWarning)
local Language = require(script.Parent.Language)
local ScreenScale = require(script.Parent.ScreenScale)
local Shop = require(script.Parent.Shop)
local UIState = require(script.Parent.UIState)
local t = Language.t
local font = Font.new("rbxasset://fonts/families/JosefinSans.json", Enum.FontWeight.SemiBold)
local color = Color3.fromRGB(150, 70, 235)
local color_2 = Color3.fromRGB(20, 18, 16)
local color_3 = Color3.fromRGB(240, 236, 226)
local localPlayer = Players.LocalPlayer
local v_1 = {}
local state_table = nil
local v_u_2 = nil
local Marker = nil
local Chevron = nil
local Distance = nil
local entryTable = {}

local function put(param: userdata, flag: string, flag_2) --[[ Line: 86 ]]
	--[[
	Upvalues:
		[1] = entryTable
	--]]
	local entryState = entryTable[param]

	if entryState == nil then
		local v_3 = {}
		entryTable[param] = v_3
	end

	if entryState[flag] ~= flag_2 then
		entryState[flag] = flag_2
		param[flag] = flag_2
	end
end

local function build() --[[ Line: 99 ]]
	--[[
	Upvalues:
		[1] = Marker
		[2] = BehindWarning
		[3] = color
		[4] = Chevron
		[5] = color_2
		[6] = Distance
		[7] = font
		[8] = color_3
		[9] = ScreenScale
		[10] = localPlayer
	--]]
	local QuestMarker = Instance.new("ScreenGui")
	QuestMarker.Name = "QuestMarker"
	QuestMarker.ResetOnSpawn = false
	QuestMarker.IgnoreGuiInset = true
	QuestMarker.DisplayOrder = 1
	Marker = Instance.new("Frame")
	Marker.Name = "Marker"
	Marker.BackgroundTransparency = 1
	Marker.AnchorPoint = Vector2.new(0.5, 0.5)
	Marker.Size = UDim2.fromOffset(38, 38)
	Marker.Visible = false
	Marker.Parent = QuestMarker
	local uiStyle = BehindWarning.arrowContent(color)
	local v_4

	if uiStyle then
		v_4 = Instance.new("ImageLabel")
		v_4.Name = "Chevron"
		v_4.AnchorPoint = Vector2.new(0.5, 0.5)
		v_4.Position = UDim2.fromScale(0.5, 0.5)
		v_4.Size = UDim2.fromScale(1, 1)
		v_4.BackgroundTransparency = 1
		v_4.ImageContent = uiStyle
	else
		v_4 = Instance.new("Frame")
		v_4.Name = "Diamond"
		v_4.AnchorPoint = Vector2.new(0.5, 0.5)
		v_4.Position = UDim2.fromScale(0.5, 0.5)
		v_4.Size = UDim2.fromScale(0.42, 0.42)
		v_4.Rotation = 45
		v_4.BackgroundColor3 = color
		v_4.BorderSizePixel = 0
		uiStyle = Instance.new("UIStroke")
		uiStyle.Color = color_2
		uiStyle.Thickness = 2
		uiStyle.Transparency = 0.25
		uiStyle.Parent = v_4
	end

	v_4.Parent = Marker
	Chevron = v_4
	Distance = Instance.new("TextLabel")
	Distance.Name = "Distance"
	Distance.BackgroundTransparency = 1
	Distance.AnchorPoint = Vector2.new(0.5, 0)
	Distance.Position = UDim2.new(0.5, 0, 1, -4)
	Distance.Size = UDim2.fromOffset(90, 18)
	Distance.FontFace = font
	Distance.TextSize = 16
	Distance.TextColor3 = color_3
	Distance.TextStrokeColor3 = color_2
	Distance.TextStrokeTransparency = 0.3
	Distance.Parent = Marker
	ScreenScale.apply(Marker)
	QuestMarker.Parent = localPlayer:WaitForChild("PlayerGui")
end

local function wanted() --[[ Line: 159 ]]
	--[[
	Upvalues:
		[1] = ReplicatedStorage
		[2] = Bosses
		[3] = Quests
		[4] = localPlayer
		[5] = HttpService
	--]]
	local v_5 = ReplicatedStorage:GetAttribute("BossEvent")
	local v_6 = Bosses.forEvent

	if type(v_5) ~= "string" then
		v_5 = nil
	end

	local Event = v_6(v_5)

	if Event then
		v_6 = Quests.seasonal(Event.Event)
	else
		v_6 = Event
	end

	if Event == nil or v_6 == nil then
		return nil
	else
		for index, Event_2 in v_6.Quests do
			if Event_2.Event ~= Event.Quest then
				continue
			end

			v_5 = Event_2
		end

		if nil == nil then
			return nil
		else
			local v_7 = localPlayer:GetAttribute("Quests")
			local JSONDecode = type(v_7) ~= "string" and "{}" or v_7
			local v_8
			v_7, v_8 = pcall(HttpService.JSONDecode, HttpService, JSONDecode)

			if v_7 and type(v_8) == "table" then
				v_7 = v_8.Event
			else
				v_7 = nil
			end

			if type(v_7) == "table" and v_7.Key == v_6.Key then
				v_8 = v_7.Done

				if type(v_8) == "table" and v_7.Done[v_5.Key] then
					return nil
				end
			end

			v_8 = localPlayer:GetAttribute("Level")

			if v_5.Level and (type(v_8) ~= "number" or v_8 < v_5.Level) then
				return nil
			else
				return Event, v_6, v_5
			end
		end
	end
end

local function markerShown() --[[ Line: 189 ]]
	--[[
	Upvalues:
		[1] = UIState
		[2] = Shop
		[3] = localPlayer
	--]]
	if UIState.QuestTrackerHidden then
		return false
	end

	if not UIState.Playing or (UIState.MenuOpen or (UIState.Forging or (UIState.InDojo or UIState.Reading))) then
		return false
	end

	if UIState.Spectating or (UIState.ImpactFrame or (UIState.DevMenu or (UIState.EditingButtons or Shop.isOpen()))) then
		return false
	end

	if localPlayer:GetAttribute("Duel") ~= nil then
		return false
	end

	local v_9 = localPlayer.Character

	if v_9 then
		v_9 = v_9:FindFirstChildOfClass("Humanoid")
	end

	local flag_3

	if v_9 == nil then
		flag_3 = false
	else
		flag_3 = v_9.Health > 0
	end

	return flag_3
end

local function clock(param_2: number) --[[ Line: 207 ]]
	local v_10 = math.ceil(param_2)
	local value = math.max(v_10, 0)
	return string.format("%d:%02d", value // 60, value % 60)
end

local function hideMarker() --[[ Line: 212 ]]
	--[[
	Upvalues:
		[1] = Marker
		[2] = entryTable
	--]]
	local Visible = entryTable[Marker]

	if Visible == nil then
		local v_11 = {}
		entryTable[v_2] = v_11
	end

	if Visible.Visible ~= false then
		Visible.Visible = false
		v_2.Visible = false
	end
end

local function paint(backgroundColor: userdata) --[[ Line: 217 ]]
	--[[
	Upvalues:
		[1] = v_u_2
		[2] = Chevron
		[3] = BehindWarning
	--]]
	if v_u_2 ~= backgroundColor then
		v_u_2 = backgroundColor

		if Chevron:IsA("ImageLabel") then
			local flag_4 = BehindWarning.arrowContent(backgroundColor)

			if flag_4 then
				Chevron.ImageContent = flag_4
				return
			end
		else
			Chevron.BackgroundColor3 = backgroundColor
		end
	end
end

local function drawMarker(param_3: vector, value_2: number) --[[ Line: 234 ]]
	--[[
	Upvalues:
		[1] = ScreenScale
		[2] = Chevron
		[3] = entryTable
		[4] = Distance
		[5] = Marker
		[6] = t
	--]]
	local camera = workspace.CurrentCamera
	local ViewportSize = camera.ViewportSize
	local X, gui_2 = camera:WorldToViewportPoint(param_3)
	local vector2 = Vector2.new(X.X, X.Y)
	local value_3 = ViewportSize / 2
	local gui = X.Z < 0
	X = ScreenScale.get()
	local value_4 = 50 * X
	local flag_5 = gui_2 and not gui

	if flag_5 then
		if value_4 <= vector2.X and (vector2.X <= ViewportSize.X - value_4 and value_4 <= vector2.Y) then
			flag_5 = vector2.Y <= ViewportSize.Y - value_4
		else
			flag_5 = false
		end
	end

	if flag_5 then
		gui_2 = entryTable[Chevron]

		if gui_2 == nil then
			local v_12 = {}
			entryTable[flag_5] = v_12
		end

		if gui_2.Rotation ~= 180 then
			gui_2.Rotation = 180
			flag_5.Rotation = 180
		end

		local value_5 = os.clock() * 3
		local Y = vector2 - Vector2.new(0, ((math.sin(value_5) + 1) * 4 + 19) * X)
		local Visible_2 = entryTable[Distance]

		if Visible_2 == nil then
			local v_13 = {}
			entryTable[v_20] = v_13
		end

		if Visible_2.Visible ~= true then
			Visible_2.Visible = true
			v_20.Visible = true
		end
	else
		local X_2 = vector2 - value_3

		if gui then
			X_2 = -X_2
		end

		if X_2.Magnitude < 1 then
			local vector2_2 = Vector2.new(0, 1)
		end

		local X_3 = value_3 - Vector2.new(value_4, value_4)
		gui_2 = math.abs(X_2.X)
		local value_6 = X_3.X / math.max(gui_2, 0.001)
		gui_2 = math.abs(X_2.Y)
		local gui_3 = X_3.Y / math.max(gui_2, 0.001)
		local Y = value_3 + X_2 * math.min(value_6, gui_3)
		local Y_2 = X_2.Y
		local X_4 = X_2.X
		X_2 = math.atan2(Y_2, X_4)
		local flag_6 = math.deg(X_2) + 90
		local Rotation = entryTable[Chevron]

		if Rotation == nil then
			local v_14 = {}
			entryTable[gui_3] = v_14
		end

		if Rotation.Rotation ~= flag_6 then
			Rotation.Rotation = flag_6
			gui_3.Rotation = flag_6
		end

		local Visible_3 = entryTable[Distance]

		if Visible_3 == nil then
			local v_15 = {}
			entryTable[gui_3] = v_15
		end

		if Visible_3.Visible ~= false then
			Visible_3.Visible = false
			gui_3.Visible = false
		end
	end

	value_4 = Y.X / math.max(ViewportSize.X, 1)
	local Y_3 = Y.Y
	local Y = ViewportSize.Y
	local flag_7 = UDim2.fromScale(value_4, Y_3 / math.max(Y, 1))
	Y = entryTable[Marker]

	if Y == nil then
		local v_16 = {}
		entryTable[gui] = v_16
	end

	if Y.Position ~= flag_7 then
		Y.Position = flag_7
		gui.Position = flag_7
	end

	local Visible_4 = entryTable[Marker]

	if Visible_4 == nil then
		local v_17 = {}
		entryTable[gui] = v_17
	end

	if Visible_4.Visible ~= true then
		Visible_4.Visible = true
		gui.Visible = true
	end

	local v_18 = {
		["build"] = nil
	}
	local flag_8 = value_2 + 0.5
	v_18.distance = math.floor(flag_8)
	flag_8 = t("{distance} m", v_18)
	local text = entryTable[Distance]

	if text == nil then
		local v_19 = {}
		entryTable[gui] = v_19
	end

	if text.Text ~= flag_8 then
		text.Text = flag_8
		gui.Text = flag_8
	end
end

local function update() --[[ Line: 267 ]]
	--[[
	Upvalues:
		[1] = state_table
		[2] = wanted
		[3] = localPlayer
		[4] = Marker
		[5] = entryTable
		[6] = ReplicatedStorage
		[7] = ArenaLayout
		[8] = t
		[9] = color
		[10] = Lang
		[11] = Quests
		[12] = Language
		[13] = v_u_2
		[14] = Chevron
		[15] = BehindWarning
		[16] = markerShown
		[17] = drawMarker
	--]]
	state_table = nil
	local position, Colour_2, Goal = wanted()
	local v_22 = localPlayer.Character

	if v_22 then
		v_22 = v_22:FindFirstChild("HumanoidRootPart")
	end

	if position == nil or (Colour_2 == nil or (Goal == nil or (v_22 == nil or not v_22:IsA("BasePart")))) then
		local Boss = entryTable[Marker]

		if Boss == nil then
			local v_23 = {}
			entryTable[position] = v_23
		end

		if Boss.Visible ~= false then
			Boss.Visible = false
			position.Visible = false
		end

		return
	end

	position = v_22.Position
	local flag_9 = ReplicatedStorage:GetAttribute("BossAlive") == true
	local Boss = ArenaLayout.Boss

	if Boss.OuterWall then
		local Half = Boss.Way.Half
	else
		local Half = Boss.Radius + 10
	end

	local v_24

	if Boss.WayOut then
		v_24 = Boss.GateZ
	else
		v_24 = ArenaLayout.Torii.Position.Z
	end

	local flag_10 = not Boss.WayOut and (-1 / 0) or Boss.MouthZ - 4
	local v_25, _, value_7, v_26, _, v_27, v_28, v_29, value_8, flag_12, v_30, gui_4

	if position.Z < v_24 - 2 and flag_10 < position.Z then
		local flag_11 = position.X - Boss.Centre.X

		if math.abs(flag_11) < Half then
			local Half = ArenaLayout.ringOf(position) == "Boss"

			if true then
				v_24 = ArenaLayout.Boss.Centre + Vector3.new(0, 4, 0)
			else
				v_25 = workspace:FindFirstChild("Arena")

				if v_25 then
					v_25 = v_25:FindFirstChild("BossArena")
				end

				if v_25 then
					v_25 = v_25:FindFirstChild("Marker")
				end

				if v_25 and v_25:IsA("BasePart") then
					v_24 = v_25.Position
				else
					value_7 = ArenaLayout.Torii.Height + 6
					v_24 = ArenaLayout.Torii.Position + Vector3.new(0, value_7, 0)
				end
			end

			local BossBackAt = ReplicatedStorage:GetAttribute("BossBackAt")
			local v_34 = ((v_24 - position) * Vector3.new(1, 0, 1)).Magnitude + 0.5
			local v_35 = math.floor(v_34)

			if flag_9 or type(BossBackAt) ~= "number" then
				if Half then
					v_26 = t("In the arena")
				elseif v_21 or Boss.WayOut then
					v_26 = t("Through the mist  ·  {distance} m", {
						["MenuOpen"] = nil,
						["distance"] = v_35
					})
				else
					v_26 = t("Through the torii gate  ·  {distance} m", {
						["MenuOpen"] = nil,
						["distance"] = v_35
					})
				end
			else
				v_27 = {
					["seasonal"] = nil
				}
				v_28 = BossBackAt - workspace:GetServerTimeNow()
				v_29 = math.ceil(v_28)
				value_8 = math.max(v_29, 0)
				v_27.time = string.format("%d:%02d", value_8 // 60, value_8 % 60)
				v_26 = t("Back in {time}", v_27)
			end

			local Colour = Colour_2.Colour or color
			state_table = {
				["Spectating"] = nil,
				["ImpactFrame"] = nil,
				["DevMenu"] = nil,
				["Reading"] = nil,
				["Header"] = t("{event} EVENT", {
					["Duel"] = nil,
					["event"] = Lang.upper(t(Colour_2.Name))
				}),
				["Quest"] = Quests.describe(Goal.Text, Goal.Goal, Language.current()),
				["Where"] = v_26,
				["Colour"] = Colour
			}

			if v_u_2 ~= Colour then
				v_u_2 = Colour

				if Chevron:IsA("ImageLabel") then
					flag_12 = BehindWarning.arrowContent(Colour)

					if flag_12 then
						Chevron.ImageContent = flag_12
					end
				else
					Chevron.BackgroundColor3 = Colour
				end
			end

			if Half or not markerShown() then
				gui_4 = entryTable[Marker]

				if gui_4 == nil then
					local v_36 = {}
					entryTable[v_30] = v_36
				end

				if gui_4.Visible ~= false then
					gui_4.Visible = false
					v_30.Visible = false
					return
				end
			else
				drawMarker(v_24, v_31)
			end

			return
		end
	end

	flag_10 = ArenaLayout.ringOf(position) == "Boss"
	local Half = ArenaLayout.ringOf(position) == "Boss"

	if flag_10 then
		v_24 = ArenaLayout.Boss.Centre + Vector3.new(0, 4, 0)
	else
		v_25 = workspace:FindFirstChild("Arena")

		if v_25 then
			v_25 = v_25:FindFirstChild("BossArena")
		end

		if v_25 then
			v_25 = v_25:FindFirstChild("Marker")
		end

		if v_25 and v_25:IsA("BasePart") then
			v_24 = v_25.Position
		else
			value_7 = ArenaLayout.Torii.Height + 6
			v_24 = ArenaLayout.Torii.Position + Vector3.new(0, value_7, 0)
		end
	end

	local BossBackAt = ReplicatedStorage:GetAttribute("BossBackAt")
	local v_34 = ((v_24 - position) * Vector3.new(1, 0, 1)).Magnitude + 0.5
	local v_35 = math.floor(v_34)

	if flag_9 or type(BossBackAt) ~= "number" then
		if Half then
			v_26 = t("In the arena")
		elseif v_21 or Boss.WayOut then
			v_26 = t("Through the mist  ·  {distance} m", {
				["MenuOpen"] = nil,
				["distance"] = v_35
			})
		else
			v_26 = t("Through the torii gate  ·  {distance} m", {
				["MenuOpen"] = nil,
				["distance"] = v_35
			})
		end
	else
		v_27 = {
			["seasonal"] = nil
		}
		v_28 = BossBackAt - workspace:GetServerTimeNow()
		v_29 = math.ceil(v_28)
		value_8 = math.max(v_29, 0)
		v_27.time = string.format("%d:%02d", value_8 // 60, value_8 % 60)
		v_26 = t("Back in {time}", v_27)
	end

	local Colour = Colour_2.Colour or color
	state_table = {
		["Spectating"] = nil,
		["ImpactFrame"] = nil,
		["DevMenu"] = nil,
		["Reading"] = nil,
		["Header"] = t("{event} EVENT", {
			["Duel"] = nil,
			["event"] = Lang.upper(t(Colour_2.Name))
		}),
		["Quest"] = Quests.describe(Goal.Text, Goal.Goal, Language.current()),
		["Where"] = v_26,
		["Colour"] = Colour
	}

	if v_u_2 ~= Colour then
		v_u_2 = Colour

		if Chevron:IsA("ImageLabel") then
			flag_12 = BehindWarning.arrowContent(Colour)

			if flag_12 then
				Chevron.ImageContent = flag_12
			end
		else
			Chevron.BackgroundColor3 = Colour
		end
	end

	if Half or not markerShown() then
		gui_4 = entryTable[Marker]

		if gui_4 == nil then
			local v_36 = {}
			entryTable[v_30] = v_36
		end

		if gui_4.Visible ~= false then
			gui_4.Visible = false
			v_30.Visible = false
			return
		end
	else
		drawMarker(v_24, v_31)
	end
end

local function entry() --[[ Line: 321 ]]
	--[[
	Upvalues:
		[1] = state_table
	--]]
	return state_table
end
v_1.entry = entry

local function start() --[[ Line: 325 ]]
	--[[
	Upvalues:
		[1] = build
		[2] = RunService
		[3] = update
	--]]
	build()
	RunService.RenderStepped:Connect(update)
end
v_1.start = start

return v_1
