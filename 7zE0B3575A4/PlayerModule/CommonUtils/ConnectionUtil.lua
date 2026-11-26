-- [[ game.StarterPlayer.PlayerModule.CommonUtils.ConnectionUtil ]]
-- Decompiled with x2125.xyz
local capturedVar_u_1 = {}
capturedVar_u_1.__index = capturedVar_u_1

local function new() --[[ Line: 29 ]]
	--[[
	Upvalues:
		[1] = capturedVar_u_1
	--]]
	local v_2 = setmetatable({}, capturedVar_u_1)
	v_2._connections = {}
	return v_2
end
capturedVar_u_1.new = new

local function trackConnection(self, flag, param) --[[ Line: 37 ]]
	if self._connections[flag] then
		self._connections[flag]()
	end

	self._connections[flag] = function() --[[ Line: 42 ]]
		--[[
		Upvalues:
			[1] = param
		--]]
		param:Disconnect()
	end
end
capturedVar_u_1.trackConnection = trackConnection

local function trackBoundFunction(self_2, flag_2, param_2) --[[ Line: 47 ]]
	if self_2._connections[flag_2] then
		self_2._connections[flag_2]()
	end

	self_2._connections[flag_2] = param_2
end
capturedVar_u_1.trackBoundFunction = trackBoundFunction

local function disconnect(self_3, flag_3) --[[ Line: 54 ]]
	if self_3._connections[flag_3] then
		self_3._connections[flag_3]()
		self_3._connections[flag_3] = nil
	end
end
capturedVar_u_1.disconnect = disconnect

local function disconnectAll(self_4) --[[ Line: 61 ]]
	for index, entry in pairs(self_4._connections) do
		entry()
	end

	self_4._connections = {}
end
capturedVar_u_1.disconnectAll = disconnectAll

return capturedVar_u_1
