-- [[ game.StarterPlayer.StarterPlayerScripts.Client.FigureWeapon ]]
-- Decompiled with x2125.xyz
local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local StarterPlayer = game:GetService("StarterPlayer")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Appearance = require(Shared.Appearance)
local Body = require(Shared.Body)
local Christmas = require(Shared.Christmas)
local DrawStyles = require(Shared.DrawStyles)
local Forging = require(Shared.Forging)
local Outfits = require(Shared.Outfits)
local Pose = require(Shared.Pose)
local SwordConfig = require(Shared.SwordConfig)
local Weapons = require(Shared.Weapons)
local HipSwap = require(Shared.HipSwap)
local BodyAnimator = require(script.Parent.BodyAnimator)
local localPlayer = Players.LocalPlayer
local disarmTable = {}
local disarm_2 = nil
local param = false

local function number(param_2: string) --[[ Line: 131 ]]
	--[[
	Upvalues:
		[1] = localPlayer
	--]]
	local v_1 = localPlayer:GetAttribute(param_2)
	return type(v_1) ~= "number" and 0 or v_1
end

local function styleNow() --[[ Line: 138 ]]
	--[[
	Upvalues:
		[1] = ReplicatedStorage
		[2] = DrawStyles
		[3] = localPlayer
	--]]
	return ReplicatedStorage:GetAttribute("EveryoneDual") == true and "Dual" or DrawStyles.clean(localPlayer:GetAttribute("DrawStyle"), localPlayer)
end

local function katanaKey(param_3: string?, param_4: number) --[[ Line: 148 ]]
	--[[
	Upvalues:
		[1] = Outfits
		[2] = Christmas
		[3] = localPlayer
		[4] = Forging
	--]]
	local Weapon = Outfits.sword(param_3)

	if Weapon and (Weapon.Blade and (Weapon.Weapon == nil and not Christmas.hides(Weapon, localPlayer))) then
		return Forging.skinKey(Weapon.Blade, param_4)
	else
		return Forging.lookKey(param_4)
	end
end

local function carried(Sword, flag: string?) --[[ Line: 158 ]]
	--[[
	Upvalues:
		[1] = DrawStyles
		[2] = ReplicatedStorage
		[3] = localPlayer
		[4] = Outfits
		[5] = Christmas
		[6] = Weapons
		[7] = Forging
		[8] = SwordConfig
		[9] = katanaKey
	--]]
	if not (flag and DrawStyles.get(flag)) then
		flag = ReplicatedStorage:GetAttribute("EveryoneDual") == true and "Dual" or DrawStyles.clean(localPlayer:GetAttribute("DrawStyle"), localPlayer)
	end

	local Weapon_2 = DrawStyles.get(flag)

	if Weapon_2 then
		Weapon_2 = Weapon_2.Weapon
	end

	local Key

	if Weapon_2 then
		local ForgeUsing = localPlayer:GetAttribute(Weapon_2 .. "Using")

		if type(ForgeUsing) ~= "number" then
			Key = localPlayer:GetAttribute(Weapon_2 .. "Stage")
			ForgeUsing = type(Key) ~= "number" and 0 or Key
		end

		Key = Outfits.skinFor(Sword, Weapon_2)

		if Key and Christmas.hides(Key, localPlayer) then
			Key = nil
		end

		if Key then
			local ForgeUsing_2 = Weapons.skinKey(Weapon_2, Key.Key, ForgeUsing)
		else
			local ForgeUsing_2 = Weapons.lookKey(Weapon_2, ForgeUsing)
		end

		return Weapon_2, { ForgeUsing_2 }, Weapons.lengthAt(Weapon_2, ForgeUsing), flag
	end

	local ForgeUsing_2 = localPlayer:GetAttribute("ForgeUsing")
	local ForgeUsing = type(ForgeUsing_2) ~= "number" and 0 or ForgeUsing_2
	ForgeUsing_2 = math.floor(ForgeUsing)
	Weapon_2 = math.clamp(ForgeUsing_2, 0, Forging.MaxRank)
	ForgeUsing_2 = SwordConfig.Blade.Length + Forging.upTo(Weapon_2).ExtraLength
	local v_2 = { (katanaKey(Sword.Sword, Weapon_2)) }

	if flag == "Dual" then
		Key = katanaKey(Outfits.secondSword(Sword), Weapon_2)
		table.insert(v_2, Key)
	end

	return Weapons.DEFAULT, v_2, ForgeUsing_2, flag
end

local function setSword(param_5: userdata, flag_2: boolean, flag_3: boolean) --[[ Line: 186 ]]
	--[[
	Upvalues:
		[1] = StarterPlayer
		[2] = Body
		[3] = Pose
		[4] = CollectionService
	--]]
	local HumanoidRootPart = param_5:FindFirstChild("HumanoidRootPart")

	if HumanoidRootPart == nil or not HumanoidRootPart:IsA("BasePart") then
		return
	else
		local v_3 = flag_2 and "2" or ""
		local flag_4 = param_5:FindFirstChild("Katana" .. v_3)
		local v_4 = param_5:FindFirstChild("Saya" .. v_3)

		if flag_3 then
			if flag_4 then
				return
			else
				local v_5 = StarterPlayer:FindFirstChild("StarterCharacter")
				local v_6

				if v_5 then
					v_6 = v_5:FindFirstChild("Katana")
				else
					v_6 = v_5
				end

				if v_5 then
					v_5 = v_5:FindFirstChild("Saya")
				end

				if v_6 and (v_5 and (v_6:IsA("Model") and v_5:IsA("Model"))) then
					local clonedKatana

					if flag_2 then
						clonedKatana = Pose.makeDual(Pose.sheathed(false))
					else
						clonedKatana = Pose.sheathed(false)
					end

					local Second = Body.solve(clonedKatana, "Both")

					if flag_2 then
						Second = Second.Second
					end

					if Second ~= nil then
						clonedKatana = v_6:Clone()
						clonedKatana.Name = "Katana" .. v_3
						v_6 = v_5:Clone()
						v_6.Name = "Saya" .. v_3
						CollectionService:RemoveTag(clonedKatana, "KatanaLook")
						clonedKatana:SetAttribute("Look", nil)

						for model, entry in {
							[clonedKatana] = Second.Grip * Body.HANDLE_OFFSET,
							[v_6] = Second.Saya
						} do
							local PrimaryPart = model.PrimaryPart

							for index, entry_2 in model:GetDescendants() do
								if not entry_2:IsA("BasePart") then
									continue
								end

								entry_2.Anchored = false
								entry_2.CanCollide = false
								entry_2.CanQuery = false
								entry_2.CanTouch = false
								entry_2.Massless = true
							end

							if not PrimaryPart then
								continue
							end

							PrimaryPart.CFrame = HumanoidRootPart.CFrame * entry
							model.Parent = param_5
							local Motor6D = Instance.new("Motor6D")
							Motor6D.Name = (model == clonedKatana and "KatanaGrip" or "SayaGrip") .. v_3
							Motor6D.Part0 = HumanoidRootPart
							Motor6D.Part1 = PrimaryPart
							Motor6D.C0 = entry
							Motor6D.Parent = HumanoidRootPart
						end
					end
				else
					return
				end
			end
		else
			for index_2, entry_3 in {
				flag_4,
				v_4,
				HumanoidRootPart:FindFirstChild("KatanaGrip" .. v_3),
				HumanoidRootPart:FindFirstChild("SayaGrip" .. v_3)
			} do
				if not entry_3 then
					continue
				end

				entry_3:Destroy()
			end

			return
		end
	end
end

local function wear(flag_5: userdata?, flag_6: string) --[[ Line: 247 ]]
	--[[
	Upvalues:
		[1] = CollectionService
	--]]
	if flag_5 ~= nil then
		if flag_5:GetAttribute("Look") ~= flag_6 then
			flag_5:SetAttribute("Look", flag_6)
		end

		CollectionService:AddTag(flag_5, "KatanaLook")
	end
end

local function dressNow(Style) --[[ Line: 258 ]]
	--[[
	Upvalues:
		[1] = carried
		[2] = setSword
		[3] = Weapons
		[4] = DrawStyles
		[5] = CollectionService
	--]]
	local Rig = Style.Rig
	local value, entryTable, value_2, flag_8 = carried(Style.Look, Style.Style)
	setSword(Rig, false, true)
	setSword(Rig, true, entryTable[2] ~= nil)

	if value == Weapons.DEFAULT then
		local v_10 = nil
	else
		local v_10 = value
	end

	Rig:SetAttribute("Weapon", v_10)
	local v_10 = "BladeLength"
	local flag_7 = value_2 - Weapons.get(value).Length

	if math.abs(flag_7) < 0.001 then
		value_2 = nil
	end

	Rig:SetAttribute(v_10, value_2)
	v_10 = "DrawStyle"

	if flag_8 ~= "Dual" and (flag_8 ~= "Iai" and not DrawStyles.oneHanded(flag_8)) then
		flag_8 = nil
	end

	Rig:SetAttribute(v_10, flag_8)
	v_10 = Rig:FindFirstChild("Katana")
	flag_8 = entryTable[1]

	if v_10 ~= nil then
		if v_10:GetAttribute("Look") ~= flag_8 then
			v_10:SetAttribute("Look", flag_8)
		end

		CollectionService:AddTag(v_10, "KatanaLook")
	end

	if entryTable[2] then
		v_10 = Rig:FindFirstChild("Katana2")
		Rig = entryTable[2]

		if v_10 ~= nil then
			if v_10:GetAttribute("Look") ~= Rig then
				v_10:SetAttribute("Look", Rig)
			end

			CollectionService:AddTag(v_10, "KatanaLook")
		end
	end

	Style.Dual = entryTable[2] ~= nil
	Style.Weapon = value
	Style.Keys = entryTable
end

local function holding(Dual) --[[ Line: 281 ]]
	--[[
	Upvalues:
		[1] = Pose
		[2] = param
		[3] = HipSwap
		[4] = Players
	--]]
	local v_11

	if Dual.Hold == "Drawn" then
		v_11 = Pose.rest()
	else
		v_11 = Pose.sheathed(param or Dual.Hold == "Ready", 0, 0)
	end

	if Dual.Dual then
		Pose.makeDual(v_11)
		return v_11
	end

	local flag_9 = HipSwap.released()

	if flag_9 then
		flag_9 = Players.LocalPlayer:GetAttribute(HipSwap.ATTRIBUTE) == "Right"
	end

	v_11.Mirror = flag_9
	return v_11
end

local function body(self: string) --[[ Line: 296 ]]
	--[[
	Upvalues:
		[1] = StarterPlayer
	--]]
	local v_12 = StarterPlayer:FindFirstChild("StarterCharacter")

	if v_12 == nil or not v_12:IsA("Model") then
		return nil
	end

	local clonedHumanoidRootPart = v_12:Clone()
	clonedHumanoidRootPart.Name = self

	for index_3, entry_4 in { "Katana", "Saya" } do
		v_12 = clonedHumanoidRootPart:FindFirstChild(entry_4)

		if not v_12 then
			continue
		end

		v_12:Destroy()
	end

	for index_4, entry_5 in clonedHumanoidRootPart:GetDescendants() do
		if entry_5:IsA("BaseScript") then
			entry_5:Destroy()
		elseif entry_5:IsA("BasePart") then
			entry_5.Anchored = false
			entry_5.CanCollide = false
			entry_5.CanQuery = false
			entry_5.CanTouch = false
		end
	end

	v_12 = clonedHumanoidRootPart:FindFirstChild("HumanoidRootPart")

	if v_12 == nil or not v_12:IsA("BasePart") then
		clonedHumanoidRootPart:Destroy()
		return nil
	end

	v_12.Anchored = true

	for index_5, entry_6 in {
		"KatanaGrip",
		"SayaGrip",
		"KatanaGrip2",
		"SayaGrip2"
	} do
		local humanoid = v_12:FindFirstChild(entry_6)

		if not humanoid then
			continue
		end

		humanoid:Destroy()
	end

	local humanoid = clonedHumanoidRootPart:FindFirstChildOfClass("Humanoid")

	if humanoid then
		humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
		humanoid.EvaluateStateMachine = false
	end

	return clonedHumanoidRootPart
end
disarmTable.body = body

local function paint(self_2: userdata, collection) --[[ Line: 347 ]]
	--[[
	Upvalues:
		[1] = Appearance
	--]]
	for index_6, collection_2 in collection do
		local flag_10 = self_2:FindFirstChild(index_6)
		local flag_11 = Appearance.colour(collection_2)

		if not (flag_10 and (flag_10:IsA("BasePart") and flag_11)) then
			continue
		end

		flag_10.Color = flag_11
	end
end
disarmTable.paint = paint

local function new(self_3: userdata, param_6, param_7: boolean?) --[[ Line: 360 ]]
	--[[
	Upvalues:
		[1] = Weapons
		[2] = holding
		[3] = dressNow
		[4] = BodyAnimator
		[5] = DrawStyles
		[6] = localPlayer
		[7] = ReplicatedStorage
		[8] = param
	--]]
	local config = {
		nil,
		["GetAttribute"] = nil,
		["type"] = nil,
		["number"] = false,
		["Dual"] = nil,
		["clean"] = nil,
		["DrawStyle"] = nil,
		["Rig"] = self_3,
		["Look"] = table.clone(param_6),
		["Turned"] = param_7 == true,
		["Weapon"] = Weapons.DEFAULT,
		["Keys"] = {},
		["Connections"] = {}
	}
	local flag_12 = false

	local function pose() --[[ Line: 363 ]]
		--[[
		Upvalues:
			[1] = holding
			[2] = config
		--]]
		return holding(config)
	end

	local function dress() --[[ Line: 366 ]]
		--[[
		Upvalues:
			[1] = flag_12
			[2] = dressNow
			[3] = config
		--]]
		if not flag_12 then
			dressNow(config)
		end
	end

	local function remove() --[[ Line: 371 ]]
		--[[
		Upvalues:
			[1] = flag_12
			[2] = BodyAnimator
			[3] = self_3
			[4] = config
		--]]
		if not flag_12 then
			flag_12 = true
			BodyAnimator.removeFigure(self_3)

			for index_7, entry_7 in config.Connections do
				entry_7:Disconnect()
			end

			table.clear(config.Connections)
		end
	end

	dressNow(config)
	BodyAnimator.addFigure(self_3, pose, config.Turned)
	local collectionTable = {
		"DrawStyle",
		"ForgeUsing",
		"TachiStage",
		"TachiUsing",
		"Owned"
	}

	for index_8, Pass in DrawStyles.STYLES do
		if not Pass.Pass then
			continue
		end

		table.insert(collectionTable, Pass.Pass)
	end

	for index_9, collection_3 in collectionTable do
		local v_13 = localPlayer:GetAttributeChangedSignal(collection_3)
		table.insert(config.Connections, v_13:Connect(dress))
	end

	local EveryoneDual = ReplicatedStorage:GetAttributeChangedSignal("EveryoneDual")
	table.insert(config.Connections, EveryoneDual:Connect(dress))
	table.insert(config.Connections, self_3.Destroying:Connect(remove))
	return {
		nil,
		["Length"] = nil,
		["upTo"] = nil,
		["ExtraLength"] = nil,
		["Sword"] = nil,
		["secondSword"] = nil,
		["table"] = nil,
		["Rig"] = self_3,
		["show"] = function(param_8) --[[ Line: 400 ]]
			--[[
			Upvalues:
				[1] = config
				[2] = flag_12
				[3] = dressNow
			--]]
			config.Look = table.clone(param_8)

			if not flag_12 then
				dressNow(config)
			end
		end,
		["carry"] = function(flag_13: string?) --[[ Line: 405 ]]
			--[[
			Upvalues:
				[1] = config
				[2] = flag_12
				[3] = dressNow
			--]]
			if config.Style ~= flag_13 then
				config.Style = flag_13

				if not flag_12 then
					dressNow(config)
				end
			end
		end,
		["hold"] = function(param_9: string?) --[[ Line: 412 ]]
			--[[
			Upvalues:
				[1] = config
			--]]
			config.Hold = param_9
		end,
		["posed"] = function(flag_14: boolean) --[[ Line: 417 ]]
			--[[
			Upvalues:
				[1] = flag_12
				[2] = BodyAnimator
				[3] = self_3
				[4] = pose
				[5] = config
			--]]
			if flag_12 then
				return
			elseif flag_14 then
				BodyAnimator.addFigure(self_3, pose, config.Turned)
			else
				BodyAnimator.removeFigure(self_3)
			end
		end,
		["state"] = function() --[[ Line: 428 ]]
			--[[
			Upvalues:
				[1] = flag_12
				[2] = config
				[3] = param
			--]]
			return {
				nil,
				["GetAttribute"] = nil,
				["type"] = nil,
				["number"] = nil,
				["EveryoneDual"] = nil,
				["Dual"] = nil,
				["clean"] = nil,
				["Armed"] = not flag_12,
				["Weapon"] = config.Weapon,
				["Keys"] = config.Keys,
				["Dual"] = config.Dual,
				["Style"] = config.Style,
				["Hold"] = config.Hold,
				["Ready"] = param
			}
		end,
		["remove"] = remove
	}
end
disarmTable.new = new

local function arm(self_4: userdata, param_10) --[[ Line: 436 ]]
	--[[
	Upvalues:
		[1] = disarmTable
		[2] = disarm_2
	--]]
	disarmTable.disarm()
	disarm_2 = disarmTable.new(self_4, param_10)
end
disarmTable.arm = arm

local function show(self_5) --[[ Line: 442 ]]
	--[[
	Upvalues:
		[1] = disarm_2
	--]]
	if disarm_2 then
		disarm_2.show(self_5)
	end
end
disarmTable.show = show

local function disarm() --[[ Line: 449 ]]
	--[[
	Upvalues:
		[1] = disarm_2
	--]]
	local remove_2 = disarm_2
	disarm_2 = nil

	if remove_2 then
		remove_2.remove()
	end
end
disarmTable.disarm = disarm

local function state() --[[ Line: 458 ]]
	--[[
	Upvalues:
		[1] = disarm_2
		[2] = param
	--]]
	local state_2 = disarm_2
	return not state_2 and {
		["GetAttribute"] = false,
		["number"] = nil,
		["Ready"] = param
	} or state_2.state()
end
disarmTable.state = state

local function setReady(self_6: boolean) --[[ Line: 463 ]]
	--[[
	Upvalues:
		[1] = param
	--]]
	param = self_6
end
disarmTable.setReady = setReady

local function setPosed(self_7: boolean) --[[ Line: 470 ]]
	--[[
	Upvalues:
		[1] = disarm_2
	--]]
	if disarm_2 then
		disarm_2.posed(self_7)
	end
end
disarmTable.setPosed = setPosed

return disarmTable
