-- [[ game.StarterPlayer.StarterPlayerScripts.Client.Shockwave ]]
-- Decompiled with x2125.xyz
game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Dash = require(script.Parent.Dash)
local color = Color3.fromRGB(255, 122, 26)
local color_2 = Color3.fromRGB(255, 190, 90)
local vector2 = Vector2.new(0.35, 0.9)
local vector2_2 = Vector2.new(1.6, 0.3)
local v_1 = {}
local random = Random.new()
local gui = nil

local function folder() --[[ Line: 44 ]]
	--[[
	Upvalues:
		[1] = gui
	--]]
	if gui == nil or gui.Parent == nil then
		local Shockwaves = Instance.new("Folder")
		Shockwaves.Name = "Shockwaves"
		Shockwaves.Parent = workspace
		gui = Shockwaves
	end

	return gui
end

local function newPart(color_3: userdata, param: number, param_2) --[[ Line: 54 ]]
	--[[
	Upvalues:
		[1] = gui
	--]]
	local part = Instance.new("Part")
	part.Shape = param_2 or Enum.PartType.Block
	part.Anchored = true
	part.CanCollide = false
	part.CanQuery = false
	part.CanTouch = false
	part.CastShadow = false
	part.Material = Enum.Material.Neon
	part.Color = color_3
	part.Transparency = param
	part.Size = Vector3.new(0.05, 0.05, 0.05)

	if gui == nil or gui.Parent == nil then
		local Shockwaves_5 = Instance.new("Folder")
		Shockwaves_5.Name = "Shockwaves"
		Shockwaves_5.Parent = workspace
		gui = Shockwaves_5
	end

	part.Parent = gui
	return part
end

local function ring(value: vector, value_2: number, value_3: number, value_4: number, flag: boolean, flag_2: boolean) --[[ Line: 73 ]]
	--[[
	Upvalues:
		[1] = color_2
		[2] = gui
		[3] = color
		[4] = RunService
		[5] = vector2
		[6] = vector2_2
		[7] = random
		[8] = Dash
	--]]
	local entry = {}
	local entryTable = {}
	local collection = {}

	for index = 1, 40 do
		local part_2 = Instance.new("Part")
		part_2.Shape = Enum.PartType.Block
		part_2.Anchored = true
		part_2.CanCollide = false
		part_2.CanQuery = false
		part_2.CanTouch = false
		part_2.CastShadow = false
		part_2.Material = Enum.Material.Neon
		part_2.Color = color_2
		part_2.Transparency = 0
		part_2.Size = Vector3.new(0.05, 0.05, 0.05)

		if gui == nil or gui.Parent == nil then
			local Shockwaves_2 = Instance.new("Folder")
			Shockwaves_2.Name = "Shockwaves"
			Shockwaves_2.Parent = workspace
			gui = Shockwaves_2
		end

		part_2.Parent = gui
		entryTable[index] = part_2
		table.insert(collection, entryTable[index])

		if not flag then
			continue
		end

		local part_3 = Instance.new("Part")
		part_3.Shape = Enum.PartType.Block
		part_3.Anchored = true
		part_3.CanCollide = false
		part_3.CanQuery = false
		part_3.CanTouch = false
		part_3.CastShadow = false
		part_3.Material = Enum.Material.Neon
		part_3.Color = color
		part_3.Transparency = 0.55
		part_3.Size = Vector3.new(0.05, 0.05, 0.05)

		if gui == nil or gui.Parent == nil then
			local Shockwaves_3 = Instance.new("Folder")
			Shockwaves_3.Name = "Shockwaves"
			Shockwaves_3.Parent = workspace
			gui = Shockwaves_3
		end

		part_3.Parent = gui
		entry[index] = part_3
		table.insert(collection, entry[index])
	end

	local capturedVar_u_2 = table.create(#collection)
	local amount = 0
	local capturedVar_u_3 = nil
	capturedVar_u_3 = RunService.RenderStepped:Connect(function() --[[ Line: 86 ]]
		--[[
		Upvalues:
			[1] = value_2
			[2] = value_3
			[3] = value_4
			[4] = capturedVar_u_3
			[5] = collection
			[6] = value
			[7] = capturedVar_u_2
			[8] = vector2
			[9] = entryTable
			[10] = flag
			[11] = vector2_2
			[12] = entry
			[13] = flag_2
			[14] = amount
			[15] = random
			[16] = Dash
		--]]
		local amount_2 = workspace:GetServerTimeNow() - value_2
		local value_5 = math.max(amount_2, 0) * value_3

		if value_4 <= value_5 then
			capturedVar_u_3:Disconnect()

			for index_2, collection_2 in collection do
				collection_2:Destroy()
			end
		else
			amount_2 = (value_5 / value_4 - 0.75) / 0.25
			local value_6 = math.clamp(amount_2, 0, 1)
			amount_2 = (math.pi * 2) * value_5 / 40 * 1.08
			local v_4 = math.max(amount_2, 0.05)
			amount_2 = 0
			local value_8

			for index_3 = 1, 40 do
				local v_5 = (index_3 - 0.5) / 40 * 2 * math.pi
				local v_6 = math.cos(v_5)
				local value_7 = math.sin(v_5)
				local vector3 = Vector3.new(v_6, 0, value_7)
				value_7 = -vector3.Z
				local vector3_2 = Vector3.new(value_7, 0, vector3.X)
				value_7 = value + vector3 * value_5
				amount_2 = amount_2 + 1
				vector3 = capturedVar_u_2
				value_8 = vector2.X / 2
				vector3[amount_2] = CFrame.fromMatrix(value_7 + Vector3.new(0, value_8, 0), vector3_2, Vector3.new(0, 1, 0))
				local v_7 = entryTable[index_3]
				v_7.Size = Vector3.new(v_4, vector2.X, vector2.Y)
				v_7.Transparency = value_6

				if not flag then
					continue
				end

				amount_2 = amount_2 + 1
				v_7 = capturedVar_u_2
				local value_9 = vector2.X + vector2_2.X / 2
				v_7[amount_2] = CFrame.fromMatrix(value_7 + Vector3.new(0, value_9, 0), vector3_2, Vector3.new(0, 1, 0))
				v_7 = entry[index_3]
				v_7.Size = Vector3.new(v_4, vector2_2.X, vector2_2.Y)
				v_7.Transparency = value_6 * 0.44999999999999996 + 0.55
			end

			workspace:BulkMoveTo(collection, capturedVar_u_2, Enum.BulkMoveMode.FireCFrameChanged)

			if flag_2 and (value_6 < 1 and amount <= os.clock()) then
				amount = os.clock() + 0.06

				for index_4 = 1, 2 do
					value_6 = random:NextNumber(0, (math.pi * 2))
					value_8 = math.cos(value_6)
					v_4 = math.sin(value_6)
					local vector3_3 = Vector3.new(value_8, 0, v_4)
					Dash.puff(value + vector3_3 * value_5 + Vector3.new(0, 2.7, 0), -vector3_3)
				end
			end
		end
	end)
end

local function burst(self: vector, value_10: number) --[[ Line: 130 ]]
	--[[
	Upvalues:
		[1] = color
		[2] = gui
		[3] = RunService
		[4] = ring
	--]]
	local part_4 = Instance.new("Part")
	part_4.Shape = Enum.PartType.Ball or Enum.PartType.Block
	part_4.Anchored = true
	part_4.CanCollide = false
	part_4.CanQuery = false
	part_4.CanTouch = false
	part_4.CastShadow = false
	part_4.Material = Enum.Material.Neon
	part_4.Color = color
	part_4.Transparency = 0.25
	part_4.Size = Vector3.new(0.05, 0.05, 0.05)

	if gui == nil or gui.Parent == nil then
		local Shockwaves_4 = Instance.new("Folder")
		Shockwaves_4.Name = "Shockwaves"
		Shockwaves_4.Parent = workspace
		gui = Shockwaves_4
	end

	part_4.Parent = gui
	part_4.CFrame = CFrame.new(self)
	local value_11 = os.clock()
	local capturedVar_u_8 = nil
	capturedVar_u_8 = RunService.RenderStepped:Connect(function() --[[ Line: 135 ]]
		--[[
		Upvalues:
			[1] = value_11
			[2] = capturedVar_u_8
			[3] = part_4
			[4] = value_10
		--]]
		local value_12 = (os.clock() - value_11) / 0.3

		if value_12 >= 1 then
			capturedVar_u_8:Disconnect()
			part_4:Destroy()
		else
			local value_13 = 1 - (1 - value_12) * (1 - value_12)
			local v_9 = 3 + (value_10 * 2 * 0.5 - 3) * value_13
			part_4.Size = Vector3.new(v_9, v_9, v_9)
			part_4.Transparency = 0.25 + 0.75 * value_12
		end
	end)
	ring(self - Vector3.new(0, 3, 0), workspace:GetServerTimeNow(), value_10 / 0.35, value_10, false, false)
end
v_1.burst = burst

local function wave(self_2: vector, param_3: number, param_4: number, param_5: number) --[[ Line: 152 ]]
	--[[
	Upvalues:
		[1] = ring
	--]]
	ring(self_2, param_3, param_4, param_5, true, true)
end
v_1.wave = wave

return v_1
