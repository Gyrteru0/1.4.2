-- [[ game.StarterPlayer.StarterPlayerScripts.Client.HideUI ]]
-- Decompiled with x2125.xyz
local Players = game:GetService("Players")
local ProximityPromptService = game:GetService("ProximityPromptService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local StarterGui = game:GetService("StarterGui")
local TextChatService = game:GetService("TextChatService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local InputMode = require(script.Parent.InputMode)
local Keybinds = require(script.Parent.Keybinds)
local Language = require(script.Parent.Language)
local ScreenScale = require(script.Parent.ScreenScale)
local UIState = require(script.Parent.UIState)
local t = Language.t
local font = Enum.Font.GothamMedium
local color = Color3.fromRGB(24, 22, 20)
local color_2 = Color3.fromRGB(240, 236, 226)
local state_table = {
	["Destroy"] = true,
	["new"] = true,
	["TextTransparency"] = true,
	["TextStrokeTransparency"] = true,
	["Create"] = true,
	["Play"] = true,
	["task"] = true,
	["delay"] = true,
	["Instance"] = true,
	["ScreenGui"] = true,
	["HideUIHint"] = true,
	["ResetOnSpawn"] = true,
	["IgnoreGuiInset"] = true,
	["DisplayOrder"] = true,
	["apply"] = true,
	["TextLabel"] = true,
	["BackgroundTransparency"] = true,
	["Vector2"] = true,
	["AnchorPoint"] = true,
	["UDim2"] = true,
	["Position"] = true,
	["fromOffset"] = true,
	["Size"] = true
}
local stateTableState = {
	["TextSize"] = true,
	["TextColor3"] = true,
	["TextStrokeColor3"] = true,
	["isTouch"] = true,
	["UI hidden: turn it back on in SETTINGS."] = true,
	["UI hidden: press {key} to show it."] = true,
	["key"] = true,
	["label"] = true,
	["Text"] = true,
	["PlayerGui"] = true,
	["WaitForChild"] = true,
	["showHint"] = true
}
local localPlayer = Players.LocalPlayer
local toggleTable = {}
local collection = {}
local collectionTable = {}
local flag = nil
local collectionState = {}
local Enabled = nil
local flag_2 = nil
local MaxPromptsVisible = nil
local flag_3 = false
local HideUIHint = nil
local param = false
local flag_4 = false

local function opened(Name: userdata) --[[ Line: 148 ]]
	--[[
	Upvalues:
		[1] = UIState
	--]]
	local flag_5 = Name.Name == "DevMenu" and UIState.DevMenu

	if not flag_5 then
		if Name.Name == "SwingTuner" then
			local Frozen = UIState.Frozen
		else
			flag_5 = false
		end
	end

	return flag_5
end

local function bubbleChat() --[[ Line: 152 ]]
	--[[
	Upvalues:
		[1] = TextChatService
	--]]
	return TextChatService:FindFirstChildOfClass("BubbleChatConfiguration")
end

local function robloxBits(flag_6: boolean) --[[ Line: 162 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = collectionState
		[3] = StarterGui
		[4] = localPlayer
		[5] = TextChatService
		[6] = Enabled
		[7] = MaxPromptsVisible
		[8] = ProximityPromptService
		[9] = flag_2
	--]]
	if flag_6 then
		if flag == nil then
			flag = true

			for index, entry in Enum.CoreGuiType:GetEnumItems() do
				if entry == Enum.CoreGuiType.All or entry == Enum.CoreGuiType.Chat then
					continue
				end

				collectionState[entry] = StarterGui:GetCoreGuiEnabled(entry)
			end

			pcall(StarterGui.SetCoreGuiEnabled, StarterGui, Enum.CoreGuiType.All, false)
			localPlayer:SetAttribute("HideUI", true)
			local BubbleChatConfiguration = TextChatService:FindFirstChildOfClass("BubbleChatConfiguration")

			if BubbleChatConfiguration then
				Enabled = BubbleChatConfiguration.Enabled
				pcall(function() --[[ Line: 178 ]]
					--[[
					Upvalues:
						[1] = BubbleChatConfiguration
					--]]
					BubbleChatConfiguration.Enabled = false
				end)
			end

			MaxPromptsVisible = ProximityPromptService.MaxPromptsVisible
			ProximityPromptService.MaxPromptsVisible = 0
			local GetCore, v_1 = pcall(StarterGui.GetCore, StarterGui, "TopbarEnabled")
			flag_2 = not GetCore and true or v_1 ~= false
			pcall(StarterGui.SetCore, StarterGui, "TopbarEnabled", false)
			return
		end
	elseif flag ~= nil then
		for index_2, collection_2 in collectionState do
			pcall(StarterGui.SetCoreGuiEnabled, StarterGui, index_2, collection_2)
		end

		table.clear(collectionState)
		localPlayer:SetAttribute("HideUI", nil)

		if flag_2 ~= nil then
			pcall(StarterGui.SetCore, StarterGui, "TopbarEnabled", flag_2)
		end

		local BubbleChatConfiguration_2 = TextChatService:FindFirstChildOfClass("BubbleChatConfiguration")

		if BubbleChatConfiguration_2 and Enabled ~= nil then
			local function v_2() --[[ Line: 200 ]]
				--[[
				Upvalues:
					[1] = BubbleChatConfiguration_2
					[2] = Enabled
				--]]
				BubbleChatConfiguration_2.Enabled = Enabled
			end

			pcall(v_2)
		end

		if MaxPromptsVisible then
			ProximityPromptService.MaxPromptsVisible = MaxPromptsVisible
		end

		flag = nil
		Enabled = nil
		flag_2 = nil
		MaxPromptsVisible = nil
	end
end

local function resume() --[[ Line: 211 ]]
	--[[
	Upvalues:
		[1] = collection
	--]]
	for Parent in collection do
		if not Parent.Parent then
			continue
		end

		Parent.Enabled = true
	end

	table.clear(collection)
end

local function showHint() --[[ Line: 221 ]]
	--[[
	Upvalues:
		[1] = flag_3
		[2] = ScreenScale
		[3] = font
		[4] = color_2
		[5] = color
		[6] = InputMode
		[7] = t
		[8] = Keybinds
		[9] = localPlayer
		[10] = HideUIHint
		[11] = TweenService
	--]]
	flag_3 = true
	local HideUIHint_2 = Instance.new("ScreenGui")
	HideUIHint_2.Name = "HideUIHint"
	HideUIHint_2.ResetOnSpawn = false
	HideUIHint_2.IgnoreGuiInset = true
	HideUIHint_2.DisplayOrder = 60
	ScreenScale.apply(HideUIHint_2)
	local label = Instance.new("TextLabel")
	label.BackgroundTransparency = 1
	label.AnchorPoint = Vector2.new(0.5, 1)
	label.Position = UDim2.new(0.5, 0, 1, -96)
	label.Size = UDim2.fromOffset(560, 22)
	label.Font = font
	label.TextSize = 15
	label.TextColor3 = color_2
	label.TextStrokeColor3 = color
	label.TextStrokeTransparency = 0.6
	local v_3

	if InputMode.isTouch() then
		v_3 = t("UI hidden: turn it back on in SETTINGS.")
	else
		v_3 = t("UI hidden: press {key} to show it.", {
			["new"] = nil,
			["key"] = Keybinds.label("HideUI")
		})
	end

	label.Text = v_3
	label.Parent = HideUIHint_2
	HideUIHint_2.Parent = localPlayer:WaitForChild("PlayerGui")
	HideUIHint = HideUIHint_2
	task.delay(2.5, function() --[[ Line: 244 ]]
		--[[
		Upvalues:
			[1] = HideUIHint
			[2] = HideUIHint_2
			[3] = TweenService
			[4] = label
		--]]
		if HideUIHint == HideUIHint_2 then
			TweenService:Create(label, TweenInfo.new(0.6), {
				["Frozen"] = 1,
				["BubbleChatConfiguration"] = 1
			}):Play()
			task.delay(0.6, function() --[[ Line: 249 ]]
				--[[
				Upvalues:
					[1] = HideUIHint_2
					[2] = HideUIHint
				--]]
				HideUIHint_2:Destroy()

				if HideUIHint == HideUIHint_2 then
					HideUIHint = nil
				end
			end)
		end
	end)
end

local function isOn() --[[ Line: 258 ]]
	--[[
	Upvalues:
		[1] = UIState
	--]]
	return UIState.HideUI
end
toggleTable.isOn = isOn

local function changed(self: (...any) -> ...any) --[[ Line: 262 ]]
	--[[
	Upvalues:
		[1] = collectionTable
	--]]
	table.insert(collectionTable, self)
end
toggleTable.changed = changed

local function apply() --[[ Line: 268 ]]
	--[[
	Upvalues:
		[1] = param
		[2] = UIState
		[3] = toggleTable
		[4] = collection
		[5] = robloxBits
		[6] = HideUIHint
		[7] = collectionTable
	--]]
	local param_2 = param or UIState.HauntHide == true

	if param_2 ~= UIState.HideUI then
		UIState.HideUI = param_2

		if param_2 then
			toggleTable.update()
		else
			for Parent_2 in collection do
				if not Parent_2.Parent then
					continue
				end

				Parent_2.Enabled = true
			end

			table.clear(collection)
			robloxBits(false)

			if HideUIHint then
				v_7:Destroy()
				HideUIHint = nil
			end
		end

		for index_3, collection_3 in collectionTable do
			task.spawn(collection_3, param_2)
		end
	end
end

local function set(self_2: boolean, param_3: boolean?) --[[ Line: 290 ]]
	--[[
	Upvalues:
		[1] = param
		[2] = flag_4
		[3] = apply
	--]]
	param = self_2

	if self_2 then
		self_2 = param_3 == true
	end

	flag_4 = self_2
	apply()
end
toggleTable.set = set

local function toggle() --[[ Line: 296 ]]
	--[[
	Upvalues:
		[1] = toggleTable
		[2] = param
	--]]
	toggleTable.set(not param)
end
toggleTable.toggle = toggle

local function update() --[[ Line: 303 ]]
	--[[
	Upvalues:
		[1] = apply
		[2] = UIState
		[3] = collection
		[4] = robloxBits
		[5] = localPlayer
		[6] = state_table
		[7] = stateTableState
		[8] = param
		[9] = flag_4
		[10] = flag_3
		[11] = showHint
	--]]
	apply()
	local v_4 = UIState.HideUI

	if v_4 then
		v_4 = UIState.Playing
	end

	if v_4 then
		robloxBits(true)

		for index_4, Enabled_2 in localPlayer.PlayerGui:GetChildren() do
			if not Enabled_2:IsA("LayerCollector") or (state_table[Enabled_2.Name] or stateTableState[Enabled_2.Name]) then
				continue
			end

			local flag_7 = Enabled_2.Name == "DevMenu" and UIState.DevMenu

			if not flag_7 then
				if Enabled_2.Name == "SwingTuner" then
					local Frozen_2 = UIState.Frozen
				else
					flag_7 = false
				end
			end

			if flag_7 then
				if collection[Enabled_2] then
					collection[Enabled_2] = nil
					Enabled_2.Enabled = true
				end
			elseif Enabled_2.Enabled then
				Enabled_2.Enabled = false
				collection[Enabled_2] = true
			end
		end

		if param and not (flag_4 or (flag_3 or UIState.MenuOpen)) then
			showHint()
		end
	else
		if next(collection) then
			for Parent_3 in collection do
				if not Parent_3.Parent then
					continue
				end

				Parent_3.Enabled = true
			end

			table.clear(collection)
		end

		robloxBits(false)
	end
end
toggleTable.update = update

local function start() --[[ Line: 332 ]]
	--[[
	Upvalues:
		[1] = UserInputService
		[2] = Keybinds
		[3] = toggleTable
		[4] = RunService
		[5] = collection
		[6] = localPlayer
		[7] = UIState
		[8] = param
		[9] = ReplicatedStorage
	--]]
	UserInputService.InputBegan:Connect(function(input, flag_8) --[[ Line: 333 ]]
		--[[
		Upvalues:
			[1] = Keybinds
			[2] = toggleTable
		--]]
		if not Keybinds.handled(input, flag_8) then
			if Keybinds.is(input, "HideUI") then
				toggleTable.toggle()
			end
		end
	end)

	if RunService:IsStudio() then
		local StudioHideUIInput = Instance.new("BindableFunction")
		StudioHideUIInput.Name = "StudioHideUIInput"

		local function OnInvoke(self_3) --[[ Line: 345 ]]
			--[[
			Upvalues:
				[1] = toggleTable
				[2] = collection
				[3] = localPlayer
				[4] = UIState
				[5] = param
			--]]
			if self_3 == true or self_3 == false then
				toggleTable.set(self_3)
			elseif self_3 == "Toggle" then
				toggleTable.toggle()
			end

			local v_5 = {}
			local v_6 = {}
			local _

			for Name_2 in collection do
				table.insert(v_5, Name_2.Name)
			end

			for index_5, Enabled_3 in localPlayer.PlayerGui:GetChildren() do
				if not (Enabled_3:IsA("LayerCollector") and Enabled_3.Enabled) then
					continue
				end

				table.insert(v_6, Enabled_3.Name)
			end

			return {
				["GetEnumItems"] = nil,
				["All"] = nil,
				["Chat"] = nil,
				["GetCoreGuiEnabled"] = nil,
				["SetCoreGuiEnabled"] = nil,
				["On"] = UIState.HideUI,
				["Paused"] = v_5,
				["Showing"] = v_6,
				["Wanted"] = param,
				["Haunt"] = UIState.HauntHide
			}
		end
		StudioHideUIInput.OnInvoke = OnInvoke

		StudioHideUIInput.Parent = ReplicatedStorage
	end
end
toggleTable.start = start

return toggleTable
