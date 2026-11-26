-- [[ game.StarterPlayer.StarterPlayerScripts.Client.Spectate ]]
-- Decompiled with x2125.xyz
local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Names = require(Shared.Names)
local SwordConfig = require(Shared.SwordConfig)
local DuelRules = require(Shared.DuelRules)
local Language = require(script.Parent.Language)
local NameStyle = require(script.Parent.NameStyle)
local ScreenScale = require(script.Parent.ScreenScale)
local UIState = require(script.Parent.UIState)
local t = Language.t
local camera = SwordConfig.Camera
local color = Color3.fromRGB(240, 236, 226)
local color_2 = Color3.fromRGB(24, 22, 20)
local font = Font.new("rbxasset://fonts/families/JosefinSans.json", Enum.FontWeight.Light)
local font_2 = Font.new("rbxasset://fonts/families/JosefinSans.json", Enum.FontWeight.Regular)
local localPlayer = Players.LocalPlayer
local v_1 = {}
local Spectate = nil
local SpectateCam = nil
local Spectate_2 = nil
local button = nil
local button_2 = nil
local Duel = nil
local flag = nil
local text = nil
local flag_2 = nil
local button_3 = nil
local View = nil
local text_2 = nil
local text_3 = nil
local gui = nil
local Activated = nil
local Activated_2 = nil
local Activated_3 = nil
local flag_3 = false
local value = nil
local gui_2 = nil
local v_u_2 = nil
local Playing = nil
local state_table = nil
local flag_4 = true
local value_2 = nil
local amount = 0
local flag_5 = false
local amount_2 = 0
local value_3 = nil
local text_4 = ""
local text_5 = ""
local text_6 = ""

local function number(flag_6: userdata?, param: string, param_2: number) --[[ Line: 147 ]]
	if flag_6 then
		flag_6 = flag_6:GetAttribute(param)
	end

	if type(flag_6) == "number" then
		return flag_6
	else
		return param_2
	end
end

local function alive(humanoid: userdata?) --[[ Line: 152 ]]
	if humanoid then
		humanoid = humanoid:FindFirstChildOfClass("Humanoid")
	end

	local flag_7

	if humanoid == nil then
		flag_7 = false
	else
		flag_7 = humanoid.Health > 0
	end

	return flag_7
end

local function bodyOf(Character) --[[ Line: 158 ]]
	--[[
	Upvalues:
		[1] = v_u_2
	--]]
	if Character == nil then
		return nil
	elseif typeof(Character) == "Instance" then
		return Character.Character
	else
		local flag_8 = workspace:FindFirstChild(Character)

		if flag_8 and flag_8:IsA("Model") then
			v_u_2 = flag_8
			return flag_8
		elseif v_u_2 and v_u_2.Parent then
			return v_u_2
		else
			return nil
		end
	end
end

local function targets() --[[ Line: 177 ]]
	--[[
	Upvalues:
		[1] = Players
		[2] = localPlayer
		[3] = CollectionService
	--]]
	local v_3 = {}
	local collection = {}
	local v_4, v_5

	for index, Character_2 in Players:GetPlayers() do
		if Character_2 == localPlayer then
			continue
		end

		v_4 = Character_2.Character

		if v_4 then
			v_4 = v_4:FindFirstChildOfClass("Humanoid")
		end

		if v_4 == nil then
			v_5 = false
		else
			v_5 = v_4.Health > 0
		end

		if v_5 then
			table.insert(collection, Character_2)
		end
	end

	table.sort(collection, function(Name, Name_2) --[[ Line: 185 ]]
		return string.lower(Name.Name) < string.lower(Name_2.Name)
	end)

	for index_2, collection_2 in collection do
		table.insert(v_3, collection_2)
	end

	collection = {}

	for index_3, Parent in CollectionService:GetTagged("Fighter") do
		if Parent.Parent ~= workspace or (not string.match(Parent.Name, "^Dummy%d+$") or Players:GetPlayerFromCharacter(Parent) ~= nil) then
			continue
		end

		if Parent then
			v_5 = Parent:FindFirstChildOfClass("Humanoid")
		else
			v_5 = Parent
		end

		if v_5 == nil then
			v_4 = false
		else
			v_4 = v_5.Health > 0
		end

		if v_4 then
			table.insert(collection, Parent.Name)
		end
	end

	table.sort(collection, function(param_3, param_4) --[[ Line: 197 ]]
		local v_6 = tonumber(string.match(param_3, "%d+"))
		return v_6 < tonumber(string.match(param_4, "%d+"))
	end)

	for index_4, collection_3 in collection do
		table.insert(v_3, collection_3)
	end

	return v_3
end

local function watch(param_5) --[[ Line: 206 ]]
	--[[
	Upvalues:
		[1] = gui_2
		[2] = v_u_2
		[3] = Playing
		[4] = state_table
		[5] = flag_4
		[6] = value_3
	--]]
	gui_2 = param_5
	v_u_2 = nil
	Playing = nil
	state_table = nil
	flag_4 = true
	value_3 = nil
end

local function moveOn() --[[ Line: 217 ]]
	--[[
	Upvalues:
		[1] = targets
		[2] = gui_2
		[3] = v_u_2
		[4] = Playing
		[5] = state_table
		[6] = flag_4
		[7] = value_3
	--]]
	local collectionTable = targets()
	local value_4

	if gui_2 then
		value_4 = table.find(collectionTable, gui_2)
	else
		value_4 = nil
	end

	if value_4 then
		if #collectionTable > 1 then
			gui_2 = collectionTable[value_4 % #collectionTable + 1]
			v_u_2 = nil
			Playing = nil
			state_table = nil
			flag_4 = true
			value_3 = nil
		end
	else
		local match, flag_9

		if type(gui_2) == "string" then
			flag_9 = tonumber(string.match(gui_2, "%d+"))
		else
			flag_9 = nil
		end

		for index_5, collection_4 in collectionTable do
			if not flag_9 or type(collection_4) ~= "string" then
				continue
			end

			match = string.match

			if flag_9 < (tonumber(match(collection_4, "%d+")) or 0) then
				gui_2 = collection_4
				v_u_2 = nil
				Playing = nil
				state_table = nil
				flag_4 = true
				value_3 = nil
				return
			end
		end

		if #collectionTable > 0 then
			gui_2 = collectionTable[1]
			v_u_2 = nil
			Playing = nil
			state_table = nil
			flag_4 = true
			value_3 = nil
		end
	end
end

local function cycle(value_5: number) --[[ Line: 239 ]]
	--[[
	Upvalues:
		[1] = flag_3
		[2] = targets
		[3] = gui_2
		[4] = v_u_2
		[5] = Playing
		[6] = state_table
		[7] = flag_4
		[8] = value_3
	--]]
	if flag_3 then
		local entry = targets()

		if #entry == 0 then
			gui_2 = nil
			v_u_2 = nil
			Playing = nil
			state_table = nil
			flag_4 = true
			value_3 = nil
			return
		else
			local value_6

			if gui_2 then
				value_6 = table.find(entry, gui_2)
			else
				value_6 = nil
			end

			if value_6 == nil then
				gui_2 = entry[value_5 > 0 and 1 or #entry]
			else
				gui_2 = entry[(value_6 - 1 + value_5) % #entry + 1]
			end

			v_u_2 = nil
			Playing = nil
			state_table = nil
			flag_4 = true
			value_3 = nil
		end
	else
		return
	end
end

local function start_2() --[[ Line: 256 ]]
	--[[
	Upvalues:
		[1] = flag_3
		[2] = Spectate
		[3] = value
		[4] = amount
		[5] = value_2
		[6] = targets
		[7] = gui_2
		[8] = v_u_2
		[9] = Playing
		[10] = state_table
		[11] = flag_4
		[12] = value_3
	--]]
	if not flag_3 and (Spectate ~= nil and value ~= nil) then
		flag_3 = true
		amount = os.clock()
		value_2 = nil
		Spectate:FireServer("Start")
		gui_2 = targets()[1]
		v_u_2 = nil
		Playing = nil
		state_table = nil
		flag_4 = true
		value_3 = nil
	end
end

local function respawn() --[[ Line: 267 ]]
	--[[
	Upvalues:
		[1] = flag_3
		[2] = Spectate
		[3] = amount
		[4] = value_2
	--]]
	if flag_3 and (Spectate ~= nil and (os.clock() - amount >= 1 and (not value_2 or os.clock() - value_2 >= 6))) then
		value_2 = os.clock()
		Spectate:FireServer("Respawn")
	end
end

local function finish() --[[ Line: 275 ]]
	--[[
	Upvalues:
		[1] = flag_3
		[2] = gui_2
		[3] = v_u_2
		[4] = Playing
		[5] = state_table
		[6] = flag_4
		[7] = value_3
		[8] = value_2
		[9] = UIState
	--]]
	flag_3 = false
	gui_2 = nil
	v_u_2 = nil
	Playing = nil
	state_table = nil
	flag_4 = true
	value_3 = nil
	value_2 = nil
	UIState.Spectating = nil
end

local function escape(param_6: string) --[[ Line: 283 ]]
	return param_6:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")
end

local function coloured(param_7: string, param_8: string?) --[[ Line: 290 ]]
	--[[
	Upvalues:
		[1] = Names
	--]]
	return string.format("<font color=\"#%s\" weight=\"400\">%s</font>", Names.colourOf(param_8):ToHex(), (param_7:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")))
end

local function nameOf(DisplayName, flag_10: userdata?) --[[ Line: 295 ]]
	--[[
	Upvalues:
		[1] = Names
		[2] = NameStyle
		[3] = coloured
		[4] = t
	--]]
	local v_7

	if flag_10 then
		v_7 = flag_10:GetAttribute("Family")
	else
		v_7 = flag_10
	end

	local v_8

	if flag_10 then
		v_8 = flag_10:GetAttribute("Given")
	else
		v_8 = flag_10
	end

	local flag_12, flag_11

	if typeof(DisplayName) == "Instance" then
		if type(v_7) ~= "string" then
			v_7 = DisplayName:GetAttribute("Family")
		end

		if type(v_8) ~= "string" then
			v_8 = DisplayName:GetAttribute("Given")
		end

		if type(v_7) ~= "string" then
			v_7 = nil
		end

		if type(v_8) ~= "string" then
			v_8 = nil
		end

		flag_11 = Names.full(v_7, v_8)

		if flag_11 == "" then
			return NameStyle.of(DisplayName):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")
		else
			return string.format("<font color=\"#%s\" weight=\"400\">%s</font>", Names.colourOf(v_7):ToHex(), (flag_11:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"))) .. " (" .. NameStyle.inBrackets(DisplayName.DisplayName, DisplayName.Name):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;") .. ")"
		end
	else
		if type(v_7) ~= "string" then
			v_7 = nil
		end

		flag_11 = Names.shown(flag_10)

		if flag_11 then
			return coloured(t(flag_11), v_7)
		else
			if type(v_8) ~= "string" then
				v_8 = nil
			end

			flag_12 = Names.full(v_7, v_8)

			if flag_12 == "" then
				return t("Training dummy")
			else
				return t("{name}  ·  training dummy", {
					["targets"] = nil,
					["name"] = string.format("<font color=\"#%s\" weight=\"400\">%s</font>", Names.colourOf(v_7):ToHex(), (flag_12:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")))
				})
			end
		end
	end
end

local function statsOf(SessionDeaths, Streak: userdata?) --[[ Line: 318 ]]
	--[[
	Upvalues:
		[1] = SwordConfig
		[2] = t
	--]]
	if Streak then
		local v_11 = Streak:GetAttribute("Blood")
	else
		local v_11 = Streak
	end

	if type(v_11) == "number" then
		local Blood = v_11
	end

	local v_11 = SwordConfig.Blood.Max + 0.5
	local v_12 = math.floor(v_11)

	if Streak then
		local v_15 = Streak:GetAttribute("Poise")
	else
		local v_15 = Streak
	end

	if type(v_15) == "number" then
		local Poise = v_15
	end

	local v_15 = SwordConfig.Poise.Max + 0.5
	local v_16 = math.floor(v_15)

	if typeof(SessionDeaths) ~= "Instance" then
		local stateTableState = {
			["bodyOf"] = nil,
			["Name"] = nil,
			["match"] = nil
		}

		if Streak then
			Streak = Streak:GetAttribute("Streak")
		end

		stateTableState.streak = type(Streak) ~= "number" and 0 or Streak
		stateTableState.blood = v_12
		stateTableState.poise = v_16
		return t("STREAK {streak}   ·   BLOOD {blood}   ·   POISE {poise}", stateTableState)
	end

	local stateTableData = {
		["Parent"] = nil,
		["bodyOf"] = nil,
		["string"] = nil,
		["lower"] = nil,
		["Name"] = nil,
		["match"] = nil
	}
	local v_17

	if SessionDeaths then
		v_17 = SessionDeaths:GetAttribute("Level")
	else
		v_17 = SessionDeaths
	end

	stateTableData.level = type(v_17) ~= "number" and 1 or v_17

	if SessionDeaths then
		v_17 = SessionDeaths:GetAttribute("Streak")
	else
		v_17 = SessionDeaths
	end

	stateTableData.streak = type(v_17) ~= "number" and 0 or v_17

	if SessionDeaths then
		v_17 = SessionDeaths:GetAttribute("SessionKills")
	else
		v_17 = SessionDeaths
	end

	stateTableData.kills = type(v_17) ~= "number" and 0 or v_17

	if SessionDeaths then
		SessionDeaths = SessionDeaths:GetAttribute("SessionDeaths")
	end

	stateTableData.deaths = type(SessionDeaths) ~= "number" and 0 or SessionDeaths
	stateTableData.blood = v_12
	stateTableData.poise = v_16
	return t("LV {level}   ·   STREAK {streak}   ·   KILLS {kills}   ·   DEATHS {deaths}   ·   BLOOD {blood}   ·   POISE {poise}", stateTableData)
end

local function workedOut(flag_13: userdata) --[[ Line: 336 ]]
	--[[
	Upvalues:
		[1] = CollectionService
		[2] = camera
	--]]
	local position = flag_13:FindFirstChild("HumanoidRootPart") or flag_13:FindFirstChild("Torso")

	if position == nil then
		return nil
	end

	if flag_13 then
		local v_35 = flag_13:FindFirstChildOfClass("Humanoid")
	else
		local v_35 = flag_13
	end

	if v_35 == nil then
		local v_24 = false
	else
		local v_24 = v_35.Health > 0
	end

	if not v_24 then
		local v_24 = flag_13:FindFirstChild("Torso") or position
		local v_35 = workspace.CurrentCamera.CFrame.Position - v_24.Position
		local vector3 = Vector3.new(v_35.X, 0, v_35.Z)
		local Unit = vector3.Magnitude <= 0.1 and Vector3.new(0, 0, 1) or vector3.Unit
		return CFrame.lookAt(v_24.Position + Unit * 9 + Vector3.new(0, 6, 0), v_24.Position)
	end

	local Magnitude = 40
	local v_24 = nil

	for index_6, entry_2 in CollectionService:GetTagged("Fighter") do
		if entry_2 == flag_13 then
			local v_35 = false
		else
			if entry_2 then
				local v_36 = entry_2:FindFirstChildOfClass("Humanoid")
			else
				local v_36 = entry_2
			end

			if v_36 == nil then
				local v_35 = false
			else
				local v_35 = v_36.Health > 0
			end

			if v_35 then
				local v_35 = entry_2:FindFirstChild("HumanoidRootPart")
			end
		end

		if not (v_35 and v_35:IsA("BasePart")) then
			continue
		end

		local v_36 = (v_35.Position - position.Position).Magnitude

		if v_36 < Magnitude then
			v_24 = v_35
			Magnitude = v_36
		end
	end

	Magnitude = position.Position + Vector3.new(0, 1.6, 0)

	if v_24 then
		local v_36 = v_24.Position - position.Position
	else
		local v_36 = position.CFrame.LookVector
	end

	local v_34 = v_36.X
	local v_35 = v_36.Z
	local v_36 = Vector3.new(v_34, 0, v_35)
	local Unit_2 = v_36.Magnitude <= 0.1 and Vector3.new(0, 0, 1) or v_36.Unit
	v_36 = Unit_2:Cross(Vector3.new(0, 1, 0))
	v_34 = camera.Views.Shoulder
	local v_37 = Magnitude - Unit_2 * v_34.Distance + Vector3.new(0, 1, 0) * (v_34.Height - 1.6) + v_36 * v_34.Side

	if v_24 then
		v_36 = Magnitude:Lerp(v_24.Position + Vector3.new(0, 1, 0), v_34.LookAt)
	else
		local v_38 = Magnitude + Unit_2 * 6
	end

	return CFrame.lookAt(v_37, v_36)
end

local function ownsCamera() --[[ Line: 371 ]]
	--[[
	Upvalues:
		[1] = flag_3
		[2] = UIState
	--]]
	local flag_14 = flag_3

	if flag_14 then
		flag_14 = UIState.Spectating ~= nil
	end

	return flag_14
end
v_1.ownsCamera = ownsCamera

local function update(self: number) --[[ Line: 376 ]]
	--[[
	Upvalues:
		[1] = UserInputService
		[2] = UIState
		[3] = camera
		[4] = state_table
		[5] = gui_2
		[6] = workedOut
		[7] = flag_4
	--]]
	local camera_2 = workspace.CurrentCamera
	camera_2.CameraType = Enum.CameraType.Scriptable
	UserInputService.MouseBehavior = Enum.MouseBehavior.Default
	UIState.ShowCursor = true
	local Spectating = UIState.Spectating

	if Spectating == nil then
		return
	end

	local v_39 = camera.FieldOfView
	local value_7

	if state_table then
		if typeof(gui_2) == "Instance" and (UserId.UserId == gui_2.UserId and os.clock() - UserId.At < 1) then
			local frame = UserId.Frame
			v_39 = UserId.Fov

			if frame ~= nil then
				if flag_4 then
					flag_4 = false
					camera_2.CFrame = frame
					camera_2.FieldOfView = v_39
				else
					local UserId = self * -14
					value_7 = 1 - math.exp(UserId)
					camera_2.CFrame = camera_2.CFrame:Lerp(frame, value_7)
					camera_2.FieldOfView = camera_2.FieldOfView + (v_39 - camera_2.FieldOfView) * value_7
				end

				camera_2.Focus = CFrame.new(frame.Position)
			end
		end
	end

	local frame = workedOut(Spectating)

	if frame ~= nil then
		if flag_4 then
			flag_4 = false
			camera_2.CFrame = frame
			camera_2.FieldOfView = v_39
		else
			local UserId = self * -14
			value_7 = 1 - math.exp(UserId)
			camera_2.CFrame = camera_2.CFrame:Lerp(frame, value_7)
			camera_2.FieldOfView = camera_2.FieldOfView + (v_39 - camera_2.FieldOfView) * value_7
		end

		camera_2.Focus = CFrame.new(frame.Position)
	end
end
v_1.update = update

local function button_5(param_9: string, text_7: string, X: userdata, position_2: CFrame, param_10: userdata) --[[ Line: 407 ]]
	--[[
	Upvalues:
		[1] = color_2
		[2] = font_2
		[3] = color
	--]]
	local button_4 = Instance.new("TextButton")
	button_4.Name = param_9
	button_4.AnchorPoint = Vector2.new(0.5, 0.5)
	button_4.Position = position_2
	button_4.Size = UDim2.fromOffset(X.X, X.Y)
	button_4.BackgroundColor3 = color_2
	button_4.BackgroundTransparency = 0.35
	button_4.BorderSizePixel = 0
	button_4.AutoButtonColor = false
	button_4.FontFace = font_2
	button_4.TextSize = 16
	button_4.TextColor3 = color
	button_4.Text = text_7
	local uiStyle = Instance.new("UIStroke")
	uiStyle.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	uiStyle.Color = color
	uiStyle.Transparency = 0.6
	uiStyle.Thickness = 1
	uiStyle.Parent = button_4
	button_4.Parent = param_10
	return button_4
end

local function label_2(param_11: userdata, param_12: userdata, value_8: number, param_13: number) --[[ Line: 431 ]]
	--[[
	Upvalues:
		[1] = color
		[2] = color_2
	--]]
	local label = Instance.new("TextLabel")
	label.BackgroundTransparency = 1
	label.AnchorPoint = Vector2.new(0.5, 0)
	label.Position = UDim2.new(0.5, 0, 0, param_13)
	label.Size = UDim2.new(1, -32, 0, value_8 + 8)
	label.FontFace = param_12
	label.TextSize = value_8
	label.TextColor3 = color
	label.TextStrokeColor3 = color_2
	label.TextStrokeTransparency = 0.45
	label.Text = ""
	label.Parent = param_11
	return label
end

local function isDown() --[[ Line: 449 ]]
	--[[
	Upvalues:
		[1] = flag_2
		[2] = localPlayer
	--]]
	local flag_15

	if flag_2 == nil or os.clock() >= flag_2 then
		flag_15 = false
	else
		flag_15 = localPlayer:GetAttribute("Duel") == nil
	end

	return flag_15
end

local function askRematch() --[[ Line: 455 ]]
	--[[
	Upvalues:
		[1] = Duel
		[2] = text
		[3] = button_2
		[4] = flag_2
		[5] = localPlayer
	--]]
	if text == nil and Duel ~= nil then
		text = "Sending"
		button_2.Text = "· · ·"
		local flag_16

		if flag_2 == nil or os.clock() >= flag_2 then
			flag_16 = false
		else
			flag_16 = localPlayer:GetAttribute("Duel") == nil
		end

		if flag_16 then
			v_2:FireServer("Rematch", "Duel")
		else
			v_2:FireServer("Rematch")
		end
	else
		return
	end
end

local function getUp() --[[ Line: 470 ]]
	--[[
	Upvalues:
		[1] = Duel
		[2] = button_3
	--]]
	if Duel ~= nil and button_3.Text ~= "· · ·" then
		button_3.Text = "· · ·"
		v_9:FireServer("Respawn")
	end
end

local function build() --[[ Line: 479 ]]
	--[[
	Upvalues:
		[1] = Spectate_2
		[2] = ScreenScale
		[3] = localPlayer
		[4] = button
		[5] = button_5
		[6] = start_2
		[7] = button_2
		[8] = askRematch
		[9] = button_3
		[10] = getUp
		[11] = View
		[12] = text_2
		[13] = label_2
		[14] = font
		[15] = text_3
		[16] = font_2
		[17] = Activated_2
		[18] = Activated_3
		[19] = gui
		[20] = Activated
		[21] = cycle
		[22] = respawn
		[23] = text_4
		[24] = Language
		[25] = t
		[26] = text_5
		[27] = text_6
	--]]
	Spectate_2 = Instance.new("ScreenGui")
	Spectate_2.Name = "Spectate"
	Spectate_2.ResetOnSpawn = false
	Spectate_2.DisplayOrder = 0
	ScreenScale.apply(Spectate_2)
	Spectate_2.Parent = localPlayer:WaitForChild("PlayerGui")
	button = button_5("Spectate", "", Vector2.new(220, 46), UDim2.new(0.5, 0, 1, -64), Spectate_2)
	button.Visible = false
	button.Activated:Connect(start_2)
	button_2 = button_5("Rematch", "", Vector2.new(120, 46), UDim2.new(0.5, -182, 1, -64), Spectate_2)
	button_2.Visible = false
	button_2.Activated:Connect(askRematch)
	button_3 = button_5("DownRespawn", "", Vector2.new(220, 46), UDim2.new(0.5, 0, 1, -64), Spectate_2)
	button_3.Visible = false
	button_3.Activated:Connect(getUp)
	View = Instance.new("Frame")
	View.Name = "View"
	View.BackgroundTransparency = 1
	View.Size = UDim2.fromScale(1, 1)
	View.Visible = false
	View.Parent = Spectate_2
	text_2 = label_2(View, font, 30, 14)
	text_2.RichText = true
	text_2.TextStrokeTransparency = 0.3
	text_3 = label_2(View, font_2, 15, 54)
	Activated_2 = button_5("Prev", "◀", Vector2.new(46, 46), UDim2.new(0.5, -96, 1, -126), View)
	Activated_3 = button_5("Next", "▶", Vector2.new(46, 46), UDim2.new(0.5, 96, 1, -126), View)
	gui = label_2(View, font_2, 16, 0)
	gui.AnchorPoint = Vector2.new(0.5, 0.5)
	gui.Position = UDim2.new(0.5, 0, 1, -126)
	gui.Size = UDim2.fromOffset(120, 24)
	local label_3 = label_2(View, font_2, 12, 0)
	label_3.AnchorPoint = Vector2.new(0.5, 0.5)
	label_3.Position = UDim2.new(0.5, 0, 1, -164)
	label_3.TextSize = 13
	label_3.TextTransparency = 0.2
	label_3.TextStrokeTransparency = 0.6
	Activated = button_5("Respawn", "", Vector2.new(220, 46), UDim2.new(0.5, 0, 1, -64), View)
	Activated_2.Activated:Connect(function() --[[ Line: 520 ]]
		--[[
		Upvalues:
			[1] = cycle
		--]]
		cycle(-1)
	end)
	Activated_3.Activated:Connect(function() --[[ Line: 523 ]]
		--[[
		Upvalues:
			[1] = cycle
		--]]
		cycle(1)
	end)
	Activated.Activated:Connect(respawn)

	local function words() --[[ Line: 530 ]]
		--[[
		Upvalues:
			[1] = text_4
			[2] = Language
			[3] = t
			[4] = text_5
			[5] = text_6
			[6] = button
			[7] = label_3
		--]]
		text_4 = Language.spaced(t("RESPAWN"))
		text_5 = Language.spaced(t("RESPAWNING"))
		text_6 = Language.spaced(t("1V1"))
		button.Text = Language.spaced(t("SPECTATE"))
		label_3.Text = t("A / D   or   ←  →   to switch")
	end

	words()
	Language.changed(words)
	button_2.Text = text_6
	button_3.Text = text_4
	Activated.Text = text_4
end

local function update_2() --[[ Line: 545 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = UIState
		[3] = value
		[4] = flag
		[5] = text
		[6] = flag_2
		[7] = button_3
		[8] = text_4
		[9] = button_2
		[10] = text_6
		[11] = flag_3
		[12] = gui_2
		[13] = v_u_2
		[14] = Playing
		[15] = state_table
		[16] = flag_4
		[17] = value_3
		[18] = value_2
		[19] = button
		[20] = SwordConfig
		[21] = t
		[22] = View
		[23] = Players
		[24] = targets
		[25] = moveOn
		[26] = Spectate
		[27] = text_2
		[28] = text_3
		[29] = gui
		[30] = nameOf
		[31] = statsOf
		[32] = Activated
		[33] = text_5
		[34] = amount
	--]]
	local v_40 = localPlayer.Character

	if v_40 then
		v_40 = v_40:FindFirstChildOfClass("Humanoid")
	end

	local Playing_2 = UIState.Playing

	if Playing_2 then
		local v_41 = v_40 == nil and true or v_40.Health <= 0
	end

	if Playing_2 then
		if value == nil then
			value = os.clock()
		end
	else
		value = nil
		flag = nil
		text = nil
		flag_2 = nil
		button_3.Text = text_4
		button_2.Text = text_6
		button_2.TextTransparency = 0

		if flag_3 then
			flag_3 = false
			gui_2 = nil
			v_u_2 = nil
			Playing = nil
			state_table = nil
			flag_4 = true
			value_3 = nil
			value_2 = nil
			UIState.Spectating = nil
		end
	end

	local value_9 = os.clock() - (value or (1 / 0))
	local v_42 = Playing_2 and not flag_3

	if v_42 then
		if flag_2 == nil or os.clock() >= flag_2 then
			v_42 = false
		else
			v_42 = localPlayer:GetAttribute("Duel") == nil
		end
	end

	local Activated_4 = button
	local v_43 = Playing_2 and not (flag_3 or v_42)

	if v_43 then
		if value_9 >= 0.8 and value_9 < SwordConfig.Body.RespawnTime - 0.6 then
			v_43 = localPlayer:GetAttribute("Duel") == nil
		else
			v_43 = false
		end
	end

	Activated_4.Visible = v_43
	button_3.Visible = v_42

	if flag == nil then
		v_43 = false
	else
		v_43 = flag >= os.clock() - value_9 - 2
	end

	Activated_4 = button_2

	if v_42 then
		v_43 = v_42
	elseif Playing_2 then
		if v_43 then
			if value_9 >= 0.8 and (flag_3 or value_9 < SwordConfig.Body.RespawnTime - 0.6) then
				v_43 = localPlayer:GetAttribute("Duel") == nil
			else
				v_43 = false
			end
		end
	else
		v_43 = Playing_2
	end

	Activated_4.Visible = v_43

	if v_42 and text == nil then
		button_2.Text = t("REMATCH")
	end

	button_2.TextTransparency = text == nil and 0 or 0.45
	View.Visible = flag_3

	if not flag_3 then
		UIState.Spectating = nil
		return
	end

	if gui_2 == nil then
		v_43 = nil
	elseif typeof(v_42) == "Instance" then
		local character = v_42.Character
	else
		v_43 = workspace:FindFirstChild(v_42)

		if v_43 and v_43:IsA("Model") then
			v_u_2 = v_43
		elseif v_u_2 and v_u_2.Parent then
			v_43 = v_u_2
		else
			v_43 = nil
		end
	end

	local _, _, v_44, v_45, flag_17, gui_3, v_46, flag_18, text_8

	if v_43 ~= nil then
		if typeof(gui_2) ~= "Instance" or gui_2.Parent == Players then
			if v_43 then
				if v_43 then
					v_42 = v_43:FindFirstChildOfClass("Humanoid")
				else
					v_42 = v_43
				end

				if v_42 == nil then
					Activated_4 = false
				else
					Activated_4 = v_42.Health > 0
				end

				if Activated_4 then
					value_3 = nil
				else
					value_3 = value_3 or os.clock()

					if os.clock() - value_3 >= 1 then
						moveOn()

						if gui_2 == nil then
							v_43 = nil
						elseif typeof(Playing_2) == "Instance" then
							local character_2 = Playing_2.Character
						else
							v_43 = workspace:FindFirstChild(Playing_2)

							if v_43 and v_43:IsA("Model") then
								v_u_2 = v_43
							elseif v_u_2 and v_u_2.Parent then
								v_43 = v_u_2
							else
								v_43 = nil
							end
						end
					end
				end
			else
				value_3 = nil
			end

			UIState.Spectating = v_43

			if v_43 and (Spectate and Playing ~= v_43) then
				Playing = v_43

				if typeof(gui_2) == "Instance" then
					v_44 = gui_2
				else
					v_44 = v_43
				end

				Spectate:FireServer("Watch", v_44)
			end

			if gui_2 == nil or v_43 == nil then
				text_2.Text = t("NOBODY TO WATCH")
				text_3.Text = ""
				gui.Text = ""
			else
				text_2.Text = t("Spectating: {name}", {
					["os"] = nil,
					["name"] = nameOf(gui_2, v_43)
				})
				text_3.Text = statsOf(gui_2, v_43)
				v_45 = targets()
				flag_17 = table.find(v_45, gui_2)
				gui_3 = gui

				if flag_17 then
					v_46 = flag_17 .. " / " .. #v_45
				else
					v_46 = "– / " .. #v_45
				end

				gui_3.Text = v_46
			end

			if value_2 == nil then
				flag_18 = false
			else
				flag_18 = os.clock() - value_2 < 6
			end

			local Activated_5 = Activated

			if flag_18 then
				text_8 = text_5
			else
				text_8 = text_4
			end

			Activated_5.Text = text_8
			Activated.TextTransparency = os.clock() - amount >= 1 and 0 or 0.6
			return
		end
	end

	gui_2 = targets()[1]
	v_u_2 = nil
	state_table = nil
	flag_4 = true
	value_3 = nil

	if gui_2 == nil then
		v_43 = nil
	elseif typeof(v_10) == "Instance" then
		local character_3 = v_10.Character
	else
		v_43 = workspace:FindFirstChild(v_10)

		if v_43 and v_43:IsA("Model") then
			v_u_2 = v_43
		elseif v_u_2 and v_u_2.Parent then
			v_43 = v_u_2
		else
			v_43 = nil
		end
	end

	if v_43 then
		if v_43 then
			v_42 = v_43:FindFirstChildOfClass("Humanoid")
		else
			v_42 = v_43
		end

		if v_42 == nil then
			Activated_4 = false
		else
			Activated_4 = v_42.Health > 0
		end

		if Activated_4 then
			value_3 = nil
		else
			value_3 = value_3 or os.clock()

			if os.clock() - value_3 >= 1 then
				moveOn()

				if gui_2 == nil then
					v_43 = nil
				elseif typeof(Playing_2) == "Instance" then
					local character_2 = Playing_2.Character
				else
					v_43 = workspace:FindFirstChild(Playing_2)

					if v_43 and v_43:IsA("Model") then
						v_u_2 = v_43
					elseif v_u_2 and v_u_2.Parent then
						v_43 = v_u_2
					else
						v_43 = nil
					end
				end
			end
		end
	else
		value_3 = nil
	end

	UIState.Spectating = v_43

	if v_43 and (Spectate and nil ~= v_43) then
		Playing = v_43

		if typeof(gui_2) == "Instance" then
			v_44 = gui_2
		else
			v_44 = v_43
		end

		Spectate:FireServer("Watch", v_44)
	end

	if gui_2 == nil or v_43 == nil then
		text_2.Text = t("NOBODY TO WATCH")
		text_3.Text = ""
		gui.Text = ""
	else
		text_2.Text = t("Spectating: {name}", {
			["os"] = nil,
			["name"] = nameOf(gui_2, v_43)
		})
		text_3.Text = statsOf(gui_2, v_43)
		v_45 = targets()
		flag_17 = table.find(v_45, gui_2)
		gui_3 = gui

		if flag_17 then
			v_46 = flag_17 .. " / " .. #v_45
		else
			v_46 = "– / " .. #v_45
		end

		gui_3.Text = v_46
	end

	if value_2 == nil then
		flag_18 = false
	else
		flag_18 = os.clock() - value_2 < 6
	end

	local Activated_5 = Activated

	if flag_18 then
		text_8 = text_5
	else
		text_8 = text_4
	end

	Activated_5.Text = text_8
	Activated.TextTransparency = os.clock() - amount >= 1 and 0 or 0.6
end

local function start() --[[ Line: 623 ]]
	--[[
	Upvalues:
		[1] = build
		[2] = RunService
		[3] = update_2
		[4] = flag_5
		[5] = SpectateCam
		[6] = amount_2
		[7] = ReplicatedStorage
		[8] = text
		[9] = button_2
		[10] = Language
		[11] = t
		[12] = localPlayer
		[13] = flag_2
		[14] = DuelRules
		[15] = Duel
		[16] = flag
		[17] = state_table
		[18] = Spectate
		[19] = UserInputService
		[20] = flag_3
		[21] = UIState
		[22] = cycle
		[23] = value
		[24] = amount
		[25] = value_2
		[26] = targets
		[27] = gui_2
		[28] = v_u_2
		[29] = Playing
		[30] = flag_4
		[31] = value_3
		[32] = button_3
		[33] = respawn
		[34] = button
		[35] = text_2
		[36] = text_3
		[37] = gui
		[38] = Activated
	--]]
	build()
	RunService.RenderStepped:Connect(update_2)
	RunService.Heartbeat:Connect(function() --[[ Line: 628 ]]
		--[[
		Upvalues:
			[1] = flag_5
			[2] = SpectateCam
			[3] = amount_2
		--]]
		if flag_5 and (SpectateCam and os.clock() - amount_2 >= 0.05) then
			amount_2 = os.clock()
			local camera_3 = workspace.CurrentCamera
			SpectateCam:FireServer(camera_3.CFrame, camera_3.FieldOfView)
		end
	end)
	task.spawn(function() --[[ Line: 636 ]]
		--[[
		Upvalues:
			[1] = ReplicatedStorage
			[2] = flag_5
			[3] = text
			[4] = button_2
			[5] = Language
			[6] = t
			[7] = localPlayer
			[8] = flag_2
			[9] = DuelRules
			[10] = Duel
			[11] = flag
			[12] = state_table
			[13] = Spectate
			[14] = SpectateCam
		--]]
		local Remotes = ReplicatedStorage:WaitForChild("Remotes")
		local Spectate_3 = Remotes:WaitForChild("Spectate")
		local SpectateCam_2 = Remotes:WaitForChild("SpectateCam")
		Spectate_3.OnClientEvent:Connect(function(arguments, param_14) --[[ Line: 640 ]]
			--[[
			Upvalues:
				[1] = flag_5
			--]]
			if arguments == "Watched" then
				flag_5 = param_14 == true
			end
		end)
		local Duel_2 = Remotes:WaitForChild("Duel")
		Duel_2.OnClientEvent:Connect(function(arguments_2, Down, param_15) --[[ Line: 646 ]]
			--[[
			Upvalues:
				[1] = text
				[2] = button_2
				[3] = Language
				[4] = t
				[5] = localPlayer
				[6] = flag_2
				[7] = DuelRules
			--]]
			if arguments_2 == "Rematch" and text == "Sending" then
				text = Down == true and "Sent" or "Refused"
				local Activated_6 = button_2
				local v_47

				if Down == true then
					v_47 = Language.spaced(t("SENT"))
				else
					v_47 = t("NOT NOW")
				end

				Activated_6.Text = v_47
			elseif arguments_2 == "End" and (type(Down) == "table" and Down.Down == localPlayer.UserId) then
				flag_2 = os.clock() + DuelRules.RematchShow
				text = nil
			end
		end)
		Duel = Duel_2
		Remotes:WaitForChild("KilledBy").OnClientEvent:Connect(function(arguments_3) --[[ Line: 658 ]]
			--[[
			Upvalues:
				[1] = flag
			--]]
			if type(arguments_3) == "table" then
				local Username = arguments_3.Username

				if type(Username) == "string" then
					flag = os.clock()
				end
			end
		end)
		SpectateCam_2.OnClientEvent:Connect(function(arguments_4, flag_19, flag_20, flag_21) --[[ Line: 663 ]]
			--[[
			Upvalues:
				[1] = state_table
			--]]
			if arguments_4 == "Camera" and (type(flag_19) == "number" and (typeof(flag_20) == "CFrame" and type(flag_21) == "number")) then
				state_table = {
					["alive"] = nil,
					["typeof"] = nil,
					["Instance"] = nil,
					["Character"] = nil,
					["UserId"] = flag_19,
					["Frame"] = flag_20,
					["Fov"] = flag_21,
					["At"] = os.clock()
				}
			end
		end)
		Spectate = Spectate_3
		SpectateCam = SpectateCam_2
	end)
	UserInputService.InputBegan:Connect(function(input, flag_22) --[[ Line: 671 ]]
		--[[
		Upvalues:
			[1] = flag_3
			[2] = UIState
			[3] = cycle
		--]]
		if flag_22 or (not flag_3 or UIState.MenuOpen) then
			return
		else
			local KeyCode = input.KeyCode

			if KeyCode == Enum.KeyCode.Left or (KeyCode == Enum.KeyCode.A or KeyCode == Enum.KeyCode.DPadLeft) then
				cycle(-1)
			elseif KeyCode == Enum.KeyCode.Right or (KeyCode == Enum.KeyCode.D or KeyCode == Enum.KeyCode.DPadRight) then
				cycle(1)
			end
		end
	end)

	if RunService:IsStudio() then
		local StudioSpectateInput = Instance.new("BindableFunction")
		StudioSpectateInput.Name = "StudioSpectateInput"

		local function getStateTable(self_2: string) --[[ Line: 686 ]]
			--[[
			Upvalues:
				[1] = flag_3
				[2] = Spectate
				[3] = value
				[4] = amount
				[5] = value_2
				[6] = targets
				[7] = gui_2
				[8] = v_u_2
				[9] = Playing
				[10] = state_table
				[11] = flag_4
				[12] = value_3
				[13] = cycle
				[14] = button_3
				[15] = Duel
				[16] = respawn
				[17] = text
				[18] = button_2
				[19] = flag_2
				[20] = localPlayer
				[21] = button
				[22] = UIState
				[23] = text_2
				[24] = text_3
				[25] = gui
				[26] = Activated
				[27] = flag_5
			--]]
			if self_2 == "Start" then
				if not flag_3 and (Spectate ~= nil and value ~= nil) then
					flag_3 = true
					amount = os.clock()
					value_2 = nil
					Spectate:FireServer("Start")
					gui_2 = targets()[1]
					v_u_2 = nil
					Playing = nil
					state_table = nil
					flag_4 = true
					value_3 = nil
				end
			elseif self_2 == "Next" then
				cycle(1)
			elseif self_2 == "Prev" then
				cycle(-1)
			elseif self_2 == "Respawn" and button_3.Visible then
				if Duel ~= nil and button_3.Text ~= "· · ·" then
					button_3.Text = "· · ·"
					v_13:FireServer("Respawn")
				end
			elseif self_2 == "Respawn" then
				respawn()
			elseif self_2 == "Rematch" then
				if text == nil and Duel ~= nil then
					text = "Sending"
					button_2.Text = "· · ·"

					if flag_2 == nil or os.clock() >= flag_2 then
						local stateTableTable = false
					else
						local stateTableTable = localPlayer:GetAttribute("Duel") == nil
					end

					if stateTableTable then
						v_13:FireServer("Rematch", "Duel")
					else
						v_13:FireServer("Rematch")
					end
				end
			end

			local stateTableTable = {
				["Parent"] = nil,
				["bodyOf"] = nil,
				["string"] = nil,
				["lower"] = nil,
				["workspace"] = nil,
				["Name"] = nil,
				["match"] = nil,
				["%d+"] = nil,
				["tonumber"] = nil,
				["GetPlayers"] = nil,
				["alive"] = nil,
				["table"] = nil,
				["insert"] = nil,
				["Active"] = flag_3,
				["Dead"] = value ~= nil,
				["SpectateShown"] = button.Visible,
				["RematchShown"] = button_2.Visible,
				["Rematch"] = button_2.Text,
				["Down"] = button_3.Visible
			}
			local flag_23

			if UIState.Spectating then
				flag_23 = UIState.Spectating:GetFullName()
			else
				flag_23 = nil
			end

			stateTableTable.Watching = flag_23
			stateTableTable.Title = text_2.Text
			stateTableTable.Stats = text_3.Text
			stateTableTable.Count = gui.Text
			stateTableTable.Respawn = Activated.Text

			if state_table == nil then
				flag_23 = false
			else
				flag_23 = os.clock() - v_13.At < 1
			end

			stateTableTable.Relayed = flag_23
			stateTableTable.Watched = flag_5
			return stateTableTable
		end
		StudioSpectateInput.OnInvoke = getStateTable

		StudioSpectateInput.Parent = ReplicatedStorage
	end
end
v_1.start = start

return v_1
