-- [[ game.ReplicatedStorage.Shared.TempleExit ]]
-- Decompiled with x2125.xyz
local ArenaLayout = require(script.Parent.ArenaLayout)
local TempleGate = require(script.Parent.TempleGate)
local state_table = {
	["inside"] = function(param: vector) --[[ Line: 14 ]]
		--[[
		Upvalues:
			[1] = TempleGate
		--]]
		return TempleGate.inside(param)
	end,
	["GateHeight"] = 8,
	["GateRoom"] = 3,
	["gatePosition"] = function(X: vector) --[[ Line: 23 ]]
		--[[
		Upvalues:
			[1] = ArenaLayout
			[2] = state_table
		--]]
		local Temple = ArenaLayout.Forest.Temple

		if Temple == nil or Temple.Gate == nil then
			return 0, 0, false
		end

		local Unit = Temple.Gate[1]
		local value = Temple.Gate[2]
		local value_2 = (Unit + value) / 2
		local Unit_2 = (value - Unit).Unit
		local value_3 = Temple.Middle - value_2
		Unit = (value_3 - Unit_2 * value_3:Dot(Unit_2)).Unit
		local v_1 = Vector2.new(X.X, X.Z) - value_2
		value_2 = v_1:Dot(Unit_2)
		Unit_2 = v_1:Dot(Unit)
		local value_4 = ArenaLayout.groundAt(X.X, X.Z) + 3.05

		if math.abs(value_2) <= Temple.Gatehouse.Way / 2 + state_table.GateRoom then
			local v_2 = X.Y - value_4
			local v_3 = math.abs(v_2) <= state_table.GateHeight
		else
			local flag = false
		end

		return value_2, Unit_2, value_4
	end,
	["crossed"] = function(flag_2: vector, flag_3: vector) --[[ Line: 40 ]]
		--[[
		Upvalues:
			[1] = TempleGate
			[2] = ArenaLayout
			[3] = state_table
		--]]
		if not TempleGate.inside(flag_2) then
			return false
		end

		if not TempleGate.inside(flag_3) and ArenaLayout.onBossGround(flag_3) then
			return true
		end

		local flag_4, flag_8, flag_9 = state_table.gatePosition(flag_2)
		local flag_10, flag_5
		flag_4, flag_10, flag_5 = state_table.gatePosition(flag_3)
		flag_4 = ArenaLayout.Forest.Temple.Gatehouse.Deep / 2 + state_table.GateRoom

		if flag_9 then
			if flag_5 then
				if flag_8 >= 0 and (flag_8 <= flag_4 and flag_10 < 0) then
					flag_5 = -flag_4 <= flag_10
				else
					flag_5 = false
				end
			end
		else
			flag_5 = flag_9
		end

		return flag_5
	end,
	["within"] = function(flag_6: vector) --[[ Line: 55 ]]
		--[[
		Upvalues:
			[1] = ArenaLayout
			[2] = state_table
		--]]
		if ArenaLayout.onBossGround(flag_6) then
			return true
		end

		local v_7, flag_11, flag_7 = state_table.gatePosition(flag_6)

		if flag_11 > 0 then
			return false
		end

		v_7 = ArenaLayout.Forest.Temple.Gatehouse.Deep / 2 + state_table.GateRoom

		if flag_7 then
			flag_7 = -v_7 <= flag_11
		end

		return flag_7
	end
}
return state_table
