-- [[ game.StarterPlayer.StarterPlayerScripts.Client.SceneryLOD ]]
-- Decompiled with x2125.xyz
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Await = require(script.Parent.Await)
local Shared = ReplicatedStorage:WaitForChild("Shared")
local ArenaLayout = require(Shared.ArenaLayout)
local Graphics = require(script.Parent.Graphics)
local v_1 = {}
local Forest = ArenaLayout.Forest
local LOD

if Forest and Forest.Style then
	LOD = Forest.Style.LOD
else
	LOD = nil
end

local collection = {}
local amount = 0
local flag = true
local SceneryStandIns_2 = nil
local SceneryTable = {}
local amount_2 = (1 / 0)
local SceneryShadows = nil
local param = ""
local state_table = {
	["StandIn"] = true,
	["Jitter"] = true,
	["add"] = true,
	["Model"] = true
}
local entry = {}
local entryTable = {}

local function wobble(value: number, value_2: number) --[[ Line: 147 ]]
	local v_2 = math.noise(value * 0.137 + 0.5, value_2 * 0.137 + 0.5, 7.3) * 2
	return math.clamp(v_2, -1, 1)
end

local function add(X: vector, value_3: string, collection_2, param_2: userdata?, param_3: userdata?, param_4: userdata?) --[[ Line: 151 ]]
	--[[
	Upvalues:
		[1] = collection
		[2] = SceneryTable
		[3] = LOD
	--]]
	local v_3 = math.noise(X.X * 0.137 + 0.5, X.Z * 0.137 + 0.5, 7.3) * 2
	local value_4 = math.clamp(v_3, -1, 1)

	for index, collection_3 in collection_2 do
		if not collection_3.CastShadow then
			continue
		end

		local v_4 = v_3 or {}
		table.insert(v_4, collection_3)
	end

	local stateTableState = {
		nil,
		["math"] = nil,
		["Shadow"] = nil,
		["Reach"] = nil,
		["Keep"] = nil,
		["Crown"] = nil,
		["Template"] = nil,
		["StandIn"] = true,
		["Jitter"] = 0,
		["Model"] = nil,
		["IsA"] = nil,
		["Trunk"] = nil,
		["FindFirstChild"] = nil,
		["GetAttribute"] = 0,
		["X"] = X.X,
		["Z"] = X.Z,
		["Near"] = SceneryTable[value_3] * (1 + LOD.Jitter * value_4),
		["Kind"] = value_3,
		["Wobble"] = value_4,
		["Parts"] = collection_2,
		["Casts"] = nil,
		["Keep"] = param_2,
		["Crown"] = param_3,
		["Template"] = param_4
	}
	table.insert(collection, stateTableState)
end

local function addTree(flag_2: userdata) --[[ Line: 178 ]]
	--[[
	Upvalues:
		[1] = ReplicatedStorage
		[2] = add
	--]]
	if flag_2:IsA("Model") then
		local Trunk = flag_2:FindFirstChild("Trunk")

		if not (Trunk and Trunk:IsA("BasePart")) then
			Trunk = nil
		end

		local Crown = flag_2:FindFirstChild("Crown")
		local Dead

		if Crown and Crown:IsA("BasePart") then
			local StandIn = Crown:GetAttribute("StandIn")
			local TreeStandIns = ReplicatedStorage:FindFirstChild("TreeStandIns")

			if type(StandIn) == "string" and TreeStandIns then
				Dead = TreeStandIns:FindFirstChild(StandIn)
			else
				Dead = nil
			end

			if Dead and Dead:IsA("BasePart") then
				add(Crown.Position, Crown:GetAttribute("Treeline") and "Treeline" or "Trees", { Crown }, Trunk, Crown, Dead)
			end
		else
			Dead = flag_2:FindFirstChild("Dead")

			if Dead and Dead:IsA("BasePart") then
				add(Dead.Position, Dead:GetAttribute("Treeline") and "Treeline" or "Dead", { Dead }, Trunk)
			end
		end
	else
		return
	end
end

local function addBush(param_5: userdata) --[[ Line: 200 ]]
	--[[
	Upvalues:
		[1] = add
	--]]
	local entryState = {}

	for index_2, entry_2 in param_5:GetDescendants() do
		if not entry_2:IsA("BasePart") then
			continue
		end

		table.insert(entryState, entry_2)
	end

	if #entryState > 0 then
		add(entryState[1].Position, "Bushes", entryState)
	end
end

local function addTile(Name: userdata) --[[ Line: 212 ]]
	--[[
	Upvalues:
		[1] = add
	--]]
	if Name:IsA("BasePart") then
		add(Name.Position, Name.Name == "Petals" and "Petals" or "Ground", { Name })
	end
end

local function hidePart(entityState, LocalTransparencyModifier: userdata) --[[ Line: 221 ]]
	if entityState[LocalTransparencyModifier] == nil then
		entityState[LocalTransparencyModifier] = LocalTransparencyModifier.LocalTransparencyModifier
		LocalTransparencyModifier.LocalTransparencyModifier = 1
	end

	for index_3, LocalTransparencyModifier_2 in LocalTransparencyModifier:GetChildren() do
		if entityState[LocalTransparencyModifier_2] ~= nil then
			continue
		end

		if LocalTransparencyModifier_2:IsA("Decal") then
			entityState[LocalTransparencyModifier_2] = LocalTransparencyModifier_2.LocalTransparencyModifier
			LocalTransparencyModifier_2.LocalTransparencyModifier = 1
		elseif LocalTransparencyModifier_2:IsA("SurfaceGui") and LocalTransparencyModifier_2.Enabled then
			entityState[LocalTransparencyModifier_2] = true
			LocalTransparencyModifier_2.Enabled = false
		end
	end
end

local function setScenery(Hidden, flag_3: boolean) --[[ Line: 240 ]]
	--[[
	Upvalues:
		[1] = hidePart
	--]]
	local Hidden_2 = Hidden.Hidden

	if flag_3 then
		for index_4, entry_3 in Hidden.Parts do
			hidePart(Hidden_2, entry_3)
		end
	else
		for index_5, Hidden_3 in Hidden_2 do
			if type(Hidden_3) == "number" then
				index_5.LocalTransparencyModifier = Hidden_3
			else
				index_5.Enabled = Hidden_3
			end
		end

		table.clear(Hidden_2)
	end
end

local function addOther(gui: userdata) --[[ Line: 260 ]]
	--[[
	Upvalues:
		[1] = entry
		[2] = SceneryTable
		[3] = collection
		[4] = hidePart
	--]]
	if gui:IsA("BasePart") and gui.Transparency < 1 then
		local position = gui.Position
		local v_5 = position.X / 48
		local value_5 = math.floor(v_5)
		v_5 = position.Z / 48
		local value_6 = math.floor(v_5)
		v_5 = value_5 .. "," .. value_6
		local Hidden_4 = entry[v_5]

		if Hidden_4 == nil then
			local config = {
				["X"] = nil,
				["insert"] = nil,
				["Kind"] = nil,
				["Wobble"] = "Scenery",
				["Casts"] = 0,
				["Reach"] = nil,
				["Keep"] = nil,
				["Template"] = true,
				["State"] = nil,
				["Jitter"] = nil,
				["add"] = nil,
				["Model"] = nil,
				["IsA"] = 0,
				["Trunk"] = 34.08,
				["BasePart"] = nil,
				["X"] = (value_5 + 0.5) * 48,
				["Z"] = (value_6 + 0.5) * 48,
				["Near"] = SceneryTable.Scenery,
				["Parts"] = {},
				["Hidden"] = {}
			}
			entry[v_5] = config
			table.insert(collection, config)
		end

		table.insert(Hidden_4.Parts, gui)
		value_5 = 34.08 + gui.Size.Magnitude / 2
		Hidden_4.Reach = math.max(Hidden_4.Reach, value_5)

		if Hidden_4.State ~= 0 then
			hidePart(Hidden_4.Hidden, gui)
		end
	end
end

local function addOthers(DescendantAdded: userdata) --[[ Line: 299 ]]
	--[[
	Upvalues:
		[1] = state_table
		[2] = entryTable
		[3] = addOther
	--]]
	if not (state_table[DescendantAdded.Name] or entryTable[DescendantAdded]) then
		entryTable[DescendantAdded] = true
		DescendantAdded.DescendantAdded:Connect(addOther)
		addOther(DescendantAdded)

		for index_6, entry_4 in DescendantAdded:GetDescendants() do
			addOther(entry_4)

			if index_6 % 3000 ~= 0 then
				continue
			end

			task.wait()
		end
	end
end

local function relevel(SceneryShadows_2, param_6: string) --[[ Line: 318 ]]
	--[[
	Upvalues:
		[1] = SceneryTable
		[2] = LOD
		[3] = amount_2
		[4] = SceneryShadows
		[5] = param
		[6] = collection
	--]]
	local v_6 = SceneryShadows_2.LOD
	local LODScale = SceneryShadows_2.LODScale
	SceneryTable.Trees = v_6.Trees or LOD.Trees * LODScale
	SceneryTable.Treeline = v_6.Treeline or LOD.Treeline.Far
	SceneryTable.Dead = v_6.Dead or LOD.Dead * LODScale
	SceneryTable.Bushes = v_6.Bushes or LOD.Bushes * LODScale
	SceneryTable.Ground = v_6.Ground or LOD.Ground * LODScale
	SceneryTable.Petals = v_6.Petals or LOD.Petals * LODScale
	SceneryTable.Scenery = v_6.Scenery or (1 / 0)
	local HideFrom = v_6.HideFrom or LOD.HideFrom

	for index_7, entry_5 in {
		"Trees",
		"Treeline",
		"Dead",
		"Bushes",
		"Ground",
		"Petals"
	} do
		v_6 = SceneryTable
		v_6[entry_5] = math.min(SceneryTable[entry_5], HideFrom)
	end

	SceneryShadows = SceneryShadows_2.SceneryShadows
	param = param_6

	for index_8, collection_4 in collection do
		collection_4.Near = SceneryTable[collection_4.Kind] * (1 + LOD.Jitter * collection_4.Wobble)
	end
end

local function makeStandIn(Template) --[[ Line: 346 ]]
	--[[
	Upvalues:
		[1] = SceneryStandIns_2
	--]]
	local Template_2 = Template.Template
	local Crown_2 = Template.Crown
	local v_7 = Template_2:GetAttribute("CrownSize")
	local value_7 = (typeof(v_7) ~= "Vector3" or v_7.X <= 0) and 1 or Crown_2.Size.X / v_7.X
	v_7 = Template_2:Clone()
	v_7.Size = Template_2.Size * value_7
	v_7.CFrame = Crown_2.CFrame
	v_7.Transparency = 1
	v_7.Parent = SceneryStandIns_2
	return v_7
end

local function setState(StandIn_2, param_7: number) --[[ Line: 359 ]]
	--[[
	Upvalues:
		[1] = setScenery
	--]]
	if StandIn_2.Kind == "Scenery" then
		setScenery(StandIn_2, param_7 ~= 0)
	else
		local v_8 = param_7 == 0 and 0 or 1

		for index_9, entry_6 in StandIn_2.Parts do
			entry_6.LocalTransparencyModifier = v_8
		end

		if StandIn_2.Keep then
			StandIn_2.Keep.LocalTransparencyModifier = param_7 == 2 and 1 or 0
		end

		if StandIn_2.StandIn then
			StandIn_2.StandIn.Transparency = param_7 == 1 and 0 or 1
		end
	end

	StandIn_2.State = param_7
end

local function step() --[[ Line: 378 ]]
	--[[
	Upvalues:
		[1] = collection
		[2] = LOD
		[3] = SceneryShadows
		[4] = amount
		[5] = flag
		[6] = amount_2
		[7] = makeStandIn
		[8] = setState
	--]]
	local v_9 = workspace.CurrentCamera
	local value_8 = #collection

	if v_9 == nil or value_8 == 0 then
		return
	end

	local position_2 = v_9.CFrame.Position
	v_9 = LOD.Margin
	local SceneryShadows_3 = SceneryShadows
	local PerFrame = LOD.PerFrame
	local amount_3 = 0

	for index_10 = 1, math.min(PerFrame, value_8) do
		amount = amount % value_8 + 1
		local Template_3 = collection[amount]
		local value_9 = Template_3.X - position_2.X
		local value_10 = Template_3.Z - position_2.Z
		local value_11 = value_9 * value_9 + value_10 * value_10
		value_10 = math.sqrt(value_11) - Template_3.Reach

		if Template_3.Casts then
			local flag_4 = SceneryShadows_3 ~= nil and (SceneryShadows_3 > 0 and (value_10 >= SceneryShadows_3 and Template_3.Shadow))

			if flag_4 then
				flag_4 = value_10 < SceneryShadows_3 + v_9
			end

			if flag_4 ~= Template_3.Shadow then
				Template_3.Shadow = flag_4

				for index_11, entry_7 in Template_3.Casts do
					entry_7.CastShadow = flag_4
				end
			end
		end

		local flag_5 = not flag and 0 or (amount_2 < value_10 and Template_3.Kind ~= "Scenery" and 2 or (Template_3.Near > 0 and (value_10 < Template_3.Near or Template_3.State == 0 and value_10 < Template_3.Near + v_9) and 0 or 1))

		if flag_5 == Template_3.State then
			continue
		end

		if flag_5 == 1 and (Template_3.Template and Template_3.StandIn == nil) then
			if LOD.Build > amount_3 then
				amount_3 = amount_3 + 1
				Template_3.StandIn = makeStandIn(Template_3)
				setState(Template_3, flag_5)
			end
		else
			setState(Template_3, flag_5)
		end
	end
end

local function trianglesOf(TriangleCount: userdata) --[[ Line: 426 ]]
	if not TriangleCount:IsA("PartOperation") then
		return 12
	end

	local TriangleCount_2, v_10 = pcall(function() --[[ Line: 428 ]]
		--[[
		Upvalues:
			[1] = TriangleCount
		--]]
		return TriangleCount.TriangleCount
	end)
	return (not TriangleCount_2 or type(v_10) ~= "number") and 0 or v_10
end

local function studioHook() --[[ Line: 436 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = collection
		[3] = param
		[4] = SceneryTable
		[5] = amount_2
		[6] = SceneryShadows
		[7] = ReplicatedStorage
	--]]
	local StudioSceneryInput = Instance.new("BindableFunction")
	StudioSceneryInput.Name = "StudioSceneryInput"

	local function getStateTable(self: string?) --[[ Line: 439 ]]
		--[[
		Upvalues:
			[1] = flag
			[2] = collection
			[3] = param
			[4] = SceneryTable
			[5] = amount_2
			[6] = SceneryShadows
		--]]
		if self == "Off" then
			flag = false
		elseif self == "On" then
			flag = true
		end

		local amount_4 = 0

		for index_12, collection_5 in collection do
			if collection_5.Kind == "Scenery" then
				amount_4 = amount_4 + 1
				local value_12 = value_12 + #collection_5.Parts

				if collection_5.State ~= 0 then
					local value_13 = value_13 + 1
				end
			else
				if collection_5.Casts and not collection_5.Shadow then
					local value_14 = value_14 + 1
				end

				for index_13, TriangleCount_3 in collection_5.Parts do
					local amount_5

					if TriangleCount_3:IsA("PartOperation") then
						local TriangleCount_4, v_11 = pcall(function() --[[ Line: 428 ]]
							--[[
							Upvalues:
								[1] = TriangleCount_3
							--]]
							return TriangleCount_3.TriangleCount
						end)
						amount_5 = (not TriangleCount_4 or type(v_11) ~= "number") and 0 or v_11
					else
						amount_5 = 12
					end

					local value_15 = value_15 + amount_5
				end

				local value_16 = value_16 + 0

				if collection_5.State == 0 then
					local value_17 = value_17 + 1
					local value_18 = value_18 + value_15
				elseif collection_5.State == 1 then
					local value_19 = value_19 + 1

					if collection_5.StandIn then
						local StandIn_3 = collection_5.StandIn
						local amount_6

						if StandIn_3:IsA("PartOperation") then
							local TriangleCount_5, v_12 = pcall(function() --[[ Line: 428 ]]
								--[[
								Upvalues:
									[1] = StandIn_3
								--]]
								return StandIn_3.TriangleCount
							end)
							amount_6 = (not TriangleCount_5 or type(v_12) ~= "number") and 0 or v_12
						else
							amount_6 = 12
						end

						local value_18 = value_18 + amount_6
					end
				else
					local value_20 = value_20 + 1
				end

				if collection_5.StandIn then
					local value_21 = value_21 + 1
				end
			end
		end

		local v_13 = workspace:FindFirstChild("Arena")

		if v_13 then
			v_13 = v_13:FindFirstChild("Trees")
		end

		local stateTableData = {
			["math"] = nil,
			["add"] = nil,
			["Model"] = nil,
			["IsA"] = nil,
			["Trunk"] = nil,
			["FindFirstChild"] = nil,
			["BasePart"] = nil,
			["GetAttribute"] = nil,
			["TreeStandIns"] = nil,
			["type"] = nil,
			["string"] = nil,
			["Position"] = nil,
			["Treeline"] = nil,
			["Trees"] = nil,
			["Dead"] = nil,
			["addTree"] = nil,
			["GetDescendants"] = nil,
			["Bushes"] = nil,
			["On"] = flag,
			["Items"] = #collection - amount_4,
			["Full"] = 0,
			["Far"] = 0,
			["Gone"] = 0,
			["StandIns"] = 0,
			["Triangles"] = 0,
			["AllFull"] = 0
		}

		if v_13 then
			v_13 = v_13:GetAttribute("Treeline")
		end

		stateTableData.Treeline = v_13
		stateTableData.Level = param
		stateTableData.Distances = table.clone(SceneryTable)
		stateTableData.HideFrom = amount_2
		stateTableData.ShadowsWithin = SceneryShadows
		stateTableData.Unshaded = 0
		stateTableData.Squares = amount_4
		stateTableData.SquaresHidden = 0
		stateTableData.SceneryParts = 0
		local Scenery

		if SceneryTable.Scenery < (1 / 0) then
			Scenery = SceneryTable.Scenery
		else
			Scenery = nil
		end

		stateTableData.SceneryWithin = Scenery
		return stateTableData
	end
	StudioSceneryInput.OnInvoke = getStateTable

	StudioSceneryInput.Parent = ReplicatedStorage
end

local function start() --[[ Line: 487 ]]
	--[[
	Upvalues:
		[1] = ArenaLayout
		[2] = LOD
		[3] = SceneryStandIns_2
		[4] = Graphics
		[5] = relevel
		[6] = Await
		[7] = ReplicatedStorage
		[8] = addTree
		[9] = addBush
		[10] = addTile
		[11] = addOthers
		[12] = RunService
		[13] = step
		[14] = flag
		[15] = collection
		[16] = param
		[17] = SceneryTable
		[18] = amount_2
		[19] = SceneryShadows
	--]]
	if ArenaLayout.Look == "Forest" and LOD ~= nil then
		local SceneryStandIns = Instance.new("Folder")
		SceneryStandIns.Name = "SceneryStandIns"
		SceneryStandIns.Parent = workspace
		SceneryStandIns_2 = SceneryStandIns
		Graphics.changed(relevel)
		task.spawn(function() --[[ Line: 496 ]]
			--[[
			Upvalues:
				[1] = Await
				[2] = ReplicatedStorage
				[3] = addTree
				[4] = addBush
				[5] = addTile
			--]]
			local v_14 = Await.arena()
			ReplicatedStorage:WaitForChild("TreeStandIns", 30)

			for index_14, entryData in {
				{ "Trees", addTree },
				{ "Bushes", addBush },
				{ "Carpet", addTile }
			} do
				local ChildAdded = Await.child(v_14, entryData[1])

				if not ChildAdded then
					continue
				end

				for index_15, entry_8 in ChildAdded:GetChildren() do
					entryData[2](entry_8)
				end

				ChildAdded.ChildAdded:Connect(entryData[2])
			end
		end)
		task.spawn(function() --[[ Line: 511 ]]
			--[[
			Upvalues:
				[1] = Await
				[2] = addOthers
			--]]
			local ChildAdded_2 = Await.arena()
			ChildAdded_2.ChildAdded:Connect(function(child: userdata) --[[ Line: 513 ]]
				--[[
				Upvalues:
					[1] = addOthers
				--]]
				task.spawn(addOthers, child)
			end)

			for index_16, entry_9 in ChildAdded_2:GetChildren() do
				addOthers(entry_9)
			end
		end)
		task.spawn(function() --[[ Line: 520 ]]
			--[[
			Upvalues:
				[1] = addOthers
				[2] = Await
			--]]
			addOthers(Await.child(workspace, "ForgeWall"))
		end)
		RunService.Heartbeat:Connect(step)

		if RunService:IsStudio() then
			local StudioSceneryInput_2 = Instance.new("BindableFunction")
			StudioSceneryInput_2.Name = "StudioSceneryInput"

			local function getStateTable_2(self_2: string?) --[[ Line: 439 ]]
				--[[
				Upvalues:
					[1] = flag
					[2] = collection
					[3] = param
					[4] = SceneryTable
					[5] = amount_2
					[6] = SceneryShadows
				--]]
				if self_2 == "Off" then
					flag = false
				elseif self_2 == "On" then
					flag = true
				end

				local amount_7 = 0

				for index_17, collection_6 in collection do
					if collection_6.Kind == "Scenery" then
						amount_7 = amount_7 + 1
						local value_22 = value_22 + #collection_6.Parts

						if collection_6.State ~= 0 then
							local value_23 = value_23 + 1
						end
					else
						if collection_6.Casts and not collection_6.Shadow then
							local value_24 = value_24 + 1
						end

						for index_18, TriangleCount_6 in collection_6.Parts do
							local amount_8

							if TriangleCount_6:IsA("PartOperation") then
								local TriangleCount_7, v_15 = pcall(function() --[[ Line: 428 ]]
									--[[
									Upvalues:
										[1] = TriangleCount_6
									--]]
									return TriangleCount_6.TriangleCount
								end)
								amount_8 = (not TriangleCount_7 or type(v_15) ~= "number") and 0 or v_15
							else
								amount_8 = 12
							end

							local value_25 = value_25 + amount_8
						end

						local value_26 = value_26 + 0

						if collection_6.State == 0 then
							local value_27 = value_27 + 1
							local value_28 = value_28 + value_25
						elseif collection_6.State == 1 then
							local value_29 = value_29 + 1

							if collection_6.StandIn then
								local StandIn_4 = collection_6.StandIn
								local amount_9

								if StandIn_4:IsA("PartOperation") then
									local TriangleCount_8, v_16 = pcall(function() --[[ Line: 428 ]]
										--[[
										Upvalues:
											[1] = StandIn_4
										--]]
										return StandIn_4.TriangleCount
									end)
									amount_9 = (not TriangleCount_8 or type(v_16) ~= "number") and 0 or v_16
								else
									amount_9 = 12
								end

								local value_28 = value_28 + amount_9
							end
						else
							local value_30 = value_30 + 1
						end

						if collection_6.StandIn then
							local value_31 = value_31 + 1
						end
					end
				end

				local v_17 = workspace:FindFirstChild("Arena")

				if v_17 then
					v_17 = v_17:FindFirstChild("Trees")
				end

				local stateTableTable = {
					["math"] = nil,
					["add"] = nil,
					["Model"] = nil,
					["IsA"] = nil,
					["Trunk"] = nil,
					["FindFirstChild"] = nil,
					["BasePart"] = nil,
					["GetAttribute"] = nil,
					["TreeStandIns"] = nil,
					["type"] = nil,
					["string"] = nil,
					["Position"] = nil,
					["Treeline"] = nil,
					["Trees"] = nil,
					["Dead"] = nil,
					["addTree"] = nil,
					["GetDescendants"] = nil,
					["Bushes"] = nil,
					["On"] = flag,
					["Items"] = #collection - amount_7,
					["Full"] = 0,
					["Far"] = 0,
					["Gone"] = 0,
					["StandIns"] = 0,
					["Triangles"] = 0,
					["AllFull"] = 0
				}

				if v_17 then
					v_17 = v_17:GetAttribute("Treeline")
				end

				stateTableTable.Treeline = v_17
				stateTableTable.Level = param
				stateTableTable.Distances = table.clone(SceneryTable)
				stateTableTable.HideFrom = amount_2
				stateTableTable.ShadowsWithin = SceneryShadows
				stateTableTable.Unshaded = 0
				stateTableTable.Squares = amount_7
				stateTableTable.SquaresHidden = 0
				stateTableTable.SceneryParts = 0
				local Scenery_2

				if SceneryTable.Scenery < (1 / 0) then
					Scenery_2 = SceneryTable.Scenery
				else
					Scenery_2 = nil
				end

				stateTableTable.SceneryWithin = Scenery_2
				return stateTableTable
			end
			StudioSceneryInput_2.OnInvoke = getStateTable_2

			StudioSceneryInput_2.Parent = ReplicatedStorage
		end
	end
end
v_1.start = start

return v_1
