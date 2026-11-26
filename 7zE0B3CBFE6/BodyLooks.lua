-- [[ game.StarterPlayer.StarterPlayerScripts.Client.BodyLooks ]]
-- Decompiled with x2125.xyz
local CollectionService = game:GetService("CollectionService")
local HttpService = game:GetService("HttpService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Body = require(Shared.Body)
local Forging = require(Shared.Forging)
local Outfits = require(Shared.Outfits)
local Weapons = require(Shared.Weapons)
local HipSwap = require(Shared.HipSwap)
local Shamisen = require(Shared.Shamisen)
local Dress = require(script.Parent.Dress)
local state_table = {
	["copyInto"] = "Right Arm",
	["GetAttribute"] = "Left Arm",
	["number"] = "Right Leg",
	["clock"] = "Left Leg",
	["task"] = "Torso"
}
local copyLookTable = {}
local entry = {}
local entryTable = {}

local function copyInto(param: userdata, param_2: string, flag: boolean, param_3: userdata, delta: userdata, param_4) --[[ Line: 121 ]]
	local position = param:FindFirstChild(param_2)

	if position ~= nil and position:IsA("BasePart") then
		local value = delta.CFrame * position.CFrame:Inverse()

		for index, position_2 in param:GetChildren() do
			if not position_2:IsA("BasePart") or flag and position_2 == position then
				continue
			end

			local clonedPosition = position_2:Clone()
			clonedPosition.Anchored = false
			clonedPosition.Massless = true
			clonedPosition.CanCollide = false
			clonedPosition.CanQuery = false
			clonedPosition.CanTouch = false
			clonedPosition.CFrame = value * position_2.CFrame
			clonedPosition.Parent = param_3
			local WeldConstraint = Instance.new("WeldConstraint")
			WeldConstraint.Part0 = delta
			WeldConstraint.Part1 = clonedPosition
			WeldConstraint.Parent = clonedPosition
			table.insert(param_4, clonedPosition)
		end
	end
end

local function whole(self: userdata, flag_2: number) --[[ Line: 153 ]]
	local Pieces = self:GetAttribute("Pieces")

	if type(Pieces) ~= "number" then
		return true
	end

	local value_2 = os.clock()

	while #self:GetDescendants() < Pieces do
		if flag_2 < os.clock() - value_2 or self.Parent == nil then
			return false
		end

		task.wait(0.05)
	end

	return true
end
copyLookTable.whole = whole

local function copyLook(self_2: userdata, param_5: userdata, param_6: userdata, flag_3: userdata?, flag_4: userdata?) --[[ Line: 172 ]]
	--[[
	Upvalues:
		[1] = copyInto
	--]]
	local v_1 = {}
	local Katana = self_2:FindFirstChild("Katana")
	local Saya = self_2:FindFirstChild("Saya")

	if Katana and Katana:IsA("Model") then
		copyInto(Katana, "Handle", true, param_5, param_6, v_1)
	end

	if Saya and (Saya:IsA("Model") and (flag_3 and flag_4)) then
		copyInto(Saya, "Koiguchi", false, flag_3, flag_4, v_1)
	end

	return v_1
end
copyLookTable.copyLook = copyLook

local entryState = {}

local function hangCords(param_7: userdata, param_8: userdata, delta_2: userdata, param_9) --[[ Line: 195 ]]
	--[[
	Upvalues:
		[1] = Body
		[2] = Weapons
		[3] = HipSwap
		[4] = entryState
	--]]
	local v_2 = param_7:FindFirstChild("Saya")
	local Torso = param_8:FindFirstChild("Torso")

	if v_2 ~= nil and (Torso ~= nil and Torso:IsA("BasePart")) then
		local CordColour = v_2:GetAttribute("CordColour")
		local value_3 = Body.wornSaya(Weapons.get(v_2:GetAttribute("Weapon")).Key)

		for index_2, entry_2 in table.clone(param_9) do
			v_2 = entry_2:FindFirstChild("Obitori")

			if not (entry_2:IsA("BasePart") and (v_2 and v_2:IsA("Attachment"))) then
				continue
			end

			local Z = value_3 * delta_2.CFrame:PointToObjectSpace(v_2.WorldPosition)
			local v_3 = math.clamp(Z.Z, -0.45, 0.45)
			local vector3 = Vector3.new(-1, -0.95, v_3)
			local flag_5 = HipSwap.mirrored(param_8)
			local ObitoriBelt = Instance.new("Attachment")
			ObitoriBelt.Name = "ObitoriBelt"

			if flag_5 then
				local v_6 = Vector3.new(1, -0.95, v_3)
			else
				local v_6 = vector3
			end

			ObitoriBelt.Position = v_6
			ObitoriBelt.Parent = Torso
			local v_6 = Instance.new("Beam")
			v_6.Name = "ObitoriCord"
			v_6.Attachment0 = v_2
			v_6.Attachment1 = ObitoriBelt
			v_6.Width0 = 0.045
			v_6.Width1 = 0.045
			v_6.FaceCamera = true
			v_6.Segments = 1
			v_6.LightEmission = 0
			v_6.LightInfluence = 1

			if typeof(CordColour) == "Color3" then
				local v_8 = CordColour
			else
				local v_8 = Color3.new(0.3, 0.25, 0.2)
			end

			v_6.Color = ColorSequence.new(v_8)
			v_6.Enabled = false
			v_6.Transparency = NumberSequence.new(1)
			v_6.Parent = entry_2
			table.insert(param_9, ObitoriBelt)
			table.insert(param_9, v_6)
			local stateTableState = {
				["Koiguchi"] = nil,
				["FaceCamera"] = nil,
				["Segments"] = nil,
				["LightEmission"] = nil,
				["LightInfluence"] = nil,
				["BasePart"] = nil,
				["ColorSequence"] = 0,
				["Color3"] = nil,
				["table"] = nil,
				["Color"] = nil,
				["Beam"] = v_6,
				["From"] = v_2,
				["To"] = ObitoriBelt,
				["Length"] = (Z - vector3).Magnitude,
				["Ring"] = entry_2,
				["Torso"] = Torso,
				["Body"] = param_8,
				["Z"] = v_3,
				["Mirrored"] = flag_5
			}
			table.insert(entryState, stateTableState)
		end
	end
end

local function updateCords() --[[ Line: 248 ]]
	--[[
	Upvalues:
		[1] = entryState
		[2] = HipSwap
	--]]
	for index_3 = #entryState, 1, -1 do
		local Mirrored = entryState[index_3]

		if Mirrored.Beam.Parent == nil or Mirrored.To.Parent == nil then
			table.remove(entryState, index_3)
		else
			local flag_6 = HipSwap.mirrored(Mirrored.Body)

			if flag_6 ~= Mirrored.Mirrored then
				Mirrored.Mirrored = flag_6
				local To = Mirrored.To
				To.Position = Vector3.new(flag_6 and 1 or -1, -0.95, Mirrored.Z)
			end

			local value_4 = ((Mirrored.From.WorldPosition - Mirrored.To.WorldPosition).Magnitude - Mirrored.Length - 0.12) / 0.33
			local To = 1 - math.clamp(value_4, 0, 1)
			local To_2 = (Mirrored.Ring.LocalTransparencyModifier > 0.5 or (Mirrored.Ring.Transparency > 0.5 or Mirrored.Torso.LocalTransparencyModifier > 0.5)) and 0 or To
			To = To_2 - Mirrored.Shown

			if math.abs(To) > 0.02 or To_2 ~= Mirrored.Shown and (To_2 == 0 or To_2 == 1) then
				Mirrored.Shown = To_2
				Mirrored.Beam.Enabled = To_2 > 0
				Mirrored.Beam.Transparency = NumberSequence.new(1 - To_2)
			end
		end
	end
end

local function clearSword(Pieces_2) --[[ Line: 275 ]]
	for index_4, entry_3 in Pieces_2.Pieces do
		entry_3:Destroy()
	end

	table.clear(Pieces_2.Pieces)
	Pieces_2.Built = nil
end

local function buildSword(Parent: userdata) --[[ Line: 283 ]]
	--[[
	Upvalues:
		[1] = entry
		[2] = ReplicatedStorage
		[3] = copyLookTable
		[4] = hangCords
	--]]
	local Pieces_3 = entry[Parent]
	local Look = Parent:GetAttribute("Look")

	if Pieces_3 ~= nil and (type(Look) == "string" and Pieces_3.Built ~= Look) then
		Pieces_3.Key = Look
		task.spawn(function() --[[ Line: 290 ]]
			--[[
			Upvalues:
				[1] = ReplicatedStorage
				[2] = Look
				[3] = copyLookTable
				[4] = entry
				[5] = Parent
				[6] = Pieces_3
				[7] = hangCords
			--]]
			local KatanaLooks = ReplicatedStorage:WaitForChild("KatanaLooks", 30)

			if KatanaLooks then
				KatanaLooks = KatanaLooks:WaitForChild(Look, 30)
			end

			if KatanaLooks then
				copyLookTable.whole(KatanaLooks, 30)
			end

			if KatanaLooks == nil or (entry[Parent] ~= Pieces_3 or (Parent:GetAttribute("Look") ~= Look or Pieces_3.Built == Look)) then
				return
			else
				local Handle = Parent:WaitForChild("Handle", 30)
				local Parent_2 = Parent.Parent
				local Parent_3

				if Parent_2 then
					Parent_3 = Parent_2:FindFirstChild(Parent.Name == "Katana2" and "Saya2" or "Saya")
				else
					Parent_3 = Parent_2
				end

				local v_9

				if Parent_3 then
					v_9 = Parent_3:FindFirstChild("Koiguchi")
				else
					v_9 = Parent_3
				end

				if entry[Parent] == Pieces_3 and (Parent:GetAttribute("Look") == Look and Pieces_3.Built ~= Look) then
					if Handle ~= nil and Handle:IsA("BasePart") then
						local Pieces_4 = Pieces_3

						for index_5, entry_4 in Pieces_4.Pieces do
							entry_4:Destroy()
						end

						table.clear(Pieces_4.Pieces)
						Pieces_4.Built = nil
						Pieces_4 = Pieces_3
						local Koiguchi

						if v_9 and v_9:IsA("BasePart") then
							Koiguchi = v_9
						else
							Koiguchi = nil
						end

						Pieces_4.Pieces = copyLookTable.copyLook(KatanaLooks, Parent, Handle, Parent_3, Koiguchi)

						if Parent_2 and (v_9 and (v_9:IsA("BasePart") and Parent.Name == "Katana")) then
							hangCords(KatanaLooks, Parent_2, v_9, Pieces_3.Pieces)
						end

						Pieces_3.Built = Look
					end
				else
					return
				end
			end
		end)
	end
end

local function watchSword(flag_7: userdata) --[[ Line: 319 ]]
	--[[
	Upvalues:
		[1] = entry
		[2] = buildSword
	--]]
	if not entry[flag_7] then
		local config = {
			nil,
			["BasePart"] = nil,
			["IsA"] = nil,
			["CFrame"] = nil,
			["Pieces"] = {}
		}
		entry[flag_7] = config
		config.Connection = flag_7:GetAttributeChangedSignal("Look"):Connect(function() --[[ Line: 325 ]]
			--[[
			Upvalues:
				[1] = buildSword
				[2] = flag_7
			--]]
			buildSword(flag_7)
		end)
		buildSword(flag_7)
	end
end

local function forgetSword(param_10: userdata) --[[ Line: 331 ]]
	--[[
	Upvalues:
		[1] = entry
	--]]
	local Connection = entry[param_10]

	if Connection ~= nil then
		entry[param_10] = nil

		if Connection.Connection then
			Connection.Connection:Disconnect()
		end

		for index_6, entry_5 in Connection.Pieces do
			entry_5:Destroy()
		end

		table.clear(Connection.Pieces)
		Connection.Built = nil
	end
end

local function hideOn(param_11: userdata, flag_8: string) --[[ Line: 344 ]]
	for index_7, entry_6 in param_11:GetChildren() do
		if not entry_6:IsA("BasePart") or entry_6:GetAttribute("On") ~= flag_8 then
			continue
		end

		entry_6.Transparency = 1

		for index_8, entry_7 in entry_6:GetDescendants() do
			if not entry_7:IsA("ParticleEmitter") then
				continue
			end

			entry_7.Enabled = false
		end
	end
end

local function moveTo(param_12: userdata, param_13: string, position_3: userdata) --[[ Line: 359 ]]
	for index_9, position_4 in param_12:GetChildren() do
		local flag_9 = position_4:IsA("BasePart") and (position_4:GetAttribute("On") == param_13 and position_4:FindFirstChildOfClass("Weld"))

		if not flag_9 then
			continue
		end

		flag_9.Part0 = position_3
		flag_9.C0 = position_3.CFrame:ToObjectSpace(position_4.CFrame)
		flag_9.C1 = CFrame.identity
	end
end

local function dressBody(flag_10: userdata) --[[ Line: 372 ]]
	--[[
	Upvalues:
		[1] = entryTable
		[2] = HttpService
		[3] = Shamisen
		[4] = Outfits
		[5] = Dress
		[6] = state_table
		[7] = hideOn
		[8] = moveTo
	--]]
	local folder = entryTable[flag_10]

	if folder == nil or not flag_10:IsA("Model") then
		return
	else
		local v_10 = flag_10:GetAttribute("OutfitLook")
		local OutfitLook = type(v_10) ~= "string" and "" or v_10
		local HeadTop
		v_10, HeadTop = pcall(HttpService.JSONDecode, HttpService, OutfitLook)

		if folder.Folder then
			folder.Folder:Destroy()
			folder.Folder = nil
		end

		if v_10 and type(HeadTop) == "table" then
			if flag_10:GetAttribute(Shamisen.PLAYING) == true then
				HeadTop.Back = "None"
			end

			folder.Missing = false

			for index_10, Piece in Outfits.pieces(HeadTop) do
				if flag_10:FindFirstChild(Piece.Piece.Part) ~= nil then
					continue
				end

				folder.Missing = true
			end

			v_10 = Dress.pieces(flag_10, HeadTop)
			v_10.Name = "Outfit"

			for index_11, state_table_2 in state_table do
				HeadTop = flag_10:FindFirstChild(state_table_2)

				if flag_10:GetAttribute(index_11) == nil and (not HeadTop or (not HeadTop:IsA("BasePart") or HeadTop.Transparency < 1)) then
					continue
				end

				hideOn(v_10, state_table_2)
			end

			HeadTop = flag_10:FindFirstChild("HeadTop")

			if HeadTop and HeadTop:IsA("BasePart") then
				moveTo(v_10, "Head", HeadTop)
			end

			v_10.Parent = flag_10
			folder.Folder = v_10
		end
	end
end

local function watchOutfit(AttributeChanged: userdata) --[[ Line: 412 ]]
	--[[
	Upvalues:
		[1] = entryTable
		[2] = Shamisen
		[3] = dressBody
		[4] = state_table
		[5] = hideOn
		[6] = moveTo
	--]]
	if not entryTable[AttributeChanged] then
		local configTable = {
			nil,
			["BasePart"] = nil,
			["IsA"] = false,
			["Connections"] = {}
		}
		entryTable[AttributeChanged] = configTable

		local function AttributeChangedCallback(flag_11: string) --[[ Line: 418 ]]
			--[[
			Upvalues:
				[1] = Shamisen
				[2] = dressBody
				[3] = AttributeChanged
				[4] = state_table
				[5] = configTable
				[6] = hideOn
			--]]
			if flag_11 == "OutfitLook" or flag_11 == Shamisen.PLAYING then
				dressBody(AttributeChanged)
			elseif state_table[flag_11] and configTable.Folder then
				if AttributeChanged:GetAttribute(flag_11) ~= nil then
					hideOn(configTable.Folder, state_table[flag_11])
					return
				end

				dressBody(AttributeChanged)
			end
		end

		table.insert(configTable.Connections, AttributeChanged.AttributeChanged:Connect(AttributeChangedCallback))

		local function ChildAddedCallback(Name: userdata) --[[ Line: 429 ]]
			--[[
			Upvalues:
				[1] = configTable
				[2] = moveTo
				[3] = dressBody
				[4] = AttributeChanged
			--]]
			if Name.Name == "HeadTop" and (Name:IsA("BasePart") and configTable.Folder) then
				moveTo(configTable.Folder, "Head", Name)
			elseif configTable.Missing and Name:IsA("BasePart") then
				dressBody(AttributeChanged)
			end
		end

		table.insert(configTable.Connections, AttributeChanged.ChildAdded:Connect(ChildAddedCallback))
		dressBody(AttributeChanged)
	end
end

local function forgetOutfit(param_14: userdata) --[[ Line: 439 ]]
	--[[
	Upvalues:
		[1] = entryTable
	--]]
	local Connections = entryTable[param_14]

	if Connections ~= nil then
		entryTable[param_14] = nil

		for index_12, entry_8 in Connections.Connections do
			entry_8:Disconnect()
		end

		if Connections.Folder then
			Connections.Folder:Destroy()
		end
	end
end

local function untag(self_3: userdata) --[[ Line: 456 ]]
	--[[
	Upvalues:
		[1] = CollectionService
	--]]
	CollectionService:RemoveTag(self_3, "KatanaLook")

	for index_13, entry_9 in self_3:GetDescendants() do
		if not CollectionService:HasTag(entry_9, "KatanaLook") then
			continue
		end

		CollectionService:RemoveTag(entry_9, "KatanaLook")
	end
end
copyLookTable.untag = untag

local function waitForSword(self_4: userdata, param_15: number, flag_12: number?) --[[ Line: 469 ]]
	--[[
	Upvalues:
		[1] = entry
		[2] = Forging
	--]]
	local value_5 = os.clock()

	while os.clock() - value_5 < param_15 do
		local Built = entry[self_4]
		local Look_2 = self_4:GetAttribute("Look")

		if Built and (type(Look_2) == "string" and (Built.Built == Look_2 and (flag_12 == nil or Forging.keyFits(Look_2, flag_12)))) then
			return
		end

		task.wait(0.05)
	end
end
copyLookTable.waitForSword = waitForSword

local function start() --[[ Line: 481 ]]
	--[[
	Upvalues:
		[1] = RunService
		[2] = updateCords
		[3] = CollectionService
		[4] = watchSword
		[5] = forgetSword
		[6] = watchOutfit
		[7] = forgetOutfit
	--]]
	RunService.Heartbeat:Connect(updateCords)
	CollectionService:GetInstanceAddedSignal("KatanaLook"):Connect(watchSword)
	CollectionService:GetInstanceRemovedSignal("KatanaLook"):Connect(forgetSword)

	for index_14, entry_10 in CollectionService:GetTagged("KatanaLook") do
		watchSword(entry_10)
	end

	CollectionService:GetInstanceAddedSignal("Outfitted"):Connect(watchOutfit)
	CollectionService:GetInstanceRemovedSignal("Outfitted"):Connect(forgetOutfit)

	for index_15, entry_11 in CollectionService:GetTagged("Outfitted") do
		watchOutfit(entry_11)
	end
end
copyLookTable.start = start

return copyLookTable
