-- [[ game.StarterPlayer.StarterPlayerScripts.Client.ShopPreview ]]
-- Decompiled with x2125.xyz
local Shared = game:GetService("ReplicatedStorage"):WaitForChild("Shared")
local Appearance = require(Shared.Appearance)
local Outfits = require(Shared.Outfits)
local Shamisen = require(Shared.Shamisen)
local DrawStyles = require(Shared.DrawStyles)
local Dress = require(script.Parent.Dress)
local FigureWeapon = require(script.Parent.FigureWeapon)
local Market = require(script.Parent.Market)
local v_1 = {}

local function wearing(param, Kind) --[[ Line: 78 ]]
	--[[
	Upvalues:
		[1] = Outfits
	--]]
	local Accessory = table.clone(param)

	if Kind == nil then
		return Accessory
	end

	if Kind.Kind == "Hair" or Kind.Kind == "HairColour" then
		if Kind.Kind == "Hair" then
			Accessory.Hair = Kind.Key
		else
			Accessory.HairColour = Kind.Name

			if Accessory.Hair == "None" then
				Accessory.Hair = "Short"
			end
		end

		local HidesHair = Outfits.accessory(Accessory.Accessory)

		if HidesHair and HidesHair.HidesHair then
			Accessory.Accessory = "None"
			return Accessory
		end
	else
		if Kind.Kind == "Outfit" then
			Accessory.Outfit = Kind.Key
			return Accessory
		end

		if Kind.Kind == "Accessory" then
			return Outfits.wear(Accessory, Kind)
		end

		if Kind.Kind == "Face" then
			Accessory.Face = Kind.Key
			Accessory.Accessory = "None"
			Accessory.Mask = "None"
		end
	end

	return Accessory
end

local function new() --[[ Line: 107 ]]
	--[[
	Upvalues:
		[1] = Market
		[2] = wearing
		[3] = Outfits
		[4] = FigureWeapon
		[5] = Appearance
		[6] = Dress
		[7] = DrawStyles
		[8] = Shamisen
	--]]
	local posed = nil
	local amount = 0

	local function place() --[[ Line: 116 ]]
		--[[
		Upvalues:
			[1] = posed
			[2] = Market
			[3] = amount
		--]]
		local HumanoidRootPart = posed

		if HumanoidRootPart then
			HumanoidRootPart = HumanoidRootPart.Rig:FindFirstChild("HumanoidRootPart")
		end

		if HumanoidRootPart ~= nil and HumanoidRootPart:IsA("BasePart") then
			local position = Market.previewSpot()
			local value = position * CFrame.Angles(0, math.pi, 0)
			local vector3 = Market.cameraSpot()

			if vector3 then
				local X = vector3.X
				local Z = vector3.Z
				vector3 = Vector3.new(X, position.Position.Y, Z)

				if (vector3 - position.Position).Magnitude > 0.1 then
					value = CFrame.lookAt(position.Position, vector3)
				end
			end

			HumanoidRootPart.CFrame = value * CFrame.Angles(0, amount, 0) * CFrame.new(0, 3, 0)
		end
	end

	local function clear() --[[ Line: 135 ]]
		--[[
		Upvalues:
			[1] = posed
		--]]
		local remove = posed
		posed = nil

		if remove then
			remove.remove()
			remove.Rig:Destroy()
		end
	end

	return {
		nil,
		["table"] = nil,
		["clone"] = nil,
		["Kind"] = nil,
		["Hair"] = nil,
		["HairColour"] = nil,
		["show"] = function(Shamisen_2) --[[ Line: 144 ]]
			--[[
			Upvalues:
				[1] = amount
				[2] = Market
				[3] = posed
				[4] = wearing
				[5] = Outfits
				[6] = FigureWeapon
				[7] = place
				[8] = Appearance
				[9] = Dress
				[10] = DrawStyles
				[11] = Shamisen
			--]]
			amount = 0
			local flag = Market.folder()
			local remove_2

			if Shamisen_2 == nil or flag == nil then
				remove_2 = posed
				posed = nil

				if remove_2 then
					remove_2.remove()
					remove_2.Rig:Destroy()
				end
			else
				remove_2 = wearing(Shamisen_2.Look or Outfits.DEFAULT, Shamisen_2.Item)

				if Shamisen_2.Shamisen then
					remove_2.Back = "None"
				end

				local figureWeapon = posed

				if figureWeapon == nil or figureWeapon.Rig.Parent ~= flag then
					local remove_3 = posed
					posed = nil

					if remove_3 then
						remove_3.remove()
						remove_3.Rig:Destroy()
					end

					remove_3 = FigureWeapon.body("ShopCharacter")

					if remove_3 == nil then
						return
					end

					remove_3.Parent = flag
					figureWeapon = FigureWeapon.new(remove_3, remove_2, true)
					posed = figureWeapon
					place()
				end

				FigureWeapon.paint(figureWeapon.Rig, Shamisen_2.Colours or Appearance.defaults(0))
				Dress.dress(figureWeapon.Rig, remove_2)
				figureWeapon.show(remove_2)
				figureWeapon.carry(Shamisen_2.Style)
				figureWeapon.hold(Shamisen_2.Style and DrawStyles.oneHanded(Shamisen_2.Style) and "Drawn" or nil)
				remove_2 = Shamisen_2.Shamisen == true

				if remove_2 then
					require(script.Parent.ShamisenLook).wear(figureWeapon.Rig)
				end

				figureWeapon.Rig:SetAttribute(Shamisen.PLAYING, remove_2 and true or nil)
			end
		end,
		["update"] = function(param_2: number) --[[ Line: 187 ]]
			--[[
			Upvalues:
				[1] = place
			--]]
			place()
		end,
		["turn"] = function(value_2: number) --[[ Line: 191 ]]
			--[[
			Upvalues:
				[1] = amount
			--]]
			amount = amount + value_2
		end,
		["hold"] = function(param_3: string?) --[[ Line: 209 ]]
			--[[
			Upvalues:
				[1] = posed
			--]]
			if posed then
				posed.hold(param_3)
			end
		end,
		["posed"] = function(param_4: boolean) --[[ Line: 216 ]]
			--[[
			Upvalues:
				[1] = posed
			--]]
			if posed then
				posed.posed(param_4)
			end
		end,
		["state"] = function() --[[ Line: 196 ]]
			--[[
			Upvalues:
				[1] = posed
				[2] = amount
				[3] = Shamisen
			--]]
			local state = posed

			if state == nil then
				return { false }
			end

			local v_2 = state.state()
			v_2.Shown = true
			v_2.Yaw = amount
			v_2.Shamisen = state.Rig:GetAttribute(Shamisen.PLAYING) == true
			return v_2
		end
	}
end
v_1.new = new

return v_1
