-- [[ game.StarterPlayer.PlayerModule.CommonUtils.CameraWrapper ]]
-- Decompiled with x2125.xyz
local ConnectionUtil = require(script.Parent.ConnectionUtil)
local capturedVar_u_1 = {}
capturedVar_u_1.__index = capturedVar_u_1

local function new() --[[ Line: 42 ]]
	--[[
	Upvalues:
		[1] = ConnectionUtil
		[2] = capturedVar_u_1
	--]]
	local config = {
		nil,
		["_camera"] = nil,
		["_callbacks"] = nil,
		["_connectionUtil"] = false,
		["_camera"] = game.Workspace.CurrentCamera,
		["_callbacks"] = {},
		["_connectionUtil"] = ConnectionUtil.new()
	}
	return setmetatable(config, capturedVar_u_1)
end
capturedVar_u_1.new = new

local function _connectCallbacks(self) --[[ Line: 55 ]]
	self._camera = game.Workspace.CurrentCamera

	if self._camera then
		for index, entry in self._callbacks do
			self._connectionUtil:trackConnection(index, self._camera:GetPropertyChangedSignal(index):Connect(entry))
			entry()
		end
	end
end
capturedVar_u_1._connectCallbacks = _connectCallbacks

local function Enable(self_2) --[[ Line: 71 ]]
	if not self_2._enabled then
		self_2._enabled = true
		self_2._cameraChangedConnection = game.Workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function() --[[ Line: 78 ]]
			--[[
			Upvalues:
				[1] = self_2
			--]]
			self_2:_connectCallbacks()
		end)
		self_2:_connectCallbacks()
	end
end
capturedVar_u_1.Enable = Enable

local function Disable(self_3) --[[ Line: 85 ]]
	if self_3._enabled then
		self_3._enabled = false

		if self_3._cameraChangedConnection then
			self_3._cameraChangedConnection:Disconnect()
			self_3._cameraChangedConnection = nil
		end

		self_3._connectionUtil:disconnectAll()
	end
end
capturedVar_u_1.Disable = Disable

local function Connect(self_4, param: string, param_2: (...any) -> ...any) --[[ Line: 100 ]]
	self_4._callbacks[param] = param_2

	if self_4._camera then
		self_4._connectionUtil:trackConnection(param, self_4._camera:GetPropertyChangedSignal(param):Connect(param_2))
	end
end
capturedVar_u_1.Connect = Connect

local function Disconnect(self_5, param_3: string) --[[ Line: 110 ]]
	self_5._connectionUtil:disconnect(param_3)
	self_5._callbacks[param_3] = nil
end
capturedVar_u_1.Disconnect = Disconnect

local function getCamera(self_6) --[[ Line: 116 ]]
	return self_6._camera
end
capturedVar_u_1.getCamera = getCamera

return capturedVar_u_1
