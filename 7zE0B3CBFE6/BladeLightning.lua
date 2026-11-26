-- [[ game.StarterPlayer.StarterPlayerScripts.Client.BladeLightning ]]
-- Decompiled with x2125.xyz
local CollectionService = game:GetService("CollectionService")
local RunService = game:GetService("RunService")
local color = Color3.fromRGB(196, 38, 36)
local entry = { 1, 3 }
local entryTable = { 0.05, 0.1 }
local numberRange = NumberRange.new(0.12, 0.22)
local entryState = { 0.34, 0.58, 0.42 }
local numberRange_2 = NumberRange.new(120, 320)
local numberRange_3 = NumberRange.new(0.4, 1.2)
local numberSequence = NumberSequence.new({
	NumberSequenceKeypoint.new(0, 0),
	NumberSequenceKeypoint.new(0.3, 0.45),
	NumberSequenceKeypoint.new(0.45, 0),
	NumberSequenceKeypoint.new(0.8, 0.1),
	NumberSequenceKeypoint.new(1, 1)
})
local v_1 = {}
local random = Random.new()
local entryData = setmetatable({}, {
	["Edge"] = "k"
})
local entry_2 = setmetatable({}, {
	["Edge"] = "k"
})
local entry_3 = {}
local color_2 = Color3.new(1, 1, 1)
local entry_4 = setmetatable({}, {
	["Edge"] = "k"
})

local function layer(param: string, param_2: string, param_3: number, param_4: userdata) --[[ Line: 112 ]]
	--[[
	Upvalues:
		[1] = numberSequence
	--]]
	local ParticleEmitter = Instance.new("ParticleEmitter")
	ParticleEmitter.Name = param
	ParticleEmitter.Enabled = false
	ParticleEmitter.Texture = param_2
	ParticleEmitter.LightEmission = 0
	ParticleEmitter.LightInfluence = 0
	ParticleEmitter.Brightness = 1
	ParticleEmitter.Transparency = numberSequence
	ParticleEmitter.EmissionDirection = Enum.NormalId.Top
	ParticleEmitter.SpreadAngle = Vector2.zero
	ParticleEmitter.Drag = 6
	ParticleEmitter.LockedToPart = true
	ParticleEmitter.ZOffset = param_3
	ParticleEmitter.Parent = param_4
	return ParticleEmitter
end

local function slotFor(flag: userdata, param_5: userdata, flag_2: number) --[[ Line: 133 ]]
	--[[
	Upvalues:
		[1] = entry_4
		[2] = numberSequence
	--]]
	local collection = entry_4[flag]

	if collection == nil then
		local v_2 = {}
		entry_4[flag] = v_2
	end

	for index = #collection, 1, -1 do
		if collection[index].Attachment:IsDescendantOf(flag) then
			continue
		end

		table.remove(collection, index)
	end

	for index_2, collection_2 in collection do
		if collection_2.FreeAt > flag_2 then
			continue
		end

		collection_2.Attachment.Parent = param_5
		return collection_2
	end

	if #collection >= 24 then
		return nil
	end

	local LightningBolt = Instance.new("Attachment")
	LightningBolt.Name = "LightningBolt"
	local state_table = {
		nil,
		["NormalId"] = nil,
		["Top"] = nil,
		["Enabled"] = 0,
		["Attachment"] = LightningBolt
	}
	local v_3 = Instance.new("ParticleEmitter")
	v_3.Name = "LightningEdge"
	v_3.Enabled = false
	v_3.Texture = "rbxassetid://85983310343924"
	v_3.LightEmission = 0
	v_3.LightInfluence = 0
	v_3.Brightness = 1
	v_3.Transparency = numberSequence
	v_3.EmissionDirection = Enum.NormalId.Top
	v_3.SpreadAngle = Vector2.zero
	v_3.Drag = 6
	v_3.LockedToPart = true
	v_3.ZOffset = 0.3
	v_3.Parent = LightningBolt
	state_table.Edge = v_3
	v_3 = Instance.new("ParticleEmitter")
	v_3.Name = "LightningCore"
	v_3.Enabled = false
	v_3.Texture = "rbxassetid://111954783723267"
	v_3.LightEmission = 0
	v_3.LightInfluence = 0
	v_3.Brightness = 1
	v_3.Transparency = numberSequence
	v_3.EmissionDirection = Enum.NormalId.Top
	v_3.SpreadAngle = Vector2.zero
	v_3.Drag = 6
	v_3.LockedToPart = true
	v_3.ZOffset = 0.32
	v_3.Parent = LightningBolt
	state_table.Core = v_3
	LightningBolt.Parent = param_5
	table.insert(collection, state_table)
	return state_table
end

local function bolt(param_6: userdata, gui: userdata, param_7: userdata, param_8: userdata, value: number) --[[ Line: 168 ]]
	--[[
	Upvalues:
		[1] = slotFor
		[2] = random
		[3] = numberRange
		[4] = entryState
		[5] = numberRange_2
		[6] = numberRange_3
	--]]
	local attachment = slotFor(param_6, gui, value)

	if attachment ~= nil then
		local X = gui.Size / 2
		local v_4 = random:NextNumber(-X.X, X.X)
		local v_5 = random:NextNumber(-X.Y, X.Y)
		local v_6 = random
		local v_7 = -X.Z
		local vector3 = Vector3.new(v_4, v_5, v_6:NextNumber(v_7, X.Z))
		local Y = random:NextUnitVector()
		local v_8 = Y.Y

		if math.abs(v_8) > 0.999 then
			local Unit = Vector3.new(0.05, Y.Y, 0).Unit
		end

		attachment.Attachment.CFrame = CFrame.lookAt(vector3, vector3 + Y) * CFrame.Angles(-(math.pi / 2), 0, 0)
		Y = random:NextNumber(numberRange.Min, numberRange.Max)
		local value_2 = random:NextNumber(-0.22, 0.22)
		v_8 = NumberSequence.new({ NumberSequenceKeypoint.new(0, entryState[1] + value_2), NumberSequenceKeypoint.new(0.5, entryState[2] + value_2), NumberSequenceKeypoint.new(1, entryState[3] + value_2) })
		local numberRange_4 = NumberRange.new(random:NextNumber(0, 360))
		v_6 = NumberRange.new(random:NextNumber(numberRange_2.Min, numberRange_2.Max) * (random:NextNumber() < 0.5 and 1 or -1))
		local numberRange_5 = NumberRange.new(random:NextNumber(numberRange_3.Min, numberRange_3.Max))

		for index_3, gui_2 in { attachment.Edge, attachment.Core } do
			gui_2.Lifetime = NumberRange.new(Y)
			gui_2.Size = v_8
			gui_2.Rotation = numberRange_4
			gui_2.RotSpeed = v_6
			gui_2.Speed = numberRange_5
		end

		attachment.Edge.Color = ColorSequence.new(param_7)
		attachment.Core.Color = ColorSequence.new(param_8)
		attachment.Edge:Emit(1)
		attachment.Core:Emit(1)
		attachment.FreeAt = value + Y + 0.05
	end
end

local function burst(param_9: userdata, param_10: number, param_11: number) --[[ Line: 206 ]]
	--[[
	Upvalues:
		[1] = color
		[2] = color_2
		[3] = random
		[4] = entry
		[5] = bolt
	--]]
	local v_9 = param_9:GetAttribute("LightningColour")

	if typeof(v_9) ~= "Color3" then
		v_9 = color
	end

	local LightningCore = param_9:GetAttribute("LightningCore")

	if typeof(LightningCore) ~= "Color3" then
		LightningCore = v_9:Lerp(color_2, 0.8)
	end

	for index_4 = 1, random:NextInteger(entry[1], entry[2]) do
		local flag_3 = param_9:FindFirstChild("Blade" .. random:NextInteger(1, param_10))

		if not (flag_3 and flag_3:IsA("BasePart")) then
			continue
		end

		bolt(param_9, flag_3, v_9, LightningCore, param_11)
	end
end

local function piecesOf(param_12: userdata) --[[ Line: 219 ]]
	local BladePieces = param_12:GetAttribute("BladePieces")
	return type(BladePieces) ~= "number" and 8 or BladePieces
end

local collectionTable = {}
local value_3 = (-1 / 0)

local function listKatanas(value_4: number) --[[ Line: 229 ]]
	--[[
	Upvalues:
		[1] = value_3
		[2] = collectionTable
		[3] = CollectionService
	--]]
	if value_4 - value_3 >= 0.25 then
		value_3 = value_4
		table.clear(collectionTable)
		local _

		for index_5, entry_5 in CollectionService:GetTagged("Fighter") do
			for index_6, entry_6 in { "Katana", "Katana2" } do
				local flag_4 = entry_5:FindFirstChild(entry_6)

				if not flag_4 then
					continue
				end

				table.insert(collectionTable, flag_4)
			end
		end

		for index_7, entry_7 in CollectionService:GetTagged("DisplayKatana") do
			table.insert(collectionTable, entry_7)
		end
	end
end

local function start() --[[ Line: 248 ]]
	--[[
	Upvalues:
		[1] = RunService
		[2] = listKatanas
		[3] = collectionTable
		[4] = entry_2
		[5] = entryData
		[6] = random
		[7] = burst
		[8] = entry_3
		[9] = entryTable
	--]]
	RunService.RenderStepped:Connect(function(deltaTime) --[[ Line: 249 ]]
		--[[
		Upvalues:
			[1] = listKatanas
			[2] = collectionTable
			[3] = entry_2
			[4] = entryData
			[5] = random
			[6] = burst
			[7] = entry_3
			[8] = entryTable
		--]]
		if deltaTime > 0 then
			local value_5 = os.clock()
			local position = workspace.CurrentCamera.CFrame.Position
			listKatanas(value_5)
			local v_10, stateTableState, Katana

			for index_8, collection_3 in collectionTable do
				if collection_3:GetAttribute("Lightning") ~= true then
					continue
				end

				local v_11 = collection_3:GetAttribute("BladePieces")
				v_10 = type(v_11) ~= "number" and 8 or v_11
				v_11 = collection_3:FindFirstChild("Blade1")
				stateTableState = collection_3:FindFirstChild("Blade" .. v_10)

				if v_11 ~= nil and (stateTableState ~= nil and (v_11:IsA("BasePart") and stateTableState:IsA("BasePart"))) then
					if v_11.Transparency < 1 then
						Katana = v_11.LocalTransparencyModifier < 1
					else
						Katana = false
					end

					if Katana and (v_11.Position - position).Magnitude <= 70 then
						Katana = entry_2[collection_3]
						entry_2[collection_3] = stateTableState.Position
						v_11 = not Katana and 0 or (stateTableState.Position - Katana).Magnitude / deltaTime
						Katana = entryData[collection_3]

						if Katana == nil then
							entryData[collection_3] = value_5 + random:NextNumber(0, 2.6)
						else
							if v_11 > 15 then
								stateTableState = value_5 + 7.5 / v_11
								local v_12 = math.min(Katana, stateTableState)
							end

							if Katana <= value_5 then
								burst(collection_3, v_10, value_5)

								if random:NextNumber() < 0.35 then
									stateTableState = {
										["Edge"] = nil,
										["Core"] = nil,
										["LightningEdge"] = 2,
										["Katana"] = collection_3,
										["At"] = value_5 + random:NextNumber(entryTable[1], entryTable[2])
									}
									table.insert(entry_3, stateTableState)
								end

								local v_13 = value_5 + random:NextNumber(0.9, 2.6)
							end

							entryData[collection_3] = Katana
						end
					else
						entry_2[collection_3] = nil
						entryData[collection_3] = nil
					end
				end
			end

			for index_9 = #entry_3, 1, -1 do
				position = entry_3[index_9]

				if position.At > value_5 then
					continue
				end

				table.remove(entry_3, index_9)
				Katana = position.Katana

				if Katana.Parent and entry_2[Katana] then
					v_10 = Katana:GetAttribute("BladePieces")
					burst(Katana, type(v_10) ~= "number" and 8 or v_10, value_5)

					if position.Left > 1 and random:NextNumber() < 0.35 then
						v_10 = {
							["Edge"] = nil,
							["Core"] = nil,
							["LightningEdge"] = nil,
							["Katana"] = Katana,
							["At"] = value_5 + random:NextNumber(entryTable[1], entryTable[2]),
							["Left"] = position.Left - 1
						}
						table.insert(entry_3, v_10)
					end
				end
			end
		end
	end)
end
v_1.start = start

return v_1
