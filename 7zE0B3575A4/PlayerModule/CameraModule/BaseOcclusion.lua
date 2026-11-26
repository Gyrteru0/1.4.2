-- [[ game.StarterPlayer.PlayerModule.CameraModule.BaseOcclusion ]]
-- Decompiled with x2125.xyz
local newTable = {}
newTable.__index = newTable
setmetatable(newTable, {
	["new"] = nil,
	["__call"] = function(param, ...) --[[ Line: 11 ]]
		--[[
		Upvalues:
			[1] = newTable
		--]]
		return newTable.new(...)
	end
})

local function new() --[[ Line: 16 ]]
	--[[
	Upvalues:
		[1] = newTable
	--]]
	return setmetatable({}, newTable)
end
newTable.new = new

local function CharacterAdded(self, param_2: userdata, param_3: userdata) --[[ Line: 23 ]] end
newTable.CharacterAdded = CharacterAdded

local function CharacterRemoving(self_2, param_4: userdata, param_5: userdata) --[[ Line: 27 ]] end
newTable.CharacterRemoving = CharacterRemoving

local function OnCameraSubjectChanged(self_3, param_6) --[[ Line: 29 ]] end
newTable.OnCameraSubjectChanged = OnCameraSubjectChanged

local function GetOcclusionMode(self_4) --[[ Line: 33 ]]
	warn("BaseOcclusion GetOcclusionMode must be overridden by derived classes")
	return nil
end
newTable.GetOcclusionMode = GetOcclusionMode

local function Enable(self_5, param_7: boolean) --[[ Line: 39 ]]
	warn("BaseOcclusion Enable must be overridden by derived classes")
end
newTable.Enable = Enable

local function Update(self_6, param_8: number, param_9: userdata, param_10: userdata) --[[ Line: 43 ]]
	warn("BaseOcclusion Update must be overridden by derived classes")
	return param_9, param_10
end
newTable.Update = Update

return newTable
