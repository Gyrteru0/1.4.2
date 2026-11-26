-- [[ game.StarterPlayer.PlayerModule.PlayerModuleInternal ]]
-- Decompiled with x2125.xyz
local RunService = game:GetService("RunService")
local CommonUtils = require(script.Parent:WaitForChild("CommonUtils"))
require(script.Parent.Types)
local onLocalPlayer = CommonUtils.get("CharacterUtil")
local new_2 = CommonUtils.get("ConnectionUtil")
local new_3 = CommonUtils.get("EventBus")
local flag = CommonUtils.get("FlagUtil").getUserFlag("UserPlayerModuleEngineAPI")
local Parent = require(script.Parent)
local CameraModule = require(script.Parent:WaitForChild("CameraModule"))
local ControlModule = require(script.Parent:WaitForChild("ControlModule"))
local EngineInterface = require(script.Parent:WaitForChild("EngineInterface"))
local InputSampler = require(script.Parent:WaitForChild("InputSampler"))
local ServerAuthority = require(script.Parent:WaitForChild("ServerAuthority"))
local capturedVar_u_1 = {}
capturedVar_u_1.__index = capturedVar_u_1

local function new() --[[ Line: 51 ]]
	--[[
	Upvalues:
		[1] = Parent
		[2] = new_2
		[3] = new_3
		[4] = InputSampler
		[5] = capturedVar_u_1
	--]]
	local v_2 = {
		nil,
		["data"] = nil
	}
	local config = {
		["playerModule"] = nil,
		["controlModule"] = nil,
		["engineInterface"] = nil,
		["connectionUtil"] = nil,
		["eventBus"] = nil,
		["isServerAuthority"] = false,
		["playerModule"] = Parent,
		["controlModule"] = {
			["worldMoveVector"] = false,
			["actions"] = nil,
			["enabled"] = nil,
			["Vector2"] = nil,
			["new"] = true,
			["moveVector"] = Vector2.new(),
			["worldMoveVector"] = Vector3.new(),
			["actions"] = {}
		},
		["engineInterface"] = {
			["Update"] = nil,
			["getCharacter"] = nil,
			["PLAYERMODULE_RENDERSTEPPED_INPUT"] = nil,
			["UnbindFromRenderStep"] = false
		},
		["connectionUtil"] = new_2.new(),
		["eventBus"] = new_3.new()
	}
	v_2.data = config
	v_2.inputSampler = InputSampler.new()
	return setmetatable(v_2, capturedVar_u_1)
end
capturedVar_u_1.new = new

local function start(self) --[[ Line: 78 ]]
	--[[
	Upvalues:
		[1] = onLocalPlayer
		[2] = flag
		[3] = EngineInterface
		[4] = ServerAuthority
		[5] = ControlModule
		[6] = RunService
		[7] = CameraModule
	--]]
	self.data.connectionUtil:trackConnection("ONLOCALPLAYER", onLocalPlayer.onLocalPlayer(function(param) --[[ Line: 82 ]]
		--[[
		Upvalues:
			[1] = flag
			[2] = EngineInterface
			[3] = self
			[4] = ServerAuthority
			[5] = ControlModule
			[6] = RunService
			[7] = CameraModule
			[8] = onLocalPlayer
		--]]
		if flag then
			EngineInterface.update(self.data)
			ServerAuthority.initialize(self.data)
			ControlModule:initialize(self.data)
			RunService:BindToRenderStep("PLAYERMODULE_RENDERSTEPPED_INPUT", Enum.RenderPriority.Input.Value, function(param_2) --[[ Line: 92 ]]
				--[[
				Upvalues:
					[1] = EngineInterface
					[2] = self
					[3] = ControlModule
				--]]
				EngineInterface.update(self.data)
				ControlModule:Update(self.data, param_2)
			end)
			RunService:BindToRenderStep("PLAYERMODULE_RENDERSTEPPED_CAMERA", Enum.RenderPriority.Camera.Value, function(param_3) --[[ Line: 102 ]]
				--[[
				Upvalues:
					[1] = CameraModule
					[2] = self
					[3] = EngineInterface
				--]]
				CameraModule:Update(self.data, param_3)
				self.inputSampler:Update(self.data)
				EngineInterface.cleanDirty(self.data)
			end)
		else
			self.data.engineInterface.player = param
			ServerAuthority.initialize(self.data)
			ControlModule:initialize(self.data)
			RunService:BindToRenderStep("PLAYERMODULE_RENDERSTEPPED_INPUT", Enum.RenderPriority.Input.Value, function(param_4) --[[ Line: 118 ]]
				--[[
				Upvalues:
					[1] = self
					[2] = onLocalPlayer
					[3] = ControlModule
				--]]
				self.data.engineInterface.character = onLocalPlayer.getCharacter()

				if self.data.engineInterface.character then
					ControlModule:Update(self.data, param_4)
				end
			end)
			self.data.connectionUtil:trackBoundFunction("PLAYERMODULE_RENDERSTEPPED_INPUT", function() --[[ Line: 127 ]]
				--[[
				Upvalues:
					[1] = RunService
				--]]
				RunService:UnbindFromRenderStep("PLAYERMODULE_RENDERSTEPPED_INPUT")
			end)
			RunService:BindToRenderStep("PLAYERMODULE_RENDERSTEPPED_CAMERA", Enum.RenderPriority.Camera.Value, function(param_5) --[[ Line: 135 ]]
				--[[
				Upvalues:
					[1] = CameraModule
					[2] = self
				--]]
				CameraModule:Update(self.data, param_5)
				self.inputSampler:Update(self.data)
			end)
			self.data.connectionUtil:trackBoundFunction("PLAYERMODULE_RENDERSTEPPED_CAMERA", function() --[[ Line: 140 ]]
				--[[
				Upvalues:
					[1] = RunService
				--]]
				RunService:UnbindFromRenderStep("PLAYERMODULE_RENDERSTEPPED_CAMERA")
			end)
		end
	end))
end
capturedVar_u_1.start = start

if not flag then
	local function stop(self_2) --[[ Line: 149 ]]
		self_2.data.connectionUtil:disconnectAll()
	end
	capturedVar_u_1.stop = stop
end

return capturedVar_u_1
