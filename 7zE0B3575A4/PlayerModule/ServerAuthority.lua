-- [[ game.StarterPlayer.PlayerModule.ServerAuthority ]]
-- Decompiled with x2125.xyz
local PredictLocalHumanoidTable = {}
PredictLocalHumanoidTable.__index = PredictLocalHumanoidTable
local ControlModule = require(script.Parent:WaitForChild("ControlModule"))
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local CommonUtils = require(script.Parent:WaitForChild("CommonUtils"))
local getUserFlag = CommonUtils.get("FlagUtil")
local data = CommonUtils.get("PlayerModuleEventBus")
local flag = getUserFlag.getUserFlag("UserDisableForceLocalHumanoidPrediction")
local flag_2 = false

local function PredictLocalHumanoid() --[[ Line: 27 ]]
	--[[
	Upvalues:
		[1] = RunService
		[2] = Players
	--]]
	local function CharacterAddedCallback(param: userdata) --[[ Line: 28 ]]
		--[[
		Upvalues:
			[1] = RunService
		--]]
		RunService:SetPredictionMode(param:WaitForChild("HumanoidRootPart"), Enum.PredictionMode.On)
	end

	if Players.LocalPlayer.Character then
		RunService:SetPredictionMode(Players.LocalPlayer.Character:WaitForChild("HumanoidRootPart"), Enum.PredictionMode.On)
	else
		Players.LocalPlayer.CharacterAdded:Connect(CharacterAddedCallback)
	end
end
PredictLocalHumanoidTable.PredictLocalHumanoid = PredictLocalHumanoid

local function initialize(self) --[[ Line: 39 ]]
	--[[
	Upvalues:
		[1] = flag_2
	--]]
	self.isServerAuthority = flag_2
end
PredictLocalHumanoidTable.initialize = initialize

local function Initialize() --[[ Line: 43 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = RunService
		[3] = PredictLocalHumanoidTable
		[4] = data
		[5] = ControlModule
		[6] = flag_2
	--]]
	if not flag and RunService:IsClient() then
		PredictLocalHumanoidTable.PredictLocalHumanoid()
	end

	if not data.data.inputsSetupComplete and RunService:IsServer() then
		data:subscribe("INPUTS_SETUP"):Wait()
	end

	ControlModule:InitializeServerAuthority()
	flag_2 = true
end
PredictLocalHumanoidTable.Initialize = Initialize

return PredictLocalHumanoidTable
