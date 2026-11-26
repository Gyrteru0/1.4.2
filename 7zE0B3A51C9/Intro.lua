-- [[ game.StarterPlayer.StarterPlayerScripts.Client.Intro ]]
-- Decompiled with x2125.xyz
local ContentProvider = game:GetService("ContentProvider")
local Lighting = game:GetService("Lighting")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local SoundService = game:GetService("SoundService")
local StarterPlayer = game:GetService("StarterPlayer")
local TextService = game:GetService("TextService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Appearance = require(Shared.Appearance)
local Lang = require(Shared.Lang)
local Outfits = require(Shared.Outfits)
local SwordConfig = require(Shared.SwordConfig)
local Ambience = require(script.Parent.Ambience)
local Blood = require(script.Parent.Blood)
local Customise = require(script.Parent.Customise)
local DayNight = require(script.Parent.DayNight)
local Dress = require(script.Parent.Dress)
local FirstNamePicker = require(script.Parent.FirstNamePicker)
local ForgeStyle = require(script.Parent.ForgeStyle)
local FigureWeapon = require(script.Parent.FigureWeapon)
local FurnaceFire = require(script.Parent.FurnaceFire)
local Language = require(script.Parent.Language)
local Loading = require(script.Parent.Loading)
local Menu = require(script.Parent.Menu)
local NameRoll = require(script.Parent.NameRoll)
local ScreenScale = require(script.Parent.ScreenScale)
local Sounds = require(script.Parent.Sounds)
local UIState = require(script.Parent.UIState)
local Weather = require(script.Parent.Weather)
local t = Language.t
local Sounds_2 = SwordConfig.Sounds
local state_table = {
	["Remotes"] = true,
	["Identity"] = true,
	["InvokeServer"] = true,
	["pcall"] = true,
	["type"] = true
}
local color = Color3.fromRGB(255, 196, 120)
local color_2 = Color3.fromRGB(255, 120, 40)
local color_3 = Color3.fromRGB(58, 52, 48)
local color_4 = Color3.fromRGB(255, 240, 224)
local color_5 = Color3.fromRGB(255, 214, 180)
local color_6 = Color3.fromRGB(150, 150, 154)
local color_7 = Color3.fromRGB(200, 200, 200)
local capturedVar_u_1 = Lang.mark("Appearance and name can be changed later: CHARACTER on the title screen.")
local color_8 = Color3.fromRGB(255, 240, 222)
local entry = { 1.8, 2.3 }
local localPlayer = Players.LocalPlayer
local v_2 = {}
local flag = false
local flag_2 = true
local Intro = nil
local IntroFigure = nil
local v_u_3 = nil
local WorldModel = nil
local camera = nil
local Root = nil
local IntroShade = nil
local flag_3 = 0
local UserInputType = nil
local amount = 0
local collection = {}
local amount_2 = 0
local Black = nil
local v_u_4 = nil
local v_u_5 = nil
local folder = nil
local Identity = nil
local CFrameValue = Instance.new("CFrameValue")
local NumberValue = Instance.new("NumberValue")
local text = "Idle"
local flag_4 = false
local collectionTable = {}
local random = Random.new()
local capturedVar_u_6 = nil

local function uncover(param: boolean?) --[[ Line: 298 ]]
	--[[
	Upvalues:
		[1] = capturedVar_u_6
	--]]
	local flag_5 = capturedVar_u_6
	capturedVar_u_6 = nil

	if flag_5 then
		flag_5(param)
	end
end

local stateTableState = {
	["rootFrame"] = nil,
	["Hammer"] = nil,
	["Head"] = nil,
	["Size"] = nil,
	["Arm"] = Instance.new("NumberValue"),
	["Hold"] = Instance.new("NumberValue"),
	["Facing"] = Instance.new("NumberValue"),
	["Along"] = Instance.new("NumberValue")
}

local function tween(param_2: userdata, param_3: number, param_4, param_5, param_6) --[[ Line: 315 ]]
	--[[
	Upvalues:
		[1] = TweenService
	--]]
	local v_7 = TweenService:Create(param_2, TweenInfo.new(param_3, param_5 or Enum.EasingStyle.Sine, param_6 or Enum.EasingDirection.InOut), param_4)
	v_7:Play()
	return v_7
end

local CharacterMusic_2 = nil

local function musicId() --[[ Line: 326 ]]
	--[[
	Upvalues:
		[1] = Sounds_2
	--]]
	if Sounds_2.CharacterMusic ~= 0 then
		return "rbxassetid://" .. Sounds_2.CharacterMusic
	end

	local SFX = workspace:FindFirstChild("SFX")

	for index, SoundId in not SFX and {} or SFX:GetChildren() do
		if not SoundId:IsA("Sound") or (string.lower(SoundId.Name) ~= "character menu music" or SoundId.SoundId == "") then
			continue
		end

		return SoundId.SoundId
	end

	return nil
end

local function startMusic() --[[ Line: 339 ]]
	--[[
	Upvalues:
		[1] = musicId
		[2] = CharacterMusic_2
		[3] = UIState
		[4] = SoundService
		[5] = Sounds_2
		[6] = TweenService
	--]]
	local stateTableData = musicId()

	if stateTableData ~= nil and CharacterMusic_2 == nil then
		local CharacterMusic = Instance.new("Sound")
		CharacterMusic.Name = "CharacterMusic"
		CharacterMusic.SoundId = stateTableData
		CharacterMusic.Looped = true
		CharacterMusic.Volume = 0
		CharacterMusic.SoundGroup = UIState.musicGroup()
		CharacterMusic.Parent = SoundService
		CharacterMusic:Play()
		stateTableData = {
			["InOut"] = nil,
			["Volume"] = Sounds_2.CharacterMusicVolume
		}
		TweenService:Create(CharacterMusic, TweenInfo.new(1.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), stateTableData):Play()
		CharacterMusic_2 = CharacterMusic
	end
end

local function stopMusic(param_7: number) --[[ Line: 356 ]]
	--[[
	Upvalues:
		[1] = CharacterMusic_2
		[2] = TweenService
	--]]
	local Destroy = CharacterMusic_2
	CharacterMusic_2 = nil

	if Destroy then
		TweenService:Create(Destroy, TweenInfo.new(param_7, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), { 0 }):Play()
		task.delay(param_7, Destroy.Destroy, Destroy)
	end
end

local function shot(param_8: vector, param_9: vector, flag_6: number, param_10, param_11) --[[ Line: 366 ]]
	--[[
	Upvalues:
		[1] = CFrameValue
		[2] = TweenService
	--]]
	local v_8 = CFrame.lookAt(param_8, param_9)

	if flag_6 <= 0 then
		CFrameValue.Value = v_8
	else
		TweenService:Create(CFrameValue, TweenInfo.new(flag_6, param_10 or Enum.EasingStyle.Sine, param_11 or Enum.EasingDirection.InOut), {
			["new"] = nil,
			["Value"] = v_8
		}):Play()
	end
end

local function ask(param_12: string, param_13) --[[ Line: 376 ]]
	--[[
	Upvalues:
		[1] = Identity
		[2] = ReplicatedStorage
		[3] = t
	--]]
	local InvokeServer = Identity or ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Identity")
	Identity = InvokeServer

	for index_2 = 1, 12 do
		local InvokeServer_2, v_9 = pcall(InvokeServer.InvokeServer, InvokeServer, param_12, param_13)

		if InvokeServer_2 and (type(v_9) == "table" and (v_9.Error ~= "Too fast." and v_9.Error ~= t("Too fast."))) then
			return v_9
		end

		task.wait(0.3)
	end

	return {
		["Create"] = nil,
		["Error"] = t("No answer from the server. Try again.")
	}
end

local function armFrame(Sizes, value: number, value_2: number) --[[ Line: 394 ]]
	local Torso = Sizes.Sizes.Torso
	local Arm = Sizes.Sizes.Arm
	local v_10 = value * (Torso.X / 2 + Arm.X / 2)
	local v_11 = Torso.Y / 2 - Arm.X / 2
	local vector3 = Vector3.new(v_10, v_11, 0)
	return CFrame.new(vector3) * CFrame.Angles(value_2, 0, 0) * CFrame.new(0, -(Arm.Y / 2 - Arm.X / 2), 0)
end

local function hammerFrames(Sizes_2, value_3: userdata) --[[ Line: 405 ]]
	local value_4 = -Sizes_2.Sizes.Arm.Y / 2 + 0.05
	local v_12 = value_3 * CFrame.new(0, value_4 - 1.15, 0) * CFrame.Angles(0, 0, (math.pi / 2))
	return value_3 * CFrame.new(0, value_4 - 2.3 - 0.15, 0) * CFrame.Angles((math.pi / 2), 0, 0), v_12
end

local function rootFrame(Stand, value_5: number, value_6: number) --[[ Line: 414 ]]
	return CFrame.new(Stand.Stand - Vector3.new(0, 0, 1) * value_6) * CFrame.Angles(0, math.pi + value_5, 0)
end

local function faceAt(Hammer, value_7: userdata, value_8: number) --[[ Line: 419 ]]
	--[[
	Upvalues:
		[1] = hammerFrames
		[2] = armFrame
	--]]
	return (hammerFrames(Hammer, value_7 * armFrame(Hammer, 1, value_8)) * CFrame.new(0, Hammer.Hammer.Head.Size.Y / 2, 0)).Position
end

local paint = FigureWeapon.paint

local function newPart(param_14: string, size: vector, color_9: userdata, param_15, param_16: userdata) --[[ Line: 426 ]]
	local part = Instance.new("Part")
	part.Name = param_14
	part.Size = size
	part.Color = color_9
	part.Material = param_15
	part.Anchored = true
	part.CanCollide = false
	part.CanQuery = false
	part.CanTouch = false
	part.CastShadow = false
	part.Parent = param_16
	return part
end

local config = {
	["newPart"] = 0.07,
	["Unit"] = 0.22,
	["Blade"] = 0.18,
	["Length"] = 1.68,
	["Body"] = 0.22,
	["Point"] = 0.6,
	["Width"] = nil,
	["WidthTip"] = 0.06,
	["Neon"] = 8,
	["TangWidth"] = { 0.13, 0.1 }
}

local function hotBlank(param_17: userdata, value_9: vector) --[[ Line: 465 ]]
	--[[
	Upvalues:
		[1] = SwordConfig
		[2] = config
		[3] = color_2
	--]]
	local value_10 = SwordConfig.Blade.Curve / SwordConfig.Blade.Length
	local value_11 = config.Tang + config.Body + config.Point
	local value_12 = value_9 - Vector3.new(-1, 0, 0) * (value_11 / 2 - config.Tang)
	local value_13 = value_11 / 2 - config.Tang + 0.35

	local function at(value_14: number) --[[ Line: 475 ]]
		--[[
		Upvalues:
			[1] = value_12
			[2] = value_10
			[3] = value_13
		--]]
		return value_12 + Vector3.new(-1, 0, 0) * value_14 + Vector3.new(0, 0, -1) * (value_10 * (value_14 * value_14 - value_13 * value_13) / 2)
	end

	local function along(value_15: number) --[[ Line: 478 ]]
		--[[
		Upvalues:
			[1] = value_10
		--]]
		return (Vector3.new(-1, 0, 0) + Vector3.new(0, 0, -1) * (value_10 * value_15)).Unit
	end

	local value_16 = config.Body / config.Pieces

	for index_3 = 1, config.Pieces do
		local value_17 = (index_3 - 0.5) * value_16
		local v_13 = config.Width + (config.WidthTip - config.Width) * (value_17 / config.Body)
		local v_14 = "Blade" .. index_3
		local v_15 = value_16 + 0.02
		local vector3_2 = Vector3.new(v_13, config.Thick, v_15)
		local part_2 = Instance.new("Part")
		part_2.Name = v_14
		part_2.Size = vector3_2
		part_2.Color = color_2
		part_2.Material = Enum.Material.Neon
		part_2.Anchored = true
		part_2.CanCollide = false
		part_2.CanQuery = false
		part_2.CanTouch = false
		part_2.CastShadow = false
		part_2.Parent = param_17
		part_2.CFrame = CFrame.lookAt(value_12 + Vector3.new(-1, 0, 0) * value_17 + Vector3.new(0, 0, -1) * (value_10 * (value_17 * value_17 - value_13 * value_13) / 2), value_12 + Vector3.new(-1, 0, 0) * value_17 + Vector3.new(0, 0, -1) * (value_10 * (value_17 * value_17 - value_13 * value_13) / 2) + (Vector3.new(-1, 0, 0) + Vector3.new(0, 0, -1) * (value_10 * value_17)).Unit)
		local flag_7 = value_17 - value_13

		if math.abs(flag_7) > value_16 / 2 then
			continue
		end

		local part_3 = part_2
	end

	local value_18 = config.Body + config.Point / 2
	local Point = Instance.new("WedgePart")
	Point.Name = "Point"
	Point.Size = Vector3.new(config.Thick, config.WidthTip, config.Point)
	Point.Color = color_2
	Point.Material = Enum.Material.Neon
	Point.Anchored = true
	Point.CanCollide = false
	Point.CanQuery = false
	Point.CanTouch = false
	Point.CastShadow = false
	Point.CFrame = CFrame.fromMatrix(value_12 + Vector3.new(-1, 0, 0) * value_18 + Vector3.new(0, 0, -1) * (value_10 * (value_18 * value_18 - value_13 * value_13) / 2), Vector3.new(0, 1, 0), (Vector3.new(0, 1, 0)):Cross((Vector3.new(-1, 0, 0) + Vector3.new(0, 0, -1) * (value_10 * value_18)).Unit))
	Point.Parent = param_17
	local value_19 = config.Tang / #config.TangWidth

	for index_4, entry_2 in config.TangWidth do
		local value_20 = -(index_4 - 0.5) * value_19
		local value_21 = (Vector3.new(0, 1, 0)):Cross((Vector3.new(-1, 0, 0) + Vector3.new(0, 0, -1) * (value_10 * value_20)).Unit)
		local value_22 = value_12 + Vector3.new(-1, 0, 0) * value_20 + Vector3.new(0, 0, -1) * (value_10 * (value_20 * value_20 - value_13 * value_13) / 2) - value_21 * ((config.Width - entry_2) / 2) - Vector3.new(0, 1, 0) * ((config.Thick - config.TangThick) / 2)
		local v_16 = "Tang" .. index_4
		local v_17 = value_19 + 0.01
		local vector3_3 = Vector3.new(entry_2, config.TangThick, v_17)
		local part_4 = Instance.new("Part")
		part_4.Name = v_16
		part_4.Size = vector3_3
		part_4.Color = color_2
		part_4.Material = Enum.Material.Neon
		part_4.Anchored = true
		part_4.CanCollide = false
		part_4.CanQuery = false
		part_4.CanTouch = false
		part_4.CastShadow = false
		part_4.Parent = param_17
		part_4.CFrame = CFrame.lookAt(value_22, value_22 + (Vector3.new(-1, 0, 0) + Vector3.new(0, 0, -1) * (value_10 * value_20)).Unit)
	end

	return nil or param_17:FindFirstChild("Blade1")
end

local function buildStage(param_18) --[[ Line: 515 ]]
	--[[
	Upvalues:
		[1] = StarterPlayer
		[2] = state_table
		[3] = FigureWeapon
		[4] = paint
		[5] = config
		[6] = hotBlank
		[7] = color_2
		[8] = FurnaceFire
		[9] = color_4
		[10] = color_5
		[11] = color_8
		[12] = hammerFrames
		[13] = armFrame
	--]]
	local v_18 = workspace:FindFirstChild("Arena")

	if v_18 then
		v_18 = v_18:FindFirstChild("Forge")
	end

	local v_19

	if v_18 then
		v_19 = v_18:FindFirstChild("Floor")
	else
		v_19 = v_18
	end

	local StarterCharacter = StarterPlayer:FindFirstChild("StarterCharacter")

	if not (v_18 and (v_19 and (v_19:IsA("BasePart") and StarterCharacter))) then
		return nil
	end

	local IntroStage = Instance.new("Folder")
	IntroStage.Name = "IntroStage"
	IntroStage.Parent = workspace
	local value_23 = v_19.Position.Y + v_19.Size.Y / 2
	local value_24 = Vector3.new(0, 900, 0) - Vector3.new(v_19.Position.X, value_23, v_19.Position.Z)
	local v_20 = {}
	local position = nil
	local gui = nil

	for index_5, Name in v_18:GetChildren() do
		if not (state_table[Name.Name] and (Name:IsA("BasePart") or Name:IsA("Model"))) then
			continue
		end

		local clonedName = Name:Clone()

		for index_6, entry_3 in clonedName:GetDescendants() do
			if entry_3:IsA("BasePart") or entry_3:IsA("Light") then
				continue
			end

			entry_3:Destroy()
		end

		for index_7, entry_4 in clonedName:IsA("BasePart") and { clonedName } or clonedName:GetDescendants() do
			if not entry_4:IsA("BasePart") then
				continue
			end

			entry_4.Anchored = true
			entry_4.CanCollide = false
			entry_4.CanQuery = false
		end

		if clonedName:IsA("Model") then
			clonedName:PivotTo(Name:GetPivot() + value_24)
		else
			clonedName.CFrame = Name.CFrame + value_24
		end

		clonedName.Parent = IntroStage

		if Name.Name == "Coals" then
			position = clonedName
		elseif Name.Name == "Anvil" then
			gui = clonedName
		elseif Name.Name == "Furnace" then
			local clonedName_2 = clonedName
		end

		if Name.Name == "Anvil" or Name.Name == "Horn" then
			table.insert(v_20, clonedName)
		end
	end

	if position == nil or gui == nil then
		IntroStage:Destroy()
		return nil
	end

	for index_8, entryTable in {
		{ Vector3.new(0, -0.5, 0), Vector3.new(120, 1, 120) },
		{ Vector3.new(0, 120, 0), Vector3.new(120, 1, 120) },
		{ Vector3.new(60, 60, 0), Vector3.new(1, 120, 120) },
		{ Vector3.new(-60, 60, 0), Vector3.new(1, 120, 120) },
		{ Vector3.new(0, 60, 60), Vector3.new(120, 120, 1) },
		{ Vector3.new(0, 60, -60), Vector3.new(120, 120, 1) }
	} do
		local color_10 = Color3.new(0, 0, 0)
		local Void = Instance.new("Part")
		Void.Name = "Void"
		Void.Size = entryTable[2]
		Void.Color = color_10
		Void.Material = Enum.Material.SmoothPlastic
		Void.Anchored = true
		Void.CanCollide = false
		Void.CanQuery = false
		Void.CanTouch = false
		Void.CastShadow = false
		Void.Parent = IntroStage
		Void.Position = Vector3.new(0, 900, 0) + entryTable[1]
	end

	local flag_8 = FigureWeapon.body("IntroFighter")

	if flag_8 == nil then
		IntroStage:Destroy()
		return nil
	end

	local HumanoidRootPart = flag_8:FindFirstChild("HumanoidRootPart")
	local v_21 = {}

	for index_9, entry_5 in {
		"RootJoint",
		"Neck",
		"Right Shoulder",
		"Left Shoulder",
		"Right Hip",
		"Left Hip"
	} do
		local flag_9 = flag_8:FindFirstChild(entry_5, true)

		if not (flag_9 and flag_9:IsA("Motor6D")) then
			continue
		end

		v_21[entry_5] = flag_9
	end

	paint(flag_8, param_18)

	local function sizeOf(param_19: string, param_20: vector) --[[ Line: 600 ]]
		--[[
		Upvalues:
			[1] = flag_8
		--]]
		local size_2 = flag_8:FindFirstChild(param_19)

		if size_2 and size_2:IsA("BasePart") then
			return size_2.Size
		else
			return param_20
		end
	end

	local IntroHammer = Instance.new("Model")
	IntroHammer.Name = "IntroHammer"
	local color_11 = Color3.fromRGB(46, 46, 50)
	local Head = Instance.new("Part")
	Head.Name = "Head"
	Head.Size = Vector3.new(0.5, 0.95, 0.5)
	Head.Color = color_11
	Head.Material = Enum.Material.Metal
	Head.Anchored = true
	Head.CanCollide = false
	Head.CanQuery = false
	Head.CanTouch = false
	Head.CastShadow = false
	Head.Parent = IntroHammer
	local color_12 = Color3.fromRGB(120, 88, 58)
	local Handle = Instance.new("Part")
	Handle.Name = "Handle"
	Handle.Size = Vector3.new(2.3, 0.2, 0.2)
	Handle.Color = color_12
	Handle.Material = Enum.Material.Wood
	Handle.Anchored = true
	Handle.CanCollide = false
	Handle.CanQuery = false
	Handle.CanTouch = false
	Handle.CastShadow = false
	Handle.Parent = IntroHammer
	Handle.Shape = Enum.PartType.Cylinder
	IntroHammer.Parent = IntroStage
	local value_25 = gui.Size.Y / 2
	local value_26 = gui.Position + Vector3.new(0, value_25, 0)
	local value_27 = config.Thick / 2
	local value_28 = value_26 + Vector3.new(0, value_27, 0)
	local HotBlade = Instance.new("Model")
	HotBlade.Name = "HotBlade"
	local v_22 = hotBlank(HotBlade, value_28)
	HotBlade.Parent = IntroStage
	local PointLight = Instance.new("PointLight")
	PointLight.Color = color_2
	PointLight.Brightness = 1.6
	PointLight.Range = 7
	PointLight.Parent = v_22

	for index_10, entry_6 in HotBlade:GetChildren() do
		if not entry_6:IsA("BasePart") then
			continue
		end

		table.insert(v_20, entry_6)
	end

	table.insert(v_20, Head)
	table.insert(v_20, Handle)
	local furnaceFire

	if nil then
		furnaceFire = FurnaceFire.new(clonedName_2, position, {
			["SFX"] = nil,
			["abs"] = 0.7,
			["fromMatrix"] = 0.08,
			["TangWidth"] = false,
			["Blade1"] = false,
			["hotBlank"] = false,
			["BasePart"] = true,
			["Parent"] = IntroStage
		})
	else
		furnaceFire = nil
	end

	local PointLight_2 = Instance.new("PointLight")
	PointLight_2.Color = Color3.fromRGB(255, 140, 60)
	PointLight_2.Brightness = 0
	PointLight_2.Range = 22
	local v_23

	if furnaceFire and furnaceFire.FlameAt then
		v_23 = furnaceFire.FlameAt
	else
		v_23 = IntroStage
	end

	PointLight_2.Parent = v_23
	local color_13 = Color3.new(1, 1, 1)
	local IntroLamp = Instance.new("Part")
	IntroLamp.Name = "IntroLamp"
	IntroLamp.Size = Vector3.new(0.2, 0.2, 0.2)
	IntroLamp.Color = color_13
	IntroLamp.Material = Enum.Material.SmoothPlastic
	IntroLamp.Anchored = true
	IntroLamp.CanCollide = false
	IntroLamp.CanQuery = false
	IntroLamp.CanTouch = false
	IntroLamp.CastShadow = false
	IntroLamp.Parent = IntroStage
	IntroLamp.Transparency = 1
	local PointLight_3 = Instance.new("PointLight")
	PointLight_3.Color = color_4
	PointLight_3.Brightness = 0
	PointLight_3.Range = 20
	PointLight_3.Parent = IntroLamp
	local color_14 = Color3.new(1, 1, 1)
	local IntroRim = Instance.new("Part")
	IntroRim.Name = "IntroRim"
	IntroRim.Size = Vector3.new(0.2, 0.2, 0.2)
	IntroRim.Color = color_14
	IntroRim.Material = Enum.Material.SmoothPlastic
	IntroRim.Anchored = true
	IntroRim.CanCollide = false
	IntroRim.CanQuery = false
	IntroRim.CanTouch = false
	IntroRim.CastShadow = false
	IntroRim.Parent = IntroStage
	IntroRim.Transparency = 1
	local PointLight_4 = Instance.new("PointLight")
	PointLight_4.Color = color_5
	PointLight_4.Brightness = 0
	PointLight_4.Range = 11
	PointLight_4.Parent = IntroRim
	local IntroGlow = Instance.new("Highlight")
	IntroGlow.Name = "IntroGlow"
	IntroGlow.FillColor = color_8
	IntroGlow.OutlineColor = color_8
	IntroGlow.FillTransparency = 1
	IntroGlow.OutlineTransparency = 1
	IntroGlow.DepthMode = Enum.HighlightDepthMode.Occluded
	IntroGlow.Adornee = flag_8
	IntroGlow.Parent = IntroStage
	local stateTableTable = {
		["CharacterMusic"] = nil,
		["Horn"] = nil,
		["insert"] = nil,
		["Color3"] = nil,
		["SmoothPlastic"] = nil,
		["Void"] = nil,
		["Destroy"] = nil,
		["body"] = nil,
		["IntroFighter"] = Vector3.new(0, 0, 0),
		["RootJoint"] = 0.5,
		["Right Shoulder"] = nil,
		["Left Shoulder"] = nil,
		["Right Hip"] = nil,
		["Left Hip"] = nil,
		["Motor6D"] = nil,
		["IntroHammer"] = nil,
		["fromRGB"] = false,
		["Folder"] = IntroStage,
		["Rig"] = flag_8,
		["Root"] = HumanoidRootPart,
		["Motors"] = v_21
	}
	local state_table_2 = {
		["Wood"] = nil,
		["Handle"] = nil,
		["PartType"] = nil,
		["newPart"] = nil
	}
	local Torso_2 = flag_8:FindFirstChild("Torso")
	state_table_2.Torso = not (Torso_2 and Torso_2:IsA("BasePart")) and Vector3.new(2, 2, 1) or Torso_2.Size
	local RightArm = flag_8:FindFirstChild("Right Arm")
	state_table_2.Arm = not (RightArm and RightArm:IsA("BasePart")) and Vector3.new(1, 2, 1) or RightArm.Size
	local RightLeg = flag_8:FindFirstChild("Right Leg")
	state_table_2.Leg = not (RightLeg and RightLeg:IsA("BasePart")) and Vector3.new(1, 2, 1) or RightLeg.Size
	local Head_2 = flag_8:FindFirstChild("Head")
	state_table_2.Head = not (Head_2 and Head_2:IsA("BasePart")) and Vector3.new(2, 1, 1) or Head_2.Size
	stateTableTable.Sizes = state_table_2
	stateTableTable.Hammer = {
		["newPart"] = nil,
		["Blade"] = nil,
		["Head"] = Head,
		["Handle"] = Handle
	}
	stateTableTable.Coals = position.Position
	local value_29 = config.Thick / 2
	stateTableTable.Target = value_28 + Vector3.new(-0.35, value_29, 0)
	stateTableTable.Fire = furnaceFire
	stateTableTable.FlameLight = PointLight_2
	stateTableTable.Seen = v_20
	stateTableTable.Key = PointLight_3
	stateTableTable.Rim = PointLight_4
	stateTableTable.Glow = IntroGlow
	IntroStage.Destroying:Once(function() --[[ Line: 697 ]]
		--[[
		Upvalues:
			[1] = furnaceFire
		--]]
		if furnaceFire then
			furnaceFire:destroy()
		end
	end)
	local value_30 = stateTableTable.Sizes.Leg.Y + 900 + stateTableTable.Sizes.Torso.Y / 2
	local value_31 = CFrame.new(0, value_30, 0) * CFrame.Angles(0, math.pi, 0)
	local flag_10 = (1 / 0)
	local index_11 = 0.5

	for index_12 = 0.6, 2.4, 0.005 do
		local v_24 = (hammerFrames(stateTableTable, value_31 * armFrame(stateTableTable, 1, index_12)) * CFrame.new(0, stateTableTable.Hammer.Head.Size.Y / 2, 0)).Position.Y - stateTableTable.Target.Y
		local flag_11 = math.abs(v_24)

		if flag_11 >= flag_10 then
			continue
		end

		index_11 = index_12
		flag_10 = flag_11
	end

	stateTableTable.Strike = index_11
	local position_2 = (hammerFrames(stateTableTable, value_31 * armFrame(stateTableTable, 1, index_11)) * CFrame.new(0, stateTableTable.Hammer.Head.Size.Y / 2, 0)).Position
	local v_25 = stateTableTable.Target.X - position_2.X
	local v_26 = stateTableTable.Target.Z - position_2.Z
	stateTableTable.Stand = Vector3.new(v_25, value_30, v_26)
	IntroLamp.Position = stateTableTable.Stand - Vector3.new(0, 0, 11.5) + Vector3.new(0, 3, 0)
	IntroRim.Position = stateTableTable.Stand - Vector3.new(0, 0, 3.5) + Vector3.new(0, 5, 3)
	flag_8.Parent = IntroStage
	return stateTableTable
end

local function torsoOf(Motors) --[[ Line: 727 ]]
	local RootJoint = Motors.Motors.RootJoint

	if RootJoint == nil then
		return Motors.Root.CFrame
	else
		return Motors.Root.CFrame * RootJoint.C0 * RootJoint.C1:Inverse()
	end
end

local function strikeFrom(Hammer_2, value_32: userdata) --[[ Line: 738 ]]
	--[[
	Upvalues:
		[1] = hammerFrames
		[2] = armFrame
	--]]
	local flag_12 = (1 / 0)

	for index_13 = Hammer_2.Strike - 0.15, Hammer_2.Strike + 0.15, 0.002 do
		local v_27 = (hammerFrames(Hammer_2, value_32 * armFrame(Hammer_2, 1, index_13)) * CFrame.new(0, Hammer_2.Hammer.Head.Size.Y / 2, 0)).Position.Y - Hammer_2.Target.Y
		local flag_13 = math.abs(v_27)

		if flag_13 >= flag_12 then
			continue
		end

		local index_14 = index_13
		flag_12 = flag_13
	end

	return Hammer_2.Strike
end

local function poseStage(Hammer_3, value_33: number?) --[[ Line: 753 ]]
	--[[
	Upvalues:
		[1] = stateTableState
		[2] = flag_2
		[3] = strikeFrom
		[4] = armFrame
		[5] = hammerFrames
	--]]
	local position_3 = CFrame.new(Hammer_3.Stand - Vector3.new(0, 0, 1) * stateTableState.Along.Value) * CFrame.Angles(0, math.pi + stateTableState.Facing.Value, 0)

	if value_33 and (value_33 > 0 and Hammer_3.Was) then
		Hammer_3.Root.AssemblyLinearVelocity = (position_3.Position - Hammer_3.Was) / value_33
	end

	Hammer_3.Was = position_3.Position
	Hammer_3.Root.CFrame = position_3
	local Value = stateTableState.Hold.Value
	local Right_Shoulder = Hammer_3.Motors["Right Shoulder"]

	if Value > 0 and Right_Shoulder ~= nil then
		local RootJoint_2 = Hammer_3.Motors.RootJoint
		local cframe

		if RootJoint_2 == nil then
			cframe = Hammer_3.Root.CFrame
		else
			cframe = Hammer_3.Root.CFrame * RootJoint_2.C0 * RootJoint_2.C1:Inverse()
		end

		if flag_2 then
			local v_28 = v_1 + (strikeFrom(Hammer_3, cframe) - Hammer_3.Strike)
		end

		local v_29 = armFrame(Hammer_3, 1, stateTableState.Arm.Value) * Right_Shoulder.C1

		if Value < 1 then
			local v_30 = Right_Shoulder.C0:Lerp(v_29, Value)
		end

		Right_Shoulder.C0 = v_29

		if flag_2 then
			v_29, Value = hammerFrames(Hammer_3, cframe * Right_Shoulder.C0 * Right_Shoulder.C1:Inverse())
			Hammer_3.Hammer.Head.CFrame = v_29
			Hammer_3.Hammer.Handle.CFrame = Value
		end
	end
end

local function anvilShowing(Seen) --[[ Line: 782 ]]
	local ViewportSize = workspace.CurrentCamera.ViewportSize

	for index_15, gui_2 in Seen.Seen do
		local value_34 = gui_2.Size / 2

		for index_16, entry_7 in {
			Vector3.new(-1, -1, -1),
			Vector3.new(1, -1, -1),
			Vector3.new(-1, 1, -1),
			Vector3.new(1, 1, -1),
			Vector3.new(-1, -1, 1),
			Vector3.new(1, -1, 1),
			Vector3.new(-1, 1, 1),
			Vector3.new(1, 1, 1)
		} do
			local X, flag_14 = v_3:WorldToViewportPoint(gui_2.CFrame:PointToWorldSpace(value_34 * entry_7))
			flag_14 = X.X / ViewportSize.X
			local flag_15 = X.Y / ViewportSize.Y

			if X.Z <= 0 or (flag_14 <= -0.015 or (flag_14 >= 1.015 or (flag_15 <= -0.015 or flag_15 >= 1.015))) then
				continue
			end

			return true
		end
	end

	return false
end

local function firstInView(Seen_2, param_21: userdata, param_22: userdata, value_35: number, value_36: number, value_37: number) --[[ Line: 802 ]]
	--[[
	Upvalues:
		[1] = TweenService
	--]]
	local ViewportSize_2 = workspace.CurrentCamera.ViewportSize
	local value_38 = ViewportSize_2.X / math.max(ViewportSize_2.Y, 1)
	local value_39 = value_37 / 0.02
	local value_40 = math.ceil(value_39)

	for index_17 = 0, value_40 do
		value_39 = TweenService:GetValue(index_17 / value_40, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
		local v_31 = param_21:Lerp(param_22, value_39)
		local value_41 = value_35 + (value_36 - value_35) * value_39
		value_39 = math.rad(value_41) / 2
		value_41 = math.tan(value_39)

		for index_18, gui_3 in Seen_2.Seen do
			value_39 = gui_3.Size / 2

			for index_19, entry_8 in {
				Vector3.new(-1, -1, -1),
				Vector3.new(1, -1, -1),
				Vector3.new(-1, 1, -1),
				Vector3.new(1, 1, -1),
				Vector3.new(-1, -1, 1),
				Vector3.new(1, -1, 1),
				Vector3.new(-1, 1, 1),
				Vector3.new(1, 1, 1)
			} do
				local X_2 = v_31:PointToObjectSpace(gui_3.CFrame:PointToWorldSpace(value_39 * entry_8))

				if X_2.Z >= 0 then
					continue
				end

				local flag_16 = X_2.X / (-X_2.Z * value_41 * value_38)

				if math.abs(flag_16) <= 1 then
					flag_16 = X_2.Y / (-X_2.Z * value_41)

					if math.abs(flag_16) <= 1 then
						return value_37 * index_17 / value_40
					end
				end
			end
		end
	end

	return value_37
end

local function silence(flag_17: number) --[[ Line: 825 ]]
	--[[
	Upvalues:
		[1] = flag_4
		[2] = collectionTable
		[3] = TweenService
	--]]
	flag_4 = false

	for index_20, collection_2 in collectionTable do
		if flag_17 > 0 and collection_2.Parent then
			local easingStyle = Enum.EasingStyle.Quad
			local easingDirection = Enum.EasingDirection.Out
			TweenService:Create(collection_2, TweenInfo.new(flag_17, easingStyle or Enum.EasingStyle.Sine, easingDirection or Enum.EasingDirection.InOut), { 0 }):Play()
			task.delay(flag_17, collection_2.Destroy, collection_2)
		else
			collection_2:Destroy()
		end
	end

	table.clear(collectionTable)
end

local function hammerUntil(value_42: number, value_43: number) --[[ Line: 842 ]]
	--[[
	Upvalues:
		[1] = entry
		[2] = random
		[3] = flag_4
		[4] = flag
		[5] = Sounds
		[6] = Sounds_2
		[7] = collectionTable
	--]]
	local collectionState = {}
	local value_44 = value_43 - 0.2 - 1

	if value_42 <= value_44 then
		local v_32 = (value_44 - value_42) / ((entry[1] + entry[2]) / 2)
		local value_45 = math.round(v_32)

		if value_45 == 0 then
			collectionState = { value_42 }
		else
			local value_46 = (value_44 - value_42) / value_45

			for index_21 = 0, value_45 do
				local value_47 = (index_21 == 0 or index_21 == value_45) and 0 or random:NextNumber(-0.12, 0.12)
				local v_33 = value_42 + index_21 * value_46 + value_47
				table.insert(collectionState, v_33)
			end
		end
	end

	flag_4 = true
	task.spawn(function() --[[ Line: 858 ]]
		--[[
		Upvalues:
			[1] = collectionState
			[2] = flag_4
			[3] = flag
			[4] = Sounds
			[5] = Sounds_2
			[6] = collectionTable
		--]]
		for index_22, collection_3 in collectionState do
			local v_34 = collection_3 - os.clock()
			task.wait((math.max(0, v_34)))

			if not (flag_4 and flag) then
				return
			end

			local flag_18 = Sounds.flat(Sounds_2.Anvil, 0.22, 0.04, 0.8)

			if not flag_18 then
				continue
			end

			table.insert(collectionTable, flag_18)
		end
	end)
end

local function syncFigureFlames(folder_2, value_48: number) --[[ Line: 876 ]]
	--[[
	Upvalues:
		[1] = collection
		[2] = amount_2
		[3] = flag_3
	--]]
	if folder_2 == nil then
		for index_23, collection_4 in collection do
			collection_4.Part:Destroy()
		end

		table.clear(collection)
	else
		amount_2 = amount_2 - value_48
		local v_35

		if amount_2 <= 0 then
			amount_2 = 0.25
			local identity = {}

			for index_24, Parent in folder_2.Rig:GetDescendants() do
				if not (Parent:IsA("ParticleEmitter") and (Parent.Parent and Parent.Parent:IsA("Attachment"))) then
					continue
				end

				identity[Parent] = true

				if collection[Parent] == nil then
					local FigureFlame = Instance.new("Part")
					FigureFlame.Name = "FigureFlame"
					FigureFlame.Anchored = true
					FigureFlame.CanCollide = false
					FigureFlame.CanQuery = false
					FigureFlame.CanTouch = false
					FigureFlame.CastShadow = false
					FigureFlame.Transparency = 1
					FigureFlame.Size = Vector3.new(0.2, 0.2, 0.2)
					local attachment = Instance.new("Attachment")
					attachment.Parent = FigureFlame
					v_35 = Parent:Clone()
					v_35.Parent = attachment
					FigureFlame.Parent = folder_2.Folder
					collection[Parent] = {
						nil,
						["Instance"] = nil,
						["Part"] = FigureFlame,
						["Emitter"] = v_35
					}
				end
			end

			for index_25, collection_5 in collection do
				if identity[index_25] then
					continue
				end

				collection_5.Part:Destroy()
				collection[index_25] = nil
			end
		end

		local identity = CFrame.identity

		if flag_3 ~= 0 then
			v_35 = CFrame.new(folder_2.Root.Position)
			local v_36 = v_35 * CFrame.Angles(0, flag_3, 0) * v_35:Inverse()
		end

		for Enabled, collection_6 in collection do
			v_35 = Enabled.Parent

			if not (v_35 and v_35:IsA("Attachment")) then
				continue
			end

			collection_6.Part.CFrame = identity * v_35.WorldCFrame
			collection_6.Emitter.Enabled = Enabled.Enabled
		end
	end
end

local function update(self: number) --[[ Line: 931 ]]
	--[[
	Upvalues:
		[1] = CFrameValue
		[2] = NumberValue
		[3] = Root
		[4] = flag_3
		[5] = camera
		[6] = v_u_3
		[7] = syncFigureFlames
		[8] = folder
		[9] = poseStage
		[10] = flag_4
		[11] = anvilShowing
		[12] = silence
		[13] = Intro
		[14] = UserInputService
		[15] = UIState
	--]]
	local camera_2 = workspace.CurrentCamera
	camera_2.CameraType = Enum.CameraType.Scriptable
	camera_2.CFrame = CFrameValue.Value
	camera_2.FieldOfView = NumberValue.Value

	if Root then
		local cframe_2 = camera_2.CFrame

		if flag_3 ~= 0 then
			local cFrame = CFrame.new(Root.Root.Position)
			local v_37 = cFrame * CFrame.Angles(0, -flag_3, 0) * cFrame:Inverse() * cframe_2
		end

		camera.CFrame = cframe_2
		camera.FieldOfView = camera_2.FieldOfView
		v_u_3.LightDirection = -(cframe_2:VectorToWorldSpace(Vector3.new(-0.45, 0.9, 0)) - cframe_2.LookVector * 0.6).Unit
		syncFigureFlames(Root, self)
	end

	if folder then
		poseStage(folder, self)

		if folder.Fire then
			folder.Fire:update(self)
		end

		if flag_4 and anvilShowing(folder) then
			silence(0.12)
		end
	end

	if Intro:FindFirstChild("NameRoll") or Intro:FindFirstChild("Customise") then
		UserInputService.MouseBehavior = Enum.MouseBehavior.Default
		UIState.ShowCursor = true
	end
end
v_2.update = update

local function ownsCamera() --[[ Line: 966 ]]
	--[[
	Upvalues:
		[1] = flag
	--]]
	return flag
end
v_2.ownsCamera = ownsCamera

local function fadeTo(param_23: number, param_24: number) --[[ Line: 970 ]]
	--[[
	Upvalues:
		[1] = Black
		[2] = TweenService
	--]]
	local easingStyle_2 = Enum.EasingStyle.Quad
	local easingDirection_2 = Enum.EasingDirection.Out
	TweenService:Create(Black, TweenInfo.new(param_24, easingStyle_2 or Enum.EasingStyle.Sine, easingDirection_2 or Enum.EasingDirection.InOut), {
		nil,
		["BackgroundTransparency"] = param_23
	}):Play()
	task.wait(param_24)
end

local collectionData = {}

local function setLighting(entityState: userdata, collection_7) --[[ Line: 978 ]]
	--[[
	Upvalues:
		[1] = collectionData
	--]]
	local entryState = collectionData[entityState] or {}
	collectionData[entityState] = entryState

	for index_26, collection_8 in collection_7 do
		if entryState[index_26] == nil then
			entryState[index_26] = entityState[index_26]
		end

		entityState[index_26] = collection_8
	end
end

local function enter(param_25) --[[ Line: 992 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = NumberValue
		[3] = CFrameValue
		[4] = fadeTo
		[5] = Menu
		[6] = Sounds
		[7] = DayNight
		[8] = Weather
		[9] = Ambience
		[10] = setLighting
		[11] = Lighting
		[12] = v_u_5
		[13] = buildStage
		[14] = folder
	--]]
	flag = true
	NumberValue.Value = workspace.CurrentCamera.FieldOfView
	CFrameValue.Value = workspace.CurrentCamera.CFrame
	fadeTo(0, 0.9)
	Menu.stopMusic(0.4)
	Sounds.setWindScale(0, 0.9)
	DayNight.pause(true)
	Weather.calm(true)
	Ambience.hide(true)
	setLighting(Lighting, {
		["rbxassetid://"] = nil,
		["workspace"] = nil,
		["SFX"] = 0,
		["GetChildren"] = 0,
		["Sound"] = 0,
		["IsA"] = 0,
		["Ambient"] = Color3.new(0, 0, 0),
		["OutdoorAmbient"] = Color3.new(0, 0, 0)
	})

	for index_27, Name_2 in Lighting:GetChildren() do
		if Name_2:IsA("Atmosphere") then
			setLighting(Name_2, {
				["Instance"] = 0,
				["Looped"] = 0,
				["Volume"] = 0
			})
		elseif Name_2:IsA("ColorCorrectionEffect") and (Name_2.Name == "TimeGrade" or Name_2.Name == "StormGrade") or Name_2:IsA("SunRaysEffect") then
			setLighting(Name_2, {
				["delay"] = false
			})
		end
	end

	v_u_5.Enabled = true
	local IntroGrade = v_u_5
	local IntroGrade_2 = v_u_5
	v_u_5.Brightness = 0
	IntroGrade.Contrast = 0.12
	IntroGrade_2.Saturation = 0.05
	IntroGrade_2 = buildStage(param_25)
	folder = IntroGrade_2
	return IntroGrade_2
end

local function showFigure(Rig) --[[ Line: 1028 ]]
	--[[
	Upvalues:
		[1] = Root
		[2] = WorldModel
		[3] = IntroFigure
		[4] = IntroShade
	--]]
	if Root ~= Rig then
		Rig.Rig.Parent = WorldModel
		Root = Rig
		IntroFigure.Enabled = true
		IntroShade.Enabled = true
	end
end

local function hideFigure() --[[ Line: 1038 ]]
	--[[
	Upvalues:
		[1] = Root
		[2] = IntroFigure
		[3] = IntroShade
		[4] = flag_3
		[5] = UserInputType
		[6] = collection
		[7] = amount_2
		[8] = WorldModel
	--]]
	if Root ~= nil then
		Root = nil
		IntroFigure.Enabled = false
		IntroShade.Enabled = false
		flag_3 = 0
		UserInputType = nil

		for index_28, collection_9 in collection do
			collection_9.Part:Destroy()
		end

		table.clear(collection)
		amount_2 = 0

		if v_4.Rig.Parent == WorldModel then
			v_4.Rig.Parent = v_4.Folder
		end
	end
end

local function leave() --[[ Line: 1055 ]]
	--[[
	Upvalues:
		[1] = capturedVar_u_6
		[2] = Root
		[3] = IntroFigure
		[4] = IntroShade
		[5] = flag_3
		[6] = UserInputType
		[7] = collection
		[8] = amount_2
		[9] = WorldModel
		[10] = FigureWeapon
		[11] = folder
		[12] = flag_2
		[13] = flag_4
		[14] = collectionTable
		[15] = CharacterMusic_2
		[16] = TweenService
		[17] = Sounds
		[18] = collectionData
		[19] = DayNight
		[20] = Weather
		[21] = Ambience
		[22] = v_u_5
		[23] = SwordConfig
		[24] = flag
		[25] = text
	--]]
	local v_38 = capturedVar_u_6
	capturedVar_u_6 = nil

	if v_38 then
		v_38(true)
	end

	v_38 = Root

	if v_38 ~= nil then
		Root = nil
		IntroFigure.Enabled = false
		IntroShade.Enabled = false
		flag_3 = 0
		UserInputType = nil

		for index_29, collection_10 in collection do
			collection_10.Part:Destroy()
		end

		table.clear(collection)
		amount_2 = 0

		if v_38.Rig.Parent == WorldModel then
			v_38.Rig.Parent = v_38.Folder
		end
	end

	FigureWeapon.disarm()

	if folder then
		folder.Folder:Destroy()
		folder = nil
	end

	flag_2 = true
	flag_4 = false

	for index_30, collection_11 in collectionTable do
		collection_11:Destroy()
	end

	table.clear(collectionTable)
	v_38 = CharacterMusic_2
	CharacterMusic_2 = nil

	if v_38 then
		TweenService:Create(v_38, TweenInfo.new(0.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
			["Play"] = 0
		}):Play()
		task.delay(0.6, v_38.Destroy, v_38)
	end

	Sounds.setWindScale(1)

	for index_31, collection_12 in collectionData do
		for index_32, collection_13 in collection_12 do
			index_31[index_32] = collection_13
		end
	end

	table.clear(collectionData)
	DayNight.pause(false)
	Weather.calm(false)
	Ambience.hide(false)
	v_u_5.Enabled = false
	workspace.CurrentCamera.FieldOfView = SwordConfig.Camera.FieldOfView
	flag = false
	text = "Idle"
end

local function pickGiven(flag_19: string) --[[ Line: 1085 ]]
	--[[
	Upvalues:
		[1] = ask
	--]]
	local Error = ask("PickGiven", flag_19)

	if Error.Given == flag_19 then
		return true, nil
	else
		return false, Error.Error
	end
end

local state_table_3 = {
	["StarterCharacter"] = nil,
	["Folder"] = nil,
	["IntroStage"] = nil,
	["Z"] = nil,
	["Model"] = nil,
	["Clone"] = nil,
	["GetDescendants"] = nil,
	["Light"] = nil,
	["Count"] = function() --[[ Line: 1095 ]]
		--[[
		Upvalues:
			[1] = localPlayer
		--]]
		local function number(param_26: string) --[[ Line: 1096 ]]
			--[[
			Upvalues:
				[1] = localPlayer
			--]]
			local v_39 = localPlayer:GetAttribute(param_26)
			return type(v_39) ~= "number" and 0 or v_39
		end

		local flag_20 = localPlayer:GetAttribute("PaidRandomRestricted") == false
		local FreeSpins = localPlayer:GetAttribute("FreeSpins")
		local FreeSpins_2 = type(FreeSpins) ~= "number" and 0 or FreeSpins
		local RenameSpins_2

		if flag_20 then
			local RenameSpins = localPlayer:GetAttribute("RenameSpins")
			RenameSpins_2 = type(RenameSpins) ~= "number" and 0 or RenameSpins
		else
			RenameSpins_2 = 0
		end

		return FreeSpins_2 + RenameSpins_2
	end,
	["Pending"] = function() --[[ Line: 1107 ]]
		--[[
		Upvalues:
			[1] = localPlayer
		--]]
		local PendingFamily = localPlayer:GetAttribute("PendingFamily")

		if type(PendingFamily) == "string" and PendingFamily ~= "" then
			return PendingFamily
		else
			return nil
		end
	end,
	["Roll"] = function(param_27: boolean) --[[ Line: 1111 ]]
		--[[
		Upvalues:
			[1] = ask
		--]]
		local Family = ask("Spin", param_27 and "Again" or nil)
		local Family_2 = Family.Family

		if type(Family_2) == "string" then
			return Family.Family, nil
		else
			return nil, Family.Error
		end
	end,
	["Keep"] = function(param_28) --[[ Line: 1118 ]]
		--[[
		Upvalues:
			[1] = ask
		--]]
		local Family_3 = ask("KeepSpin", param_28)
		local Family_4 = Family_3.Family

		if type(Family_4) == "string" then
			return Family_3.Family, nil
		else
			return nil, Family_3.Error
		end
	end,
	["PendingTen"] = function() --[[ Line: 1126 ]]
		--[[
		Upvalues:
			[1] = localPlayer
		--]]
		local PendingFamilies = localPlayer:GetAttribute("PendingFamilies")

		if type(PendingFamilies) == "string" and PendingFamilies ~= "" then
			return string.split(PendingFamilies, ",")
		else
			return nil
		end
	end,
	["RollTen"] = function(param_29: boolean) --[[ Line: 1130 ]]
		--[[
		Upvalues:
			[1] = ask
		--]]
		local Families = ask("Spin10", param_29 and "Again" or nil)
		local Families_2 = Families.Families

		if type(Families_2) == "table" then
			return Families.Families, nil
		else
			return nil, Families.Error
		end
	end,
	["PendingRolled"] = function() --[[ Line: 1139 ]]
		--[[
		Upvalues:
			[1] = localPlayer
		--]]
		local PendingRolled = localPlayer:GetAttribute("PendingRolled")

		if type(PendingRolled) == "number" and PendingRolled > 0 then
			return PendingRolled
		else
			return nil
		end
	end,
	["RollAll"] = function(param_30: boolean, param_31: number) --[[ Line: 1143 ]]
		--[[
		Upvalues:
			[1] = ask
		--]]
		local Families_3 = ask("SpinAll", {
			["uncover"] = nil,
			["TweenInfo"] = nil,
			["Again"] = param_30,
			["Most"] = param_31
		})
		local Families_4 = Families_3.Families

		if type(Families_4) ~= "table" then
			return nil, nil, Families_3.Error
		end

		local Rolled = Families_3.Rolled

		if type(Rolled) == "number" then
			Rolled = Families_3.Rolled
		else
			Rolled = #Families_3.Families
		end

		return Families_3.Families, Rolled, nil
	end
}

local function lightUp(Glow, flag_21: number) --[[ Line: 1155 ]]
	--[[
	Upvalues:
		[1] = Root
		[2] = WorldModel
		[3] = IntroFigure
		[4] = IntroShade
		[5] = Lighting
		[6] = color_3
		[7] = TweenService
	--]]
	if Root ~= Glow then
		Glow.Rig.Parent = WorldModel
		Root = Glow
		IntroFigure.Enabled = true
		IntroShade.Enabled = true
	end

	for index_33, entryData in {
		{
			Lighting,
			{
				["new"] = nil,
				["Enum"] = nil,
				["Ambient"] = color_3,
				["OutdoorAmbient"] = color_3
			}
		},
		{
			Glow.Rim,
			{
				["EasingDirection"] = 1
			}
		},
		{
			Glow.Key,
			{
				["EasingDirection"] = 0.3
			}
		},
		{
			Glow.Glow,
			{
				["workspace"] = 1,
				["SFX"] = 0.72
			}
		}
	} do
		if flag_21 > 0 then
			local v_40 = entryData[1]
			local v_41 = entryData[2]
			TweenService:Create(v_40, TweenInfo.new(flag_21, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), v_41):Play()
		else
			for index_34, entry_9 in entryData[2] do
				entryData[1][index_34] = entry_9
			end
		end
	end
end

local function savedLook(Look) --[[ Line: 1175 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = Outfits
		[3] = Customise
	--]]
	local Level = localPlayer:GetAttribute("Level")
	return Outfits.clean(Look.Look, type(Level) ~= "number" and 1 or Level, Customise.owned())
end

local function armFigure(Posed, param_32) --[[ Line: 1186 ]]
	--[[
	Upvalues:
		[1] = FigureWeapon
	--]]
	if Posed.Posed then
		FigureWeapon.show(param_32)
	else
		FigureWeapon.arm(Posed.Rig, param_32)
		Posed.Posed = true
	end
end

local function customise(Posed_2, flag_22: boolean) --[[ Line: 1196 ]]
	--[[
	Upvalues:
		[1] = text
		[2] = startMusic
		[3] = lightUp
		[4] = ask
		[5] = Appearance
		[6] = localPlayer
		[7] = Outfits
		[8] = Customise
		[9] = Dress
		[10] = FigureWeapon
		[11] = Intro
		[12] = pickGiven
		[13] = paint
		[14] = state_table_3
		[15] = capturedVar_u_1
	--]]
	text = "Customise"
	startMusic()
	lightUp(Posed_2, 0.8)
	local Colours = ask("Get")
	local Colours_2 = Colours.Colours
	local Colours_3

	if type(Colours_2) == "table" then
		Colours_3 = Colours.Colours
	else
		Colours_3 = Appearance.defaults(localPlayer.UserId)
	end

	local Level_2 = localPlayer:GetAttribute("Level")
	local Level_3 = localPlayer:GetAttribute("Level")
	local v_42 = Outfits.clean(Colours.Look, type(Level_3) ~= "number" and 1 or Level_3, Customise.owned())
	Dress.dress(Posed_2.Rig, v_42)

	if Posed_2.Posed then
		FigureWeapon.show(v_42)
	else
		FigureWeapon.arm(Posed_2.Rig, v_42)
		Posed_2.Posed = true
	end

	local state_table_4 = {
		["lower"] = nil,
		["Name"] = nil,
		["new"] = nil,
		["CharacterMusic"] = nil,
		["Create"] = nil,
		["character menu music"] = nil,
		["SoundId"] = nil,
		[""] = nil,
		["musicId"] = nil,
		["Instance"] = nil,
		["Looped"] = nil
	}
	state_table_4.Family = type(Colours.Family) ~= "string" and "" or Colours.Family
	state_table_4.Given = type(Colours.Given) ~= "string" and "" or Colours.Given
	state_table_4.Colours = Colours_3
	state_table_4.Look = v_42
	state_table_4.Level = type(Level_2) ~= "number" and 1 or Level_2
	local pickGiven_2

	if flag_22 then
		pickGiven_2 = pickGiven
	else
		pickGiven_2 = nil
	end

	state_table_4.PickGiven = pickGiven_2

	local function Preview(self_2, flag_23) --[[ Line: 1213 ]]
		--[[
		Upvalues:
			[1] = paint
			[2] = Posed_2
			[3] = Dress
			[4] = FigureWeapon
		--]]
		paint(Posed_2.Rig, self_2)

		if flag_23 then
			Dress.dress(Posed_2.Rig, flag_23)
			FigureWeapon.show(flag_23)
		end
	end
	state_table_4.Preview = Preview

	local function Save(self_3, flag_24) --[[ Line: 1220 ]]
		--[[
		Upvalues:
			[1] = ask
		--]]
		local Error_2 = ask("Colours", self_3)

		if Error_2.Error then
			return false, Error_2.Error
		end

		if flag_24 then
			Error_2 = ask("Look", flag_24)

			if Error_2.Error then
				return false, Error_2.Error
			end
		end

		return true
	end
	state_table_4.Save = Save

	state_table_4.Back = flag_22
	local state_table_5

	if flag_22 then
		state_table_5 = state_table_3
	else
		state_table_5 = nil
	end

	state_table_4.Spin = state_table_5
	local v_43

	if flag_22 then
		v_43 = nil
	else
		v_43 = capturedVar_u_1
	end

	state_table_4.Note = v_43
	Customise.run(Intro, state_table_4)
end

local function customiseShot(Stand_2, param_33: number) --[[ Line: 1240 ]]
	--[[
	Upvalues:
		[1] = shot
		[2] = NumberValue
		[3] = TweenService
	--]]
	local value_49 = Stand_2.Stand - Vector3.new(0, 0, 3.5)
	shot(value_49 + Vector3.new(0.4, 0.9, -8.5), value_49 + Vector3.new(-1.9, 0.3, 0), param_33)
	TweenService:Create(NumberValue, TweenInfo.new(param_33, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
		["Enum"] = 50
	}):Play()
end

local function firstTime() --[[ Line: 1247 ]]
	--[[
	Upvalues:
		[1] = text
		[2] = enter
		[3] = Appearance
		[4] = localPlayer
		[5] = leave
		[6] = fadeTo
		[7] = Menu
		[8] = flag_2
		[9] = stateTableState
		[10] = NumberValue
		[11] = ask
		[12] = Outfits
		[13] = Customise
		[14] = FigureWeapon
		[15] = poseStage
		[16] = CFrameValue
		[17] = firstInView
		[18] = hammerUntil
		[19] = flag_4
		[20] = silence
		[21] = Sounds
		[22] = Sounds_2
		[23] = TweenService
		[24] = v_u_4
		[25] = Blood
		[26] = color
		[27] = NameRoll
		[28] = Intro
		[29] = pickGiven
		[30] = capturedVar_u_1
		[31] = customise
	--]]
	text = "Starting"
	local FlameLight = enter(Appearance.defaults(localPlayer.UserId))

	if FlameLight == nil then
		leave()
		fadeTo(1, 0.5)
		Menu.play(true)
	else
		local Coals = FlameLight.Coals
		local Target = FlameLight.Target
		flag_2 = true
		stateTableState.Arm.Value = FlameLight.Strike
		stateTableState.Hold.Value = 1
		stateTableState.Facing.Value = 0
		stateTableState.Along.Value = 0
		NumberValue.Value = 60
		local Look_2 = ask("Get")
		local Level_4 = localPlayer:GetAttribute("Level")
		local v_44 = Outfits.clean(Look_2.Look, type(Level_4) ~= "number" and 1 or Level_4, Customise.owned())

		if FlameLight.Posed then
			FigureWeapon.show(v_44)
		else
			FigureWeapon.arm(FlameLight.Rig, v_44)
			FlameLight.Posed = true
		end

		poseStage(FlameLight)
		text = "Flame"
		local v_45 = Coals + Vector3.new(0.3, 0.45, -2.1)
		local v_46 = Coals + Vector3.new(0, 0.5, 0)
		CFrameValue.Value = CFrame.lookAt(v_45, v_46)
		local value_50 = Coals + Vector3.new(-0.8, 1.9, -7)
		local value_51 = Coals + Vector3.new(-1.8, 1.3, 0)
		local value_52 = Target + Vector3.new(1.9, 0.5, -0.9)
		local value_53 = Target + Vector3.new(-0.4, -0.1, 0.9)
		local value_54 = os.clock() + 0.4 + 1.1
		local value_55 = value_54 + 0.2 + 0.9 + 7 + 0.1
		local value_56 = value_55 + firstInView(FlameLight, CFrame.lookAt(value_50, value_51), CFrame.lookAt(value_52, value_53), 60, 55, 2.8)
		hammerUntil(value_54 - 0.6, value_56)
		local v_47 = value_56 - 0.1 - os.clock()
		task.delay(math.max(0, v_47), function() --[[ Line: 1283 ]]
			--[[
			Upvalues:
				[1] = flag_4
				[2] = silence
			--]]
			if flag_4 then
				silence(0.1)
			end
		end)
		task.wait(0.4)
		Sounds.flat(Sounds_2.Respawn, 0.9, 0.02)
		local v_48 = value_54 - os.clock()
		task.wait((math.max(0, v_48)))

		if FlameLight.Fire then
			FlameLight.Fire:ignite()
		end

		FlameLight.FlameLight.Brightness = 8
		local FlameLight_2 = FlameLight.FlameLight
		local easingStyle_3 = Enum.EasingStyle.Quad
		local easingDirection_3 = Enum.EasingDirection.Out
		TweenService:Create(FlameLight_2, TweenInfo.new(1.6, easingStyle_3 or Enum.EasingStyle.Sine, easingDirection_3 or Enum.EasingDirection.InOut), {
			["Angles"] = 0.8
		}):Play()
		Sounds.flat(Sounds_2.Bellows, 0.9, 0.05)
		Sounds.flat(Sounds_2.FurnaceFlame, 0.9, 0.04)
		fadeTo(1, 0.2)
		task.wait(0.9)
		local state_table_6 = {
			["Create"] = nil,
			["Value"] = CFrame.lookAt(value_50, value_51)
		}
		TweenService:Create(CFrameValue, TweenInfo.new(7, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), state_table_6):Play()
		local v_49 = value_55 - os.clock()
		task.wait((math.max(0, v_49)))
		text = "Anvil"
		local state_table_7 = {
			["Create"] = nil,
			["Value"] = CFrame.lookAt(value_52, value_53)
		}
		TweenService:Create(CFrameValue, TweenInfo.new(2.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), state_table_7):Play()
		TweenService:Create(NumberValue, TweenInfo.new(2.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
			["Create"] = 55
		}):Play()
		task.wait(2.9)
		text = "Strike"
		local Arm_2 = stateTableState.Arm
		local easingStyle_4 = Enum.EasingStyle.Quad
		local easingDirection_4 = Enum.EasingDirection.Out
		TweenService:Create(Arm_2, TweenInfo.new(0.7, easingStyle_4 or Enum.EasingStyle.Sine, easingDirection_4 or Enum.EasingDirection.InOut), {
			["Create"] = 2.9
		}):Play()
		task.wait(1)
		local Arm_3 = stateTableState.Arm
		local state_table_8 = {
			["Create"] = nil,
			["Value"] = FlameLight.Strike
		}
		local easingStyle_5 = Enum.EasingStyle.Quad
		local easingDirection_5 = Enum.EasingDirection.In
		TweenService:Create(Arm_3, TweenInfo.new(0.14, easingStyle_5 or Enum.EasingStyle.Sine, easingDirection_5 or Enum.EasingDirection.InOut), state_table_8):Play()
		task.wait(0.14)
		v_u_4.BackgroundTransparency = 0
		local easingStyle_6 = Enum.EasingStyle.Quad
		local easingDirection_6 = Enum.EasingDirection.Out
		TweenService:Create(v_u_4, TweenInfo.new(1.1, easingStyle_6 or Enum.EasingStyle.Sine, easingDirection_6 or Enum.EasingDirection.InOut), {
			["abs"] = 1
		}):Play()
		Blood.spray(Target, Vector3.new(0, 1, 0), 26, 16, {
			["TangThick"] = nil,
			["Blade1"] = 0.09,
			["BasePart"] = 0.5,
			["sizeOf"] = 0.5,
			["destroy"] = nil,
			["Arena"] = false,
			["Color"] = color,
			["Material"] = Enum.Material.Neon
		})
		Sounds.flat(Sounds_2.AnvilGreat, 1, 0.03)
		local Stand_3 = FlameLight.Stand
		local v_50 = Stand_3 + Vector3.new(2.8, 1.6, 0.4)
		local v_51 = Target + Vector3.new(0, 0.6, 1.5)
		local easingStyle_7 = Enum.EasingStyle.Quad
		local easingDirection_7 = Enum.EasingDirection.Out
		local state_table_9 = {
			["Create"] = nil,
			["Value"] = CFrame.lookAt(v_50, v_51)
		}
		TweenService:Create(CFrameValue, TweenInfo.new(1.1, easingStyle_7 or Enum.EasingStyle.Sine, easingDirection_7 or Enum.EasingDirection.InOut), state_table_9):Play()
		task.wait(1.1)
		local value_57 = Stand_3.X - Coals.X
		local value_58 = Stand_3.Z - Coals.Z
		local value_59 = Stand_3 + Vector3.new(value_57, 0, value_58).Unit * 9 + Vector3.new(0, 1, 0)
		local v_52 = value_59 + CFrame.fromAxisAngle(Vector3.new(0, 1, 0), -0.4188790204786391):VectorToWorldSpace((Coals + Vector3.new(0, 0.9, 0) - value_59).Unit) * 10
		local state_table_10 = {
			["Create"] = nil,
			["Value"] = CFrame.lookAt(value_59, v_52)
		}
		TweenService:Create(CFrameValue, TweenInfo.new(2.4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), state_table_10):Play()
		TweenService:Create(NumberValue, TweenInfo.new(2.4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
			["Create"] = 60
		}):Play()
		task.wait(2.4)
		text = "Roll"
		local Family_5 = ask("Roll")
		local Given = localPlayer:GetAttribute("Given")
		NameRoll.run(Intro, type(Family_5.Family) ~= "string" and "" or Family_5.Family, type(Given) ~= "string" and "" or Given, pickGiven, capturedVar_u_1)
		text = "Walk"
		flag_2 = false
		TweenService:Create(stateTableState.Arm, TweenInfo.new(0.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
			["Create"] = 0.12
		}):Play()
		TweenService:Create(stateTableState.Hold, TweenInfo.new(0.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
			["Create"] = 0
		}):Play()
		task.wait(0.5)
		TweenService:Create(stateTableState.Facing, TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
			["Create"] = math.pi
		}):Play()
		task.wait(0.9)
		local Along = stateTableState.Along
		local easingStyle_8 = Enum.EasingStyle.Sine
		local easingDirection_8 = Enum.EasingDirection.InOut
		TweenService:Create(Along, TweenInfo.new(2.4, easingStyle_8 or Enum.EasingStyle.Sine, easingDirection_8 or Enum.EasingDirection.InOut), {
			["Create"] = 3.5
		}):Play()
		TweenService:Create(FlameLight.Key, TweenInfo.new(2.4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
			["Angles"] = 1
		}):Play()
		local value_60 = FlameLight.Stand - Vector3.new(0, 0, 3.5)
		local v_53 = value_60 + Vector3.new(0.4, 0.9, -8.5)
		local v_54 = value_60 + Vector3.new(-1.9, 0.3, 0)
		local state_table_11 = {
			["Create"] = nil,
			["Value"] = CFrame.lookAt(v_53, v_54)
		}
		TweenService:Create(CFrameValue, TweenInfo.new(2.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), state_table_11):Play()
		TweenService:Create(NumberValue, TweenInfo.new(2.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
			["Create"] = 50
		}):Play()
		task.wait(2.6)
		customise(FlameLight, false)
		text = "Leaving"
		fadeTo(0, 0.8)
		leave()
		Menu.play(true)
		task.wait(1.2)
		fadeTo(1, 0.8)
	end
end

local function editor() --[[ Line: 1374 ]]
	--[[
	Upvalues:
		[1] = text
		[2] = capturedVar_u_6
		[3] = Loading
		[4] = ask
		[5] = enter
		[6] = Appearance
		[7] = localPlayer
		[8] = leave
		[9] = fadeTo
		[10] = Menu
		[11] = flag_2
		[12] = stateTableState
		[13] = Outfits
		[14] = Customise
		[15] = FigureWeapon
		[16] = hammerFrames
		[17] = armFrame
		[18] = lightUp
		[19] = CFrameValue
		[20] = NumberValue
		[21] = TweenService
		[22] = poseStage
		[23] = customise
	--]]
	text = "Starting"
	capturedVar_u_6 = Loading.cover()
	local Colours_4 = ask("Get")
	local v_55 = Colours_4.Colours

	if type(v_55) == "table" then
		v_55 = Colours_4.Colours
	else
		v_55 = Appearance.defaults(localPlayer.UserId)
	end

	local FlameLight_3 = enter(v_55)

	if FlameLight_3 == nil then
		leave()
		fadeTo(1, 0.5)
		Menu.setOpen(true)
	else
		flag_2 = false
		stateTableState.Arm.Value = 0.12
		stateTableState.Hold.Value = 0
		stateTableState.Facing.Value = math.pi
		stateTableState.Along.Value = 3.5
		v_55 = localPlayer:GetAttribute("Level")
		local flag_25 = Outfits.clean(Colours_4.Look, type(v_55) ~= "number" and 1 or v_55, Customise.owned())

		if FlameLight_3.Posed then
			FigureWeapon.show(flag_25)
		else
			FigureWeapon.arm(FlameLight_3.Rig, flag_25)
			FlameLight_3.Posed = true
		end

		flag_25, v_55 = hammerFrames(FlameLight_3, CFrame.new(FlameLight_3.Stand - Vector3.new(0, 0, 0)) * CFrame.Angles(0, math.pi, 0) * armFrame(FlameLight_3, 1, FlameLight_3.Strike))
		FlameLight_3.Hammer.Head.CFrame = flag_25
		FlameLight_3.Hammer.Handle.CFrame = v_55

		if FlameLight_3.Fire then
			FlameLight_3.Fire:setLevel(1)
		end

		FlameLight_3.FlameLight.Brightness = 0.8
		FlameLight_3.Key.Brightness = 1
		lightUp(FlameLight_3, 0)
		local value_61 = FlameLight_3.Stand - Vector3.new(0, 0, 3.5)
		flag_25 = value_61 + Vector3.new(0.4, 0.9, -8.5)
		Colours_4 = value_61 + Vector3.new(-1.9, 0.3, 0)
		CFrameValue.Value = CFrame.lookAt(flag_25, Colours_4)
		TweenService:Create(NumberValue, TweenInfo.new(0, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
			["rbxassetid://"] = 50
		}):Play()
		poseStage(FlameLight_3)
		fadeTo(1, 0)
		flag_25 = capturedVar_u_6
		capturedVar_u_6 = nil

		if flag_25 then
			flag_25(nil)
		end

		customise(FlameLight_3, true)
		fadeTo(0, 0.6)
		leave()
		Menu.setOpen(true)
		fadeTo(1, 0.6)
	end
end

local function run(param_34: (...any) -> ...any) --[[ Line: 1416 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = leave
		[3] = Black
		[4] = UIState
		[5] = Menu
	--]]
	if not flag then
		task.spawn(function() --[[ Line: 1420 ]]
			--[[
			Upvalues:
				[1] = param_34
				[2] = leave
				[3] = Black
				[4] = UIState
				[5] = Menu
			--]]
			local v_56, v_57 = pcall(param_34)

			if not v_56 then
				warn("[Intro] " .. tostring(v_57))
				local v_58
				v_56, v_58 = pcall(leave)

				if not v_56 then
					warn("[Intro] " .. tostring(v_58))
				end

				Black.BackgroundTransparency = 1

				if not UIState.Playing then
					Menu.setOpen(true)
				end
			end
		end)
	end
end

local function beforePlay(param_35: boolean) --[[ Line: 1439 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = localPlayer
		[3] = firstTime
		[4] = Menu
		[5] = leave
		[6] = Black
		[7] = UIState
	--]]
	if flag then
		return true
	end

	if localPlayer:GetAttribute("Loaded") ~= true then
		local function capturedVar_u_59() --[[ Line: 1445 ]]
			--[[
			Upvalues:
				[1] = localPlayer
				[2] = flag
				[3] = firstTime
				[4] = Menu
				[5] = param_35
			--]]
			local value_62 = os.clock()

			while localPlayer:GetAttribute("Loaded") ~= true and os.clock() - value_62 < 20 do
				task.wait(0.2)
			end

			if (localPlayer:GetAttribute("Family") or "") == "" and localPlayer:GetAttribute("Loaded") == true then
				flag = false
				firstTime()
			else
				Menu.play(param_35)
			end
		end

		if not flag then
			task.spawn(function() --[[ Line: 1420 ]]
				--[[
				Upvalues:
					[1] = capturedVar_u_59
					[2] = leave
					[3] = Black
					[4] = UIState
					[5] = Menu
				--]]
				local leave_2, v_60 = pcall(capturedVar_u_59)

				if not leave_2 then
					warn("[Intro] " .. tostring(v_60))
					local v_61
					leave_2, v_61 = pcall(leave)

					if not leave_2 then
						warn("[Intro] " .. tostring(v_61))
					end

					Black.BackgroundTransparency = 1

					if not UIState.Playing then
						Menu.setOpen(true)
					end
				end
			end)
		end

		return true
	end

	if (localPlayer:GetAttribute("Family") or "") ~= "" then
		return false
	end

	local firstTime_2 = firstTime

	if not flag then
		task.spawn(function() --[[ Line: 1420 ]]
			--[[
			Upvalues:
				[1] = firstTime_2
				[2] = leave
				[3] = Black
				[4] = UIState
				[5] = Menu
			--]]
			local v_62, v_63 = pcall(firstTime_2)

			if not v_62 then
				warn("[Intro] " .. tostring(v_63))
				local v_64
				v_62, v_64 = pcall(leave)

				if not v_62 then
					warn("[Intro] " .. tostring(v_64))
				end

				Black.BackgroundTransparency = 1

				if not UIState.Playing then
					Menu.setOpen(true)
				end
			end
		end)
	end

	return true
end

local function preload() --[[ Line: 1470 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = buildStage
		[3] = Appearance
		[4] = localPlayer
		[5] = ContentProvider
		[6] = ForgeStyle
		[7] = TextService
	--]]
	if not flag then
		local GetTextBoundsParams = buildStage(Appearance.defaults(localPlayer.UserId))
		local _, v_65

		if GetTextBoundsParams then
			v_65 = { GetTextBoundsParams.Folder }
			pcall(ContentProvider.PreloadAsync, ContentProvider, v_65)

			if not flag then
				GetTextBoundsParams.Folder:Destroy()
			end
		end

		for index_35, entry_10 in {
			ForgeStyle.TITLE,
			ForgeStyle.BODY,
			ForgeStyle.LABEL,
			ForgeStyle.NUMBERS
		} do
			GetTextBoundsParams = Instance.new("GetTextBoundsParams")
			GetTextBoundsParams.Text = "Yokoyama 0123"
			GetTextBoundsParams.Font = entry_10
			GetTextBoundsParams.Size = 20
			pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams)
		end
	end
end
v_2.preload = preload

local function start() --[[ Line: 1490 ]]
	--[[
	Upvalues:
		[1] = Intro
		[2] = ScreenScale
		[3] = IntroFigure
		[4] = v_u_3
		[5] = color_6
		[6] = color_7
		[7] = camera
		[8] = WorldModel
		[9] = localPlayer
		[10] = IntroShade
		[11] = UserInputService
		[12] = Root
		[13] = UserInputType
		[14] = amount
		[15] = flag_3
		[16] = Black
		[17] = v_u_4
		[18] = v_u_5
		[19] = Lighting
		[20] = Menu
		[21] = beforePlay
		[22] = editor
		[23] = flag
		[24] = leave
		[25] = UIState
		[26] = RunService
		[27] = firstTime
		[28] = NameRoll
		[29] = text
		[30] = Customise
		[31] = FirstNamePicker
		[32] = FigureWeapon
		[33] = ReplicatedStorage
	--]]
	Intro = Instance.new("ScreenGui")
	Intro.Name = "Intro"
	Intro.ResetOnSpawn = false
	Intro.IgnoreGuiInset = true
	Intro.ClipToDeviceSafeArea = false
	Intro.DisplayOrder = 20
	Intro.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	ScreenScale.apply(Intro, 660)
	IntroFigure = Instance.new("ScreenGui")
	IntroFigure.Name = "IntroFigure"
	IntroFigure.ResetOnSpawn = false
	IntroFigure.IgnoreGuiInset = true
	IntroFigure.DisplayOrder = Intro.DisplayOrder - 1
	IntroFigure.Enabled = false
	v_u_3 = Instance.new("ViewportFrame")
	v_u_3.Name = "Figure"
	v_u_3.Size = UDim2.fromScale(1, 1)
	v_u_3.BackgroundTransparency = 1
	v_u_3.Ambient = color_6
	v_u_3.LightColor = color_7
	v_u_3.Parent = IntroFigure
	camera = Instance.new("Camera")
	camera.Parent = v_u_3
	v_u_3.CurrentCamera = camera
	WorldModel = Instance.new("WorldModel")
	WorldModel.Parent = v_u_3
	IntroFigure.Parent = localPlayer:WaitForChild("PlayerGui")
	IntroShade = Instance.new("ScreenGui")
	IntroShade.Name = "IntroShade"
	IntroShade.ResetOnSpawn = false
	IntroShade.IgnoreGuiInset = true
	IntroShade.DisplayOrder = IntroFigure.DisplayOrder - 1
	IntroShade.Enabled = false
	local frame = Instance.new("Frame")
	frame.BackgroundColor3 = Color3.new(0, 0, 0)
	frame.BorderSizePixel = 0
	frame.Size = UDim2.fromScale(1, 1)
	local uiStyle = Instance.new("UIGradient")
	uiStyle.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1),
		NumberSequenceKeypoint.new(0.4, 1),
		NumberSequenceKeypoint.new(0.6, 0.35),
		NumberSequenceKeypoint.new(1, 0.35)
	})
	uiStyle.Parent = frame
	frame.Parent = IntroShade
	IntroShade.Parent = localPlayer:WaitForChild("PlayerGui")
	UserInputService.InputBegan:Connect(function(input, flag_26) --[[ Line: 1542 ]]
		--[[
		Upvalues:
			[1] = Root
			[2] = UserInputType
			[3] = Intro
			[4] = amount
		--]]
		local v_66 = input.UserInputType

		if flag_26 or (Root == nil or (UserInputType or v_66 ~= Enum.UserInputType.MouseButton1 and v_66 ~= Enum.UserInputType.Touch)) then
			return
		else
			v_66 = Intro:FindFirstChild("Customise")

			if not v_66 or (not v_66:IsA("GuiObject") or input.Position.X < v_66.AbsolutePosition.X) then
				UserInputType = input
				local X_3 = input.Position.X
			end
		end
	end)
	UserInputService.InputChanged:Connect(function(delta) --[[ Line: 1553 ]]
		--[[
		Upvalues:
			[1] = UserInputType
			[2] = flag_3
			[3] = amount
		--]]
		if UserInputType ~= nil then
			local flag_27 = v_5.UserInputType == Enum.UserInputType.MouseButton1

			if flag_27 and delta.UserInputType == Enum.UserInputType.MouseMovement or not flag_27 and delta == v_5 then
				flag_3 = flag_3 + (delta.Position.X - amount) * 0.01
				local X_4 = delta.Position.X
			end
		end
	end)
	UserInputService.InputEnded:Connect(function(input_2) --[[ Line: 1564 ]]
		--[[
		Upvalues:
			[1] = UserInputType
		--]]
		local UserInputType_2 = UserInputType

		if UserInputType_2 and (input_2 == UserInputType_2 or UserInputType_2.UserInputType == Enum.UserInputType.MouseButton1 and input_2.UserInputType == Enum.UserInputType.MouseButton1) then
			UserInputType = nil
		end
	end)
	Black = Instance.new("Frame")
	Black.Name = "Black"
	Black.BackgroundColor3 = Color3.new(0, 0, 0)
	Black.BackgroundTransparency = 1
	Black.BorderSizePixel = 0
	Black.Size = UDim2.fromScale(2, 2)
	Black.Position = UDim2.fromScale(-0.5, -0.5)
	Black.ZIndex = 10
	Black.Parent = Intro
	v_u_4 = Black:Clone()
	v_u_4.Name = "Flash"
	v_u_4.BackgroundColor3 = Color3.new(1, 1, 1)
	v_u_4.ZIndex = 11
	v_u_4.Parent = Intro
	Intro.Parent = localPlayer:WaitForChild("PlayerGui")
	v_u_5 = Instance.new("ColorCorrectionEffect")
	v_u_5.Name = "IntroGrade"
	v_u_5.Enabled = false
	v_u_5.Parent = Lighting
	Menu.onBeforePlay(beforePlay)
	Menu.onCharacter(function() --[[ Line: 1592 ]]
		--[[
		Upvalues:
			[1] = editor
			[2] = flag
			[3] = leave
			[4] = Black
			[5] = UIState
			[6] = Menu
		--]]
		local editor_2 = editor

		if not flag then
			task.spawn(function() --[[ Line: 1420 ]]
				--[[
				Upvalues:
					[1] = editor_2
					[2] = leave
					[3] = Black
					[4] = UIState
					[5] = Menu
				--]]
				local v_67, v_68 = pcall(editor_2)

				if not v_67 then
					warn("[Intro] " .. tostring(v_68))
					local v_69
					v_67, v_69 = pcall(leave)

					if not v_67 then
						warn("[Intro] " .. tostring(v_69))
					end

					Black.BackgroundTransparency = 1

					if not UIState.Playing then
						Menu.setOpen(true)
					end
				end
			end)
		end
	end)

	if RunService:IsStudio() then
		local StudioIntroInput = Instance.new("BindableFunction")
		StudioIntroInput.Name = "StudioIntroInput"

		local function OnInvoke(self_4: string, flag_28) --[[ Line: 1599 ]]
			--[[
			Upvalues:
				[1] = Menu
				[2] = firstTime
				[3] = flag
				[4] = leave
				[5] = Black
				[6] = UIState
				[7] = editor
				[8] = NameRoll
				[9] = text
				[10] = Customise
				[11] = FirstNamePicker
				[12] = flag_3
				[13] = FigureWeapon
			--]]
			if self_4 == "Run" then
				Menu.setOpen(false)
				local firstTime_3 = firstTime

				if not flag then
					task.spawn(function() --[[ Line: 1420 ]]
						--[[
						Upvalues:
							[1] = firstTime_3
							[2] = leave
							[3] = Black
							[4] = UIState
							[5] = Menu
						--]]
						local v_70, v_71 = pcall(firstTime_3)

						if not v_70 then
							warn("[Intro] " .. tostring(v_71))
							local v_72
							v_70, v_72 = pcall(leave)

							if not v_70 then
								warn("[Intro] " .. tostring(v_72))
							end

							Black.BackgroundTransparency = 1

							if not UIState.Playing then
								Menu.setOpen(true)
							end
						end
					end)
				end
			elseif self_4 == "Character" then
				Menu.setOpen(false)
				local editor_3 = editor

				if not flag then
					task.spawn(function() --[[ Line: 1420 ]]
						--[[
						Upvalues:
							[1] = editor_3
							[2] = leave
							[3] = Black
							[4] = UIState
							[5] = Menu
						--]]
						local v_73, v_74 = pcall(editor_3)

						if not v_73 then
							warn("[Intro] " .. tostring(v_74))
							local v_75
							v_73, v_75 = pcall(leave)

							if not v_73 then
								warn("[Intro] " .. tostring(v_75))
							end

							Black.BackgroundTransparency = 1

							if not UIState.Playing then
								Menu.setOpen(true)
							end
						end
					end)
				end
			elseif self_4 == "Confirm" then
				task.spawn(NameRoll.studioPress, self_4)
			else
				if self_4 == "Given" then
					return {
						["Create"] = nil,
						["Play"] = nil,
						["InOut"] = nil,
						["Where"] = text,
						["Page"] = Customise.page(),
						["Given"] = FirstNamePicker.studio(flag_28)
					}
				end

				if self_4 == "Done" then
					task.spawn(Customise.studioDone)
				elseif self_4 == "Back" then
					task.spawn(Customise.studioBack)
				elseif self_4 == "Spin" then
					Customise.studioSpin("Spin")
				elseif self_4 == "KeepNew" or self_4 == "KeepOld" then
					task.spawn(Customise.studioSpin, self_4 == "KeepNew" and "New" or "Old")
				elseif self_4 == "SpinTen" then
					Customise.studioSpin("Ten")
				elseif self_4 == "SpinAll" then
					Customise.studioSpin("All")
				elseif self_4 == "Pick" then
					task.spawn(Customise.studioSpin, "Pick" .. tostring(flag_28))
				elseif self_4 == "Page" then
					Customise.studioPage(flag_28)
				elseif self_4 == "Tab" then
					Customise.studioTab(flag_28)
				elseif self_4 == "Tile" then
					Customise.studioTile(flag_28)
				elseif self_4 == "Turn" and type(flag_28) == "number" then
					flag_3 = flag_28
				elseif self_4 == "Figure" then
					if flag_28 == "Ready" or flag_28 == "LetGo" then
						FigureWeapon.setReady(flag_28 == "Ready")
					elseif flag_28 == "Still" or flag_28 == "Posed" then
						FigureWeapon.setPosed(flag_28 == "Posed")
					end

					return FigureWeapon.state()
				end
			end

			return {
				["Create"] = nil,
				["type"] = nil,
				["Play"] = nil,
				["delay"] = nil,
				["Where"] = text,
				["Active"] = flag,
				["Page"] = Customise.page(),
				["Turn"] = flag_3
			}
		end
		StudioIntroInput.OnInvoke = OnInvoke

		StudioIntroInput.Parent = ReplicatedStorage
	end
end
v_2.start = start

return v_2
