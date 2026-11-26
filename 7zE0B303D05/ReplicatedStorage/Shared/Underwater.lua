-- [[ game.ReplicatedStorage.Shared.Underwater ]]
-- Decompiled with x2125.xyz
local ArenaLayout = require(script.Parent.ArenaLayout)
return {
	["Z"] = 0.16,
	["riverWater"] = 0.24,
	["groundAt"] = 18,
	["streamAt"] = nil,
	["Raised"] = nil,
	["forestFloor"] = nil,
	["channel"] = -0.4,
	["math"] = 0.08,
	["sheet"] = nil,
	["Layers"] = {
		{ 0.17, 0.08 },
		{ 0.34, 0.12 },
		{ 0.56, 0.2 },
		{ 0.78, 0.3 },
		{ 1, 1 }
	},
	["Colour"] = Color3.fromRGB(15, 28, 32),
	["Tint"] = Color3.fromRGB(145, 178, 187),
	["Audio"] = {
		["Contrast"] = -3,
		["Color3"] = -19,
		["LowGain"] = -42
	},
	["channel"] = function(X: vector) --[[ Line: 22 ]]
		--[[
		Upvalues:
			[1] = ArenaLayout
		--]]
		if ArenaLayout.Look ~= "Forest" then
			return false
		end

		local Forest = ArenaLayout.Forest
		local River = Forest.River

		if River and (ArenaLayout.riverAt(X.X, X.Z) < River.Half and (ArenaLayout.riverWater() > X.Y and X.Y > ArenaLayout.groundAt(X.X, X.Z))) then
			return true
		end

		if Forest.Stream then
			for index, entry in { false, true } do
				local flag, v_1, v_2
				flag, v_1, River, v_2 = ArenaLayout.streamAt(X.X, X.Z, entry)
				local value = River - Forest.Raised

				if flag >= v_1 or (X.Y >= value or X.Y <= value - v_2 - 2) then
					continue
				end

				if entry then
					value = ArenaLayout.forestFloor(X.X, X.Z) - Forest.Raised
				else
					value = ArenaLayout.groundAt(X.X, X.Z)
				end

				if value < X.Y then
					return true
				end
			end
		end

		return false
	end,
	["sheet"] = function(Y: vector, param: userdata, value_2: number, flag_2: number, flag_3: number, flag_4: number) --[[ Line: 48 ]]
		local X_2 = param:PointToObjectSpace(Y)

		if flag_3 <= Y.Y and (Y.Y < flag_4 and (X_2.X <= 0.05 and X_2.X >= -flag_2)) then
			local Z = X_2.Z
			X_2 = math.abs(Z) <= value_2 / 2
		else
			X_2 = false
		end

		return X_2
	end
}
