-- [[ game.StarterPlayer.StarterPlayerScripts.Client.SeeThrough ]]
-- Decompiled with x2125.xyz
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Outfits = require(ReplicatedStorage:WaitForChild("Shared").Outfits)
local CameraLock = require(script.Parent.CameraLock)
local Invisible = require(script.Parent.Invisible)
local UIState = require(script.Parent.UIState)
local state_table = {
	["pointsOn"] = true,
	["Name"] = true
}
local localPlayer = Players.LocalPlayer
local v_1 = {}
local amount = 0
local amount_2 = 0
local value = 0
local flag = nil
local amount_3 = (-1 / 0)

local function hitsBox(gui: userdata, value_2: number, value_3: vector, value_4: vector) --[[ Line: 120 ]]
	local value_5 = gui.CFrame:Inverse()
	local X = value_5 * value_3
	local value_6 = value_5 * value_4
	local X_2 = gui.Size * 0.5
	local X_3 = value_6 - X
	local amount_4 = 0
	local amount_5 = 1

	local function slab(value_7: number, value_8: number, value_9: number) --[[ Line: 127 ]]
		--[[
		Upvalues:
			[1] = amount_4
			[2] = amount_5
		--]]
		if math.abs(value_8) < 1e-6 then
			return math.abs(value_7) <= value_9
		end

		local flag_2 = (-value_9 - value_7) / value_8
		local flag_3 = (value_9 - value_7) / value_8

		if flag_3 >= flag_2 then
			flag_3, flag_2 = flag_2, flag_3 -- parallel
		end

		local amount_6 = amount_4
		amount_4 = math.max(amount_6, flag_3)
		amount_6 = amount_5
		amount_5 = math.min(amount_6, flag_2)
		return amount_4 <= amount_5
	end

	local X_4 = X.X
	local X_5 = X_3.X
	local value_10 = X_2.X + value_2
	local flag_4

	if math.abs(X_5) < 1e-6 then
		if math.abs(X_4) <= value_10 then
			flag_4 = true
		else
			flag_4 = false
		end
	else
		local flag_5 = (-value_10 - X_4) / X_5
		local flag_6 = (value_10 - X_4) / X_5

		if flag_6 >= flag_5 then
			flag_6, flag_5 = flag_5, flag_6 -- parallel
		end

		local amount_7 = amount_4
		amount_4 = math.max(amount_7, flag_6)
		local amount_8 = amount_5
		amount_5 = math.min(amount_8, flag_5)

		if amount_4 <= amount_5 then
			flag_4 = true
		else
			flag_4 = false
		end
	end

	if flag_4 then
		local Y = X.Y
		local Y_2 = X_3.Y
		local value_11 = X_2.Y + value_2

		if math.abs(Y_2) < 1e-6 then
			if math.abs(Y) <= value_11 then
				flag_4 = true
			else
				flag_4 = false
			end
		else
			local flag_7 = (-value_11 - Y) / Y_2
			local flag_8 = (value_11 - Y) / Y_2

			if flag_8 >= flag_7 then
				flag_8, flag_7 = flag_7, flag_8 -- parallel
			end

			local amount_9 = amount_4
			amount_4 = math.max(amount_9, flag_8)
			local amount_10 = amount_5
			amount_5 = math.min(amount_10, flag_7)

			if amount_4 <= amount_5 then
				flag_4 = true
			else
				flag_4 = false
			end
		end

		if flag_4 then
			local Z = X.Z
			local Z_2 = X_3.Z
			local value_12 = X_2.Z + value_2

			if math.abs(Z_2) < 1e-6 then
				flag_4 = math.abs(Z) <= value_12
			else
				local flag_9 = (-value_12 - Z) / Z_2
				local flag_10 = (value_12 - Z) / Z_2

				if flag_10 >= flag_9 then
					flag_10, flag_9 = flag_9, flag_10 -- parallel
				end

				local amount_11 = amount_4
				amount_4 = math.max(amount_11, flag_10)
				local amount_12 = amount_5
				amount_5 = math.min(amount_12, flag_9)
				flag_4 = amount_4 <= amount_5
			end
		end
	end

	return flag_4
end

local function pointsOn(param: userdata, delta: userdata, value_13: vector) --[[ Line: 144 ]]
	local v_2 = param:FindFirstChild("Head")
	local position

	if v_2 and v_2:IsA("BasePart") then
		position = v_2.Position
	else
		position = delta.Position + Vector3.new(0, 2, 0)
	end

	if v_2 and v_2:IsA("BasePart") then
		v_2 = delta.Position - Vector3.new(0, 2.6, 0)
	else
		v_2 = delta.Position
	end

	local value_14 = (position + v_2) * 0.5
	return {
		position,
		value_14,
		v_2,
		value_14 + value_13 * 1.2,
		value_14 - value_13 * 1.2
	}
end

local function blocksNow(param_2: userdata, flag_11: vector, collection, value_15: boolean) --[[ Line: 162 ]]
	--[[
	Upvalues:
		[1] = state_table
		[2] = hitsBox
		[3] = amount_2
		[4] = value
	--]]
	local collectionTable = {}

	for index, Transparency in param_2:GetChildren() do
		if not Transparency:IsA("BasePart") or (state_table[Transparency.Name] or Transparency.Transparency >= 0.95) then
			continue
		end

		table.insert(collectionTable, Transparency)
	end

	local value_16 = (value_15 and 0.6 or 0) + 1.5
	local amount_13 = 0

	for index_2, collection_2 in collection do
		for index_3, collection_3 in collectionTable do
			if not hitsBox(collection_3, value_16 + (collection_3.Name == "Head" and 0.5 or 0.1), flag_11, collection_2) then
				continue
			end

			amount_13 = amount_13 + 1
			break
		end
	end

	value_16 = #collection
	amount_2 = amount_13
	value = value_16
	return amount_13 > 0
end

local OutfitLook = nil
local Outfit = false

local function armoured(param_3: userdata) --[[ Line: 191 ]]
	--[[
	Upvalues:
		[1] = OutfitLook
		[2] = Outfit
		[3] = HttpService
		[4] = Outfits
	--]]
	local OutfitLook_2 = param_3:GetAttribute("OutfitLook")

	if OutfitLook_2 ~= OutfitLook then
		OutfitLook = OutfitLook_2
		Outfit = false

		if type(OutfitLook_2) == "string" then
			local JSONDecode, Outfit_2 = pcall(HttpService.JSONDecode, HttpService, OutfitLook_2)

			if JSONDecode and type(Outfit_2) == "table" then
				JSONDecode = Outfits.outfit(Outfit_2.Outfit)
			else
				JSONDecode = nil
			end

			if JSONDecode == nil then
				Outfit_2 = false
			else
				local Pieces = JSONDecode.Pieces

				if type(Pieces) == "table" then
					Outfit_2 = #JSONDecode.Pieces > 0
				else
					Outfit_2 = false
				end
			end

			Outfit = Outfit_2
		end
	end

	return Outfit
end

local function wantedNow() --[[ Line: 208 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = UIState
		[3] = CameraLock
		[4] = localPlayer
		[5] = blocksNow
		[6] = pointsOn
		[7] = amount
		[8] = amount_3
	--]]
	if flag ~= nil then
		return flag
	end

	if not UIState.Settings.SeeThroughBody or (UIState.MenuOpen or (UIState.Shamisen or CameraLock.isFrontView())) then
		return 0
	end

	local character = localPlayer.Character
	local flag_12 = CameraLock.getTarget()
	local flag_13 = CameraLock.targetRoot()
	local camera = workspace.CurrentCamera

	if character == nil or (flag_12 == nil or (flag_13 == nil or (camera == nil or character == flag_12))) then
		return 0
	end

	local humanoid = character:FindFirstChildOfClass("Humanoid")

	if humanoid == nil or humanoid.Health <= 0 then
		return 0
	end

	local cframe = camera.CFrame
	local flag_14 = blocksNow(character, cframe.Position, pointsOn(flag_12, flag_13, cframe.RightVector), amount > 0)

	if flag_14 then
		amount_3 = os.clock()
	end

	return (flag_14 or os.clock() - amount_3 < 0.2) and 1 or 0
end

local function update(self: number) --[[ Line: 236 ]]
	--[[
	Upvalues:
		[1] = wantedNow
		[2] = amount
		[3] = amount_2
		[4] = value
		[5] = localPlayer
		[6] = armoured
		[7] = Invisible
	--]]
	local flag_15 = wantedNow()

	if flag_15 <= 0 and amount <= 0 then
		amount_2 = 0
		value = 0
		return
	else
		if amount < flag_15 then
			local character_2 = amount + math.max(self, 0) / 0.07
			amount = math.min(character_2, flag_15)
		else
			local character_2 = amount - math.max(self, 0) / 0.1
			amount = math.max(character_2, flag_15)
		end

		local character_2 = localPlayer.Character

		if character_2 and armoured(character_2) then
			flag_15 = amount * 0.85
			local value_17 = amount / 0.35
			Invisible.fadeOwnBody(flag_15, math.clamp(value_17, 0, 1) * 1)
		else
			Invisible.fadeOwnBody(amount * 0.85, amount * 0.85)
		end
	end
end
v_1.update = update

local function level() --[[ Line: 265 ]]
	--[[
	Upvalues:
		[1] = amount
	--]]
	return amount
end
v_1.level = level

local function start() --[[ Line: 269 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = amount
		[3] = amount_3
		[4] = Invisible
		[5] = RunService
		[6] = flag
		[7] = UIState
		[8] = amount_2
		[9] = value
		[10] = CameraLock
		[11] = ReplicatedStorage
	--]]
	localPlayer.CharacterAdded:Connect(function() --[[ Line: 270 ]]
		--[[
		Upvalues:
			[1] = amount
			[2] = amount_3
			[3] = Invisible
		--]]
		amount = 0
		amount_3 = (-1 / 0)
		Invisible.fadeOwnBody(0)
	end)

	if RunService:IsStudio() then
		local StudioSeeThrough = Instance.new("BindableFunction")
		StudioSeeThrough.Name = "StudioSeeThrough"

		local function getStateTable(self_2: string, flag_16) --[[ Line: 278 ]]
			--[[
			Upvalues:
				[1] = flag
				[2] = UIState
				[3] = amount
				[4] = amount_2
				[5] = value
				[6] = CameraLock
			--]]
			if self_2 == "Hold" then
				if type(flag_16) == "number" then
					local stateTableState = math.clamp(flag_16, 0, 1)
				else
					local stateTableState = nil
				end

				flag = stateTableState
			elseif self_2 == "Setting" then
				UIState.Settings.SeeThroughBody = flag_16 == true
			end

			local stateTableState = {
				["Y"] = nil,
				["Z"] = nil,
				["hitsBox"] = nil,
				["Head"] = nil,
				["FindFirstChild"] = nil,
				["BasePart"] = nil,
				["On"] = UIState.Settings.SeeThroughBody == true,
				["Level"] = amount,
				["Blocked"] = amount_2,
				["Lines"] = value,
				["Held"] = flag
			}
			local Name

			if CameraLock.getTarget() then
				Name = CameraLock.getTarget().Name
			else
				Name = nil
			end

			stateTableState.Target = Name
			return stateTableState
		end
		StudioSeeThrough.OnInvoke = getStateTable

		StudioSeeThrough.Parent = ReplicatedStorage
	end
end
v_1.start = start

return v_1
