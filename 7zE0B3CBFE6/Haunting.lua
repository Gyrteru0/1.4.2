-- [[ game.StarterPlayer.StarterPlayerScripts.Client.Haunting ]]
-- Decompiled with x2125.xyz
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Ghost = require(Shared.Ghost)
local TempleGate = require(Shared.TempleGate)
local Sounds = require(script.Parent.Sounds)
local UIState = require(script.Parent.UIState)
local DayNight = require(script.Parent.DayNight)
local v_1 = {}
local Haunt = Ghost.Haunt
local FogColour = Haunt.Look.FogColour
local UnlitColour = Haunt.Look.UnlitColour
local localPlayer = Players.LocalPlayer
local param = nil
local collection = {}
local param_2 = nil
local flag = false
local entry = {}
local collectionTable = {}
local amount = 0
local amount_2 = 0
local HauntFog = nil
local collectionState = {}
local amount_3 = 60
local value = nil

local function now() --[[ Line: 124 ]]
	return workspace:GetServerTimeNow()
end

local function temple() --[[ Line: 128 ]]
	local v_2 = workspace:FindFirstChild("Arena")

	if v_2 then
		v_2 = v_2:FindFirstChild("Temple")
	end

	return v_2
end

local function wellMouth() --[[ Line: 136 ]]
	local v_3 = workspace:FindFirstChild("Arena")

	if v_3 then
		v_3 = v_3:FindFirstChild("Temple")
	end

	if v_3 then
		v_3 = v_3:FindFirstChild("Yard")
	end

	if v_3 then
		v_3 = v_3:FindFirstChild("Well")
	end

	if v_3 and v_3:IsA("Model") then
		return v_3:GetPivot().Position + Vector3.new(0, 1.5, 0)
	else
		return nil
	end
end

local function lightRoots() --[[ Line: 148 ]]
	--[[
	Upvalues:
		[1] = Ghost
	--]]
	local v_4 = {}
	local v_5 = workspace:FindFirstChild("Arena")

	if v_5 then
		v_5 = v_5:FindFirstChild("Temple")
	end

	if v_5 then
		table.insert(v_4, v_5)
	end

	v_5 = workspace:FindFirstChild("Arena")

	if v_5 then
		v_5 = v_5:FindFirstChild("Bonfires")
	end

	if v_5 then
		v_5 = v_5:FindFirstChild("Bonfire_" .. Ghost.TempleBonfire)
	end

	if v_5 then
		table.insert(v_4, v_5)
	end

	return v_4
end

local function fireParticles(Texture: userdata) --[[ Line: 159 ]]
	local ParticleEmitter = Texture:IsA("ParticleEmitter")

	if ParticleEmitter then
		if Texture.Parent == nil then
			local flag_2 = false
		else
			local v_6 = Texture.Parent.Name == "FireAt" and true or string.find(string.lower(Texture.Texture), "fire", 1, true) ~= nil
		end
	end

	return ParticleEmitter
end

local function lights() --[[ Line: 166 ]]
	--[[
	Upvalues:
		[1] = fireParticles
		[2] = lightRoots
		[3] = TempleGate
	--]]
	local function isLight(Material: userdata) --[[ Line: 168 ]]
		--[[
		Upvalues:
			[1] = fireParticles
		--]]
		local flag_3 = not Material:IsA("Light") and (not (Material:IsA("Fire") or Material:IsA("Sparkles")) and (not fireParticles(Material) and Material:IsA("BasePart")))

		if flag_3 then
			local v_7 = Material.Material == Enum.Material.Neon
		end

		return flag_3
	end

	local collection_2 = lightRoots()
	local v_8 = {}

	for index, collection_3 in collection_2 do
		for index_2, entry_2 in collection_3:GetDescendants() do
			if not isLight(entry_2) then
				continue
			end

			table.insert(v_8, entry_2)
		end
	end

	local collectionData = {}
	local v_9 = workspace:FindFirstChild("Arena")

	if v_9 then
		v_9 = v_9:FindFirstChild("Temple")
	end

	if v_9 then
		for index_3, Name in v_9:GetChildren() do
			if not Name:IsA("Model") then
				continue
			end

			local Name_2 = Name.Name

			if string.sub(Name_2, 1, 8) == "Building" then
				local v_10, v_11 = Name:GetBoundingBox()
				local state_table = {
					["TempleBonfire"] = nil,
					["lightRoots"] = nil,
					["Frame"] = v_10,
					["Half"] = v_11 / 2 + Vector3.new(4, 4, 4)
				}
				table.insert(collectionData, state_table)
			end
		end
	end

	local function indoors(flag_4: vector) --[[ Line: 198 ]]
		--[[
		Upvalues:
			[1] = TempleGate
			[2] = collectionData
		--]]
		if TempleGate.inside(flag_4) then
			return true
		end

		for index_4, collection_4 in collectionData do
			local X = collection_4.Frame:PointToObjectSpace(flag_4)
			local v_12 = X.X

			if math.abs(v_12) > collection_4.Half.X then
				continue
			end

			v_12 = X.Y

			if math.abs(v_12) <= collection_4.Half.Y then
				v_12 = X.Z

				if math.abs(v_12) <= collection_4.Half.Z then
					return true
				end
			end
		end

		return false
	end

	local Arena = workspace:FindFirstChild("Arena")

	if Arena then
		for index_5, Name_3 in Arena:GetChildren() do
			if table.find(collection_2, Name_3) or Name_3.Name == "Bonfires" then
				continue
			end

			for index_6, Parent in Name_3:GetDescendants() do
				if not isLight(Parent) then
					continue
				end

				local v_13

				if Parent:IsA("BasePart") then
					v_13 = Parent
				else
					v_13 = Parent.Parent
				end

				local v_14

				if v_13 and v_13:IsA("BasePart") then
					v_14 = v_13.Position
				elseif v_13 and v_13:IsA("Attachment") then
					v_14 = v_13.WorldPosition
				else
					v_14 = nil
				end

				if v_14 and indoors(v_14) then
					table.insert(v_8, Parent)
				end
			end
		end
	end

	local camera = workspace.CurrentCamera
	local position = not camera and Vector3.new(0, 0, 0) or camera.CFrame.Position

	local function distance(gui: userdata) --[[ Line: 229 ]]
		--[[
		Upvalues:
			[1] = position
		--]]
		local position_2

		if gui:IsA("BasePart") then
			position_2 = gui.Position
		elseif gui.Parent and gui.Parent:IsA("BasePart") then
			position_2 = gui.Parent.Position
		else
			position_2 = position
		end

		return (position_2 - position).Magnitude
	end

	table.sort(v_8, function(gui_2, gui_3) --[[ Line: 233 ]]
		--[[
		Upvalues:
			[1] = position
		--]]
		local position_3

		if gui_2:IsA("BasePart") then
			position_3 = gui_2.Position
		elseif gui_2.Parent and gui_2.Parent:IsA("BasePart") then
			position_3 = gui_2.Parent.Position
		else
			position_3 = position
		end

		if gui_3:IsA("BasePart") then
			position_3 = gui_3.Position
		elseif gui_3.Parent and gui_3.Parent:IsA("BasePart") then
			position_3 = gui_3.Parent.Position
		else
			position_3 = position
		end

		return (position_3 - position).Magnitude < (position_3 - position).Magnitude
	end)
	return v_8
end

local function dark(MaterialTable: userdata) --[[ Line: 241 ]]
	--[[
	Upvalues:
		[1] = collection
		[2] = fireParticles
		[3] = UnlitColour
	--]]
	if collection[MaterialTable] then
		return
	else
		local stateTableState

		if MaterialTable:IsA("Light") or (MaterialTable:IsA("Fire") or MaterialTable:IsA("Sparkles")) then
			stateTableState = {
				["Arena"] = false
			}
		elseif fireParticles(MaterialTable) then
			stateTableState = {
				["Arena"] = false,
				["temple"] = nil,
				["Transparency"] = NumberSequence.new(1)
			}
		else
			stateTableState = MaterialTable:IsA("BasePart") and MaterialTable.Material == Enum.Material.Neon and {
				["Position"] = nil,
				["Bonfires"] = nil,
				["Material"] = Enum.Material.SmoothPlastic,
				["Color"] = UnlitColour
			} or nil
		end

		if stateTableState ~= nil then
			local v_15 = {}
			collection[MaterialTable] = v_15

			for index_7, state_table_2 in stateTableState do
				local stateTableData = {
					["ParticleEmitter"] = nil,
					["Parent"] = nil,
					["Name"] = nil,
					["FireAt"] = false,
					["Key"] = index_7,
					["Was"] = MaterialTable[index_7],
					["Mask"] = state_table_2
				}
				table.insert(v_15, stateTableData)

				local function apply() --[[ Line: 258 ]]
					--[[
					Upvalues:
						[1] = stateTableData
						[2] = MaterialTable
						[3] = index_7
						[4] = state_table_2
					--]]
					stateTableData.Writing = true
					MaterialTable[index_7] = state_table_2
					stateTableData.Writing = false
				end

				stateTableData.Connection = MaterialTable:GetPropertyChangedSignal(index_7):Connect(function() --[[ Line: 263 ]]
					--[[
					Upvalues:
						[1] = stateTableData
						[2] = MaterialTable
						[3] = index_7
						[4] = state_table_2
					--]]
					if not stateTableData.Writing and MaterialTable[index_7] ~= state_table_2 then
						stateTableData.Was = MaterialTable[index_7]
						stateTableData.Writing = true
						MaterialTable[index_7] = state_table_2
						stateTableData.Writing = false
					end
				end)
				stateTableData.Writing = true
				MaterialTable[index_7] = state_table_2
				stateTableData.Writing = false
			end
		end
	end
end

local function restore() --[[ Line: 273 ]]
	--[[
	Upvalues:
		[1] = collection
	--]]
	for ParentTable, collection_5 in collection do
		for index_8, collection_6 in collection_5 do
			collection_6.Connection:Disconnect()

			if not ParentTable.Parent or ParentTable[collection_6.Key] ~= collection_6.Mask then
				continue
			end

			ParentTable[collection_6.Key] = collection_6.Was
		end
	end

	table.clear(collection)
end

local function fog(value_2: number) --[[ Line: 288 ]]
	--[[
	Upvalues:
		[1] = param
		[2] = HauntFog
		[3] = Haunt
		[4] = FogColour
		[5] = collectionState
	--]]
	if param ~= nil then
		if HauntFog == nil then
			local HauntFog_2 = Instance.new("Part")
			HauntFog_2.Name = "HauntFog"
			HauntFog_2.Size = Haunt.Look.FogSize
			HauntFog_2.Transparency = 1
			HauntFog_2.Anchored = true
			HauntFog_2.CanCollide = false
			HauntFog_2.CanQuery = false
			HauntFog_2.CanTouch = false
			HauntFog_2.Parent = workspace

			for index_9 = 1, 2 do
				local ParticleEmitter_2 = Instance.new("ParticleEmitter")
				ParticleEmitter_2.Texture = "rbxasset://textures/particles/smoke_main.dds"
				ParticleEmitter_2.Color = ColorSequence.new(FogColour)
				ParticleEmitter_2.LightEmission = 0
				ParticleEmitter_2.LightInfluence = 0.8
				ParticleEmitter_2.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 12), NumberSequenceKeypoint.new(1, 22) })
				ParticleEmitter_2.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.3, 0.25), NumberSequenceKeypoint.new(1, 1) })
				ParticleEmitter_2.Lifetime = NumberRange.new(6, 10)
				ParticleEmitter_2.Speed = NumberRange.new(0.3, 1)
				ParticleEmitter_2.RotSpeed = NumberRange.new(-10, 10)
				ParticleEmitter_2.Rotation = NumberRange.new(0, 360)
				ParticleEmitter_2.Shape = Enum.ParticleEmitterShape.Box
				ParticleEmitter_2.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
				ParticleEmitter_2.Rate = 0
				ParticleEmitter_2.Parent = HauntFog_2
				table.insert(collectionState, ParticleEmitter_2)
			end

			HauntFog = HauntFog_2
		end

		for index_10, collection_7 in collectionState do
			collection_7.Rate = Haunt.Look.FogRate * value_2
		end
	end
end

local function clearFog() --[[ Line: 327 ]]
	--[[
	Upvalues:
		[1] = HauntFog
		[2] = collectionState
	--]]
	if HauntFog then
		HauntFog:Destroy()
		HauntFog = nil
	end

	table.clear(collectionState)
end

local function watchLights() --[[ Line: 337 ]]
	--[[
	Upvalues:
		[1] = lightRoots
		[2] = collectionTable
		[3] = entry
		[4] = lights
		[5] = dark
	--]]
	local collection_8 = lightRoots()
	local flag_5 = #collection_8 ~= #collectionTable

	for index_11, collection_9 in collection_8 do
		if entry[collection_9] then
			continue
		end

		flag_5 = true
	end

	if flag_5 then
		for index_12, collection_10 in collectionTable do
			collection_10:Disconnect()
		end

		table.clear(collectionTable)
		table.clear(entry)

		for index_13, entry_3 in lights() do
			dark(entry_3)
		end

		for index_14, collection_11 in collection_8 do
			entry[collection_11] = true
			table.insert(collectionTable, collection_11.DescendantAdded:Connect(dark))
		end
	end
end

local collection_12 = {}
local flag_6 = false

local function spotOf(Parent_2: userdata) --[[ Line: 369 ]]
	if not Parent_2:IsA("BasePart") then
		Parent_2 = Parent_2.Parent
	end

	if Parent_2 and Parent_2:IsA("BasePart") then
		return Parent_2.Position
	elseif Parent_2 and Parent_2:IsA("Attachment") then
		return Parent_2.WorldPosition
	else
		return nil
	end
end

local function refresh(collection_13) --[[ Line: 374 ]]
	--[[
	Upvalues:
		[1] = collection_12
		[2] = flag_6
		[3] = RunService
	--]]
	for index_15, collection_14 in collection_13 do
		for index_16, part in workspace:GetPartBoundsInRadius(collection_14, 30) do
			if not part.Anchored or collection_12[part] ~= nil then
				continue
			end

			collection_12[part] = part.CFrame
			part.CFrame = part.CFrame + Vector3.new(0, 0.02, 0)
		end
	end

	if not flag_6 and next(collection_12) ~= nil then
		flag_6 = true
		task.spawn(function() --[[ Line: 387 ]]
			--[[
			Upvalues:
				[1] = RunService
				[2] = collection_12
				[3] = flag_6
			--]]
			RunService.RenderStepped:Wait()

			for gui_4, collection_15 in collection_12 do
				if not gui_4.Parent or gui_4.CFrame ~= collection_15 + Vector3.new(0, 0.02, 0) then
					continue
				end

				gui_4.CFrame = collection_15
			end

			table.clear(collection_12)
			flag_6 = false
		end)
	end
end

local function goOut(flag_7: (...any) -> ...any) --[[ Line: 402 ]]
	--[[
	Upvalues:
		[1] = lights
		[2] = amount_3
		[3] = Haunt
		[4] = dark
		[5] = refresh
		[6] = watchLights
	--]]
	local collection_16 = lights()
	local flag_8 = (#collection_16 <= 0 or amount_3 < 40) and 0 or Haunt.LightsOver / #collection_16
	local v_16 = {}

	for index_17, Parent_3 in collection_16 do
		if not flag_7() then
			return false
		end

		dark(Parent_3)

		if not Parent_3:IsA("BasePart") then
			local Parent_3 = Parent_3.Parent
		end

		local v_17

		if Parent_3 and Parent_3:IsA("BasePart") then
			v_17 = Parent_3.Position
		elseif Parent_3 and Parent_3:IsA("Attachment") then
			v_17 = Parent_3.WorldPosition
		else
			v_17 = nil
		end

		if flag_8 > 0.02 then
			if v_17 then
				refresh({ v_17 })
			end

			task.wait(flag_8)
		elseif v_17 then
			table.insert(v_16, v_17)
		end
	end

	refresh(v_16)
	watchLights()
	return true
end

local flag_9 = false
local flag_10 = false
local amount_4 = 0

local function nightWanted() --[[ Line: 439 ]]
	--[[
	Upvalues:
		[1] = Ghost
		[2] = localPlayer
	--]]
	if Ghost.fightReleased() and localPlayer:GetAttribute("GhostBeaten") ~= true then
		local v_18 = workspace:FindFirstChild("Arena")

		if v_18 then
			v_18 = v_18:FindFirstChild("Temple")
		end

		if v_18 then
			v_18 = v_18:FindFirstChild("Gate")
		end

		if v_18 then
			v_18 = v_18:FindFirstChild("NightDoors")
		end

		if v_18 == nil or v_18:GetAttribute("Shut") ~= true then
			return false, 0
		else
			local ChangedAt = v_18:GetAttribute("ChangedAt")
			v_18 = true

			if type(ChangedAt) == "number" then
				return v_18, ChangedAt
			else
				return v_18, 0
			end
		end
	else
		return false, 0
	end
end

local function stop() --[[ Line: 453 ]]
	--[[
	Upvalues:
		[1] = param
		[2] = param_2
		[3] = flag
		[4] = flag_9
		[5] = collectionTable
		[6] = entry
		[7] = amount
		[8] = amount_2
		[9] = DayNight
		[10] = UIState
		[11] = value
		[12] = restore
		[13] = HauntFog
		[14] = collectionState
	--]]
	param = nil
	param_2 = nil
	flag = false

	if not flag_9 then
		for index_18, collection_17 in collectionTable do
			collection_17:Disconnect()
		end

		table.clear(collectionTable)
		table.clear(entry)
	end

	amount = 0
	amount_2 = 0
	DayNight.setHaunt(0, 0)
	UIState.setHush(1)
	UIState.Haunted = nil
	UIState.HauntHide = false
	UIState.SteadyFires = false
	value = nil

	if not flag_9 then
		restore()
	end

	if HauntFog then
		HauntFog:Destroy()
		HauntFog = nil
	end

	table.clear(collectionState)
end

local function checkNight() --[[ Line: 475 ]]
	--[[
	Upvalues:
		[1] = nightWanted
		[2] = flag_9
		[3] = amount_4
		[4] = Haunt
		[5] = goOut
		[6] = flag_10
		[7] = param
		[8] = stop
		[9] = watchLights
	--]]
	local flag_11, value_10 = nightWanted()

	if flag_11 and not flag_9 then
		flag_9 = true
		amount_4 = amount_4 + 1
		local amount_5 = amount_4
		task.spawn(function() --[[ Line: 481 ]]
			--[[
			Upvalues:
				[1] = value_10
				[2] = Haunt
				[3] = flag_9
				[4] = amount_4
				[5] = amount_5
				[6] = goOut
				[7] = flag_10
			--]]
			local flag_12 = value_10 + Haunt.LightsAt - workspace:GetServerTimeNow()

			if flag_12 > 0 then
				task.wait(flag_12)
			end

			local function current() --[[ Line: 486 ]]
				--[[
				Upvalues:
					[1] = flag_9
					[2] = amount_4
					[3] = amount_5
				--]]
				local flag_13 = flag_9

				if flag_13 then
					flag_13 = amount_4 == amount_5
				end

				return flag_13
			end

			local flag_14 = flag_9

			if flag_14 then
				flag_14 = amount_4 == amount_5
			end

			if flag_14 and goOut(current) then
				flag_10 = true
			end
		end)
	elseif flag_11 or not flag_9 then
		if flag_9 and flag_10 then
			watchLights()
		end
	else
		flag_9 = false
		flag_10 = false
		amount_4 = amount_4 + 1

		if param == nil then
			stop()
			return
		end
	end
end

local function play(value_3: number, param_3: userdata) --[[ Line: 505 ]]
	--[[
	Upvalues:
		[1] = param
		[2] = param_2
		[3] = UIState
		[4] = Haunt
		[5] = flag_10
		[6] = Sounds
		[7] = flag
		[8] = value
		[9] = goOut
		[10] = wellMouth
		[11] = fog
	--]]
	param = value_3
	param_2 = param_3
	UIState.Haunted = Haunt.DeathHold
	UIState.SteadyFires = true
	local capturedVar_u_20 = workspace:GetServerTimeNow() >= value_3 + Haunt.LightsAt - 0.25

	local function at(value_4: number) --[[ Line: 518 ]]
		--[[
		Upvalues:
			[1] = value_3
			[2] = param
		--]]
		local flag_15 = value_3 + value_4 - workspace:GetServerTimeNow()

		if flag_15 > 0 then
			task.wait(flag_15)
		end

		return param == value_3
	end

	task.spawn(function() --[[ Line: 525 ]]
		--[[
		Upvalues:
			[1] = Haunt
			[2] = value_3
			[3] = param
			[4] = capturedVar_u_20
			[5] = flag_10
			[6] = Sounds
			[7] = flag
			[8] = UIState
			[9] = value
			[10] = goOut
			[11] = wellMouth
			[12] = fog
		--]]
		local flag_16 = value_3 + Haunt.LightsAt - workspace:GetServerTimeNow()

		if flag_16 > 0 then
			task.wait(flag_16)
		end

		if param == value_3 then
			local flag_17 = capturedVar_u_20

			if flag_17 then
				flag_17 = flag_10
			end

			if not flag_17 then
				Sounds.flat(Haunt.Sounds.LightsOut, 0.8)
			end

			flag = true
			local UIState_2 = UIState
			local flag_18

			if Haunt.HideScreens == true then
				flag_18 = value == nil
			else
				flag_18 = false
			end

			UIState_2.HauntHide = flag_18

			if flag_17 or goOut(function() --[[ Line: 546 ]]
				--[[
				Upvalues:
					[1] = param
					[2] = value_3
				--]]
				return param == value_3
			end) then
				local flag_19 = value_3 + Haunt.SoundsAt - workspace:GetServerTimeNow()

				if flag_19 > 0 then
					task.wait(flag_19)
				end

				if param == value_3 then
					task.spawn(function() --[[ Line: 555 ]]
						--[[
						Upvalues:
							[1] = Haunt
							[2] = param
							[3] = value_3
							[4] = wellMouth
							[5] = Sounds
						--]]
						if Haunt.Ghostly then
							local entryTable = { Haunt.Sounds.Whispers, Haunt.Sounds.Hum, Haunt.Sounds.Breath }
							local amount_6 = 0

							while param == value_3 and workspace:GetServerTimeNow() < value_3 + Haunt.SilenceAt do
								amount_6 = amount_6 + 1
								local camera_2 = workspace.CurrentCamera

								if camera_2 then
									local value_5 = math.random() * math.pi * 2
									local value_6 = math.cos(value_5) * 9
									local value_7 = math.random() * 4 - 1
									local value_8 = math.sin(value_5) * 9
									local v_21 = camera_2.CFrame.Position + Vector3.new(value_6, value_7, value_8)

									if (amount_6 - 1) % #entryTable == 0 then
										value_8 = wellMouth()
									else
										value_8 = nil
									end

									if value_8 then
										if (value_8 - camera_2.CFrame.Position).Magnitude >= 120 then
											value_8 = v_21
										end
									else
										value_8 = v_21
									end

									Sounds.play(entryTable[(amount_6 - 1) % #entryTable + 1], value_8, 0.9, 0.08)
								end

								task.wait(2.4 + math.random() * 1.8)
							end
						end
					end)
					local flag_20 = value_3 + Haunt.StingAt - workspace:GetServerTimeNow()

					if flag_20 > 0 then
						task.wait(flag_20)
					end

					if param == value_3 then
						if Haunt.Jump then
							Sounds.flat(Haunt.Sounds.Sting, 0.8)
						end

						local flag_21 = value_3 + Haunt.FogAt - workspace:GetServerTimeNow()

						if flag_21 > 0 then
							task.wait(flag_21)
						end

						if param == value_3 then
							if Haunt.Fog ~= false then
								local value_9 = os.clock()

								while param == value_3 and os.clock() - value_9 < Haunt.FogOver do
									local v_22 = (os.clock() - value_9) / Haunt.FogOver
									fog((math.clamp(v_22, 0.15, 1)))
									task.wait(0.2)
								end

								if param ~= value_3 then
									return
								end

								fog(1)
							end

							local flag_22 = value_3 + Haunt.ScreamAt - workspace:GetServerTimeNow()

							if flag_22 > 0 then
								task.wait(flag_22)
							end

							if param == value_3 then
								if UIState.SkyDive ~= value_3 then
									Sounds.flat(Haunt.Sounds.Scream, 1.4)
								end
							end
						else
							return
						end
					else
						return
					end
				else
					return
				end
			else
				return
			end
		else
			return
		end
	end)
end

local function start() --[[ Line: 607 ]]
	--[[
	Upvalues:
		[1] = RunService
		[2] = amount_3
		[3] = HauntFog
		[4] = param
		[5] = amount
		[6] = Haunt
		[7] = amount_2
		[8] = DayNight
		[9] = UIState
		[10] = param_2
		[11] = value
		[12] = checkNight
		[13] = collection
		[14] = flag_9
		[15] = stop
		[16] = flag
		[17] = watchLights
		[18] = localPlayer
		[19] = TempleGate
		[20] = ReplicatedStorage
		[21] = play
	--]]
	local amount_7 = 0
	RunService.RenderStepped:Connect(function(deltaTime) --[[ Line: 609 ]]
		--[[
		Upvalues:
			[1] = amount_3
			[2] = HauntFog
			[3] = param
			[4] = amount
			[5] = Haunt
			[6] = amount_2
			[7] = DayNight
			[8] = UIState
			[9] = param_2
			[10] = value
			[11] = amount_7
			[12] = checkNight
			[13] = collection
			[14] = flag_9
			[15] = stop
			[16] = flag
			[17] = watchLights
			[18] = localPlayer
			[19] = TempleGate
		--]]
		local amount_8

		if deltaTime > 0 then
			amount_8 = amount_3
			local camera_3 = 1 / deltaTime
			local character = math.min(camera_3, 240) - amount_3
			camera_3 = deltaTime * 2
			amount_3 = amount_8 + character * math.min(camera_3, 1)
		end

		local camera_3 = workspace.CurrentCamera
		local v_23

		if param then
			amount_8 = (workspace:GetServerTimeNow() - param - Haunt.LightsAt) / Haunt.LightsOver
			amount = math.clamp(amount_8, 0, 1)

			if Haunt.Fog == false then
				amount_8 = 0
			else
				v_23 = (workspace:GetServerTimeNow() - param - Haunt.FogAt) / Haunt.FogOver
				amount_8 = math.clamp(v_23, 0, 1)
			end

			DayNight.setHaunt(amount, amount_8)
			v_23 = (workspace:GetServerTimeNow() - param - Haunt.SilenceAt) / Haunt.SilenceOver
			UIState.setHush(1 - math.clamp(v_23, 0, 1))
			v_23 = param_2

			if v_23 then
				v_23 = v_23:FindFirstChildOfClass("Humanoid")
			end

			if value == nil and (v_23 == nil or v_23.Health <= 0) then
				value = os.clock()
			end

			if value and os.clock() - value >= Haunt.DeathHold then
				UIState.HauntHide = false
			end
		end

		if HauntFog and camera_3 then
			character.CFrame = CFrame.new(camera_3.CFrame.Position)
		end

		if os.clock() - amount_7 < 0.5 then
			return
		else
			amount_7 = os.clock()
			checkNight()

			if param == nil then
				if HauntFog or next(collection) and not flag_9 then
					stop()
				end
			else
				if flag and workspace:GetServerTimeNow() >= param + Haunt.LightsAt + Haunt.LightsOver then
					watchLights()
				end

				local character = localPlayer.Character

				if character then
					local humanoid = character:FindFirstChildOfClass("Humanoid")
				else
					local character_2 = character
				end

				if character then
					v_23 = character:FindFirstChild("HumanoidRootPart")
				else
					v_23 = character
				end

				if character == param_2 and (camera_3 and (camera_3.Health > 0 and (v_23 and (v_23:IsA("BasePart") and not TempleGate.inside(v_23.Position))))) then
					stop()
				end
			end
		end
	end)
	localPlayer.CharacterAdded:Connect(stop)
	task.spawn(function() --[[ Line: 657 ]]
		--[[
		Upvalues:
			[1] = ReplicatedStorage
			[2] = param
			[3] = stop
			[4] = localPlayer
			[5] = play
		--]]
		ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Ghost").OnClientEvent:Connect(function(arguments, flag_23, flag_24) --[[ Line: 659 ]]
			--[[
			Upvalues:
				[1] = param
				[2] = stop
				[3] = localPlayer
				[4] = play
			--]]
			if arguments == "HauntEnd" and param == flag_23 then
				stop()
			elseif arguments == "Haunt" and (type(flag_23) == "number" and (flag_24 == localPlayer.Character and flag_24 ~= nil)) then
				stop()
				play(flag_23, flag_24)
			end
		end)
	end)
end
v_1.start = start

return v_1
