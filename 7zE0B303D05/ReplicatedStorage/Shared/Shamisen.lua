-- [[ game.ReplicatedStorage.Shared.Shamisen ]]
-- Decompiled with x2125.xyz
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Parent = script.Parent
local Body = require(Parent.Body)
local Lang = require(Parent.Lang)
local Shop = require(Parent.Shop)
local mark = Lang.mark
local config = {
	["PASS"] = "Shamisen",
	["ON_SALE"] = "ShamisenOnSale",
	["PLAYING"] = "Shamisen",
	["POSITIONS"] = 9,
	["SPOTS"] = 3,
	["OCTAVE"] = 12,
	["keySpot"] = function(value: number) --[[ Line: 101 ]]
		return 3 - (value - 1) // 3, (value - 1) % 3 + 1
	end,
	["released"] = function() --[[ Line: 108 ]]
		--[[
		Upvalues:
			[1] = Shop
			[2] = config
			[3] = ReplicatedStorage
			[4] = RunService
		--]]
		local Id = Shop.pass(config.PASS)

		if Id ~= nil and (Id.Id ~= 0 and ReplicatedStorage:GetAttribute(config.ON_SALE) == true) then
			return true
		end

		Id = RunService:IsStudio()

		if Id then
			Id = ReplicatedStorage:GetAttribute("StudioShamisenLive") ~= true
		end

		return Id
	end,
	["shownTo"] = function(param: userdata) --[[ Line: 120 ]]
		--[[
		Upvalues:
			[1] = config
		--]]
		return config.released() or param:GetAttribute(config.PASS) == true
	end,
	["TUNINGS"] = {
		{
			["alongPoint"] = "Honchoshi",
			["SkinFront"] = nil,
			["strikePoint"] = nil,
			["Name"] = mark("HONCHŌSHI"),
			["Strings"] = { 0, 5, 12 }
		},
		{
			["alongPoint"] = "Niagari",
			["SkinFront"] = nil,
			["strikePoint"] = nil,
			["Name"] = mark("NIAGARI"),
			["Strings"] = { 0, 7, 12 }
		},
		{
			["alongPoint"] = "Sansagari",
			["SkinFront"] = nil,
			["strikePoint"] = nil,
			["Name"] = mark("SANSAGARI"),
			["Strings"] = { 0, 5, 10 }
		}
	},
	["SCALES"] = {
		{
			["alongPoint"] = "Semitones",
			["SkinFront"] = nil,
			["Name"] = mark("SEMITONES")
		},
		{
			["alongPoint"] = "Yo",
			["SkinFront"] = nil,
			["Right"] = nil,
			["Name"] = mark("YŌ SCALE"),
			["Steps"] = {
				0,
				2,
				5,
				7,
				9
			}
		},
		{
			["alongPoint"] = "In",
			["SkinFront"] = nil,
			["Right"] = nil,
			["Name"] = mark("IN SCALE"),
			["Steps"] = {
				0,
				1,
				5,
				7,
				8
			}
		},
		{
			["alongPoint"] = "Ryukyu",
			["SkinFront"] = nil,
			["Right"] = nil,
			["Name"] = mark("RYŪKYŪ SCALE"),
			["Steps"] = {
				0,
				4,
				5,
				7,
				11
			}
		}
	},
	["DEFAULT_TUNING"] = "Honchoshi",
	["DEFAULT_SCALE"] = "Semitones",
	["SOUND_SETS"] = {
		["LeftArm"] = nil,
		["LegDrop"] = nil,
		["Back"] = nil,
		["A"] = {
			{
				["LeftLeg"] = 123734965147366,
				["Forward"] = 0,
				["kneeling"] = 2.1
			},
			{
				["LeftLeg"] = 119128507372362,
				["Forward"] = 12,
				["kneeling"] = 2.4
			}
		},
		["B"] = {
			{
				["LeftLeg"] = 80505323983104,
				["Forward"] = 0,
				["kneeling"] = 0.7
			}
		},
		["C"] = {
			{
				["LeftLeg"] = 126828961694215,
				["Forward"] = 0,
				["kneeling"] = 4.6
			},
			{
				["LeftLeg"] = 136625387890859,
				["Forward"] = 10,
				["kneeling"] = 9
			}
		}
	},
	["SOUND_SET"] = "A",
	["Loud"] = {
		["sampleFor"] = 0.35,
		["Slow"] = 1.5,
		["Least"] = 9,
		["Up"] = 0.75
	},
	["RingFor"] = 2,
	["Ring"] = {
		["RunService"] = nil,
		["script"] = nil,
		["Hold"] = {
			["require"] = 0.25,
			["Lang"] = 15,
			["mark"] = 4.5
		},
		["Reverb"] = {
			["PLAYING"] = 1.8,
			["SPOTS"] = 1,
			["Name"] = 0.85,
			["Niagari"] = 0,
			["NIAGARI"] = -9
		}
	},
	["ringGain"] = function(value_2: number) --[[ Line: 190 ]]
		--[[
		Upvalues:
			[1] = config
		--]]
		local Hold = config.Ring.Hold

		if value_2 <= Hold.From then
			return 1
		end

		local v_1 = 10 ^ ((value_2 - Hold.From) * Hold.Rate / 20)
		return math.min(Hold.Most, v_1)
	end,
	["FightGap"] = 10,
	["MoveLimit"] = 2.5,
	["PoseGrace"] = 1.5,
	["AskGap"] = 0.4,
	["HearRange"] = 150,
	["NotesPerSecond"] = 16,
	["Burst"] = 24,
	["SlidesPerSecond"] = 20,
	["SlideBurst"] = 20,
	["Delay"] = {
		["sampleFor"] = 0.08,
		["mark"] = 0.4,
		["Reverb"] = 0.03,
		["Density"] = 4
	},
	["Size"] = {
		["shownTo"] = Vector3.new(1, 0.9, 0.42),
		["MoveLimit"] = Vector3.new(0.18, 2.5, 0.14),
		["AskGap"] = 0.66,
		["NotesPerSecond"] = 0.24434609527920614,
		["SlidesPerSecond"] = 0.17,
		["Spare"] = 0.2,
		["strikePoint"] = nil,
		["Strings"] = { -0.06, 0, 0.06 }
	}
}
local size = config.Size
config.NeckFront = size.Body.Z / 2 - 0.005
config.SkinFront = size.Body.Z / 2 + 0.016
config.NutY = size.Body.Y / 2 + size.Neck.Y - 0.015
config.BridgeY = -size.Body.Y / 2 + size.Bridge
config.StrikeY = size.Body.Y / 2 - size.Strike
config.ScaleLength = config.NutY - config.BridgeY
config.MostAlong = 14
config.Kneel = {
	[163] = 1,
	[164] = 1.5,
	[165] = 0.5,
	[167] = (math.pi / 2),
	[169] = 0.35
}
config.Hold = {
	["shownTo"] = Vector3.new(1, -0.75, -1.4),
	["MoveLimit"] = Vector3.new(-0.866, 0.5, 0),
	[174] = Vector3.new(0.12, 0.2, -1),
	[176] = 1.5,
	[177] = 0.2,
	[178] = 0.12,
	[180] = 0.55,
	["AskGap"] = nil,
	["Head"] = Vector2.new(-0.2792526803190927, 0.24434609527920614)
}
local Hold_2 = config.Hold
local Unit = Hold_2.Neck.Unit
local Unit_2 = (Hold_2.Face - Unit * Hold_2.Face:Dot(Unit)).Unit
local XVector = CFrame.fromMatrix(Hold_2.Body, Unit:Cross(Unit_2), Unit, Unit_2)

local function frame() --[[ Line: 265 ]]
	--[[
	Upvalues:
		[1] = XVector
	--]]
	return XVector
end
config.frame = frame

local function alongPoint(self: number) --[[ Line: 271 ]]
	--[[
	Upvalues:
		[1] = config
		[2] = XVector
	--]]
	local value_3 = 1 - 2 ^ (-math.clamp(self, 0, config.MostAlong) / 12)
	return (XVector * CFrame.new(0, config.NutY - config.ScaleLength * value_3, config.NeckFront - 0.09)).Position
end
config.alongPoint = alongPoint

local function strikePoint() --[[ Line: 277 ]]
	--[[
	Upvalues:
		[1] = XVector
		[2] = config
	--]]
	return (XVector * CFrame.new(0, config.StrikeY, config.SkinFront + 0.04)).Position
end
config.strikePoint = strikePoint

config.Reach = 1.5811388300841898

local function armFrame(self_2: number, value_4: vector) --[[ Line: 288 ]]
	local vector3 = Vector3.new(self_2, 0.5, 0)
	local Unit_3 = value_4 - vector3
	local Unit_4 = (Unit_3.Magnitude < 0.001 and Vector3.new(0, -1, 0) or Unit_3).Unit
	Unit_3 = Vector3.new(0, 0, 1) - Unit_4 * Unit_4:Dot(Vector3.new(0, 0, 1))
	local Unit_5 = Unit_3.Magnitude <= 0.001 and Vector3.new(1, 0, 0) or Unit_3.Unit
	Unit_3 = Unit_5:Cross(Unit_4)
	local v_2 = -0.9486832980505138 * Unit_4 + self_2 * 0.31622776601683794 * Unit_3
	local v_3 = 0.9486832980505138 * Unit_3 + self_2 * 0.31622776601683794 * Unit_4
	local value_5 = CFrame.fromMatrix(Vector3.new(0, 0, 0), v_3, v_2, Unit_5)
	local value_6 = self_2 * -0.5
	return CFrame.fromMatrix(vector3 - value_5:VectorToWorldSpace((Vector3.new(value_6, 0.5, 0))), v_3, v_2, Unit_5)
end
config.armFrame = armFrame

local function pose(self_3: number, value_7: number, value_8: boolean) --[[ Line: 311 ]]
	--[[
	Upvalues:
		[1] = config
		[2] = XVector
		[3] = Hold_2
	--]]
	local v_4 = config.armFrame(-1, config.alongPoint(self_3))
	local XVector_2 = XVector.XVector
	local value_9 = config.strikePoint()
	local value_10 = Hold_2.Sweep * (value_8 and 1 or -1)
	local Unit_6 = value_9 + XVector.ZVector * Hold_2.Lift * (1 - value_7) + XVector_2 * value_10 * (value_7 - 0.5)
	value_9 = config.armFrame(1, Unit_6 + (Vector3.new(1, 0.5, 0) - Unit_6).Unit * Hold_2.Grip)
	local position = (value_9 * CFrame.new(0, -1, 0)).Position
	local Unit_7 = (position - Unit_6).Unit
	Unit_6 = XVector_2 - Unit_7 * XVector_2:Dot(Unit_7)
	local Unit_8 = Unit_6.Magnitude <= 0.001 and Vector3.new(1, 0, 0) or Unit_6.Unit
	local value_11 = CFrame.fromMatrix(position, Unit_8, Unit_7, Unit_8:Cross(Unit_7))
	return {
		["new"] = nil,
		["NutY"] = nil,
		["ScaleLength"] = nil,
		["Right"] = value_9,
		["Left"] = v_4,
		["Bachi"] = value_9:Inverse() * value_11
	}
end
config.pose = pose

local function kneeling(self_4) --[[ Line: 335 ]]
	--[[
	Upvalues:
		[1] = config
		[2] = Body
	--]]
	local Kneel = config.Kneel
	local v_5 = table.clone(self_4)
	local cFrame = CFrame.new(0, -Kneel.Drop, 0)
	local value_12 = cFrame * self_4.Torso
	v_5.Torso = value_12
	v_5.Head = cFrame * self_4.Head
	cFrame = config.pose(5, 0, true)
	v_5.RightArm = value_12 * cFrame.Right
	v_5.LeftArm = value_12 * cFrame.Left
	local cFrame_2 = CFrame.new(0, -Kneel.LegDrop, Kneel.Back)
	v_5.Legs = {
		["min"] = nil,
		["ringGain"] = nil,
		["RightLeg"] = cFrame_2 * Body.leg("RightLeg", Kneel.Forward, 0),
		["LeftLeg"] = cFrame_2 * Body.leg("LeftLeg", Kneel.Forward, 0)
	}
	return v_5
end
config.kneeling = kneeling

local function tuning(self_5: string?) --[[ Line: 353 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	for index, Key in config.TUNINGS do
		if Key.Key ~= self_5 then
			continue
		end

		return Key
	end

	return config.TUNINGS[1]
end
config.tuning = tuning

local function scale(self_6: string?) --[[ Line: 362 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	for index_2, Key_2 in config.SCALES do
		if Key_2.Key ~= self_6 then
			continue
		end

		return Key_2
	end

	return config.SCALES[1]
end
config.scale = scale

local function pitchOf(self_7: string?, param_2: string?, param_3: number, value_13: number, flag: boolean) --[[ Line: 375 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local value_14 = config.tuning(self_7).Strings[param_3] or 0
	local Steps = config.scale(param_2).Steps

	if Steps and value_13 > 0 then
		while 0 < value_13 do
			local value_15 = value_15 + 1

			if not table.find(Steps, value_15 % 12) then
				continue
			end

			local value_16 = value_16 + 1
		end

		value_13 = value_14 - value_14
	end

	if flag then
		value_13 = value_13 + config.OCTAVE
	end

	return value_14 + value_13, value_13
end
config.pitchOf = pitchOf

config.MAX_ALONG = 35
config.MAX_PITCH = 12 + config.MAX_ALONG

local function validNote(self_8, value_17, value_18, flag_2) --[[ Line: 403 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	if type(self_8) ~= "number" or (type(value_17) ~= "number" or type(value_18) ~= "number") then
		return false
	end

	if self_8 ~= 1 and (self_8 ~= 2 and self_8 ~= 3) then
		return false
	end

	if value_18 ~= math.floor(value_18) or (value_17 ~= math.floor(value_17) or (value_18 < 0 or config.MAX_ALONG < value_18)) then
		return false
	end

	if flag_2 ~= nil and (type(flag_2) ~= "number" or (flag_2 ~= flag_2 or (flag_2 < 0 or flag_2 > 1))) then
		return false
	end

	local flag_3 = value_17 - value_18

	for index_3, Strings in config.TUNINGS do
		if Strings.Strings[self_8] ~= flag_3 then
			continue
		end

		return true
	end

	return false
end
config.validNote = validNote

local function sampleFor(self_9: string?, value_19: number) --[[ Line: 427 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local collection = config.SOUND_SETS[self_9 or config.SOUND_SET] or config.SOUND_SETS[config.SOUND_SET]
	local Pitch = collection[1]

	for index_4, collection_2 in collection do
		if collection_2.Pitch > value_19 or collection_2.Pitch < Pitch.Pitch then
			continue
		end

		Pitch = collection_2
	end

	return Pitch, 2 ^ ((value_19 - Pitch.Pitch) / 12)
end
config.sampleFor = sampleFor

local function loudness(self_10: number, flag_4: boolean) --[[ Line: 440 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local Loud = config.Loud
	local value_20 = (self_10 - Loud.Slow) / (Loud.Fast - Loud.Slow)
	local value_21 = math.clamp(value_20, 0, 1)
	value_20 = Loud.Least + (1 - Loud.Least) * value_21

	if flag_4 then
		return value_20
	else
		return value_20 * Loud.Up
	end
end
config.loudness = loudness

return config
