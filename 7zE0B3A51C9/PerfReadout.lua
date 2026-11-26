-- [[ game.StarterPlayer.StarterPlayerScripts.Client.PerfReadout ]]
-- Decompiled with x2125.xyz
local GuiService = game:GetService("GuiService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Stats = game:GetService("Stats")
local UserInputService = game:GetService("UserInputService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local ArenaLayout = require(Shared.ArenaLayout)
local DuelLayout = require(Shared.DuelLayout)
local TempleGate = require(Shared.TempleGate)
local UIState = require(script.Parent.UIState)
local v_1 = {}

local function series() --[[ Line: 81 ]]
	return {
		0,
		["Count"] = 0,
		["Most"] = 0
	}
end

local function add(Count, value: number?) --[[ Line: 85 ]]
	if type(value) == "number" and value == value then
		Count.Total = Count.Total + value
		Count.Count = Count.Count + 1
		Count.Most = math.max(Count.Most, value)
	end
end

local function average(Count_2) --[[ Line: 93 ]]
	return Count_2.Count <= 0 and 0 or Count_2.Total / Count_2.Count
end

local function pingText(Count_3) --[[ Line: 99 ]]
	if Count_3.Count == 0 then
		return "n/a"
	end

	local v_2 = (Count_3.Count <= 0 and 0 or Count_3.Total / Count_3.Count) + 0.5
	local v_3 = math.floor(v_2)
	v_2 = Count_3.Most + 0.5
	return string.format("avg %d ms, worst %d ms", v_3, (math.floor(v_2)))
end

local function rateText(Count_4) --[[ Line: 106 ]]
	return Count_4.Count == 0 and "n/a" or string.format("%.1f kB/s (peak %.1f)", Count_4.Count <= 0 and 0 or Count_4.Total / Count_4.Count, Count_4.Most)
end

local function networkStat(param: string) --[[ Line: 114 ]]
	--[[
	Upvalues:
		[1] = Stats
	--]]
	local function v_4() --[[ Line: 115 ]]
		--[[
		Upvalues:
			[1] = Stats
			[2] = param
		--]]
		return Stats.Network.ServerStatsItem[param]:GetValue()
	end

	local flag, flag_9 = pcall(v_4)

	if flag and type(flag_9) == "number" then
		return flag_9
	else
		return nil
	end
end

local function deviceKind() --[[ Line: 122 ]]
	--[[
	Upvalues:
		[1] = GuiService
		[2] = UserInputService
	--]]
	if GuiService:IsTenFootInterface() then
		return "Console"
	end

	if not UserInputService.TouchEnabled or (UserInputService.KeyboardEnabled or UserInputService.MouseEnabled) then
		return "PC"
	end

	local camera = workspace.CurrentCamera

	if camera then
		local v_6 = math.min(camera.ViewportSize.X, camera.ViewportSize.Y)
	else
		local amount = 0
	end

	return camera > 600 and "Tablet" or "Phone"
end
v_1.deviceKind = deviceKind

local function tagsNow() --[[ Line: 138 ]]
	--[[
	Upvalues:
		[1] = Stats
	--]]
	local flagTable, collection_5 = pcall(function() --[[ Line: 139 ]]
		return Enum.DeveloperMemoryTag:GetEnumItems()
	end)

	if flagTable then
		flagTable = {}

		for index, collection in collection_5 do
			local GetMemoryUsageMbForTag, v_8 = pcall(Stats.GetMemoryUsageMbForTag, Stats, collection)

			if not GetMemoryUsageMbForTag or (type(v_8) ~= "number" or v_8 ~= v_8) then
				continue
			end

			flagTable[collection.Name] = v_8
			local flag_2 = true
		end

		if false then
			return flagTable
		else
			return nil
		end
	else
		return nil
	end
end

local function tagsText(collection_2) --[[ Line: 158 ]]
	local entry = {}

	for index_2, collection_3 in collection_2 do
		table.insert(entry, { index_2, collection_3 })
	end

	table.sort(entry, function(entityState, entityStateTable) --[[ Line: 163 ]]
		return entityState[2] > entityStateTable[2]
	end)
	local v_9 = {}
	local v_10 = #entry

	for index_3 = 1, math.min(8, v_10) do
		local v_11 = entry[index_3][2] + 0.5
		local v_12 = math.floor(v_11)
		table.insert(v_9, string.format("%s %d", entry[index_3][1], v_12))
	end

	return table.concat(v_9, ", ")
end

local function placeNow() --[[ Line: 174 ]]
	--[[
	Upvalues:
		[1] = UIState
		[2] = Players
		[3] = DuelLayout
		[4] = TempleGate
		[5] = ArenaLayout
	--]]
	if not UIState.Playing then
		return "Title screen"
	end

	if UIState.InDojo then
		return "Dojo"
	end

	local v_13 = Players.LocalPlayer.Character

	if v_13 then
		v_13 = v_13:FindFirstChild("HumanoidRootPart")
	end

	local camera_2 = workspace.CurrentCamera
	local position

	if v_13 and v_13:IsA("BasePart") then
		position = v_13.Position
	elseif camera_2 then
		position = camera_2.CFrame.Position
	else
		position = nil
	end

	if position == nil then
		return "Rings"
	end

	if DuelLayout.inRing(position) then
		return "1v1 ring"
	end

	if TempleGate.inside(position) then
		return "Temple"
	end

	camera_2 = ArenaLayout.ringOf(position)
	return (camera_2 == "Main" or (camera_2 == "Beginners" or ArenaLayout.safeDistance(position.X, position.Z) <= 0)) and "Rings" or "Forest"
end

local function start() --[[ Line: 201 ]]
	--[[
	Upvalues:
		[1] = Players
		[2] = ReplicatedStorage
		[3] = UserInputService
		[4] = RunService
		[5] = Stats
		[6] = placeNow
		[7] = tagsNow
		[8] = tagsText
		[9] = GuiService
	--]]
	local localPlayer = Players.LocalPlayer
	local amount_2 = 0
	local amount_3 = 0
	local amount_4 = 0
	local flag_3 = true
	local amount_5 = 0
	local value_2 = os.clock()
	local state_table = {
		["series"] = 0,
		["number"] = 0,
		["math"] = 0
	}
	local stateTableState = {
		["series"] = 0,
		["number"] = 0,
		["math"] = 0
	}
	local stateTableData = {
		["series"] = 0,
		["number"] = 0,
		["math"] = 0
	}
	local stateTableTable = {
		["series"] = 0,
		["number"] = 0,
		["math"] = 0
	}
	local state_table_2 = {
		["series"] = 0,
		["number"] = 0,
		["math"] = 0
	}
	local state_table_3 = {
		["series"] = 0,
		["number"] = 0,
		["math"] = 0
	}
	local state_table_4 = {
		["series"] = 0,
		["number"] = 0,
		["math"] = 0
	}
	local collectionTable = {}
	local Stats_2 = nil
	local state_table_5 = nil
	task.spawn(function() --[[ Line: 211 ]]
		--[[
		Upvalues:
			[1] = Stats_2
			[2] = ReplicatedStorage
		--]]
		Stats_2 = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Stats")
	end)
	UserInputService.WindowFocused:Connect(function() --[[ Line: 215 ]]
		--[[
		Upvalues:
			[1] = flag_3
		--]]
		flag_3 = true
	end)
	UserInputService.WindowFocusReleased:Connect(function() --[[ Line: 218 ]]
		--[[
		Upvalues:
			[1] = flag_3
		--]]
		flag_3 = false
	end)
	RunService.RenderStepped:Connect(function(deltaTime: number) --[[ Line: 221 ]]
		--[[
		Upvalues:
			[1] = amount_2
			[2] = amount_3
			[3] = amount_4
			[4] = flag_3
			[5] = amount_5
		--]]
		amount_2 = amount_2 + 1
		local amount_6 = amount_3
		amount_3 = math.max(amount_6, deltaTime)

		if deltaTime > 0.05 then
			amount_4 = amount_4 + 1
		end

		if flag_3 then
			amount_5 = amount_5 + deltaTime
		end
	end)

	local function sample() --[[ Line: 232 ]]
		--[[
		Upvalues:
			[1] = state_table
			[2] = Stats
			[3] = localPlayer
			[4] = stateTableState
			[5] = stateTableData
			[6] = stateTableTable
			[7] = state_table_2
			[8] = state_table_3
			[9] = state_table_4
			[10] = placeNow
			[11] = collectionTable
		--]]
		local CountTable = state_table
		local text = "Data Ping"

		local function v_14() --[[ Line: 115 ]]
			--[[
			Upvalues:
				[1] = Stats
				[2] = text
			--]]
			return Stats.Network.ServerStatsItem[text]:GetValue()
		end

		local flag_4, value_3 = pcall(v_14)

		if not flag_4 or type(value_3) ~= "number" then
			value_3 = nil
		end

		if type(value_3) == "number" and value_3 == value_3 then
			CountTable.Total = CountTable.Total + value_3
			CountTable.Count = CountTable.Count + 1
			CountTable.Most = math.max(CountTable.Most, value_3)
		end

		local GetNetworkPing, value_11 = pcall(localPlayer.GetNetworkPing, localPlayer)
		local CountState = stateTableState
		local value_4

		if GetNetworkPing and (type(value_11) == "number" and value_11 >= 0) then
			value_4 = value_11 * 1000
		else
			value_4 = nil
		end

		if type(value_4) == "number" and value_4 == value_4 then
			CountState.Total = CountState.Total + value_4
			CountState.Count = CountState.Count + 1
			CountState.Most = math.max(CountState.Most, value_4)
		end

		local CountData = stateTableData
		local text_2 = "Receive kBps"

		local function v_16() --[[ Line: 115 ]]
			--[[
			Upvalues:
				[1] = Stats
				[2] = text_2
			--]]
			return Stats.Network.ServerStatsItem[text_2]:GetValue()
		end

		local flag_5, DataReceiveKbps = pcall(v_16)

		if not flag_5 or type(DataReceiveKbps) ~= "number" then
			DataReceiveKbps = nil
		end

		if not DataReceiveKbps then
			if Stats.DataReceiveKbps > 0 then
				DataReceiveKbps = Stats.DataReceiveKbps
			else
				DataReceiveKbps = nil
			end
		end

		if type(DataReceiveKbps) == "number" and DataReceiveKbps == DataReceiveKbps then
			CountData.Total = CountData.Total + DataReceiveKbps
			CountData.Count = CountData.Count + 1
			CountData.Most = math.max(CountData.Most, DataReceiveKbps)
		end

		local CountTable_2 = stateTableTable
		local text_3 = "Send kBps"

		local function v_17() --[[ Line: 115 ]]
			--[[
			Upvalues:
				[1] = Stats
				[2] = text_3
			--]]
			return Stats.Network.ServerStatsItem[text_3]:GetValue()
		end

		local flag_6, DataSendKbps = pcall(v_17)

		if not flag_6 or type(DataSendKbps) ~= "number" then
			DataSendKbps = nil
		end

		if not DataSendKbps then
			if Stats.DataSendKbps > 0 then
				DataSendKbps = Stats.DataSendKbps
			else
				DataSendKbps = nil
			end
		end

		if type(DataSendKbps) == "number" and DataSendKbps == DataSendKbps then
			CountTable_2.Total = CountTable_2.Total + DataSendKbps
			CountTable_2.Count = CountTable_2.Count + 1
			CountTable_2.Most = math.max(CountTable_2.Most, DataSendKbps)
		end

		local CountTable_3 = state_table_2
		local value_5 = Stats.RenderCPUFrameTime * 1000

		if type(value_5) == "number" and value_5 == value_5 then
			CountTable_3.Total = CountTable_3.Total + value_5
			CountTable_3.Count = CountTable_3.Count + 1
			CountTable_3.Most = math.max(CountTable_3.Most, value_5)
		end

		local CountTable_4 = state_table_3
		local value_6 = Stats.RenderGPUFrameTime * 1000

		if type(value_6) == "number" and value_6 == value_6 then
			CountTable_4.Total = CountTable_4.Total + value_6
			CountTable_4.Count = CountTable_4.Count + 1
			CountTable_4.Most = math.max(CountTable_4.Most, value_6)
		end

		local CountTable_5 = state_table_4
		local value_7 = Stats:GetTotalMemoryUsageMb()

		if type(value_7) == "number" and value_7 == value_7 then
			CountTable_5.Total = CountTable_5.Total + value_7
			CountTable_5.Count = CountTable_5.Count + 1
			CountTable_5.Most = math.max(CountTable_5.Most, value_7)
		end

		local value_8 = placeNow()
		collectionTable[value_8] = (collectionTable[value_8] or 0) + 1
	end

	local function readout(flag_7: boolean?) --[[ Line: 248 ]]
		--[[
		Upvalues:
			[1] = value_2
			[2] = collectionTable
			[3] = amount_5
			[4] = amount_2
			[5] = amount_3
			[6] = amount_4
			[7] = state_table_2
			[8] = state_table_3
			[9] = state_table
			[10] = stateTableState
			[11] = stateTableData
			[12] = stateTableTable
			[13] = Stats
			[14] = state_table_4
			[15] = tagsNow
			[16] = tagsText
			[17] = GuiService
			[18] = UserInputService
			[19] = placeNow
			[20] = Stats_2
			[21] = state_table_5
		--]]
		local v_18 = os.clock() - value_2
		local value_9 = math.max(v_18, 0.001)
		local collectionState = {}

		for index_4, collection_4 in collectionTable do
			table.insert(collectionState, { index_4, collection_4 })
		end

		table.sort(collectionState, function(entityStateState, entityStateData) --[[ Line: 254 ]]
			return entityStateState[2] > entityStateData[2]
		end)
		local v_19 = {}

		for index_5, collectionData in collectionState do
			table.insert(v_19, collectionData[1])
		end

		local CountTable_6 = amount_5 / value_9
		local value_10 = math.clamp(CountTable_6, 0, 1)
		CountTable_6 = amount_2 / value_9
		local v_20 = value_9 + 0.5
		local v_21 = math.floor(v_20)
		v_20 = amount_3 * 1000 + 0.5
		local v_22 = math.floor(v_20)
		local CountTable_7 = state_table_2
		local v_23 = CountTable_7.Count <= 0 and 0 or CountTable_7.Total / CountTable_7.Count
		CountTable_7 = state_table_3
		local v_24 = CountTable_7.Count <= 0 and 0 or CountTable_7.Total / CountTable_7.Count
		CountTable_7 = state_table
		local text_4, v_25

		if CountTable_7.Count == 0 then
			text_4 = "n/a"
		else
			v_25 = (CountTable_7.Count <= 0 and 0 or CountTable_7.Total / CountTable_7.Count) + 0.5
			local CountTable_8 = math.floor(v_25)
			v_25 = CountTable_7.Most + 0.5
			text_4 = string.format("avg %d ms, worst %d ms", CountTable_8, (math.floor(v_25)))
		end

		local CountTable_8 = stateTableState

		if CountTable_8.Count == 0 then
			v_25 = "n/a"
		else
			CountTable_7 = (CountTable_8.Count <= 0 and 0 or CountTable_8.Total / CountTable_8.Count) + 0.5
			local CountTable_9 = math.floor(CountTable_7)
			CountTable_7 = CountTable_8.Most + 0.5
			v_25 = string.format("avg %d ms, worst %d ms", CountTable_9, (math.floor(CountTable_7)))
		end

		local CountTable_9 = stateTableData
		local v_26 = CountTable_9.Count == 0 and "n/a" or string.format("%.1f kB/s (peak %.1f)", CountTable_9.Count <= 0 and 0 or CountTable_9.Total / CountTable_9.Count, CountTable_9.Most)
		CountTable_9 = stateTableTable
		CountTable_7 = CountTable_9.Count == 0 and "n/a" or string.format("%.1f kB/s (peak %.1f)", CountTable_9.Count <= 0 and 0 or CountTable_9.Total / CountTable_9.Count, CountTable_9.Most)
		CountTable_9 = Stats:GetTotalMemoryUsageMb() + 0.5
		CountTable_8 = math.floor(CountTable_9)
		CountTable_9 = state_table_4.Most + 0.5
		local flag_8 = math.floor(CountTable_9)
		CountTable_9 = value_10 * 100 + 0.5
		print(string.format("[perf client] last %ds: %.1f fps, worst frame %d ms, %d stutters (over %d ms), render CPU %.1f ms / GPU %.1f ms a frame | Data Ping %s; network ping %s | download %s, upload %s | %d MB (peak %d) | window in front %d%% | %s", v_21, CountTable_6, v_22, amount_4, 50, v_23, v_24, text_4, v_25, v_26, CountTable_7, CountTable_8, flag_8, math.floor(CountTable_9), #v_19 <= 0 and "?" or table.concat(v_19, ", ")))
		flag_8 = tagsNow()
		CountTable_9 = Stats:GetTotalMemoryUsageMb()

		if flag_8 then
			local v_27 = CountTable_9 + 0.5
			print(string.format("[perf client] memory by category, MB (total %d): %s", math.floor(v_27), tagsText(flag_8)))
		end

		local state_table_6 = {
			["Enum"] = nil,
			["DeveloperMemoryTag"] = nil,
			["GetEnumItems"] = nil,
			["GetMemoryUsageMbForTag"] = nil,
			["Name"] = nil,
			["tagsNow"] = nil,
			["table"] = nil,
			["insert"] = nil,
			["sort"] = nil,
			["%s %d"] = nil
		}

		if GuiService:IsTenFootInterface() then
			v_25 = "Console"
		elseif UserInputService.TouchEnabled and not (UserInputService.KeyboardEnabled or UserInputService.MouseEnabled) then
			local camera_3 = workspace.CurrentCamera

			if camera_3 then
				local v_28 = math.min(camera_3.ViewportSize.X, camera_3.ViewportSize.Y)
			else
				local amount_7 = 0
			end

			v_25 = camera_3 > 600 and "Tablet" or "Phone"
		else
			v_25 = "PC"
		end

		state_table_6.Device = v_25

		if collectionState[1] then
			v_25 = collectionState[1][1]
		else
			v_25 = placeNow()
		end

		state_table_6.Place = v_25
		state_table_6.Fps = CountTable_6
		state_table_6.Stutters = amount_4

		if stateTableState.Count > 0 then
			CountTable_6 = stateTableState
			v_25 = CountTable_6.Count <= 0 and 0 or CountTable_6.Total / CountTable_6.Count
		else
			v_25 = nil
		end

		state_table_6.PingMs = v_25

		if state_table_4.Count > 0 then
			v_25 = state_table_4.Most
		else
			v_25 = Stats:GetTotalMemoryUsageMb()
		end

		state_table_6.MemoryMb = v_25

		if state_table_2.Count > 0 then
			v_25 = state_table_2
			local v_29 = v_25.Count <= 0 and 0 or v_25.Total / v_25.Count
		else
			CountTable_6 = nil
		end

		state_table_6.CpuMs = CountTable_6

		if state_table_3.Count > 0 then
			CountTable_6 = state_table_3
			v_25 = CountTable_6.Count <= 0 and 0 or CountTable_6.Total / CountTable_6.Count
		else
			v_25 = nil
		end

		state_table_6.GpuMs = v_25
		state_table_6.Tags = flag_8

		if not flag_8 then
			CountTable_9 = nil
		end

		state_table_6.TotalMb = CountTable_9

		if Stats_2 == nil then
			local text_5 = "no Stats remote yet"
			state_table_6 = nil
		elseif flag_7 or value_9 >= 30 then
			if flag_7 or value_10 >= 0.9 then
				Stats_2:FireServer("Perf", state_table_6)
				state_table_5 = state_table_6
			else
				local text_6 = "the window wasn\'t in front"
				state_table_6 = nil
			end
		else
			local text_7 = "the minute was cut short"
			state_table_6 = nil
		end

		value_10 = os.clock()
		amount_2 = 0
		amount_3 = 0
		amount_4 = 0
		amount_5 = 0
		value_2 = value_10
		state_table = {
			["TouchEnabled"] = 0,
			["Console"] = 0,
			["CurrentCamera"] = 0
		}
		stateTableState = {
			["TouchEnabled"] = 0,
			["Console"] = 0,
			["CurrentCamera"] = 0
		}
		stateTableData = {
			["TouchEnabled"] = 0,
			["Console"] = 0,
			["CurrentCamera"] = 0
		}
		stateTableTable = {
			["TouchEnabled"] = 0,
			["Console"] = 0,
			["CurrentCamera"] = 0
		}
		state_table_2 = {
			["TouchEnabled"] = 0,
			["Console"] = 0,
			["CurrentCamera"] = 0
		}
		state_table_3 = {
			["TouchEnabled"] = 0,
			["Console"] = 0,
			["CurrentCamera"] = 0
		}
		state_table_4 = {
			["TouchEnabled"] = 0,
			["Console"] = 0,
			["CurrentCamera"] = 0
		}
		table.clear(collectionTable)
		return state_table_6, nil
	end

	task.spawn(function() --[[ Line: 308 ]]
		--[[
		Upvalues:
			[1] = sample
			[2] = value_2
			[3] = readout
		--]]
		while true do
			repeat
				task.wait(1)
				sample()
			until os.clock() - value_2 >= 60

			readout(false)
		end
	end)

	if RunService:IsStudio() then
		local StudioPerfInput = Instance.new("BindableFunction")
		StudioPerfInput.Name = "StudioPerfInput"

		local function getStateTable(self: string?) --[[ Line: 321 ]]
			--[[
			Upvalues:
				[1] = readout
				[2] = state_table_5
				[3] = GuiService
				[4] = UserInputService
				[5] = placeNow
				[6] = value_2
				[7] = tagsNow
			--]]
			local text_8

			if self == "Report" then
				local state_table_7
				state_table_7, text_8 = readout(true)
				return {
					["Total"] = nil,
					["Count"] = nil,
					["Sent"] = state_table_7,
					["Why"] = text_8
				}
			end

			local state_table_7 = {
				["series"] = nil,
				["type"] = nil,
				["number"] = nil,
				["math"] = nil,
				["max"] = nil,
				["Last"] = state_table_5
			}

			if GuiService:IsTenFootInterface() then
				text_8 = "Console"
			elseif UserInputService.TouchEnabled and not (UserInputService.KeyboardEnabled or UserInputService.MouseEnabled) then
				local camera_4 = workspace.CurrentCamera

				if camera_4 then
					local v_30 = math.min(camera_4.ViewportSize.X, camera_4.ViewportSize.Y)
				else
					local amount_8 = 0
				end

				text_8 = camera_4 > 600 and "Tablet" or "Phone"
			else
				text_8 = "PC"
			end

			state_table_7.Device = text_8
			state_table_7.Place = placeNow()
			state_table_7.Seconds = os.clock() - value_2
			state_table_7.Tags = tagsNow()
			return state_table_7
		end
		StudioPerfInput.OnInvoke = getStateTable

		StudioPerfInput.Parent = ReplicatedStorage
	end
end
v_1.start = start

return v_1
