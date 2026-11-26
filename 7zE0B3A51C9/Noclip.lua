-- [[ game.StarterPlayer.StarterPlayerScripts.Client.Noclip ]]
-- Decompiled with x2125.xyz
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local localPlayer = Players.LocalPlayer
local v_1 = {}
local flag = nil
local collection = {}

local function living() --[[ Line: 34 ]]
	--[[
	Upvalues:
		[1] = localPlayer
	--]]
	local character = localPlayer.Character
	local v_2

	if character then
		v_2 = character:FindFirstChildOfClass("Humanoid")
	else
		v_2 = character
	end

	if character == nil or (v_2 == nil or v_2.Health <= 0) then
		return nil
	else
		return character
	end
end

local function passThrough() --[[ Line: 44 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = collection
	--]]
	local character_2 = localPlayer.Character
	local v_3

	if character_2 then
		v_3 = character_2:FindFirstChildOfClass("Humanoid")
	else
		v_3 = character_2
	end

	if character_2 == nil or (v_3 == nil or v_3.Health <= 0) then
		character_2 = nil
	end

	if character_2 ~= nil then
		for index, CanCollide in character_2:GetDescendants() do
			if not (CanCollide:IsA("BasePart") and CanCollide.CanCollide) then
				continue
			end

			CanCollide.CanCollide = false
			collection[CanCollide] = true
		end
	end
end

local function putBack() --[[ Line: 58 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = collection
	--]]
	local character_3 = localPlayer.Character
	local v_4

	if character_3 then
		v_4 = character_3:FindFirstChildOfClass("Humanoid")
	else
		v_4 = character_3
	end

	if character_3 == nil or (v_4 == nil or v_4.Health <= 0) then
		character_3 = nil
	end

	if character_3 then
		for index_2 in collection do
			if not index_2:IsDescendantOf(character_3) then
				continue
			end

			index_2.CanCollide = true
		end
	end

	table.clear(collection)
end

local function follow() --[[ Line: 71 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = flag
		[3] = RunService
		[4] = passThrough
		[5] = putBack
	--]]
	local flag_2 = localPlayer:GetAttribute("Noclip") == true

	if flag_2 and flag == nil then
		flag = RunService.PreSimulation:Connect(passThrough)
	elseif not flag_2 and flag then
		flag:Disconnect()
		flag = nil
		putBack()
	end
end

local function start() --[[ Line: 82 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = follow
		[3] = collection
		[4] = flag
		[5] = RunService
		[6] = passThrough
		[7] = putBack
	--]]
	localPlayer:GetAttributeChangedSignal("Noclip"):Connect(follow)
	localPlayer.CharacterAdded:Connect(function() --[[ Line: 84 ]]
		--[[
		Upvalues:
			[1] = collection
		--]]
		table.clear(collection)
	end)
	local flag_3 = localPlayer:GetAttribute("Noclip") == true

	if flag_3 and flag == nil then
		flag = RunService.PreSimulation:Connect(passThrough)
	elseif not flag_3 and flag then
		flag:Disconnect()
		flag = nil
		putBack()
	end
end
v_1.start = start

return v_1
