-- [[ game.StarterPlayer.StarterPlayerScripts.Client.Keybinds ]]
-- Decompiled with x2125.xyz
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local Controls = require(ReplicatedStorage:WaitForChild("Shared").Controls)
local InputMode = require(script.Parent.InputMode)
local PadGlyph = require(script.Parent.PadGlyph)
local Language = require(script.Parent.Language)
local resetTable = {}
local localPlayer = Players.LocalPlayer
local JumpTable = Controls.bindings({})
local collection = {}
local param = false
local Keybinds = nil

local function notify() --[[ Line: 58 ]]
	--[[
	Upvalues:
		[1] = collection
	--]]
	for index, collection_2 in collection do
		task.spawn(collection_2)
	end
end

local function send() --[[ Line: 64 ]]
	--[[
	Upvalues:
		[1] = Keybinds
		[2] = Controls
		[3] = JumpTable
	--]]
	if Keybinds then
		Keybinds:FireServer(Controls.clean(JumpTable))
	end
end

local function input(self: string) --[[ Line: 71 ]]
	--[[
	Upvalues:
		[1] = JumpTable
	--]]
	return JumpTable[self] or ""
end
resetTable.input = input

local function isPad(self_2: userdata) --[[ Line: 76 ]]
	--[[
	Upvalues:
		[1] = InputMode
	--]]
	return InputMode.isPadInput(self_2)
end
resetTable.isPad = isPad

local function handled(self_3: userdata, flag: boolean) --[[ Line: 90 ]]
	--[[
	Upvalues:
		[1] = InputMode
		[2] = UserInputService
		[3] = GuiService
	--]]
	if flag then
		return not InputMode.isPadInput(self_3) and true or (UserInputService:GetFocusedTextBox() ~= nil and true or (GuiService.MenuIsOpen or InputMode.padPointerActive()))
	else
		return false
	end
end
resetTable.handled = handled

local function playStation() --[[ Line: 102 ]]
	--[[
	Upvalues:
		[1] = UserInputService
	--]]
	local GetStringForKeyCode, v_1 = pcall(UserInputService.GetStringForKeyCode, UserInputService, Enum.KeyCode.ButtonA)

	if GetStringForKeyCode then
		GetStringForKeyCode = v_1 == "ButtonCross"
	end

	return GetStringForKeyCode
end

local function padLabel(self_4: string) --[[ Line: 109 ]]
	--[[
	Upvalues:
		[1] = PadGlyph
	--]]
	return PadGlyph.token(self_4)
end
resetTable.padLabel = padLabel

local function label(self_5: string) --[[ Line: 115 ]]
	--[[
	Upvalues:
		[1] = InputMode
		[2] = PadGlyph
		[3] = JumpTable
		[4] = Controls
		[5] = Language
	--]]
	local flag_2

	if InputMode.isGamepad() then
		if self_5 == "Jump" then
			return PadGlyph.token("ButtonA")
		else
			flag_2 = JumpTable[Controls.padKey(self_5)]

			if (flag_2 == nil or flag_2 == "") and self_5 == "Unequip" then
				local flag_3 = JumpTable[Controls.padKey("Equip")]

				if flag_3 and flag_3 ~= "" then
					return Language.t("hold {key}", {
						["isPad"] = nil,
						["key"] = PadGlyph.token(flag_3)
					})
				end
			end

			if (flag_2 == nil or flag_2 == "") and self_5 == "SkipTutorial" then
				return Language.t("hold {key}", {
					["isPad"] = nil,
					["key"] = PadGlyph.token(Controls.PadSkip)
				})
			else
				return (flag_2 == nil or flag_2 == "") and "(none)" or PadGlyph.token(flag_2)
			end
		end
	else
		flag_2 = JumpTable[self_5]
		return (flag_2 == nil or flag_2 == "") and "(none)" or Language.t(Controls.label(flag_2))
	end
end
resetTable.label = label

local function is(self_6: userdata, param_2: string) --[[ Line: 145 ]]
	--[[
	Upvalues:
		[1] = param
		[2] = InputMode
		[3] = JumpTable
		[4] = Controls
	--]]
	if param then
		return false
	end

	local flag_4

	if InputMode.isPadInput(self_6) then
		flag_4 = JumpTable[Controls.padKey(param_2)]

		if flag_4 == nil or flag_4 == "" then
			local flag_5 = false
		else
			local flag_5 = self_6.KeyCode.Name == flag_4
		end

		return flag_5
	end

	local flag_5 = JumpTable[param_2]

	if flag_5 == nil or flag_5 == "" then
		return false
	end

	if string.sub(flag_5, 1, 11) == "MouseButton" then
		return self_6.UserInputType.Name == flag_5
	end

	if self_6.UserInputType == Enum.UserInputType.Keyboard then
		flag_4 = self_6.KeyCode.Name == flag_5
	else
		flag_4 = false
	end

	return flag_4
end
resetTable.is = is

local function fill(self_7: string) --[[ Line: 164 ]]
	--[[
	Upvalues:
		[1] = Controls
		[2] = resetTable
	--]]
	return string.gsub(self_7, "{(%w+)}", function(flag_6: string) --[[ Line: 165 ]]
		--[[
		Upvalues:
			[1] = Controls
			[2] = resetTable
		--]]
		if Controls.action(flag_6) then
			return resetTable.label(flag_6)
		else
			return nil
		end
	end)
end
resetTable.fill = fill

local function changed(self_8: (...any) -> ...any) --[[ Line: 174 ]]
	--[[
	Upvalues:
		[1] = collection
	--]]
	table.insert(collection, self_8)
	task.spawn(self_8)
end
resetTable.changed = changed

local function set(self_9: string, flag_7: string) --[[ Line: 183 ]]
	--[[
	Upvalues:
		[1] = Controls
		[2] = JumpTable
		[3] = Keybinds
		[4] = collection
	--]]
	if not Controls.canSet(self_9, flag_7, JumpTable) then
		return false
	end

	local v_2 = JumpTable[self_9]
	local flag_8 = Controls.isShamisenKey(self_9)
	local flag_9 = Controls.isPadKey(self_9)

	for index_2, collection_3 in JumpTable do
		if collection_3 ~= flag_7 or (index_2 == self_9 or (Controls.isShamisenKey(index_2) ~= flag_8 or Controls.isPadKey(index_2) ~= flag_9)) then
			continue
		end

		JumpTable[index_2] = v_2
	end

	JumpTable[self_9] = flag_7

	if Keybinds then
		Keybinds:FireServer(Controls.clean(JumpTable))
	end

	for index_3, collection_4 in collection do
		task.spawn(collection_4)
	end

	return true
end
resetTable.set = set

local function reset() --[[ Line: 202 ]]
	--[[
	Upvalues:
		[1] = JumpTable
		[2] = Controls
		[3] = Keybinds
		[4] = collection
	--]]
	JumpTable = Controls.bindings({})

	if Keybinds then
		Keybinds:FireServer(Controls.clean(JumpTable))
	end

	for index_4, collection_5 in collection do
		task.spawn(collection_5)
	end
end
resetTable.reset = reset

local function resetShamisen() --[[ Line: 210 ]]
	--[[
	Upvalues:
		[1] = Controls
		[2] = JumpTable
		[3] = Keybinds
		[4] = collection
	--]]
	local v_3 = Controls.clean(JumpTable)

	for index_5, Key in Controls.ShamisenKeys do
		v_3[Key.Key] = nil
	end

	JumpTable = Controls.bindings(v_3)

	if Keybinds then
		Keybinds:FireServer(Controls.clean(JumpTable))
	end

	for index_6, collection_6 in collection do
		task.spawn(collection_6)
	end
end
resetTable.resetShamisen = resetShamisen

local function capture(self_10: boolean) --[[ Line: 221 ]]
	--[[
	Upvalues:
		[1] = param
	--]]
	param = self_10
end
resetTable.capture = capture

local function isCapturing() --[[ Line: 225 ]]
	--[[
	Upvalues:
		[1] = param
	--]]
	return param
end
resetTable.isCapturing = isCapturing

local state_table = {
	["is"] = "MouseLeftButton",
	["gsub"] = "MouseRightButton",
	["fill"] = "MouseMiddleButton"
}

local function jumpBinding() --[[ Line: 238 ]]
	--[[
	Upvalues:
		[1] = localPlayer
	--]]
	local v_4 = game:GetService("StarterPlayer"):FindFirstChild("PlayerModule")
	local collectionTable = {}

	if v_4 then
		v_4 = v_4:FindFirstChild("InputContexts")
	end

	__set_list(collectionTable, 1, {v_4, localPlayer:FindFirstChild("InputContexts")})

	for index_7, v_6 in collectionTable do
		local v_6

		if v_6 then
			v_6 = v_6:FindFirstChild("CharacterContext")
		end

		if v_6 then
			v_6 = v_6:FindFirstChild("JumpAction") or v_6:FindFirstChild("Jump")
		end

		if v_6 then
			v_6 = v_6:FindFirstChild("KeyboardBinding")
		end

		if not (v_6 and v_6:IsA("InputBinding")) then
			continue
		end

		return v_6
	end

	return nil
end

local function applyJump() --[[ Line: 252 ]]
	--[[
	Upvalues:
		[1] = JumpTable
		[2] = jumpBinding
		[3] = state_table
	--]]
	local Jump = JumpTable.Jump or ""
	local KeyCode = jumpBinding()

	if KeyCode == nil then
		return false
	end

	local Jump_2 = state_table[Jump] or Jump
	local flag_10, flag_14 = pcall(function() --[[ Line: 259 ]]
		--[[
		Upvalues:
			[1] = Jump_2
		--]]
		if Jump_2 == "" then
			return Enum.KeyCode.None
		else
			return Enum.KeyCode[Jump_2]
		end
	end)

	if flag_10 and (flag_14 and KeyCode.KeyCode ~= flag_14) then
		KeyCode.KeyCode = flag_14
	end

	return true
end

local function load() --[[ Line: 268 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = HttpService
		[3] = JumpTable
		[4] = Controls
		[5] = collection
	--]]
	local Keybinds_2 = localPlayer:GetAttribute("Keybinds")

	if type(Keybinds_2) == "string" then
		local JSONDecode, v_8 = pcall(HttpService.JSONDecode, HttpService, Keybinds_2)

		if JSONDecode then
			JumpTable = Controls.bindings(v_8)

			for index_8, collection_7 in collection do
				task.spawn(collection_7)
			end
		end
	end
end

local function start() --[[ Line: 280 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = HttpService
		[3] = JumpTable
		[4] = Controls
		[5] = collection
		[6] = applyJump
		[7] = load
		[8] = InputMode
		[9] = Keybinds
		[10] = ReplicatedStorage
		[11] = RunService
		[12] = resetTable
	--]]
	local Keybinds_3 = localPlayer:GetAttribute("Keybinds")

	if type(Keybinds_3) == "string" then
		local JSONDecode_2, v_9 = pcall(HttpService.JSONDecode, HttpService, Keybinds_3)

		if JSONDecode_2 then
			JumpTable = Controls.bindings(v_9)

			for index_9, collection_8 in collection do
				task.spawn(collection_8)
			end
		end
	end

	local function v_10() --[[ Line: 282 ]]
		--[[
		Upvalues:
			[1] = applyJump
		--]]
		applyJump()
	end

	table.insert(collection, v_10)
	task.spawn(function() --[[ Line: 285 ]]
		--[[
		Upvalues:
			[1] = applyJump
		--]]
		while true do
			applyJump()
			task.wait(1)
		end
	end)
	localPlayer:GetAttributeChangedSignal("Keybinds"):Connect(load)
	local flag_11 = true
	InputMode.padChanged(function() --[[ Line: 293 ]]
		--[[
		Upvalues:
			[1] = flag_11
			[2] = collection
		--]]
		if flag_11 then
			flag_11 = false
		else
			for index_10, collection_9 in collection do
				task.spawn(collection_9)
			end
		end
	end)
	task.spawn(function() --[[ Line: 300 ]]
		--[[
		Upvalues:
			[1] = Keybinds
			[2] = ReplicatedStorage
		--]]
		Keybinds = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Keybinds")
	end)

	if RunService:IsStudio() then
		local StudioKeybindsInput = Instance.new("BindableFunction")
		StudioKeybindsInput.Name = "StudioKeybindsInput"

		local function OnInvoke(self_11: string, flag_12: string?, flag_13: string?) --[[ Line: 306 ]]
			--[[
			Upvalues:
				[1] = resetTable
				[2] = JumpTable
			--]]
			if self_11 == "Set" and (flag_12 and flag_13) then
				return resetTable.set(flag_12, flag_13)
			end

			if self_11 == "Reset" then
				resetTable.reset()
			end

			return table.clone(JumpTable)
		end
		StudioKeybindsInput.OnInvoke = OnInvoke

		StudioKeybindsInput.Parent = ReplicatedStorage
	end
end
resetTable.start = start

return resetTable
