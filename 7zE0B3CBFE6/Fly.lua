-- [[ game.StarterPlayer.StarterPlayerScripts.Client.Fly ]]
-- Decompiled with x2125.xyz
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local StarterPlayer = game:GetService("StarterPlayer")
local UserInputService = game:GetService("UserInputService")
local keyCode = Enum.KeyCode.Space
local keyCode_2 = Enum.KeyCode.LeftControl
local collection = { Enum.KeyCode.LeftShift, Enum.KeyCode.RightShift }
local localPlayer = Players.LocalPlayer
local v_1 = {}
local flag = nil
local gui = nil
local param = false
local param_2 = false
local gui_2 = nil
local amount = (-1 / 0)

local function findJump() --[[ Line: 55 ]]
	--[[
	Upvalues:
		[1] = gui_2
		[2] = amount
		[3] = StarterPlayer
		[4] = localPlayer
	--]]
	if gui_2 and gui_2.Parent then
		return gui_2
	end

	gui_2 = nil

	if os.clock() - amount < 1 then
		return nil
	end

	amount = os.clock()
	local v_2 = StarterPlayer:FindFirstChild("PlayerModule")
	local collectionTable = {}

	if v_2 then
		v_2 = v_2:FindFirstChild("InputContexts")
	end

	__set_list(collectionTable, 1, {v_2, localPlayer:FindFirstChild("InputContexts")})

	for index, v_4 in collectionTable do
		local v_4

		if v_4 then
			v_4 = v_4:FindFirstChild("CharacterContext")
		end

		if v_4 then
			v_4 = v_4:FindFirstChild("JumpAction") or v_4:FindFirstChild("Jump")
		end

		if not (v_4 and v_4:IsA("InputAction")) then
			continue
		end

		gui_2 = v_4
		return v_4
	end

	return nil
end

local function jumpHeld(Jump: userdata) --[[ Line: 80 ]]
	--[[
	Upvalues:
		[1] = findJump
	--]]
	local Jump_2 = Jump.Jump

	if Jump_2 then
		Jump.Jump = false
	end

	local flag_2 = findJump()

	if flag_2 then
		local v_5, v_6 = pcall(function() --[[ Line: 87 ]]
			--[[
			Upvalues:
				[1] = flag_2
			--]]
			return flag_2:GetState()
		end)
		local Jump_3 = v_5 and v_6 == true and true or Jump_2
	end

	return Jump_2
end

local function living() --[[ Line: 98 ]]
	--[[
	Upvalues:
		[1] = localPlayer
	--]]
	local v_7 = localPlayer.Character
	local v_8

	if v_7 then
		v_8 = v_7:FindFirstChildOfClass("Humanoid")
	else
		v_8 = v_7
	end

	if v_7 then
		v_7 = v_7:FindFirstChild("HumanoidRootPart")
	end

	if v_8 == nil or (v_8.Health <= 0 or (v_7 == nil or not v_7:IsA("BasePart"))) then
		return nil, nil
	else
		return v_8, v_7
	end
end

local function drop() --[[ Line: 109 ]]
	--[[
	Upvalues:
		[1] = gui
	--]]
	if gui then
		local Attachment0 = gui.Attachment0
		gui:Destroy()

		if Attachment0 then
			Attachment0:Destroy()
		end

		gui = nil
	end
end

local function step() --[[ Line: 121 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = gui
		[3] = UserInputService
		[4] = findJump
		[5] = param
		[6] = param_2
		[7] = keyCode
		[8] = keyCode_2
		[9] = collection
	--]]
	local v_9 = localPlayer.Character
	local v_10

	if v_9 then
		v_10 = v_9:FindFirstChildOfClass("Humanoid")
	else
		v_10 = v_9
	end

	if v_9 then
		v_9 = v_9:FindFirstChild("HumanoidRootPart")
	end

	if v_10 == nil or (v_10.Health <= 0 or (v_9 == nil or not v_9:IsA("BasePart"))) then
		v_10 = nil
		v_9 = nil
	end

	if v_10 == nil or v_9 == nil then
		if gui then
			local Attachment0_2 = gui.Attachment0
			gui:Destroy()

			if Attachment0_2 then
				Attachment0_2:Destroy()
			end

			gui = nil
		end

		return
	end

	if gui == nil or (gui.Parent == nil or gui.Attachment0 and gui.Attachment0.Parent ~= v_9) then
		if gui then
			local Attachment0_3 = gui.Attachment0
			gui:Destroy()

			if Attachment0_3 then
				Attachment0_3:Destroy()
			end

			gui = nil
		end

		local FlyAttachment = Instance.new("Attachment")
		FlyAttachment.Name = "FlyAttachment"
		FlyAttachment.Parent = v_9
		local Fly = Instance.new("LinearVelocity")
		Fly.Name = "Fly"
		Fly.Attachment0 = FlyAttachment
		Fly.RelativeTo = Enum.ActuatorRelativeTo.World
		Fly.MaxForce = (1 / 0)
		Fly.VectorVelocity = Vector3.new(0, 0, 0)
		Fly.Parent = v_9
		gui = Fly
	end

	local MoveDirection = v_10.MoveDirection
	local vector3 = Vector3.new(MoveDirection.X, 0, MoveDirection.Z)

	if vector3.Magnitude > 1 then
		local Unit = vector3.Unit
	end

	local flag_3 = UserInputService:GetFocusedTextBox() ~= nil
	local Jump_4 = v_10.Jump

	if Jump_4 then
		v_10.Jump = false
	end

	local flag_4 = findJump()

	if flag_4 then
		local v_11, v_12 = pcall(function() --[[ Line: 87 ]]
			--[[
			Upvalues:
				[1] = flag_4
			--]]
			return flag_4:GetState()
		end)
		local Jump_5 = v_11 and v_12 == true and true or Jump_4
	end

	local Jump_6

	if flag_3 then
		Jump_6 = false
	else
		Jump_6 = Jump_4 or UserInputService:IsKeyDown(keyCode)
		local v_13 = v_13 or UserInputService:IsKeyDown(keyCode_2)

		for index_2, collection_2 in collection do
			if not UserInputService:IsKeyDown(collection_2) then
				continue
			end

			local flag_5 = true
			break
		end
	end

	local value = (Jump_6 and 1 or 0) - (param and 1 or 0)
	local value_2 = param_2 and 120 or 40

	if gui then
		local gui_3 = gui
		local value_3 = vector3 * value_2
		local value_4 = value * value_2
		gui_3.VectorVelocity = value_3 + Vector3.new(0, value_4, 0)
	end
end

local function follow() --[[ Line: 167 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = flag
		[3] = RunService
		[4] = step
		[5] = gui
	--]]
	local flag_6 = localPlayer:GetAttribute("Fly") == true

	if flag_6 and flag == nil then
		flag = RunService.PreSimulation:Connect(step)
	elseif not flag_6 and flag then
		flag:Disconnect()
		flag = nil

		if gui then
			local Attachment0_4 = gui.Attachment0
			gui:Destroy()

			if Attachment0_4 then
				Attachment0_4:Destroy()
			end

			gui = nil
		end
	end
end

local function flying() --[[ Line: 180 ]]
	--[[
	Upvalues:
		[1] = localPlayer
	--]]
	return localPlayer:GetAttribute("Fly") == true
end
v_1.flying = flying

local function touch(self: boolean, param_3: boolean) --[[ Line: 186 ]]
	--[[
	Upvalues:
		[1] = param
		[2] = param_2
	--]]
	param = self
	param_2 = param_3
end
v_1.touch = touch

local function start() --[[ Line: 190 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = follow
		[3] = gui
		[4] = flag
		[5] = RunService
		[6] = step
	--]]
	localPlayer:GetAttributeChangedSignal("Fly"):Connect(follow)
	localPlayer.CharacterAdded:Connect(function() --[[ Line: 192 ]]
		--[[
		Upvalues:
			[1] = gui
		--]]
		gui = nil
	end)
	local flag_7 = localPlayer:GetAttribute("Fly") == true

	if flag_7 and flag == nil then
		flag = RunService.PreSimulation:Connect(step)
	elseif not flag_7 and flag then
		flag:Disconnect()
		flag = nil

		if gui then
			local Attachment0_5 = gui.Attachment0
			gui:Destroy()

			if Attachment0_5 then
				Attachment0_5:Destroy()
			end

			gui = nil
		end
	end
end
v_1.start = start

return v_1
