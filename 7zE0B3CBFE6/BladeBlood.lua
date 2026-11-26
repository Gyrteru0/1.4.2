-- [[ game.StarterPlayer.StarterPlayerScripts.Client.BladeBlood ]]
-- Decompiled with x2125.xyz
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local SwordConfig = require(ReplicatedStorage:WaitForChild("Shared").SwordConfig)
local UIState = require(script.Parent.UIState)
local BladeBlood = SwordConfig.BladeBlood
local color = SwordConfig.Blood.Color
local v_1 = {}
local entry = setmetatable({}, {
	["BladeBlood"] = "k"
})
local random = Random.new()

local function addMark(param: userdata, collection, value: number, param_2: userdata?, param_3: boolean) --[[ Line: 43 ]]
	--[[
	Upvalues:
		[1] = random
		[2] = color
		[3] = BladeBlood
	--]]
	local value_2 = random:NextNumber(0.25, 0.95)
	local BladePieces = param:GetAttribute("BladePieces")
	local BladePieces_2 = (type(BladePieces) ~= "number" or BladePieces < 1) and 4 or BladePieces
	BladePieces = value_2 * BladePieces_2
	local value_3 = math.ceil(BladePieces)
	BladePieces = param:FindFirstChild("Blade" .. math.clamp(value_3, 1, BladePieces_2))

	if BladePieces ~= nil and BladePieces:IsA("BasePart") then
		value_3 = value_2 * BladePieces_2
		local value_4 = value_2 * BladePieces_2
		local value_5 = value_3 - (math.ceil(value_4) - 1)
		local BladeBlood_2 = Instance.new("Part")
		BladeBlood_2.Name = "BladeBlood"
		value_3 = random:NextNumber(0.04, 0.09)
		local value_6 = random:NextNumber(0.07, 0.2)
		BladeBlood_2.Size = Vector3.new(value_3, value_6, 0.012)
		BladeBlood_2.Color = (param_2 or color):Lerp(Color3.new(0, 0, 0), random:NextNumber(0, 0.25))
		BladeBlood_2.Material = Enum.Material.SmoothPlastic
		BladeBlood_2.CanCollide = false
		BladeBlood_2.CanQuery = false
		BladeBlood_2.CanTouch = false
		BladeBlood_2.Massless = true
		BladeBlood_2.CastShadow = false
		value_6 = random:NextNumber(-BladePieces.Size.X / 2 + 0.03, BladePieces.Size.X / 2 - 0.02)
		value_3 = (value_5 - 0.5) * BladePieces.Size.Y
		BladeBlood_2.CFrame = BladePieces.CFrame * CFrame.new(value_6, value_3, value * (BladePieces.Size.Z / 2 + 0.006))
		local WeldConstraint = Instance.new("WeldConstraint")
		WeldConstraint.Part0 = BladePieces
		WeldConstraint.Part1 = BladeBlood_2
		WeldConstraint.Parent = BladeBlood_2
		BladeBlood_2.Parent = BladePieces
		local state_table = {
			["Lerp"] = nil,
			["ReplicatedStorage"] = nil,
			["GetService"] = nil,
			["WeldConstraint"] = nil,
			["require"] = nil,
			["Part"] = BladeBlood_2,
			["Face"] = value,
			["Along"] = value_2,
			["Color"] = param_2 or color,
			["Glow"] = param_3
		}
		table.insert(collection, state_table)

		for index, collection_2 in collection do
			if collection_2.Face ~= value then
				continue
			end

			local value_7 = value_7 + 1
		end

		if BladeBlood.MaxPerSide < 0 then
			for index_2, collection_3 in collection do
				if collection_3.Face ~= value then
					continue
				end

				collection_3.Part:Destroy()
				table.remove(collection, index_2)
				return
			end
		end
	end
end

local function add(self: userdata, param_4: number, flag: userdata?, param_5: boolean?) --[[ Line: 91 ]]
	--[[
	Upvalues:
		[1] = UIState
		[2] = entry
		[3] = addMark
	--]]
	local Katana = self:FindFirstChild("Katana")

	if Katana ~= nil and (flag ~= nil or UIState.Settings.Blood) then
		local v_2 = entry[self] or {}
		entry[self] = v_2

		for index_3 = 1, param_4 do
			addMark(Katana, v_2, 1, flag, param_5 == true)
			addMark(Katana, v_2, -1, flag, param_5 == true)
		end
	end
end
v_1.add = add

local function wipe(self_2: userdata, flag_2: number, value_8: number) --[[ Line: 105 ]]
	--[[
	Upvalues:
		[1] = entry
	--]]
	local entryTable = entry[self_2]

	if entryTable ~= nil then
		for index_4 = #entryTable, 1, -1 do
			local Along = entryTable[index_4]

			if Along.Face ~= flag_2 or Along.Along > value_8 + 0.03 then
				continue
			end

			Along.Part:Destroy()
			table.remove(entryTable, index_4)
		end
	end
end
v_1.wipe = wipe

local function clear(self_3: userdata) --[[ Line: 121 ]]
	--[[
	Upvalues:
		[1] = entry
	--]]
	entry[self_3] = nil

	for index_5, entry_2 in { "Katana", "Katana2" } do
		local flag_3 = self_3:FindFirstChild(entry_2)

		if not flag_3 then
			continue
		end

		for index_6, Name in flag_3:GetDescendants() do
			if Name.Name ~= "BladeBlood" or not Name:IsA("BasePart") then
				continue
			end

			Name:Destroy()
		end
	end
end
v_1.clear = clear

local function colours(self_4: userdata) --[[ Line: 137 ]]
	--[[
	Upvalues:
		[1] = entry
	--]]
	local v_3 = {}

	for index_7, Glow in entry[self_4] or {} do
		local stateTableState = {
			nil,
			["NextNumber"] = nil,
			["Color"] = Glow.Color,
			["Glow"] = Glow.Glow
		}
		table.insert(v_3, stateTableState)
	end

	return v_3
end
v_1.colours = colours

local function has(self_5: userdata) --[[ Line: 146 ]]
	--[[
	Upvalues:
		[1] = entry
	--]]
	local flag_4 = entry[self_5]
	local flag_5

	if flag_4 == nil then
		flag_5 = false
	else
		flag_5 = #flag_4 > 0
	end

	return flag_5
end
v_1.has = has

return v_1
