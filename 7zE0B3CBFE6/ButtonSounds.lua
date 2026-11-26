-- [[ game.StarterPlayer.StarterPlayerScripts.Client.ButtonSounds ]]
-- Decompiled with x2125.xyz
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local SoundService = game:GetService("SoundService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local SwordConfig = require(Shared.SwordConfig)
local Sounds = require(script.Parent.Sounds)
local UIState = require(script.Parent.UIState)
local Sounds_2 = SwordConfig.Sounds
local keepLoadedTable = {}
local value = 0
local entry = {}
local ButtonSoundsLoaded = nil

local function keepLoaded(self) --[[ Line: 43 ]]
	--[[
	Upvalues:
		[1] = ButtonSoundsLoaded
		[2] = SoundService
		[3] = entry
	--]]
	if ButtonSoundsLoaded == nil then
		local ButtonSoundsLoaded_2 = Instance.new("Folder")
		ButtonSoundsLoaded_2.Name = "ButtonSoundsLoaded"
		ButtonSoundsLoaded_2.Parent = SoundService
		ButtonSoundsLoaded = ButtonSoundsLoaded_2
	end

	for index, collection in self do
		if collection == 0 or entry[collection] ~= nil then
			continue
		end

		local sound = Instance.new("Sound")
		sound.Name = tostring(collection)
		sound.SoundId = "rbxassetid://" .. collection
		sound.Parent = ButtonSoundsLoaded_2
		entry[collection] = sound
	end
end
keepLoadedTable.keepLoaded = keepLoaded

local function hover() --[[ Line: 62 ]]
	--[[
	Upvalues:
		[1] = value
		[2] = Sounds
		[3] = Sounds_2
	--]]
	local value_2 = os.clock()

	if value_2 - value >= 0.06 then
		value = value_2
		Sounds.flat(Sounds_2.UIHover, Sounds_2.UIVolume * 0.7, 0.05)
	end
end

local function click() --[[ Line: 71 ]]
	--[[
	Upvalues:
		[1] = Sounds
		[2] = Sounds_2
	--]]
	Sounds.flat(Sounds_2.UIClick, Sounds_2.UIVolume, 0.05)
end

local function hook(SelectionGained: userdata) --[[ Line: 75 ]]
	--[[
	Upvalues:
		[1] = UIState
		[2] = value
		[3] = Sounds
		[4] = Sounds_2
	--]]
	if SelectionGained:IsA("GuiButton") then
		SelectionGained.MouseEnter:Connect(function() --[[ Line: 80 ]]
			--[[
			Upvalues:
				[1] = UIState
				[2] = SelectionGained
				[3] = value
				[4] = Sounds
				[5] = Sounds_2
			--]]
			if UIState.ShowCursor and not SelectionGained:GetAttribute("Quiet") then
				local value_3 = os.clock()

				if value_3 - value < 0.06 then
					return
				end

				value = value_3
				Sounds.flat(Sounds_2.UIHover, Sounds_2.UIVolume * 0.7, 0.05)
			end
		end)
		SelectionGained.SelectionGained:Connect(function() --[[ Line: 85 ]]
			--[[
			Upvalues:
				[1] = SelectionGained
				[2] = value
				[3] = Sounds
				[4] = Sounds_2
			--]]
			if not SelectionGained:GetAttribute("Quiet") then
				local value_4 = os.clock()

				if value_4 - value < 0.06 then
					return
				end

				value = value_4
				Sounds.flat(Sounds_2.UIHover, Sounds_2.UIVolume * 0.7, 0.05)
			end
		end)
		SelectionGained.InputBegan:Connect(function(input: userdata) --[[ Line: 92 ]]
			--[[
			Upvalues:
				[1] = Sounds_2
				[2] = SelectionGained
				[3] = Sounds
			--]]
			local flag = input.UserInputType == Enum.UserInputType.MouseButton1 and true or input.UserInputType == Enum.UserInputType.Touch

			if Sounds_2.UIClickOnPress and (flag and not SelectionGained:GetAttribute("Quiet")) then
				Sounds.flat(Sounds_2.UIClick, Sounds_2.UIVolume, 0.05)
			end
		end)
		SelectionGained.Activated:Connect(function(UserInputType: userdata?) --[[ Line: 98 ]]
			--[[
			Upvalues:
				[1] = Sounds_2
				[2] = SelectionGained
				[3] = Sounds
			--]]
			local flag_2

			if UserInputType == nil then
				flag_2 = false
			else
				flag_2 = UserInputType.UserInputType == Enum.UserInputType.MouseButton1 and true or UserInputType.UserInputType == Enum.UserInputType.Touch
			end

			if not (Sounds_2.UIClickOnPress and flag_2) then
				if not SelectionGained:GetAttribute("Quiet") then
					Sounds.flat(Sounds_2.UIClick, Sounds_2.UIVolume, 0.05)
				end
			end
		end)
	end
end

local function start() --[[ Line: 109 ]]
	--[[
	Upvalues:
		[1] = keepLoadedTable
		[2] = Sounds_2
		[3] = Players
		[4] = hook
	--]]
	keepLoadedTable.keepLoaded(Sounds_2.UIHover)
	keepLoadedTable.keepLoaded(Sounds_2.UIClick)
	task.spawn(function() --[[ Line: 112 ]]
		--[[
		Upvalues:
			[1] = Players
			[2] = hook
		--]]
		local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
		PlayerGui.DescendantAdded:Connect(hook)

		for index_2, entry_2 in PlayerGui:GetDescendants() do
			hook(entry_2)
		end
	end)
end
keepLoadedTable.start = start

return keepLoadedTable
