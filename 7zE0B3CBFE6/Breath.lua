-- [[ game.StarterPlayer.StarterPlayerScripts.Client.Breath ]]
-- Decompiled with x2125.xyz
local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local SoundService = game:GetService("SoundService")
local TweenService = game:GetService("TweenService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local TempleExit = require(script.Parent.TempleExit)
local SwordConfig = require(Shared.SwordConfig)
local Graphics = require(script.Parent.Graphics)
local UIState = require(script.Parent.UIState)
local Sounds = SwordConfig.Sounds
local entry = { 3, 5 }
local capturedVar_u_1 = { 0.75, 0.95 }
local capturedVar_u_2 = CFrame.new(0, -0.2, -0.62) * CFrame.Angles(-0.3, 0, 0)
local color = Color3.fromRGB(215, 225, 238)
local localPlayer = Players.LocalPlayer
local random = Random.new()
local v_3 = {}
local entryTable = {}

local function weakened(param: userdata) --[[ Line: 63 ]]
	local PoiseBrokenUntil = param:GetAttribute("PoiseBrokenUntil")
	local flag

	if type(PoiseBrokenUntil) == "number" then
		flag = workspace:GetServerTimeNow() < PoiseBrokenUntil
	else
		flag = false
	end

	return flag
end

local function styleFor(param_2: userdata, flag_2: boolean) --[[ Line: 71 ]]
	param_2.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, flag_2 and 0.22 or 0.15), NumberSequenceKeypoint.new(1, flag_2 and 1.2 or 0.8) })
	local value = flag_2 and 0.35 or 0.55
	param_2.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, value), NumberSequenceKeypoint.new(0.2, value - 0.05), NumberSequenceKeypoint.new(1, 1) })

	if flag_2 then
		local numberRange = NumberRange.new(2.4, 3.4)
	else
		local numberRange_2 = NumberRange.new(1.6, 2.4)
	end

	param_2.Speed = value
end

local function mouthOf(param_3: userdata) --[[ Line: 85 ]]
	--[[
	Upvalues:
		[1] = capturedVar_u_2
		[2] = color
		[3] = styleFor
	--]]
	local v_4 = param_3:FindFirstChild("Head")

	if v_4 == nil or (not v_4:IsA("BasePart") or v_4.Transparency >= 1) then
		return nil
	end

	local v_5 = v_4:FindFirstChild("Mouth")

	if v_5 == nil then
		v_5 = Instance.new("Attachment")
		v_5.Name = "Mouth"
		v_5.CFrame = capturedVar_u_2
		v_5.Parent = v_4
	end

	v_4 = v_5:FindFirstChild("BreathMist")

	if v_4 == nil then
		v_4 = Instance.new("ParticleEmitter")
		v_4.Name = "BreathMist"
		v_4.Texture = "rbxasset://textures/particles/smoke_main.dds"
		v_4.Color = ColorSequence.new(color)
		v_4.LightEmission = 0.15
		v_4.LightInfluence = 0.6
		v_4.Lifetime = NumberRange.new(1.2, 1.8)
		v_4.SpreadAngle = Vector2.new(18, 18)
		v_4.Drag = 2
		v_4.Acceleration = Vector3.new(0, 0.8, 0)
		v_4.Rotation = NumberRange.new(0, 360)
		v_4.RotSpeed = NumberRange.new(-40, 40)
		v_4.EmissionDirection = Enum.NormalId.Front
		v_4.Rate = 0
		v_4.Enabled = false
		styleFor(v_4, false)
		v_4.Parent = v_5
	end

	return v_4
end

local function stopSound(sound) --[[ Line: 121 ]]
	--[[
	Upvalues:
		[1] = TweenService
	--]]
	local sound_2 = sound.Sound

	if sound_2 then
		sound.Sound = nil
		local Completed = TweenService:Create(sound_2, TweenInfo.new(0.6), {
			["workspace"] = 0
		})
		Completed.Completed:Once(function() --[[ Line: 126 ]]
			--[[
			Upvalues:
				[1] = sound_2
			--]]
			sound_2:Destroy()
		end)
		Completed:Play()
	end
end

local function startSound(model) --[[ Line: 133 ]]
	--[[
	Upvalues:
		[1] = Sounds
		[2] = UIState
		[3] = localPlayer
		[4] = random
		[5] = SoundService
	--]]
	local OutOfBreathTable = Sounds.OutOfBreath

	if model.Sound or (OutOfBreathTable == nil or (#OutOfBreathTable == 0 or not UIState.Playing)) then
		return
	else
		local flag_3 = model.Model == localPlayer.Character
		local Head = model.Model:FindFirstChild("Head")

		if flag_3 or Head ~= nil then
			local OutOfBreath = Instance.new("Sound")
			OutOfBreath.Name = "OutOfBreath"
			OutOfBreath.SoundId = "rbxassetid://" .. OutOfBreathTable[random:NextInteger(1, #OutOfBreathTable)]
			OutOfBreath.Looped = true
			OutOfBreath.Volume = not flag_3 and 0.1 or Sounds.OutOfBreathVolume
			OutOfBreath.PlaybackSpeed = random:NextNumber(0.95, 1.05)
			OutOfBreath.RollOffMinDistance = 4
			OutOfBreath.RollOffMaxDistance = 45
			OutOfBreath.SoundGroup = UIState.worldGroup()

			if flag_3 then
				local SoundService_2 = SoundService
			end

			OutOfBreath.Parent = Head
			OutOfBreath:Play()
			model.Sound = OutOfBreath
		end
	end
end

local function breathe(Parent: userdata, param_4: boolean) --[[ Line: 158 ]]
	--[[
	Upvalues:
		[1] = Graphics
	--]]
	if Graphics.get("Breath") then
		Parent:Emit(param_4 and 5 or 3)
		task.delay(0.12, function() --[[ Line: 163 ]]
			--[[
			Upvalues:
				[1] = Parent
				[2] = param_4
			--]]
			if Parent.Parent then
				Parent:Emit(param_4 and 3 or 2)
			end
		end)
		task.delay(0.26, function() --[[ Line: 168 ]]
			--[[
			Upvalues:
				[1] = Parent
				[2] = param_4
			--]]
			if Parent.Parent then
				Parent:Emit(param_4 and 2 or 1)
			end
		end)
	end
end

local function forget(param_5: userdata) --[[ Line: 175 ]]
	--[[
	Upvalues:
		[1] = entryTable
		[2] = stopSound
	--]]
	local flag_4 = entryTable[param_5]

	if flag_4 then
		entryTable[param_5] = nil
		stopSound(flag_4)
	end
end

local function update() --[[ Line: 183 ]]
	--[[
	Upvalues:
		[1] = CollectionService
		[2] = entryTable
		[3] = TempleExit
		[4] = stopSound
		[5] = random
		[6] = entry
		[7] = startSound
		[8] = UIState
		[9] = capturedVar_u_1
		[10] = mouthOf
		[11] = styleFor
		[12] = breathe
	--]]
	local camera = workspace.CurrentCamera

	if camera ~= nil then
		local position = camera.CFrame.Position
		camera = os.clock()

		for index, Parent_2 in CollectionService:GetTagged("Fighter") do
			if not Parent_2:IsA("Model") then
				continue
			end

			local Panting = entryTable[Parent_2]
			local humanoid = Parent_2:FindFirstChildOfClass("Humanoid")
			local HumanoidRootPart = Parent_2:FindFirstChild("HumanoidRootPart")

			if humanoid == nil or (humanoid.Health <= 0 or HumanoidRootPart == nil) then
				humanoid = false
			else
				humanoid = Parent_2.Parent ~= nil
			end

			local Head_2 = Parent_2:FindFirstChild("Head")
			local v_6 = humanoid and ((Head_2 == nil or (not Head_2:IsA("BasePart") or Head_2.LocalTransparencyModifier < 0.99)) and not TempleExit.hides(Parent_2) and true or false)

			if v_6 then
				if HumanoidRootPart == nil then
					v_6 = false
				else
					v_6 = (HumanoidRootPart.Position - position).Magnitude <= 70
				end
			end

			if v_6 then
				if Panting == nil then
					local state_table = {
						["NumberSequenceKeypoint"] = nil,
						["BreathMist"] = nil,
						["rbxasset://textures/particles/smoke_main.dds"] = nil,
						["Texture"] = nil,
						["Parent"] = true,
						["CFrame"] = false,
						["LightEmission"] = nil,
						["Model"] = Parent_2,
						["NextAt"] = camera + random:NextNumber(0, entry[2])
					}
					entryTable[Parent_2] = state_table
				end

				Panting.Near = true
				v_6 = Parent_2:GetAttribute("PoiseBrokenUntil")

				if type(v_6) == "number" then
					local v_7 = workspace:GetServerTimeNow() < v_6
				else
					local flag_5 = false
				end

				if HumanoidRootPart == Panting.Panting then
					if HumanoidRootPart and (Panting.Sound == nil and UIState.Playing) then
						startSound(Panting)
					end
				else
					Panting.Panting = HumanoidRootPart

					if HumanoidRootPart then
						Head_2 = camera + 0.1
						Panting.NextAt = math.min(Panting.NextAt, Head_2)
						startSound(Panting)
					else
						stopSound(Panting)
					end
				end

				if Panting.NextAt <= camera then
					if HumanoidRootPart then
						v_6 = capturedVar_u_1
					else
						v_6 = entry
					end

					Panting.LastAt = camera
					Panting.NextAt = camera + random:NextNumber(v_6[1], v_6[2])
					v_6 = mouthOf(Parent_2)
					Panting.Emitter = v_6

					if v_6 then
						styleFor(v_6, HumanoidRootPart)
						breathe(v_6, HumanoidRootPart)
					end
				end
			elseif Panting then
				stopSound(Panting)
				Panting.Panting = false
				Panting.Near = false
			end
		end
	end
end

local function timing(self: userdata) --[[ Line: 248 ]]
	--[[
	Upvalues:
		[1] = entryTable
	--]]
	local Panting_2 = entryTable[self]

	if Panting_2 == nil or not Panting_2.Near then
		return nil, nil, false
	else
		return Panting_2.LastAt, Panting_2.NextAt, Panting_2.Panting
	end
end
v_3.timing = timing

local function start() --[[ Line: 256 ]]
	--[[
	Upvalues:
		[1] = CollectionService
		[2] = entryTable
		[3] = stopSound
		[4] = RunService
		[5] = update
	--]]
	CollectionService:GetInstanceRemovedSignal("Fighter"):Connect(function(param_6) --[[ Line: 257 ]]
		--[[
		Upvalues:
			[1] = entryTable
			[2] = stopSound
		--]]
		local flag_6 = param_6:IsA("Model") and entryTable[param_6]

		if flag_6 then
			entryTable[param_6] = nil
			stopSound(flag_6)
		end
	end)
	local amount = 0
	RunService.Heartbeat:Connect(function(deltaTime) --[[ Line: 263 ]]
		--[[
		Upvalues:
			[1] = amount
			[2] = update
		--]]
		amount = amount + deltaTime

		if amount >= 0.05 then
			amount = 0
			update()
		end
	end)
end
v_3.start = start

return v_3
