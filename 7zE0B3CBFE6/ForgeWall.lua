-- [[ game.StarterPlayer.StarterPlayerScripts.Client.ForgeWall ]]
-- Decompiled with x2125.xyz
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local ArenaLayout = require(Shared.ArenaLayout)
local Forging = require(Shared.Forging)
local Outfits = require(Shared.Outfits)
local Dress = require(script.Parent.Dress)
local Wood = ArenaLayout.Colors.Wood
local value = CFrame.fromMatrix(Vector3.new(-1.1, 0.35, 0), Vector3.new(0, 1, 0), Vector3.new(1, 0, 0))
local value_2 = CFrame.fromMatrix(Vector3.new(-0.75, -0.35, 0), Vector3.new(0, 1, 0), Vector3.new(-1, -0, -0))
local collection = { -1.7, 1.3 }
local mountTable = {}

local function place(flag: userdata?, value_3: Vector2, param: userdata, flag_2: string?) --[[ Line: 52 ]]
	if flag ~= nil then
		for index, Name in flag:GetChildren() do
			if not Name:IsA("BasePart") or Name.Name == flag_2 then
				continue
			end

			local clonedName = Name:Clone()
			clonedName.Anchored = true
			clonedName.CanCollide = false
			clonedName.CanQuery = false
			clonedName.CanTouch = false
			clonedName.CFrame = value_3 * Name.CFrame
			clonedName.Parent = param
		end
	end
end

local function sayaRests(param_2: userdata, param_3: Vector2) --[[ Line: 72 ]]
	local collectionTable = {}
	local amount = (1 / 0)
	local amount_2 = (-1 / 0)
	local RightVector, size, flag_3, X

	for index_2, gui in param_2:GetChildren() do
		if not gui:IsA("BasePart") or gui.Name ~= "Scabbard" then
			continue
		end

		RightVector = param_3:ToObjectSpace(gui.CFrame)
		size = gui.Size
		X = math.abs(RightVector.RightVector.Y) * size.X
		local valueTable = X + math.abs(RightVector.UpVector.Y) * size.Y
		local value_4 = (valueTable + math.abs(RightVector.LookVector.Y) * size.Z) / 2
		local v_1 = RightVector.Position.Y - value_4
		table.insert(collectionTable, Vector2.new(RightVector.Position.X, v_1))
		amount = math.min(amount, RightVector.Position.X)
		amount_2 = math.max(amount_2, RightVector.Position.X)
	end

	local valueTable = {}

	if #collectionTable == 0 then
		return valueTable
	end

	for index_3, entry in { 0.2, 0.8 } do
		RightVector = amount + (amount_2 - amount) * entry

		for index_4, collection_2 in collectionTable do
			size = collection_2.X - RightVector
			flag_3 = math.abs(size)
			size = X.X - RightVector

			if flag_3 >= math.abs(size) then
				continue
			end

			X = collection_2
		end

		table.insert(valueTable, collectionTable[1])
	end

	return valueTable
end

local function peg(param_4: userdata, value_5: Vector2, value_6: number, value_7: number) --[[ Line: 103 ]]
	--[[
	Upvalues:
		[1] = Wood
	--]]
	local Peg = value_5 * CFrame.new(value_6, value_7 - 0.06, -0.25)
	local position = (Peg * CFrame.new(0, 0, -0.2)).Position
	local position_2 = (Peg * CFrame.new(0, 0, 0.25)).Position
	Peg = Instance.new("Part")
	Peg.Name = "Peg"
	Peg.Shape = Enum.PartType.Cylinder
	Peg.Size = Vector3.new((position_2 - position).Magnitude, 0.12, 0.12)
	Peg.CFrame = CFrame.lookAt((position + position_2) / 2, position_2) * CFrame.Angles(0, (math.pi / 2), 0)
	Peg.Color = Wood
	Peg.Material = Enum.Material.Wood
	Peg.TopSurface = Enum.SurfaceType.Smooth
	Peg.BottomSurface = Enum.SurfaceType.Smooth
	Peg.Anchored = true
	Peg.CanCollide = false
	Peg.CanQuery = false
	Peg.CanTouch = false
	Peg.Parent = param_4
end

local function rowAt(self: vector) --[[ Line: 123 ]]
	--[[
	Upvalues:
		[1] = ArenaLayout
	--]]
	return CFrame.new(ArenaLayout.Forge.Position) * CFrame.lookAt(self, self + Vector3.new(0, 0, 1))
end
mountTable.rowAt = rowAt

local function mount(self_2: userdata, value_8: Vector2, param_5: userdata) --[[ Line: 128 ]]
	--[[
	Upvalues:
		[1] = place
		[2] = value
		[3] = value_2
		[4] = collection
		[5] = peg
		[6] = sayaRests
	--]]
	local model = Instance.new("Model")
	model.Name = self_2.Name
	local Katana = Instance.new("Model")
	Katana.Name = "Katana"
	Katana.Parent = model
	local Saya = Instance.new("Model")
	Saya.Name = "Saya"
	Saya.Parent = model
	place(self_2:FindFirstChild("Katana"), value_8 * value, Katana, "Handle")
	place(self_2:FindFirstChild("Saya"), value_8 * value_2, Saya, nil)

	for index_5, collection_3 in collection do
		peg(model, value_8, collection_3, 0.18)
	end

	for index_6, X_2 in sayaRests(Saya, value_8) do
		peg(model, value_8, X_2.X, X_2.Y)
	end

	model.Parent = param_5
	return model
end
mountTable.mount = mount

local function hang(self_3, param_6: userdata) --[[ Line: 153 ]]
	--[[
	Upvalues:
		[1] = ArenaLayout
		[2] = Outfits
		[3] = Dress
		[4] = peg
	--]]
	local cFrame = CFrame.new(ArenaLayout.Forge.Position)
	local model_2 = Instance.new("Model")
	model_2.Name = self_3.Accessory
	local Head = Instance.new("Part")
	Head.Name = "Head"
	Head.Anchored = true
	Head.CFrame = cFrame
	Head.Parent = model_2
	local AccessoryColourTable = table.clone(Outfits.DEFAULT)
	AccessoryColourTable.Accessory = self_3.Accessory
	AccessoryColourTable.AccessoryColour = self_3.Colour or AccessoryColourTable.AccessoryColour
	local v_2 = Dress.pieces(model_2, AccessoryColourTable)
	AccessoryColourTable = {}

	for index_7, entry_2 in v_2:GetChildren() do
		if not entry_2:IsA("BasePart") then
			continue
		end

		for index_8, entry_3 in entry_2:GetChildren() do
			if not entry_3:IsA("JointInstance") then
				continue
			end

			entry_3:Destroy()
		end

		entry_2.Anchored = true
		entry_2.Massless = false

		if self_3.Paint then
			entry_2.Color = self_3.Paint
		end

		table.insert(AccessoryColourTable, entry_2)
	end

	local value_9 = not AccessoryColourTable[1] and Vector3.new(0, 0, 0) or cFrame * self_3.Centre - AccessoryColourTable[1].Position

	for index_9, AccessoryColour in AccessoryColourTable do
		AccessoryColour.CFrame = AccessoryColour.CFrame + value_9
		AccessoryColour.Parent = model_2
	end

	v_2:Destroy()
	Head:Destroy()

	if self_3.Peg then
		local value_10 = cFrame * Vector3.new(self_3.Centre.X, self_3.Peg, 7.33)
		peg(model_2, CFrame.lookAt(value_10 + Vector3.new(0, 0, -0.35), value_10 + Vector3.new(0, 0, 0.65)), 0, 0)
	end

	model_2.Parent = param_6
	return model_2
end
mountTable.hang = hang

local function start() --[[ Line: 198 ]]
	--[[
	Upvalues:
		[1] = ReplicatedStorage
		[2] = ArenaLayout
		[3] = mountTable
		[4] = Forging
	--]]
	task.spawn(function() --[[ Line: 199 ]]
		--[[
		Upvalues:
			[1] = ReplicatedStorage
			[2] = ArenaLayout
			[3] = mountTable
			[4] = Forging
		--]]
		local KatanaLooks = ReplicatedStorage:WaitForChild("KatanaLooks", 120)

		if KatanaLooks ~= nil then
			local ForgeWall = Instance.new("Model")
			ForgeWall.Name = "ForgeWall"
			ForgeWall.Parent = workspace

			for index_10, entry_4 in ArenaLayout.Forge.WallHats do
				mountTable.hang(entry_4, ForgeWall)
			end

			for index_11, Rank in ArenaLayout.Forge.WallSwords do
				task.spawn(function() --[[ Line: 211 ]]
					--[[
					Upvalues:
						[1] = KatanaLooks
						[2] = Forging
						[3] = Rank
						[4] = mountTable
						[5] = ForgeWall
					--]]
					local flag_4 = KatanaLooks:WaitForChild(Forging.lookKey(Rank.Rank), 120)

					if flag_4 and flag_4:IsA("Model") then
						mountTable.mount(flag_4, mountTable.rowAt(Rank.At), ForgeWall)
					end
				end)
			end
		end
	end)
end
mountTable.start = start

return mountTable
