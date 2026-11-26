-- [[ game.StarterPlayer.StarterPlayerScripts.Client.SettingsSave ]]
-- Decompiled with x2125.xyz
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local GraphicsLevels = require(Shared.GraphicsLevels)
local SavedSettings = require(Shared.SavedSettings)
local NameStyle = require(script.Parent.NameStyle)
local UIState = require(script.Parent.UIState)
local localPlayer = Players.LocalPlayer
local flushTable = {}
local entry = {}
local flag = {}
local flag_2 = false
local flag_3 = false
local amount = 0
local collection = {}
local capturedVar_u_1 = {}

local function send() --[[ Line: 66 ]]
	--[[
	Upvalues:
		[1] = flag_2
		[2] = flag
		[3] = ReplicatedStorage
	--]]
	if flag_2 and next(flag) ~= nil then
		local v_2 = ReplicatedStorage:FindFirstChild("Remotes")

		if v_2 then
			v_2 = v_2:FindFirstChild("Settings")
		end

		if v_2 and v_2:IsA("RemoteEvent") then
			v_2:FireServer(flag)
			flag = {}
		end
	end
end

local function flush() --[[ Line: 79 ]]
	--[[
	Upvalues:
		[1] = amount
		[2] = send
	--]]
	amount = amount + 1
	send()
end
flushTable.flush = flush

local function loaded(self: (...any) -> ...any) --[[ Line: 86 ]]
	--[[
	Upvalues:
		[1] = collection
		[2] = flag_2
		[3] = capturedVar_u_1
	--]]
	table.insert(collection, self)

	if flag_2 then
		task.spawn(self, capturedVar_u_1)
	end
end
flushTable.loaded = loaded

local function onChanged(flag_4: string, param) --[[ Line: 93 ]]
	--[[
	Upvalues:
		[1] = flag_3
		[2] = SavedSettings
		[3] = entry
		[4] = flag
		[5] = amount
		[6] = send
	--]]
	if not flag_3 and SavedSettings.RULES[flag_4] ~= nil then
		entry[flag_4] = true
		flag[flag_4] = param
		amount = amount + 1
		local amount_2 = amount
		task.delay(0.75, function() --[[ Line: 101 ]]
			--[[
			Upvalues:
				[1] = amount
				[2] = amount_2
				[3] = send
			--]]
			if amount == amount_2 then
				send()
			end
		end)
	end
end

local function apply(flag_5: string, param_2) --[[ Line: 109 ]]
	--[[
	Upvalues:
		[1] = NameStyle
		[2] = UIState
	--]]
	if flag_5 == "PlayerNames" then
		NameStyle.set(param_2)
	else
		UIState.set(flag_5, param_2)
	end
end

local function seedGraphics(entityState) --[[ Line: 124 ]]
	--[[
	Upvalues:
		[1] = GraphicsLevels
		[2] = UIState
		[3] = entry
		[4] = SavedSettings
		[5] = flag
	--]]
	local RenderDistance = GraphicsLevels.profile(UIState.Settings.Graphics)

	for index, entry_2 in {
		["FindFirstChild"] = nil,
		["Settings"] = nil,
		["RemoteEvent"] = nil,
		["IsA"] = nil,
		["Shadows"] = RenderDistance.Shadows,
		["RenderDistance"] = RenderDistance.RenderDistance,
		["SceneryShadows"] = RenderDistance.SceneryShadows or GraphicsLevels.SCENERY_SHADOWS_ALL,
		["Weather"] = RenderDistance.Weather
	} do
		if entityState[index] ~= nil or entry[index] then
			continue
		end

		local flag_6 = SavedSettings.value(index, entry_2)

		if flag_6 == nil or UIState.Settings[index] == flag_6 then
			if flag_6 ~= nil then
				flag[index] = flag_6
			end
		else
			UIState.set(index, flag_6)
		end
	end
end

local function load() --[[ Line: 145 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = flag_2
		[3] = HttpService
		[4] = SavedSettings
		[5] = flag_3
		[6] = entry
		[7] = NameStyle
		[8] = UIState
		[9] = capturedVar_u_1
		[10] = seedGraphics
		[11] = collection
		[12] = send
	--]]
	local Settings = localPlayer:GetAttribute("Settings")

	if not flag_2 and type(Settings) == "string" then
		local HttpService_2 = HttpService
		local JSONDecode, v_3 = pcall(HttpService.JSONDecode, HttpService_2, Settings)

		if not JSONDecode then
			v_3 = nil
		end

		JSONDecode = SavedSettings.clean(v_3)
		flag_3 = true

		for index_2, JSONDecode_2 in JSONDecode do
			if entry[index_2] then
				continue
			end

			if index_2 == "PlayerNames" then
				NameStyle.set(JSONDecode_2)
			else
				UIState.set(index_2, JSONDecode_2)
			end

			capturedVar_u_1[index_2] = JSONDecode_2
		end

		flag_3 = false
		seedGraphics(JSONDecode)
		flag_2 = true

		for index_3, collection_2 in collection do
			task.spawn(collection_2, capturedVar_u_1)
		end

		send()
	end
end

local function start() --[[ Line: 168 ]]
	--[[
	Upvalues:
		[1] = UIState
		[2] = onChanged
		[3] = load
		[4] = localPlayer
		[5] = RunService
		[6] = NameStyle
		[7] = flushTable
		[8] = SavedSettings
		[9] = flag_2
		[10] = entry
		[11] = flag
		[12] = ReplicatedStorage
	--]]
	UIState.changed(onChanged)
	load()
	localPlayer:GetAttributeChangedSignal("Settings"):Connect(load)

	if RunService:IsStudio() then
		local StudioSettingsInput = Instance.new("BindableFunction")
		StudioSettingsInput.Name = "StudioSettingsInput"

		local function OnInvoke(self_2: string, flag_7, param_3) --[[ Line: 175 ]]
			--[[
			Upvalues:
				[1] = NameStyle
				[2] = UIState
				[3] = flushTable
				[4] = SavedSettings
				[5] = flag_2
				[6] = entry
				[7] = flag
			--]]
			if self_2 == "Set" and type(flag_7) == "string" then
				if flag_7 == "PlayerNames" then
					NameStyle.set(param_3)
				else
					UIState.set(flag_7, param_3)
				end
			elseif self_2 == "Flush" then
				flushTable.flush()
			end

			local v_4 = {}

			for index_4 in SavedSettings.RULES do
				v_4[index_4] = UIState.Settings[index_4]
			end

			return {
				["table"] = nil,
				["flush"] = nil,
				["insert"] = nil,
				["task"] = nil,
				["Loaded"] = flag_2,
				["Settings"] = v_4,
				["Touched"] = table.clone(entry),
				["Pending"] = table.clone(flag)
			}
		end
		StudioSettingsInput.OnInvoke = OnInvoke

		StudioSettingsInput.Parent = ReplicatedStorage
	end
end
flushTable.start = start

return flushTable
