-- [[ game.StarterPlayer.PlayerModule.ControlModule.ClickToMoveDisplay ]]
-- Decompiled with x2125.xyz
local v_1 = {}
local param = "rbxasset://textures/ui/traildot.png"
local param_2 = "rbxasset://textures/ui/waypoint.png"
local param_3 = false
local uDim2 = UDim2.new(0, 42, 0, 50)
local vector2 = Vector2.new(0, 0.5)
local vector2_2 = Vector2.new(0, 1)
local vector2_3 = Vector2.new(0, 0.5)
local vector2_4 = Vector2.new(0.1, 0.5)
local vector2_5 = Vector2.new(-0.1, 0.5)
local vector2_6 = Vector2.new(1.5, 1.5)
local raycastParams = RaycastParams.new()
raycastParams.FilterType = Enum.RaycastFilterType.Exclude
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local flag = require(script.Parent.Parent:WaitForChild("CommonUtils")).get("FlagUtil").getUserFlag("UserRaycastUpdateAPI2")
local localPlayer = Players.LocalPlayer

local function CreateWaypointTemplates() --[[ Line: 55 ]]
	--[[
	Upvalues:
		[1] = vector2_6
		[2] = param_3
		[3] = param
		[4] = uDim2
		[5] = vector2
		[6] = param_2
		[7] = vector2_3
	--]]
	local TrailDot = Instance.new("Part")
	TrailDot.Size = Vector3.new(1, 1, 1)
	TrailDot.Anchored = true
	TrailDot.CanCollide = false
	TrailDot.Name = "TrailDot"
	TrailDot.Transparency = 1
	local v_2 = Instance.new("ImageHandleAdornment")
	v_2.Name = "TrailDotImage"
	v_2.Size = vector2_6
	v_2.SizeRelativeOffset = Vector3.new(0, 0, -0.1)
	v_2.AlwaysOnTop = param_3
	v_2.Image = param
	v_2.Adornee = TrailDot
	v_2.Parent = TrailDot
	v_2 = Instance.new("Part")
	v_2.Size = Vector3.new(2, 2, 2)
	v_2.Anchored = true
	v_2.CanCollide = false
	v_2.Name = "EndWaypoint"
	v_2.Transparency = 1
	local v_3 = Instance.new("ImageHandleAdornment")
	v_3.Name = "TrailDotImage"
	v_3.Size = vector2_6
	v_3.SizeRelativeOffset = Vector3.new(0, 0, -0.1)
	v_3.AlwaysOnTop = param_3
	v_3.Image = param
	v_3.Adornee = v_2
	v_3.Parent = v_2
	v_3 = Instance.new("BillboardGui")
	v_3.Name = "EndWaypointBillboard"
	v_3.Size = uDim2
	v_3.LightInfluence = 0
	v_3.SizeOffset = vector2
	v_3.AlwaysOnTop = true
	v_3.Adornee = v_2
	v_3.Parent = v_2
	local v_4 = Instance.new("ImageLabel")
	v_4.Image = param_2
	v_4.BackgroundTransparency = 1
	v_4.Size = UDim2.new(1, 0, 1, 0)
	v_4.Parent = v_3
	v_4 = Instance.new("Part")
	v_4.Size = Vector3.new(2, 2, 2)
	v_4.Anchored = true
	v_4.CanCollide = false
	v_4.Name = "FailureWaypoint"
	v_4.Transparency = 1
	v_3 = Instance.new("ImageHandleAdornment")
	v_3.Name = "TrailDotImage"
	v_3.Size = vector2_6
	v_3.SizeRelativeOffset = Vector3.new(0, 0, -0.1)
	v_3.AlwaysOnTop = param_3
	v_3.Image = param
	v_3.Adornee = v_4
	v_3.Parent = v_4
	v_3 = Instance.new("BillboardGui")
	v_3.Name = "FailureWaypointBillboard"
	v_3.Size = uDim2
	v_3.LightInfluence = 0
	v_3.SizeOffset = vector2_3
	v_3.AlwaysOnTop = true
	v_3.Adornee = v_4
	v_3.Parent = v_4
	local frame = Instance.new("Frame")
	frame.BackgroundTransparency = 1
	frame.Size = UDim2.new(0, 0, 0, 0)
	frame.Position = UDim2.new(0.5, 0, 1, 0)
	frame.Parent = v_3
	v_3 = Instance.new("ImageLabel")
	v_3.Image = param_2
	v_3.BackgroundTransparency = 1
	v_3.Position = UDim2.new(0, -uDim2.X.Offset / 2, 0, -uDim2.Y.Offset)
	v_3.Size = uDim2
	v_3.Parent = frame
	return TrailDot, v_2, v_4
end

local capturedVar_u_5, capturedVar_u_6, capturedVar_u_7 = CreateWaypointTemplates()

local function getTrailDotParent() --[[ Line: 139 ]]
	--[[
	Upvalues:
		[1] = Workspace
	--]]
	local v_8 = Workspace.CurrentCamera:FindFirstChild("ClickToMoveDisplay")

	if not v_8 then
		v_8 = Instance.new("Model")
		v_8.Name = "ClickToMoveDisplay"
		v_8.Parent = v_5
	end

	return v_8
end

local function placePathWaypoint(param_4, value: vector) --[[ Line: 150 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = raycastParams
		[3] = Workspace
		[4] = localPlayer
	--]]
	local v_9, v_10

	if flag then
		raycastParams.FilterDescendantsInstances = { Workspace.CurrentCamera, localPlayer.Character }
		v_9 = Workspace:Raycast(value + Vector3.new(0, 2.5, 0), Vector3.new(-0, -10, -0), raycastParams)

		if v_9 then
			param_4.CFrame = CFrame.lookAlong(v_9.Position, v_9.Normal)
			v_10 = Workspace.CurrentCamera:FindFirstChild("ClickToMoveDisplay")

			if not v_10 then
				v_10 = Instance.new("Model")
				v_10.Name = "ClickToMoveDisplay"
				v_10.Parent = v_9
			end

			param_4.Parent = v_10
			return
		end
	else
		local v_11
		v_10, v_9, v_11 = Workspace:FindPartOnRayWithIgnoreList(Ray.new(value + Vector3.new(0, 2.5, 0), Vector3.new(0, -10, 0)), { Workspace.CurrentCamera, localPlayer.Character })

		if v_10 then
			param_4.CFrame = CFrame.new(v_9, v_9 + v_11)
			v_9 = Workspace.CurrentCamera:FindFirstChild("ClickToMoveDisplay")

			if not v_9 then
				v_9 = Instance.new("Model")
				v_9.Name = "ClickToMoveDisplay"
				v_9.Parent = v_11
			end

			param_4.Parent = v_9
		end
	end
end

local newTable = {}
newTable.__index = newTable

local function Destroy(self) --[[ Line: 173 ]]
	self.DisplayModel:Destroy()
end
newTable.Destroy = Destroy

local function NewDisplayModel(self_2, param_5) --[[ Line: 177 ]]
	--[[
	Upvalues:
		[1] = capturedVar_u_5
		[2] = placePathWaypoint
	--]]
	local v_12 = capturedVar_u_5:Clone()
	placePathWaypoint(v_12, param_5)
	return v_12
end
newTable.NewDisplayModel = NewDisplayModel

local function new(self_3, param_6) --[[ Line: 183 ]]
	--[[
	Upvalues:
		[1] = newTable
	--]]
	local v_13 = setmetatable({}, newTable)
	v_13.DisplayModel = v_13:NewDisplayModel(self_3)
	v_13.ClosestWayPoint = param_6
	return v_13
end
newTable.new = new

local newState = {}
newState.__index = newState

local function destroy(self_4) --[[ Line: 195 ]]
	self_4.Destroyed = true
	self_4.Tween:Cancel()
	self_4.DisplayModel:Destroy()
end
newState.Destroy = destroy

local function newDisplayModel(self_5, param_7) --[[ Line: 201 ]]
	--[[
	Upvalues:
		[1] = capturedVar_u_6
		[2] = placePathWaypoint
	--]]
	local v_14 = capturedVar_u_6:Clone()
	placePathWaypoint(v_14, param_7)
	return v_14
end
newState.NewDisplayModel = newDisplayModel

local function CreateTween(self_6) --[[ Line: 207 ]]
	--[[
	Upvalues:
		[1] = TweenService
		[2] = vector2_2
	--]]
	local tweenInfo = TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, -1, true)
	local state_table = {
		["AlwaysOnTop"] = nil,
		["SizeOffset"] = vector2_2
	}
	local v_15 = TweenService:Create(self_6.DisplayModel.EndWaypointBillboard, tweenInfo, state_table)
	v_15:Play()
	return v_15
end
newState.CreateTween = CreateTween

local function TweenInFrom(self_7, value_2: vector) --[[ Line: 218 ]]
	--[[
	Upvalues:
		[1] = TweenService
	--]]
	local Y = value_2 - self_7.DisplayModel.Position
	local EndWaypointBillboard = self_7.DisplayModel.EndWaypointBillboard
	EndWaypointBillboard.StudsOffset = Vector3.new(0, Y.Y, 0)
	local tweenInfo_2 = TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)
	EndWaypointBillboard = TweenService:Create(self_7.DisplayModel.EndWaypointBillboard, tweenInfo_2, {
		["TrailDot"] = Vector3.new(0, 0, 0)
	})
	EndWaypointBillboard:Play()
	return EndWaypointBillboard
end
newState.TweenInFrom = TweenInFrom

local function new_2(self_8: vector, param_8: number?, value_3: vector?) --[[ Line: 229 ]]
	--[[
	Upvalues:
		[1] = newState
	--]]
	local Destroyed = setmetatable({}, newState)
	Destroyed.DisplayModel = Destroyed:NewDisplayModel(self_8)
	Destroyed.Destroyed = false

	if value_3 and (value_3 - self_8).Magnitude > 5 then
		Destroyed.Tween = Destroyed:TweenInFrom(value_3)
		coroutine.wrap(function() --[[ Line: 236 ]]
			--[[
			Upvalues:
				[1] = Destroyed
			--]]
			Destroyed.Tween.Completed:Wait()

			if not Destroyed.Destroyed then
				Destroyed.Tween = Destroyed:CreateTween()
			end
		end)()
	else
		Destroyed.Tween = Destroyed:CreateTween()
	end

	Destroyed.ClosestWayPoint = param_8
	return Destroyed
end
newState.new = new_2

local newData = {}
newData.__index = newData

local function Hide(self_9) --[[ Line: 253 ]]
	self_9.DisplayModel.Parent = nil
end
newData.Hide = Hide

local function Destroy_2(self_10) --[[ Line: 257 ]]
	self_10.DisplayModel:Destroy()
end
newData.Destroy = Destroy_2

local function NewDisplayModel_2(self_11, value_4) --[[ Line: 261 ]]
	--[[
	Upvalues:
		[1] = capturedVar_u_7
		[2] = placePathWaypoint
		[3] = flag
		[4] = raycastParams
		[5] = Workspace
		[6] = localPlayer
	--]]
	local v_16 = capturedVar_u_7:Clone()
	placePathWaypoint(v_16, value_4)
	local v_17, v_18

	if flag then
		raycastParams.FilterDescendantsInstances = { Workspace.CurrentCamera, localPlayer.Character }
		v_17 = Workspace:Raycast(value_4 + Vector3.new(0, 2.5, 0), Vector3.new(-0, -10, -0), raycastParams)

		if v_17 then
			v_16.CFrame = CFrame.lookAlong(v_17.Position, v_17.Normal)
			v_18 = Workspace.CurrentCamera:FindFirstChild("ClickToMoveDisplay")

			if not v_18 then
				v_18 = Instance.new("Model")
				v_18.Name = "ClickToMoveDisplay"
				v_18.Parent = v_17
			end

			v_16.Parent = v_18
			return v_16
		end
	else
		local v_19
		v_18, v_17, v_19 = Workspace:FindPartOnRayWithIgnoreList(Ray.new(value_4 + Vector3.new(0, 2.5, 0), Vector3.new(0, -10, 0)), { Workspace.CurrentCamera, localPlayer.Character })

		if v_18 then
			v_16.CFrame = CFrame.new(v_17, v_17 + v_19)
			v_17 = Workspace.CurrentCamera:FindFirstChild("ClickToMoveDisplay")

			if not v_17 then
				v_17 = Instance.new("Model")
				v_17.Name = "ClickToMoveDisplay"
				v_17.Parent = v_19
			end

			v_16.Parent = v_17
		end
	end

	return v_16
end
newData.NewDisplayModel = NewDisplayModel_2

local function RunFailureTween(self_12) --[[ Line: 284 ]]
	--[[
	Upvalues:
		[1] = TweenService
		[2] = vector2_4
		[3] = vector2_5
		[4] = vector2_3
	--]]
	wait(0.125)
	local tweenInfo_3 = TweenInfo.new(0.0625, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)
	local stateTableState = {
		["Parent"] = nil,
		["SizeOffset"] = vector2_4
	}
	local tweenInfo_4 = TweenService:Create(self_12.DisplayModel.FailureWaypointBillboard, tweenInfo_3, stateTableState)
	tweenInfo_4:Play()
	TweenService:Create(self_12.DisplayModel.FailureWaypointBillboard.Frame, tweenInfo_3, {
		["SizeOffset"] = 10
	}):Play()
	tweenInfo_4.Completed:wait()
	tweenInfo_4 = TweenInfo.new(0.125, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 3, true)
	local stateTableData = {
		["Parent"] = nil,
		["SizeOffset"] = vector2_5
	}
	stateTableState = TweenService:Create(self_12.DisplayModel.FailureWaypointBillboard, tweenInfo_4, stateTableData)
	stateTableState:Play()
	tweenInfo_4 = TweenInfo.new(0.125, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 3, true)
	TweenService:Create(self_12.DisplayModel.FailureWaypointBillboard.Frame.ImageLabel, tweenInfo_4, {
		["FailureWaypointBillboard"] = nil,
		["ImageColor3"] = Color3.new(0.75, 0.75, 0.75)
	}):Play()
	TweenService:Create(self_12.DisplayModel.FailureWaypointBillboard.Frame, tweenInfo_4, {
		["SizeOffset"] = -10
	}):Play()
	stateTableState.Completed:wait()
	local tweenInfo_5 = TweenInfo.new(0.0625, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)
	local stateTableTable = {
		["Parent"] = nil,
		["SizeOffset"] = vector2_3
	}
	stateTableData = TweenService:Create(self_12.DisplayModel.FailureWaypointBillboard, tweenInfo_5, stateTableTable)
	stateTableData:Play()
	TweenService:Create(self_12.DisplayModel.FailureWaypointBillboard.Frame, tweenInfo_5, {
		["SizeOffset"] = 0
	}):Play()
	stateTableData.Completed:wait()
	wait(0.125)
end
newData.RunFailureTween = RunFailureTween

local function new_3(self_13) --[[ Line: 355 ]]
	--[[
	Upvalues:
		[1] = newData
	--]]
	local v_20 = setmetatable({}, newData)
	v_20.DisplayModel = v_20:NewDisplayModel(self_13)
	return v_20
end
newData.new = new_3

local animation = Instance.new("Animation")
animation.AnimationId = "rbxassetid://2874840706"
local animationTrack = nil

local function getFailureAnimationTrack(flag_2) --[[ Line: 369 ]]
	--[[
	Upvalues:
		[1] = animationTrack
		[2] = animation
	--]]
	if flag_2 == nil then
		return animationTrack
	end

	animationTrack = flag_2:LoadAnimation(animation)
	assert(animationTrack, "")
	animationTrack.Priority = Enum.AnimationPriority.Action
	animationTrack.Looped = false
	return animationTrack
end

local function findPlayerHumanoid() --[[ Line: 380 ]]
	--[[
	Upvalues:
		[1] = localPlayer
	--]]
	local character = localPlayer.Character

	if character then
		return character:FindFirstChildOfClass("Humanoid")
	end
end

local function createTrailDots(entityState, param_9: vector) --[[ Line: 387 ]]
	--[[
	Upvalues:
		[1] = newTable
		[2] = newState
	--]]
	local entry = {}
	local new_4 = 1

	for index = 1, #entityState - 1 do
		local v_21 = (entityState[index].Position - entityState[#entityState].Position).Magnitude < 3

		if index % 2 == 0 then
			local flag_3 = not v_21
		else
			local flag_3 = false
		end

		if not flag_3 then
			continue
		end

		entry[new_4] = newTable.new(entityState[index].Position, index)
		new_4 = new_4 + 1
	end

	new_4 = newState.new(entityState[#entityState].Position, #entityState, param_9)
	table.insert(entry, new_4)
	local v_22 = {}
	local flag_3 = 1

	for index_2 = #entry, 1, -1 do
		v_22[flag_3] = entry[index_2]
		flag_3 = flag_3 + 1
	end

	return v_22
end

local function getTrailDotScale(value_5: number, value_6: userdata) --[[ Line: 412 ]]
	local value_7 = value_5 - 10
	return value_6 * (math.clamp(value_7, 0, 90) / 90 * 1.5 + 1)
end

local amount = 0

local function CreatePathDisplay(self_14, param_10) --[[ Line: 421 ]]
	--[[
	Upvalues:
		[1] = amount
		[2] = createTrailDots
		[3] = RunService
		[4] = Workspace
		[5] = vector2_6
	--]]
	amount = amount + 1
	local entryTable = createTrailDots(self_14, param_10)

	local function removePathBeforePoint(flag_4) --[[ Line: 425 ]]
		--[[
		Upvalues:
			[1] = entryTable
		--]]
		for index_3 = #entryTable, 1, -1 do
			local ClosestWayPoint = entryTable[index_3]

			if ClosestWayPoint.ClosestWayPoint > flag_4 then
				break
			end

			ClosestWayPoint:Destroy()
			entryTable[index_3] = nil
		end
	end

	local capturedVar_u_23 = "ClickToMoveResizeTrail" .. amount

	local function resizeTrailDots() --[[ Line: 439 ]]
		--[[
		Upvalues:
			[1] = entryTable
			[2] = RunService
			[3] = capturedVar_u_23
			[4] = Workspace
			[5] = vector2_6
		--]]
		if #entryTable == 0 then
			RunService:UnbindFromRenderStep(capturedVar_u_23)
		else
			local position = Workspace.CurrentCamera.CFrame.Position

			for index_4 = 1, #entryTable do
				local TrailDotImage = entryTable[index_4].DisplayModel:FindFirstChild("TrailDotImage")

				if not TrailDotImage then
					continue
				end

				local value_8 = (entryTable[index_4].DisplayModel.Position - position).Magnitude - 10
				TrailDotImage.Size = vector2_6 * (math.clamp(value_8, 0, 90) / 90 * 1.5 + 1)
			end
		end
	end

	RunService:BindToRenderStep(capturedVar_u_23, Enum.RenderPriority.Camera.Value - 1, resizeTrailDots)
	return function() --[[ Line: 455 ]]
		--[[
		Upvalues:
			[1] = removePathBeforePoint
			[2] = self_14
		--]]
		removePathBeforePoint(#self_14)
	end, removePathBeforePoint
end
v_1.CreatePathDisplay = CreatePathDisplay

local new_5 = nil

local function DisplayFailureWaypoint(self_15) --[[ Line: 463 ]]
	--[[
	Upvalues:
		[1] = new_5
		[2] = newData
	--]]
	if new_5 then
		new_5:Hide()
	end

	local newData_2 = newData.new(self_15)
	new_5 = newData_2
	coroutine.wrap(function() --[[ Line: 469 ]]
		--[[
		Upvalues:
			[1] = newData_2
		--]]
		newData_2:RunFailureTween()
		newData_2:Destroy()
		newData_2 = nil
	end)()
end
v_1.DisplayFailureWaypoint = DisplayFailureWaypoint

local function CreateEndWaypoint(self_16) --[[ Line: 476 ]]
	--[[
	Upvalues:
		[1] = newState
	--]]
	return newState.new(self_16)
end
v_1.CreateEndWaypoint = CreateEndWaypoint

local function PlayFailureAnimation() --[[ Line: 480 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = animationTrack
		[3] = animation
	--]]
	local character_2 = localPlayer.Character
	local humanoid

	if character_2 then
		humanoid = character_2:FindFirstChildOfClass("Humanoid")
	else
		humanoid = nil
	end

	if humanoid then
		if humanoid == nil then
		else
			animationTrack = humanoid:LoadAnimation(animation)
			assert(animationTrack, "")
			animationTrack.Priority = Enum.AnimationPriority.Action
			animationTrack.Looped = false
		end

		character_2 = animationTrack
		character_2:Play()
	end
end
v_1.PlayFailureAnimation = PlayFailureAnimation

local function CancelFailureAnimation() --[[ Line: 488 ]]
	--[[
	Upvalues:
		[1] = animationTrack
	--]]
	if animationTrack ~= nil and animationTrack.IsPlaying then
		animationTrack:Stop()
	end
end
v_1.CancelFailureAnimation = CancelFailureAnimation

local function SetWaypointTexture(self_17) --[[ Line: 494 ]]
	--[[
	Upvalues:
		[1] = param
		[2] = capturedVar_u_5
		[3] = capturedVar_u_6
		[4] = capturedVar_u_7
		[5] = CreateWaypointTemplates
	--]]
	param = self_17
	local v_24, v_25, v_26 = CreateWaypointTemplates()
	capturedVar_u_5 = v_24
	capturedVar_u_6 = v_25
	capturedVar_u_7 = v_26
end
v_1.SetWaypointTexture = SetWaypointTexture

local function GetWaypointTexture() --[[ Line: 499 ]]
	--[[
	Upvalues:
		[1] = param
	--]]
	return param
end
v_1.GetWaypointTexture = GetWaypointTexture

local function SetWaypointRadius(self_18) --[[ Line: 503 ]]
	--[[
	Upvalues:
		[1] = vector2_6
		[2] = capturedVar_u_5
		[3] = capturedVar_u_6
		[4] = capturedVar_u_7
		[5] = CreateWaypointTemplates
	--]]
	vector2_6 = Vector2.new(self_18, self_18)
	local v_27, v_28, v_29 = CreateWaypointTemplates()
	capturedVar_u_5 = v_27
	capturedVar_u_6 = v_28
	capturedVar_u_7 = v_29
end
v_1.SetWaypointRadius = SetWaypointRadius

local function GetWaypointRadius() --[[ Line: 508 ]]
	--[[
	Upvalues:
		[1] = vector2_6
	--]]
	return vector2_6.X
end
v_1.GetWaypointRadius = GetWaypointRadius

local function SetEndWaypointTexture(self_19) --[[ Line: 512 ]]
	--[[
	Upvalues:
		[1] = param_2
		[2] = capturedVar_u_5
		[3] = capturedVar_u_6
		[4] = capturedVar_u_7
		[5] = CreateWaypointTemplates
	--]]
	param_2 = self_19
	local v_30, v_31, v_32 = CreateWaypointTemplates()
	capturedVar_u_5 = v_30
	capturedVar_u_6 = v_31
	capturedVar_u_7 = v_32
end
v_1.SetEndWaypointTexture = SetEndWaypointTexture

local function GetEndWaypointTexture() --[[ Line: 517 ]]
	--[[
	Upvalues:
		[1] = param_2
	--]]
	return param_2
end
v_1.GetEndWaypointTexture = GetEndWaypointTexture

local function SetWaypointsAlwaysOnTop(self_20) --[[ Line: 521 ]]
	--[[
	Upvalues:
		[1] = param_3
		[2] = capturedVar_u_5
		[3] = capturedVar_u_6
		[4] = capturedVar_u_7
		[5] = CreateWaypointTemplates
	--]]
	param_3 = self_20
	local v_33, v_34, v_35 = CreateWaypointTemplates()
	capturedVar_u_5 = v_33
	capturedVar_u_6 = v_34
	capturedVar_u_7 = v_35
end
v_1.SetWaypointsAlwaysOnTop = SetWaypointsAlwaysOnTop

local function GetWaypointsAlwaysOnTop() --[[ Line: 526 ]]
	--[[
	Upvalues:
		[1] = param_3
	--]]
	return param_3
end
v_1.GetWaypointsAlwaysOnTop = GetWaypointsAlwaysOnTop

return v_1
