-- [[ game.StarterPlayer.StarterPlayerScripts.Client.Sway ]]
-- Decompiled with x2125.xyz
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Await = require(script.Parent.Await)
local Shared = ReplicatedStorage:WaitForChild("Shared")
local ArenaLayout = require(Shared.ArenaLayout)
local Graphics = require(script.Parent.Graphics)
local Weather = require(script.Parent.Weather)
local v_1 = {}
local Forest = ArenaLayout.Forest
local Sway

if Forest and Forest.Style then
	Sway = Forest.Style.Sway
else
	Sway = nil
end

local entry = {}
local collection = {}
local amount = 0
local amount_2 = 0
local flag = true
local amount_3 = 0
local amount_4 = 0
local Near = 0
local amount_5 = 0
local Magnitude = 0
local flagTable = {}
local capturedVar_u_2 = {}

local function add(position: userdata, param: vector, value: number, param_2: number, param_3: number) --[[ Line: 73 ]]
	--[[
	Upvalues:
		[1] = entry
	--]]
	local X = position.Position.X
	local Z = position.Position.Z
	local value_2 = math.noise(X * 0.071 + 0.5, Z * 0.071 + 0.5, 4.7)
	local state_table = {
		["Reach"] = nil,
		["Most"] = nil,
		["Pace"] = nil,
		["Position"] = nil,
		["X"] = nil,
		["Quick"] = nil,
		["Phase"] = nil,
		["Near"] = nil,
		["CFrame"] = nil,
		["table"] = nil,
		["insert"] = false,
		["Part"] = position,
		["Rest"] = position.CFrame,
		["Pivot"] = param,
		["X"] = X,
		["Z"] = Z,
		["Reach"] = param_2,
		["Most"] = param_3,
		["Pace"] = (math.pi * 2) / (value * (1 + 0.4 * value_2)),
		["Quick"] = 1 - 0.5 * value_2,
		["Phase"] = (value_2 + 0.5) * 2 * math.pi * 7.3
	}
	table.insert(entry, state_table)
end

local function addTree(param_4: userdata) --[[ Line: 91 ]]
	--[[
	Upvalues:
		[1] = add
		[2] = Sway
	--]]
	local Crown = param_4:FindFirstChild("Crown")
	local Trunk = param_4:FindFirstChild("Trunk")

	if Crown and (Crown:IsA("BasePart") and (Trunk and Trunk:IsA("BasePart"))) then
		local value_3 = Trunk.CFrame.XVector * Trunk.Size.X / 2
		local Y = Trunk.Position + value_3
		local Y_2 = Trunk.Position - value_3

		if Y.Y > Y_2.Y then
			Y_2 = Y
		end

		add(Crown, Y_2, Sway.Period, 1, (1 / 0))
	end
end

local function addBush(flag_2: userdata) --[[ Line: 103 ]]
	--[[
	Upvalues:
		[1] = add
		[2] = Sway
	--]]
	if flag_2:IsA("Model") then
		local position_2, Y_3 = flag_2:GetBoundingBox()
		local position_3 = position_2.Position
		position_2 = Y_3.Y / 2
		Y_3 = position_3 - Vector3.new(0, position_2, 0)

		for index, entry_2 in flag_2:GetChildren() do
			if not entry_2:IsA("BasePart") then
				continue
			end

			add(entry_2, Y_3, Sway.BushPeriod, Sway.Bush, Sway.BushMost)
		end
	end
end

local function step(value_4: number) --[[ Line: 116 ]]
	--[[
	Upvalues:
		[1] = entry
		[2] = flagTable
		[3] = capturedVar_u_2
		[4] = Graphics
		[5] = flag
		[6] = Sway
		[7] = amount_2
		[8] = collection
		[9] = amount
		[10] = Weather
		[11] = amount_3
		[12] = amount_4
		[13] = Near
		[14] = amount_5
		[15] = Magnitude
	--]]
	local v_3 = workspace.CurrentCamera
	local value_5 = #entry

	if v_3 ~= nil and value_5 ~= 0 then
		table.clear(flagTable)
		table.clear(capturedVar_u_2)
		local position_4 = v_3.CFrame.Position
		v_3 = Graphics.get("Sway")
		local v_4 = flag

		if v_4 then
			v_4 = v_3 > 0
		end

		local value_6 = Sway.Range * v_3
		local value_7 = Sway.Range * v_3 + 10
		v_3 = Sway.PerFrame
		local value_8

		for index_2 = 1, math.min(v_3, value_5) do
			amount_2 = amount_2 % value_5 + 1
			local Near_2 = entry[amount_2]
			value_8 = Near_2.X - position_4.X
			local v_6 = Near_2.Z - position_4.Z
			local vector3 = value_8 * value_8 + v_6 * v_6

			if v_4 and (not Near_2.Near and vector3 < value_6 * value_6) then
				Near_2.Near = true
				collection[Near_2] = true
				amount = amount + 1
			elseif Near_2.Near and (not v_4 or value_7 * value_7 < vector3) then
				Near_2.Near = false
				collection[Near_2] = nil
				amount = amount - 1
				table.insert(flagTable, Near_2.Part)
				table.insert(capturedVar_u_2, Near_2.Rest)
			end
		end

		local vector3 = Weather.wind()
		local v_6 = vector3.X
		local Z_2 = vector3.Z
		vector3 = Vector3.new(v_6, 0, Z_2)
		v_6 = vector3.Magnitude
		local X_2 = v_6 <= 0.001 and Vector3.new(1, 0, 0) or vector3 / v_6
		local flag_3 = -X_2.Z
		local X_3 = X_2.X
		v_4 = Vector3.new(flag_3, 0, X_3)
		flag_3 = Weather.kind()

		if flag_3 then
			X_3 = Sway.Weather[flag_3]
		else
			X_3 = nil
		end

		local value_9 = not X_3 and 0 or Weather.strength()
		position_4 = Weather.gust()

		if X_3 then
			v_3 = X_3.Sway
		else
			v_3 = Sway.Calm
		end

		local Near_2 = (Sway.Calm + (v_3 - Sway.Calm) * value_9) * position_4
		local value_10 = (not X_3 and 0 or X_3.Shake) * value_9 * position_4
		amount_3 = amount_3 + value_4 * (1 + ((not X_3 and 1 or X_3.Pace) - 1) * value_9)
		amount_4 = amount_4 + value_4 * Sway.ShakePace
		Near = Near_2
		amount_5 = value_10
		Magnitude = v_6

		for Phase in collection do
			local value_11 = amount_3 * Phase.Pace + Phase.Phase
			local position_5 = Near_2 * Phase.Reach
			local value_12 = math.min(position_5, Phase.Most)

			if value_10 > 0 then
				position_5 = value_10 * Phase.Reach
				local v_7 = math.min(position_5, Phase.Most)
			else
				local amount_6 = 0
			end

			position_5 = amount_4 * Phase.Quick + Phase.Phase * 3
			local value_13 = X_2 * (value_12 * (Sway.Lean + (1 - Sway.Lean) * math.sin(value_11)) + v_3 * math.sin(position_5))
			value_8 = value_12 * Sway.Across
			value_12 = value_11 * 0.61 + 1.7
			value_11 = value_8 * math.sin(value_12)
			value_8 = v_3 * 0.7
			local value_14 = position_5 * 1.37 + 0.9
			position_5 = value_13 + v_4 * (value_11 + value_8 * math.sin(value_14))
			local Magnitude_2 = position_5.Magnitude

			if Magnitude_2 > 0.00001 then
				local Pivot = Phase.Pivot
				local v_8 = CFrame.new(Pivot) * CFrame.fromAxisAngle((Vector3.new(0, 1, 0)):Cross(position_5 / Magnitude_2), Magnitude_2) * CFrame.new(-Pivot) * v_2
			end

			table.insert(flagTable, Phase.Part)
			table.insert(capturedVar_u_2, Phase.Rest)
		end

		if #flagTable > 0 then
			workspace:BulkMoveTo(flagTable, capturedVar_u_2, Enum.BulkMoveMode.FireCFrameChanged)
		end
	end
end

local function studioHook() --[[ Line: 183 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = entry
		[3] = amount
		[4] = Weather
		[5] = Magnitude
		[6] = Near
		[7] = amount_5
		[8] = ReplicatedStorage
	--]]
	local StudioSwayInput = Instance.new("BindableFunction")
	StudioSwayInput.Name = "StudioSwayInput"

	local function getStateTable(self: string?) --[[ Line: 186 ]]
		--[[
		Upvalues:
			[1] = flag
			[2] = entry
			[3] = amount
			[4] = Weather
			[5] = Magnitude
			[6] = Near
			[7] = amount_5
		--]]
		if self == "Off" then
			flag = false
		elseif self == "On" then
			flag = true
		end

		local stateTableState = {
			["Position"] = nil,
			["X"] = nil,
			["Z"] = nil,
			["math"] = nil,
			["noise"] = nil,
			["Part"] = nil,
			["Rest"] = nil,
			["Pivot"] = nil,
			["On"] = flag,
			["Items"] = #entry,
			["Near"] = amount,
			["Weather"] = Weather.kind(),
			["Strength"] = Weather.strength(),
			["Wind"] = Magnitude
		}
		stateTableState.Degrees = math.deg(Near)
		stateTableState.Shake = math.deg(amount_5)
		return stateTableState
	end
	StudioSwayInput.OnInvoke = getStateTable

	StudioSwayInput.Parent = ReplicatedStorage
end

local function start() --[[ Line: 206 ]]
	--[[
	Upvalues:
		[1] = ArenaLayout
		[2] = Sway
		[3] = Await
		[4] = addTree
		[5] = addBush
		[6] = RunService
		[7] = step
		[8] = flag
		[9] = entry
		[10] = amount
		[11] = Weather
		[12] = Magnitude
		[13] = Near
		[14] = amount_5
		[15] = ReplicatedStorage
	--]]
	if ArenaLayout.Look == "Forest" and Sway ~= nil then
		task.spawn(function() --[[ Line: 210 ]]
			--[[
			Upvalues:
				[1] = Await
				[2] = addTree
				[3] = addBush
			--]]
			local v_9 = Await.arena()

			for index_3, entryTable in {
				{ "Trees", addTree },
				{ "Bushes", addBush }
			} do
				local ChildAdded = Await.child(v_9, entryTable[1])

				if not ChildAdded then
					continue
				end

				for index_4, entry_3 in ChildAdded:GetChildren() do
					entryTable[2](entry_3)
				end

				ChildAdded.ChildAdded:Connect(entryTable[2])
			end
		end)
		RunService.Heartbeat:Connect(step)

		if RunService:IsStudio() then
			local StudioSwayInput_2 = Instance.new("BindableFunction")
			StudioSwayInput_2.Name = "StudioSwayInput"

			local function getStateTable_2(self_2: string?) --[[ Line: 186 ]]
				--[[
				Upvalues:
					[1] = flag
					[2] = entry
					[3] = amount
					[4] = Weather
					[5] = Magnitude
					[6] = Near
					[7] = amount_5
				--]]
				if self_2 == "Off" then
					flag = false
				elseif self_2 == "On" then
					flag = true
				end

				local stateTableData = {
					["Position"] = nil,
					["X"] = nil,
					["Z"] = nil,
					["math"] = nil,
					["noise"] = nil,
					["Part"] = nil,
					["Rest"] = nil,
					["Pivot"] = nil,
					["On"] = flag,
					["Items"] = #entry,
					["Near"] = amount,
					["Weather"] = Weather.kind(),
					["Strength"] = Weather.strength(),
					["Wind"] = Magnitude
				}
				stateTableData.Degrees = math.deg(Near)
				stateTableData.Shake = math.deg(amount_5)
				return stateTableData
			end
			StudioSwayInput_2.OnInvoke = getStateTable_2

			StudioSwayInput_2.Parent = ReplicatedStorage
		end
	end
end
v_1.start = start

return v_1
