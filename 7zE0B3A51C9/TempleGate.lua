-- [[ game.StarterPlayer.StarterPlayerScripts.Client.TempleGate ]]
-- Decompiled with x2125.xyz
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Shared = game:GetService("ReplicatedStorage"):WaitForChild("Shared")
local Await = require(script.Parent.Await)
local TempleGate = require(Shared.TempleGate)
local Sounds = require(script.Parent.Sounds)
local v_1 = {}
local localPlayer = Players.LocalPlayer
local flag = nil
local value = nil
local value_2 = nil
local value_3 = nil
local value_4 = nil
local collection = {}
local flag_2 = nil
local ChangedAt = nil
local SmallDoorAt = nil
local collectionTable = {}

local function staysOpen() --[[ Line: 67 ]]
	--[[
	Upvalues:
		[1] = localPlayer
	--]]
	return localPlayer:GetAttribute("TempleOpen") == true
end

local function smooth(param: number) --[[ Line: 71 ]]
	local value_5 = math.clamp(param, 0, 1)
	return value_5 * value_5 * (3 - value_5 * 2)
end

local function sharesAt(value_6: number) --[[ Line: 78 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = flag
		[3] = TempleGate
	--]]
	if localPlayer:GetAttribute("TempleOpen") == true then
		return 1, 1, false
	else
		local flag_3 = flag
		local flag_4 = flag_3:GetAttribute("Shut") == true
		local ChangedAt_2 = flag_3:GetAttribute("ChangedAt")
		flag_3 = (type(ChangedAt_2) ~= "number" or ChangedAt_2 <= 0) and (1 / 0) or value_6 - ChangedAt_2

		if flag_4 then
			if flag_3 < TempleGate.Swing then
				local v_2 = flag_3 / TempleGate.Swing
				ChangedAt_2 = math.clamp(v_2, 0, 1)
				return 1 - ChangedAt_2 * ChangedAt_2 * (3 - ChangedAt_2 * 2), 1, true
			else
				if flag_3 >= TempleGate.Swing + TempleGate.Bar then
					return 0, 0, false
				end

				ChangedAt_2 = (flag_3 - TempleGate.Swing) / TempleGate.Bar
				return 0, 1 - ChangedAt_2 * ChangedAt_2, true
			end
		else
			if flag_3 < TempleGate.BarUp then
				ChangedAt_2 = flag_3 / TempleGate.BarUp
				local value_7 = math.clamp(ChangedAt_2, 0, 1)
				return 0, value_7 * value_7 * (3 - value_7 * 2), true
			end

			if flag_3 >= TempleGate.BarUp + TempleGate.Swing then
				return 1, 1, false
			end

			local v_3 = (flag_3 - TempleGate.BarUp) / TempleGate.Swing
			local value_8 = math.clamp(v_3, 0, 1)
			return value_8 * value_8 * (3 - value_8 * 2), 1, true
		end
	end
end

local function smallAt(value_9: number) --[[ Line: 105 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = TempleGate
	--]]
	local SmallDoorAt_2 = flag:GetAttribute("SmallDoorAt")
	local value_10 = type(SmallDoorAt_2) ~= "number" and (1 / 0) or value_9 - SmallDoorAt_2

	if value_10 < 0 or TempleGate.Wicket <= value_10 then
		return 0, false
	end

	if value_10 < 0.3 then
		SmallDoorAt_2 = value_10 / 0.3
		local value_11 = math.clamp(SmallDoorAt_2, 0, 1)
		return value_11 * value_11 * (3 - value_11 * 2), true
	end

	if value_10 < TempleGate.Wicket - 0.45 then
		return 1, true
	end

	local value_11 = (TempleGate.Wicket - value_10) / 0.45
	local value_12 = math.clamp(value_11, 0, 1)
	return value_12 * value_12 * (3 - value_12 * 2), true
end

local function pose(value_13: number, value_14: number, value_15: number) --[[ Line: 120 ]]
	--[[
	Upvalues:
		[1] = value
		[2] = value_2
		[3] = value_3
		[4] = value_4
	--]]
	if value ~= nil and value_2 ~= nil then
		for index, entry in { value, value_2 } do
			entry:PivotTo(entry:GetAttribute("Shut") * CFrame.Angles(0, entry:GetAttribute("OpenTurn") * value_13, 0))
		end

		if value_3 then
			value_3:PivotTo(value:GetPivot() * value_3:GetAttribute("Rest") * CFrame.Angles(0, 0, value_3:GetAttribute("UpTurn") * value_14))
		end

		if value_4 then
			local value_16 = value_2:GetAttribute("Shut"):ToObjectSpace((value_4:GetAttribute("Shut")))
			value_4:PivotTo(value_2:GetPivot() * value_16 * CFrame.Angles(0, value_4:GetAttribute("OpenTurn") * value_15, 0))
		end
	end
end

local function step() --[[ Line: 136 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = sharesAt
		[3] = localPlayer
		[4] = smallAt
		[5] = pose
		[6] = flag_2
	--]]
	if flag ~= nil then
		local v_4 = workspace:GetServerTimeNow()
		local v_5, v_6, v_7 = sharesAt(v_4)
		local amount, flag_5

		if localPlayer:GetAttribute("TempleOpen") == true then
			amount = 0
			flag_5 = false
		else
			amount, flag_5 = smallAt(v_4)
		end

		pose(v_5, v_6, amount)

		if localPlayer:GetAttribute("TempleOpen") ~= true and (not v_7 and (not flag_5 and flag_2)) then
			flag_2:Disconnect()
			flag_2 = nil
		end
	end
end

local function animate() --[[ Line: 155 ]]
	--[[
	Upvalues:
		[1] = flag_2
		[2] = RunService
		[3] = step
	--]]
	if flag_2 == nil then
		flag_2 = RunService.PreSimulation:Connect(step)
	end
end

local function sound(param_2: string, param_3: number, flag_6) --[[ Line: 163 ]]
	--[[
	Upvalues:
		[1] = TempleGate
		[2] = value
		[3] = value_2
		[4] = localPlayer
		[5] = flag
		[6] = Sounds
	--]]
	local Id = TempleGate.Sounds[param_2]

	if Id ~= nil and (Id.Id ~= 0 and (value ~= nil and value_2 ~= nil)) then
		local value_17 = (value:GetAttribute("Shut").Position + value_2:GetAttribute("Shut").Position) / 2 + Vector3.new(0, 8, 0)
		task.delay(math.max(param_3, 0), function() --[[ Line: 169 ]]
			--[[
			Upvalues:
				[1] = localPlayer
				[2] = flag_6
				[3] = flag
				[4] = Sounds
				[5] = Id
				[6] = value_17
				[7] = TempleGate
			--]]
			if localPlayer:GetAttribute("TempleOpen") ~= true and (flag_6 == nil or (not flag or flag:GetAttribute("ChangedAt") == flag_6)) then
				local flag_7 = Sounds.play(Id.Id, value_17, Id.Volume, 0.03)

				if flag_7 then
					flag_7.RollOffMinDistance = TempleGate.Near
					flag_7.RollOffMaxDistance = TempleGate.Hear
				end

				local v_8 = localPlayer.Character

				if v_8 then
					v_8 = v_8:FindFirstChild("HumanoidRootPart")
				end

				if v_8 and (v_8:IsA("BasePart") and (TempleGate.inside(v_8.Position) and (v_8.Position - value_17).Magnitude > TempleGate.Near)) then
					Sounds.flat(Id.Id, Id.Volume * TempleGate.InsideVolume, 0.03)
				end
			end
		end)
	end
end

local function changed() --[[ Line: 189 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = localPlayer
		[3] = ChangedAt
		[4] = sound
		[5] = TempleGate
		[6] = flag_2
		[7] = RunService
		[8] = step
	--]]
	local ChangedAt_3 = flag:GetAttribute("ChangedAt")

	if localPlayer:GetAttribute("TempleOpen") ~= true and (type(ChangedAt_3) == "number" and (ChangedAt_3 > 0 and ChangedAt_3 ~= ChangedAt)) then
		local value_18 = workspace:GetServerTimeNow() - ChangedAt_3

		if value_18 >= 0 and value_18 < 1.5 then
			ChangedAt = ChangedAt_3

			if v_16:GetAttribute("Shut") == true then
				sound("Creak", -value_18, ChangedAt_3)
				sound("Shut", TempleGate.Swing - (TempleGate.Sounds.Shut.Lead or 0.1) - value_18, ChangedAt_3)
				sound("Bar", TempleGate.Swing + TempleGate.Bar - 0.05 - value_18, ChangedAt_3)
			else
				sound("BarUp", -value_18, ChangedAt_3)
				sound("Creak", TempleGate.BarUp - value_18, ChangedAt_3)
			end
		end
	end

	if flag_2 == nil then
		flag_2 = RunService.PreSimulation:Connect(step)
	end
end

local function smallDoor() --[[ Line: 211 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = localPlayer
		[3] = SmallDoorAt
		[4] = sound
		[5] = flag_2
		[6] = RunService
		[7] = step
	--]]
	local SmallDoorAt_3 = flag:GetAttribute("SmallDoorAt")

	if localPlayer:GetAttribute("TempleOpen") ~= true and (type(SmallDoorAt_3) == "number" and SmallDoorAt_3 ~= SmallDoorAt) then
		SmallDoorAt = SmallDoorAt_3
		local flag_8 = workspace:GetServerTimeNow() - SmallDoorAt_3

		if flag_8 >= 0 and flag_8 < 1.5 then
			sound("Wicket", 0, nil)
		end
	end

	if flag_2 == nil then
		flag_2 = RunService.PreSimulation:Connect(step)
	end
end

local function showPrompts() --[[ Line: 225 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = flag
		[3] = collection
	--]]
	local flag_9 = localPlayer:GetAttribute("TempleOpen") ~= true

	if flag_9 then
		if flag == nil or flag:GetAttribute("Shut") ~= true then
			flag_9 = false
		else
			flag_9 = localPlayer:GetAttribute("GhostBeaten") == true
		end
	end

	for index_2, collection_2 in collection do
		if collection_2.Enabled == flag_9 then
			continue
		end

		collection_2.Enabled = flag_9
	end
end

local function accessChanged() --[[ Line: 234 ]]
	--[[
	Upvalues:
		[1] = collectionTable
		[2] = localPlayer
		[3] = showPrompts
		[4] = flag_2
		[5] = RunService
		[6] = step
	--]]
	for index_3, collection_3 in collectionTable do
		if collection_3 then
			local v_9 = localPlayer:GetAttribute("TempleOpen") == true
			local collection_3 = not v_9
		end

		index_3.CanCollide = collection_3
	end

	showPrompts()

	if flag_2 == nil then
		flag_2 = RunService.PreSimulation:Connect(step)
	end
end

local function start() --[[ Line: 242 ]]
	--[[
	Upvalues:
		[1] = Await
		[2] = flag
		[3] = collectionTable
		[4] = localPlayer
		[5] = value
		[6] = value_2
		[7] = value_3
		[8] = value_4
		[9] = collection
		[10] = showPrompts
		[11] = ChangedAt
		[12] = SmallDoorAt
		[13] = changed
		[14] = smallDoor
		[15] = accessChanged
		[16] = flag_2
		[17] = RunService
		[18] = step
	--]]
	task.spawn(function() --[[ Line: 243 ]]
		--[[
		Upvalues:
			[1] = Await
			[2] = flag
			[3] = collectionTable
			[4] = localPlayer
			[5] = value
			[6] = value_2
			[7] = value_3
			[8] = value_4
			[9] = collection
			[10] = showPrompts
			[11] = ChangedAt
			[12] = SmallDoorAt
			[13] = changed
			[14] = smallDoor
			[15] = accessChanged
			[16] = flag_2
			[17] = RunService
			[18] = step
		--]]
		local DescendantAdded = Await.path(Await.arena(), "Temple", "Gate", "NightDoors")

		if DescendantAdded:IsA("Model") then
			flag = DescendantAdded

			local function watchPart(CanCollide: userdata) --[[ Line: 249 ]]
				--[[
				Upvalues:
					[1] = collectionTable
					[2] = localPlayer
				--]]
				if CanCollide:IsA("BasePart") then
					collectionTable[CanCollide] = CanCollide.CanCollide
					local CanCollide_2 = CanCollide.CanCollide

					if CanCollide_2 then
						local v_10 = localPlayer:GetAttribute("TempleOpen") == true
						local v_11 = not v_10
					end

					CanCollide.CanCollide = CanCollide_2
				end
			end

			for index_4, CanCollide_3 in DescendantAdded:GetDescendants() do
				if not CanCollide_3:IsA("BasePart") then
					continue
				end

				collectionTable[CanCollide_3] = CanCollide_3.CanCollide
				local CanCollide_4 = CanCollide_3.CanCollide

				if CanCollide_4 then
					local v_12 = localPlayer:GetAttribute("TempleOpen") == true
					local v_13 = not v_12
				end

				CanCollide_3.CanCollide = CanCollide_4
			end

			DescendantAdded.DescendantAdded:Connect(watchPart)
			value = Await.child(DescendantAdded, "LeftLeaf")
			value_2 = Await.child(DescendantAdded, "RightLeaf")
			value_3 = Await.child(DescendantAdded, "Bar")
			local v_14

			if value_2 then
				v_14 = Await.child(value_2, "SmallDoor")
			else
				v_14 = nil
			end

			value_4 = v_14
			local value_19 = value_2

			if value_19 then
				value_19 = Await.child(value_2, "SmallDoorSpot")
			end

			if value_19 then
				for index_5, entry_2 in { "In", "Out" } do
					local flag_10 = Await.child(value_19, entry_2)

					if flag_10 then
						flag_10 = Await.child(flag_10, "Pass")
					end

					if not (flag_10 and flag_10:IsA("ProximityPrompt")) then
						continue
					end

					table.insert(collection, flag_10)
					flag_10:GetPropertyChangedSignal("Enabled"):Connect(showPrompts)
				end
			end

			ChangedAt = DescendantAdded:GetAttribute("ChangedAt")
			SmallDoorAt = DescendantAdded:GetAttribute("SmallDoorAt")
			DescendantAdded:GetAttributeChangedSignal("ChangedAt"):Connect(changed)
			DescendantAdded:GetAttributeChangedSignal("Shut"):Connect(function() --[[ Line: 277 ]]
				--[[
				Upvalues:
					[1] = showPrompts
					[2] = changed
				--]]
				showPrompts()
				changed()
			end)
			DescendantAdded:GetAttributeChangedSignal("SmallDoorAt"):Connect(smallDoor)
			localPlayer:GetAttributeChangedSignal("GhostBeaten"):Connect(showPrompts)
			localPlayer:GetAttributeChangedSignal("TempleOpen"):Connect(accessChanged)

			for index_6, collection_4 in collectionTable do
				if collection_4 then
					local v_15 = localPlayer:GetAttribute("TempleOpen") == true
					local collection_4 = not v_15
				end

				index_6.CanCollide = collection_4
			end

			showPrompts()

			if flag_2 == nil then
				flag_2 = RunService.PreSimulation:Connect(step)
			end
		end
	end)
end
v_1.start = start

return v_1
