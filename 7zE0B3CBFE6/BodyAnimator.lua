-- [[ game.StarterPlayer.StarterPlayerScripts.Client.BodyAnimator ]]
-- Decompiled with x2125.xyz
local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Body = require(Shared.Body)
local Bosses = require(Shared.Bosses)
local DuelRules = require(Shared.DuelRules)
local Ghost = require(Shared.Ghost)
local Pose = require(Shared.Pose)
local Shamisen = require(Shared.Shamisen)
local WaxWipe = require(Shared.WaxWipe)
local SwordConfig = require(Shared.SwordConfig)
local Weapons = require(Shared.Weapons)
local BladeBlood = require(script.Parent.BladeBlood)
local BodyMotion = require(script.Parent.BodyMotion)
local ShamisenPose = require(script.Parent.ShamisenPose)
local Blood = require(script.Parent.Blood)
local Breath = require(script.Parent.Breath)
local RemotePoses = require(script.Parent.RemotePoses)
local Kick = require(script.Parent.Kick)
local RigBlend = require(script.Parent.RigBlend)
local SayaDrop = require(script.Parent.SayaDrop)
local SwordController = require(script.Parent.SwordController)
local Invisible = require(script.Parent.Invisible)
local UIState = require(script.Parent.UIState)
local config = {
	["Kissaki"] = nil,
	["Hamon"] = nil,
	["Run"] = {
		["FindFirstChild"] = 0.74,
		["IsA"] = 0.88,
		["BasePart"] = 0.6,
		["BladeParts"] = 1.1,
		["addPart"] = 0.67,
		["Cut_"] = 0.29670597283903605,
		["holding"] = 0.4886921905584123,
		["Lone"] = 0.2,
		["HandsChanged"] = 0.24434609527920614,
		["Kept"] = 0.3490658503988659,
		["bladeLength"] = 0.32,
		["of"] = 0.14,
		["HandsEase"] = 0.038,
		["GetAttribute"] = 0.22,
		["isOneHandStyle"] = 0.1,
		["SayaHidden"] = 0.7,
		["Light"] = 0.45,
		["clear"] = true,
		["Destroy"] = 0.45,
		["os"] = 1.1,
		["clock"] = 0.85,
		["FindFirstChildOfClass"] = 0.7
	},
	["Classic"] = {
		["FindFirstChild"] = 1.05,
		["IsA"] = 0.65,
		["BasePart"] = 0.65,
		["BladeParts"] = 0.585,
		["addPart"] = 0.585,
		["RootJoint"] = -0.15,
		["Right Shoulder"] = 0.35,
		["Left Shoulder"] = 0,
		["Lone"] = 0,
		["bladeLength"] = 0,
		["of"] = 0,
		["HandsEase"] = 0,
		["GetAttribute"] = 0,
		["isOneHandStyle"] = 0,
		["SayaHidden"] = 0,
		["Light"] = 0,
		["clear"] = false,
		["Destroy"] = 0,
		["os"] = 0,
		["clock"] = 0,
		["FindFirstChildOfClass"] = 0
	}
}
local flag = "Run"
local random = Random.new()
local state_table = {
	["SayaGrip"] = 0.12217304763960307,
	["Frames"] = 0.10471975511965978
}
local stateTableState = {
	["SayaGrip"] = 0.10471975511965978,
	["Frames"] = 0.061086523819801536
}
local param = true
local Sheath = SwordConfig.Sheath
local TakeHoldTime = SwordConfig.Sheath.TakeHoldTime
local color = Color3.fromRGB(240, 236, 226)
local TakeTime = SwordConfig.OneHand.TakeTime
local cFrame = CFrame.new(0, -1, 0)
local v_1 = 1 - SwordConfig.Iai.Lunge.Drop / 2
local v_2 = math.clamp(v_1, -1, 1)
local capturedVar_u_3 = math.acos(v_2)
local cFrame_2 = CFrame.new(0, -0.5, 0)
local entry = { 2, 3, 4 }
local collection = { 0.45, 0.7, 0.95 }
local localPlayer = Players.LocalPlayer
local setStyleTable = {}
local entryTable = {}
local entryState = setmetatable({}, {
	["Ahead"] = "k"
})
local collectionTable = {}
local collectionState = {}
local collectionData = {}

local function onStep(self: (...any) -> ...any) --[[ Line: 565 ]]
	--[[
	Upvalues:
		[1] = collectionTable
	--]]
	table.insert(collectionTable, self)
end
setStyleTable.onStep = onStep

local function onSwing(self_2: (...any) -> ...any) --[[ Line: 570 ]]
	--[[
	Upvalues:
		[1] = collectionState
	--]]
	table.insert(collectionState, self_2)
end
setStyleTable.onSwing = onSwing

local function onSheath(self_3: (...any) -> ...any) --[[ Line: 579 ]]
	--[[
	Upvalues:
		[1] = collectionData
	--]]
	table.insert(collectionData, self_3)
end
setStyleTable.onSheath = onSheath

local function sheatheSoundSpeed(SheathingAt, flag_2: userdata) --[[ Line: 593 ]]
	--[[
	Upvalues:
		[1] = SwordConfig
		[2] = Body
		[3] = UIState
		[4] = Sheath
	--]]
	local SheathingAt_2 = SheathingAt.SheathingAt
	SheathingAt.SheathingAt = nil
	local KillSheathe = SwordConfig.Iai.KillSheathe

	if SheathingAt_2 == nil or (KillSheathe <= 1 or not Body.isIai(flag_2)) then
		return 1
	end

	local value = UIState.now() - SheathingAt_2
	return value <= 0 and 1 or ((Sheath.BringTime + Sheath.AlignTime) / (value * SwordConfig.Iai.SheatheSpeed) < (1 + KillSheathe) / 2 and 1 or KillSheathe)
end

local function bladeTurn(self_4: userdata) --[[ Line: 610 ]]
	--[[
	Upvalues:
		[1] = entryTable
	--]]
	local Turn = entryTable[self_4]
	return not Turn and 0 or Turn.Turn
end
setStyleTable.bladeTurn = bladeTurn

local function cutting(self_5: userdata) --[[ Line: 617 ]]
	--[[
	Upvalues:
		[1] = entryTable
	--]]
	local Cutting = entryTable[self_5]

	if Cutting then
		return Cutting.Cutting
	else
		return false
	end
end
setStyleTable.cutting = cutting

local function param_2() --[[ Line: 625 ]]
	return nil
end

local function followTarget(self_6: (...any) -> ...any) --[[ Line: 628 ]]
	--[[
	Upvalues:
		[1] = param_2
	--]]
	param_2 = self_6
end
setStyleTable.followTarget = followTarget

local collection_2 = {}
local entryData = {}

local function addFigure(self_7: userdata, param_3: (...any) -> ...any, param_4: boolean?) --[[ Line: 644 ]]
	--[[
	Upvalues:
		[1] = collection_2
		[2] = entryData
	--]]
	collection_2[self_7] = param_3
	entryData[self_7] = param_4 and true or nil
end
setStyleTable.addFigure = addFigure

local function removeFigure(self_8: userdata) --[[ Line: 648 ]]
	--[[
	Upvalues:
		[1] = collection_2
		[2] = entryData
	--]]
	collection_2[self_8] = nil
	entryData[self_8] = nil
end
setStyleTable.removeFigure = removeFigure

local function steadyArm(RightVector: userdata, RightVector_2: userdata?, value_2: number) --[[ Line: 658 ]]
	if RightVector_2 == nil then
		return RightVector
	end

	local UpVector = RightVector.UpVector
	local Unit = RightVector_2.RightVector - UpVector * RightVector_2.RightVector:Dot(UpVector)

	if Unit.Magnitude < 0.001 then
		return RightVector
	end

	local Unit_2 = Unit.Unit
	local RightVector_3 = RightVector.RightVector
	local v_4 = value_2 <= 1 and 0.2 or 1 - 0.8 ^ value_2

	if Unit_2:Dot(RightVector_3) > 0.7 then
		Unit_2 = Unit_2:Lerp(RightVector_3, v_4).Unit
	end

	return CFrame.fromMatrix(RightVector.Position, Unit_2, UpVector)
end

local function isBladePart(Name: userdata) --[[ Line: 674 ]]
	return (Name.Name:sub(1, 5) == "Blade" or Name.Name == "Kissaki") and true or Name.Name == "Hamon"
end

local function findRig(AttributeChanged: userdata) --[[ Line: 678 ]]
	--[[
	Upvalues:
		[1] = entryTable
		[2] = entryState
		[3] = Body
		[4] = Weapons
		[5] = param
		[6] = random
	--]]
	local flag_3 = entryTable[AttributeChanged]

	if flag_3 ~= nil then
		return flag_3 or nil
	end

	local flag_4 = entryState[AttributeChanged]

	if flag_4 and os.clock() < flag_4 then
		return nil
	end

	local humanoid = AttributeChanged:FindFirstChildOfClass("Humanoid")
	local HumanoidRootPart = AttributeChanged:FindFirstChild("HumanoidRootPart")
	local Torso = AttributeChanged:FindFirstChild("Torso")
	local Katana = AttributeChanged:FindFirstChild("Katana")

	if not (humanoid and (HumanoidRootPart and (Torso and Katana))) then
		return nil
	end

	local function joint(param_5: userdata, param_6: string) --[[ Line: 694 ]]
		local flag_5 = param_5:FindFirstChild(param_6)

		if flag_5 and flag_5:IsA("Motor6D") then
			return flag_5
		else
			return nil
		end
	end

	local stateTableData = {
		["Humanoid"] = humanoid,
		["Root"] = HumanoidRootPart
	}
	local RootJoint = HumanoidRootPart:FindFirstChild("RootJoint")

	if not (RootJoint and RootJoint:IsA("Motor6D")) then
		RootJoint = nil
	end

	stateTableData.RootJoint = RootJoint
	local Neck = Torso:FindFirstChild("Neck")

	if not (Neck and Neck:IsA("Motor6D")) then
		Neck = nil
	end

	stateTableData.Neck = Neck
	local RightShoulder = Torso:FindFirstChild("Right Shoulder")

	if not (RightShoulder and RightShoulder:IsA("Motor6D")) then
		RightShoulder = nil
	end

	stateTableData.RightShoulder = RightShoulder
	local LeftShoulder = Torso:FindFirstChild("Left Shoulder")

	if not (LeftShoulder and LeftShoulder:IsA("Motor6D")) then
		LeftShoulder = nil
	end

	stateTableData.LeftShoulder = LeftShoulder
	local RightHip = Torso:FindFirstChild("Right Hip")

	if not (RightHip and RightHip:IsA("Motor6D")) then
		RightHip = nil
	end

	stateTableData.RightHip = RightHip
	local LeftHip = Torso:FindFirstChild("Left Hip")

	if not (LeftHip and LeftHip:IsA("Motor6D")) then
		LeftHip = nil
	end

	stateTableData.LeftHip = LeftHip
	local KatanaGrip = HumanoidRootPart:FindFirstChild("KatanaGrip")

	if not (KatanaGrip and KatanaGrip:IsA("Motor6D")) then
		KatanaGrip = nil
	end

	stateTableData.KatanaGrip = KatanaGrip
	local SayaGrip = HumanoidRootPart:FindFirstChild("SayaGrip")

	if not (SayaGrip and SayaGrip:IsA("Motor6D")) then
		SayaGrip = nil
	end

	stateTableData.SayaGrip = SayaGrip
	stateTableData.KatanaParts = {}
	stateTableData.BladeParts = {}
	stateTableData.BladeWant = nil
	stateTableData.Second = nil
	stateTableData.Hands = Body.holding(AttributeChanged, Body.readCuts(AttributeChanged))
	stateTableData.Lone = Body.loneByInjury(Body.readCuts(AttributeChanged))
	stateTableData.BladeLength = Body.bladeLength(AttributeChanged)
	stateTableData.Weapon = Weapons.of(AttributeChanged)
	stateTableData.Frames = 0
	stateTableData.Waited = 0
	stateTableData.SwordHidden = false
	stateTableData.Written = nil
	stateTableData.Blend = nil
	stateTableData.LeftSliding = nil
	stateTableData.LeftMode = nil
	stateTableData.BehindSince = nil
	stateTableData.LastAlign = 1
	stateTableData.SheathingAt = nil
	stateTableData.WasSheathed = nil
	stateTableData.WasCutting = false
	stateTableData.WasReady = false
	stateTableData.LastStance = "Side"
	stateTableData.LastDraw = 0
	stateTableData.LastWipe = 0
	stateTableData.Cloth = nil
	stateTableData.DeathSeen = false
	stateTableData.Phase = 0
	stateTableData.Swing = 0
	stateTableData.Run = 0
	stateTableData.ArmSwing = 0
	stateTableData.LeftFree = 1
	stateTableData.FreeSwing = 0
	stateTableData.Stance = 0
	stateTableData.LeftRest = false
	stateTableData.StillSince = nil
	stateTableData.MovingSince = nil
	stateTableData.RunBody = 0
	stateTableData.Carry = 1
	stateTableData.Ahead = 0
	stateTableData.Across = 0
	stateTableData.Dash = 0
	stateTableData.Lunge = 0
	stateTableData.LungeEnd = nil
	stateTableData.Cutting = false
	stateTableData.SwayBob = 1
	stateTableData.SwayTwist = 1
	stateTableData.SwayRoll = 1
	stateTableData.StepSide = false
	stateTableData.Velocity = nil
	stateTableData.Tip = 0
	stateTableData.TipSpeed = 0
	stateTableData.Bank = 0
	stateTableData.BankSpeed = 0
	stateTableData.Yaw = nil
	stateTableData.YawRate = 0
	stateTableData.TurnStep = 0
	stateTableData.HeadYaw = 0
	stateTableData.Life = param and 1 or 0
	stateTableData.Breath = random:NextNumber(0, (math.pi * 2))
	stateTableData.Puff = 0
	stateTableData.Chest = 0
	stateTableData.Deep = 1
	stateTableData.Shift = random:NextNumber(0, (math.pi * 2))
	stateTableData.ShiftPace = 1
	stateTableData.LastPose = nil
	stateTableData.Whooshing = false
	stateTableData.Turn = 0
	stateTableData.HandsChanged = false
	stateTableData.Kept = nil
	stateTableData.SayaGone = AttributeChanged:GetAttribute("SayaShed") == true
	stateTableData.SayaHidden = {}

	if not (stateTableData.RootJoint and (stateTableData.Neck and (stateTableData.RightShoulder and (stateTableData.LeftShoulder and (stateTableData.RightHip and (stateTableData.LeftHip and stateTableData.KatanaGrip)))))) then
		if flag_4 == nil or flag_4 == 0 then
			AttributeChanged.DescendantAdded:Once(function() --[[ Line: 785 ]]
				--[[
				Upvalues:
					[1] = entryState
					[2] = AttributeChanged
				--]]
				entryState[AttributeChanged] = 0
			end)
		end

		entryState[AttributeChanged] = os.clock() + 1
		return nil
	end

	entryState[AttributeChanged] = nil

	local function addPart(Name_2: userdata) --[[ Line: 793 ]]
		--[[
		Upvalues:
			[1] = stateTableData
		--]]
		if Name_2:IsA("BasePart") then
			table.insert(stateTableData.KatanaParts, Name_2)

			if (Name_2.Name:sub(1, 5) == "Blade" or Name_2.Name == "Kissaki") and true or Name_2.Name == "Hamon" then
				table.insert(stateTableData.BladeParts, Name_2)
				stateTableData.BladeWant = nil
			end
		end
	end

	for index, Name_3 in Katana:GetDescendants() do
		if not Name_3:IsA("BasePart") then
			continue
		end

		table.insert(stateTableData.KatanaParts, Name_3)

		if (Name_3.Name:sub(1, 5) == "Blade" or Name_3.Name == "Kissaki") and true or Name_3.Name == "Hamon" then
			table.insert(stateTableData.BladeParts, Name_3)
			stateTableData.BladeWant = nil
		end
	end

	Katana.DescendantAdded:Connect(addPart)
	local animator = humanoid:FindFirstChildOfClass("Animator")

	if animator then
		for index_2, entry_2 in animator:GetPlayingAnimationTracks() do
			entry_2:Stop(0)
		end

		animator.AnimationPlayed:Connect(function(animationTrack) --[[ Line: 812 ]]
			animationTrack:Stop(0)
		end)
	end

	AttributeChanged.AttributeChanged:Connect(function(attribute: string) --[[ Line: 818 ]]
		--[[
		Upvalues:
			[1] = Body
			[2] = AttributeChanged
			[3] = stateTableData
			[4] = Weapons
		--]]
		local flag_6

		if attribute:sub(1, 4) == "Cut_" then
			local v_5 = Body.readCuts(AttributeChanged)
			flag_6 = Body.holding(AttributeChanged, v_5)
			stateTableData.Lone = Body.loneByInjury(v_5)

			if flag_6 ~= stateTableData.Hands then
				stateTableData.Hands = flag_6
				stateTableData.HandsChanged = true
				stateTableData.Kept = stateTableData.Written
				return
			end
		else
			if attribute == "BladeLength" then
				stateTableData.BladeLength = Body.bladeLength(AttributeChanged)
				return
			end

			if attribute == "Weapon" then
				stateTableData.Weapon = Weapons.of(AttributeChanged)
				stateTableData.BladeLength = Body.bladeLength(AttributeChanged)
				stateTableData.HandsChanged = true
				stateTableData.Kept = stateTableData.Written
				return
			end

			if attribute == "DrawStyle" then
				flag_6 = Body.holding(AttributeChanged, Body.readCuts(AttributeChanged))

				if flag_6 ~= stateTableData.Hands then
					stateTableData.Hands = flag_6
					stateTableData.HandsChanged = true
					stateTableData.Kept = stateTableData.Written
					stateTableData.HandsEase = nil
					return
				end
			elseif attribute == "SayaShed" and (AttributeChanged:GetAttribute("SayaShed") == true and stateTableData.WasSheathed ~= true) then
				if not stateTableData.Lone or (stateTableData.WasSheathed ~= false or not Body.isOneHandStyle(AttributeChanged)) then
					stateTableData.SayaGone = true
					return
				end
			elseif attribute == "SayaShed" and (AttributeChanged:GetAttribute("SayaShed") == nil and stateTableData.SayaGone) then
				stateTableData.SayaGone = false

				for index_3, entry_3 in stateTableData.SayaHidden do
					if entry_3:IsA("BasePart") then
						entry_3.LocalTransparencyModifier = 0
					elseif entry_3:IsA("Light") then
						entry_3.Enabled = true
					end
				end

				table.clear(stateTableData.SayaHidden)
			end
		end
	end)
	entryTable[AttributeChanged] = stateTableData
	AttributeChanged.Destroying:Once(function() --[[ Line: 870 ]]
		--[[
		Upvalues:
			[1] = entryTable
			[2] = AttributeChanged
			[3] = stateTableData
		--]]
		entryTable[AttributeChanged] = nil

		if stateTableData.Cloth then
			stateTableData.Cloth:Destroy()
		end
	end)
	return stateTableData
end

local function findSecond(Second, param_7: userdata) --[[ Line: 881 ]]
	local Second_2 = Second.Second

	if Second_2 and Second_2.KatanaGrip.Parent then
		return Second_2
	end

	Second.Second = nil
	local KatanaGrip2 = Second.Root:FindFirstChild("KatanaGrip2")
	local Katana2 = param_7:FindFirstChild("Katana2")

	if not (KatanaGrip2 and (KatanaGrip2:IsA("Motor6D") and Katana2)) then
		return nil
	end

	local SayaGrip2 = Second.Root:FindFirstChild("SayaGrip2")
	local stateTableTable = {
		["table"] = nil,
		["now"] = nil,
		["BringTime"] = nil,
		["AlignTime"] = nil,
		["SheatheSpeed"] = nil,
		["Turn"] = false,
		["KatanaGrip"] = KatanaGrip2
	}

	if not (SayaGrip2 and SayaGrip2:IsA("Motor6D")) then
		SayaGrip2 = nil
	end

	stateTableTable.SayaGrip = SayaGrip2
	stateTableTable.KatanaParts = {}
	stateTableTable.BladeParts = {}

	local function addPart_2(Name_4: userdata) --[[ Line: 901 ]]
		--[[
		Upvalues:
			[1] = stateTableTable
		--]]
		if Name_4:IsA("BasePart") then
			table.insert(stateTableTable.KatanaParts, Name_4)

			if (Name_4.Name:sub(1, 5) == "Blade" or Name_4.Name == "Kissaki") and true or Name_4.Name == "Hamon" then
				table.insert(stateTableTable.BladeParts, Name_4)
				stateTableTable.BladeWant = nil
			end
		end
	end

	for index_4, Name_5 in Katana2:GetDescendants() do
		if not Name_5:IsA("BasePart") then
			continue
		end

		table.insert(stateTableTable.KatanaParts, Name_5)

		if (Name_5.Name:sub(1, 5) == "Blade" or Name_5.Name == "Kissaki") and true or Name_5.Name == "Hamon" then
			table.insert(stateTableTable.BladeParts, Name_5)
			stateTableTable.BladeWant = nil
		end
	end

	Katana2.DescendantAdded:Connect(addPart_2)
	Second.Second = stateTableTable
	return stateTableTable
end

local function setShown(entityState, param_8: number) --[[ Line: 919 ]]
	for index_5 = #entityState, 1, -1 do
		local Parent = entityState[index_5]

		if Parent.Parent == nil then
			table.remove(entityState, index_5)
		else
			Parent.LocalTransparencyModifier = param_8
		end
	end
end

local flag_7 = nil
local Tail = SwordConfig.TachiOne.Carry.Tail or 0.4

local function turnBetween(param_9: vector, param_10: vector) --[[ Line: 960 ]]
	local Unit_3 = param_9:Cross(param_10)

	if Unit_3.Magnitude < 0.00001 then
		return CFrame.identity
	end

	local Unit_4 = Unit_3.Unit
	Unit_3 = param_9:Dot(param_10)
	local v_6 = math.clamp(Unit_3, -1, 1)
	return CFrame.fromAxisAngle(Unit_4, (math.acos(v_6)))
end

local function tailWay(Y: vector, value_3: number, value_4: number, X: vector) --[[ Line: 976 ]]
	local value_5 = Y.Y - -3 - 0.15
	local value_6 = value_3 - value_4
	local v_7 = value_5 / math.max(value_6, 0.1)
	value_6 = math.clamp(v_7, 0, 1)
	local vector3 = Vector3.new(X.X, 0, X.Z)

	if value_6 >= 1 or vector3.Magnitude < 0.001 then
		return Vector3.new(-0, -1, -0)
	end

	local value_7 = 1 - value_6 * value_6
	return vector3.Unit * math.sqrt(value_7) - Vector3.new(0, 1, 0) * value_6
end

local function sayaOffGround(gui: userdata, value_8: number, value_9: number, delta: userdata) --[[ Line: 991 ]]
	local X_2 = -gui.UpVector
	local Y_2 = gui.Position + X_2 * value_9

	if Y_2.Y + X_2.Y * (value_8 - value_9) >= -2.85 then
		return gui
	end

	local vector3_2 = Vector3.new(X_2.X, 0, X_2.Z)

	if vector3_2.Magnitude < 0.05 then
		local v_8 = Y_2 - delta.Position
	end

	local value_10 = Y_2.Y - -3 - 0.15
	local value_11 = value_8 - value_9
	local v_9 = value_10 / math.max(value_11, 0.1)
	value_10 = math.clamp(v_9, 0, 1)
	local X_3 = vector3_2.X
	local Z = vector3_2.Z
	vector3_2 = Vector3.new(X_3, 0, Z)

	if value_10 >= 1 or vector3_2.Magnitude < 0.001 then
		X_3 = Vector3.new(-0, -1, -0)
	else
		local value_12 = 1 - value_10 * value_10
		local v_10 = vector3_2.Unit * math.sqrt(value_12) - Vector3.new(0, 1, 0) * value_10
	end

	vector3_2 = X_2:Cross(X_3)

	if vector3_2.Magnitude < 0.00001 then
		local identity = CFrame.identity
	else
		local Unit_5 = vector3_2.Unit
		vector3_2 = X_2:Dot(X_3)
		X_2 = math.clamp(vector3_2, -1, 1)
		local v_11 = CFrame.fromAxisAngle(Unit_5, (math.acos(X_2)))
	end

	return value_10 * gui.Rotation + (Y_2 - X_3 * value_9)
end

local function bladeInBody(value_13: userdata, value_14: number, param_11: userdata) --[[ Line: 1008 ]]
	--[[
	Upvalues:
		[1] = Body
		[2] = SwordConfig
	--]]
	local UpVector_2 = value_13 * Body.HANDLE_OFFSET:Inverse()
	local value_15 = UpVector_2.Position + UpVector_2.UpVector * SwordConfig.Blade.GuardOffset

	local function inside(X_4: vector, X_5: vector) --[[ Line: 1013 ]]
		local v_12 = X_4.X
		local flag_8

		if math.abs(v_12) < X_5.X + 0.15 then
			v_12 = X_4.Y

			if math.abs(v_12) < X_5.Y + 0.15 then
				flag_8 = math.abs(X_4.Z) < X_5.Z + 0.15
			else
				flag_8 = false
			end
		else
			flag_8 = false
		end

		return flag_8
	end

	for index_6 = 0, 10 do
		local value_16 = value_15 + v_3 * (value_14 * index_6 / 10)
		local HEAD_HALF = param_11:PointToObjectSpace(value_16)
		local v_13 = HEAD_HALF.X

		if math.abs(v_13) < 1.15 then
			v_13 = HEAD_HALF.Y

			if math.abs(v_13) < 1.15 then
				local X_6 = math.abs(HEAD_HALF.Z) < 0.65
			else
				local X_6 = false
			end
		else
			local X_6 = false
		end

		if X_6 then
			return true
		end

		local X_6 = HEAD_HALF - Body.HEAD_OFFSET
		HEAD_HALF = Body.HEAD_HALF
		v_13 = X_6.X

		if math.abs(v_13) < HEAD_HALF.X + 0.15 then
			v_13 = X_6.Y

			if math.abs(v_13) < HEAD_HALF.Y + 0.15 then
				local v_14 = math.abs(X_6.Z) < HEAD_HALF.Z + 0.15
			else
				local flag_9 = false
			end
		else
			local flag_10 = false
		end

		if X_6 then
			return true
		end

		X_6 = value_16 + Vector3.new(0, 2, 0)
		local v_15 = X_6.X

		if math.abs(v_15) < 1.15 then
			v_15 = X_6.Y

			if math.abs(v_15) < 1.15 then
				local v_16 = math.abs(X_6.Z) < 0.65
			else
				local flag_11 = false
			end
		else
			local flag_12 = false
		end

		if not X_6 then
			continue
		end

		return true
	end

	return false
end

local function armsInFront(HandsTable, param_12: (...any) -> ...any, value_17: number, param_13: userdata?) --[[ Line: 1028 ]]
	--[[
	Upvalues:
		[1] = SwordConfig
		[2] = Body
		[3] = bladeInBody
		[4] = Tail
	--]]
	local DrawnSwap = SwordConfig.TachiOne.DrawnSwap
	local v_17 = {}

	for index_7, collection_3 in HandsTable do
		v_17[index_7] = collection_3
	end

	local v_18 = {}

	for index_8, entry_4 in { "RightArm", "LeftArm" } do
		local v_19 = entry_4 == "RightArm" and "LeftArm" or "RightArm"
		local v_20 = entry_4 == "RightArm" and "Right" or "Left"
		local Forward = HandsTable.Hands[entry_4]
		local value_18 = HandsTable[v_20]
		value_18 = param_12(entry_4)
		v_17[v_20] = Body.reachArm(CFrame.identity, entry_4, value_18, Forward.Slide, Forward.Pivot, Forward.Stretch, Forward.Gap, Forward.Forward)
		local On = Forward.On
		local On_2 = On == nil and (HandsTable.Saya ~= nil and HandsTable.Hands[v_19].On == "Katana") and "Saya" or On

		if On_2 == "Katana" or On_2 == "Saya" then
			local Y_3 = HandsTable.Torso * value_18
			local RightVector_4 = HandsTable.Torso.RightVector
			local Unit_6 = RightVector_4 - Vector3.new(0, 1, 0) * RightVector_4:Dot(Vector3.new(0, 1, 0))
			local Unit_7 = Unit_6.Magnitude <= 0.001 and Vector3.new(1, 0, 0) or Unit_6.Unit
			local v_21 = CFrame.fromMatrix(Vector3.new(0, 0, 0), Unit_7, Vector3.new(0, 1, 0))
			local Local = HandsTable.Hands[entry_4].Local
			local Rotation, param_14

			if On_2 == "Saya" or Local == nil then
				local value_19 = SwordConfig.TachiOne.Carry.Share * value_17
				Rotation = HandsTable[On_2].Rotation
				local XTable = Y_3 - HandsTable.Torso.Position
				local value_20 = Y_3.Y - -3 - 0.15
				local value_21 = value_17 - value_19
				param_14 = value_20 / math.max(value_21, 0.1)
				value_21 = math.clamp(param_14, 0, 1)
				local X_7 = XTable.X
				local vector3_3 = Vector3.new(X_7, 0, XTable.Z)

				if value_21 >= 1 or vector3_3.Magnitude < 0.001 then
					X_7 = Vector3.new(-0, -1, -0)
				else
					local value_22 = 1 - value_21 * value_21
					local v_22 = vector3_3.Unit * math.sqrt(value_22) - Vector3.new(0, 1, 0) * value_21
				end

				value_21 = -Rotation.UpVector
				local Unit_8 = value_21:Cross(X_7)

				if Unit_8.Magnitude < 0.00001 then
					local identity_2 = CFrame.identity
				else
					local Unit_9 = Unit_8.Unit
					Unit_8 = value_21:Dot(X_7)
					value_21 = math.clamp(Unit_8, -1, 1)
					local v_23 = CFrame.fromAxisAngle(Unit_9, (math.acos(value_21)))
				end

				v_17[On_2] = vector3_3 * Rotation + (Y_3 - X_7 * value_19)
			else
				param_14 = param_13 or HandsTable[On_2].Rotation
				local XTable = param_14

				for index_9 = 0, 8 do
					XTable = param_14:Lerp(v_21, index_9 / 8)
					Rotation = XTable + (Y_3 - XTable:VectorToWorldSpace(Local))

					if HandsTable.Torso:VectorToObjectSpace((Rotation * Body.HANDLE_OFFSET:Inverse()).UpVector).Z > 0.2 or bladeInBody(Rotation, value_17 - Tail, HandsTable.Torso) then
						continue
					end

					break
				end

				v_17[On_2] = XTable + (Y_3 - XTable:VectorToWorldSpace(Local))
			end
		end

		local XTable = {}

		for index_10, Forward_2 in Forward do
			XTable[index_10] = Forward_2
		end

		XTable.Point = value_18
		v_18[entry_4] = XTable
	end

	v_17.Hands = v_18
	return v_17
end

local function swapWaypoints(Via2, Katana_2, Torso_2, param_15: number) --[[ Line: 1147 ]]
	--[[
	Upvalues:
		[1] = SwordConfig
		[2] = armsInFront
		[3] = RigBlend
	--]]
	local DrawnSwap_2 = SwordConfig.TachiOne.DrawnSwap

	local function middle(param_16: string) --[[ Line: 1149 ]]
		--[[
		Upvalues:
			[1] = DrawnSwap_2
		--]]
		local value_23 = param_16 == "RightArm" and 1 or -1
		local value_24 = DrawnSwap_2.Apart * value_23
		return DrawnSwap_2.At + Vector3.new(value_24, 0, 0)
	end

	local function wide(param_17: string) --[[ Line: 1153 ]]
		--[[
		Upvalues:
			[1] = DrawnSwap_2
		--]]
		local value_25 = param_17 == "RightArm" and 1 or -1
		local v_24 = DrawnSwap_2.Wide.X * value_25
		return Vector3.new(v_24, DrawnSwap_2.Wide.Y, DrawnSwap_2.Wide.Z)
	end

	local function facing(LookVector: userdata) --[[ Line: 1172 ]]
		local LookVector_2 = LookVector.LookVector
		local v_25 = -LookVector_2.Z
		return math.atan2(LookVector_2.X, v_25)
	end

	local LookVector_3 = Katana_2.Torso.LookVector
	local v_26 = -LookVector_3.Z
	local value_26 = math.atan2(LookVector_3.X, v_26)
	local LookVector_4 = Torso_2.Torso.LookVector
	local v_27 = -LookVector_4.Z
	local value_27 = math.atan2(LookVector_4.X, v_27)
	local value_28 = CFrame.Angles(0, value_26, 0) * Katana_2.Torso
	local value_29 = CFrame.Angles(0, value_27, 0) * Torso_2.Torso

	local function turned(Katana_3, value_30: number) --[[ Line: 1179 ]]
		--[[
		Upvalues:
			[1] = value_26
			[2] = value_27
			[3] = value_28
			[4] = value_29
			[5] = Katana_2
			[6] = Torso_2
		--]]
		local Torso_3 = table.clone(Katana_3)

		if value_30 < 0.5 then
			local value_31 = value_26 * (1 - value_30 * 2)
		else
			local value_31 = value_27 * (value_30 * 2 - 1)
		end

		Torso_3.Torso = CFrame.Angles(0, -value_31, 0) * value_28:Lerp(value_29, value_30)
		Torso_3.Neck = Katana_2.Neck:Lerp(Torso_2.Neck, value_30)
		local value_31 = Torso_3.Torso * Katana_3.Torso:Inverse()
		Torso_3.Katana = value_31 * Katana_3.Katana
		Torso_3.Saya = value_31 * Katana_3.Saya
		return Torso_3
	end

	local function onTheWay(Katana_4, param_18: number, param_19) --[[ Line: 1189 ]]
		--[[
		Upvalues:
			[1] = armsInFront
			[2] = turned
			[3] = wide
			[4] = param_15
			[5] = DrawnSwap_2
			[6] = RigBlend
		--]]
		local Hands = armsInFront(turned(Katana_4, param_18), wide, param_15, Katana_4.Katana.Rotation)

		if DrawnSwap_2.SwordStraight then
			local KatanaTable = RigBlend.blend(Katana_4, param_19, 0.5)

			for index_11, entry_5 in { "RightArm", "LeftArm" } do
				if Katana_4.Hands[entry_5].On ~= "Katana" then
					continue
				end

				local v_28 = entry_5 == "RightArm" and "Right" or "Left"
				Hands[v_28] = KatanaTable[v_28]
				Hands.Hands[entry_5] = KatanaTable.Hands[entry_5]
				Hands.Katana = KatanaTable.Katana
			end
		end

		return Hands
	end

	Via2.Via = armsInFront(turned(Katana_2, 0.5), middle, param_15, Katana_2.Katana.Rotation)
	Via2.Via2 = armsInFront(turned(Torso_2, 0.5), middle, param_15, Via2.Via.Katana.Rotation)
	Via2.Wide = onTheWay(Katana_2, 0.25, Via2.Via)
	Via2.Wide2 = onTheWay(Torso_2, 0.75, Via2.Via2)
end

local function roundedLegs(param_20, param_21, param_22, param_23: number, value_32: number, value_33: number) --[[ Line: 1215 ]]
	--[[
	Upvalues:
		[1] = RigBlend
	--]]
	local value_34 = math.clamp(param_23, 0.01, 0.99)
	local value_35 = math.clamp(value_33, 0, 1) * 0.5
	local value_36 = 1 - value_34
	local value_37 = value_35 * math.min(value_34, value_36)

	local function along(value_38: number) --[[ Line: 1218 ]]
		--[[
		Upvalues:
			[1] = value_34
			[2] = RigBlend
			[3] = param_20
			[4] = param_21
			[5] = param_22
		--]]
		if value_38 <= value_34 then
			return RigBlend.blend(param_20, param_21, value_38 / value_34)
		else
			return RigBlend.blend(param_21, param_22, (value_38 - value_34) / (1 - value_34))
		end
	end

	if value_37 > 0.0001 then
		local flag_13 = value_32 - value_34

		if math.abs(flag_13) < value_37 then
			local v_29 = (value_32 - (value_34 - value_37)) / (value_37 * 2)
			local value_39 = value_34 - value_37
			local v_30

			if value_39 <= value_34 then
				v_30 = RigBlend.blend(param_20, param_21, value_39 / value_34)
			else
				v_30 = RigBlend.blend(param_21, param_22, (value_39 - value_34) / (1 - value_34))
			end

			local v_31 = RigBlend.blend(v_30, param_21, v_29)
			local value_40 = value_34 + value_37
			local v_32

			if value_40 <= value_34 then
				v_32 = RigBlend.blend(param_20, param_21, value_40 / value_34)
			else
				v_32 = RigBlend.blend(param_21, param_22, (value_40 - value_34) / (1 - value_34))
			end

			return RigBlend.blend(v_31, RigBlend.blend(param_21, v_32, v_29), v_29)
		end
	end

	return along(value_32)
end

local function swapRig(Hands_2, param_24, param_25, param_26, param_27, Hands_3, value_41: number, value_42: number) --[[ Line: 1263 ]]
	--[[
	Upvalues:
		[1] = SwordConfig
		[2] = roundedLegs
		[3] = RigBlend
		[4] = Body
		[5] = sayaOffGround
	--]]
	local DrawnSwap_3 = SwordConfig.TachiOne.DrawnSwap
	local Round = DrawnSwap_3.Round or 1

	local function eased(value_43: number, value_44: number) --[[ Line: 1266 ]]
		--[[
		Upvalues:
			[1] = value_41
		--]]
		local value_45 = value_41 - value_43
		local value_46 = value_44 - value_43
		local v_33 = value_45 / math.max(value_46, 0.001)
		value_46 = math.clamp(v_33, 0, 1)
		return value_46 * value_46 * (3 - value_46 * 2)
	end

	local KatanaState

	if value_41 < DrawnSwap_3.Meet then
		local v_34 = DrawnSwap_3.Swing / math.max(DrawnSwap_3.Meet, 0.001)
		local value_47 = value_41 - 0
		local value_48 = DrawnSwap_3.Meet - 0
		local v_35 = value_47 / math.max(value_48, 0.001)
		local value_49 = math.clamp(v_35, 0, 1)
		KatanaState = roundedLegs(Hands_2, param_24, param_25, v_34, value_49 * value_49 * (3 - value_49 * 2), Round)
	elseif value_41 < DrawnSwap_3.Part then
		local Hold = DrawnSwap_3.Hold or 0.3
		local value_50 = math.clamp(Hold, 0.05, 0.9)
		local value_51 = (1 - value_50) / 2
		local value_52 = value_41 - DrawnSwap_3.Meet
		local value_53 = DrawnSwap_3.Part - DrawnSwap_3.Meet
		local value_54 = value_52 / math.max(value_53, 0.001)

		local function smooth(param_28: number) --[[ Line: 1279 ]]
			local value_55 = math.clamp(param_28, 0, 1)
			return value_55 * value_55 * (3 - value_55 * 2)
		end

		local v_36 = value_54 / value_51
		local value_56 = math.clamp(v_36, 0, 1)
		local value_57 = value_56 * value_56 * (3 - value_56 * 2) * 0.5
		local v_37 = (value_54 - value_51 - value_50) / value_51
		local value_58 = math.clamp(v_37, 0, 1)
		local value_59 = value_57 + value_58 * value_58 * (3 - value_58 * 2) * 0.5
		KatanaState = RigBlend.blend(param_25, param_26, value_59)
		local v_38 = (value_54 - value_51) / value_50
		local value_60 = math.clamp(v_38, 0, 1)
		local amount = value_60 * value_60 * (3 - value_60 * 2)
		local value_61 = -(DrawnSwap_3.Pass or 0.2)
		local value_62 = math.pi * value_59
		local v_39 = value_61 * math.sin(value_62)
		local value_63 = KatanaState.Torso:VectorToWorldSpace((Vector3.new(0, 0, v_39)))
		KatanaState.Katana = KatanaState.Katana + value_63
		KatanaState.Saya = KatanaState.Saya - value_63
	else
		local value_64 = DrawnSwap_3.Back - DrawnSwap_3.Part
		local value_65 = 1 - DrawnSwap_3.Part
		local v_40 = value_64 / math.max(value_65, 0.001)
		local part = DrawnSwap_3.Part
		local value_66 = value_41 - part
		local value_67 = 1 - part
		local v_41 = value_66 / math.max(value_67, 0.001)
		local value_68 = math.clamp(v_41, 0, 1)
		KatanaState = roundedLegs(param_26, param_27, Hands_3, v_40, value_68 * value_68 * (3 - value_68 * 2), Round)
		local amount = 1
	end

	local flag_14 = Hands_3.Hands.LeftArm.On == "Katana" and "LeftArm" or "RightArm"
	local v_42 = flag_14 == "LeftArm" and "RightArm" or "LeftArm"
	local Local_2 = Hands_3.Hands[flag_14].Local
	local Local_3 = Hands_2.Hands[v_42].Local or Local_2
	local flag_15

	if 0 < 0.5 then
		flag_15 = flag_14
	else
		flag_15 = v_42
	end

	local value_69 = SwordConfig.TachiOne.Carry.Share * value_42
	local value_70 = KatanaState.Torso:Inverse()
	local value_71 = 1 - value_41
	local v_43 = math.min(value_41, value_71) / 0.08
	local value_72 = math.clamp(v_43, 0, 1)
	local capturedVar_u_44 = value_72 * value_72 * (3 - value_72 * 2)
	local state_table_2 = {
		["Motor6D"] = nil,
		["isBladePart"] = nil,
		["RightArm"] = table.clone(KatanaState.Hands.RightArm),
		["LeftArm"] = table.clone(KatanaState.Hands.LeftArm)
	}

	if Local_2 and Local_3 then
		local value_73 = -v_44.UpVector
		local v_45 = v_44.Position + value_73 * value_69

		local function aim(param_29: string, value_74: vector, flag_16: vector?) --[[ Line: 1314 ]]
			--[[
			Upvalues:
				[1] = state_table_2
				[2] = value_70
				[3] = KatanaState
				[4] = Body
				[5] = capturedVar_u_44
			--]]
			local v_46 = param_29 == "RightArm" and "Right" or "Left"
			local Forward_3 = state_table_2[param_29]
			local v_47 = value_70 * value_74
			local v_48 = KatanaState[v_46]:Lerp(Body.reachArm(CFrame.identity, param_29, v_47, Forward_3.Slide, Forward_3.Pivot, Forward_3.Stretch, Body.HAND_GAP, Forward_3.Forward), capturedVar_u_44)
			KatanaState[v_46] = v_48
			Forward_3.On = flag_16 and "Katana" or nil
			Forward_3.Local = flag_16
			Forward_3.Point = v_47

			if flag_16 then
				Forward_3.Gap = Body.HAND_GAP
			end

			return v_48
		end

		local v_49 = (KatanaState.Katana * Local_3):Lerp(v_45, amount)

		if amount > 0 then
			Local_3 = nil
		end

		local UpVector_3 = aim(v_42, v_49, Local_3)
		local v_50 = v_45:Lerp(KatanaState.Katana * Local_2, amount)

		if amount < 1 then
			Local_2 = nil
		end

		local v_51 = aim(flag_14, v_50, Local_2)

		if amount <= 0 or amount >= 1 then
			if flag_15 == flag_14 then
				UpVector_3 = v_51
			end

			local value_75 = UpVector_3.Position - UpVector_3.UpVector * Body.HAND_BELOW_ARM
			state_table_2[flag_15].Point = value_75
			local v_52 = v_44.Rotation + (KatanaState.Torso * value_75 - value_73 * value_69)
		end
	end

	KatanaState.Saya = sayaOffGround(KatanaState.Saya, value_42, value_69, KatanaState.Torso)
	KatanaState.Hands = state_table_2
	return KatanaState, flag_15
end

local function oneArmedDual(Katana_5, Hands_4, flag_17: boolean) --[[ Line: 1343 ]]
	--[[
	Upvalues:
		[1] = flag_7
		[2] = Pose
		[3] = Body
	--]]
	local Kept = Hands_4.Kept

	if flag_7 == nil then
		local v_54 = Pose.sheathed(false)
		Pose.makeDual(v_54)
		flag_7 = Body.solve(v_54, "Both")
	end

	local v_54 = flag_7
	local Second_3 = v_54.Second

	if Hands_4.Hands ~= "Left" then
		if Kept and Kept.Katana2 then
			local v_57 = Kept.Katana2
		else
			local v_57 = Second_3.Grip * Body.HANDLE_OFFSET
		end

		Katana_5.Katana2 = v_57
		Katana_5.Saya2 = Second_3.Saya
		return Katana_5
	end

	local function v_57(On_3) --[[ Line: 1353 ]]
		if On_3.On == "Katana" or On_3.On == "Saya" then
			On_3 = table.clone(On_3)
			On_3.On = On_3.On .. "2"
		end

		return On_3
	end

	Katana_5.Katana2 = Katana_5.Katana

	if flag_17 then
		local Saya = Katana_5.Saya
	else
		local Saya_2 = Second_3.Saya
	end

	Katana_5.Saya2 = v_57

	if Kept then
		local Katana_6 = Kept.Katana
	else
		local Katana_7 = Katana_5.Katana
	end

	Katana_5.Katana = v_57
	Katana_5.Saya = v_54.Saya
	v_54 = {
		["SheatheSpeed"] = nil,
		["sheatheSoundSpeed"] = nil
	}
	local v_58 = Katana_5.Hands.RightArm

	if v_58.On == "Katana" or v_58.On == "Saya" then
		v_58 = table.clone(v_58)
		v_58.On = v_58.On .. "2"
	end

	v_54.RightArm = v_58
	v_58 = Katana_5.Hands.LeftArm

	if v_58.On == "Katana" or v_58.On == "Saya" then
		v_58 = table.clone(v_58)
		v_58.On = v_58.On .. "2"
	end

	v_54.LeftArm = v_58
	Katana_5.Hands = v_54
	return Katana_5
end

local function heldSaya(SayaGrip_2, param_30: userdata, SayaGrip_3) --[[ Line: 1374 ]]
	if SayaGrip_3 and SayaGrip_2.Hands == "Left" then
		return param_30:FindFirstChild("Saya2"), SayaGrip_3.SayaGrip
	else
		return param_30:FindFirstChild("Saya"), SayaGrip_2.SayaGrip
	end
end

local function hideSaya(SayaHidden, param_31: userdata, SayaGrip_4) --[[ Line: 1383 ]]
	local v_59 = SayaHidden.SayaHidden[1]

	if not v_59 or (not v_59.Parent or (not v_59:IsA("BasePart") or v_59.LocalTransparencyModifier ~= 1)) then
		local SayaGrip_5

		if SayaGrip_4 and SayaHidden.Hands == "Left" then
			v_59 = param_31:FindFirstChild("Saya2")
			SayaGrip_5 = SayaGrip_4.SayaGrip
		else
			v_59 = param_31:FindFirstChild("Saya")
			SayaGrip_5 = SayaHidden.SayaGrip
		end

		table.clear(SayaHidden.SayaHidden)

		if v_59 then
			for index_12, Enabled in v_59:GetDescendants() do
				if Enabled:IsA("BasePart") then
					Enabled.LocalTransparencyModifier = 1
					table.insert(SayaHidden.SayaHidden, Enabled)
				elseif Enabled:IsA("Light") and Enabled.Enabled then
					Enabled.Enabled = false
					table.insert(SayaHidden.SayaHidden, Enabled)
				end
			end
		end
	end
end

local function dropSaya(BladeLength, param_32: userdata, SayaGrip_6, flag_18: boolean?) --[[ Line: 1408 ]]
	--[[
	Upvalues:
		[1] = Pose
		[2] = Body
		[3] = SwordConfig
		[4] = SayaDrop
		[5] = hideSaya
	--]]
	BladeLength.SayaGone = true
	local v_60, v_61

	if SayaGrip_6 and BladeLength.Hands == "Left" then
		v_60 = param_32:FindFirstChild("Saya2")
		v_61 = SayaGrip_6.SayaGrip
	else
		v_60 = param_32:FindFirstChild("Saya")
		v_61 = BladeLength.SayaGrip
	end

	if v_61 then
		v_61 = v_61.Part1
	end

	if v_60 and v_61 then
		if not flag_18 then
			local position = Pose.sheathed(true, 0, 0, 1, 1)
			local v_62 = Pose.sheathed(true, 0, 0, 0.97, 1)
			local v_63 = BladeLength.Mirror == true
			local v_64 = BladeLength.Mirror == true
			position.Mirror = v_63
			v_62.Mirror = v_64
			local position_2 = Body.solve(position, BladeLength.Hands, v_53, BladeLength.Weapon).Saya.Position
			position = Body.solve(v_62, BladeLength.Hands, v_53, BladeLength.Weapon).Saya.Position
			local v_65 = v_55 + BladeLength.Root.CFrame:VectorToWorldSpace((position_2 - position) / (0.03 * SwordConfig.OneHand.ShedTime))
		end

		SayaDrop.drop(v_60, v_61.CFrame, BladeLength.BladeLength, BladeLength.Root.AssemblyLinearVelocity, Body.bendOf(BladeLength.Weapon))
	end

	hideSaya(BladeLength, param_32, SayaGrip_6)
end

local function onScreen(camera: userdata, param_33: vector) --[[ Line: 1429 ]]
	local X_8 = camera:WorldToViewportPoint(param_33)

	if X_8.Z <= 0 then
		return false
	end

	local ViewportSize = camera.ViewportSize
	local value_76 = 8 * ViewportSize.Y
	local value_77 = 2 * X_8.Z
	local value_78 = math.rad(camera.FieldOfView) / 2
	local value_79 = value_76 / (value_77 * math.tan(value_78))

	if X_8.X > -value_79 and (X_8.X < ViewportSize.X + value_79 and X_8.Y > -value_79) then
		local v_66 = X_8.Y < ViewportSize.Y + value_79
	else
		local flag_19 = false
	end

	return value_78
end

local function holdChanging(HandsChanged, Sheathed, flag_20: boolean, flag_21: number, flag_22: string, param_34: string?) --[[ Line: 1443 ]]
	if HandsChanged.HandsChanged then
		return true
	end

	if flag_21 > 0 or flag_21 ~= HandsChanged.LastWipe then
		return true
	end

	if flag_20 then
		local v_69 = Sheathed.Sheathed
	else
		local v_69 = nil
	end

	if v_69 ~= HandsChanged.WasSheathed then
		return true
	end

	local v_69 = Sheathed.Sheathed

	if v_69 then
		v_69 = Sheathed.Ready
	end

	if v_69 ~= HandsChanged.WasReady then
		return true
	end

	if (not Sheathed.Sheathed and 0 or Sheathed.Draw) ~= HandsChanged.LastDraw then
		return true
	end

	if (not Sheathed.Sheathed and 1 or Sheathed.Align) ~= HandsChanged.LastAlign then
		return true
	end

	v_69 = Sheathed.Cutting

	if v_69 then
		local v_70 = not Sheathed.Sheathed
	end

	if v_69 ~= HandsChanged.WasCutting then
		return true
	end

	if flag_22 ~= HandsChanged.LeftMode then
		return true
	end

	v_69 = Sheathed.Sheathed

	if v_69 then
		if Sheathed.Draw <= 0 then
			local v_71 = (param_34 or "Side") ~= HandsChanged.LastStance
		else
			local flag_23 = false
		end
	end

	return v_69
end

local function behindDual(BehindSince, flag_24: userdata, Dual) --[[ Line: 1478 ]]
	--[[
	Upvalues:
		[1] = UIState
	--]]
	if Dual.Dual or (BehindSince.LeftMode ~= "Second" or (BehindSince.Hands ~= "Both" or flag_24:GetAttribute("DrawStyle") ~= "Dual")) then
		BehindSince.BehindSince = nil
		return false
	end

	local value_80 = UIState.now()
	BehindSince.BehindSince = BehindSince.BehindSince or value_80
	return value_80 - BehindSince.BehindSince < 0.3
end

local function update(self_9: number) --[[ Line: 1488 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = CollectionService
		[3] = collection_2
		[4] = findRig
		[5] = setShown
		[6] = RemotePoses
		[7] = SwordController
		[8] = Pose
		[9] = WaxWipe
		[10] = UIState
		[11] = SwordConfig
		[12] = Body
		[13] = holdChanging
		[14] = onScreen
		[15] = param_2
		[16] = entry
		[17] = findSecond
		[18] = collectionState
		[19] = RigBlend
		[20] = oneArmedDual
		[21] = sheatheSoundSpeed
		[22] = collectionData
		[23] = dropSaya
		[24] = SayaDrop
		[25] = hideSaya
		[26] = Sheath
		[27] = TakeHoldTime
		[28] = TakeTime
		[29] = swapWaypoints
		[30] = Tail
		[31] = swapRig
		[32] = steadyArm
		[33] = Kick
		[34] = DuelRules
		[35] = Bosses
		[36] = config
		[37] = flag
		[38] = param
		[39] = entryData
		[40] = Breath
		[41] = random
		[42] = collectionTable
		[43] = BodyMotion
		[44] = cFrame
		[45] = stateTableState
		[46] = state_table
		[47] = ShamisenPose
		[48] = Shamisen
		[49] = cFrame_2
		[50] = color
		[51] = Blood
		[52] = Ghost
		[53] = BladeBlood
		[54] = Invisible
		[55] = collection
		[56] = capturedVar_u_3
	--]]
	local value_81 = workspace:GetServerTimeNow()
	local character = localPlayer.Character
	local position_3 = workspace.CurrentCamera.CFrame.Position
	local Fighter = CollectionService:GetTagged("Fighter")

	for index_13 in collection_2 do
		table.insert(Fighter, index_13)
	end

	for index_14, Fighter_2 in Fighter do
		local flag_25 = collection_2[Fighter_2]

		if flag_25 == nil and not Fighter_2:IsDescendantOf(workspace) then
			continue
		end

		local RightShoulder_2 = findRig(Fighter_2)

		if RightShoulder_2 ~= nil then
			if RightShoulder_2.Humanoid.Health <= 0 then
				if not RightShoulder_2.DeathSeen then
					RightShoulder_2.DeathSeen = true

					if RightShoulder_2.Cloth then
						RightShoulder_2.Cloth.Transparency = 1
					end

					for index_15, Parent_2 in RightShoulder_2.KatanaParts do
						if not Parent_2.Parent then
							continue
						end

						Parent_2.LocalTransparencyModifier = 0
					end

					if RightShoulder_2.Second then
						setShown(RightShoulder_2.Second.KatanaParts, 0)
					end

					RightShoulder_2.SwordHidden = false
				end
			else
				local flag_26

				if Fighter_2 == character or flag_25 then
					flag_26 = nil
				else
					flag_26 = RemotePoses.get(Fighter_2, value_81)
				end

				local flag_27 = (Fighter_2 == character or flag_25 ~= nil) and true or flag_26 ~= nil
				local Sheathed_2

				if flag_25 then
					Sheathed_2 = flag_25()
				elseif Fighter_2 == character then
					Sheathed_2 = SwordController.getPose()
				else
					Sheathed_2 = flag_26 or Pose.rest()
				end

				local v_72 = nil
				local entry_6 = nil
				local flag_28 = false
				local WaxApplyAt

				if flag_25 then
					WaxApplyAt = nil
				else
					WaxApplyAt = Fighter_2:GetAttribute("WaxApplyAt")
				end

				local flag_29

				if type(WaxApplyAt) == "number" and RightShoulder_2.Hands == "Both" then
					local WaxApplyMode = Fighter_2:GetAttribute("WaxApplyMode")

					if WaxApplyMode == "Dual" then
						local v_73, v_74, v_75
						Sheathed_2, flag_29, v_73, v_74, v_75 = WaxWipe.rubAt(value_81 - WaxApplyAt)

						if Sheathed_2 then
							entry_6 = { v_73, v_74, v_75 }
						else
							flag_29 = v_72
						end
					elseif WaxApplyMode == "Wipe" then
						flag_29 = v_72
						flag_28 = true
					else
						Sheathed_2, flag_29 = WaxWipe.at(value_81 - WaxApplyAt)

						if Sheathed_2 then
							local Mirror = Sheathed_2.Mirror

							if Mirror then
								local v_76 = not Sheathed_2.Dual
							end

							Sheathed_2.Mirror = Mirror
						else
							flag_29 = v_72
						end
					end
				else
					flag_29 = v_72
				end

				if flag_29 ~= RightShoulder_2.WaxSide then
					RightShoulder_2.WaxSide = flag_29

					if RightShoulder_2.Written then
						RightShoulder_2.Blend = {
							["joint"] = nil,
							["BasePart"] = nil,
							["KatanaParts"] = 0.3,
							["From"] = RightShoulder_2.Written,
							["Start"] = UIState.now()
						}
					end
				end

				local Cutting_2 = Sheathed_2.Cutting

				if Cutting_2 then
					local v_77 = not Sheathed_2.Sheathed
				end

				RightShoulder_2.Cutting = Cutting_2
				local LastPose = RightShoulder_2.LastPose
				RightShoulder_2.Turn = 0
				local flag_30 = false

				if LastPose and (self_9 > 0 and (RightShoulder_2.Hands ~= "None" and not (Sheathed_2.Sheathed or LastPose.Sheathed))) then
					local flag_31 = Pose.turn(LastPose, Sheathed_2) / self_9
					RightShoulder_2.Turn = flag_31
					local SwingSpeed = SwordConfig.Sounds.SwingSpeed

					if SwingSpeed < flag_31 and not RightShoulder_2.Whooshing then
						RightShoulder_2.Whooshing = true
						flag_30 = true
					elseif flag_31 < SwingSpeed * 0.5 then
						RightShoulder_2.Whooshing = false
					end
				end

				RightShoulder_2.LastPose = Sheathed_2
				RightShoulder_2.Mirror = Sheathed_2.Mirror == true
				local flag_32

				if Sheathed_2.Sheathed and Sheathed_2.Ready then
					flag_32 = Body.drawStance(Sheathed_2.Yaw, Sheathed_2.Pitch, Sheathed_2.Dual)
				else
					flag_32 = nil
				end

				local flag_33 = Sheathed_2.Sheathed and 0 or Body.wipeShown(Sheathed_2)
				local flag_34 = Sheathed_2.Sheathed and (not Sheathed_2.Ready and (Sheathed_2.Draw <= 0 and not Sheathed_2.Dual))

				if flag_34 then
					flag_34 = RightShoulder_2.Hands == "Both"
				end

				if flag_34 then
					local value_82 = UIState.now()

					if (RightShoulder_2.Root.AssemblyLinearVelocity * Vector3.new(1, 0, 1)).Magnitude < 1.5 then
						RightShoulder_2.MovingSince = nil
						RightShoulder_2.StillSince = RightShoulder_2.StillSince or value_82

						if value_82 - RightShoulder_2.StillSince >= 0.75 then
							RightShoulder_2.LeftRest = true
						end
					else
						RightShoulder_2.StillSince = nil
						RightShoulder_2.MovingSince = RightShoulder_2.MovingSince or value_82

						if value_82 - RightShoulder_2.MovingSince >= 0.5 then
							RightShoulder_2.LeftRest = false
						end
					end
				else
					RightShoulder_2.LeftRest = false
					RightShoulder_2.StillSince = nil
					RightShoulder_2.MovingSince = nil
				end

				local text

				if Sheathed_2.Dual then
					text = "Second"
				elseif flag_34 then
					text = RightShoulder_2.LeftRest and "Saya" or "Free"
				else
					text = (Sheathed_2.Sheathed or (Sheathed_2.OneHand or Sheathed_2.Cutting)) and "Saya" or (Sheathed_2.Wipe > 0 and "Cloth" or "Hilt")
				end

				RightShoulder_2.Frames = RightShoulder_2.Frames + 1
				RightShoulder_2.Waited = RightShoulder_2.Waited + self_9

				if flag_26 then
					local flag_35

					if Sheathed_2.Dual or (RightShoulder_2.LeftMode ~= "Second" or (RightShoulder_2.Hands ~= "Both" or Fighter_2:GetAttribute("DrawStyle") ~= "Dual")) then
						RightShoulder_2.BehindSince = nil
						flag_35 = false
					else
						local value_83 = UIState.now()
						RightShoulder_2.BehindSince = RightShoulder_2.BehindSince or value_83
						flag_35 = value_83 - RightShoulder_2.BehindSince < 0.3
					end

					if not flag_35 then
						if Fighter_2 == character or (flag_25 ~= nil or (flag_30 or holdChanging(RightShoulder_2, Sheathed_2, flag_27, flag_33, text, flag_32))) then
							local Frames = RightShoulder_2.Frames
							local Waited = RightShoulder_2.Waited
							RightShoulder_2.Frames = 0
							RightShoulder_2.Waited = 0

							if not RightShoulder_2.Lone and (not Sheathed_2.Dual and (Body.oneHanded(RightShoulder_2.Hands) and Body.isOneHandStyle(Fighter_2))) then
								local flag_36 = Sheathed_2.Mirror and "Left" or "Right"

								if flag_36 ~= RightShoulder_2.Hands then
									RightShoulder_2.Hands = flag_36
									RightShoulder_2.HandsChanged = true
									RightShoulder_2.Kept = RightShoulder_2.Written
									local SwapTime

									if Sheathed_2.Sheathed then
										SwapTime = nil
									else
										SwapTime = SwordConfig.TachiOne.SwapTime
									end

									RightShoulder_2.HandsEase = SwapTime
								end
							end

							local Sheathed_3

							if RightShoulder_2.LeftRest then
								Sheathed_3 = table.clone(Sheathed_2)
								Sheathed_3.LeftRest = true
							else
								Sheathed_3 = Sheathed_2
							end

							local DrawStyle = Fighter_2:GetAttribute("DrawStyle")
							local BladeBase = Body.solve(Sheathed_3, RightShoulder_2.Hands, RightShoulder_2.BladeLength, RightShoulder_2.Weapon, DrawStyle)

							if entry_6 and flag_29 then
								BladeBase = WaxWipe.rub(BladeBase, flag_29, entry_6[1], entry_6[2], entry_6[3])
							end

							local KatanaParts

							if Sheathed_2.Dual or Body.oneHanded(RightShoulder_2.Hands) then
								KatanaParts = findSecond(RightShoulder_2, Fighter_2)
							else
								KatanaParts = nil
							end

							if DrawStyle == "Iai" and (RightShoulder_2.Hands == "Both" and (Sheathed_2.Cutting and not Sheathed_2.Dual)) then
								RightShoulder_2.Lunge = Body.iaiLunge(Sheathed_2)
								RightShoulder_2.LungeEnd = nil
							elseif RightShoulder_2.Lunge > 0 then
								local From = RightShoulder_2.LungeEnd or {
									["joint"] = nil,
									["Side"] = nil,
									["From"] = RightShoulder_2.Lunge,
									["At"] = UIState.now()
								}
								RightShoulder_2.LungeEnd = From
								local v_78 = (UIState.now() - From.At) / 0.5
								local value_84 = math.clamp(v_78, 0, 1)
								RightShoulder_2.Lunge = From.From * (1 - value_84 * value_84 * (3 - value_84 * 2))

								if value_84 >= 1 then
									RightShoulder_2.Lunge = 0
									RightShoulder_2.LungeEnd = nil
								end
							end

							if flag_30 and flag_25 == nil then
								local v_79 = RightShoulder_2.Root.CFrame * BladeBase.BladeBase:Lerp(BladeBase.BladeTip, 0.6)

								for index_16, collection_4 in collectionState do
									task.spawn(collection_4, Fighter_2, v_79, RightShoulder_2.Turn)
								end
							end

							local v_80 = RightShoulder_2.Written
							local Sheathed_4 = BladeBase.Sheathed

							if Sheathed_4 then
								local v_81 = Sheathed_2.Draw <= 0
							end

							local Katana2_2 = RigBlend.goals(BladeBase, Sheathed_4)

							if KatanaParts and not Sheathed_2.Dual then
								Katana2_2 = oneArmedDual(Katana2_2, RightShoulder_2, BladeBase.Sheathed)
							end

							local WasSheathed = RightShoulder_2.WasSheathed
							local v_82

							if Sheathed_2.Sheathed and Sheathed_2.Ready then
								v_82 = flag_32 == "Front"
							else
								v_82 = RightShoulder_2.LastStance == "Front"
							end

							local v_83 = nil
							local flag_37

							if WasSheathed == nil then
								flag_37 = false
							else
								flag_37 = WasSheathed ~= Sheathed_2.Sheathed
							end

							local text_2

							if flag_37 then
								text_2 = not Sheathed_2.Sheathed and RightShoulder_2.LastDraw <= 0 and ((v_82 or not Body.drawCuts(Fighter_2)) and "DrawQuiet" or "Draw") or v_83
							elseif WasSheathed == true and (Sheathed_2.Sheathed and (Sheathed_2.Align >= 1 and (RightShoulder_2.LastAlign < 1 and Sheathed_2.Draw > 0))) then
								text_2 = "Sheathe"
							elseif WasSheathed == true and (Sheathed_2.Sheathed and (Sheathed_2.Draw > 0 and RightShoulder_2.LastDraw <= 0)) then
								text_2 = (v_82 or not Body.drawCuts(Fighter_2)) and "DrawQuiet" or "Draw"
							else
								text_2 = WasSheathed == true and (Sheathed_2.Sheathed and (Sheathed_2.Ready ~= RightShoulder_2.WasReady and (Sheathed_2.Draw <= 0 and RightShoulder_2.LastDraw <= 0))) and "Ready" or (WasSheathed == true and (Sheathed_2.Sheathed and (Sheathed_2.Peek and (Sheathed_2.Draw > 0 and (Sheathed_2.Draw < RightShoulder_2.LastDraw and not RightShoulder_2.PeekIn)))) and "Sheathe" or v_83)
							end

							local PeekIn = Sheathed_2.Sheathed and Sheathed_2.Peek

							if PeekIn then
								PeekIn = Sheathed_2.Draw <= 0 or RightShoulder_2.PeekIn or text_2 == "Sheathe"
							end

							RightShoulder_2.PeekIn = PeekIn

							if flag_37 and Sheathed_2.Sheathed then
								RightShoulder_2.SheathingAt = UIState.now()
							end

							if text_2 and flag_25 == nil then
								local v_84 = RightShoulder_2.Root.CFrame * BladeBase.Saya.Position
								local v_85

								if text_2 == "Sheathe" and not Sheathed_2.Peek then
									v_85 = sheatheSoundSpeed(RightShoulder_2, Fighter_2)
								else
									v_85 = nil
								end

								for index_17, collection_5 in collectionData do
									task.spawn(collection_5, Fighter_2, text_2, v_84, v_85)
								end
							end

							if flag_37 and (not Sheathed_2.Sheathed and (RightShoulder_2.Lone and not RightShoulder_2.SayaGone)) then
								dropSaya(RightShoulder_2, Fighter_2, KatanaParts)
							end

							if RightShoulder_2.Lone and (not RightShoulder_2.SayaGone and (not flag_37 and (not Sheathed_2.Sheathed and (flag_25 == nil and Body.isOneHandStyle(Fighter_2))))) then
								RightShoulder_2.SayaGone = true
								local v_86, v_87

								if KatanaParts and RightShoulder_2.Hands == "Left" then
									v_86 = Fighter_2:FindFirstChild("Saya2")
									v_87 = KatanaParts.SayaGrip
								else
									v_86 = Fighter_2:FindFirstChild("Saya")
									v_87 = RightShoulder_2.SayaGrip
								end

								if v_87 then
									v_87 = v_87.Part1
								end

								if v_86 and v_87 then
									SayaDrop.drop(v_86, v_87.CFrame, RightShoulder_2.BladeLength, RightShoulder_2.Root.AssemblyLinearVelocity, Body.bendOf(RightShoulder_2.Weapon))
								end

								hideSaya(RightShoulder_2, Fighter_2, KatanaParts)
							end

							local flag_38 = WasSheathed == true and Sheathed_2.Sheathed

							if flag_38 then
								if Sheathed_2.Draw <= 0 and RightShoulder_2.LastDraw > 0 then
									flag_38 = not Sheathed_2.Ready
								else
									flag_38 = false
								end
							end

							local flag_39 = WasSheathed == true and Sheathed_2.Sheathed

							if flag_39 then
								if Sheathed_2.Draw <= 0 then
									flag_39 = Sheathed_2.Ready ~= RightShoulder_2.WasReady and true or flag_38
								else
									flag_39 = false
								end
							end

							local flag_40 = RightShoulder_2.WasCutting and not Sheathed_2.Cutting

							if flag_40 then
								flag_40 = not Sheathed_2.Sheathed
							end

							local flag_41 = WasSheathed == true and RightShoulder_2.WasReady and (Sheathed_2.Sheathed and Sheathed_2.Ready)

							if flag_41 then
								if Sheathed_2.Draw <= 0 and flag_32 == "Front" then
									flag_41 = RightShoulder_2.LastStance ~= "Front"
								else
									flag_41 = false
								end
							end

							local flag_42 = false

							if flag_37 and Sheathed_2.Sheathed then
								local v_93 = Sheath.BringTime
							elseif flag_37 and not Sheathed_2.Cutting then
								local v_93 = Sheath.CalmTurnTime
							elseif flag_39 then
								local v_93 = TakeHoldTime
							elseif flag_41 then
								local v_93 = Sheath.CalmLiftTime
							elseif flag_40 then
								local v_93 = 0.5
							elseif RightShoulder_2.HandsChanged then
								local v_93 = RightShoulder_2.HandsEase or TakeTime
								flag_42 = RightShoulder_2.HandsEase ~= nil
								RightShoulder_2.HandsEase = nil
							end

							RightShoulder_2.HandsChanged = false

							if nil and v_80 then
								RightShoulder_2.Blend = {
									["joint"] = nil,
									["BasePart"] = nil,
									["KatanaParts"] = nil,
									["From"] = v_80,
									["Start"] = UIState.now(),
									["Time"] = v_93
								}

								if flag_42 and not Sheathed_2.Sheathed then
									swapWaypoints(RightShoulder_2.Blend, v_80, Katana2_2, RightShoulder_2.BladeLength + Tail)
								end
							end

							local Cutting_3 = Sheathed_2.Cutting

							if Cutting_3 then
								local v_94 = not Sheathed_2.Sheathed
							end

							RightShoulder_2.WasCutting = Cutting_3
							local Sheathed_5

							if flag_27 then
								Sheathed_5 = Sheathed_2.Sheathed
							else
								Sheathed_5 = nil
							end

							RightShoulder_2.WasSheathed = Sheathed_5
							local v_95 = Sheathed_2.Sheathed

							if v_95 then
								v_95 = Sheathed_2.Ready
							end

							RightShoulder_2.WasReady = v_95
							RightShoulder_2.LastDraw = not Sheathed_2.Sheathed and 0 or Sheathed_2.Draw
							RightShoulder_2.LastAlign = not Sheathed_2.Sheathed and 1 or Sheathed_2.Align
							local value_85 = nil
							local Blend = RightShoulder_2.Blend

							if Blend then
								local value_86 = (UIState.now() - Blend.Start) / Blend.Time

								if value_86 >= 1 then
									RightShoulder_2.Blend = nil
								elseif Blend.Via and (Blend.Via2 and (Blend.Wide and Blend.Wide2)) then
									Katana2_2, value_85 = swapRig(Blend.From, Blend.Wide, Blend.Via, Blend.Via2, Blend.Wide2, Katana2_2, value_86, RightShoulder_2.BladeLength + Tail)
								else
									Katana2_2 = RigBlend.blend(Blend.From, Katana2_2, value_86 * value_86 * (3 - 2 * value_86))
								end
							elseif Sheathed_2.Sheathed and (Sheathed_2.Ready and (Sheathed_2.Draw <= 0 and ((Sheathed_2.Swap or 0) <= 0 and v_80))) then
								local value_87 = -9 * Waited
								Katana2_2 = RigBlend.blend(v_80, Katana2_2, 1 - math.exp(value_87))
							end

							if v_80 and (RightShoulder_2.LeftMode and (text ~= RightShoulder_2.LeftMode and RightShoulder_2.Blend == nil)) then
								RightShoulder_2.LeftSliding = {
									["Animator"] = nil,
									["GetPlayingAnimationTracks"] = nil,
									["BasePart"] = nil,
									["KatanaParts"] = 0.3,
									["Arm"] = v_80.Left,
									["Hand"] = v_80.Hands.LeftArm,
									["Start"] = UIState.now()
								}
							end

							RightShoulder_2.LeftMode = text
							local LeftSliding = RightShoulder_2.LeftSliding

							if LeftSliding then
								local value_88 = (UIState.now() - LeftSliding.Start) / LeftSliding.Time

								if value_88 >= 1 or RightShoulder_2.Blend then
									RightShoulder_2.LeftSliding = nil
								else
									Katana2_2 = table.clone(Katana2_2)
									local v_96, v_97 = RigBlend.moveHand("LeftArm", LeftSliding.Arm, LeftSliding.Hand, Katana2_2, value_88 * value_88 * (3 - 2 * value_88))
									Katana2_2.Left = v_96
									Katana2_2.Hands = {
										["Parent"] = nil,
										["AttributeChanged"] = nil,
										["RightArm"] = Katana2_2.Hands.RightArm,
										["LeftArm"] = v_97
									}
								end
							end

							local v_98

							if v_80 then
								v_98 = v_80.Right
							else
								v_98 = v_80
							end

							Katana2_2.Right = steadyArm(Katana2_2.Right, v_98, Frames)

							if v_80 then
								v_80 = v_80.Left
							end

							Katana2_2.Left = steadyArm(Katana2_2.Left, v_80, Frames)
							local flag_43, v_99, v_100, v_101 = Kick.legPose(Fighter_2)
							local BowAt = Fighter_2:GetAttribute("BowAt")
							local value_89 = type(BowAt) ~= "number" and 0 or DuelRules.bowLean(workspace:GetServerTimeNow() - BowAt)
							local amount_2 = 0
							local amount_3 = 0
							local amount_4 = 0
							local BreakerAt = Fighter_2:GetAttribute("BreakerAt")

							if type(BreakerAt) == "number" then
								local BossEvent = Fighter_2:GetAttribute("BossEvent")

								if type(BossEvent) ~= "string" then
									BossEvent = nil
								end

								local Breaker = Bosses.forEvent(BossEvent)

								if Breaker and Breaker.Breaker then
									amount_2, amount_3, amount_4 = Bosses.breakerPose(Breaker.Breaker, workspace:GetServerTimeNow() - BreakerAt)
								end
							end

							local ArmAcrossLeft = config[flag]
							local X_9 = RightShoulder_2.Root.CFrame:VectorToObjectSpace(RightShoulder_2.Root.AssemblyLinearVelocity)
							local value_90 = -X_9.Z
							local X_10 = X_9.X
							local v_102 = value_90 * value_90 + X_10 * X_10
							local value_91 = math.sqrt(v_102)
							local humanoid_2 = SwordConfig.Body.WalkSpeed
							local BaseWalkSpeed = Fighter_2:GetAttribute("BaseWalkSpeed")
							local value_92 = type(BaseWalkSpeed) ~= "number" and 0 or BaseWalkSpeed * (1 + SwordConfig.Body.RunBoost.Forward)
							local v_103 = humanoid_2 * 2
							local v_104 = value_92 * 1.05
							local value_93 = math.max(v_103, v_104)
							local amount_5

							if ArmAcrossLeft.DashPose then
								local value_94 = value_91 - value_93
								local value_95 = SwordConfig.Dash.Speed * 0.5
								local value_96 = value_93 + 3
								local v_105 = value_94 / (math.max(value_95, value_96) - value_93)
								amount_5 = math.clamp(v_105, 0, 1)
							else
								amount_5 = 0
							end

							local value_97 = amount_5 - RightShoulder_2.Dash
							local value_98 = Waited * (RightShoulder_2.Dash < amount_5 and 30 or 8)
							RightShoulder_2.Dash = RightShoulder_2.Dash + value_97 * math.min(1, value_98)
							local value_99 = humanoid_2 * 2
							local value_100 = math.min(value_91, value_99) / humanoid_2
							local value_101 = math.sqrt(value_100)

							if type(BaseWalkSpeed) == "number" and (BaseWalkSpeed > 0 and BaseWalkSpeed < value_91) then
								local value_102 = humanoid_2 * 2
								local value_103 = math.min(BaseWalkSpeed, value_102) / humanoid_2
								local v_106 = math.sqrt(value_103) * math.min(value_91, value_92) / BaseWalkSpeed
								value_101 = math.max(value_101, v_106)
							end

							RightShoulder_2.Phase = RightShoulder_2.Phase + Waited * humanoid_2 * ArmAcrossLeft.Stride * value_101 * (1 - RightShoulder_2.Dash)
							local value_104 = math.min(value_100, 1)
							local value_105 = math.sqrt(value_104) - RightShoulder_2.Swing
							local value_106 = Waited * 10
							RightShoulder_2.Swing = RightShoulder_2.Swing + value_105 * math.min(1, value_106)
							local v_107 = (value_100 - 0.5) / 0.5
							local value_107 = math.clamp(v_107, 0, 1)
							local value_108 = value_107 * value_107 * (3 - value_107 * 2) - RightShoulder_2.Run
							local value_109 = Waited * 10
							RightShoulder_2.Run = RightShoulder_2.Run + value_108 * math.min(1, value_109)
							local value_110 = (param and 1 or 0) - RightShoulder_2.Life
							local value_111 = Waited * 4
							RightShoulder_2.Life = RightShoulder_2.Life + value_110 * math.min(1, value_111)
							local Life = RightShoulder_2.Life
							local LookVector_5 = RightShoulder_2.Root.CFrame.LookVector
							local v_108 = -LookVector_5.X
							local v_109 = -LookVector_5.Z
							local value_112 = math.atan2(v_108, v_109)
							local flag_44 = Waited > 0.25
							local amount_6 = 0
							local amount_7 = 0
							local AssemblyLinearVelocity = RightShoulder_2.Root.AssemblyLinearVelocity
							local Velocity = RightShoulder_2.Velocity

							if Velocity and (not flag_44 and Waited > 0) then
								local v_110 = Waited * 12
								local value_113 = Velocity:Lerp(AssemblyLinearVelocity, (math.min(1, v_110)))
								RightShoulder_2.Velocity = value_113
								local X_11 = RightShoulder_2.Root.CFrame:VectorToObjectSpace((value_113 - Velocity) / Waited)
								local v_111 = X_11.Z * 0.0022
								amount_6 = math.clamp(v_111, -0.14, 0.14)
								local v_112 = -X_11.X * 0.0022
								amount_7 = math.clamp(v_112, -0.14, 0.14)

								if RightShoulder_2.Yaw and not entryData[Fighter_2] then
									local v_113 = ((value_112 - RightShoulder_2.Yaw + math.pi) % (math.pi * 2) - math.pi) / Waited
								end
							else
								RightShoulder_2.Velocity = AssemblyLinearVelocity
							end

							RightShoulder_2.Yaw = value_112
							local value_114 = 0 - RightShoulder_2.YawRate
							local value_115 = Waited * 12
							RightShoulder_2.YawRate = RightShoulder_2.YawRate + value_114 * math.min(1, value_115)

							if flag_44 then
								RightShoulder_2.Tip = 0
								RightShoulder_2.TipSpeed = 0
								RightShoulder_2.Bank = 0
								RightShoulder_2.BankSpeed = 0
							else
								local v_114 = Waited * 60
								local v_115 = math.ceil(v_114)
								local value_116 = math.clamp(v_115, 1, 6)
								local value_117 = Waited / value_116

								for index_18 = 1, value_116 do
									RightShoulder_2.TipSpeed = RightShoulder_2.TipSpeed + (81 * (amount_6 - RightShoulder_2.Tip) - 14.4 * RightShoulder_2.TipSpeed) * value_117
									RightShoulder_2.Tip = RightShoulder_2.Tip + RightShoulder_2.TipSpeed * value_117
									RightShoulder_2.BankSpeed = RightShoulder_2.BankSpeed + (81 * (amount_7 - RightShoulder_2.Bank) - 14.4 * RightShoulder_2.BankSpeed) * value_117
									RightShoulder_2.Bank = RightShoulder_2.Bank + RightShoulder_2.BankSpeed * value_117
								end
							end

							local value_118 = RightShoulder_2.Run > 0.5
							local value_119 = (value_118 and 1 or 0) - RightShoulder_2.Puff
							local value_120 = Waited * (value_118 and 0.25 or 0.12)
							RightShoulder_2.Puff = RightShoulder_2.Puff + value_119 * math.min(1, value_120)
							local value_121, v_116, v_117 = Breath.timing(Fighter_2)
							local amount_10

							if value_121 and v_116 then
								local value_122 = os.clock()
								local v_118 = v_116 - value_121
								local value_123 = math.max(v_118, 0.3)
								local v_119 = value_123 * 0.4
								local value_124 = math.min(1, v_119)
								local v_120 = value_123 * 0.5
								local value_125 = math.min(1.4, v_120)
								local value_126 = value_122 - value_121
								local value_127 = v_116 - value_122
								local amount_8

								if value_126 < value_124 then
									local value_128 = math.pi * value_126 / value_124
									amount_8 = math.cos(value_128) * 0.5 + 0.5
								else
									amount_8 = 0
								end

								local amount_9

								if value_127 < value_125 then
									local value_129 = 1 - value_127 / value_125
									local value_130 = math.pi * math.clamp(value_129, 0, 1)
									amount_9 = 0.5 - math.cos(value_130) * 0.5
								else
									amount_9 = 0
								end

								amount_10 = math.max(amount_8, amount_9)
							elseif v_116 then
								local value_131 = v_116 - os.clock()

								if value_131 < 1.4 then
									local value_132 = 1 - value_131 / 1.4
									local value_133 = math.pi * math.clamp(value_132, 0, 1)
									amount_10 = 0.5 - math.cos(value_133) * 0.5
								else
									amount_10 = 0
								end
							else
								RightShoulder_2.Breath = (RightShoulder_2.Breath + Waited * 2 * math.pi * (0.25 + 0.35 * RightShoulder_2.Puff)) % (math.pi * 2)
								amount_10 = 0.5 - math.cos(RightShoulder_2.Breath) * 0.5
							end

							local value_134 = amount_10 - RightShoulder_2.Chest
							local value_135 = Waited * 12
							RightShoulder_2.Chest = RightShoulder_2.Chest + value_134 * math.min(1, value_135)
							local value_136 = (v_117 and 2.5 or 1 + 1 * RightShoulder_2.Puff) - RightShoulder_2.Deep
							local value_137 = Waited * 4
							RightShoulder_2.Deep = RightShoulder_2.Deep + value_136 * math.min(1, value_137)
							local value_138 = 0.024 * RightShoulder_2.Deep * RightShoulder_2.Chest * Life
							local flag_45 = math.sin(RightShoulder_2.Shift)
							RightShoulder_2.Shift = (RightShoulder_2.Shift + Waited * 2 * math.pi / 12 * RightShoulder_2.ShiftPace) % (math.pi * 2)
							local Shift = RightShoulder_2.Shift

							if math.sin(Shift) >= 0 ~= (flag_45 >= 0) then
								RightShoulder_2.ShiftPace = 1 + random:NextNumber(-0.3, 0.3)
							end

							local value_139 = (1 - RightShoulder_2.Swing) * (1 - RightShoulder_2.Swing) * (1 - RightShoulder_2.Dash) * Life
							local value_140 = math.sin(RightShoulder_2.Shift) * 0.03 * value_139
							local v_121 = (math.abs(RightShoulder_2.YawRate) - 0.8) / 2.2
							local value_141 = math.clamp(v_121, 0, 1)
							local value_142 = value_141 * 0.35 * (1 - RightShoulder_2.Swing) * (1 - RightShoulder_2.Dash) * Life - RightShoulder_2.TurnStep
							local value_143 = Waited * 10
							RightShoulder_2.TurnStep = RightShoulder_2.TurnStep + value_142 * math.min(1, value_143)
							RightShoulder_2.Phase = RightShoulder_2.Phase + Waited * math.abs(RightShoulder_2.YawRate) * 3 * (1 - RightShoulder_2.Swing) * Life

							if value_100 < 0.3 and (RightShoulder_2.Swing > 0.05 and Life > 0.01) then
								local value_144 = RightShoulder_2.Phase / math.pi
								local value_145 = math.ceil(value_144) * math.pi - RightShoulder_2.Phase

								if value_145 > 0.0001 and value_145 < (math.pi / 2) then
									local value_146 = Waited * humanoid_2 * ArmAcrossLeft.Stride * 0.6 * Life
									RightShoulder_2.Phase = RightShoulder_2.Phase + math.min(value_145, value_146)
								end
							end

							local value_147 = RightShoulder_2.YawRate * 0.1
							local value_148 = math.clamp(value_147, -0.3, 0.3) * Life - RightShoulder_2.HeadYaw
							local value_149 = Waited * 10
							RightShoulder_2.HeadYaw = RightShoulder_2.HeadYaw + value_148 * math.min(1, value_149)
							local value_150 = Body.motionOn() and RemotePoses.stride(Fighter_2, workspace:GetServerTimeNow())

							if value_150 then
								local value_151 = (RightShoulder_2.Phase - value_150 + math.pi) % (math.pi * 2) - math.pi
								local value_152 = Waited * 10 * RightShoulder_2.Swing
								RightShoulder_2.Phase = value_150 + value_151 * (1 - math.min(1, value_152))
							end

							local value_153 = math.sin(RightShoulder_2.Phase)
							local flag_46 = value_153 >= 0

							if flag_46 ~= RightShoulder_2.StepSide then
								RightShoulder_2.StepSide = flag_46
								RightShoulder_2.SwayBob = 1 + random:NextNumber(-0.3, 0.3)
								RightShoulder_2.SwayTwist = 1 + random:NextNumber(-0.3, 0.3)
								RightShoulder_2.SwayRoll = 1 + random:NextNumber(-0.3, 0.3)

								if RightShoulder_2.Swing > 0.23 and (value_91 > 2 and (RightShoulder_2.Dash < 0.5 and flag_25 == nil)) then
									local v_122 = flag_46 and "Left Leg" or "Right Leg"

									for index_19, collection_6 in collectionTable do
										task.spawn(collection_6, Fighter_2, v_122, value_91)
									end
								end
							end

							local v_123 = Waited * 8
							local value_154 = math.min(1, v_123)
							RightShoulder_2.Ahead = RightShoulder_2.Ahead + ((value_91 <= 0.01 and 0 or value_90 / value_91) - RightShoulder_2.Ahead) * value_154
							RightShoulder_2.Across = RightShoulder_2.Across + ((value_91 <= 0.01 and 0 or X_10 / value_91) - RightShoulder_2.Across) * value_154
							local Ahead = RightShoulder_2.Ahead
							local Across = RightShoulder_2.Across
							local LeftRest = RightShoulder_2.LeftRest

							if LeftRest then
								local v_124 = BladeBase.Hands.LeftArm.At ~= nil
							end

							local LeftRest_2

							if BladeBase.Hands.RightArm.At == nil then
								if BladeBase.Hands.LeftArm.At == nil or LeftRest then
									LeftRest_2 = RightShoulder_2.Blend == nil
								else
									LeftRest_2 = LeftRest
								end
							else
								LeftRest_2 = false
							end

							local value_155 = (LeftRest_2 and 1 or 0) - RightShoulder_2.ArmSwing
							local value_156 = Waited * 8
							RightShoulder_2.ArmSwing = RightShoulder_2.ArmSwing + value_155 * math.min(1, value_156)
							local value_157 = (LeftRest and 0 or 1) - RightShoulder_2.LeftFree
							local value_158 = Waited * 8
							RightShoulder_2.LeftFree = RightShoulder_2.LeftFree + value_157 * math.min(1, value_158)
							local ArmSwing = RightShoulder_2.ArmSwing
							local value_159 = ArmSwing * RightShoulder_2.LeftFree
							local value_160

							if Sheathed_2.Sheathed or not (Body.oneHanded(RightShoulder_2.Hands) and Body.isOneHandStyle(Fighter_2)) then
								value_160 = nil
							else
								local v_125 = RightShoulder_2.Hands == "Right" and "LeftArm" or "RightArm"
								value_160 = value_85 or v_125
							end

							local value_161 = ((not value_160 or value_85) and 0 or SwordConfig.TachiOne.FreeSwing) - RightShoulder_2.FreeSwing
							local value_162 = Waited * 8
							RightShoulder_2.FreeSwing = RightShoulder_2.FreeSwing + value_161 * math.min(1, value_162)
							local value_163 = (value_160 and not value_85 and (RightShoulder_2.Hands == "Right" and 1 or -1) or 0) - RightShoulder_2.Stance
							local value_164 = Waited * SwordConfig.TachiOne.Stance.Ease
							RightShoulder_2.Stance = RightShoulder_2.Stance + value_163 * math.min(1, value_164)
							local ArmSwing_2

							if value_160 == "RightArm" then
								ArmSwing_2 = math.max(ArmSwing, RightShoulder_2.FreeSwing)
							else
								ArmSwing_2 = ArmSwing
							end

							if value_160 == "LeftArm" then
								value_159 = math.max(value_159, RightShoulder_2.FreeSwing)
							end

							local Sheathed_6 = Sheathed_2.Sheathed

							if Sheathed_6 then
								local v_126 = Sheathed_2.Draw <= 0
							end

							local v_127

							if LeftRest_2 then
								v_127 = 1
							elseif Sheathed_6 then
								v_127 = ArmAcrossLeft.Held
							else
								v_127 = ArmAcrossLeft.Drawn
							end

							local value_165 = v_127 - RightShoulder_2.RunBody
							local value_166 = Waited * 8
							RightShoulder_2.RunBody = RightShoulder_2.RunBody + value_165 * math.min(1, value_166)
							local value_167 = (Sheathed_6 and 1 or 0) - RightShoulder_2.Carry
							local value_168 = Waited * (Sheathed_6 and 8 or 20)
							RightShoulder_2.Carry = RightShoulder_2.Carry + value_167 * math.min(1, value_168)
							local value_169 = RightShoulder_2.Run * RightShoulder_2.RunBody * (1 - RightShoulder_2.Dash)
							local value_170 = ArmAcrossLeft.DashLean * RightShoulder_2.Dash * RightShoulder_2.RunBody
							BodyMotion.set(Fighter_2, RightShoulder_2.Dash, RightShoulder_2.Run, RightShoulder_2.RunBody, RightShoulder_2.Ahead, RightShoulder_2.Across, RightShoulder_2.Swing, RightShoulder_2.Phase, RightShoulder_2.ArmSwing, RightShoulder_2.ArmSwing * RightShoulder_2.LeftFree)
							local value_171 = RightShoulder_2.RunBody * Life
							local value_172 = RightShoulder_2.Tip * value_171
							local value_173 = RightShoulder_2.Bank * value_171
							local value_174 = ArmAcrossLeft.Bob * RightShoulder_2.SwayBob * value_169
							local value_175 = 2 * RightShoulder_2.Phase
							local cFrame_3 = CFrame.new(value_140, value_174 * (0.5 - math.cos(value_175) * 0.5), 0)
							local value_176 = -ArmAcrossLeft.Lean * value_169 * math.max(Ahead, 0) - value_170 * Ahead + value_172 + value_138
							local value_177 = -(ArmAcrossLeft.SideLean * value_169 + value_170) * Across + value_173 - 0.0075 * value_140 / 0.03
							local value_178 = CFrame.Angles(value_176, -ArmAcrossLeft.Twist * RightShoulder_2.SwayTwist * value_153 * value_169 * Ahead, ArmAcrossLeft.Roll * RightShoulder_2.SwayRoll * value_153 * value_169 + value_177)
							local value_179 = cFrame_3 * cFrame * value_178 * cFrame:Inverse()
							local value_180 = value_179 * (cFrame * CFrame.Angles(value_176, 0, value_177) * cFrame:Inverse()):Inverse()
							local value_181 = cFrame * CFrame.Angles(v_101 - value_89, 0, 0) * cFrame:Inverse()

							if amount_2 > 0 or amount_3 > 0 then
								local value_182 = 0.4363323129985824 * amount_2 + 0.2617993877991494 * amount_4 * amount_3
								value_181 = CFrame.new(0, -1 * amount_2, 0) * cFrame * CFrame.Angles(-value_182, 0, 0) * cFrame:Inverse() * value_181
							end

							local value_183 = value_181 * value_179

							if not Sheathed_2.Dual then
								local identity_3 = CFrame.identity
							end

							local value_184 = value_181 * value_180:Lerp(value_179, RightShoulder_2.Carry)
							local value_185 = value_183 * Katana2_2.Torso
							local value_186 = value_184 * Katana2_2.Katana
							local value_187

							if Katana2_2.Saya then
								value_187 = value_184 * Katana2_2.Saya
							else
								value_187 = nil
							end

							local value_188

							if Katana2_2.Katana2 then
								value_188 = value_184 * Katana2_2.Katana2
							else
								value_188 = nil
							end

							local value_189

							if Katana2_2.Saya2 then
								value_189 = value_184 * Katana2_2.Saya2
							else
								value_189 = nil
							end

							local value_190

							if value_160 == "LeftArm" then
								value_190 = v_153
							elseif value_160 == "RightArm" then
								value_190 = v_152
							else
								value_190 = nil
							end

							if RightShoulder_2.Carry < 0.999 and (value_169 > 0.001 or (math.abs(value_170) > 0.001 or Life > 0.001)) then
								local value_191 = value_185:Inverse()
								local state_table_3 = {
									["roundArm"] = nil,
									["Cloth"] = nil,
									["ArmIn"] = nil,
									["Bank"] = nil,
									["Katana"] = value_186,
									["Saya"] = value_187,
									["Katana2"] = value_188,
									["Saya2"] = value_189
								}

								local function reachFor(value_192: string, value_193: userdata) --[[ Line: 2165 ]]
									--[[
									Upvalues:
										[1] = Katana2_2
										[2] = state_table_3
										[3] = Body
										[4] = value_191
									--]]
									local Forward_4 = Katana2_2.Hands[value_192]
									local value_194

									if Forward_4.On and Forward_4.Local then
										value_194 = state_table_3[Forward_4.On]
									else
										value_194 = nil
									end

									if value_194 == nil then
										return value_193
									end

									local value_195 = Body.reachArm(CFrame.new(), value_192, Forward_4.Point, Forward_4.Slide, Forward_4.Pivot, Forward_4.Stretch, Forward_4.Gap, Forward_4.Forward)
									return Body.reachArm(CFrame.new(), value_192, value_191 * (value_194 * Forward_4.Local), Forward_4.Slide, Forward_4.Pivot, Forward_4.Stretch, Forward_4.Gap, Forward_4.Forward) * value_195:Inverse() * value_193
								end

								local v_152 = reachFor("RightArm", v_152)
								local v_153 = reachFor("LeftArm", v_153)
							end

							if (ArmSwing_2 > 0.01 or value_159 > 0.01) and ArmAcrossLeft.ArmTilt then
								local value_196 = Ahead + (1 - math.abs(Ahead)) * 0.6
								local value_197 = value_153 * RightShoulder_2.Swing * (0.5 + 0.5 * RightShoulder_2.Run) * value_196 * (1 - RightShoulder_2.Dash)

								local function roundArm(delta_2: userdata, value_198: number, value_199: number, value_200: number) --[[ Line: 2194 ]]
									--[[
									Upvalues:
										[1] = RightShoulder_2
										[2] = ArmAcrossLeft
										[3] = value_172
									--]]
									local value_201 = RightShoulder_2.Swing * value_200
									local value_202 = (ArmAcrossLeft.DashArms * RightShoulder_2.Dash - 1.5 * value_172) * value_200
									local value_203 = delta_2.Position + delta_2.UpVector * 0.75
									local value_204

									if value_198 > 0 then
										value_204 = value_198 * ArmAcrossLeft.ArmFront
									else
										value_204 = value_198 * ArmAcrossLeft.ArmBack
									end

									if value_199 < 0 then
										local v_135 = ArmAcrossLeft.ArmTiltLeft
									else
										local v_135 = ArmAcrossLeft.ArmTilt
									end

									local value_205 = v_135 * value_201

									if value_199 < 0 then
										local v_135 = ArmAcrossLeft.ArmAcrossLeft
									else
										local v_135 = ArmAcrossLeft.ArmAcross
									end

									value_201 = value_199 * math.sin(value_205)
									local v_134 = -math.cos(value_205)
									local vector3_4 = Vector3.new(value_201, v_134, 0)
									v_134 = -value_199 * math.sin(v_135)
									value_201 = -math.cos(v_135)
									local v_135 = Vector3.new(v_134, 0, value_201)
									local Unit_10 = (v_135 - vector3_4 * v_135:Dot(vector3_4)).Unit
									local v_136 = vector3_4 * math.cos(value_204) + Unit_10 * math.sin(value_204)
									local value_206 = -delta_2.UpVector
									vector3_4 = value_206:Cross(v_136)

									if vector3_4.Magnitude > 0.00001 then
										local Unit_11 = vector3_4.Unit
										local Magnitude = vector3_4.Magnitude
										vector3_4 = value_206:Dot(v_136)
										local v_137 = CFrame.fromAxisAngle(Unit_11, math.atan2(Magnitude, vector3_4) * value_200)
									else
										local identity_4 = CFrame.identity
									end

									local Magnitude = CFrame.new(value_203) * CFrame.Angles(-value_202, 0, 0) * value_206 * CFrame.new(-value_203) * delta_2
									return CFrame.Angles(0, ArmAcrossLeft.ArmOrbit * value_198 * value_199, 0) * Magnitude
								end

								local v_152 = roundArm(v_152, -value_197 * ArmSwing_2 * (value_160 ~= "RightArm" and 1 or SwordConfig.TachiOne.FreePump), 1, ArmSwing_2)
								local v_153 = roundArm(v_153, value_197 * value_159 * (value_160 ~= "LeftArm" and 1 or SwordConfig.TachiOne.FreePump), -1, value_159)
							elseif ArmSwing_2 > 0.01 or value_159 > 0.01 then
								local function swingArm(delta_3: userdata, value_207: number, value_208: number, value_209: number) --[[ Line: 2223 ]]
									--[[
									Upvalues:
										[1] = ArmAcrossLeft
									--]]
									local value_210 = delta_3.Position + delta_3.UpVector * 0.75

									if value_207 > 0 then
										local value_211 = -ArmAcrossLeft.ArmIn * value_207
									else
										local value_211 = -ArmAcrossLeft.ArmOut * value_207
									end

									local value_212 = value_211 * value_208
									local value_211 = CFrame.new(value_210) * CFrame.Angles(0, ArmAcrossLeft.ArmAround * value_209 * value_208, 0) * CFrame.Angles(value_207, 0, 0) * CFrame.Angles(0, 0, value_212) * CFrame.new(-value_210) * delta_3
									return CFrame.Angles(0, ArmAcrossLeft.ArmOrbit * value_209 * value_208, 0) * value_211
								end

								local value_213 = Ahead + (1 - math.abs(Ahead)) * 0.6
								local value_214 = value_153 * RightShoulder_2.Swing * (0.5 + 0.5 * RightShoulder_2.Run) * value_213 * (1 - RightShoulder_2.Dash)

								local function swing(value_215: number) --[[ Line: 2233 ]]
									--[[
									Upvalues:
										[1] = ArmAcrossLeft
									--]]
									if value_215 > 0 then
										return value_215 * ArmAcrossLeft.ArmFront
									else
										return value_215 * ArmAcrossLeft.ArmBack
									end
								end

								local value_216 = ArmAcrossLeft.DashArms * RightShoulder_2.Dash - 1.5 * value_172
								local value_217 = -value_214 * ArmSwing_2 * (value_160 ~= "RightArm" and 1 or SwordConfig.TachiOne.FreePump)
								local value_218

								if value_217 > 0 then
									value_218 = value_217 * ArmAcrossLeft.ArmFront
								else
									value_218 = value_217 * ArmAcrossLeft.ArmBack
								end

								local value_219 = value_214 * value_159 * (value_160 ~= "LeftArm" and 1 or SwordConfig.TachiOne.FreePump)
								local value_220

								if value_219 > 0 then
									value_220 = value_219 * ArmAcrossLeft.ArmFront
								else
									value_220 = value_219 * ArmAcrossLeft.ArmBack
								end

								local v_152 = swingArm(v_152, value_218 - value_216 * ArmSwing_2, 1, value_218)
								local v_153 = swingArm(v_153, value_220 - value_216 * value_159, -1, value_220)
							end

							if value_139 * ArmSwing > 0.001 then
								local value_221 = 0.035 * RightShoulder_2.Deep * RightShoulder_2.Chest

								local function relax(delta_4: userdata, value_222: string, value_223: number, value_224: number) --[[ Line: 2249 ]]
									--[[
									Upvalues:
										[1] = stateTableState
										[2] = state_table
										[3] = value_221
									--]]
									local value_225 = delta_4.Position + delta_4.UpVector * 0.75
									return CFrame.new(value_225) * CFrame.Angles(stateTableState[value_222] * value_224, 0, (state_table[value_222] + value_221) * value_224 * value_223) * CFrame.new(-value_225) * delta_4
								end

								local v_152 = relax(v_152, "RightArm", 1, value_139 * ArmSwing_2)
								local v_153 = relax(v_153, "LeftArm", -1, value_139 * value_159)
							end

							if amount_3 > 0 then
								local RightArm = Katana2_2.Hands.RightArm

								local function around(value_226: vector, value_227: vector, value_228: number) --[[ Line: 2260 ]]
									--[[
									Upvalues:
										[1] = RightArm
									--]]
									local Unit_12 = value_226 - RightArm.Pivot
									local position_4 = value_227 - RightArm.Pivot
									local Unit_13 = Unit_12:Cross(position_4)

									if Unit_13.Magnitude < 0.0001 or Unit_12.Magnitude < 0.001 then
										return value_226:Lerp(value_227, value_228)
									end

									local value_229 = Unit_12:Dot(position_4)
									local value_230 = math.atan2(Unit_13.Magnitude, value_229)
									value_229 = Unit_12.Magnitude + (position_4.Magnitude - Unit_12.Magnitude) * value_228
									return RightArm.Pivot + CFrame.fromAxisAngle(Unit_13.Unit, value_230 * value_228) * (Unit_12.Unit * value_229)
								end

								local v_144 = RightArm.Pivot + Vector3.new(0.3, 1.9, 0.35)
								local v_145 = value_185:Inverse() * Vector3.new(0.9, -2.75, -2)
								local v_146 = around(RightArm.Point, around(v_144, v_145, amount_4), amount_3)
								local cFrame_4 = CFrame.new()
								local v_147 = math.max(RightArm.Slide, 0.4)
								local v_148 = Body.reachArm(cFrame_4, "RightArm", v_146, v_147, RightArm.Pivot, math.max(RightArm.Stretch, 0.4), RightArm.Gap, RightArm.Forward)
								local v_149 = amount_3 * 4
								local v_152 = v_152:Lerp(v_148, (math.min(v_149, 1)))
							end

							if value_190 and (value_187 and Katana2_2.Saya) then
								local value_231

								if value_160 == "LeftArm" then
									value_231 = v_153
								else
									value_231 = v_152
								end

								value_187 = value_185 * value_231 * (Katana2_2.Torso * value_190):Inverse() * Katana2_2.Saya
							end

							local value_232, v_151 = ShamisenPose.step(Fighter_2, Waited)

							if v_151 and value_232 > 0 then
								local cFrame_5 = CFrame.new(0, -Shamisen.Kneel.Drop * value_232, 0)
								value_185 = cFrame_5 * value_185
								value_186 = cFrame_5 * value_186

								if value_187 then
									value_187 = cFrame_5 * value_187
								else
									value_187 = nil
								end

								if value_188 then
									value_188 = cFrame_5 * value_188
								else
									value_188 = nil
								end

								if value_189 then
									value_189 = cFrame_5 * value_189
								else
									value_189 = nil
								end

								local v_152 = v_152:Lerp(v_151.Right, value_232)
								local v_153 = v_153:Lerp(v_151.Left, value_232)
								local Head = Shamisen.Hold.Head
								local v_154 = CFrame.Angles(Head.X * value_232, Head.Y * value_232, 0)
							end

							RightShoulder_2.RootJoint.C0 = value_185
							local Rotation_2 = (Katana2_2.Torso * Katana2_2.Neck).Rotation
							local value_233 = CFrame.identity:Lerp(Rotation_2:Inverse() * value_178:Inverse() * Rotation_2, 1)
							RightShoulder_2.Neck.C0 = Katana2_2.Neck * cFrame_2 * value_233 * CFrame.Angles(0, RightShoulder_2.HeadYaw, 0) * CFrame.identity * cFrame_2:Inverse()
							RightShoulder_2.RightShoulder.C0 = Katana2_2.Right
							RightShoulder_2.LeftShoulder.C0 = Katana2_2.Left
							RightShoulder_2.KatanaGrip.C0 = value_186

							if RightShoulder_2.SayaGrip and value_187 then
								RightShoulder_2.SayaGrip.C0 = value_187
							end

							if RightShoulder_2.SayaGone then
								hideSaya(RightShoulder_2, Fighter_2, KatanaParts)
							end

							if KatanaParts and value_188 then
								KatanaParts.KatanaGrip.C0 = value_188

								if KatanaParts.SayaGrip and value_189 then
									KatanaParts.SayaGrip.C0 = value_189
								end
							end

							RightShoulder_2.Written = Katana2_2
							local value_234 = value_185:Inverse()

							if Sheathed_2.Sheathed and Sheathed_2.Draw <= 0 then
								RightShoulder_2.LastStance = flag_32 or "Side"
							end

							local Cloth = BladeBase.Cloth

							if Cloth and (flag_33 > 0 or entry_6 ~= nil) then
								local Cloth_2 = RightShoulder_2.Cloth

								if Cloth_2 == nil then
									local WipeCloth = Instance.new("Part")
									WipeCloth.Name = "WipeCloth"
									WipeCloth.Size = Vector3.new(0.34, 0.07, 0.26)
									WipeCloth.Color = color
									WipeCloth.Material = Enum.Material.Fabric
									WipeCloth.Anchored = true
									WipeCloth.CanCollide = false
									WipeCloth.CanQuery = false
									WipeCloth.CanTouch = false
									WipeCloth.CastShadow = false
									WipeCloth.Parent = Blood.folder()
									RightShoulder_2.Cloth = WipeCloth
								end

								Cloth_2.Transparency = 0
								RightShoulder_2.ClothUp = true

								if flag_29 == nil and not flag_28 then
									Cloth_2.Size = BladeBase.ClothBoth and Vector3.new(0.34, 0.14, 0.24) or Vector3.new(0.34, 0.07, 0.26)
									Cloth_2.Color = color
									Cloth_2.Material = Enum.Material.Fabric
									Cloth_2.Reflectance = 0
								else
									Cloth_2.Size = Vector3.new(0.26, 0.17, 0.2)
									Cloth_2.Color = Ghost.Wax.Lump
									Cloth_2.Material = Enum.Material.SmoothPlastic
									Cloth_2.Reflectance = 0.12
								end

								Cloth_2.CFrame = RightShoulder_2.Root.CFrame * Cloth

								if RightShoulder_2.LastWipe <= 1 and flag_33 > 1 or RightShoulder_2.LastWipe <= 3 and (flag_33 > 3 and not Sheathed_2.WipeBoth) then
									local position_5 = Cloth_2.Position

									for index_20, collection_7 in collectionData do
										task.spawn(collection_7, Fighter_2, "Wipe", position_5)
									end
								end

								if flag_33 > 1 and flag_33 <= 2 or flag_33 > 3 and flag_33 <= 4 then
									local v_155 = RightShoulder_2.Root.CFrame:VectorToWorldSpace(BladeBase.Grip.ZVector).Y >= 0 and 1 or -1
									BladeBlood.wipe(Fighter_2, v_155, Body.wipeAlong(flag_33))

									if Sheathed_2.WipeBoth then
										BladeBlood.wipe(Fighter_2, -v_155, Body.wipeAlong(flag_33))
									end
								end
							elseif RightShoulder_2.Cloth and RightShoulder_2.ClothUp then
								RightShoulder_2.ClothUp = false
								RightShoulder_2.Cloth.Transparency = 1
							end

							if (Sheathed_2.Dual or Sheathed_2.OneHand) and (RightShoulder_2.LastWipe < 2.8 and (flag_33 >= 2.8 and not Invisible.hides(Fighter_2))) then
								if BladeBlood.has(Fighter_2) then
									local entry_7 = BladeBlood.colours(Fighter_2)
									local v_156 = SwordConfig.Dual.Flick.Cross
									local Rest = SwordConfig.Dual.Flick.Rest

									if not Sheathed_2.Dual then
										v_156 = SwordConfig.Iai.Flick.Top
										Rest = SwordConfig.Iai.Flick.Rest
									end

									local v_157 = math.rad(Rest.Yaw)
									local value_235 = Body.bladeDirection(v_157, (math.rad(Rest.Pitch)))
									local value_236 = math.rad(v_156.Yaw)
									local X_12 = value_235 - Body.bladeDirection(value_236, (math.rad(v_156.Pitch)))
									local collection_8 = {
										{ BladeBase.BladeBase, BladeBase.BladeTip, X_12 }
									}

									if BladeBase.Second then
										local v_158 = {}
										local BladeBase_2 = BladeBase.Second.BladeBase
										local BladeTip = BladeBase.Second.BladeTip
										local v_159 = -X_12.X
										local Y_4 = X_12.Y
										local Z_2 = X_12.Z
										__set_list(v_158, 1, {BladeBase_2, BladeTip, (Vector3.new(v_159, Y_4, Z_2))})
										table.insert(collection_8, v_158)
									end

									for index_21, collection_9 in collection_8 do
										local v_160 = RightShoulder_2.Root.CFrame:VectorToWorldSpace(collection_9[3])

										for index_22, collection_10 in collection do
											local Glow = entry_7[math.random(1, #entry_7)]
											local state_table_4

											if Glow.Color == SwordConfig.Blood.Color and not Glow.Glow then
												state_table_4 = nil
											else
												state_table_4 = {
													["Pitch"] = nil,
													["ceil"] = nil,
													["Free"] = nil,
													["timing"] = nil,
													["motionOn"] = nil,
													["Color"] = Glow.Color,
													["PoolColor"] = Glow.Color:Lerp(Color3.new(0, 0, 0), 0.3)
												}
												local material

												if Glow.Glow then
													material = Enum.Material.Neon
												else
													material = nil
												end

												state_table_4.Material = material
												local material_2

												if Glow.Glow then
													material_2 = Enum.Material.Neon
												else
													material_2 = nil
												end

												state_table_4.PoolMaterial = material_2
												state_table_4.IsBlood = Glow.Glow
											end

											Blood.spray(RightShoulder_2.Root.CFrame * collection_9[1]:Lerp(collection_9[2], collection_10), v_160, 3, 24 * collection_10, state_table_4)
										end
									end
								end

								BladeBlood.clear(Fighter_2)
								local v_161 = RightShoulder_2.Root.CFrame * BladeBase.BladeTip

								for index_23, collection_11 in collectionData do
									task.spawn(collection_11, Fighter_2, "Wipe", v_161)
								end
							end

							RightShoulder_2.LastWipe = flag_33
							local value_237 = value_153 * RightShoulder_2.Swing

							local function legAngle(value_238: number, value_239: number) --[[ Line: 2455 ]]
								--[[
								Upvalues:
									[1] = ArmAcrossLeft
									[2] = RightShoulder_2
								--]]
								local value_240

								if value_238 > 0 then
									value_240 = value_238 * ArmAcrossLeft.LegFront
								else
									value_240 = value_238 * ArmAcrossLeft.LegBack
								end

								return value_240 * (1 - RightShoulder_2.Dash) + value_239 * RightShoulder_2.Dash
							end

							local value_241

							if value_237 > 0 then
								value_241 = value_237 * ArmAcrossLeft.LegFront
							else
								value_241 = value_237 * ArmAcrossLeft.LegBack
							end

							local value_242 = value_241 * (1 - RightShoulder_2.Dash) + ArmAcrossLeft.DashFront * RightShoulder_2.Dash
							local value_243 = -value_237
							local value_244 = -ArmAcrossLeft.DashBack
							local value_245

							if value_243 > 0 then
								value_245 = value_243 * ArmAcrossLeft.LegFront
							else
								value_245 = value_243 * ArmAcrossLeft.LegBack
							end

							local value_246 = value_245 * (1 - RightShoulder_2.Dash) + value_244 * RightShoulder_2.Dash
							local value_247 = value_153 * RightShoulder_2.TurnStep
							local value_248

							if value_247 > 0 then
								value_248 = value_247 * ArmAcrossLeft.LegFront
							else
								value_248 = value_247 * ArmAcrossLeft.LegBack
							end

							local value_249 = value_248 * (1 - RightShoulder_2.Dash) + 0 * RightShoulder_2.Dash
							local value_250 = -value_247
							local value_251

							if value_250 > 0 then
								value_251 = value_250 * ArmAcrossLeft.LegFront
							else
								value_251 = value_250 * ArmAcrossLeft.LegBack
							end

							local value_252 = value_251 * (1 - RightShoulder_2.Dash) + 0 * RightShoulder_2.Dash
							local value_253 = value_172 * 0.5
							local value_254 = value_173 * 0.5
							local v_162 = value_140 / 2
							local value_255 = math.clamp(v_162, -1, 1)
							local value_256 = value_254 - math.asin(value_255)
							local value_257 = 0.07853981633974483 * value_139
							local value_258 = RightShoulder_2.Stance * SwordConfig.TachiOne.Stance.Legs * (1 - RightShoulder_2.Run * math.clamp(Ahead, 0, 1))
							local value_259 = RightShoulder_2.Stance * SwordConfig.TachiOne.Stance.Feet * (1 - RightShoulder_2.Swing) * (1 - RightShoulder_2.Swing) * (1 - RightShoulder_2.Dash)
							local value_260 = math.cos(value_258)
							local value_261 = math.sin(value_258)

							local function inHips(value_262: number, value_263: number, value_264: number, value_265: number) --[[ Line: 2487 ]]
								--[[
								Upvalues:
									[1] = value_260
									[2] = value_261
								--]]
								return { value_262 * value_260 - value_263 * value_261 + value_264, value_263 * value_260 + value_262 * value_261 + value_265 }
							end

							local state_table_5 = {
								["Drop"] = nil,
								["Head"] = nil
							}
							local value_266 = value_242 * Ahead + value_249 + value_253
							local value_267 = value_242 * Across * 0.5 + value_256
							state_table_5.RightLeg = { value_266 * value_260 - value_267 * value_261 + value_259, value_267 * value_260 + value_266 * value_261 + value_257 }
							local value_268 = value_246 * Ahead + value_252 + value_253
							local value_269 = value_246 * Across * 0.5 + value_256
							local value_270 = -value_259
							local value_271 = -value_257
							state_table_5.LeftLeg = { value_268 * value_260 - value_269 * value_261 + value_270, value_269 * value_260 + value_268 * value_261 + value_271 }
							local Lunge = RightShoulder_2.Lunge

							if Lunge > 0 then
								local value_272

								if RightShoulder_2.Mirror then
									value_272 = -capturedVar_u_3
								else
									value_272 = capturedVar_u_3
								end

								state_table_5.RightLeg = { state_table_5.RightLeg[1] * (1 - Lunge) + value_272 * Lunge, state_table_5.RightLeg[2] * (1 - Lunge) }
								state_table_5.LeftLeg = { state_table_5.LeftLeg[1] * (1 - Lunge) - value_272 * Lunge, state_table_5.LeftLeg[2] * (1 - Lunge) }
							end

							if flag_43 then
								for index_24, state_table_6 in state_table_5 do
									local value_273

									if index_24 == flag_43 then
										value_273 = v_99
									else
										value_273 = -v_100 * 0.15
									end

									state_table_5[index_24] = { state_table_6[1] * (1 - v_100) + value_273, state_table_6[2] * (1 - v_100) }
								end
							end

							if amount_2 > 0 then
								for index_25, state_table_7 in state_table_5 do
									local value_274 = index_25 == "LeftLeg" and 1.0471975511965976 or -1.0471975511965976
									state_table_5[index_25] = { state_table_7[1] * (1 - amount_2) + value_274 * amount_2, state_table_7[2] * (1 - amount_2) }
								end
							end

							local Kneel = Shamisen.Kneel

							if value_232 > 0 then
								for index_26, state_table_8 in state_table_5 do
									state_table_5[index_26] = { state_table_8[1] * (1 - value_232) + Kneel.Forward * value_232, state_table_8[2] * (1 - value_232) }
								end
							end

							local Lunge_2 = SwordConfig.Iai.Lunge
							local cFrame_6 = CFrame.new(0, -1 * amount_2 - Lunge_2.Drop * Lunge - Kneel.LegDrop * value_232, -Lunge_2.Forward * Lunge + Kneel.Back * value_232)
							RightShoulder_2.RightHip.C0 = value_234 * cFrame_3 * cFrame_6 * CFrame.Angles(0, value_258 * (1 - (v_100 or 0)), 0) * Body.leg("RightLeg", state_table_5.RightLeg[1], state_table_5.RightLeg[2])
							RightShoulder_2.LeftHip.C0 = value_234 * cFrame_3 * cFrame_6 * CFrame.Angles(0, value_258 * (1 - (v_100 or 0)), 0) * Body.leg("LeftLeg", state_table_5.LeftLeg[1], state_table_5.LeftLeg[2])
							local v_163 = not RightShoulder_2.KatanaGrip.Enabled
							local flag_47 = not BladeBase.HasSword

							if flag_47 then
								flag_47 = not v_163
							end

							if flag_47 ~= RightShoulder_2.SwordHidden then
								RightShoulder_2.SwordHidden = flag_47
								local KatanaPartsTable = RightShoulder_2.KatanaParts

								for index_27 = #KatanaPartsTable, 1, -1 do
									if KatanaPartsTable[index_27].Parent == nil then
										table.remove(KatanaPartsTable, index_27)
									else
										KatanaPartsTable[index_27].LocalTransparencyModifier = flag_47 and 1 or 0
									end
								end
							end

							local flag_48 = not v_163 and (not flag_47 and BladeBase.Sheathed)

							if flag_48 then
								flag_48 = Sheathed_2.Draw <= 0
							end

							local flag_49 = flag_48 and 1 or 0
							local LocalTransparencyModifier = RightShoulder_2.BladeParts[1]

							if flag_49 ~= RightShoulder_2.BladeWant or (LocalTransparencyModifier == nil or (LocalTransparencyModifier.Parent == nil or LocalTransparencyModifier.LocalTransparencyModifier ~= flag_49)) then
								RightShoulder_2.BladeWant = flag_49

								for index_28 = #v_56, 1, -1 do
									local Parent_3 = v_56[index_28]

									if Parent_3.Parent == nil then
										table.remove(v_56, index_28)
									else
										Parent_3.LocalTransparencyModifier = flag_49
									end
								end
							end

							if KatanaParts then
								local v_164 = not KatanaParts.KatanaGrip.Enabled
								local flag_50 = BladeBase.Second ~= nil and not BladeBase.Second.HasSword

								if flag_50 then
									flag_50 = not v_164
								end

								if flag_50 ~= KatanaParts.Hidden then
									KatanaParts.Hidden = flag_50
									setShown(KatanaParts.KatanaParts, flag_50 and 1 or 0)
								end

								local flag_51 = (v_164 or not flag_50 and (not BladeBase.Sheathed or Sheathed_2.Draw > 0)) and 0 or 1
								local LocalTransparencyModifier_2 = KatanaParts.BladeParts[1]

								if flag_51 ~= KatanaParts.BladeWant or (LocalTransparencyModifier_2 == nil or (LocalTransparencyModifier_2.Parent == nil or LocalTransparencyModifier_2.LocalTransparencyModifier ~= flag_51)) then
									KatanaParts.BladeWant = flag_51
									setShown(KatanaParts.BladeParts, flag_51)
								end
							end
						else
							local Magnitude_2 = (RightShoulder_2.Root.Position - position_3).Magnitude
							local amount_11

							if Magnitude_2 > 90 and not onScreen(v_67, RightShoulder_2.Root.Position) then
								amount_11 = (1 / 0)
							elseif Magnitude_2 <= 40 or (Fighter_2 == param_2() or Fighter_2:GetAttribute("LockedOnto") == localPlayer.UserId) then
								amount_11 = 1
							elseif Magnitude_2 > 140 then
								amount_11 = entry[3]
							elseif Magnitude_2 > 70 then
								amount_11 = entry[2]
							else
								amount_11 = entry[1]
							end

							if RightShoulder_2.Frames >= amount_11 then
							end
						end
					end
				end
			end
		end
	end
end
setStyleTable.update = update

local function styleName() --[[ Line: 2594 ]]
	--[[
	Upvalues:
		[1] = flag
	--]]
	return flag
end
setStyleTable.styleName = styleName

local function setStyle(self_10: string) --[[ Line: 2598 ]]
	--[[
	Upvalues:
		[1] = config
		[2] = flag
	--]]
	if config[self_10] == nil then
		return false
	end

	flag = self_10
	return true
end
setStyleTable.setStyle = setStyle

local function isLively() --[[ Line: 2607 ]]
	--[[
	Upvalues:
		[1] = param
	--]]
	return param
end
setStyleTable.isLively = isLively

local function setLively(self_11: boolean) --[[ Line: 2611 ]]
	--[[
	Upvalues:
		[1] = param
	--]]
	param = self_11
end
setStyleTable.setLively = setLively

if RunService:IsStudio() then
	local StudioRunInput = Instance.new("BindableFunction")
	StudioRunInput.Name = "StudioRunInput"

	local function getFlag(self_12, flag_52) --[[ Line: 2623 ]]
		--[[
		Upvalues:
			[1] = param
			[2] = setStyleTable
			[3] = flag
		--]]
		if self_12 == "Lively" then
			if flag_52 ~= nil then
				param = flag_52 ~= false
			end

			return param and "Lively on" or "Lively off"
		else
			if type(self_12) == "string" and self_12 ~= "State" then
				setStyleTable.setStyle(self_12)
			end

			return flag
		end
	end
	StudioRunInput.OnInvoke = getFlag

	StudioRunInput.Parent = ReplicatedStorage
end

return setStyleTable
