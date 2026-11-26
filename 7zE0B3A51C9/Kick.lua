-- [[ game.StarterPlayer.StarterPlayerScripts.Client.Kick ]]
-- Decompiled with x2125.xyz
local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Body = require(Shared.Body)
local DojoLayout = require(Shared.DojoLayout)
local Fighting = require(Shared.Fighting)
local SwordConfig = require(Shared.SwordConfig)
local Blood = require(script.Parent.Blood)
local Keybinds = require(script.Parent.Keybinds)
local RemotePoses = require(script.Parent.RemotePoses)
local SwordController = require(script.Parent.SwordController)
local UIState = require(script.Parent.UIState)
local Kick = SwordConfig.Kick
local collection = { "SpawnProtectedUntil", "DuelHoldUntil", "DuelGuardUntil" }
local localPlayer = Players.LocalPlayer
local startedTable = {}
local Kick_2 = nil
local amount = (-1 / 0)
local entry = setmetatable({}, {
	["Name"] = "k"
})
local collectionTable = {}
local collectionState = {}
local random = Random.new()

local function rootOf(param: userdata) --[[ Line: 91 ]]
	return param:FindFirstChild("HumanoidRootPart")
end

local function smooth(value: number) --[[ Line: 95 ]]
	return value * value * (3 - value * 2)
end

local function onStarted(self: (...any) -> ...any) --[[ Line: 100 ]]
	--[[
	Upvalues:
		[1] = collectionTable
	--]]
	table.insert(collectionTable, self)
end
startedTable.onStarted = onStarted

local function onLanded(self_2: (...any) -> ...any) --[[ Line: 106 ]]
	--[[
	Upvalues:
		[1] = collectionState
	--]]
	table.insert(collectionState, self_2)
end
startedTable.onLanded = onLanded

local function shove(X: vector, value_2: number, value_3: number, flag: number) --[[ Line: 112 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = RunService
	--]]
	local v_1 = localPlayer.Character
	local v_u_2

	if v_1 then
		v_u_2 = v_1:FindFirstChildOfClass("Humanoid")
	else
		v_u_2 = v_1
	end

	if v_1 then
		v_1 = v_1:FindFirstChild("HumanoidRootPart")
	end

	local v_3

	if v_1 then
		v_3 = v_1:FindFirstChild("RootAttachment")
	else
		v_3 = v_1
	end

	local vector3 = Vector3.new(X.X, 0, X.Z)

	if v_u_2 ~= nil and (v_1 ~= nil and (v_3 ~= nil and (v_u_2.Health > 0 and vector3.Magnitude >= 0.01))) then
		if flag > 0 then
			v_1.AssemblyLinearVelocity = Vector3.new(v_1.AssemblyLinearVelocity.X, flag, v_1.AssemblyLinearVelocity.Z)
		end

		local KickShove = Instance.new("LinearVelocity")
		KickShove.Name = "KickShove"
		KickShove.Attachment0 = v_3
		KickShove.RelativeTo = Enum.ActuatorRelativeTo.World
		KickShove.ForceLimitMode = Enum.ForceLimitMode.PerAxis
		KickShove.MaxAxesForce = Vector3.new(100000, 0, 100000)
		KickShove.VectorVelocity = vector3.Unit * value_2
		KickShove.Parent = v_1
		local value_4 = os.clock()
		local capturedVar_u_4 = nil
		capturedVar_u_4 = RunService.Heartbeat:Connect(function() --[[ Line: 135 ]]
			--[[
			Upvalues:
				[1] = value_4
				[2] = value_3
				[3] = KickShove
				[4] = v_u_2
				[5] = capturedVar_u_4
				[6] = v_2
				[7] = value_2
			--]]
			local value_5 = (os.clock() - value_4) / value_3

			if value_5 >= 1 or (KickShove.Parent == nil or v_u_2.Health <= 0) then
				capturedVar_u_4:Disconnect()
				KickShove:Destroy()
			else
				KickShove.VectorVelocity = v_2 * value_2 * (1 - value_5)
			end
		end)
	end
end

local function launchLimbs(Parent: userdata) --[[ Line: 148 ]]
	--[[
	Upvalues:
		[1] = Blood
		[2] = Body
		[3] = Kick
		[4] = random
	--]]
	local HumanoidRootPart = Parent:FindFirstChild("HumanoidRootPart")

	if HumanoidRootPart == nil or Parent.Parent == nil then
		return nil
	end

	local cframe = HumanoidRootPart.CFrame
	local vector3_2 = Vector3.new(cframe.LookVector.X, 0, cframe.LookVector.Z)

	if vector3_2.Magnitude < 0.01 then
		return nil
	end

	local Unit = vector3_2.Unit

	for index, Anchored in Blood.folder():GetChildren() do
		if Anchored.Name ~= "CutLimb" or (not Anchored:IsA("BasePart") or (Anchored.Anchored or not Body.kickReaches(cframe, Anchored.Position, Kick.BodyReach, Kick.Angle))) then
			continue
		end

		local v_5 = Anchored.Position.X - cframe.Position.X
		local v_6 = Anchored.Position.Z - cframe.Position.Z
		local vector3_3 = Vector3.new(v_5, 0, v_6)
		local Unit_2 = (Unit + (vector3_3.Magnitude <= 0.1 and Vector3.new(0, 0, 0) or vector3_3.Unit * 0.35)).Unit
		local value_6 = Unit_2 * Kick.BodySpeed
		Anchored.AssemblyLinearVelocity = value_6 + Vector3.new(0, Kick.BodyLift, 0)
		Anchored.AssemblyAngularVelocity = random:NextUnitVector() * Kick.BodySpin
		Blood.spray(Anchored.Position, Unit_2 + Vector3.new(0, 0.6, 0), 5, 9)
		local vector3_4 = vector3_2 or Anchored.Position
	end

	return nil
end

local function serverAhead() --[[ Line: 182 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = RemotePoses
	--]]
	local GetNetworkPing, value_12 = pcall(localPlayer.GetNetworkPing, localPlayer)
	return (RemotePoses.viewDelay() or 0.15) + ((not GetNetworkPing or (type(value_12) ~= "number" or value_12 ~= value_12)) and 0.1 or math.max(value_12, 0) / 2)
end

local function kickable(flag_2, flag_3: userdata, flag_4: number) --[[ Line: 192 ]]
	--[[
	Upvalues:
		[1] = Fighting
		[2] = collection
		[3] = Players
	--]]
	local humanoid = flag_3:FindFirstChildOfClass("Humanoid")

	if humanoid == nil or (humanoid.Health <= 0 or not Fighting.canKick(flag_2, Fighting.cached(flag_3))) then
		return false
	end

	for index_2, collection_2 in collection do
		humanoid = flag_3:GetAttribute(collection_2)

		if type(humanoid) ~= "number" or flag_4 >= humanoid then
			continue
		end

		return false
	end

	humanoid = Players:GetPlayerFromCharacter(flag_3)

	if humanoid then
		local v_8 = humanoid:GetAttribute("GodMode") == true
	end

	return not humanoid
end

local function livingInReach(flag_5: userdata, position: userdata) --[[ Line: 212 ]]
	--[[
	Upvalues:
		[1] = DojoLayout
		[2] = Fighting
		[3] = localPlayer
		[4] = RemotePoses
		[5] = CollectionService
		[6] = kickable
		[7] = Kick
		[8] = Body
	--]]
	if DojoLayout.inDojo(position.Position) then
		return nil
	end

	local flag_6 = Fighting.of(flag_5)
	local flag_7 = workspace:GetServerTimeNow()
	local localPlayer_2 = localPlayer
	local v_9, HumanoidRootPart_2 = pcall(localPlayer.GetNetworkPing, localPlayer_2)
	localPlayer_2 = (RemotePoses.viewDelay() or 0.15) + ((not v_9 or (type(HumanoidRootPart_2) ~= "number" or HumanoidRootPart_2 ~= HumanoidRootPart_2)) and 0.1 or math.max(HumanoidRootPart_2, 0) / 2)

	for index_3, entry_2 in CollectionService:GetTagged("Fighter") do
		if entry_2 == flag_5 or not (entry_2:IsA("Model") and (entry_2:IsDescendantOf(workspace) and kickable(flag_6, entry_2, flag_7))) then
			continue
		end

		HumanoidRootPart_2 = entry_2:FindFirstChild("HumanoidRootPart")

		if HumanoidRootPart_2 ~= nil then
			local AssemblyLinearVelocity = HumanoidRootPart_2.AssemblyLinearVelocity
			local vector3_5 = Vector3.new(AssemblyLinearVelocity.X, 0, AssemblyLinearVelocity.Z)

			for index_4, entry_3 in Kick.LookBack do
				local flag_8, v_10 = Body.kickReaches(position, HumanoidRootPart_2.Position + vector3_5 * (localPlayer_2 - entry_3), Kick.Range + Kick.RangeSlack, Kick.Angle)

				if not flag_8 or v_9 ~= nil and v_10 >= v_9 then
					continue
				end

				v_9 = v_10
			end
		end
	end

	return nil
end

local function deadInReach(flag_9: userdata, flag_10: userdata) --[[ Line: 245 ]]
	--[[
	Upvalues:
		[1] = CollectionService
		[2] = Body
		[3] = Kick
	--]]
	for index_5, entry_4 in CollectionService:GetTagged("Fighter") do
		if entry_4 == flag_9 or not entry_4:IsDescendantOf(workspace) then
			continue
		end

		local humanoid_2 = entry_4:FindFirstChildOfClass("Humanoid")

		if humanoid_2 ~= nil and humanoid_2.Health <= 0 then
			for index_6, Transparency in entry_4:GetChildren() do
				if not Transparency:IsA("BasePart") or (Transparency.Name == "HumanoidRootPart" or (Transparency.Name == "HalfCollider" or Transparency.Transparency >= 1 and (Transparency.Name ~= "LowerTorso" and Transparency.Name ~= "HeadTop"))) or not Body.kickReaches(flag_10, Transparency.Position, Kick.BodyReach, Kick.Angle) then
					continue
				end

				return Transparency.Position
			end
		end
	end

	return nil
end

local function melonInReach(param_2: userdata) --[[ Line: 271 ]]
	--[[
	Upvalues:
		[1] = CollectionService
		[2] = Body
		[3] = Kick
	--]]
	local flag_11 = (1 / 0)

	for index_7, PrimaryPart in CollectionService:GetTagged("Watermelon") do
		local PrimaryPart_2

		if PrimaryPart:IsA("Model") then
			PrimaryPart_2 = PrimaryPart.PrimaryPart
		else
			PrimaryPart_2 = nil
		end

		if PrimaryPart_2 == nil or (PrimaryPart:GetAttribute("Gone") or PrimaryPart:GetAttribute("Kicked")) then
			continue
		end

		local flag_12, v_11 = Body.kickReaches(param_2, PrimaryPart_2.Position, Kick.BodyReach, Kick.Angle)

		if flag_12 and v_11 < flag_11 then
			local position_2 = PrimaryPart_2.Position
			flag_11 = v_11
		end
	end

	return nil
end

local function guess(param_3: userdata, position_3: userdata) --[[ Line: 288 ]]
	--[[
	Upvalues:
		[1] = SwordController
		[2] = livingInReach
		[3] = deadInReach
		[4] = DojoLayout
		[5] = melonInReach
	--]]
	local cframe_2 = position_3.CFrame
	local vector3_6 = Vector3.new(cframe_2.LookVector.X, 0, cframe_2.LookVector.Z)
	local v_12 = param_3:FindFirstChildOfClass("Humanoid")

	if v_12 == nil or (v_12.Health <= 0 or (SwordController.isStaggered() or vector3_6.Magnitude < 0.01)) then
		return {
			["Disconnect"] = false,
			["VectorVelocity"] = false,
			["Character"] = nil,
			["At"] = cframe_2.Position
		}
	end

	v_12 = vector3_6.Unit
	vector3_6 = livingInReach(param_3, cframe_2)

	if not vector3_6 then
		local flag_13 = deadInReach(param_3, cframe_2)

		if not flag_13 then
			if DojoLayout.inDojo(cframe_2.Position) then
				flag_13 = melonInReach(cframe_2)
			else
				flag_13 = nil
			end
		end

		return flag_13 and {
			["Disconnect"] = true,
			["VectorVelocity"] = true,
			["Character"] = nil,
			["At"] = flag_13
		} or {
			["Disconnect"] = true,
			["VectorVelocity"] = false,
			["Character"] = nil,
			["At"] = cframe_2.Position + v_12 * 2 - Vector3.new(0, 1, 0)
		}
	end

	local state_table = {
		["Disconnect"] = true,
		["VectorVelocity"] = true,
		["Character"] = nil
	}
	local value_7 = vector3_6 - 0.5
	state_table.At = cframe_2.Position + v_12 * math.max(value_7, 0.5) - Vector3.new(0, 0.6, 0)
	return state_table
end

local function land(flag_14: userdata) --[[ Line: 310 ]]
	--[[
	Upvalues:
		[1] = launchLimbs
		[2] = localPlayer
		[3] = guess
		[4] = collectionState
	--]]
	local stateTableState = {
		nil,
		["HumanoidRootPart"] = nil,
		["Launched"] = launchLimbs(flag_14)
	}
	local HumanoidRootPart_3 = flag_14:FindFirstChild("HumanoidRootPart")

	if HumanoidRootPart_3 and flag_14 == localPlayer.Character then
		stateTableState.Guess = guess(flag_14, HumanoidRootPart_3)
	end

	for index_8, collection_3 in collectionState do
		task.spawn(collection_3, flag_14, stateTableState)
	end
end

local function started(self_3: userdata, param_4: string) --[[ Line: 322 ]]
	--[[
	Upvalues:
		[1] = entry
		[2] = UIState
		[3] = Kick
		[4] = land
		[5] = collectionTable
	--]]
	entry[self_3] = {
		nil,
		["HumanoidRootPart"] = nil,
		["Leg"] = param_4,
		["Start"] = UIState.now()
	}
	task.delay(Kick.HitAt, land, self_3)
	local HumanoidRootPart_4 = self_3:FindFirstChild("HumanoidRootPart")

	if HumanoidRootPart_4 then
		for index_9, collection_4 in collectionTable do
			task.spawn(collection_4, self_3, HumanoidRootPart_4.Position)
		end
	end
end
startedTable.started = started

local function legPose(self_4: userdata) --[[ Line: 337 ]]
	--[[
	Upvalues:
		[1] = entry
		[2] = UIState
		[3] = Kick
	--]]
	local Start = entry[self_4]

	if Start == nil then
		return nil, 0, 0, 0
	end

	local value_8 = UIState.now() - Start.Start

	if value_8 < 0 or Kick.Duration <= value_8 then
		entry[self_4] = nil
		return nil, 0, 0, 0
	end

	local WindUp = Kick.WindUp
	local value_9 = Kick.HitAt + Kick.Hold
	local Lift, amount_2

	if value_8 < WindUp then
		Lift = value_8 / WindUp
		amount_2 = Lift * Lift * (3 - Lift * 2)
		Lift = -Kick.Draw * amount_2
	elseif value_8 < v_4 then
		local value_10 = (value_8 - WindUp) / (v_4 - WindUp)
		Lift = -Kick.Draw + (Kick.Lift + Kick.Draw) * (1 - (1 - value_10) * (1 - value_10))
		amount_2 = 1
	elseif value_8 < value_9 then
		Lift = Kick.Lift
		amount_2 = 1
	else
		local value_10 = (value_8 - value_9) / (Kick.Duration - value_9)
		value_9 = value_10 * value_10 * (3 - value_10 * 2)
		Lift = Kick.Lift * (1 - value_9)
		amount_2 = 1 - value_9
	end

	local value_10 = Lift / Kick.Lift
	value_8 = Kick.Lean * math.clamp(value_10, 0, 1)
	return Start.Leg, Lift, amount_2, value_8
end
startedTable.legPose = legPose

local function weakened(param_5: userdata) --[[ Line: 368 ]]
	local PoiseBrokenUntil = param_5:GetAttribute("PoiseBrokenUntil")
	local flag_15

	if type(PoiseBrokenUntil) == "number" then
		flag_15 = workspace:GetServerTimeNow() < PoiseBrokenUntil
	else
		flag_15 = false
	end

	return flag_15
end

local function kickNow() --[[ Line: 377 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = UIState
		[3] = SwordController
		[4] = amount
		[5] = Kick
		[6] = entry
		[7] = Fighting
		[8] = Body
	--]]
	local character = localPlayer.Character
	local v_13

	if character then
		v_13 = character:FindFirstChildOfClass("Humanoid")
	else
		v_13 = character
	end

	if character == nil or (v_13 == nil or (character:FindFirstChild("HumanoidRootPart") == nil or (v_13.Health <= 0 or UIState.inputBlocked()))) then
		return nil
	elseif SwordController.isStaggered() or (os.clock() - amount < Kick.Cooldown or entry[character]) then
		return nil
	else
		v_13 = character:GetAttribute("PoiseBrokenUntil")
		local v_14

		if type(v_13) == "number" then
			v_14 = workspace:GetServerTimeNow() < v_13
		else
			v_14 = false
		end

		if v_14 then
			return nil
		else
			v_14 = character:GetAttribute("DuelHoldUntil")

			if type(v_14) == "number" and workspace:GetServerTimeNow() < v_14 then
				return nil
			else
				v_14 = character:GetAttribute("DuelGuardUntil")

				if type(v_14) == "number" and workspace:GetServerTimeNow() < v_14 then
					return nil
				elseif Fighting.calmWait(localPlayer) > 0 then
					return nil
				elseif localPlayer:GetAttribute("Harmless") == true then
					return nil
				elseif Fighting.kickBanned(character:FindFirstChild("HumanoidRootPart").Position) then
					return nil
				else
					return Body.kickingLeg(Body.readCuts(character))
				end
			end
		end
	end
end

local function canKick() --[[ Line: 409 ]]
	--[[
	Upvalues:
		[1] = kickNow
	--]]
	return kickNow() ~= nil
end
startedTable.canKick = canKick

local function tryKick() --[[ Line: 414 ]]
	--[[
	Upvalues:
		[1] = kickNow
		[2] = localPlayer
		[3] = amount
		[4] = startedTable
		[5] = shove
		[6] = Kick
		[7] = Kick_2
	--]]
	local flag_16 = kickNow()

	if flag_16 == nil then
		return false
	end

	local character_2 = localPlayer.Character
	local HumanoidRootPart_5 = character_2:FindFirstChild("HumanoidRootPart")
	amount = os.clock()
	startedTable.started(character_2, flag_16)
	shove(HumanoidRootPart_5.CFrame.LookVector, Kick.Lunge, Kick.HitAt, 0)

	if Kick_2 then
		Kick_2:FireServer()
	end

	return true
end
startedTable.tryKick = tryKick

local function shoved(self_5: vector, value_11: number?) --[[ Line: 433 ]]
	--[[
	Upvalues:
		[1] = shove
		[2] = Kick
	--]]
	shove(self_5, Kick.Push * (value_11 or 1), Kick.PushTime, Kick.Hop)
end
startedTable.shoved = shoved

local function thrown(self_6: vector, param_6: number, param_7: number, param_8: number) --[[ Line: 440 ]]
	--[[
	Upvalues:
		[1] = shove
	--]]
	shove(self_6, param_6, param_7, param_8)
end
startedTable.thrown = thrown

local function start() --[[ Line: 444 ]]
	--[[
	Upvalues:
		[1] = RunService
		[2] = startedTable
		[3] = ReplicatedStorage
		[4] = Kick_2
		[5] = UserInputService
		[6] = Keybinds
	--]]
	if RunService:IsStudio() then
		local StudioKickInput = Instance.new("BindableFunction")
		StudioKickInput.Name = "StudioKickInput"

		local function OnInvoke() --[[ Line: 448 ]]
			--[[
			Upvalues:
				[1] = startedTable
			--]]
			return startedTable.tryKick()
		end
		StudioKickInput.OnInvoke = OnInvoke

		StudioKickInput.Parent = ReplicatedStorage
	end

	task.spawn(function() --[[ Line: 453 ]]
		--[[
		Upvalues:
			[1] = ReplicatedStorage
			[2] = Kick_2
		--]]
		Kick_2 = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Kick")
	end)
	UserInputService.InputBegan:Connect(function(input, flag_17) --[[ Line: 457 ]]
		--[[
		Upvalues:
			[1] = Keybinds
			[2] = startedTable
		--]]
		if not Keybinds.handled(input, flag_17) then
			if Keybinds.is(input, "Kick") then
				startedTable.tryKick()
			end
		end
	end)
end
startedTable.start = start

return startedTable
