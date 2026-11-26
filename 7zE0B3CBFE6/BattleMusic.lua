-- [[ game.StarterPlayer.StarterPlayerScripts.Client.BattleMusic ]]
-- Decompiled with x2125.xyz
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local SoundService = game:GetService("SoundService")
local TweenService = game:GetService("TweenService")
game:GetService("UserInputService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local SwordConfig = require(Shared.SwordConfig)
local Bosses = require(Shared.Bosses)
local ArenaLayout = require(Shared.ArenaLayout)
local Ghost = require(Shared.Ghost)
local TempleGate = require(Shared.TempleGate)
require(script.Parent.Keybinds)
local UIState = require(script.Parent.UIState)
local Sounds = SwordConfig.Sounds
local v_1 = {}
local random = Random.new()
local BattleMusic = nil
local Playing = false
local flag = 0
local entry = {}
local BossMusic = nil
local flag_2 = nil
local amount = 0
local amount_2 = 0

local function reshuffle() --[[ Line: 95 ]]
	--[[
	Upvalues:
		[1] = Sounds
		[2] = random
		[3] = flag
		[4] = entry
		[5] = amount_2
	--]]
	local entryTable = table.clone(Sounds.BattleMusic)
	local v_2, _

	for index = #entryTable, 2, -1 do
		v_2 = random:NextInteger(1, index)
		entryTable[index] = entryTable[v_2]
		entryTable[v_2] = entryTable[index]
	end

	if #entryTable > 1 and entryTable[1] == flag then
		entryTable[1] = entryTable[2]
		entryTable[2] = entryTable[1]
	end

	entry = entryTable
	amount_2 = 0
end

local function step(value: number) --[[ Line: 109 ]]
	--[[
	Upvalues:
		[1] = Sounds
		[2] = entry
		[3] = reshuffle
		[4] = amount_2
	--]]
	if #Sounds.BattleMusic == 0 then
		return nil
	end

	if #entry == 0 then
		reshuffle()
	end

	amount_2 = amount_2 + value

	if amount_2 > #entry then
		reshuffle()
		amount_2 = 1
	elseif amount_2 < 1 then
		amount_2 = 1
	end

	return entry[amount_2]
end

local function stop(param: number) --[[ Line: 126 ]]
	--[[
	Upvalues:
		[1] = BattleMusic
		[2] = TweenService
	--]]
	local BattleMusic_3 = BattleMusic
	BattleMusic = nil

	if BattleMusic_3 then
		local Completed = TweenService:Create(BattleMusic_3, TweenInfo.new(param), {
			["BattleMusic"] = 0
		})
		Completed.Completed:Once(function() --[[ Line: 131 ]]
			--[[
			Upvalues:
				[1] = BattleMusic_3
			--]]
			BattleMusic_3:Destroy()
		end)
		Completed:Play()
	end
end

local function startTrack(param_2: number?, param_3: number?) --[[ Line: 138 ]]
	--[[
	Upvalues:
		[1] = Sounds
		[2] = entry
		[3] = reshuffle
		[4] = amount_2
		[5] = flag
		[6] = UIState
		[7] = SoundService
		[8] = TweenService
		[9] = BattleMusic
		[10] = Playing
		[11] = startTrack
	--]]
	local param_4 = param_2 or 1
	local flag_3

	if #Sounds.BattleMusic == 0 then
		flag_3 = nil
	else
		if #entry == 0 then
			reshuffle()
		end

		amount_2 = amount_2 + param_4

		if amount_2 > #entry then
			reshuffle()
			amount_2 = 1
		elseif amount_2 < 1 then
			amount_2 = 1
		end

		flag_3 = entry[amount_2]
	end

	if flag_3 ~= nil then
		flag = flag_3
		local BattleMusic_2 = Instance.new("Sound")
		BattleMusic_2.Name = "BattleMusic"
		BattleMusic_2.SoundId = "rbxassetid://" .. flag_3
		BattleMusic_2.Looped = #Sounds.BattleMusic == 1
		BattleMusic_2.Volume = 0
		BattleMusic_2.SoundGroup = UIState.musicGroup()
		BattleMusic_2.Parent = SoundService
		BattleMusic_2:Play()
		TweenService:Create(BattleMusic_2, TweenInfo.new(param_3 or Sounds.BattleMusicFade), {
			["Create"] = nil,
			["Volume"] = Sounds.BattleMusicVolume
		}):Play()
		BattleMusic = BattleMusic_2
		BattleMusic_2.Ended:Once(function() --[[ Line: 154 ]]
			--[[
			Upvalues:
				[1] = BattleMusic
				[2] = BattleMusic_2
				[3] = Playing
				[4] = startTrack
			--]]
			if BattleMusic == BattleMusic_2 then
				BattleMusic = nil
				BattleMusic_2:Destroy()

				if Playing then
					startTrack()
				end
			end
		end)
		task.delay(20, function() --[[ Line: 164 ]]
			--[[
			Upvalues:
				[1] = BattleMusic
				[2] = BattleMusic_2
				[3] = Playing
				[4] = startTrack
			--]]
			if BattleMusic == BattleMusic_2 and not BattleMusic_2.IsLoaded then
				BattleMusic = nil
				BattleMusic_2:Destroy()

				if Playing then
					startTrack()
				end
			end
		end)
	end
end

local function bossTrack() --[[ Line: 177 ]]
	--[[
	Upvalues:
		[1] = Players
		[2] = Ghost
		[3] = ReplicatedStorage
		[4] = Bosses
		[5] = ArenaLayout
		[6] = Sounds
	--]]
	if Players.LocalPlayer:GetAttribute("GhostSealed") == true then
		return Ghost.fightTrack()
	else
		local BossEvent = ReplicatedStorage:GetAttribute("BossEvent")

		if type(BossEvent) ~= "string" then
			BossEvent = nil
		end

		local MusicVolume = Bosses.forEvent(BossEvent)

		if MusicVolume == nil or MusicVolume.Music == nil then
			return nil, 0
		else
			local v_3 = Players.LocalPlayer.Character

			if v_3 then
				v_3 = v_3:FindFirstChild("HumanoidRootPart")
			end

			if v_3 == nil or not (v_3:IsA("BasePart") and ArenaLayout.inBossZone(v_3.Position)) then
				return nil, 0
			else
				return MusicVolume.Music, MusicVolume.MusicVolume or Sounds.BattleMusicVolume
			end
		end
	end
end

local function stopBoss(param_5: number) --[[ Line: 195 ]]
	--[[
	Upvalues:
		[1] = BossMusic
		[2] = flag_2
		[3] = amount
		[4] = TweenService
	--]]
	flag_2 = nil
	amount = os.clock()

	if BossMusic then
		local Completed_2 = TweenService:Create(v_4, TweenInfo.new(param_5), {
			["step"] = 0
		})
		Completed_2.Completed:Once(function(flag_4) --[[ Line: 201 ]]
			--[[
			Upvalues:
				[1] = flag_2
				[2] = BossMusic
				[3] = v_4
			--]]
			if flag_4 == Enum.PlaybackState.Completed and (flag_2 == nil and BossMusic == v_4) then
				v_4:Pause()
			end
		end)
		Completed_2:Play()
	end
end

local function soundIdOf(flag_5) --[[ Line: 211 ]]
	if type(flag_5) == "string" then
		return flag_5
	else
		return "rbxassetid://" .. tostring(flag_5)
	end
end

local function startBoss(flag_6, param_6: number) --[[ Line: 215 ]]
	--[[
	Upvalues:
		[1] = BossMusic
		[2] = TweenService
		[3] = Sounds
		[4] = UIState
		[5] = SoundService
		[6] = flag_2
	--]]
	local v_u_4 = BossMusic

	if v_u_4 then
		local SoundId = v_u_4.SoundId
		local flag_7

		if type(flag_6) == "string" then
			flag_7 = flag_6
		else
			flag_7 = "rbxassetid://" .. tostring(flag_6)
		end

		if SoundId ~= flag_7 then
			local Completed_3 = TweenService:Create(v_u_4, TweenInfo.new(Sounds.BattleMusicFade), {
				["Create"] = 0
			})
			Completed_3.Completed:Once(function() --[[ Line: 221 ]]
				--[[
				Upvalues:
					[1] = v_u_4
				--]]
				v_u_4:Destroy()
			end)
			Completed_3:Play()
			v_u_4 = nil
		end
	end

	if v_u_4 == nil then
		v_u_4 = Instance.new("Sound")
		v_u_4.Name = "BossMusic"
		local flag_8

		if type(flag_6) == "string" then
			flag_8 = flag_6
		else
			flag_8 = "rbxassetid://" .. tostring(flag_6)
		end

		v_u_4.SoundId = flag_8
		v_u_4.Looped = true
		v_u_4.Volume = 0
		v_u_4.SoundGroup = UIState.musicGroup()
		v_u_4.Parent = SoundService
		v_u_4:Play()
	elseif not v_u_4.IsPlaying then
		v_u_4:Resume()
	end

	TweenService:Create(v_u_4, TweenInfo.new(Sounds.BattleMusicFade), {
		["Create"] = nil,
		["Volume"] = param_6
	}):Play()
	BossMusic = v_u_4
	flag_2 = flag_6
end

local function endBoss(param_7: number) --[[ Line: 246 ]]
	--[[
	Upvalues:
		[1] = BossMusic
		[2] = flag_2
		[3] = TweenService
	--]]
	local BossMusic_2 = BossMusic
	BossMusic = nil
	flag_2 = nil

	if BossMusic_2 then
		local Completed_4 = TweenService:Create(BossMusic_2, TweenInfo.new(param_7), {
			["BattleMusic"] = 0
		})
		Completed_4.Completed:Once(function() --[[ Line: 251 ]]
			--[[
			Upvalues:
				[1] = BossMusic_2
			--]]
			BossMusic_2:Destroy()
		end)
		Completed_4:Play()
	end
end

local TempleNightMusic_2 = nil
local flag_9 = false

local function inTempleUnbeaten() --[[ Line: 265 ]]
	--[[
	Upvalues:
		[1] = Players
		[2] = TempleGate
	--]]
	local localPlayer = Players.LocalPlayer

	if localPlayer:GetAttribute("GhostSealed") == true or localPlayer:GetAttribute("GhostBeaten") == true then
		return false
	end

	local v_5 = localPlayer.Character

	if v_5 then
		v_5 = v_5:FindFirstChild("HumanoidRootPart")
	end

	local flag_10 = v_5 ~= nil and v_5:IsA("BasePart")

	if flag_10 then
		flag_10 = TempleGate.inside(v_5.Position)
	end

	return flag_10
end

local function nightTrack(flag_11: boolean) --[[ Line: 275 ]]
	--[[
	Upvalues:
		[1] = Ghost
		[2] = inTempleUnbeaten
		[3] = flag_9
		[4] = TempleNightMusic_2
		[5] = UIState
		[6] = SoundService
		[7] = TweenService
	--]]
	local TempleNight = Ghost.TempleNight
	local flag_12 = Ghost.nightTrack()

	if flag_11 then
		if flag_12 == nil then
			flag_11 = false
		else
			flag_11 = inTempleUnbeaten()
		end
	end

	if flag_11 == flag_9 then
		return flag_11
	end

	flag_9 = flag_11
	local sound = TempleNightMusic_2

	if flag_11 then
		local v_6

		if sound == nil or sound.SoundId ~= flag_12 then
			if sound then
				sound:Destroy()
			end

			local TempleNightMusic = Instance.new("Sound")
			TempleNightMusic.Name = "TempleNightMusic"
			TempleNightMusic.SoundId = flag_12
			TempleNightMusic.Looped = true
			TempleNightMusic.Volume = 0
			TempleNightMusic.SoundGroup = UIState.musicGroup()
			TempleNightMusic.Parent = SoundService
			TempleNightMusic:Play()
			v_6 = TempleNightMusic
			TempleNightMusic_2 = TempleNightMusic
		else
			if sound.IsPlaying then
			else
				sound:Resume()
			end

			v_6 = sound
		end

		TweenService:Create(v_6, TweenInfo.new(TempleNight.Fade), {
			["Create"] = nil,
			["Volume"] = TempleNight.Volume
		}):Play()
	elseif sound then
		local Completed_5 = TweenService:Create(sound, TweenInfo.new(TempleNight.Fade), {
			["Create"] = 0
		})
		Completed_5.Completed:Once(function(flag_13) --[[ Line: 305 ]]
			--[[
			Upvalues:
				[1] = flag_9
				[2] = TempleNightMusic_2
				[3] = sound
			--]]
			if flag_13 == Enum.PlaybackState.Completed and (not flag_9 and TempleNightMusic_2 == sound) then
				sound:Pause()
			end
		end)
		Completed_5:Play()
	end

	return flag_11
end

local function update() --[[ Line: 318 ]]
	--[[
	Upvalues:
		[1] = UIState
		[2] = Sounds
		[3] = bossTrack
		[4] = ReplicatedStorage
		[5] = BossMusic
		[6] = endBoss
		[7] = flag_2
		[8] = startBoss
		[9] = stopBoss
		[10] = amount
		[11] = nightTrack
		[12] = Playing
		[13] = startTrack
		[14] = stop
	--]]
	local Playing_2 = UIState.Playing

	if Playing_2 then
		local v_7 = not UIState.InDojo
	end

	local Playing_3

	if Sounds.BattleMusicOn == false then
		Playing_3 = false
	else
		Playing_3 = Playing_2
	end

	local flag_14 = UIState.Settings.BossMusic ~= false
	local flag_15, amount_3

	if Playing_2 and flag_14 then
		flag_15, amount_3 = bossTrack()
	else
		flag_15 = nil
		amount_3 = 0
	end

	local BossMusic_3 = ReplicatedStorage:GetAttribute("BossAlive") == true and true or ReplicatedStorage:GetAttribute("GhostFight") == "On"

	if BossMusic and not BossMusic_3 then
		endBoss(Sounds.BossMusicEndFade or Sounds.BattleMusicFade)
	end

	if BossMusic_3 then
		BossMusic_3 = flag_15
	else
		BossMusic_3 = nil
	end

	if BossMusic_3 ~= flag_2 then
		if BossMusic_3 then
			startBoss(BossMusic_3, amount_3)
		else
			stopBoss(Sounds.BattleMusicFade)
		end
	end

	BossMusic_3 = BossMusic

	if BossMusic_3 and (flag_2 == nil and os.clock() - amount > (Sounds.BossMusicKeep or 0)) then
		BossMusic = nil
		BossMusic_3:Destroy()
	end

	BossMusic_3 = nightTrack(Playing_2 and flag_14)

	if Playing_3 then
		if flag_15 == nil then
			Playing_3 = not BossMusic_3
		else
			Playing_3 = false
		end
	end

	if Playing_3 == Playing then
		return
	else
		Playing = Playing_3

		if Playing_3 then
			startTrack()
		else
			stop(Sounds.BattleMusicFade)
		end
	end
end

local function start() --[[ Line: 357 ]]
	--[[
	Upvalues:
		[1] = RunService
		[2] = update
	--]]
	RunService.Heartbeat:Connect(update)
end
v_1.start = start

return v_1
