-- [[ game.StarterPlayer.PlayerModule.ControlModule.ClickToMoveController ]]
-- Decompiled with x2125.xyz
local v_1, v_2 = pcall(function() --[[ Line: 10 ]]
	return UserSettings():IsUserFeatureEnabled("UserExcludeNonCollidableForPathfinding")
end)
local flag = v_1 and v_2
local v_3, v_4 = pcall(function() --[[ Line: 17 ]]
	return UserSettings():IsUserFeatureEnabled("UserClickToMoveSupportAgentCanClimb2")
end)
local flag_2 = v_3 and v_4
local UserInputService = game:GetService("UserInputService")
local PathfindingService = game:GetService("PathfindingService")
local Players = game:GetService("Players")
game:GetService("Debris")
local Workspace = game:GetService("Workspace")
local CollectionService = game:GetService("CollectionService")
local GuiService = game:GetService("GuiService")
local getUserFlag = require(script.Parent.Parent:WaitForChild("CommonUtils")).get("FlagUtil")
local flag_3 = getUserFlag.getUserFlag("UserRaycastUpdateAPI2")
local flag_4 = getUserFlag.getUserFlag("UserPSIASClickToMoveRelaxTeleport")
local flag_5 = getUserFlag.getUserFlag("UserPlayerScriptsRefactor2")
local flag_6 = getUserFlag.getUserFlag("UserDoubleJumpButtonFix")
local CharacterContext = script.Parent.Parent:WaitForChild("InputContexts"):WaitForChild("CharacterContext")
local ClickToMoveAction = CharacterContext:WaitForChild("ClickToMoveAction")
local ClickToMovePositionAction = CharacterContext:WaitForChild("ClickToMovePositionAction")
local param = true
local param_2 = true
local param_3 = false
local amount = 1
local param_4 = 8
local localPlayer = Players.LocalPlayer
local ClickToMoveDisplay = require(script.Parent:WaitForChild("ClickToMoveDisplay"))
local raycastParams = RaycastParams.new()
raycastParams.FilterType = Enum.RaycastFilterType.Exclude
local FindCharacterAncestorTable = {}

if not flag_3 then
	local function FindCharacterAncestor(Parent) --[[ Line: 70 ]]
		--[[
		Upvalues:
			[1] = FindCharacterAncestor
		--]]
		if Parent then
			local humanoid = Parent:FindFirstChildOfClass("Humanoid")

			if humanoid then
				return Parent, humanoid
			else
				return FindCharacterAncestor(Parent.Parent)
			end
		else
			return
		end
	end

	FindCharacterAncestorTable.FindCharacterAncestor = FindCharacterAncestor

	local function Raycast(param_5, flag_7: boolean, param_6) --[[ Line: 82 ]]
		--[[
		Upvalues:
			[1] = Workspace
			[2] = FindCharacterAncestor
			[3] = Raycast
		--]]
		local param_7 = param_6 or {}
		local CanCollide, v_5, v_6, v_7 = Workspace:FindPartOnRayWithIgnoreList(param_5, param_7)

		if not CanCollide then
			return nil, nil
		end

		if flag_7 and CanCollide.CanCollide == false then
			local humanoid_2 = not CanCollide or CanCollide:FindFirstChildOfClass("Humanoid")

			if not humanoid_2 then
				local v_8
				v_8, humanoid_2 = FindCharacterAncestor(CanCollide.Parent)
			end

			if humanoid_2 == nil then
				table.insert(param_7, CanCollide)
				return Raycast(param_5, flag_7, param_7)
			end
		end

		return CanCollide, v_5, v_6, v_7
	end

	FindCharacterAncestorTable.Raycast = Raycast
end

local entry = {}

local function findPlayerHumanoid(Character: userdata) --[[ Line: 104 ]]
	--[[
	Upvalues:
		[1] = entry
	--]]
	local v_9

	if Character then
		v_9 = Character.Character
	else
		v_9 = Character
	end

	if v_9 then
		local humanoid_3 = entry[Character]

		if humanoid_3 and humanoid_3.Parent == v_9 then
			return humanoid_3
		end

		entry[Character] = nil
		humanoid_3 = v_9:FindFirstChildOfClass("Humanoid")

		if humanoid_3 then
			entry[Character] = humanoid_3
		end

		return humanoid_3
	end
end

local entryTable = nil
local flag_8 = nil
local flag_9 = nil
local flag_10 = nil

local function GetCharacter() --[[ Line: 128 ]]
	--[[
	Upvalues:
		[1] = localPlayer
	--]]
	local v_10 = localPlayer

	if v_10 then
		v_10 = localPlayer.Character
	end

	return v_10
end

local function UpdateIgnoreTag(flag_11) --[[ Line: 132 ]]
	--[[
	Upvalues:
		[1] = flag_8
		[2] = flag_9
		[3] = flag_10
		[4] = entryTable
		[5] = localPlayer
		[6] = CollectionService
	--]]
	if flag_11 ~= flag_8 then
		if flag_9 then
			flag_9:Disconnect()
			flag_9 = nil
		end

		if flag_10 then
			flag_10:Disconnect()
			flag_10 = nil
		end

		local v_11 = {}
		local v_12 = localPlayer

		if v_12 then
			v_12 = localPlayer.Character
		end

		__set_list(v_11, 1, {v_12})
		entryTable = v_11

		if flag_11 ~= nil then
			local v_13 = CollectionService:GetTagged(flag_8)

			for index, entry_2 in ipairs(v_13) do
				table.insert(entryTable, entry_2)
			end

			flag_9 = CollectionService:GetInstanceAddedSignal(flag_8):Connect(function(param_8) --[[ Line: 152 ]]
				--[[
				Upvalues:
					[1] = entryTable
				--]]
				table.insert(entryTable, param_8)
			end)
			flag_10 = CollectionService:GetInstanceRemovedSignal(flag_8):Connect(function(flag_12) --[[ Line: 156 ]]
				--[[
				Upvalues:
					[1] = entryTable
				--]]
				for index_2 = 1, #entryTable do
					if entryTable[index_2] ~= flag_12 then
						continue
					end

					entryTable[index_2] = entryTable[#entryTable]
					table.remove(entryTable)
					return
				end
			end)
		end
	end
end

local function getIgnoreList() --[[ Line: 168 ]]
	--[[
	Upvalues:
		[1] = entryTable
		[2] = localPlayer
	--]]
	if entryTable then
		return entryTable
	end

	entryTable = {}
	assert(entryTable, "")
	local v_14 = localPlayer

	if v_14 then
		v_14 = localPlayer.Character
	end

	table.insert(entryTable, v_14)
	return entryTable
end

local function minV(X: vector, X_2: vector) --[[ Line: 178 ]]
	local v_15 = math.min(X.X, X_2.X)
	local v_16 = math.min(X.Y, X_2.Y)
	local v_17 = math.min(X.Z, X_2.Z)
	return Vector3.new(v_15, v_16, v_17)
end

local function maxV(X_3, X_4) --[[ Line: 181 ]]
	local v_18 = math.max(X_3.X, X_4.X)
	local v_19 = math.max(X_3.Y, X_4.Y)
	local v_20 = math.max(X_3.Z, X_4.Z)
	return Vector3.new(v_18, v_19, v_20)
end

local function getCollidableExtentsSize(model: userdata?) --[[ Line: 184 ]]
	if model == nil or model.PrimaryPart == nil then
		return
	else
		assert(model, "")
		assert(model.PrimaryPart, "")
		local value = model.PrimaryPart.CFrame:Inverse()

		for index_3, part in pairs(model:GetDescendants()) do
			if not (part:IsA("BasePart") and part.CanCollide) then
				continue
			end

			local value_2 = value * part.CFrame
			local v_21 = part.Size.X / 2
			local v_22 = part.Size.Y / 2
			local v_23 = part.Size.Z / 2
			local vector3 = Vector3.new(v_21, v_22, v_23)
			local v_24 = {}
			local vector3_2 = Vector3.new(vector3.X, vector3.Y, vector3.Z)
			local v_25 = -vector3.Z
			local vector3_3 = Vector3.new(vector3.X, vector3.Y, v_25)
			local v_26 = -vector3.Y
			local vector3_4 = Vector3.new(vector3.X, v_26, vector3.Z)
			v_26 = -vector3.Y
			local v_27 = -vector3.Z
			local vector3_5 = Vector3.new(vector3.X, v_26, v_27)
			local v_28 = -vector3.X
			local vector3_6 = Vector3.new(v_28, vector3.Y, vector3.Z)
			v_28 = -vector3.X
			local v_29 = -vector3.Z
			local vector3_7 = Vector3.new(v_28, vector3.Y, v_29)
			v_28 = -vector3.X
			local v_30 = -vector3.Y
			local vector3_8 = Vector3.new(v_28, v_30, vector3.Z)
			v_28 = -vector3.X
			v_30 = -vector3.Y
			local v_31 = -vector3.Z
			__set_list(v_24, 1, {vector3_2, vector3_3, vector3_4, vector3_5, vector3_6, vector3_7, vector3_8, (Vector3.new(v_28, v_30, v_31))})

			for index_4, entry_3 in ipairs(v_24) do
				local X_5 = value_2 * entry_3
				local v_32 = math.min(vector3_9.X, X_5.X)
				local v_33 = math.min(vector3_9.Y, X_5.Y)
				local v_34 = math.min(vector3_9.Z, X_5.Z)
				local vector3_9 = Vector3.new(v_32, v_33, v_34)
				v_34 = math.max(vector3_10.X, X_5.X)
				local v_35 = math.max(vector3_10.Y, X_5.Y)
				local Z = X_5.Z
				X_5 = math.max(vector3_10.Z, Z)
				local vector3_10 = Vector3.new(v_34, v_35, X_5)
			end
		end

		local vector3_8 = Vector3.new(-inf, -inf, -inf) - Vector3.new(inf, inf, inf)

		if vector3_8.X < 0 or (vector3_8.Y < 0 or vector3_8.Z < 0) then
			return nil
		else
			return vector3_8
		end
	end
end

local function Pather(param_9, param_10, flag_13: boolean?) --[[ Line: 223 ]]
	--[[
	Upvalues:
		[1] = param_3
		[2] = localPlayer
		[3] = entry
		[4] = amount
		[5] = flag
		[6] = getCollidableExtentsSize
		[7] = flag_2
		[8] = PathfindingService
		[9] = param
		[10] = ClickToMoveDisplay
		[11] = param_4
		[12] = flag_4
		[13] = flag_3
		[14] = raycastParams
		[15] = entryTable
		[16] = Workspace
	--]]
	local CurrentWaypointPlaneDistanceTable = {}
	local param_11

	if flag_13 == nil then
		param_11 = param_3
		flag_13 = true
	else
		param_11 = flag_13
	end

	CurrentWaypointPlaneDistanceTable.Cancelled = false
	CurrentWaypointPlaneDistanceTable.Started = false
	CurrentWaypointPlaneDistanceTable.Finished = Instance.new("BindableEvent")
	CurrentWaypointPlaneDistanceTable.PathFailed = Instance.new("BindableEvent")
	CurrentWaypointPlaneDistanceTable.PathComputing = false
	CurrentWaypointPlaneDistanceTable.PathComputed = false
	CurrentWaypointPlaneDistanceTable.OriginalTargetPoint = param_9
	CurrentWaypointPlaneDistanceTable.TargetPoint = param_9
	CurrentWaypointPlaneDistanceTable.TargetSurfaceNormal = param_10
	CurrentWaypointPlaneDistanceTable.DiedConn = nil
	CurrentWaypointPlaneDistanceTable.SeatedConn = nil
	CurrentWaypointPlaneDistanceTable.BlockedConn = nil
	CurrentWaypointPlaneDistanceTable.TeleportedConn = nil
	CurrentWaypointPlaneDistanceTable.CurrentPoint = 0
	CurrentWaypointPlaneDistanceTable.HumanoidOffsetFromPath = Vector3.new(0, 0, 0)
	CurrentWaypointPlaneDistanceTable.CurrentWaypointPosition = nil
	CurrentWaypointPlaneDistanceTable.CurrentWaypointPlaneNormal = Vector3.new(0, 0, 0)
	CurrentWaypointPlaneDistanceTable.CurrentWaypointPlaneDistance = 0
	CurrentWaypointPlaneDistanceTable.CurrentWaypointNeedsJump = false
	CurrentWaypointPlaneDistanceTable.CurrentHumanoidPosition = Vector3.new(0, 0, 0)
	CurrentWaypointPlaneDistanceTable.CurrentHumanoidVelocity = 0
	CurrentWaypointPlaneDistanceTable.NextActionMoveDirection = Vector3.new(0, 0, 0)
	CurrentWaypointPlaneDistanceTable.NextActionJump = false
	CurrentWaypointPlaneDistanceTable.Timeout = 0
	local v_36

	if localPlayer then
		v_36 = v_52.Character
	else
		v_36 = v_52
	end

	local humanoid_4

	if v_36 then
		humanoid_4 = entry[v_52]

		if not humanoid_4 or humanoid_4.Parent ~= v_36 then
			entry[v_52] = nil
			humanoid_4 = v_36:FindFirstChildOfClass("Humanoid")

			if humanoid_4 then
				entry[v_52] = humanoid_4
			end
		end
	else
		humanoid_4 = nil
	end

	CurrentWaypointPlaneDistanceTable.Humanoid = humanoid_4
	CurrentWaypointPlaneDistanceTable.OriginPoint = nil
	CurrentWaypointPlaneDistanceTable.AgentCanFollowPath = false
	CurrentWaypointPlaneDistanceTable.DirectPath = false
	CurrentWaypointPlaneDistanceTable.DirectPathRiseFirst = false
	CurrentWaypointPlaneDistanceTable.stopTraverseFunc = nil
	CurrentWaypointPlaneDistanceTable.setPointFunc = nil
	CurrentWaypointPlaneDistanceTable.pointList = nil
	local humanoid_5 = CurrentWaypointPlaneDistanceTable.Humanoid

	if humanoid_5 then
		local RootPart = CurrentWaypointPlaneDistanceTable.Humanoid.RootPart
	end

	if humanoid_5 then
		CurrentWaypointPlaneDistanceTable.OriginPoint = humanoid_5.CFrame.Position
		local amount_2 = 2
		local amount_3 = 5
		local flag_14 = true
		local SeatPart = CurrentWaypointPlaneDistanceTable.Humanoid.SeatPart

		if SeatPart and SeatPart:IsA("VehicleSeat") then
			local model_2 = SeatPart:FindFirstAncestorOfClass("Model")

			if model_2 then
				model_2.PrimaryPart = SeatPart

				if flag_13 then
					local X_6 = model_2:GetExtentsSize()
					local value_3 = amount * 0.5
					local value_4 = X_6.X * X_6.X + X_6.Z * X_6.Z
					amount_2 = value_3 * math.sqrt(value_4)
					amount_3 = amount * X_6.Y
					CurrentWaypointPlaneDistanceTable.AgentCanFollowPath = true
					CurrentWaypointPlaneDistanceTable.DirectPath = flag_13
					flag_14 = false
				end

				model_2.PrimaryPart = model_2.PrimaryPart
			end
		else
			local X_7 = nil

			if flag then
				local v_37 = localPlayer

				if v_37 then
					v_37 = localPlayer.Character
				end

				if v_37 ~= nil then
					X_7 = getCollidableExtentsSize(v_37)
				end
			end

			if X_7 == nil then
				local v_38 = localPlayer

				if v_38 then
					v_38 = localPlayer.Character
				end

				X_7 = v_38:GetExtentsSize()
			end

			assert(X_7, "")
			local value_5 = amount * 0.5
			local value_6 = X_7.X * X_7.X + X_7.Z * X_7.Z
			amount_2 = value_5 * math.sqrt(value_6)
			amount_3 = amount * X_7.Y
			flag_14 = CurrentWaypointPlaneDistanceTable.Humanoid.JumpPower > 0
			CurrentWaypointPlaneDistanceTable.AgentCanFollowPath = true
			CurrentWaypointPlaneDistanceTable.DirectPath = param_11
			CurrentWaypointPlaneDistanceTable.DirectPathRiseFirst = CurrentWaypointPlaneDistanceTable.Humanoid.Sit
		end

		if flag_2 then
			CurrentWaypointPlaneDistanceTable.pathResult = PathfindingService:CreatePath({
				["PathComputed"] = nil,
				["PathComputing"] = nil,
				["DirectPath"] = nil,
				["PathWaypoint"] = true,
				["AgentRadius"] = amount_2,
				["AgentHeight"] = amount_3,
				["AgentCanJump"] = flag_14
			})
		else
			CurrentWaypointPlaneDistanceTable.pathResult = PathfindingService:CreatePath({
				["PathComputed"] = nil,
				["PathComputing"] = nil,
				["DirectPath"] = nil,
				["AgentRadius"] = amount_2,
				["AgentHeight"] = amount_3,
				["AgentCanJump"] = flag_14
			})
		end
	end

	local function Cleanup(self) --[[ Line: 352 ]]
		--[[
		Upvalues:
			[1] = CurrentWaypointPlaneDistanceTable
		--]]
		if CurrentWaypointPlaneDistanceTable.stopTraverseFunc then
			CurrentWaypointPlaneDistanceTable.stopTraverseFunc()
			CurrentWaypointPlaneDistanceTable.stopTraverseFunc = nil
		end

		if CurrentWaypointPlaneDistanceTable.BlockedConn then
			CurrentWaypointPlaneDistanceTable.BlockedConn:Disconnect()
			CurrentWaypointPlaneDistanceTable.BlockedConn = nil
		end

		if CurrentWaypointPlaneDistanceTable.DiedConn then
			CurrentWaypointPlaneDistanceTable.DiedConn:Disconnect()
			CurrentWaypointPlaneDistanceTable.DiedConn = nil
		end

		if CurrentWaypointPlaneDistanceTable.SeatedConn then
			CurrentWaypointPlaneDistanceTable.SeatedConn:Disconnect()
			CurrentWaypointPlaneDistanceTable.SeatedConn = nil
		end

		if CurrentWaypointPlaneDistanceTable.TeleportedConn then
			CurrentWaypointPlaneDistanceTable.TeleportedConn:Disconnect()
			CurrentWaypointPlaneDistanceTable.TeleportedConn = nil
		end

		CurrentWaypointPlaneDistanceTable.Started = false
	end
	CurrentWaypointPlaneDistanceTable.Cleanup = Cleanup

	local function Cancel(self_2) --[[ Line: 381 ]]
		--[[
		Upvalues:
			[1] = CurrentWaypointPlaneDistanceTable
		--]]
		CurrentWaypointPlaneDistanceTable.Cancelled = true
		CurrentWaypointPlaneDistanceTable:Cleanup()
	end
	CurrentWaypointPlaneDistanceTable.Cancel = Cancel

	local function IsActive(self_3) --[[ Line: 386 ]]
		--[[
		Upvalues:
			[1] = CurrentWaypointPlaneDistanceTable
		--]]
		local flag_15 = CurrentWaypointPlaneDistanceTable.AgentCanFollowPath and CurrentWaypointPlaneDistanceTable.Started

		if flag_15 then
			flag_15 = not CurrentWaypointPlaneDistanceTable.Cancelled
		end

		return flag_15
	end
	CurrentWaypointPlaneDistanceTable.IsActive = IsActive

	local function OnPathInterrupted(self_4) --[[ Line: 390 ]]
		--[[
		Upvalues:
			[1] = CurrentWaypointPlaneDistanceTable
		--]]
		CurrentWaypointPlaneDistanceTable.Cancelled = true
		CurrentWaypointPlaneDistanceTable:OnPointReached(false)
	end
	CurrentWaypointPlaneDistanceTable.OnPathInterrupted = OnPathInterrupted

	local function ComputePath(self_5) --[[ Line: 396 ]]
		--[[
		Upvalues:
			[1] = CurrentWaypointPlaneDistanceTable
		--]]
		if CurrentWaypointPlaneDistanceTable.OriginPoint then
			if CurrentWaypointPlaneDistanceTable.PathComputed or CurrentWaypointPlaneDistanceTable.PathComputing then
				return
			end

			CurrentWaypointPlaneDistanceTable.PathComputing = true

			if CurrentWaypointPlaneDistanceTable.AgentCanFollowPath then
				if CurrentWaypointPlaneDistanceTable.DirectPath then
					CurrentWaypointPlaneDistanceTable.pointList = { PathWaypoint.new(CurrentWaypointPlaneDistanceTable.OriginPoint, Enum.PathWaypointAction.Walk), PathWaypoint.new(CurrentWaypointPlaneDistanceTable.TargetPoint, CurrentWaypointPlaneDistanceTable.DirectPathRiseFirst and Enum.PathWaypointAction.Jump or Enum.PathWaypointAction.Walk) }
					CurrentWaypointPlaneDistanceTable.PathComputed = true
				else
					CurrentWaypointPlaneDistanceTable.pathResult:ComputeAsync(CurrentWaypointPlaneDistanceTable.OriginPoint, CurrentWaypointPlaneDistanceTable.TargetPoint)
					CurrentWaypointPlaneDistanceTable.pointList = CurrentWaypointPlaneDistanceTable.pathResult:GetWaypoints()
					CurrentWaypointPlaneDistanceTable.BlockedConn = CurrentWaypointPlaneDistanceTable.pathResult.Blocked:Connect(function(param_12) --[[ Line: 415 ]]
						--[[
						Upvalues:
							[1] = CurrentWaypointPlaneDistanceTable
						--]]
						CurrentWaypointPlaneDistanceTable:OnPathBlocked(param_12)
					end)
					CurrentWaypointPlaneDistanceTable.PathComputed = CurrentWaypointPlaneDistanceTable.pathResult.Status == Enum.PathStatus.Success
				end
			end

			CurrentWaypointPlaneDistanceTable.PathComputing = false
		end
	end
	CurrentWaypointPlaneDistanceTable.ComputePath = ComputePath

	local function IsValidPath(self_6) --[[ Line: 425 ]]
		--[[
		Upvalues:
			[1] = CurrentWaypointPlaneDistanceTable
		--]]
		CurrentWaypointPlaneDistanceTable:ComputePath()
		local v_39 = CurrentWaypointPlaneDistanceTable.PathComputed

		if v_39 then
			v_39 = CurrentWaypointPlaneDistanceTable.AgentCanFollowPath
		end

		return v_39
	end
	CurrentWaypointPlaneDistanceTable.IsValidPath = IsValidPath

	CurrentWaypointPlaneDistanceTable.Recomputing = false

	local function OnPathBlocked(self_7, flag_16) --[[ Line: 431 ]]
		--[[
		Upvalues:
			[1] = CurrentWaypointPlaneDistanceTable
			[2] = param
			[3] = ClickToMoveDisplay
		--]]
		if CurrentWaypointPlaneDistanceTable.CurrentPoint <= flag_16 and not CurrentWaypointPlaneDistanceTable.Recomputing then
			CurrentWaypointPlaneDistanceTable.Recomputing = true

			if CurrentWaypointPlaneDistanceTable.stopTraverseFunc then
				CurrentWaypointPlaneDistanceTable.stopTraverseFunc()
				CurrentWaypointPlaneDistanceTable.stopTraverseFunc = nil
			end

			CurrentWaypointPlaneDistanceTable.OriginPoint = CurrentWaypointPlaneDistanceTable.Humanoid.RootPart.CFrame.Position
			CurrentWaypointPlaneDistanceTable.pathResult:ComputeAsync(CurrentWaypointPlaneDistanceTable.OriginPoint, CurrentWaypointPlaneDistanceTable.TargetPoint)
			CurrentWaypointPlaneDistanceTable.pointList = CurrentWaypointPlaneDistanceTable.pathResult:GetWaypoints()

			if #CurrentWaypointPlaneDistanceTable.pointList > 0 then
				CurrentWaypointPlaneDistanceTable.HumanoidOffsetFromPath = CurrentWaypointPlaneDistanceTable.pointList[1].Position - CurrentWaypointPlaneDistanceTable.OriginPoint
			end

			CurrentWaypointPlaneDistanceTable.PathComputed = CurrentWaypointPlaneDistanceTable.pathResult.Status == Enum.PathStatus.Success

			if param then
				local CurrentWaypointPlaneDistance = CurrentWaypointPlaneDistanceTable
				local CurrentWaypointPlaneDistanceState = CurrentWaypointPlaneDistanceTable
				local pointList, v_40 = ClickToMoveDisplay.CreatePathDisplay(CurrentWaypointPlaneDistanceTable.pointList)
				CurrentWaypointPlaneDistance.stopTraverseFunc = pointList
				CurrentWaypointPlaneDistanceState.setPointFunc = v_40
			end

			if CurrentWaypointPlaneDistanceTable.PathComputed then
				CurrentWaypointPlaneDistanceTable.CurrentPoint = 1
				CurrentWaypointPlaneDistanceTable:OnPointReached(true)
			else
				CurrentWaypointPlaneDistanceTable.PathFailed:Fire()
				CurrentWaypointPlaneDistanceTable:Cleanup()
			end

			CurrentWaypointPlaneDistanceTable.Recomputing = false
		end
	end
	CurrentWaypointPlaneDistanceTable.OnPathBlocked = OnPathBlocked

	local function OnRenderStepped(self_8, value_7: number) --[[ Line: 467 ]]
		--[[
		Upvalues:
			[1] = CurrentWaypointPlaneDistanceTable
			[2] = param_4
		--]]
		if CurrentWaypointPlaneDistanceTable.Started and not CurrentWaypointPlaneDistanceTable.Cancelled then
			CurrentWaypointPlaneDistanceTable.Timeout = CurrentWaypointPlaneDistanceTable.Timeout + value_7

			if param_4 < CurrentWaypointPlaneDistanceTable.Timeout then
				CurrentWaypointPlaneDistanceTable:OnPointReached(false)
				return
			end

			CurrentWaypointPlaneDistanceTable.CurrentHumanoidPosition = CurrentWaypointPlaneDistanceTable.Humanoid.RootPart.Position + CurrentWaypointPlaneDistanceTable.HumanoidOffsetFromPath
			CurrentWaypointPlaneDistanceTable.CurrentHumanoidVelocity = CurrentWaypointPlaneDistanceTable.Humanoid.RootPart.Velocity

			while CurrentWaypointPlaneDistanceTable.Started and CurrentWaypointPlaneDistanceTable:IsCurrentWaypointReached() do
				CurrentWaypointPlaneDistanceTable:OnPointReached(true)
			end

			if CurrentWaypointPlaneDistanceTable.Started then
				CurrentWaypointPlaneDistanceTable.NextActionMoveDirection = CurrentWaypointPlaneDistanceTable.CurrentWaypointPosition - CurrentWaypointPlaneDistanceTable.CurrentHumanoidPosition

				if CurrentWaypointPlaneDistanceTable.NextActionMoveDirection.Magnitude > 1e-6 then
					CurrentWaypointPlaneDistanceTable.NextActionMoveDirection = CurrentWaypointPlaneDistanceTable.NextActionMoveDirection.Unit
				else
					CurrentWaypointPlaneDistanceTable.NextActionMoveDirection = Vector3.new(0, 0, 0)
				end

				if CurrentWaypointPlaneDistanceTable.CurrentWaypointNeedsJump then
					CurrentWaypointPlaneDistanceTable.NextActionJump = true
					CurrentWaypointPlaneDistanceTable.CurrentWaypointNeedsJump = false
					return
				end

				CurrentWaypointPlaneDistanceTable.NextActionJump = false
			end
		end
	end
	CurrentWaypointPlaneDistanceTable.OnRenderStepped = OnRenderStepped

	local function IsCurrentWaypointReached(self_9) --[[ Line: 505 ]]
		--[[
		Upvalues:
			[1] = CurrentWaypointPlaneDistanceTable
		--]]
		local flag_17

		if CurrentWaypointPlaneDistanceTable.CurrentWaypointPlaneNormal == Vector3.new(0, 0, 0) then
			flag_17 = true
		else
			local v_41 = CurrentWaypointPlaneDistanceTable.CurrentWaypointPlaneNormal:Dot(CurrentWaypointPlaneDistanceTable.CurrentHumanoidPosition) - CurrentWaypointPlaneDistanceTable.CurrentWaypointPlaneDistance
			local v_42 = 0.0625 * -CurrentWaypointPlaneDistanceTable.CurrentWaypointPlaneNormal:Dot(CurrentWaypointPlaneDistanceTable.CurrentHumanoidVelocity)
			flag_17 = v_41 < math.max(1, v_42)
		end

		if flag_17 then
			CurrentWaypointPlaneDistanceTable.CurrentWaypointPosition = nil
			CurrentWaypointPlaneDistanceTable.CurrentWaypointPlaneNormal = Vector3.new(0, 0, 0)
			CurrentWaypointPlaneDistanceTable.CurrentWaypointPlaneDistance = 0
		end

		return flag_17
	end
	CurrentWaypointPlaneDistanceTable.IsCurrentWaypointReached = IsCurrentWaypointReached

	local function OnPointReached(self_10, flag_18) --[[ Line: 532 ]]
		--[[
		Upvalues:
			[1] = CurrentWaypointPlaneDistanceTable
		--]]
		if flag_18 and not CurrentWaypointPlaneDistanceTable.Cancelled then
			if CurrentWaypointPlaneDistanceTable.setPointFunc then
				CurrentWaypointPlaneDistanceTable.setPointFunc(CurrentWaypointPlaneDistanceTable.CurrentPoint)
			end

			local flag_19 = CurrentWaypointPlaneDistanceTable.CurrentPoint + 1

			if #CurrentWaypointPlaneDistanceTable.pointList < flag_19 then
				if CurrentWaypointPlaneDistanceTable.stopTraverseFunc then
					CurrentWaypointPlaneDistanceTable.stopTraverseFunc()
				end

				CurrentWaypointPlaneDistanceTable.Finished:Fire()
				CurrentWaypointPlaneDistanceTable:Cleanup()
			else
				local position = CurrentWaypointPlaneDistanceTable.pointList[CurrentWaypointPlaneDistanceTable.CurrentPoint]
				local Action = CurrentWaypointPlaneDistanceTable.pointList[flag_19]
				local flag_20 = CurrentWaypointPlaneDistanceTable.Humanoid:GetState()

				if (flag_20 == Enum.HumanoidStateType.FallingDown or flag_20 == Enum.HumanoidStateType.Freefall) and true or flag_20 == Enum.HumanoidStateType.Jumping then
					flag_20 = Action.Action == Enum.PathWaypointAction.Jump

					if not flag_20 and CurrentWaypointPlaneDistanceTable.CurrentPoint > 1 then
						local x = position.Position - CurrentWaypointPlaneDistanceTable.pointList[CurrentWaypointPlaneDistanceTable.CurrentPoint - 1].Position
						local x_2 = Action.Position - position.Position
						flag_20 = Vector2.new(x.x, x.z).Unit:Dot(Vector2.new(x_2.x, x_2.z).Unit) < 0.996
					end

					if flag_20 then
						CurrentWaypointPlaneDistanceTable.Humanoid.FreeFalling:Wait()
						wait(0.1)
					end
				end

				CurrentWaypointPlaneDistanceTable:MoveToNextWayPoint(position, Action, flag_19)
			end
		else
			CurrentWaypointPlaneDistanceTable.PathFailed:Fire()
			CurrentWaypointPlaneDistanceTable:Cleanup()
			return
		end
	end
	CurrentWaypointPlaneDistanceTable.OnPointReached = OnPointReached

	local function MoveToNextWayPoint(self_11, delta: userdata, delta_2: userdata, param_13: number) --[[ Line: 594 ]]
		--[[
		Upvalues:
			[1] = CurrentWaypointPlaneDistanceTable
			[2] = flag_2
		--]]
		CurrentWaypointPlaneDistanceTable.CurrentWaypointPlaneNormal = delta.Position - delta_2.Position

		if not flag_2 or delta_2.Label ~= "Climb" then
			local CurrentWaypointPlaneDistanceData = CurrentWaypointPlaneDistanceTable
			CurrentWaypointPlaneDistanceData.CurrentWaypointPlaneNormal = Vector3.new(CurrentWaypointPlaneDistanceTable.CurrentWaypointPlaneNormal.X, 0, CurrentWaypointPlaneDistanceTable.CurrentWaypointPlaneNormal.Z)
		end

		if CurrentWaypointPlaneDistanceTable.CurrentWaypointPlaneNormal.Magnitude > 1e-6 then
			CurrentWaypointPlaneDistanceTable.CurrentWaypointPlaneNormal = CurrentWaypointPlaneDistanceTable.CurrentWaypointPlaneNormal.Unit
			CurrentWaypointPlaneDistanceTable.CurrentWaypointPlaneDistance = CurrentWaypointPlaneDistanceTable.CurrentWaypointPlaneNormal:Dot(delta_2.Position)
		else
			CurrentWaypointPlaneDistanceTable.CurrentWaypointPlaneNormal = Vector3.new(0, 0, 0)
			CurrentWaypointPlaneDistanceTable.CurrentWaypointPlaneDistance = 0
		end

		CurrentWaypointPlaneDistanceTable.CurrentWaypointNeedsJump = delta_2.Action == Enum.PathWaypointAction.Jump
		CurrentWaypointPlaneDistanceTable.CurrentWaypointPosition = delta_2.Position
		CurrentWaypointPlaneDistanceTable.CurrentPoint = param_13
		CurrentWaypointPlaneDistanceTable.Timeout = 0
	end
	CurrentWaypointPlaneDistanceTable.MoveToNextWayPoint = MoveToNextWayPoint

	local function Start(self_12, flag_21) --[[ Line: 627 ]]
		--[[
		Upvalues:
			[1] = CurrentWaypointPlaneDistanceTable
			[2] = ClickToMoveDisplay
			[3] = param
			[4] = flag_4
		--]]
		if CurrentWaypointPlaneDistanceTable.AgentCanFollowPath then
			if CurrentWaypointPlaneDistanceTable.Started then
				return
			else
				CurrentWaypointPlaneDistanceTable.Started = true
				ClickToMoveDisplay.CancelFailureAnimation()

				if param and (flag_21 == nil or flag_21) then
					local CurrentWaypointPlaneDistance_2 = CurrentWaypointPlaneDistanceTable
					local CurrentWaypointPlaneDistance_3 = CurrentWaypointPlaneDistanceTable
					local pointList_2, v_43 = ClickToMoveDisplay.CreatePathDisplay(CurrentWaypointPlaneDistanceTable.pointList, CurrentWaypointPlaneDistanceTable.OriginalTargetPoint)
					CurrentWaypointPlaneDistance_2.stopTraverseFunc = pointList_2
					CurrentWaypointPlaneDistance_3.setPointFunc = v_43
				end

				if #CurrentWaypointPlaneDistanceTable.pointList > 0 then
					local CurrentWaypointPlaneDistance_4 = CurrentWaypointPlaneDistanceTable
					local v_44 = CurrentWaypointPlaneDistanceTable.pointList[1].Position.Y - CurrentWaypointPlaneDistanceTable.OriginPoint.Y
					CurrentWaypointPlaneDistance_4.HumanoidOffsetFromPath = Vector3.new(0, v_44, 0)
					CurrentWaypointPlaneDistanceTable.CurrentHumanoidPosition = CurrentWaypointPlaneDistanceTable.Humanoid.RootPart.Position + CurrentWaypointPlaneDistanceTable.HumanoidOffsetFromPath
					CurrentWaypointPlaneDistanceTable.CurrentHumanoidVelocity = CurrentWaypointPlaneDistanceTable.Humanoid.RootPart.Velocity
					CurrentWaypointPlaneDistanceTable.SeatedConn = CurrentWaypointPlaneDistanceTable.Humanoid.Seated:Connect(function(param_14, param_15) --[[ Line: 657 ]]
						--[[
						Upvalues:
							[1] = CurrentWaypointPlaneDistanceTable
						--]]
						CurrentWaypointPlaneDistanceTable:OnPathInterrupted()
					end)
					CurrentWaypointPlaneDistanceTable.DiedConn = CurrentWaypointPlaneDistanceTable.Humanoid.Died:Connect(function() --[[ Line: 660 ]]
						--[[
						Upvalues:
							[1] = CurrentWaypointPlaneDistanceTable
						--]]
						CurrentWaypointPlaneDistanceTable:OnPathInterrupted()
					end)

					if flag_4 then
						CurrentWaypointPlaneDistanceTable.lastPosition = CurrentWaypointPlaneDistanceTable.Humanoid.RootPart.CFrame.Position
						CurrentWaypointPlaneDistanceTable.TeleportedConn = CurrentWaypointPlaneDistanceTable.Humanoid.RootPart:GetPropertyChangedSignal("CFrame"):Connect(function() --[[ Line: 665 ]]
							--[[
							Upvalues:
								[1] = CurrentWaypointPlaneDistanceTable
							--]]
							local position_2 = CurrentWaypointPlaneDistanceTable.Humanoid.RootPart.CFrame.Position
							local Magnitude = (position_2 - CurrentWaypointPlaneDistanceTable.lastPosition).Magnitude
							CurrentWaypointPlaneDistanceTable.lastPosition = position_2

							if CurrentWaypointPlaneDistanceTable.Humanoid.WalkSpeed < Magnitude then
								CurrentWaypointPlaneDistanceTable:OnPathInterrupted()
							end
						end)
					else
						CurrentWaypointPlaneDistanceTable.TeleportedConn = CurrentWaypointPlaneDistanceTable.Humanoid.RootPart:GetPropertyChangedSignal("CFrame"):Connect(function() --[[ Line: 674 ]]
							--[[
							Upvalues:
								[1] = CurrentWaypointPlaneDistanceTable
							--]]
							CurrentWaypointPlaneDistanceTable:OnPathInterrupted()
						end)
					end

					CurrentWaypointPlaneDistanceTable.CurrentPoint = 1
					CurrentWaypointPlaneDistanceTable:OnPointReached(true)
				else
					CurrentWaypointPlaneDistanceTable.PathFailed:Fire()

					if CurrentWaypointPlaneDistanceTable.stopTraverseFunc then
						CurrentWaypointPlaneDistanceTable.stopTraverseFunc()
					end
				end
			end
		else
			CurrentWaypointPlaneDistanceTable.PathFailed:Fire()
			return
		end
	end
	CurrentWaypointPlaneDistanceTable.Start = Start

	local v_45 = CurrentWaypointPlaneDistanceTable.TargetPoint + CurrentWaypointPlaneDistanceTable.TargetSurfaceNormal * 1.5

	if flag_3 then
		local raycastParams_2 = raycastParams
		local entryState

		if entryTable then
		else
			entryTable = {}
			assert(entryTable, "")
			local v_46 = localPlayer

			if v_46 then
				v_46 = localPlayer.Character
			end

			table.insert(entryTable, v_46)
		end

		entryState = entryTable
		raycastParams_2.FilterDescendantsInstances = entryState
		local position_3 = Workspace:Raycast(v_45, Vector3.new(-0, -50, -0), raycastParams)

		if position_3 then
			CurrentWaypointPlaneDistanceTable.TargetPoint = position_3.Position
		end
	else
		local ray = Ray.new(v_45, Vector3.new(0, -50, 0))
		local entryData

		if entryTable then
		else
			entryTable = {}
			assert(entryTable, "")
			local v_47 = localPlayer

			if v_47 then
				v_47 = localPlayer.Character
			end

			table.insert(entryTable, v_47)
		end

		entryData = entryTable
		local flag_22, v_48 = Workspace:FindPartOnRayWithIgnoreList(ray, entryData)

		if flag_22 then
			CurrentWaypointPlaneDistanceTable.TargetPoint = v_48
		end
	end

	CurrentWaypointPlaneDistanceTable:ComputePath()
	return CurrentWaypointPlaneDistanceTable
end

local function CheckAlive() --[[ Line: 713 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = entry
	--]]
	local Character_2 = localPlayer
	local v_49

	if Character_2 then
		v_49 = Character_2.Character
	else
		v_49 = Character_2
	end

	local humanoid_6

	if v_49 then
		humanoid_6 = entry[Character_2]

		if not humanoid_6 or humanoid_6.Parent ~= v_49 then
			entry[Character_2] = nil
			humanoid_6 = v_49:FindFirstChildOfClass("Humanoid")

			if humanoid_6 then
				entry[Character_2] = humanoid_6
			end
		end
	else
		humanoid_6 = nil
	end

	if humanoid_6 == nil then
		Character_2 = false
	else
		Character_2 = humanoid_6.Health > 0
	end

	return Character_2
end

local function GetEquippedTool(flag_23: userdata?) --[[ Line: 718 ]]
	if flag_23 ~= nil then
		for index_5, entry_4 in pairs(flag_23:GetChildren()) do
			if not entry_4:IsA("Tool") then
				continue
			end

			return entry_4
		end
	end
end

local function DisconnectEvent(flag_24) --[[ Line: 728 ]]
	if flag_24 then
		flag_24:Disconnect()
	end
end

local function calculateLocalMoveVector(X_8: vector) --[[ Line: 734 ]]
	--[[
	Upvalues:
		[1] = Workspace
	--]]
	local vector3_11 = Vector3.new(X_8.X, 0, X_8.Z)

	if vector3_11.Magnitude < 1e-6 then
		return Vector2.zero
	end

	local camera = Workspace.CurrentCamera

	if not camera then
		return Vector2.new(v_59.X, -v_59.Z)
	end

	local X_9, v_50
	local v_51
	X_9, v_50, v_51 = camera.CFrame:ToEulerAnglesYXZ()
	X_9 = CFrame.Angles(0, v_50, 0):VectorToObjectSpace(vector3_11.Unit)
	return Vector2.new(X_9.X, -X_9.Z)
end

local capturedVar_u_52 = {}
capturedVar_u_52.__index = capturedVar_u_52

local function new(self_13) --[[ Line: 754 ]]
	--[[
	Upvalues:
		[1] = capturedVar_u_52
		[2] = flag_6
	--]]
	local v_53 = setmetatable({}, capturedVar_u_52)
	v_53.mouse2DownTime = tick()
	v_53.mouse2DownPos = Vector2.new()
	v_53.mouse2UpTime = tick()
	v_53.humanoidDiedConn = nil
	v_53.characterChildAddedConn = nil
	v_53.onCharacterAddedConn = nil
	v_53.characterChildRemovedConn = nil
	v_53.renderSteppedConn = nil
	v_53.menuOpenedConnection = nil
	v_53.preferredInputChangedConnection = nil

	if not flag_6 then
		v_53.jumpEnabled = true
	end

	v_53.clickPressedConn = nil
	v_53.clickReleasedConn = nil
	v_53.shouldCleanupPath = false
	v_53.lastPatherJumped = false
	v_53.data = nil
	v_53.running = false
	return v_53
end
capturedVar_u_52.new = new

local param_16 = nil
local flag_25 = nil
local flag_26 = nil

local function CleanupPath(self_14) --[[ Line: 788 ]]
	--[[
	Upvalues:
		[1] = param_16
		[2] = flag_25
		[3] = flag_26
	--]]
	if param_16 then
		param_16:Cancel()
		param_16 = nil
	end

	if flag_25 then
		flag_25:Disconnect()
		flag_25 = nil
	end

	if flag_26 then
		flag_26:Disconnect()
		flag_26 = nil
	end

	self_14.shouldCleanupPath = true
end
capturedVar_u_52.CleanupPath = CleanupPath

local function HandleMoveTo(self_15, PathFailed, param_17, param_18, param_19, flag_27) --[[ Line: 807 ]]
	--[[
	Upvalues:
		[1] = param_16
		[2] = flag_25
		[3] = GetEquippedTool
		[4] = flag_26
		[5] = param_2
		[6] = ClickToMoveDisplay
	--]]
	self_15.shouldCleanupPath = false

	if param_16 then
		self_15:CleanupPath()
	end

	param_16 = PathFailed
	PathFailed:Start(flag_27)
	flag_25 = PathFailed.Finished.Event:Connect(function() --[[ Line: 816 ]]
		--[[
		Upvalues:
			[1] = self_15
			[2] = param_18
			[3] = GetEquippedTool
			[4] = param_19
		--]]
		self_15:CleanupPath()
		local flag_28 = param_18 and GetEquippedTool(param_19)

		if flag_28 then
			flag_28:Activate()
		end
	end)
	flag_26 = PathFailed.PathFailed.Event:Connect(function() --[[ Line: 825 ]]
		--[[
		Upvalues:
			[1] = self_15
			[2] = flag_27
			[3] = param_2
			[4] = param_16
			[5] = ClickToMoveDisplay
			[6] = param_17
		--]]
		self_15:CleanupPath()

		if flag_27 == nil or flag_27 then
			local param_20 = param_2

			if param_20 then
				local param_21 = param_16

				if param_21 then
					param_21 = param_16:IsActive()
				end

				param_20 = not param_21
			end

			if param_20 then
				ClickToMoveDisplay.PlayFailureAnimation()
			end

			ClickToMoveDisplay.DisplayFailureWaypoint(param_17)
		end
	end)
end
capturedVar_u_52.HandleMoveTo = HandleMoveTo

local function ShowPathFailedFeedback(self_16, param_22) --[[ Line: 837 ]]
	--[[
	Upvalues:
		[1] = param_16
		[2] = param_2
		[3] = ClickToMoveDisplay
	--]]
	if param_16 and param_16:IsActive() then
		param_16:Cancel()
	end

	if param_2 then
		ClickToMoveDisplay.PlayFailureAnimation()
	end

	ClickToMoveDisplay.DisplayFailureWaypoint(param_22)
end
capturedVar_u_52.ShowPathFailedFeedback = ShowPathFailedFeedback

local function OnTap(self_17, entityState, flag_29: vector?) --[[ Line: 847 ]]
	--[[
	Upvalues:
		[1] = Workspace
		[2] = localPlayer
		[3] = entry
		[4] = flag_3
		[5] = entryTable
		[6] = raycastParams
		[7] = Pather
		[8] = FindCharacterAncestorTable
		[9] = GetEquippedTool
	--]]
	local v_54 = Workspace.CurrentCamera
	local v_55 = localPlayer.Character
	local v_56 = localPlayer
	local v_57

	if v_56 then
		v_57 = v_56.Character
	else
		v_57 = v_56
	end

	local v_58

	if v_57 then
		v_58 = entry[v_56]

		if not v_58 or v_58.Parent ~= v_57 then
			entry[v_56] = nil
			v_58 = v_57:FindFirstChildOfClass("Humanoid")

			if v_58 then
				entry[v_56] = v_58
			end
		end
	else
		v_58 = nil
	end

	if v_58 == nil then
		v_56 = false
	else
		v_56 = v_58.Health > 0
	end

	if not v_56 then
		return
	end

	if #entityState ~= 1 and not flag_29 then
		v_56 = #entityState >= 2 and (v_54 and GetEquippedTool(v_55))

		if v_56 then
			v_56:Activate()
		end

		return
	end

	if not v_54 then
		return
	end

	v_56 = v_54:ScreenPointToRay(entityState[1].X, entityState[1].Y)

	if not flag_3 then
		local ray_2 = Ray.new(v_56.Origin, v_56.Direction * 1000)
		v_58 = true

		if entryTable then
		else
			entryTable = {}
			assert(entryTable, "")
			local v_60 = localPlayer

			if v_60 then
				v_60 = localPlayer.Character
			end

			table.insert(entryTable, v_60)
		end

		v_57 = entryTable
		local v_60, v_61
		local v_64
		v_60, v_64, v_61 = FindCharacterAncestorTable.Raycast(ray_2, v_58, v_57)
		v_57, v_58 = FindCharacterAncestorTable.FindCharacterAncestor(v_60)

		if flag_29 then
			v_57 = nil
		else
			flag_29 = v_64
		end

		if flag_29 and v_55 then
			self_17:CleanupPath()
			v_64 = Pather(flag_29, v_61)

			if v_64:IsValidPath() then
				self_17:HandleMoveTo(v_64, flag_29, v_57, v_55)
			else
				v_64:Cleanup()
				self_17:ShowPathFailedFeedback(flag_29)
			end
		end

		return
	end

	if entryTable then
	else
		entryTable = {}
		assert(entryTable, "")
		v_55 = localPlayer

		if v_55 then
			v_55 = localPlayer.Character
		end

		table.insert(entryTable, v_55)
	end

	local v_64 = entryTable

	if not nil then
		local v_64 = {}
	end
end
capturedVar_u_52.OnTap = OnTap

local function DisconnectEvents(self_18) --[[ Line: 944 ]]
	local humanoidDiedConn = self_18.humanoidDiedConn

	if humanoidDiedConn then
		humanoidDiedConn:Disconnect()
	end

	local v_65 = self_18.characterChildAddedConn

	if v_65 then
		v_65:Disconnect()
	end

	v_65 = self_18.onCharacterAddedConn

	if v_65 then
		v_65:Disconnect()
	end

	local renderSteppedConn = self_18.renderSteppedConn

	if renderSteppedConn then
		renderSteppedConn:Disconnect()
	end

	local characterChildRemovedConn = self_18.characterChildRemovedConn

	if characterChildRemovedConn then
		characterChildRemovedConn:Disconnect()
	end

	local v_66 = self_18.menuOpenedConnection

	if v_66 then
		v_66:Disconnect()
	end

	v_66 = self_18.preferredInputChangedConnection

	if v_66 then
		v_66:Disconnect()
	end

	v_66 = self_18.clickPressedConn

	if v_66 then
		v_66:Disconnect()
	end

	v_66 = self_18.clickReleasedConn

	if v_66 then
		v_66:Disconnect()
	end
end
capturedVar_u_52.DisconnectEvents = DisconnectEvents

local function OnPreferredInputChanged(self_19) --[[ Line: 956 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = UserInputService
	--]]
	local character = localPlayer.Character

	if character then
		local v_67 = UserInputService.PreferredInput == Enum.PreferredInput.Touch

		for index_6, entry_5 in pairs(character:GetChildren()) do
			if not entry_5:IsA("Tool") then
				continue
			end

			entry_5.ManualActivationOnly = v_67
		end
	end
end
capturedVar_u_52.OnPreferredInputChanged = OnPreferredInputChanged

local function OnCharacterAdded(self_20, ChildRemoved) --[[ Line: 968 ]]
	--[[
	Upvalues:
		[1] = ClickToMoveAction
		[2] = GuiService
		[3] = ClickToMovePositionAction
		[4] = flag_5
		[5] = param_16
		[6] = UserInputService
	--]]
	self_20:DisconnectEvents()
	self_20.clickPressedConn = ClickToMoveAction.Pressed:Connect(function() --[[ Line: 971 ]]
		--[[
		Upvalues:
			[1] = GuiService
			[2] = ClickToMovePositionAction
			[3] = flag_5
			[4] = self_20
		--]]
		local X_10, X_11 = GuiService:GetGuiInset()
		X_11 = ClickToMovePositionAction:GetState()

		if X_11.X ~= -1 or X_11.Y ~= -1 then
			local vector2

			if flag_5 then
				local Min = GuiService:GetInsetArea(Enum.ScreenInsets.None).Min
				vector2 = Vector2.new(X_11.X + Min.X, X_11.Y + Min.Y)
			else
				vector2 = Vector2.new(X_11.X - X_10.X, X_11.Y - X_10.Y)
			end

			self_20.mouse2DownPos = vector2
			self_20.mouse2DownTime = tick()
		end
	end)
	self_20.clickReleasedConn = ClickToMoveAction.Released:Connect(function() --[[ Line: 987 ]]
		--[[
		Upvalues:
			[1] = self_20
			[2] = param_16
		--]]
		self_20.mouse2UpTime = tick()
		local mouse2DownPos = self_20.mouse2DownPos

		if self_20.data and self_20.data.controlModule.actions.MoveAction then
			local param_23 = param_16 or self_20.data.controlModule.actions.MoveAction:GetState().Magnitude <= 0

			if self_20.mouse2UpTime - self_20.mouse2DownTime < 0.25 and param_23 then
				self_20:OnTap({ mouse2DownPos })
			end
		end
	end)
	self_20.menuOpenedConnection = GuiService.MenuOpened:Connect(function() --[[ Line: 1002 ]]
		--[[
		Upvalues:
			[1] = self_20
		--]]
		self_20:CleanupPath()
	end)

	local function OnCharacterChildAdded(Died) --[[ Line: 1006 ]]
		--[[
		Upvalues:
			[1] = UserInputService
			[2] = self_20
		--]]
		if UserInputService.PreferredInput == Enum.PreferredInput.Touch and Died:IsA("Tool") then
			Died.ManualActivationOnly = true
		end

		if Died:IsA("Humanoid") then
			local humanoidDiedConn_2 = self_20.humanoidDiedConn

			if humanoidDiedConn_2 then
				humanoidDiedConn_2:Disconnect()
			end

			self_20.humanoidDiedConn = Died.Died:Connect(function() --[[ Line: 1014 ]] end)
		end
	end

	self_20.characterChildAddedConn = ChildRemoved.ChildAdded:Connect(function(param_24) --[[ Line: 1022 ]]
		--[[
		Upvalues:
			[1] = OnCharacterChildAdded
		--]]
		OnCharacterChildAdded(param_24)
	end)
	self_20.characterChildRemovedConn = ChildRemoved.ChildRemoved:Connect(function(flag_30) --[[ Line: 1025 ]]
		--[[
		Upvalues:
			[1] = UserInputService
		--]]
		if UserInputService.PreferredInput == Enum.PreferredInput.Touch and flag_30:IsA("Tool") then
			flag_30.ManualActivationOnly = false
		end
	end)

	for index_7, entry_6 in pairs(ChildRemoved:GetChildren()) do
		OnCharacterChildAdded(entry_6)
	end

	self_20.preferredInputChangedConnection = UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(function() --[[ Line: 1037 ]]
		--[[
		Upvalues:
			[1] = self_20
		--]]
		self_20:OnPreferredInputChanged()
	end)
end
capturedVar_u_52.OnCharacterAdded = OnCharacterAdded

local function start(self_21) --[[ Line: 1042 ]]
	self_21:Enable(true)
end
capturedVar_u_52.Start = start

local function Stop(self_22) --[[ Line: 1046 ]]
	self_22:Enable(false)
end
capturedVar_u_52.Stop = Stop

local function Enable(self_23, flag_31: boolean, param_25: boolean, param_26) --[[ Line: 1051 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = flag_6
		[3] = UserInputService
		[4] = ClickToMoveAction
		[5] = ClickToMovePositionAction
	--]]
	if flag_31 then
		if not self_23.running then
			if localPlayer.Character then
				self_23:OnCharacterAdded(localPlayer.Character)
			end

			self_23.onCharacterAddedConn = localPlayer.CharacterAdded:Connect(function(param_27) --[[ Line: 1057 ]]
				--[[
				Upvalues:
					[1] = self_23
				--]]
				self_23:OnCharacterAdded(param_27)
			end)
			self_23.running = true
		end

		if not flag_6 then
			self_23.touchJumpController = param_26

			if self_23.touchJumpController then
				self_23.touchJumpController:Enable(self_23.jumpEnabled)
			end
		end
	else
		if self_23.running then
			self_23:DisconnectEvents()
			self_23:CleanupPath()
			local flag_32 = UserInputService.PreferredInput == Enum.PreferredInput.Touch and localPlayer.Character

			if flag_32 then
				for index_8, entry_7 in pairs(flag_32:GetChildren()) do
					if not entry_7:IsA("Tool") then
						continue
					end

					entry_7.ManualActivationOnly = false
				end
			end

			self_23.running = false
		end

		if not flag_6 then
			if self_23.touchJumpController and not self_23.jumpEnabled then
				self_23.touchJumpController:Enable(true)
			end

			self_23.touchJumpController = nil
		end
	end

	ClickToMoveAction.Enabled = flag_31
	ClickToMovePositionAction.Enabled = flag_31
	self_23.wasdEnabled = flag_31 and param_25 and param_25 or false
	self_23.enabled = flag_31
end
capturedVar_u_52.Enable = Enable

local function Update(self_24, controlModule, param_28) --[[ Line: 1100 ]]
	--[[
	Upvalues:
		[1] = param_16
		[2] = calculateLocalMoveVector
	--]]
	assert(controlModule.controlModule.actions.MoveAction)
	assert(controlModule.controlModule.actions.JumpAction)

	if not self_24.data then
		self_24.data = controlModule
	end

	if param_16 then
		ClickToMoveScriptableBinding_2:OnRenderStepped(param_28)

		if param_16 and param_16 == ClickToMoveScriptableBinding_2 then
			local v_68 = calculateLocalMoveVector(ClickToMoveScriptableBinding_2.NextActionMoveDirection)
			local ClickToMoveScriptableBinding = controlModule.controlModule.actions.MoveAction:FindFirstChild("ClickToMoveScriptableBinding")

			if ClickToMoveScriptableBinding then
				ClickToMoveScriptableBinding:Fire(v_68)
			end

			controlModule.controlModule.moveVector = v_68

			if ClickToMoveScriptableBinding_2.NextActionJump then
				local flag_33 = controlModule.controlModule.actions.JumpAction:GetState() ~= true and controlModule.controlModule.actions.JumpAction:FindFirstChild("ClickToMoveScriptableBinding")

				if flag_33 then
					flag_33:Fire(true)
				end

				self_24.lastPatherJumped = true
				controlModule.controlModule.isJumping = true
			elseif self_24.lastPatherJumped then
				local flag_34 = controlModule.controlModule.actions.JumpAction:GetState() == true and controlModule.controlModule.actions.JumpAction:FindFirstChild("ClickToMoveScriptableBinding")

				if flag_34 then
					flag_34:Fire(false)
				end

				self_24.lastPatherJumped = false
				controlModule.controlModule.isJumping = false
			end
		elseif self_24.lastPatherJumped then
			local flag_35 = controlModule.controlModule.actions.JumpAction:GetState() == true and controlModule.controlModule.actions.JumpAction:FindFirstChild("ClickToMoveScriptableBinding")

			if flag_35 then
				flag_35:Fire(false)
			end

			self_24.lastPatherJumped = false
		end
	end

	if self_24.shouldCleanupPath then
		self_24.shouldCleanupPath = false
		local ClickToMoveScriptableBinding_2 = controlModule.controlModule.actions.MoveAction:FindFirstChild("ClickToMoveScriptableBinding")

		if ClickToMoveScriptableBinding_2 then
			ClickToMoveScriptableBinding_2:Fire(Vector2.zero)
		end

		controlModule.controlModule.moveVector = Vector2.zero
		self_24.lastPatherJumped = false
		ClickToMoveScriptableBinding_2 = controlModule.controlModule.actions.JumpAction:FindFirstChild("ClickToMoveScriptableBinding")

		if ClickToMoveScriptableBinding_2 then
			ClickToMoveScriptableBinding_2:Fire(false)
		end

		controlModule.controlModule.isJumping = false
	end
end
capturedVar_u_52.Update = Update

local function SetShowPath(self_25, param_29) --[[ Line: 1176 ]]
	--[[
	Upvalues:
		[1] = param
	--]]
	param = param_29
end
capturedVar_u_52.SetShowPath = SetShowPath

local function GetShowPath(self_26) --[[ Line: 1180 ]]
	--[[
	Upvalues:
		[1] = param
	--]]
	return param
end
capturedVar_u_52.GetShowPath = GetShowPath

local function SetWaypointTexture(self_27, param_30) --[[ Line: 1184 ]]
	--[[
	Upvalues:
		[1] = ClickToMoveDisplay
	--]]
	ClickToMoveDisplay.SetWaypointTexture(param_30)
end
capturedVar_u_52.SetWaypointTexture = SetWaypointTexture

local function GetWaypointTexture(self_28) --[[ Line: 1188 ]]
	--[[
	Upvalues:
		[1] = ClickToMoveDisplay
	--]]
	return ClickToMoveDisplay.GetWaypointTexture()
end
capturedVar_u_52.GetWaypointTexture = GetWaypointTexture

local function SetWaypointRadius(self_29, param_31) --[[ Line: 1192 ]]
	--[[
	Upvalues:
		[1] = ClickToMoveDisplay
	--]]
	ClickToMoveDisplay.SetWaypointRadius(param_31)
end
capturedVar_u_52.SetWaypointRadius = SetWaypointRadius

local function GetWaypointRadius(self_30) --[[ Line: 1196 ]]
	--[[
	Upvalues:
		[1] = ClickToMoveDisplay
	--]]
	return ClickToMoveDisplay.GetWaypointRadius()
end
capturedVar_u_52.GetWaypointRadius = GetWaypointRadius

local function SetEndWaypointTexture(self_31, param_32) --[[ Line: 1200 ]]
	--[[
	Upvalues:
		[1] = ClickToMoveDisplay
	--]]
	ClickToMoveDisplay.SetEndWaypointTexture(param_32)
end
capturedVar_u_52.SetEndWaypointTexture = SetEndWaypointTexture

local function GetEndWaypointTexture(self_32) --[[ Line: 1204 ]]
	--[[
	Upvalues:
		[1] = ClickToMoveDisplay
	--]]
	return ClickToMoveDisplay.GetEndWaypointTexture()
end
capturedVar_u_52.GetEndWaypointTexture = GetEndWaypointTexture

local function SetWaypointsAlwaysOnTop(self_33, param_33) --[[ Line: 1208 ]]
	--[[
	Upvalues:
		[1] = ClickToMoveDisplay
	--]]
	ClickToMoveDisplay.SetWaypointsAlwaysOnTop(param_33)
end
capturedVar_u_52.SetWaypointsAlwaysOnTop = SetWaypointsAlwaysOnTop

local function GetWaypointsAlwaysOnTop(self_34) --[[ Line: 1212 ]]
	--[[
	Upvalues:
		[1] = ClickToMoveDisplay
	--]]
	return ClickToMoveDisplay.GetWaypointsAlwaysOnTop()
end
capturedVar_u_52.GetWaypointsAlwaysOnTop = GetWaypointsAlwaysOnTop

local function SetFailureAnimationEnabled(self_35, param_34) --[[ Line: 1216 ]]
	--[[
	Upvalues:
		[1] = param_2
	--]]
	param_2 = param_34
end
capturedVar_u_52.SetFailureAnimationEnabled = SetFailureAnimationEnabled

local function GetFailureAnimationEnabled(self_36) --[[ Line: 1220 ]]
	--[[
	Upvalues:
		[1] = param_2
	--]]
	return param_2
end
capturedVar_u_52.GetFailureAnimationEnabled = GetFailureAnimationEnabled

local function SetIgnoredPartsTag(self_37, param_35) --[[ Line: 1224 ]]
	--[[
	Upvalues:
		[1] = UpdateIgnoreTag
	--]]
	UpdateIgnoreTag(param_35)
end
capturedVar_u_52.SetIgnoredPartsTag = SetIgnoredPartsTag

local function GetIgnoredPartsTag(self_38) --[[ Line: 1228 ]]
	--[[
	Upvalues:
		[1] = flag_8
	--]]
	return flag_8
end
capturedVar_u_52.GetIgnoredPartsTag = GetIgnoredPartsTag

local function SetUseDirectPath(self_39, param_36) --[[ Line: 1232 ]]
	--[[
	Upvalues:
		[1] = param_3
	--]]
	param_3 = param_36
end
capturedVar_u_52.SetUseDirectPath = SetUseDirectPath

local function GetUseDirectPath(self_40) --[[ Line: 1236 ]]
	--[[
	Upvalues:
		[1] = param_3
	--]]
	return param_3
end
capturedVar_u_52.GetUseDirectPath = GetUseDirectPath

local function SetAgentSizeIncreaseFactor(self_41, value_8: number) --[[ Line: 1240 ]]
	--[[
	Upvalues:
		[1] = amount
	--]]
	amount = value_8 / 100 + 1
end
capturedVar_u_52.SetAgentSizeIncreaseFactor = SetAgentSizeIncreaseFactor

local function GetAgentSizeIncreaseFactor(self_42) --[[ Line: 1244 ]]
	--[[
	Upvalues:
		[1] = amount
	--]]
	return (amount - 1) * 100
end
capturedVar_u_52.GetAgentSizeIncreaseFactor = GetAgentSizeIncreaseFactor

local function SetUnreachableWaypointTimeout(self_43, param_37) --[[ Line: 1248 ]]
	--[[
	Upvalues:
		[1] = param_4
	--]]
	param_4 = param_37
end
capturedVar_u_52.SetUnreachableWaypointTimeout = SetUnreachableWaypointTimeout

local function GetUnreachableWaypointTimeout(self_44) --[[ Line: 1252 ]]
	--[[
	Upvalues:
		[1] = param_4
	--]]
	return param_4
end
capturedVar_u_52.GetUnreachableWaypointTimeout = GetUnreachableWaypointTimeout

if not flag_6 then
	local function SetUserJumpEnabled(self_45, param_38) --[[ Line: 1257 ]]
		self_45.jumpEnabled = param_38

		if self_45.touchJumpController then
			self_45.touchJumpController:Enable(param_38)
		end
	end
	capturedVar_u_52.SetUserJumpEnabled = SetUserJumpEnabled

	local function GetUserJumpEnabled(self_46) --[[ Line: 1264 ]]
		return self_46.jumpEnabled
	end
	capturedVar_u_52.GetUserJumpEnabled = GetUserJumpEnabled
end

local function MoveTo(self_47, param_39, param_40, param_41) --[[ Line: 1269 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = Pather
	--]]
	local character_2 = localPlayer.Character

	if character_2 == nil then
		return false
	end

	local flag_36 = Pather(param_39, Vector3.new(0, 1, 0), param_41)

	if not (flag_36 and flag_36:IsValidPath()) then
		return false
	end

	self_47:HandleMoveTo(flag_36, param_39, nil, character_2, param_40)
	return true
end
capturedVar_u_52.MoveTo = MoveTo

return capturedVar_u_52
