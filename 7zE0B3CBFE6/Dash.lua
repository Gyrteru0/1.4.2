-- [[ game.StarterPlayer.StarterPlayerScripts.Client.Dash ]]
-- Decompiled with x2125.xyz
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local SwordConfig = require(Shared.SwordConfig)
local Body = require(Shared.Body)
local Blood = require(script.Parent.Blood)
local Sounds = require(script.Parent.Sounds)
local CameraLock = require(script.Parent.CameraLock)
local Keybinds = require(script.Parent.Keybinds)
local SwordController = require(script.Parent.SwordController)
local UIState = require(script.Parent.UIState)
local WalkEase = require(script.Parent.WalkEase)
local Dash = SwordConfig.Dash
local color = Color3.fromRGB(236, 238, 242)
local localPlayer = Players.LocalPlayer
local canDashTable = {}
local Dash_2 = nil
local amount = 0
local amount_2 = (-1 / 0)

local function ready() --[[ Line: 71 ]]
	--[[
	Upvalues:
		[1] = amount
		[2] = amount_2
		[3] = localPlayer
	--]]
	if amount > 0 and os.clock() - amount_2 > 1 then
		amount = 0
	end

	local v_1 = localPlayer.Character

	if v_1 then
		v_1 = v_1:GetAttribute("DashCharges")
	end

	local v_2 = (type(v_1) ~= "number" and 0 or v_1) - amount
	return math.max(0, v_2)
end
canDashTable.ready = ready

local function puff(self: vector, value: vector) --[[ Line: 81 ]]
	--[[
	Upvalues:
		[1] = Blood
		[2] = color
	--]]
	local v_3 = self - Vector3.new(0, 2.7, 0)
	local state_table = {
		["Character"] = nil,
		["DashCharges"] = 0.3,
		["type"] = 0.45,
		["math"] = 0.15,
		["ready"] = false,
		["Color"] = color
	}
	Blood.spray(v_3, -value + Vector3.new(0, 0.4, 0), 9, 7, state_table)
end
canDashTable.puff = puff

local function push(param: userdata, humanoid: userdata, value_2: vector, value_3: number, value_4: number) --[[ Line: 92 ]]
	--[[
	Upvalues:
		[1] = RunService
	--]]
	local RootAttachment = param:FindFirstChild("RootAttachment")

	if RootAttachment ~= nil then
		local DashPush = Instance.new("LinearVelocity")
		DashPush.Name = "DashPush"
		DashPush.Attachment0 = RootAttachment
		DashPush.RelativeTo = Enum.ActuatorRelativeTo.World
		DashPush.ForceLimitMode = Enum.ForceLimitMode.PerAxis
		DashPush.MaxAxesForce = Vector3.new(100000, 0, 100000)
		DashPush.VectorVelocity = value_2 * value_3
		DashPush.Parent = param
		local value_5 = os.clock()
		local capturedVar_u_4 = nil
		capturedVar_u_4 = RunService.Heartbeat:Connect(function() --[[ Line: 107 ]]
			--[[
			Upvalues:
				[1] = value_5
				[2] = value_4
				[3] = DashPush
				[4] = humanoid
				[5] = capturedVar_u_4
				[6] = value_2
				[7] = value_3
			--]]
			local value_6 = (os.clock() - value_5) / value_4

			if value_6 >= 1 or (DashPush.Parent == nil or humanoid.Health <= 0) then
				capturedVar_u_4:Disconnect()
				DashPush:Destroy()
			else
				local v_5 = value_2 * value_3

				if value_6 > 0.65 then
					local X = humanoid.MoveDirection * humanoid.WalkSpeed
					local v_6 = (value_6 - 0.65) / 0.35
					v_5 = v_5:Lerp(Vector3.new(X.X, 0, X.Z), v_6)
				end

				DashPush.VectorVelocity = v_5
			end
		end)
	end
end

local function canDash() --[[ Line: 127 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = UIState
		[3] = SwordController
		[4] = amount_2
		[5] = Dash
		[6] = canDashTable
	--]]
	local character = localPlayer.Character
	local v_7

	if character then
		v_7 = character:FindFirstChildOfClass("Humanoid")
	else
		v_7 = character
	end

	if character == nil or (v_7 == nil or (character:FindFirstChild("HumanoidRootPart") == nil or (v_7.Health <= 0 or UIState.inputBlocked()))) then
		return false
	end

	if localPlayer:GetAttribute("Fly") == true then
		return false
	end

	if SwordController.isStaggered() or (os.clock() - amount_2 < Dash.MinGap or canDashTable.ready() < 1) then
		return false
	end

	if character:GetAttribute("Cut_RightLeg") == nil then
		v_7 = false
	else
		v_7 = character:GetAttribute("Cut_LeftLeg") ~= nil
	end

	return not v_7
end
canDashTable.canDash = canDash

local function defaultWay(position: userdata) --[[ Line: 149 ]]
	--[[
	Upvalues:
		[1] = UIState
	--]]
	local LookVector = position.CFrame.LookVector

	if UIState.Settings.DefaultDash ~= "Forward" then
		local v_8 = -LookVector
	end

	return Vector3.new(LookVector.X, 0, LookVector.Z)
end

local function tryDash(self_2: vector?) --[[ Line: 156 ]]
	--[[
	Upvalues:
		[1] = canDashTable
		[2] = localPlayer
		[3] = WalkEase
		[4] = UIState
		[5] = SwordConfig
		[6] = SwordController
		[7] = Body
		[8] = Dash
		[9] = amount_2
		[10] = amount
		[11] = CameraLock
		[12] = push
		[13] = Sounds
		[14] = Dash_2
	--]]
	if canDashTable.canDash() then
		local character_2 = localPlayer.Character
		local humanoid_2 = character_2:FindFirstChildOfClass("Humanoid")
		local HumanoidRootPart = character_2:FindFirstChild("HumanoidRootPart")
		local X_2 = self_2 or WalkEase.wanted()
		local vector3 = Vector3.new(X_2.X, 0, X_2.Z)

		if vector3.Magnitude < 0.1 then
			local LookVector_2 = HumanoidRootPart.CFrame.LookVector

			if UIState.Settings.DefaultDash ~= "Forward" then
				local v_9 = -LookVector_2
			end

			vector3 = Vector3.new(LookVector_2.X, 0, LookVector_2.Z)
		end

		local Unit = vector3.Unit
		local value_7 = WalkEase.baseSpeed() / SwordConfig.Body.WalkSpeed
		local value_8 = math.clamp(value_7, 0.3, 1)
		value_7 = SwordController.sheathState()
		local value_9 = Body.dashScale(character_2)
		local v_10 = Dash.Duration * (not value_7 and 1 or Dash.SheathedLonger) * value_9
		amount_2 = os.clock()
		amount = amount + 1
		CameraLock.holdFacing(Dash.HoldFacing * value_9)
		SwordController.alignEdge(Unit * Dash.Speed * value_8, Dash.Duration)
		push(HumanoidRootPart, humanoid_2, Unit, Dash.Speed * value_8, v_10)
		canDashTable.puff(HumanoidRootPart.Position, Unit)
		Sounds.play(SwordConfig.Sounds.Dash, HumanoidRootPart.Position, 0.5)

		if Dash_2 then
			Dash_2:FireServer(Unit)
		end
	end
end
canDashTable.tryDash = tryDash

local function onCharacter(param_2: userdata) --[[ Line: 186 ]]
	--[[
	Upvalues:
		[1] = amount
	--]]
	amount = 0
	local DashCharges = param_2:GetAttribute("DashCharges")
	param_2:GetAttributeChangedSignal("DashCharges"):Connect(function() --[[ Line: 195 ]]
		--[[
		Upvalues:
			[1] = param_2
			[2] = DashCharges
			[3] = amount
		--]]
		local DashCharges_2 = param_2:GetAttribute("DashCharges")

		if type(DashCharges_2) == "number" then
			if type(DashCharges) == "number" and DashCharges_2 < DashCharges then
				local v_11 = amount - (DashCharges - DashCharges_2)
				amount = math.max(0, v_11)
			end
		end

		DashCharges = DashCharges_2
	end)
end

local function start() --[[ Line: 204 ]]
	--[[
	Upvalues:
		[1] = RunService
		[2] = canDashTable
		[3] = ReplicatedStorage
		[4] = Dash_2
		[5] = localPlayer
		[6] = amount
		[7] = onCharacter
		[8] = UserInputService
		[9] = Keybinds
	--]]
	if RunService:IsStudio() then
		local StudioDashInput = Instance.new("BindableFunction")
		StudioDashInput.Name = "StudioDashInput"

		local function OnInvoke(self_3: vector?) --[[ Line: 210 ]]
			--[[
			Upvalues:
				[1] = canDashTable
			--]]
			canDashTable.tryDash(self_3)
			return canDashTable.ready()
		end
		StudioDashInput.OnInvoke = OnInvoke

		StudioDashInput.Parent = ReplicatedStorage
	end

	task.spawn(function() --[[ Line: 216 ]]
		--[[
		Upvalues:
			[1] = ReplicatedStorage
			[2] = Dash_2
		--]]
		Dash_2 = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Dash")
	end)

	if localPlayer.Character then
		local character_3 = localPlayer.Character
		amount = 0
		local DashCharges_3 = character_3:GetAttribute("DashCharges")
		character_3:GetAttributeChangedSignal("DashCharges"):Connect(function() --[[ Line: 195 ]]
			--[[
			Upvalues:
				[1] = character_3
				[2] = DashCharges_3
				[3] = amount
			--]]
			local DashCharges_4 = character_3:GetAttribute("DashCharges")

			if type(DashCharges_4) == "number" then
				if type(DashCharges_3) == "number" and DashCharges_4 < DashCharges_3 then
					local v_12 = amount - (DashCharges_3 - DashCharges_4)
					amount = math.max(0, v_12)
				end
			end

			DashCharges_3 = DashCharges_4
		end)
	end

	localPlayer.CharacterAdded:Connect(onCharacter)
	UserInputService.InputBegan:Connect(function(input, flag) --[[ Line: 224 ]]
		--[[
		Upvalues:
			[1] = Keybinds
			[2] = canDashTable
		--]]
		if not Keybinds.handled(input, flag) then
			local KeyCode = input.KeyCode

			if Keybinds.is(input, "Dash") then
				canDashTable.tryDash()
			end
		end
	end)
end
canDashTable.start = start

return canDashTable
