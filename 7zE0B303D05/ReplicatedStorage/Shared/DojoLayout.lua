-- [[ game.ReplicatedStorage.Shared.DojoLayout ]]
-- Decompiled with x2125.xyz
local config = {
	["Origin"] = Vector3.new(6000, 0, 0),
	["Spacing"] = 400,
	["MaxRooms"] = 60,
	["HalfX"] = 36,
	["HalfZ"] = 28,
	["Height"] = 18,
	["Colors"] = {
		["Z"] = nil,
		["math"] = nil,
		["floor"] = nil,
		["MaxRooms"] = nil,
		["Y"] = nil,
		["Height"] = nil,
		["X"] = nil,
		["abs"] = nil,
		["HalfX"] = nil,
		["HalfZ"] = nil,
		["Library"] = nil,
		["FarX"] = nil,
		["slotOf"] = nil,
		["inDojo"] = nil,
		["Stands"] = nil,
		["StandHeights"] = nil,
		["Position"] = nil,
		["MelonSize"] = nil,
		["melonSpot"] = nil,
		["Floor"] = nil,
		["FloorDark"] = nil,
		["Wood"] = nil,
		["Floor"] = Color3.fromRGB(150, 122, 92),
		["FloorDark"] = Color3.fromRGB(122, 96, 72),
		["Wood"] = Color3.fromRGB(66, 46, 34),
		["DarkWood"] = Color3.fromRGB(38, 28, 22),
		["Plaster"] = Color3.fromRGB(232, 226, 212),
		["Paper"] = Color3.fromRGB(246, 242, 230),
		["Tatami"] = Color3.fromRGB(196, 186, 136),
		["TatamiEdge"] = Color3.fromRGB(44, 46, 40),
		["Straw"] = Color3.fromRGB(206, 180, 112),
		["Scroll"] = Color3.fromRGB(238, 230, 208),
		["ScrollEdge"] = Color3.fromRGB(60, 72, 70),
		["Lantern"] = Color3.fromRGB(228, 138, 66),
		["LanternLight"] = Color3.fromRGB(255, 184, 110),
		["Fusuma"] = Color3.fromRGB(226, 216, 192),
		["Books"] = {
			Color3.fromRGB(28, 32, 46),
			Color3.fromRGB(50, 36, 28),
			Color3.fromRGB(66, 56, 40),
			Color3.fromRGB(30, 40, 34),
			Color3.fromRGB(22, 21, 22),
			Color3.fromRGB(70, 64, 56)
		},
		["Melon"] = Color3.fromRGB(122, 160, 82),
		["MelonStripe"] = Color3.fromRGB(36, 74, 40),
		["MelonRind"] = Color3.fromRGB(214, 226, 176),
		["MelonFlesh"] = Color3.fromRGB(228, 62, 74),
		["MelonSeed"] = Color3.fromRGB(28, 22, 20),
		["Juice"] = Color3.fromRGB(222, 58, 78),
		["JuicePool"] = Color3.fromRGB(196, 54, 70)
	},
	["Start"] = CFrame.lookAt(Vector3.new(0, 3, -21), Vector3.new(0, 3, 0)),
	["Mat"] = {
		["Books"] = Vector3.new(0, 0, -11),
		["MelonStripe"] = Vector3.new(6, 0.12, 4)
	},
	["MelonSize"] = Vector3.new(1.5, 1.2, 1.2),
	["StandHeights"] = {
		["Color3"] = 1.4,
		["Colors"] = 2.4,
		["Start"] = 4
	},
	["Stands"] = {
		["Waist"] = nil,
		["Tall"] = nil,
		["A"] = nil,
		["B"] = nil,
		["C"] = nil,
		["D"] = nil,
		["E"] = nil,
		["A"] = {
			["Books"] = Vector3.new(0, 0, 4),
			["roomFrame"] = "Waist"
		},
		["B"] = {
			["Books"] = Vector3.new(-12, 0, 9),
			["roomFrame"] = "Waist"
		},
		["C"] = {
			["Books"] = Vector3.new(12, 0, 9),
			["roomFrame"] = "Tall"
		},
		["D"] = {
			["Books"] = Vector3.new(-19, 0, -6),
			["roomFrame"] = "Waist"
		},
		["E"] = {
			["Books"] = Vector3.new(19, 0, -6),
			["roomFrame"] = "Waist"
		},
		["F"] = {
			["Books"] = Vector3.new(-7, 0, 18),
			["roomFrame"] = "Low"
		},
		["G"] = {
			["Books"] = Vector3.new(7, 0, 18),
			["roomFrame"] = "Tall"
		}
	},
	["Library"] = {
		["Cuts, wounds and bleeding"] = 12,
		["Writing"] = 11,
		["ScrollHeart"] = 56,
		["Vector3"] = 13,
		["roomFrame"] = 14
	}
}
local mark = require(script.Parent.Lang).mark
config.Readables = {
	{
		["ScrollMuda"] = "Names",
		["Forge"] = nil,
		["The forge and levels"] = "Book",
		["Books"] = Vector3.new(44, 1.2, -2.2),
		["Title"] = mark("Names and boosts")
	},
	{
		["ScrollMuda"] = "Cuts",
		["Forge"] = nil,
		["The forge and levels"] = "Book",
		["Books"] = Vector3.new(44, 1.2, 2.2),
		["Title"] = mark("Cuts, wounds and bleeding")
	},
	{
		["ScrollMuda"] = "Poise",
		["Forge"] = nil,
		["The forge and levels"] = "Scroll",
		["Books"] = Vector3.new(55.9, 6.2, -7.5),
		["我が生涯に"] = nil,
		["Title"] = mark("Poise"),
		["Writing"] = {
			{
				["一片の悔い無し"] = "ScrollHeart",
				["First"] = "心を燃やせ"
			}
		}
	},
	{
		["ScrollMuda"] = "Wiping",
		["Forge"] = nil,
		["The forge and levels"] = "Scroll",
		["Books"] = Vector3.new(55.9, 6.2, -2.5),
		["我が生涯に"] = nil,
		["Title"] = mark("Wiping the blade"),
		["Writing"] = {
			{
				["一片の悔い無し"] = "ScrollSantoryu",
				["First"] = "三刀流"
			}
		}
	},
	{
		["ScrollMuda"] = "Draws",
		["Forge"] = nil,
		["The forge and levels"] = "Scroll",
		["Books"] = Vector3.new(55.9, 6.2, 2.5),
		["我が生涯に"] = nil,
		["Title"] = mark("Drawing the sword"),
		["Writing"] = {
			{
				["一片の悔い無し"] = "ScrollHiten",
				["First"] = "飛天御剣流"
			}
		}
	},
	{
		["ScrollMuda"] = "Clashes",
		["Forge"] = nil,
		["The forge and levels"] = "Scroll",
		["Books"] = Vector3.new(55.9, 6.2, 7.5),
		["我が生涯に"] = nil,
		["Title"] = mark("Clashes and parries"),
		["Writing"] = {
			{
				["一片の悔い無し"] = "ScrollMuda",
				["First"] = "無駄無駄無駄"
			}
		}
	},
	{
		["ScrollMuda"] = "Forge",
		["Forge"] = nil,
		["The forge and levels"] = "Book",
		["Books"] = Vector3.new(47, 3.3, -10.4),
		["Title"] = mark("The forge and levels")
	},
	{
		["ScrollMuda"] = "Streaks",
		["Forge"] = nil,
		["The forge and levels"] = "Book",
		["Books"] = Vector3.new(47, 3.3, 10.4),
		["Title"] = mark("Kill streaks")
	}
}
config.WritingArea = {
	[147] = 0.15,
	[149] = 0.12,
	[151] = 0.7,
	["roomFrame"] = 0.76
}
config.KamizaWriting = {
	[156] = nil,
	[157] = nil,
	["Area"] = {
		[147] = 0.07,
		[149] = 0.08,
		[151] = 0.26,
		["roomFrame"] = 0.34
	},
	["Columns"] = {
		{
			["一片の悔い無し"] = "KamizaRaoh1",
			["First"] = "我が生涯に"
		},
		{
			["一片の悔い無し"] = "KamizaRaoh2",
			["First"] = "一片の悔い無し"
		}
	}
}
config.SwordWall = {
	[171] = -36,
	[173] = 0,
	[175] = 1,
	[177] = 10,
	[179] = 5,
	[157] = nil,
	[181] = 3.4,
	[183] = 1.75,
	[185] = 14,
	["Columns"] = { 6, -6.5 }
}
config.BokkenRack = Vector3.new(-30, 0, -22)
config.Lanterns = {
	Vector3.new(-16, 12.5, -12),
	Vector3.new(16, 12.5, -12),
	Vector3.new(-16, 12.5, 12),
	Vector3.new(16, 12.5, 12),
	Vector3.new(0, 12.5, 0)
}

local function roomFrame(self: number) --[[ Line: 163 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local value = self * config.Spacing
	return CFrame.new(config.Origin + Vector3.new(0, 0, value))
end
config.roomFrame = roomFrame

local function slotOf(self_2: vector) --[[ Line: 169 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local Z = self_2 - config.Origin
	local value_2 = Z.Z / config.Spacing + 0.5
	local value_3 = math.floor(value_2)

	if value_3 < 0 or config.MaxRooms <= value_3 then
		return nil, nil
	else
		value_2 = value_3 * config.Spacing
		local X = Z - Vector3.new(0, 0, value_2)

		if X.Y < -6 or X.Y > config.Height + 6 then
			return nil, nil
		else
			local X_2 = X.X

			if math.abs(X_2) <= config.HalfX + 1 then
				local v_1 = math.abs(X.Z) <= config.HalfZ + 1
			else
				local flag = false
			end

			local flag_2

			if X.X > 0 and X.X <= config.Library.FarX + 1 then
				flag_2 = math.abs(X.Z) <= config.Library.HalfZ + 1
			else
				flag_2 = false
			end

			if Z or flag_2 then
				return value_3, X
			else
				return nil, nil
			end
		end
	end
end
config.slotOf = slotOf

local function inDojo(self_3: vector) --[[ Line: 188 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	return config.slotOf(self_3) ~= nil
end
config.inDojo = inDojo

local function melonSpot(self_4: string) --[[ Line: 193 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local Height = config.Stands[self_4]
	local value_4 = config.StandHeights[Height.Height] + config.MelonSize.Y / 2 + 0.05
	return Height.Position + Vector3.new(0, value_4, 0)
end
config.melonSpot = melonSpot

return config
