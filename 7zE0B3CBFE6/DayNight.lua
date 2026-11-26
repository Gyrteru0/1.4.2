-- [[ game.StarterPlayer.StarterPlayerScripts.Client.DayNight ]]
-- Decompiled with x2125.xyz
local HttpService = game:GetService("HttpService")
local Lighting = game:GetService("Lighting")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Await = require(script.Parent.Await)
local Shared = ReplicatedStorage:WaitForChild("Shared")
local ArenaLayout = require(Shared.ArenaLayout)
local WeatherPlan = require(Shared.WeatherPlan)
local Graphics = require(script.Parent.Graphics)
local Indoors = require(script.Parent.Indoors)
local SkyEvents = require(script.Parent.SkyEvents)
local UIState = require(script.Parent.UIState)
local Weather = require(script.Parent.Weather)
local Underwater = require(script.Parent.Underwater)
local DayNight = ArenaLayout.DayNight
local BloodMoon = ArenaLayout.BloodMoon
local Eclipse = ArenaLayout.Eclipse
local value = (RunService:IsStudio() or DayNight.AlwaysFogLive) and (DayNight.AlwaysFog or 0) or 0
local Cloud

if ArenaLayout.Look == "Forest" and (ArenaLayout.Forest and ArenaLayout.Forest.Mountain) then
	Cloud = ArenaLayout.Forest.Mountain.Cloud
else
	Cloud = nil
end

local MainAir

if Cloud and (Cloud.Live or RunService:IsStudio()) then
	MainAir = Cloud.MainAir
else
	MainAir = nil
end

local flag = RunService:IsStudio()
local color = ArenaLayout.Lighting.Atmosphere.Color
local pauseTable = {}
local state_table = {
	["Offset"] = 0,
	["AirTint"] = 0,
	["Decay"] = 0,
	["Glare"] = 0,
	["Density"] = nil,
	["Haze"] = nil,
	["Color"] = Color3.new(),
	["Decay"] = Color3.new()
}
local capturedVar_u_1 = nil
local Finish = nil
local Hour = 12
local Sky = nil
local v_u_2 = nil
local v_u_3 = nil
local Density = 0
local Atmosphere = 0
local collection = {}

local function hourAt(value_2: number) --[[ Line: 154 ]]
	--[[
	Upvalues:
		[1] = DayNight
	--]]
	local value_3 = value_2 % (DayNight.DayLength + DayNight.NightLength)

	if value_3 < DayNight.DayLength then
		return 6 + 12 * value_3 / DayNight.DayLength
	else
		return (18 + 12 * (value_3 - DayNight.DayLength) / DayNight.NightLength) % 24
	end
end

local function mixInto(entityState, collection_2, entityStateTable, value_4: number) --[[ Line: 165 ]]
	--[[
	Upvalues:
		[1] = mixInto
	--]]
	for index, collection_3 in collection_2 do
		local value_5 = entityStateTable[index]

		if typeof(collection_3) == "Color3" then
			entityState[index] = collection_3:Lerp(value_5, value_4)
		elseif type(collection_3) == "table" then
			local flag_2 = entityState[index]

			if type(flag_2) ~= "table" then
				local v_4 = {}
				entityState[index] = v_4
			end

			mixInto(flag_2, collection_3, value_5, value_4)
		elseif type(collection_3) == "number" then
			entityState[index] = collection_3 + (value_5 - collection_3) * value_4
		else
			entityState[index] = collection_3
		end
	end
end

local capturedVar_u_5 = {}

local function lookAt(value_6: number) --[[ Line: 189 ]]
	--[[
	Upvalues:
		[1] = DayNight
		[2] = mixInto
		[3] = capturedVar_u_5
	--]]
	local Keys = DayNight.Keys

	for index_2 = 1, #Keys - 1 do
		local Hour_2 = Keys[index_2]
		local Hour_3 = Keys[index_2 + 1]

		if Hour_2.Hour > value_6 or value_6 > Hour_3.Hour then
			continue
		end

		local value_7 = Hour_3.Hour - Hour_2.Hour
		local value_8 = value_7 <= 0 and 0 or (value_6 - Hour_2.Hour) / value_7
		mixInto(capturedVar_u_5, Hour_2, Hour_3, value_8 * value_8 * (3 - 2 * value_8))
		return capturedVar_u_5
	end

	mixInto(capturedVar_u_5, Keys[1], Keys[1], 0)
	return capturedVar_u_5
end

local function luminance(B: userdata) --[[ Line: 204 ]]
	return 0.3 * B.R + 0.59 * B.G + 0.11 * B.B
end

local amount = (1 / 0)

for index_3, Atmosphere_2 in DayNight.Keys do
	local color_2 = Atmosphere_2.Atmosphere.Color
	local v_6 = (0.3 * color_2.R + 0.59 * color_2.G + 0.11 * color_2.B) / (0.3 * color.R + 0.59 * color.G + 0.11 * color.B)
	local amount_2 = amount
	amount = math.min(amount_2, v_6)
end

local function scaled(B_2: userdata, value_9: number) --[[ Line: 215 ]]
	local v_7 = B_2.R * value_9
	local v_8 = math.min(v_7, 1)
	v_7 = B_2.G * value_9
	local v_9 = math.min(v_7, 1)
	v_7 = B_2.B * value_9
	return Color3.new(v_8, v_9, (math.min(v_7, 1)))
end

local function greyed(B_3: userdata, param: number) --[[ Line: 219 ]]
	local v_10 = 0.3 * B_3.R + 0.59 * B_3.G + 0.11 * B_3.B
	return B_3:Lerp(Color3.new(v_10, v_10, v_10), param)
end

local function withWeather(ColorShift_Top, Atmosphere_3, value_10: number, value_11: number?, value_12: number?) --[[ Line: 230 ]]
	--[[
	Upvalues:
		[1] = color
		[2] = amount
	--]]
	if (value_10 > 0 or ((value_11 or 0) > 0 or (value_12 or 0) > 0)) and Atmosphere_3 ~= nil then
		local color_3 = ColorShift_Top.Atmosphere.Color
		local B_4 = color
		local v_11 = (0.3 * color_3.R + 0.59 * color_3.G + 0.11 * color_3.B) / (0.3 * B_4.R + 0.59 * B_4.G + 0.11 * B_4.B)
		B_4 = math.clamp(v_11, 0.2, 1)
		local v_12 = Atmosphere_3.Night

		if v_12 then
			local v_13 = (1 - B_4) / (1 - amount)
			local value_13 = math.clamp(v_13, 0, 1)
		else
			local value_13 = 0
		end

		local B_5

		if v_12 and value_13 > 0 then
			local v_14 = color_3 + (v_12.Darken - color_3) * value_13
			local v_15 = Ambient + (v_12.Exposure - Ambient) * value_13
			B_5 = B_4 + (math.max(B_4, v_12.AirLight) - B_4) * value_13
		else
			B_5 = B_4
		end

		ColorShift_Top.Brightness = ColorShift_Top.Brightness * (1 - Atmosphere_3.Darken * value_10)
		ColorShift_Top.ExposureCompensation = ColorShift_Top.ExposureCompensation + Atmosphere_3.Exposure * value_10
		local Ambient = ColorShift_Top.Ambient
		local v_16 = Atmosphere_3.Grey * value_10
		local v_17 = 0.3 * Ambient.R + 0.59 * Ambient.G + 0.11 * Ambient.B
		ColorShift_Top.Ambient = Ambient:Lerp(Color3.new(v_17, v_17, v_17), v_16)
		local OutdoorAmbient = ColorShift_Top.OutdoorAmbient
		local value_14 = Atmosphere_3.Grey * value_10
		v_16 = 0.3 * OutdoorAmbient.R + 0.59 * OutdoorAmbient.G + 0.11 * OutdoorAmbient.B
		ColorShift_Top.OutdoorAmbient = OutdoorAmbient:Lerp(Color3.new(v_16, v_16, v_16), value_14)
		ColorShift_Top.ColorShift_Top = ColorShift_Top.ColorShift_Top:Lerp(Color3.new(0, 0, 0), value_10)
		local value_15 = 1 - (1 - value_10) ^ (Atmosphere_3.AirLead or 1)
		value_14 = 1 - (1 - (value_11 or value_10)) ^ (Atmosphere_3.AirLead or 1)
		local v_18 = ColorShift_Top.Atmosphere
		local v_19 = Atmosphere_3.Atmosphere
		v_18.Density = v_18.Density + (math.max(v_18.Density, v_19.Density) - v_18.Density) * value_14

		if v_12 and v_12.Offset then
			local v_20 = v_1 + (v_12.Offset - v_1) * value_13
		end

		if value_12 then
			local value_13 = 1 - (1 - value_12) ^ (Atmosphere_3.AirLead or 1)
		else
			local value_13 = value_14
		end

		v_18.Offset = v_18.Offset + (v_19.Offset - v_18.Offset) * value_13
		local AirTint = Atmosphere_3.AirTint or 1
		v_12 = v_19.Color
		local v_21 = v_12.R * B_5
		local v_22 = math.min(v_21, 1)
		v_21 = v_12.G * B_5
		local v_23 = math.min(v_21, 1)
		v_21 = v_12.B * B_5
		v_18.Color = v_18.Color:Lerp(Color3.new(v_22, v_23, (math.min(v_21, 1))), value_14 * AirTint)
		local Decay = v_19.Decay
		v_21 = Decay.R * B_5
		local v_24 = math.min(v_21, 1)
		v_21 = Decay.G * B_5
		local v_25 = math.min(v_21, 1)
		v_21 = Decay.B * B_5
		v_18.Decay = v_18.Decay:Lerp(Color3.new(v_24, v_25, (math.min(v_21, 1))), value_14 * AirTint)
		v_18.Glare = v_18.Glare * (1 - value_14)
		v_18.Haze = v_18.Haze + (v_19.Haze - v_18.Haze) * value_14
		v_19 = ColorShift_Top.Clouds
		v_18 = Atmosphere_3.Clouds
		v_19.Cover = v_19.Cover + (v_18.Cover - v_19.Cover) * value_15
		v_19.Density = v_19.Density + (v_18.Density - v_19.Density) * value_15
		local color_4 = v_18.Color
		v_21 = color_4.R * B_4
		v_24 = math.min(v_21, 1)
		v_21 = color_4.G * B_4
		v_25 = math.min(v_21, 1)
		v_21 = color_4.B * B_4
		v_19.Color = v_19.Color:Lerp(Color3.new(v_24, v_25, (math.min(v_21, 1))), value_15 * AirTint)
		ColorShift_Top.SunRays = ColorShift_Top.SunRays * (1 - math.max(value_15, value_14))
	end
end

local function gradeToward(Saturation, Saturation_2, value_16: number) --[[ Line: 287 ]]
	Saturation.Saturation = Saturation.Saturation + (Saturation_2.Saturation - Saturation.Saturation) * value_16
	Saturation.Contrast = Saturation.Contrast + (Saturation_2.Contrast - Saturation.Contrast) * value_16
	Saturation.Tint = Saturation.Tint:Lerp(Saturation_2.Tint, value_16)
end

local function withBloodMoon(ColorShift_Top_2, value_17: number) --[[ Line: 295 ]]
	--[[
	Upvalues:
		[1] = BloodMoon
	--]]
	if value_17 > 0 then
		ColorShift_Top_2.ColorShift_Top = ColorShift_Top_2.ColorShift_Top:Lerp(BloodMoon.ColorShift_Top, value_17)
		ColorShift_Top_2.Ambient = ColorShift_Top_2.Ambient:Lerp(BloodMoon.Ambient, value_17)
		ColorShift_Top_2.OutdoorAmbient = ColorShift_Top_2.OutdoorAmbient:Lerp(BloodMoon.OutdoorAmbient, value_17)
		local v_26 = ColorShift_Top_2.Atmosphere
		v_26.Color = v_26.Color:Lerp(BloodMoon.Atmosphere.Color, value_17)
		v_26.Decay = v_26.Decay:Lerp(BloodMoon.Atmosphere.Decay, value_17)
		v_26.Haze = v_26.Haze + (BloodMoon.Atmosphere.Haze - v_26.Haze) * value_17
		ColorShift_Top_2.Clouds.Color = ColorShift_Top_2.Clouds.Color:Lerp(BloodMoon.Clouds.Color, value_17)
		v_26 = ColorShift_Top_2.Grade
		local Grade = BloodMoon.Grade
		v_26.Saturation = v_26.Saturation + (Grade.Saturation - v_26.Saturation) * value_17
		v_26.Contrast = v_26.Contrast + (Grade.Contrast - v_26.Contrast) * value_17
		v_26.Tint = v_26.Tint:Lerp(Grade.Tint, value_17)
	end
end

local function withEclipse(ColorShift_Top_3, value_18: number) --[[ Line: 315 ]]
	--[[
	Upvalues:
		[1] = Eclipse
	--]]
	if value_18 > 0 then
		ColorShift_Top_3.Brightness = ColorShift_Top_3.Brightness + (Eclipse.Brightness - ColorShift_Top_3.Brightness) * value_18
		ColorShift_Top_3.ExposureCompensation = ColorShift_Top_3.ExposureCompensation + (Eclipse.ExposureCompensation - ColorShift_Top_3.ExposureCompensation) * value_18
		ColorShift_Top_3.ColorShift_Top = ColorShift_Top_3.ColorShift_Top:Lerp(Eclipse.ColorShift_Top, value_18)
		ColorShift_Top_3.Ambient = ColorShift_Top_3.Ambient:Lerp(Eclipse.Ambient, value_18)
		ColorShift_Top_3.OutdoorAmbient = ColorShift_Top_3.OutdoorAmbient:Lerp(Eclipse.OutdoorAmbient, value_18)
		local v_27 = ColorShift_Top_3.Atmosphere
		v_27.Color = v_27.Color:Lerp(Eclipse.Atmosphere.Color, value_18)
		v_27.Decay = v_27.Decay:Lerp(Eclipse.Atmosphere.Decay, value_18)
		v_27.Glare = v_27.Glare + (Eclipse.Atmosphere.Glare - v_27.Glare) * value_18
		v_27.Haze = v_27.Haze + (Eclipse.Atmosphere.Haze - v_27.Haze) * value_18

		if Eclipse.Atmosphere.Density then
			v_27.Density = v_27.Density + (Eclipse.Atmosphere.Density - v_27.Density) * value_18
		end

		if Eclipse.Atmosphere.Offset then
			v_27.Offset = v_27.Offset + (Eclipse.Atmosphere.Offset - v_27.Offset) * value_18
		end

		ColorShift_Top_3.Clouds.Color = ColorShift_Top_3.Clouds.Color:Lerp(Eclipse.Clouds.Color, value_18)
		ColorShift_Top_3.SunRays = ColorShift_Top_3.SunRays * (1 - value_18)
		ColorShift_Top_3.Lanterns = ColorShift_Top_3.Lanterns + (Eclipse.Lanterns - ColorShift_Top_3.Lanterns) * value_18
		v_27 = ColorShift_Top_3.Grade
		local Grade_2 = Eclipse.Grade
		v_27.Saturation = v_27.Saturation + (Grade_2.Saturation - v_27.Saturation) * value_18
		v_27.Contrast = v_27.Contrast + (Grade_2.Contrast - v_27.Contrast) * value_18
		v_27.Tint = v_27.Tint:Lerp(Grade_2.Tint, value_18)
	end
end

local HazeUnderSky = DayNight.HazeUnderSky

local function linear(B_6: userdata) --[[ Line: 357 ]]
	return 0.3 * B_6.R ^ 2.2 + 0.59 * B_6.G ^ 2.2 + 0.11 * B_6.B ^ 2.2
end

local function underSky(Atmosphere_4, value_19: number, value_20: number) --[[ Line: 360 ]]
	--[[
	Upvalues:
		[1] = HazeUnderSky
	--]]
	local Clouds = Atmosphere_4.Clouds
	local v_28 = (Clouds.Cover - HazeUnderSky.Cover[1]) / (HazeUnderSky.Cover[2] - HazeUnderSky.Cover[1])
	local value_21 = math.clamp(v_28, 0, 1)

	if value_21 <= 0 then
		return
	end

	local Deck = HazeUnderSky.Deck
	local entry = Deck[#Deck]
	local value_22 = (value_19 - entry[1]) % 24 / (Deck[1][1] + 24 - entry[1])

	for index_4 = 1, #Deck - 1 do
		if Deck[index_4][1] > value_19 or value_19 >= Deck[index_4 + 1][1] then
			continue
		end

		entry = Deck[index_4]
		value_22 = (value_19 - entry[1]) / (Deck[index_4 + 1][1] - entry[1])
		break
	end

	local value_23 = math.clamp(Atmosphere_4.Brightness, HazeUnderSky.BrightnessRange[1], HazeUnderSky.BrightnessRange[2]) - 1.2
	local value_24 = math.clamp(value_20, HazeUnderSky.SkyLightRange[1], HazeUnderSky.SkyLightRange[2]) - 0.3
	local value_25 = entry[2] + (entry_4[2] - entry[2]) * value_22 + ((entry[3] + (entry_4[3] - entry[3]) * value_22) * value_23 + (entry[4] + (entry_4[4] - entry[4]) * value_22) * value_24)
	value_24 = HazeUnderSky.DeckDensity - math.clamp(Clouds.Density, HazeUnderSky.DensityRange[1], HazeUnderSky.DensityRange[2])
	local value_26 = math.max(value_25, 0) * (1 + HazeUnderSky.Thin * value_24)
	local color_5 = Clouds.Color
	local value_27 = value_26 * (0.3 * color_5.R + 0.59 * color_5.G + 0.11 * color_5.B)
	color_5 = Atmosphere_4.Atmosphere.Color
	value_24 = 0.3 * color_5.R ^ 2.2 + 0.59 * color_5.G ^ 2.2 + 0.11 * color_5.B ^ 2.2

	if value_24 > value_27 then
		local value_28 = 1 - (1 - (value_27 / value_24) ^ 0.45454545454545453) * value_21 * value_21 * (3 - value_21 * 2)
		local color_6 = v_2.Color
		value_27 = color_6.R * value_28
		local v_29 = math.min(value_27, 1)
		value_27 = color_6.G * value_28
		local v_30 = math.min(value_27, 1)
		value_27 = color_6.B * value_28
		v_2.Color = Color3.new(v_29, v_30, (math.min(value_27, 1)))
		local Decay_2 = v_2.Decay
		local v_31 = Decay_2.R * value_28
		value_27 = math.min(v_31, 1)
		v_31 = Decay_2.G * value_28
		local v_32 = math.min(v_31, 1)
		v_31 = Decay_2.B * value_28
		v_2.Decay = Color3.new(value_27, v_32, (math.min(v_31, 1)))
	end
end

local function withMist(Atmosphere_5, value_29: number) --[[ Line: 406 ]]
	--[[
	Upvalues:
		[1] = color
		[2] = ArenaLayout
	--]]
	if value_29 > 0 then
		local v_33 = Atmosphere_5.Atmosphere.Color
		local B_7 = color
		local v_34 = (0.3 * v_33.R + 0.59 * v_33.G + 0.11 * v_33.B) / (0.3 * B_7.R + 0.59 * B_7.G + 0.11 * B_7.B)
		B_7 = math.clamp(v_34, 0.2, 1)
		local Atmosphere_6 = Atmosphere_5.Atmosphere
		v_33 = ArenaLayout.Boss.Air
		Atmosphere_6.Density = Atmosphere_6.Density + (math.max(Atmosphere_6.Density, v_33.Density) - Atmosphere_6.Density) * value_29
		Atmosphere_6.Offset = Atmosphere_6.Offset + (v_33.Offset - Atmosphere_6.Offset) * value_29
		local color_7 = v_33.Color
		local v_35 = color_7.R * B_7
		local v_36 = math.min(v_35, 1)
		v_35 = color_7.G * B_7
		local v_37 = math.min(v_35, 1)
		v_35 = color_7.B * B_7
		Atmosphere_6.Color = Atmosphere_6.Color:Lerp(Color3.new(v_36, v_37, (math.min(v_35, 1))), value_29)
		local Decay_3 = v_33.Decay
		local v_38 = Decay_3.R * B_7
		local v_39 = math.min(v_38, 1)
		v_38 = Decay_3.G * B_7
		local v_40 = math.min(v_38, 1)
		v_38 = Decay_3.B * B_7
		Atmosphere_6.Decay = Atmosphere_6.Decay:Lerp(Color3.new(v_39, v_40, (math.min(v_38, 1))), value_29)
		Atmosphere_6.Glare = Atmosphere_6.Glare * (1 - value_29)
		Atmosphere_6.Haze = Atmosphere_6.Haze + (math.max(Atmosphere_6.Haze, v_33.Haze) - Atmosphere_6.Haze) * value_29
		Atmosphere_5.SunRays = Atmosphere_5.SunRays * (1 - value_29)
	end
end

local Dark = require(Shared.Ghost).Fight.Dark
local Look = require(Shared.Ghost).Haunt.Look
local amount_3 = 0
local amount_4 = 0

local function setHaunt(self: number, param_2: number) --[[ Line: 433 ]]
	--[[
	Upvalues:
		[1] = amount_3
		[2] = amount_4
	--]]
	local v_41 = math.clamp(self, 0, 1)
	local v_42 = math.clamp(param_2, 0, 1)
	amount_3 = v_41
	amount_4 = v_42
end
pauseTable.setHaunt = setHaunt

local function withHaunt(ExposureCompensation, value_30: number) --[[ Line: 437 ]]
	--[[
	Upvalues:
		[1] = Look
		[2] = amount_3
		[3] = amount_4
	--]]
	local Dusk = Look.Dusk

	if Dusk and value_30 >= 12 then
		local value_31 = (Dusk.None - value_30) / (Dusk.None - Dusk.Full)
		local Ambient_2 = math.clamp(value_31, 0, 1)
	else
		local Ambient_2 = 0
	end

	local value_31 = Look.Ambient + (not Dusk and 0 or (Dusk.Ambient - Look.Ambient) * Ambient_2)
	ExposureCompensation.ExposureCompensation = ExposureCompensation.ExposureCompensation + (Look.Exposure + (not Dusk and 0 or Dusk.Exposure * Ambient_2)) * amount_3

	if amount_3 > 0 then
		ExposureCompensation.Brightness = ExposureCompensation.Brightness * Look.Light
	end

	local Ambient_2 = ExposureCompensation.Ambient
	local value_32 = 1 - (1 - value_31) * amount_3
	local v_43 = Ambient_2.R * value_32
	local value_33 = math.min(v_43, 1)
	v_43 = Ambient_2.G * value_32
	local v_44 = math.min(v_43, 1)
	v_43 = Ambient_2.B * value_32
	ExposureCompensation.Ambient = Color3.new(value_33, v_44, (math.min(v_43, 1)))
	local OutdoorAmbient_2 = ExposureCompensation.OutdoorAmbient
	value_33 = 1 - (1 - value_31) * amount_3
	v_43 = OutdoorAmbient_2.R * value_33
	local v_45 = math.min(v_43, 1)
	v_43 = OutdoorAmbient_2.G * value_33
	local v_46 = math.min(v_43, 1)
	v_43 = OutdoorAmbient_2.B * value_33
	ExposureCompensation.OutdoorAmbient = Color3.new(v_45, v_46, (math.min(v_43, 1)))
	local Atmosphere_7 = ExposureCompensation.Atmosphere
	Atmosphere_7.Density = Atmosphere_7.Density + (math.max(Atmosphere_7.Density, Look.Density) - Atmosphere_7.Density) * amount_4
	Atmosphere_7.Haze = Atmosphere_7.Haze + (math.max(Atmosphere_7.Haze, Look.Haze) - Atmosphere_7.Haze) * amount_4
	Atmosphere_7.Offset = Atmosphere_7.Offset + (Look.Offset - Atmosphere_7.Offset) * amount_4
	Atmosphere_7.Color = Atmosphere_7.Color:Lerp(Look.FogColour, amount_4)
	Atmosphere_7.Decay = Atmosphere_7.Decay:Lerp(Look.FogColour, amount_4)
	Atmosphere_7.Glare = Atmosphere_7.Glare * (1 - amount_4)
	ExposureCompensation.SunRays = ExposureCompensation.SunRays * (1 - amount_3)
end

local function withGhostDark(OutdoorAmbient_3, value_34: number) --[[ Line: 463 ]]
	--[[
	Upvalues:
		[1] = Dark
	--]]
	if value_34 > 0 then
		local function kept(value_35: number) --[[ Line: 467 ]]
			--[[
			Upvalues:
				[1] = value_34
			--]]
			local v_47 = 1 - (1 - value_35) * value_34
			return math.max(0.02, v_47)
		end

		local value_36 = 1 - (1 - Dark.Light) * value_34
		OutdoorAmbient_3.Brightness = OutdoorAmbient_3.Brightness * math.max(0.02, value_36)
		local Ambient_3 = OutdoorAmbient_3.Ambient
		local v_48 = 1 - (1 - Dark.Ambient) * value_34
		local value_37 = math.max(0.02, v_48)
		local v_49 = Ambient_3.R * value_37
		local v_50 = math.min(v_49, 1)
		local v_51 = Ambient_3.G * value_37
		local v_52 = math.min(v_51, 1)
		local v_53 = Ambient_3.B * value_37
		OutdoorAmbient_3.Ambient = Color3.new(v_50, v_52, (math.min(v_53, 1)))
		local OutdoorAmbient_4 = OutdoorAmbient_3.OutdoorAmbient
		local v_54 = 1 - (1 - Dark.Ambient) * value_34
		local value_38 = math.max(0.02, v_54)
		local v_55 = OutdoorAmbient_4.R * value_38
		local v_56 = math.min(v_55, 1)
		local v_57 = OutdoorAmbient_4.G * value_38
		local v_58 = math.min(v_57, 1)
		local v_59 = OutdoorAmbient_4.B * value_38
		OutdoorAmbient_3.OutdoorAmbient = Color3.new(v_56, v_58, (math.min(v_59, 1)))
		local value_39 = 1 - (1 - Dark.Lanterns) * value_34
		OutdoorAmbient_3.Lanterns = OutdoorAmbient_3.Lanterns * math.max(0.02, value_39)
		local Atmosphere_8 = OutdoorAmbient_3.Atmosphere
		local color_8 = Atmosphere_8.Color
		local v_60 = 1 - (1 - Dark.Air) * value_34
		local value_40 = math.max(0.02, v_60)
		local v_61 = color_8.R * value_40
		local v_62 = math.min(v_61, 1)
		local v_63 = color_8.G * value_40
		local v_64 = math.min(v_63, 1)
		local v_65 = color_8.B * value_40
		Atmosphere_8.Color = Color3.new(v_62, v_64, (math.min(v_65, 1)))
		local Decay_4 = Atmosphere_8.Decay
		local v_66 = 1 - (1 - Dark.Air) * value_34
		local value_41 = math.max(0.02, v_66)
		local v_67 = Decay_4.R * value_41
		local v_68 = math.min(v_67, 1)
		local v_69 = Decay_4.G * value_41
		local v_70 = math.min(v_69, 1)
		local v_71 = Decay_4.B * value_41
		Atmosphere_8.Decay = Color3.new(v_68, v_70, (math.min(v_71, 1)))
		local v_72 = Atmosphere_8.Density + Dark.Density * value_34
		Atmosphere_8.Density = math.min(1, v_72)
		local value_42 = 1 - value_34
		Atmosphere_8.Glare = Atmosphere_8.Glare * math.max(0, value_42)
		local value_43 = 1 - value_34
		OutdoorAmbient_3.SunRays = OutdoorAmbient_3.SunRays * math.max(0, value_43)
	end
end

local function mistShare() --[[ Line: 482 ]]
	--[[
	Upvalues:
		[1] = ArenaLayout
	--]]
	local v_73 = workspace.CurrentCamera
	local Boss = ArenaLayout.Boss

	if v_73 == nil or not Boss.Built then
		return 0
	end

	local position = v_73.CFrame.Position
	v_73 = Vector2.new(position.X - Boss.Centre.X, position.Z - Boss.Centre.Z).Magnitude
	local value_44 = (Boss.AirNone - v_73) / (Boss.AirNone - Boss.AirFull)
	local value_45 = math.clamp(value_44, 0, 1)

	if Boss.AirMainEase then
		value_44 = (Vector2.new(position.X, position.Z).Magnitude - ArenaLayout.GravelRadius) / Boss.AirMainEase
		value_45 = value_45 * math.clamp(value_44, 0, 1)
	end

	return value_45
end

local Place = ArenaLayout.Fog.Place
local flag_3 = ArenaLayout.Look == "Forest"

local function forestShare() --[[ Line: 507 ]]
	--[[
	Upvalues:
		[1] = flag_3
		[2] = Place
		[3] = ArenaLayout
	--]]
	local camera = workspace.CurrentCamera

	if not flag_3 or (Place == nil or camera == nil) then
		return 0
	end

	local v_74 = ArenaLayout.Forest
	local position_2 = camera.CFrame.Position
	local value_46 = position_2.X - v_74.Centre.X
	local value_47 = position_2.Z - v_74.Centre.Y

	if value_46 * value_46 + value_47 * value_47 > v_74.Radius * v_74.Radius then
		return 0
	end

	if v_74.Hill and ArenaLayout.hillAt(position_2.X, position_2.Z) >= Place.HillFrom * v_74.Hill.Top then
		return 0
	end

	v_74 = ArenaLayout.Beginners
	value_47 = position_2.X - v_74.Centre.X
	value_46 = position_2.Z - v_74.Centre.Z
	local value_48 = position_2.X * position_2.X + position_2.Z * position_2.Z
	local value_49 = math.sqrt(value_48) - ArenaLayout.GravelRadius
	value_48 = value_47 * value_47 + value_46 * value_46
	value_47 = math.sqrt(value_48) - v_74.Radius
	local v_75 = (math.min(value_49, value_47, ArenaLayout.safeDistance(position_2.X, position_2.Z)) - Place.From) / Place.Over
	value_49 = math.clamp(v_75, 0, 1)
	return value_49 * value_49 * (3 - value_49 * 2)
end

local amount_5 = 0
local amount_6 = 0
local value_50 = (-1 / 0)
local value_51 = os.clock()
local param_3 = 0
local entryTable = {}
local Lanterns = nil
local ColorShift_Top_4 = 0
local amount_7 = 0

local function forget() --[[ Line: 540 ]]
	--[[
	Upvalues:
		[1] = entryTable
		[2] = Lanterns
	--]]
	table.clear(entryTable)
	Lanterns = nil
end

local function moved(B_8, B_9) --[[ Line: 546 ]]
	if B_8 == nil then
		return true
	end

	if type(B_9) == "number" then
		local flag_4 = B_9 - B_8
		return math.abs(flag_4) > 0.001
	end

	if typeof(B_9) ~= "Color3" then
		return B_9 ~= B_8
	end

	local flag_4 = B_9.R - B_8.R

	if math.abs(flag_4) > 0.001 then
		local flag_5 = true
	else
		local flag_6 = B_9.G - B_8.G

		if math.abs(flag_6) > 0.001 then
			local flag_7 = true
		else
			flag_6 = B_9.B - B_8.B
			local v_76 = math.abs(flag_6) > 0.001
		end
	end

	return flag_4
end

local function set(param_4: userdata, flag_8: string, flag_9) --[[ Line: 559 ]]
	--[[
	Upvalues:
		[1] = entryTable
		[2] = moved
	--]]
	local entryState = entryTable[param_4]

	if entryState == nil then
		local v_77 = {}
		entryTable[param_4] = v_77
	end

	if moved(entryState[flag_8], flag_9) then
		entryState[flag_8] = flag_9
		param_4[flag_8] = flag_9
	end
end

local function apply(ColorShift_Top_5) --[[ Line: 572 ]]
	--[[
	Upvalues:
		[1] = Lighting
		[2] = entryTable
		[3] = moved
		[4] = param_3
		[5] = v_u_2
		[6] = UIState
		[7] = Graphics
		[8] = v_u_3
		[9] = Lanterns
		[10] = collection
		[11] = ColorShift_Top_4
	--]]
	local Lighting_2 = Lighting
	local v_78 = ColorShift_Top_5.Brightness
	local color_9 = entryTable[Lighting_2]

	if color_9 == nil then
		local v_79 = {}
		entryTable[Lighting_2] = v_79
	end

	if moved(color_9.Brightness, v_78) then
		color_9.Brightness = v_78
		Lighting_2.Brightness = v_78
	end

	v_78 = Lighting
	Lighting_2 = ColorShift_Top_5.ExposureCompensation + param_3
	color_9 = entryTable[v_78]

	if color_9 == nil then
		local v_80 = {}
		entryTable[v_78] = v_80
	end

	if moved(color_9.ExposureCompensation, Lighting_2) then
		color_9.ExposureCompensation = Lighting_2
		v_78.ExposureCompensation = Lighting_2
	end

	v_78 = Lighting
	local v_81 = ColorShift_Top_5.Ambient
	color_9 = entryTable[v_78]

	if color_9 == nil then
		local v_82 = {}
		entryTable[v_78] = v_82
	end

	if moved(color_9.Ambient, v_81) then
		color_9.Ambient = v_81
		v_78.Ambient = v_81
	end

	v_78 = Lighting
	v_81 = ColorShift_Top_5.OutdoorAmbient
	color_9 = entryTable[v_78]

	if color_9 == nil then
		local v_83 = {}
		entryTable[v_78] = v_83
	end

	if moved(color_9.OutdoorAmbient, v_81) then
		color_9.OutdoorAmbient = v_81
		v_78.OutdoorAmbient = v_81
	end

	v_78 = Lighting
	v_81 = ColorShift_Top_5.ColorShift_Top
	color_9 = entryTable[v_78]

	if color_9 == nil then
		local v_84 = {}
		entryTable[v_78] = v_84
	end

	if moved(color_9.ColorShift_Top, v_81) then
		color_9.ColorShift_Top = v_81
		v_78.ColorShift_Top = v_81
	end

	v_78 = Lighting:FindFirstChildOfClass("Atmosphere")

	if v_78 then
		for index_5, entry_2 in ColorShift_Top_5.Atmosphere do
			v_81 = entryTable[v_78]

			if v_81 == nil then
				local v_85 = {}
				entryTable[v_78] = v_85
			end

			if not moved(v_81[index_5], entry_2) then
				continue
			end

			v_81[index_5] = entry_2
			v_78[index_5] = entry_2
		end
	end

	v_78 = workspace.Terrain:FindFirstChildOfClass("Clouds")

	if v_78 then
		v_81 = ColorShift_Top_5.Clouds.Cover
		color_9 = entryTable[v_78]

		if color_9 == nil then
			local v_86 = {}
			entryTable[v_78] = v_86
		end

		if moved(color_9.Cover, v_81) then
			color_9.Cover = v_81
			v_78.Cover = v_81
		end

		v_81 = ColorShift_Top_5.Clouds.Density
		color_9 = entryTable[v_78]

		if color_9 == nil then
			local v_87 = {}
			entryTable[v_78] = v_87
		end

		if moved(color_9.Density, v_81) then
			color_9.Density = v_81
			v_78.Density = v_81
		end

		v_81 = ColorShift_Top_5.Clouds.Color
		color_9 = entryTable[v_78]

		if color_9 == nil then
			local v_88 = {}
			entryTable[v_78] = v_88
		end

		if moved(color_9.Color, v_81) then
			color_9.Color = v_81
			v_78.Color = v_81
		end
	end

	v_78 = v_u_2
	v_81 = ColorShift_Top_5.SunRays
	color_9 = entryTable[v_78]

	if color_9 == nil then
		local v_89 = {}
		entryTable[v_78] = v_89
	end

	if moved(color_9.Intensity, v_81) then
		color_9.Intensity = v_81
		v_78.Intensity = v_81
	end

	if not UIState.ImpactFrame then
		if ColorShift_Top_5.SunRays > 0.001 then
			local v_90 = Graphics.get("SunRays") == true
		else
			local flag_10 = false
		end

		color_9 = entryTable[v_u_2]

		if color_9 == nil then
			local v_91 = {}
			entryTable[v_78] = v_91
		end

		if moved(color_9.Enabled, v_81) then
			color_9.Enabled = v_81
			v_78.Enabled = v_81
		end
	end

	v_78 = v_u_3
	v_81 = ColorShift_Top_5.Grade.Saturation
	color_9 = entryTable[v_78]

	if color_9 == nil then
		local v_92 = {}
		entryTable[v_78] = v_92
	end

	if moved(color_9.Saturation, v_81) then
		color_9.Saturation = v_81
		v_78.Saturation = v_81
	end

	v_78 = v_u_3
	v_81 = ColorShift_Top_5.Grade.Contrast
	color_9 = entryTable[v_78]

	if color_9 == nil then
		local v_93 = {}
		entryTable[v_78] = v_93
	end

	if moved(color_9.Contrast, v_81) then
		color_9.Contrast = v_81
		v_78.Contrast = v_81
	end

	v_78 = v_u_3
	v_81 = ColorShift_Top_5.Grade.Tint
	color_9 = entryTable[v_78]

	if color_9 == nil then
		local v_94 = {}
		entryTable[v_78] = v_94
	end

	if moved(color_9.TintColor, v_81) then
		color_9.TintColor = v_81
		v_78.TintColor = v_81
	end

	if Lanterns ~= nil and #collection == ColorShift_Top_4 then
		local flag_11 = v_78 - Lanterns

		if math.abs(flag_11) <= 0.001 then
			return
		end
	end

	v_81 = #collection
	Lanterns = ColorShift_Top_5.Lanterns
	ColorShift_Top_4 = v_81

	for index_6, collection_4 in collection do
		collection_4.Brightness = v_78
		collection_4.Range = 8 + 2.5 * v_78
	end
end

local param_5 = false

local function update(param_6: number) --[[ Line: 612 ]]
	--[[
	Upvalues:
		[1] = Underwater
		[2] = param_5
		[3] = SkyEvents
		[4] = amount_7
		[5] = entryTable
		[6] = Lanterns
		[7] = Hour
		[8] = capturedVar_u_1
		[9] = Finish
		[10] = DayNight
		[11] = Lighting
		[12] = moved
		[13] = lookAt
		[14] = EnvSpecular_2
		[15] = WeatherPlan
		[16] = Weather
		[17] = Indoors
		[18] = value_50
		[19] = amount_6
		[20] = forestShare
		[21] = Graphics
		[22] = value_51
		[23] = amount_5
		[24] = Place
		[25] = value
		[26] = UIState
		[27] = withWeather
		[28] = MainAir
		[29] = flag
		[30] = ReplicatedStorage
		[31] = state_table
		[32] = Density
		[33] = Atmosphere
		[34] = withBloodMoon
		[35] = withEclipse
		[36] = withMist
		[37] = mistShare
		[38] = withGhostDark
		[39] = HazeUnderSky
		[40] = underSky
		[41] = withHaunt
		[42] = apply
		[43] = Sky
	--]]
	Underwater.step(param_6, param_5)

	if param_5 then
		SkyEvents.hide()
	else
		local amount_8 = os.clock()

		if amount_7 <= amount_8 then
			amount_7 = amount_8 + 2
			table.clear(entryTable)
			Lanterns = nil
		end

		local ClockTime = workspace:GetServerTimeNow()
		local v_95 = capturedVar_u_1

		if not v_95 then
			if Finish and ClockTime < Finish.Finish then
				v_95 = Finish.Hour
			else
				v_95 = nil
			end

			if not v_95 then
				local v_97 = ClockTime % (DayNight.DayLength + DayNight.NightLength)

				if v_97 < DayNight.DayLength then
					v_95 = 6 + 12 * v_97 / DayNight.DayLength
				else
					v_95 = (18 + 12 * (v_97 - DayNight.DayLength) / DayNight.NightLength) % 24
				end
			end
		end

		Hour = v_95
		v_95 = Lighting
		local v_97 = Hour
		ClockTime = entryTable[v_95]

		if ClockTime == nil then
			local v_98 = {}
			entryTable[v_95] = v_98
		end

		if moved(ClockTime.ClockTime, v_97) then
			ClockTime.ClockTime = v_97
			v_95.ClockTime = v_97
		end

		v_97 = lookAt(Hour)
		v_95 = not EnvSpecular_2.Sky and 1 or WeatherPlan.cloudiness(workspace:GetServerTimeNow())
		local value_52 = Weather.isCalm() and 0 or 1 - Indoors.share()

		if amount_8 - value_50 >= 0.2 then
			value_50 = amount_8
			local EnvSpecular = forestShare()
			local value_53 = Graphics.get("FogPlace") * value_52
			amount_6 = math.max(EnvSpecular, value_53)
		end

		local value_53 = amount_8 - value_51
		local EnvSpecular = math.min(value_53, 0.5)
		value_51 = amount_8
		amount_8 = amount_5
		value_53 = amount_6 - amount_5
		local amount_9 = -EnvSpecular / (not Place and 1 or Place.Ease)
		amount_5 = amount_8 + value_53 * (1 - math.exp(amount_9))
		amount_9 = value
		value_53 = value

		if Place then
			amount_8 = Place.Main[1] + (Place.Main[2] - Place.Main[1]) * v_95
			EnvSpecular = Place.Forest[1] + (Place.Forest[2] - Place.Forest[1]) * v_95
			amount_9 = value * (amount_8 + (EnvSpecular - amount_8) * amount_5)

			if Place.MainFar then
				amount_8 = Place.MainFar[1] + (Place.MainFar[2] - Place.MainFar[1]) * v_95
			end

			value_53 = value * (amount_8 + (EnvSpecular - amount_8) * amount_5)
		end

		if EnvSpecular_2.Sky and value > 0 then
			v_3.Cover = v_97.Clouds.Cover + (math.min(v_97.Clouds.Cover, EnvSpecular_2.Sky.ClearClouds) - v_97.Clouds.Cover) * (1 - v_95) * value
		end

		local DensityTable = value * v_95
		local amount_10 = math.max(DensityTable, amount_9)

		if not UIState.InDojo then
			withWeather(v_97, EnvSpecular_2, value * v_95, amount_9, value_53)

			if MainAir then
				v_5.Density = v_97.Atmosphere.Density * (1 - (1 - MainAir) * (1 - amount_5) * (1 - v_95) * value)
			end

			local v_99 = EnvSpecular_2.Sky

			if v_99 then
				v_99 = EnvSpecular_2.Sky.Air
			end

			if v_99 and (v_95 > 0 and (value > 0 and not (flag and ReplicatedStorage:GetAttribute("StudioSkyAirOff")))) then
				value_53 = value * v_95
				local Atmosphere_9 = v_97.Atmosphere
				local color_10 = v_97.Clouds.Color
				local Warm = v_99.Warm
				local Lighting_3 = color_10.R * Warm.X
				local Atmosphere_10 = math.min(1, Lighting_3)
				Lighting_3 = color_10.G * Warm.Y
				local value_54 = math.min(1, Lighting_3)
				Lighting_3 = color_10.B * Warm.Z
				local color_11 = Color3.new(Atmosphere_10, value_54, (math.min(1, Lighting_3)))
				Atmosphere_9.Color = Atmosphere_9.Color:Lerp(color_11, value_53 * v_99.Share)
				Atmosphere_9.Decay = Atmosphere_9.Decay:Lerp(color_11, value_53 * v_99.Share)
				Atmosphere_9.Haze = Atmosphere_9.Haze + (math.max(Atmosphere_9.Haze, v_99.Haze) - Atmosphere_9.Haze) * value_53
			end
		end

		local value_54 = 0.5 * Indoors.share()
		local Atmosphere_10 = v_97.Atmosphere
		DensityTable = state_table

		if value_54 > 0 then
			DensityTable.Density = Atmosphere_10.Density
			DensityTable.Offset = Atmosphere_10.Offset
			DensityTable.Haze = Atmosphere_10.Haze
			DensityTable.Glare = Atmosphere_10.Glare
			DensityTable.Color = Atmosphere_10.Color
			DensityTable.Decay = Atmosphere_10.Decay
		end

		withWeather(v_97, Weather.spec(), Weather.strength())

		if value_54 > 0 then
			Atmosphere_10.Density = Atmosphere_10.Density + (DensityTable.Density - Atmosphere_10.Density) * value_54
			Atmosphere_10.Offset = Atmosphere_10.Offset + (DensityTable.Offset - Atmosphere_10.Offset) * value_54
			Atmosphere_10.Haze = Atmosphere_10.Haze + (DensityTable.Haze - Atmosphere_10.Haze) * value_54
			Atmosphere_10.Glare = Atmosphere_10.Glare + (DensityTable.Glare - Atmosphere_10.Glare) * value_54
			Atmosphere_10.Color = Atmosphere_10.Color:Lerp(DensityTable.Color, value_54)
			Atmosphere_10.Decay = Atmosphere_10.Decay:Lerp(DensityTable.Decay, value_54)
		end

		DensityTable, Atmosphere_10, value_54 = SkyEvents.shares(Hour)
		Density = DensityTable
		Atmosphere = Atmosphere_10
		withBloodMoon(v_97, DensityTable)
		withEclipse(v_97, Atmosphere_10)
		withMist(v_97, (mistShare()))
		withGhostDark(v_97, UIState.GhostDark)
		v_97.ExposureCompensation = v_97.ExposureCompensation + Weather.flash()
		EnvSpecular = Weather.spec()
		amount_8 = Weather.strength()
		local Lighting_3 = 1
		amount_9 = 0.5

		if amount_10 > 0 then
			Lighting_3 = Lighting_3 + ((EnvSpecular_2.EnvDiffuse or 1) * 1 - Lighting_3) * amount_10
			amount_9 = amount_9 + ((EnvSpecular_2.EnvSpecular or 1) * 0.5 - amount_9) * amount_10
		end

		if EnvSpecular and amount_8 > 0 then
			amount_10 = 1 - (1 - amount_8) ^ (EnvSpecular.AirLead or 1)
			amount_8 = (EnvSpecular.EnvDiffuse or 1) * 1
			Lighting_3 = Lighting_3 + (math.min(Lighting_3, amount_8) - Lighting_3) * amount_10
			amount_8 = (EnvSpecular.EnvSpecular or 1) * 0.5
			amount_9 = amount_9 + (math.min(amount_9, amount_8) - amount_9) * amount_10
		else
			amount_10 = 0
		end

		if HazeUnderSky and not (flag and ReplicatedStorage:GetAttribute("StudioHazeUnderSkyOff")) then
			underSky(v_97, Hour, Lighting_3)
		end

		amount_8 = Graphics.get("FogDensity") * value_52

		if v_97.Atmosphere.Density < amount_8 then
			v_97.Atmosphere.Density = amount_8
		end

		if UIState.InDojo then
			local Atmosphere_11 = v_97.Atmosphere
			Atmosphere_11.Density = 0
			Atmosphere_11.Haze = 0
			Atmosphere_11.Glare = 0
			Atmosphere_11.Offset = 0
		end

		withHaunt(v_97, Hour)
		Underwater.compose(v_97)
		local Brightness = UIState.Settings.Brightness

		if type(Brightness) == "number" and (Brightness > 0 and Brightness ~= 1) then
			v_97.ExposureCompensation = v_97.ExposureCompensation + math.log(Brightness, 2)
		end

		apply(v_97)
		v_97 = Lighting
		Brightness = entryTable[v_97]

		if Brightness == nil then
			local v_100 = {}
			entryTable[v_97] = v_100
		end

		if moved(Brightness.EnvironmentDiffuseScale, Lighting_3) then
			Brightness.EnvironmentDiffuseScale = Lighting_3
			v_97.EnvironmentDiffuseScale = Lighting_3
		end

		Lighting_3 = Lighting
		v_97 = entryTable[Lighting_3]

		if v_97 == nil then
			local v_101 = {}
			entryTable[Lighting_3] = v_101
		end

		if moved(v_97.EnvironmentSpecularScale, amount_9) then
			v_97.EnvironmentSpecularScale = amount_9
			Lighting_3.EnvironmentSpecularScale = amount_9
		end

		if EnvSpecular then
			local HideSunMoon = EnvSpecular.HideSunMoon
		else
			Lighting_3 = nil
		end

		if Lighting_3 == nil or amount_10 <= 0 then
			local flag_12 = false
		else
			local v_102 = Lighting_3 <= amount_10
		end

		local flag_13 = not amount_9
		local CelestialBodiesShown = entryTable[Sky]

		if CelestialBodiesShown == nil then
			local v_103 = {}
			entryTable[EnvSpecular] = v_103
		end

		if moved(CelestialBodiesShown.CelestialBodiesShown, flag_13) then
			CelestialBodiesShown.CelestialBodiesShown = flag_13
			EnvSpecular.CelestialBodiesShown = flag_13
		end

		SkyEvents.draw(DensityTable, value_54, Atmosphere_10)
	end
end

local function pause(self_2: boolean) --[[ Line: 786 ]]
	--[[
	Upvalues:
		[1] = param_5
		[2] = Underwater
		[3] = entryTable
		[4] = Lanterns
	--]]
	param_5 = self_2

	if self_2 then
		Underwater.step(0, true)
	end

	if not self_2 then
		table.clear(entryTable)
		Lanterns = nil
	end
end
pauseTable.pause = pause

local function setExposureOffset(self_3: number) --[[ Line: 796 ]]
	--[[
	Upvalues:
		[1] = param_3
	--]]
	param_3 = self_3
end
pauseTable.setExposureOffset = setExposureOffset

local function impactStops() --[[ Line: 804 ]]
	--[[
	Upvalues:
		[1] = DayNight
		[2] = Hour
		[3] = Weather
		[4] = BloodMoon
		[5] = Density
		[6] = Eclipse
		[7] = Atmosphere
	--]]
	local ImpactTable = DayNight.Impact
	local value_55 = ImpactTable[1][2]

	for index_7 = 1, #ImpactTable - 1 do
		local entryData = ImpactTable[index_7]
		local entry_3 = ImpactTable[index_7 + 1]

		if Hour < entryData[1] or Hour > entry_3[1] then
			continue
		end

		local value_56 = (entry_3[2] - entryData[2]) * (Hour - entryData[1])
		local value_57 = entry_3[1] - entryData[1]
		local v_104 = entryData[2] + value_56 / math.max(value_57, 0.001)
		break
	end

	ImpactTable = Weather.spec()
	return value_55 + (not ImpactTable and 0 or ImpactTable.Impact * Weather.strength()) + BloodMoon.Impact * Density + Eclipse.Impact * Atmosphere
end
pauseTable.impactStops = impactStops

local function hold(self_4: number?) --[[ Line: 820 ]]
	--[[
	Upvalues:
		[1] = capturedVar_u_1
	--]]
	local v_105

	if self_4 then
		v_105 = self_4 % 24
	else
		v_105 = nil
	end

	capturedVar_u_1 = v_105
end
pauseTable.hold = hold

local function readForced() --[[ Line: 826 ]]
	--[[
	Upvalues:
		[1] = ReplicatedStorage
		[2] = HttpService
		[3] = Finish
	--]]
	local v_106 = ReplicatedStorage:GetAttribute("ForcedHour")
	local ForcedHour = type(v_106) ~= "string" and "" or v_106
	local Finish_2
	v_106, Finish_2 = pcall(HttpService.JSONDecode, HttpService, ForcedHour)

	if v_106 and type(Finish_2) == "table" then
		v_106 = Finish_2.Hour

		if type(v_106) == "number" then
			v_106 = Finish_2.Finish

			if type(v_106) ~= "number" then
				Finish_2 = nil
			end
		else
			Finish_2 = nil
		end
	else
		Finish_2 = nil
	end

	Finish = Finish_2
end

local function heldHour() --[[ Line: 833 ]]
	--[[
	Upvalues:
		[1] = capturedVar_u_1
	--]]
	return capturedVar_u_1
end
pauseTable.heldHour = heldHour

local function start() --[[ Line: 837 ]]
	--[[
	Upvalues:
		[1] = Underwater
		[2] = Lighting
		[3] = Sky
		[4] = DayNight
		[5] = v_u_2
		[6] = v_u_3
		[7] = Await
		[8] = collection
		[9] = readForced
		[10] = ReplicatedStorage
		[11] = RunService
		[12] = update
		[13] = capturedVar_u_1
		[14] = pauseTable
		[15] = Hour
		[16] = Density
		[17] = Atmosphere
		[18] = param_5
	--]]
	Underwater.start()
	local Sky_2 = Lighting:FindFirstChildOfClass("Sky")

	if Sky_2 == nil then
		Sky_2 = Instance.new("Sky")
		Sky_2.Parent = Lighting
	end

	Sky = Sky_2
	Sky.CelestialBodiesShown = true
	Sky.StarCount = DayNight.Sky.StarCount
	Sky.SunAngularSize = DayNight.Sky.SunAngularSize
	Sky.MoonAngularSize = DayNight.Sky.MoonAngularSize
	v_u_2 = Instance.new("SunRaysEffect")
	v_u_2.Name = "SkySunRays"
	v_u_2.Spread = 0.55
	v_u_2.Intensity = 0
	v_u_2.Parent = Lighting
	v_u_3 = Instance.new("ColorCorrectionEffect")
	v_u_3.Name = "TimeGrade"
	v_u_3.Parent = Lighting
	task.spawn(function() --[[ Line: 861 ]]
		--[[
		Upvalues:
			[1] = Await
			[2] = collection
		--]]
		local DescendantAdded = Await.arena()

		local function found(Parent: userdata) --[[ Line: 863 ]]
			--[[
			Upvalues:
				[1] = collection
			--]]
			if Parent:IsA("PointLight") and (Parent.Parent and (Parent.Parent.Name == "LightBox" and not table.find(collection, Parent))) then
				table.insert(collection, Parent)
			end
		end

		DescendantAdded.DescendantAdded:Connect(found)

		for index_8, Parent_2 in DescendantAdded:GetDescendants() do
			if not Parent_2:IsA("PointLight") or (not Parent_2.Parent or (Parent_2.Parent.Name ~= "LightBox" or table.find(collection, Parent_2))) then
				continue
			end

			table.insert(collection, Parent_2)
		end
	end)
	readForced()
	ReplicatedStorage:GetAttributeChangedSignal("ForcedHour"):Connect(readForced)
	RunService.RenderStepped:Connect(update)

	if RunService:IsStudio() then
		local StudioTimeInput = Instance.new("BindableFunction")
		StudioTimeInput.Name = "StudioTimeInput"

		local function OnInvoke(self_5: string, value_58) --[[ Line: 881 ]]
			--[[
			Upvalues:
				[1] = capturedVar_u_1
				[2] = pauseTable
				[3] = Hour
				[4] = Density
				[5] = Atmosphere
				[6] = param_5
			--]]
			if self_5 == "Hour" and type(value_58) == "number" then
				capturedVar_u_1 = value_58 % 24
			elseif self_5 == "Clear" then
				capturedVar_u_1 = nil
			elseif self_5 == "Pause" then
				pauseTable.pause(value_58 == true)
			end

			return {
				nil,
				["table"] = nil,
				["number"] = nil,
				["mixInto"] = nil,
				["Keys"] = nil,
				["Hour"] = Hour,
				["Held"] = capturedVar_u_1 ~= nil,
				["BloodMoon"] = Density,
				["Eclipse"] = Atmosphere,
				["Paused"] = param_5
			}
		end
		StudioTimeInput.OnInvoke = OnInvoke

		StudioTimeInput.Parent = ReplicatedStorage
	end
end
pauseTable.start = start

return pauseTable
