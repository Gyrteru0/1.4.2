-- [[ game.StarterPlayer.StarterPlayerScripts.Client.Forge ]]
-- Decompiled with x2125.xyz
local CollectionService = game:GetService("CollectionService")
local GuiService = game:GetService("GuiService")
local Players = game:GetService("Players")
local ProximityPromptService = game:GetService("ProximityPromptService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TextService = game:GetService("TextService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local Await = require(script.Parent.Await)
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Body = require(Shared.Body)
local DrawStyles = require(Shared.DrawStyles)
local Economy = require(Shared.Economy)
local Forging = require(Shared.Forging)
local Lang = require(Shared.Lang)
local SwordConfig = require(Shared.SwordConfig)
local Weapons = require(Shared.Weapons)
local BladeBlood = require(script.Parent.BladeBlood)
local Blood = require(script.Parent.Blood)
local CameraLock = require(script.Parent.CameraLock)
local BodyLooks = require(script.Parent.BodyLooks)
local ConfirmBox = require(script.Parent.ConfirmBox)
local ForgeHilt = require(script.Parent.ForgeHilt)
local FurnaceFire = require(script.Parent.FurnaceFire)
local ForgePreview = require(script.Parent.ForgePreview)
local Hud = require(script.Parent.Hud)
local InputMode = require(script.Parent.InputMode)
local Gamepad = require(script.Parent.Gamepad)
local PadGlyph = require(script.Parent.PadGlyph)
local Intro = require(script.Parent.Intro)
local Language = require(script.Parent.Language)
local Menu = require(script.Parent.Menu)
local MenuScroll = require(script.Parent.MenuScroll)
local ScreenScale = require(script.Parent.ScreenScale)
local Sounds = require(script.Parent.Sounds)
local UIState = require(script.Parent.UIState)
local Weather = require(script.Parent.Weather)
local mark = Lang.mark
local t = Language.t
local Heat = Forging.Heat
local Strike = Forging.Strike
local Sounds_2 = SwordConfig.Sounds
local color = Color3.fromRGB(26, 24, 22)
local color_2 = Color3.fromRGB(245, 242, 235)
local color_3 = Color3.fromRGB(255, 214, 120)
local font = Font.new("rbxasset://fonts/families/JosefinSans.json", Enum.FontWeight.Light)
local font_2 = Font.new("rbxasset://fonts/families/JosefinSans.json", Enum.FontWeight.Regular)
local color_4 = Color3.fromRGB(188, 34, 40)
local capturedVar_u_1 = color_2:Lerp(color, 0.35)
local color_5 = Color3.fromRGB(235, 90, 86)
local font_3 = Font.new("rbxasset://fonts/families/JosefinSans.json", Enum.FontWeight.SemiBold)
local entry = {
	{ 0.3, Color3.fromRGB(110, 22, 12) },
	{ 0.55, Color3.fromRGB(205, 45, 16) },
	{ 0.75, Color3.fromRGB(255, 122, 32) },
	{ 0.95, Color3.fromRGB(255, 220, 130) }
}
local localPlayer = Players.LocalPlayer
local enterTable = {}
local text = "Off"
local flag = nil
local furnaceFire = nil
local Forge = nil
local Name = nil
local KatanaLooks = {}
local flag_2 = nil
local flag_3 = nil
local flag_4 = nil
local param = 0
local amount = 0
local amount_2 = 8
local amount_3 = 0
local flag_5 = 0
local amount_4 = 0
local amount_5 = 0
local amount_6 = 3
local flag_6 = true
local flag_7 = true
local flag_8 = false
local flag_9 = false
local amount_7 = 0.5
local flag_10 = nil
local color_6 = nil
local Y = nil
local X = nil
local UserInputType = nil
local TouchControlsEnabled = nil
local flag_11 = false
local text_2 = ""
local KatanaForge = nil
local Work = nil
local gui = nil
local capturedVar_u_2 = nil
local capturedVar_u_3 = nil
local entryTable = {}
local text_3 = ""
local capturedVar_u_4 = nil
local capturedVar_u_5 = nil
local v_u_6 = nil
local WeaponSkins = nil
local frame = nil
local frame_2 = nil
local frame_3 = nil
local label = nil
local Menu_2 = nil
local flag_12 = nil
local uiStyle = nil
local UpgradeTable = {}
local Action_2 = nil
local collection = {}
local param_2 = nil
local startForging = nil
local amount_8 = 0
local entryState = {}
local text_4 = "Katana"
local flag_13 = false
local KatanaLook = nil
local value = nil
local flag_14 = nil
local Stage = nil
local entryData = {}
local flag_15 = nil
local collectionTable = {}
local amount_9 = 0

local function part(param_3: string) --[[ Line: 386 ]]
	--[[
	Upvalues:
		[1] = flag
	--]]
	local flag_16 = flag

	if flag_16 then
		flag_16 = flag:FindFirstChild(param_3)
	end

	if flag_16 and flag_16:IsA("BasePart") then
		return flag_16
	else
		return nil
	end
end

local function bladeLength() --[[ Line: 393 ]]
	--[[
	Upvalues:
		[1] = value
		[2] = Body
		[3] = localPlayer
	--]]
	return value or Body.bladeLength(localPlayer.Character)
end

local function holdStill(param_4: boolean) --[[ Line: 400 ]]
	--[[
	Upvalues:
		[1] = localPlayer
	--]]
	local character = localPlayer.Character
	local v_7

	if character then
		v_7 = character:FindFirstChild("HumanoidRootPart")
	else
		v_7 = character
	end

	if v_7 then
		v_7.Anchored = param_4
	end

	if character then
		for index, entry_2 in character:GetDescendants() do
			if not (entry_2:IsA("BasePart") or entry_2:IsA("Decal")) then
				continue
			end

			entry_2.LocalTransparencyModifier = param_4 and 1 or 0
		end
	end
end

local function showHint(flag_17: string, flag_18) --[[ Line: 419 ]]
	--[[
	Upvalues:
		[1] = v_u_6
		[2] = Language
		[3] = capturedVar_u_5
	--]]
	if flag_17 ~= v_u_6 or flag_18 ~= nil then
		v_u_6 = flag_17
		Language.bind(capturedVar_u_5, flag_17, flag_18)
	end
end

local function say(param_5: string, flag_19: string, flag_20) --[[ Line: 428 ]]
	--[[
	Upvalues:
		[1] = Language
		[2] = capturedVar_u_4
		[3] = v_u_6
		[4] = capturedVar_u_5
	--]]
	Language.bind(capturedVar_u_4, param_5)

	if flag_19 ~= nil or flag_20 ~= nil then
		v_u_6 = flag_19
		Language.bind(capturedVar_u_5, flag_19, flag_20)
	end
end

local function byInput(param_6: string, param_7: string, flag_21: string?) --[[ Line: 440 ]]
	--[[
	Upvalues:
		[1] = InputMode
	--]]
	if flag_21 and InputMode.isGamepad() then
		return flag_21
	elseif InputMode.isTouch() then
		return param_7
	else
		return param_6
	end
end

local function padArgs() --[[ Line: 451 ]]
	--[[
	Upvalues:
		[1] = InputMode
		[2] = PadGlyph
	--]]
	return InputMode.isGamepad() and {
		["FindFirstChild"] = nil,
		["BasePart"] = nil,
		["IsA"] = nil,
		["part"] = nil,
		["lt"] = PadGlyph.token("ButtonL2"),
		["rt"] = PadGlyph.token("ButtonR2"),
		["b"] = PadGlyph.token("ButtonB"),
		["y"] = PadGlyph.token("ButtonY")
	} or nil
end

local state_table = {
	["Q   leave        R   back to the fire"] = mark("{b}   leave        {y}   back to the fire"),
	["Q   leave"] = mark("{b}   leave")
}

local function keysNow() --[[ Line: 468 ]]
	--[[
	Upvalues:
		[1] = state_table
		[2] = text_3
		[3] = InputMode
		[4] = t
		[5] = padArgs
	--]]
	local flag_22 = state_table[text_3]

	if flag_22 and InputMode.isGamepad() then
		return t(flag_22, (padArgs()))
	end

	flag_22 = t(text_3)
	return InputMode.isTouch() and "" or flag_22
end

local function showKeys(param_8: string) --[[ Line: 476 ]]
	--[[
	Upvalues:
		[1] = text_3
		[2] = label
		[3] = state_table
		[4] = InputMode
		[5] = t
		[6] = padArgs
	--]]
	local label_2 = label
	local flag_23 = state_table[param_8]
	local flag_24

	if flag_23 and InputMode.isGamepad() then
		flag_24 = t(flag_23, (padArgs()))
	else
		flag_23 = t(text_3)
		flag_24 = InputMode.isTouch() and "" or flag_23
	end

	label_2.Text = flag_24
end

local function pointer() --[[ Line: 484 ]]
	--[[
	Upvalues:
		[1] = UserInputType
		[2] = GuiService
		[3] = InputMode
	--]]
	if UserInputType then
		return Vector2.new(v_1.Position.X, v_1.Position.Y) + GuiService:GetGuiInset()
	else
		return InputMode.pointer()
	end
end

local function grabReach() --[[ Line: 494 ]]
	--[[
	Upvalues:
		[1] = InputMode
		[2] = ScreenScale
	--]]
	return (InputMode.isTouch() and 90 or 60) * ScreenScale.get()
end

local function robloxTouchControls(flag_25: boolean) --[[ Line: 502 ]]
	--[[
	Upvalues:
		[1] = TouchControlsEnabled
		[2] = GuiService
	--]]
	if flag_25 then
		if TouchControlsEnabled ~= nil then
			TouchControlsEnabled = nil
			GuiService.TouchControlsEnabled = v_2
			return
		end
	elseif TouchControlsEnabled == nil then
		TouchControlsEnabled = GuiService.TouchControlsEnabled
		GuiService.TouchControlsEnabled = false
	end
end

local function touchButtons() --[[ Line: 517 ]]
	--[[
	Upvalues:
		[1] = InputMode
		[2] = UIState
		[3] = gui
		[4] = capturedVar_u_2
		[5] = text
		[6] = capturedVar_u_3
		[7] = param
		[8] = Heat
		[9] = GuiService
		[10] = ScreenScale
	--]]
	local flag_26 = InputMode.isTouch()

	if flag_26 then
		flag_26 = not UIState.MenuOpen
	end

	gui.Visible = flag_26
	local v_8 = capturedVar_u_2

	if flag_26 then
		local flag_27 = text == "Strike"
	else
		local flag_27 = flag_26
	end

	v_8.Visible = flag_27
	local flag_27 = capturedVar_u_3

	if flag_26 then
		if text == "Heat" then
			flag_26 = param >= Heat.Working
		else
			flag_26 = false
		end
	end

	flag_27.Visible = flag_26
	gui.Position = UDim2.new(1, -16, 0, GuiService:GetGuiInset().Y / ScreenScale.get() + 12)
end

local function drawDots() --[[ Line: 526 ]]
	--[[
	Upvalues:
		[1] = frame_3
		[2] = amount_2
		[3] = color_2
		[4] = amount
	--]]
	for index_2, entry_3 in frame_3:GetChildren() do
		if not entry_3:IsA("Frame") then
			continue
		end

		entry_3:Destroy()
	end

	for index_3 = 1, amount_2 do
		local frame_4 = Instance.new("Frame")
		frame_4.Size = UDim2.fromOffset(9, 9)
		frame_4.BorderSizePixel = 0
		frame_4.BackgroundColor3 = color_2
		frame_4.BackgroundTransparency = index_3 <= amount and 0 or 0.7
		frame_4.LayoutOrder = index_3
		frame_4.Parent = frame_3
	end
end

local function glowColor(param_9: userdata, value_2: number) --[[ Line: 544 ]]
	--[[
	Upvalues:
		[1] = entry
	--]]
	if value_2 < entry[1][1] then
		return param_9:Lerp(entry[1][2], value_2 / entry[1][1]), false
	end

	for index_4 = 1, #entry - 1 do
		local entry_4 = entry[index_4]
		local entry_5 = entry[index_4 + 1]

		if value_2 > entry_5[1] then
			continue
		end

		return entry_4[2]:Lerp(entry_5[2], (value_2 - entry_4[1]) / (entry_5[1] - entry_4[1])), true
	end

	return entry[#entry][2], true
end

local function paintSteel(collection_2, param_10: number) --[[ Line: 558 ]]
	--[[
	Upvalues:
		[1] = glowColor
	--]]
	for index_5, collection_3 in collection_2 do
		local part_2, v_9 = glowColor(collection_3.Color, param_10)
		collection_3.Part.Color = part_2
		part_2 = collection_3.Part

		if v_9 then
			v_9 = Enum.Material.Neon
		else
			v_9 = collection_3.Material
		end

		part_2.Material = v_9
	end
end

local function paintBlade() --[[ Line: 566 ]]
	--[[
	Upvalues:
		[1] = paintSteel
		[2] = KatanaLooks
		[3] = param
	--]]
	paintSteel(KatanaLooks, param)
end

local function moveCopy(Parent: userdata?, value_3: Vector2, value_4: number?) --[[ Line: 572 ]]
	--[[
	Upvalues:
		[1] = Body
		[2] = RunService
	--]]
	if Parent ~= nil then
		local v_10 = value_3 * Body.HANDLE_OFFSET

		if value_4 and value_4 > 0 then
			local v_11 = Parent:GetPivot()
			local value_5 = os.clock()

			while os.clock() - value_5 < value_4 and Parent.Parent do
				Parent:PivotTo(v_11:Lerp(v_10, 1 - (1 - (os.clock() - value_5) / value_4) ^ 2))
				RunService.RenderStepped:Wait()
			end
		end

		if Parent.Parent then
			Parent:PivotTo(v_10)
		end
	end
end

local function placeBlade(param_11: Vector2, param_12: number?) --[[ Line: 592 ]]
	--[[
	Upvalues:
		[1] = moveCopy
		[2] = Name
	--]]
	moveCopy(Name, param_11, param_12)
end

local function anvilGrip() --[[ Line: 597 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = SwordConfig
		[3] = value
		[4] = Body
		[5] = localPlayer
	--]]
	local Anvil = flag

	if Anvil then
		Anvil = flag:FindFirstChild("Anvil")
	end

	if not (Anvil and Anvil:IsA("BasePart")) then
		Anvil = nil
	end

	local position = Anvil.Position
	local value_6 = Anvil.Size.Y / 2 + 0.03
	Anvil = position + Vector3.new(0, value_6, 0)
	value_6 = SwordConfig.Blade.GuardOffset + (value or Body.bladeLength(localPlayer.Character)) / 2
	return CFrame.fromMatrix(Anvil - Vector3.new(1, 0, 0) * value_6, Vector3.new(0, 0, 1), Vector3.new(1, 0, 0))
end

local function furnaceGrip() --[[ Line: 606 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = SwordConfig
		[3] = value
		[4] = Body
		[5] = localPlayer
	--]]
	local Coals = flag

	if Coals then
		Coals = flag:FindFirstChild("Coals")
	end

	if not (Coals and Coals:IsA("BasePart")) then
		Coals = nil
	end

	local value_7 = Coals.Position + Vector3.new(0, 0.35, 0.4)
	Coals = SwordConfig.Blade.GuardOffset + (value or Body.bladeLength(localPlayer.Character)) * 0.55
	return CFrame.fromMatrix(value_7 - Vector3.new(0, 0, 1) * Coals, Vector3.new(1, 0, 0), Vector3.new(0, 0, 1))
end

local function benchTop() --[[ Line: 615 ]]
	--[[
	Upvalues:
		[1] = flag
	--]]
	local v_12 = flag

	if v_12 then
		v_12 = flag:FindFirstChild("Bench")
	end

	if not (v_12 and v_12:IsA("BasePart")) then
		v_12 = nil
	end

	if v_12 then
		return v_12.CFrame * CFrame.new(0, v_12.Size.Y / 2, 0)
	end

	v_12 = flag

	if v_12 then
		v_12 = flag:FindFirstChild("Anvil")
	end

	if not (v_12 and v_12:IsA("BasePart")) then
		v_12 = nil
	end

	return CFrame.new(v_12.Position + Vector3.new(-3, -2.4, -0.8))
end

local function hiltCamera() --[[ Line: 627 ]]
	--[[
	Upvalues:
		[1] = anvilGrip
		[2] = benchTop
	--]]
	local value_8 = anvilGrip().Position:Lerp(benchTop().Position, 0.5)
	return CFrame.lookAt(value_8 + Vector3.new(0.5, 2.6, -3.8), value_8)
end

local function troughFrames() --[[ Line: 637 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = SwordConfig
		[3] = value
		[4] = Body
		[5] = localPlayer
	--]]
	local Water = flag

	if Water then
		Water = flag:FindFirstChild("Water")
	end

	if not (Water and Water:IsA("BasePart")) then
		Water = nil
	end

	local value_9 = Water.Position.Y + Water.Size.Y / 2
	local v_13 = Water.Position.X - Water.Size.X / 2 + 0.9
	local vector3 = Vector3.new(v_13, Water.Position.Y, Water.Position.Z)
	local value_10 = value_9 - Water.Position.Y + 1
	Water = CFrame.fromMatrix(vector3 + Vector3.new(0, value_10, 0), Vector3.new(0, 0, 1), Vector3.new(1, 0, 0))
	local v_14 = CFrame.fromMatrix(vector3, Vector3.new(0, 0, 1), Vector3.new(1, 0, 0))
	value_10 = vector3.X + SwordConfig.Blade.GuardOffset + (value or Body.bladeLength(localPlayer.Character)) / 2
	return Water, v_14, Vector3.new(value_10, value_9, vector3.Z)
end

local function copyOf(param_13: userdata, param_14: boolean?) --[[ Line: 654 ]]
	--[[
	Upvalues:
		[1] = BodyLooks
		[2] = ForgeHilt
		[3] = Blood
	--]]
	local clonedParam = param_13:Clone()
	BodyLooks.untag(clonedParam)

	if clonedParam.PrimaryPart == nil then
		clonedParam.PrimaryPart = clonedParam:FindFirstChild("Handle")
	end

	local v_15 = {}

	for index_6, part_3 in clonedParam:GetDescendants() do
		if part_3.Name == "BladeBlood" then
			part_3:Destroy()
		elseif part_3:IsA("BasePart") then
			part_3.Anchored = param_14 == true and true or part_3 == clonedParam.PrimaryPart
			part_3.CanCollide = false
			part_3.CanQuery = false
			part_3.CanTouch = false
			part_3.LocalTransparencyModifier = 0

			if part_3.Name:sub(1, 5) == "Blade" or (part_3.Name == "Kissaki" or part_3.Name == "Hamon") then
				local stateTableState = {
					["rt"] = nil,
					["b"] = nil,
					["y"] = nil,
					["Part"] = part_3,
					["Color"] = part_3.Color,
					["Material"] = part_3.Material
				}
				table.insert(v_15, stateTableState)
			end
		end
	end

	local stateTableState = ForgeHilt.prepare(clonedParam)

	if stateTableState then
		local stateTableData = {
			["rt"] = nil,
			["b"] = nil,
			["y"] = nil,
			["Part"] = stateTableState,
			["Color"] = stateTableState.Color,
			["Material"] = stateTableState.Material
		}
		table.insert(v_15, stateTableData)
	end

	clonedParam.Parent = Blood.folder()
	return clonedParam, v_15
end

local function freshCopy() --[[ Line: 685 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = copyOf
		[3] = KatanaLooks
	--]]
	local v_16 = localPlayer.Character

	if v_16 then
		v_16 = v_16:FindFirstChild("Katana")
	end

	if v_16 == nil then
		return nil
	end

	local v_17, v_18 = copyOf(v_16)
	KatanaLooks = v_18

	for index_7, entry_6 in v_16:GetDescendants() do
		if not entry_6:IsA("BasePart") then
			continue
		end

		entry_6.LocalTransparencyModifier = 1
	end

	return v_17
end

local function sharedLook(param_15: string) --[[ Line: 705 ]]
	--[[
	Upvalues:
		[1] = ReplicatedStorage
	--]]
	local KatanaLooks_2 = ReplicatedStorage:FindFirstChild("KatanaLooks")

	if KatanaLooks_2 then
		return KatanaLooks_2:WaitForChild(param_15, 5)
	else
		return nil
	end
end

local function lookCopy(param_16: string) --[[ Line: 712 ]]
	--[[
	Upvalues:
		[1] = ReplicatedStorage
		[2] = copyOf
		[3] = KatanaLooks
	--]]
	local KatanaLooks_3 = ReplicatedStorage:FindFirstChild("KatanaLooks")
	local Katana

	if KatanaLooks_3 then
		Katana = KatanaLooks_3:WaitForChild(param_16, 5)
	else
		Katana = nil
	end

	if Katana then
		Katana = Katana:FindFirstChild("Katana")
	end

	if Katana == nil then
		return nil
	end

	local v_19
	v_19, KatanaLooks_3 = copyOf(Katana, true)
	KatanaLooks = KatanaLooks_3
	return v_19
end

local function workCopy() --[[ Line: 724 ]]
	--[[
	Upvalues:
		[1] = KatanaLook
		[2] = ReplicatedStorage
		[3] = copyOf
		[4] = KatanaLooks
		[5] = freshCopy
	--]]
	if not KatanaLook then
		return freshCopy()
	end

	local KatanaLook_2 = KatanaLook
	local KatanaLooks_4 = ReplicatedStorage:FindFirstChild("KatanaLooks")
	local Katana_2

	if KatanaLooks_4 then
		Katana_2 = KatanaLooks_4:WaitForChild(KatanaLook_2, 5)
	else
		Katana_2 = nil
	end

	if Katana_2 then
		Katana_2 = Katana_2:FindFirstChild("Katana")
	end

	if Katana_2 == nil then
		return nil
	end

	KatanaLook_2, KatanaLooks_4 = copyOf(Katana_2, true)
	KatanaLooks = KatanaLooks_4
	return KatanaLook_2
end

local function lookHolder(param_17: string) --[[ Line: 731 ]]
	--[[
	Upvalues:
		[1] = ReplicatedStorage
	--]]
	local v_20 = ReplicatedStorage:FindFirstChild("KatanaLooks")
	local flag_28

	if v_20 then
		flag_28 = v_20:WaitForChild(param_17, 5)
	else
		flag_28 = nil
	end

	if flag_28 == nil then
		return nil
	end

	v_20 = Instance.new("Model")

	for index_8, entry_7 in {
		["HumanoidRootPart"] = "Handle",
		["GetDescendants"] = "Koiguchi"
	} do
		local flag_29 = flag_28:FindFirstChild(index_8)

		if not (flag_29 and flag_29:IsA("Model")) then
			continue
		end

		local clonedFlag = flag_29:Clone()

		if clonedFlag.PrimaryPart == nil then
			clonedFlag.PrimaryPart = clonedFlag:FindFirstChild(entry_7)
		end

		clonedFlag.Parent = v_20
	end

	return v_20
end

local function weaponLook(param_18: string, param_19: number) --[[ Line: 752 ]]
	--[[
	Upvalues:
		[1] = WeaponSkins
		[2] = Weapons
	--]]
	local WeaponSkinsTable = WeaponSkins

	if WeaponSkinsTable then
		WeaponSkinsTable = WeaponSkins.WeaponSkins
	end

	local flag_30

	if type(WeaponSkinsTable) == "table" then
		flag_30 = WeaponSkinsTable[param_18]
	else
		flag_30 = nil
	end

	if type(flag_30) == "string" then
		return Weapons.skinKey(param_18, flag_30, param_19)
	else
		return Weapons.lookKey(param_18, param_19)
	end
end

local function carriesKatana() --[[ Line: 759 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = Weapons
	--]]
	local character_2 = localPlayer.Character
	return character_2 == nil and true or Weapons.of(character_2) == Weapons.DEFAULT
end

local function hideAgain(flag_31: string, param_20: string) --[[ Line: 769 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = Weapons
		[3] = BodyLooks
		[4] = text
		[5] = holdStill
	--]]
	local character_3 = localPlayer.Character
	local v_21

	if character_3 then
		v_21 = character_3:FindFirstChild("Katana")
	else
		v_21 = character_3
	end

	if v_21 ~= nil and Weapons.of(character_3) == flag_31 then
		character_3 = os.clock()

		while v_21.Parent and (v_21:GetAttribute("Look") ~= param_20 and os.clock() - character_3 < 2) do
			task.wait(0.05)
		end

		BodyLooks.waitForSword(v_21, 1)

		if text ~= "Off" then
			holdStill(true)
		end
	end
end

local function sparks(param_21: vector, value_11: number) --[[ Line: 785 ]]
	--[[
	Upvalues:
		[1] = Blood
		[2] = color_3
		[3] = Sounds
		[4] = Sounds_2
	--]]
	local spray = Blood.spray
	local v_22 = value_11 * 12 + 6
	spray(param_21, Vector3.new(0, 1, 0), math.floor(v_22), value_11 * 10 + 8, {
		["GetDescendants"] = nil,
		["Decal"] = 0.09,
		["holdStill"] = 0.35,
		["showHint"] = 0.5,
		["isGamepad"] = nil,
		["isTouch"] = false,
		["Color"] = color_3,
		["Material"] = Enum.Material.Neon
	})

	if value_11 >= 1 then
		local AnvilGreat = Sounds_2.AnvilGreat
	else
		local Anvil_2 = Sounds_2.Anvil
	end

	Sounds.play(spray, param_21, value_11 * 0.45 + 0.45)
end

local function sequence(collection_4) --[[ Line: 799 ]]
	local v_23 = {}

	for index_9, collectionState in collection_4 do
		table.insert(v_23, NumberSequenceKeypoint.new(collectionState[1], collectionState[2]))
	end

	return NumberSequence.new(v_23)
end

local function steamEmitter(param_22: userdata, param_23: string, param_24: string, collection_5) --[[ Line: 811 ]]
	local ParticleEmitter = Instance.new("ParticleEmitter")
	ParticleEmitter.Name = param_23
	ParticleEmitter.Texture = param_24
	ParticleEmitter.EmissionDirection = Enum.NormalId.Top
	ParticleEmitter.Rate = 0

	for index_10, collection_6 in collection_5 do
		ParticleEmitter[index_10] = collection_6
	end

	ParticleEmitter.Parent = param_22
	return ParticleEmitter
end

local function quenchFX(value_12: vector) --[[ Line: 833 ]]
	--[[
	Upvalues:
		[1] = Sounds_2
		[2] = Sounds
		[3] = RunService
		[4] = value
		[5] = Body
		[6] = localPlayer
		[7] = sequence
		[8] = Blood
		[9] = Weather
	--]]
	for index_11, entry_8 in Sounds_2.Quench do
		local sound = Sounds.play(entry_8, value_12, 0.7, 0.04)

		if not sound then
			continue
		end

		task.spawn(function() --[[ Line: 840 ]]
			--[[
			Upvalues:
				[1] = sound
				[2] = RunService
			--]]
			local sound_2 = sound.Volume

			while sound.Parent do
				local TimeLength = sound.TimeLength

				if TimeLength > 0 then
					local value_13 = (TimeLength - sound.TimePosition) / (TimeLength * 0.45)
					sound.Volume = sound_2 * math.clamp(value_13, 0, 1) ^ 1.5
				end

				RunService.Heartbeat:Wait()
			end
		end)
	end

	local QuenchSteam = Instance.new("Part")
	QuenchSteam.Name = "QuenchSteam"
	local v_24 = (value or Body.bladeLength(localPlayer.Character)) + 0.3
	QuenchSteam.Size = Vector3.new(v_24, 0.05, 0.3)
	QuenchSteam.CFrame = CFrame.new(value_12 + Vector3.new(0, 0.03, 0))
	QuenchSteam.Transparency = 1
	QuenchSteam.Anchored = true
	QuenchSteam.CanCollide = false
	QuenchSteam.CanQuery = false
	QuenchSteam.CanTouch = false
	local colorSequence = ColorSequence.new(Color3.fromRGB(246, 246, 248), Color3.fromRGB(214, 218, 224))
	local stateTableTable = {
		["Vector2"] = nil,
		["new"] = 0.1,
		["X"] = 0.55,
		["lt"] = nil,
		["token"] = nil,
		["GetGuiInset"] = nil,
		["pointer"] = nil,
		["get"] = nil,
		["grabReach"] = 1.1,
		["robloxTouchControls"] = nil,
		["MenuOpen"] = nil,
		["Visible"] = 0.2,
		["Color"] = colorSequence,
		["Size"] = sequence({
			{ 0, 0.35 },
			{ 0.4, 1.3 },
			{ 1, 2.4 }
		}),
		["Transparency"] = sequence({
			{ 0, 1 },
			{ 0.1, 0.45 },
			{ 0.45, 0.6 },
			{ 1, 1 }
		}),
		["Lifetime"] = NumberRange.new(1.5, 2.4),
		["Speed"] = NumberRange.new(1.4, 2.6),
		["SpreadAngle"] = Vector2.new(12, 12),
		["Rotation"] = NumberRange.new(0, 360),
		["RotSpeed"] = NumberRange.new(-35, 35)
	}
	local Steam = Instance.new("ParticleEmitter")
	Steam.Name = "Steam"
	Steam.Texture = "rbxasset://textures/particles/smoke_main.dds"
	Steam.EmissionDirection = Enum.NormalId.Top
	Steam.Rate = 0

	for index_12, state_table_2 in stateTableTable do
		Steam[index_12] = state_table_2
	end

	Steam.Parent = QuenchSteam
	local state_table_3 = {
		["Vector2"] = nil,
		["new"] = 0.1,
		["X"] = 0.55,
		["lt"] = nil,
		["token"] = nil,
		["GetGuiInset"] = nil,
		["pointer"] = nil,
		["get"] = nil,
		["grabReach"] = 1.6,
		["robloxTouchControls"] = nil,
		["MenuOpen"] = nil,
		["Visible"] = 0.2,
		["Color"] = colorSequence,
		["Size"] = sequence({
			{ 0, 0.6 },
			{ 0.3, 1.8 },
			{ 1, 3 }
		}),
		["Transparency"] = sequence({
			{ 0, 1 },
			{ 0.06, 0.2 },
			{ 0.4, 0.45 },
			{ 1, 1 }
		}),
		["Lifetime"] = NumberRange.new(1.4, 2.4),
		["Speed"] = NumberRange.new(4, 7),
		["SpreadAngle"] = Vector2.new(30, 30),
		["Rotation"] = NumberRange.new(0, 360),
		["RotSpeed"] = NumberRange.new(-50, 50)
	}
	local Burst = Instance.new("ParticleEmitter")
	Burst.Name = "Burst"
	Burst.Texture = "rbxasset://textures/particles/smoke_main.dds"
	Burst.EmissionDirection = Enum.NormalId.Top
	Burst.Rate = 0

	for index_13, state_table_4 in state_table_3 do
		Burst[index_13] = state_table_4
	end

	Burst.Parent = QuenchSteam
	local state_table_5 = {
		["RenderStepped"] = nil,
		["Vector2"] = nil,
		["new"] = 0.2,
		["X"] = 0.5,
		["lt"] = nil,
		["token"] = nil,
		["GetGuiInset"] = nil,
		["pointer"] = nil,
		["Orientation"] = Enum.ParticleOrientation.VelocityPerpendicular,
		["Color"] = ColorSequence.new(Color3.fromRGB(230, 238, 242)),
		["Size"] = sequence({
			{ 0, 0.04 },
			{ 1, 0.3 }
		}),
		["Transparency"] = sequence({
			{ 0, 0.15 },
			{ 0.6, 0.45 },
			{ 1, 1 }
		}),
		["Lifetime"] = NumberRange.new(0.3, 0.5),
		["Speed"] = NumberRange.new(0.05, 0.05)
	}
	local Bubbles = Instance.new("ParticleEmitter")
	Bubbles.Name = "Bubbles"
	Bubbles.Texture = "rbxasset://textures/particles/explosion01_shockwave_main.dds"
	Bubbles.EmissionDirection = Enum.NormalId.Top
	Bubbles.Rate = 0

	for index_14, state_table_6 in state_table_5 do
		Bubbles[index_14] = state_table_6
	end

	Bubbles.Parent = QuenchSteam
	local state_table_7 = {
		["Vector2"] = nil,
		["new"] = 0.4,
		["X"] = 0.5,
		["lt"] = nil,
		["token"] = nil,
		["GetGuiInset"] = nil,
		["pointer"] = nil,
		["get"] = nil,
		["fromMatrix"] = Vector3.new(0, -30, 0),
		["robloxTouchControls"] = nil,
		["Color"] = ColorSequence.new(Color3.fromRGB(235, 242, 246)),
		["Size"] = sequence({
			{ 0, 0.07 },
			{ 1, 0.05 }
		}),
		["Transparency"] = sequence({
			{ 0, 0.1 },
			{ 0.7, 0.3 },
			{ 1, 1 }
		}),
		["Lifetime"] = NumberRange.new(0.25, 0.4),
		["Speed"] = NumberRange.new(2.5, 4.5),
		["SpreadAngle"] = Vector2.new(22, 22),
		["Rotation"] = NumberRange.new(0, 360)
	}
	local Spatter = Instance.new("ParticleEmitter")
	Spatter.Name = "Spatter"
	Spatter.Texture = "rbxasset://textures/particles/sparkles_main.dds"
	Spatter.EmissionDirection = Enum.NormalId.Top
	Spatter.Rate = 0

	for index_15, state_table_8 in state_table_7 do
		Spatter[index_15] = state_table_8
	end

	Spatter.Parent = QuenchSteam
	QuenchSteam.Parent = Blood.folder()
	local state_table_9 = {
		["troughFrames"] = nil,
		["Clone"] = nil,
		["PivotTo"] = nil,
		["GuardOffset"] = nil,
		["hiltCamera"] = nil,
		["untag"] = nil,
		["PrimaryPart"] = nil,
		["Holder"] = QuenchSteam,
		["Rise"] = Steam,
		["Burst"] = Burst,
		["Bubbles"] = Bubbles,
		["Spatter"] = Spatter,
		["Started"] = os.clock()
	}

	local function ease() --[[ Line: 931 ]]
		--[[
		Upvalues:
			[1] = state_table_9
			[2] = Steam
			[3] = Bubbles
			[4] = Spatter
			[5] = Weather
			[6] = Burst
		--]]
		local Bubbles_2 = -(os.clock() - state_table_9.Started) / 1.2
		local Unit = math.exp(Bubbles_2)
		Steam.Rate = math.max(Unit, 0.15) * 34
		Bubbles_2 = Bubbles
		local value_14 = Unit ^ 1.5
		Bubbles_2.Rate = math.max(value_14, 0.075) * 40
		Spatter.Rate = Unit * 30 * Unit
		Unit = Weather.wind() * 0.12

		if Unit.Magnitude > 1 then
			local Unit_2 = Unit.Unit
		end

		Steam.Acceleration = Vector3.new(0, 1.4, 0) + Unit
		Burst.Acceleration = Vector3.new(0, 2.2, 0) + Unit
	end

	ease()
	Burst:Emit(22)
	Spatter:Emit(16)
	state_table_9.Connection = RunService.Heartbeat:Connect(ease)
	return state_table_9
end

local function stopSteam(Connection, flag_32: boolean?) --[[ Line: 953 ]]
	local Connection_2 = Connection.Connection

	if Connection_2 then
		Connection_2:Disconnect()
		Connection.Connection = nil
	end

	local Rise = Connection.Rise
	local Bubbles_3 = Connection.Bubbles
	local Spatter_2 = Connection.Spatter
	Rise.Rate = 0
	Bubbles_3.Rate = 0
	Spatter_2.Rate = 0

	if flag_32 then
		Connection.Holder:Destroy()
	else
		task.delay(2.6, function() --[[ Line: 963 ]]
			--[[
			Upvalues:
				[1] = Connection
			--]]
			Connection.Holder:Destroy()
		end)
	end
end

local function pumpFX() --[[ Line: 971 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = Sounds
		[3] = Sounds_2
		[4] = furnaceFire
	--]]
	local BellowsHandle = flag

	if BellowsHandle then
		BellowsHandle = flag:FindFirstChild("BellowsHandle")
	end

	if not (BellowsHandle and BellowsHandle:IsA("BasePart")) then
		BellowsHandle = nil
	end

	if BellowsHandle then
		Sounds.play(Sounds_2.Bellows, BellowsHandle.Position, 0.6, 0.06)
	end

	if furnaceFire then
		furnaceFire:puff(1)
	end
end

local function buildHammer() --[[ Line: 981 ]]
	--[[
	Upvalues:
		[1] = Blood
	--]]
	local ForgeHammer = Instance.new("Model")
	ForgeHammer.Name = "ForgeHammer"
	local Head = Instance.new("Part")
	Head.Name = "Head"
	Head.Size = Vector3.new(0.5, 0.95, 0.5)
	Head.Color = Color3.fromRGB(46, 46, 50)
	Head.Material = Enum.Material.Metal
	local Handle = Instance.new("Part")
	Handle.Name = "Handle"
	Handle.Shape = Enum.PartType.Cylinder
	Handle.Size = Vector3.new(2.3, 0.2, 0.2)
	Handle.Color = Color3.fromRGB(120, 88, 58)
	Handle.Material = Enum.Material.Wood

	for index_16, entry_9 in { Head, Handle } do
		entry_9.Anchored = true
		entry_9.CanCollide = false
		entry_9.CanQuery = false
		entry_9.CanTouch = false
		entry_9.Parent = ForgeHammer
	end

	ForgeHammer.PrimaryPart = Head
	ForgeHammer.Parent = Blood.folder()
	return ForgeHammer
end

local function hammerAt(param_25: userdata, delta: Vector2) --[[ Line: 1009 ]]
	local v_25 = param_25:FindFirstChild("Head")
	local Handle_2 = param_25:FindFirstChild("Handle")
	v_25.CFrame = delta
	v_25 = delta.LookVector
	local value_15 = delta.Position + v_25 * 1.15
	Handle_2.CFrame = CFrame.lookAt(value_15, value_15 + v_25) * CFrame.Angles(0, (math.pi / 2), 0)
end

local function placeHammer() --[[ Line: 1018 ]]
	--[[
	Upvalues:
		[1] = flag_2
		[2] = anvilGrip
		[3] = SwordConfig
		[4] = value
		[5] = Body
		[6] = localPlayer
		[7] = amount_5
		[8] = hammerAt
		[9] = amount_6
	--]]
	if flag_2 ~= nil then
		local position_2 = anvilGrip()
		local value_16 = SwordConfig.Blade.GuardOffset + (value or Body.bladeLength(localPlayer.Character)) / 2
		local value_17 = position_2.Position + Vector3.new(1, 0, 0) * (value_16 + amount_5)
		local value_18 = amount_6 + 0.5
		hammerAt(flag_2, CFrame.new(value_17 + Vector3.new(0, value_18, 0)) * CFrame.Angles(0.15 - amount_6 * 0.25, 0, 0))
	end
end

local function buildMark() --[[ Line: 1036 ]]
	--[[
	Upvalues:
		[1] = Blood
	--]]
	local ForgeMark = Instance.new("Part")
	ForgeMark.Name = "ForgeMark"
	ForgeMark.Size = Vector3.new(0.3, 0.05, 0.26)
	ForgeMark.Transparency = 1
	ForgeMark.Anchored = true
	ForgeMark.CanCollide = false
	ForgeMark.CanQuery = false
	ForgeMark.CanTouch = false

	local function stars(param_26: string, value_19: number, param_27: Color3, param_28: number, param_29: Color3, param_30: Color3) --[[ Line: 1045 ]]
		--[[
		Upvalues:
			[1] = ForgeMark
		--]]
		local ParticleEmitter_2 = Instance.new("ParticleEmitter")
		ParticleEmitter_2.Name = param_26
		ParticleEmitter_2.Texture = "rbxasset://textures/particles/sparkles_main.dds"
		ParticleEmitter_2.LightEmission = 1
		ParticleEmitter_2.LightInfluence = 0
		ParticleEmitter_2.Color = ColorSequence.new(Color3.fromRGB(255, 246, 214), Color3.fromRGB(255, 196, 96))
		ParticleEmitter_2.Size = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0),
			NumberSequenceKeypoint.new(0.3, value_19),
			NumberSequenceKeypoint.new(0.6, value_19 * 0.8),
			NumberSequenceKeypoint.new(1, 0)
		})
		ParticleEmitter_2.Lifetime = param_27
		ParticleEmitter_2.Rate = param_28
		ParticleEmitter_2.Speed = param_30
		ParticleEmitter_2.SpreadAngle = Vector2.new(180, 180)
		ParticleEmitter_2.Rotation = NumberRange.new(0, 360)
		ParticleEmitter_2.RotSpeed = param_29
		ParticleEmitter_2.Drag = 4
		ParticleEmitter_2.LockedToPart = true
		ParticleEmitter_2.ZOffset = 0.6
		ParticleEmitter_2.Enabled = false
		ParticleEmitter_2.Parent = ForgeMark
		return ParticleEmitter_2
	end

	stars("Shine", 0.8, NumberRange.new(1.1, 1.3), 2.4, NumberRange.new(50, 80), NumberRange.new(0, 0))
	stars("Stars", 0.3, NumberRange.new(0.45, 0.8), 18, NumberRange.new(-260, 260), NumberRange.new(0.3, 0.8))
	local PointLight = Instance.new("PointLight")
	PointLight.Color = Color3.fromRGB(255, 214, 140)
	PointLight.Brightness = 1.2
	PointLight.Range = 3
	PointLight.Enabled = false
	PointLight.Parent = ForgeMark
	ForgeMark.Parent = Blood.folder()
	return ForgeMark
end

local function showMark(flag_33: boolean) --[[ Line: 1085 ]]
	--[[
	Upvalues:
		[1] = flag_4
	--]]
	if flag_4 ~= nil then
		for index_17, entry_10 in flag_4:GetChildren() do
			if entry_10:IsA("ParticleEmitter") then
				entry_10.Enabled = flag_33

				if not flag_33 then
					entry_10:Clear()
				end
			elseif entry_10:IsA("PointLight") then
				entry_10.Enabled = flag_33
			end
		end
	end
end

local function placeMark() --[[ Line: 1101 ]]
	--[[
	Upvalues:
		[1] = flag_4
		[2] = anvilGrip
		[3] = SwordConfig
		[4] = value
		[5] = Body
		[6] = localPlayer
		[7] = amount_4
	--]]
	if flag_4 ~= nil then
		local position_3 = anvilGrip()
		local value_20 = SwordConfig.Blade.GuardOffset + (value or Body.bladeLength(localPlayer.Character)) / 2
		flag_4.CFrame = CFrame.new(position_3.Position + Vector3.new(1, 0, 0) * (value_20 + amount_4) + Vector3.new(0, 0.04, 0))
	end
end

local function newMark() --[[ Line: 1110 ]]
	--[[
	Upvalues:
		[1] = amount_4
		[2] = flag_4
		[3] = anvilGrip
		[4] = SwordConfig
		[5] = value
		[6] = Body
		[7] = localPlayer
	--]]
	amount_4 = Random.new():NextNumber(-1.2, 1.2)

	if flag_4 ~= nil then
		local position_4 = anvilGrip()
		local value_21 = SwordConfig.Blade.GuardOffset + (value or Body.bladeLength(localPlayer.Character)) / 2
		flag_4.CFrame = CFrame.new(position_4.Position + Vector3.new(1, 0, 0) * (value_21 + amount_4) + Vector3.new(0, 0.04, 0))
	end
end

local function cleanUp() --[[ Line: 1115 ]]
	--[[
	Upvalues:
		[1] = Name
		[2] = flag_2
		[3] = flag_4
		[4] = flag_3
		[5] = ForgeHilt
		[6] = KatanaLooks
	--]]
	if Name then
		Name:Destroy()
		Name = nil
	end

	if flag_2 then
		flag_2:Destroy()
		flag_2 = nil
	end

	if flag_4 then
		flag_4:Destroy()
		flag_4 = nil
	end

	if flag_3 then
		local Connection_3 = flag_3
		local v_26 = Connection_3.Connection

		if v_26 then
			v_26:Disconnect()
			Connection_3.Connection = nil
		end

		v_26 = Connection_3.Rise
		local Bubbles_4 = Connection_3.Bubbles
		local Spatter_3 = Connection_3.Spatter
		v_26.Rate = 0
		Bubbles_4.Rate = 0
		Spatter_3.Rate = 0
		Connection_3.Holder:Destroy()
		flag_3 = nil
	end

	ForgeHilt.clear()
	table.clear(KatanaLooks)
end

local function steelName(param_31: string) --[[ Line: 1140 ]]
	return (param_31:sub(1, 5) == "Blade" or param_31 == "Kissaki") and true or param_31 == "Hamon"
end

local function keep(param_32: userdata, Steel, LocalTransparencyModifier: userdata) --[[ Line: 1145 ]]
	if LocalTransparencyModifier:IsA("BasePart") or LocalTransparencyModifier:IsA("Decal") then
		Steel.Base[LocalTransparencyModifier] = LocalTransparencyModifier.LocalTransparencyModifier
		Steel.Dirty = true
		local Katana_3 = param_32:FindFirstChild("Katana")

		if Katana_3 and LocalTransparencyModifier:IsA("BasePart") then
			local Name_2 = LocalTransparencyModifier.Name

			if ((Name_2:sub(1, 5) == "Blade" or Name_2 == "Kissaki") and true or Name_2 == "Hamon") and LocalTransparencyModifier:IsDescendantOf(Katana_3) then
				Steel.Steel[LocalTransparencyModifier] = true
			end
		end
	end
end

local function startHiding(DescendantRemoving: userdata) --[[ Line: 1156 ]]
	--[[
	Upvalues:
		[1] = keep
		[2] = collectionTable
	--]]
	local config = {
		0,
		["BasePart"] = -1,
		["part"] = true,
		["Character"] = nil,
		["HumanoidRootPart"] = nil,
		["Anchored"] = nil,
		["GetDescendants"] = 0,
		["Decal"] = nil,
		["Base"] = {},
		["Steel"] = {},
		["Wrote"] = {},
		["Connections"] = {}
	}

	for index_18, entry_11 in DescendantRemoving:GetDescendants() do
		keep(DescendantRemoving, config, entry_11)
	end

	local function DescendantAddedCallback(param_33) --[[ Line: 1161 ]]
		--[[
		Upvalues:
			[1] = keep
			[2] = DescendantRemoving
			[3] = config
		--]]
		keep(DescendantRemoving, config, param_33)
	end

	table.insert(config.Connections, DescendantRemoving.DescendantAdded:Connect(DescendantAddedCallback))
	table.insert(config.Connections, DescendantRemoving.DescendantRemoving:Connect(function(descendant) --[[ Line: 1164 ]]
		--[[
		Upvalues:
			[1] = config
		--]]
		config.Base[descendant] = nil
		config.Steel[descendant] = nil
		config.Wrote[descendant] = nil
	end))
	collectionTable[DescendantRemoving] = config
	return config
end

local function alive(param_34: userdata) --[[ Line: 1173 ]]
	local humanoid = param_34:FindFirstChildOfClass("Humanoid")
	local flag_34

	if humanoid == nil then
		flag_34 = false
	else
		flag_34 = humanoid.Health > 0
	end

	return flag_34
end

local function applyHiding(param_35: userdata, Written) --[[ Line: 1181 ]]
	local Amount = Written.Amount
	local humanoid_2 = param_35:FindFirstChildOfClass("Humanoid")
	local LocalTransparencyModifier_2

	if humanoid_2 == nil then
		LocalTransparencyModifier_2 = false
	else
		LocalTransparencyModifier_2 = humanoid_2.Health > 0
	end

	if Amount ~= Written.Written or Written.Dirty then
		Written.Written = Amount
		Written.Dirty = false

		for index_19, entry_12 in Written.Base do
			if LocalTransparencyModifier_2 and Written.Steel[index_19] then
				continue
			end

			index_19.LocalTransparencyModifier = entry_12 + (1 - entry_12) * Amount
		end
	end

	if LocalTransparencyModifier_2 then
		for LocalTransparencyModifier_3 in Written.Steel do
			LocalTransparencyModifier_2 = LocalTransparencyModifier_3.LocalTransparencyModifier
			humanoid_2 = Written.Wrote[LocalTransparencyModifier_3]

			if humanoid_2 then
				local flag_35 = LocalTransparencyModifier_2 - humanoid_2

				if math.abs(flag_35) < 0.00001 then
					local LocalTransparencyModifier_4 = Written.Base[LocalTransparencyModifier_3] or LocalTransparencyModifier_2
				end
			end

			Written.Base[LocalTransparencyModifier_3] = LocalTransparencyModifier_2
			local flag_35 = LocalTransparencyModifier_2 + (1 - LocalTransparencyModifier_2) * Amount
			LocalTransparencyModifier_3.LocalTransparencyModifier = flag_35
			Written.Wrote[LocalTransparencyModifier_3] = flag_35
		end
	end
end

local function stopHiding(param_36: userdata, Connections) --[[ Line: 1215 ]]
	--[[
	Upvalues:
		[1] = collectionTable
	--]]
	collectionTable[param_36] = nil

	for index_20, entry_13 in Connections.Connections do
		entry_13:Disconnect()
	end

	local flag_36 = param_36:GetAttribute("Fading") ~= nil
	local v_27 = param_36:FindFirstChildOfClass("Humanoid")
	local flag_37

	if v_27 == nil then
		flag_37 = false
	else
		flag_37 = v_27.Health > 0
	end

	v_27 = param_36:FindFirstChild("Katana")

	for index_21, entry_14 in Connections.Base do
		local entry_15

		if flag_36 then
			index_21.LocalTransparencyModifier = 1
		elseif not (flag_37 and Connections.Steel[index_21]) then
			entry_15 = not flag_37 and (v_27 and index_21:IsDescendantOf(v_27)) and 0 or entry_14
			index_21.LocalTransparencyModifier = entry_15
		end
	end
end

local function hideStep(value_22: number) --[[ Line: 1246 ]]
	--[[
	Upvalues:
		[1] = text
		[2] = collectionTable
		[3] = amount_9
		[4] = localPlayer
		[5] = CollectionService
		[6] = startHiding
		[7] = stopHiding
		[8] = applyHiding
	--]]
	local flag_38 = text ~= "Off"

	if not flag_38 and next(collectionTable) == nil then
		return
	end

	amount_9 = amount_9 + 1
	local character_4 = localPlayer.Character
	local value_23 = value_22 / 0.35
	local flag_39 = flag_38 and 1 or 0

	for index_22, entry_16 in CollectionService:GetTagged("Fighter") do
		if entry_16 == character_4 or not (entry_16:IsA("Model") and entry_16:IsDescendantOf(workspace)) then
			continue
		end

		local Amount_2 = collectionTable[entry_16]
		local v_28, Amount_3, v_29

		if Amount_2 == nil then
			if flag_39 ~= 0 then
				Amount_2 = startHiding(entry_16)
				Amount_2.Frame = amount_9

				if Amount_2.Amount < flag_39 then
					v_28 = Amount_2.Amount + value_23
					Amount_3 = math.min(flag_39, v_28)
				elseif flag_39 < Amount_2.Amount then
					v_29 = Amount_2.Amount - value_23
					Amount_3 = math.max(flag_39, v_29)
				else
					Amount_3 = Amount_2.Amount
				end

				Amount_2.Amount = Amount_3

				if Amount_2.Amount <= 0 then
					stopHiding(entry_16, Amount_2)
				else
					applyHiding(entry_16, Amount_2)
				end
			end
		else
			Amount_2.Frame = amount_9

			if Amount_2.Amount < flag_39 then
				v_28 = Amount_2.Amount + value_23
				Amount_3 = math.min(flag_39, v_28)
			elseif flag_39 < Amount_2.Amount then
				v_29 = Amount_2.Amount - value_23
				Amount_3 = math.max(flag_39, v_29)
			else
				Amount_3 = Amount_2.Amount
			end

			Amount_2.Amount = Amount_3

			if Amount_2.Amount <= 0 then
				stopHiding(entry_16, Amount_2)
			else
				applyHiding(entry_16, Amount_2)
			end
		end
	end

	for index_23, collection_7 in collectionTable do
		if collection_7.Frame == amount_9 then
			continue
		end

		stopHiding(index_23, collection_7)
	end
end

local function onStrike(flag_40, param_37) --[[ Line: 1291 ]]
	--[[
	Upvalues:
		[1] = text
		[2] = sparks
	--]]
	if text == "Off" and typeof(flag_40) == "Vector3" then
		sparks(flag_40, type(param_37) ~= "number" and 0.5 or math.clamp(param_37, 0, 1))
	end
end

local function leave() --[[ Line: 1300 ]]
	--[[
	Upvalues:
		[1] = text
		[2] = flag_9
		[3] = UserInputType
		[4] = UIState
		[5] = TouchControlsEnabled
		[6] = GuiService
		[7] = flag
		[8] = flag_10
		[9] = color_6
		[10] = KatanaForge
		[11] = Work
		[12] = Menu_2
		[13] = ForgePreview
		[14] = cleanUp
		[15] = flag_14
		[16] = Stage
		[17] = KatanaLook
		[18] = value
		[19] = localPlayer
		[20] = holdStill
		[21] = Forge
	--]]
	if text ~= "Off" then
		text = "Off"
		flag_9 = false
		UserInputType = nil
		UIState.Forging = false

		if TouchControlsEnabled ~= nil then
			TouchControlsEnabled = nil
			GuiService.TouchControlsEnabled = v_3
		end

		local BellowsHandle_2 = flag

		if BellowsHandle_2 then
			BellowsHandle_2 = flag:FindFirstChild("BellowsHandle")
		end

		if not (BellowsHandle_2 and BellowsHandle_2:IsA("BasePart")) then
			BellowsHandle_2 = nil
		end

		if BellowsHandle_2 and flag_10 then
			BellowsHandle_2.CFrame = flag_10
			BellowsHandle_2.Color = color_6 or BellowsHandle_2.Color
		end

		KatanaForge.Enabled = false
		Work.Visible = true
		KatanaForge.DisplayOrder = 5
		Menu_2.Visible = false
		ForgePreview.hide()
		cleanUp()
		flag_14 = nil
		Stage = nil
		KatanaLook = nil
		value = nil
		local v_30 = localPlayer.Character

		if v_30 then
			v_30 = v_30:FindFirstChild("Katana")
		end

		if v_30 then
			for index_24, entry_17 in v_30:GetDescendants() do
				if not entry_17:IsA("BasePart") then
					continue
				end

				entry_17.LocalTransparencyModifier = 0
			end
		end

		local v_31 = flag

		if v_31 then
			v_31 = flag:FindFirstChild("Anvil")
		end

		if not (v_31 and v_31:IsA("BasePart")) then
			v_31 = nil
		end

		if v_31 then
			local Anvil_3 = flag

			if Anvil_3 then
				Anvil_3 = flag:FindFirstChild("Anvil")
			end

			if not (Anvil_3 and Anvil_3:IsA("BasePart")) then
				Anvil_3 = nil
			end

			v_31 = Anvil_3:FindFirstChild("ForgePrompt")
		end

		if v_31 and v_31:IsA("ProximityPrompt") then
			v_31.Enabled = true
		end

		holdStill(false)

		if Forge then
			task.spawn(function() --[[ Line: 1340 ]]
				--[[
				Upvalues:
					[1] = Forge
				--]]
				Forge:InvokeServer("Leave")
			end)
		end
	end
end
enterTable.leave = leave

local function toHeat() --[[ Line: 1346 ]]
	--[[
	Upvalues:
		[1] = text
		[2] = mark
		[3] = InputMode
		[4] = padArgs
		[5] = Language
		[6] = capturedVar_u_4
		[7] = v_u_6
		[8] = capturedVar_u_5
		[9] = flag
		[10] = flag_15
		[11] = flag_2
		[12] = showMark
		[13] = placeBlade
		[14] = SwordConfig
		[15] = value
		[16] = Body
		[17] = localPlayer
	--]]
	text = "Heat"
	local Coals_2 = mark("HEAT")
	local flag_41 = mark("Grab the bellows handle with the mouse and drag it up and down")
	local Coals_3 = mark("Drag your finger up and down anywhere to pump the bellows")
	local value_24 = mark("Pull {lt} to pump the bellows")

	if value_24 and InputMode.isGamepad() then
		flag_41 = value_24
	elseif InputMode.isTouch() then
		flag_41 = Coals_3
	end

	Coals_3 = padArgs()
	Language.bind(capturedVar_u_4, Coals_2)

	if flag_41 ~= nil or Coals_3 ~= nil then
		v_u_6 = flag_41
		Language.bind(capturedVar_u_5, flag_41, Coals_3)
	end

	Coals_3 = flag

	if Coals_3 then
		Coals_3 = flag:FindFirstChild("Coals")
	end

	if not (Coals_3 and Coals_3:IsA("BasePart")) then
		Coals_3 = nil
	end

	flag_15 = CFrame.lookAt(Coals_3.Position + Vector3.new(3.5, 2.8, -6.5), Coals_3.Position + Vector3.new(0, 0.3, -0.8))

	if flag_2 then
		flag_2:Destroy()
		flag_2 = nil
	end

	showMark(false)
	Coals_2 = flag

	if Coals_2 then
		Coals_2 = flag:FindFirstChild("Coals")
	end

	if not (Coals_2 and Coals_2:IsA("BasePart")) then
		Coals_2 = nil
	end

	value_24 = Coals_2.Position + Vector3.new(0, 0.35, 0.4)
	Coals_2 = SwordConfig.Blade.GuardOffset + (value or Body.bladeLength(localPlayer.Character)) * 0.55
	task.spawn(placeBlade, CFrame.fromMatrix(value_24 - Vector3.new(0, 0, 1) * Coals_2, Vector3.new(1, 0, 0), Vector3.new(0, 0, 1)), 0.45)
end

local function toStrike() --[[ Line: 1359 ]]
	--[[
	Upvalues:
		[1] = flag_9
		[2] = text
		[3] = flag_11
		[4] = mark
		[5] = InputMode
		[6] = padArgs
		[7] = Language
		[8] = capturedVar_u_4
		[9] = v_u_6
		[10] = capturedVar_u_5
		[11] = flag
		[12] = flag_15
		[13] = placeBlade
		[14] = anvilGrip
		[15] = flag_2
		[16] = buildHammer
		[17] = amount_6
		[18] = flag_6
		[19] = flag_7
		[20] = flag_4
		[21] = buildMark
		[22] = showMark
		[23] = amount_4
		[24] = SwordConfig
		[25] = value
		[26] = Body
		[27] = localPlayer
	--]]
	flag_9 = false
	text = "Strike"
	flag_11 = false
	local v_32 = mark("STRIKE")
	local flag_42 = mark("Lift the hammer, then bring it down fast on the shining stars")
	local Anvil_4 = mark("Swipe up to lift the hammer, then down fast onto the shining stars")
	local flag_43 = mark("Move the hammer with the right stick, then pull {rt} fast onto the shining stars")

	if flag_43 and InputMode.isGamepad() then
		flag_42 = flag_43
	elseif InputMode.isTouch() then
		flag_42 = Anvil_4
	end

	Anvil_4 = padArgs()
	Language.bind(capturedVar_u_4, v_32)

	if flag_42 ~= nil or Anvil_4 ~= nil then
		v_u_6 = flag_42
		Language.bind(capturedVar_u_5, flag_42, Anvil_4)
	end

	Anvil_4 = flag

	if Anvil_4 then
		Anvil_4 = flag:FindFirstChild("Anvil")
	end

	if not (Anvil_4 and Anvil_4:IsA("BasePart")) then
		Anvil_4 = nil
	end

	flag_15 = CFrame.lookAt(Anvil_4.Position + Vector3.new(0, 5.4, -4.6), Anvil_4.Position + Vector3.new(0, 0.4, 0))
	task.spawn(placeBlade, anvilGrip(), 0.45)
	flag_2 = flag_2 or buildHammer()
	amount_6 = 3
	flag_6 = false
	flag_7 = true
	flag_4 = flag_4 or buildMark()
	showMark(true)
	amount_4 = Random.new():NextNumber(-1.2, 1.2)

	if flag_4 ~= nil then
		Anvil_4 = anvilGrip()
		flag_42 = SwordConfig.Blade.GuardOffset + (value or Body.bladeLength(localPlayer.Character)) / 2
		flag_4.CFrame = CFrame.new(Anvil_4.Position + Vector3.new(1, 0, 0) * (flag_42 + amount_4) + Vector3.new(0, 0.04, 0))
	end
end

local function toQuench() --[[ Line: 1374 ]]
	--[[
	Upvalues:
		[1] = text
		[2] = mark
		[3] = InputMode
		[4] = padArgs
		[5] = Language
		[6] = capturedVar_u_4
		[7] = v_u_6
		[8] = capturedVar_u_5
		[9] = flag
		[10] = flag_15
		[11] = flag_2
		[12] = showMark
	--]]
	if text == "Strike" then
		text = "Quench"
		local v_33 = mark("QUENCH")
		local flag_44 = mark("Click to plunge the blade into the water")
		local Water_2 = mark("Tap to plunge the blade into the water")
		local flag_45 = mark("Press {rt} to plunge the blade into the water")

		if flag_45 and InputMode.isGamepad() then
			flag_44 = flag_45
		elseif InputMode.isTouch() then
			flag_44 = Water_2
		end

		Water_2 = padArgs()
		Language.bind(capturedVar_u_4, v_33)

		if flag_44 ~= nil or Water_2 ~= nil then
			v_u_6 = flag_44
			Language.bind(capturedVar_u_5, flag_44, Water_2)
		end

		Water_2 = flag

		if Water_2 then
			Water_2 = flag:FindFirstChild("Water")
		end

		if not (Water_2 and Water_2:IsA("BasePart")) then
			Water_2 = nil
		end

		flag_15 = CFrame.lookAt(Water_2.Position + Vector3.new(-0.8, 3.9, -5.2), Water_2.Position)

		if flag_2 then
			flag_2:Destroy()
			flag_2 = nil
		end

		showMark(false)
	end
end

local function waitForRank(param_38: number) --[[ Line: 1390 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = BodyLooks
	--]]
	local v_34 = os.clock()

	while localPlayer:GetAttribute("ForgeRank") ~= param_38 and os.clock() - v_34 < 3 do
		task.wait(0.05)
	end

	task.wait(0.1)
	v_34 = localPlayer.Character

	if v_34 then
		v_34 = localPlayer.Character:FindFirstChild("Katana")
	end

	if v_34 then
		BodyLooks.waitForSword(v_34, 3, param_38)
	end
end

local function waitForUsing(param_39: number) --[[ Line: 1404 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = BodyLooks
	--]]
	local v_35 = os.clock()

	while localPlayer:GetAttribute("ForgeUsing") ~= param_39 and os.clock() - v_35 < 3 do
		task.wait(0.05)
	end

	task.wait(0.15)
	v_35 = localPlayer.Character

	if v_35 then
		v_35 = localPlayer.Character:FindFirstChild("Katana")
	end

	if v_35 then
		BodyLooks.waitForSword(v_35, 3, param_39)
	end
end

local function clearForPreview() --[[ Line: 1419 ]]
	--[[
	Upvalues:
		[1] = Work
		[2] = KatanaForge
	--]]
	Work.Visible = false
	KatanaForge.DisplayOrder = 9
end

local function quench() --[[ Line: 1424 ]]
	--[[
	Upvalues:
		[1] = text
		[2] = troughFrames
		[3] = moveCopy
		[4] = Name
		[5] = flag_3
		[6] = quenchFX
		[7] = param
		[8] = paintSteel
		[9] = KatanaLooks
		[10] = mark
		[11] = Language
		[12] = capturedVar_u_4
		[13] = v_u_6
		[14] = capturedVar_u_5
		[15] = Forge
		[16] = flag_14
		[17] = Stage
		[18] = KatanaLook
		[19] = WeaponSkins
		[20] = Weapons
		[21] = value
		[22] = hideAgain
		[23] = SwordConfig
		[24] = Forging
		[25] = waitForRank
		[26] = ReplicatedStorage
		[27] = copyOf
		[28] = freshCopy
		[29] = ForgeHilt
		[30] = benchTop
		[31] = flag_15
		[32] = anvilGrip
		[33] = text_2
		[34] = Work
		[35] = KatanaForge
		[36] = lookHolder
		[37] = ForgePreview
		[38] = localPlayer
		[39] = InputMode
		[40] = padArgs
	--]]
	text = "Done"
	local v_36, v_37, v_38 = troughFrames()
	moveCopy(Name, v_36, 0.3)
	moveCopy(Name, v_37, 0.25)
	local value_25 = os.clock()

	if text == "Done" then
		flag_3 = quenchFX(v_38)
	end

	paintSteel(KatanaLooks, 0)
	local v_39 = mark("QUENCHED")
	Language.bind(capturedVar_u_4, v_39)

	if nil ~= "..." then
		v_u_6 = "..."
		Language.bind(capturedVar_u_5, "...", nil)
	end

	local KatanaLook_3

	if Forge then
		KatanaLook_3 = Forge:InvokeServer("Finish")
	else
		KatanaLook_3 = nil
	end

	local flag_46

	if type(KatanaLook_3) == "table" then
		local Reward = KatanaLook_3.Reward

		if type(Reward) == "table" then
			flag_46 = true
		elseif flag_14 == nil or KatanaLook_3.Weapon ~= flag_14 then
			flag_46 = false
		else
			flag_46 = type(KatanaLook_3.Stage) == "number"
		end
	else
		flag_46 = false
	end

	if flag_46 then
		if flag_14 then
			Stage = KatanaLook_3.Stage
			local flag_47 = flag_14
			local Stage_2 = KatanaLook_3.Stage
			local WeaponSkinsState = WeaponSkins

			if WeaponSkinsState then
				WeaponSkinsState = WeaponSkins.WeaponSkins
			end

			local flag_48

			if type(WeaponSkinsState) == "table" then
				flag_48 = WeaponSkinsState[flag_47]
			else
				flag_48 = nil
			end

			local v_40

			if type(flag_48) == "string" then
				v_40 = Weapons.skinKey(flag_47, flag_48, Stage_2)
			else
				v_40 = Weapons.lookKey(flag_47, Stage_2)
			end

			value = Weapons.lengthAt(flag_14, KatanaLook_3.Stage)
			task.spawn(hideAgain, flag_14, v_40)
		elseif KatanaLook then
			local KatanaLook_4 = KatanaLook_3.KatanaLook
			local v_41

			if type(KatanaLook_4) == "string" then
				v_41 = KatanaLook_3.KatanaLook
			else
				v_41 = KatanaLook
			end

			KatanaLook = v_41
			value = SwordConfig.Blade.Length + Forging.upTo(KatanaLook_3.Rank).ExtraLength
		else
			waitForRank(KatanaLook_3.Rank)
		end

		local flag_49

		if text == "Done" then
			if KatanaLook then
				local KatanaLook_5 = KatanaLook
				local KatanaLooks_5 = ReplicatedStorage:FindFirstChild("KatanaLooks")
				local Katana_4

				if KatanaLooks_5 then
					Katana_4 = KatanaLooks_5:WaitForChild(KatanaLook_5, 5)
				else
					Katana_4 = nil
				end

				if Katana_4 then
					Katana_4 = Katana_4:FindFirstChild("Katana")
				end

				if Katana_4 == nil then
					flag_49 = nil
				else
					local v_42
					flag_49, v_42 = copyOf(Katana_4, true)
					KatanaLooks = v_42
				end
			else
				flag_49 = freshCopy()
			end
		else
			flag_49 = nil
		end

		if flag_49 and Name then
			flag_49:PivotTo(v_4:GetPivot())
			ForgeHilt.bare(flag_49)
			v_4:Destroy()
			Name = flag_49
			ForgeHilt.refit(flag_49, benchTop())
		elseif flag_49 then
			flag_49:Destroy()
		end
	end

	if text == "Done" then
		local v_43 = 0.9 - (os.clock() - value_25)
		task.wait((math.max(0, v_43)))

		if text == "Done" then
			if flag_3 then
				local Connection_4 = flag_3
				local Connection_5 = Connection_4.Connection

				if Connection_5 then
					Connection_5:Disconnect()
					Connection_4.Connection = nil
				end

				local Rise_2 = Connection_4.Rise
				local Bubbles_5 = Connection_4.Bubbles
				local Spatter_4 = Connection_4.Spatter
				Rise_2.Rate = 0
				Bubbles_5.Rate = 0
				Spatter_4.Rate = 0
				task.delay(2.6, function() --[[ Line: 963 ]]
					--[[
					Upvalues:
						[1] = Connection_4
					--]]
					Connection_4.Holder:Destroy()
				end)
				flag_3 = nil
			end

			moveCopy(Name, v_36, 0.45)
			task.wait(0.6)

			if text == "Done" then
				local value_26 = anvilGrip().Position:Lerp(benchTop().Position, 0.5)
				flag_15 = CFrame.lookAt(value_26 + Vector3.new(0.5, 2.6, -3.8), value_26)
				local v_44 = mark("FITTING THE HILT")
				local flag_50, v_45 = mark("The guard, the handle, the wrap, then the pommel")
				Language.bind(capturedVar_u_4, v_44)

				if flag_50 ~= nil or v_45 ~= nil then
					v_u_6 = flag_50
					Language.bind(capturedVar_u_5, flag_50, v_45)
				end

				moveCopy(Name, anvilGrip(), 0.6)
				local Name_3 = Name

				if Name_3 ~= nil and (text == "Done" and (ForgeHilt.putTogether(Name_3, benchTop()) and text == "Done")) then
					if flag_46 and flag_14 then
						local Upgrade = Weapons.step(flag_14, KatanaLook_3.Stage)
						local Name_4 = not Upgrade and "" or Upgrade.Name
						text_2 = string.format("TACHI STAGE %d   %s", KatanaLook_3.Stage, Name_4)
						Work.Visible = false
						KatanaForge.DisplayOrder = 9
						local flag_51

						if KatanaLook then
							flag_51 = lookHolder(KatanaLook)
						else
							flag_51 = nil
						end

						if flag_51 and text == "Done" then
							ForgePreview.show(flag_51, KatanaLook_3.Stage, Name_4, not Upgrade and "" or (Upgrade.Upgrade or Upgrade.Line), not (Upgrade and Upgrade.Upgrade) and "" or Upgrade.Line, mark("TACHI STAGE {stage}"))
						end

						if flag_51 then
							flag_51:Destroy()
							return
						end
					elseif flag_46 then
						text_2 = string.format("FORGE RANK %d   %s", KatanaLook_3.Rank, KatanaLook_3.Reward.Name)
						Work.Visible = false
						KatanaForge.DisplayOrder = 9
						local character_5

						if KatanaLook then
							character_5 = lookHolder(KatanaLook)
						else
							character_5 = localPlayer.Character
						end

						if character_5 and text == "Done" then
							local v_46 = tostring(KatanaLook_3.Reward.Name)
							local v_47 = tostring(KatanaLook_3.Reward.Upgrade)
							ForgePreview.show(character_5, KatanaLook_3.Rank, v_46, v_47, (tostring(KatanaLook_3.Reward.Text)))
						end

						if character_5 and character_5 ~= localPlayer.Character then
							character_5:Destroy()
							return
						end
					else
						if type(KatanaLook_3) == "table" then
							local Error = KatanaLook_3.Error

							if type(Error) == "string" then
								local v_48 = mark("THE STEEL DIDN\'T TAKE")
								local Error_2 = KatanaLook_3.Error
								Language.bind(capturedVar_u_4, v_48)

								if Error_2 ~= nil then
									v_u_6 = Error_2
									Language.bind(capturedVar_u_5, Error_2, nil)
								end
							end
						end

						local v_49 = mark("THE STEEL DIDN\'T TAKE")
						local flag_52 = mark("Something went wrong. Q to leave and try again.")
						local v_50 = mark("Something went wrong. Tap LEAVE and try again.")
						local flag_53 = mark("Something went wrong. {b} to leave and try again.")

						if flag_53 and InputMode.isGamepad() then
							flag_52 = flag_53
						elseif InputMode.isTouch() then
							flag_52 = v_50
						end

						local flag_54 = padArgs()
						Language.bind(capturedVar_u_4, v_49)
						v_u_6 = nil

						if flag_52 == v_u_6 and flag_54 == nil then
							return
						end

						v_u_6 = flag_52
						Language.bind(capturedVar_u_5, flag_52, flag_54)
					end
				end
			else
				return
			end
		else
			return
		end
	else
		return
	end
end

local function startForging_2(flag_55: string?, value_27: number?, callback: ((...any) -> ...any)?) --[[ Line: 1533 ]]
	--[[
	Upvalues:
		[1] = text
		[2] = Forge
		[3] = Hud
		[4] = t
		[5] = WeaponSkins
		[6] = flag_14
		[7] = Stage
		[8] = KatanaLook
		[9] = value
		[10] = Weapons
		[11] = localPlayer
		[12] = SwordConfig
		[13] = Forging
		[14] = Menu_2
		[15] = frame_2
		[16] = frame_3
		[17] = mark
		[18] = text_3
		[19] = label
		[20] = state_table
		[21] = InputMode
		[22] = padArgs
		[23] = amount_2
		[24] = amount
		[25] = amount_3
		[26] = flag_5
		[27] = param
		[28] = drawDots
		[29] = ReplicatedStorage
		[30] = copyOf
		[31] = KatanaLooks
		[32] = freshCopy
		[33] = enterTable
		[34] = Name
		[35] = anvilGrip
		[36] = moveCopy
		[37] = flag_15
		[38] = benchTop
		[39] = Language
		[40] = capturedVar_u_4
		[41] = v_u_6
		[42] = capturedVar_u_5
		[43] = ForgeHilt
		[44] = toHeat
	--]]
	if text ~= "Menu" or Forge == nil then
		return
	end

	text = "Starting"
	local Locked = Forge:InvokeServer("Start", flag_55 and {
		["IsA"] = nil,
		["part"] = nil,
		["Weapon"] = flag_55,
		["Stage"] = value_27
	} or nil)

	if text ~= "Starting" then
		return
	end

	if type(Locked) ~= "table" or (Locked.Locked or (Locked.Maxed or (Locked.Error ~= nil or flag_55 ~= nil and Locked.Stage ~= value_27))) then
		text = "Menu"

		if type(Locked) == "table" and Locked.Locked then
			local state_table_10 = {
				["say"] = nil,
				["isGamepad"] = nil
			}
			state_table_10.level = tonumber(Locked.Needed) or 0
			state_table_10.yours = tonumber(Locked.Level) or 0
			Hud.notice(t("That upgrade unlocks at level {level} (you\'re level {yours})", state_table_10), 4)
		else
			if type(Locked) == "table" then
				local Error_3 = Locked.Error

				if type(Error_3) == "string" and callback then
					callback(Locked.Error)
					return
				end
			end

			if flag_55 then
				Hud.notice(t("The forge couldn\'t do that just now"), 3)
			end
		end
	end

	local WeaponsUsing = WeaponSkins or {}
	local v_51, v_52, KatanaLook_8, KatanaLooks_6, Katana_5, flag_57, v_53, Name_5, state_table_11, v_54, v_55, value_28, v_56, flag_58, Reward_2, _, capturedVar_u_57, forgingFor, v_58, v_59, value_29, v_60, flag_59

	if not flag_55 then
		local character_6 = localPlayer.Character

		if character_6 ~= nil and Weapons.of(character_6) ~= Weapons.DEFAULT then
			local KatanaLook_6 = WeaponsUsing.KatanaLook

			if type(KatanaLook_6) == "string" then
				flag_14 = nil
				Stage = nil
				local KatanaLook_7 = WeaponsUsing.KatanaLook
				local v_61 = SwordConfig.Blade.Length + Forging.upTo(tonumber(WeaponsUsing.Using) or 0).ExtraLength
				value = v_61
				Menu_2.Visible = false
				frame_2.Visible = true
				frame_3.Visible = true
				text_3 = mark("Q   leave        R   back to the fire")
				local label_3 = label
				local flag_56 = state_table[text_3]

				if flag_56 and InputMode.isGamepad() then
					v_51 = t(flag_56, (padArgs()))
				else
					v_52 = t(text_3)
					v_51 = InputMode.isTouch() and "" or v_52
				end

				label_3.Text = v_51
				local Needed = Locked.Needed or 8
				amount = 0
				amount_3 = 0
				flag_5 = 0
				param = 0
				drawDots()

				if KatanaLook_7 then
					KatanaLook_8 = KatanaLook
					KatanaLooks_6 = ReplicatedStorage:FindFirstChild("KatanaLooks")

					if KatanaLooks_6 then
						Katana_5 = KatanaLooks_6:WaitForChild(KatanaLook_8, 5)
					else
						Katana_5 = nil
					end

					if Katana_5 then
						Katana_5 = Katana_5:FindFirstChild("Katana")
					end

					if Katana_5 == nil then
						flag_57 = nil
					else
						flag_57, v_53 = copyOf(Katana_5, true)
						KatanaLooks = v_53
					end
				else
					flag_57 = freshCopy()
				end

				if text == "Starting" then
					if flag_57 == nil then
						enterTable.leave()
						return
					else
						Name = flag_57

						if flag_55 then
							Name_5 = Weapons.step(flag_55, value_27 or 0)
							state_table_11 = {
								["fromOffset"] = nil,
								["Size"] = nil,
								["stage"] = value_27,
								["name"] = not Name_5 and "" or Name_5.Name
							}
							text = "Prepare"
							v_54, v_55 = anvilGrip()
							moveCopy(Name, v_54, v_55)
							value_28 = anvilGrip().Position:Lerp(benchTop().Position, 0.5)
							flag_15 = CFrame.lookAt(value_28 + Vector3.new(0.5, 2.6, -3.8), value_28)
							v_56 = mark("TAKING OFF THE HILT")
							flag_58 = mark("STAGE {stage}   {name}")
							Language.bind(capturedVar_u_4, v_56)

							if flag_58 ~= nil or state_table_11 ~= nil then
								v_u_6 = flag_58
								Language.bind(capturedVar_u_5, flag_58, state_table_11)
							end

							task.spawn(function() --[[ Line: 1600 ]]
								--[[
								Upvalues:
									[1] = ForgeHilt
									[2] = flag_57
									[3] = benchTop
									[4] = text
									[5] = Name
									[6] = toHeat
								--]]
								if ForgeHilt.takeApart(flag_57, benchTop()) and (text == "Prepare" and Name == flag_57) then
									toHeat()
								end
							end)
						else
							Reward_2 = Locked.Reward

							if type(Reward_2) == "table" then
								capturedVar_u_57 = tostring(Reward_2.Name)
							else
								capturedVar_u_57 = nil
							end

							forgingFor = function() --[[ Line: 1610 ]]
								--[[
								Upvalues:
									[1] = Locked
									[2] = capturedVar_u_57
									[3] = t
								--]]
								return {
									nil,
									["FindFirstChild"] = nil,
									["rank"] = (Locked.Rank or 0) + 1,
									["name"] = capturedVar_u_57 or t("the next rank")
								}
							end

							text = "Prepare"
							v_58, v_59 = anvilGrip()
							moveCopy(Name, v_58, v_59)
							value_29 = anvilGrip().Position:Lerp(benchTop().Position, 0.5)
							flag_15 = CFrame.lookAt(value_29 + Vector3.new(0.5, 2.6, -3.8), value_29)
							v_60 = mark("TAKING OFF THE HILT")
							flag_59 = mark("Forging for rank {rank}: {name}.  The pommel, the wrap, the handle, then the guard")
							Language.bind(capturedVar_u_4, v_60)

							if flag_59 ~= nil or forgingFor ~= nil then
								v_u_6 = flag_59
								Language.bind(capturedVar_u_5, flag_59, forgingFor)
							end

							task.spawn(function() --[[ Line: 1618 ]]
								--[[
								Upvalues:
									[1] = ForgeHilt
									[2] = flag_57
									[3] = benchTop
									[4] = text
									[5] = Name
									[6] = toHeat
									[7] = mark
									[8] = forgingFor
									[9] = v_u_6
									[10] = Language
									[11] = capturedVar_u_5
								--]]
								if ForgeHilt.takeApart(flag_57, benchTop()) and (text == "Prepare" and Name == flag_57) then
									toHeat()
									local flag_60 = mark("Forging for rank {rank}: {name}.  Grab the bellows handle and drag it up and down")
									local forgingFor_2 = forgingFor

									if flag_60 == v_u_6 and forgingFor_2 == nil then
										return
									end

									v_u_6 = flag_60
									Language.bind(capturedVar_u_5, flag_60, forgingFor_2)
								end
							end)
						end
					end
				else
					if flag_57 then
						flag_57:Destroy()
					end

					return
				end
			end
		end

		flag_14 = nil
		Stage = nil
		value = nil
		Menu_2.Visible = false
		frame_2.Visible = true
		frame_3.Visible = true
		text_3 = mark("Q   leave        R   back to the fire")
		local label_3 = label
		local flag_56 = state_table[text_3]

		if flag_56 and InputMode.isGamepad() then
			v_51 = t(flag_56, (padArgs()))
		else
			v_52 = t(text_3)
			v_51 = InputMode.isTouch() and "" or v_52
		end

		label_3.Text = v_51
		local Needed_2 = Locked.Needed or 8
		amount = 0
		amount_3 = 0
		flag_5 = 0
		param = 0
		drawDots()

		if nil then
			KatanaLook_8 = KatanaLook
			KatanaLooks_6 = ReplicatedStorage:FindFirstChild("KatanaLooks")

			if KatanaLooks_6 then
				Katana_5 = KatanaLooks_6:WaitForChild(KatanaLook_8, 5)
			else
				Katana_5 = nil
			end

			if Katana_5 then
				Katana_5 = Katana_5:FindFirstChild("Katana")
			end

			if Katana_5 == nil then
				flag_57 = nil
			else
				flag_57, v_53 = copyOf(Katana_5, true)
				KatanaLooks = v_53
			end
		else
			flag_57 = freshCopy()
		end

		if text == "Starting" then
			if flag_57 == nil then
				enterTable.leave()
				return
			else
				Name = flag_57

				if flag_55 then
					Name_5 = Weapons.step(flag_55, value_27 or 0)
					state_table_11 = {
						["fromOffset"] = nil,
						["Size"] = nil,
						["stage"] = value_27,
						["name"] = not Name_5 and "" or Name_5.Name
					}
					text = "Prepare"
					v_54, v_55 = anvilGrip()
					moveCopy(Name, v_54, v_55)
					value_28 = anvilGrip().Position:Lerp(benchTop().Position, 0.5)
					flag_15 = CFrame.lookAt(value_28 + Vector3.new(0.5, 2.6, -3.8), value_28)
					v_56 = mark("TAKING OFF THE HILT")
					flag_58 = mark("STAGE {stage}   {name}")
					Language.bind(capturedVar_u_4, v_56)

					if flag_58 ~= nil or state_table_11 ~= nil then
						v_u_6 = flag_58
						Language.bind(capturedVar_u_5, flag_58, state_table_11)
					end

					task.spawn(function() --[[ Line: 1600 ]]
						--[[
						Upvalues:
							[1] = ForgeHilt
							[2] = flag_57
							[3] = benchTop
							[4] = text
							[5] = Name
							[6] = toHeat
						--]]
						if ForgeHilt.takeApart(flag_57, benchTop()) and (text == "Prepare" and Name == flag_57) then
							toHeat()
						end
					end)
				else
					Reward_2 = Locked.Reward

					if type(Reward_2) == "table" then
						capturedVar_u_57 = tostring(Reward_2.Name)
					else
						capturedVar_u_57 = nil
					end

					forgingFor = function() --[[ Line: 1610 ]]
						--[[
						Upvalues:
							[1] = Locked
							[2] = capturedVar_u_57
							[3] = t
						--]]
						return {
							nil,
							["FindFirstChild"] = nil,
							["rank"] = (Locked.Rank or 0) + 1,
							["name"] = capturedVar_u_57 or t("the next rank")
						}
					end

					text = "Prepare"
					v_58, v_59 = anvilGrip()
					moveCopy(Name, v_58, v_59)
					value_29 = anvilGrip().Position:Lerp(benchTop().Position, 0.5)
					flag_15 = CFrame.lookAt(value_29 + Vector3.new(0.5, 2.6, -3.8), value_29)
					v_60 = mark("TAKING OFF THE HILT")
					flag_59 = mark("Forging for rank {rank}: {name}.  The pommel, the wrap, the handle, then the guard")
					Language.bind(capturedVar_u_4, v_60)

					if flag_59 ~= nil or forgingFor ~= nil then
						v_u_6 = flag_59
						Language.bind(capturedVar_u_5, flag_59, forgingFor)
					end

					task.spawn(function() --[[ Line: 1618 ]]
						--[[
						Upvalues:
							[1] = ForgeHilt
							[2] = flag_57
							[3] = benchTop
							[4] = text
							[5] = Name
							[6] = toHeat
							[7] = mark
							[8] = forgingFor
							[9] = v_u_6
							[10] = Language
							[11] = capturedVar_u_5
						--]]
						if ForgeHilt.takeApart(flag_57, benchTop()) and (text == "Prepare" and Name == flag_57) then
							toHeat()
							local flag_60 = mark("Forging for rank {rank}: {name}.  Grab the bellows handle and drag it up and down")
							local forgingFor_2 = forgingFor

							if flag_60 == v_u_6 and forgingFor_2 == nil then
								return
							end

							v_u_6 = flag_60
							Language.bind(capturedVar_u_5, flag_60, forgingFor_2)
						end
					end)
				end
			end
		else
			if flag_57 then
				flag_57:Destroy()
			end

			return
		end
	end

	local WeaponsUsingTable = WeaponsUsing.WeaponsUsing
	local flag_62, flag_63

	if type(WeaponsUsingTable) == "table" then
		local flag_61 = WeaponsUsingTable[flag_55]

		if type(flag_61) == "number" then
			local v_64 = WeaponsUsingTable[flag_55]
			flag_14 = flag_55
			Stage = v_64
			local WeaponSkinsData = WeaponSkins

			if WeaponSkinsData then
				WeaponSkinsData = WeaponSkins.WeaponSkins
			end

			if type(WeaponSkinsData) == "table" then
				flag_62 = WeaponSkinsData[flag_55]
			else
				flag_62 = nil
			end

			if type(flag_62) == "string" then
				flag_63 = Weapons.skinKey(flag_55, flag_62, v_64)
			else
				flag_63 = Weapons.lookKey(flag_55, v_64)
			end

			local v_65 = Weapons.lengthAt(flag_55, v_64)
			value = v_65
			Menu_2.Visible = false
			frame_2.Visible = true
			frame_3.Visible = true
			text_3 = mark("Q   leave        R   back to the fire")
			local label_3 = label
			local flag_56 = state_table[text_3]

			if flag_56 and InputMode.isGamepad() then
				v_51 = t(flag_56, (padArgs()))
			else
				v_52 = t(text_3)
				v_51 = InputMode.isTouch() and "" or v_52
			end

			label_3.Text = v_51
			local Needed_3 = Locked.Needed or 8
			amount = 0
			amount_3 = 0
			flag_5 = 0
			param = 0
			drawDots()

			if flag_63 then
				KatanaLook_8 = KatanaLook
				KatanaLooks_6 = ReplicatedStorage:FindFirstChild("KatanaLooks")

				if KatanaLooks_6 then
					Katana_5 = KatanaLooks_6:WaitForChild(KatanaLook_8, 5)
				else
					Katana_5 = nil
				end

				if Katana_5 then
					Katana_5 = Katana_5:FindFirstChild("Katana")
				end

				if Katana_5 == nil then
					flag_57 = nil
				else
					flag_57, v_53 = copyOf(Katana_5, true)
					KatanaLooks = v_53
				end
			else
				flag_57 = freshCopy()
			end

			if text == "Starting" then
				if flag_57 == nil then
					enterTable.leave()
					return
				else
					Name = flag_57

					if flag_55 then
						Name_5 = Weapons.step(flag_55, value_27 or 0)
						state_table_11 = {
							["fromOffset"] = nil,
							["Size"] = nil,
							["stage"] = value_27,
							["name"] = not Name_5 and "" or Name_5.Name
						}
						text = "Prepare"
						v_54, v_55 = anvilGrip()
						moveCopy(Name, v_54, v_55)
						value_28 = anvilGrip().Position:Lerp(benchTop().Position, 0.5)
						flag_15 = CFrame.lookAt(value_28 + Vector3.new(0.5, 2.6, -3.8), value_28)
						v_56 = mark("TAKING OFF THE HILT")
						flag_58 = mark("STAGE {stage}   {name}")
						Language.bind(capturedVar_u_4, v_56)

						if flag_58 ~= nil or state_table_11 ~= nil then
							v_u_6 = flag_58
							Language.bind(capturedVar_u_5, flag_58, state_table_11)
						end

						task.spawn(function() --[[ Line: 1600 ]]
							--[[
							Upvalues:
								[1] = ForgeHilt
								[2] = flag_57
								[3] = benchTop
								[4] = text
								[5] = Name
								[6] = toHeat
							--]]
							if ForgeHilt.takeApart(flag_57, benchTop()) and (text == "Prepare" and Name == flag_57) then
								toHeat()
							end
						end)
					else
						Reward_2 = Locked.Reward

						if type(Reward_2) == "table" then
							capturedVar_u_57 = tostring(Reward_2.Name)
						else
							capturedVar_u_57 = nil
						end

						forgingFor = function() --[[ Line: 1610 ]]
							--[[
							Upvalues:
								[1] = Locked
								[2] = capturedVar_u_57
								[3] = t
							--]]
							return {
								nil,
								["FindFirstChild"] = nil,
								["rank"] = (Locked.Rank or 0) + 1,
								["name"] = capturedVar_u_57 or t("the next rank")
							}
						end

						text = "Prepare"
						v_58, v_59 = anvilGrip()
						moveCopy(Name, v_58, v_59)
						value_29 = anvilGrip().Position:Lerp(benchTop().Position, 0.5)
						flag_15 = CFrame.lookAt(value_29 + Vector3.new(0.5, 2.6, -3.8), value_29)
						v_60 = mark("TAKING OFF THE HILT")
						flag_59 = mark("Forging for rank {rank}: {name}.  The pommel, the wrap, the handle, then the guard")
						Language.bind(capturedVar_u_4, v_60)

						if flag_59 ~= nil or forgingFor ~= nil then
							v_u_6 = flag_59
							Language.bind(capturedVar_u_5, flag_59, forgingFor)
						end

						task.spawn(function() --[[ Line: 1618 ]]
							--[[
							Upvalues:
								[1] = ForgeHilt
								[2] = flag_57
								[3] = benchTop
								[4] = text
								[5] = Name
								[6] = toHeat
								[7] = mark
								[8] = forgingFor
								[9] = v_u_6
								[10] = Language
								[11] = capturedVar_u_5
							--]]
							if ForgeHilt.takeApart(flag_57, benchTop()) and (text == "Prepare" and Name == flag_57) then
								toHeat()
								local flag_60 = mark("Forging for rank {rank}: {name}.  Grab the bellows handle and drag it up and down")
								local forgingFor_2 = forgingFor

								if flag_60 == v_u_6 and forgingFor_2 == nil then
									return
								end

								v_u_6 = flag_60
								Language.bind(capturedVar_u_5, flag_60, forgingFor_2)
							end
						end)
					end
				end
			else
				if flag_57 then
					flag_57:Destroy()
				end

				return
			end
		end
	end

	local v_64 = (value_27 or 1) - 1
	flag_14 = flag_55
	Stage = v_64
	local WeaponSkinsData = WeaponSkins

	if WeaponSkinsData then
		WeaponSkinsData = WeaponSkins.WeaponSkins
	end

	if type(WeaponSkinsData) == "table" then
		flag_62 = WeaponSkinsData[flag_55]
	else
		flag_62 = nil
	end

	if type(flag_62) == "string" then
		flag_63 = Weapons.skinKey(flag_55, flag_62, v_64)
	else
		flag_63 = Weapons.lookKey(flag_55, v_64)
	end

	local v_65 = Weapons.lengthAt(flag_55, v_64)
	value = v_65
	Menu_2.Visible = false
	frame_2.Visible = true
	frame_3.Visible = true
	text_3 = mark("Q   leave        R   back to the fire")
	local label_3 = label
	local flag_56 = state_table[text_3]

	if flag_56 and InputMode.isGamepad() then
		v_51 = t(flag_56, (padArgs()))
	else
		v_52 = t(text_3)
		v_51 = InputMode.isTouch() and "" or v_52
	end

	label_3.Text = v_51
	local Needed_4 = Locked.Needed or 8
	amount = 0
	amount_3 = 0
	flag_5 = 0
	param = 0
	drawDots()

	if flag_63 then
		KatanaLook_8 = KatanaLook
		KatanaLooks_6 = ReplicatedStorage:FindFirstChild("KatanaLooks")

		if KatanaLooks_6 then
			Katana_5 = KatanaLooks_6:WaitForChild(KatanaLook_8, 5)
		else
			Katana_5 = nil
		end

		if Katana_5 then
			Katana_5 = Katana_5:FindFirstChild("Katana")
		end

		if Katana_5 == nil then
			flag_57 = nil
		else
			flag_57, v_53 = copyOf(Katana_5, true)
			KatanaLooks = v_53
		end
	else
		flag_57 = freshCopy()
	end

	if text == "Starting" then
		if flag_57 == nil then
			enterTable.leave()
			return
		else
			Name = flag_57

			if flag_55 then
				Name_5 = Weapons.step(flag_55, value_27 or 0)
				state_table_11 = {
					["fromOffset"] = nil,
					["Size"] = nil,
					["stage"] = value_27,
					["name"] = not Name_5 and "" or Name_5.Name
				}
				text = "Prepare"
				v_54, v_55 = anvilGrip()
				moveCopy(Name, v_54, v_55)
				value_28 = anvilGrip().Position:Lerp(benchTop().Position, 0.5)
				flag_15 = CFrame.lookAt(value_28 + Vector3.new(0.5, 2.6, -3.8), value_28)
				v_56 = mark("TAKING OFF THE HILT")
				flag_58 = mark("STAGE {stage}   {name}")
				Language.bind(capturedVar_u_4, v_56)

				if flag_58 ~= nil or state_table_11 ~= nil then
					v_u_6 = flag_58
					Language.bind(capturedVar_u_5, flag_58, state_table_11)
				end

				task.spawn(function() --[[ Line: 1600 ]]
					--[[
					Upvalues:
						[1] = ForgeHilt
						[2] = flag_57
						[3] = benchTop
						[4] = text
						[5] = Name
						[6] = toHeat
					--]]
					if ForgeHilt.takeApart(flag_57, benchTop()) and (text == "Prepare" and Name == flag_57) then
						toHeat()
					end
				end)
			else
				Reward_2 = Locked.Reward

				if type(Reward_2) == "table" then
					capturedVar_u_57 = tostring(Reward_2.Name)
				else
					capturedVar_u_57 = nil
				end

				forgingFor = function() --[[ Line: 1610 ]]
					--[[
					Upvalues:
						[1] = Locked
						[2] = capturedVar_u_57
						[3] = t
					--]]
					return {
						nil,
						["FindFirstChild"] = nil,
						["rank"] = (Locked.Rank or 0) + 1,
						["name"] = capturedVar_u_57 or t("the next rank")
					}
				end

				text = "Prepare"
				v_58, v_59 = anvilGrip()
				moveCopy(Name, v_58, v_59)
				value_29 = anvilGrip().Position:Lerp(benchTop().Position, 0.5)
				flag_15 = CFrame.lookAt(value_29 + Vector3.new(0.5, 2.6, -3.8), value_29)
				v_60 = mark("TAKING OFF THE HILT")
				flag_59 = mark("Forging for rank {rank}: {name}.  The pommel, the wrap, the handle, then the guard")
				Language.bind(capturedVar_u_4, v_60)

				if flag_59 ~= nil or forgingFor ~= nil then
					v_u_6 = flag_59
					Language.bind(capturedVar_u_5, flag_59, forgingFor)
				end

				task.spawn(function() --[[ Line: 1618 ]]
					--[[
					Upvalues:
						[1] = ForgeHilt
						[2] = flag_57
						[3] = benchTop
						[4] = text
						[5] = Name
						[6] = toHeat
						[7] = mark
						[8] = forgingFor
						[9] = v_u_6
						[10] = Language
						[11] = capturedVar_u_5
					--]]
					if ForgeHilt.takeApart(flag_57, benchTop()) and (text == "Prepare" and Name == flag_57) then
						toHeat()
						local flag_60 = mark("Forging for rank {rank}: {name}.  Grab the bellows handle and drag it up and down")
						local forgingFor_2 = forgingFor

						if flag_60 == v_u_6 and forgingFor_2 == nil then
							return
						end

						v_u_6 = flag_60
						Language.bind(capturedVar_u_5, flag_60, forgingFor_2)
					end
				end)
			end
		end
	else
		if flag_57 then
			flag_57:Destroy()
		end

		return
	end
end

local function reforge(param_40: number) --[[ Line: 1628 ]]
	--[[
	Upvalues:
		[1] = text
		[2] = Forge
		[3] = Hud
		[4] = t
		[5] = localPlayer
		[6] = Weapons
		[7] = waitForUsing
		[8] = Menu_2
		[9] = Work
		[10] = KatanaForge
		[11] = lookHolder
		[12] = ForgePreview
	--]]
	if text == "Menu" and Forge ~= nil then
		local KatanaLook_9 = Forge:InvokeServer("Reforge", param_40)

		if "Reforging" == "Reforging" then
			if type(KatanaLook_9) == "table" then
				local Reward_3 = KatanaLook_9.Reward

				if type(Reward_3) == "table" then
					local character_7 = localPlayer.Character
					local v_66

					if character_7 == nil and true or Weapons.of(character_7) == Weapons.DEFAULT then
						character_7 = nil
					else
						v_66 = KatanaLook_9.KatanaLook

						if type(v_66) == "string" then
							local KatanaLook_10 = KatanaLook_9.KatanaLook
						else
							character_7 = nil
						end
					end

					if character_7 == nil then
						waitForUsing(param_40)
					end

					if text == "Reforging" then
						Menu_2.Visible = false
						Work.Visible = false
						KatanaForge.DisplayOrder = 9

						if character_7 then
							v_66 = lookHolder(character_7)
						else
							v_66 = localPlayer.Character
						end

						if v_66 and "Done" == "Done" then
							local v_67 = tostring(KatanaLook_9.Reward.Name)
							local v_68 = tostring(KatanaLook_9.Reward.Upgrade)
							ForgePreview.show(v_66, param_40, v_67, v_68, (tostring(KatanaLook_9.Reward.Text)))
						end

						if v_66 and v_66 ~= localPlayer.Character then
							v_66:Destroy()
						end
					end
				end
			end

			text = "Menu"
			Hud.notice(t("The forge couldn\'t do that just now"), 3)
		end
	else
		return
	end
end

local function reforgeStage(flag_64: string, flag_65: number) --[[ Line: 1668 ]]
	--[[
	Upvalues:
		[1] = text
		[2] = Forge
		[3] = Hud
		[4] = t
		[5] = localPlayer
		[6] = Menu_2
		[7] = Work
		[8] = KatanaForge
		[9] = Weapons
		[10] = text_2
		[11] = hideAgain
		[12] = WeaponSkins
		[13] = lookHolder
		[14] = ForgePreview
		[15] = mark
	--]]
	if text == "Menu" and Forge ~= nil then
		local Upgrade_2 = Forge:InvokeServer("Reforge", {
			["IsA"] = nil,
			["part"] = nil,
			["Weapon"] = flag_64,
			["Stage"] = flag_65
		})

		if "Reforging" == "Reforging" then
			if type(Upgrade_2) == "table" and (Upgrade_2.Weapon == flag_64 and Upgrade_2.Stage == flag_65) then
				Upgrade_2 = os.clock()

				while localPlayer:GetAttribute(flag_64 .. "Using") ~= flag_65 and os.clock() - Upgrade_2 < 3 do
					task.wait(0.05)
				end

				if text == "Reforging" then
					Menu_2.Visible = false
					Work.Visible = false
					KatanaForge.DisplayOrder = 9
					Upgrade_2 = Weapons.step(flag_64, flag_65)
					text_2 = string.format("TACHI STAGE %d   %s", flag_65, not Upgrade_2 and "" or Upgrade_2.Name)
					local spawn = task.spawn
					local v_69 = hideAgain
					local WeaponSkins_2 = WeaponSkins

					if WeaponSkins_2 then
						WeaponSkins_2 = WeaponSkins.WeaponSkins
					end

					local flag_66

					if type(WeaponSkins_2) == "table" then
						flag_66 = WeaponSkins_2[flag_64]
					else
						flag_66 = nil
					end

					if type(flag_66) == "string" then
						WeaponSkins_2 = Weapons.skinKey(flag_64, flag_66, flag_65)
					else
						WeaponSkins_2 = Weapons.lookKey(flag_64, flag_65)
					end

					spawn(v_69, flag_64, WeaponSkins_2)
					v_69 = WeaponSkins

					if v_69 then
						v_69 = WeaponSkins.WeaponSkins
					end

					if type(v_69) == "table" then
						spawn = v_69[flag_64]
					else
						spawn = nil
					end

					if type(spawn) == "string" then
						v_69 = Weapons.skinKey(flag_64, spawn, flag_65)
					else
						v_69 = Weapons.lookKey(flag_64, flag_65)
					end

					spawn = lookHolder(v_69)

					if spawn and "Done" == "Done" then
						ForgePreview.show(spawn, flag_65, not Upgrade_2 and "" or Upgrade_2.Name, not Upgrade_2 and "" or (Upgrade_2.Upgrade or Upgrade_2.Line), not (Upgrade_2 and Upgrade_2.Upgrade) and "" or Upgrade_2.Line, mark("TACHI STAGE {stage}"))
					end

					if spawn then
						spawn:Destroy()
					end
				end
			else
				text = "Menu"
				Hud.notice(t("The forge couldn\'t do that just now"), 3)
				return
			end
		else
			return
		end
	else
		return
	end
end

local function textWidth(value_30: string, Weight: userdata, value_31: number) --[[ Line: 1708 ]]
	--[[
	Upvalues:
		[1] = entryData
		[2] = TextService
	--]]
	local v_70 = value_30 .. "|" .. value_31 .. "|" .. Weight.Weight.Name
	local flag_67 = entryData[v_70]

	if flag_67 then
		return flag_67
	end

	local GetTextBoundsParams = Instance.new("GetTextBoundsParams")
	GetTextBoundsParams.Text = value_30
	GetTextBoundsParams.Font = Weight
	GetTextBoundsParams.Size = value_31
	GetTextBoundsParams.Width = 10000
	local v_71, X_2 = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams)

	if v_71 then
		v_71 = X_2.X
		X_2 = math.ceil(v_71)
	else
		X_2 = (utf8.len(value_30) or #value_30) * value_31 * 0.8
	end

	entryData[v_70] = X_2
	return X_2
end

local function paintRow(GuiState: userdata, flag_68: number) --[[ Line: 1730 ]]
	--[[
	Upvalues:
		[1] = param_2
		[2] = color_4
		[3] = color
		[4] = color_2
		[5] = TweenService
	--]]
	local GuiState_2 = GuiState.GuiState
	local flag_69 = GuiState_2 == Enum.GuiState.Press
	local flag_70 = flag_69 or GuiState_2 == Enum.GuiState.Hover

	if flag_68 == param_2 then
		local state_table_12 = {
			["Character"] = nil,
			["HumanoidRootPart"] = 0
		}
		local color_7

		if flag_69 then
			color_7 = color_4:Lerp(color, 0.35)
		elseif flag_70 then
			color_7 = color_4:Lerp(color_2, 0.15)
		else
			color_7 = color_4
		end

		state_table_12.BackgroundColor3 = color_7
	else
		local state_table_13 = {
			["Character"] = nil,
			["HumanoidRootPart"] = nil,
			["BackgroundColor3"] = color_2,
			["BackgroundTransparency"] = flag_69 and 0.65 or (flag_70 and 0.82 or 1)
		}
	end

	TweenService:Create(GuiState, TweenInfo.new(0.1), GuiState_2):Play()
end

local function paintAction() --[[ Line: 1744 ]]
	--[[
	Upvalues:
		[1] = startForging
		[2] = Action_2
		[3] = TweenService
		[4] = color_4
		[5] = color
		[6] = color_2
	--]]
	local flag_71 = startForging ~= nil
	local GuiState_3 = Action_2.GuiState
	local v_72

	if flag_71 then
		v_72 = GuiState_3 == Enum.GuiState.Press
	else
		v_72 = flag_71
	end

	local color_8

	if flag_71 then
		color_8 = v_72 or GuiState_3 == Enum.GuiState.Hover
	else
		color_8 = flag_71
	end

	local tweenInfo = TweenInfo.new(0.1)
	local state_table_14 = {
		["Decal"] = nil,
		["LocalTransparencyModifier"] = nil,
		["holdStill"] = nil
	}

	if v_72 then
		v_72 = color_4:Lerp(color, 0.35)
	elseif color_8 then
		v_72 = color_4:Lerp(color_2, 0.15)
	else
		v_72 = color_4
	end

	state_table_14.BackgroundColor3 = v_72
	state_table_14.BackgroundTransparency = flag_71 and 0 or 0.6
	state_table_14.TextTransparency = flag_71 and 0 or 0.45
	TweenService:Create(Action_2, tweenInfo, state_table_14):Play()
	Action_2:SetAttribute("Quiet", not flag_71 and true or nil)
end

local function pickRank(flag_72: number) --[[ Line: 1762 ]]
	--[[
	Upvalues:
		[1] = WeaponSkins
		[2] = param_2
		[3] = Forging
		[4] = UpgradeTable
		[5] = Language
		[6] = t
		[7] = Action_2
		[8] = mark
		[9] = startForging
		[10] = startForging_2
		[11] = reforge
		[12] = paintAction
		[13] = collection
		[14] = paintRow
	--]]
	if WeaponSkins ~= nil then
		param_2 = flag_72
		local flag_73 = tonumber(v_5.Rank) or 0
		local flag_74 = tonumber(v_5.Using) or flag_73
		local flag_75 = tonumber(v_5.Level) or 1
		local Upgrade_3 = Forging.reward(flag_72)
		UpgradeTable.Rank.Text = Language.spaced(t("FORGE RANK {rank}"), {
			["Decal"] = nil,
			["rank"] = flag_72
		})
		UpgradeTable.Name.Text = string.upper(Upgrade_3.Name)
		UpgradeTable.Upgrade.Text = t(Upgrade_3.Upgrade)
		UpgradeTable.Look.Text = t(Upgrade_3.Text)
		UpgradeTable.Look.Visible = true
		Action_2.Visible = true
		local v_73 = nil
		local v_74

		if flag_73 < flag_72 then
			v_74 = mark("BEGIN FORGING")

			if Forging.levelFor(flag_72) <= flag_75 then
				startForging = startForging_2
			else
				startForging = nil
				v_73 = t("That upgrade unlocks at level {level} (you\'re level {yours})", {
					["token"] = nil,
					["ButtonL2"] = nil,
					["level"] = Forging.levelFor(flag_72),
					["yours"] = flag_75
				})
			end
		elseif flag_72 == flag_74 then
			v_74 = mark("IN USE")
			startForging = nil
		else
			v_74 = mark("SWAP")

			startForging = function() --[[ Line: 1792 ]]
				--[[
				Upvalues:
					[1] = reforge
					[2] = flag_72
				--]]
				task.spawn(reforge, flag_72)
			end
		end

		Action_2.Text = Language.spaced(t(v_74))
		UpgradeTable.Note.Text = v_73 or ""
		UpgradeTable.Note.Visible = v_73 ~= nil
		paintAction()

		for index_25, collection_8 in collection do
			paintRow(collection_8, index_25)
		end
	end
end

local capturedVar_u_75 = nil

local function pickStage(flag_76: number) --[[ Line: 1815 ]]
	--[[
	Upvalues:
		[1] = WeaponSkins
		[2] = text_4
		[3] = param_2
		[4] = Weapons
		[5] = UpgradeTable
		[6] = Language
		[7] = t
		[8] = Action_2
		[9] = Economy
		[10] = startForging
		[11] = capturedVar_u_75
		[12] = reforgeStage
		[13] = paintAction
		[14] = collection
		[15] = paintRow
	--]]
	local WeaponsUsing_2 = WeaponSkins
	local WeaponsTable

	if WeaponsUsing_2 then
		WeaponsTable = WeaponsUsing_2.Weapons
	else
		WeaponsTable = nil
	end

	local value_32

	if type(WeaponsTable) == "table" then
		value_32 = WeaponsTable[text_4]
	else
		value_32 = nil
	end

	if WeaponsUsing_2 ~= nil and type(value_32) == "number" then
		local WeaponsUsingState = WeaponsUsing_2.WeaponsUsing
		local flag_78

		if type(WeaponsUsingState) == "table" then
			local flag_77 = WeaponsUsingState[v_6]

			if type(flag_77) == "number" then
				flag_78 = WeaponsUsingState[v_6]
			else
				flag_78 = value_32
			end
		else
			flag_78 = value_32
		end

		param_2 = flag_76
		local Upgrade_4 = Weapons.step(text_4, flag_76)
		UpgradeTable.Rank.Text = Language.spaced(t("TACHI STAGE {stage}"), {
			["Decal"] = nil,
			["stage"] = flag_76
		})
		UpgradeTable.Name.Text = not Upgrade_4 and "" or Upgrade_4.Name
		UpgradeTable.Upgrade.Text = not Upgrade_4 and "" or t(Upgrade_4.Upgrade or Upgrade_4.Line)
		UpgradeTable.Look.Text = not (Upgrade_4 and Upgrade_4.Upgrade) and "" or t(Upgrade_4.Line)
		UpgradeTable.Look.Visible = UpgradeTable.Look.Text ~= ""
		Action_2.Visible = true
		local v_76 = nil

		if flag_76 == value_32 + 1 and Upgrade_4 then
			local v_77 = tonumber(WeaponsUsing_2.Rank) or 0
			local v_78 = tonumber(WeaponsUsing_2.Level) or 1
			local flag_79, v_79 = Weapons.blockedBy(v_6, flag_76, v_77, v_78)
			Action_2.Text = Language.spaced(t("RESTORE {price}"), {
				["ButtonB"] = nil,
				["price"] = Economy.format(Upgrade_4.Ryo or 0)
			})

			if flag_79 == "Rank" then
				startForging = nil
				v_76 = t("Unlocks at forge rank {rank} (highest forged: rank {forged})", {
					["Text"] = nil,
					["showKeys"] = nil,
					["rank"] = v_79,
					["forged"] = v_77
				})
			elseif flag_79 == "Level" then
				startForging = nil
				v_76 = t("Unlocks at level {level} (current: level {current})", {
					["Position"] = nil,
					["X"] = nil,
					["level"] = v_79,
					["current"] = v_78
				})
			else
				startForging = function() --[[ Line: 1848 ]]
					--[[
					Upvalues:
						[1] = capturedVar_u_75
						[2] = v_6
						[3] = flag_76
					--]]
					task.spawn(capturedVar_u_75, v_6, flag_76)
				end
			end
		elseif flag_76 == flag_78 then
			Action_2.Text = Language.spaced(t("IN USE"))
			startForging = nil
		else
			Action_2.Text = Language.spaced(t("SWAP"))

			startForging = function() --[[ Line: 1857 ]]
				--[[
				Upvalues:
					[1] = reforgeStage
					[2] = v_6
					[3] = flag_76
				--]]
				task.spawn(reforgeStage, v_6, flag_76)
			end
		end

		UpgradeTable.Note.Text = v_76 or ""
		UpgradeTable.Note.Visible = v_76 ~= nil
		paintAction()

		for index_26, collection_9 in collection do
			paintRow(collection_9, index_26)
		end
	end
end

local function pickLine(param_41: number) --[[ Line: 1871 ]]
	--[[
	Upvalues:
		[1] = text_4
		[2] = pickRank
		[3] = pickStage
	--]]
	if text_4 == "Katana" then
		pickRank(param_41)
	else
		pickStage(param_41)
	end
end

local function placeMenu() --[[ Line: 1887 ]]
	--[[
	Upvalues:
		[1] = KatanaForge
		[2] = Menu_2
		[3] = flag_12
		[4] = ScreenScale
		[5] = GuiService
		[6] = InputMode
		[7] = MenuScroll
		[8] = uiStyle
	--]]
	if KatanaForge == nil or (Menu_2 == nil or flag_12 == nil) then
		return
	else
		local value_33 = ScreenScale.get()
		local value_34 = math.max(value_33, 0.01)
		value_33 = KatanaForge.AbsoluteSize.Y / value_34

		if value_33 >= 1 then
			local Y_2 = GuiService:GetGuiInset().Y
			local value_35 = (math.max(Y_2, GuiService.TopbarInset.Max.Y) + 6) / value_34
			local flag_80 = value_33 - (InputMode.isTouch() and 12 or 30)
			MenuScroll.fit(flag_12, flag_80 - value_35 - 36)
			Y_2 = uiStyle
			local value_36 = 50 + (not Y_2 and 0 or Y_2.AbsoluteContentSize.Y / value_34)
			Y_2 = MenuScroll.height(flag_12)
			value_34 = math.max(Y_2, value_36) + 36
			value_36 = value_33 / 2 + 20
			value_33 = value_35 + value_34 / 2
			local flag_81 = math.max(value_36, value_33)
			value_33 = value_35 + value_34 / 2
			value_35 = flag_80 - value_34 / 2
			flag_80 = math.max(value_33, value_35)
			value_35 = math.min(flag_81, flag_80)
			flag_80 = Menu_2
			flag_81 = value_35 - value_36

			if math.abs(flag_81) < 0.5 then
				local uDim2 = UDim2.new(0, 56, 0.5, 20)
			else
				value_33 = value_35 + 0.5
				local uDim2_2 = UDim2.new(0, 56, 0, (math.floor(value_33)))
			end

			flag_80.Position = flag_81
		end
	end
end

local function showMenu(WeaponsUsing_3) --[[ Line: 1922 ]]
	--[[
	Upvalues:
		[1] = amount_8
		[2] = WeaponSkins
		[3] = text_4
		[4] = Weapons
		[5] = t
		[6] = Language
		[7] = Forging
		[8] = textWidth
		[9] = font_3
		[10] = mark
		[11] = Economy
		[12] = DrawStyles
		[13] = font
		[14] = text
		[15] = flag_12
		[16] = collection
		[17] = entryState
		[18] = capturedVar_u_4
		[19] = v_u_6
		[20] = capturedVar_u_5
		[21] = color_2
		[22] = color
		[23] = capturedVar_u_1
		[24] = color_4
		[25] = param_2
		[26] = showMenu
		[27] = MenuScroll
		[28] = font_2
		[29] = paintRow
		[30] = pickRank
		[31] = pickStage
		[32] = TweenService
		[33] = enterTable
		[34] = startForging
		[35] = Action_2
		[36] = placeMenu
		[37] = Menu_2
		[38] = frame_2
		[39] = frame_3
		[40] = text_3
		[41] = label
		[42] = state_table
		[43] = InputMode
		[44] = padArgs
	--]]
	amount_8 = amount_8 + 1
	local amount_10 = amount_8
	WeaponSkins = WeaponsUsing_3
	local value_37 = tonumber(WeaponsUsing_3.Rank) or 0
	local value_38 = tonumber(WeaponsUsing_3.Using) or value_37
	local v_80 = tonumber(WeaponsUsing_3.Level) or 1
	local flag_82 = value_37 + 1
	local Weapons_2 = WeaponsUsing_3.Weapons
	local WeaponsState

	if type(Weapons_2) == "table" then
		WeaponsState = WeaponsUsing_3.Weapons
	else
		WeaponsState = nil
	end

	if text_4 == "Katana" then
		local flag_83 = text_4 ~= "Katana"
		local value_39 = not flag_83 and 0 or WeaponsState[text_4]
		local WeaponsUsingData = WeaponsUsing_3.WeaponsUsing
		local flag_85

		if flag_83 and type(WeaponsUsingData) == "table" then
			local flag_84 = WeaponsUsingData[text_4]

			if type(flag_84) == "number" then
				flag_85 = WeaponsUsingData[text_4]
			else
				flag_85 = value_39
			end
		else
			flag_85 = value_39
		end

		local flag_86 = not flag_83 and 0 or Weapons.maxStage(text_4)
		local flag_87 = value_39 + 1
		local collectionData = {}

		if flag_83 then
			local function stageWords(param_42: number) --[[ Line: 1947 ]]
				--[[
				Upvalues:
					[1] = Weapons
					[2] = text_4
					[3] = t
				--]]
				local Name_6 = Weapons.step(text_4, param_42)
				return t("STAGE {stage}   {name}", {
					["BasePart"] = nil,
					["IsA"] = nil,
					["stage"] = param_42,
					["name"] = not Name_6 and "" or Name_6.Name
				})
			end

			if flag_87 <= flag_86 then
				local flag_88, v_81 = Weapons.blockedBy(text_4, flag_87, value_37, v_80)
				local state_table_15 = {
					["BasePart"] = nil,
					["isGamepad"] = nil,
					["isTouch"] = nil,
					["byInput"] = nil,
					["Rank"] = flag_87
				}
				local Name_7 = Weapons.step(text_4, flag_87)
				state_table_15.Words = t("STAGE {stage}   {name}", {
					["y"] = nil,
					["token"] = nil,
					["stage"] = flag_87,
					["name"] = not Name_7 and "" or Name_7.Name
				})
				local v_82

				if flag_88 == "Rank" then
					v_82 = Language.spaced(t("RANK {rank}"), {
						[""] = nil,
						["rank"] = v_81
					})
				elseif flag_88 == "Level" then
					v_82 = Language.spaced(t("LV {level}"), {
						["showKeys"] = nil,
						["level"] = v_81
					})
				else
					v_82 = Language.spaced(t("NEW"))
				end

				state_table_15.Tag = v_82
				state_table_15.Dim = flag_88 ~= nil
				table.insert(collectionData, state_table_15)
			end

			for index_27 = value_39, 0, -1 do
				local state_table_16 = {
					["BasePart"] = nil,
					["isGamepad"] = nil,
					["isTouch"] = nil,
					["byInput"] = false,
					["Rank"] = index_27
				}
				local Name_8 = Weapons.step(text_4, index_27)
				state_table_16.Words = t("STAGE {stage}   {name}", {
					["y"] = nil,
					["token"] = nil,
					["stage"] = index_27,
					["name"] = not Name_8 and "" or Name_8.Name
				})
				local v_83

				if index_27 == flag_85 then
					v_83 = Language.spaced(t("IN USE"))
				else
					v_83 = nil
				end

				state_table_16.Tag = v_83
				table.insert(collectionData, state_table_16)
			end
		else
			if flag_82 <= Forging.MaxRank then
				local flag_89 = Forging.levelFor(flag_82) <= v_80
				local state_table_17 = {
					["BasePart"] = nil,
					["isGamepad"] = nil,
					["isTouch"] = nil,
					["byInput"] = nil,
					["Rank"] = flag_82,
					["Words"] = t("RANK {rank}   {name}", {
						[""] = nil,
						["token"] = nil,
						["rank"] = flag_82,
						["name"] = string.upper(Forging.reward(flag_82).Name)
					})
				}
				local v_84

				if flag_89 then
					v_84 = Language.spaced(t("NEW"))
				else
					v_84 = Language.spaced(t("LV {level}"), {
						["showKeys"] = nil,
						["level"] = Forging.levelFor(flag_82)
					})
				end

				state_table_17.Tag = v_84
				state_table_17.Dim = not flag_89
				table.insert(collectionData, state_table_17)
			end

			for index_28 = value_37, 0, -1 do
				local state_table_18 = {
					["BasePart"] = nil,
					["isGamepad"] = nil,
					["isTouch"] = nil,
					["byInput"] = false,
					["Rank"] = index_28,
					["Words"] = t("RANK {rank}   {name}", {
						[""] = nil,
						["token"] = nil,
						["rank"] = index_28,
						["name"] = string.upper(Forging.reward(index_28).Name)
					})
				}
				local v_85

				if index_28 == value_38 then
					v_85 = Language.spaced(t("IN USE"))
				else
					v_85 = nil
				end

				state_table_18.Tag = v_85
				table.insert(collectionData, state_table_18)
			end
		end

		local entry_18 = {}

		for index_29, collection_10 in collectionData do
			entry_18[index_29] = not collection_10.Tag and 0 or textWidth(collection_10.Tag, font_3, 12)
		end

		local amount_11 = 200
		local collection_11 = {}

		for index_30, entry_19 in { mark("BEGIN FORGING"), mark("SWAP"), mark("IN USE") } do
			table.insert(collection_11, Language.spaced(t(entry_19)))
		end

		for index_31 in WeaponsState or {} do
			for index_32 = 1, Weapons.maxStage(index_31) do
				local Ryo = Weapons.step(index_31, index_32)

				if not (Ryo and Ryo.Ryo) then
					continue
				end

				local v_86 = t("RESTORE {price}")
				local state_table_19 = {
					["Frame"] = nil,
					["price"] = Economy.format(Ryo.Ryo)
				}
				table.insert(collection_11, Language.spaced(v_86, state_table_19))
			end
		end

		for index_33, collection_12 in collection_11 do
			local v_87 = textWidth(collection_12, font_3, 15) + 44
			amount_11 = math.max(amount_11, v_87)
		end

		local collection_13 = {}

		if WeaponsState then
			local state_table_20 = {
				["BackgroundTransparency"] = "Katana",
				["isGamepad"] = nil,
				["LayoutOrder"] = 0,
				["Words"] = Language.spaced(t("KATANA"))
			}
			table.insert(collection_13, state_table_20)

			for index_34, Weapon in DrawStyles.STYLES do
				if not Weapon.Weapon or WeaponsState[Weapon.Weapon] == nil then
					continue
				end

				for index_35, collection_14 in collection_13 do
					if collection_14.Key ~= Weapon.Weapon then
						continue
					end

					local flag_90 = true
					break
				end

				if not false then
					local state_table_21 = {
						["BackgroundTransparency"] = nil,
						["isGamepad"] = nil,
						["LayoutOrder"] = 0,
						["Key"] = Weapon.Weapon,
						["Words"] = Language.spaced(t(Weapon.Name))
					}
					table.insert(collection_13, state_table_21)
				end
			end

			for index_36, collection_15 in collection_13 do
				collection_15.Width = textWidth(collection_15.Words, font_3, 15)
			end
		end

		local value_40 = #collection_13 <= 0 and 0 or textWidth(Language.spaced(t("FORGE")), font, 30)
		local value_41 = Language.spaced(t("LEAVE"))
		local v_88 = textWidth(value_41, font_3, 15) + 44

		if amount_10 == amount_8 and text == "Menu" then
			for index_37, entry_20 in flag_12:GetChildren() do
				if not entry_20:IsA("GuiObject") then
					continue
				end

				entry_20:Destroy()
			end

			table.clear(collection)
			table.clear(entryState)
			Language.bind(capturedVar_u_4, "")

			if nil ~= "" then
				v_u_6 = ""
				Language.bind(capturedVar_u_5, "", nil)
			end

			local amount_12 = 0

			local function nextOrder() --[[ Line: 2057 ]]
				--[[
				Upvalues:
					[1] = amount_12
				--]]
				amount_12 = amount_12 + 1
				return amount_12
			end

			local v_89 = Instance.new("TextLabel")
			v_89.Name = "Title"
			v_89.BackgroundTransparency = 1
			v_89.Size = UDim2.new(1, 0, 0, 48)
			v_89.FontFace = font
			v_89.TextSize = 30
			v_89.TextColor3 = color_2
			v_89.TextStrokeColor3 = color
			v_89.TextStrokeTransparency = 0.55
			v_89.TextXAlignment = Enum.TextXAlignment.Left
			v_89.TextYAlignment = Enum.TextYAlignment.Top
			v_89.Text = Language.spaced(t("FORGE"))
			amount_12 = amount_12 + 1
			v_89.LayoutOrder = amount_12
			v_89.Parent = flag_12

			if #collection_13 > 0 then
				local value_42 = value_40 + 22

				for index_38, collection_16 in collection_13 do
					value_42 = value_42 + (collection_16.Width + 22)
				end

				if value_42 > 380 then
					v_89 = Instance.new("Frame")
					v_89.Name = "Tabs"
					v_89.BackgroundTransparency = 1
					v_89.Size = UDim2.new(1, 0, 0, 34)
					amount_12 = amount_12 + 1
					v_89.LayoutOrder = amount_12
					v_89.Parent = flag_12
				end
			end

			local amount_13 = 0

			for index_39 = #collection_13, 1, -1 do
				local Width = collection_13[index_39]
				local flag_91 = Width.Key == text_4
				local button = Instance.new("TextButton")
				button.Name = "Tab" .. Width.Key
				button.AutoButtonColor = false
				button.BackgroundTransparency = 1
				button.AnchorPoint = Vector2.new(1, 0)
				button.Position = UDim2.new(1, -amount_13, 0, 4)
				button.Size = UDim2.fromOffset(Width.Width + 2, 26)
				button.FontFace = font_3
				button.TextSize = 15
				local color_9

				if flag_91 then
					color_9 = color_2
				else
					color_9 = capturedVar_u_1
				end

				button.TextColor3 = color_9
				button.TextStrokeColor3 = color
				button.TextStrokeTransparency = 0.55
				button.Text = Width.Words
				button:SetAttribute("Quiet", flag_91 and true or nil)

				if flag_91 then
					local Shown = Instance.new("Frame")
					Shown.Name = "Shown"
					Shown.BorderSizePixel = 0
					Shown.BackgroundColor3 = color_4
					Shown.AnchorPoint = Vector2.new(0, 1)
					Shown.Position = UDim2.fromScale(0, 1)
					Shown.Size = UDim2.new(1, 0, 0, 2)
					Shown.Parent = button
				end

				local function open() --[[ Line: 2124 ]]
					--[[
					Upvalues:
						[1] = text_4
						[2] = Width
						[3] = text
						[4] = WeaponSkins
						[5] = param_2
						[6] = showMenu
					--]]
					if text_4 ~= Width.Key and (text == "Menu" and WeaponSkins) then
						local Key = Width.Key
						param_2 = nil
						showMenu(WeaponSkins)
					end
				end

				button.Activated:Connect(function() --[[ Line: 2131 ]]
					--[[
					Upvalues:
						[1] = MenuScroll
						[2] = text_4
						[3] = Width
						[4] = text
						[5] = WeaponSkins
						[6] = param_2
						[7] = showMenu
					--]]
					if not MenuScroll.dragged() and (text_4 ~= Width.Key and (text == "Menu" and WeaponSkins)) then
						local Key_2 = Width.Key
						param_2 = nil
						showMenu(WeaponSkins)
					end
				end)
				entryState[button.Name] = open
				button.Parent = v_89
				amount_13 = amount_13 + (Width.Width + 22)
			end

			if flag_83 and flag_86 < flag_87 or not flag_83 and Forging.MaxRank < flag_82 then
				local label_4 = Instance.new("TextLabel")
				label_4.BackgroundTransparency = 1
				label_4.Size = UDim2.new(1, 0, 0, 28)
				label_4.FontFace = font
				label_4.TextSize = 16
				label_4.TextColor3 = capturedVar_u_1
				label_4.TextStrokeColor3 = color
				label_4.TextStrokeTransparency = 0.55
				label_4.TextXAlignment = Enum.TextXAlignment.Left
				local v_90

				if flag_83 then
					v_90 = t("Fully restored")
				else
					v_90 = t("Every rank is forged")
				end

				label_4.Text = v_90
				amount_12 = amount_12 + 1
				label_4.LayoutOrder = amount_12
				label_4.Parent = flag_12
			end

			for index_40, collection_17 in collectionData do
				local button_2 = Instance.new("TextButton")
				button_2.Name = (flag_83 and "Stage" or "Rank") .. collection_17.Rank
				button_2.AutoButtonColor = false
				button_2.Text = ""
				button_2.BackgroundColor3 = color_2
				button_2.BackgroundTransparency = 1
				button_2.BorderSizePixel = 0
				button_2.Size = UDim2.new(1, 0, 0, 36)
				amount_12 = amount_12 + 1
				button_2.LayoutOrder = amount_12
				local Words = Instance.new("TextLabel")
				Words.Name = "Words"
				Words.BackgroundTransparency = 1
				Words.AnchorPoint = Vector2.new(0, 0.5)
				Words.Position = UDim2.new(0, 12, 0.5, 0)
				Words.Size = UDim2.new(1, -(24 + (not collection_17.Tag and 0 or entry_18[index_40] + 12)), 0, 40)
				Words.FontFace = font_2
				Words.TextScaled = true
				Words.TextColor3 = color_2
				Words.TextTransparency = collection_17.Dim and 0.4 or 0
				Words.TextStrokeColor3 = color
				Words.TextStrokeTransparency = 0.55
				Words.TextXAlignment = Enum.TextXAlignment.Left
				Words.Text = collection_17.Words
				local UITextSizeConstraint = Instance.new("UITextSizeConstraint")
				UITextSizeConstraint.MaxTextSize = 20
				UITextSizeConstraint.Parent = Words
				Words.Parent = button_2

				if collection_17.Tag then
					local Tag = Instance.new("TextLabel")
					Tag.Name = "Tag"
					Tag.BackgroundTransparency = 1
					Tag.AnchorPoint = Vector2.new(1, 0.5)
					Tag.Position = UDim2.new(1, -12, 0.5, 0)
					Tag.Size = UDim2.fromOffset(entry_18[index_40] + 2, 20)
					Tag.FontFace = font_3
					Tag.TextSize = 12
					Tag.TextColor3 = color_2
					Tag.TextTransparency = 0.3
					Tag.TextXAlignment = Enum.TextXAlignment.Right
					Tag.Text = collection_17.Tag
					Tag.Parent = button_2
				end

				button_2:GetPropertyChangedSignal("GuiState"):Connect(function() --[[ Line: 2201 ]]
					--[[
					Upvalues:
						[1] = paintRow
						[2] = button_2
						[3] = v_57
					--]]
					paintRow(button_2, v_57)
				end)
				button_2.Activated:Connect(function() --[[ Line: 2204 ]]
					--[[
					Upvalues:
						[1] = MenuScroll
						[2] = v_57
						[3] = text_4
						[4] = pickRank
						[5] = pickStage
					--]]
					if not MenuScroll.dragged() then
						if text_4 == "Katana" then
							pickRank(v_62)
							return
						end

						pickStage(v_57)
					end
				end)
				collection[v_57] = button_2

				entryState[button_2.Name] = function() --[[ Line: 2210 ]]
					--[[
					Upvalues:
						[1] = v_57
						[2] = text_4
						[3] = pickRank
						[4] = pickStage
					--]]
					local v_91 = v_57

					if text_4 == "Katana" then
						pickRank(v_91)
					else
						pickStage(v_91)
					end
				end

				button_2.Parent = flag_12
			end

			local LeaveRow = Instance.new("Frame")
			LeaveRow.Name = "LeaveRow"
			LeaveRow.BackgroundTransparency = 1
			LeaveRow.Size = UDim2.new(1, 0, 0, 52)
			amount_12 = amount_12 + 1
			LeaveRow.LayoutOrder = amount_12
			local Leave = Instance.new("TextButton")
			Leave.Name = "Leave"
			Leave.AutoButtonColor = false
			Leave.AnchorPoint = Vector2.new(0, 1)
			Leave.Position = UDim2.fromScale(0, 1)
			Leave.Size = UDim2.fromOffset(v_88, 34)
			Leave.BackgroundColor3 = color_2
			Leave.BackgroundTransparency = 1
			Leave.BorderSizePixel = 0
			Leave.FontFace = font_3
			Leave.TextSize = 15
			Leave.TextColor3 = color_2
			Leave.Text = value_41
			local uiStyle_2 = Instance.new("UIStroke")
			uiStyle_2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			uiStyle_2.Color = color_2
			uiStyle_2.Transparency = 0.3
			uiStyle_2.Thickness = 1
			uiStyle_2.Parent = Leave
			Leave:GetPropertyChangedSignal("GuiState"):Connect(function() --[[ Line: 2241 ]]
				--[[
				Upvalues:
					[1] = Leave
					[2] = TweenService
					[3] = uiStyle_2
				--]]
				local GuiState_4 = Leave.GuiState
				local v_92 = GuiState_4 == Enum.GuiState.Press
				local v_93 = v_92 or GuiState_4 == Enum.GuiState.Hover
				TweenService:Create(Leave, TweenInfo.new(0.1), {
					["Decal"] = nil,
					["BackgroundTransparency"] = v_92 and 0.65 or (v_93 and 0.82 or 1)
				}):Play()
				TweenService:Create(uiStyle_2, TweenInfo.new(0.1), {
					["isGamepad"] = nil,
					["Transparency"] = v_93 and 0 or 0.3
				}):Play()
			end)
			Leave.Activated:Connect(function() --[[ Line: 2248 ]]
				--[[
				Upvalues:
					[1] = MenuScroll
					[2] = enterTable
				--]]
				if not MenuScroll.dragged() then
					enterTable.leave()
				end
			end)
			Leave.Parent = LeaveRow
			LeaveRow.Parent = flag_12
			entryState.Leave = enterTable.leave

			local function Action() --[[ Line: 2256 ]]
				--[[
				Upvalues:
					[1] = startForging
				--]]
				if startForging then
					v_63()
				end
			end
			entryState.Action = Action

			Action_2.Size = UDim2.fromOffset(amount_11, 40)

			if flag_83 then
				if flag_87 <= flag_86 then
					flag_85 = flag_87
				end
			elseif flag_82 <= Forging.MaxRank then
				flag_85 = flag_82
			else
				flag_85 = value_38
			end

			if param_2 then
				if not collection[flag_92] then
					local flag_92 = flag_85
				end
			else
				local flag_92 = flag_85
			end

			if text_4 == "Katana" then
				pickRank(flag_92)
			else
				pickStage(flag_92)
			end

			MenuScroll.top(flag_12)
			placeMenu()
			Menu_2.Visible = true
			frame_2.Visible = false
			frame_3.Visible = false
			text_3 = mark("Q   leave")
			local label_5 = label
			local flag_93 = state_table[text_3]
			local v_94

			if flag_93 and InputMode.isGamepad() then
				v_94 = t(flag_93, (padArgs()))
			else
				local v_95 = t(text_3)
				v_94 = InputMode.isTouch() and "" or v_95
			end

			label_5.Text = v_94
		end
	else
		if WeaponsState ~= nil then
			local flag_94 = WeaponsState[text_4]

			if type(flag_94) == "number" then
				return
			end
		end

		text_4 = "Katana"
		return
	end
end

capturedVar_u_75 = function(flag_95: string, flag_96: number) --[[ Line: 2286 ]]
	--[[
	Upvalues:
		[1] = text
		[2] = Forge
		[3] = flag_13
		[4] = Weapons
		[5] = text_4
		[6] = param_2
		[7] = UpgradeTable
		[8] = localPlayer
		[9] = t
		[10] = Economy
		[11] = ConfirmBox
		[12] = startForging_2
	--]]
	if text == "Menu" and (Forge ~= nil and not flag_13) then
		local Line = Weapons.step(flag_95, flag_96)

		if Line == nil then
			return
		else
			local function warnLine(text_5: string) --[[ Line: 2294 ]]
				--[[
				Upvalues:
					[1] = text
					[2] = text_4
					[3] = flag_95
					[4] = param_2
					[5] = flag_96
					[6] = UpgradeTable
				--]]
				if text == "Menu" and (text_4 == flag_95 and param_2 == flag_96) then
					UpgradeTable.Note.Text = text_5
					UpgradeTable.Note.Visible = true
				end
			end

			local Ryo_2 = Line.Ryo or 0
			local Ryo_3 = localPlayer:GetAttribute("Ryo")
			local Ryo_4 = type(Ryo_3) ~= "number" and 0 or Ryo_3

			if Ryo_4 < Ryo_2 then
				local v_96 = t("Not enough ryō: {amount} more to go.", {
					["GetDescendants"] = nil,
					["amount"] = Economy.format(Ryo_2 - Ryo_4)
				})

				if text == "Menu" and (text_4 == flag_95 and param_2 == flag_96) then
					UpgradeTable.Note.Text = v_96
					UpgradeTable.Note.Visible = true
				end

				return
			else
				flag_13 = true
				local flag_97 = ConfirmBox.ask(t("Restore TACHI to stage {stage}?", {
					["isTouch"] = nil,
					["stage"] = flag_96
				}), t("{name}. {line}. Price: {price}. Balance: {have}.", {
					["rt"] = nil,
					["b"] = nil,
					["y"] = nil,
					["token"] = nil,
					["name"] = Line.Name,
					["line"] = t(Line.Line),
					["price"] = Economy.format(Ryo_2),
					["have"] = Economy.format(Ryo_4)
				}))
				flag_13 = false

				if flag_97 and text == "Menu" then
					startForging_2(flag_95, flag_96, warnLine)
				end
			end
		end
	else
		return
	end
end

local function enter() --[[ Line: 2319 ]]
	--[[
	Upvalues:
		[1] = text
		[2] = Forge
		[3] = flag
		[4] = localPlayer
		[5] = Intro
		[6] = UIState
		[7] = Menu
		[8] = BladeBlood
		[9] = TouchControlsEnabled
		[10] = GuiService
		[11] = KatanaForge
		[12] = holdStill
		[13] = flag_15
		[14] = anvilGrip
		[15] = benchTop
		[16] = param_2
		[17] = DrawStyles
		[18] = text_4
		[19] = showMenu
	--]]
	if text == "Off" and (Forge ~= nil and flag ~= nil) then
		local v_97 = localPlayer.Character
		local v_98

		if v_97 then
			v_98 = v_97:FindFirstChild("Katana")
		else
			v_98 = v_97
		end

		if v_98 == nil then
			return
		elseif Intro.ownsCamera() then
			return
		else
			if UIState.MenuOpen then
				Menu.setOpen(false)
			end

			v_98 = Forge:InvokeServer("Info")

			if type(v_98) == "table" and (text == "Off" and not (UIState.MenuOpen or Intro.ownsCamera())) then
				text = "Menu"
				BladeBlood.clear(v_97)
				UIState.Forging = true

				if TouchControlsEnabled == nil then
					TouchControlsEnabled = GuiService.TouchControlsEnabled
					GuiService.TouchControlsEnabled = false
				end

				KatanaForge.Enabled = true
				holdStill(true)
				v_97 = flag

				if v_97 then
					v_97 = flag:FindFirstChild("Anvil")
				end

				if not (v_97 and v_97:IsA("BasePart")) then
					v_97 = nil
				end

				local ForgePrompt = v_97:FindFirstChild("ForgePrompt")

				if ForgePrompt and ForgePrompt:IsA("ProximityPrompt") then
					ForgePrompt.Enabled = false
				end

				ForgePrompt = anvilGrip().Position:Lerp(benchTop().Position, 0.5)
				flag_15 = CFrame.lookAt(ForgePrompt + Vector3.new(0.5, 2.6, -3.8), ForgePrompt)
				param_2 = nil
				ForgePrompt = DrawStyles.get(localPlayer:GetAttribute("DrawStyle"))
				local WeaponsData = v_98.Weapons
				local Weapon_2 = (not ForgePrompt or (not ForgePrompt.Weapon or (type(WeaponsData) ~= "table" or WeaponsData[ForgePrompt.Weapon] == nil))) and "Katana" or ForgePrompt.Weapon
				showMenu(v_98)
			end
		end
	else
		return
	end
end
enterTable.enter = enter

local value_43 = (-1 / 0)

local function strike(value_44: number) --[[ Line: 2367 ]]
	--[[
	Upvalues:
		[1] = value_43
		[2] = Strike
		[3] = anvilGrip
		[4] = SwordConfig
		[5] = value
		[6] = Body
		[7] = localPlayer
		[8] = amount_5
		[9] = sparks
		[10] = CameraLock
		[11] = param
		[12] = Heat
		[13] = amount_4
		[14] = amount_3
		[15] = amount
		[16] = flag_5
		[17] = drawDots
		[18] = flag_4
		[19] = mark
		[20] = v_u_6
		[21] = Language
		[22] = capturedVar_u_5
		[23] = InputMode
		[24] = padArgs
		[25] = Forge
		[26] = text
		[27] = Hud
		[28] = t
		[29] = enterTable
		[30] = amount_2
		[31] = toQuench
	--]]
	local value_45 = os.clock()

	if value_45 - value_43 >= Strike.MinGap then
		value_43 = value_45
		sparks((anvilGrip() * CFrame.new(0, SwordConfig.Blade.GuardOffset + (value or Body.bladeLength(localPlayer.Character)) / 2 + amount_5, 0)).Position, value_44)
		CameraLock.shake(value_44 * 0.08 + 0.05)
		local flag_98 = param >= Heat.Cold
		local v_99 = amount_5 - amount_4
		local flag_99 = math.abs(v_99) <= Strike.MarkWidth
		local flag_100 = Strike.GoodSpeed / Strike.GreatSpeed <= value_44

		if flag_98 then
			if not flag_99 then
				flag_100 = flag_99
			end
		else
			flag_100 = flag_98
		end

		if not flag_99 then
			local v_100 = param - Heat.PerMiss
			param = math.max(0, v_100)
		end

		if flag_100 then
			amount_3 = amount_3 + 1
			amount = amount_3 - flag_5
			drawDots()
			amount_4 = Random.new():NextNumber(-1.2, 1.2)

			if flag_4 ~= nil then
				local position_5 = anvilGrip()
				local value_46 = SwordConfig.Blade.GuardOffset + (value or Body.bladeLength(localPlayer.Character)) / 2
				flag_4.CFrame = CFrame.new(position_5.Position + Vector3.new(1, 0, 0) * (value_46 + amount_4) + Vector3.new(0, 0.04, 0))
			end

			local flag_101

			if value_44 >= 1 then
				flag_101 = mark("A great strike")
			else
				flag_101 = mark("A good strike")
			end

			if flag_101 ~= v_u_6 then
				v_u_6 = flag_101
				Language.bind(capturedVar_u_5, flag_101, nil)
			end
		elseif flag_98 then
			if flag_99 then
				local flag_102, v_101 = mark("Harder: bring it down faster")

				if flag_102 ~= v_u_6 or v_101 ~= nil then
					v_u_6 = flag_102
					Language.bind(capturedVar_u_5, flag_102, v_101)
				end
			else
				local flag_103, v_102 = mark("Hit the shining stars")

				if flag_103 ~= v_u_6 or v_102 ~= nil then
					v_u_6 = flag_103
					Language.bind(capturedVar_u_5, flag_103, v_102)
				end
			end
		else
			local flag_104 = mark("Too cold to work. Press R to put it back in the fire")
			local v_103 = mark("Too cold to work. Tap BACK TO THE FIRE")
			local flag_105 = mark("Too cold to work. Press {y} to put it back in the fire")

			if flag_105 and InputMode.isGamepad() then
				flag_104 = flag_105
			elseif InputMode.isTouch() then
				flag_104 = v_103
			end

			local flag_106 = padArgs()

			if flag_104 ~= v_u_6 or flag_106 ~= nil then
				v_u_6 = flag_104
				Language.bind(capturedVar_u_5, flag_104, flag_106)
			end
		end

		if Forge then
			local amount_14 = amount_3
			task.spawn(function() --[[ Line: 2408 ]]
				--[[
				Upvalues:
					[1] = Forge
					[2] = flag_100
					[3] = value_44
					[4] = text
					[5] = Hud
					[6] = t
					[7] = enterTable
					[8] = amount_14
					[9] = flag_5
					[10] = amount
					[11] = amount_3
					[12] = drawDots
					[13] = amount_2
					[14] = toQuench
				--]]
				local value_47 = Forge:InvokeServer("Strike", {
					["FindFirstChild"] = nil,
					["BasePart"] = nil,
					["Good"] = flag_100,
					["Power"] = value_44
				})

				if text == "Strike" or text == "Heat" then
					if value_47 == nil then
						Hud.notice(t("The forge couldn\'t do that just now"), 3)
						enterTable.leave()
						return
					elseif type(value_47) == "number" then
						local flag_107 = amount_14 - value_47

						if flag_5 < flag_107 then
							flag_5 = flag_107
							flag_107 = amount_3 - flag_5
							amount = math.max(0, flag_107)
							drawDots()
						end

						if amount_2 <= value_47 and text == "Strike" then
							task.delay(0.5, toQuench)
						end
					end
				else
					return
				end
			end)
		end
	end
end

local function update(self: number) --[[ Line: 2437 ]]
	--[[
	Upvalues:
		[1] = text
		[2] = flag_15
		[3] = UIState
		[4] = UserInputService
		[5] = UserInputType
		[6] = flag_9
		[7] = touchButtons
		[8] = GuiService
		[9] = InputMode
		[10] = flag
		[11] = flag_10
		[12] = color_6
		[13] = amount_7
		[14] = Gamepad
		[15] = Y
		[16] = ScreenScale
		[17] = flag_8
		[18] = param
		[19] = Heat
		[20] = Sounds
		[21] = Sounds_2
		[22] = furnaceFire
		[23] = flag_11
		[24] = mark
		[25] = v_u_6
		[26] = Language
		[27] = capturedVar_u_5
		[28] = padArgs
		[29] = flag_7
		[30] = amount_5
		[31] = amount_6
		[32] = X
		[33] = flag_6
		[34] = strike
		[35] = Strike
		[36] = placeHammer
		[37] = paintSteel
		[38] = KatanaLooks
		[39] = frame
		[40] = glowColor
	--]]
	if text ~= "Off" then
		v_75.CameraType = Enum.CameraType.Scriptable
		local X_3

		if flag_15 then
			local UserInputState = -self * 6
			v_75.CFrame = v_75.CFrame:Lerp(flag_15, 1 - math.exp(UserInputState))
		end

		if not UIState.MenuOpen then
			UserInputService.MouseBehavior = Enum.MouseBehavior.Default
			UIState.ShowCursor = text ~= "Strike"
		end

		local UserInputState = UserInputType

		if UserInputState and (UserInputState.UserInputState == Enum.UserInputState.End or UserInputState.UserInputState == Enum.UserInputState.Cancel) then
			UserInputType = nil
			flag_9 = false
		end

		touchButtons()
		UserInputState = UserInputType

		if UserInputState then
			X_3 = Vector2.new(UserInputState.Position.X, UserInputState.Position.Y) + GuiService:GetGuiInset()
		else
			X_3 = InputMode.pointer()
		end

		local v_104 = X_3.Y / math.max(workspace.CurrentCamera.ViewportSize.Y, 1)
		local amount_15 = math.clamp(v_104, 0, 1)
		local Y_3

		if text == "Heat" then
			v_104 = flag

			if v_104 then
				v_104 = flag:FindFirstChild("BellowsHandle")
			end

			if not (v_104 and v_104:IsA("BasePart")) then
				v_104 = nil
			end

			if v_104 then
				flag_10 = flag_10 or v_104.CFrame
				color_6 = color_6 or v_104.Color

				if InputMode.isGamepad() then
					amount_7 = Gamepad.trigger("ButtonL2")
				elseif flag_9 and InputMode.isTouch() then
					if Y then
						Y_3 = amount_7 + (X_3.Y - Y) / (60 * ScreenScale.get())
						amount_7 = math.clamp(Y_3, 0, 1)
					end

					Y = X_3.Y
				elseif flag_9 then
					Y_3 = v_75:WorldToViewportPoint(position_6.Position)
					local v_109 = (X_3.Y - Y_3.Y) / (140 * ScreenScale.get()) + 0.5
					amount_7 = math.clamp(v_109, 0, 1)
				end

				local v_109 = 0.6 - amount_7 * 1.2
				v_104.CFrame = flag_10 + Vector3.new(0, v_109, 0)
				v_109 = v_75:WorldToViewportPoint(v_104.Position)
				local flag_108 = (Vector2.new(v_109.X, v_109.Y) - X_3).Magnitude < (InputMode.isTouch() and 90 or 60) * ScreenScale.get()
				local color_10 = color_6 or v_104.Color

				if flag_9 or flag_108 then
					color_10 = color_10:Lerp(Color3.new(1, 0.9, 0.7), 0.45)
				end

				v_104.Color = color_10
			end

			if amount_7 < 0.25 then
				flag_8 = true
			elseif amount_7 > 0.75 and flag_8 then
				flag_8 = false
				local v_109 = param + Heat.PerPump
				param = math.min(v_109, 1.05)
				v_109 = flag

				if v_109 then
					v_109 = flag:FindFirstChild("BellowsHandle")
				end

				if not (v_109 and v_109:IsA("BasePart")) then
					v_109 = nil
				end

				if v_109 then
					Sounds.play(Sounds_2.Bellows, v_109.Position, 0.6, 0.06)
				end

				if furnaceFire then
					furnaceFire:puff(1)
				end
			end

			local v_109 = param - Heat.Decay * 0.35 * self
			param = math.max(0, v_109)

			if param > Heat.Burning then
				local Working = Heat.Working
				flag_11 = true
				v_104, v_109 = mark("Too hot! The steel was wasted back to orange. Ease off")

				if v_104 ~= v_u_6 or v_109 ~= nil then
					v_u_6 = v_104
					Language.bind(capturedVar_u_5, v_104, v_109)
				end
			elseif param >= Heat.Working and not flag_11 then
				v_109 = mark("Hot enough. Click off the handle (or press Space) to take it to the anvil")
				v_104 = mark("Hot enough. Tap DONE to take it to the anvil")
				local position_6 = mark("Hot enough. Press {rt} to take it to the anvil")

				if position_6 and InputMode.isGamepad() then
					v_109 = position_6
				elseif InputMode.isTouch() then
					v_109 = v_104
				end

				if v_109 ~= v_u_6 then
					v_104 = padArgs()

					if v_109 ~= v_u_6 or v_104 ~= nil then
						v_u_6 = v_109
						Language.bind(capturedVar_u_5, v_109, v_104)
					end
				end
			end
		elseif text == "Strike" then
			local v_109 = param - Heat.Decay * self
			param = math.max(0, v_109)

			if InputMode.isTouch() and UserInputType == nil then
				flag_7 = true
			else
				local v_110 = X_3.X / math.max(UserInputState.X, 1)
				local amount_16 = math.clamp(v_110, 0, 1)
				local value_48 = v_75.CFrame.RightVector:Dot(Vector3.new(1, 0, 0)) >= 0 and 1 or -1
				local value_49 = (0.82 - amount_15) / 0.55
				amount_15 = math.clamp(value_49, 0, 1) * 3

				if InputMode.isGamepad() then
					amount_15 = (1 - Gamepad.trigger("ButtonR2")) * 3
					value_49 = amount_5 + Gamepad.push().X * 2.2 * self * value_48
					amount_5 = math.clamp(value_49, -1.55, 1.55)
				elseif InputMode.isTouch() then
					amount_15 = amount_6

					if Y and (X and not flag_7) then
						local value_50 = Y - X_3.Y
						local value_51 = amount_6 + value_50 / (math.max(UserInputState.Y, 1) * 0.2) * 3
						amount_15 = math.clamp(value_51, 0, 3)
						value_51 = X_3.X - X
						local v_111 = amount_5 + value_51 / (math.max(UserInputState.X, 1) * 0.25) * 2 * 1.55 * value_48
						amount_5 = math.clamp(v_111, -1.55, 1.55)
					end

					Y = X_3.Y
					X = X_3.X
				else
					amount_5 = (amount_16 - 0.5) * 2 * 1.55 * value_48
				end

				if flag_7 then
					amount_16 = amount_15
				else
					amount_16 = amount_6
				end

				flag_7 = false
				amount_6 = amount_15
				amount_15 = (amount_16 - amount_6) / math.max(self, 0.001)

				if amount_6 > 0.8 then
					flag_6 = true
				end

				if flag_6 and (amount_6 <= 0 and amount_16 > 0) then
					flag_6 = false
					local v_112 = amount_15 / Strike.GreatSpeed
					strike((math.clamp(v_112, 0, 1)))
				end
			end

			placeHammer()
		end

		paintSteel(KatanaLooks, param)
		frame.Size = UDim2.fromScale(1, (math.clamp(param, 0, 1)))
		frame.BackgroundColor3 = glowColor(Color3.fromRGB(150, 150, 156), param)
	end
end
enterTable.update = update

local function buildGui() --[[ Line: 2556 ]]
	--[[
	Upvalues:
		[1] = KatanaForge
		[2] = ScreenScale
		[3] = Work
		[4] = color_2
		[5] = color
		[6] = capturedVar_u_4
		[7] = font
		[8] = capturedVar_u_5
		[9] = font_2
		[10] = frame_2
		[11] = frame
		[12] = Heat
		[13] = Language
		[14] = frame_3
		[15] = Menu_2
		[16] = flag_12
		[17] = MenuScroll
		[18] = capturedVar_u_1
		[19] = placeMenu
		[20] = uiStyle
		[21] = UpgradeTable
		[22] = font_3
		[23] = color_5
		[24] = Action_2
		[25] = color_4
		[26] = paintAction
		[27] = startForging
		[28] = text
		[29] = label
		[30] = UIState
		[31] = entryTable
		[32] = gui
		[33] = mark
		[34] = enterTable
		[35] = capturedVar_u_2
		[36] = toHeat
		[37] = capturedVar_u_3
		[38] = color_3
		[39] = param
		[40] = toStrike
		[41] = localPlayer
	--]]
	KatanaForge = Instance.new("ScreenGui")
	KatanaForge.Name = "KatanaForge"
	KatanaForge.ResetOnSpawn = false
	KatanaForge.IgnoreGuiInset = true
	KatanaForge.DisplayOrder = 5
	KatanaForge.Enabled = false
	ScreenScale.apply(KatanaForge)
	Work = Instance.new("Frame")
	Work.Name = "Work"
	Work.BackgroundTransparency = 1
	Work.Size = UDim2.fromScale(1, 1)
	Work.Parent = KatanaForge

	local function label_7(text_6: string, value_52: number, param_43: userdata, param_44: number) --[[ Line: 2571 ]]
		--[[
		Upvalues:
			[1] = color_2
			[2] = color
			[3] = Work
		--]]
		local label_6 = Instance.new("TextLabel")
		label_6.BackgroundTransparency = 1
		label_6.AnchorPoint = Vector2.new(0.5, 0)
		label_6.Position = UDim2.new(0.5, 0, 0, param_44)
		label_6.Size = UDim2.fromOffset(900, value_52 + 8)
		label_6.FontFace = param_43
		label_6.TextSize = value_52
		label_6.TextColor3 = color_2
		label_6.TextStrokeColor3 = color
		label_6.TextStrokeTransparency = 0.55
		label_6.Text = text_6
		label_6.Parent = Work
		return label_6
	end

	capturedVar_u_4 = label_7("", 30, font, 40)
	capturedVar_u_5 = label_7("", 16, font_2, 82)
	local frame_5 = Instance.new("Frame")
	frame_2 = frame_5
	frame_5.AnchorPoint = Vector2.new(1, 0.5)
	frame_5.Position = UDim2.new(1, -48, 0.5, 0)
	frame_5.Size = UDim2.fromOffset(8, 240)
	frame_5.BackgroundColor3 = color
	frame_5.BackgroundTransparency = 0.55
	frame_5.BorderSizePixel = 0
	frame_5.Parent = Work
	frame = Instance.new("Frame")
	frame.AnchorPoint = Vector2.new(0, 1)
	frame.Position = UDim2.fromScale(0, 1)
	frame.Size = UDim2.fromScale(1, 0)
	frame.BorderSizePixel = 0
	frame.Parent = frame_5
	local frame_6 = Instance.new("Frame")
	frame_6.AnchorPoint = Vector2.new(1, 1)
	frame_6.Position = UDim2.new(0, -4, 1 - Heat.Working, 0)
	frame_6.Size = UDim2.new(0, 2, Heat.Burning - Heat.Working, 0)
	frame_6.BackgroundColor3 = color_2
	frame_6.BorderSizePixel = 0
	frame_6.Parent = frame_5
	frame_6.Position = UDim2.new(0, -4, 1 - Heat.Working, 0)
	local label_8 = Instance.new("TextLabel")
	label_8.BackgroundTransparency = 1
	label_8.AnchorPoint = Vector2.new(0.5, 0)
	label_8.Position = UDim2.new(0.5, 0, 1, 8)
	label_8.Size = UDim2.fromOffset(60, 16)
	label_8.FontFace = font_2
	label_8.TextSize = 13
	label_8.TextColor3 = color_2
	Language.bind(label_8, "HEAT")
	label_8.Parent = frame_5
	frame_3 = Instance.new("Frame")
	frame_3.BackgroundTransparency = 1
	frame_3.AnchorPoint = Vector2.new(0.5, 1)
	frame_3.Position = UDim2.new(0.5, 0, 1, -40)
	frame_3.Size = UDim2.fromOffset(400, 10)
	local uiStyle_3 = Instance.new("UIListLayout")
	uiStyle_3.FillDirection = Enum.FillDirection.Horizontal
	uiStyle_3.HorizontalAlignment = Enum.HorizontalAlignment.Center
	uiStyle_3.Padding = UDim.new(0, 6)
	uiStyle_3.Parent = frame_3
	frame_3.Parent = Work
	Menu_2 = Instance.new("Frame")
	Menu_2.Name = "Menu"
	Menu_2.BackgroundColor3 = color
	Menu_2.BackgroundTransparency = 0.35
	Menu_2.BorderSizePixel = 0
	Menu_2.AnchorPoint = Vector2.new(0, 0.5)
	Menu_2.Position = UDim2.new(0, 56, 0.5, 20)
	Menu_2.Size = UDim2.fromOffset(840, 0)
	Menu_2.AutomaticSize = Enum.AutomaticSize.Y
	Menu_2.Visible = false
	local uiStyle_4 = Instance.new("UIPadding")
	local uDim = UDim.new(0, 24)
	local uDim_2 = UDim.new(0, 24)
	uiStyle_4.PaddingLeft = uDim
	uiStyle_4.PaddingRight = uDim_2
	local uDim_3 = UDim.new(0, 18)
	local uDim_4 = UDim.new(0, 18)
	uiStyle_4.PaddingTop = uDim_3
	uiStyle_4.PaddingBottom = uDim_4
	uiStyle_4.Parent = Menu_2

	local function column(param_45: string, param_46: number, param_47: number, param_48: number, param_49: number) --[[ Line: 2653 ]]
		--[[
		Upvalues:
			[1] = Menu_2
		--]]
		local frame_7 = Instance.new("Frame")
		frame_7.Name = param_45
		frame_7.BackgroundTransparency = 1
		frame_7.Position = UDim2.fromOffset(param_46, param_47)
		frame_7.Size = UDim2.fromOffset(param_48, 0)
		frame_7.AutomaticSize = Enum.AutomaticSize.Y
		local uiStyle_5 = Instance.new("UIListLayout")
		uiStyle_5.SortOrder = Enum.SortOrder.LayoutOrder
		uiStyle_5.Padding = UDim.new(0, param_49)
		uiStyle_5.Parent = frame_7
		frame_7.Parent = Menu_2
		return frame_7
	end

	local state_table_22 = {
		["glowColor"] = 380,
		["Part"] = true,
		["Material"] = nil,
		["Neon"] = nil,
		["Colour"] = capturedVar_u_1,
		["Resized"] = function() --[[ Line: 2675 ]]
			--[[
			Upvalues:
				[1] = placeMenu
			--]]
			placeMenu()
		end
	}
	flag_12 = MenuScroll.list(Menu_2, "List", 0, 0, 2, state_table_22)
	local capturedVar_u_113 = column("Detail", 412, 50, 380, 4)
	uiStyle = capturedVar_u_113:FindFirstChildOfClass("UIListLayout")

	if uiStyle then
		uiStyle:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(placeMenu)
	end

	local function detailLine(param_50: string, value_53: number, param_51: userdata, textColor: userdata, param_52: number, flag_109: boolean) --[[ Line: 2684 ]]
		--[[
		Upvalues:
			[1] = color
			[2] = capturedVar_u_113
			[3] = UpgradeTable
		--]]
		local label_9 = Instance.new("TextLabel")
		label_9.Name = param_50
		label_9.BackgroundTransparency = 1
		label_9.Size = UDim2.new(1, 0, 0, flag_109 and 0 or value_53 + 10)
		local automaticSize

		if flag_109 then
			automaticSize = Enum.AutomaticSize.Y
		else
			automaticSize = Enum.AutomaticSize.None
		end

		label_9.AutomaticSize = automaticSize
		label_9.FontFace = param_51
		label_9.TextSize = value_53
		label_9.TextColor3 = textColor
		label_9.TextStrokeColor3 = color
		label_9.TextStrokeTransparency = 0.55
		label_9.TextXAlignment = Enum.TextXAlignment.Left
		label_9.TextYAlignment = Enum.TextYAlignment.Top
		label_9.TextWrapped = flag_109
		label_9.Text = ""
		label_9.LayoutOrder = param_52
		label_9.Parent = capturedVar_u_113
		UpgradeTable[param_50] = label_9
	end

	detailLine("Rank", 13, font_3, capturedVar_u_1, 1, false)
	detailLine("Name", 34, font, color_2, 2, false)
	detailLine("Upgrade", 18, font_2, color_2, 3, true)
	detailLine("Look", 16, font, capturedVar_u_1, 4, true)
	detailLine("Note", 15, font_2, color_5, 5, true)
	local frame_8 = Instance.new("Frame")
	frame_8.BackgroundTransparency = 1
	frame_8.Size = UDim2.fromOffset(1, 10)
	frame_8.LayoutOrder = 6
	frame_8.Parent = capturedVar_u_113
	Action_2 = Instance.new("TextButton")
	Action_2.Name = "Action"
	Action_2.AutoButtonColor = false
	Action_2.Size = UDim2.fromOffset(200, 40)
	Action_2.BackgroundColor3 = color_4
	Action_2.BorderSizePixel = 0
	Action_2.FontFace = font_3
	Action_2.TextSize = 15
	Action_2.TextColor3 = color_2
	Action_2.Text = ""
	Action_2.LayoutOrder = 7
	Action_2:GetPropertyChangedSignal("GuiState"):Connect(paintAction)
	Action_2.Activated:Connect(function() --[[ Line: 2729 ]]
		--[[
		Upvalues:
			[1] = startForging
			[2] = text
		--]]
		if startForging and text == "Menu" then
			v_105()
		end
	end)
	Action_2.Parent = capturedVar_u_113
	Menu_2.Parent = Work
	local label_10 = Instance.new("TextLabel")
	label = label_10
	label_10.BackgroundTransparency = 1
	label_10.AnchorPoint = Vector2.new(0, 1)
	label_10.Position = UDim2.new(0, 16, 1, -12)
	label_10.Size = UDim2.fromOffset(200, 18)
	label_10.FontFace = font_2
	label_10.TextSize = 13
	label_10.TextColor3 = color_2
	label_10.TextXAlignment = Enum.TextXAlignment.Left
	label_10.Text = ""
	label_10.Parent = Work

	local function touchButton(param_53: string, param_54: string, param_55: number, param_56: userdata, position_7: CFrame, textColor_2: userdata, capCallback: (...any) -> ...any) --[[ Line: 2754 ]]
		--[[
		Upvalues:
			[1] = color
			[2] = font_2
			[3] = Language
			[4] = color_2
			[5] = text
			[6] = UIState
			[7] = entryTable
			[8] = KatanaForge
		--]]
		local button_3 = Instance.new("TextButton")
		button_3.Name = param_53
		button_3.AutoButtonColor = false
		button_3.AnchorPoint = param_56
		button_3.Position = position_7
		button_3.Size = UDim2.fromOffset(param_55, 56)
		button_3.BackgroundColor3 = color
		button_3.BackgroundTransparency = 0.35
		button_3.BorderSizePixel = 0
		button_3.FontFace = font_2
		button_3.TextSize = 18
		button_3.TextColor3 = textColor_2
		Language.bind(button_3, param_54)
		button_3.Visible = false
		local uiStyle_6 = Instance.new("UIStroke")
		uiStyle_6.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		uiStyle_6.Color = color_2
		uiStyle_6.Transparency = 0.6
		uiStyle_6.Thickness = 1
		uiStyle_6.Parent = button_3

		local function tap() --[[ Line: 2775 ]]
			--[[
			Upvalues:
				[1] = text
				[2] = UIState
				[3] = capCallback
			--]]
			if text ~= "Off" and not UIState.MenuOpen then
				capCallback()
			end
		end

		button_3.Activated:Connect(tap)
		entryTable[param_53] = tap
		button_3.Parent = KatanaForge
		return button_3
	end

	local uDim2_3 = UDim2.new(1, -16, 1, -16)
	gui = touchButton("TouchLeave", mark("LEAVE"), 96, Vector2.new(1, 0), UDim2.new(1, -16, 0, 70), color_2, enterTable.leave)
	capturedVar_u_2 = touchButton("TouchBackToFire", mark("BACK TO THE FIRE"), 190, Vector2.new(1, 1), uDim2_3, color_2, function() --[[ Line: 2789 ]]
		--[[
		Upvalues:
			[1] = text
			[2] = toHeat
		--]]
		if text == "Strike" then
			toHeat()
		end
	end)
	capturedVar_u_3 = touchButton("TouchDone", mark("DONE"), 96, Vector2.new(1, 1), uDim2_3, color_3, function() --[[ Line: 2795 ]]
		--[[
		Upvalues:
			[1] = text
			[2] = param
			[3] = Heat
			[4] = toStrike
		--]]
		if text == "Heat" and param >= Heat.Working then
			toStrike()
		end
	end)
	KatanaForge.Parent = localPlayer:WaitForChild("PlayerGui")
end

local function keepFireAlive() --[[ Line: 2806 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = Sounds
		[3] = Sounds_2
		[4] = Await
		[5] = furnaceFire
		[6] = FurnaceFire
		[7] = RunService
		[8] = text
		[9] = param
	--]]
	local v_114 = flag

	if v_114 then
		v_114 = flag:FindFirstChild("Coals")
	end

	if not (v_114 and v_114:IsA("BasePart")) then
		v_114 = nil
	end

	if v_114 ~= nil then
		Sounds.loop(Sounds_2.Furnace, v_114, 0.35)
		local flag_110 = Await.child(flag, "Furnace")

		if Await.child(flag_110, "Flames") then
			furnaceFire = FurnaceFire.new(flag_110, v_114, {
				["Decal"] = true,
				["holdStill"] = 2
			})
		end

		RunService.Heartbeat:Connect(function(deltaTime) --[[ Line: 2819 ]]
			--[[
			Upvalues:
				[1] = furnaceFire
				[2] = text
				[3] = param
			--]]
			if furnaceFire then
				furnaceFire:update(deltaTime, text ~= "Heat" and 0 or param)
			end
		end)
	end
end

local function mindTheMenu() --[[ Line: 2833 ]]
	--[[
	Upvalues:
		[1] = text
		[2] = UIState
		[3] = Intro
		[4] = enterTable
	--]]
	if text ~= "Off" and (UIState.MenuOpen or Intro.ownsCamera()) then
		enterTable.leave()
	end
end

local function start() --[[ Line: 2839 ]]
	--[[
	Upvalues:
		[1] = buildGui
		[2] = RunService
		[3] = mindTheMenu
		[4] = flag
		[5] = Await
		[6] = keepFireAlive
		[7] = ReplicatedStorage
		[8] = Forge
		[9] = text
		[10] = sparks
		[11] = hideStep
		[12] = ProximityPromptService
		[13] = enterTable
		[14] = UserInputService
		[15] = UIState
		[16] = toHeat
		[17] = UserInputType
		[18] = flag_7
		[19] = Y
		[20] = X
		[21] = param
		[22] = Heat
		[23] = toStrike
		[24] = flag_9
		[25] = GuiService
		[26] = InputMode
		[27] = ScreenScale
		[28] = quench
		[29] = label
		[30] = state_table
		[31] = text_3
		[32] = t
		[33] = padArgs
		[34] = placeMenu
		[35] = KatanaForge
		[36] = Language
		[37] = WeaponSkins
		[38] = showMenu
		[39] = localPlayer
		[40] = startForging_2
		[41] = reforge
		[42] = amount_5
		[43] = amount_4
		[44] = strike
		[45] = Forging
		[46] = ForgePreview
		[47] = touchButtons
		[48] = entryTable
		[49] = entryState
		[50] = Menu_2
		[51] = gui
		[52] = capturedVar_u_2
		[53] = capturedVar_u_3
		[54] = collection
		[55] = text_4
		[56] = param_2
		[57] = UpgradeTable
		[58] = Action_2
		[59] = startForging
		[60] = flag_13
		[61] = amount
		[62] = amount_2
		[63] = text_2
		[64] = flag_14
		[65] = Stage
		[66] = KatanaLook
		[67] = value
		[68] = Name
		[69] = collectionTable
	--]]
	buildGui()
	RunService.Heartbeat:Connect(mindTheMenu)
	task.spawn(function() --[[ Line: 2842 ]]
		--[[
		Upvalues:
			[1] = flag
			[2] = Await
			[3] = keepFireAlive
		--]]
		flag = Await.path(Await.arena(), "Forge")

		if flag then
			keepFireAlive()
		end
	end)
	task.spawn(function() --[[ Line: 2848 ]]
		--[[
		Upvalues:
			[1] = ReplicatedStorage
			[2] = Forge
			[3] = text
			[4] = sparks
		--]]
		local Remotes = ReplicatedStorage:WaitForChild("Remotes")
		Forge = Remotes:WaitForChild("Forge")
		Remotes:WaitForChild("ForgeFX").OnClientEvent:Connect(function(arguments, flag_111, param_57) --[[ Line: 2852 ]]
			--[[
			Upvalues:
				[1] = text
				[2] = sparks
			--]]
			if arguments == "Strike" and text == "Off" then
				if typeof(flag_111) ~= "Vector3" then
					return
				end

				sparks(flag_111, type(param_57) ~= "number" and 0.5 or math.clamp(param_57, 0, 1))
			end
		end)
	end)
	RunService:BindToRenderStep("KatanaForgeOthers", Enum.RenderPriority.Camera.Value + 2, hideStep)
	ProximityPromptService.PromptTriggered:Connect(function(prompt) --[[ Line: 2862 ]]
		--[[
		Upvalues:
			[1] = enterTable
		--]]
		if prompt.Name == "ForgePrompt" then
			enterTable.enter()
		end
	end)
	UserInputService.InputBegan:Connect(function(input, flag_112) --[[ Line: 2867 ]]
		--[[
		Upvalues:
			[1] = text
			[2] = UIState
			[3] = enterTable
			[4] = toHeat
			[5] = UserInputType
			[6] = flag_7
			[7] = Y
			[8] = X
			[9] = param
			[10] = Heat
			[11] = toStrike
			[12] = flag_9
			[13] = flag
			[14] = GuiService
			[15] = InputMode
			[16] = ScreenScale
			[17] = quench
		--]]
		if text == "Off" or UIState.MenuOpen then
			return
		else
			local v_115 = input.UserInputType == Enum.UserInputType.Touch

			if v_115 and flag_112 then
				return
			elseif input.KeyCode == Enum.KeyCode.Q or input.KeyCode == Enum.KeyCode.ButtonB then
				task.defer(enterTable.leave)
				return
			elseif (input.KeyCode == Enum.KeyCode.R or input.KeyCode == Enum.KeyCode.ButtonY) and text == "Strike" then
				toHeat()
			elseif input.UserInputType == Enum.UserInputType.MouseButton1 or (input.KeyCode == Enum.KeyCode.ButtonR2 or v_115) then
				if v_115 then
					UserInputType = input
					flag_7 = true
				end

				if v_115 then
					Y = nil
					X = nil
				end

				if text == "Heat" and input.KeyCode == Enum.KeyCode.ButtonR2 then
					if param >= Heat.Working then
						toStrike()
						return
					end
				else
					if text == "Heat" and v_115 then
						flag_9 = true
						return
					end

					if text == "Heat" then
						v_115 = flag

						if v_115 then
							v_115 = flag:FindFirstChild("BellowsHandle")
						end

						if not (v_115 and v_115:IsA("BasePart")) then
							v_115 = nil
						end

						local value_54

						if UserInputType then
							value_54 = Vector2.new(v_106.Position.X, v_106.Position.Y) + GuiService:GetGuiInset()
						else
							value_54 = InputMode.pointer()
						end

						if v_115 then
							v_115 = workspace.CurrentCamera:WorldToViewportPoint(v_115.Position)
						end

						if v_115 and (Vector2.new(v_115.X, v_115.Y) - value_54).Magnitude < (InputMode.isTouch() and 90 or 60) * ScreenScale.get() then
							flag_9 = true
							return
						end

						if param >= Heat.Working then
							toStrike()
							return
						end
					elseif text == "Quench" then
						task.spawn(quench)
						return
					end
				end
			elseif input.KeyCode == Enum.KeyCode.Space and (text == "Heat" and param >= Heat.Working) then
				toStrike()
			end
		end
	end)
	UserInputService.InputEnded:Connect(function(input_2) --[[ Line: 2911 ]]
		--[[
		Upvalues:
			[1] = flag_9
			[2] = UserInputType
		--]]
		if input_2.UserInputType == Enum.UserInputType.MouseButton1 or input_2.KeyCode == Enum.KeyCode.ButtonR2 then
			flag_9 = false
		elseif input_2 == UserInputType then
			UserInputType = nil
			flag_9 = false
		end
	end)
	InputMode.changed(function() --[[ Line: 2922 ]]
		--[[
		Upvalues:
			[1] = label
			[2] = state_table
			[3] = text_3
			[4] = InputMode
			[5] = t
			[6] = padArgs
			[7] = placeMenu
		--]]
		local label_11 = label
		local flag_113 = state_table[text_3]
		local flag_114

		if flag_113 and InputMode.isGamepad() then
			flag_114 = t(flag_113, (padArgs()))
		else
			flag_113 = t(text_3)
			flag_114 = InputMode.isTouch() and "" or flag_113
		end

		label_11.Text = flag_114
		placeMenu()
	end)
	InputMode.padChanged(function() --[[ Line: 2926 ]]
		--[[
		Upvalues:
			[1] = label
			[2] = state_table
			[3] = text_3
			[4] = InputMode
			[5] = t
			[6] = padArgs
		--]]
		local label_12 = label
		local flag_115 = state_table[text_3]
		local flag_116

		if flag_115 and InputMode.isGamepad() then
			flag_116 = t(flag_115, (padArgs()))
		else
			flag_115 = t(text_3)
			flag_116 = InputMode.isTouch() and "" or flag_115
		end

		label_12.Text = flag_116
	end)
	ScreenScale.changed(function() --[[ Line: 2931 ]]
		--[[
		Upvalues:
			[1] = placeMenu
		--]]
		task.defer(placeMenu)
	end)
	GuiService:GetPropertyChangedSignal("TopbarInset"):Connect(placeMenu)
	KatanaForge:GetPropertyChangedSignal("AbsoluteSize"):Connect(placeMenu)
	Language.changed(function() --[[ Line: 2939 ]]
		--[[
		Upvalues:
			[1] = label
			[2] = state_table
			[3] = text_3
			[4] = InputMode
			[5] = t
			[6] = padArgs
			[7] = WeaponSkins
			[8] = text
			[9] = showMenu
		--]]
		local label_13 = label
		local flag_117 = state_table[text_3]

		if flag_117 and InputMode.isGamepad() then
			local flag_118 = t(flag_117, (padArgs()))
		else
			flag_117 = t(text_3)
			local flag_118 = InputMode.isTouch() and "" or flag_117
		end

		label_13.Text = flag_118

		if text == "Menu" and WeaponSkins then
			task.spawn(showMenu, flag_118)
		end
	end)
	localPlayer.CharacterAdded:Connect(function() --[[ Line: 2947 ]]
		--[[
		Upvalues:
			[1] = enterTable
		--]]
		enterTable.leave()
	end)

	if RunService:IsStudio() then
		local StudioForgeInput = Instance.new("BindableFunction")
		StudioForgeInput.Name = "StudioForgeInput"

		local function getStateTable(self_2: string, param_58, value_55) --[[ Line: 2954 ]]
			--[[
			Upvalues:
				[1] = enterTable
				[2] = startForging_2
				[3] = text
				[4] = reforge
				[5] = param
				[6] = amount_5
				[7] = amount_4
				[8] = strike
				[9] = localPlayer
				[10] = Forging
				[11] = ForgePreview
				[12] = toStrike
				[13] = quench
				[14] = touchButtons
				[15] = KatanaForge
				[16] = entryTable
				[17] = entryState
				[18] = Menu_2
				[19] = gui
				[20] = capturedVar_u_2
				[21] = capturedVar_u_3
				[22] = collection
				[23] = text_4
				[24] = param_2
				[25] = UpgradeTable
				[26] = Action_2
				[27] = startForging
				[28] = flag_13
				[29] = InputMode
				[30] = amount
				[31] = amount_2
				[32] = text_2
				[33] = flag_14
				[34] = Stage
				[35] = KatanaLook
				[36] = value
				[37] = Name
				[38] = collectionTable
			--]]
			local guiState

			if self_2 == "Enter" then
				enterTable.enter()
				startForging_2()
			elseif self_2 == "Menu" then
				enterTable.enter()
			elseif self_2 == "Reforge" then
				if text == "Off" then
					enterTable.enter()
				end

				reforge(tonumber(param_58) or 0)
			elseif self_2 == "Leave" then
				enterTable.leave()
			elseif self_2 == "Heat" then
				param = param_58
			elseif self_2 == "Strike" then
				amount_5 = amount_4 + (tonumber(value_55) or 0)
				strike(param_58 or 1)
			elseif self_2 == "Preview" then
				local guiTable = localPlayer
				guiState = tonumber(guiTable:GetAttribute("ForgeUsing")) or 0
				guiTable = Forging.reward(guiState)

				if localPlayer.Character then
					ForgePreview.show(localPlayer.Character, guiState, guiTable.Name, guiTable.Upgrade, guiTable.Text)
				end
			elseif self_2 == "ClosePreview" then
				ForgePreview.hide()
			elseif self_2 == "Next" then
				if text == "Heat" then
					toStrike()
				elseif text == "Quench" then
					quench()
				end
			elseif self_2 == "Tap" then
				if text ~= "Off" then
					touchButtons()
				end

				guiState = KatanaForge:FindFirstChild((tostring(param_58)))
				local guiTable = entryTable[tostring(param_58)]

				if guiTable and (guiState and (guiState:IsA("GuiObject") and guiState.Visible)) then
					guiTable()
				end
			elseif self_2 == "Press" then
				local guiTable = entryState[tostring(param_58)]

				if guiTable and (text == "Menu" and Menu_2.Visible) then
					guiTable()
				end
			end

			if text ~= "Off" then
				touchButtons()
			end

			local guiTable = {}

			for index_41, Visible in { gui, capturedVar_u_2, capturedVar_u_3 } do
				if not (KatanaForge.Enabled and Visible.Visible) then
					continue
				end

				table.insert(guiTable, Visible.Name)
			end

			if KatanaForge.Enabled and Menu_2.Visible then
				guiState = {}
				local v_116

				for index_42, collection_18 in collection do
					v_116 = collection_18:FindFirstChild("Words")
					local v_120 = collection_18:FindFirstChild("Tag")
					guiState[collection_18.Name] = (not (v_116 and v_116:IsA("TextLabel")) and "" or v_116.Text) .. (not (v_120 and v_120:IsA("TextLabel")) and "" or "  [" .. v_120.Text .. "]")
				end

				local v_120 = {}

				for index_43, Name_9 in Menu_2:GetDescendants() do
					if not Name_9:IsA("TextButton") then
						continue
					end

					v_116 = Name_9.Name

					if string.sub(v_116, 1, 3) == "Tab" then
						local v_119 = Name_9:FindFirstChild("Shown") and 1 or #v_120 + 1
						table.insert(v_120, v_119, Name_9.Text)
					end
				end

				local state_table_23 = {
					["UDim2"] = nil,
					["GetChildren"] = nil,
					["Frame"] = nil,
					["Destroy"] = nil,
					["Instance"] = nil,
					["lt"] = nil,
					["rt"] = nil,
					["fromOffset"] = nil,
					["Size"] = nil,
					["BorderSizePixel"] = nil,
					["BackgroundColor3"] = nil,
					["BackgroundTransparency"] = nil,
					["Tab"] = text_4,
					["Tabs"] = v_120,
					["Lines"] = guiState,
					["Picked"] = param_2,
					["Heading"] = UpgradeTable.Rank.Text,
					["Name"] = UpgradeTable.Name.Text,
					["Upgrade"] = UpgradeTable.Upgrade.Text
				}

				if UpgradeTable.Look.Visible then
					local text_7 = UpgradeTable.Look.Text
				else
					v_120 = nil
				end

				state_table_23.Look = v_120

				if Action_2.Visible then
					local text_8 = Action_2.Text
				else
					v_120 = nil
				end

				state_table_23.Button = v_120
				state_table_23.CanPress = startForging ~= nil
				state_table_23.Note = UpgradeTable.Note.Text
				state_table_23.Restoring = flag_13
			else
				local state_table_23 = nil
			end

			local v_120 = {
				["drawDots"] = nil,
				["Lerp"] = nil,
				["BasePart"] = nil,
				["glowColor"] = nil,
				["Decal"] = nil,
				["Color"] = nil,
				["Part"] = nil,
				["Enum"] = nil,
				["Material"] = nil,
				["Neon"] = nil,
				["paintSteel"] = nil,
				["Touch"] = InputMode.isTouch(),
				["TouchButtons"] = guiTable,
				["Menu"] = state_table_23,
				["Stage"] = text,
				["Heat"] = param,
				["Strikes"] = amount,
				["Needed"] = amount_2,
				["Mark"] = amount_4,
				["Reward"] = text_2
			}
			local state_table_23 = {
				["GetPivot"] = nil,
				["glowColor"] = nil,
				["fromOffset"] = nil,
				["os"] = nil,
				["clock"] = nil,
				["Weapon"] = flag_14,
				["Stage"] = Stage,
				["Look"] = KatanaLook,
				["Length"] = value
			}

			if Name then
				local Name_10 = Name.Name
			else
				guiTable = nil
			end

			state_table_23.Copy = guiTable
			v_120.Work = state_table_23

			for index_44 in collectionTable do
				local value_56 = value_56 + 1
			end

			v_120.Hidden = 0
			return v_120
		end
		StudioForgeInput.OnInvoke = getStateTable

		StudioForgeInput.Parent = ReplicatedStorage
	end
end
enterTable.start = start

return enterTable
