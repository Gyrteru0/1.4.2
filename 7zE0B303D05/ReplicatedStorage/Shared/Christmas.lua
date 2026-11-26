-- [[ game.ReplicatedStorage.Shared.Christmas ]]
-- Decompiled with x2125.xyz
local HttpService = game:GetService("HttpService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local config = {
	["Live"] = false,
	["LiveFrom"] = DateTime.fromUniversalTime(2026, 12, 1).UnixTimestamp,
	["EVENT"] = "Christmas2026",
	["clock"] = function() --[[ Line: 81 ]]
		--[[
		Upvalues:
			[1] = RunService
			[2] = ReplicatedStorage
			[3] = HttpService
		--]]
		if RunService:IsStudio() then
			local ChristmasPretend = ReplicatedStorage:GetAttribute("ChristmasPretend")

			if type(ChristmasPretend) == "string" then
				local v_1, v_2 = pcall(HttpService.JSONDecode, HttpService, ChristmasPretend)

				if v_1 and type(v_2) == "table" then
					v_1 = v_2.At

					if type(v_1) == "number" then
						v_1 = v_2.Since

						if type(v_1) == "number" then
							return v_2.At + (workspace:GetServerTimeNow() - v_2.Since)
						end
					end
				end
			end
		end

		return workspace:GetServerTimeNow()
	end,
	["released"] = function(flag: number?) --[[ Line: 97 ]]
		--[[
		Upvalues:
			[1] = config
			[2] = RunService
			[3] = ReplicatedStorage
		--]]
		if config.Live then
			return true
		end

		local LiveFrom = config.LiveFrom

		if LiveFrom ~= nil and LiveFrom <= (flag or config.clock()) then
			return true
		end

		LiveFrom = RunService:IsStudio()

		if LiveFrom then
			local v_3 = ReplicatedStorage:GetAttribute("StudioChristmasLive") ~= true
		end

		return LiveFrom
	end,
	["releasedFor"] = function(flag_2: userdata?, param: number?) --[[ Line: 111 ]]
		--[[
		Upvalues:
			[1] = config
		--]]
		local flag_3 = config.released(param)

		if not flag_3 then
			if flag_2 == nil then
				flag_3 = false
			else
				flag_3 = flag_2:GetAttribute("DevMenu") ~= nil
			end
		end

		return flag_3
	end,
	["isChristmas"] = function(Event) --[[ Line: 118 ]]
		--[[
		Upvalues:
			[1] = config
		--]]
		local flag_4

		if type(Event) == "table" then
			flag_4 = Event.Only == "Advent" and true or Event.Event == config.EVENT
		else
			flag_4 = false
		end

		return flag_4
	end,
	["hides"] = function(param_2, param_3: userdata?, param_4: number?) --[[ Line: 123 ]]
		--[[
		Upvalues:
			[1] = config
		--]]
		local flag_5 = config.isChristmas(param_2)

		if flag_5 then
			flag_5 = not config.releasedFor(param_3, param_4)
		end

		return flag_5
	end,
	["Spins"] = 1000,
	["From"] = -14,
	["To"] = 36,
	["window"] = function(param_5: number) --[[ Line: 132 ]]
		--[[
		Upvalues:
			[1] = config
		--]]
		local UnixTimestamp = DateTime.fromUniversalTime(param_5, 12, 25).UnixTimestamp
		return UnixTimestamp + config.From * 3600, UnixTimestamp + config.To * 3600
	end,
	["yearOf"] = function(flag_6: number) --[[ Line: 139 ]]
		--[[
		Upvalues:
			[1] = config
		--]]
		local Year = DateTime.fromUnixTimestamp((math.floor(flag_6))):ToUniversalTime().Year
		local flag_7, flag_15 = config.window(Year)

		if flag_7 <= flag_6 and flag_6 < flag_15 then
			return Year
		else
			return nil
		end
	end,
	["Doors"] = {
		{
			["To"] = 500
		},
		{
			["EVENT"] = 10
		},
		{
			["ToUniversalTime"] = 1000
		},
		{
			["doorWindow"] = 30
		},
		{
			["To"] = 750
		},
		{
			["EVENT"] = 50
		},
		{
			["ToUniversalTime"] = 1500
		},
		{
			["To"] = 1000
		},
		{
			["EVENT"] = 15
		},
		{
			["doorWindow"] = 60
		},
		{
			["ToUniversalTime"] = 2000
		},
		{
			["To"] = 1000
		},
		{
			["EVENT"] = 75
		},
		{
			["To"] = 1500
		},
		{
			["Ryo"] = "Sword.CandyCane"
		},
		{
			["EVENT"] = 20
		},
		{
			["ToUniversalTime"] = 2500
		},
		{
			["To"] = 1500
		},
		{
			["doorWindow"] = 60
		},
		{
			["Ryo"] = "Blood.Frost",
			["EVENT"] = 100
		},
		{
			["To"] = 2000
		},
		{
			["EVENT"] = 25
		},
		{
			["ToUniversalTime"] = 3000
		},
		{
			["To"] = 2500,
			["doorWindow"] = 120
		},
		{
			["Ryo"] = "Sword.Evergreen",
			[76] = true
		}
	},
	["ShowFor"] = 518400,
	["doorWindow"] = function(param_6: number, param_7: number) --[[ Line: 181 ]]
		--[[
		Upvalues:
			[1] = config
		--]]
		local UnixTimestamp_2 = DateTime.fromUniversalTime(param_6, 12, param_7).UnixTimestamp
		return UnixTimestamp_2 + config.From * 3600, UnixTimestamp_2 + config.To * 3600
	end,
	["calendarYear"] = function(flag_8: number) --[[ Line: 188 ]]
		--[[
		Upvalues:
			[1] = config
		--]]
		local Year_2 = DateTime.fromUnixTimestamp((math.floor(flag_8))):ToUniversalTime().Year

		for index, entry in { Year_2, Year_2 - 1 } do
			local flag_9 = config.doorWindow(entry, 1)
			local v_5, v_6 = config.doorWindow(entry, #config.Doors)

			if flag_9 > flag_8 or flag_8 >= v_6 + config.ShowFor then
				continue
			end

			return entry
		end

		return nil
	end,
	["openDoors"] = function(flag_10: number) --[[ Line: 202 ]]
		--[[
		Upvalues:
			[1] = config
		--]]
		local flag_11 = config.calendarYear(flag_10)
		local v_7 = {}

		if flag_11 then
			for index_2 = 1, #config.Doors do
				local flag_12, v_8 = config.doorWindow(flag_11, index_2)

				if flag_12 > flag_10 or flag_10 >= v_8 then
					continue
				end

				table.insert(v_7, index_2)
			end
		end

		return flag_11, v_7
	end,
	["doorState"] = function(param_8: number, flag_13: number, param_9: number, flag_14) --[[ Line: 219 ]]
		--[[
		Upvalues:
			[1] = config
		--]]
		if table.find(flag_14, flag_13) then
			return "Opened"
		end

		local v_9, v_10 = config.doorWindow(param_8, flag_13)
		return v_10 <= param_9 and "Missed" or (v_9 <= param_9 and "Open" or "Ahead")
	end
}
return config
