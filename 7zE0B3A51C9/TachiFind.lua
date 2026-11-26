-- [[ game.StarterPlayer.StarterPlayerScripts.Client.TachiFind ]]
-- Decompiled with x2125.xyz
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Body = require(Shared.Body)
local SwordConfig = require(Shared.SwordConfig)
local TachiFind = require(Shared.TachiFind)
local Weapons = require(Shared.Weapons)
local BodyLooks = require(script.Parent.BodyLooks)
local Language = require(script.Parent.Language)
local t = Language.t
local v_1 = {}
local localPlayer = Players.LocalPlayer
local TachiFind_2 = nil
local TachiFind_3 = nil
local ActionText = nil
local RightVector = nil
local amount = 0
local amount_2 = 0
local flag = false

local function clear() --[[ Line: 60 ]]
	--[[
	Upvalues:
		[1] = TachiFind_3
		[2] = ActionText
		[3] = RightVector
		[4] = amount
		[5] = flag
	--]]
	if TachiFind_3 then
		TachiFind_3:Destroy()
	end

	TachiFind_3 = nil
	ActionText = nil
	RightVector = nil
	amount = 0
	flag = false
end

local function block(param: userdata, param_2: string, size: vector, cframe: userdata) --[[ Line: 68 ]]
	--[[
	Upvalues:
		[1] = TachiFind
	--]]
	local part = Instance.new("Part")
	part.Name = param_2
	part.Size = size
	part.CFrame = cframe
	part.Color = TachiFind.Stand.Colour
	part.Material = Enum.Material.Wood
	part.Anchored = true
	part.CanCollide = false
	part.CanQuery = false
	part.CanTouch = false
	part.TopSurface = Enum.SurfaceType.Smooth
	part.BottomSurface = Enum.SurfaceType.Smooth
	part.Parent = param
	return part
end

local function copyPieces(param_3: userdata, value: userdata, param_4: userdata, flag_2: ((...any) -> ...any)?) --[[ Line: 88 ]]
	local v_2 = {}

	for index, Transparency in param_3:GetChildren() do
		if not Transparency:IsA("BasePart") or (Transparency.Transparency >= 1 or flag_2 and flag_2(Transparency.Name)) then
			continue
		end

		local clonedTransparency = Transparency:Clone()
		clonedTransparency.Anchored = true
		clonedTransparency.CanCollide = false
		clonedTransparency.CanQuery = false
		clonedTransparency.CanTouch = false
		clonedTransparency.CFrame = value * Transparency.CFrame
		clonedTransparency.Parent = param_4
		table.insert(v_2, clonedTransparency)
	end

	return v_2
end

local function isBladePart(param_5: string) --[[ Line: 106 ]]
	return (param_5:sub(1, 5) == "Blade" or param_5 == "Kissaki") and true or param_5 == "Hamon"
end

local function lowestNear(collection, value_2: vector, param_6: vector, flag_3: number) --[[ Line: 112 ]]
	for index_2, collection_2 in collection do
		local X = (collection_2.Position - value_2):Dot(param_6)

		if math.abs(X) > flag_3 then
			continue
		end

		X = collection_2.Size / 2

		for index_3, entry in { -1, 1 } do
			for index_4, entry_2 in { -1, 1 } do
				for index_5, entry_3 in { -1, 1 } do
					local v_3 = X.X * entry
					local v_4 = X.Y * entry_2
					local v_5 = X.Z * entry_3
					local Y = collection_2.CFrame:PointToWorldSpace((Vector3.new(v_3, v_4, v_5)))

					if Y_2 ~= nil and Y.Y >= Y_2 then
						continue
					end

					local Y_2 = Y.Y
				end
			end
		end
	end

	return nil
end

local function wordPrompt() --[[ Line: 132 ]]
	--[[
	Upvalues:
		[1] = ActionText
		[2] = t
	--]]
	if ActionText then
		ActionText.ActionText = t("Take")
		ActionText.ObjectText = t("TACHI")
	end
end

local function draw(delta: userdata) --[[ Line: 140 ]]
	--[[
	Upvalues:
		[1] = amount_2
		[2] = TachiFind_3
		[3] = ActionText
		[4] = RightVector
		[5] = amount
		[6] = flag
		[7] = ReplicatedStorage
		[8] = Weapons
		[9] = TachiFind
		[10] = BodyLooks
		[11] = Body
		[12] = SwordConfig
		[13] = copyPieces
		[14] = isBladePart
		[15] = block
		[16] = lowestNear
		[17] = TachiFind_2
		[18] = t
	--]]
	amount_2 = amount_2 + 1
	local amount_3 = amount_2

	if TachiFind_3 then
		TachiFind_3:Destroy()
	end

	TachiFind_3 = nil
	ActionText = nil
	RightVector = nil
	amount = 0
	flag = false
	local KatanaLooks = ReplicatedStorage:WaitForChild("KatanaLooks", 60)

	if KatanaLooks then
		KatanaLooks = KatanaLooks:WaitForChild(Weapons.lookKey("Tachi", TachiFind.Stage), 60)
	end

	if KatanaLooks == nil or not BodyLooks.whole(KatanaLooks, 30) then
		return
	else
		local Katana = KatanaLooks:WaitForChild("Katana", 10)
		local Saya = KatanaLooks:WaitForChild("Saya", 10)

		if amount_3 == amount_2 and (Katana ~= nil and Saya ~= nil) then
			local Stand = TachiFind.Stand
			local TachiFind_4 = Instance.new("Model")
			TachiFind_4.Name = "TachiFind"
			local RightVector_2 = delta.RightVector
			local value_3 = Body.bendOf("Tachi")
			local value_4 = (Stand.Holds[1] + Stand.Holds[2]) / 2
			local value_5 = CFrame.fromMatrix(delta.Position + RightVector_2 * value_4, Vector3.new(-0, -1, -0), RightVector_2)
			local X_2 = Body.alongSaya(value_5, Stand.Holds[1], value_3)
			local X_3 = Body.alongSaya(value_5, Stand.Holds[2], value_3)
			local v_6 = X_3.Y - X_2.Y
			local v_7 = X_3.X - X_2.X
			local v_8 = X_3.Z - X_2.Z
			local Magnitude = Vector3.new(v_7, 0, v_8).Magnitude
			local value_6 = math.atan2(v_6, Magnitude)
			local value_7 = (X_2 + X_3) / 2
			local value_8 = value_5
			local amount_4 = (1 / 0)

			for index_6, entry_4 in { 1, -1 } do
				local v_9 = CFrame.new(value_7) * CFrame.fromAxisAngle(delta.LookVector, entry_4 * value_6) * CFrame.new(-value_7) * value_5
				local Y_3 = Body.alongSaya(v_9, Stand.Holds[1], value_3)
				local Y_4 = Body.alongSaya(v_9, Stand.Holds[2], value_3)
				local flag_4 = Y_4.Y - Y_3.Y

				if math.abs(flag_4) >= amount_4 then
					continue
				end

				local v_10 = Y_4.Y - Y_3.Y
				amount_4 = math.abs(v_10)
				value_8 = v_9
			end

			local value_9 = delta.Position.Y + Stand.Height - Body.alongSaya(value_8, Stand.Holds[1], value_3).Y
			local value_10 = value_8 + Vector3.new(0, value_9, 0)
			local v_11 = value_10 * CFrame.fromMatrix(Vector3.new(0, SwordConfig.Blade.GuardOffset, 0), Vector3.new(1, 0, 0), Vector3.new(-0, -1, -0))
			local value_11 = copyPieces(Saya, value_10, TachiFind_4)
			local value_12 = copyPieces(Katana, v_11, TachiFind_4, isBladePart)
			local collectionTable = {}

			for index_7, entry_5 in Stand.Holds do
				table.insert(collectionTable, Body.alongSaya(value_10, entry_5, value_3))
			end

			local X_4 = (collectionTable[1] + collectionTable[2]) / 2
			local v_12 = delta.Position.Y + Stand.Base.Y / 2
			local v_13 = CFrame.fromMatrix(Vector3.new(X_4.X, v_12, X_4.Z), RightVector_2, Vector3.new(0, 1, 0))
			block(TachiFind_4, "StandBase", Stand.Base, v_13)

			for index_8, collection_3 in collectionTable do
				local value_13 = (lowestNear(value_11, collection_3, RightVector_2, 0.4) or collection_3.Y - 0.16) - 0.01
				local value_14 = value_13 - Stand.Cradle.Y
				local vector3 = Vector3.new(collection_3.X, 0, collection_3.Z)
				local value_15 = CFrame.fromMatrix(vector3, RightVector_2, Vector3.new(0, 1, 0))
				local value_16 = value_13 - Stand.Cradle.Y / 2
				block(TachiFind_4, "StandCradle", Stand.Cradle, value_15 + Vector3.new(0, value_16, 0))

				for index_9, entry_6 in { -1, 1 } do
					local v_14 = Stand.Lip + Stand.Cradle.Y
					local vector3_2 = Vector3.new(Stand.Cradle.X, v_14, 0.07)
					local value_17 = value_15 * CFrame.new(0, 0, entry_6 * (Stand.Cradle.Z - vector3_2.Z) / 2)
					local value_18 = value_14 + vector3_2.Y / 2
					block(TachiFind_4, "StandLip", vector3_2, value_17 + Vector3.new(0, value_18, 0))
				end

				local value_19 = value_14 - (v_21 + Stand.Base.Y)

				if value_19 <= 0.02 then
					continue
				end

				local vector3_3 = Vector3.new(Stand.Post, value_19, Stand.Post)
				local value_20 = v_21 + Stand.Base.Y + value_19 / 2
				block(TachiFind_4, "StandPost", vector3_3, value_15 + Vector3.new(0, value_20, 0))
			end

			local TakePoint = Instance.new("Part")
			TakePoint.Name = "TakePoint"
			TakePoint.Size = Vector3.new(0.4, 0.4, 0.4)
			TakePoint.CFrame = CFrame.new(X_4)
			TakePoint.Transparency = 1
			TakePoint.Anchored = true
			TakePoint.CanCollide = false
			TakePoint.CanQuery = false
			TakePoint.CanTouch = false
			TakePoint.Parent = TachiFind_4
			local Take = Instance.new("ProximityPrompt")
			Take.Name = "Take"
			Take.HoldDuration = TachiFind.Hold
			Take.MaxActivationDistance = TachiFind.Reach
			Take.RequiresLineOfSight = true
			Take.Parent = TakePoint
			Take.Triggered:Connect(function() --[[ Line: 233 ]]
				--[[
				Upvalues:
					[1] = TachiFind_2
				--]]
				if TachiFind_2 then
					TachiFind_2:FireServer("Take")
				end
			end)
			Take.PromptShown:Connect(function() --[[ Line: 238 ]]
				--[[
				Upvalues:
					[1] = flag
				--]]
				flag = true
			end)
			Take.PromptHidden:Connect(function() --[[ Line: 241 ]]
				--[[
				Upvalues:
					[1] = flag
				--]]
				flag = false
			end)

			if Take then
				ActionText.ActionText = t("Take")
				ActionText.ObjectText = t("TACHI")
			end

			TachiFind_4.Parent = workspace
			TachiFind_3 = TachiFind_4
			RightVector = delta
			amount = #value_11 + #value_12
		end
	end
end

local function told(flag_5, flag_6) --[[ Line: 252 ]]
	--[[
	Upvalues:
		[1] = RightVector
		[2] = draw
		[3] = amount_2
		[4] = TachiFind_3
		[5] = ActionText
		[6] = amount
		[7] = flag
	--]]
	if flag_5 == "Spot" then
		if typeof(flag_6) == "CFrame" then
			if RightVector == nil or RightVector ~= flag_6 then
				task.spawn(draw, flag_6)
				return
			end
		else
			amount_2 = amount_2 + 1

			if TachiFind_3 then
				TachiFind_3:Destroy()
			end

			TachiFind_3 = nil
			ActionText = nil
			RightVector = nil
			amount = 0
			flag = false
		end
	end
end

local function studioHook() --[[ Line: 266 ]]
	--[[
	Upvalues:
		[1] = ActionText
		[2] = flag
		[3] = TachiFind
		[4] = localPlayer
		[5] = TachiFind_3
		[6] = RightVector
		[7] = amount
		[8] = ReplicatedStorage
	--]]
	local StudioTachiFindInput = Instance.new("BindableFunction")
	StudioTachiFindInput.Name = "StudioTachiFindInput"

	local function getStateTable(self: string) --[[ Line: 269 ]]
		--[[
		Upvalues:
			[1] = ActionText
			[2] = flag
			[3] = TachiFind
			[4] = localPlayer
			[5] = TachiFind_3
			[6] = RightVector
			[7] = amount
		--]]
		if self == "Take" then
			if ActionText == nil or not flag then
				return { "the prompt isn\'t showing (too far, out of sight, or nothing drawn)" }
			end

			ActionText:InputHoldBegin()
			task.wait(TachiFind.Hold + 0.15)

			if ActionText then
				ActionText:InputHoldEnd()
			end
		end

		local v_15 = localPlayer.Character

		if v_15 then
			v_15 = v_15:FindFirstChild("HumanoidRootPart")
		end

		local v_16 = TachiFind_3

		if v_16 then
			v_16 = TachiFind_3:FindFirstChild("TakePoint")
		end

		local state_table = {
			["Anchored"] = nil,
			["CanCollide"] = nil,
			["CanQuery"] = nil,
			["CanTouch"] = nil,
			["SurfaceType"] = nil,
			["Smooth"] = nil,
			["TopSurface"] = nil,
			["Drawn"] = TachiFind_3 ~= nil,
			["Frame"] = RightVector,
			["Pieces"] = amount
		}
		local v_17 = ActionText

		if v_17 then
			v_17 = ActionText.ActionText
		end

		state_table.Action = v_17
		v_17 = ActionText

		if v_17 then
			v_17 = ActionText.ObjectText
		end

		state_table.Object = v_17
		state_table.PromptShown = flag

		if v_15 and (v_15:IsA("BasePart") and (v_16 and v_16:IsA("BasePart"))) then
			v_17 = (v_15.Position - v_16.Position).Magnitude * 10
			v_16 = math.round(v_17) / 10
		else
			v_16 = nil
		end

		state_table.Distance = v_16
		return state_table
	end
	StudioTachiFindInput.OnInvoke = getStateTable

	StudioTachiFindInput.Parent = ReplicatedStorage
end

local function start() --[[ Line: 296 ]]
	--[[
	Upvalues:
		[1] = TachiFind
		[2] = ReplicatedStorage
		[3] = TachiFind_2
		[4] = told
		[5] = Language
		[6] = wordPrompt
		[7] = RunService
		[8] = ActionText
		[9] = flag
		[10] = localPlayer
		[11] = TachiFind_3
		[12] = RightVector
		[13] = amount
	--]]
	if TachiFind.released() then
		local TachiFind_5 = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("TachiFind", 30)

		if TachiFind_5 ~= nil and TachiFind_5:IsA("RemoteEvent") then
			TachiFind_2 = TachiFind_5
			TachiFind_5.OnClientEvent:Connect(told)
			Language.changed(wordPrompt)

			if RunService:IsStudio() then
				local StudioTachiFindInput_2 = Instance.new("BindableFunction")
				StudioTachiFindInput_2.Name = "StudioTachiFindInput"

				local function getStateTable_2(self_2: string) --[[ Line: 269 ]]
					--[[
					Upvalues:
						[1] = ActionText
						[2] = flag
						[3] = TachiFind
						[4] = localPlayer
						[5] = TachiFind_3
						[6] = RightVector
						[7] = amount
					--]]
					if self_2 == "Take" then
						if ActionText == nil or not flag then
							return { "the prompt isn\'t showing (too far, out of sight, or nothing drawn)" }
						end

						ActionText:InputHoldBegin()
						task.wait(TachiFind.Hold + 0.15)

						if ActionText then
							ActionText:InputHoldEnd()
						end
					end

					local v_18 = localPlayer.Character

					if v_18 then
						v_18 = v_18:FindFirstChild("HumanoidRootPart")
					end

					local v_19 = TachiFind_3

					if v_19 then
						v_19 = TachiFind_3:FindFirstChild("TakePoint")
					end

					local stateTableState = {
						["Anchored"] = nil,
						["CanCollide"] = nil,
						["CanQuery"] = nil,
						["CanTouch"] = nil,
						["SurfaceType"] = nil,
						["Smooth"] = nil,
						["TopSurface"] = nil,
						["Drawn"] = TachiFind_3 ~= nil,
						["Frame"] = RightVector,
						["Pieces"] = amount
					}
					local v_20 = ActionText

					if v_20 then
						v_20 = ActionText.ActionText
					end

					stateTableState.Action = v_20
					v_20 = ActionText

					if v_20 then
						v_20 = ActionText.ObjectText
					end

					stateTableState.Object = v_20
					stateTableState.PromptShown = flag

					if v_18 and (v_18:IsA("BasePart") and (v_19 and v_19:IsA("BasePart"))) then
						v_20 = (v_18.Position - v_19.Position).Magnitude * 10
						v_19 = math.round(v_20) / 10
					else
						v_19 = nil
					end

					stateTableState.Distance = v_19
					return stateTableState
				end
				StudioTachiFindInput_2.OnInvoke = getStateTable_2

				StudioTachiFindInput_2.Parent = ReplicatedStorage
			end

			TachiFind_5:FireServer("Ready")
		end
	else
		return
	end
end
v_1.start = start

return v_1
