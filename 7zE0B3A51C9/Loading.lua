-- [[ game.StarterPlayer.StarterPlayerScripts.Client.Loading ]]
-- Decompiled with x2125.xyz
local ContentProvider = game:GetService("ContentProvider")
local LocalizationService = game:GetService("LocalizationService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local StarterPlayer = game:GetService("StarterPlayer")
local TweenService = game:GetService("TweenService")
local SwordConfig = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("SwordConfig"))
local Lang = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("Lang"))
local BodyLooks = require(script.Parent.BodyLooks)
local JapaneseText = require(script.Parent.JapaneseText)
local ScreenScale = require(script.Parent.ScreenScale)
local require, Frames_2 = pcall(require, script.Parent:FindFirstChild("LoadingDraw"))
local color = Color3.fromRGB(245, 242, 235)
local color_2 = Color3.fromRGB(26, 24, 22)
local color_3 = Color3.fromRGB(96, 92, 86)
local font = Font.new("rbxasset://fonts/families/JosefinSans.json", Enum.FontWeight.Light)
local font_2 = Font.new("rbxasset://fonts/families/JosefinSans.json", Enum.FontWeight.Regular)
local collection = {
	"Torso",
	"Head",
	"Left Arm",
	"Right Arm",
	"Left Leg",
	"Right Leg",
	"Handle",
	"Koiguchi"
}
local collectionTable = {
	"Title10",
	"Title20",
	"Title30",
	"Title40",
	"Title50"
}
local localPlayer = Players.LocalPlayer
local v_2 = {}
local Loading = nil
local collectionState = {}
local capturedVar_u_3 = nil
local value = os.clock()
local entry = {}

local function parse(param: string) --[[ Line: 103 ]]
	--[[
	Upvalues:
		[1] = collection
	--]]
	local v_4 = {}

	for index in string.gmatch(param, "[^\n]+") do
		local entryTable = string.split(index, ";")
		local flag = tonumber(entryTable[1])

		if flag == nil or #entryTable < #collection + 1 then
			continue
		end

		local v_5 = {}

		for index_2 = 2, #collection + 1 do
			local entryState = string.split(entryTable[index_2], ",")
			local v_6 = tonumber(entryState[4]) or 0
			local value_2 = tonumber(entryState[5]) or 0
			local v_7 = tonumber(entryState[6]) or 0
			local vector3 = Vector3.new(v_6, value_2, v_7)
			local Magnitude = vector3.Magnitude

			if Magnitude > 1e-6 then
				local v_8 = CFrame.fromAxisAngle(vector3 / Magnitude, Magnitude)
			else
				local identity = CFrame.identity
			end

			local v_9 = index_2 - 1
			local value_3 = tonumber(entryState[1]) or 0
			local value_4 = tonumber(entryState[2]) or 0
			v_5[v_9] = CFrame.new(value_3, value_4, tonumber(entryState[3]) or 0) * value_2
		end

		table.insert(v_4, {
			["FindFirstChild"] = nil,
			["Saya"] = nil,
			["T"] = flag,
			["CFrames"] = v_5
		})
	end

	return v_4
end

local function figure(param_2: userdata) --[[ Line: 128 ]]
	--[[
	Upvalues:
		[1] = StarterPlayer
		[2] = ReplicatedStorage
		[3] = BodyLooks
		[4] = collection
	--]]
	local v_10 = StarterPlayer:WaitForChild("StarterCharacter", 10)

	if v_10 == nil then
		return nil
	end

	local clonedStarterCharacter = v_10:Clone()
	v_10 = clonedStarterCharacter:FindFirstChild("Katana")
	local Saya = clonedStarterCharacter:FindFirstChild("Saya")
	local v_11

	if v_10 then
		v_11 = v_10:FindFirstChild("Handle")
	else
		v_11 = v_10
	end

	local v_12

	if Saya then
		v_12 = Saya:FindFirstChild("Koiguchi")
	else
		v_12 = Saya
	end

	if v_11 == nil or v_12 == nil then
		return nil
	end

	local v_13 = ReplicatedStorage:WaitForChild("KatanaLooks", 10)

	if v_13 then
		v_13 = v_13:WaitForChild("R0", 10)
	end

	if v_13 then
		BodyLooks.whole(v_13, 10)
	end

	if v_13 and (v_11:IsA("BasePart") and v_12:IsA("BasePart")) then
		BodyLooks.copyLook(v_13, v_10, v_11, Saya, v_12)
	end

	v_13 = {
		["T"] = nil,
		["[^\n]+"] = nil,
		[";"] = nil,
		["Body"] = {},
		["Katana"] = {},
		["Saya"] = {}
	}
	local v_14, v_15

	for index_3, position in clonedStarterCharacter:GetDescendants() do
		if not position:IsA("BasePart") then
			continue
		end

		if position:IsDescendantOf(v_10) and position ~= v_11 then
			v_15 = {
				["parse"] = nil,
				["StarterCharacter"] = nil,
				["Part"] = position,
				["Offset"] = v_11.CFrame:ToObjectSpace(position.CFrame)
			}
			table.insert(v_13.Katana, v_15)
		elseif position:IsDescendantOf(Saya) and position ~= v_12 then
			v_14 = {
				["parse"] = nil,
				["StarterCharacter"] = nil,
				["Part"] = position,
				["Offset"] = v_12.CFrame:ToObjectSpace(position.CFrame)
			}
			table.insert(v_13.Saya, v_14)
		end
	end

	for index_4, part in clonedStarterCharacter:GetDescendants() do
		if part:IsA("JointInstance") or (part:IsA("WeldConstraint") or (part:IsA("Constraint") or (part:IsA("Humanoid") or (part:IsA("BaseScript") or (part:IsA("Decal") or (part:IsA("ParticleEmitter") or (part:IsA("Light") or (part:IsA("Sound") or part:IsA("LayerCollector"))))))))) then
			part:Destroy()
		elseif part:IsA("BasePart") then
			part.Anchored = true
			part.CanCollide = false
			part.CastShadow = false
			part.Material = Enum.Material.SmoothPlastic
			part.Reflectance = 0
			part.Color = Color3.new(1, 1, 1)
		end
	end

	for index_5, collection_2 in collection do
		v_15 = v_13.Body

		if collection_2 == "Handle" then
			v_14 = v_11
		elseif collection_2 == "Koiguchi" then
			v_14 = v_12
		else
			v_14 = clonedStarterCharacter:FindFirstChild(collection_2)
		end

		v_15[index_5] = v_14
	end

	clonedStarterCharacter.Parent = param_2
	return v_13
end

local function pose(Katana, value_5: number) --[[ Line: 183 ]]
	--[[
	Upvalues:
		[1] = entry
	--]]
	if #entry ~= 0 then
		local amount = value_5 % (entry[#entry].T + 0.5) - 0.5
		local amount_2 = math.max(amount, 0)
		amount = 1

		while amount < #entry and entry[amount + 1].T < amount_2 do
			amount = amount + 1
		end

		local cframe = entry[amount]
		local v_16 = amount + 1
		amount = #entry
		local cframe_2 = entry[math.min(v_16, amount)]

		if cframe_2.T > cframe.T then
			v_16 = (amount_2 - cframe.T) / (cframe_2.T - cframe.T)
			amount_2 = math.clamp(v_16, 0, 1)
		else
			amount_2 = 0
		end

		for index_6, entry_2 in Katana.Body do
			if not entry_2 then
				continue
			end

			entry_2.CFrame = cframe.CFrames[index_6]:Lerp(cframe_2.CFrames[index_6], amount_2)
		end

		cframe_2 = Katana.Body[7].CFrame
		cframe = Katana.Body[8].CFrame

		for index_7, Offset in Katana.Katana do
			Offset.Part.CFrame = cframe_2 * Offset.Offset
		end

		for index_8, Offset_2 in Katana.Saya do
			Offset_2.Part.CFrame = cframe * Offset_2.Offset
		end
	end
end

local function playIcon(param_3: userdata, param_4: UDim2) --[[ Line: 212 ]]
	--[[
	Upvalues:
		[1] = entry
		[2] = figure
		[3] = pose
		[4] = RunService
	--]]
	local Icon = Instance.new("ViewportFrame")
	Icon.Name = "Icon"
	Icon.BackgroundTransparency = 1
	Icon.AnchorPoint = Vector2.new(1, 1)
	Icon.Position = UDim2.new(1, -36, 1, -50)
	Icon.Size = UDim2.fromOffset(190, 190)
	Icon.Ambient = param_4
	Icon.LightColor = Color3.new(0, 0, 0)
	Icon.Parent = param_3
	local camera = Instance.new("Camera")
	camera.FieldOfView = 24
	camera.CFrame = CFrame.lookAt(Vector3.new(22, 0.4, -1.6), Vector3.new(0, 0.4, -1.6))
	camera.Parent = Icon
	Icon.CurrentCamera = camera
	local flag_2 = false
	local flag_3 = nil
	task.spawn(function() --[[ Line: 229 ]]
		--[[
		Upvalues:
			[1] = entry
			[2] = figure
			[3] = Icon
			[4] = flag_2
			[5] = pose
			[6] = flag_3
			[7] = RunService
		--]]
		if #entry == 0 then
			return
		else
			local flag_4 = figure(Icon)

			if flag_4 ~= nil and not flag_2 then
				local amount_3 = 0
				pose(flag_4, 0)
				flag_3 = RunService.RenderStepped:Connect(function(value_6) --[[ Line: 239 ]]
					--[[
					Upvalues:
						[1] = amount_3
						[2] = pose
						[3] = flag_4
					--]]
					amount_3 = amount_3 + value_6
					pose(flag_4, amount_3)
				end)
			end
		end
	end)
	return Icon, function() --[[ Line: 244 ]]
		--[[
		Upvalues:
			[1] = flag_2
			[2] = flag_3
		--]]
		flag_2 = true

		if flag_3 then
			flag_3:Disconnect()
			flag_3 = nil
		end
	end
end

local function language() --[[ Line: 256 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = Lang
		[3] = LocalizationService
	--]]
	local Language = localPlayer:GetAttribute("Language")

	if type(Language) == "string" and Lang.valid(Language) then
		return Language
	end

	local function v_17() --[[ Line: 261 ]]
		--[[
		Upvalues:
			[1] = LocalizationService
		--]]
		return LocalizationService.RobloxLocaleId
	end

	local flag_5, v_18 = pcall(v_17)

	if not flag_5 then
		v_18 = nil
	end

	return Lang.guess(v_18)
end

local function build(flag_6: number?) --[[ Line: 270 ]]
	--[[
	Upvalues:
		[1] = ScreenScale
		[2] = color
		[3] = collectionState
		[4] = font
		[5] = color_2
		[6] = font_2
		[7] = color_3
		[8] = Lang
		[9] = language
		[10] = playIcon
		[11] = capturedVar_u_3
		[12] = TweenService
		[13] = localPlayer
		[14] = Loading
	--]]
	local flag_7 = flag_6 ~= nil
	local Loading_2 = Instance.new("ScreenGui")
	Loading_2.Name = "Loading"
	Loading_2.ResetOnSpawn = false
	Loading_2.IgnoreGuiInset = true
	Loading_2.DisplayOrder = 1500
	ScreenScale.apply(Loading_2)
	local frame = Instance.new("Frame")
	frame.Size = UDim2.fromScale(1, 1)
	local color_4

	if flag_7 then
		color_4 = Color3.new(0, 0, 0)
	else
		color_4 = color
	end

	frame.BackgroundColor3 = color_4
	frame.BorderSizePixel = 0
	frame.Active = true
	frame.Parent = Loading_2
	table.insert(collectionState, {
		nil,
		["Clone"] = "BackgroundTransparency",
		["Instance"] = frame
	})

	local function text_2(text: string, value_7: number, param_5: userdata, textColor: UDim2, position_2: CFrame, param_6: userdata) --[[ Line: 286 ]]
		--[[
		Upvalues:
			[1] = frame
			[2] = collectionState
		--]]
		local label = Instance.new("TextLabel")
		label.BackgroundTransparency = 1
		label.AnchorPoint = param_6
		label.Position = position_2
		label.Size = UDim2.fromOffset(700, value_7 + 8)
		label.FontFace = param_5
		label.TextSize = value_7
		label.TextColor3 = textColor
		label.Text = text
		label.Parent = frame
		table.insert(collectionState, {
			nil,
			["insert"] = "TextTransparency",
			["Instance"] = label
		})
		return label
	end

	if not flag_7 then
		text_2("A K A Y U K I :", 54, font, color_2, UDim2.new(0.5, 0, 0.5, -36), Vector2.new(0.5, 0.5))
		text_2("S T E E L   B L O S S O M S   R E D", 18, font_2, color_3, UDim2.new(0.5, 0, 0.5, 18), Vector2.new(0.5, 0.5))
		text_2(Lang.spaced(Lang.text(language(), "LOADING")), 12, font_2, color_3, UDim2.new(1, -131, 1, -30), Vector2.new(0.5, 1)).Size = UDim2.fromOffset(190, 20)
	end

	local color_5

	if flag_7 then
		color_5 = Color3.new(1, 1, 1)
	else
		color_5 = Color3.new(0, 0, 0)
	end

	local v_19, v_20 = playIcon(frame, color_5)
	table.insert(collectionState, {
		nil,
		["Clone"] = "ImageTransparency",
		["Instance"] = v_19
	})
	capturedVar_u_3 = v_20

	if flag_6 then
		for index_9, collection_3 in collectionState do
			local v_21 = collection_3.Instance[collection_3.Property]
			collection_3.Instance[collection_3.Property] = 1
			TweenService:Create(collection_3.Instance, TweenInfo.new(flag_6), {
				[collection_3.Property] = v_21
			}):Play()
		end
	end

	Loading_2.Parent = localPlayer:WaitForChild("PlayerGui")
	Loading = Loading_2
end

local function hide(value_8: number) --[[ Line: 323 ]]
	--[[
	Upvalues:
		[1] = Loading
		[2] = collectionState
		[3] = capturedVar_u_3
		[4] = TweenService
	--]]
	if Loading ~= nil then
		Loading = nil
		local collectionData = collectionState
		local flag_8 = capturedVar_u_3
		collectionState = {}
		capturedVar_u_3 = nil

		for index_10, collection_4 in collectionData do
			TweenService:Create(collection_4.Instance, TweenInfo.new(value_8), {
				[collection_4.Property] = 1
			}):Play()
		end

		task.delay(value_8 + 0.05, function() --[[ Line: 335 ]]
			--[[
			Upvalues:
				[1] = flag_8
				[2] = v_1
			--]]
			if flag_8 then
				flag_8()
			end

			v_1:Destroy()
		end)
	end
end

local function soundIds() --[[ Line: 344 ]]
	--[[
	Upvalues:
		[1] = SwordConfig
	--]]
	local capturedVar_u_22 = {}
	local entryData = {}

	local function add(collection_5) --[[ Line: 346 ]]
		--[[
		Upvalues:
			[1] = entryData
			[2] = capturedVar_u_22
			[3] = add
		--]]
		if type(collection_5) == "number" and (collection_5 > 100000 and not entryData[collection_5]) then
			entryData[collection_5] = true
			table.insert(capturedVar_u_22, collection_5)
		elseif type(collection_5) == "table" then
			for index_11, collection_6 in collection_5 do
				add(collection_6)
			end
		end
	end

	for index_12, entry_3 in SwordConfig.Sounds do
		if index_12 == "SkipStart" or index_12 == "BattleMusic" then
			continue
		end

		add(entry_3)
	end

	return capturedVar_u_22
end

local function waitFor(param_7: (...any) -> ...any) --[[ Line: 367 ]]
	--[[
	Upvalues:
		[1] = value
	--]]
	while not param_7() and os.clock() - value < 25 do
		task.wait(0.1)
	end
end

local function record() --[[ Line: 374 ]]
	--[[
	Upvalues:
		[1] = ReplicatedStorage
		[2] = localPlayer
		[3] = collection
		[4] = RunService
	--]]
	local StudioSwordInput = ReplicatedStorage:FindFirstChild("StudioSwordInput")
	local character = localPlayer.Character
	local v_u_23

	if character then
		v_u_23 = character:FindFirstChild("HumanoidRootPart")
	else
		v_u_23 = character
	end

	if StudioSwordInput == nil or (character == nil or v_u_23 == nil) then
		return "no character"
	end

	local collection_7 = {}

	for index_13, collection_8 in collection do
		local v_24

		if collection_8 == "Handle" then
			v_24 = character:FindFirstChild("Katana")

			if v_24 then
				v_24 = character.Katana:FindFirstChild("Handle")
			end
		elseif collection_8 == "Koiguchi" then
			v_24 = character:FindFirstChild("Saya")

			if v_24 then
				v_24 = character.Saya:FindFirstChild("Koiguchi")
			end
		else
			v_24 = character:FindFirstChild(collection_8)
		end

		if v_24 == nil then
			return "missing " .. collection_8
		end

		table.insert(collection_7, v_24)
	end

	local Sheathed = StudioSwordInput:Invoke("State")

	if not Sheathed.Sheathed or Sheathed.Ready then
		return "sheathe and unequip the sword first"
	end

	local capturedVar_u_25 = {}
	local value_9 = os.clock()

	local function fmt(param_8: number) --[[ Line: 397 ]]
		return string.gsub(string.format("%.3f", param_8), "%.?0+$", "")
	end

	RunService:BindToRenderStep("RecordLoadingDraw", Enum.RenderPriority.Last.Value + 20, function() --[[ Line: 400 ]]
		--[[
		Upvalues:
			[1] = value_9
			[2] = collection_7
			[3] = v_u_23
			[4] = capturedVar_u_25
		--]]
		local v_26 = {}
		local X = os.clock() - value_9
		__set_list(v_26, 1, {(string.gsub(string.format("%.3f", X), "%.?0+$", ""))})

		for index_14, collection_9 in collection_7 do
			X = v_u_23.CFrame:ToObjectSpace(collection_9.CFrame)
			local valueTable, v_27 = X:ToAxisAngle()
			local X_2 = valueTable * v_27
			valueTable = {}
			local v_28 = string.gsub(string.format("%.3f", X.X), "%.?0+$", "")
			local v_29 = string.gsub(string.format("%.3f", X.Y), "%.?0+$", "")
			local Z = X.Z
			X = string.gsub(string.format("%.3f", Z), "%.?0+$", "")
			local v_30 = string.gsub(string.format("%.3f", X_2.X), "%.?0+$", "")
			local v_31 = string.gsub(string.format("%.3f", X_2.Y), "%.?0+$", "")
			Z = X_2.Z
			__set_list(valueTable, 1, {v_28, v_29, X, v_30, v_31, (string.gsub(string.format("%.3f", Z), "%.?0+$", ""))})
			table.insert(v_26, table.concat(valueTable, ","))
		end

		table.insert(capturedVar_u_25, table.concat(v_26, ";"))
	end)

	local function waitUntil(param_9: (...any) -> ...any, param_10: number) --[[ Line: 410 ]]
		local value_10 = os.clock()

		repeat
			task.wait(0.05)
		until param_9() or param_10 < os.clock() - value_10
	end

	task.wait(0.4)
	StudioSwordInput:Invoke("Equip")
	task.wait(0.7)
	StudioSwordInput:Invoke("Draw", "Diagonal", 1)
	local value_11 = os.clock()
	waitUntil(function() --[[ Line: 421 ]]
		--[[
		Upvalues:
			[1] = StudioSwordInput
			[2] = value_11
		--]]
		local flag_9

		if StudioSwordInput:Invoke("State").Drawing == false then
			flag_9 = os.clock() - value_11 > 0.5
		else
			flag_9 = false
		end

		return flag_9
	end, 4)
	task.wait(0.6)
	StudioSwordInput:Invoke("Equip")
	waitUntil(function() --[[ Line: 426 ]]
		--[[
		Upvalues:
			[1] = StudioSwordInput
		--]]
		local Sheathing = StudioSwordInput:Invoke("State")
		local Sheathed_2 = Sheathing.Sheathed

		if Sheathed_2 then
			local v_32 = not Sheathing.Sheathing
		end

		return Sheathed_2
	end, 5)
	task.wait(0.35)

	if StudioSwordInput:Invoke("State").Ready then
		StudioSwordInput:Invoke("Equip")
	end

	task.wait(0.8)
	RunService:UnbindFromRenderStep("RecordLoadingDraw")
	return table.concat(capturedVar_u_25, "\n")
end

local function isUp() --[[ Line: 448 ]]
	--[[
	Upvalues:
		[1] = Loading
	--]]
	return Loading ~= nil
end
v_2.isUp = isUp

local function cover() --[[ Line: 452 ]]
	--[[
	Upvalues:
		[1] = Loading
		[2] = build
		[3] = hide
	--]]
	local value_12 = os.clock()

	if Loading == nil then
		build(0.35)
	end

	local flag_10 = false
	return function(flag_11: boolean?) --[[ Line: 458 ]]
		--[[
		Upvalues:
			[1] = flag_10
			[2] = value_12
			[3] = hide
		--]]
		if not flag_10 then
			flag_10 = true
			local flag_12 = 0 - (os.clock() - value_12)

			if not flag_11 and flag_12 > 0 then
				task.wait(flag_12)
			end

			hide(0.7)
		end
	end
end
v_2.cover = cover

local function start() --[[ Line: 471 ]]
	--[[
	Upvalues:
		[1] = value
		[2] = require
		[3] = Frames_2
		[4] = entry
		[5] = parse
		[6] = build
		[7] = Loading
		[8] = hide
	--]]
	value = os.clock()

	if require then
		if type(Frames_2) == "table" then
			local Frames = Frames_2.Frames

			if type(Frames) == "string" then
				entry = parse(Frames_2.Frames)
			end
		end
	end

	build()
	local Loading_3 = Loading
	task.delay(60, function() --[[ Line: 480 ]]
		--[[
		Upvalues:
			[1] = Loading
			[2] = Loading_3
			[3] = hide
		--]]
		if Loading ~= nil and Loading == Loading_3 then
			warn("[startup] the loading screen was still up after " .. 60 .. " s: taken away")
			hide(0.7)
		end
	end)
end
v_2.start = start

local function finish(self) --[[ Line: 488 ]]
	--[[
	Upvalues:
		[1] = waitFor
		[2] = localPlayer
		[3] = soundIds
		[4] = ContentProvider
		[5] = collectionTable
		[6] = JapaneseText
		[7] = value
		[8] = hide
		[9] = RunService
		[10] = record
		[11] = Loading
		[12] = build
		[13] = ReplicatedStorage
	--]]
	task.spawn(function() --[[ Line: 489 ]]
		--[[
		Upvalues:
			[1] = waitFor
			[2] = localPlayer
			[3] = soundIds
			[4] = ContentProvider
			[5] = collectionTable
			[6] = JapaneseText
			[7] = self
			[8] = value
			[9] = hide
		--]]
		waitFor(function() --[[ Line: 490 ]]
			return game:IsLoaded()
		end)
		waitFor(function() --[[ Line: 493 ]]
			return workspace:FindFirstChild("Arena") ~= nil
		end)
		waitFor(function() --[[ Line: 496 ]]
			--[[
			Upvalues:
				[1] = localPlayer
			--]]
			return localPlayer:GetAttribute("Loaded") == true
		end)
		local capturedVar_u_33 = {}

		for index_15, entry_4 in soundIds() do
			local sound = Instance.new("Sound")
			sound.SoundId = "rbxassetid://" .. entry_4
			table.insert(capturedVar_u_33, sound)
		end

		local Arena = workspace:FindFirstChild("Arena")

		if Arena then
			table.insert(capturedVar_u_33, Arena)
		end

		table.insert(capturedVar_u_33, localPlayer:WaitForChild("PlayerGui"))
		local flag_13 = false
		task.spawn(function() --[[ Line: 511 ]]
			--[[
			Upvalues:
				[1] = ContentProvider
				[2] = capturedVar_u_33
				[3] = flag_13
			--]]
			pcall(ContentProvider.PreloadAsync, ContentProvider, capturedVar_u_33)
			flag_13 = true
		end)
		waitFor(function() --[[ Line: 515 ]]
			--[[
			Upvalues:
				[1] = flag_13
			--]]
			return flag_13
		end)

		for index_16, collection_10 in collectionTable do
			pcall(JapaneseText.build, collection_10, Color3.new(1, 1, 1))
		end

		for index_17, entry_5 in self or {} do
			local flag_14 = false
			task.spawn(function() --[[ Line: 523 ]]
				--[[
				Upvalues:
					[1] = entry_5
					[2] = flag_14
				--]]
				pcall(entry_5)
				flag_14 = true
			end)
			waitFor(function() --[[ Line: 527 ]]
				--[[
				Upvalues:
					[1] = flag_14
				--]]
				return flag_14
			end)
		end

		waitFor(function() --[[ Line: 531 ]]
			--[[
			Upvalues:
				[1] = value
			--]]
			return os.clock() - value >= 0
		end)
		hide(0.7)
	end)

	if RunService:IsStudio() then
		local StudioLoadingInput = Instance.new("BindableFunction")
		StudioLoadingInput.Name = "StudioLoadingInput"

		local function OnInvoke(self_2) --[[ Line: 540 ]]
			--[[
			Upvalues:
				[1] = record
				[2] = Loading
				[3] = build
				[4] = hide
			--]]
			if self_2 == "Record" then
				return record()
			end

			if Loading == nil then
				build()
				task.delay(type(self_2) ~= "number" and 6 or self_2, hide, 0.7)
			end

			return true
		end
		StudioLoadingInput.OnInvoke = OnInvoke

		StudioLoadingInput.Parent = ReplicatedStorage
	end
end
v_2.finish = finish

return v_2
