-- [[ game.StarterPlayer.StarterPlayerScripts.Client.Melons ]]
-- Decompiled with x2125.xyz
local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local DojoLayout = require(Shared.DojoLayout)
local Slicer = require(Shared.Slicer)
local SwordConfig = require(Shared.SwordConfig)
local BladeBlood = require(script.Parent.BladeBlood)
local Blood = require(script.Parent.Blood)
local CameraLock = require(script.Parent.CameraLock)
local LimbMesh = require(script.Parent.LimbMesh)
local Sounds = require(script.Parent.Sounds)
local SwordController = require(script.Parent.SwordController)
local Colors = DojoLayout.Colors
local MelonSize = DojoLayout.MelonSize
local Sounds_2 = SwordConfig.Sounds
local Effects = SwordConfig.Effects
local state_table = {
	["Destroy"] = nil,
	["Marks"] = nil,
	["forget"] = nil,
	["Body"] = nil,
	["WaitForChild"] = nil,
	["Rind"] = Colors.Melon,
	["Stripe"] = Colors.MelonStripe,
	["Inner"] = Colors.MelonRind,
	["Flesh"] = Colors.MelonFlesh,
	["Seed"] = Colors.MelonSeed
}
local stateTableState = {
	["Wobble"] = nil,
	["WobbleAt"] = nil,
	["WobbleAxis"] = 0.16,
	["Color"] = Colors.Juice,
	["PoolColor"] = Colors.JuicePool
}
local localPlayer = Players.LocalPlayer
local v_1 = {}
local collection = {}
local Watermelon = nil
local flag = false

local function getTemplate() --[[ Line: 79 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = Watermelon
		[3] = LimbMesh
		[4] = Slicer
		[5] = MelonSize
		[6] = Colors
	--]]
	while flag do
		task.wait()
	end

	if Watermelon then
		return Watermelon
	end

	flag = true
	local Watermelon_2 = LimbMesh.build(Slicer.melonFaces(MelonSize, Colors.Melon, Colors.MelonStripe), Colors.Melon, Colors.MelonFlesh)

	if not Watermelon_2 then
		Watermelon_2 = Instance.new("Part")
		Watermelon_2.Size = MelonSize
		Watermelon_2.Color = Colors.Melon
		Watermelon_2.Material = Enum.Material.SmoothPlastic
		local SpecialMesh = Instance.new("SpecialMesh")
		SpecialMesh.MeshType = Enum.MeshType.Sphere
		SpecialMesh.Parent = Watermelon_2
	end

	Watermelon_2.Name = "Watermelon"
	Watermelon_2.Anchored = true
	Watermelon_2.CanCollide = false
	Watermelon_2.CanQuery = false
	Watermelon_2.CanTouch = false
	Watermelon = Watermelon_2
	flag = false
	return Watermelon_2
end

local function forget(param: userdata) --[[ Line: 111 ]]
	--[[
	Upvalues:
		[1] = collection
	--]]
	local Marks = collection[param]

	if Marks then
		collection[param] = nil
		Marks.Part:Destroy()

		for index, part in Marks.Marks do
			part.Part:Destroy()
		end
	end
end

local function onAdded(Parent: userdata) --[[ Line: 122 ]]
	--[[
	Upvalues:
		[1] = collection
		[2] = getTemplate
		[3] = MelonSize
		[4] = Blood
	--]]
	if Parent:IsA("Model") and not collection[Parent] then
		task.spawn(function() --[[ Line: 126 ]]
			--[[
			Upvalues:
				[1] = Parent
				[2] = getTemplate
				[3] = MelonSize
				[4] = Blood
				[5] = collection
			--]]
			local Body = Parent:WaitForChild("Body", 10)

			if Body == nil or (Parent.Parent == nil or Parent:GetAttribute("Gone")) then
				return
			else
				local gui = getTemplate():Clone()
				gui.Size = MelonSize * 0.2
				gui.CFrame = Body.CFrame
				gui.Parent = Blood.folder()

				if collection[Parent] or Parent.Parent == nil then
					gui:Destroy()
				else
					collection[Parent] = {
						["Size"] = nil,
						nil,
						["Color"] = nil,
						["Enum"] = 0,
						["SmoothPlastic"] = 0,
						["SpecialMesh"] = Vector3.new(1, 0, 0),
						["Sphere"] = nil,
						["Part"] = gui,
						["Body"] = Body,
						["Born"] = os.clock(),
						["Marks"] = {}
					}
				end
			end
		end)
	end
end

local function throwPiece(param_2, value: userdata, param_3: vector, param_4: vector) --[[ Line: 152 ]]
	--[[
	Upvalues:
		[1] = LimbMesh
		[2] = Colors
		[3] = Slicer
		[4] = Blood
		[5] = TweenService
	--]]
	local MelonPiece, value_14 = LimbMesh.build(param_2, Colors.Melon, Colors.MelonFlesh)

	if not MelonPiece then
		local v_3, v_4 = Slicer.bounds(param_2)
		MelonPiece = Instance.new("Part")
		MelonPiece.Size = v_4
		MelonPiece.Color = Colors.Melon
		local SpecialMesh_2 = Instance.new("SpecialMesh")
		SpecialMesh_2.MeshType = Enum.MeshType.Sphere
		SpecialMesh_2.Parent = MelonPiece
	end

	MelonPiece.Name = "MelonPiece"
	MelonPiece.CFrame = value * CFrame.new(value_14)
	MelonPiece.CanQuery = false
	MelonPiece.CanTouch = false
	MelonPiece.CollisionGroup = "KatanaDebris"
	MelonPiece.Parent = Blood.folder()
	MelonPiece.AssemblyLinearVelocity = param_3
	MelonPiece.AssemblyAngularVelocity = param_4
	task.delay(7, function() --[[ Line: 175 ]]
		--[[
		Upvalues:
			[1] = MelonPiece
			[2] = TweenService
		--]]
		if MelonPiece.Parent then
			TweenService:Create(MelonPiece, TweenInfo.new(1), {
				["melonFaces"] = 1
			}):Play()
			task.delay(1, MelonPiece.Destroy, MelonPiece)
		end
	end)
end

local function split(param_5: userdata, param_6: vector, Unit: vector, delta: vector) --[[ Line: 185 ]]
	--[[
	Upvalues:
		[1] = Slicer
		[2] = MelonSize
		[3] = state_table
		[4] = throwPiece
	--]]
	local value_2 = param_5:PointToObjectSpace(param_6)
	local position = param_5:VectorToObjectSpace(Unit)
	local position_2 = position.Magnitude < 0.001 and Vector3.new(0, 1, 0) or position
	position = value_2 * 0.35
	local v_5
	value_2, v_5 = Slicer.sliceMelon(MelonSize, position, position_2, state_table)
	local Unit_2 = Unit.Unit
	position = Unit_2:Cross(delta.Magnitude <= 0.01 and Vector3.new(0, 1, 0) or delta.Unit) * 6
	task.spawn(throwPiece, value_2, param_5, Unit_2 * 4 + delta + Vector3.new(0, 3, 0), position)
	task.spawn(throwPiece, v_5, param_5, -Unit_2 * 4 + delta + Vector3.new(0, 3, 0), -position)
end

local function isMine(Attacker) --[[ Line: 201 ]]
	--[[
	Upvalues:
		[1] = localPlayer
	--]]
	local flag_2

	if localPlayer.Character == nil then
		flag_2 = false
	else
		flag_2 = Attacker.Attacker == localPlayer.Character
	end

	return flag_2
end

local function feel(value_3: number) --[[ Line: 205 ]]
	--[[
	Upvalues:
		[1] = SwordController
		[2] = Effects
		[3] = CameraLock
		[4] = SwordConfig
	--]]
	SwordController.hitStop(Effects.HitStopCut * 0.6 * value_3)
	CameraLock.shake(Effects.ShakeOnCut * 0.45 * value_3)
	CameraLock.punch(-SwordConfig.Camera.Punch * 0.6 * value_3)
end

local function stain(Marks_2, param_7: vector) --[[ Line: 212 ]]
	--[[
	Upvalues:
		[1] = MelonSize
		[2] = Colors
		[3] = Blood
	--]]
	local value_4 = Marks_2.Body.CFrame:PointToObjectSpace(param_7)
	local X = MelonSize / 2
	local position_3 = value_4 / X

	if position_3.Magnitude >= 0.001 then
		local X_2 = value_4 / position_3.Magnitude
		position_3 = X_2.X / (X.X * X.X)
		value_4 = X_2.Y / (X.Y * X.Y)
		local v_6 = X_2.Z / (X.Z * X.Z)
		local Unit_3 = Vector3.new(position_3, value_4, v_6).Unit
		local value_5 = CFrame.lookAt(X_2 + Unit_3 * 0.01, X_2 + Unit_3 * 1.01)
		local MelonStab = Instance.new("Part")
		MelonStab.Name = "MelonStab"
		MelonStab.Size = Vector3.new(0.3, 0.3, 0.03)
		MelonStab.Color = Colors.MelonFlesh
		MelonStab.Material = Enum.Material.SmoothPlastic
		MelonStab.Anchored = true
		MelonStab.CanCollide = false
		MelonStab.CanQuery = false
		MelonStab.CanTouch = false
		MelonStab.CFrame = v_2 * value_5
		MelonStab.Parent = Blood.folder()
		table.insert(Marks_2.Marks, {
			["Parent"] = nil,
			["Born"] = nil,
			["Part"] = MelonStab,
			["Offset"] = value_5
		})
	end
end

local function wobble(Body_2, param_8: vector, param_9: number) --[[ Line: 237 ]]
	local Unit_4 = Body_2.Body.CFrame:VectorToObjectSpace(param_8:Cross(Vector3.new(0, 1, 0)))
	Body_2.WobbleAxis = Unit_4.Magnitude <= 0.01 and Vector3.new(1, 0, 0) or Unit_4.Unit
	Body_2.Wobble = math.clamp(param_9, 0.05, 0.35)
	Body_2.WobbleAt = os.clock()
end

local function onMelon(Direction) --[[ Line: 244 ]]
	--[[
	Upvalues:
		[1] = collection
		[2] = split
		[3] = Blood
		[4] = stateTableState
		[5] = Sounds
		[6] = Sounds_2
		[7] = BladeBlood
		[8] = Colors
		[9] = localPlayer
		[10] = SwordController
		[11] = Effects
		[12] = CameraLock
		[13] = SwordConfig
		[14] = stain
		[15] = TweenService
	--]]
	local Result = Direction.Result
	local Melon = Direction.Melon
	local position_4 = Direction.Position

	if typeof(position_4) == "Vector3" then
		local Unit_5 = (typeof(Direction.Direction) ~= "Vector3" or Direction.Direction.Magnitude <= 0.01) and Vector3.new(0, 1, 0) or Direction.Direction.Unit
		local Unit_6 = type(Direction.Speed) ~= "number" and 8 or Direction.Speed

		if typeof(Melon) == "Instance" then
			local Marks_3 = collection[Melon]
		else
			local Marks_3 = nil
		end

		local v_7

		if Result == "Slice" or Result == "Smash" then
			local v_8 = Direction.Frame

			if typeof(v_8) == "CFrame" then
				v_8 = Direction.Frame
			elseif Marks_3 then
				v_8 = Marks_3.Body.CFrame
			else
				local cFrame = CFrame.new(position_4)
			end

			local Marks_4 = typeof(Melon) == "Instance" and collection[Melon]

			if Marks_4 then
				collection[Melon] = nil
				Marks_4.Part:Destroy()

				for index_2, part_2 in Marks_4.Marks do
					part_2.Part:Destroy()
				end
			end

			if Result ~= "Slice" then
				local v_9 = math.random() - 0.5
				local value_6 = math.random() - 0.5
				local v_10 = math.random() - 0.5
				v_7 = Vector3.new(v_9, value_6, v_10)
				local Unit_7 = v_7.Magnitude <= 0.01 and Vector3.new(1, 0, 0) or v_7.Unit
				local value_7 = Unit_6 * 0.25
				split(v_8, v_8.Position, Unit_7, Unit_5 * math.min(value_7, 8))
				Blood.spray(position_4, Vector3.new(0, 1, 0) + Unit_5 * 0.5, 30, 10, stateTableState)
				Sounds.play(Sounds_2.MelonSmash, position_4, 0.8)
				return
			end

			v_7 = Direction.Normal

			if typeof(v_7) == "Vector3" then
				v_7 = Direction.Normal
			else
				v_7 = Unit_5:Cross(Vector3.new(0, 1, 0))
			end

			local value_6 = Unit_6 * 0.15
			split(v_8, position_4, v_7, Unit_5 * math.min(value_6, 5))
			Blood.spray(position_4, Unit_5, 18, 9, stateTableState)
			Blood.spray(position_4, v_7, 6, 5, stateTableState)
			Blood.spray(position_4, -v_7, 6, 5, stateTableState)
			Sounds.play(Sounds_2.MelonSlice, position_4, 0.8)
			v_7 = Direction.Attacker

			if typeof(v_7) == "Instance" then
				BladeBlood.add(Direction.Attacker, 2, Colors.Juice)
			end

			if localPlayer.Character == nil then
				local flag_3 = false
			else
				local v_11 = Direction.Attacker == localPlayer.Character
			end

			if v_7 then
				SwordController.hitStop(Effects.HitStopCut * 0.6 * 1)
				CameraLock.shake(Effects.ShakeOnCut * 0.45 * 1)
				CameraLock.punch(-SwordConfig.Camera.Punch * 0.6 * 1)
				return
			end
		elseif Result == "Stab" then
			Blood.spray(position_4, -Unit_5, 10, 6, stateTableState)
			Sounds.play(Sounds_2.MelonStab, position_4, 0.7)

			if Marks_3 then
				stain(Marks_3, position_4)
				v_7 = Marks_3.Body.CFrame:VectorToObjectSpace(Unit_5:Cross(Vector3.new(0, 1, 0)))
				Marks_3.WobbleAxis = v_7.Magnitude <= 0.01 and Vector3.new(1, 0, 0) or v_7.Unit
				Marks_3.Wobble = 0.12
				Marks_3.WobbleAt = os.clock()
			end

			v_7 = Direction.Attacker

			if typeof(v_7) == "Instance" then
				BladeBlood.add(Direction.Attacker, 1, Colors.Juice)
			end

			if localPlayer.Character == nil then
				local flag_4 = false
			else
				local v_12 = Direction.Attacker == localPlayer.Character
			end

			if v_7 then
				SwordController.hitStop(Effects.HitStopCut * 0.6 * 0.6)
				CameraLock.shake(Effects.ShakeOnCut * 0.45 * 0.6)
				CameraLock.punch(-SwordConfig.Camera.Punch * 0.6 * 0.6)
				return
			end
		elseif Result == "Bonk" then
			Sounds.play(Sounds_2.MelonBonk, position_4, 0.45)

			if Marks_3 then
				local v_13 = Unit_6 / 40
				Unit_6 = Marks_3.Body.CFrame:VectorToObjectSpace(Unit_5:Cross(Vector3.new(0, 1, 0)))
				Marks_3.WobbleAxis = Unit_6.Magnitude <= 0.01 and Vector3.new(1, 0, 0) or Unit_6.Unit
				Marks_3.Wobble = math.clamp(v_13, 0.05, 0.35)
				Marks_3.WobbleAt = os.clock()
				return
			end
		elseif Result == "Vanish" and (Marks_3 and typeof(Melon) == "Instance") then
			collection[Melon] = nil
			local collectionTable = { Marks_3.Part }

			for index_3, part_3 in Marks_3.Marks do
				table.insert(collectionTable, part_3.Part)
			end

			for index_4, collection_2 in collectionTable do
				TweenService:Create(collection_2, TweenInfo.new(0.35), {
					["Offset"] = 1
				}):Play()
				task.delay(0.4, collection_2.Destroy, collection_2)
			end
		end
	end
end

local tweenInfo = TweenInfo.new(1, Enum.EasingStyle.Back, Enum.EasingDirection.Out)

local function update() --[[ Line: 313 ]]
	--[[
	Upvalues:
		[1] = collection
		[2] = TweenService
		[3] = tweenInfo
		[4] = MelonSize
	--]]
	local value_8 = os.clock()
	local flagTable = {}
	local v_14 = {}

	for Parent_2, collection_3 in collection do
		local Body_3 = collection_3.Body
		local Marks_5

		if Body_3.Parent == nil or Parent_2.Parent == nil then
			Marks_5 = collection[Parent_2]

			if Marks_5 then
				collection[Parent_2] = nil
				Marks_5.Part:Destroy()

				for index_5, part_4 in Marks_5.Marks do
					part_4.Part:Destroy()
				end
			end
		else
			Marks_5 = value_8 - collection_3.Born

			if Marks_5 < 0.28 then
				local value_9 = TweenService:GetValue(Marks_5 / 0.28, tweenInfo.EasingStyle, tweenInfo.EasingDirection)
				collection_3.Part.Size = MelonSize * math.max(0.05, value_9)
			elseif collection_3.Part.Size ~= MelonSize then
				collection_3.Part.Size = MelonSize
			end

			if collection_3.Wobble > 0 then
				local value_10 = value_8 - collection_3.WobbleAt
				local value_11 = value_10 * 22
				local value_12 = collection_3.Wobble * math.sin(value_11)
				value_11 = -value_10 * 5
				local value_13 = value_12 * math.exp(value_11)

				if value_10 > 1.5 then
					collection_3.Wobble = 0
				end

				local cFrame_2 = CFrame.new(0, -MelonSize.Y / 2, 0)
				local v_15 = value_9 * cFrame_2 * CFrame.fromAxisAngle(collection_3.WobbleAxis, value_13) * cFrame_2:Inverse()
			end

			table.insert(flagTable, collection_3.Part)
			table.insert(v_14, Body_3.CFrame)

			for index_6, Offset in collection_3.Marks do
				table.insert(flagTable, Offset.Part)
				local v_16 = value_9 * Offset.Offset
				table.insert(v_14, v_16)
			end
		end
	end

	if #flagTable > 0 then
		workspace:BulkMoveTo(flagTable, v_14, Enum.BulkMoveMode.FireCFrameChanged)
	end
end

local function start() --[[ Line: 352 ]]
	--[[
	Upvalues:
		[1] = CollectionService
		[2] = collection
		[3] = getTemplate
		[4] = MelonSize
		[5] = Blood
		[6] = onAdded
		[7] = RunService
		[8] = update
		[9] = ReplicatedStorage
		[10] = onMelon
	--]]
	for index_7, Parent_3 in CollectionService:GetTagged("Watermelon") do
		if not Parent_3:IsA("Model") or collection[Parent_3] then
			continue
		end

		task.spawn(function() --[[ Line: 126 ]]
			--[[
			Upvalues:
				[1] = Parent_3
				[2] = getTemplate
				[3] = MelonSize
				[4] = Blood
				[5] = collection
			--]]
			local Body_4 = Parent_3:WaitForChild("Body", 10)

			if Body_4 == nil or (Parent_3.Parent == nil or Parent_3:GetAttribute("Gone")) then
				return
			else
				local gui_2 = getTemplate():Clone()
				gui_2.Size = MelonSize * 0.2
				gui_2.CFrame = Body_4.CFrame
				gui_2.Parent = Blood.folder()

				if collection[Parent_3] or Parent_3.Parent == nil then
					gui_2:Destroy()
				else
					collection[Parent_3] = {
						["Size"] = nil,
						nil,
						["Color"] = nil,
						["Enum"] = 0,
						["SmoothPlastic"] = 0,
						["SpecialMesh"] = Vector3.new(1, 0, 0),
						["Sphere"] = nil,
						["Part"] = gui_2,
						["Body"] = Body_4,
						["Born"] = os.clock(),
						["Marks"] = {}
					}
				end
			end
		end)
	end

	CollectionService:GetInstanceAddedSignal("Watermelon"):Connect(onAdded)
	CollectionService:GetInstanceRemovedSignal("Watermelon"):Connect(function(param_10) --[[ Line: 357 ]]
		--[[
		Upvalues:
			[1] = collection
		--]]
		local Marks_6 = param_10:IsA("Model") and collection[param_10]

		if Marks_6 then
			collection[param_10] = nil
			Marks_6.Part:Destroy()

			for index_8, part_5 in Marks_6.Marks do
				part_5.Part:Destroy()
			end
		end
	end)
	RunService.RenderStepped:Connect(update)
	task.spawn(getTemplate)
	task.spawn(function() --[[ Line: 364 ]]
		--[[
		Upvalues:
			[1] = ReplicatedStorage
			[2] = onMelon
		--]]
		ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Combat").OnClientEvent:Connect(function(arguments, flag_5) --[[ Line: 367 ]]
			--[[
			Upvalues:
				[1] = onMelon
			--]]
			if arguments == "Melon" and type(flag_5) == "table" then
				onMelon(flag_5)
			end
		end)
	end)
end
v_1.start = start

return v_1
