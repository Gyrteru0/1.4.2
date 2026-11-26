-- [[ game.StarterPlayer.StarterPlayerScripts.Client.ResetCooldown ]]
-- Decompiled with x2125.xyz
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local StarterGui = game:GetService("StarterGui")
local Hud = require(script.Parent.Hud)
local Language = require(script.Parent.Language)
local Shared = ReplicatedStorage:WaitForChild("Shared")
local mark = require(Shared.Lang).mark
local v_1 = {}
local localPlayer = Players.LocalPlayer
local value = nil
local amount = 0

local function secondsLeft() --[[ Line: 34 ]]
	--[[
	Upvalues:
		[1] = amount
	--]]
	local v_2 = amount - os.clock()
	return math.max(0, v_2)
end

local function reset() --[[ Line: 38 ]]
	--[[
	Upvalues:
		[1] = amount
		[2] = Hud
		[3] = Language
		[4] = mark
		[5] = localPlayer
		[6] = value
	--]]
	local value_2 = amount - os.clock()
	local flag = math.max(0, value_2)

	if flag > 0 then
		Hud.notice(Language.t(mark("Reset on cooldown: {seconds}s"), {
			["seconds"] = nil,
			["seconds"] = math.ceil(flag)
		}), 2)
		return "Cooldown"
	end

	local v_3 = localPlayer.Character

	if v_3 then
		v_3 = v_3:FindFirstChildOfClass("Humanoid")
	end

	if v_3 == nil or v_3.Health <= 0 then
		return "NoBody"
	end

	value_2 = os.clock()

	if value and value_2 - value < 60 then
		amount = value_2 + 60
	end

	value = value_2
	v_3.Health = 0
	return "Reset"
end

local function start() --[[ Line: 58 ]]
	--[[
	Upvalues:
		[1] = reset
		[2] = StarterGui
		[3] = RunService
		[4] = amount
		[5] = value
		[6] = ReplicatedStorage
	--]]
	local bindableEvent = Instance.new("BindableEvent")
	bindableEvent.Event:Connect(reset)
	task.spawn(function() --[[ Line: 62 ]]
		--[[
		Upvalues:
			[1] = StarterGui
			[2] = bindableEvent
		--]]
		for index = 1, 60 do
			local SetCore = StarterGui.SetCore

			if pcall(SetCore, StarterGui, "ResetButtonCallback", bindableEvent) then
				return
			end

			task.wait(1)
		end
	end)

	if RunService:IsStudio() then
		local StudioResetInput = Instance.new("BindableFunction")
		StudioResetInput.Name = "StudioResetInput"

		local function getStateTable(self: string) --[[ Line: 73 ]]
			--[[
			Upvalues:
				[1] = reset
				[2] = amount
				[3] = value
			--]]
			if self == "Reset" then
				local v_6 = reset()
			else
				local v_6 = nil
			end

			local state_table = {
				["os"] = nil,
				["clock"] = nil,
				["math"] = nil,
				["Result"] = v_6
			}
			local v_6 = amount - os.clock()
			state_table.Left = math.max(0, v_6)
			state_table.Last = value
			return state_table
		end
		StudioResetInput.OnInvoke = getStateTable

		StudioResetInput.Parent = ReplicatedStorage
	end
end
v_1.start = start

return v_1
