-- [[ game.StarterPlayer.StarterPlayerScripts.Client.Footsteps ]]
-- Decompiled with x2125.xyz
local CollectionService = game:GetService("CollectionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local TempleExit = require(script.Parent.TempleExit)
local ArenaLayout = require(Shared.ArenaLayout)
local DojoLayout = require(Shared.DojoLayout)
local SwordConfig = require(Shared.SwordConfig)
local Blood = require(script.Parent.Blood)
local BodyAnimator = require(script.Parent.BodyAnimator)
local Sounds = require(script.Parent.Sounds)
local UIState = require(script.Parent.UIState)
local color = Color3.fromRGB(240, 242, 246)
local v_1 = {}
local capturedVar_u_2 = {}
local random = Random.new()
local Steps = SwordConfig.Sounds.Steps
local StepPitch = SwordConfig.Sounds.StepPitch
local entry = {
	[Enum.Material.Sand] = "Snow",
	[Enum.Material.Snow] = "Snow",
	[Enum.Material.Glacier] = "Snow",
	[Enum.Material.Grass] = "Grass",
	[Enum.Material.LeafyGrass] = "Grass",
	[Enum.Material.Ground] = "Grass",
	[Enum.Material.Mud] = "Grass",
	[Enum.Material.Wood] = "Planks",
	[Enum.Material.WoodPlanks] = "Planks"
}
local raycastParams = RaycastParams.new()
raycastParams.FilterType = Enum.RaycastFilterType.Exclude
local collection = {}
local flag = true

local function surfaceAt(value: vector) --[[ Line: 77 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = Blood
		[3] = collection
		[4] = raycastParams
		[5] = entry
		[6] = DojoLayout
	--]]
	if flag then
		local v_4 = Blood.folder()
		flag = v_4 == nil
		local MaterialTable = { v_4 }

		for index in collection do
			table.insert(MaterialTable, index)
		end

		raycastParams.FilterDescendantsInstances = MaterialTable
	end

	local MaterialTable = workspace:Raycast(value + Vector3.new(0, 1, 0), Vector3.new(0, -3, 0), raycastParams)
	local v_4 = MaterialTable and (entry[MaterialTable.Material] or "Stone") or "Snow"
	return v_4 == "Snow" and DojoLayout.inDojo(value) and "Planks" or v_4
end

local function crunch(param: vector, value_2: number, param_2: string, param_3: userdata) --[[ Line: 95 ]]
	--[[
	Upvalues:
		[1] = Steps
		[2] = UIState
		[3] = Sounds
		[4] = random
		[5] = SwordConfig
		[6] = StepPitch
		[7] = TempleExit
	--]]
	local Snow = Steps[param_2] or Steps.Snow

	if Snow ~= nil and (#Snow ~= 0 and UIState.Playing) then
		local attachment = Instance.new("Attachment")
		attachment.WorldPosition = Sounds.place(param)
		attachment.Parent = workspace.Terrain
		local sound = Instance.new("Sound")
		sound.SoundId = "rbxassetid://" .. Snow[random:NextInteger(1, #Snow)]
		local value_3 = SwordConfig.Sounds.StepLoudness[param_2] or 1
		local value_4 = SwordConfig.Sounds.StepVolume * value_3
		local value_5 = value_2 / SwordConfig.Body.WalkSpeed
		sound.Volume = value_4 * math.clamp(value_5, 0.5, 1.3)
		sound.PlaybackSpeed = random:NextNumber(1 - StepPitch, 1 + StepPitch)
		sound.RollOffMaxDistance = 60
		sound.RollOffMinDistance = 6
		sound.SoundGroup = UIState.worldGroup()
		sound.Parent = attachment
		TempleExit.track(sound, param_3, param)
		sound:Play()
		task.delay(1.5, attachment.Destroy, attachment)
	end
end

local function footprint(value_6: vector, value_7: vector) --[[ Line: 117 ]]
	--[[
	Upvalues:
		[1] = capturedVar_u_2
		[2] = ArenaLayout
		[3] = Blood
		[4] = TweenService
	--]]
	local flag_2 = #capturedVar_u_2 >= 80 and table.remove(capturedVar_u_2, 1)

	if flag_2 then
		flag_2:Destroy()
	end

	local Footprint = Instance.new("Part")
	Footprint.Name = "Footprint"
	Footprint.Anchored = true
	Footprint.CanCollide = false
	Footprint.CanQuery = false
	Footprint.CanTouch = false
	Footprint.CastShadow = false
	Footprint.Material = Enum.Material.SmoothPlastic
	Footprint.Color = ArenaLayout.Colors.Footprint
	Footprint.Transparency = 0.35
	Footprint.Size = Vector3.new(0.6, 0.02, 0.9)
	Footprint.CFrame = CFrame.lookAt(value_6, value_6 + value_7)
	Footprint.Parent = Blood.folder()
	table.insert(capturedVar_u_2, Footprint)
	task.delay(8, function() --[[ Line: 138 ]]
		--[[
		Upvalues:
			[1] = Footprint
			[2] = TweenService
			[3] = capturedVar_u_2
		--]]
		if Footprint.Parent then
			TweenService:Create(Footprint, TweenInfo.new(2), {
				["FilterDescendantsInstances"] = 1
			}):Play()
			task.delay(2, function() --[[ Line: 141 ]]
				--[[
				Upvalues:
					[1] = capturedVar_u_2
					[2] = Footprint
				--]]
				local flag_3 = table.find(capturedVar_u_2, Footprint)

				if flag_3 then
					table.remove(capturedVar_u_2, flag_3)
				end

				Footprint:Destroy()
			end)
		end
	end)
end

local function onStep(flag_4: userdata, flag_5: string, param_4: number) --[[ Line: 152 ]]
	--[[
	Upvalues:
		[1] = TempleExit
		[2] = surfaceAt
		[3] = crunch
		[4] = Blood
		[5] = color
	--]]
	if TempleExit.hides(flag_4) then
		return
	else
		local position = flag_4:FindFirstChild(flag_5)
		local HumanoidRootPart = flag_4:FindFirstChild("HumanoidRootPart")

		if position == nil or HumanoidRootPart == nil then
			return
		elseif (HumanoidRootPart.Position - workspace.CurrentCamera.CFrame.Position).Magnitude > 70 then
			return
		elseif flag_4:GetAttribute("Cut_" .. (flag_5 == "Left Leg" and "LeftLeg" or "RightLeg")) == nil then
			local position_2 = (position.CFrame * CFrame.new(0, -1, 0)).Position
			local flag_6 = HumanoidRootPart.Position.Y - 3 + 0.012
			local vector3 = Vector3.new(position_2.X, flag_6, position_2.Z)
			flag_6 = surfaceAt(vector3)
			crunch(vector3, param_4, flag_6, flag_4)

			if flag_6 == "Snow" then
				local state_table = {
					["Body"] = nil,
					["WalkSpeed"] = 0.14,
					["clamp"] = 0.35,
					["NextNumber"] = 0.6,
					["RollOffMaxDistance"] = false,
					["Color"] = color
				}
				Blood.spray(vector3 + Vector3.new(0, 0.1, 0), Vector3.new(0, 1, 0), 2, 2.5, state_table)
			end
		else
			return
		end
	end
end

local stateTableState = {
	["SmoothPlastic"] = true,
	["Color"] = true
}

local function muteRunning(flag_7: userdata) --[[ Line: 192 ]]
	--[[
	Upvalues:
		[1] = UIState
		[2] = stateTableState
		[3] = TempleExit
		[4] = surfaceAt
		[5] = crunch
		[6] = SwordConfig
		[7] = Blood
		[8] = color
	--]]
	local HumanoidRootPart_2 = flag_7:WaitForChild("HumanoidRootPart", 10)

	if HumanoidRootPart_2 ~= nil then
		local function mute(Name: userdata) --[[ Line: 197 ]]
			--[[
			Upvalues:
				[1] = UIState
				[2] = stateTableState
			--]]
			if Name:IsA("Sound") then
				Name.SoundGroup = UIState.worldGroup()

				if stateTableState[Name.Name] then
					Name.Volume = 0
				end
			end
		end

		for index_2, Name_2 in HumanoidRootPart_2:GetChildren() do
			if not Name_2:IsA("Sound") then
				continue
			end

			Name_2.SoundGroup = UIState.worldGroup()

			if stateTableState[Name_2.Name] then
				Name_2.Volume = 0
			end
		end

		HumanoidRootPart_2.ChildAdded:Connect(mute)
		local humanoid = flag_7:FindFirstChildOfClass("Humanoid")

		if humanoid then
			humanoid.StateChanged:Connect(function(old, new) --[[ Line: 212 ]]
				--[[
				Upvalues:
					[1] = HumanoidRootPart_2
					[2] = TempleExit
					[3] = flag_7
					[4] = surfaceAt
					[5] = crunch
					[6] = SwordConfig
					[7] = Blood
					[8] = color
				--]]
				if new == Enum.HumanoidStateType.Landed and ((HumanoidRootPart_2.Position - workspace.CurrentCamera.CFrame.Position).Magnitude < 70 and not TempleExit.hides(flag_7)) then
					local value_8 = HumanoidRootPart_2.Position - Vector3.new(0, 2.988, 0)
					local stateTableData = surfaceAt(value_8)
					crunch(value_8, SwordConfig.Body.WalkSpeed * 1.3, stateTableData, flag_7)

					if stateTableData == "Snow" then
						stateTableData = {
							["Terrain"] = nil,
							["Parent"] = 0.16,
							["rbxassetid://"] = 0.4,
							["SoundId"] = 0.6,
							["StepLoudness"] = false,
							["Color"] = color
						}
						Blood.spray(value_8 + Vector3.new(0, 0.1, 0), Vector3.new(0, 1, 0), 6, 4, stateTableData)
					end
				end
			end)
		end
	end
end

local function start() --[[ Line: 226 ]]
	--[[
	Upvalues:
		[1] = BodyAnimator
		[2] = onStep
		[3] = CollectionService
		[4] = collection
		[5] = muteRunning
		[6] = flag
	--]]
	BodyAnimator.onStep(onStep)

	for index_3, entry_2 in CollectionService:GetTagged("Fighter") do
		collection[entry_2] = true
		task.spawn(muteRunning, entry_2)
	end

	CollectionService:GetInstanceAddedSignal("Fighter"):Connect(function(param_5) --[[ Line: 232 ]]
		--[[
		Upvalues:
			[1] = collection
			[2] = flag
			[3] = muteRunning
		--]]
		collection[param_5] = true
		flag = true
		task.spawn(muteRunning, param_5)
	end)
	CollectionService:GetInstanceRemovedSignal("Fighter"):Connect(function(param_6) --[[ Line: 237 ]]
		--[[
		Upvalues:
			[1] = collection
			[2] = flag
		--]]
		collection[param_6] = nil
		flag = true
	end)
end
v_1.start = start

return v_1
