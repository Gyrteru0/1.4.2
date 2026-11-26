-- [[ game.ReplicatedStorage.Shared.BladeClash ]]
-- Decompiled with x2125.xyz
local SwordConfig = require(script.Parent.SwordConfig)
local Body = require(script.Parent.Body)
local Clash = SwordConfig.Clash
local strikesThroughTable = {}

local function lever(param: number) --[[ Line: 131 ]]
	--[[
	Upvalues:
		[1] = Clash
	--]]
	return math.max(param, Clash.LeastLever)
end

local function fromHands(self: vector, value: vector, value_2: vector) --[[ Line: 139 ]]
	--[[
	Upvalues:
		[1] = Body
		[2] = SwordConfig
	--]]
	local position = value - self
	local Magnitude = position.Magnitude

	if Magnitude < 1e-6 then
		return Body.HILT_BACK
	end

	local v_1 = (value_2 - self):Dot(position / Magnitude)
	position = -Body.HILT_BACK
	local value_3 = math.clamp(v_1, position, Magnitude)
	v_1 = SwordConfig.Blade.GuardOffset + value_3
	return math.abs(v_1)
end
strikesThroughTable.fromHands = fromHands

local function firmness(self_2: boolean, flag: number, param_2: number, flag_2: boolean?, flag_3: boolean?, flag_4: boolean?, flag_5: boolean?, value_4: number?, flag_6: boolean?) --[[ Line: 153 ]]
	--[[
	Upvalues:
		[1] = Clash
		[2] = SwordConfig
	--]]
	local v_2

	if flag_3 then
		v_2 = Clash.WipeFirm
	elseif self_2 and flag < Clash.ParrySpeedLimit then
		v_2 = Clash.GuardFirm
	elseif flag_2 then
		v_2 = Clash.DrawCutFirm
	else
		v_2 = Clash.Firm
	end

	if flag_4 then
		v_2 = v_2 * SwordConfig.Dual.Firm

		if flag_2 then
			v_2 = v_2 * SwordConfig.Dual.DrawCutFirm
		end
	end

	if flag_5 and not flag_3 then
		v_2 = v_2 * SwordConfig.Single.Firm
	end

	if flag_6 and not flag_3 then
		v_2 = v_2 * SwordConfig.OneHand.Firm
	end

	if value_4 and not flag_3 then
		v_2 = v_2 * value_4
	end

	local value_5 = math.clamp(param_2, 0, 1)
	return v_2 * (Clash.BrokenFirm + (1 - Clash.BrokenFirm) * value_5 ^ 0.7)
end
strikesThroughTable.firmness = firmness

local function weightAt(Cutting) --[[ Line: 181 ]]
	--[[
	Upvalues:
		[1] = Clash
		[2] = strikesThroughTable
	--]]
	local value_6 = Clash.Leverage / math.max(Cutting.Radius, Clash.LeastLever)
	return strikesThroughTable.firmness(Cutting.Guard, Cutting.Speed, Cutting.Poise, Cutting.Cutting, Cutting.Wiping, Cutting.Dual, Cutting.Single, Cutting.Firm, Cutting.Lone) * value_6 * value_6
end

local function atCutEnd(self_3, param_3: boolean?) --[[ Line: 194 ]]
	--[[
	Upvalues:
		[1] = Body
	--]]
	if self_3.Cutting ~= true then
		return false
	end

	local Sweep = Body.drawPlan(self_3.Yaw, self_3.Pitch, self_3.Dual, param_3).Sweep
	local flag_7

	if Sweep == nil then
		flag_7 = false
	else
		flag_7 = self_3.Arc >= math.rad(Sweep) * 0.75
	end

	return flag_7
end
strikesThroughTable.atCutEnd = atCutEnd

local function drawCutting(self_4: boolean?, param_4, param_5: number) --[[ Line: 210 ]]
	--[[
	Upvalues:
		[1] = SwordConfig
	--]]
	if self_4 == true then
		return param_4 ~= "Iai" and true or param_5 < SwordConfig.Iai.HoldBlocks
	else
		return false
	end
end
strikesThroughTable.drawCutting = drawCutting

local function strikesThrough(self_5, flag_8, Cutting_2, param_6, param_7: boolean) --[[ Line: 224 ]]
	if self_5.Cutting ~= true then
		return false
	end

	local flag_9

	if flag_8 == "Iai" then
		if Cutting_2.Cutting == true then
			flag_9 = param_6 == "Iai"
		else
			flag_9 = false
		end

		return not flag_9
	end

	if self_5.Dual == true and (Cutting_2.Cutting == true and Cutting_2.Single == true) then
		return false
	end

	if self_5.Dual == true then
		flag_9 = not param_7
	else
		flag_9 = false
	end

	return flag_9
end
strikesThroughTable.strikesThrough = strikesThrough

local function thrown(self_6: vector, value_7: vector, flag_10) --[[ Line: 246 ]]
	--[[
	Upvalues:
		[1] = SwordConfig
		[2] = Clash
	--]]
	local DrawPush

	if flag_10 == "Iai" then
		DrawPush = SwordConfig.Iai.DrawPush
	else
		DrawPush = SwordConfig.Dual.DrawPush
	end

	return self_6 + (value_7 - self_6) * DrawPush, Clash.MaxKnock * DrawPush
end
strikesThroughTable.thrown = thrown

local function sideKnock(delta: vector, value_8: vector, value_9: vector) --[[ Line: 257 ]]
	--[[
	Upvalues:
		[1] = Clash
		[2] = SwordConfig
	--]]
	local Magnitude_2 = delta.Magnitude

	if Magnitude_2 < Clash.MinPush then
		return value_9, nil
	end

	local Dual = SwordConfig.Dual
	local value_10 = (Vector3.new(delta.X, 0, delta.Z).Magnitude / Magnitude_2 - Dual.SideTo) / (Dual.SideFrom - Dual.SideTo)
	local value_11 = math.clamp(value_10, 0, 1)

	if value_11 <= 0 then
		return value_9, nil
	end

	value_10 = 1 + (Dual.SideKnock - 1) * value_11
	return value_8 + (value_9 - value_8) * value_10, Clash.MaxKnock * value_10
end
strikesThroughTable.sideKnock = sideKnock

local function parried(self_7: boolean, param_8: number) --[[ Line: 273 ]]
	--[[
	Upvalues:
		[1] = Clash
	--]]
	if self_7 then
		self_7 = param_8 < Clash.ParrySpeedLimit
	end

	return self_7
end
strikesThroughTable.parried = parried

local function blocksDraw(self_8, Cutting_3) --[[ Line: 289 ]]
	local Blocks = self_8.Blocks

	if Blocks == nil or (self_8.Cutting == true or (self_8.Wiping == true or Cutting_3.Cutting ~= true)) then
		return false
	elseif Cutting_3.Style == "Iai" and self_8.Speed < (Blocks.IaiSwing or 0) then
		return false
	else
		return Cutting_3.Dual ~= true and true or self_8.Poise >= (Blocks.DualPoise or 0)
	end
end
strikesThroughTable.blocksDraw = blocksDraw

local function deflects(self_9, Cutting_4) --[[ Line: 304 ]]
	--[[
	Upvalues:
		[1] = Clash
	--]]
	local Deflect = Clash.Deflect
	local flag_11

	if self_9.Cutting == true and (self_9.Dual ~= true and (self_9.Speed >= Deflect.Speed and Cutting_4.Cutting ~= true)) then
		flag_11 = Cutting_4.Speed < Deflect.Still
	else
		flag_11 = false
	end

	return flag_11
end
strikesThroughTable.deflects = deflects

local function deflected(self_10, Velocity, value_12: vector) --[[ Line: 314 ]]
	--[[
	Upvalues:
		[1] = Clash
	--]]
	local Deflect_2 = Clash.Deflect
	local v_3 = Clash.MaxKnock * Deflect_2.Most
	local value_13 = value_12 - Velocity.Velocity
	local Unit = self_10.Velocity - Velocity.Dir * self_10.Velocity:Dot(Velocity.Dir)

	if Unit.Magnitude < 0.001 then
		Unit = value_13 - Velocity.Dir * value_13:Dot(Velocity.Dir)
	end

	if Unit.Magnitude < 0.001 then
		return value_12, v_3
	end

	local Unit_2 = Unit.Unit
	Unit = value_13:Dot(Unit_2)
	return value_12 + Unit_2 * (math.max(Unit, Deflect_2.Push) - Unit), v_3
end
strikesThroughTable.deflected = deflected

local function push(Velocity_2, Velocity_3, flag_12: boolean) --[[ Line: 336 ]]
	--[[
	Upvalues:
		[1] = Clash
		[2] = strikesThroughTable
	--]]
	local value_14 = Velocity_2.Velocity - Velocity_3.Velocity
	local Unit_3 = Velocity_2.Dir:Cross(Velocity_3.Dir)

	if Unit_3.Magnitude < 0.05 then
		if Velocity_2.Dir:Dot(Velocity_3.Dir) >= 0 then
			local Unit_4 = Velocity_2.Dir + Velocity_3.Dir
		else
			local Unit_4 = Velocity_2.Dir - Velocity_3.Dir
		end

		local Unit_5 = Unit_4.Unit
		Unit_3 = value_14 - Unit_5 * value_14:Dot(Unit_5)

		if Unit_3.Magnitude < 0.0001 then
			return Velocity_2.Velocity, Velocity_3.Velocity
		end
	end

	local Unit_5 = Unit_3.Unit
	Unit_3 = value_14:Dot(Unit_5)

	if Unit_3 < 0 then
		local v_4 = -Unit_5
		Unit_3 = -Unit_3
	end

	local v_5 = Clash.MinPush
	local Unit_4 = math.max(Unit_3, v_5)

	if flag_12 then
		v_5 = Clash.ParryRestitution
	else
		v_5 = Clash.Restitution
	end

	local value_15 = 1 + v_5
	local value_16 = Clash.Leverage / math.max(Velocity_2.Radius, Clash.LeastLever)
	local value_17 = strikesThroughTable.firmness(Velocity_2.Guard, Velocity_2.Speed, Velocity_2.Poise, Velocity_2.Cutting, Velocity_2.Wiping, Velocity_2.Dual, Velocity_2.Single, Velocity_2.Firm, Velocity_2.Lone) * value_16 * value_16
	local value_18 = Clash.Leverage / math.max(Velocity_3.Radius, Clash.LeastLever)
	local value_19 = strikesThroughTable.firmness(Velocity_3.Guard, Velocity_3.Speed, Velocity_3.Poise, Velocity_3.Cutting, Velocity_3.Wiping, Velocity_3.Dual, Velocity_3.Single, Velocity_3.Firm, Velocity_3.Lone) * value_18 * value_18
	value_18 = value_17 + value_19
	return Velocity_2.Velocity - Unit_5 * (value_15 * value_19 / value_18 * Unit_4), Velocity_3.Velocity + Unit_5 * (value_15 * value_17 / value_18 * Unit_4)
end

local function outcome(Velocity_4, value_20: vector, param_9: number?, param_10: number, param_11: boolean) --[[ Line: 364 ]]
	--[[
	Upvalues:
		[1] = Clash
		[2] = strikesThroughTable
	--]]
	local Velocity_5 = Velocity_4.Velocity
	local flag_13 = Velocity_5.Magnitude > Clash.MinPush
	local v_6 = value_20:Dot(Velocity_5)

	if flag_13 then
		local flag_14 = v_6 > 0
	else
		local flag_14 = flag_13
	end

	local position_2 = value_20 - Velocity_5
	local position_3 = position_2 - Velocity_4.Dir * position_2:Dot(Velocity_4.Dir)
	local state_table = {
		["Magnitude"] = nil,
		["HILT_BACK"] = nil,
		["Dot"] = nil,
		["clamp"] = nil,
		["Blade"] = nil,
		["GuardOffset"] = nil,
		["abs"] = nil,
		["fromHands"] = nil,
		["WipeFirm"] = 0,
		["GuardFirm"] = false,
		["Firm"] = false,
		["Dual"] = false,
		["Single"] = false,
		["Through"] = param_11,
		["Knock"] = value_20,
		["Most"] = param_9,
		["Recover"] = strikesThroughTable.recoverTime(position_2.Magnitude, Velocity_4.Poise, flag_14)
	}

	if flag_13 then
		flag_13 = v_6 < 0
	end

	state_table.Settle = flag_13
	state_table.Carried = flag_14
	state_table.Change = param_10
	state_table.Turn = position_3.Magnitude / math.max(Velocity_4.Radius, Clash.LeastLever)
	return state_table
end

local function knockedAside(Speed, Carried, Speed_2, Carried_2) --[[ Line: 394 ]]
	--[[
	Upvalues:
		[1] = Clash
	--]]
	if Carried.Carried == Carried_2.Carried then
		local value_21 = 1 + Clash.LeverTie

		if Carried.Turn > Carried_2.Turn * value_21 then
			return true, false
		elseif Carried_2.Turn > Carried.Turn * value_21 then
			return false, true
		elseif Speed.Speed == Speed_2.Speed then
			return true, true
		else
			return Speed.Speed < Speed_2.Speed, Speed_2.Speed < Speed.Speed
		end
	else
		return Carried_2.Carried, Carried.Carried
	end
end

local function resolve(self_11, Velocity_6) --[[ Line: 412 ]]
	--[[
	Upvalues:
		[1] = strikesThroughTable
		[2] = push
		[3] = outcome
		[4] = Clash
		[5] = knockedAside
	--]]
	local flag_15 = strikesThroughTable.parried(self_11.Guard, self_11.Speed)
	local flag_16 = strikesThroughTable.parried(Velocity_6.Guard, Velocity_6.Speed)
	local flag_17 = strikesThroughTable.blocksDraw(self_11, Velocity_6)
	local flag_18 = strikesThroughTable.blocksDraw(Velocity_6, self_11)
	local IaiStagger = flag_15 or flag_17
	flag_15 = flag_16 or flag_18
	flag_16 = strikesThroughTable.deflects(self_11, Velocity_6)

	if flag_16 then
		flag_16 = not flag_18
	end

	local flag_19 = strikesThroughTable.deflects(Velocity_6, self_11)

	if flag_19 then
		flag_19 = not flag_17
	end

	local flag_20

	if IaiStagger == flag_15 then
		flag_20 = false
	else
		flag_20 = not (flag_16 or flag_19)
	end

	local flag_21 = strikesThroughTable.strikesThrough(self_11, self_11.Style, Velocity_6, Velocity_6.Style, flag_15)

	if flag_21 then
		flag_21 = not flag_18
	end

	local flag_22 = strikesThroughTable.strikesThrough(Velocity_6, Velocity_6.Style, self_11, self_11.Style, IaiStagger)

	if flag_22 then
		flag_22 = not flag_17
	end

	local flag_23 = flag_21 or flag_16
	local flag_24 = flag_22 or flag_19
	local value_22, value_23 = push(self_11, Velocity_6, flag_20)
	local KnockedAside = nil

	if flag_21 then
		value_23, flag_21 = strikesThroughTable.thrown(Velocity_6.Velocity, value_23, self_11.Style)
	else
		flag_21 = nil
	end

	if flag_22 then
		value_22, KnockedAside = strikesThroughTable.thrown(self_11.Velocity, value_22, Velocity_6.Style)
	end

	if flag_16 then
		value_23, flag_21 = strikesThroughTable.deflected(self_11, Velocity_6, value_23)
	end

	if flag_19 then
		value_22, KnockedAside = strikesThroughTable.deflected(Velocity_6, self_11, value_22)
	end

	if flag_17 then
		flag_17 = Velocity_6.Style == "Iai"
	end

	if flag_18 then
		flag_18 = self_11.Style == "Iai"
	end

	if flag_18 then
		value_23, flag_21 = strikesThroughTable.deflected(self_11, Velocity_6, value_23)
	end

	if flag_17 then
		value_22, KnockedAside = strikesThroughTable.deflected(Velocity_6, self_11, value_22)
	end

	if self_11.Dual and not (self_11.Cutting or flag_15) then
		local KnockedAside_2
		value_23, KnockedAside_2 = strikesThroughTable.sideKnock(self_11.Velocity, Velocity_6.Velocity, value_23)
		flag_21 = KnockedAside_2 or flag_21
	end

	if Velocity_6.Dual and not (Velocity_6.Cutting or IaiStagger) then
		local KnockedAside_2
		value_22, KnockedAside_2 = strikesThroughTable.sideKnock(Velocity_6.Velocity, self_11.Velocity, value_22)
		KnockedAside = KnockedAside_2 or KnockedAside
	end

	local KnockedAside_2 = outcome(self_11, value_22, KnockedAside, (value_22 - self_11.Velocity).Magnitude, flag_23)
	KnockedAside = outcome(Velocity_6, value_23, flag_21, (value_23 - Velocity_6.Velocity).Magnitude, flag_24)
	KnockedAside_2.Deflected = flag_19
	KnockedAside.Deflected = flag_16

	if flag_20 then
		KnockedAside_2.Parrying = IaiStagger
		KnockedAside.Parried = IaiStagger
		KnockedAside.Parrying = flag_15
		KnockedAside_2.Parried = flag_15
		KnockedAside_2.Stagger = not flag_15 and 0 or Clash.ParryStagger
		KnockedAside.Stagger = not IaiStagger and 0 or Clash.ParryStagger

		if flag_17 then
			IaiStagger = self_11.Blocks.IaiStagger or 0
			KnockedAside_2.Stagger = math.max(KnockedAside_2.Stagger, IaiStagger)
		end

		if flag_18 then
			IaiStagger = Velocity_6.Blocks.IaiStagger or 0
			KnockedAside.Stagger = math.max(KnockedAside.Stagger, IaiStagger)
		end
	else
		IaiStagger, flag_18 = knockedAside(self_11, KnockedAside_2, Velocity_6, KnockedAside)
		KnockedAside_2.KnockedAside = IaiStagger
		KnockedAside.KnockedAside = flag_18

		if flag_16 or flag_19 then
			KnockedAside_2.KnockedAside = flag_19
			KnockedAside.KnockedAside = flag_16
		end

		KnockedAside_2.Stagger = Clash.ClashStagger + (not KnockedAside_2.KnockedAside and 0 or Clash.SlowerExtraStagger)
		KnockedAside.Stagger = Clash.ClashStagger + (not KnockedAside.KnockedAside and 0 or Clash.SlowerExtraStagger)
	end

	if flag_23 then
		KnockedAside_2.Stagger = 0
	end

	if flag_24 then
		KnockedAside.Stagger = 0
	end

	return KnockedAside_2, KnockedAside
end
strikesThroughTable.resolve = resolve

local function knockOf(self_12: vector, param_12: number, param_13: number, param_14: number, param_15: number?) --[[ Line: 507 ]]
	--[[
	Upvalues:
		[1] = Body
		[2] = Clash
	--]]
	local value_24, value_27 = Body.across(param_12, param_13)
	local value_25 = math.max(param_14, Clash.LeastLever)
	local value_26 = -self_12:Dot(value_27) / value_25
	value_27 = -self_12:Dot(value_24) / value_25
	value_25 = value_26 * value_26 + value_27 * value_27
	value_24 = math.sqrt(value_25)
	local param_16 = param_15 or Clash.MaxKnock

	if param_16 < value_24 then
		value_26 = value_26 * (param_16 / value_24)
		value_27 = value_27 * (param_16 / value_24)
	end

	return value_26, value_27
end
strikesThroughTable.knockOf = knockOf

local function recoverTime(self_13: number, value_28: number, value_29: boolean) --[[ Line: 523 ]]
	--[[
	Upvalues:
		[1] = Clash
	--]]
	local value_30 = self_13 / Clash.HardKnock
	local value_31 = math.clamp(value_30, 0.2, 1.4)
	value_30 = 1 + Clash.LowPoiseRecover * (1 - math.clamp(value_28, 0, 1))
	return Clash.Recover * value_31 * value_30 * (value_29 and 0.4 or 1)
end
strikesThroughTable.recoverTime = recoverTime

return strikesThroughTable
