-- [[ game.ReplicatedStorage.Shared.DuelLayout ]]
-- Decompiled with x2125.xyz
local config = {
	["Origin"] = Vector3.new(-6000, 0, 0),
	["Spacing"] = 300,
	["Slots"] = 24,
	["Radius"] = 40,
	["WallRadius"] = 42,
	["StartGap"] = 14,
	["Standing"] = 3.2,
	["Torii"] = {
		["abs"] = 30,
		["floor"] = 14,
		["slotOf"] = 16
	},
	["Lanterns"] = { Vector3.new(-24, 0, -24), Vector3.new(24, 0, 24) },
	["ringFrame"] = function(value: number) --[[ Line: 31 ]]
		--[[
		Upvalues:
			[1] = config
		--]]
		local value_2 = value * config.Spacing
		return CFrame.new(config.Origin + Vector3.new(0, 0, value_2))
	end,
	["slotOf"] = function(value_3: vector) --[[ Line: 35 ]]
		--[[
		Upvalues:
			[1] = config
		--]]
		local X = value_3 - config.Origin
		local X_2 = X.X

		if math.abs(X_2) > config.Spacing / 2 then
			return nil
		else
			local v_1 = X.Z / config.Spacing + 0.5
			X = math.floor(v_1)

			if X < 0 or config.Slots <= X then
				return nil
			else
				return X
			end
		end
	end,
	["inRing"] = function(value_4: vector) --[[ Line: 49 ]]
		--[[
		Upvalues:
			[1] = config
		--]]
		local value_5 = config.slotOf(value_4)

		if value_5 == nil then
			return false
		end

		local X_3 = value_4 - config.ringFrame(value_5).Position
		return X_3.X * X_3.X + X_3.Z * X_3.Z <= config.WallRadius * config.WallRadius
	end,
	["startFrames"] = function(value_6: userdata) --[[ Line: 58 ]]
		--[[
		Upvalues:
			[1] = config
		--]]
		local vector3 = Vector3.new(0, config.Standing, 0)
		local X_4 = (value_6 * CFrame.new(0, 0, config.StartGap / 2)).Position + vector3
		local X_5 = (value_6 * CFrame.new(0, 0, -config.StartGap / 2)).Position + vector3
		local v_2 = CFrame.lookAt(X_4, (Vector3.new(X_5.X, X_4.Y, X_5.Z)))
		return v_2, CFrame.lookAt(X_5, (Vector3.new(X_4.X, X_5.Y, X_4.Z)))
	end
}
return config
