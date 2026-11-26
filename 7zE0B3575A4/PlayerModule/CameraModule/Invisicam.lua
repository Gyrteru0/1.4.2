-- [[ game.StarterPlayer.PlayerModule.CameraModule.Invisicam ]]
-- Decompiled with x2125.xyz
local Players = game:GetService("Players")
local getUserFlag = require(script.Parent.Parent:WaitForChild("CommonUtils")).get("FlagUtil")
local flag = getUserFlag.getUserFlag("UserRaycastUpdateAPI2")
local flag_2 = getUserFlag.getUserFlag("UserPlayerModuleEngineAPI")
local state_table = {
	["setmetatable"] = 2,
	["humanoidRootPart"] = 3,
	["headPart"] = 4,
	["childRemovedConn"] = 5,
	["LIMBS"] = 6,
	["MOVEMENT"] = 7,
	["CORNERS"] = 8,
	["CIRCLE1"] = 9
}
local stateTableState = {
	["Head"] = true,
	["Left Arm"] = true,
	["Right Arm"] = true,
	["Left Leg"] = true,
	["Right Leg"] = true,
	["LeftLowerArm"] = true,
	["RightLowerArm"] = true,
	["LeftUpperLeg"] = true,
	["RightUpperLeg"] = true
}
local entry = {
	Vector3.new(1, 1, -1),
	Vector3.new(1, -1, -1),
	Vector3.new(-1, -1, -1),
	Vector3.new(-1, 1, -1)
}
local raycastParams = RaycastParams.new()
raycastParams.FilterType = Enum.RaycastFilterType.Exclude
local raycastParams_2 = RaycastParams.new()
raycastParams_2.FilterType = Enum.RaycastFilterType.Include

local function AssertTypes(param, ...) --[[ Line: 75 ]]
	local entryTable = {}

	for index, entry_2 in pairs({ ... }) do
		entryTable[entry_2] = true
		local v_1 = v_1 .. (v_1 == "" and "" or " or ") .. entry_2
	end

	local v_2 = type(param)
	local v_3 = entryTable[v_2]
	entryTable = "" .. " type expected, got: " .. v_2
	assert(v_3, entryTable)
end

local function Det3x3(value: number, value_2: number, value_3: number, value_4: number, value_5: number, value_6: number, value_7: number, value_8: number, value_9: number) --[[ Line: 87 ]]
	return value * (value_5 * value_9 - value_6 * value_8) - value_2 * (value_4 * value_9 - value_6 * value_7) + value_3 * (value_4 * value_8 - value_5 * value_7)
end

local function RayIntersection(X: vector, X_2: vector, X_3: vector, X_4: vector) --[[ Line: 105 ]]
	local X_5 = X_2:Cross(X_4)
	local value_10 = X_3.X - X.X
	local value_11 = X_3.Y - X.Y
	local value_12 = X_3.Z - X.Z
	local value_13 = -X_4.X
	local v_4 = X_2.Y
	local value_14 = -X_4.Y
	local Y = X_5.Y
	local Z = X_2.Z
	local value_15 = -X_4.Z
	local Z_2 = X_5.Z
	local value_16 = X_2.X * (value_14 * Z_2 - Y * value_15) - value_13 * (v_4 * Z_2 - Y * Z) + X_5.X * (v_4 * value_15 - value_14 * Z)

	if value_16 == 0 then
		return Vector3.new(0, 0, 0)
	end

	local value_17 = -X_4.X
	local value_18 = -X_4.Y
	Y = X_5.Y
	value_14 = -X_4.Z
	v_4 = X_5.Z
	local value_19 = (value_10 * (value_18 * v_4 - Y * value_14) - value_17 * (value_11 * v_4 - Y * value_12) + X_5.X * (value_11 * value_14 - value_18 * value_12)) / value_16
	local X_6 = X_5.X
	local Y_2 = X_2.Y
	Y = X_5.Y
	local Z_3 = X_2.Z
	v_4 = X_5.Z
	X_5 = (X_2.X * (value_11 * v_4 - Y * value_12) - value_10 * (Y_2 * v_4 - Y * Z_3) + X_6 * (Y_2 * value_12 - value_11 * Z_3)) / value_16
	value_16 = X + value_19 * X_2
	value_19 = X_3 + X_5 * X_4
	X_5 = value_16 + (value_19 - value_16) * 0.5
	return (value_19 - value_16).Magnitude >= 0.25 and Vector3.new(0, 0, 0) or X_5
end

local BaseOcclusion = require(script.Parent:WaitForChild("BaseOcclusion"))
local capturedVar_u_5 = setmetatable({}, BaseOcclusion)
capturedVar_u_5.__index = capturedVar_u_5

local function new() --[[ Line: 137 ]]
	--[[
	Upvalues:
		[1] = BaseOcclusion
		[2] = capturedVar_u_5
		[3] = state_table
	--]]
	local baseOcclusion = BaseOcclusion.new()
	local CharacterOutlineBehavior_2 = setmetatable(baseOcclusion, capturedVar_u_5)
	CharacterOutlineBehavior_2.char = nil
	CharacterOutlineBehavior_2.humanoidRootPart = nil
	CharacterOutlineBehavior_2.torsoPart = nil
	CharacterOutlineBehavior_2.headPart = nil
	CharacterOutlineBehavior_2.childAddedConn = nil
	CharacterOutlineBehavior_2.childRemovedConn = nil
	CharacterOutlineBehavior_2.behaviors = {}
	CharacterOutlineBehavior_2.behaviors[state_table.LIMBS] = CharacterOutlineBehavior_2.LimbBehavior
	CharacterOutlineBehavior_2.behaviors[state_table.MOVEMENT] = CharacterOutlineBehavior_2.MoveBehavior
	CharacterOutlineBehavior_2.behaviors[state_table.CORNERS] = CharacterOutlineBehavior_2.CornerBehavior
	CharacterOutlineBehavior_2.behaviors[state_table.CIRCLE1] = CharacterOutlineBehavior_2.CircleBehavior
	CharacterOutlineBehavior_2.behaviors[state_table.CIRCLE2] = CharacterOutlineBehavior_2.CircleBehavior
	CharacterOutlineBehavior_2.behaviors[state_table.LIMBMOVE] = CharacterOutlineBehavior_2.LimbMoveBehavior
	CharacterOutlineBehavior_2.behaviors[state_table.SMART_CIRCLE] = CharacterOutlineBehavior_2.SmartCircleBehavior
	CharacterOutlineBehavior_2.behaviors[state_table.CHAR_OUTLINE] = CharacterOutlineBehavior_2.CharacterOutlineBehavior
	CharacterOutlineBehavior_2.mode = state_table.SMART_CIRCLE
	CharacterOutlineBehavior_2.behaviorFunction = CharacterOutlineBehavior_2.SmartCircleBehavior
	CharacterOutlineBehavior_2.savedHits = {}
	CharacterOutlineBehavior_2.trackedLimbs = {}
	CharacterOutlineBehavior_2.camera = game.Workspace.CurrentCamera
	CharacterOutlineBehavior_2.enabled = false
	return CharacterOutlineBehavior_2
end
capturedVar_u_5.new = new

local function Enable(self, flag_3) --[[ Line: 170 ]]
	self.enabled = flag_3

	if not flag_3 then
		self:Cleanup()
	end
end
capturedVar_u_5.Enable = Enable

local function GetOcclusionMode(self_2) --[[ Line: 178 ]]
	return Enum.DevCameraOcclusionMode.Invisicam
end
capturedVar_u_5.GetOcclusionMode = GetOcclusionMode

local function LimbBehavior(self_3, value_20) --[[ Line: 184 ]]
	for position, entry_3 in pairs(self_3.trackedLimbs) do
		value_20[#value_20 + 1] = position.Position
	end
end
capturedVar_u_5.LimbBehavior = LimbBehavior

local function MoveBehavior(self_4, value_21) --[[ Line: 190 ]]
	for index_2 = 1, 3 do
		local Velocity = self_4.humanoidRootPart.Velocity
		local value_22 = Vector3.new(Velocity.X, 0, Velocity.Z).Magnitude / 2
		local value_23 = (index_2 - 1) * self_4.humanoidRootPart.CFrame.lookVector * value_22
		value_21[#value_21 + 1] = self_4.humanoidRootPart.Position + value_23
	end
end
capturedVar_u_5.MoveBehavior = MoveBehavior

local function CornerBehavior(self_5, value_24) --[[ Line: 199 ]]
	--[[
	Upvalues:
		[1] = entry
	--]]
	local cframe = self_5.humanoidRootPart.CFrame
	local position_2 = cframe.Position
	local value_25 = cframe - position_2
	local value_26 = self_5.char:GetExtentsSize() / 2
	value_24[#value_24 + 1] = position_2

	for index_3 = 1, #entry do
		value_24[#value_24 + 1] = position_2 + value_25 * (value_26 * entry[index_3])
	end
end
capturedVar_u_5.CornerBehavior = CornerBehavior

local function CircleBehavior(self_6, value_27) --[[ Line: 210 ]]
	--[[
	Upvalues:
		[1] = state_table
	--]]
	local cframe_2, CoordinateFrame

	if self_6.mode == state_table.CIRCLE1 then
		cframe_2 = self_6.humanoidRootPart.CFrame
	else
		CoordinateFrame = self_6.camera.CoordinateFrame
		cframe_2 = CoordinateFrame - CoordinateFrame.Position + self_6.humanoidRootPart.Position
	end

	value_27[#value_27 + 1] = cframe_2.Position

	for index_4 = 0, 9 do
		CoordinateFrame = 0.6283185307179586 * index_4
		local value_28 = math.cos(CoordinateFrame)
		local value_29 = math.sin(CoordinateFrame)
		local value_30 = Vector3.new(value_28, value_29, 0) * 3
		value_27[#value_27 + 1] = cframe_2 * value_30
	end
end
capturedVar_u_5.CircleBehavior = CircleBehavior

local function LimbMoveBehavior(self_7, param_2) --[[ Line: 226 ]]
	self_7:LimbBehavior(param_2)
	self_7:MoveBehavior(param_2)
end
capturedVar_u_5.LimbMoveBehavior = LimbMoveBehavior

local function CharacterOutlineBehavior(self_8, value_31) --[[ Line: 231 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = raycastParams_2
	--]]
	local unit = self_8.torsoPart.CFrame.upVector.unit
	local unit_2 = self_8.torsoPart.CFrame.rightVector.unit
	value_31[#value_31 + 1] = self_8.torsoPart.CFrame.Position
	value_31[#value_31 + 1] = self_8.torsoPart.CFrame.Position + unit
	value_31[#value_31 + 1] = self_8.torsoPart.CFrame.Position - unit
	value_31[#value_31 + 1] = self_8.torsoPart.CFrame.Position + unit_2
	value_31[#value_31 + 1] = self_8.torsoPart.CFrame.Position - unit_2

	if self_8.headPart then
		value_31[#value_31 + 1] = self_8.headPart.CFrame.Position
	end

	local cFrame = CFrame.new(Vector3.new(0, 0, 0), (Vector3.new(self_8.camera.CoordinateFrame.lookVector.X, 0, self_8.camera.CoordinateFrame.lookVector.Z)))
	local position_3 = self_8.torsoPart and self_8.torsoPart.Position or self_8.humanoidRootPart.Position
	local valueTable = { self_8.torsoPart }

	if self_8.headPart then
		valueTable[#valueTable + 1] = self_8.headPart
	end

	for index_5 = 1, 24 do
		local v_6 = (math.pi * 2) * index_5 / 24
		local value_32 = math.cos(v_6)
		local value_33 = math.sin(v_6)
		local vector3 = cFrame * (Vector3.new(value_32, value_33, 0) * 3)
		local v_7 = vector3.X
		local position_4 = math.max(vector3.Y, -2.25)
		local Z_4 = vector3.Z
		vector3 = Vector3.new(v_7, position_4, Z_4)

		if flag then
			raycastParams_2.FilterDescendantsInstances = valueTable
			position_4 = game.Workspace:Raycast(position_3 + vector3, -3 * vector3, raycastParams_2)

			if position_4 then
				v_7 = position_4.Position
				value_31[#value_31 + 1] = v_7 + 0.2 * (position_3 - v_7).unit
			end
		else
			local ray = Ray.new(position_3 + vector3, -3 * vector3)
			vector3, position_4 = game.Workspace:FindPartOnRayWithWhitelist(ray, valueTable, false)

			if vector3 then
				value_31[#value_31 + 1] = position_4 + 0.2 * (position_3 - position_4).unit
			end
		end
	end
end
capturedVar_u_5.CharacterOutlineBehavior = CharacterOutlineBehavior

local function SmartCircleBehavior(self_9, value_34) --[[ Line: 285 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = raycastParams
		[3] = RayIntersection
	--]]
	local unit_3 = self_9.torsoPart.CFrame.upVector.unit
	local unit_4 = self_9.torsoPart.CFrame.rightVector.unit
	value_34[#value_34 + 1] = self_9.torsoPart.CFrame.Position
	value_34[#value_34 + 1] = self_9.torsoPart.CFrame.Position + unit_3
	value_34[#value_34 + 1] = self_9.torsoPart.CFrame.Position - unit_3
	value_34[#value_34 + 1] = self_9.torsoPart.CFrame.Position + unit_4
	value_34[#value_34 + 1] = self_9.torsoPart.CFrame.Position - unit_4

	if self_9.headPart then
		value_34[#value_34 + 1] = self_9.headPart.CFrame.Position
	end

	local value_35 = self_9.camera.CFrame - self_9.camera.CFrame.Position
	local value_36 = Vector3.new(0, 0.5, 0) + (self_9.torsoPart and self_9.torsoPart.Position or self_9.humanoidRootPart.Position)

	for index_6 = 1, 24 do
		local v_8 = 0.2617993877991494 * index_6 - (math.pi / 2)
		local Normal = math.cos(v_8)
		local value_37 = math.sin(v_8)
		local v_9 = value_36 + value_35 * (Vector3.new(Normal, value_37, 0) * 2.5)
		value_37 = v_9 - self_9.camera.CFrame.Position
		local v_10, v_11, unit_6

		if flag then
			raycastParams.FilterDescendantsInstances = { self_9.char }
			Normal = game.Workspace:Raycast(value_36, v_9 - value_36, raycastParams)

			if Normal then
				v_10 = Normal.Position
				v_11 = Normal.Normal
				Normal = v_10 + 0.1 * v_11.unit
				local unit_5 = Normal - value_36
				unit_6 = unit_5:Cross(value_37).unit:Cross(v_11).unit
				v_11 = (Normal - self_9.camera.CFrame.Position).unit

				if unit_5.unit:Dot(-unit_6) < unit_5.unit:Dot(v_11) then
					v_9 = RayIntersection(Normal, unit_6, v_9, value_37)

					if v_9.Magnitude > 0 then
						unit_6 = game.Workspace:Raycast(Normal, v_9 - Normal, raycastParams)

						if unit_6 then
							local v_12 = unit_6.Position + 0.1 * unit_6.Normal.Unit
						end
					else
						v_9 = Normal
					end
				else
					v_9 = Normal
				end

				Normal = game.Workspace:Raycast(value_36, v_9 - value_36, raycastParams)

				if Normal then
					local v_13 = Normal.Position - 0.1 * (v_9 - value_36).unit
				end
			end
		else
			local ray_2 = Ray.new(value_36, v_9 - value_36)
			unit_6, v_11, v_10 = game.Workspace:FindPartOnRayWithIgnoreList(ray_2, { self_9.char }, false, false)

			if unit_6 then
				unit_6 = v_11 + 0.1 * v_10.unit
				v_11 = unit_6 - value_36
				local unit_7 = v_11:Cross(value_37).unit:Cross(v_10).unit
				v_10 = (unit_6 - self_9.camera.CFrame.Position).unit

				if v_11.unit:Dot(-unit_7) < v_11.unit:Dot(v_10) then
					v_9 = RayIntersection(unit_6, unit_7, v_9, value_37)

					if v_9.Magnitude > 0 then
						local ray_3 = Ray.new(unit_6, v_9 - unit_6)
						unit_7, v_11, v_10 = game.Workspace:FindPartOnRayWithIgnoreList(ray_3, { self_9.char }, false, false)

						if unit_7 then
							local v_14 = v_11 + 0.1 * v_10.unit
						end
					else
						v_9 = unit_6
					end
				else
					v_9 = unit_6
				end

				local ray_4 = Ray.new(value_36, v_9 - value_36)
				v_11, v_10 = game.Workspace:FindPartOnRayWithIgnoreList(ray_4, { self_9.char }, false, false)

				if v_11 then
					local v_15 = v_10 - 0.1 * (v_9 - value_36).unit
				end
			end
		end

		value_34[#value_34 + 1] = v_9
	end
end
capturedVar_u_5.SmartCircleBehavior = SmartCircleBehavior

local function CheckTorsoReference(self_10) --[[ Line: 421 ]]
	if self_10.char then
		self_10.torsoPart = self_10.char:FindFirstChild("Torso")

		if not self_10.torsoPart then
			self_10.torsoPart = self_10.char:FindFirstChild("UpperTorso")

			if not self_10.torsoPart then
				self_10.torsoPart = self_10.char:FindFirstChild("HumanoidRootPart")
			end
		end

		self_10.headPart = self_10.char:FindFirstChild("Head")
	end
end
capturedVar_u_5.CheckTorsoReference = CheckTorsoReference

local function CharacterAdded(self_11, ChildRemoved: userdata, flag_4: userdata) --[[ Line: 435 ]]
	--[[
	Upvalues:
		[1] = Players
		[2] = stateTableState
	--]]
	if flag_4 == Players.LocalPlayer then
		if self_11.childAddedConn then
			self_11.childAddedConn:Disconnect()
			self_11.childAddedConn = nil
		end

		if self_11.childRemovedConn then
			self_11.childRemovedConn:Disconnect()
			self_11.childRemovedConn = nil
		end

		self_11.char = ChildRemoved
		self_11.trackedLimbs = {}

		local function childAdded(Name) --[[ Line: 453 ]]
			--[[
			Upvalues:
				[1] = stateTableState
				[2] = self_11
			--]]
			if Name:IsA("BasePart") then
				if stateTableState[Name.Name] then
					self_11.trackedLimbs[Name] = true
				end

				if Name.Name == "Torso" or Name.Name == "UpperTorso" then
					self_11.torsoPart = Name
				end

				if Name.Name == "Head" then
					self_11.headPart = Name
				end
			end
		end

		self_11.childAddedConn = ChildRemoved.ChildAdded:Connect(childAdded)
		self_11.childRemovedConn = ChildRemoved.ChildRemoved:Connect(function(param_3) --[[ Line: 469 ]]
			--[[
			Upvalues:
				[1] = self_11
			--]]
			self_11.trackedLimbs[param_3] = nil
			self_11:CheckTorsoReference()
		end)

		for index_7, Name_2 in pairs(self_11.char:GetChildren()) do
			if not Name_2:IsA("BasePart") then
				continue
			end

			if stateTableState[Name_2.Name] then
				self_11.trackedLimbs[Name_2] = true
			end

			if Name_2.Name == "Torso" or Name_2.Name == "UpperTorso" then
				self_11.torsoPart = Name_2
			end

			if Name_2.Name == "Head" then
				self_11.headPart = Name_2
			end
		end
	end
end
capturedVar_u_5.CharacterAdded = CharacterAdded

local function SetMode(self_12, flag_5: number) --[[ Line: 483 ]]
	--[[
	Upvalues:
		[1] = AssertTypes
		[2] = state_table
	--]]
	AssertTypes(flag_5, "number")

	for index_8, entry_4 in pairs(state_table) do
		if entry_4 ~= flag_5 then
			continue
		end

		self_12.mode = flag_5
		self_12.behaviorFunction = self_12.behaviors[self_12.mode]
		return
	end

	error("Invalid mode number")
end
capturedVar_u_5.SetMode = SetMode

local function GetObscuredParts(self_13) --[[ Line: 495 ]]
	return self_13.savedHits
end
capturedVar_u_5.GetObscuredParts = GetObscuredParts

local function Cleanup(self_14) --[[ Line: 500 ]]
	for index_9, entry_5 in pairs(self_14.savedHits) do
		index_9.LocalTransparencyModifier = entry_5
	end
end
capturedVar_u_5.Cleanup = Cleanup

local function Update(self_15, param_4: number, param_5: userdata, param_6: userdata, engineInterface) --[[ Line: 506 ]]
	--[[
	Upvalues:
		[1] = flag_2
	--]]
	local engineInterface_2 = engineInterface.engineInterface
	local player = engineInterface_2.player
	local character = engineInterface_2.character

	if flag_2 and (engineInterface_2.characterChanged and (player and character)) then
		self_15:CharacterAdded(character, player)
	end

	if not (self_15.enabled and self_15.char) then
		return param_5, param_6
	end

	self_15.camera = game.Workspace.CurrentCamera

	if not self_15.humanoidRootPart then
		local humanoid = self_15.char:FindFirstChildOfClass("Humanoid")

		if humanoid and humanoid.RootPart then
			self_15.humanoidRootPart = humanoid.RootPart
		else
			self_15.humanoidRootPart = self_15.char:FindFirstChild("HumanoidRootPart")

			if not self_15.humanoidRootPart then
				return param_5, param_6
			end
		end

		local Connected = nil
		Connected = self_15.humanoidRootPart.AncestryChanged:Connect(function(flag_6, flag_7) --[[ Line: 539 ]]
			--[[
			Upvalues:
				[1] = self_15
				[2] = Connected
			--]]
			if flag_6 == self_15.humanoidRootPart and not flag_7 then
				self_15.humanoidRootPart = nil

				if Connected and Connected.Connected then
					Connected:Disconnect()
					Connected = nil
				end
			end
		end)
	end

	if not self_15.torsoPart then
		self_15:CheckTorsoReference()

		if not self_15.torsoPart then
			return param_5, param_6
		end
	end

	local entryState = {}
	self_15.behaviorFunction(self_15, entryState)
	local entryData = {}
	local v_16 = { self_15.char }

	local function add(LocalTransparencyModifier) --[[ Line: 565 ]]
		--[[
		Upvalues:
			[1] = entryData
			[2] = self_15
		--]]
		entryData[LocalTransparencyModifier] = true

		if not self_15.savedHits[LocalTransparencyModifier] then
			self_15.savedHits[LocalTransparencyModifier] = LocalTransparencyModifier.LocalTransparencyModifier
		end
	end

	local entry_6 = {}
	local amount = 0.75
	local amount_2 = 0.75
	local v_17 = self_15.headPart and self_15.headPart.CFrame.Position or entryState[1]
	local v_18 = self_15.torsoPart and self_15.torsoPart.CFrame.Position or entryState[2]
	local entry_7 = self_15.camera:GetPartsObscuringTarget({ v_17, v_18 }, v_16)

	for index_10 = 1, #entry_7 do
		local v_19 = entry_7[index_10]
		local value_38 = value_38 + 1
		entry_6[v_19] = true

		for index_11, entry_8 in pairs(v_19:GetChildren()) do
			if not (entry_8:IsA("Decal") or entry_8:IsA("Texture")) then
				continue
			end

			value_38 = value_38 + 1
			break
		end
	end

	if 0 > 0 then
		local v_20 = 0.375 / value_38 + 0.375
		local v_21 = 1 / value_38
		amount = math.pow(v_20, v_21)
		local v_22 = 0.25 / value_38 + 0.25
		local v_23 = 1 / value_38
		amount_2 = math.pow(v_22, v_23)
	end

	local entry_9 = self_15.camera:GetPartsObscuringTarget(entryState, v_16)
	local entry_10 = {}

	for index_12 = 1, #entry_9 do
		local LocalTransparencyModifier_2 = entry_9[index_12]
		local amount_3

		if entry_6[LocalTransparencyModifier_2] then
			amount_3 = amount or amount_2
		else
			amount_3 = amount_2
		end

		entry_10[LocalTransparencyModifier_2] = amount_3

		if LocalTransparencyModifier_2.Transparency < entry_10[LocalTransparencyModifier_2] then
			entryData[LocalTransparencyModifier_2] = true

			if not self_15.savedHits[LocalTransparencyModifier_2] then
				self_15.savedHits[LocalTransparencyModifier_2] = LocalTransparencyModifier_2.LocalTransparencyModifier
			end
		end

		for index_13, LocalTransparencyModifier_3 in pairs(LocalTransparencyModifier_2:GetChildren()) do
			if not (LocalTransparencyModifier_3:IsA("Decal") or LocalTransparencyModifier_3:IsA("Texture")) or LocalTransparencyModifier_3.Transparency >= entry_10[LocalTransparencyModifier_2] then
				continue
			end

			entry_10[LocalTransparencyModifier_3] = entry_10[LocalTransparencyModifier_2]
			entryData[LocalTransparencyModifier_3] = true

			if not self_15.savedHits[LocalTransparencyModifier_3] then
				self_15.savedHits[LocalTransparencyModifier_3] = LocalTransparencyModifier_3.LocalTransparencyModifier
			end
		end
	end

	for Transparency, entry_11 in pairs(self_15.savedHits) do
		if entryData[Transparency] then
			Transparency.LocalTransparencyModifier = Transparency.Transparency < 1 and (entry_10[Transparency] - Transparency.Transparency) / (1 - Transparency.Transparency) or 0
		else
			Transparency.LocalTransparencyModifier = entry_11
			self_15.savedHits[Transparency] = nil
		end
	end

	return param_5, param_6
end
capturedVar_u_5.Update = Update

return capturedVar_u_5
