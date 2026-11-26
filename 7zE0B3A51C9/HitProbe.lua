-- [[ game.StarterPlayer.StarterPlayerScripts.Client.HitProbe ]]
-- Decompiled with x2125.xyz
local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Body = require(Shared.Body)
local Geometry = require(Shared.Geometry)
local Pose = require(Shared.Pose)
local SwordConfig = require(Shared.SwordConfig)
local Weapons = require(Shared.Weapons)
local RemotePoses = require(script.Parent.RemotePoses)
local BodyMotion = require(script.Parent.BodyMotion)
local config = {
	["send"] = nil,
	["table"] = nil,
	["remove"] = nil,
	["whys"] = nil,
	["insert"] = nil,
	["sort"] = nil,
	["Torso"] = { "Torso", 1 },
	["Head"] = { "Head", 1 },
	["RightArm"] = { "Right Arm", -1 },
	["LeftArm"] = { "Left Arm", -1 },
	["RightLeg"] = { "Right Leg", -1 },
	["LeftLeg"] = { "Left Leg", -1 }
}
return {
	["start"] = function(onProbe) --[[ Line: 113 ]]
		--[[
		Upvalues:
			[1] = RunService
			[2] = Players
			[3] = RemotePoses
			[4] = Body
			[5] = Weapons
			[6] = SwordConfig
			[7] = Geometry
			[8] = config
			[9] = Pose
			[10] = BodyMotion
			[11] = CollectionService
			[12] = ReplicatedStorage
		--]]
		if RunService:IsStudio() then
			local text = "starting"

			local function body() --[[ Line: 118 ]]
				--[[
				Upvalues:
					[1] = Players
					[2] = RemotePoses
					[3] = onProbe
					[4] = Body
					[5] = Weapons
					[6] = SwordConfig
					[7] = Geometry
					[8] = config
					[9] = Pose
					[10] = BodyMotion
					[11] = CollectionService
					[12] = text
					[13] = ReplicatedStorage
					[14] = RunService
				--]]
				local StudioHitProbe = nil
				local localPlayer = Players.LocalPlayer
				local entry = setmetatable({}, { "k" })
				local entryTable = setmetatable({}, { "k" })
				local entryState = {}
				local value = nil
				local value_2 = 0
				local amount = 0
				local value_3 = os.clock()

				local function stamp(param) --[[ Line: 129 ]]
					--[[
					Upvalues:
						[1] = RemotePoses
						[2] = localPlayer
					--]]
					param.T = workspace:GetServerTimeNow()
					param.ViewDelay = RemotePoses.viewDelay()
					local GetNetworkPing, flag = pcall(localPlayer.GetNetworkPing, localPlayer)

					if not GetNetworkPing or (type(flag) ~= "number" or flag ~= flag) then
						flag = nil
					end

					param.Ping = flag
				end

				local function send(flag_2: string, Victim) --[[ Line: 136 ]]
					--[[
					Upvalues:
						[1] = RemotePoses
						[2] = localPlayer
						[3] = entry
						[4] = StudioHitProbe
					--]]
					if flag_2 == "Hit" then
						Victim.T = workspace:GetServerTimeNow()
						Victim.ViewDelay = RemotePoses.viewDelay()
						local GetNetworkPing_2, flag_3 = pcall(localPlayer.GetNetworkPing, localPlayer)

						if not GetNetworkPing_2 or (type(flag_3) ~= "number" or flag_3 ~= flag_3) then
							flag_3 = nil
						end

						Victim.Ping = flag_3
						flag_3 = Victim.Kind == "Wound" and true or Victim.Kind == "Flat"
						GetNetworkPing_2 = entry[Victim.Victim]

						if flag_3 or (GetNetworkPing_2 == nil or (os.clock() - GetNetworkPing_2.Clock > 0.6000000000000001 or GetNetworkPing_2.Kind ~= "Wound" and GetNetworkPing_2.Kind ~= "Flat")) then
							entry[Victim.Victim] = {
								["send"] = nil,
								["Wound"] = nil,
								["Clock"] = os.clock(),
								["Kind"] = Victim.Kind
							}
						end
					end

					if StudioHitProbe then
						StudioHitProbe:FireServer(flag_2, Victim)
					end
				end

				local function touches() --[[ Line: 151 ]]
					--[[
					Upvalues:
						[1] = amount
						[2] = entryState
						[3] = entry
						[4] = onProbe
						[5] = value_3
						[6] = StudioHitProbe
						[7] = localPlayer
						[8] = value
						[9] = Body
						[10] = Weapons
						[11] = value_2
						[12] = SwordConfig
						[13] = entryTable
						[14] = Geometry
						[15] = RemotePoses
					--]]
					local value_4 = os.clock()
					amount = amount + 1

					while entryState[1] and value_4 - entryState[1].Clock >= 0.4 do
						local character = table.remove(entryState, 1)
						local flag_4 = character.Clock - 0.2
						local LookVector = character.Clock + 0.4
						local v_4 = entry[character.Victim]
						local value_5, BladeBase = onProbe.whys(character.Victim)
						local collection = {}

						for index, collection_2 in { value_5, BladeBase } do
							if not collection_2 then
								continue
							end

							for index_2, collection_3 in collection_2 do
								if flag_4 > collection_3 or collection_3 > LookVector then
									continue
								end

								table.insert(collection, index_2)
							end
						end

						table.sort(collection)

						if v_4 and (flag_4 <= v_4.Clock and v_4.Clock <= LookVector) then
							local Kind = v_4.Kind
						else
							LookVector = nil
						end

						character.Hit = LookVector
						character.Reasons = collection
						LookVector = value_4 - value_3
						local v_2 = amount / math.max(LookVector, 0.001) + 0.5
						character.Fps = math.floor(v_2)
						character.Clock = nil

						if not StudioHitProbe then
							continue
						end

						StudioHitProbe:FireServer("Touch", character)
					end

					if value_4 - value_3 > 5 then
						amount = 0
						value_3 = value_4
					end

					local character = localPlayer.Character

					if character then
						local v_4 = character:FindFirstChild("HumanoidRootPart")
					else
						local v_4 = character
					end

					local collection = onProbe.near()

					if character == nil or (v_4 == nil or (not v_4:IsA("BasePart") or #collection == 0)) then
						value = nil
						return
					end

					local LookVector = onProbe.posed()

					if LookVector == nil or LookVector.Sheathed then
						value = nil
						return
					end

					local flag_4 = Body.readCuts(character)
					local BladeBase = Body.solve(LookVector, Body.holding(character, flag_4), Body.bladeLength(character), Weapons.of(character), character:GetAttribute("DrawStyle"))

					if not BladeBase.HasSword then
						value = nil
						return
					end

					LookVector = v_4.CFrame.LookVector
					local cFrame = CFrame.new(v_4.Position)
					local amount_2 = -LookVector.X
					local value_5 = -LookVector.Z
					local position = cFrame * CFrame.fromOrientation(0, math.atan2(amount_2, value_5), 0)
					value_5 = position * Body.hiltEnd(BladeBase.BladeBase, BladeBase.BladeTip)
					local value_6 = position * BladeBase.BladeTip

					if value then
						local value_7 = value_4 - value_2
						amount_2 = (value_6 - value).Magnitude / math.max(value_7, 0.001)
					else
						amount_2 = 0
					end

					value = value_6
					value_2 = value_4

					if amount_2 < SwordConfig.Cuts.WoundSpeed then
						return
					end

					for index_3, collection_4 in collection do
						local value_8 = entryTable[collection_4.Model]

						if value_8 and value_4 - value_8 < 0.6 then
							continue
						end

						for index_4, Half in collection_4.Boxes do
							value_8 = Half.CFrame:PointToObjectSpace(value_5)
							local state_table = Half.CFrame:PointToObjectSpace(value_6)

							if not Geometry.insideLocal(state_table, Half.Half) and (not Geometry.insideLocal(value_8, Half.Half) and Geometry.segmentBoxLocal(value_8, state_table, Half.Half) == nil) then
								continue
							end

							entryTable[BladeBase] = value_4
							state_table = {
								["Ping"] = nil,
								["viewDelay"] = nil,
								["Speed"] = nil,
								["VictimAt"] = nil,
								["Tip"] = nil,
								["MyAt"] = nil,
								["Leashed"] = nil,
								["Root"] = nil,
								["Victim"] = BladeBase,
								["Clock"] = value_4,
								["Limb"] = Half.Limb,
								["Speed"] = amount_2,
								["VictimAt"] = collection_4.Root.Position,
								["Tip"] = value_6,
								["MyAt"] = position.Position,
								["Leashed"] = collection_4.Leashed,
								["T"] = workspace:GetServerTimeNow(),
								["ViewDelay"] = RemotePoses.viewDelay()
							}
							local GetNetworkPing_3, flag_5 = pcall(localPlayer.GetNetworkPing, localPlayer)

							if not GetNetworkPing_3 or (type(flag_5) ~= "number" or flag_5 ~= flag_5) then
								flag_5 = nil
							end

							state_table.Ping = flag_5
							table.insert(entryState, state_table)
							break
						end
					end
				end

				local flag_6 = false
				local collectionTable = {}

				local function bucketOf(param_2: number) --[[ Line: 241 ]]
					return param_2 < 1 and "Still" or (param_2 < 16 and "Walk" or (param_2 < 30 and "Run" or "Dash"))
				end

				local function compare(param_3: userdata, collection_5, param_4: string) --[[ Line: 244 ]]
					--[[
					Upvalues:
						[1] = Body
						[2] = collectionTable
						[3] = config
					--]]
					local entryData = Body.readCuts(param_3)
					local entry_2 = collectionTable[param_4]

					if entry_2 == nil then
						local v_5 = {}
						collectionTable[param_4] = v_5
					end

					for index_5, collection_6 in collection_5 do
						local entry_3 = config[collection_6.Limb]
						local gui

						if entry_3 then
							gui = param_3:FindFirstChild(entry_3[1])
						else
							gui = nil
						end

						if gui == nil or (not gui:IsA("BasePart") or entryData[collection_6.Limb] ~= nil) then
							continue
						end

						local Magnitude = (gui.Position - collection_6.CFrame.Position).Magnitude
						local v_6 = entry_3[2] * gui.Size.Y / 2
						local vector3 = Vector3.new(0, v_6, 0)
						v_6 = entry_3[2] * collection_6.Half.Y
						local vector3_2 = Vector3.new(0, v_6, 0)
						local Magnitude_2 = (gui.CFrame * vector3 - collection_6.CFrame * vector3_2).Magnitude
						vector3 = gui.CFrame.UpVector:Dot(collection_6.CFrame.UpVector)
						gui = math.clamp(vector3, -1, 1)
						local v_7 = math.acos(gui)
						gui = math.deg(v_7)
						local CentreMost = entry_2[collection_6.Limb]

						if CentreMost == nil then
							local stateTableState = {
								["whys"] = 0,
								["sort"] = 0,
								["Reasons"] = 0,
								["math"] = 0,
								["max"] = 0,
								["floor"] = 0,
								["Fps"] = 0
							}
							entry_2[collection_6.Limb] = stateTableState
						end

						CentreMost.N = CentreMost.N + 1
						CentreMost.Centre = CentreMost.Centre + Magnitude
						CentreMost.CentreMost = math.max(CentreMost.CentreMost, Magnitude)
						CentreMost.End = CentreMost.End + Magnitude_2
						CentreMost.EndMost = math.max(CentreMost.EndMost, Magnitude_2)
						CentreMost.Tilt = CentreMost.Tilt + gui
						CentreMost.TiltMost = math.max(CentreMost.TiltMost, gui)
					end
				end

				local function boxes() --[[ Line: 276 ]]
					--[[
					Upvalues:
						[1] = onProbe
						[2] = compare
						[3] = localPlayer
						[4] = Pose
						[5] = Body
						[6] = Weapons
						[7] = BodyMotion
					--]]
					local HumanoidRootPart, MagnitudeTable, v_8

					for index_6, Boxes in onProbe.near() do
						HumanoidRootPart = Boxes.Model:FindFirstChild("HumanoidRootPart")

						if not (HumanoidRootPart and HumanoidRootPart:IsA("BasePart")) then
							continue
						end

						MagnitudeTable = HumanoidRootPart.AssemblyLinearVelocity * Vector3.new(1, 0, 1)
						local v_10 = MagnitudeTable.Magnitude
						compare(Boxes.Model, Boxes.Boxes, v_10 < 1 and "Still" or (v_10 < 16 and "Walk" or (v_10 < 30 and "Run" or "Dash")))
					end

					local v_10 = localPlayer.Character

					if v_10 then
						v_8 = v_10:FindFirstChild("HumanoidRootPart")
					else
						v_8 = v_10
					end

					local Sheathed = onProbe.posed() or Pose.sheathed(false, 0, 0)

					if v_10 and (v_8 and (v_8:IsA("BasePart") and Sheathed)) then
						HumanoidRootPart = Body.readCuts(v_10)
						MagnitudeTable = Body.solve(Sheathed, Body.holding(v_10, HumanoidRootPart), Body.bladeLength(v_10), Weapons.of(v_10), v_10:GetAttribute("DrawStyle"))
						local LookVector_2 = v_8.CFrame.LookVector
						local cFrame_2 = CFrame.new(v_8.Position)
						local value_9 = -LookVector_2.X
						local position_2 = -LookVector_2.Z
						local value_10 = cFrame_2 * CFrame.fromOrientation(0, math.atan2(value_9, position_2), 0)
						position_2 = v_8.AssemblyLinearVelocity * Vector3.new(1, 0, 1)
						v_8 = Body.hitBoxes(CFrame.identity, MagnitudeTable, HumanoidRootPart)
						MagnitudeTable = table.create(#v_8)

						for index_7, HumanoidRootPart_2 in v_8 do
							MagnitudeTable[index_7] = HumanoidRootPart_2.CFrame
						end

						if Body.motionOn() then
							MagnitudeTable = Body.motionBoxes(MagnitudeTable, v_8, BodyMotion.of(v_10))
						end

						for index_8, HumanoidRootPart_3 in v_8 do
							HumanoidRootPart_3.CFrame = value_10 * MagnitudeTable[index_8]
						end

						MagnitudeTable = position_2.Magnitude
						compare(v_10, v_8, "Own " .. (MagnitudeTable < 1 and "Still" or (MagnitudeTable < 16 and "Walk" or (MagnitudeTable < 30 and "Run" or "Dash"))) .. (Sheathed.Sheathed and (Sheathed.Ready and ", held" or ", let go") or ", drawn"))
					end
				end

				local function boxesState() --[[ Line: 310 ]]
					--[[
					Upvalues:
						[1] = collectionTable
					--]]
					local v_11 = {}

					local function round(value_11: number) --[[ Line: 312 ]]
						local value_12 = value_11 * 100 + 0.5
						return math.floor(value_12) / 100
					end

					for index_9, collection_7 in collectionTable do
						local v_12 = {}

						for index_10, collection_8 in collection_7 do
							local stateTableData = {
								["workspace"] = nil,
								["GetServerTimeNow"] = nil,
								["T"] = nil,
								["viewDelay"] = nil,
								["ViewDelay"] = nil,
								["GetNetworkPing"] = nil,
								["pcall"] = nil,
								["N"] = collection_8.N
							}
							local value_13 = collection_8.Centre / collection_8.N * 100 + 0.5
							stateTableData.Centre = math.floor(value_13) / 100
							value_13 = collection_8.CentreMost * 100 + 0.5
							stateTableData.CentreMost = math.floor(value_13) / 100
							value_13 = collection_8.End / collection_8.N * 100 + 0.5
							stateTableData.End = math.floor(value_13) / 100
							value_13 = collection_8.EndMost * 100 + 0.5
							stateTableData.EndMost = math.floor(value_13) / 100
							value_13 = collection_8.Tilt / collection_8.N * 100 + 0.5
							stateTableData.Tilt = math.floor(value_13) / 100
							value_13 = collection_8.TiltMost * 100 + 0.5
							stateTableData.TiltMost = math.floor(value_13) / 100
							v_12[index_10] = stateTableData
						end

						v_11[index_9] = v_12
					end

					return v_11
				end

				local param_5 = nil
				local capturedVar_u_13 = {}

				local function statue() --[[ Line: 336 ]]
					--[[
					Upvalues:
						[1] = param_5
						[2] = localPlayer
						[3] = BodyMotion
						[4] = onProbe
						[5] = Pose
						[6] = Body
						[7] = Weapons
						[8] = CollectionService
						[9] = capturedVar_u_13
					--]]
					local character_2 = localPlayer.Character
					local v_14

					if character_2 then
						v_14 = character_2:FindFirstChild("HumanoidRootPart")
					else
						v_14 = character_2
					end

					if param_5 == nil or (character_2 == nil or (v_14 == nil or not v_14:IsA("BasePart"))) then
						return
					else
						local Body_2 = BodyMotion.of(character_2)
						local Magnitude_3 = (v_14.AssemblyLinearVelocity * Vector3.new(1, 0, 1)).Magnitude
						local flag_7

						if v_1.Kind == "Dash" then
							if Body_2 == nil then
								flag_7 = false
							else
								flag_7 = Body_2.Dash > 0.9
							end
						elseif v_1.Kind == "Run" then
							if Body_2 == nil or (Body_2.Run <= 0.95 or Body_2.Dash >= 0.05) then
								flag_7 = false
							else
								flag_7 = Magnitude_3 > 12
							end
						elseif Magnitude_3 < 0.3 then
							if Body_2 == nil then
								flag_7 = true
							elseif Body_2.Run < 0.02 then
								flag_7 = Body_2.Dash < 0.02
							else
								flag_7 = false
							end
						else
							flag_7 = false
						end

						if flag_7 then
							param_5 = nil
							local Sheathed_2 = onProbe.posed() or Pose.sheathed(false, 0, 0)
							local v_15 = Body.readCuts(character_2)
							local v_16 = Body.solve(Sheathed_2, Body.holding(character_2, v_15), Body.bladeLength(character_2), Weapons.of(character_2), character_2:GetAttribute("DrawStyle"))
							local LookVector_3 = v_14.CFrame.LookVector
							local cFrame_3 = CFrame.new(v_14.Position)
							local value_14 = -LookVector_3.X
							local value_15 = -LookVector_3.Z
							local value_16 = cFrame_3 * CFrame.fromOrientation(0, math.atan2(value_14, value_15), 0)
							local collection_9 = Body.hitBoxes(CFrame.identity, v_16, v_15)
							local v_17 = table.create(#collection_9)

							for index_11, collection_10 in collection_9 do
								v_17[index_11] = collection_10.CFrame
							end

							local v_18 = Body.motionBoxes(v_17, collection_9, Body_2)
							local MovingHitboxPictures_2 = workspace:FindFirstChild("MovingHitboxPictures")

							if MovingHitboxPictures_2 == nil then
								local MovingHitboxPictures = Instance.new("Folder")
								MovingHitboxPictures.Name = "MovingHitboxPictures"
								MovingHitboxPictures.Parent = workspace
							end

							local function stand(value_17: userdata, entityState, color: CFrame, param_6: string) --[[ Line: 374 ]]
								--[[
								Upvalues:
									[1] = character_2
									[2] = value_16
									[3] = CollectionService
									[4] = MovingHitboxPictures_2
									[5] = collection_9
								--]]
								character_2.Archivable = true
								local clonedCharacter = character_2:Clone()
								character_2.Archivable = character_2.Archivable
								local value_18 = value_17 * value_16:Inverse()

								for index_12, entry_4 in CollectionService:GetTags(clonedCharacter) do
									CollectionService:RemoveTag(clonedCharacter, entry_4)
								end

								for index_13, part in clonedCharacter:GetDescendants() do
									for index_14, entry_5 in CollectionService:GetTags(part) do
										CollectionService:RemoveTag(part, entry_5)
									end

									if part:IsA("BasePart") then
										part.Anchored = true
										part.CanCollide = false
										part.CanQuery = false
										part.CanTouch = false
										part.CFrame = value_18 * part.CFrame
									elseif part:IsA("LuaSourceContainer") or (part:IsA("Sound") or (part:IsA("ParticleEmitter") or (part:IsA("Trail") or (part:IsA("Beam") or (part:IsA("BillboardGui") or part:IsA("Highlight")))))) then
										part:Destroy()
									end
								end

								local humanoid = clonedCharacter:FindFirstChildOfClass("Humanoid")

								if humanoid then
									humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
									humanoid.RequiresNeck = false
									humanoid.BreakJointsOnDeath = false
								end

								clonedCharacter.Name = param_6
								clonedCharacter.Parent = MovingHitboxPictures_2

								for index_15, collection_11 in collection_9 do
									local part_2 = Instance.new("Part")
									part_2.Name = param_6 .. " " .. collection_11.Limb
									part_2.Anchored = true
									part_2.CanCollide = false
									part_2.CanQuery = false
									part_2.CanTouch = false
									part_2.CastShadow = false
									part_2.Material = Enum.Material.SmoothPlastic
									part_2.Color = color
									part_2.Transparency = 0.6
									part_2.Size = collection_11.Half * 2
									part_2.CFrame = value_17 * entityState[index_15]
									local SelectionBox = Instance.new("SelectionBox")
									SelectionBox.Adornee = part_2
									SelectionBox.LineThickness = 0.03
									SelectionBox.Color3 = color
									SelectionBox.Parent = part_2
									part_2.Parent = MovingHitboxPictures_2
								end
							end

							stand(v_1.At, v_17, Color3.fromRGB(235, 40, 40), v_1.Name .. " upright")
							stand(v_1.At * CFrame.new(0, 0, -7), v_18, Color3.fromRGB(40, 200, 80), v_1.Name .. " following")
							local stateTableTable = {
								["LookVector"] = nil,
								["number"] = nil,
								["BladeBase"] = nil,
								["Ping"] = nil,
								["Hit"] = nil,
								["BladeTip"] = nil,
								["Magnitude"] = nil,
								["Cuts"] = nil,
								["Name"] = v_1.Name,
								["Kind"] = v_1.Kind,
								["Speed"] = Magnitude_3,
								["Dash"] = not Body_2 and 0 or Body_2.Dash,
								["Run"] = not Body_2 and 0 or Body_2.Run,
								["Body"] = not Body_2 and 0 or Body_2.Body,
								["Sheathed"] = Sheathed_2.Sheathed,
								["Moved"] = v_18 ~= v_17
							}
							table.insert(capturedVar_u_13, stateTableTable)
						end
					end
				end

				local state_table_2 = {
					["Torso"] = true,
					["Head"] = true,
					["Left Arm"] = true,
					["Right Arm"] = true,
					["Left Leg"] = true,
					["Right Leg"] = true
				}

				local function bare(Archivable: userdata, value_19: userdata, color_2: CFrame, param_7: userdata) --[[ Line: 438 ]]
					--[[
					Upvalues:
						[1] = CollectionService
						[2] = state_table_2
					--]]
					Archivable.Archivable = true
					local clonedArchivable = Archivable:Clone()
					Archivable.Archivable = Archivable.Archivable

					for index_16, entry_6 in CollectionService:GetTags(clonedArchivable) do
						CollectionService:RemoveTag(clonedArchivable, entry_6)
					end

					for index_17, part_3 in clonedArchivable:GetDescendants() do
						for index_18, entry_7 in CollectionService:GetTags(part_3) do
							CollectionService:RemoveTag(part_3, entry_7)
						end

						if part_3:IsA("BasePart") then
							part_3.Anchored = true
							part_3.CanCollide = false
							part_3.CanQuery = false
							part_3.CanTouch = false
							part_3.CFrame = value_19 * part_3.CFrame

							if part_3.Parent == clonedArchivable and state_table_2[part_3.Name] then
								part_3.Transparency = 0
								part_3.LocalTransparencyModifier = 0
								part_3.Material = Enum.Material.SmoothPlastic
								part_3.Color = color_2
							else
								part_3.Transparency = 1
							end
						elseif part_3:IsA("Decal") or part_3:IsA("Texture") then
							part_3.Transparency = 1
						elseif part_3:IsA("Shirt") or (part_3:IsA("Pants") or (part_3:IsA("LuaSourceContainer") or (part_3:IsA("Sound") or (part_3:IsA("ParticleEmitter") or (part_3:IsA("Trail") or (part_3:IsA("Beam") or (part_3:IsA("BillboardGui") or part_3:IsA("Highlight")))))))) then
							part_3:Destroy()
						end
					end

					local humanoid_2 = clonedArchivable:FindFirstChildOfClass("Humanoid")

					if humanoid_2 then
						humanoid_2.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
						humanoid_2.RequiresNeck = false
					end

					clonedArchivable.Parent = param_7
				end

				local function boxesNow(DrawStyle: userdata) --[[ Line: 478 ]]
					--[[
					Upvalues:
						[1] = localPlayer
						[2] = RemotePoses
						[3] = Body
						[4] = Weapons
						[5] = BodyMotion
					--]]
					local v_19 = DrawStyle:FindFirstChild("HumanoidRootPart")

					if v_19 == nil or not v_19:IsA("BasePart") then
						return nil
					end

					local v_20 = workspace:GetServerTimeNow()
					local flag_8 = DrawStyle == localPlayer.Character

					if flag_8 then
						local flag_9, cframe = pcall(function() --[[ Line: 488 ]]
							return require(script.Parent.SwordController).getPose()
						end)

						if not flag_9 then
							cframe = nil
						end
					else
						local cframe = RemotePoses.get(DrawStyle, v_20)
					end

					if cframe == nil then
						return nil
					end

					local flag_9 = Body.readCuts(DrawStyle)
					local entry_8 = Body.solve(cframe, Body.holding(DrawStyle, flag_9), Body.bladeLength(DrawStyle), Weapons.of(DrawStyle), DrawStyle:GetAttribute("DrawStyle"))
					local cframe = v_19.CFrame

					if flag_8 then
						v_19 = cframe.LookVector
						local cFrame_4 = CFrame.new(cframe.Position)
						local value_20 = -v_19.X
						local collection_12 = -v_19.Z
						local v_21 = cFrame_4 * CFrame.fromOrientation(0, math.atan2(value_20, collection_12), 0)
					end

					local collection_12 = Body.hitBoxes(CFrame.identity, entry_8, flag_9)
					entry_8 = table.create(#collection_12)

					for index_19, collection_13 in collection_12 do
						entry_8[index_19] = collection_13.CFrame
					end

					if Body.motionOn() then
						flag_9 = BodyMotion.of(DrawStyle)

						if flag_9 and not flag_8 then
							flag_8 = RemotePoses.stride(DrawStyle, v_20)
						else
							flag_8 = nil
						end

						if flag_9 and flag_8 then
							flag_9 = table.clone(flag_9)
							flag_9.Phase = flag_8
						end

						entry_8 = Body.motionBoxes(entry_8, collection_12, flag_9)
					end

					flag_9 = table.create(#collection_12)

					for index_20, collection_14 in collection_12 do
						flag_9[index_20] = {
							["holding"] = nil,
							["Clock"] = nil,
							["bladeLength"] = nil,
							["Limb"] = collection_14.Limb,
							["CFrame"] = cframe * entry_8[index_20],
							["Size"] = collection_14.Half * 2
						}
					end

					return flag_9
				end

				local function snap(Archivable_2: userdata) --[[ Line: 526 ]]
					--[[
					Upvalues:
						[1] = boxesNow
					--]]
					Archivable_2.Archivable = true
					local clonedArchivable_2 = Archivable_2:Clone()
					Archivable_2.Archivable = Archivable_2.Archivable
					local boxesNow_2, v_22 = pcall(boxesNow, Archivable_2)

					if not boxesNow_2 then
						warn("[probe] " .. tostring(v_22))
					end

					local state_table_3 = {
						["number"] = nil,
						["Ping"] = nil,
						["Body"] = clonedArchivable_2
					}

					if not boxesNow_2 then
						v_22 = nil
					end

					state_table_3.Boxes = v_22
					return state_table_3
				end

				local function swingShot(Attacker) --[[ Line: 537 ]]
					--[[
					Upvalues:
						[1] = boxesNow
						[2] = bare
					--]]
					local folder = Instance.new("Folder")
					folder.Name = "Swing " .. tostring(Attacker.Name)
					folder.Parent = workspace
					local cFrame_5 = CFrame.new(Attacker.Offset)
					local StudioHitboxes = workspace:FindFirstChild("StudioHitboxes")
					local Near = Attacker.Near
					local Radius = Attacker.Radius or 9
					local color_3 = Color3.fromRGB(0, 150, 60)
					local color_4 = Color3.fromRGB(235, 110, 0)

					local function plain(size: vector, value_21: userdata, color_5: CFrame, param_8, flag_10: boolean?) --[[ Line: 546 ]]
						--[[
						Upvalues:
							[1] = cFrame_5
							[2] = folder
						--]]
						local part_4 = Instance.new("Part")
						part_4.Anchored = true
						part_4.CanCollide = false
						part_4.CanQuery = false
						part_4.CanTouch = false
						part_4.CastShadow = false
						local partType

						if flag_10 then
							partType = Enum.PartType.Ball
						else
							partType = Enum.PartType.Block
						end

						part_4.Shape = partType
						part_4.Material = param_8
						part_4.Color = color_5
						part_4.Size = size
						part_4.CFrame = cFrame_5 * value_21
						part_4.Parent = folder
					end

					local function cage(value_22: userdata, X: vector, color_6: CFrame) --[[ Line: 556 ]]
						--[[
						Upvalues:
							[1] = cFrame_5
							[2] = folder
						--]]
						for index_21, entry_9 in { -1, 1 } do
							for index_22, entry_10 in { -1, 1 } do
								local v_23 = X.X + 0.09
								local vector3_3 = Vector3.new(v_23, 0.09, 0.09)
								local vector3_4 = value_22 * CFrame.new(0, entry_9 * X.Y / 2, entry_10 * X.Z / 2)
								local part_5 = Instance.new("Part")
								part_5.Anchored = true
								part_5.CanCollide = false
								part_5.CanQuery = false
								part_5.CanTouch = false
								part_5.CastShadow = false
								part_5.Shape = Enum.PartType.Block
								part_5.Material = Enum.Material.SmoothPlastic
								part_5.Color = color_6
								part_5.Size = vector3_3
								part_5.CFrame = cFrame_5 * vector3_4
								part_5.Parent = folder
								local v_24 = X.Y + 0.09
								vector3_4 = Vector3.new(0.09, v_24, 0.09)
								local vector3_5 = value_22 * CFrame.new(entry_9 * X.X / 2, 0, entry_10 * X.Z / 2)
								local part_6 = Instance.new("Part")
								part_6.Anchored = true
								part_6.CanCollide = false
								part_6.CanQuery = false
								part_6.CanTouch = false
								part_6.CastShadow = false
								part_6.Shape = Enum.PartType.Block
								part_6.Material = Enum.Material.SmoothPlastic
								part_6.Color = color_6
								part_6.Size = vector3_4
								part_6.CFrame = cFrame_5 * vector3_5
								part_6.Parent = folder
								local v_25 = X.Z + 0.09
								vector3_5 = Vector3.new(0.09, 0.09, v_25)
								local value_23 = value_22 * CFrame.new(entry_9 * X.X / 2, entry_10 * X.Y / 2, 0)
								local part_7 = Instance.new("Part")
								part_7.Anchored = true
								part_7.CanCollide = false
								part_7.CanQuery = false
								part_7.CanTouch = false
								part_7.CastShadow = false
								part_7.Shape = Enum.PartType.Block
								part_7.Material = Enum.Material.SmoothPlastic
								part_7.Color = color_6
								part_7.Size = vector3_5
								part_7.CFrame = cFrame_5 * value_23
								part_7.Parent = folder
							end
						end
					end

					local function sided(Boxes_2) --[[ Line: 566 ]]
						--[[
						Upvalues:
							[1] = boxesNow
						--]]
						if typeof(Boxes_2) == "Instance" then
							local boxesNow_3, v_26 = pcall(boxesNow, Boxes_2)

							if boxesNow_3 then
								return Boxes_2, v_26
							else
								return Boxes_2, nil
							end
						else
							return Boxes_2.Body, Boxes_2.Boxes
						end
					end

					local v_27 = Attacker.Attacker
					local Boxes_3

					if typeof(v_27) == "Instance" then
						local boxesNow_4
						boxesNow_4, Boxes_3 = pcall(boxesNow, v_27)

						if not boxesNow_4 then
							Boxes_3 = nil
						end
					else
						local Body_3 = v_27.Body
						Boxes_3 = v_27.Boxes
						v_27 = Body_3
					end

					local Defender = Attacker.Defender
					local Boxes_4, v_28

					if typeof(Defender) == "Instance" then
						local boxesNow_5
						boxesNow_5, Boxes_4 = pcall(boxesNow, Defender)

						if boxesNow_5 then
							v_28 = Defender
						else
							v_28 = Defender
							Boxes_4 = nil
						end
					else
						v_28 = Defender.Body
						Boxes_4 = Defender.Boxes
					end

					local collectionState = {}

					if StudioHitboxes then
						for index_23, Name in StudioHitboxes:GetChildren() do
							if not Name:IsA("Part") or Near ~= nil and (Name.Position - Near).Magnitude > Radius then
								continue
							end

							local state_table_4 = {
								["FindFirstChild"] = nil,
								["Fps"] = nil
							}
							state_table_4.Order = tonumber(Name.Name) or (1 / 0)
							state_table_4.Part = Name
							table.insert(collectionState, state_table_4)
						end

						table.sort(collectionState, function(Order, Order_2) --[[ Line: 584 ]]
							return Order.Order < Order_2.Order
						end)
					end

					local collectionData = {}
					local collection_15 = {}
					local collection_16 = {}
					local entry_11 = {}
					local amount_3 = 0

					for index_24, collection_17 in collectionState do
						local color_7 = collection_17.Part.Color

						if color_7.R > 0.95 and (color_7.G > 0.95 and color_7.B > 0.95) then
							local position_3 = v_3.Position
							local flag_11 = string.format("%.1f %.1f %.1f %.1f", position_3.X, position_3.Y, position_3.Z, v_3.Size.Y)

							if not entry_11[flag_11] and amount_3 < 6 then
								entry_11[flag_11] = true
								amount_3 = amount_3 + 1
								cage(v_3.CFrame, v_3.Size, color_3)
							end
						elseif v_3.Shape == Enum.PartType.Ball then
							if color_7.G > 0.9 and color_7.R < 0.3 then
								local state_table_5 = {
									["Half"] = nil,
									["segmentBoxLocal"] = nil,
									["Index"] = #collectionData,
									["At"] = v_3.CFrame
								}
								table.insert(collection_15, state_table_5)
							elseif color_7.R > 0.9 and (color_7.G > 0.45 and color_7.G < 0.65) then
								local state_table_6 = {
									["Half"] = nil,
									["segmentBoxLocal"] = nil,
									["Index"] = #collectionData,
									["At"] = v_3.CFrame
								}
								table.insert(collection_16, state_table_6)
							end
						else
							table.insert(collectionData, v_3)
						end
					end

					local text_2

					if amount_3 == 0 then
						text_2 = Boxes_4 and "device" or "none"

						for index_25, gui_2 in Boxes_4 or {} do
							cage(gui_2.CFrame, gui_2.Size, color_3)
						end
					else
						text_2 = "server"
					end

					for index_26, gui_3 in Boxes_3 or {} do
						cage(gui_3.CFrame, gui_3.Size, color_4)
					end

					local Index = collection_15[1]

					if collection_16[1] and (Index == nil or collection_16[1].Index < Index.Index) then
						Index = collection_16[1]
					end

					local Index_2

					if Index then
						Index_2 = Index.Index
					else
						local v_29 = #collectionData / 2
						Index_2 = math.floor(v_29)
					end

					local flag_12 = Index_2 - (Attacker.Before or 14)
					local value_24 = Index_2 + (Attacker.After or 8)

					for index_27, collection_18 in collectionData do
						if flag_12 > index_27 or index_27 > value_24 then
							continue
						end

						local value_25 = value_25 + 1
						local color_8 = collection_18.Color
						local color_9

						if color_8.R > 0.9 and color_8.B < 0.2 then
							local value_26 = value_26 + 1
							color_9 = Color3.fromRGB(220, 40, 40)
						elseif color_8.B < 0.7 then
							color_9 = Color3.fromRGB(20, 30, 110)
						else
							local value_27 = value_27 + 1
							color_9 = Color3.fromRGB(30, 110, 255)
						end

						local vector3_6 = Vector3.new(0.09, 0.09, collection_18.Size.Z)
						local part_8 = Instance.new("Part")
						part_8.Anchored = true
						part_8.CanCollide = false
						part_8.CanQuery = false
						part_8.CanTouch = false
						part_8.CastShadow = false
						part_8.Shape = Enum.PartType.Block
						part_8.Material = Enum.Material.SmoothPlastic
						part_8.Color = color_9
						part_8.Size = vector3_6
						part_8.CFrame = cFrame_5 * collection_18.CFrame
						part_8.Parent = folder
					end

					for index_28, collection_19 in collection_15 do
						if flag_12 > collection_19.Index or collection_19.Index > value_24 + 1 then
							continue
						end

						local value_28 = value_28 + 1
						local color_10 = Color3.fromRGB(255, 220, 0)
						local part_9 = Instance.new("Part")
						part_9.Anchored = true
						part_9.CanCollide = false
						part_9.CanQuery = false
						part_9.CanTouch = false
						part_9.CastShadow = false
						part_9.Shape = Enum.PartType.Ball
						part_9.Material = Enum.Material.Neon
						part_9.Color = color_10
						part_9.Size = Vector3.new(0.34, 0.34, 0.34)
						part_9.CFrame = cFrame_5 * collection_19.At
						part_9.Parent = folder
					end

					for index_29, collection_20 in collection_16 do
						if flag_12 > collection_20.Index or collection_20.Index > value_24 + 1 then
							continue
						end

						local value_29 = value_29 + 1
						local color_11 = Color3.fromRGB(255, 120, 0)
						local part_10 = Instance.new("Part")
						part_10.Anchored = true
						part_10.CanCollide = false
						part_10.CanQuery = false
						part_10.CanTouch = false
						part_10.CastShadow = false
						part_10.Shape = Enum.PartType.Ball
						part_10.Material = Enum.Material.Neon
						part_10.Color = color_11
						part_10.Size = Vector3.new(0.28, 0.28, 0.28)
						part_10.CFrame = cFrame_5 * collection_20.At
						part_10.Parent = folder
					end

					local function rootOf(param_9: userdata) --[[ Line: 662 ]]
						local HumanoidRootPart_4 = param_9:FindFirstChild("HumanoidRootPart")
						return not (HumanoidRootPart_4 and HumanoidRootPart_4:IsA("BasePart")) and Vector3.new(0, 0, 0) or HumanoidRootPart_4.Position
					end

					local HumanoidRootPart_5 = v_27:FindFirstChild("HumanoidRootPart")
					local position_4 = not (HumanoidRootPart_5 and HumanoidRootPart_5:IsA("BasePart")) and Vector3.new(0, 0, 0) or HumanoidRootPart_5.Position
					local HumanoidRootPart_6 = v_28:FindFirstChild("HumanoidRootPart")
					local position_5 = not (HumanoidRootPart_6 and HumanoidRootPart_6:IsA("BasePart")) and Vector3.new(0, 0, 0) or HumanoidRootPart_6.Position
					bare(v_27, cFrame_5, Color3.fromRGB(90, 110, 160), folder)
					bare(v_28, cFrame_5, Color3.fromRGB(150, 120, 100), folder)
					return {
						["math"] = nil,
						[", held"] = nil,
						[", let go"] = nil,
						[", drawn"] = nil,
						["boxes"] = nil,
						["round"] = nil,
						["boxesState"] = nil,
						["Archivable"] = nil,
						["Clone"] = nil,
						["Inverse"] = nil,
						["GetTags"] = nil,
						["RemoveTag"] = nil,
						["GetDescendants"] = nil,
						["Anchored"] = nil,
						["CanCollide"] = nil,
						["Boxes"] = amount_3,
						["DefenderBoxes"] = text_2,
						["AttackerBoxes"] = Boxes_3 and #Boxes_3 or 0,
						["Steps"] = #collectionData,
						["First"] = Index_2,
						["Kept"] = 0,
						["CanCut"] = 0,
						["CantCut"] = 0,
						["PointsIn"] = #collection_15,
						["Marked"] = 0,
						["CountedInside"] = #collection_16,
						["MarkedCounted"] = 0,
						["Mid"] = cFrame_5 * ((position_4 + position_5) / 2),
						["Way"] = (position_5 - position_4) * Vector3.new(1, 0, 1),
						["Apart"] = (position_5 - position_4).Magnitude
					}
				end

				local StudioHitProbeInput = Instance.new("BindableFunction")
				StudioHitProbeInput.Name = "StudioHitProbeInput"

				local function getText(self, flag_13) --[[ Line: 690 ]]
					--[[
					Upvalues:
						[1] = text
						[2] = param_5
						[3] = capturedVar_u_13
						[4] = snap
						[5] = swingShot
						[6] = flag_6
						[7] = collectionTable
						[8] = boxesState
					--]]
					if self == "Stage" then
						return text
					end

					if self == "Statue" then
						param_5 = flag_13
						return true
					end

					if self == "StatueState" then
						return {
							["T"] = nil,
							["viewDelay"] = nil,
							["Waiting"] = param_5 ~= nil,
							["Made"] = capturedVar_u_13
						}
					end

					if self == "Snap" then
						return snap(flag_13)
					end

					if self == "SwingShot" then
						return swingShot(flag_13)
					end

					if self == "SwingClear" then
						for index_30, Name_2 in workspace:GetChildren() do
							if not Name_2:IsA("Folder") then
								continue
							end

							local v_31 = Name_2.Name

							if string.sub(v_31, 1, 6) == "Swing " then
								Name_2:Destroy()
							end
						end

						return true
					end

					if self ~= "StatueClear" then
						if self == "Boxes" and flag_13 ~= nil then
							flag_6 = flag_13 == true
						elseif self == "BoxesReset" then
							table.clear(collectionTable)
						end

						return boxesState()
					end

					param_5 = nil
					table.clear(capturedVar_u_13)
					local v_31 = workspace:FindFirstChild("MovingHitboxPictures")

					if v_31 then
						v_31:Destroy()
					end

					return true
				end
				StudioHitProbeInput.OnInvoke = getText

				StudioHitProbeInput.Parent = ReplicatedStorage
				RunService.Heartbeat:Connect(function() --[[ Line: 726 ]]
					--[[
					Upvalues:
						[1] = param_5
						[2] = statue
						[3] = flag_6
						[4] = boxes
						[5] = flag_14
						[6] = touches
					--]]
					local v_32, v_33, v_34

					if param_5 then
						v_33, v_34 = pcall(statue)

						if not v_33 then
							warn("[probe] " .. tostring(v_34))
							param_5 = nil
						end
					end

					if flag_6 then
						v_33, v_32 = pcall(boxes)

						if not v_33 then
							warn("[probe] " .. tostring(v_32))
							flag_6 = false
						end
					end

					if flag_14 then
						v_33, v_34 = pcall(touches)

						if not v_33 then
							warn("[probe] " .. tostring(v_34))
							flag_14 = false
						end
					end
				end)

				local function apply() --[[ Line: 749 ]]
					--[[
					Upvalues:
						[1] = flag_14
						[2] = ReplicatedStorage
						[3] = onProbe
						[4] = send
						[5] = value
						[6] = entryState
					--]]
					flag_14 = ReplicatedStorage:GetAttribute("StudioHitProbeOn") == true
					local send_2

					if flag_14 then
						send_2 = send
					else
						send_2 = nil
					end

					onProbe.onProbe(send_2)
					value = nil
					table.clear(entryState)
				end

				text = "waiting for the server\'s remote"
				local StudioHitProbe_2 = ReplicatedStorage:FindFirstChild("StudioHitProbe")

				while StudioHitProbe_2 == nil or not StudioHitProbe_2:IsA("RemoteEvent") do
					task.wait(1)
					StudioHitProbe_2 = ReplicatedStorage:FindFirstChild("StudioHitProbe")
				end

				StudioHitProbe = StudioHitProbe_2
				ReplicatedStorage:GetAttributeChangedSignal("StudioHitProbeOn"):Connect(apply)

				if ReplicatedStorage:GetAttribute("StudioHitProbeOn") == true then
					local flag_14 = true
				else
					local flag_14 = false
				end

				if not false then
					send = nil
				end

				onProbe.onProbe(send)
				value = nil
				table.clear(entryState)
				text = "ready"
			end

			task.spawn(function() --[[ Line: 768 ]]
				--[[
				Upvalues:
					[1] = body
					[2] = text
				--]]
				local body_2, v_35 = xpcall(body, debug.traceback)

				if not body_2 then
					text = "failed: " .. tostring(v_35)
					warn("[probe] " .. tostring(v_35))
				end
			end)
		end
	end
}
