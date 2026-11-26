-- [[ game.StarterPlayer.StarterPlayerScripts.Client.CameraLock ]]
-- Decompiled with x2125.xyz
local CollectionService = game:GetService("CollectionService")
local GuiService = game:GetService("GuiService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local ArenaLayout = require(Shared.ArenaLayout)
local DojoLayout = require(Shared.DojoLayout)
local Fighting = require(Shared.Fighting)
local TrainingSchool = require(Shared.TrainingSchool)
local Ghost = require(Shared.Ghost)
local SwordConfig = require(Shared.SwordConfig)
local BehindWarning = require(script.Parent.BehindWarning)
local CameraViews = require(script.Parent.CameraViews)
local Keybinds = require(script.Parent.Keybinds)
local InputMode = require(script.Parent.InputMode)
local Invisible = require(script.Parent.Invisible)
local UIState = require(script.Parent.UIState)
local camera = SwordConfig.Camera
local amount = 0
local localPlayer = Players.LocalPlayer
local toggleFrontViewTable = {}
local v_u_1 = nil
local flag = true
local flag_2 = false
local flag_3 = false
local state_table = {
	["StrawTarget"] = nil,
	["TempleGhost"] = (-1 / 0),
	["GetAttribute"] = nil
}
local param = nil
local param_2 = nil
local param_3 = nil
local stateTableState = nil
local flag_4 = false
local flag_5 = false
local flag_6 = false
local flag_7 = false
local amount_2 = 0
local amount_3 = -0.2
local amount_4 = 0
local amount_5 = 0
local amount_6 = 0
local amount_7 = 0
local flag_8 = 0
local value = 0
local amount_8 = 0
local amount_9 = 0
local FaceOpponent = nil
local amount_10 = 0
local Unit = nil
local LookVector_8 = nil
local value_2 = nil
local position = Vector3.new(0, 0, 0)
local stateTableTable = nil
local stateTableData = {
	["Duel"] = 0,
	["Place"] = 0,
	["canHit"] = 0,
	["mayFight"] = 0
}

local function view() --[[ Line: 265 ]]
	--[[
	Upvalues:
		[1] = CameraViews
		[2] = UIState
		[3] = InputMode
		[4] = camera
		[5] = stateTableData
	--]]
	local Distance = CameraViews.seat(UIState.Settings.CameraView)

	if not InputMode.isTouch() then
		return Distance
	end

	local TouchZoom = camera.TouchZoom
	local state_table_2 = stateTableData
	local state_table_3 = stateTableData
	local state_table_4 = stateTableData
	local state_table_5 = stateTableData
	local v_2 = Distance.Distance * TouchZoom
	local v_3 = 1.6 + (Distance.Height - 1.6) * TouchZoom
	local v_4 = Distance.Side * TouchZoom
	state_table_2.Distance = v_2
	state_table_3.Height = v_3
	state_table_4.Side = v_4
	state_table_5.LookAt = Distance.LookAt
	return stateTableData
end

local function seat() --[[ Line: 277 ]]
	--[[
	Upvalues:
		[1] = CameraViews
		[2] = UIState
		[3] = InputMode
		[4] = camera
		[5] = stateTableData
	--]]
	local Distance_2 = CameraViews.seat(UIState.Settings.CameraView)

	if not InputMode.isTouch() then
		return Distance_2
	end

	local TouchZoom_2 = camera.TouchZoom
	local state_table_6 = stateTableData
	local state_table_7 = stateTableData
	local state_table_8 = stateTableData
	local state_table_9 = stateTableData
	local v_5 = Distance_2.Distance * TouchZoom_2
	local v_6 = 1.6 + (Distance_2.Height - 1.6) * TouchZoom_2
	local v_7 = Distance_2.Side * TouchZoom_2
	state_table_6.Distance = v_5
	state_table_7.Height = v_6
	state_table_8.Side = v_7
	state_table_9.LookAt = Distance_2.LookAt
	return stateTableData
end
toggleFrontViewTable.seat = seat

local function standFolder(param_4: string) --[[ Line: 287 ]]
	local Arena = workspace:FindFirstChild("Arena")

	if Arena then
		Arena = Arena:FindFirstChild(param_4)
	end

	return Arena
end

local function isStand(Parent: userdata?) --[[ Line: 292 ]]
	--[[
	Upvalues:
		[1] = ArenaLayout
	--]]
	local Parent_2

	if Parent then
		Parent_2 = Parent.Parent
	else
		Parent_2 = Parent
	end

	if Parent_2 ~= nil and (Parent_2.Name == "GhostStands" or Parent_2.Name == "TempleRoad") then
		local Name = Parent_2.Name
		local v_8 = workspace:FindFirstChild("Arena")

		if v_8 then
			v_8 = v_8:FindFirstChild(Name)
		end

		if Parent_2 == v_8 then
			v_8 = Parent:FindFirstChild("Fire")
			local flag_9 = v_8 ~= nil and v_8:IsA("BasePart")

			if flag_9 then
				flag_9 = Parent_2.Name == "GhostStands" and true or ArenaLayout.inBossArena(v_8.Position.X, v_8.Position.Z, 0)
			end

			return flag_9
		end
	end

	return false
end

local function isDummy(flag_10: userdata?) --[[ Line: 304 ]]
	--[[
	Upvalues:
		[1] = CollectionService
	--]]
	local flag_11

	if flag_10 == nil then
		flag_11 = false
	else
		flag_11 = CollectionService:HasTag(flag_10, "TrainingDummy")
	end

	return flag_11
end

local function isPole(flag_12: userdata?) --[[ Line: 310 ]]
	--[[
	Upvalues:
		[1] = CollectionService
	--]]
	local flag_13 = flag_12 == nil or CollectionService:HasTag(flag_12, "StrawTarget")

	if not flag_13 then
		if flag_12 == nil then
			flag_13 = false
		else
			flag_13 = CollectionService:HasTag(flag_12, "TrainingDummy")
		end
	end

	return flag_13
end

local function rootOf(gui: userdata?) --[[ Line: 314 ]]
	--[[
	Upvalues:
		[1] = isStand
		[2] = CollectionService
	--]]
	if gui == nil then
		return nil
	elseif gui.Name == "TempleGhost" and (gui:GetAttribute("Teleporting") == true and gui == workspace:FindFirstChild("TempleGhost")) then
		return nil
	else
		local v_9

		if isStand(gui) then
			v_9 = gui:FindFirstChild("Fire")

			if v_9 and v_9:IsA("BasePart") then
				return v_9
			else
				return nil
			end
		elseif CollectionService:HasTag(gui, "Watermelon") then
			if gui.Parent == nil or (gui:GetAttribute("Gone") or gui:GetAttribute("Kicked")) then
				return nil
			else
				return gui.PrimaryPart
			end
		else
			if gui == nil then
				v_9 = false
			else
				v_9 = CollectionService:HasTag(gui, "TrainingDummy")
			end

			if v_9 then
				if gui.Parent == nil then
					return nil
				else
					return gui.PrimaryPart
				end
			else
				v_9 = gui == nil or CollectionService:HasTag(gui, "StrawTarget")

				if not v_9 then
					if gui == nil then
						v_9 = false
					else
						v_9 = CollectionService:HasTag(gui, "TrainingDummy")
					end
				end

				if v_9 then
					if gui.Parent == nil then
						v_9 = false
					else
						v_9 = gui:FindFirstChild("Roll")
					end

					if v_9 and v_9:IsA("BasePart") then
						return v_9
					else
						return nil
					end
				else
					v_9 = gui:FindFirstChildOfClass("Humanoid")

					if v_9 == nil or (v_9.Health <= 0 or gui.Parent == nil) then
						return nil
					else
						return gui:FindFirstChild("HumanoidRootPart")
					end
				end
			end
		end
	end
end

local function couldFight(Peaceful, Exiting) --[[ Line: 356 ]]
	--[[
	Upvalues:
		[1] = Fighting
	--]]
	if Peaceful.Ghost or Exiting.Ghost then
		return false
	end

	if Peaceful.School or Exiting.School then
		local flag_14 = Peaceful.School == true and Exiting.School == true and not (Peaceful.Exiting or Exiting.Exiting)

		if flag_14 then
			flag_14 = Fighting.canKick(Peaceful, Exiting)
		end

		return flag_14
	end

	if Peaceful.Duel ~= Exiting.Duel or not Fighting.canFight(Exiting) then
		return false
	end

	if Peaceful.Place ~= nil then
		return Fighting.canHit(Peaceful, Exiting)
	end

	local Peaceful_2 = Peaceful.Peaceful

	if Peaceful_2 then
		local v_10 = Peaceful.Duel == nil
	end

	return Fighting.mayFight(Exiting.Place, Peaceful.Level, Peaceful.Home, Peaceful_2)
end

local function livingGhost() --[[ Line: 376 ]]
	local TempleGhost = workspace:FindFirstChild("TempleGhost")

	if TempleGhost and (TempleGhost:IsA("Model") and not TempleGhost:GetAttribute("Fading")) then
		local humanoid = TempleGhost:FindFirstChildOfClass("Humanoid")
		local HumanoidRootPart = TempleGhost:FindFirstChild("HumanoidRootPart")

		if TempleGhost.Parent and (humanoid and (humanoid.Health > 0 and (HumanoidRootPart and HumanoidRootPart:IsA("BasePart")))) then
			return TempleGhost
		else
			return nil
		end
	else
		return nil
	end
end

local function ghostTarget(delta: userdata, flag_15: number, flag_16: boolean?) --[[ Line: 389 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = livingGhost
		[3] = v_u_1
	--]]
	if localPlayer:GetAttribute("GhostSealed") == true and localPlayer:GetAttribute("GhostExiting") ~= true then
		local value_3 = livingGhost()

		if value_3 == nil then
			return nil
		elseif value_3:GetAttribute("Teleporting") == true then
			if flag_16 then
				return value_3
			else
				return nil
			end
		elseif v_u_1 == value_3 then
			return value_3
		elseif flag_15 < (value_3:FindFirstChild("HumanoidRootPart").Position - delta.Position).Magnitude then
			return nil
		else
			return value_3
		end
	else
		return nil
	end
end

local function inGhostArena(position_2: userdata?) --[[ Line: 408 ]]
	--[[
	Upvalues:
		[1] = Ghost
		[2] = localPlayer
		[3] = DojoLayout
		[4] = ArenaLayout
	--]]
	local flag_17 = position_2 ~= nil and Ghost.fightReleased() and (localPlayer:GetAttribute("InDojo") ~= true and not DojoLayout.inDojo(position_2.Position))

	if flag_17 then
		flag_17 = ArenaLayout.onBossGround(position_2.Position)
	end

	return flag_17
end

local function syncArena(position_3: userdata?) --[[ Line: 414 ]]
	--[[
	Upvalues:
		[1] = Ghost
		[2] = localPlayer
		[3] = DojoLayout
		[4] = ArenaLayout
		[5] = flag_2
		[6] = flag_3
		[7] = v_u_1
	--]]
	local flag_18 = position_3 ~= nil and Ghost.fightReleased() and (localPlayer:GetAttribute("InDojo") ~= true and not DojoLayout.inDojo(position_3.Position))

	if flag_18 then
		flag_18 = ArenaLayout.onBossGround(position_3.Position)
	end

	if flag_18 ~= flag_2 then
		flag_3 = false
		v_u_1 = nil
	end

	flag_2 = flag_18
	return flag_18
end

local function stands(delta_2: userdata, flag_19: number) --[[ Line: 426 ]]
	--[[
	Upvalues:
		[1] = isStand
		[2] = rootOf
	--]]
	local collection = {}

	for index, entry in { "GhostStands", "TempleRoad" } do
		local Arena_2 = workspace:FindFirstChild("Arena")

		if Arena_2 then
			Arena_2 = Arena_2:FindFirstChild(entry)
		end

		if not Arena_2 then
			continue
		end

		for index_2, entry_2 in Arena_2:GetChildren() do
			local position_4

			if entry_2:IsA("Model") and isStand(entry_2) then
				position_4 = rootOf(entry_2)
			else
				position_4 = nil
			end

			if not position_4 or (position_4.Position - delta_2.Position).Magnitude > flag_19 then
				continue
			end

			table.insert(collection, entry_2)
		end
	end

	table.sort(collection, function(param_5, param_6) --[[ Line: 439 ]]
		--[[
		Upvalues:
			[1] = rootOf
		--]]
		local position_5 = rootOf(param_5).Position
		local position_6 = rootOf(param_6).Position

		if position_5.X == position_6.X then
			return position_5.Z < position_6.Z
		else
			return position_5.X < position_6.X
		end
	end)
	local Magnitude = (1 / 0)

	for index_3, collection_2 in collection do
		local Magnitude_2 = (rootOf(collection_2).Position - delta_2.Position).Magnitude

		if Magnitude_2 >= Magnitude then
			continue
		end

		local collection_3 = collection_2
		Magnitude = Magnitude_2
	end

	return collection, nil
end

local function cycleArena() --[[ Line: 454 ]]
	--[[
	Upvalues:
		[1] = rootOf
		[2] = localPlayer
		[3] = Ghost
		[4] = DojoLayout
		[5] = ArenaLayout
		[6] = flag_2
		[7] = flag_3
		[8] = v_u_1
		[9] = flag
		[10] = Fighting
		[11] = UIState
		[12] = ghostTarget
		[13] = camera
		[14] = stands
		[15] = livingGhost
	--]]
	local position_7 = rootOf(localPlayer.Character)
	local flag_20 = position_7 ~= nil and Ghost.fightReleased() and (localPlayer:GetAttribute("InDojo") ~= true and not DojoLayout.inDojo(position_7.Position))

	if flag_20 then
		local v_11 = ArenaLayout.onBossGround(position_7.Position)
	end

	if not flag_20 then
		return false
	end

	flag_20 = position_7 ~= nil and Ghost.fightReleased() and (localPlayer:GetAttribute("InDojo") ~= true and not DojoLayout.inDojo(position_7.Position))

	if flag_20 then
		local v_12 = ArenaLayout.onBossGround(position_7.Position)
	end

	if flag_20 ~= flag_2 then
		flag_3 = false
		v_u_1 = nil
	end

	flag_2 = flag_20

	if not flag or (Fighting.calmWait(localPlayer) > 0 or UIState.Forging) then
		return true
	end

	local flag_21 = ghostTarget(position_7, camera.LockRange, true)
	local flagTable, v_13 = stands(position_7, camera.LockRange)

	if flag_21 == nil then
		if livingGhost() == nil then
			position_7 = table.find(flagTable, v_u_1)

			if position_7 then
				v_13 = flagTable[position_7 % #flagTable + 1]
			end

			flag_3 = v_13 ~= nil
		end

		return true
	end

	if v_u_1 == flag_21 then
		flagTable = v_13 ~= nil
	else
		flagTable = false
	end

	if flagTable then
		flag_21 = v_13
	end

	v_u_1 = flag_21
	return true
end

local function lookedStand(param_7: userdata) --[[ Line: 480 ]]
	--[[
	Upvalues:
		[1] = stands
		[2] = camera
		[3] = rootOf
	--]]
	local camera_2 = workspace.CurrentCamera

	if camera_2 == nil then
		return nil
	end

	local collection_4 = stands(param_7, camera.LockRange)
	local position_8 = camera_2.CFrame.Position
	local LookVector = camera_2.CFrame.LookVector
	local flag_22 = 0.10471975511965978

	for index_4, collection_5 in collection_4 do
		local Unit_2 = rootOf(collection_5).Position - position_8

		if Unit_2.Magnitude <= 0.001 then
			continue
		end

		local flag_23 = Unit_2.Unit:Dot(LookVector)
		Unit_2 = math.clamp(flag_23, -1, 1)
		flag_23 = math.acos(Unit_2)

		if flag_23 < flag_22 then
			local collection_6 = collection_5
			flag_22 = flag_23
		end
	end

	return nil
end

local function opponents(param_8: number?) --[[ Line: 508 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = rootOf
		[3] = UIState
		[4] = Fighting
		[5] = TrainingSchool
		[6] = camera
		[7] = Ghost
		[8] = DojoLayout
		[9] = ArenaLayout
		[10] = ghostTarget
		[11] = CollectionService
		[12] = Invisible
		[13] = couldFight
		[14] = Players
	--]]
	local character = localPlayer.Character
	local position_9 = rootOf(character)

	if position_9 == nil or (character == nil or (UIState.FreeCam or (Fighting.calmWait(localPlayer) > 0 or TrainingSchool.inRing(position_9.Position)))) then
		return {}
	end

	local param_9 = param_8 or camera.LockRange
	local flag_24 = position_9 ~= nil and Ghost.fightReleased() and (localPlayer:GetAttribute("InDojo") ~= true and not DojoLayout.inDojo(position_9.Position))

	if flag_24 then
		local v_14 = ArenaLayout.onBossGround(position_9.Position)
	end

	if flag_24 then
		local v_15 = ghostTarget(position_9, param_9)
		return v_15 and { v_15 } or {}
	end

	local flag_25 = localPlayer:GetAttribute("InDojo") == true and true or DojoLayout.inDojo(position_9.Position)
	local flag_26

	if flag_25 then
		flag_26 = DojoLayout.slotOf(position_9.Position)
	else
		flag_26 = nil
	end

	local v_16 = Fighting.of(character)
	local v_17 = {}
	local collectionTable = {}
	local v_18

	if flag_25 then
		v_18 = CollectionService:GetTagged("Watermelon")
	else
		v_18 = CollectionService:GetTagged("Fighter")
	end

	for index_5, Watermelon in v_18 do
		local position_10 = Watermelon ~= character and not Invisible.hides(Watermelon)

		if position_10 then
			position_10 = rootOf(Watermelon)
		end

		if not position_10 then
			continue
		end

		local Magnitude_3 = (position_10.Position - position_9.Position).Magnitude
		local state_table_10

		if flag_25 then
			if flag_26 == nil then
				state_table_10 = false
			else
				state_table_10 = DojoLayout.slotOf(position_10.Position) == flag_26
			end
		else
			state_table_10 = couldFight(v_16, Fighting.of(Watermelon))
		end

		if state_table_10 and Magnitude_3 <= param_9 then
			state_table_10 = {
				["TempleRoad"] = nil,
				["Fire"] = nil,
				["Model"] = Watermelon,
				["Distance"] = Magnitude_3
			}
			table.insert(v_17, state_table_10)

			if Players:GetPlayerFromCharacter(Watermelon) then
				table.insert(collectionTable, state_table_10)
			end
		end
	end

	if flag_25 or UIState.Settings.LockTarget ~= "Players" then
		collectionTable = v_17
	elseif #collectionTable <= 0 then
		collectionTable = v_17
	end

	table.sort(collectionTable, function(Distance_3, Distance_4) --[[ Line: 544 ]]
		return Distance_3.Distance < Distance_4.Distance
	end)
	v_17 = {}

	if flag_25 then
		flag_25 = nil
	else
		flag_25 = ghostTarget(position_9, param_9)
	end

	if flag_25 then
		table.insert(v_17, flag_25)
	end

	for index_6, collection_7 in collectionTable do
		table.insert(v_17, collection_7.Model)
	end

	return v_17
end

local function poles(param_10: number?) --[[ Line: 564 ]]
	--[[
	Upvalues:
		[1] = rootOf
		[2] = localPlayer
		[3] = UIState
		[4] = DojoLayout
		[5] = Fighting
		[6] = TrainingSchool
		[7] = camera
		[8] = CollectionService
	--]]
	local position_11 = rootOf(localPlayer.Character)

	if position_11 == nil or (UIState.FreeCam or (localPlayer:GetAttribute("InDojo") == true or (DojoLayout.inDojo(position_11.Position) or (Fighting.calmWait(localPlayer) > 0 or TrainingSchool.inRing(position_11.Position))))) then
		return {}
	end

	local param_11 = param_10 or camera.LockRange
	local collectionState = {}

	for index_7, entry_3 in { "StrawTarget", "TrainingDummy" } do
		for index_8, entry_4 in CollectionService:GetTagged(entry_3) do
			local position_12 = rootOf(entry_4)
			local MagnitudeTable = not position_12 and (1 / 0) or (position_12.Position - position_11.Position).Magnitude

			if MagnitudeTable > param_11 then
				continue
			end

			table.insert(collectionState, {
				["standFolder"] = nil,
				["Parent"] = nil,
				["Model"] = entry_4,
				["Distance"] = MagnitudeTable
			})
		end
	end

	table.sort(collectionState, function(Distance_5, Distance_6) --[[ Line: 580 ]]
		return Distance_5.Distance < Distance_6.Distance
	end)
	local MagnitudeTable = {}

	for index_9, collection_8 in collectionState do
		table.insert(MagnitudeTable, collection_8.Model)
	end

	return MagnitudeTable
end

local function getTarget() --[[ Line: 590 ]]
	--[[
	Upvalues:
		[1] = v_u_1
	--]]
	return v_u_1
end
toggleFrontViewTable.getTarget = getTarget

local function targetRoot() --[[ Line: 597 ]]
	--[[
	Upvalues:
		[1] = rootOf
		[2] = v_u_1
	--]]
	return rootOf(v_u_1)
end
toggleFrontViewTable.targetRoot = targetRoot

local function onPole() --[[ Line: 602 ]]
	--[[
	Upvalues:
		[1] = v_u_1
		[2] = CollectionService
	--]]
	local Name_2 = v_u_1
	local flag_27 = Name_2 == nil or CollectionService:HasTag(Name_2, "StrawTarget")

	if not flag_27 then
		if Name_2 == nil then
			flag_27 = false
		else
			flag_27 = CollectionService:HasTag(Name_2, "TrainingDummy")
		end
	end

	return flag_27
end
toggleFrontViewTable.onPole = onPole

local function onDummy() --[[ Line: 607 ]]
	--[[
	Upvalues:
		[1] = v_u_1
		[2] = CollectionService
	--]]
	local flag_28

	if v_u_1 == nil then
		flag_28 = false
	else
		flag_28 = CollectionService:HasTag(v_1, "TrainingDummy")
	end

	return flag_28
end
toggleFrontViewTable.onDummy = onDummy

local function onStand() --[[ Line: 611 ]]
	--[[
	Upvalues:
		[1] = isStand
		[2] = v_u_1
	--]]
	return isStand(v_u_1)
end
toggleFrontViewTable.onStand = onStand

local function onPlace() --[[ Line: 617 ]]
	--[[
	Upvalues:
		[1] = stateTableState
		[2] = flag
		[3] = flag_4
		[4] = rootOf
		[5] = localPlayer
		[6] = Ghost
		[7] = DojoLayout
		[8] = ArenaLayout
	--]]
	local flag_29 = stateTableState ~= nil and (flag and not flag_4)

	if flag_29 then
		local position_13 = rootOf(localPlayer.Character)
		local flag_30 = position_13 ~= nil and Ghost.fightReleased() and (localPlayer:GetAttribute("InDojo") ~= true and not DojoLayout.inDojo(position_13.Position))

		if flag_30 then
			local v_19 = ArenaLayout.onBossGround(position_13.Position)
		end

		flag_29 = not flag_30
	end

	return flag_29
end

local function attacker() --[[ Line: 623 ]]
	--[[
	Upvalues:
		[1] = opponents
		[2] = localPlayer
	--]]
	for index_10, entry_5 in opponents(30) do
		if entry_5:GetAttribute("LockedOnto") ~= localPlayer.UserId or not canSee(entry_5) then
			continue
		end

		return entry_5
	end

	return nil
end

local function setPlace(self: vector?, flag_31: string?) --[[ Line: 636 ]]
	--[[
	Upvalues:
		[1] = stateTableState
		[2] = flag_5
		[3] = flag_4
		[4] = UIState
		[5] = flag
	--]]
	if self == nil or flag_31 == nil then
		stateTableState = nil
		flag_5 = false
	else
		if stateTableState == nil or stateTableState.Name ~= flag_31 then
			flag_5 = not flag_4
		end

		stateTableState = {
			["seat"] = nil,
			nil,
			["Point"] = self,
			["Name"] = flag_31
		}

		if flag_5 and not UIState.Forging then
			flag = true
			flag_5 = false
		end
	end
end
toggleFrontViewTable.setPlace = setPlace

local function place() --[[ Line: 654 ]]
	--[[
	Upvalues:
		[1] = stateTableState
		[2] = flag
		[3] = flag_4
		[4] = rootOf
		[5] = localPlayer
		[6] = Ghost
		[7] = DojoLayout
		[8] = ArenaLayout
		[9] = v_u_1
	--]]
	local flag_32 = stateTableState ~= nil and (flag and not flag_4)

	if flag_32 then
		local position_14 = rootOf(localPlayer.Character)
		local flag_33 = position_14 ~= nil and Ghost.fightReleased() and (localPlayer:GetAttribute("InDojo") ~= true and not DojoLayout.inDojo(position_14.Position))

		if flag_33 then
			local v_20 = ArenaLayout.onBossGround(position_14.Position)
		end

		flag_32 = not flag_33
	end

	if flag_32 and v_u_1 == nil then
		return stateTableState.Name
	else
		return nil
	end
end
toggleFrontViewTable.place = place

local function nearPlayer(flag_34: userdata) --[[ Line: 662 ]]
	--[[
	Upvalues:
		[1] = rootOf
		[2] = localPlayer
		[3] = Players
	--]]
	local position_15 = rootOf(localPlayer.Character)
	local position_16 = rootOf(flag_34)
	local flag_35

	if Players:GetPlayerFromCharacter(flag_34) == nil or (position_15 == nil or position_16 == nil) then
		flag_35 = false
	else
		flag_35 = (position_16.Position - position_15.Position).Magnitude <= 30
	end

	return flag_35
end

local function ranked(collection_9) --[[ Line: 670 ]]
	--[[
	Upvalues:
		[1] = rootOf
		[2] = localPlayer
		[3] = Players
	--]]
	local valueTable = {}
	local v_21 = {}

	for index_11, collection_10 in collection_9 do
		local position_17 = rootOf(localPlayer.Character)
		local position_18 = rootOf(collection_10)
		local flag_36

		if Players:GetPlayerFromCharacter(collection_10) == nil or (position_17 == nil or position_18 == nil) then
			flag_36 = false
		else
			flag_36 = (position_18.Position - position_17.Position).Magnitude <= 30
		end

		if flag_36 then
			flag_36 = valueTable
		else
			flag_36 = v_21
		end

		table.insert(flag_36, collection_10)
	end

	table.move(v_21, 1, #v_21, #valueTable + 1, valueTable)
	return valueTable
end

local function cycleOrder(collection_11) --[[ Line: 682 ]]
	--[[
	Upvalues:
		[1] = rootOf
		[2] = localPlayer
		[3] = ranked
	--]]
	local position_19 = rootOf(localPlayer.Character)
	local valueState = {}
	local v_22 = {}

	for index_12, collection_12 in collection_11 do
		local positionTable = rootOf(collection_12)

		if (not (position_19 and positionTable) and (1 / 0) or (positionTable.Position - position_19.Position).Magnitude) <= 15 then
			positionTable = valueState
		else
			positionTable = v_22
		end

		table.insert(positionTable, collection_12)
	end

	local positionTable = ranked(v_22)
	table.move(positionTable, 1, #positionTable, #valueState + 1, valueState)
	return valueState
end

local raycastParams = RaycastParams.new()
raycastParams.FilterType = Enum.RaycastFilterType.Include

local function lookedStraightAt(collection_13) --[[ Line: 699 ]]
	--[[
	Upvalues:
		[1] = raycastParams
		[2] = rootOf
	--]]
	local camera_3 = workspace.CurrentCamera

	if camera_3 == nil or #collection_13 == 0 then
		return nil
	end

	local position_20 = camera_3.CFrame.Position
	local LookVector_2 = camera_3.CFrame.LookVector
	raycastParams.FilterDescendantsInstances = collection_13
	camera_3 = workspace:Raycast(position_20, LookVector_2 * 1000, raycastParams)

	if camera_3 then
		for index_13, collection_14 in collection_13 do
			if not camera_3.Instance:IsDescendantOf(collection_14) then
				continue
			end

			return collection_14
		end
	end

	local flag_37 = 0.10471975511965978

	for index_14, collection_15 in collection_13 do
		local Unit_3 = rootOf(collection_15)

		if Unit_3 then
			Unit_3 = Unit_3.Position - position_20
		end

		if not Unit_3 or Unit_3.Magnitude <= 0.001 then
			continue
		end

		local flag_38 = Unit_3.Unit:Dot(LookVector_2)
		Unit_3 = math.clamp(flag_38, -1, 1)
		flag_38 = math.acos(Unit_3)

		if flag_38 <= flag_37 then
			local collection_16 = collection_15
			flag_37 = flag_38
		end
	end

	return nil
end

local function lookedAt(collection_17) --[[ Line: 731 ]]
	--[[
	Upvalues:
		[1] = rootOf
		[2] = localPlayer
		[3] = Players
	--]]
	local camera_4 = workspace.CurrentCamera

	if camera_4 == nil then
		return nil
	end

	local position_21 = camera_4.CFrame.Position
	local LookVector_3 = camera_4.CFrame.LookVector
	local flag_39 = false
	local flag_40 = (1 / 0)

	for index_15, collection_18 in collection_17 do
		local Unit_4 = rootOf(collection_18)

		if Unit_4 then
			Unit_4 = Unit_4.Position - position_21
		end

		if not Unit_4 or Unit_4.Magnitude <= 0.001 then
			continue
		end

		local value_4 = Unit_4.Unit:Dot(LookVector_3)
		local flag_41 = math.clamp(value_4, -1, 1)
		value_4 = math.acos(flag_41)
		flag_41 = value_4 + Unit_4.Magnitude * 0.002
		Unit_4 = rootOf(localPlayer.Character)
		local position_22 = rootOf(collection_18)
		local flag_42

		if Players:GetPlayerFromCharacter(collection_18) == nil or (Unit_4 == nil or position_22 == nil) then
			flag_42 = false
		else
			flag_42 = (position_22.Position - Unit_4.Position).Magnitude <= 30
		end

		if value_4 <= 0.6108652381980153 and (flag_42 and not flag_39 or flag_42 == flag_39 and flag_41 < flag_40) then
			local collection_19 = collection_18
			flag_40 = flag_41
			flag_39 = flag_42
		end
	end

	return nil
end

local raycastParams_2 = RaycastParams.new()
raycastParams_2.FilterType = Enum.RaycastFilterType.Exclude
raycastParams_2.IgnoreWater = true

local function canSee(param_12: userdata) --[[ Line: 770 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = rootOf
		[3] = CollectionService
		[4] = raycastParams_2
	--]]
	local v_23 = localPlayer.Character

	if v_23 then
		local v_26 = v_23:FindFirstChild("Head") or rootOf(v_23)
	else
		local v_26 = v_23
	end

	local position_23 = rootOf(param_12)

	if v_26 == nil or (not v_26:IsA("BasePart") or position_23 == nil) then
		return false
	end

	local position_24 = v_26.Position
	local v_26 = CollectionService:GetTagged("Fighter")
	table.insert(v_26, param_12)

	if v_23 then
		table.insert(v_26, v_23)
	end

	v_23 = workspace:FindFirstChild("KatanaFX")

	if v_23 then
		table.insert(v_26, v_23)
	end

	v_23 = param_12:FindFirstChild("Head")
	local collectionData = { position_23.Position }

	if v_23 and v_23:IsA("BasePart") then
		table.insert(collectionData, 1, v_23.Position)
	end

	for index_16, collection_20 in collectionData do
		position_23 = table.clone(v_26)

		for index_17 = 1, 6 do
			raycastParams_2.FilterDescendantsInstances = position_23
			local Instance = workspace:Raycast(position_24, collection_20 - position_24, raycastParams_2)

			if Instance == nil then
				break
			end

			local Instance_2 = Instance.Instance

			if Instance_2:IsA("Terrain") or Instance_2:IsA("BasePart") and (1 - Instance_2.Transparency) * (1 - Instance_2.LocalTransparencyModifier) >= 0.05 then
				local flag_43 = true
				break
			end

			table.insert(position_23, Instance_2)
		end

		if false then
			continue
		end

		return true
	end

	return false
end

local function seenOf(collection_21) --[[ Line: 816 ]]
	--[[
	Upvalues:
		[1] = canSee
	--]]
	local v_27 = {}

	for index_18, collection_22 in collection_21 do
		if not canSee(collection_22) then
			continue
		end

		table.insert(v_27, collection_22)
	end

	return v_27
end

local function pick(param_13) --[[ Line: 835 ]]
	--[[
	Upvalues:
		[1] = seenOf
		[2] = poles
		[3] = lookedStraightAt
		[4] = lookedAt
		[5] = cycleOrder
	--]]
	local v_28 = seenOf(param_13)
	local entryTable = seenOf((poles()))
	return lookedStraightAt(v_28) or lookedStraightAt(entryTable) or (lookedAt(v_28) or lookedAt(entryTable) or (cycleOrder(v_28)[1] or entryTable[1]))
end

local function toggle() --[[ Line: 843 ]]
	--[[
	Upvalues:
		[1] = rootOf
		[2] = localPlayer
		[3] = Ghost
		[4] = DojoLayout
		[5] = ArenaLayout
		[6] = flag_2
		[7] = flag_3
		[8] = v_u_1
		[9] = flag
		[10] = Fighting
		[11] = UIState
		[12] = lookedStand
		[13] = ghostTarget
		[14] = camera
		[15] = isStand
		[16] = pick
		[17] = opponents
		[18] = stateTableState
		[19] = flag_4
	--]]
	local position_25 = rootOf(localPlayer.Character)
	local flag_44 = position_25 ~= nil and Ghost.fightReleased() and (localPlayer:GetAttribute("InDojo") ~= true and not DojoLayout.inDojo(position_25.Position))

	if flag_44 then
		local v_29 = ArenaLayout.onBossGround(position_25.Position)
	end

	if flag_44 ~= flag_2 then
		flag_3 = false
		v_u_1 = nil
	end

	flag_2 = flag_44
	flag = not flag
	flag_3 = false

	if flag then
		if flag_44 then
			if Fighting.calmWait(localPlayer) <= 0 and not UIState.Forging then
				local v_30 = lookedStand(position_25) or ghostTarget(position_25, camera.LockRange, true)
			else
				flag_44 = nil
			end

			flag_3 = isStand(flag_44)
		else
			v_u_1 = pick((opponents()))
		end
	else
		v_u_1 = nil

		if stateTableState then
			flag_4 = true
		end
	end

	return flag
end
toggleFrontViewTable.toggle = toggle

local v_u_31 = {}
local value_5 = (-1 / 0)
local entryState = setmetatable({}, {
	["GetPlayerFromCharacter"] = "k"
})
local amount_11 = (-1 / 0)

local function onScreen(param_14: userdata) --[[ Line: 883 ]]
	--[[
	Upvalues:
		[1] = rootOf
	--]]
	local camera_5 = workspace.CurrentCamera
	local position_26 = rootOf(param_14)

	if camera_5 == nil or position_26 == nil then
		return false
	end

	local v_32, v_33 = camera_5:WorldToViewportPoint(position_26.Position)
	return v_33
end

local function cycle() --[[ Line: 893 ]]
	--[[
	Upvalues:
		[1] = cycleArena
		[2] = seenOf
		[3] = opponents
		[4] = v_u_1
		[5] = CollectionService
		[6] = poles
		[7] = BehindWarning
		[8] = flag
		[9] = rootOf
		[10] = localPlayer
		[11] = entryState
		[12] = amount_11
		[13] = value_5
		[14] = v_u_31
		[15] = cycleOrder
	--]]
	if cycleArena() then
		return
	end

	local flagState = seenOf((opponents()))
	local Magnitude_4, position_29, Magnitude_5, camera_6, position_30, flag_46, v_34, value_6, entryData, position_31, flagData, position_32, entry_8, v_35

	if v_u_1 ~= nil then
		local position_27 = v_u_1
		local flag_45 = position_27 == nil or CollectionService:HasTag(position_27, "StrawTarget")

		if not flag_45 then
			if position_27 == nil then
				flag_45 = false
			else
				flag_45 = CollectionService:HasTag(position_27, "TrainingDummy")
			end
		end

		if not flag_45 then
			for index_19, entry_6 in BehindWarning.shown(true) do
				if entry_6 == v_u_1 or not table.find(flagState, entry_6) then
					continue
				end

				flag = true
				v_u_1 = entry_6
				return
			end

			local position_28 = rootOf(localPlayer.Character)
			position_27 = rootOf(v_u_1)

			if flag and (position_28 and position_27) then
				Magnitude_4 = (position_27.Position - position_28.Position).Magnitude

				for index_20, collection_23 in flagState do
					position_29 = rootOf(collection_23)
					Magnitude_5 = not position_29 and (1 / 0) or (position_29.Position - position_28.Position).Magnitude

					if collection_23 == v_u_1 or (Magnitude_5 >= Magnitude_4 or (Magnitude_5 > 40 or amount_11 >= (entryState[collection_23] or (-1 / 0)))) then
						continue
					end

					camera_6 = workspace.CurrentCamera
					position_30 = rootOf(collection_23)

					if camera_6 == nil or position_30 == nil then
						flag_46 = false
					else
						v_34, flag_46 = camera_6:WorldToViewportPoint(position_30.Position)
					end

					if not flag_46 then
						continue
					end

					v_u_1 = collection_23
					return
				end
			end

			local collection_24 = {}

			for index_21, entry_7 in BehindWarning.shown() do
				if not table.find(flagState, entry_7) then
					continue
				end

				table.insert(collection_24, entry_7)
			end

			if not flag then
				if #collection_24 == 0 then
					return
				end

				flag = true
				v_u_1 = nil
			end

			if #flagState == 0 then
				return
			else
				value_6 = os.clock()
				entryData = {}

				if value_6 - value_5 <= 4 and table.find(v_u_31, v_u_1) then
					for index_22, collection_25 in v_u_31 do
						if not table.find(flagState, collection_25) then
							continue
						end

						table.insert(entryData, collection_25)
					end
				end

				if #entryData < 2 then
					position_31 = rootOf(localPlayer.Character)
					flagData = {}

					for index_23, collection_26 in flagState do
						position_32 = rootOf(collection_26)

						if not position_31 or (not position_32 or (position_32.Position - position_31.Position).Magnitude > 40) then
							continue
						end

						table.insert(flagData, collection_26)
					end

					if #flagData > 0 then
						flagState = flagData
					end

					entry_8 = {}

					for index_24, collection_27 in collection_24 do
						if not table.find(flagState, collection_27) then
							continue
						end

						table.insert(entry_8, collection_27)
					end

					for index_25, entry_9 in cycleOrder(flagState) do
						if table.find(entry_8, entry_9) then
							continue
						end

						table.insert(entry_8, entry_9)
					end

					v_u_31 = entry_8
					value_5 = value_6

					if entry_8[1] == v_u_1 then
						v_35 = entry_8[2] or entry_8[1]
					else
						v_35 = entry_8[1]
					end

					v_u_1 = v_35
				else
					v_u_31 = entryData
					value_5 = value_6
					v_u_1 = entryData[(table.find(entryData, v_u_1) or 0) % #entryData + 1]
				end
			end
		end
	end

	for index_26, entry_10 in seenOf((poles())) do
		table.insert(flagState, entry_10)
	end

	for index_19, entry_6 in BehindWarning.shown(true) do
		if entry_6 == v_u_1 or not table.find(flagState, entry_6) then
			continue
		end

		flag = true
		v_u_1 = entry_6
		return
	end

	local flag_45 = rootOf(localPlayer.Character)
	local position_27 = rootOf(v_u_1)

	if flag and (flag_45 and position_27) then
		Magnitude_4 = (position_27.Position - position_28.Position).Magnitude

		for index_20, collection_23 in flagState do
			position_29 = rootOf(collection_23)
			Magnitude_5 = not position_29 and (1 / 0) or (position_29.Position - position_28.Position).Magnitude

			if collection_23 == v_u_1 or (Magnitude_5 >= Magnitude_4 or (Magnitude_5 > 40 or amount_11 >= (entryState[collection_23] or (-1 / 0)))) then
				continue
			end

			camera_6 = workspace.CurrentCamera
			position_30 = rootOf(collection_23)

			if camera_6 == nil or position_30 == nil then
				flag_46 = false
			else
				v_34, flag_46 = camera_6:WorldToViewportPoint(position_30.Position)
			end

			if not flag_46 then
				continue
			end

			v_u_1 = collection_23
			return
		end
	end

	local collection_24 = {}

	for index_21, entry_7 in BehindWarning.shown() do
		if not table.find(flagState, entry_7) then
			continue
		end

		table.insert(collection_24, entry_7)
	end

	if not flag then
		if #collection_24 == 0 then
			return
		end

		flag = true
		v_u_1 = nil
	end

	if #flagState == 0 then
		return
	else
		value_6 = os.clock()
		entryData = {}

		if value_6 - value_5 <= 4 and table.find(v_u_31, v_u_1) then
			for index_22, collection_25 in v_u_31 do
				if not table.find(flagState, collection_25) then
					continue
				end

				table.insert(entryData, collection_25)
			end
		end

		if #entryData < 2 then
			position_31 = rootOf(localPlayer.Character)
			flagData = {}

			for index_23, collection_26 in flagState do
				position_32 = rootOf(collection_26)

				if not position_31 or (not position_32 or (position_32.Position - position_31.Position).Magnitude > 40) then
					continue
				end

				table.insert(flagData, collection_26)
			end

			if #flagData > 0 then
				flagState = flagData
			end

			entry_8 = {}

			for index_24, collection_27 in collection_24 do
				if not table.find(flagState, collection_27) then
					continue
				end

				table.insert(entry_8, collection_27)
			end

			for index_25, entry_9 in cycleOrder(flagState) do
				if table.find(entry_8, entry_9) then
					continue
				end

				table.insert(entry_8, entry_9)
			end

			v_u_31 = entry_8
			value_5 = value_6

			if entry_8[1] == v_u_1 then
				v_35 = entry_8[2] or entry_8[1]
			else
				v_35 = entry_8[1]
			end

			v_u_1 = v_35
		else
			v_u_31 = entryData
			value_5 = value_6
			v_u_1 = entryData[(table.find(entryData, v_u_1) or 0) % #entryData + 1]
		end
	end
end
toggleFrontViewTable.cycle = cycle

local function isOff() --[[ Line: 990 ]]
	--[[
	Upvalues:
		[1] = flag
	--]]
	return not flag
end
toggleFrontViewTable.isOff = isOff

local function toggleFrontView() --[[ Line: 995 ]]
	--[[
	Upvalues:
		[1] = flag_7
	--]]
	flag_7 = not flag_7
end
toggleFrontViewTable.toggleFrontView = toggleFrontView

local function isFrontView() --[[ Line: 999 ]]
	--[[
	Upvalues:
		[1] = flag_7
	--]]
	return flag_7
end
toggleFrontViewTable.isFrontView = isFrontView

local function isSearching() --[[ Line: 1004 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = v_u_1
		[3] = stateTableState
		[4] = flag_4
		[5] = rootOf
		[6] = localPlayer
		[7] = Ghost
		[8] = DojoLayout
		[9] = ArenaLayout
	--]]
	local flag_47 = flag

	if flag_47 then
		if v_u_1 == nil then
			local flag_48 = stateTableState ~= nil and (flag and not flag_4)

			if flag_48 then
				local position_33 = rootOf(localPlayer.Character)
				local flag_49 = position_33 ~= nil and Ghost.fightReleased() and (localPlayer:GetAttribute("InDojo") ~= true and not DojoLayout.inDojo(position_33.Position))

				if flag_49 then
					local v_36 = ArenaLayout.onBossGround(position_33.Position)
				end

				flag_48 = not flag_49
			end

			flag_47 = not flag_48
		else
			flag_47 = false
		end
	end

	return flag_47
end
toggleFrontViewTable.isSearching = isSearching

local function resetLook() --[[ Line: 1010 ]]
	--[[
	Upvalues:
		[1] = rootOf
		[2] = localPlayer
		[3] = amount_2
		[4] = amount_3
		[5] = LookVector_8
		[6] = Unit
		[7] = amount_10
		[8] = FaceOpponent
	--]]
	local position_34 = rootOf(localPlayer.Character)

	if position_34 then
		local LookVector_4 = position_34.CFrame.LookVector
		local v_37 = -LookVector_4.X
		local flag_50 = -LookVector_4.Z
		amount_2 = math.atan2(v_37, flag_50)
		amount_3 = -0.2
		LookVector_8 = nil
		Unit = nil
		amount_10 = 0

		if FaceOpponent then
			flag_50 = FaceOpponent
			flag_50.CFrame = CFrame.lookAt(Vector3.new(0, 0, 0), (Vector3.new(LookVector_4.X, 0, LookVector_4.Z)))
		end
	end
end
toggleFrontViewTable.resetLook = resetLook

local function holdFacing(self_2: number) --[[ Line: 1026 ]]
	--[[
	Upvalues:
		[1] = rootOf
		[2] = localPlayer
		[3] = Unit
		[4] = amount_10
	--]]
	local position_35 = rootOf(localPlayer.Character)

	if position_35 then
		local LookVector_5 = position_35.CFrame.LookVector
		Unit = Vector3.new(LookVector_5.X, 0, LookVector_5.Z).Unit
		local amount_12 = amount_10
		local v_38 = os.clock() + self_2
		amount_10 = math.max(amount_12, v_38)
	end
end
toggleFrontViewTable.holdFacing = holdFacing

local function shake(self_3: number) --[[ Line: 1036 ]]
	--[[
	Upvalues:
		[1] = UIState
		[2] = amount_4
	--]]
	if UIState.Settings.Shake then
		local amount_13 = amount_4
		amount_4 = math.max(amount_13, self_3)
	end
end
toggleFrontViewTable.shake = shake

local function punch(self_4: number) --[[ Line: 1048 ]]
	--[[
	Upvalues:
		[1] = UIState
		[2] = amount_6
	--]]
	if UIState.Settings.Shake then
		if math.abs(self_4) <= math.abs(amount_6) then
			self_4 = amount_6
		end

		amount_6 = self_4
	end
end
toggleFrontViewTable.punch = punch

local function rumble(self_5: number, value_7: number) --[[ Line: 1060 ]]
	--[[
	Upvalues:
		[1] = UIState
		[2] = amount_8
		[3] = flag_8
		[4] = value
	--]]
	if UIState.Settings.Shake then
		local value_8 = os.clock()

		if value_8 >= amount_8 or self_5 >= flag_8 then
			local v_39 = value_8 + value_7
			flag_8 = self_5
			value = value_8
			amount_8 = v_39
		end
	else
		return
	end
end
toggleFrontViewTable.rumble = rumble

local collection_28 = nil
local collection_29 = nil

local function report() --[[ Line: 1075 ]]
	--[[
	Upvalues:
		[1] = v_u_1
		[2] = collection_29
		[3] = amount_11
		[4] = collection_28
		[5] = ReplicatedStorage
	--]]
	local v_40

	if v_u_1 ~= collection_29 then
		v_40 = os.clock()
		collection_29 = v_u_1
		amount_11 = v_40
	end

	if v_u_1 ~= collection_28 then
		v_40 = ReplicatedStorage:FindFirstChild("Remotes")

		if v_40 then
			v_40 = v_40:FindFirstChild("Lock")
		end

		if v_40 and v_40:IsA("RemoteEvent") then
			collection_28 = v_u_1
			v_40:FireServer(v_u_1)
		end
	end
end

local function updateTarget() --[[ Line: 1091 ]]
	--[[
	Upvalues:
		[1] = rootOf
		[2] = localPlayer
		[3] = Ghost
		[4] = DojoLayout
		[5] = ArenaLayout
		[6] = flag_2
		[7] = flag_3
		[8] = v_u_1
		[9] = report
		[10] = UIState
		[11] = flag
		[12] = state_table
		[13] = TrainingSchool
		[14] = Fighting
		[15] = ghostTarget
		[16] = camera
		[17] = isStand
		[18] = stands
		[19] = stateTableState
		[20] = flag_4
		[21] = amount
		[22] = opponents
		[23] = attacker
		[24] = CollectionService
		[25] = seenOf
		[26] = livingGhost
		[27] = canSee
	--]]
	local position_36 = rootOf(localPlayer.Character)
	local position_37 = position_36 ~= nil and Ghost.fightReleased() and (localPlayer:GetAttribute("InDojo") ~= true and not DojoLayout.inDojo(position_36.Position))

	if position_37 then
		local v_41 = ArenaLayout.onBossGround(position_36.Position)
	end

	if position_37 ~= flag_2 then
		flag_3 = false
		v_u_1 = nil
	end

	flag_2 = position_37

	if position_36 == nil then
		v_u_1 = nil
		report()
		return false
	end

	if UIState.Forging then
		flag = false
	end

	if not flag then
		v_u_1 = nil
		state_table.Last = nil
		report()
		return false
	end

	if UIState.FreeCam then
		v_u_1 = nil
		report()
		return false
	end

	if TrainingSchool.inRing(position_36.Position) then
		v_u_1 = nil
		report()
		return false
	end

	if Fighting.calmWait(localPlayer) > 0 then
		v_u_1 = nil
		report()
		return false
	end

	if position_37 then
		local flag_51 = ghostTarget(position_36, camera.LockRange, true)
		local position_38 = rootOf(v_u_1)
		local v_44 = isStand(v_u_1)

		if v_44 then
			if position_38 == nil then
				v_44 = false
			else
				v_44 = (position_38.Position - position_36.Position).Magnitude <= camera.LetGoRange
			end
		end

		if not (flag_3 and v_44) then
			if flag_51 == nil and localPlayer:GetAttribute("GhostSealed") ~= true then
				v_44, position_38 = stands(position_36, camera.LockRange)
			else
				position_38 = nil
			end

			v_u_1 = flag_51 or position_38
			flag_3 = position_38 ~= nil
		end

		report()

		if v_u_1 == nil then
			position_38 = false
		else
			position_38 = rootOf(v_u_1) ~= nil
		end

		return position_38
	end

	local position_38 = os.clock()
	position_37 = rootOf(v_u_1)

	if v_u_1 ~= state_table.Last then
		local v_44 = state_table
		state_table.Model = v_u_1
		v_44.At = position_38
	end

	local v_44 = stateTableState ~= nil and (flag and not flag_4)
	local collection_30

	if v_44 then
		local position_39 = rootOf(localPlayer.Character)
		collection_30 = position_39 ~= nil and Ghost.fightReleased() and (localPlayer:GetAttribute("InDojo") ~= true and not DojoLayout.inDojo(position_39.Position))

		if collection_30 then
			local v_45 = ArenaLayout.onBossGround(position_39.Position)
		end

		v_44 = not collection_30
	end

	if v_44 then
		if amount <= position_38 or v_u_1 ~= nil and position_37 == nil then
			amount = position_38 + 0.25

			if v_u_1 == nil or (position_37 == nil or not table.find(opponents(40), v_u_1)) then
				v_u_1 = attacker()
			end
		end

		state_table.Last = v_u_1
		report()
		return v_u_1 ~= nil
	end

	if position_37 == nil or amount <= position_38 then
		amount = position_38 + 0.25
		v_44 = v_u_1
		collection_30 = v_44 == nil or CollectionService:HasTag(v_44, "StrawTarget")

		if not collection_30 then
			if v_44 == nil then
				collection_30 = false
			else
				collection_30 = CollectionService:HasTag(v_44, "TrainingDummy")
			end
		end

		if collection_30 then
			if position_37 == nil or (position_37.Position - position_36.Position).Magnitude > camera.LetGoRange then
				collection_30 = false
			else
				collection_30 = localPlayer:GetAttribute("InDojo") ~= true
			end
		end

		if collection_30 or v_u_1 ~= nil and (position_37 ~= nil and table.find(opponents(camera.LetGoRange), v_u_1)) then
			if v_u_1 ~= nil and position_37 ~= nil then
				collection_30 = v_u_1
				v_44 = collection_30 == nil or CollectionService:HasTag(collection_30, "StrawTarget")

				if not v_44 then
					if collection_30 == nil then
						v_44 = false
					else
						v_44 = CollectionService:HasTag(collection_30, "TrainingDummy")
					end
				end

				if not v_44 and (v_u_1 ~= livingGhost() and (localPlayer:GetAttribute("InDojo") ~= true and not DojoLayout.inDojo(position_36.Position))) then
					local Magnitude_6 = (position_37.Position - position_36.Position).Magnitude

					if v_u_1 == state_table.Model then
						position_37 = position_38 - state_table.At < camera.LockNearHold and true or Magnitude_6 <= camera.LockNear
					else
						position_37 = false
					end

					if not position_37 then
						for index_27, entry_11 in opponents(camera.LockNear) do
							position_37 = rootOf(entry_11)

							if entry_11 == v_u_1 or (not position_37 or ((position_37.Position - position_36.Position).Magnitude > Magnitude_6 - camera.LockNearer or not canSee(entry_11))) then
								continue
							end

							v_u_1 = entry_11
							break
						end
					end
				end
			end
		else
			v_u_1 = seenOf((opponents()))[1]
		end
	end

	state_table.Last = v_u_1
	report()
	return v_u_1 ~= nil
end
toggleFrontViewTable.updateTarget = updateTarget

local function drawGhostAt(self_6: userdata?, param_15: vector?) --[[ Line: 1215 ]]
	--[[
	Upvalues:
		[1] = param
		[2] = param_2
	--]]
	param = self_6
	param_2 = param_15
end
toggleFrontViewTable.drawGhostAt = drawGhostAt

local function force(self_7: ((...any) -> ...any)?) --[[ Line: 1226 ]]
	--[[
	Upvalues:
		[1] = param_3
	--]]
	param_3 = self_7
end
toggleFrontViewTable.force = force

local function isForced() --[[ Line: 1234 ]]
	--[[
	Upvalues:
		[1] = param_3
		[2] = toggleFrontViewTable
	--]]
	local flag_52

	if param_3 == nil then
		flag_52 = false
	else
		flag_52 = toggleFrontViewTable.ForcedNow == true
	end

	return flag_52
end
toggleFrontViewTable.isForced = isForced

local function look(self_8: userdata) --[[ Line: 1239 ]]
	--[[
	Upvalues:
		[1] = camera
		[2] = UIState
		[3] = amount_2
		[4] = amount_3
	--]]
	local X = camera.LookSensitivity * UIState.mouseScale()
	amount_2 = amount_2 - self_8.X * X.X
	local v_46 = amount_3 - self_8.Y * X.Y
	amount_3 = math.clamp(v_46, -1.1, 0.8)
end
toggleFrontViewTable.look = look

local vector2 = Vector2.new(0.5, 0.35)
local collection_31 = {
	Vector2.zero,
	Vector2.new(1, 1),
	Vector2.new(-1, 1),
	Vector2.new(1, -1),
	Vector2.new(-1, -1)
}
local raycastParams_3 = RaycastParams.new()
raycastParams_3.FilterType = Enum.RaycastFilterType.Exclude
raycastParams_3.RespectCanCollide = true
raycastParams_3.IgnoreWater = true
local raycastParams_4 = RaycastParams.new()
raycastParams_4.FilterType = Enum.RaycastFilterType.Include
raycastParams_4.IgnoreWater = true

local function stopsCamera(LocalTransparencyModifier: userdata) --[[ Line: 1275 ]]
	if LocalTransparencyModifier:IsA("Terrain") then
		return true
	end

	if LocalTransparencyModifier:IsA("TrussPart") or (1 - LocalTransparencyModifier.Transparency) * (1 - LocalTransparencyModifier.LocalTransparencyModifier) < 0.05 then
		return false
	end

	local size = LocalTransparencyModifier.Size
	local value_9 = size.X + size.Y + size.Z
	local value_10 = value_9 - math.min(size.X, size.Y, size.Z)
	return value_10 - math.max(size.X, size.Y, size.Z) >= 1.2
end

local function stopAt(value_11: vector, value_12: vector, value_13: vector?, param_16) --[[ Line: 1291 ]]
	--[[
	Upvalues:
		[1] = raycastParams_3
		[2] = stopsCamera
		[3] = raycastParams_4
	--]]
	local v_47 = value_12 - value_11
	local v_48 = table.clone(param_16)

	for index_28 = 1, 8 do
		raycastParams_3.FilterDescendantsInstances = v_48
		local Distance_7 = workspace:Raycast(value_11, v_47, raycastParams_3)

		if Distance_7 == nil then
			return (1 / 0)
		end

		local Instance_3 = Distance_7.Instance

		if stopsCamera(Instance_3) then
			raycastParams_4.FilterDescendantsInstances = { Instance_3 }
			local Distance_8 = workspace:Raycast(value_12, Distance_7.Position - value_12, raycastParams_4)

			if Distance_8 == nil or Distance_8.Distance < 0.4 then
				return Distance_7.Distance
			end

			if value_13 and (workspace:Raycast(value_13, value_12 - value_13, raycastParams_4) or workspace:Raycast(value_12, value_13 - value_12, raycastParams_4)) then
				return Distance_7.Distance
			end
		end

		table.insert(v_48, Instance_3)
	end

	return (1 / 0)
end

toggleFrontViewTable.CLEAR_GAP = 0.4
toggleFrontViewTable.CLEAR_SPREAD = vector2
toggleFrontViewTable.CORNERS = collection_31
toggleFrontViewTable.stopsCamera = stopsCamera

local function cameraSkip() --[[ Line: 1327 ]]
	--[[
	Upvalues:
		[1] = CollectionService
	--]]
	local Fighter = CollectionService:GetTagged("Fighter")
	local KatanaFX = workspace:FindFirstChild("KatanaFX")

	if KatanaFX then
		table.insert(Fighter, KatanaFX)
	end

	return Fighter
end
toggleFrontViewTable.cameraSkip = cameraSkip

local function keepClear(gui_2: Vector2, value_14: vector, value_15: vector?) --[[ Line: 1336 ]]
	--[[
	Upvalues:
		[1] = toggleFrontViewTable
		[2] = collection_31
		[3] = vector2
		[4] = stopAt
	--]]
	local position_40 = gui_2.Position
	local position_41 = position_40 - value_14
	local Magnitude_7 = position_41.Magnitude

	if Magnitude_7 < 0.5 then
		return gui_2
	end

	if value_15 and (value_15 - position_40).Magnitude > 12 then
		value_15 = nil
	end

	local value_16 = toggleFrontViewTable.cameraSkip()
	local amount_14 = (1 / 0)

	for index_29, collection_32 in collection_31 do
		local value_17 = gui_2.RightVector * (collection_32.X * vector2.X) + gui_2.UpVector * (collection_32.Y * vector2.Y)
		local value_18 = position_40 + value_17

		if value_15 then
			local v_51 = value_15 + value_17
		else
			local v_51 = nil
		end

		value_17 = stopAt(value_14, value_18, v_51, value_16)

		if value_17 >= (1 / 0) then
			continue
		end

		local v_51 = value_17 / (value_18 - value_14).Magnitude
		amount_14 = math.min(amount_14, v_51)
	end

	if amount_14 == (1 / 0) then
		return gui_2
	end

	value_16 = position_41 / Magnitude_7
	position_41 = amount_14 * Magnitude_7 - 0.4
	return CFrame.new(value_14 + value_16 * math.max(position_41, 0.2)) * gui_2.Rotation
end

local function deathCamera(camera_7: userdata, value_19: number) --[[ Line: 1364 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = stateTableTable
		[3] = keepClear
	--]]
	local v_52 = localPlayer.Character

	if v_52 then
		v_52 = v_52:FindFirstChild("Torso") or v_52:FindFirstChild("HumanoidRootPart")
	end

	if v_52 ~= nil then
		local position_42 = v_52.Position
		v_52 = stateTableTable

		if v_52 == nil then
			local X_2 = camera_7.CFrame.Position - position_42
			local state_table_11 = {
				["Distance"] = nil,
				["Height"] = nil,
				["Side"] = nil,
				["LookAt"] = nil,
				["view"] = nil,
				["Started"] = os.clock()
			}
			state_table_11.Yaw = math.atan2(X_2.X, X_2.Z)
			local Magnitude_8 = Vector3.new(X_2.X, 0, X_2.Z).Magnitude
			state_table_11.Distance = math.clamp(Magnitude_8, 6, 14)
			state_table_11.Height = math.clamp(X_2.Y, 2, 7)
			state_table_11.Fov = camera_7.FieldOfView
			stateTableTable = state_table_11
		end

		local Magnitude_8 = os.clock() - v_52.Started
		local X_2 = -Magnitude_8 * 0.6
		local value_20 = 1 - math.exp(X_2)
		X_2 = v_52.Yaw + Magnitude_8 * 0.16
		Magnitude_8 = v_52.Distance + value_20 * 3
		local value_21 = math.sin(X_2) * Magnitude_8
		local value_22 = v_52.Height + value_20 * 4
		local value_23 = math.cos(X_2) * Magnitude_8
		local v_53 = position_42 + Vector3.new(value_21, value_22, value_23)
		local v_54 = CFrame.lookAt(v_53, position_42)
		local value_24 = -value_19 * 3
		camera_7.CFrame = keepClear(camera_7.CFrame:Lerp(v_54, 1 - math.exp(value_24)), position_42, camera_7.CFrame.Position)
		camera_7.FieldOfView = v_52.Fov + (52 - v_52.Fov) * value_20
	end
end

local raycastParams_5 = RaycastParams.new()
raycastParams_5.FilterType = Enum.RaycastFilterType.Include

local function keepInside(gui_3: Vector2, value_25: vector, flag_53: vector) --[[ Line: 1399 ]]
	--[[
	Upvalues:
		[1] = DojoLayout
		[2] = raycastParams_5
	--]]
	if not DojoLayout.inDojo(flag_53) then
		return gui_3
	end

	local Dojos = workspace:FindFirstChild("Dojos")

	if Dojos == nil then
		return gui_3
	end

	local v_55 = {}

	for index_30, entry_12 in Dojos:GetChildren() do
		local Walls = entry_12:FindFirstChild("Walls")

		if not Walls then
			continue
		end

		table.insert(v_55, Walls)
	end

	raycastParams_5.FilterDescendantsInstances = v_55
	local Unit_5 = gui_3.Position - value_25
	local Walls = workspace:Raycast(value_25, Unit_5, raycastParams_5)

	if Walls == nil then
		return gui_3
	end

	Dojos = (Walls.Position - value_25).Magnitude - 0.6
	Walls = math.max(0.5, Dojos)
	return CFrame.new(value_25 + Unit_5.Unit * Walls) * gui_3.Rotation
end

local raycastParams_6 = RaycastParams.new()
raycastParams_6.FilterType = Enum.RaycastFilterType.Exclude
raycastParams_6.RespectCanCollide = true

local function keepAboveGround(gui_4: Vector2, Y: vector) --[[ Line: 1434 ]]
	--[[
	Upvalues:
		[1] = raycastParams_6
		[2] = CollectionService
	--]]
	local position_43 = gui_4.Position

	if position_43.Y >= Y.Y then
		return gui_4
	end

	raycastParams_6.FilterDescendantsInstances = CollectionService:GetTagged("Fighter")
	local vector3 = Vector3.new(position_43.X, Y.Y, position_43.Z)
	local v_56 = position_43.Y - 0.6 - Y.Y
	local position_44 = workspace:Raycast(vector3, Vector3.new(0, v_56, 0), raycastParams_6)

	if position_44 == nil then
		return gui_4
	end

	local value_26 = position_44.Position.Y + 0.6

	if value_26 <= position_43.Y or Y.Y <= value_26 then
		return gui_4
	end

	local value_27 = (Y.Y - value_26) / (Y.Y - position_43.Y)
	return CFrame.new(Y + (position_43 - Y) * value_27) * gui_4.Rotation
end

local function update(self_9: number) --[[ Line: 1453 ]]
	--[[
	Upvalues:
		[1] = rootOf
		[2] = localPlayer
		[3] = GuiService
		[4] = UIState
		[5] = UserInputService
		[6] = deathCamera
		[7] = value_2
		[8] = position
		[9] = stateTableTable
		[10] = v_u_1
		[11] = param
		[12] = stateTableState
		[13] = flag
		[14] = flag_4
		[15] = Ghost
		[16] = DojoLayout
		[17] = ArenaLayout
		[18] = param_2
		[19] = param_3
		[20] = toggleFrontViewTable
		[21] = LookVector_8
		[22] = amount_2
		[23] = camera
		[24] = CameraViews
		[25] = InputMode
		[26] = stateTableData
		[27] = amount_3
		[28] = amount_10
		[29] = Unit
		[30] = flag_7
		[31] = FaceOpponent
		[32] = keepInside
		[33] = keepAboveGround
		[34] = amount_9
		[35] = keepClear
		[36] = SwordConfig
		[37] = amount_7
		[38] = amount_6
		[39] = amount_5
		[40] = amount_8
		[41] = value
		[42] = flag_8
		[43] = amount_4
	--]]
	local camera_8 = workspace.CurrentCamera
	camera_8.CameraType = Enum.CameraType.Scriptable
	local AssemblyLinearVelocity = rootOf(localPlayer.Character)
	local MenuIsOpen = GuiService.MenuIsOpen or (UIState.MenuOpen or UIState.Frozen or (UIState.Reading or UIState.Chatting) or (UIState.EditingButtons or UIState.Choosing or AssemblyLinearVelocity == nil))
	local v_57 = UserInputService
	local v_58

	if MenuIsOpen then
		v_58 = Enum.MouseBehavior.Default
	else
		v_58 = Enum.MouseBehavior.LockCenter
	end

	v_57.MouseBehavior = v_58
	UIState.ShowCursor = MenuIsOpen

	if AssemblyLinearVelocity == nil then
		deathCamera(camera_8, self_9)
		value_2 = nil
		position = Vector3.new(0, 0, 0)
	else
		stateTableTable = nil
		local value_28 = AssemblyLinearVelocity.Position + Vector3.new(0, 1.6, 0)
		v_58 = rootOf(v_u_1)

		if v_58 == nil or v_u_1 == nil then
			v_57 = false
		else
			v_57 = v_u_1 == param
		end

		local v_59, positionState

		if v_58 then
			v_59 = v_58.Position
		else
			v_58 = stateTableState ~= nil and (flag and not flag_4)

			if v_58 then
				positionState = rootOf(localPlayer.Character)
				local Magnitude_9 = positionState ~= nil and Ghost.fightReleased() and (localPlayer:GetAttribute("InDojo") ~= true and not DojoLayout.inDojo(positionState.Position))

				if Magnitude_9 then
					local v_60 = ArenaLayout.onBossGround(positionState.Position)
				end

				v_58 = not Magnitude_9
			end

			if v_58 then
				v_59 = stateTableState.Point
			else
				v_59 = nil
			end
		end

		if v_57 and param_2 then
			v_59 = param_2
		end

		local Magnitude_9 = nil
		local v_61

		if param_3 then
			local v_74, flag_54
			v_74, v_61, flag_54 = pcall(param_3)

			if v_74 then
				if typeof(v_61) == "Vector3" then
					v_58 = true

					if type(flag_54) ~= "number" then
						flag_54 = nil
					end
				else
					flag_54 = Magnitude_9
					v_61 = v_59
				end
			else
				param_3 = nil
				flag_54 = Magnitude_9
				v_61 = v_59
			end
		else
			local flag_54 = Magnitude_9
			v_61 = v_59
		end

		toggleFrontViewTable.ForcedNow = false
		local state_table_14, v_63

		if v_61 then
			v_59 = v_61 - AssemblyLinearVelocity.Position
			local v_74 = v_59.Z
			local vector3_2 = Vector3.new(v_59.X, 0, v_74)

			if vector3_2.Magnitude > 0.1 then
				v_74 = vector3_2.Unit
			else
				local LookVector_6 = AssemblyLinearVelocity.CFrame.LookVector
			end

			local value_29 = -v_74.X
			local v_65 = -v_74.Z
			positionState = math.atan2(value_29, v_65)
			v_65 = LookVector_8

			if not v_65 then
				if v_57 or v_58 then
					v_65 = amount_2
				else
					v_65 = positionState
				end
			end

			v_57 = (positionState - v_65 + math.pi) % (math.pi * 2) - math.pi
			positionState = camera.TurnRate * self_9
			value_29 = -positionState
			local LookVector_7 = v_65 + math.clamp(v_57, value_29, positionState)
			LookVector_8 = LookVector_7
			v_65 = CFrame.fromOrientation(0, LookVector_7, 0)
			positionState = -v_65.LookVector
			local RightVector = v_65.RightVector
			v_65 = CameraViews.seat(UIState.Settings.CameraView)

			if InputMode.isTouch() then
				local TouchZoom_3 = camera.TouchZoom
				local state_table_12 = stateTableData
				local state_table_13 = stateTableData
				state_table_14 = stateTableData
				local v_75 = stateTableData
				local v_67 = v_65.Distance * TouchZoom_3
				local Distance_9 = 1.6 + (v_65.Height - 1.6) * TouchZoom_3
				v_63 = v_65.Side * TouchZoom_3
				state_table_12.Distance = v_67
				state_table_13.Height = Distance_9
				state_table_14.Side = v_63
				v_75.LookAt = v_65.LookAt
				v_65 = stateTableData
			end

			local v_75 = value_28 + positionState * v_65.Distance + Vector3.new(0, 1, 0) * (v_65.Height - 1.6) + RightVector * v_65.Side

			if not v_58 then
				v_61 = value_28:Lerp(v_61 + Vector3.new(0, 1, 0), v_65.LookAt)
			end

			local v_69 = CFrame.lookAt(v_75, v_61)
			amount_2 = LookVector_7
			amount_3 = -0.2
		else
			LookVector_8 = nil
			local LookVector_7 = CFrame.fromOrientation(amount_3, amount_2, 0)
			local v_74 = CFrame.fromOrientation(0, amount_2, 0).LookVector
			local v_75 = CameraViews.seat(UIState.Settings.CameraView)

			if InputMode.isTouch() then
				v_61 = camera.TouchZoom
				positionState = stateTableData
				v_58 = stateTableData
				v_59 = stateTableData
				v_57 = stateTableData
				v_63 = v_75.Distance * v_61
				state_table_14 = 1.6 + (v_75.Height - 1.6) * v_61
				local Distance_9 = v_75.Side * v_61
				positionState.Distance = v_63
				v_58.Height = state_table_14
				v_59.Side = Distance_9
				v_57.LookAt = v_75.LookAt
				v_75 = stateTableData
			end

			v_61 = v_75.Side * 0.6
			v_57 = (v_75.Height - 3.2) * 0.5 + 1
			local Distance_9 = v_75.Distance
			v_75 = value_28 + LookVector_7:VectorToWorldSpace((Vector3.new(v_61, v_57, Distance_9)))
			Magnitude_9 = CFrame.lookAt(v_75, value_28 + LookVector_7.LookVector * 6)
		end

		if os.clock() < amount_10 and Unit then
			local v_74 = Unit
		end

		if flag_7 then
			local v_75 = AssemblyLinearVelocity.CFrame
			Magnitude_9 = CFrame.lookAt((v_75 * CFrame.new(-1.5, 1.2, -7.5)).Position, (v_75 * CFrame.new(0, 0.3, 0)).Position)
		end

		if FaceOpponent then
			FaceOpponent.CFrame = CFrame.lookAt(Vector3.new(0, 0, 0), v_74)
		end

		if not flag_7 then
			Magnitude_9 = keepAboveGround(keepInside(Magnitude_9, value_28, AssemblyLinearVelocity.Position), value_28)
		end

		local v_74 = -camera.Smooth * self_9
		local v_75 = 1 - math.exp(v_74)
		v_74 = amount_9
		local LookVector_7 = camera_8.CFrame * CFrame.Angles(0, 0, -math.rad(v_74))
		v_74 = LookVector_7 - (value_2 or value_28) + position
		position = position + (AssemblyLinearVelocity.AssemblyLinearVelocity / camera.Smooth - position) * v_75
		local Distance_9 = v_74:Lerp(Magnitude_9 - value_28, v_75) + value_28 - position

		if v_u_1 and v_u_1.Name == "TempleGhost" then
			v_75, v_74 = LookVector_7.Rotation:ToObjectSpace(Distance_9.Rotation):ToAxisAngle()
			v_75 = camera.TurnRate * self_9

			if v_75 < v_74 then
				local v_76 = CFrame.new(Distance_9.Position) * LookVector_7.Rotation:Lerp(Distance_9.Rotation, v_75 / v_74)
			end
		end

		v_75 = keepClear(Distance_9, value_28, camera_8.CFrame.Position)
		value_2 = value_28
		local Shake = UIState.Settings.Shake

		if Shake then
			local v_77 = not flag_7
		end

		local v_78 = AssemblyLinearVelocity.AssemblyLinearVelocity
		Magnitude_9 = Vector3.new(v_78.X, 0, v_78.Z).Magnitude
		local humanoid_2 = SwordConfig.Body.WalkSpeed
		local value_30 = (Magnitude_9 - humanoid_2 * 1.2) / (SwordConfig.Dash.Speed - humanoid_2 * 1.2)
		local value_31 = math.clamp(value_30, 0, 1)
		value_30 = v_78:Dot(v_75.RightVector) / humanoid_2
		v_78 = amount_9
		local value_32 = (not Shake and 0 or -math.clamp(value_30, -1.6, 1.6) * camera.Lean) - amount_9
		value_30 = -self_9 * 6
		amount_9 = v_78 + value_32 * (1 - math.exp(value_30))
		v_78 = amount_7
		value_32 = (not Shake and 0 or value_31 * camera.DashFov) - amount_7
		local amount_15 = -self_9 * (value_31 > 0 and 14 or 4)
		amount_7 = v_78 + value_32 * (1 - math.exp(amount_15))
		amount_15 = amount_6
		local value_33 = -self_9 * 7
		amount_6 = amount_15 * math.exp(value_33)
		amount_15 = amount_5
		value_33 = amount_6 - amount_5
		value_32 = -self_9 * 45
		amount_5 = amount_15 + value_33 * (1 - math.exp(value_32))
		amount_15 = os.clock()

		if amount_15 < amount_8 then
			value_33 = -(amount_15 - value) * 5
			value_32 = 0.45 + 0.55 * math.exp(value_33)
			value_33 = (amount_8 - amount_15) / 0.4
			value_31 = flag_8 * (value_32 * math.clamp(value_33, 0, 1))
			value_33 = amount_15 * 2 * math.pi * 7.5
			value_32 = math.sin(value_33) * 0.6
			value_33 = amount_15 * 2 * math.pi * 11.3 + 1.3
			amount_15 = value_31 * (value_32 + math.sin(value_33) * 0.4)
		else
			amount_15 = 0
		end

		camera_8.FieldOfView = (flag_54 or camera.FieldOfView) + amount_7 + amount_5 + amount_15
		local flag_54 = v_75 * CFrame.Angles(0, 0, (math.rad(amount_9)))

		if amount_4 > 0.001 then
			amount_15 = math.random() - 0.5
			v_75 = math.random() - 0.5
			local amount_16 = Vector3.new(amount_15, v_75, 0) * amount_4
			flag_54 = flag_54 * CFrame.new(amount_16)
			amount_16 = amount_4
			amount_15 = -self_9 * 18
			amount_4 = amount_16 * math.exp(amount_15)
		end

		camera_8.CFrame = flag_54
		camera_8.Focus = CFrame.new(value_28)
	end
end
toggleFrontViewTable.update = update

local function onCharacter(param_17: userdata) --[[ Line: 1593 ]]
	--[[
	Upvalues:
		[1] = v_u_1
		[2] = flag_2
		[3] = flag_3
		[4] = stateTableState
		[5] = flag_4
		[6] = flag
		[7] = flag_6
		[8] = collection_28
		[9] = camera
		[10] = FaceOpponent
		[11] = amount_2
	--]]
	v_u_1 = nil
	flag_2 = false
	flag_3 = false

	if stateTableState ~= nil and flag_4 then
		flag = true
	end

	flag_4 = false

	if flag_6 then
		flag_6 = false
		flag = false
	end

	collection_28 = nil
	local v_79 = param_17:WaitForChild("Humanoid")
	local HumanoidRootPart_2 = param_17:WaitForChild("HumanoidRootPart")
	v_79.AutoRotate = false
	v_79 = HumanoidRootPart_2:WaitForChild("RootAttachment")
	local FaceOpponent_2 = Instance.new("AlignOrientation")
	FaceOpponent_2.Name = "FaceOpponent"
	FaceOpponent_2.Mode = Enum.OrientationAlignmentMode.OneAttachment
	FaceOpponent_2.Attachment0 = v_79
	FaceOpponent_2.RigidityEnabled = false
	FaceOpponent_2.MaxTorque = 10000000
	FaceOpponent_2.Responsiveness = camera.TurnResponsiveness
	FaceOpponent_2.CFrame = HumanoidRootPart_2.CFrame.Rotation
	FaceOpponent_2.Parent = HumanoidRootPart_2
	FaceOpponent = FaceOpponent_2
	local v_80 = -HumanoidRootPart_2.CFrame.LookVector.X
	local v_81 = -HumanoidRootPart_2.CFrame.LookVector.Z
	amount_2 = math.atan2(v_80, v_81)
end

local function start() --[[ Line: 1622 ]]
	--[[
	Upvalues:
		[1] = BehindWarning
		[2] = toggleFrontViewTable
		[3] = CollectionService
		[4] = entryState
		[5] = localPlayer
		[6] = flag_6
		[7] = onCharacter
		[8] = UserInputService
		[9] = Keybinds
		[10] = UIState
		[11] = RunService
		[12] = CameraViews
		[13] = InputMode
		[14] = camera
		[15] = stateTableData
		[16] = rootOf
		[17] = v_u_1
		[18] = state_table
		[19] = flag
		[20] = ReplicatedStorage
	--]]
	BehindWarning.followTarget(toggleFrontViewTable.getTarget)

	for index_31, entry_13 in CollectionService:GetTagged("Fighter") do
		entryState[entry_13] = (-1 / 0)
	end

	CollectionService:GetInstanceAddedSignal("Fighter"):Connect(function(flag_55) --[[ Line: 1628 ]]
		--[[
		Upvalues:
			[1] = entryState
		--]]
		if flag_55:IsA("Model") then
			entryState[flag_55] = os.clock()
		end
	end)
	localPlayer:GetAttributeChangedSignal("BossRespawn"):Connect(function() --[[ Line: 1636 ]]
		--[[
		Upvalues:
			[1] = localPlayer
			[2] = flag_6
		--]]
		if localPlayer:GetAttribute("BossRespawn") == true then
			flag_6 = true
		end
	end)

	if localPlayer.Character then
		task.spawn(onCharacter, localPlayer.Character)
	end

	localPlayer.CharacterAdded:Connect(onCharacter)
	UserInputService.InputBegan:Connect(function(input, flag_56) --[[ Line: 1645 ]]
		--[[
		Upvalues:
			[1] = Keybinds
			[2] = UIState
			[3] = toggleFrontViewTable
		--]]
		if Keybinds.handled(input, flag_56) or UIState.inputBlocked() then
			return
		elseif Keybinds.is(input, "Lock") then
			toggleFrontViewTable.toggle()
			return
		elseif Keybinds.is(input, "NextTarget") then
			toggleFrontViewTable.cycle()
		elseif Keybinds.is(input, "FrontView") then
			toggleFrontViewTable.toggleFrontView()
		end
	end)

	if RunService:IsStudio() then
		local StudioCameraInput = Instance.new("BindableFunction")
		StudioCameraInput.Name = "StudioCameraInput"

		local function getStateTable(self_10: string, flag_57: string?, param_18) --[[ Line: 1662 ]]
			--[[
			Upvalues:
				[1] = CameraViews
				[2] = UIState
				[3] = InputMode
				[4] = camera
				[5] = stateTableData
				[6] = rootOf
				[7] = localPlayer
				[8] = v_u_1
				[9] = state_table
				[10] = flag
				[11] = toggleFrontViewTable
			--]]
			if self_10 == "View" and flag_57 then
				CameraViews.pick(flag_57)
			else
				if self_10 == "Custom" and flag_57 then
					CameraViews.setCustom(flag_57, param_18)
					return CameraViews.custom(flag_57)
				end

				local position_45, DistanceTable, v_82, state_table_18

				if self_10 == "Seat" then
					DistanceTable = CameraViews.seat(UIState.Settings.CameraView)

					if InputMode.isTouch() then
						v_82 = camera.TouchZoom
						local state_table_15 = stateTableData
						local state_table_16 = stateTableData
						local state_table_17 = stateTableData
						state_table_18 = stateTableData
						local v_83 = DistanceTable.Distance * v_82
						local v_84 = 1.6 + (DistanceTable.Height - 1.6) * v_82
						local v_85 = DistanceTable.Side * v_82
						state_table_15.Distance = v_83
						state_table_16.Height = v_84
						state_table_17.Side = v_85
						state_table_18.LookAt = DistanceTable.LookAt
						DistanceTable = stateTableData
					end

					return table.clone(DistanceTable)
				end

				if self_10 == "Target" then
					DistanceTable = rootOf(localPlayer.Character)
					position_45 = rootOf(v_u_1)
					state_table_18 = {
						["Fire"] = nil,
						["standFolder"] = nil,
						["IsA"] = nil,
						["inBossArena"] = nil,
						["Position"] = nil
					}

					if v_u_1 then
						v_82 = v_u_1.Name
					else
						v_82 = false
					end

					state_table_18.Target = v_82

					if DistanceTable and position_45 then
						v_82 = (position_45.Position - DistanceTable.Position).Magnitude
					else
						v_82 = false
					end

					state_table_18.Distance = v_82

					if state_table.Model then
						v_82 = state_table.Model.Name
					else
						v_82 = false
					end

					state_table_18.Chosen = v_82
					state_table_18.ChosenAgo = os.clock() - state_table.At
					state_table_18.On = flag
					return state_table_18
				end

				if self_10 == "Next" then
					toggleFrontViewTable.cycle()
				end
			end

			return UIState.Settings.CameraView
		end
		StudioCameraInput.OnInvoke = getStateTable

		StudioCameraInput.Parent = ReplicatedStorage
	end
end
toggleFrontViewTable.start = start

return toggleFrontViewTable
