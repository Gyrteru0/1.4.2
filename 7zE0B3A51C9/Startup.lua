-- [[ game.StarterPlayer.StarterPlayerScripts.Client.Startup ]]
-- Decompiled with x2125.xyz
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local v_1 = {}
local value = os.clock()
local collection = {}
local entry = {}
local entryTable = {}
local flag = {}
local Parent = script.Parent

local function traceback(param) --[[ Line: 68 ]]
	return debug.traceback(tostring(param), 2)
end

local function note(param_2: string, param_3: string, value_2: number) --[[ Line: 72 ]]
	--[[
	Upvalues:
		[1] = collection
	--]]
	local state_table = {
		nil,
		["debug"] = nil,
		["traceback"] = nil,
		["Module"] = param_2,
		["Problem"] = param_3
	}
	local value_3 = value_2 * 10 + 0.5
	state_table.Seconds = math.floor(value_3) / 10
	table.insert(collection, state_table)
	return state_table
end

local function logError(param_4: string, param_5: string) --[[ Line: 80 ]]
	task.spawn(error, string.format("[startup] %s failed: %s", param_4, param_5), 0)
end

local function limited(param_6: string, param_7: (...any) -> ...any, ...) --[[ Line: 86 ]]
	--[[
	Upvalues:
		[1] = traceback
		[2] = entry
	--]]
	local n = table.pack(...)
	local capturedVar_u_2 = coroutine.running()
	local value_4 = os.clock()
	local flag_2 = false
	local flag_3 = false
	local flag_4 = false
	task.spawn(function() --[[ Line: 92 ]]
		--[[
		Upvalues:
			[1] = param_9
			[2] = flag_5
			[3] = param_7
			[4] = traceback
			[5] = n
			[6] = flag_2
			[7] = flag_3
			[8] = capturedVar_u_2
			[9] = entry
			[10] = param_6
			[11] = value_4
		--]]
		local param_8, flag_6 = xpcall(param_7, traceback, table.unpack(n, 1, n.n))
		param_9 = param_8
		flag_5 = flag_6
		flag_2 = true

		if flag_3 then
			flag_3 = false
			task.spawn(capturedVar_u_2)
		else
			flag_6 = entry[param_6]

			if flag_6 then
				entry[param_6] = nil
				param_8 = (os.clock() - value_4) * 10 + 0.5
				flag_6.Seconds = math.floor(param_8) / 10

				if param_9 then
					flag_6.Problem = "Late"
					print(string.format("[startup] %s finished late, after %.1f s", param_6, os.clock() - value_4))
					return
				end

				flag_6.Problem = "Error"
				local v_3 = tostring(flag_5)
				task.spawn(error, string.format("[startup] %s failed: %s", param_6, v_3), 0)
			end
		end
	end)

	if not flag_2 then
		flag_3 = true
		local v_4 = task.delay(6, function() --[[ Line: 115 ]]
			--[[
			Upvalues:
				[1] = flag_4
				[2] = flag_3
				[3] = capturedVar_u_2
			--]]
			flag_4 = true

			if flag_3 then
				flag_3 = false
				task.spawn(capturedVar_u_2)
			end
		end)
		coroutine.yield()

		if not flag_4 then
			task.cancel(v_4)
		end
	end

	return flag_2, false, nil, os.clock() - value_4
end

local function judge(param_10: string, flag_7: boolean, flag_8: boolean, param_11, value_5: number) --[[ Line: 131 ]]
	--[[
	Upvalues:
		[1] = entry
		[2] = collection
	--]]
	local stateTableState, v_5

	if flag_7 then
		if flag_8 then
			if value_5 >= 3 then
				stateTableState = {
					nil,
					["debug"] = "Slow",
					["tostring"] = nil,
					["Module"] = param_10
				}
				v_5 = value_5 * 10 + 0.5
				stateTableState.Seconds = math.floor(v_5) / 10
				table.insert(collection, stateTableState)
				warn(string.format("[startup] %s took %.1f s", param_10, value_5))
			end

			return true
		end

		v_5 = {
			nil,
			["debug"] = "Error",
			["tostring"] = nil,
			["Module"] = param_10
		}
		stateTableState = value_5 * 10 + 0.5
		v_5.Seconds = math.floor(stateTableState) / 10
		table.insert(collection, v_5)
		local v_6 = tostring(param_11)
		task.spawn(error, string.format("[startup] %s failed: %s", param_10, v_6), 0)
	else
		v_5 = entry
		stateTableState = {
			nil,
			["debug"] = "Hung",
			["tostring"] = nil,
			["Module"] = param_10
		}
		local value_6 = value_5 * 10 + 0.5
		stateTableState.Seconds = math.floor(value_6) / 10
		table.insert(collection, stateTableState)
		v_5[param_10] = stateTableState
		warn(string.format("[startup] %s still hasn\'t finished after %.1f s: carrying on without waiting", param_10, value_5))
	end

	return false
end

local function nothing() --[[ Line: 149 ]]
	return nil
end

local function standIn() --[[ Line: 154 ]]
	--[[
	Upvalues:
		[1] = nothing
	--]]
	local v_7 = {
		nil,
		["__index"] = function() --[[ Line: 156 ]]
			--[[
			Upvalues:
				[1] = nothing
			--]]
			return nothing
		end
	}
	return setmetatable({}, v_7)
end

local function testing(flag_9: string, capCallback: (...any) -> ...any) --[[ Line: 163 ]]
	--[[
	Upvalues:
		[1] = RunService
		[2] = ReplicatedStorage
	--]]
	if not RunService:IsStudio() then
		return capCallback
	end

	local StudioStartupFail = ReplicatedStorage:GetAttribute("StudioStartupFail")
	local StudioStartupHang = ReplicatedStorage:GetAttribute("StudioStartupHang")
	return (StudioStartupFail == flag_9 or StudioStartupHang == flag_9) and function(...) --[[ Line: 172 ]]
		--[[
		Upvalues:
			[1] = StudioStartupHang
			[2] = flag_9
			[3] = StudioStartupFail
			[4] = capCallback
		--]]
		if StudioStartupHang == flag_9 then
			task.wait(30)
		end

		if StudioStartupFail == flag_9 then
			error("forced by StudioStartupFail")
		end

		return capCallback(...)
	end or capCallback
end

local function need(self: string) --[[ Line: 183 ]]
	--[[
	Upvalues:
		[1] = Parent
		[2] = collection
		[3] = standIn
		[4] = limited
		[5] = judge
	--]]
	local flag_10 = Parent:FindFirstChild(self) or Parent:WaitForChild(self, 6)
	local stateTableData, flag_11

	if flag_10 == nil or not flag_10:IsA("ModuleScript") then
		stateTableData = {
			["Problem"] = nil,
			["Seconds"] = "Error",
			["floor"] = 0,
			["Module"] = self .. ".require"
		}
		table.insert(collection, stateTableData)
		task.spawn(error, string.format("[startup] %s failed: %s", self, "no ModuleScript of that name"), 0)
		return standIn()
	else
		flag_11 = self .. ".require"
		local v_8, v_9, v_10
		stateTableData, v_8, v_9, v_10 = limited(flag_11, require, flag_10)

		if judge(flag_11, stateTableData, v_8, v_9, v_10) then
			return v_9
		else
			return standIn()
		end
	end
end
v_1.need = need

local function run(self_2: string, flag_12: (...any) -> ...any, ...) --[[ Line: 198 ]]
	--[[
	Upvalues:
		[1] = collection
		[2] = testing
		[3] = limited
		[4] = judge
	--]]
	if type(flag_12) == "function" then
		local v_11, v_12, v_13
		local v_14
		v_11, v_12, v_13, v_14 = limited(self_2, testing(self_2, flag_12), ...)
		return judge(self_2, v_11, v_12, v_13, v_14)
	end

	table.insert(collection, {
		["tostring"] = nil,
		["Module"] = "Error",
		["Seconds"] = 0,
		["Module"] = self_2
	})
	task.spawn(error, string.format("[startup] %s failed: %s", self_2, "no start function"), 0)
	return false
end
v_1.run = run

local function step(self_3: string, param_12: (...any) -> ...any, ...) --[[ Line: 209 ]]
	--[[
	Upvalues:
		[1] = traceback
		[2] = entryTable
	--]]
	local param_13, v_15 = xpcall(param_12, traceback, ...)

	if param_13 then
		return v_15
	end

	if not entryTable[self_3] then
		entryTable[self_3] = true
		task.spawn(error, string.format("[frame] %s failed: %s", self_3, (tostring(v_15))), 0)
	end

	return nil
end
v_1.step = step

local function problem(self_4: string, param_14: string, value_7: number) --[[ Line: 223 ]]
	--[[
	Upvalues:
		[1] = collection
	--]]
	local stateTableTable = {
		nil,
		["debug"] = nil,
		["traceback"] = nil,
		["Module"] = self_4,
		["Problem"] = param_14
	}
	local value_8 = value_7 * 10 + 0.5
	stateTableTable.Seconds = math.floor(value_8) / 10
	table.insert(collection, stateTableTable)
	return stateTableTable
end
v_1.problem = problem

local function pending(self_5: string) --[[ Line: 229 ]]
	--[[
	Upvalues:
		[1] = flag
	--]]
	flag[self_5] = true
	return function() --[[ Line: 231 ]]
		--[[
		Upvalues:
			[1] = flag
			[2] = self_5
		--]]
		flag[self_5] = nil
	end
end
v_1.pending = pending

local function problems() --[[ Line: 236 ]]
	--[[
	Upvalues:
		[1] = collection
	--]]
	return table.clone(collection)
end
v_1.problems = problems

local flag_13 = false

local function report(self_6: ((...any) -> ...any)?, flag_14: ((...any) -> ...any)?) --[[ Line: 241 ]]
	--[[
	Upvalues:
		[1] = flag_13
		[2] = value
		[3] = entry
		[4] = flag
		[5] = collection
		[6] = ReplicatedStorage
	--]]
	if not flag_13 then
		flag_13 = true
		local value_9 = os.clock() - value
		task.spawn(function() --[[ Line: 247 ]]
			--[[
			Upvalues:
				[1] = flag_14
				[2] = value
				[3] = entry
				[4] = flag
				[5] = self_6
				[6] = collection
				[7] = value_9
				[8] = ReplicatedStorage
			--]]
			local state_table_2 = os.clock()
			local value_10 = nil
			local _, value_11

			while os.clock() - state_table_2 < 45 do
				if flag_14 then
					local flag_15
					flag_15, value_11 = pcall(flag_14)

					if flag_15 then
						flag_15 = value_11 == true
					end
				else
					local flag_15 = false
				end

				if not flag_15 and value_10 == nil then
					value_10 = os.clock() - value
				end

				if not flag_15 and (next(entry) == nil and next(flag) == nil) then
					break
				end

				task.wait(0.5)
			end

			if self_6 then
				local flag_15
				flag_15, value_11 = pcall(self_6)

				if not flag_15 or type(value_11) ~= "string" then
					value_11 = nil
				end
			else
				value_11 = nil
			end

			local flag_15 = {}

			for index, collection_2 in collection do
				if index > 12 then
					break
				end

				state_table_2 = {
					["error"] = nil,
					["string"] = nil,
					["format"] = nil,
					["Module"] = collection_2.Module,
					["Problem"] = collection_2.Problem,
					["Seconds"] = collection_2.Seconds
				}
				table.insert(flag_15, state_table_2)
			end

			local state_table_3, _

			if #collection == 0 then
				if value_10 then
					local v_19 = string.format("%.1f s", value_10)
				else
					local v_19 = "over " .. 45 .. " s"
				end

				print(string.format("[startup] every module started in %.1f s; loading screen gone after %s", value_9, v_19))
			else
				local v_19 = {}

				for index_2, collection_3 in collection do
					table.insert(v_19, string.format("%s %s (%.1f s)", collection_3.Module, collection_3.Problem, collection_3.Seconds))
				end

				warn(string.format("[startup] started in %.1f s with problems: %s", value_9, table.concat(v_19, ", ")))
			end

			local v_19 = ReplicatedStorage:WaitForChild("Remotes", 30)

			if v_19 then
				v_19 = v_19:WaitForChild("Stats", 30)
			end

			if v_19 and v_19:IsA("RemoteEvent") then
				state_table_3 = {
					["setmetatable"] = nil,
					["format"] = nil,
					["standIn"] = nil,
					["wait"] = nil,
					["Device"] = value_11
				}
				value_11 = value_9 * 10 + 0.5
				state_table_3.Seconds = math.floor(value_11) / 10

				if value_10 then
					value_11 = value_10 * 10 + 0.5
					value_10 = math.floor(value_11) / 10
				else
					value_10 = nil
				end

				state_table_3.LoadSeconds = value_10
				state_table_3.Problems = flag_15
				v_19:FireServer("Startup", state_table_3)
			end
		end)
	end
end
v_1.report = report

return v_1
