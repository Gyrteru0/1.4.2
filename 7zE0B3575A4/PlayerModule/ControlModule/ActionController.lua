-- [[ game.StarterPlayer.PlayerModule.ControlModule.ActionController ]]
-- Decompiled with x2125.xyz
local capturedVar_u_1 = {}
capturedVar_u_1.__index = capturedVar_u_1

local function new() --[[ Line: 19 ]]
	--[[
	Upvalues:
		[1] = capturedVar_u_1
	--]]
	local v_2 = setmetatable({}, capturedVar_u_1)
	v_2.enabled = true
	return v_2
end
capturedVar_u_1.new = new

local function initializeActions(self) --[[ Line: 26 ]]
	self.connectionUtil:trackConnection("SERVER_AUTHORITY_CHANGED", self.eventBus:subscribe("SERVER_AUTHORITY_CHANGED"):Connect(function() --[[ Line: 29 ]]
		--[[
		Upvalues:
			[1] = self
		--]]
		self.controlModule.actions = {}
	end))

	if self.controlModule.actions.MoveAction and self.controlModule.actions.JumpAction then
		return
	elseif self.engineInterface.player then
		pcall(function() --[[ Line: 42 ]]
			--[[
			Upvalues:
				[1] = self
			--]]
			if self.isServerAuthority then
				local InputContexts = self.engineInterface.player.InputContexts
			end

			local CharacterContext = script.Parent.Parent.InputContexts.CharacterContext
			self.controlModule.actions = {
				["isServerAuthority"] = nil,
				["engineInterface"] = nil,
				["MoveAction"] = CharacterContext.MoveAction,
				["JumpAction"] = CharacterContext.JumpAction
			}
			self.eventBus:publish("ACTIONS_RELOADED")
		end)
	end
end
capturedVar_u_1.initializeActions = initializeActions

local function update(self_2) --[[ Line: 58 ]]
	if self_2.controlModule.actions.MoveAction and self_2.controlModule.actions.JumpAction then
		local ControlModule = self_2.playerModule.ControlModule
		self_2.controlModule.actions.MoveAction.Enabled = ControlModule.Enabled
		self_2.controlModule.actions.JumpAction.Enabled = ControlModule.Enabled
		self_2.controlModule.moveVector = self_2.controlModule.actions.MoveAction:GetState()
		self_2.controlModule.isJumping = self_2.controlModule.actions.JumpAction:GetState()
	end
end
capturedVar_u_1.update = update

local function Enable(self_3, param: boolean) --[[ Line: 72 ]] end
capturedVar_u_1.Enable = Enable

return capturedVar_u_1
