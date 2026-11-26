-- [[ game.StarterPlayer.StarterPlayerScripts.Client.WaxApply ]]
-- Decompiled with x2125.xyz
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local SwordController = require(script.Parent.SwordController)
local UIState = require(script.Parent.UIState)
local v_1 = {}
local flag = false

local function fire() --[[ Line: 37 ]]
	--[[
	Upvalues:
		[1] = ReplicatedStorage
	--]]
	local v_2 = ReplicatedStorage:FindFirstChild("Remotes")

	if v_2 then
		v_2 = v_2:FindFirstChild("Wax")
	end

	if v_2 and v_2:IsA("RemoteEvent") then
		v_2:FireServer("Apply")
	end
end

local function apply() --[[ Line: 45 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = Players
		[3] = SwordController
		[4] = ReplicatedStorage
	--]]
	if flag then
		return
	else
		local character = Players.LocalPlayer.Character
		local Sheathed = SwordController.getPose()
		local flag_2

		if character == nil then
			flag_2 = false
		else
			flag_2 = character:GetAttribute("DrawStyle") == "Iai"
		end

		if Sheathed.Sheathed and (not flag_2 and SwordController.canCalmDraw()) then
			flag = true
			SwordController.calmDraw()
			task.spawn(function() --[[ Line: 55 ]]
				--[[
				Upvalues:
					[1] = SwordController
					[2] = flag
					[3] = ReplicatedStorage
				--]]
				local v_3 = os.clock() + 3

				while os.clock() < v_3 do
					task.wait()

					if SwordController.getPose().Sheathed or not SwordController.canWipe() then
						continue
					end

					task.wait(0.25)
					break
				end

				flag = false
				v_3 = ReplicatedStorage:FindFirstChild("Remotes")

				if v_3 then
					v_3 = v_3:FindFirstChild("Wax")
				end

				if v_3 and v_3:IsA("RemoteEvent") then
					v_3:FireServer("Apply")
				end
			end)
		else
			local v_4 = ReplicatedStorage:FindFirstChild("Remotes")

			if v_4 then
				v_4 = v_4:FindFirstChild("Wax")
			end

			if v_4 and v_4:IsA("RemoteEvent") then
				v_4:FireServer("Apply")
			end
		end
	end
end
v_1.apply = apply

local function watch(param: userdata) --[[ Line: 72 ]]
	--[[
	Upvalues:
		[1] = UIState
		[2] = SwordController
	--]]
	UIState.Waxing = false
	param:GetAttributeChangedSignal("WaxApplyMode"):Connect(function() --[[ Line: 74 ]]
		--[[
		Upvalues:
			[1] = param
			[2] = UIState
			[3] = SwordController
		--]]
		local WaxApplyMode = param:GetAttribute("WaxApplyMode")
		UIState.Waxing = WaxApplyMode == "Dual"

		if WaxApplyMode == "Wipe" then
			SwordController.wipe()
		end
	end)
end

local function start() --[[ Line: 83 ]]
	--[[
	Upvalues:
		[1] = Players
		[2] = watch
		[3] = UIState
		[4] = SwordController
	--]]
	local localPlayer = Players.LocalPlayer
	localPlayer.CharacterAdded:Connect(watch)
	localPlayer.CharacterRemoving:Connect(function() --[[ Line: 86 ]]
		--[[
		Upvalues:
			[1] = UIState
		--]]
		UIState.Waxing = false
	end)

	if localPlayer.Character then
		local character_2 = localPlayer.Character
		UIState.Waxing = false
		character_2:GetAttributeChangedSignal("WaxApplyMode"):Connect(function() --[[ Line: 74 ]]
			--[[
			Upvalues:
				[1] = character_2
				[2] = UIState
				[3] = SwordController
			--]]
			local WaxApplyMode_2 = character_2:GetAttribute("WaxApplyMode")
			UIState.Waxing = WaxApplyMode_2 == "Dual"

			if WaxApplyMode_2 == "Wipe" then
				SwordController.wipe()
			end
		end)
	end
end
v_1.start = start

return v_1
