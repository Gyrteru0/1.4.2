-- [[ game.StarterPlayer.StarterPlayerScripts.Client.Graphics ]]
-- Decompiled with x2125.xyz
local Lighting = game:GetService("Lighting")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local GraphicsLevels = require(Shared.GraphicsLevels)
local SavedSettings = require(Shared.SavedSettings)
local Await = require(script.Parent.Await)
local UIState = require(script.Parent.UIState)
local state_table = {
	["Rain"] = true,
	["Tornado"] = true,
	["SceneryShadows"] = true
}
local stateTableState = {
	["compose"] = "Ripples",
	["get"] = "RipplesFine"
}
local collection = { "River", "Stream" }
local stateTableData = {
	["delay"] = true,
	["BloomEffect"] = true,
	["FindFirstChildOfClass"] = true,
	["Enabled"] = true,
	["Bloom"] = true
}
local v_1 = {}

local function compose(param: string) --[[ Line: 78 ]]
	--[[
	Upvalues:
		[1] = GraphicsLevels
		[2] = UIState
		[3] = SavedSettings
	--]]
	local RenderDistance = GraphicsLevels.profile(param)
	local v_2 = table.clone(RenderDistance)
	v_2.Shadows = GraphicsLevels.cleanShadows(UIState.Settings.Shadows) or RenderDistance.Shadows
	local RenderDistance_2 = SavedSettings.value("RenderDistance", UIState.Settings.RenderDistance) or RenderDistance.RenderDistance
	v_2.RenderDistance = RenderDistance_2
	local v_3 = table.clone(RenderDistance.LOD)
	v_3.HideFrom = RenderDistance_2
	v_3.Scenery = RenderDistance_2
	v_2.LOD = v_3
	local value
	v_3, value = GraphicsLevels.fogFor(RenderDistance_2)
	v_2.FogPlace = v_3
	v_2.FogDensity = value
	value = SavedSettings.value("Weather", UIState.Settings.Weather)

	if value ~= nil and value < 1 then
		v_2.Weather = value
		v_2.Snow = RenderDistance.Snow * value
		v_2.Rain = RenderDistance.Rain * value
		v_2.RainPuffs = RenderDistance.RainPuffs * value
		v_2.Tornado = RenderDistance.Tornado * value
	end

	value = SavedSettings.value("SceneryShadows", UIState.Settings.SceneryShadows)

	if value ~= nil then
		if GraphicsLevels.SCENERY_SHADOWS_ALL <= value then
			value = nil
		end

		v_2.SceneryShadows = value
	end

	return v_2
end

local flag = GraphicsLevels.clean(UIState.Settings.Graphics)
local RenderDistanceTable = compose(flag)
local collectionTable = {}
local collectionState = {}
local collectionData = {}
local ShadowSoftness = nil
local flag_2 = false

local function level() --[[ Line: 127 ]]
	--[[
	Upvalues:
		[1] = flag
	--]]
	return flag
end
v_1.level = level

local function profile() --[[ Line: 131 ]]
	--[[
	Upvalues:
		[1] = RenderDistanceTable
	--]]
	return RenderDistanceTable
end
v_1.profile = profile

local function get(self: string) --[[ Line: 135 ]]
	--[[
	Upvalues:
		[1] = RenderDistanceTable
	--]]
	return RenderDistanceTable[self]
end
v_1.get = get

local function changed(self_2: (...any) -> ...any) --[[ Line: 140 ]]
	--[[
	Upvalues:
		[1] = collectionTable
		[2] = RenderDistanceTable
		[3] = flag
	--]]
	table.insert(collectionTable, self_2)
	self_2(RenderDistanceTable, flag)
end
v_1.changed = changed

local function setBloom() --[[ Line: 145 ]]
	--[[
	Upvalues:
		[1] = UIState
		[2] = setBloom
		[3] = Lighting
		[4] = RenderDistanceTable
	--]]
	if UIState.ImpactFrame then
		task.delay(0.5, setBloom)
	else
		local BloomEffect = Lighting:FindFirstChildOfClass("BloomEffect")

		if BloomEffect and BloomEffect.Enabled ~= RenderDistanceTable.Bloom then
			BloomEffect.Enabled = RenderDistanceTable.Bloom
		end
	end
end

local function setShadows() --[[ Line: 163 ]]
	--[[
	Upvalues:
		[1] = RenderDistanceTable
		[2] = flag_2
		[3] = Lighting
		[4] = ShadowSoftness
	--]]
	local Shadows = RenderDistanceTable.Shadows
	flag_2 = true
	local flag_3 = Shadows ~= "Off"

	if Lighting.GlobalShadows ~= flag_3 then
		Lighting.GlobalShadows = flag_3
	end

	if Shadows == "Hard" then
		if ShadowSoftness == nil then
			ShadowSoftness = Lighting.ShadowSoftness
		end

		if Lighting.ShadowSoftness ~= 0 then
			Lighting.ShadowSoftness = 0
		end
	elseif ShadowSoftness ~= nil then
		Lighting.ShadowSoftness = ShadowSoftness
		ShadowSoftness = nil
	end

	flag_2 = false
end

local function setSprays() --[[ Line: 187 ]]
	--[[
	Upvalues:
		[1] = collectionState
		[2] = RenderDistanceTable
	--]]
	for index, collection_2 in collectionState do
		if collection_2.Enabled == RenderDistanceTable.WaterSpray then
			continue
		end

		collection_2.Enabled = RenderDistanceTable.WaterSpray

		if not RenderDistanceTable.WaterSpray then
			collection_2:Clear()
		end
	end
end

local function setRipples() --[[ Line: 198 ]]
	--[[
	Upvalues:
		[1] = collectionData
		[2] = RenderDistanceTable
		[3] = stateTableState
	--]]
	for index_2, collection_3 in collectionData do
		local flag_4 = RenderDistanceTable[stateTableState[collection_3.Name]] == true

		if collection_3.Enabled == flag_4 then
			continue
		end

		collection_3.Enabled = flag_4
	end
end

local function addSpray(Name: userdata) --[[ Line: 207 ]]
	--[[
	Upvalues:
		[1] = state_table
		[2] = collectionState
		[3] = RenderDistanceTable
		[4] = stateTableState
		[5] = collectionData
	--]]
	local _

	if Name:IsA("ParticleEmitter") and (state_table[Name.Name] and not table.find(collectionState, Name)) then
		table.insert(collectionState, Name)

		if not RenderDistanceTable.WaterSpray then
			Name.Enabled = false
			return
		end
	elseif Name:IsA("Beam") and (stateTableState[Name.Name] and not table.find(collectionData, Name)) then
		table.insert(collectionData, Name)

		if RenderDistanceTable[stateTableState[Name.Name]] ~= true then
			Name.Enabled = false
		end
	end
end

local function sameFields(collection_4, collection_5, flag_5: string?) --[[ Line: 228 ]]
	for index_3, collection_6 in collection_4 do
		if index_3 == flag_5 or collection_5[index_3] == collection_6 then
			continue
		end

		return false
	end

	for index_4 in collection_5 do
		if index_4 == flag_5 or collection_4[index_4] ~= nil then
			continue
		end

		return false
	end

	return true
end

local function apply(param_2) --[[ Line: 244 ]]
	--[[
	Upvalues:
		[1] = GraphicsLevels
		[2] = compose
		[3] = flag
		[4] = sameFields
		[5] = RenderDistanceTable
		[6] = flag_2
		[7] = Lighting
		[8] = ShadowSoftness
		[9] = UIState
		[10] = setBloom
		[11] = setSprays
		[12] = collectionData
		[13] = stateTableState
		[14] = collectionTable
	--]]
	local flag_6 = GraphicsLevels.clean(param_2)
	local Shadows_2 = compose(flag_6)

	if flag_6 ~= flag or not (sameFields(Shadows_2, RenderDistanceTable, "LOD") and sameFields(Shadows_2.LOD, RenderDistanceTable.LOD)) then
		flag = flag_6
		RenderDistanceTable = Shadows_2
		Shadows_2 = RenderDistanceTable.Shadows
		flag_2 = true
		flag_6 = Shadows_2 ~= "Off"

		if Lighting.GlobalShadows ~= flag_6 then
			Lighting.GlobalShadows = flag_6
		end

		if Shadows_2 == "Hard" then
			if ShadowSoftness == nil then
				ShadowSoftness = Lighting.ShadowSoftness
			end

			if Lighting.ShadowSoftness ~= 0 then
				Lighting.ShadowSoftness = 0
			end
		elseif ShadowSoftness ~= nil then
			Lighting.ShadowSoftness = ShadowSoftness
			ShadowSoftness = nil
		end

		flag_2 = false

		if UIState.ImpactFrame then
			task.delay(0.5, setBloom)
		else
			local BloomEffect_2 = Lighting:FindFirstChildOfClass("BloomEffect")

			if BloomEffect_2 and BloomEffect_2.Enabled ~= RenderDistanceTable.Bloom then
				BloomEffect_2.Enabled = RenderDistanceTable.Bloom
			end
		end

		setSprays()

		for index_5, collection_7 in collectionData do
			local flag_7 = RenderDistanceTable[stateTableState[collection_7.Name]] == true

			if collection_7.Enabled == flag_7 then
				continue
			end

			collection_7.Enabled = flag_7
		end

		for index_6, collection_8 in collectionTable do
			task.spawn(collection_8, RenderDistanceTable, flag)
		end
	end
end

UIState.changed(function(flag_8: string, param_3) --[[ Line: 264 ]]
	--[[
	Upvalues:
		[1] = stateTableData
		[2] = apply
		[3] = UIState
	--]]
	if stateTableData[flag_8] then
		apply(UIState.Settings.Graphics)
	end
end)

local function start() --[[ Line: 270 ]]
	--[[
	Upvalues:
		[1] = apply
		[2] = UIState
		[3] = RenderDistanceTable
		[4] = flag_2
		[5] = Lighting
		[6] = ShadowSoftness
		[7] = setBloom
		[8] = Await
		[9] = collection
		[10] = addSpray
		[11] = RunService
		[12] = GraphicsLevels
		[13] = collectionState
		[14] = collectionData
		[15] = flag
		[16] = ReplicatedStorage
	--]]
	apply(UIState.Settings.Graphics)
	local Shadows_3 = RenderDistanceTable.Shadows
	flag_2 = true
	local flag_9 = Shadows_3 ~= "Off"

	if Lighting.GlobalShadows ~= flag_9 then
		Lighting.GlobalShadows = flag_9
	end

	if Shadows_3 == "Hard" then
		if ShadowSoftness == nil then
			ShadowSoftness = Lighting.ShadowSoftness
		end

		if Lighting.ShadowSoftness ~= 0 then
			Lighting.ShadowSoftness = 0
		end
	elseif ShadowSoftness ~= nil then
		Lighting.ShadowSoftness = ShadowSoftness
		ShadowSoftness = nil
	end

	flag_2 = false

	local function reassert() --[[ Line: 275 ]]
		--[[
		Upvalues:
			[1] = flag_2
			[2] = RenderDistanceTable
			[3] = Lighting
			[4] = ShadowSoftness
		--]]
		if not flag_2 then
			local Shadows_4 = RenderDistanceTable.Shadows
			flag_2 = true
			local flag_10 = Shadows_4 ~= "Off"

			if Lighting.GlobalShadows ~= flag_10 then
				Lighting.GlobalShadows = flag_10
			end

			if Shadows_4 == "Hard" then
				if ShadowSoftness == nil then
					ShadowSoftness = Lighting.ShadowSoftness
				end

				if Lighting.ShadowSoftness ~= 0 then
					Lighting.ShadowSoftness = 0
				end
			elseif ShadowSoftness ~= nil then
				Lighting.ShadowSoftness = ShadowSoftness
				ShadowSoftness = nil
			end

			flag_2 = false
		end
	end

	Lighting:GetPropertyChangedSignal("GlobalShadows"):Connect(reassert)
	Lighting:GetPropertyChangedSignal("ShadowSoftness"):Connect(reassert)

	if UIState.ImpactFrame then
		task.delay(0.5, setBloom)
	else
		local BloomEffect_3 = Lighting:FindFirstChildOfClass("BloomEffect")

		if BloomEffect_3 and BloomEffect_3.Enabled ~= RenderDistanceTable.Bloom then
			BloomEffect_3.Enabled = RenderDistanceTable.Bloom
		end
	end

	Lighting.ChildAdded:Connect(setBloom)
	task.spawn(function() --[[ Line: 284 ]]
		--[[
		Upvalues:
			[1] = Await
			[2] = collection
			[3] = addSpray
		--]]
		local capturedVar_u_4 = Await.arena()

		for index_7, collection_9 in collection do
			task.spawn(function() --[[ Line: 287 ]]
				--[[
				Upvalues:
					[1] = Await
					[2] = capturedVar_u_4
					[3] = collection_9
					[4] = addSpray
				--]]
				local DescendantAdded = Await.child(capturedVar_u_4, collection_9)

				if DescendantAdded then
					for index_8, entry in DescendantAdded:GetDescendants() do
						addSpray(entry)
					end

					DescendantAdded.DescendantAdded:Connect(addSpray)
				end
			end)
		end
	end)

	if RunService:IsStudio() then
		local StudioGraphicsInput = Instance.new("BindableFunction")
		StudioGraphicsInput.Name = "StudioGraphicsInput"

		local function getStateTable(self_3: string?, param_4) --[[ Line: 301 ]]
			--[[
			Upvalues:
				[1] = UIState
				[2] = GraphicsLevels
				[3] = collectionState
				[4] = collectionData
				[5] = Lighting
				[6] = flag
				[7] = RenderDistanceTable
			--]]
			if self_3 == "Set" then
				UIState.set("Graphics", GraphicsLevels.clean(param_4))
			end

			for index_9, collection_10 in collectionState do
				if not collection_10.Enabled then
					continue
				end

				local value_2 = value_2 + 1
			end

			for index_10, collection_11 in collectionData do
				if not collection_11.Enabled then
					continue
				end

				local value_3 = value_3 + 1
			end

			local BloomEffect_4 = Lighting:FindFirstChildOfClass("BloomEffect")
			local stateTableTable = {
				["RenderDistance"] = nil,
				["LOD"] = nil,
				["HideFrom"] = nil,
				["Scenery"] = nil,
				["fogFor"] = nil,
				["FogPlace"] = nil,
				["FogDensity"] = nil,
				["Weather"] = nil,
				["Snow"] = nil,
				["Rain"] = nil,
				["RainPuffs"] = nil,
				["Tornado"] = nil,
				["Level"] = flag,
				["Profile"] = RenderDistanceTable
			}
			local Enabled

			if BloomEffect_4 then
				Enabled = BloomEffect_4.Enabled
			else
				Enabled = nil
			end

			stateTableTable.Bloom = Enabled
			stateTableTable.Sprays = #collectionState
			stateTableTable.SpraysOn = 0
			stateTableTable.Ripples = #collectionData
			stateTableTable.RipplesOn = 0
			stateTableTable.Shadows = RenderDistanceTable.Shadows
			stateTableTable.GlobalShadows = Lighting.GlobalShadows
			stateTableTable.ShadowSoftness = Lighting.ShadowSoftness
			stateTableTable.RenderDistance = RenderDistanceTable.RenderDistance
			stateTableTable.SceneryShadows = RenderDistanceTable.SceneryShadows
			return stateTableTable
		end
		StudioGraphicsInput.OnInvoke = getStateTable

		StudioGraphicsInput.Parent = ReplicatedStorage
	end
end
v_1.start = start

return v_1
