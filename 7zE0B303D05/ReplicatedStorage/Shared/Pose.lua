-- [[ game.ReplicatedStorage.Shared.Pose ]]
-- Decompiled with x2125.xyz
local SwordConfig = require(script.Parent.SwordConfig)
local Steer = SwordConfig.Steer
local handlersTable = {
	["wrap"] = function(value: number) --[[ Line: 154 ]]
		return (value + math.pi) % (math.pi * 2) - math.pi
	end,
	["new"] = function(param: number, param_2: number, param_3: number, param_4: number, param_5: boolean, param_6: boolean?, param_7: boolean?) --[[ Line: 159 ]]
		return {
			nil,
			["wrap"] = nil,
			["Yaw"] = nil,
			["Pitch"] = nil,
			["Roll"] = nil,
			["Thrust"] = nil,
			["Guard"] = nil,
			["Sheathed"] = 0,
			["Draw"] = 0,
			["Wipe"] = false,
			["WipeRaise"] = false,
			["OneHand"] = false,
			["Align"] = 1,
			["Arc"] = false,
			["Dual"] = 0,
			["Yaw2"] = false,
			["Pitch2"] = 0,
			["Roll2"] = 0,
			["BendYaw"] = 0,
			["BendPitch"] = 0,
			["BendYaw2"] = 0,
			["BendPitch2"] = 0,
			["Mirror"] = 0,
			["Swap"] = false,
			["Peek"] = 0,
			["new"] = false,
			["Yaw"] = param,
			["Pitch"] = param_2,
			["Roll"] = param_3,
			["Thrust"] = param_4,
			["Guard"] = param_5,
			["Sheathed"] = param_6 == true,
			["Ready"] = param_7 == true
		}
	end,
	["dualAim"] = function(value_2: number, param_8: number) --[[ Line: 170 ]]
		--[[
		Upvalues:
			[1] = SwordConfig
		--]]
		return SwordConfig.Dual.Apart - value_2, param_8
	end,
	["dualYawRange"] = function() --[[ Line: 177 ]]
		--[[
		Upvalues:
			[1] = SwordConfig
		--]]
		local value_3 = SwordConfig.Dual.Apart / 2
		return value_3 - SwordConfig.Dual.Reach, value_3 + SwordConfig.Dual.Reach
	end,
	["makeDual"] = function(Pitch) --[[ Line: 184 ]]
		--[[
		Upvalues:
			[1] = handlersTable
		--]]
		Pitch.Dual = true
		local v_1, v_2 = handlersTable.dualAim(Pitch.Yaw, Pitch.Pitch)
		Pitch.Yaw2 = v_1
		Pitch.Pitch2 = v_2
		Pitch.Roll2 = 0
		return Pitch
	end,
	["cutting"] = function(param_9: number, param_10: number, param_11: number) --[[ Line: 193 ]]
		--[[
		Upvalues:
			[1] = handlersTable
		--]]
		local handlers = handlersTable.new(param_9, param_10, 0, 0, false)
		handlers.Cutting = true
		handlers.Arc = param_11
		return handlers
	end,
	["cutStart"] = function(Mirror, param_12: number?) --[[ Line: 210 ]]
		--[[
		Upvalues:
			[1] = handlersTable
		--]]
		local v_3 = handlersTable.cutting(Mirror.Yaw, Mirror.Pitch, param_12 or 0)
		v_3.Dual = Mirror.Dual
		v_3.Mirror = Mirror.Mirror
		v_3.Swap = Mirror.Swap
		return v_3
	end,
	["sheathed"] = function(param_13: boolean?, param_14: number?, param_15: number?, param_16: number?, param_17: number?) --[[ Line: 220 ]]
		--[[
		Upvalues:
			[1] = handlersTable
		--]]
		local handlers_2 = handlersTable.new(param_14 or 0, param_15 or 0, 0, 0, false, true, param_13)
		handlers_2.Draw = param_16 or 0
		handlers_2.Align = param_17 or 1
		return handlers_2
	end,
	["letGo"] = function(Sheathed) --[[ Line: 235 ]]
		local flag = Sheathed.Sheathed and not Sheathed.Ready

		if flag then
			if Sheathed.Draw <= 0 and Sheathed.Align >= 1 then
				flag = (Sheathed.Swap or 0) <= 0
			else
				flag = false
			end
		end

		return flag
	end,
	["rest"] = function() --[[ Line: 240 ]]
		--[[
		Upvalues:
			[1] = handlersTable
			[2] = Steer
		--]]
		return handlersTable.new(Steer.RestYaw, Steer.RestPitch, 0, 0, false)
	end,
	["copy"] = function(BendPitch2) --[[ Line: 244 ]]
		--[[
		Upvalues:
			[1] = handlersTable
		--]]
		local handlers_3 = handlersTable.new(BendPitch2.Yaw, BendPitch2.Pitch, BendPitch2.Roll, BendPitch2.Thrust, BendPitch2.Guard, BendPitch2.Sheathed, BendPitch2.Ready)
		handlers_3.Draw = BendPitch2.Draw
		handlers_3.Wipe = BendPitch2.Wipe
		handlers_3.WipeBoth = BendPitch2.WipeBoth
		handlers_3.WipeRaise = BendPitch2.WipeRaise
		handlers_3.OneHand = BendPitch2.OneHand
		handlers_3.Align = BendPitch2.Align
		handlers_3.Cutting = BendPitch2.Cutting
		handlers_3.Arc = BendPitch2.Arc
		handlers_3.Dual = BendPitch2.Dual
		handlers_3.Yaw2 = BendPitch2.Yaw2
		handlers_3.Pitch2 = BendPitch2.Pitch2
		handlers_3.Roll2 = BendPitch2.Roll2
		handlers_3.BendYaw = BendPitch2.BendYaw
		handlers_3.BendPitch = BendPitch2.BendPitch
		handlers_3.BendYaw2 = BendPitch2.BendYaw2
		handlers_3.BendPitch2 = BendPitch2.BendPitch2
		handlers_3.Mirror = BendPitch2.Mirror == true
		handlers_3.Swap = BendPitch2.Swap or 0
		handlers_3.Peek = BendPitch2.Peek == true
		return handlers_3
	end
}

local function blendSecond(param_18, BendPitch2_2, BendPitch2_3, value_4: number) --[[ Line: 267 ]]
	if value_4 < 0.5 then
		local Dual = BendPitch2_2.Dual
	else
		local Dual = BendPitch2_3.Dual
	end

	param_18.Dual = Dual

	if BendPitch2_2.Dual and BendPitch2_3.Dual then
		param_18.Yaw2 = BendPitch2_2.Yaw2 + (BendPitch2_3.Yaw2 - BendPitch2_2.Yaw2) * value_4
		param_18.Pitch2 = BendPitch2_2.Pitch2 + (BendPitch2_3.Pitch2 - BendPitch2_2.Pitch2) * value_4
		param_18.Roll2 = (BendPitch2_2.Roll2 + ((BendPitch2_3.Roll2 - BendPitch2_2.Roll2 + math.pi) % (math.pi * 2) - math.pi) * value_4 + math.pi) % (math.pi * 2) - math.pi
		param_18.BendYaw2 = BendPitch2_2.BendYaw2 + (BendPitch2_3.BendYaw2 - BendPitch2_2.BendYaw2) * value_4
		param_18.BendPitch2 = BendPitch2_2.BendPitch2 + (BendPitch2_3.BendPitch2 - BendPitch2_2.BendPitch2) * value_4
		return param_18
	end

	if value_4 < 0.5 then
		BendPitch2_3 = BendPitch2_2
	end

	param_18.Yaw2 = BendPitch2_3.Yaw2
	param_18.Pitch2 = BendPitch2_3.Pitch2
	param_18.Roll2 = BendPitch2_3.Roll2
	param_18.BendYaw2 = BendPitch2_3.BendYaw2
	param_18.BendPitch2 = BendPitch2_3.BendPitch2
	return param_18
end

local function lerpParts(BendPitch, BendPitch_2, value_5: number) --[[ Line: 284 ]]
	--[[
	Upvalues:
		[1] = handlersTable
		[2] = blendSecond
	--]]
	if BendPitch.Sheathed ~= BendPitch_2.Sheathed then
		if value_5 < 0.5 then
			BendPitch_2 = BendPitch
		end

		return handlersTable.copy(BendPitch_2)
	end

	if BendPitch.Sheathed then
		if value_5 < 0.5 then
			local Ready = BendPitch.Ready
		else
			local Ready = BendPitch_2.Ready
		end

		local v_4 = handlersTable.sheathed(Ready, BendPitch.Yaw + (BendPitch_2.Yaw - BendPitch.Yaw) * value_5, BendPitch.Pitch + (BendPitch_2.Pitch - BendPitch.Pitch) * value_5, BendPitch.Draw + (BendPitch_2.Draw - BendPitch.Draw) * value_5, BendPitch.Align + (BendPitch_2.Align - BendPitch.Align) * value_5)

		if value_5 < 0.5 then
			local Ready = BendPitch.Peek == true
		else
			local Ready = BendPitch_2.Peek == true
		end

		v_4.Peek = Ready
		return blendSecond(v_4, BendPitch, BendPitch_2, value_5)
	end

	if BendPitch.Cutting ~= BendPitch_2.Cutting then
		if value_5 < 0.5 then
			BendPitch_2 = BendPitch
		end

		return handlersTable.copy(BendPitch_2)
	end

	if BendPitch.Cutting then
		return blendSecond(handlersTable.cutting(BendPitch.Yaw, BendPitch.Pitch, BendPitch.Arc + (BendPitch_2.Arc - BendPitch.Arc) * value_5), BendPitch, BendPitch_2, value_5)
	end

	local Ready = BendPitch.Yaw + (BendPitch_2.Yaw - BendPitch.Yaw) * value_5
	local v_5 = BendPitch.Pitch + (BendPitch_2.Pitch - BendPitch.Pitch) * value_5
	local v_6 = (BendPitch.Roll + ((BendPitch_2.Roll - BendPitch.Roll + math.pi) % (math.pi * 2) - math.pi) * value_5 + math.pi) % (math.pi * 2) - math.pi
	local v_7 = BendPitch.Thrust + (BendPitch_2.Thrust - BendPitch.Thrust) * value_5
	local Guard

	if value_5 < 0.5 then
		Guard = BendPitch.Guard
	else
		Guard = BendPitch_2.Guard
	end

	local v_8

	if value_5 < 0.5 then
		v_8 = BendPitch.Ready
	else
		v_8 = BendPitch_2.Ready
	end

	local handlersTable_2 = handlersTable.new(Ready, v_5, v_6, v_7, Guard, BendPitch.Sheathed, v_8)

	if BendPitch.Wipe > 0 and BendPitch_2.Wipe > 0 then
		handlersTable_2.Wipe = BendPitch.Wipe + (BendPitch_2.Wipe - BendPitch.Wipe) * value_5
	else
		if value_5 < 0.5 then
			v_8 = BendPitch.Wipe
		else
			v_8 = BendPitch_2.Wipe
		end

		handlersTable_2.Wipe = v_8
	end

	if value_5 < 0.5 then
		v_8 = BendPitch.WipeBoth
	else
		v_8 = BendPitch_2.WipeBoth
	end

	handlersTable_2.WipeBoth = v_8

	if value_5 < 0.5 then
		v_8 = BendPitch.WipeRaise
	else
		v_8 = BendPitch_2.WipeRaise
	end

	handlersTable_2.WipeRaise = v_8

	if value_5 < 0.5 then
		v_8 = BendPitch.OneHand
	else
		v_8 = BendPitch_2.OneHand
	end

	handlersTable_2.OneHand = v_8
	handlersTable_2.BendYaw = BendPitch.BendYaw + (BendPitch_2.BendYaw - BendPitch.BendYaw) * value_5
	handlersTable_2.BendPitch = BendPitch.BendPitch + (BendPitch_2.BendPitch - BendPitch.BendPitch) * value_5
	return blendSecond(handlersTable_2, BendPitch, BendPitch_2, value_5)
end

local function lerp(self, Mirror_2, value_6: number) --[[ Line: 324 ]]
	--[[
	Upvalues:
		[1] = lerpParts
	--]]
	local Sheathed_2 = lerpParts(self, Mirror_2, value_6)

	if value_6 < 0.5 then
		local Swap = self.Mirror == true
	else
		local Swap = Mirror_2.Mirror == true
	end

	Sheathed_2.Mirror = Swap
	local Swap = self.Swap or 0
	local Swap_2 = Mirror_2.Swap or 0

	if Sheathed_2.Sheathed then
		if Swap > 0 and Swap_2 > 0 then
			local v_9 = Swap + (Swap_2 - Swap) * value_6
		elseif value_6 < 0.5 then
			Swap_2 = Swap
		end
	else
		local amount = 0
	end

	Sheathed_2.Swap = Swap_2
	return Sheathed_2
end
handlersTable.lerp = lerp

local function turnBetween(value_7: number, value_8: number, value_9: number, value_10: number) --[[ Line: 338 ]]
	local value_11 = (value_8 + value_10) / 2
	local value_12 = math.cos(value_11)
	value_11 = math.max(value_12, 0.3)
	value_12 = (value_9 - value_7) * value_11
	value_11 = value_10 - value_8
	local v_10 = value_12 * value_12 + value_11 * value_11
	return math.sqrt(v_10)
end

local function turn(self_2, Sheathed_3) --[[ Line: 347 ]]
	if self_2.Cutting and Sheathed_3.Cutting then
		local v_11 = Sheathed_3.Arc - self_2.Arc
		return math.abs(v_11)
	end

	local Pitch_2 = self_2.Pitch
	local Pitch_3 = Sheathed_3.Pitch
	local value_13 = (Pitch_2 + Pitch_3) / 2
	local value_14 = math.cos(value_13)
	value_13 = math.max(value_14, 0.3)
	value_14 = (Sheathed_3.Yaw - self_2.Yaw) * value_13
	value_13 = Pitch_3 - Pitch_2
	local v_12 = value_14 * value_14 + value_13 * value_13
	value_14 = math.sqrt(v_12)

	if self_2.Dual and (Sheathed_3.Dual and not (self_2.Sheathed or (Sheathed_3.Sheathed or (self_2.Cutting or Sheathed_3.Cutting)))) then
		local Pitch2 = self_2.Pitch2
		local Pitch2_2 = Sheathed_3.Pitch2
		local value_15 = (Pitch2 + Pitch2_2) / 2
		local value_16 = math.cos(value_15)
		value_15 = math.max(value_16, 0.3)
		value_16 = (Sheathed_3.Yaw2 - self_2.Yaw2) * value_15
		local value_17 = Pitch2_2 - Pitch2
		local v_13 = value_16 * value_16 + value_17 * value_17
		value_16 = math.sqrt(v_13)
		value_14 = math.max(value_14, value_16)
	end

	return value_14
end
handlersTable.turn = turn

local function pack(self_3) --[[ Line: 365 ]]
	local value_18 = not self_3.Sheathed

	if value_18 then
		value_18 = self_3.Wipe > 0
	end

	local v_14 = self_3.Sheathed

	if v_14 then
		local v_15 = (self_3.Swap or 0) > 0
	end

	local value_19 = ((self_3.Sheathed or not self_3.OneHand) and true or false) and (self_3.Sheathed and not v_14)

	if value_19 then
		value_19 = self_3.Peek == true
	end

	local value_20 = not self_3.Sheathed

	if value_20 then
		local Cutting = self_3.Cutting
	end

	local v_16 = (self_3.Guard and 1 or 0) + (self_3.Sheathed and 2 or 0) + (self_3.Ready and 4 or 0) + ((value_18 or v_14) and 8 or 0) + (value_19 and 16 or 0) + (value_20 and 32 or 0) + (value_18 and self_3.WipeBoth and 64 or 0) + ((self_3.Sheathed or (value_18 or (value_20 or not self_3.WipeRaise))) and 0 or 128)

	if self_3.Sheathed then
		local Align = self_3.Align
	else
		local Roll = self_3.Roll
	end

	if v_14 then
		v_14 = self_3.Swap
	elseif self_3.Sheathed then
		v_14 = self_3.Draw
	elseif value_20 then
		v_14 = self_3.Arc
	elseif value_18 then
		v_14 = self_3.Wipe
	else
		v_14 = self_3.Thrust
	end

	return self_3.Yaw, self_3.Pitch, value_19, v_14, v_16
end
handlersTable.pack = pack

local function packSecond(self_4) --[[ Line: 382 ]]
	--[[
	Upvalues:
		[1] = SwordConfig
	--]]
	if self_4.Dual then
		return self_4.Yaw2 - SwordConfig.Dual.Apart / 2, self_4.Pitch2, self_4.Roll2
	else
		return nil, nil, nil
	end
end
handlersTable.packSecond = packSecond

local function packBend(self_5) --[[ Line: 393 ]]
	if self_5.Sheathed or self_5.Cutting then
		return nil, nil, nil, nil
	else
		local BendYaw = self_5.BendYaw

		if math.abs(BendYaw) > 0.005 then
			local flag_2 = true
		else
			local v_17 = math.abs(self_5.BendPitch) > 0.005
		end

		local Dual_2 = self_5.Dual

		if Dual_2 then
			local BendYaw2 = self_5.BendYaw2

			if math.abs(BendYaw2) > 0.005 then
				local flag_3 = true
			else
				local v_18 = math.abs(self_5.BendPitch2) > 0.005
			end
		end

		if BendYaw or Dual_2 then
			if self_5.Dual then
				return self_5.BendYaw, self_5.BendPitch, self_5.BendYaw2, self_5.BendPitch2
			else
				return self_5.BendYaw, self_5.BendPitch, nil, nil
			end
		else
			return nil, nil, nil, nil
		end
	end
end
handlersTable.packBend = packBend

local function finite(flag_4) --[[ Line: 413 ]]
	local flag_5

	if type(flag_4) == "number" and (flag_4 == flag_4 and flag_4 ~= (1 / 0)) then
		flag_5 = flag_4 ~= (-1 / 0)
	else
		flag_5 = false
	end

	return flag_5
end

local function unpackOne(flag_6, flag_7, value_21, flag_8, flag_9, param_19: number?, param_20: number?, param_21: number?, param_22: number?) --[[ Line: 420 ]]
	--[[
	Upvalues:
		[1] = SwordConfig
		[2] = handlersTable
		[3] = Steer
	--]]
	local flag_10

	if type(flag_6) == "number" and (flag_6 == flag_6 and flag_6 ~= (1 / 0)) then
		flag_10 = flag_6 ~= (-1 / 0)
	else
		flag_10 = false
	end

	if flag_10 then
		if type(flag_7) == "number" and (flag_7 == flag_7 and flag_7 ~= (1 / 0)) then
			flag_10 = flag_7 ~= (-1 / 0)
		else
			flag_10 = false
		end

		if flag_10 then
			if type(value_21) == "number" and (value_21 == value_21 and value_21 ~= (1 / 0)) then
				flag_10 = value_21 ~= (-1 / 0)
			else
				flag_10 = false
			end

			if flag_10 then
				if type(flag_8) == "number" and (flag_8 == flag_8 and flag_8 ~= (1 / 0)) then
					flag_10 = flag_8 ~= (-1 / 0)
				else
					flag_10 = false
				end

				if flag_10 then
					if type(flag_9) == "number" and (flag_9 == flag_9 and flag_9 ~= (1 / 0)) then
						flag_10 = flag_9 ~= (-1 / 0)
					else
						flag_10 = false
					end

					if flag_10 then
						flag_10 = math.floor(flag_9)
						local value_22 = math.clamp(flag_10, 0, 255)
						local HandRange = SwordConfig.Sheath.HandRange
						local param_23, handlers_4, v_19, v_20, flag_11

						if value_22 // 2 % 2 == 1 then
							if value_22 // 8 % 2 == 1 then
								handlers_4 = value_22 // 4 % 2 == 1
								v_19 = -HandRange
								v_20 = math.clamp(flag_6, v_19, HandRange)
								v_19 = -HandRange
								flag_11 = handlersTable.sheathed(handlers_4, v_20, math.clamp(flag_7, v_19, HandRange), 0, 1)
								flag_11.Swap = math.clamp(flag_8, 0.001, 1)
								return flag_11
							else
								v_20 = value_22 // 4 % 2 == 1
								v_19 = -HandRange
								handlers_4 = math.clamp(flag_6, v_19, HandRange)
								v_19 = -HandRange
								param_23 = handlersTable.sheathed(v_20, handlers_4, math.clamp(flag_7, v_19, HandRange), math.clamp(flag_8, 0, 2), (math.clamp(value_21, 0, 1)))
								param_23.Peek = value_22 // 16 % 2 == 1
								return param_23
							end
						else
							if value_22 // 32 % 2 == 1 then
								flag_11 = -HandRange
								v_20 = math.clamp(flag_6, flag_11, HandRange)
								flag_11 = -HandRange
								return handlersTable.cutting(v_20, math.clamp(flag_7, flag_11, HandRange), (math.clamp(flag_8, 0, (math.pi * 2))))
							end

							flag_11 = value_22 // 8 % 2 == 1
							param_23 = param_19 or -Steer.YawLimit
							local param_24 = param_20 or Steer.YawLimitRight
							v_19 = math.clamp(flag_6, param_23, param_24)
							param_23 = param_21 or Steer.PitchMin

							if flag_11 then
								local PitchMax = Steer.PitchMax
							else
								param_24 = param_22 or Steer.PitchMax
							end

							handlers_4 = handlersTable.new(v_19, math.clamp(flag_7, param_23, param_24), (value_21 + math.pi) % (math.pi * 2) - math.pi, flag_11 and 0 or math.clamp(flag_8, 0, 1), value_22 % 2 == 1)

							if flag_11 then
								handlers_4.Wipe = math.clamp(flag_8, 0.001, 5)
								handlers_4.WipeBoth = value_22 // 64 % 2 == 1
							else
								handlers_4.WipeRaise = value_22 // 128 % 2 == 1
							end

							handlers_4.OneHand = value_22 // 16 % 2 == 1
							return handlers_4
						end
					end
				end
			end
		end
	end

	return nil
end

local function unpack(self_6, param_25, param_26, param_27, param_28, value_23, flag_12, value_24) --[[ Line: 463 ]]
	--[[
	Upvalues:
		[1] = handlersTable
		[2] = SwordConfig
		[3] = unpackOne
		[4] = Steer
	--]]
	local Reach

	if type(value_23) == "number" and (value_23 == value_23 and value_23 ~= (1 / 0)) then
		Reach = value_23 ~= (-1 / 0)
	else
		Reach = false
	end

	if Reach then
		if type(flag_12) == "number" and (flag_12 == flag_12 and flag_12 ~= (1 / 0)) then
			Reach = flag_12 ~= (-1 / 0)
		else
			Reach = false
		end

		if Reach then
			if type(value_24) == "number" and (value_24 == value_24 and value_24 ~= (1 / 0)) then
				Reach = value_24 ~= (-1 / 0)
			else
				Reach = false
			end
		end
	end

	local value_25, value_26, PitchMax_2, v_21

	if Reach then
		value_25, value_26 = handlersTable.dualYawRange()
		PitchMax_2 = math.rad(SwordConfig.Dual.PitchLowest)
		v_21 = math.rad(SwordConfig.Dual.PitchHighest)
	else
		PitchMax_2 = nil
		v_21 = nil
		value_25 = nil
		value_26 = nil
	end

	local Wipe = unpackOne(self_6, param_25, param_26, param_27, param_28, value_25, value_26, PitchMax_2, v_21)

	if Wipe and Reach then
		Reach = SwordConfig.Dual.Reach
		Wipe.Dual = true
		value_26 = SwordConfig.Dual.Apart / 2
		value_25 = -Reach
		Wipe.Yaw2 = value_26 + math.clamp(value_23, value_25, Reach)
		local PitchMax_3 = PitchMax_2 or Steer.PitchMin

		if Wipe.Wipe > 0 then
			PitchMax_2 = Steer.PitchMax
		else
			PitchMax_2 = v_21 or Steer.PitchMax
		end

		Wipe.Pitch2 = math.clamp(flag_12, PitchMax_3, PitchMax_2)
		Wipe.Roll2 = (value_24 + math.pi) % (math.pi * 2) - math.pi
	end

	return Wipe
end
handlersTable.unpack = unpack

local function signed8(value_27: number) --[[ Line: 494 ]]
	local v_22 = value_27 * 100 + 0.5
	local v_23 = math.floor(v_22)
	return math.clamp(v_23, -127, 127)
end

local function signed16(value_28: number) --[[ Line: 498 ]]
	local v_24 = value_28 * 10000 + 0.5
	local v_25 = math.floor(v_24)
	return math.clamp(v_25, -32768, 32767)
end

local function packRelay(self_7, value_29: number, value_30: number, value_31: number, X: userdata?, value_32: number?) --[[ Line: 508 ]]
	--[[
	Upvalues:
		[1] = handlersTable
		[2] = SwordConfig
	--]]
	local value_33, value_44, value_45, value_46, v_26 = handlersTable.pack(self_7)
	local value_34, value_41, value_42, value_43 = handlersTable.packBend(self_7)
	local Dual_3 = self_7.Dual
	local value_35 = value_34 == nil and 0 or (Dual_3 and 4 or 2)
	local v_27 = buffer.create((Dual_3 and 6 or 0) + 20 + value_35 + (not X and 0 or (value_32 and 1 or 0) + 18))
	local amount_2 = 20
	local value_36 = (not Dual_3 or (self_7.Sheathed or self_7.Cutting)) and 0 or SwordConfig.Dual.Apart / 2
	local value_37, value_38

	if Dual_3 then
		local value_39, value_40
		value_37, value_39, value_40 = handlersTable.packSecond(self_7)
		value_38 = value_37 * 10000 + 0.5
		value_37 = math.floor(value_38)
		value_38 = math.clamp(value_37, -32768, 32767)
		buffer.writei16(v_27, amount_2, value_38)
		value_38 = amount_2 + 2
		value_37 = value_39 * 10000 + 0.5
		value_39 = math.floor(value_37)
		value_37 = math.clamp(value_39, -32768, 32767)
		buffer.writei16(v_27, value_38, value_37)
		value_38 = amount_2 + 4
		value_37 = value_40 * 10000 + 0.5
		value_40 = math.floor(value_37)
		value_37 = math.clamp(value_40, -32768, 32767)
		buffer.writei16(v_27, value_38, value_37)
		amount_2 = amount_2 + 6
	end

	if value_34 then
		value_38 = value_34 * 100 + 0.5
		value_37 = math.floor(value_38)
		value_38 = math.clamp(value_37, -127, 127)
		buffer.writei8(v_27, amount_2, value_38)
		value_38 = amount_2 + 1
		value_37 = value_41 * 100 + 0.5
		value_41 = math.floor(value_37)
		value_37 = math.clamp(value_41, -127, 127)
		buffer.writei8(v_27, value_38, value_37)

		if Dual_3 then
			value_38 = amount_2 + 2
			value_37 = value_42 * 100 + 0.5
			value_42 = math.floor(value_37)
			value_37 = math.clamp(value_42, -127, 127)
			buffer.writei8(v_27, value_38, value_37)
			value_38 = amount_2 + 3
			value_37 = value_43 * 100 + 0.5
			value_43 = math.floor(value_37)
			value_37 = math.clamp(value_43, -127, 127)
			buffer.writei8(v_27, value_38, value_37)
		end

		amount_2 = amount_2 + value_35
	end

	if X then
		value_35, value_38, value_37 = X:ToOrientation()
		buffer.writef32(v_27, amount_2, X.X)
		local v_28 = amount_2 + 4
		buffer.writef32(v_27, v_28, X.Y)
		v_28 = amount_2 + 8
		buffer.writef32(v_27, v_28, X.Z)
		v_28 = amount_2 + 12
		local v_29 = value_35 * 10000 + 0.5
		local v_30 = math.floor(v_29)
		v_29 = math.clamp(v_30, -32768, 32767)
		buffer.writei16(v_27, v_28, v_29)
		v_28 = amount_2 + 14
		v_29 = value_38 * 10000 + 0.5
		value_38 = math.floor(v_29)
		v_29 = math.clamp(value_38, -32768, 32767)
		buffer.writei16(v_27, v_28, v_29)
		v_28 = amount_2 + 16
		v_29 = value_37 * 10000 + 0.5
		value_37 = math.floor(v_29)
		v_29 = math.clamp(value_37, -32768, 32767)
		buffer.writei16(v_27, v_28, v_29)

		if value_32 then
			v_28 = amount_2 + 18
			amount_2 = value_32 % (math.pi * 2) / (math.pi * 2) * 255 + 0.5
			v_29 = math.floor(amount_2) % 256
			buffer.writeu8(v_27, v_28, v_29)
		end
	end

	buffer.writef64(v_27, 0, value_30)
	value_43 = (value_30 - value_29) * 1000 + 0.5
	value_42 = math.floor(value_43)
	value_43 = math.clamp(value_42, -32768, 32767)
	buffer.writei16(v_27, 8, value_43)
	value_43 = (value_33 - value_36) * 10000 + 0.5
	local v_31 = math.floor(value_43)
	value_43 = math.clamp(v_31, -32768, 32767)
	buffer.writei16(v_27, 10, value_43)
	value_43 = value_44 * 10000 + 0.5
	value_44 = math.floor(value_43)
	value_43 = math.clamp(value_44, -32768, 32767)
	buffer.writei16(v_27, 12, value_43)
	value_43 = value_45 * 10000 + 0.5
	value_45 = math.floor(value_43)
	value_43 = math.clamp(value_45, -32768, 32767)
	buffer.writei16(v_27, 14, value_43)
	value_43 = value_46 * 10000 + 0.5
	value_46 = math.floor(value_43)
	value_43 = math.clamp(value_46, 0, 65535)
	buffer.writeu16(v_27, 16, value_43)
	buffer.writeu8(v_27, 18, v_26)
	v_26 = math.clamp(value_31, 1, 15) + (Dual_3 and 16 or 0) + (value_34 and 32 or 0) + (X and 64 or 0) + (self_7.Mirror and not Dual_3 and 128 or 0)
	buffer.writeu8(v_27, 19, v_26)
	return v_27
end
handlersTable.packRelay = packRelay

local function relayMirror(self_8) --[[ Line: 562 ]]
	if typeof(self_8) == "buffer" and buffer.len(self_8) >= 20 then
		return buffer.readu8(self_8, 19) // 128 % 2 == 1
	else
		return false
	end
end
handlersTable.relayMirror = relayMirror

local function relayParts(param_29: buffer) --[[ Line: 573 ]]
	local flag_13 = buffer.len(param_29)
	local value_47 = buffer.readu8(param_29, 19)
	local value_48 = value_47 // 16 % 2 == 1
	local value_49 = value_47 // 32 % 2 == 1
	local value_50 = (value_48 and 6 or 0) + 20 + (value_49 and (value_48 and 4 or 2) or 0)
	local value_51 = value_47 // 64 % 2 == 1

	if flag_13 < value_50 + (value_51 and 18 or 0) then
		return nil, false, false, nil
	else
		flag_13 = value_47 % 16

		if value_51 then
			return flag_13, value_48, value_49, value_50
		else
			return flag_13, value_48, value_49, nil
		end
	end
end

local function unpackRelay(self_9) --[[ Line: 591 ]]
	--[[
	Upvalues:
		[1] = relayParts
		[2] = SwordConfig
	--]]
	if typeof(self_9) ~= "buffer" or buffer.len(self_9) < 20 then
		return nil, 0, 0, 0, 0, 0, 0, 1, nil, nil, nil, nil, nil, nil, nil
	end

	local flag_14, value_81, value_57 = relayParts(self_9)

	if flag_14 == nil then
		return nil, 0, 0, 0, 0, 0, 0, 1, nil, nil, nil, nil, nil, nil, nil
	end

	local value_52 = buffer.readf64(self_9, 0)
	local v_33 = value_52 - buffer.readi16(self_9, 8) / 1000
	local value_53 = (value_81 and 6 or 0) + 20
	local value_54 = buffer.readu8(self_9, 18)

	if value_81 then
		if value_54 // 2 % 2 == 0 then
			local value_55 = value_54 // 32 % 2 == 0
		else
			local value_55 = false
		end
	else
		local value_55 = value_81
	end

	local v_34 = buffer.readi16(self_9, 10) / 10000 + (not value_55 and 0 or SwordConfig.Dual.Apart / 2)
	local value_55 = buffer.readi16(self_9, 12) / 10000
	local v_35 = buffer.readi16(self_9, 14) / 10000
	local v_36 = buffer.readu16(self_9, 16) / 10000
	local v_37

	if value_81 then
		v_37 = buffer.readi16(self_9, 20) / 10000
	else
		v_37 = nil
	end

	local v_38

	if value_81 then
		v_38 = buffer.readi16(self_9, 22) / 10000
	else
		v_38 = nil
	end

	local v_39

	if value_81 then
		v_39 = buffer.readi16(self_9, 24) / 10000
	else
		v_39 = nil
	end

	local v_40

	if value_57 then
		v_40 = buffer.readi8(self_9, value_53) / 100
	else
		v_40 = nil
	end

	local value_56, v_41

	if value_57 then
		value_56 = value_53 + 1
		v_41 = buffer.readi8(self_9, value_56) / 100
	else
		v_41 = nil
	end

	local v_42

	if value_57 and value_81 then
		value_56 = value_53 + 2
		v_42 = buffer.readi8(self_9, value_56) / 100
	else
		v_42 = nil
	end

	if not (value_57 and value_81) then
		return v_33, v_34, value_55, v_35, v_36, value_54, value_52, flag_14, v_37, v_38, v_39, v_40, v_41, v_42, nil
	end

	value_57 = value_53 + 3
	return v_33, v_34, value_55, v_35, v_36, value_54, value_52, flag_14, v_37, v_38, v_39, v_40, v_41, v_42, buffer.readi8(self_9, value_57) / 100
end
handlersTable.unpackRelay = unpackRelay

local function relayBody(self_10) --[[ Line: 623 ]]
	--[[
	Upvalues:
		[1] = relayParts
	--]]
	if typeof(self_10) ~= "buffer" or buffer.len(self_10) < 20 then
		return nil
	end

	local v_43, value_59, value_58, value_82 = relayParts(self_10)

	if value_82 == nil then
		return nil
	end

	value_58 = buffer.readf32(self_10, value_82)
	v_43 = value_82 + 4
	value_59 = buffer.readf32(self_10, v_43)
	v_43 = value_82 + 8
	local flag_15 = buffer.readf32(self_10, v_43)

	if value_58 ~= value_58 or (value_59 ~= value_59 or flag_15 ~= flag_15) then
		return nil
	end

	local cFrame = CFrame.new(value_58, value_59, flag_15)
	value_58 = value_82 + 12
	value_59 = buffer.readi16(self_10, value_58) / 10000
	value_58 = value_82 + 14
	local value_60 = buffer.readi16(self_10, value_58) / 10000
	value_58 = value_82 + 16
	return cFrame * CFrame.fromOrientation(value_59, value_60, buffer.readi16(self_10, value_58) / 10000)
end
handlersTable.relayBody = relayBody

local function relayStride(self_11) --[[ Line: 640 ]]
	--[[
	Upvalues:
		[1] = relayParts
	--]]
	if typeof(self_11) ~= "buffer" or buffer.len(self_11) < 20 then
		return nil
	end

	local v_45, _, value_61, value_83 = relayParts(self_11)

	if value_83 == nil or buffer.len(self_11) < value_83 + 18 + 1 then
		return nil
	end

	value_61 = value_83 + 18
	return buffer.readu8(self_11, value_61) / 255 * 2 * math.pi
end
handlersTable.relayStride = relayStride

local function limit(self_12, Sheathed_4, value_62: number, value_63: number, param_30: number?) --[[ Line: 655 ]]
	--[[
	Upvalues:
		[1] = handlersTable
		[2] = SwordConfig
		[3] = Steer
	--]]
	local v_47 = handlersTable.copy(Sheathed_4)
	local MaxSpeedSlack = SwordConfig.Net.MaxSpeedSlack

	if Sheathed_4.Cutting then
		if not (self_12.Cutting or self_12.Sheathed) then
			return handlersTable.copy(self_12)
		end

		local Arc = not self_12.Cutting and (param_30 or 0) or self_12.Arc
		local GuardMaxSpeed = Steer.MaxSpeed * value_63 * MaxSpeedSlack * value_62
		local value_64 = Arc + GuardMaxSpeed
		GuardMaxSpeed = handlersTable.cutting(self_12.Yaw, self_12.Pitch, (math.clamp(Sheathed_4.Arc, Arc, value_64)))
		GuardMaxSpeed.Dual = Sheathed_4.Dual
		return GuardMaxSpeed
	end

	if Sheathed_4.Sheathed or (self_12.Sheathed or self_12.Cutting) then
		return v_47
	end

	local GuardMaxSpeed = not (Sheathed_4.Guard and self_12.Guard) and 1 or Steer.GuardMaxSpeed
	local value_64 = Steer.MaxSpeed * value_63 * GuardMaxSpeed * MaxSpeedSlack * value_62
	local Pitch_4 = self_12.Pitch
	local Pitch_5 = Sheathed_4.Pitch
	local value_65 = (Pitch_4 + Pitch_5) / 2
	local Arc = math.cos(value_65)
	value_65 = math.max(Arc, 0.3)
	Arc = (Sheathed_4.Yaw - self_12.Yaw) * value_65
	local value_66 = Pitch_5 - Pitch_4
	local value_67 = Arc * Arc + value_66 * value_66
	value_66 = math.sqrt(value_67)

	if value_64 < value_66 then
		value_67 = value_64 / value_66
		v_47.Yaw = self_12.Yaw + (Sheathed_4.Yaw - self_12.Yaw) * value_67
		v_47.Pitch = self_12.Pitch + (Sheathed_4.Pitch - self_12.Pitch) * value_67
	end

	value_67 = Steer.EdgeTurnRate * 3 * value_62
	Arc = (Sheathed_4.Roll - self_12.Roll + math.pi) % (math.pi * 2) - math.pi
	local value_68 = -value_67
	v_47.Roll = (self_12.Roll + math.clamp(Arc, value_68, value_67) + math.pi) % (math.pi * 2) - math.pi

	if Sheathed_4.Dual and self_12.Dual then
		local Pitch2_3 = self_12.Pitch2
		local Pitch2_4 = Sheathed_4.Pitch2
		local value_69 = (Pitch2_3 + Pitch2_4) / 2
		local value_70 = math.cos(value_69)
		value_69 = math.max(value_70, 0.3)
		value_70 = (Sheathed_4.Yaw2 - self_12.Yaw2) * value_69
		local value_71 = Pitch2_4 - Pitch2_3
		local value_72 = value_70 * value_70 + value_71 * value_71
		value_70 = math.sqrt(value_72)

		if value_64 < value_70 then
			value_72 = value_64 / value_70
			v_47.Yaw2 = self_12.Yaw2 + (Sheathed_4.Yaw2 - self_12.Yaw2) * value_72
			v_47.Pitch2 = self_12.Pitch2 + (Sheathed_4.Pitch2 - self_12.Pitch2) * value_72
		end

		value_70 = (Sheathed_4.Roll2 - self_12.Roll2 + math.pi) % (math.pi * 2) - math.pi
		value_64 = -value_67
		v_47.Roll2 = (self_12.Roll2 + math.clamp(value_70, value_64, value_67) + math.pi) % (math.pi * 2) - math.pi
	end

	local value_70 = value_62 / Steer.ThrustOutTime * MaxSpeedSlack
	value_64 = Sheathed_4.Thrust - self_12.Thrust
	v_47.Thrust = self_12.Thrust + math.clamp(value_64, -1, value_70)
	return v_47
end
handlersTable.limit = limit

local function over(self_13, Sheathed_5, value_73: number, value_74: number, param_31: number?) --[[ Line: 707 ]]
	--[[
	Upvalues:
		[1] = SwordConfig
		[2] = Steer
	--]]
	if Sheathed_5.Cutting then
		if not (self_13.Cutting or self_13.Sheathed) then
			return 0
		end

		local v_49 = not self_13.Cutting and (param_31 or 0) or self_13.Arc
		return (Sheathed_5.Arc - v_49) / (Steer.MaxSpeed * value_74 * Pitch_6 * value_73)
	end

	if Sheathed_5.Sheathed or (self_13.Sheathed or self_13.Cutting) then
		return 0
	end

	local v_49 = not (Sheathed_5.Guard and self_13.Guard) and 1 or Steer.GuardMaxSpeed
	local value_75 = Steer.MaxSpeed * value_74 * v_49 * SwordConfig.Net.MaxSpeedSlack * value_73
	local Pitch_6 = self_13.Pitch
	local Pitch_7 = Sheathed_5.Pitch
	local value_76 = (Pitch_6 + Pitch_7) / 2
	local value_77 = math.cos(value_76)
	value_76 = math.max(value_77, 0.3)
	value_77 = (Sheathed_5.Yaw - self_13.Yaw) * value_76
	value_76 = Pitch_7 - Pitch_6
	local v_50 = value_77 * value_77 + value_76 * value_76
	value_77 = math.sqrt(v_50)

	if Sheathed_5.Dual and self_13.Dual then
		local Pitch2_5 = self_13.Pitch2
		local Pitch2_6 = Sheathed_5.Pitch2
		local value_78 = (Pitch2_5 + Pitch2_6) / 2
		local value_79 = math.cos(value_78)
		value_78 = math.max(value_79, 0.3)
		value_79 = (Sheathed_5.Yaw2 - self_13.Yaw2) * value_78
		local value_80 = Pitch2_6 - Pitch2_5
		local v_51 = value_79 * value_79 + value_80 * value_80
		value_79 = math.sqrt(v_51)
		value_77 = math.max(value_77, value_79)
	end

	return value_77 / value_75
end
handlersTable.over = over

return handlersTable
