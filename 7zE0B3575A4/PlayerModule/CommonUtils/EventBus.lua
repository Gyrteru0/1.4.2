-- [[ game.StarterPlayer.PlayerModule.CommonUtils.EventBus ]]
-- Decompiled with x2125.xyz
local capturedVar_u_1 = {}
capturedVar_u_1.__index = capturedVar_u_1

local function new() --[[ Line: 23 ]]
	--[[
	Upvalues:
		[1] = capturedVar_u_1
	--]]
	local v_2 = setmetatable({}, capturedVar_u_1)
	v_2._events = {}
	return v_2
end
capturedVar_u_1.new = new

local function _getOrCreate(self, flag: string) --[[ Line: 29 ]]
	if not self._events[flag] then
		local bindableEvent = Instance.new("BindableEvent")
		bindableEvent.Name = flag
		self._events[flag] = bindableEvent
	end

	return self._events[flag]
end
capturedVar_u_1._getOrCreate = _getOrCreate

local function publish(self_2, param: string, ...) --[[ Line: 38 ]]
	self_2:_getOrCreate(param):Fire(...)
end
capturedVar_u_1.publish = publish

local function subscribe(self_3, param_2: string) --[[ Line: 43 ]]
	return self_3:_getOrCreate(param_2).Event
end
capturedVar_u_1.subscribe = subscribe

return capturedVar_u_1
