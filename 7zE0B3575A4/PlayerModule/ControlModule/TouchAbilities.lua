-- [[ game.StarterPlayer.PlayerModule.ControlModule.TouchAbilities ]]
-- Decompiled with x2125.xyz
local Players = game:GetService("Players")
local CommonUtils = require(script.Parent.Parent:WaitForChild("CommonUtils"))
local flag = require(script.Parent:WaitForChild("AvatarAbilitiesInterface")).get(Players.LocalPlayer)
local InputSlots = require(script.Parent:WaitForChild("InputSlots"))
local AbilityButton = require(script.Parent:WaitForChild("AbilityButton"))
local flag_2 = CommonUtils.get("FlagUtil").getUserFlag("UserAbilitiesUserInterfaceA")
local entry = {
	{
		["create"] = nil,
		["table"] = nil,
		["small"] = { 72, 60, 60 },
		["large"] = { 92, 112, 112 }
	},
	{
		["create"] = nil,
		["table"] = nil,
		["small"] = { 44, 132, 132 },
		["large"] = { 56, 200, 200 }
	},
	{
		["create"] = nil,
		["table"] = nil,
		["small"] = { 44, 132, 16 },
		["large"] = { 56, 200, 60 }
	},
	{
		["create"] = nil,
		["table"] = nil,
		["small"] = { 44, 16, 132 },
		["large"] = { 56, 60, 200 }
	},
	{
		["create"] = nil,
		["table"] = nil,
		["small"] = { 44, 156, 74 },
		["large"] = { 56, 228, 130 }
	},
	{
		["create"] = nil,
		["table"] = nil,
		["small"] = { 44, 74, 156 },
		["large"] = { 56, 130, 228 }
	},
	{
		["create"] = nil,
		["table"] = nil,
		["small"] = { 44, 16, 16 },
		["large"] = { 56, 60, 60 }
	}
}
local capturedVar_u_1 = {}
capturedVar_u_1.__index = capturedVar_u_1

local function new(self) --[[ Line: 52 ]]
	--[[
	Upvalues:
		[1] = capturedVar_u_1
	--]]
	local v_2 = setmetatable({}, capturedVar_u_1)
	v_2.parentUIFrame = self
	v_2.managedButtons = {}
	v_2.connections = {}
	v_2.created = false
	v_2.enabled = false
	v_2.enabledChangedEvent = Instance.new("BindableEvent")
	return v_2
end
capturedVar_u_1.new = new

local function Enable(self_2, flag_3) --[[ Line: 66 ]]
	if self_2.enabled ~= flag_3 then
		self_2.enabled = flag_3

		if flag_3 and not self_2.created then
			self_2:Create()
			self_2.created = true
		end

		self_2.enabledChangedEvent:Fire()
	end
end
capturedVar_u_1.Enable = Enable

local function Create(self_3) --[[ Line: 80 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = InputSlots
		[3] = entry
		[4] = flag_2
		[5] = AbilityButton
	--]]
	if self_3.parentUIFrame then
		local function CreateButtons() --[[ Line: 85 ]]
			--[[
			Upvalues:
				[1] = self_3
				[2] = flag
				[3] = InputSlots
				[4] = entry
				[5] = flag_2
				[6] = AbilityButton
			--]]
			for index, entry_2 in self_3.managedButtons do
				entry_2:Destroy()
			end

			self_3.managedButtons = {}

			if flag:isEnabled() then
				for index_2, entry_3 in InputSlots.GetSlotMap() do
					local index_3 = InputSlots.GetActionInSlot(index_2)

					if not entry_3 or (not index_3 or (index_2 > #entry or not flag_2 and index_2 ~= 1)) then
						continue
					end

					local v_3 = flag:GetAbilityConfig(entry_3)
					table.insert(self_3.managedButtons, AbilityButton.create(self_3, entry_3, v_3, index_3, entry[index_2], false))
				end
			end
		end

		CreateButtons()
		local v_4 = InputSlots.GetSlotMapChangedSignal()
		table.insert(self_3.connections, v_4:Connect(CreateButtons))
		local v_5 = flag:GetEnabledChangedSignal()
		table.insert(self_3.connections, v_5:Connect(CreateButtons))
	end
end
capturedVar_u_1.Create = Create

local function Destroy(self_4) --[[ Line: 122 ]]
	for index_4, entry_4 in self_4.connections do
		entry_4:Disconnect()
	end

	self_4.connections = {}

	for index_5, entry_5 in self_4.managedButtons do
		entry_5:Destroy()
	end

	self_4.managedButtons = {}
	self_4.enabledChangedEvent:Destroy()
	self_4.created = false
	self_4.enabled = false
end
capturedVar_u_1.Destroy = Destroy

return capturedVar_u_1
