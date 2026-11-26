-- [[ game.StarterPlayer.PlayerModule.CameraModule.TransparencyController ]]
-- Decompiled with x2125.xyz
local VRService = game:GetService("VRService")
local collection = {
	"BasePart",
	"Decal",
	"Beam",
	"ParticleEmitter",
	"Trail",
	"Fire",
	"Smoke",
	"Sparkles",
	"Explosion"
}
local CameraUtils = require(script.Parent:WaitForChild("CameraUtils"))
local capturedVar_u_1 = {}
capturedVar_u_1.__index = capturedVar_u_1

local function new() --[[ Line: 30 ]]
	--[[
	Upvalues:
		[1] = capturedVar_u_1
	--]]
	local v_2 = setmetatable({}, capturedVar_u_1)
	v_2.transparencyDirty = false
	v_2.enabled = false
	v_2.lastTransparency = nil
	v_2.descendantAddedConn = nil
	v_2.descendantRemovingConn = nil
	v_2.toolDescendantAddedConns = {}
	v_2.toolDescendantRemovingConns = {}
	v_2.cachedParts = {}
	return v_2
end
capturedVar_u_1.new = new

local function HasToolAncestor(self, Parent: userdata) --[[ Line: 45 ]]
	if Parent.Parent == nil then
		return false
	end

	assert(Parent.Parent, "")
	return Parent.Parent:IsA("Tool") or self:HasToolAncestor(Parent.Parent)
end
capturedVar_u_1.HasToolAncestor = HasToolAncestor

local function IsValidPartToModify(self_2, flag: userdata) --[[ Line: 53 ]]
	--[[
	Upvalues:
		[1] = collection
	--]]
	for index, collection_2 in collection do
		if not flag:IsA(collection_2) then
			continue
		end

		return not self_2:HasToolAncestor(flag)
	end

	return false
end
capturedVar_u_1.IsValidPartToModify = IsValidPartToModify

local function CachePartsRecursive(self_3, flag_2) --[[ Line: 62 ]]
	if flag_2 then
		if self_3:IsValidPartToModify(flag_2) then
			self_3.cachedParts[flag_2] = true
			self_3.transparencyDirty = true
		end

		for index_2, entry in pairs(flag_2:GetChildren()) do
			self_3:CachePartsRecursive(entry)
		end
	end
end
capturedVar_u_1.CachePartsRecursive = CachePartsRecursive

local function TeardownTransparency(self_4) --[[ Line: 74 ]]
	for index_3, entry_2 in pairs(self_4.cachedParts) do
		index_3.LocalTransparencyModifier = 0
	end

	self_4.cachedParts = {}
	self_4.transparencyDirty = true
	self_4.lastTransparency = nil

	if self_4.descendantAddedConn then
		self_4.descendantAddedConn:disconnect()
		self_4.descendantAddedConn = nil
	end

	if self_4.descendantRemovingConn then
		self_4.descendantRemovingConn:disconnect()
		self_4.descendantRemovingConn = nil
	end

	for index_4, entry_3 in pairs(self_4.toolDescendantAddedConns) do
		entry_3:Disconnect()
		self_4.toolDescendantAddedConns[index_4] = nil
	end

	for index_5, entry_4 in pairs(self_4.toolDescendantRemovingConns) do
		entry_4:Disconnect()
		self_4.toolDescendantRemovingConns[index_5] = nil
	end
end
capturedVar_u_1.TeardownTransparency = TeardownTransparency

local function SetupTransparency(self_5, DescendantRemoving) --[[ Line: 100 ]]
	self_5:TeardownTransparency()

	if self_5.descendantAddedConn then
		self_5.descendantAddedConn:disconnect()
	end

	self_5.descendantAddedConn = DescendantRemoving.DescendantAdded:Connect(function(DescendantRemoving_2) --[[ Line: 106 ]]
		--[[
		Upvalues:
			[1] = self_5
			[2] = DescendantRemoving
		--]]
		if self_5:IsValidPartToModify(DescendantRemoving_2) then
			self_5.cachedParts[DescendantRemoving_2] = true
			self_5.transparencyDirty = true
		elseif DescendantRemoving_2:IsA("Tool") then
			if self_5.toolDescendantAddedConns[DescendantRemoving_2] then
				self_5.toolDescendantAddedConns[DescendantRemoving_2]:Disconnect()
			end

			self_5.toolDescendantAddedConns[DescendantRemoving_2] = DescendantRemoving_2.DescendantAdded:Connect(function(flag_3) --[[ Line: 116 ]]
				--[[
				Upvalues:
					[1] = self_5
				--]]
				self_5.cachedParts[flag_3] = nil

				if flag_3:IsA("BasePart") or flag_3:IsA("Decal") then
					flag_3.LocalTransparencyModifier = 0
				end
			end)

			if self_5.toolDescendantRemovingConns[DescendantRemoving_2] then
				self_5.toolDescendantRemovingConns[DescendantRemoving_2]:disconnect()
			end

			self_5.toolDescendantRemovingConns[DescendantRemoving_2] = DescendantRemoving_2.DescendantRemoving:Connect(function(flag_4) --[[ Line: 126 ]]
				--[[
				Upvalues:
					[1] = DescendantRemoving
					[2] = self_5
				--]]
				wait()

				if DescendantRemoving and (flag_4 and (flag_4:IsDescendantOf(DescendantRemoving) and self_5:IsValidPartToModify(flag_4))) then
					self_5.cachedParts[flag_4] = true
					self_5.transparencyDirty = true
				end
			end)
		end
	end)

	if self_5.descendantRemovingConn then
		self_5.descendantRemovingConn:disconnect()
	end

	self_5.descendantRemovingConn = DescendantRemoving.DescendantRemoving:connect(function(flag_5) --[[ Line: 140 ]]
		--[[
		Upvalues:
			[1] = self_5
		--]]
		if self_5.cachedParts[flag_5] then
			self_5.cachedParts[flag_5] = nil
			flag_5.LocalTransparencyModifier = 0
		end
	end)
	self_5:CachePartsRecursive(DescendantRemoving)
end
capturedVar_u_1.SetupTransparency = SetupTransparency

local function Enable(self_6, flag_6: boolean) --[[ Line: 150 ]]
	if self_6.enabled ~= flag_6 then
		self_6.enabled = flag_6
	end
end
capturedVar_u_1.Enable = Enable

local function SetSubject(self_7, Occupant) --[[ Line: 156 ]]
	local Parent_2

	if Occupant and Occupant:IsA("Humanoid") then
		Parent_2 = Occupant.Parent
	else
		Parent_2 = nil
	end

	if Occupant and (Occupant:IsA("VehicleSeat") and Occupant.Occupant) then
		Parent_2 = Occupant.Occupant.Parent
	end

	if Parent_2 then
		self_7:SetupTransparency(Parent_2)
	else
		self_7:TeardownTransparency()
	end
end
capturedVar_u_1.SetSubject = SetSubject

local function Update(self_8, value) --[[ Line: 171 ]]
	--[[
	Upvalues:
		[1] = CameraUtils
		[2] = VRService
	--]]
	local camera = workspace.CurrentCamera

	if camera and self_8.enabled then
		local magnitude = (camera.Focus.Position - camera.CoordinateFrame.Position).magnitude
		local v_3 = magnitude < 2 and 1 - (magnitude - 0.5) / 1.5 or 0
		local value_2 = v_3 < 0.5 and 0 or v_3

		if self_8.lastTransparency and (value_2 < 1 and self_8.lastTransparency < 0.95) then
			local v_4 = value_2 - self_8.lastTransparency
			local v_5 = 2.8 * value
			local v_6 = -v_5
			local entryTable = math.clamp(v_4, v_6, v_5)
			local v_7 = self_8.lastTransparency + entryTable
		else
			self_8.transparencyDirty = true
		end

		local entryTable = CameraUtils.Round(value_2, 2)
		local flag_7 = math.clamp(entryTable, 0, 1)

		if self_8.transparencyDirty or self_8.lastTransparency ~= flag_7 then
			for Parent_3, entry_5 in pairs(self_8.cachedParts) do
				if VRService.VREnabled and VRService.AvatarGestures then
					entryTable = {
						[Enum.AccessoryType.Hat] = true,
						[Enum.AccessoryType.Hair] = true,
						[Enum.AccessoryType.Face] = true,
						[Enum.AccessoryType.Eyebrow] = true,
						[Enum.AccessoryType.Eyelash] = true
					}

					if Parent_3.Parent:IsA("Accessory") and entryTable[Parent_3.Parent.AccessoryType] or Parent_3.Name == "Head" then
						Parent_3.LocalTransparencyModifier = flag_7
					else
						Parent_3.LocalTransparencyModifier = 0
					end
				else
					Parent_3.LocalTransparencyModifier = flag_7
				end
			end

			self_8.transparencyDirty = false
			self_8.lastTransparency = flag_7
		end
	end
end
capturedVar_u_1.Update = Update

return capturedVar_u_1
