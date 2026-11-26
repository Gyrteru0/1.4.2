-- [[ game.StarterPlayer.StarterPlayerScripts.Client.RemotePoses ]]
-- Decompiled with x2125.xyz
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Pose = require(Shared.Pose)
local SwordConfig = require(Shared.SwordConfig)
local capturedVar_u_1 = 1 / SwordConfig.Net.SendRate

local function intervalOf(param: userdata) --[[ Line: 91 ]]
	--[[
	Upvalues:
		[1] = capturedVar_u_1
	--]]
	local PoseRate = param:GetAttribute("PoseRate")

	if type(PoseRate) == "number" and PoseRate > 0 then
		return 1 / PoseRate
	else
		return capturedVar_u_1
	end
end

local v_2 = {}
local collection = {}
local capturedVar_u_3 = nil
local param_2 = nil

local function gapNow(GapAt, value: number) --[[ Line: 115 ]]
	if GapAt.Gap <= GapAt.GapTo then
		return GapAt.Gap
	end

	local value_2 = value - GapAt.GapAt
	local v_4 = GapAt.Gap - math.max(value_2, 0) * 1
	return math.max(GapAt.GapTo, v_4)
end

local function sameSample(Body, Body_2) --[[ Line: 123 ]]
	--[[
	Upvalues:
		[1] = Pose
	--]]
	local Pose_2 = Body.Pose
	local Pose_3 = Body_2.Pose

	if Pose_2.Sheathed ~= Pose_3.Sheathed or (Pose_2.Cutting ~= Pose_3.Cutting or (Pose_2.Ready ~= Pose_3.Ready or (Pose_2.Dual ~= Pose_3.Dual or Pose_2.Mirror ~= Pose_3.Mirror))) then
		return false
	end

	if Pose.turn(Pose_2, Pose_3) <= 0.002 then
		local flag = Pose_2.Draw - Pose_3.Draw

		if math.abs(flag) <= 0.002 then
			flag = Pose_2.Thrust - Pose_3.Thrust

			if math.abs(flag) <= 0.002 then
				flag = Pose_2.Wipe - Pose_3.Wipe

				if math.abs(flag) <= 0.002 then
					flag = (Pose_2.Swap or 0) - (Pose_3.Swap or 0)

					if math.abs(flag) <= 0.002 then
						if Body.Body == nil == (Body_2.Body == nil) then
							return (not Body.Body or (not Body_2.Body or (Body.Body.Position - Body_2.Body.Position).Magnitude <= 0.03 and Body.Body.LookVector:Dot(Body_2.Body.LookVector) >= 0.99999)) and true or false
						else
							return false
						end
					end
				end
			end
		end
	end

	return false
end

local function onPose(Destroying, param_3) --[[ Line: 143 ]]
	--[[
	Upvalues:
		[1] = Pose
		[2] = collection
		[3] = capturedVar_u_1
		[4] = SwordConfig
		[5] = sameSample
	--]]
	if typeof(Destroying) == "Instance" then
		local value_3, v_5, v_6, v_7, v_8, v_9, value_5, v_10, v_11, v_12, v_13 = Pose.unpackRelay(param_3)

		if value_3 == nil or value_3 ~= value_3 then
			return
		else
			local Dual = Pose.unpack(v_5, v_6, v_7, v_8, v_9, v_11, v_12, v_13)

			if Dual == nil then
				return
			else
				local flag_2 = Pose.relayMirror(param_3)

				if flag_2 then
					flag_2 = not Dual.Dual
				end

				Dual.Mirror = flag_2
				local HeadroomAt = collection[Destroying]

				if HeadroomAt == nil then
					local PoseRate_2 = Destroying:GetAttribute("PoseRate")
					local value_4

					if type(PoseRate_2) == "number" and PoseRate_2 > 0 then
						value_4 = 1 / PoseRate_2
					else
						value_4 = capturedVar_u_1
					end

					local v_14 = value_4 * v_10
					local v_15 = workspace:GetServerTimeNow()
					local config = {
						["Mirror"] = nil,
						["turn"] = 0.1,
						["abs"] = nil,
						["Thrust"] = nil,
						["Wipe"] = nil,
						["Swap"] = 0,
						["Position"] = nil,
						["Magnitude"] = nil,
						["LookVector"] = nil,
						["Dot"] = nil,
						["Samples"] = {},
						["Step"] = v_10,
						["Gap"] = v_14,
						["GapTo"] = v_14,
						["Headroom"] = SwordConfig.Net.InterpExtra,
						["HeadroomAt"] = v_15,
						["Cushion"] = SwordConfig.Net.InterpExtra,
						["CushionAt"] = v_15
					}
					collection[Destroying] = config
					Destroying.Destroying:Once(function() --[[ Line: 162 ]]
						--[[
						Upvalues:
							[1] = collection
							[2] = Destroying
						--]]
						collection[Destroying] = nil
					end)
				end

				local Samples = HeadroomAt.Samples
				local Stride = Samples[#Samples]

				if not Stride or value_3 > Stride.Time then
					if value_5 ~= value_5 then
						value_5 = value_3
					end

					local state_table = {
						["relayMirror"] = nil,
						["workspace"] = nil,
						["GetServerTimeNow"] = nil,
						["Samples"] = nil,
						["Lateness"] = nil,
						["Time"] = value_3,
						["Arrived"] = value_5,
						["Pose"] = Dual,
						["Body"] = Pose.relayBody(param_3),
						["Stride"] = Pose.relayStride(param_3)
					}
					local flag_3 = Samples[#Samples - 1]

					if Stride and (flag_3 and (v_10 == 1 and HeadroomAt.Step == 1)) then
						local PoseRate_3 = Destroying:GetAttribute("PoseRate")
						local value_6

						if type(PoseRate_3) == "number" and PoseRate_3 > 0 then
							value_6 = 1 / PoseRate_3
						else
							value_6 = capturedVar_u_1
						end

						if value_3 - Stride.Time > value_6 * 1.5 and (sameSample(flag_3, Stride) and not sameSample(Stride, state_table)) then
							local stateTableState = {
								["relayMirror"] = nil,
								["workspace"] = nil,
								["GetServerTimeNow"] = nil,
								["Samples"] = nil,
								["Lateness"] = nil,
								["Time"] = value_3 - value_6,
								["Arrived"] = value_5 - value_6,
								["Pose"] = Stride.Pose,
								["Body"] = Stride.Body,
								["Stride"] = Stride.Stride
							}
							table.insert(Samples, stateTableState)
						end
					end

					table.insert(Samples, state_table)
					HeadroomAt.Step = v_10
					local value_7 = workspace:GetServerTimeNow()
					local PoseRate_4 = Destroying:GetAttribute("PoseRate")
					local value_8

					if type(PoseRate_4) == "number" and PoseRate_4 > 0 then
						value_8 = 1 / PoseRate_4
					else
						value_8 = capturedVar_u_1
					end

					local value_9 = value_8 * v_10
					local Gap

					if HeadroomAt.Gap > HeadroomAt.GapTo then
						local value_10 = value_7 - HeadroomAt.GapAt
						local v_16 = HeadroomAt.Gap - math.max(value_10, 0) * 1
						Gap = math.max(HeadroomAt.GapTo, v_16)
					else
						Gap = HeadroomAt.Gap
					end

					if Gap < value_9 then
						Gap = Gap + (value_9 - Gap) * 0.5
					end

					HeadroomAt.Gap = Gap
					HeadroomAt.GapTo = value_9
					HeadroomAt.GapAt = value_7

					while #Samples > 30 do
						table.remove(Samples, 1)
					end

					local value_11 = workspace:GetServerTimeNow() - value_3
					local value_12 = value_7 - HeadroomAt.HeadroomAt
					local v_17 = -math.max(value_12, 0) / 2
					local value_13 = math.exp(v_17)
					local v_18 = value_11 - HeadroomAt.Lateness
					local v_19 = HeadroomAt.Headroom * value_13
					HeadroomAt.Headroom = math.max(v_18, v_19)
					HeadroomAt.HeadroomAt = value_7
					local value_14 = HeadroomAt.Lateness < value_11 and 0.5 or 0.05
					HeadroomAt.Lateness = HeadroomAt.Lateness + (value_11 - HeadroomAt.Lateness) * value_14
				end
			end
		end
	else
		return
	end
end

local function cushionOf(HeadroomAt_2, value_15: number) --[[ Line: 214 ]]
	--[[
	Upvalues:
		[1] = SwordConfig
	--]]
	if value_15 <= HeadroomAt_2.CushionAt then
		return HeadroomAt_2.Cushion
	end

	local value_16 = value_15 - HeadroomAt_2.HeadroomAt
	local value_17 = -math.max(value_16, 0) / 2
	value_16 = HeadroomAt_2.Headroom * math.exp(value_17) + 0.005
	local flag_4 = math.clamp(value_16, SwordConfig.Net.InterpLeast, SwordConfig.Net.InterpExtra)
	local Cushion = HeadroomAt_2.Cushion

	if Cushion < flag_4 then
		value_16 = value_15 - HeadroomAt_2.CushionAt
		local v_20 = Cushion + math.max(value_16, 0) * 0.2
		flag_4 = math.min(flag_4, v_20)
	end

	HeadroomAt_2.Cushion = flag_4
	HeadroomAt_2.CushionAt = value_15
	return flag_4
end

local function drawTime(Lateness, value_18: number) --[[ Line: 231 ]]
	--[[
	Upvalues:
		[1] = cushionOf
	--]]
	local value_19 = value_18 - Lateness.Lateness
	local Gap_2

	if Lateness.Gap > Lateness.GapTo then
		Gap_2 = value_18 - Lateness.GapAt
		local v_21 = Lateness.Gap - math.max(Gap_2, 0) * 1
		Gap_2 = math.max(Lateness.GapTo, v_21)
	else
		Gap_2 = Lateness.Gap
	end

	return value_19 - Gap_2 - cushionOf(Lateness, value_18)
end

local function get(self: userdata, value_20: number) --[[ Line: 236 ]]
	--[[
	Upvalues:
		[1] = collection
		[2] = cushionOf
		[3] = Pose
	--]]
	local Lateness_2 = collection[self]

	if Lateness_2 == nil then
		return nil
	end

	local SamplesTable = Lateness_2.Samples
	local value_21 = #SamplesTable

	if value_21 == 0 then
		return nil
	end

	local value_22 = value_20 - Lateness_2.Lateness
	local Gap_3

	if Lateness_2.Gap > Lateness_2.GapTo then
		Gap_3 = value_20 - Lateness_2.GapAt
		local value_23 = Lateness_2.Gap - math.max(Gap_3, 0) * 1
		Gap_3 = math.max(Lateness_2.GapTo, value_23)
	else
		Gap_3 = Lateness_2.Gap
	end

	local value_23 = value_22 - Gap_3 - cushionOf(Lateness_2, value_20)

	if SamplesTable[value_21].Time <= value_23 then
		return SamplesTable[value_21].Pose
	end

	if value_23 <= SamplesTable[1].Time then
		return SamplesTable[1].Pose
	end

	for index = value_21 - 1, 1, -1 do
		Gap_3 = SamplesTable[index]

		if Gap_3.Time > value_23 then
			continue
		end

		local Pose_4 = SamplesTable[index + 1]
		return Pose.lerp(Gap_3.Pose, Pose_4.Pose, (value_23 - Gap_3.Time) / (Pose_4.Time - Gap_3.Time))
	end

	return SamplesTable[value_21].Pose
end
v_2.get = get

local function body(self_2: userdata, value_24: number) --[[ Line: 271 ]]
	--[[
	Upvalues:
		[1] = collection
		[2] = cushionOf
	--]]
	local Lateness_3 = collection[self_2]

	if Lateness_3 == nil then
		return nil, Vector3.new(0, 0, 0), 0
	else
		local value_25 = #Lateness_3.Samples

		if value_25 == 0 then
			return nil, Vector3.new(0, 0, 0), 0
		else
			local value_26 = value_24 - Lateness_3.Lateness
			local Body_4, Body_5

			if Lateness_3.Gap > Lateness_3.GapTo then
				local Gap_4 = value_24 - Lateness_3.GapAt
				local value_27 = Lateness_3.Gap - math.max(Gap_4, 0) * 1
				Gap_4 = math.max(Lateness_3.GapTo, value_27)
			else
				local Gap_4 = Lateness_3.Gap
			end

			local value_27 = value_26 - Gap_4 - cushionOf(Lateness_3, value_24)
			local Gap_4 = v_1[value_25]

			if Gap_4.Time <= value_27 then
				if Gap_4.Body == nil or value_27 - Gap_4.Time > 0.75 then
					return nil, Vector3.new(0, 0, 0), 0
				else
					return Gap_4.Body, Vector3.new(0, 0, 0), 0
				end
			else
				if value_27 <= v_1[1].Time then
					return v_1[1].Body, Vector3.new(0, 0, 0), 0
				end

				for index_2 = value_25 - 1, 1, -1 do
					local Body_3 = v_1[index_2]

					if Body_3.Time > value_27 then
						continue
					end

					Lateness_3 = v_1[index_2 + 1]
					Body_4 = Body_3.Body
					Body_5 = Lateness_3.Body

					if Body_4 == nil or Body_5 == nil then
						return Body_5 or Body_4, Vector3.new(0, 0, 0), 0
					end

					local value_28 = Lateness_3.Time - Body_3.Time
					local position = Body_5.Position - Body_4.Position

					if position.Magnitude > value_28 * 120 + 2 then
						return Body_4, Vector3.new(0, 0, 0), 0
					end

					local value_29, v_22 = Body_4:ToOrientation()
					local v_23
					value_29, v_23 = Body_5:ToOrientation()
					value_29 = (v_23 - v_22 + math.pi) % (math.pi * 2) - math.pi
					return Body_4:Lerp(Body_5, (value_27 - Body_3.Time) / value_28), position / value_28, value_29 / value_28
				end

				return Gap_4.Body, Vector3.new(0, 0, 0), 0
			end
		end
	end
end
v_2.body = body

local function stride(self_3: userdata, value_30: number) --[[ Line: 318 ]]
	--[[
	Upvalues:
		[1] = collection
		[2] = cushionOf
	--]]
	local Lateness_4 = collection[self_3]

	if Lateness_4 == nil then
		return nil
	end

	local SamplesState = Lateness_4.Samples
	local value_31 = #SamplesState

	if value_31 == 0 then
		return nil
	end

	local value_32 = value_30 - Lateness_4.Lateness
	local Gap_5

	if Lateness_4.Gap > Lateness_4.GapTo then
		Gap_5 = value_30 - Lateness_4.GapAt
		local value_33 = Lateness_4.Gap - math.max(Gap_5, 0) * 1
		Gap_5 = math.max(Lateness_4.GapTo, value_33)
	else
		Gap_5 = Lateness_4.Gap
	end

	local value_33 = value_32 - Gap_5 - cushionOf(Lateness_4, value_30)

	if SamplesState[value_31].Time <= value_33 then
		return SamplesState[value_31].Stride
	end

	if value_33 <= SamplesState[1].Time then
		return SamplesState[1].Stride
	end

	for index_3 = value_31 - 1, 1, -1 do
		Gap_5 = SamplesState[index_3]

		if Gap_5.Time > value_33 then
			continue
		end

		local Stride_2 = SamplesState[index_3 + 1]

		if Gap_5.Stride == nil or Stride_2.Stride == nil then
			return Stride_2.Stride or Gap_5.Stride
		end

		local value_34 = (Stride_2.Stride - Gap_5.Stride) % (math.pi * 2)
		return Gap_5.Stride + value_34 * (value_33 - Gap_5.Time) / (Stride_2.Time - Gap_5.Time)
	end

	return SamplesState[value_31].Stride
end
v_2.stride = stride

local function delayOf(Lateness_5, value_35: number) --[[ Line: 363 ]]
	--[[
	Upvalues:
		[1] = cushionOf
	--]]
	local value_36 = #Lateness_5.Samples

	if Lateness_5.Step <= 1 and value_36 >= 2 then
		local _, Gap_7, Gap_6, value_37

		if Lateness_5.Gap > Lateness_5.GapTo then
			Gap_6 = value_35 - Lateness_5.GapAt
			value_37 = Lateness_5.Gap - math.max(Gap_6, 0) * 1
			Gap_6 = math.max(Lateness_5.GapTo, value_37)
		else
			Gap_6 = Lateness_5.Gap
		end

		if Lateness_5.GapTo + 0.02 >= Gap_6 then
			Gap_6 = value_35 - Lateness_5.Lateness

			if Lateness_5.Gap > Lateness_5.GapTo then
				Gap_7 = value_35 - Lateness_5.GapAt
				local value_38 = Lateness_5.Gap - math.max(Gap_7, 0) * 1
				Gap_7 = math.max(Lateness_5.GapTo, value_38)
			else
				Gap_7 = Lateness_5.Gap
			end

			local value_38 = Gap_6 - Gap_7 - cushionOf(Lateness_5, value_35)

			if v_3[value_36].Time <= value_38 or value_38 <= v_3[1].Time then
				return nil
			end

			for index_4 = value_36 - 1, 1, -1 do
				local Arrived = v_3[index_4]

				if Arrived.Time > value_38 then
					continue
				end

				Gap_7 = v_3[index_4 + 1]
				value_37 = (value_38 - Arrived.Time) / (Gap_7.Time - Arrived.Time)
				return value_35 - (Arrived.Arrived + (Gap_7.Arrived - Arrived.Arrived) * value_37)
			end

			return nil
		end
	end

	return nil
end

local function setFocus(self_4: userdata?) --[[ Line: 386 ]]
	--[[
	Upvalues:
		[1] = param_2
	--]]
	param_2 = self_4
end
v_2.setFocus = setFocus

local function viewDelay() --[[ Line: 399 ]]
	--[[
	Upvalues:
		[1] = param_2
		[2] = collection
		[3] = delayOf
		[4] = capturedVar_u_3
	--]]
	local v_24 = workspace:GetServerTimeNow()

	if param_2 then
		local value_39 = collection[param_2]
	else
		local value_39 = nil
	end

	if value_39 then
		local amount = delayOf(value_39, v_24)
	else
		local amount = nil
	end

	if amount then
		capturedVar_u_3 = math.max(amount, 0)
		return capturedVar_u_3
	end

	local amount = 0

	for index_5, collection_2 in collection do
		local value_40 = delayOf(collection_2, v_24)

		if not value_40 then
			continue
		end

		amount = amount + value_40
		local value_39 = value_39 + 1
	end

	if 0 > 0 then
		v_24 = amount / value_39
		capturedVar_u_3 = math.max(v_24, 0)
	end

	return capturedVar_u_3
end
v_2.viewDelay = viewDelay

local function start() --[[ Line: 421 ]]
	--[[
	Upvalues:
		[1] = ReplicatedStorage
		[2] = onPose
	--]]
	local Remotes = ReplicatedStorage:WaitForChild("Remotes")
	Remotes:WaitForChild("Pose").OnClientEvent:Connect(function(entityState, entityStateTable) --[[ Line: 428 ]]
		--[[
		Upvalues:
			[1] = onPose
		--]]
		if typeof(entityStateTable) == "buffer" then
			onPose(entityState, entityStateTable)
		elseif type(entityStateTable) == "table" and type(entityState) == "table" then
			for index_6 = 1, #entityStateTable do
				onPose(entityState[index_6], entityStateTable[index_6])
			end
		end
	end)
	Remotes:WaitForChild("PoseReady"):FireServer()
end
v_2.start = start

return v_2
