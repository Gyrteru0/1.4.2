-- [[ game.StarterPlayer.StarterPlayerScripts.Client.RemoteBodies ]]
-- Decompiled with x2125.xyz
local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local RemotePoses = require(script.Parent.RemotePoses)
local value = CFrame.Angles(0, 0.0001, 0)
local v_1 = {}
local localPlayer = Players.LocalPlayer
local collection = setmetatable({}, {
	["IsDescendantOf"] = "k"
})
local flag = true

local function rigOf(flag_2: userdata) --[[ Line: 70 ]]
	--[[
	Upvalues:
		[1] = collection
	--]]
	local Root = collection[flag_2]

	if Root and (Root.Root.Parent == flag_2 and Root.Humanoid.Parent == flag_2) then
		return Root
	end

	local HumanoidRootPart = flag_2:FindFirstChild("HumanoidRootPart")
	local humanoid = flag_2:FindFirstChildOfClass("Humanoid")

	if not (HumanoidRootPart and (HumanoidRootPart:IsA("BasePart") and humanoid)) then
		return nil
	end

	local state_table = {
		nil,
		["Parent"] = nil,
		["IsA"] = nil,
		["Flip"] = false,
		["rigOf"] = false,
		["Root"] = HumanoidRootPart,
		["Humanoid"] = humanoid
	}
	collection[flag_2] = state_table
	return state_table
end

local function draw() --[[ Line: 85 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = localPlayer
		[3] = CollectionService
		[4] = rigOf
		[5] = RemotePoses
		[6] = value
	--]]
	if flag then
		local v_2 = workspace:GetServerTimeNow()
		local character = localPlayer.Character

		for index, entry in CollectionService:GetTagged("Fighter") do
			if entry == character or not entry:IsDescendantOf(workspace) then
				continue
			end

			local Flip = rigOf(entry)

			if Flip ~= nil then
				local Root_2 = Flip.Root

				if Flip.Humanoid.Health <= 0 or Root_2.Anchored then
					Flip.Drawn = false
					Flip.Last = nil
				else
					local value_2, v_3, v_4 = RemotePoses.body(entry, v_2)

					if value_2 == nil then
						Flip.Drawn = false
						Flip.Last = nil
					else
						if Flip.Last == value_2 then
							Flip.Flip = not Flip.Flip

							if Flip.Flip then
								value_2 = value_2 * value
							end
						else
							Flip.Last = value_2
							Flip.Flip = false
						end

						Root_2.CFrame = value_2
						Root_2.AssemblyLinearVelocity = v_3
						Root_2.AssemblyAngularVelocity = Vector3.new(0, v_4, 0)
						Flip.Drawn = true
					end
				end
			end
		end
	end
end

local function state() --[[ Line: 127 ]]
	--[[
	Upvalues:
		[1] = collection
		[2] = localPlayer
		[3] = flag
	--]]
	for Parent, collection_2 in collection do
		if Parent.Parent == nil or Parent == localPlayer.Character then
			continue
		end

		if collection_2.Drawn then
			local value_3 = value_3 + 1
		else
			local value_4 = value_4 + 1
		end
	end

	return {
		["HumanoidRootPart"] = nil,
		["Parent"] = nil,
		["FindFirstChild"] = nil,
		["On"] = flag,
		["Drawn"] = 0,
		["Left"] = 0
	}
end

local function start() --[[ Line: 142 ]]
	--[[
	Upvalues:
		[1] = RunService
		[2] = draw
		[3] = flag
		[4] = collection
		[5] = state
		[6] = ReplicatedStorage
	--]]
	RunService:BindToRenderStep("KatanaRemoteBodies", Enum.RenderPriority.First.Value, draw)

	if RunService:IsStudio() then
		local StudioBodiesInput = Instance.new("BindableFunction")
		StudioBodiesInput.Name = "StudioBodiesInput"

		local function OnInvoke(self) --[[ Line: 149 ]]
			--[[
			Upvalues:
				[1] = flag
				[2] = collection
				[3] = state
			--]]
			if self == "Off" then
				flag = false

				for index_2, collection_3 in collection do
					collection_3.Drawn = false
					collection_3.Last = nil
				end
			elseif self == "On" then
				flag = true
			end

			return state()
		end
		StudioBodiesInput.OnInvoke = OnInvoke

		StudioBodiesInput.Parent = ReplicatedStorage
	end
end
v_1.start = start

return v_1
