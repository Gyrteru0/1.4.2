-- [[ game.StarterPlayer.StarterPlayerScripts.Client.BossSeal ]]
-- Decompiled with x2125.xyz
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local ArenaLayout = require(Shared.ArenaLayout)
local Lang = require(Shared.Lang)
local Quests = require(Shared.Quests)
local Hud = require(script.Parent.Hud)
local Language = require(script.Parent.Language)
local mark = Lang.mark
local t = Language.t
local capturedVar_u_1 = mark("The mist seals the way out: defeat the boss, or fall.")
local capturedVar_u_2 = mark("The seal is broken: the way out is open.")
local color = Color3.fromRGB(150, 70, 235)
local localPlayer = Players.LocalPlayer
local v_3 = {}
local BossSeal = nil

local function close() --[[ Line: 43 ]]
	--[[
	Upvalues:
		[1] = BossSeal
		[2] = ArenaLayout
		[3] = Quests
		[4] = ReplicatedStorage
		[5] = color
		[6] = Hud
		[7] = t
		[8] = capturedVar_u_1
	--]]
	if not BossSeal then
		local Boss = ArenaLayout.Boss
		local Colour = Quests.seasonal((ReplicatedStorage:GetAttribute("BossEvent")))
		local BossSeal_2 = Instance.new("Part")
		BossSeal_2.Name = "BossSeal"
		BossSeal_2.Anchored = true
		BossSeal_2.CanCollide = true
		BossSeal_2.CanQuery = false
		BossSeal_2.CanTouch = false
		BossSeal_2.CastShadow = false
		BossSeal_2.Material = Enum.Material.ForceField

		if Colour and Colour.Colour then
			local v_6 = Colour.Colour
		else
			local v_6 = color
		end

		BossSeal_2.Color = v_6
		BossSeal_2.Transparency = 0.2
		local v_6 = Boss.Way.Half * 2 + 2
		BossSeal_2.Size = Vector3.new(v_6, 30, 1)
		BossSeal_2.CFrame = CFrame.new(Boss.Centre.X, 15, Boss.GateZ)
		BossSeal_2.Parent = workspace
		BossSeal = BossSeal_2
		Hud.notice(t(capturedVar_u_1), 4)
	end
end

local function open(flag: boolean) --[[ Line: 66 ]]
	--[[
	Upvalues:
		[1] = BossSeal
		[2] = Hud
		[3] = t
		[4] = capturedVar_u_2
	--]]
	local BossSeal_3 = BossSeal
	BossSeal = nil

	if BossSeal_3 then
		BossSeal_3:Destroy()

		if flag then
			Hud.notice(t(capturedVar_u_2), 3)
		end
	end
end

local function refresh() --[[ Line: 77 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = close
		[3] = BossSeal
		[4] = Hud
		[5] = t
		[6] = capturedVar_u_2
	--]]
	if localPlayer:GetAttribute("BossSealed") == true then
		close()
	else
		local v_7 = localPlayer.Character

		if v_7 then
			v_7 = v_7:FindFirstChildOfClass("Humanoid")
		end

		local flag_2

		if v_7 == nil then
			flag_2 = false
		else
			flag_2 = v_7.Health > 0
		end

		v_7 = BossSeal
		BossSeal = nil

		if v_7 then
			v_7:Destroy()

			if flag_2 then
				Hud.notice(t(capturedVar_u_2), 3)
			end
		end
	end
end

local function start() --[[ Line: 89 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = refresh
		[3] = close
		[4] = BossSeal
		[5] = Hud
		[6] = t
		[7] = capturedVar_u_2
	--]]
	localPlayer:GetAttributeChangedSignal("BossSealed"):Connect(refresh)

	if localPlayer:GetAttribute("BossSealed") == true then
		close()
	else
		local v_8 = localPlayer.Character

		if v_8 then
			v_8 = v_8:FindFirstChildOfClass("Humanoid")
		end

		local flag_3

		if v_8 == nil then
			flag_3 = false
		else
			flag_3 = v_8.Health > 0
		end

		v_8 = BossSeal
		BossSeal = nil

		if v_8 then
			v_8:Destroy()

			if flag_3 then
				Hud.notice(t(capturedVar_u_2), 3)
			end
		end
	end
end
v_3.start = start

return v_3
