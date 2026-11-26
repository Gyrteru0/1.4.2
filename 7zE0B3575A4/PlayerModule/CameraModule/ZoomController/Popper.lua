-- [[ game.StarterPlayer.PlayerModule.CameraModule.ZoomController.Popper ]]
-- Decompiled with x2125.xyz
local Players = game:GetService("Players")
local CommonUtils = require(script.Parent.Parent.Parent:WaitForChild("CommonUtils"))
local getUserFlag = CommonUtils.get("FlagUtil")
local new = CommonUtils.get("CameraWrapper")
local new_2 = CommonUtils.get("ConnectionUtil")
local flag = getUserFlag.getUserFlag("UserRaycastUpdateAPI2")
local flag_2 = getUserFlag.getUserFlag("UserCurrentCameraUpdate2")
local flag_3 = getUserFlag.getUserFlag("UserPlayerConnectionMemoryLeak")
local new_3

if flag_2 then
	new_3 = new.new()
else
	new_3 = nil
end

local camera

if flag_2 then
	camera = nil
else
	camera = game.Workspace.CurrentCamera
end

if flag_2 then
	new_3:Enable()
end

local min = math.min
local tan = math.tan
local rad = math.rad
local new_4 = Ray.new
local raycastParams = RaycastParams.new()
raycastParams.IgnoreWater = true
raycastParams.FilterType = Enum.RaycastFilterType.Exclude
raycastParams.RespectCanCollide = true
local raycastParams_2 = RaycastParams.new()
raycastParams_2.IgnoreWater = true
raycastParams_2.FilterType = Enum.RaycastFilterType.Include
local new_2_2

if flag_3 then
	new_2_2 = new_2.new()
else
	new_2_2 = nil
end

local function getTotalTransparency(LocalTransparencyModifier) --[[ Line: 43 ]]
	return 1 - (1 - LocalTransparencyModifier.Transparency) * (1 - LocalTransparencyModifier.LocalTransparencyModifier)
end

local function eraseFromEnd(param, value) --[[ Line: 47 ]]
	for index = #param, value + 1, -1 do
		param[index] = nil
	end
end

local value_2 = nil
local value_3 = nil
local NearPlaneZ

if flag_2 then
	local function updateProjection() --[[ Line: 57 ]]
		--[[
		Upvalues:
			[1] = new_3
			[2] = rad
			[3] = value_3
			[4] = tan
			[5] = value_2
		--]]
		local camera_2 = new_3:getCamera()
		local value_4 = rad(camera_2.FieldOfView)
		local ViewportSize = camera_2.ViewportSize
		camera_2 = ViewportSize.X / ViewportSize.Y
		value_3 = tan(value_4 / 2) * 2
		value_2 = camera_2 * value_3
	end

	new_3:Connect("FieldOfView", updateProjection)
	new_3:Connect("ViewportSize", updateProjection)
	local camera_3 = new_3:getCamera()
	local value_5 = rad(camera_3.FieldOfView)
	local ViewportSize_2 = camera_3.ViewportSize
	local value_6 = ViewportSize_2.X / ViewportSize_2.Y
	value_3 = tan(value_5 / 2) * 2
	value_2 = value_6 * value_3
	NearPlaneZ = new_3:getCamera().NearPlaneZ
	new_3:Connect("NearPlaneZ", function() --[[ Line: 73 ]]
		--[[
		Upvalues:
			[1] = NearPlaneZ
			[2] = new_3
		--]]
		NearPlaneZ = new_3:getCamera().NearPlaneZ
	end)
else
	local function updateProjection_2() --[[ Line: 79 ]]
		--[[
		Upvalues:
			[1] = camera
			[2] = rad
			[3] = value_3
			[4] = tan
			[5] = value_2
		--]]
		local value_7 = rad(camera.FieldOfView)
		local ViewportSize_3 = camera.ViewportSize
		local value_8 = ViewportSize_3.X / ViewportSize_3.Y
		value_3 = tan(value_7 / 2) * 2
		value_2 = value_8 * value_3
	end

	camera:GetPropertyChangedSignal("FieldOfView"):Connect(updateProjection_2)
	camera:GetPropertyChangedSignal("ViewportSize"):Connect(updateProjection_2)
	local value_9 = rad(camera.FieldOfView)
	local ViewportSize_4 = camera.ViewportSize
	local value_10 = ViewportSize_4.X / ViewportSize_4.Y
	local value_11 = tan(value_9 / 2) * 2
	local v_1 = value_10 * value_11
	camera:GetPropertyChangedSignal("NearPlaneZ"):Connect(function() --[[ Line: 93 ]]
		--[[
		Upvalues:
			[1] = NearPlaneZ_2
			[2] = camera
		--]]
		NearPlaneZ_2 = camera.NearPlaneZ
	end)
	value_3 = value_11
	value_2 = v_1
	NearPlaneZ = camera.NearPlaneZ
end

local valueTable = {}
local capturedVar_u_2 = {}

local function refreshIgnoreList() --[[ Line: 103 ]]
	--[[
	Upvalues:
		[1] = valueTable
		[2] = capturedVar_u_2
	--]]
	local amount = 1
	valueTable = {}

	for index_2, entry in pairs(capturedVar_u_2) do
		valueTable[amount] = entry
		amount = amount + 1
	end
end

local function playerAdded(player) --[[ Line: 112 ]]
	--[[
	Upvalues:
		[1] = capturedVar_u_2
		[2] = valueTable
		[3] = flag_3
		[4] = new_2_2
	--]]
	local function characterAdded(param_2) --[[ Line: 113 ]]
		--[[
		Upvalues:
			[1] = capturedVar_u_2
			[2] = player
			[3] = valueTable
		--]]
		capturedVar_u_2[player] = param_2
		local amount_2 = 1
		valueTable = {}

		for index_3, entry_2 in pairs(capturedVar_u_2) do
			valueTable[amount_2] = entry_2
			amount_2 = amount_2 + 1
		end
	end

	local function characterRemoving() --[[ Line: 117 ]]
		--[[
		Upvalues:
			[1] = capturedVar_u_2
			[2] = player
			[3] = valueTable
		--]]
		capturedVar_u_2[player] = nil
		local amount_3 = 1
		valueTable = {}

		for index_4, entry_3 in pairs(capturedVar_u_2) do
			valueTable[amount_3] = entry_3
			amount_3 = amount_3 + 1
		end
	end

	if flag_3 then
		new_2_2:trackConnection(("%*CharacterAdded"):format(player.UserId), player.CharacterAdded:Connect(characterAdded))
		new_2_2:trackConnection(("%*CharacterRemoving"):format(player.UserId), player.CharacterRemoving:Connect(characterRemoving))
	else
		player.CharacterAdded:Connect(characterAdded)
		player.CharacterRemoving:Connect(characterRemoving)
	end

	if player.Character then
		capturedVar_u_2[player] = player.Character
		local amount_4 = 1
		valueTable = {}

		for index_5, entry_4 in pairs(capturedVar_u_2) do
			valueTable[amount_4] = entry_4
			amount_4 = amount_4 + 1
		end
	end
end

local function playerRemoving(player_2) --[[ Line: 141 ]]
	--[[
	Upvalues:
		[1] = capturedVar_u_2
		[2] = valueTable
		[3] = flag_3
		[4] = new_2_2
	--]]
	capturedVar_u_2[player_2] = nil
	local amount_5 = 1
	valueTable = {}

	for index_6, entry_5 in pairs(capturedVar_u_2) do
		valueTable[amount_5] = entry_5
		amount_5 = amount_5 + 1
	end

	if flag_3 then
		new_2_2:disconnect((("%*CharacterAdded"):format(player_2.UserId)))
		new_2_2:disconnect((("%*CharacterRemoving"):format(player_2.UserId)))
	end
end

Players.PlayerAdded:Connect(playerAdded)
Players.PlayerRemoving:Connect(playerRemoving)

for index_7, entry_6 in ipairs(Players:GetPlayers()) do
	playerAdded(entry_6)
end

local amount_6 = 1
valueTable = {}

for index_8, entry_7 in pairs(capturedVar_u_2) do
	valueTable[amount_6] = entry_7
	amount_6 = amount_6 + 1
end

local RootPart = nil
local v_u_3 = nil

if flag_2 then
	new_3:Connect("CameraSubject", function() --[[ Line: 181 ]]
		--[[
		Upvalues:
			[1] = new_3
			[2] = v_u_3
		--]]
		local CameraSubject = new_3:getCamera().CameraSubject

		if CameraSubject and CameraSubject:IsA("Humanoid") then
			v_u_3 = CameraSubject.RootPart
			return
		elseif CameraSubject and CameraSubject:IsA("BasePart") then
			v_u_3 = CameraSubject
		else
			v_u_3 = nil
		end
	end)
else
	camera:GetPropertyChangedSignal("CameraSubject"):Connect(function() --[[ Line: 192 ]]
		--[[
		Upvalues:
			[1] = camera
			[2] = v_u_3
		--]]
		local CameraSubject_2 = camera.CameraSubject

		if CameraSubject_2:IsA("Humanoid") then
			v_u_3 = CameraSubject_2.RootPart
			return
		elseif CameraSubject_2:IsA("BasePart") then
			v_u_3 = CameraSubject_2
		else
			v_u_3 = nil
		end
	end)
end

local function canOcclude(LocalTransparencyModifier_2) --[[ Line: 204 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = RootPart
	--]]
	local flag_4 = 1 - (1 - LocalTransparencyModifier_2.Transparency) * (1 - LocalTransparencyModifier_2.LocalTransparencyModifier) < 0.25 and (flag or LocalTransparencyModifier_2.CanCollide)

	if flag_4 then
		if RootPart == (LocalTransparencyModifier_2:GetRootPart() or LocalTransparencyModifier_2) then
			flag_4 = false
		else
			flag_4 = not LocalTransparencyModifier_2:IsA("TrussPart")
		end
	end

	return flag_4
end

local capturedVar_u_4 = {
	Vector2.new(0.4, 0),
	Vector2.new(-0.4, 0),
	Vector2.new(0, -0.4),
	Vector2.new(0, 0.4),
	Vector2.new(0, 0.2)
}

local function getCollisionPoint(value_12, value_13) --[[ Line: 231 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = raycastParams
		[3] = valueTable
		[4] = new_4
	--]]
	local position

	if flag then
		raycastParams.FilterDescendantsInstances = valueTable
		position = workspace:Raycast(value_12, value_13, raycastParams)

		if position then
			return position.Position, true
		end

		return value_12 + value_13, false
	else
		position = #valueTable

		while true do
			local CanCollide, v_5 = workspace:FindPartOnRayWithIgnoreList(new_4(value_12, value_13), valueTable, false, true)

			if CanCollide then
				if CanCollide.CanCollide then
					for index_9 = #valueTable, position + 1, -1 do
						v_2[index_9] = nil
					end

					return v_5, true
				end

				valueTable[#valueTable + 1] = CanCollide
			end

			if CanCollide then
				continue
			end

			for index_10 = #valueTable, position + 1, -1 do
				CanCollide[index_10] = nil
			end

			return value_12 + value_13, false
		end
	end
end

local function queryPoint(value_14, value_15, value_16, value_17) --[[ Line: 262 ]]
	--[[
	Upvalues:
		[1] = valueTable
		[2] = NearPlaneZ
		[3] = flag
		[4] = raycastParams
		[5] = RootPart
		[6] = raycastParams_2
		[7] = new_4
	--]]
	debug.profilebegin("queryPoint")
	local value_18 = #valueTable
	local value_19 = value_16 + NearPlaneZ
	local value_20 = value_14 + value_15 * value_19
	local Magnitude = (1 / 0)
	local amount_7 = 0
	local value_21, Instance, v_6, Instance_2, position_2

	if flag then
		raycastParams.FilterDescendantsInstances = valueTable
		value_21 = value_14

		while true do
			Instance = workspace:Raycast(value_14, value_20 - value_14, raycastParams)

			if not Instance then
				v_6 = Magnitude
				break
			end

			amount_7 = amount_7 + 1
			Instance_2 = Instance.Instance
			position_2 = Instance.Position

			if amount_7 >= 64 then
				local v_12 = v_6
				v_6 = Magnitude
			else
				Instance = 1 - (1 - Instance_2.Transparency) * (1 - Instance_2.LocalTransparencyModifier) < 0.25 and (flag or Instance_2.CanCollide)

				if Instance then
					if RootPart == (Instance_2:GetRootPart() or Instance_2) then
						Instance = false
					else
						Instance = not Instance_2:IsA("TrussPart")
					end
				end

				if Instance then
					raycastParams_2.FilterDescendantsInstances = { Instance_2 }

					if workspace:Raycast(value_20, position_2 - value_20, raycastParams_2) then
						if value_17 then
							Instance = workspace:Raycast(value_17, value_20 - value_17, raycastParams_2) or workspace:Raycast(value_20, value_17 - value_20, raycastParams_2)
						else
							Instance = false
						end

						if Instance then
							local v_12 = v_6
							v_6 = Magnitude
						elseif value_19 >= Magnitude then
							v_6 = Magnitude
						end
					else
						local v_12 = v_6
						v_6 = Magnitude
					end
				else
					v_6 = Magnitude
				end
			end

			raycastParams:AddToFilter(Instance_2)
			value_14 = position_2 - value_15 * 0.001

			if v_12 < (1 / 0) or not Instance_2 then
				break
			end

			local Magnitude_2 = (position_2 - value_21).Magnitude
		end
	else
		value_21 = value_14

		while true do
			if true then
				position_2, Instance_2 = workspace:FindPartOnRayWithIgnoreList(new_4(value_14, value_20 - value_14), valueTable, false, true)
				amount_7 = amount_7 + 1

				if position_2 then
					Instance = amount_7 >= 64
					local flag_5 = 1 - (1 - position_2.Transparency) * (1 - position_2.LocalTransparencyModifier) < 0.25 and (flag or position_2.CanCollide)

					if flag_5 then
						if RootPart == (position_2:GetRootPart() or position_2) then
							flag_5 = false
						else
							flag_5 = not position_2:IsA("TrussPart")
						end
					end

					if flag_5 or Instance then
						local v_10 = { position_2 }
						local flag_6 = workspace:FindPartOnRayWithWhitelist(new_4(value_20, Instance_2 - value_20), v_10, true)
						v_6 = (Instance_2 - value_21).Magnitude

						if flag_6 and not Instance then
							if value_17 then
								flag_6 = workspace:FindPartOnRayWithWhitelist(new_4(value_17, value_20 - value_17), v_10, true) or workspace:FindPartOnRayWithWhitelist(new_4(value_20, value_17 - value_20), v_10, true)
							else
								local flag_7 = false
							end

							if flag_6 then
								local v_12 = v_6
								v_6 = Magnitude
							elseif value_19 >= Magnitude then
								v_6 = Magnitude
							end
						else
							local v_12 = v_6
							v_6 = Magnitude
						end
					else
						v_6 = Magnitude
					end

					valueTable[#valueTable + 1] = position_2
					value_14 = Instance_2 - value_15 * 0.001
				else
					v_6 = Magnitude
				end
			end

			if v_12 < (1 / 0) or not position_2 then
				break
			end

			Magnitude = v_6
		end

		for index_11 = #valueTable, value_18 + 1, -1 do
			value_21[index_11] = nil
		end
	end

	debug.profileend()
	return v_6 - NearPlaneZ, (1 / 0) - NearPlaneZ
end

local function queryViewport(rightVector, param_3) --[[ Line: 373 ]]
	--[[
	Upvalues:
		[1] = camera
		[2] = flag_2
		[3] = new_3
		[4] = value_2
		[5] = value_3
		[6] = NearPlaneZ
		[7] = queryPoint
	--]]
	debug.profilebegin("queryViewport")
	local position_3 = rightVector.Position
	local rightVector_2 = rightVector.rightVector
	local upVector = rightVector.upVector
	local v_13 = -rightVector.lookVector

	if flag_2 then
		local v_16 = new_3:getCamera()
	else
		local v_16 = camera
	end

	camera = v_16
	local v_16 = camera.ViewportSize

	for index_12 = 0, 1 do
		local value_22 = rightVector_2 * ((index_12 - 0.5) * value_2)

		for index_13 = 0, 1 do
			local flag_8, flag_9 = queryPoint(position_3 + NearPlaneZ * (value_22 + upVector * ((index_13 - 0.5) * value_3)), v_13, param_3, camera:ViewportPointToRay(v_16.x * index_12, v_16.y * index_13).Origin)

			if flag_9 >= flag_10 then
				flag_9 = flag_10
			end

			if flag_8 < flag_11 then
				local flag_10 = flag_9
				local flag_11 = flag_8
			else
				local flag_10 = flag_9
			end
		end
	end

	debug.profileend()
	return (1 / 0), (1 / 0)
end

local function testPromotion(rightVector_3, value_23, extrapolate) --[[ Line: 413 ]]
	--[[
	Upvalues:
		[1] = getCollisionPoint
		[2] = min
		[3] = queryPoint
		[4] = capturedVar_u_4
	--]]
	debug.profilebegin("testPromotion")
	local position_4 = rightVector_3.Position
	local rightVector_4 = rightVector_3.rightVector
	local upVector_2 = rightVector_3.upVector
	local value_24 = -rightVector_3.lookVector
	debug.profilebegin("extrapolate")
	local Magnitude_3 = (getCollisionPoint(position_4, extrapolate.posVelocity * 1.25) - position_4).Magnitude
	local magnitude = extrapolate.posVelocity.magnitude

	for index_14 = 0, min(1.25, extrapolate.rotVelocity.magnitude + Magnitude_3 / magnitude), 0.0625 do
		local lookVector = extrapolate.extrapolate(index_14)

		if value_23 > queryPoint(lookVector.Position, -lookVector.lookVector, value_23) then
			continue
		end

		return false
	end

	debug.profileend()
	debug.profilebegin("testOffsets")

	for index_15, x in ipairs(capturedVar_u_4) do
		magnitude = getCollisionPoint(position_4, rightVector_4 * x.x + upVector_2 * x.y)

		if queryPoint(magnitude, (position_4 + value_24 * value_23 - magnitude).Unit, value_23) ~= (1 / 0) then
			continue
		end

		return false
	end

	debug.profileend()
	debug.profileend()
	return true
end

return function(flag_12, flag_13, flag_14) --[[ Line: 462 ]]
	--[[
	Upvalues:
		[1] = RootPart
		[2] = v_u_3
		[3] = queryViewport
		[4] = testPromotion
	--]]
	debug.profilebegin("popper")
	RootPart = v_u_3 and v_u_3:GetRootPart() or v_u_3
	local flag_15, flag_16 = queryViewport(flag_12, flag_13)

	if flag_16 >= flag_13 then
		flag_16 = flag_13
	end

	if flag_15 < flag_16 then
		if not testPromotion(flag_12, flag_13, flag_14) then
			flag_15 = flag_16
		end
	else
		flag_15 = flag_16
	end

	RootPart = nil
	debug.profileend()
	return flag_15
end
