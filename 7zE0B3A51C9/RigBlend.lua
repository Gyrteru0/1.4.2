-- [[ game.StarterPlayer.StarterPlayerScripts.Client.RigBlend ]]
-- Decompiled with x2125.xyz
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Body = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("Body"))
local v_1 = {}

local function turnTowards(param: vector, param_2: vector, value: number) --[[ Line: 73 ]]
	local value_2 = param:Dot(param_2)
	local Unit = math.clamp(value_2, -1, 1)
	value_2 = math.acos(Unit)

	if value_2 < 0.0001 then
		return param
	end

	Unit = param:Cross(param_2)

	if Unit.Magnitude < 1e-6 then
		local position = param:Cross(Vector3.new(0, 1, 0))
		local position_2 = position.Magnitude < 1e-6 and Vector3.new(1, 0, 0) or position
	end

	return CFrame.fromAxisAngle(Unit.Unit, value_2 * value):VectorToWorldSpace(param)
end

local state_table = {
	["VectorToWorldSpace"] = -(math.pi / 2),
	["wrap"] = (math.pi / 2)
}

local function wrap(value_3: number) --[[ Line: 93 ]]
	return (value_3 + math.pi) % (math.pi * 2) - math.pi
end

local function swing(X: vector, X_2: vector, value_4: number, value_5: string) --[[ Line: 101 ]]
	--[[
	Upvalues:
		[1] = turnTowards
		[2] = state_table
	--]]
	local Y = X.Y

	if math.abs(Y) <= 0.9 then
		Y = X_2.Y

		if math.abs(Y) <= 0.9 then
			local v_2 = -X.Z
			local value_6 = math.atan2(X.X, v_2)
			local v_3 = math.clamp(X.Y, -1, 1)
			local value_7 = math.asin(v_3)
			local v_4 = -X_2.Z
			local value_8 = math.atan2(X_2.X, v_4)
			local value_9 = math.clamp(X_2.Y, -1, 1)
			local value_10 = math.asin(value_9)
			value_9 = (value_8 - value_6 + math.pi) % (math.pi * 2) - math.pi
			value_8 = (state_table[value_5] - value_6 + math.pi) % (math.pi * 2) - math.pi

			if value_9 > 0 and (value_8 > 0 and value_8 < value_9) or value_9 < 0 and (value_8 < 0 and value_9 < value_8) then
				if value_9 > 0 then
					value_9 = value_9 - (math.pi * 2)
				else
					value_9 = value_9 + (math.pi * 2)
				end
			end

			value_8 = value_6 + value_9 * value_4
			value_6 = value_7 + (value_10 - value_7) * value_4
			value_10 = math.sin(value_8) * math.cos(value_6)
			value_7 = math.sin(value_6)
			value_9 = -math.cos(value_8) * math.cos(value_6)
			return Vector3.new(value_10, value_7, value_9)
		end
	end

	return turnTowards(X, X_2, value_4)
end

local function round(value_11: vector, value_12: vector, value_13: vector, value_14: vector, value_15: number, value_16: string) --[[ Line: 120 ]]
	--[[
	Upvalues:
		[1] = swing
		[2] = Body
	--]]
	local Unit_2 = value_11 - value_12
	local Unit_3 = value_13 - value_14
	local value_17 = value_12:Lerp(value_14, value_15)
	local v_5

	if Unit_2.Magnitude < 0.001 or Unit_3.Magnitude < 0.001 then
		v_5 = value_11:Lerp(value_13, value_15)
	else
		local value_18 = Unit_2.Magnitude + (Unit_3.Magnitude - Unit_2.Magnitude) * value_15
		v_5 = value_17 + swing(Unit_2.Unit, Unit_3.Unit, value_15, value_16) * value_18
	end

	local value_18 = Body.forearmDepth(value_12, value_11) * (1 - value_15) + Body.forearmDepth(value_14, value_13) * value_15
	return Body.clearOfBody(value_17, v_5, value_18)
end

local function turnArm(gui: userdata, gui_2: userdata, value_19: number) --[[ Line: 136 ]]
	local value_20 = gui.Position + gui.UpVector * 0.75
	local value_21 = gui_2.Position + gui_2.UpVector * 0.75
	local UpVector = gui.Rotation:Lerp(gui_2.Rotation, value_19)
	return UpVector + (value_20:Lerp(value_21, value_19) - UpVector.UpVector * 0.75)
end

local SwordConfig = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("SwordConfig"))
local value_22 = Body.HANDLE_OFFSET:Inverse()
local GuardOffset = SwordConfig.Blade.GuardOffset
local collection = {
	0.3,
	0.9,
	1.5,
	2.1,
	2.7
}
local cFrame = CFrame.new(0, -2, 0)

local function depthIn(X_3: vector, X_4: vector) --[[ Line: 155 ]]
	local v_6 = X_4.X - math.abs(X_3.X)
	local v_7 = X_4.Y - math.abs(X_3.Y)
	local v_8 = X_4.Z - math.abs(X_3.Z)
	local v_9 = math.min(v_6, v_7, v_8)
	return math.max(v_9, 0)
end

local function bladeDepth(value_23: userdata, value_24: userdata) --[[ Line: 158 ]]
	--[[
	Upvalues:
		[1] = value_22
		[2] = GuardOffset
		[3] = collection
		[4] = Body
		[5] = cFrame
	--]]
	local UpVector_2 = value_23 * value_22
	local value_25 = UpVector_2.Position + UpVector_2.UpVector * GuardOffset

	for index, collection_2 in collection do
		local X_5 = value_25 + v_28 * collection_2
		local v_10 = 1 - math.abs(X_5.X)
		local v_11 = 1 - math.abs(X_5.Y)
		local v_12 = 0.5 - math.abs(X_5.Z)
		local X_6 = math.min(v_10, v_11, v_12)
		v_12 = math.max(X_6, 0)
		X_6 = X_5 - Body.HEAD_OFFSET
		local v_13 = Body.HEAD_HALF
		local v_14 = v_13.X - math.abs(X_6.X)
		local v_15 = v_13.Y - math.abs(X_6.Y)
		local Z = v_13.Z
		v_13 = X_6.Z
		X_6 = Z - math.abs(v_13)
		local X_7 = math.min(v_14, v_15, X_6)
		v_15 = math.max(X_7, 0)
		X_7 = cFrame:PointToObjectSpace(value_24 * X_5)
		v_14 = 1 - math.abs(X_7.X)
		X_6 = 1 - math.abs(X_7.Y)
		local Z_2 = X_7.Z
		X_7 = 0.5 - math.abs(Z_2)
		local v_16 = math.min(v_14, X_6, X_7)
		v_14 = math.max(v_16, 0)
		UpVector_2 = math.max(UpVector_2, v_12, v_15, v_14)
	end

	return 0
end

local function yawOf(X_8: vector) --[[ Line: 171 ]]
	local v_17 = -X_8.Z
	return math.atan2(X_8.X, v_17)
end

local function pitchOf(Y_2: vector) --[[ Line: 174 ]]
	local v_18 = math.clamp(Y_2.Y, -1, 1)
	return math.asin(v_18)
end

local function direction(value_26: number, value_27: number) --[[ Line: 177 ]]
	local v_19 = math.sin(value_26) * math.cos(value_27)
	local v_20 = math.sin(value_27)
	local v_21 = -math.cos(value_26) * math.cos(value_27)
	return Vector3.new(v_19, v_20, v_21)
end

local function between(param_3: vector, param_4: vector) --[[ Line: 182 ]]
	local Unit_4 = param_3:Cross(param_4)

	if Unit_4.Magnitude < 1e-6 then
		return CFrame.new()
	end

	local Unit_5 = Unit_4.Unit
	Unit_4 = param_3:Dot(param_4)
	local v_22 = math.clamp(Unit_4, -1, 1)
	return CFrame.fromAxisAngle(Unit_5, (math.acos(v_22)))
end

local function aroundTurn(UpVector_3: userdata, RightVector: userdata, value_28: number, value_29: number) --[[ Line: 195 ]]
	--[[
	Upvalues:
		[1] = between
	--]]
	local UpVector_4 = UpVector_3.UpVector
	local v_23 = -UpVector_4.Z
	local value_30 = math.atan2(UpVector_4.X, v_23)
	local v_24 = math.clamp(UpVector_3.UpVector.Y, -1, 1)
	local value_31 = math.asin(v_24)
	local v_25 = math.clamp(RightVector.UpVector.Y, -1, 1)
	local value_32 = math.asin(v_25)

	local function turned(value_33: number) --[[ Line: 198 ]]
		--[[
		Upvalues:
			[1] = value_28
			[2] = UpVector_3
			[3] = between
			[4] = value_30
			[5] = value_31
			[6] = value_32
		--]]
		local UpVector_5 = CFrame.fromAxisAngle(Vector3.new(0, 1, 0), -value_28 * value_33) * UpVector_3
		local value_34 = value_30 + value_28 * value_33
		local value_35 = value_31 + (value_32 - value_31) * value_33
		local value_36 = math.sin(value_34) * math.cos(value_35)
		local value_37 = math.sin(value_35)
		local value_38 = -math.cos(value_34) * math.cos(value_35)
		return between(UpVector_5.UpVector, (Vector3.new(value_36, value_37, value_38))) * UpVector_5
	end

	local UpVector_6 = CFrame.fromAxisAngle(Vector3.new(0, 1, 0), -value_28 * 1) * UpVector_3
	local value_39 = value_30 + value_28 * 1
	local value_40 = value_31 + (value_32 - value_31) * 1
	local value_41 = math.sin(value_39) * math.cos(value_40)
	local value_42 = math.sin(value_40)
	local value_43 = -math.cos(value_39) * math.cos(value_40)
	local RightVector_2 = between(UpVector_6.UpVector, (Vector3.new(value_41, value_42, value_43))) * UpVector_6
	local v_26 = RightVector_2.RightVector:Cross(RightVector.RightVector):Dot(RightVector.UpVector)
	local v_27 = RightVector_2.RightVector:Dot(RightVector.RightVector)
	local value_44 = math.atan2(v_26, v_27)
	local UpVector_7 = CFrame.fromAxisAngle(Vector3.new(0, 1, 0), -value_28 * value_29) * UpVector_3
	local value_45 = value_30 + value_28 * value_29
	local value_46 = value_31 + (value_32 - value_31) * value_29
	local value_47 = math.sin(value_45) * math.cos(value_46)
	local value_48 = math.sin(value_46)
	local value_49 = -math.cos(value_45) * math.cos(value_46)
	local UpVector_8 = between(UpVector_7.UpVector, (Vector3.new(value_47, value_48, value_49))) * UpVector_7
	return CFrame.fromAxisAngle(UpVector_8.UpVector, value_44 * value_29) * UpVector_8
end

local collectionTable = {
	0.16666666666666666,
	0.3333333333333333,
	0.5,
	0.6666666666666666,
	0.8333333333333334
}
local entry = setmetatable({}, {
	["RightVector"] = "k"
})

local function goals(self, param_5: boolean) --[[ Line: 224 ]]
	--[[
	Upvalues:
		[1] = Body
	--]]
	local value_50 = self.Torso:Inverse()
	local capturedVar_u_28 = self.Grip * Body.HANDLE_OFFSET
	local Second = self.Second
	local flag

	if Second then
		flag = Second.Grip * Body.HANDLE_OFFSET
	else
		flag = nil
	end

	local function hand(Forward, value_51: userdata) --[[ Line: 230 ]]
		--[[
		Upvalues:
			[1] = capturedVar_u_28
			[2] = capturedVar_u_55
			[3] = flag
			[4] = value_50
		--]]
		if Forward.At and Forward.On == "Katana" then
			local v_31 = capturedVar_u_28:PointToObjectSpace(Forward.At)
			local text = "Katana"
		elseif Forward.At and Forward.On == "Saya" then
			local v_31 = capturedVar_u_55:PointToObjectSpace(Forward.At)
			local text = "Saya"
		elseif Forward.At and (Forward.On == "Katana2" and flag) then
			local v_31 = flag:PointToObjectSpace(Forward.At)
			local text = "Katana2"
		end

		local v_32

		if Forward.At then
			v_32 = value_50 * Forward.At
		else
			v_32 = value_50 * value_51 * Vector3.new(0, -1, 0)
		end

		return {
			["Dot"] = nil,
			["CFrame"] = nil,
			["fromAxisAngle"] = nil,
			["Unit"] = nil,
			["VectorToWorldSpace"] = nil,
			["turnTowards"] = nil,
			["wrap"] = nil,
			["Y"] = nil,
			["On"] = nil,
			["Local"] = nil,
			["Point"] = v_32,
			["Pivot"] = Forward.Pivot,
			["Stretch"] = Forward.Stretch,
			["Slide"] = Forward.Slide,
			["Gap"] = Forward.Gap,
			["Forward"] = Forward.Forward
		}
	end

	local stateTableState = {
		nil,
		["Magnitude"] = nil,
		["CFrame"] = nil,
		["fromAxisAngle"] = nil,
		["Unit"] = nil,
		["acos"] = nil,
		["VectorToWorldSpace"] = nil,
		["turnTowards"] = nil,
		["wrap"] = nil,
		["Y"] = nil,
		["abs"] = nil,
		["Torso"] = self.Torso,
		["Neck"] = value_50 * self.Head,
		["Right"] = value_50 * self.RightArm,
		["Left"] = value_50 * self.LeftArm,
		["Katana"] = capturedVar_u_28,
		["Saya"] = self.Saya,
		["InSaya"] = param_5,
		["Sheathed"] = self.Sheathed == true,
		["Katana2"] = flag
	}
	local Saya

	if Second then
		Saya = Second.Saya
	else
		Saya = nil
	end

	stateTableState.Saya2 = Saya
	stateTableState.Hands = {
		["atan2"] = nil,
		["asin"] = nil,
		["RightArm"] = hand(self.Hands.RightArm, self.RightArm),
		["LeftArm"] = hand(self.Hands.LeftArm, self.LeftArm)
	}
	return stateTableState
end
v_1.goals = goals

local function reach(param_6: string, Forward_2, gui_3: userdata, Forward_3, gui_4: userdata, entityState, value_52: number) --[[ Line: 259 ]]
	--[[
	Upvalues:
		[1] = round
		[2] = Body
	--]]
	local v_33 = Forward_2.Pivot:Lerp(Forward_3.Pivot, value_52)
	local v_34 = Forward_2.Slide + (Forward_3.Slide - Forward_2.Slide) * value_52
	local v_35 = Forward_2.Gap + (Forward_3.Gap - Forward_2.Gap) * value_52
	local v_36 = Forward_2.Stretch + (Forward_3.Stretch - Forward_2.Stretch) * value_52
	local v_37, v_38

	if Forward_2.On and Forward_2.On == Forward_3.On then
		local Local = Forward_2.Local:Lerp(Forward_3.Local, value_52)
		v_37 = entityState[Forward_2.On] * Local
	else
		local Point

		if not (Forward_2.On or Forward_3.On) then
			local value_53 = gui_3.Position + gui_3.UpVector * 0.75
			local value_54 = gui_4.Position + gui_4.UpVector * 0.75
			Point = gui_3.Rotation:Lerp(gui_4.Rotation, value_52)
			v_38 = Point + (value_53:Lerp(value_54, value_52) - Point.UpVector * 0.75)
			return v_38, {
				["Cross"] = nil,
				["Magnitude"] = nil,
				["CFrame"] = nil,
				nil,
				["acos"] = nil,
				["math"] = nil,
				["clamp"] = 0,
				["abs"] = nil,
				["Point"] = v_38 * Vector3.new(0, -1, 0),
				["Pivot"] = v_33,
				["Stretch"] = v_36,
				["Slide"] = v_34,
				["Forward"] = Forward_3.Forward
			}
		end

		if Forward_2.On then
			v_38 = entityState[Forward_2.On] * Forward_2.Local
		else
			v_38 = Forward_2.Point
		end

		if Forward_3.On then
			Point = entityState[Forward_3.On] * Forward_3.Local
		else
			Point = Forward_3.Point
		end

		v_37 = round(v_38, Forward_2.Pivot, Point, Forward_3.Pivot, value_52, param_6)

		if value_52 >= 1 then
			local On = Forward_3.On
			local Local = Forward_3.Local
		end
	end

	if Forward_3.Forward == nil then
		v_38 = Forward_2.Forward
	else
		v_38 = Forward_3.Forward
	end

	return Body.reachArm(CFrame.new(), param_6, v_37, v_34, v_33, v_36, v_35, v_38), {
		["Cross"] = nil,
		["Magnitude"] = nil,
		["CFrame"] = nil,
		nil,
		["acos"] = nil,
		["math"] = nil,
		["clamp"] = nil,
		["abs"] = nil,
		["On"] = nil,
		["Local"] = nil,
		["Point"] = v_37,
		["Pivot"] = v_33,
		["Stretch"] = v_36,
		["Slide"] = v_34,
		["Gap"] = v_35,
		["Forward"] = v_38
	}
end

local function blend(self_2, Sheathed, value_55: number) --[[ Line: 291 ]]
	--[[
	Upvalues:
		[1] = round
		[2] = entry
		[3] = bladeDepth
		[4] = collectionTable
		[5] = aroundTurn
		[6] = reach
	--]]
	if self_2.Katana2 == nil ~= (Sheathed.Katana2 == nil) then
		return Sheathed
	end

	local value_56 = self_2.Torso:Lerp(Sheathed.Torso, value_55)
	local value_57 = self_2.Torso:Inverse()
	local value_58 = Sheathed.Torso:Inverse()
	local value_59 = value_57 * self_2.Saya
	local value_60 = value_58 * Sheathed.Saya
	local value_61 = value_57 * self_2.Katana
	local value_62 = value_58 * Sheathed.Katana
	local Hands = self_2.Hands
	local HandsTable = Sheathed.Hands

	local function carried(Rotation: userdata, Rotation_2: userdata, value_63: string, flag_2: string) --[[ Line: 307 ]]
		--[[
		Upvalues:
			[1] = Hands
			[2] = HandsTable
			[3] = round
			[4] = self_2
			[5] = Sheathed
			[6] = entry
			[7] = bladeDepth
			[8] = collectionTable
			[9] = aroundTurn
			[10] = value_55
		--]]
		local Local_2 = Hands[value_63]
		local Local_3 = HandsTable[value_63]

		if Local_2.On ~= flag_2 or Local_3.On ~= flag_2 then
			return nil
		end

		local Local_4 = Local_2.Local
		local Local_5 = Local_3.Local

		local function placed(value_64: userdata, value_65: number) --[[ Line: 313 ]]
			--[[
			Upvalues:
				[1] = round
				[2] = Rotation
				[3] = Local_4
				[4] = Local_2
				[5] = Rotation_2
				[6] = Local_5
				[7] = Local_3
				[8] = value_63
			--]]
			return value_64 + (round(Rotation * Local_4, Local_2.Pivot, Rotation_2 * Local_5, Local_3.Pivot, value_65, value_63) - value_64:VectorToWorldSpace(Local_4:Lerp(Local_5, value_65)))
		end

		local Rotation_3 = Rotation.Rotation
		local Rotation_4 = Rotation_2.Rotation
		local amount

		if flag_2 == "Saya" or (not self_2.Sheathed or Sheathed.Sheathed) then
			amount = 0
		else
			local entryTable = entry[self_2]

			if entryTable then
				amount = entryTable[flag_2]
			else
				amount = nil
			end

			if amount == nil then
				local amount_2 = 0
				local UpVector_9 = Rotation_4.UpVector
				local Y_3 = Rotation_3.UpVector.Y

				if math.abs(Y_3) < 0.9 then
					local Y_4 = UpVector_9.Y

					if math.abs(Y_4) < 0.9 and (bladeDepth(Rotation, self_2.Torso) <= 0.05 and bladeDepth(Rotation_2, Sheathed.Torso) <= 0.05) then
						local v_39 = -UpVector_9.Z
						local value_66 = math.atan2(UpVector_9.X, v_39)
						local value_67 = -v_29.Z
						local value_68 = (value_66 - math.atan2(v_29.X, value_67) + math.pi) % (math.pi * 2) - math.pi

						if value_68 > 0 then
							amount = value_68 - (math.pi * 2)
						else
							amount = value_68 + (math.pi * 2)
						end

						if math.abs(amount) <= (3 * math.pi / 2) then
							local amount_3 = 0

							for index_2, collection_3 in collectionTable do
								local v_40 = self_2.Torso:Lerp(Sheathed.Torso, collection_3)
								local value_69 = Rotation_3:Lerp(Rotation_4, collection_3)
								local v_41 = bladeDepth(value_69 + (round(Rotation * Local_4, Local_2.Pivot, Rotation_2 * Local_5, Local_3.Pivot, collection_3, value_63) - value_69:VectorToWorldSpace(Local_4:Lerp(Local_5, collection_3))), v_40)
								local value_70 = math.max(value_70, v_41)
								local value_71 = aroundTurn(Rotation_3, Rotation_4, amount, collection_3)
								local v_42 = bladeDepth(value_71 + (round(Rotation * Local_4, Local_2.Pivot, Rotation_2 * Local_5, Local_3.Pivot, collection_3, value_63) - value_71:VectorToWorldSpace(Local_4:Lerp(Local_5, collection_3))), v_40)
								amount_3 = math.max(amount_3, v_42)
							end

							if 0 > 0.05 then
								if amount_3 >= value_70 - 0.05 then
									amount = amount_2
								end
							else
								amount = amount_2
							end
						else
							amount = amount_2
						end
					else
						amount = amount_2
					end
				else
					amount = amount_2
				end

				if entryTable == nil then
					local v_43 = {}
					entry[self_2] = v_43
				end

				entryTable[flag_2] = amount
			end
		end

		local value_72

		if amount == 0 then
			value_72 = Rotation_3:Lerp(Rotation_4, value_55)
		else
			value_72 = aroundTurn(Rotation_3, Rotation_4, amount, value_55)
		end

		local param_7 = value_55
		return value_72 + (round(Rotation * Local_4, Local_2.Pivot, Rotation_2 * Local_5, Local_3.Pivot, param_7, value_63) - value_72:VectorToWorldSpace(Local_4:Lerp(Local_5, param_7)))
	end

	local value_73 = carried(value_59, value_60, "LeftArm", "Saya") or (carried(value_59, value_60, "RightArm", "Saya") or value_59:Lerp(value_60, value_55))
	local value_74

	if self_2.InSaya and Sheathed.InSaya then
		value_74 = value_73 * (value_59:Inverse() * value_61):Lerp(value_60:Inverse() * value_62, value_55)
	else
		value_74 = carried(value_61, value_62, "RightArm", "Katana") or (carried(value_61, value_62, "LeftArm", "Katana") or value_61:Lerp(value_62, value_55))
	end

	local value_79, value_80

	if self_2.Katana2 and (Sheathed.Katana2 and (self_2.Saya2 and Sheathed.Saya2)) then
		local value_75 = value_57 * self_2.Saya2
		local value_76 = value_58 * Sheathed.Saya2
		local value_77 = value_57 * self_2.Katana2
		local value_78 = value_58 * Sheathed.Katana2
		value_79 = value_75:Lerp(value_76, value_55)

		if self_2.InSaya and Sheathed.InSaya then
			value_80 = value_79 * (value_75:Inverse() * value_77):Lerp(value_76:Inverse() * value_78, value_55)
		else
			value_80 = carried(value_77, value_78, "LeftArm", "Katana2") or value_77:Lerp(value_78, value_55)
		end
	else
		value_80 = nil
		value_79 = nil
	end

	local stateTableData = {
		["Cross"] = nil,
		["acos"] = nil,
		nil,
		["VectorToWorldSpace"] = nil,
		["Katana"] = value_74,
		["Saya"] = value_73,
		["Katana2"] = value_80,
		["Saya2"] = value_79
	}
	local v_44, v_45 = reach("RightArm", Hands.RightArm, self_2.Right, HandsTable.RightArm, Sheathed.Right, stateTableData, value_55)
	local v_46, v_47 = reach("LeftArm", Hands.LeftArm, self_2.Left, HandsTable.LeftArm, Sheathed.Left, stateTableData, value_55)
	local stateTableTable = {
		["Dot"] = nil,
		["abs"] = nil,
		["wrap"] = nil,
		["Y"] = nil,
		["Cross"] = nil,
		["acos"] = nil,
		["Unit"] = nil,
		["X"] = nil,
		nil,
		["VectorToWorldSpace"] = nil,
		["Magnitude"] = nil,
		["Torso"] = value_56,
		["Neck"] = self_2.Neck:Lerp(Sheathed.Neck, value_55),
		["Right"] = v_44,
		["Left"] = v_46,
		["Katana"] = value_56 * value_74,
		["Saya"] = value_56 * value_73
	}
	local InSaya

	if value_55 < 0.5 then
		InSaya = self_2.InSaya
	else
		InSaya = Sheathed.InSaya
	end

	stateTableTable.InSaya = InSaya
	local Sheathed_2

	if value_55 < 0.5 then
		Sheathed_2 = self_2.Sheathed
	else
		Sheathed_2 = Sheathed.Sheathed
	end

	stateTableTable.Sheathed = Sheathed_2
	local v_48

	if value_80 then
		v_48 = value_56 * value_80
	else
		v_48 = nil
	end

	stateTableTable.Katana2 = v_48
	local v_49

	if value_79 then
		v_49 = value_56 * value_79
	else
		v_49 = nil
	end

	stateTableTable.Saya2 = v_49
	stateTableTable.Hands = {
		["fromAxisAngle"] = nil,
		["CFrame"] = nil,
		["RightArm"] = v_45,
		["LeftArm"] = v_47
	}
	return stateTableTable
end
v_1.blend = blend

local function moveHand(self_3: string, param_8: userdata, On_2, Katana2, param_9: number) --[[ Line: 401 ]]
	--[[
	Upvalues:
		[1] = reach
	--]]
	local v_50 = Katana2.Torso:Inverse()
	local state_table_2 = {
		["math"] = nil,
		["clamp"] = nil,
		["acos"] = nil,
		["Cross"] = nil,
		["Katana"] = v_50 * Katana2.Katana,
		["Saya"] = v_50 * Katana2.Saya
	}

	if Katana2.Katana2 then
		local v_54 = v_50 * Katana2.Katana2
	else
		local v_54 = nil
	end

	state_table_2.Katana2 = v_54

	if Katana2.Saya2 then
		local v_54 = v_50 * Katana2.Saya2
	else
		local v_54 = nil
	end

	state_table_2.Saya2 = v_54

	if self_3 == "RightArm" then
		v_50 = Katana2.Right
	else
		v_50 = Katana2.Left
	end

	if On_2.On and state_table_2[On_2.On] == nil then
		On_2 = table.clone(On_2)
		On_2.On = nil
		On_2.Local = nil
	end

	return reach(self_3, On_2, param_8, Katana2.Hands[self_3], v_50, state_table_2, param_9)
end
v_1.moveHand = moveHand

return v_1
