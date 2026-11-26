-- [[ game.StarterPlayer.StarterPlayerScripts.Client.Underwater ]]
-- Decompiled with x2125.xyz
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local SoundService = game:GetService("SoundService")
local Underwater = require(ReplicatedStorage:WaitForChild("Shared").Underwater)
local Falls = require(script.Parent.Falls)
local stopTable = {}
local amount = 0
local flag = false
local collection = {}
local collectionTable = {}
local collectionState = {}
local folder = nil
local collectionData = {}
local flag_2 = nil
local value = (-1 / 0)
local flag_3 = false

local function wet(self: vector) --[[ Line: 30 ]]
	--[[
	Upvalues:
		[1] = Falls
		[2] = Underwater
		[3] = flag_2
		[4] = value
		[5] = flag_3
	--]]
	for index, gui in Falls.sheets() do
		if not gui.Parent then
			continue
		end

		local WaterBehind = gui:GetAttribute("WaterBehind")
		local PoolTop = gui:GetAttribute("PoolTop")
		local WaterTop = gui:GetAttribute("WaterTop")

		if type(WaterBehind) == "number" and (type(PoolTop) == "number" and (type(WaterTop) == "number" and Underwater.sheet(self, gui.CFrame, gui.Size.Z, WaterBehind, PoolTop, WaterTop))) then
			return true
		end
	end

	if not Underwater.channel(self) then
		return false
	end

	local WaterTop = self.X / 4
	local PoolTop = math.floor(WaterTop)
	WaterTop = self.Y / 4
	local WaterBehind = math.floor(WaterTop)
	WaterTop = self.Z / 4
	local value_2 = math.floor(WaterTop)
	local value_3 = Vector3.new(PoolTop, WaterBehind, value_2) * 4

	if flag_2 ~= value_3 or os.clock() - value > 0.15 then
		value_2 = os.clock()
		flag_2 = value_3
		value = value_2
		flag_3 = workspace.Terrain:ReadVoxelChannels(Region3.new(value_3, value_3 + Vector3.new(4, 4, 4)), 4, { "LiquidOccupancy" }).LiquidOccupancy[1][1][1] > 0
	end

	return flag_3
end
stopTable.wet = wet

local function gains(param: userdata) --[[ Line: 49 ]]
	--[[
	Upvalues:
		[1] = Underwater
		[2] = amount
	--]]
	param.LowGain = Underwater.Audio.LowGain * amount
	param.MidGain = Underwater.Audio.MidGain * amount
	param.HighGain = Underwater.Audio.HighGain * amount
	param.Enabled = amount > 0
end

local function route(SoundGroup: userdata) --[[ Line: 56 ]]
	--[[
	Upvalues:
		[1] = SoundService
		[2] = collection
		[3] = Underwater
		[4] = amount
	--]]
	local flag_4 = ((not SoundGroup:IsA("SoundGroup") or SoundGroup.Parent ~= SoundService) and true or false) and SoundGroup:IsA("Sound")

	if flag_4 then
		if SoundGroup.SoundGroup == nil then
			flag_4 = SoundGroup:IsDescendantOf(game)
		else
			local flag_5 = false
		end
	end

	local flag_6 = collection[SoundGroup]

	if flag_4 and flag_6 == nil then
		local CameraUnderwaterEQ = Instance.new("EqualizerSoundEffect")
		CameraUnderwaterEQ.Name = "CameraUnderwaterEQ"
		CameraUnderwaterEQ.LowGain = Underwater.Audio.LowGain * amount
		CameraUnderwaterEQ.MidGain = Underwater.Audio.MidGain * amount
		CameraUnderwaterEQ.HighGain = Underwater.Audio.HighGain * amount
		CameraUnderwaterEQ.Enabled = amount > 0
		CameraUnderwaterEQ.Parent = SoundGroup
		collection[SoundGroup] = CameraUnderwaterEQ
	elseif not flag_4 and flag_6 then
		flag_6:Destroy()
		collection[SoundGroup] = nil
	end
end

local function unwatch(flag_7: userdata) --[[ Line: 73 ]]
	--[[
	Upvalues:
		[1] = collection
		[2] = collectionTable
	--]]
	if collection[flag_7] then
		collection[flag_7]:Destroy()
		collection[flag_7] = nil
	end

	for index_2, entry in collectionTable[flag_7] or {} do
		entry:Disconnect()
	end

	collectionTable[flag_7] = nil
end

local function watch(AncestryChanged: userdata) --[[ Line: 79 ]]
	--[[
	Upvalues:
		[1] = collectionTable
		[2] = route
		[3] = unwatch
	--]]
	if not collectionTable[AncestryChanged] and (AncestryChanged:IsA("Sound") or AncestryChanged:IsA("SoundGroup")) then
		local v_1 = {}
		collectionTable[AncestryChanged] = v_1

		local function AncestryChangedCallback() --[[ Line: 83 ]]
			--[[
			Upvalues:
				[1] = AncestryChanged
				[2] = route
				[3] = unwatch
			--]]
			if AncestryChanged:IsDescendantOf(game) then
				route(AncestryChanged)
			else
				unwatch(AncestryChanged)
			end
		end

		table.insert(v_1, AncestryChanged.AncestryChanged:Connect(AncestryChangedCallback))

		if AncestryChanged:IsA("Sound") then
			local SoundGroup_2 = AncestryChanged:GetPropertyChangedSignal("SoundGroup")

			local function SoundGroupCallback() --[[ Line: 87 ]]
				--[[
				Upvalues:
					[1] = route
					[2] = AncestryChanged
				--]]
				route(AncestryChanged)
			end

			table.insert(v_1, SoundGroup_2:Connect(SoundGroupCallback))
		end

		route(AncestryChanged)
	end
end

local function step(self_2: number, flag_8: boolean?) --[[ Line: 92 ]]
	--[[
	Upvalues:
		[1] = stopTable
		[2] = amount
		[3] = Underwater
		[4] = collection
		[5] = folder
	--]]
	local camera = workspace.CurrentCamera
	local value_4 = (flag_8 or not (camera and stopTable.wet(camera.CFrame.Position))) and 0 or 1

	if flag_8 then
		amount = 0
	else
		local v_2

		if amount < value_4 then
			v_2 = Underwater.Enter
		else
			v_2 = Underwater.Exit
		end

		local amount_2 = amount
		local value_5 = value_4 - amount
		local value_6 = -self_2 / v_2
		local value_7 = self_2 / v_2
		amount = amount_2 + math.clamp(value_5, value_6, value_7)
	end

	for index_3, collection_2 in collection do
		collection_2.LowGain = Underwater.Audio.LowGain * amount
		collection_2.MidGain = Underwater.Audio.MidGain * amount
		collection_2.HighGain = Underwater.Audio.HighGain * amount
		collection_2.Enabled = amount > 0
	end

	if (amount == 0 or camera == nil) and folder then
		folder.Parent = script
	end
end
stopTable.step = step

local function compose(self_3) --[[ Line: 105 ]]
	--[[
	Upvalues:
		[1] = amount
		[2] = Underwater
		[3] = folder
		[4] = collectionData
	--]]
	if amount <= 0 then
		return
	else
		local v_3 = self_3.Grade
		local v_4 = v_3.Tint
		v_3.Tint = v_4:Lerp(Color3.new(v_4.R * Underwater.Tint.R, v_4.G * Underwater.Tint.G, v_4.B * Underwater.Tint.B), amount)
		v_3.Saturation = v_3.Saturation + (Underwater.Saturation - v_3.Saturation) * amount
		v_3.Contrast = v_3.Contrast + Underwater.Contrast * amount
		self_3.SunRays = self_3.SunRays * (1 - amount)
		v_3 = workspace.CurrentCamera

		if v_3 ~= nil and folder ~= nil then
			v_4 = self_3.Atmosphere.Color
			local v_5 = math.max(v_4.R, v_4.G, v_4.B)
			local value_8 = math.clamp(v_5, 0.08, 1)
			local color = Color3.new(Underwater.Colour.R * value_8, Underwater.Colour.G * value_8, Underwater.Colour.B * value_8)
			local ViewportSize = v_3.ViewportSize
			local value_9 = ViewportSize.Y <= 0 and 2 or ViewportSize.X / ViewportSize.Y

			for index_4, collection_3 in collectionData do
				local value_10 = Underwater.Layers[index_4][1] * Underwater.Visibility
				local value_11 = 2 * value_10
				local value_12 = math.rad(v_3.FieldOfView) / 2
				local value_13 = value_11 * math.tan(value_12) * 1.1
				value_12 = value_13 * math.max(value_9, 1)
				collection_3.Size = Vector3.new(value_12, value_13, 0.02)
				collection_3.CFrame = v_3.CFrame * CFrame.new(0, 0, -value_10)
				collection_3.Color = color
				collection_3.Transparency = 1 - Underwater.Layers[index_4][2] * amount
			end

			folder.Parent = workspace
		end
	end
end
stopTable.compose = compose

local function stop() --[[ Line: 132 ]]
	--[[
	Upvalues:
		[1] = amount
		[2] = folder
		[3] = collectionData
		[4] = collectionState
		[5] = collectionTable
		[6] = unwatch
		[7] = flag
	--]]
	amount = 0

	if folder then
		folder:Destroy()
		folder = nil
	end

	table.clear(collectionData)

	for index_5, collection_4 in collectionState do
		collection_4:Disconnect()
	end

	table.clear(collectionState)
	local collection_5 = {}

	for index_6 in collectionTable do
		table.insert(collection_5, index_6)
	end

	for index_7, collection_6 in collection_5 do
		unwatch(collection_6)
	end

	flag = false
end
stopTable.stop = stop

local function start() --[[ Line: 144 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = folder
		[3] = Underwater
		[4] = collectionData
		[5] = collectionState
		[6] = watch
		[7] = stopTable
	--]]
	if not flag then
		flag = true
		folder = Instance.new("Folder")
		local v_6 = folder
		local folder_2 = folder
		v_6.Name = "CameraUnderwaterFog"
		folder_2.Parent = script

		for index_8 in Underwater.Layers do
			local WaterFog = Instance.new("Part")
			WaterFog.Name = "WaterFog"
			WaterFog.Anchored = true
			WaterFog.CanCollide = false
			WaterFog.CanTouch = false
			WaterFog.CanQuery = false
			WaterFog.CastShadow = false
			WaterFog.Material = Enum.Material.Neon
			WaterFog.Transparency = 1
			WaterFog.Parent = folder
			table.insert(collectionData, WaterFog)
		end

		v_6 = watch
		table.insert(collectionState, game.DescendantAdded:Connect(v_6))

		for index_9, entry_2 in game:GetDescendants() do
			watch(entry_2)
		end

		table.insert(collectionState, script.Destroying:Connect(stopTable.stop))
	end
end
stopTable.start = start

local function share() --[[ Line: 162 ]]
	--[[
	Upvalues:
		[1] = amount
	--]]
	return amount
end
stopTable.share = share

return stopTable
