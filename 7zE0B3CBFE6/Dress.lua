-- [[ game.StarterPlayer.StarterPlayerScripts.Client.Dress ]]
-- Decompiled with x2125.xyz
local Shared = game:GetService("ReplicatedStorage"):WaitForChild("Shared")
local Outfits = require(Shared.Outfits)
local piecesTable = {}
local state_table = {
	["Instance"] = nil,
	["new"] = nil,
	["Cylinder"] = Enum.PartType.Cylinder,
	["Ball"] = Enum.PartType.Ball
}

local function clothe(param: userdata, Outfit) --[[ Line: 33 ]]
	--[[
	Upvalues:
		[1] = Outfits
	--]]
	for index, entry in param:GetChildren() do
		if not ((entry:IsA("Shirt") or entry:IsA("Pants")) and entry:GetAttribute("Outfit")) then
			continue
		end

		entry:Destroy()
	end

	local Pants = Outfits.outfit(Outfit.Outfit)
	local v_1

	if Pants and Pants.Shirt then
		v_1 = Instance.new("Shirt")
		v_1.ShirtTemplate = Pants.Shirt
		v_1:SetAttribute("Outfit", true)
		v_1.Parent = param
	end

	if Pants and Pants.Pants then
		v_1 = Instance.new("Pants")
		v_1.PantsTemplate = Pants.Pants
		v_1:SetAttribute("Outfit", true)
		v_1.Parent = param
	end
end

local function wearFace(param_2: userdata, param_3) --[[ Line: 56 ]]
	--[[
	Upvalues:
		[1] = Outfits
	--]]
	local v_2 = param_2:FindFirstChild("Head")

	if v_2 then
		v_2 = v_2:FindFirstChild("face")
	end

	if v_2 and v_2:IsA("Decal") then
		v_2.Texture = Outfits.faceTexture(param_3)
	end
end

local function pieces(self: userdata, param_4) --[[ Line: 64 ]]
	--[[
	Upvalues:
		[1] = Outfits
		[2] = state_table
	--]]
	local Outfit_2 = Instance.new("Folder")
	Outfit_2.Name = "Outfit"

	for index_2, Piece in Outfits.pieces(param_4) do
		local Piece_2 = Piece.Piece
		local position = self:FindFirstChild(Piece_2.Part)

		if position == nil or not position:IsA("BasePart") then
			continue
		end

		local v_3, v_4

		if Piece_2.Shape == "Shamisen" then
			v_3 = require(script.Parent.ShamisenLook).copy()
			local PrimaryPart = v_3.PrimaryPart

			if PrimaryPart then
				PrimaryPart.CFrame = position.CFrame * Piece_2.At
				v_4 = Instance.new("Weld")
				v_4.Name = "ShamisenBack"
				v_4.Part0 = position
				v_4.Part1 = PrimaryPart
				v_4.C0 = Piece_2.At
				v_4.Parent = PrimaryPart

				for index_3, entry_2 in v_3:GetChildren() do
					if not entry_2:IsA("BasePart") then
						continue
					end

					entry_2:SetAttribute("On", Piece_2.Part)
					entry_2.Parent = Outfit_2
				end
			end

			v_3:Destroy()
		else
			if Piece_2.Shape == "Wedge" then
				v_3 = Instance.new("WedgePart")
			elseif Piece_2.Mesh then
				v_3 = Instance.new("Part")
				v_4 = Instance.new("SpecialMesh")
				v_4.MeshType = Enum.MeshType.FileMesh
				v_4.MeshId = Piece_2.Mesh
				v_4.TextureId = Piece_2.Texture or ""
				v_4.Scale = Piece_2.Scale or Vector3.new(1, 1, 1)
				v_4.VertexColor = Piece_2.Tint or Vector3.new(1, 1, 1)
				v_4.Parent = v_3
			else
				v_3 = Instance.new("Part")
				v_3.Shape = state_table[Piece_2.Shape or ""] or Enum.PartType.Block
			end

			v_3.Name = "Piece"
			v_3.Size = Piece_2.Size
			v_3.Color = Piece.Color
			v_3.Material = Enum.Material.SmoothPlastic
			v_3.Transparency = Piece_2.Clear or 0
			v_3.TopSurface = Enum.SurfaceType.Smooth
			v_3.BottomSurface = Enum.SurfaceType.Smooth
			v_3.Massless = true
			v_3.CanCollide = false
			v_3.CanTouch = false
			v_3.CanQuery = false
			v_3.CFrame = position.CFrame * Piece_2.At
			v_3:SetAttribute("On", Piece_2.Part)
			v_4 = Instance.new("Weld")
			v_4.Part0 = position
			v_4.Part1 = v_3
			v_4.C0 = Piece_2.At
			v_4.Parent = v_3

			if Piece_2.Flame then
				v_4 = Instance.new("Attachment")
				v_4.Name = "FlameAt"
				v_4.Position = Piece_2.Flame
				v_4.Parent = v_3
				local Flame = Instance.new("ParticleEmitter")
				Flame.Name = "Flame"

				for index_4, entry_3 in Outfits.FLAME do
					Flame[index_4] = entry_3
				end

				Flame.Parent = v_4
			end

			v_3.Parent = Outfit_2
		end
	end

	return Outfit_2
end
piecesTable.pieces = pieces

local function dress(self_2: userdata, param_5) --[[ Line: 156 ]]
	--[[
	Upvalues:
		[1] = clothe
		[2] = Outfits
		[3] = piecesTable
	--]]
	clothe(self_2, param_5)
	local v_5 = self_2:FindFirstChild("Head")

	if v_5 then
		v_5 = v_5:FindFirstChild("face")
	end

	if v_5 and v_5:IsA("Decal") then
		v_5.Texture = Outfits.faceTexture(param_5)
	end

	v_5 = self_2:FindFirstChild("Outfit")

	if v_5 then
		v_5:Destroy()
	end

	piecesTable.pieces(self_2, param_5).Parent = self_2
end
piecesTable.dress = dress

return piecesTable
