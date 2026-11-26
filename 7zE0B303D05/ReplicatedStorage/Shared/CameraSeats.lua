-- [[ game.ReplicatedStorage.Shared.CameraSeats ]]
-- Decompiled with x2125.xyz
local camera = require(script.Parent.SwordConfig).Camera
local collection = {
	"Distance",
	"Height",
	"Side",
	"LookAt"
}
local state_table = {
	["KEYS"] = collection,
	["isCustom"] = function(flag) --[[ Line: 35 ]]
		--[[
		Upvalues:
			[1] = camera
		--]]
		local flag_2

		if type(flag) == "string" then
			flag_2 = table.find(camera.CustomViews, flag) ~= nil
		else
			flag_2 = false
		end

		return flag_2
	end,
	["isView"] = function(flag_3) --[[ Line: 39 ]]
		--[[
		Upvalues:
			[1] = camera
			[2] = state_table
		--]]
		local flag_4

		if type(flag_3) == "string" then
			flag_4 = camera.Views[flag_3] ~= nil and true or state_table.isCustom(flag_3)
		else
			flag_4 = false
		end

		return flag_4
	end,
	["cleanSeat"] = function(entityState) --[[ Line: 43 ]]
		--[[
		Upvalues:
			[1] = collection
			[2] = camera
		--]]
		if type(entityState) ~= "table" then
			return nil
		end

		local v_1 = {}

		for index, collection_2 in collection do
			local value = entityState[collection_2]

			if type(value) ~= "number" or (value ~= value or (value == (1 / 0) or value == (-1 / 0))) then
				return nil
			end

			local Step = camera.Custom[collection_2]
			local value_2 = math.clamp(value, Step.Min, Step.Max) / Step.Step + 0.5
			local v_2 = math.floor(value_2) * Step.Step
			local v_3 = math.clamp(v_2, Step.Min, Step.Max)
			v_1[collection_2] = tonumber(string.format("%.3f", v_3))
		end

		return v_1
	end,
	["start"] = function() --[[ Line: 60 ]]
		--[[
		Upvalues:
			[1] = camera
		--]]
		local Distance = camera.Views[camera.Custom.Start]
		return {
			["table"] = nil,
			["find"] = nil,
			["CustomViews"] = nil,
			["isCustom"] = nil,
			["Distance"] = Distance.Distance,
			["Height"] = Distance.Height,
			["Side"] = Distance.Side,
			["LookAt"] = Distance.LookAt
		}
	end,
	["clean"] = function(Seats) --[[ Line: 65 ]]
		--[[
		Upvalues:
			[1] = state_table
			[2] = camera
		--]]
		local v_4 = {}

		if type(Seats) == "table" then
			if state_table.isView(Seats.View) then
				local View = Seats.View
			end

			local SeatsTable = Seats.Seats

			if type(SeatsTable) == "table" then
				for index_2, entry in camera.CustomViews do
					local flag_5 = state_table.cleanSeat(SeatsTable[entry])

					if not flag_5 then
						continue
					end

					v_4[entry] = flag_5
				end
			end
		end

		return {
			["find"] = nil,
			["CustomViews"] = nil,
			["View"] = nil,
			["Seats"] = v_4
		}
	end
}
return state_table
