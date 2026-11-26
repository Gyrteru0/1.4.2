-- [[ game.StarterPlayer.StarterPlayerScripts.Client.Map ]]
-- Decompiled with x2125.xyz
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local AssetService = game:GetService("AssetService")
local GuiService = game:GetService("GuiService")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local ArenaLayout = require(Shared.ArenaLayout)
local Bonfires = require(Shared.Bonfires)
local Exploring = require(Shared.Exploring)
local Outposts = require(Shared.Outposts)
local Ghost = require(Shared.Ghost)
local Lang = require(Shared.Lang)
local BehindWarning = require(script.Parent.BehindWarning)
local CameraLock = require(script.Parent.CameraLock)
local ConfirmBox = require(script.Parent.ConfirmBox)
local Hud = require(script.Parent.Hud)
local InputMode = require(script.Parent.InputMode)
local JapaneseText = require(script.Parent.JapaneseText)
local Language = require(script.Parent.Language)
local Loading = require(script.Parent.Loading)
local Outposts_2 = require(script.Parent.Outposts)
local ScreenScale = require(script.Parent.ScreenScale)
local SwordController = require(script.Parent.SwordController)
local UIState = require(script.Parent.UIState)
local mark = Lang.mark
local t = Language.t
local color = Color3.fromRGB(245, 242, 235)
local color_2 = Color3.fromRGB(26, 24, 22)
Color3.fromRGB(96, 92, 86)
local color_3 = Color3.fromRGB(188, 34, 40)
local color_4 = Color3.fromRGB(226, 112, 40)
local color_5 = Color3.fromRGB(214, 208, 198)
local color_6 = Color3.fromRGB(240, 96, 92)
local entry = { 245, 242, 235 }
local capturedVar_u_1 = { 26, 24, 22 }
local entryTable = { 124, 112, 98 }
local entryState = { 150, 154, 160 }
local capturedVar_u_2 = { 140, 162, 172 }
local capturedVar_u_3 = { 70, 94, 108 }
local capturedVar_u_4 = { 178, 156, 124 }
local capturedVar_u_5 = { 236, 229, 214 }
local capturedVar_u_6 = { 176, 58, 46 }
local capturedVar_u_7 = { 190, 190, 186 }
local config = {
	["Trees"] = nil,
	["GetChildren"] = nil,
	["Model"] = nil,
	["Pine"] = { 104, 124, 100 },
	["Sakura"] = { 196, 146, 156 },
	["Dead"] = { 92, 86, 82 }
}
local capturedVar_u_8 = { 112, 140, 88 }
local localPlayer = Players.LocalPlayer
local refreshTable = {}
local Map = nil
local Sheet = nil
local v_u_9 = nil
local v_u_10 = nil
local Marks = nil
local v_u_11 = nil
local Waiting = nil
local Hint = nil
local Column = nil
local param = 72
local gui = nil
local flag = false
local Regular = nil
local Map_2 = nil
local flag_2 = nil
local flag_3 = nil
local flag_4 = true
local flag_5 = false
local flag_6 = false
local capturedVar_u_12 = Exploring.newGrid()
local flag_7 = true
local amount = (-1 / 0)
local collection = {}
local flag_8 = false
local flag_9 = nil
local param_2 = nil
local amount_2 = 0
local text = ""
local amount_3 = 0
local MapOrigin = Exploring.MapOrigin
local value = Exploring.MapSize / 512

local function toPixel(value_2: number, value_3: number) --[[ Line: 213 ]]
	--[[
	Upvalues:
		[1] = MapOrigin
		[2] = value
	--]]
	return (value_2 - MapOrigin.X) / value, (value_3 - MapOrigin.Y) / value
end

local capturedVar_u_13 = buffer.create(0)

local function blend(value_4: number, value_5: number, entityState, value_6: number) --[[ Line: 224 ]]
	--[[
	Upvalues:
		[1] = capturedVar_u_13
	--]]
	if value_6 <= 0.004 or (value_4 < 0 or (value_5 < 0 or (value_4 >= 512 or value_5 >= 512))) then
		return
	else
		local value_7 = (value_5 * 512 + value_4) * 4
		local value_8, v_14, _

		if value_6 >= 1 then
			value_8 = capturedVar_u_13
			buffer.writeu8(value_8, value_7, entityState[1])
			value_8 = value_7 + 1
			buffer.writeu8(capturedVar_u_13, value_8, entityState[2])
			local v_15 = value_7 + 2
			buffer.writeu8(capturedVar_u_13, v_15, entityState[3])
		else
			for index = 0, 2 do
				v_14 = value_7 + index
				value_8 = buffer.readu8(capturedVar_u_13, v_14)
				v_14 = value_7 + index
				local v_16 = value_8 + (entityState[index + 1] - value_8) * value_6 + 0.5
				value_8 = math.floor(v_16)
				buffer.writeu8(capturedVar_u_13, v_14, value_8)
			end
		end
	end
end

local function capsule(value_9: number, value_10: number, value_11: number, value_12: number, value_13: number, value_14: number, param_3, value_15: number) --[[ Line: 242 ]]
	--[[
	Upvalues:
		[1] = blend
	--]]
	local value_16 = math.max(value_13, value_14) + 1
	local value_17 = math.min(value_9, value_11) - value_16
	local v_17 = math.floor(value_17)
	value_17 = math.max(value_9, value_11) + value_16
	local v_18 = math.ceil(value_17)
	value_17 = math.min(value_10, value_12) - value_16
	local v_19 = math.floor(value_17)
	value_17 = math.max(value_10, value_12) + value_16
	value_16 = math.ceil(value_17)
	value_17 = value_11 - value_9
	local value_18 = value_12 - value_10
	local value_19 = value_17 * value_17 + value_18 * value_18
	local value_20 = math.max(value_19, 1e-6)

	for index_2 = math.max(0, v_19), math.min(511, value_16) do
		for index_3 = math.max(0, v_17), math.min(511, v_18) do
			value_19 = index_3 + 0.5 - value_9
			local value_21 = index_2 + 0.5 - value_10
			local value_22 = (value_19 * value_17 + value_21 * value_18) / value_20
			local value_23 = math.clamp(value_22, 0, 1)
			value_22 = value_19 - value_17 * value_23
			value_19 = value_21 - value_18 * value_23
			value_21 = value_13 + (value_14 - value_13) * value_23 + 0.5
			value_23 = value_22 * value_22 + value_19 * value_19
			value_22 = value_21 - math.sqrt(value_23)
			value_23 = math.clamp(value_22, 0, 1)

			if value_23 <= 0 then
				continue
			end

			blend(index_3, index_2, param_3, value_23 * value_15)
		end
	end
end

local function disc(value_24: number, value_25: number, value_26: number, param_4, value_27: number) --[[ Line: 261 ]]
	--[[
	Upvalues:
		[1] = blend
	--]]
	local v_20 = value_25 - value_26 - 1
	local v_21 = math.floor(v_20)
	v_20 = math.max(0, v_21)
	v_21 = value_25 + value_26 + 1
	local v_22 = math.ceil(v_21)

	for index_4 = v_20, math.min(511, v_22) do
		v_21 = value_24 - value_26 - 1
		local value_28 = math.floor(v_21)
		v_21 = math.max(0, value_28)
		value_28 = value_24 + value_26 + 1
		local v_23 = math.ceil(value_28)

		for index_5 = v_21, math.min(511, v_23) do
			value_28 = index_5 + 0.5 - value_24
			local value_29 = index_4 + 0.5 - value_25
			local value_30 = value_26 + 0.5
			local value_31 = value_28 * value_28 + value_29 * value_29
			value_29 = value_30 - math.sqrt(value_31)
			value_31 = math.clamp(value_29, 0, 1)

			if value_31 <= 0 then
				continue
			end

			blend(index_5, index_4, param_4, value_31 * value_27)
		end
	end
end

local function ring(value_32: number, value_33: number, value_34: number, value_35: number, param_5, value_36: number) --[[ Line: 273 ]]
	--[[
	Upvalues:
		[1] = blend
	--]]
	local value_37 = value_34 + value_35 + 1
	local v_24 = value_33 - value_37
	local v_25 = math.floor(v_24)
	v_24 = math.max(0, v_25)
	v_25 = value_33 + value_37
	local v_26 = math.ceil(v_25)

	for index_6 = v_24, math.min(511, v_26) do
		v_25 = value_32 - value_37
		local value_38 = math.floor(v_25)
		v_25 = math.max(0, value_38)
		value_38 = value_32 + value_37
		local v_27 = math.ceil(value_38)

		for index_7 = v_25, math.min(511, v_27) do
			value_38 = index_7 + 0.5 - value_32
			local value_39 = index_6 + 0.5 - value_33
			local value_40 = value_35 / 2 + 0.5
			local value_41 = value_38 * value_38 + value_39 * value_39
			value_39 = math.sqrt(value_41) - value_34
			value_41 = value_40 - math.abs(value_39)
			value_40 = math.clamp(value_41, 0, 1)

			if value_40 <= 0 then
				continue
			end

			blend(index_7, index_6, param_5, value_40 * value_36)
		end
	end
end

local function box(value_42: number, value_43: number, delta: userdata, param_6: number, param_7, value_44: number) --[[ Line: 287 ]]
	--[[
	Upvalues:
		[1] = blend
	--]]
	local value_45 = math.cos(param_6)
	local value_46 = math.sin(param_6)
	local value_47 = delta.Magnitude + 1
	local v_28 = value_43 - value_47
	local v_29 = math.floor(v_28)
	v_28 = math.max(0, v_29)
	v_29 = value_43 + value_47
	local v_30 = math.ceil(v_29)

	for index_8 = v_28, math.min(511, v_30) do
		v_29 = value_42 - value_47
		local value_48 = math.floor(v_29)
		v_29 = math.max(0, value_48)
		value_48 = value_42 + value_47
		local v_31 = math.ceil(value_48)

		for index_9 = v_29, math.min(511, v_31) do
			value_48 = index_9 + 0.5 - value_42
			local value_49 = index_8 + 0.5 - value_43
			local value_50 = value_48 * value_45 + value_49 * value_46
			local value_51 = -value_48 * value_46 + value_49 * value_45
			value_49 = delta.X - math.abs(value_50)
			value_50 = delta.Y - math.abs(value_51)
			value_51 = math.min(value_49, value_50) + 0.5
			value_50 = math.clamp(value_51, 0, 1)

			if value_50 <= 0 then
				continue
			end

			blend(index_9, index_8, param_7, value_50 * value_44)
		end
	end
end

local function polyline(entityStateTable, value_52: number, param_8, param_9: number, value_53: number?, value_54: number?) --[[ Line: 304 ]]
	--[[
	Upvalues:
		[1] = MapOrigin
		[2] = value
		[3] = capsule
	--]]
	local amount_4 = 0

	for index_10 = 1, #entityStateTable - 1 do
		local value_55 = (entityStateTable[index_10].X - MapOrigin.X) / value
		local value_56 = (entityStateTable[index_10].Y - MapOrigin.Y) / value
		local value_57 = (entityStateTable[index_10 + 1].X - MapOrigin.X) / value
		local value_58 = (entityStateTable[index_10 + 1].Y - MapOrigin.Y) / value
		local value_59 = (value_57 - value_55) ^ 2 + (value_58 - value_56) ^ 2
		local value_60 = math.sqrt(value_59)

		if value_53 and (value_54 and value_60 > 0) then
			value_59 = value_53 + value_54

			while 0 < value_60 do
				local value_61 = (amount_4 + value_63) % value_59

				if value_61 < value_53 then
					local v_32 = value_63 + value_53 - value_61
					local value_62 = math.min(value_60, v_32)
					capsule(value_55 + (value_57 - value_55) * value_63 / value_60, value_56 + (value_58 - value_56) * value_63 / value_60, value_55 + (value_57 - value_55) * value_62 / value_60, value_56 + (value_58 - value_56) * value_62 / value_60, value_52 / 2, value_52 / 2, param_8, param_9)
					local value_63 = value_62
				else
					local value_63 = value_63 + (value_59 - value_61)
				end
			end
		else
			capsule(value_55, value_56, value_57, value_58, value_52 / 2, value_52 / 2, param_8, param_9)
		end

		amount_4 = amount_4 + value_60
	end
end

local function course(entityStateState, param_10, param_11, param_12: number?, value_64: number?) --[[ Line: 332 ]]
	--[[
	Upvalues:
		[1] = value
		[2] = MapOrigin
		[3] = capsule
	--]]
	local function radius(entityStateData) --[[ Line: 333 ]]
		--[[
		Upvalues:
			[1] = value
			[2] = value_64
		--]]
		local v_33 = entityStateData[3] / value
		local param_13 = value_64 or 0.6
		return math.max(v_33, param_13)
	end

	for index_11 = param_11 and 1 or 2, 2 do
		for index_12 = 1, #entityStateState - 1 do
			local entryData = entityStateState[index_12]
			local entry_2 = entityStateState[index_12 + 1]
			local v_34 = (entryData[1] - MapOrigin.X) / value
			local v_35 = (entryData[2] - MapOrigin.Y) / value
			local v_36 = (entry_2[1] - MapOrigin.X) / value
			local v_37 = (entry_2[2] - MapOrigin.Y) / value
			local value_65 = index_11 == 1 and (param_12 or 1) or 0
			local value_66 = entryData[3] / value
			local v_38 = math.max(value_66, value_64 or 0.6) + value_65
			local value_67 = entry_2[3] / value
			local v_39 = math.max(value_67, value_64 or 0.6) + value_65
			local param_14

			if index_11 == 1 then
				param_14 = param_11
			else
				param_14 = param_10
			end

			capsule(v_34, v_35, v_36, v_37, v_38, v_39, param_14, 1)
		end
	end
end

local function drawHeights(value_68: number) --[[ Line: 349 ]]
	--[[
	Upvalues:
		[1] = value_128
		[2] = MapOrigin
		[3] = ArenaLayout
		[4] = value
		[5] = entry
		[6] = entryState
		[7] = entryTable
		[8] = capturedVar_u_13
	--]]
	local value_69 = value_128 / 128
	local entry_3 = table.create(16641, 0)
	local value_70 = os.clock()
	local value_71, value_72, value_73, value_74

	for index_13 = 0, 128 do
		for index_14 = 0, 128 do
			value_71 = MapOrigin.X + index_14 * value_69
			value_72 = MapOrigin.Y + index_13 * value_69
			value_73 = index_13 * 129 + index_14 + 1
			value_74 = ArenaLayout.groundAt(value_71, value_72)
			local entry_4 = ArenaLayout.mountainAt(value_71, value_72)
			entry_3[value_73] = math.max(value_74, entry_4, ArenaLayout.rangeAt(value_71, value_72))
		end

		if os.clock() - value_70 <= 0.004 then
			continue
		end

		task.wait()
		value_70 = os.clock()
	end

	local entry_5 = table.create(16641, 0)
	local entry_4 = table.create(16641, 0)
	local value_75

	for index_15 = 0, 128 do
		for index_16 = 0, 128 do
			value_74 = index_16 - 1
			value_73 = math.max(value_74, 0)
			value_74 = index_16 + 1
			value_72 = math.min(value_74, 128)
			value_74 = index_15 - 1
			value_71 = math.max(value_74, 0)
			value_74 = index_15 + 1
			value_75 = math.min(value_74, 128)
			value_74 = index_15 * 129 + index_16 + 1
			entry_5[value_74] = (entry_3[index_15 * 129 + value_72 + 1] - entry_3[index_15 * 129 + value_73 + 1]) / ((value_72 - value_73) * value_69)
			entry_4[value_74] = (entry_3[value_75 * 129 + index_16 + 1] - entry_3[value_71 * 129 + index_16 + 1]) / ((value_75 - value_71) * value_69)
		end
	end

	for index_17 = 0, 511 do
		value_75 = (index_17 + 0.5) * value / value_69
		value_74 = math.floor(value_75)
		value_71 = math.min(value_74, 127)
		value_74 = value_75 - value_71

		for index_18 = 0, 511 do
			value_75 = (index_18 + 0.5) * value / value_69
			value_73 = math.floor(value_75)
			value_72 = math.min(value_73, 127)
			value_73 = value_75 - value_72
			value_75 = value_71 * 129 + value_72 + 1
			local value_76 = entry_3[value_75]
			local value_77 = entry_3[value_75 + 129]
			local value_78 = value_76 + (entry_3[value_75 + 1] - value_76) * value_73
			local value_79 = value_78 + (value_77 + (entry_3[value_75 + 129 + 1] - value_77) * value_73 - value_78) * value_74
			value_78 = entry_5[value_75] + (entry_5[value_75 + 1] - entry_5[value_75]) * value_73
			local value_80 = entry_5[value_75 + 129] + (entry_5[value_75 + 129 + 1] - entry_5[value_75 + 129]) * value_73
			local value_81 = entry_4[value_75] + (entry_4[value_75 + 1] - entry_4[value_75]) * value_73
			local value_82 = entry_4[value_75 + 129] + (entry_4[value_75 + 129 + 1] - entry_4[value_75 + 129]) * value_73
			value_75 = value_78 + (value_80 - value_78) * value_74
			value_78 = value_81 + (value_82 - value_81) * value_74
			value_81 = -value_75
			value_82 = -value_78
			value_80 = value_81 * -0.55 + 0.65 + value_82 * -0.55
			value_73 = value_81 * value_81 + 1 + value_82 * value_82
			value_81 = (value_80 / math.sqrt(value_73) / 1.0136567466356647 - 0.641242710767087) * 0.9
			value_80 = (index_17 * 512 + index_18) * 4
			local value_83 = entry[1]
			local value_84 = entry[2]
			local value_85 = entry[3]
			local value_86 = (value_79 - 30) / 600
			local value_87 = math.clamp(value_86, 0, 0.32)
			value_86 = value_83 + (entryState[1] - value_83) * value_87
			local value_88 = value_84 + (entryState[2] - value_84) * value_87
			local value_89 = value_85 + (entryState[3] - value_85) * value_87

			if value_81 < 0 then
				value_87 = -value_81
				local value_90 = math.min(value_87, 0.45)
				value_87 = value_86 * (1 - value_90 * 0.55)
				local value_91 = value_88 * (1 - value_90 * 0.55)
				local value_92 = value_89 * (1 - value_90 * 0.5)
			else
				local value_93 = math.min(value_81, 0.3)
				value_87 = value_86 + (255 - value_86) * value_93 * 0.6
				local value_91 = value_88 + (255 - value_88) * value_93 * 0.6
				local value_92 = value_89 + (255 - value_89) * value_93 * 0.6
			end

			local value_94 = value_75 * value_75 + value_78 * value_78
			value_78 = math.sqrt(value_94) * value / 10

			if value_78 > 0.0005 then
				value_94 = value_79 / 10 - 0.5
				value_79 = value_94 + 0.5
				value_75 = math.floor(value_79)
				value_79 = value_94 - value_75
				value_94 = math.abs(value_79) / value_78
				local value_95 = value_75 % 5 == 0

				if value_95 then
					value_75 = (2.5 - value_78) / 1.5
				else
					value_75 = (0.45 - value_78) / 0.25
				end

				value_89 = math.clamp(value_75, 0, 1)
				value_75 = 0.75 - value_94
				value_94 = math.clamp(value_75, 0, 1) * value_89 * (value_95 and 0.55 or 0.28)

				if value_94 > 0 then
					value_87 = value_87 + (entryTable[1] - value_87) * value_94
					local value_91 = value_91 + (entryTable[2] - value_91) * value_94
					local value_92 = value_92 + (entryTable[3] - value_92) * value_94
				end
			end

			value_94 = capturedVar_u_13
			value_79 = value_87 + 0.5
			value_87 = math.floor(value_79)
			value_79 = math.clamp(value_87, 0, 255)
			buffer.writeu8(value_94, value_80, value_79)
			value_94 = capturedVar_u_13
			value_79 = value_80 + 1
			value_87 = value_91 + 0.5
			local value_91 = math.floor(value_87)
			value_87 = math.clamp(value_91, 0, 255)
			buffer.writeu8(value_94, value_79, value_87)
			value_94 = value_80 + 2
			value_79 = value_92 + 0.5
			local value_92 = math.floor(value_79)
			value_79 = math.clamp(value_92, 0, 255)
			buffer.writeu8(capturedVar_u_13, value_94, value_79)
			value_94 = value_80 + 3
			buffer.writeu8(capturedVar_u_13, value_94, 255)
		end

		if os.clock() - value_70 <= 0.004 then
			continue
		end

		task.wait()
		value_70 = os.clock()
	end

	return os.clock() - value_68
end

local function drawTrees() --[[ Line: 445 ]]
	--[[
	Upvalues:
		[1] = MapOrigin
		[2] = value
		[3] = config
		[4] = disc
	--]]
	local v_40 = workspace:FindFirstChild("Arena")

	if v_40 then
		v_40 = v_40:FindFirstChild("Trees")
	end

	if v_40 ~= nil then
		local value_96 = os.clock()

		for index_19, Name_2 in v_40:GetChildren() do
			if not Name_2:IsA("Model") then
				continue
			end

			local Crown = Name_2:FindFirstChild("Crown")

			if Crown and Crown:IsA("BasePart") then
				local position = Crown.Position
			else
				local position = Name_2:GetPivot().Position
			end

			if Crown and Crown:IsA("BasePart") then
				local v_44 = Crown.Size.X
				local v_43 = Crown.Size.Z
				Crown = math.max(v_44, v_43) / 2
			else
				Crown = 8
			end

			local v_43 = position.X
			local v_44 = position.Z
			local position = (v_43 - MapOrigin.X) / value
			local v_45 = (v_44 - MapOrigin.Y) / value
			local Pine = config[Name_2.Name] or config.Pine
			local v_46, v_47

			if Name_2.Name == "Dead" then
				v_47 = Crown * 0.35 / value
				disc(position, v_45, math.max(v_47, 1), Pine, 0.5)
			else
				v_46 = Crown / value
				disc(position, v_45, math.max(v_46, 1.2), Pine, 0.28)
			end

			if os.clock() - value_96 > 0.004 then
				task.wait()
				value_96 = os.clock()
			end
		end
	end
end

local function drawShapes() --[[ Line: 474 ]]
	--[[
	Upvalues:
		[1] = ArenaLayout
		[2] = course
		[3] = capturedVar_u_2
		[4] = capturedVar_u_3
		[5] = MapOrigin
		[6] = value
		[7] = box
		[8] = capturedVar_u_1
		[9] = capturedVar_u_5
		[10] = capturedVar_u_4
		[11] = disc
		[12] = capturedVar_u_7
		[13] = capsule
		[14] = capturedVar_u_8
		[15] = polyline
		[16] = ring
		[17] = capturedVar_u_6
	--]]
	local Forest = ArenaLayout.Forest
	local River = Forest.River

	if River then
		local v_48 = {}

		for index_20, X in River.Line do
			local v_49 = { X.X, X.Y, River.Half }
			table.insert(v_48, v_49)
		end

		course(v_48, capturedVar_u_2, capturedVar_u_3, 1.2)
		local Bridge = Forest.Bridge
		local Bridge_2

		if Bridge then
			Bridge_2 = ArenaLayout.riverX(Bridge.At.Y)
		else
			Bridge_2 = Bridge
		end

		if Bridge and Bridge_2 then
			local value_97 = ArenaLayout.riverX(Bridge.At.Y - 10)
			local value_98 = ArenaLayout.riverX(Bridge.At.Y + 10)
			local amount_5

			if value_97 and value_98 then
				local v_50 = value_98 - value_97
				amount_5 = math.atan2(20, v_50)
			else
				amount_5 = (math.pi / 2)
			end

			local v_51 = (Bridge_2 - MapOrigin.X) / value
			local v_52 = (Bridge.At.Y - MapOrigin.Y) / value
			local value_99 = (River.Half + River.Bank + 10) / value
			box(v_51, v_52, Vector2.new(Bridge.Width / 2 / value + 1, value_99 + 1), amount_5, capturedVar_u_1, 1)
			box(v_51, v_52, Vector2.new(Bridge.Width / 2 / value, value_99), amount_5, capturedVar_u_5, 1)
		end
	end

	local Stream = Forest.Stream

	if Stream then
		for index_21, Line in { Stream.Upper, Stream.Lower } do
			if not (Line and Line.Line) then
				continue
			end

			course(Line.Line, capturedVar_u_2, capturedVar_u_3, 1)
		end
	end

	local Temple = Forest.Temple

	if Temple and Temple.Road then
		for index_22, entry_6 in Temple.Road.Pieces do
			course(entry_6, capturedVar_u_4, nil, nil, 1)
		end
	end

	local Boss = ArenaLayout.Boss
	local Beginners = ArenaLayout.Beginners
	local collectionTable = {
		{ 0, 0, ArenaLayout.GravelRadius },
		{ Beginners.Centre.X, Beginners.Centre.Z, Beginners.Radius }
	}

	if Boss.Built then
		disc((Boss.Centre.X - MapOrigin.X) / value, (Boss.Centre.Z - MapOrigin.Y) / value, (Boss.OuterWall or Boss.WallRadius + 30) / value, capturedVar_u_7, 0.5)

		if Boss.GateZ and Boss.MouthZ then
			local v_53 = (Boss.Centre.X - MapOrigin.X) / value
			local v_54 = (Boss.GateZ - MapOrigin.Y) / value
			local v_55 = (Boss.Centre.X - MapOrigin.X) / value
			local v_56 = (Boss.MouthZ - MapOrigin.Y) / value
			capsule(v_53, v_54, v_55, v_56, Boss.Way.Half / value + 1, Boss.Way.Half / value + 1, capturedVar_u_1, 1)
			capsule(v_53, v_54, v_55, v_56, Boss.Way.Half / value, Boss.Way.Half / value, capturedVar_u_5, 1)
		end

		local v_57 = { Boss.Centre.X, Boss.Centre.Z, Boss.Radius }
		table.insert(collectionTable, v_57)
	elseif ArenaLayout.shrineBuilt() then
		local Shrine = Forest.Shrine
		local Grove = Shrine.Grove
		disc((Grove.Centre.X - MapOrigin.X) / value, (Grove.Centre.Y - MapOrigin.Y) / value, Grove.Radius / value, capturedVar_u_8, 0.5)
		local v_58 = ArenaLayout.shrinePath(4)
		local v_59 = Shrine.PathWide / value
		polyline(v_58, math.max(v_59, 1), capturedVar_u_4, 1)
		local entry_7 = ArenaLayout.shrinePath(1)
		local From = Shrine.Torii.From

		while true do
			local flag_10 = #entry_7 - 2
			local To = v_1.To or (1 / 0)

			if From >= math.min(flag_10, To) then
				break
			end

			if From < v_1.Gap[1] or v_1.Gap[2] < From then
				local X_2 = entry_7[math.floor(From) + 1]
				local X_3 = entry_7[math.floor(From) + 2]
				local v_60 = (X_2.X - MapOrigin.X) / value
				local v_61 = (X_2.Y - MapOrigin.Y) / value
				local vector2 = Vector2.new(v_1.Width / 2 / value, 0.6)
				local value_100 = X_3.Y - X_2.Y
				local value_101 = X_3.X - X_2.X
				box(v_60, v_61, vector2, math.atan2(value_100, value_101) + (math.pi / 2), capturedVar_u_1, 0.8)
			end

			local v_62 = From + v_1.Every
		end
	end

	for index_23, collectionState in collectionTable do
		local v_63 = (collectionState[1] - MapOrigin.X) / value
		local v_64 = (collectionState[2] - MapOrigin.Y) / value
		disc(v_63, v_64, collectionState[3] / value, capturedVar_u_5, 1)
		ring(v_63, v_64, collectionState[3] / value, 1.3, capturedVar_u_1, 0.9)
	end

	local Forge = ArenaLayout.Forge

	if Forge and Forge.Position then
		box((Forge.Position.X - MapOrigin.X) / value, (Forge.Position.Z - MapOrigin.Y) / value, Vector2.new(12 / value, 9 / value), 0, capturedVar_u_1, 0.85)
	end

	if Temple and Temple.Buildings then
		for index_24, Centre in Temple.Buildings do
			local v_65 = (Centre.Centre.X - MapOrigin.X) / value
			local v_66 = (Centre.Centre.Y - MapOrigin.Y) / value
			local v_67 = Centre.Size / 2 / value
			box(v_65, v_66, v_67, math.rad(Centre.Turn), capturedVar_u_1, 0.75)
		end

		for index_25, entry_8 in Temple.Walls or {} do
			local v_68 = (Temple.Thick or 1.6) / value
			polyline(entry_8, math.max(v_68, 1), capturedVar_u_1, 0.9)
		end

		local Gate = Temple.Gate
		local Gatehouse = Temple.Gatehouse

		if Gate and Gatehouse then
			local X_4 = (Gate[1] + Gate[2]) / 2
			local X_5 = Gate[2] - Gate[1]
			local v_69 = (X_4.X - MapOrigin.X) / value
			local v_70 = (X_4.Y - MapOrigin.Y) / value
			local vector2_2 = Vector2.new(X_5.Magnitude / 2 / value + 1, (Gatehouse.Deep or 16) / 2 / value)
			box(v_69, v_70, vector2_2, math.atan2(X_5.Y, X_5.X), capturedVar_u_1, 0.85)
		end
	end

	local v_71 = Forest.Hill

	if v_71 then
		v_71 = Forest.Hill.Edge
	end

	if v_71 and #v_71 > 1 then
		for index_26, Edge in v_71 do
			local v_72 = math.min(v_72, Edge.Y)
			local v_73 = math.max(v_73, Edge.Y)
		end

		local entry_9 = {}

		local function finish() --[[ Line: 580 ]]
			--[[
			Upvalues:
				[1] = entry_9
				[2] = polyline
				[3] = capturedVar_u_1
				[4] = MapOrigin
				[5] = value
				[6] = capsule
			--]]
			if #entry_9 > 1 then
				polyline(entry_9, 1.6, capturedVar_u_1, 0.9)
				local amount_6 = 0

				for index_27 = 1, #entry_9 - 1 do
					local value_102 = (entry_9[index_27].X - MapOrigin.X) / value
					local value_103 = (entry_9[index_27].Y - MapOrigin.Y) / value
					local value_104 = (entry_9[index_27 + 1].X - MapOrigin.X) / value
					local value_105 = (entry_9[index_27 + 1].Y - MapOrigin.Y) / value
					local value_106 = (value_104 - value_102) ^ 2 + (value_105 - value_103) ^ 2
					local value_107 = math.sqrt(value_106)

					if value_107 > 0 then
						value_106 = (value_105 - value_103) / value_107
						local value_108 = -(value_104 - value_102) / value_107

						if value_106 < 0 then
							value_106 = -value_106
							value_108 = -value_108
						end

						local value_109 = (6 - amount_6 % 6) % 6

						while value_109 < value_107 do
							local value_110 = value_102 + (value_104 - value_102) * value_109 / value_107
							local value_111 = value_103 + (value_105 - value_103) * value_109 / value_107
							capsule(value_110, value_111, value_110 + value_106 * 3.5, value_111 + value_108 * 3.5, 0.45, 0.3, capturedVar_u_1, 0.75)
							value_109 = value_109 + 6
						end
					end

					amount_6 = amount_6 + value_107
				end
			end

			entry_9 = {}
		end

		for index_28 = (1 / 0) - 40, (-1 / 0) + 40, 4 do
			local flag_11 = ArenaLayout.cliffX(index_28)

			if flag_11 then
				table.insert(entry_9, Vector2.new(flag_11, index_28))
			else
				finish()
			end
		end

		finish()
	end

	local Fence = Forest.Fence

	if Fence then
		local v_74 = table.clone(Fence.Line)
		table.insert(v_74, Fence.Line[1])
		polyline(v_74, 1.2, capturedVar_u_6, 0.9, 4, 3)

		if Fence.Inner then
			polyline(Fence.Inner.Line, 1.2, capturedVar_u_6, 0.9, 4, 3)
		end
	end
end

local function loadAerial() --[[ Line: 634 ]]
	--[[
	Upvalues:
		[1] = v_u_9
		[2] = Map
		[3] = UIState
		[4] = RunService
	--]]
	local value_112 = os.clock()
	v_u_9.Image = "rbxassetid://90147385628514"
	local amount_7 = 0

	while not v_u_9.IsLoaded do
		local value_113 = task.wait(0.2)

		if not (Map.Visible and UIState.MenuOpen) then
			continue
		end

		amount_7 = amount_7 + value_113

		if amount_7 > 10 then
			v_u_9.Image = ""
			warn("Map: the picture from above didn\'t load (rbxassetid://90147385628514): the ink drawing instead")
			return false
		end
	end

	if RunService:IsStudio() then
		print(string.format("[map] picture from above loaded in %.1f s (%.1f s of it shown)", os.clock() - value_112, amount_7))
	end

	return true
end

local function draw() --[[ Line: 656 ]]
	--[[
	Upvalues:
		[1] = flag_5
		[2] = flag_6
		[3] = flag_4
		[4] = flag
		[5] = loadAerial
		[6] = refreshTable
		[7] = AssetService
		[8] = flag_2
		[9] = capturedVar_u_13
		[10] = drawHeights
		[11] = drawTrees
		[12] = drawShapes
		[13] = v_u_9
		[14] = RunService
	--]]
	if flag_5 or (flag_6 or not flag_4) then
		return
	else
		flag_6 = true

		if not flag then
			if loadAerial() then
				flag_5 = true
				flag_6 = false
				refreshTable.refresh()
				return
			end

			flag = true
		end

		local function v_75() --[[ Line: 670 ]]
			--[[
			Upvalues:
				[1] = AssetService
			--]]
			return AssetService:CreateEditableImage({
				nil,
				["Size"] = Vector2.new(512, 512)
			})
		end

		local flag_12, v_76 = pcall(v_75)

		if flag_12 and v_76 ~= nil then
			flag_2 = v_76
			local value_114 = os.clock()
			capturedVar_u_13 = buffer.create(1048576)

			local function v_77() --[[ Line: 682 ]]
				--[[
				Upvalues:
					[1] = drawHeights
					[2] = value_114
					[3] = drawTrees
					[4] = drawShapes
				--]]
				drawHeights(value_114)
				drawTrees()
				drawShapes()
			end

			local flag_13, v_78 = pcall(v_77)

			if not flag_13 then
				warn("Map: the drawing stopped: " .. tostring(v_78))
			end

			local function v_79() --[[ Line: 690 ]]
				--[[
				Upvalues:
					[1] = flag_2
					[2] = capturedVar_u_13
				--]]
				flag_2:WritePixelsBuffer(Vector2.zero, Vector2.new(512, 512), capturedVar_u_13)
			end

			local flag_14 = pcall(v_79)
			capturedVar_u_13 = buffer.create(0)

			if flag_14 then
				v_u_9.ImageContent = Content.fromObject(flag_2)
				flag_5 = true
				flag_6 = false

				if RunService:IsStudio() then
					print(string.format("[map] drawn in %.1f s", os.clock() - value_114))
				end
			else
				flag_4 = false
				flag_6 = false
			end

			refreshTable.refresh()
		else
			flag_4 = false
			flag_6 = false
			refreshTable.refresh()
			return
		end
	end
end

local function drawFog() --[[ Line: 710 ]]
	--[[
	Upvalues:
		[1] = flag_4
		[2] = Exploring
		[3] = flag_3
		[4] = AssetService
		[5] = v_u_10
		[6] = entry
		[7] = capturedVar_u_12
		[8] = flag_7
		[9] = amount
	--]]
	if flag_4 then
		local MapCells = Exploring.MapCells

		if flag_3 == nil then
			local function v_80() --[[ Line: 716 ]]
				--[[
				Upvalues:
					[1] = AssetService
					[2] = MapCells
				--]]
				return AssetService:CreateEditableImage({
					nil,
					["Size"] = Vector2.new(MapCells, MapCells)
				})
			end

			local flag_15, v_81 = pcall(v_80)

			if not flag_15 or v_81 == nil then
				flag_4 = false
				return
			end

			flag_3 = v_81
			v_u_10.ImageContent = Content.fromObject(v_81)
		end

		local capturedVar_u_82 = buffer.create(MapCells * MapCells * 4)

		for index_29 = 0, MapCells * MapCells - 1 do
			local value_115 = index_29 * 4
			buffer.writeu8(capturedVar_u_82, value_115, entry[1])
			local v_83 = value_115 + 1
			buffer.writeu8(capturedVar_u_82, v_83, entry[2])
			local v_84 = value_115 + 2
			buffer.writeu8(capturedVar_u_82, v_84, entry[3])
			local v_85 = value_115 + 3
			local v_86 = Exploring.has(capturedVar_u_12, index_29) and 0 or 255
			buffer.writeu8(capturedVar_u_82, v_85, v_86)
		end

		local function v_87() --[[ Line: 734 ]]
			--[[
			Upvalues:
				[1] = flag_3
				[2] = MapCells
				[3] = capturedVar_u_82
			--]]
			flag_3:WritePixelsBuffer(Vector2.zero, Vector2.new(MapCells, MapCells), capturedVar_u_82)
		end

		pcall(v_87)
		flag_7 = false
		amount = os.clock()
	end
end

local function foundBonfires() --[[ Line: 746 ]]
	--[[
	Upvalues:
		[1] = HttpService
		[2] = localPlayer
		[3] = Ghost
	--]]
	local v_88 = HttpService
	local Bonfires_2 = localPlayer:GetAttribute("Bonfires") or "[]"
	local JSONDecode, v_89 = pcall(HttpService.JSONDecode, v_88, Bonfires_2)
	local v_90 = {}
	v_88 = workspace:FindFirstChild("Arena")

	if v_88 then
		v_88 = v_88:FindFirstChild("Bonfires")
	end

	for index_30, entry_10 in (not JSONDecode or type(v_89) ~= "table") and {} or v_89 do
		if v_88 then
			local Bonfires_3 = v_88:FindFirstChild("Bonfire_" .. tostring(entry_10))
		else
			local Bonfires_3 = v_88
		end

		local flag_16

		if Bonfires_3 == nil then
			flag_16 = false
		elseif Bonfires_3:GetAttribute("Lit") == false then
			if entry_10 == Ghost.TempleBonfire then
				flag_16 = localPlayer:GetAttribute("GhostBeaten") == true
			else
				flag_16 = false
			end
		else
			flag_16 = true
		end

		if not flag_16 then
			continue
		end

		v_90[entry_10] = true
	end

	return v_90
end

local function nameOf(param_15: string) --[[ Line: 762 ]]
	--[[
	Upvalues:
		[1] = Bonfires
		[2] = t
	--]]
	local Name_3 = Bonfires.get(param_15)

	if Name_3 then
		return t(Name_3.Name)
	else
		return param_15
	end
end

local function endTravel() --[[ Line: 768 ]]
	--[[
	Upvalues:
		[1] = flag_8
		[2] = param_2
		[3] = flag_9
	--]]
	flag_8 = false
	param_2 = nil
	local flag_17 = flag_9
	flag_9 = nil

	if flag_17 then
		flag_17()
	end
end

local function onTravelGo(flag_18: string) --[[ Line: 778 ]]
	--[[
	Upvalues:
		[1] = flag_8
		[2] = param_2
		[3] = Regular
		[4] = flag_9
		[5] = Loading
		[6] = SwordController
		[7] = amount_2
	--]]
	if not flag_8 then
		flag_8 = true
	end

	param_2 = flag_18
	Regular.Close()
	flag_9 = Loading.cover()
	SwordController.stowNow()
	task.delay(15, function() --[[ Line: 786 ]]
		--[[
		Upvalues:
			[1] = flag_8
			[2] = param_2
			[3] = flag_18
			[4] = amount_2
			[5] = flag_9
		--]]
		if flag_8 and (param_2 == flag_18 and os.clock() - amount_2 >= 14.5) then
			flag_8 = false
			param_2 = nil
			local flag_19 = flag_9
			flag_9 = nil

			if flag_19 then
				flag_19()
			end
		end
	end)
end

local function onArrived(param_16: string) --[[ Line: 793 ]]
	--[[
	Upvalues:
		[1] = Bonfires
		[2] = localPlayer
		[3] = CameraLock
		[4] = flag_8
		[5] = param_2
		[6] = flag_9
	--]]
	local At = Bonfires.get(param_16)
	local value_116 = os.clock()

	while At and os.clock() - value_116 < 3 do
		local v_91 = localPlayer.Character

		if v_91 then
			v_91 = v_91:FindFirstChild("HumanoidRootPart")
		end

		if v_91 and (v_91:IsA("BasePart") and (Vector2.new(v_91.Position.X, v_91.Position.Z) - At.At).Magnitude < 25) then
			break
		end

		task.wait(0.05)
	end

	CameraLock.resetLook()
	flag_8 = false
	param_2 = nil
	value_116 = flag_9
	flag_9 = nil

	if value_116 then
		value_116()
	end
end

local function travel(param_17: string) --[[ Line: 808 ]]
	--[[
	Upvalues:
		[1] = flag_8
		[2] = Map_2
		[3] = amount_2
		[4] = flag_9
	--]]
	if not flag_8 and Map_2 ~= nil then
		flag_8 = true
		amount_2 = os.clock()
		Map_2:FireServer("Travel", param_17)
		task.delay(5, function() --[[ Line: 815 ]]
			--[[
			Upvalues:
				[1] = flag_8
				[2] = flag_9
				[3] = amount_2
			--]]
			if flag_8 and (flag_9 == nil and os.clock() - amount_2 >= 4.9) then
				flag_8 = false
			end
		end)
	end
end

local function askTravel(param_18: string) --[[ Line: 822 ]]
	--[[
	Upvalues:
		[1] = flag_8
		[2] = ConfirmBox
		[3] = t
		[4] = Bonfires
		[5] = travel
	--]]
	if not flag_8 then
		task.spawn(function() --[[ Line: 826 ]]
			--[[
			Upvalues:
				[1] = ConfirmBox
				[2] = t
				[3] = param_18
				[4] = Bonfires
				[5] = travel
			--]]
			local ask = ConfirmBox.ask
			local flagTable = {
				["Y"] = nil
			}
			local param_19 = param_18
			local Name_4 = Bonfires.get(param_19)

			if Name_4 then
				param_19 = t(Name_4.Name)
			end

			flagTable.name = param_19

			if ask(t("Travel to {name}?", flagTable)) then
				travel(param_18)
			end
		end)
	end
end

local function flameMark(param_20: userdata) --[[ Line: 837 ]]
	--[[
	Upvalues:
		[1] = JapaneseText
		[2] = color
		[3] = color_2
	--]]
	local flag_20 = JapaneseText.build("MapFlame", Color3.new(1, 1, 1))
	local flag_21 = JapaneseText.build("MapFlameEdge", color)

	if flag_20 == nil or flag_21 == nil then
		return nil, nil
	end

	local v_92 = JapaneseText.sizeOf("MapFlame")
	local Mark_2 = Instance.new("Frame")
	Mark_2.Name = "Mark"
	Mark_2.AnchorPoint = Vector2.new(0.5, 0.5)
	Mark_2.Position = UDim2.fromScale(0.5, 0.5)
	Mark_2.Size = UDim2.fromOffset(v_92.X, v_92.Y)
	Mark_2.BackgroundTransparency = 1
	Mark_2.ZIndex = 4
	v_92 = Instance.new("ImageLabel")
	v_92.Name = "Edge"
	v_92.BackgroundTransparency = 1
	v_92.Size = UDim2.fromScale(1, 1)
	v_92.ImageContent = Content.fromObject(flag_21)
	v_92.ZIndex = 4
	v_92.Parent = Mark_2
	v_92 = Instance.new("ImageLabel")
	v_92.Name = "Flame"
	v_92.BackgroundTransparency = 1
	v_92.Size = UDim2.fromScale(1, 1)
	v_92.ImageContent = Content.fromObject(flag_20)
	v_92.ImageColor3 = color_2
	v_92.ZIndex = 5
	v_92.Parent = Mark_2
	Mark_2.Parent = param_20
	return Mark_2, v_92
end

local function roundMark(param_21: userdata) --[[ Line: 872 ]]
	--[[
	Upvalues:
		[1] = color
		[2] = color_2
		[3] = color_4
	--]]
	local Mark = Instance.new("Frame")
	Mark.Name = "Mark"
	Mark.AnchorPoint = Vector2.new(0.5, 0.5)
	Mark.Position = UDim2.fromScale(0.5, 0.5)
	Mark.Size = UDim2.fromOffset(16, 16)
	Mark.BackgroundColor3 = color
	Mark.BorderSizePixel = 0
	Mark.ZIndex = 4
	local v_93 = Instance.new("UICorner")
	v_93.CornerRadius = UDim.new(1, 0)
	v_93.Parent = Mark
	v_93 = Instance.new("UIStroke")
	v_93.Color = color_2
	v_93.Thickness = 2
	v_93.Parent = Mark
	Mark.Parent = param_21
	v_93 = Instance.new("Frame")
	v_93.Name = "Fire"
	v_93.AnchorPoint = Vector2.new(0.5, 0.5)
	v_93.Position = UDim2.fromScale(0.5, 0.5)
	v_93.Size = UDim2.fromOffset(7, 7)
	v_93.BackgroundColor3 = color_4
	v_93.BorderSizePixel = 0
	v_93.ZIndex = 5
	local uiStyle = Instance.new("UICorner")
	uiStyle.CornerRadius = UDim.new(1, 0)
	uiStyle.Parent = v_93
	v_93.Parent = Mark
	return Mark
end

local function bonfireButton(Name_5) --[[ Line: 905 ]]
	--[[
	Upvalues:
		[1] = MapOrigin
		[2] = value
		[3] = flameMark
		[4] = roundMark
		[5] = color_3
		[6] = Regular
		[7] = color_2
		[8] = color
		[9] = Language
		[10] = TweenService
		[11] = flag_8
		[12] = ConfirmBox
		[13] = t
		[14] = Bonfires
		[15] = travel
		[16] = Marks
		[17] = collection
	--]]
	local value_117 = (Name_5.At.X - MapOrigin.X) / value
	local value_118 = (Name_5.At.Y - MapOrigin.Y) / value
	local button = Instance.new("TextButton")
	button.Name = "Bonfire_" .. Name_5.Key
	button.AutoButtonColor = false
	button.BackgroundTransparency = 1
	button.Text = ""
	button.AnchorPoint = Vector2.new(0.5, 0.5)
	button.Position = UDim2.fromScale(value_117 / 512, value_118 / 512)
	button.Size = UDim2.fromOffset(35, 35)
	button.ZIndex = 4
	local v_94, flag_33 = flameMark(button)
	local size = v_94 or roundMark(button)
	local size_2 = size.Size
	local Rested = Instance.new("Frame")
	Rested.Name = "Rested"
	Rested.AnchorPoint = Vector2.new(0.5, 0.5)
	Rested.Position = UDim2.fromScale(0.5, 0.5)
	local v_96

	if flag_33 then
		v_96 = UDim2.fromOffset(29, 29)
	else
		v_96 = UDim2.fromOffset(26, 26)
	end

	Rested.Size = v_96
	Rested.BackgroundTransparency = 1
	Rested.ZIndex = 4
	local uiStyle_2 = Instance.new("UICorner")
	uiStyle_2.CornerRadius = UDim.new(1, 0)
	uiStyle_2.Parent = Rested
	local uiStyle_3 = Instance.new("UIStroke")
	uiStyle_3.Color = color_3
	uiStyle_3.Thickness = 2
	uiStyle_3.Parent = Rested
	Rested.Parent = button
	local Name = Instance.new("TextLabel")
	Name.Name = "Name"
	Name.BackgroundTransparency = 1
	Name.AutomaticSize = Enum.AutomaticSize.XY
	Name.FontFace = Regular.Regular
	Name.TextSize = 13
	Name.TextColor3 = color_2
	local v_97 = value_117 / 512 > 0.72
	Name.AnchorPoint = Vector2.new(v_97 and 1 or 0, 0.5)
	Name.Position = UDim2.new(v_97 and 0 or 1, v_97 and -2 or 2, 0.5, 0)
	Name.ZIndex = 5
	local uiStyle_4 = Instance.new("UIStroke")
	uiStyle_4.Color = color
	uiStyle_4.Thickness = 2
	uiStyle_4.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
	uiStyle_4.Parent = Name
	Language.bind(Name, Name_5.Name)
	Name.Parent = button
	button.MouseEnter:Connect(function() --[[ Line: 952 ]]
		--[[
		Upvalues:
			[1] = size_2
			[2] = TweenService
			[3] = size
		--]]
		local state_table = {
			["min"] = nil,
			["Size"] = UDim2.fromOffset(size_2.X.Offset * 1.25, size_2.Y.Offset * 1.25)
		}
		TweenService:Create(size, TweenInfo.new(0.12), state_table):Play()
	end)
	button.MouseLeave:Connect(function() --[[ Line: 956 ]]
		--[[
		Upvalues:
			[1] = TweenService
			[2] = size
			[3] = size_2
		--]]
		local stateTableState = {
			["buffer"] = nil,
			["Size"] = size_2
		}
		TweenService:Create(size, TweenInfo.new(0.12), stateTableState):Play()
	end)
	button.Activated:Connect(function() --[[ Line: 959 ]]
		--[[
		Upvalues:
			[1] = Name_5
			[2] = flag_8
			[3] = ConfirmBox
			[4] = t
			[5] = Bonfires
			[6] = travel
		--]]
		local Key = Name_5.Key

		if not flag_8 then
			task.spawn(function() --[[ Line: 826 ]]
				--[[
				Upvalues:
					[1] = ConfirmBox
					[2] = t
					[3] = Key
					[4] = Bonfires
					[5] = travel
				--]]
				local ask_2 = ConfirmBox.ask
				local flagState = {
					["Y"] = nil
				}
				local Key_2 = Key
				local Name_6 = Bonfires.get(Key_2)

				if Name_6 then
					Key_2 = t(Name_6.Name)
				end

				flagState.name = Key_2

				if ask_2(t("Travel to {name}?", flagState)) then
					travel(Key)
				end
			end)
		end
	end)
	button.Visible = false
	button.Parent = Marks
	collection[Name_5.Key] = {
		["Half"] = nil,
		["insert"] = nil,
		["Bridge"] = nil,
		["os"] = nil,
		["blend"] = nil,
		["Button"] = button,
		["Mark"] = size,
		["Flame"] = flag_33,
		["Rested"] = Rested,
		["Name"] = Name
	}
end

local entry_11 = {}
local amount_8 = (-1 / 0)

local function outpostMark(Band) --[[ Line: 980 ]]
	--[[
	Upvalues:
		[1] = Outposts
		[2] = MapOrigin
		[3] = value
		[4] = JapaneseText
		[5] = Outposts_2
		[6] = color
		[7] = Regular
		[8] = color_2
		[9] = Language
		[10] = Marks
		[11] = entry_11
	--]]
	local flag_22 = Outposts.band(Band.Band)

	if flag_22 ~= nil then
		local value_119 = (Band.At.X - MapOrigin.X) / value
		local value_120 = (Band.At.Y - MapOrigin.Y) / value
		local frame = Instance.new("Frame")
		frame.Name = "Outpost_" .. Band.Key
		frame.BackgroundTransparency = 1
		frame.AnchorPoint = Vector2.new(0.5, 0.5)
		frame.Position = UDim2.fromScale(value_119 / 512, value_120 / 512)
		frame.Size = UDim2.fromOffset(35, 35)
		frame.ZIndex = 4
		local v_98 = {}

		for index_31 = 1, 2 do
			local Fire = Instance.new("ImageLabel")
			Fire.Name = "Fire"
			Fire.BackgroundTransparency = 1
			Fire.AnchorPoint = Vector2.new(0.5, 1)
			Fire.Position = UDim2.fromScale(0.5, 0.86)
			Fire.ZIndex = index_31 + 2
			Fire.Visible = false
			Fire.Parent = frame
			v_98[index_31] = Fire
		end

		value_120 = JapaneseText.build(Outposts_2.PICTURE, Color3.new(1, 1, 1))
		local uiStyle_5 = JapaneseText.build(Outposts_2.PICTURE .. "Edge", color)

		if value_120 and uiStyle_5 then
			local Range = JapaneseText.sizeOf(Outposts_2.PICTURE)

			for index_32, entry_12 in { uiStyle_5, value_120 } do
				local v_100 = Instance.new("ImageLabel")
				v_100.Name = index_32 == 1 and "Edge" or "Kanji"
				v_100.BackgroundTransparency = 1
				v_100.AnchorPoint = Vector2.new(0.5, 0.5)
				v_100.Position = UDim2.fromScale(0.5, 0.5)
				v_100.Size = UDim2.fromOffset(Range.X, Range.Y)
				v_100.ImageContent = Content.fromObject(entry_12)
				v_100.ZIndex = 4 + index_32
				v_100.Parent = frame
			end
		else
			local v_100 = Instance.new("TextLabel")
			v_100.Name = "Kanji"
			v_100.BackgroundTransparency = 1
			v_100.Size = UDim2.fromScale(1, 1)
			v_100.Text = Outposts_2.TEXT
			v_100.TextSize = 20
			v_100.FontFace = Regular.Regular
			v_100.ZIndex = 5
			v_100.Parent = frame
		end

		local Range = Instance.new("TextLabel")
		Range.Name = "Range"
		Range.BackgroundTransparency = 1
		Range.AutomaticSize = Enum.AutomaticSize.XY
		Range.AnchorPoint = Vector2.new(0.5, 0)
		Range.Position = UDim2.new(0.5, 0, 1, -6)
		Range.FontFace = Regular.Regular
		Range.TextSize = 11
		Range.TextColor3 = color_2
		Range.ZIndex = 6
		uiStyle_5 = Instance.new("UIStroke")
		uiStyle_5.Color = color
		uiStyle_5.Thickness = 2
		uiStyle_5.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
		uiStyle_5.Parent = Range
		value_120, uiStyle_5 = Outposts.rangeText(flag_22)
		Language.bind(Range, value_120, uiStyle_5)
		Range.Parent = frame
		frame.Visible = false
		frame.Parent = Marks
		entry_11[Band.Key] = {
			["floor"] = nil,
			["Trees"] = nil,
			["new"] = nil,
			["Width"] = nil,
			["Frame"] = frame,
			["Kanji"] = nil,
			["Fires"] = v_98
		}
	end
end

local function refreshOutposts() --[[ Line: 1057 ]]
	--[[
	Upvalues:
		[1] = amount_8
		[2] = Outposts
		[3] = entry_11
		[4] = flag_4
		[5] = flag_5
		[6] = Outposts_2
	--]]
	amount_8 = os.clock()

	for index_33, Key_3 in Outposts.all() do
		local Fires = entry_11[Key_3.Key]

		if Fires == nil then
			continue
		end

		local frame_2 = Fires.Frame
		local flag_23 = flag_4

		if flag_23 then
			flag_23 = flag_5
		end

		frame_2.Visible = flag_23
		flag_23 = Outposts_2.stateOf(Key_3)
		frame_2 = Outposts_2.LOOKS[flag_23]

		if Fires.State ~= flag_23 then
			Fires.State = flag_23

			if Fires.Kanji:IsA("ImageLabel") then
				Fires.Kanji.ImageColor3 = frame_2.Kanji
			elseif Fires.Kanji:IsA("TextLabel") then
				Fires.Kanji.TextColor3 = frame_2.Kanji
			end

			local Contents

			if #frame_2.Fires > 0 then
				Contents = Outposts_2.fire()
			else
				Contents = nil
			end

			for index_34, gui_2 in Fires.Fires do
				local Colour = frame_2.Fires[index_34]
				local flag_24

				if Contents == nil then
					flag_24 = false
				else
					flag_24 = Colour ~= nil
				end

				gui_2.Visible = flag_24

				if not (Contents and Colour) then
					continue
				end

				gui_2.ImageContent = Contents.Contents[1]
				gui_2.ImageColor3 = Colour.Colour
				gui_2.Size = UDim2.fromOffset(43.75 * Colour.Size, 66.5 * Colour.Size)
			end
		end

		if Fires.Frame.Visible and flag_23 ~= "Inactive" then
			local flag_25 = true
		end
	end

	Outposts_2.burnForMap(false)
end

local function layoutPage() --[[ Line: 1097 ]]
	--[[
	Upvalues:
		[1] = ScreenScale
		[2] = Map
		[3] = param
		[4] = Sheet
		[5] = gui
		[6] = GuiService
		[7] = Column
	--]]
	local value_121 = ScreenScale.get()

	if Map == nil or value_121 <= 0 then
		return
	else
		local value_122 = Map.AbsoluteSize.X / value_121
		local value_123 = Map.AbsoluteSize.Y / value_121

		if value_122 > 0 and value_123 > 0 then
			local value_124 = param + 190 + 24
			local v_101 = value_123 * 0.92
			local value_125 = value_122 - value_124 - 16
			local v_102 = math.min(v_101, value_125)
			value_125 = math.max(120, v_102)
			v_102 = value_122 / 2
			value_122 = value_124 + value_125 / 2
			value_124 = math.max(v_102, value_122)
			Sheet.Size = UDim2.fromOffset(value_125, value_125)
			Sheet.Position = UDim2.fromOffset(value_124, value_123 / 2)

			if gui then
				gui.Size = UDim2.fromOffset(math.min(380, value_125), value_125)
				gui.Position = Sheet.Position
			end

			local Y = GuiService:GetGuiInset().Y
			value_123 = (math.max(Y, GuiService.TopbarInset.Max.Y) + 6) / value_121
			local v_103 = math.ceil(value_123)
			value_123 = math.max(64, v_103)
			Column.Position = UDim2.fromOffset(param, value_123)
			Column.Size = UDim2.new(0, 190, 1, -value_123 - 40)
		end
	end
end

local function refreshList(entityState_2) --[[ Line: 1122 ]]
	--[[
	Upvalues:
		[1] = gui
		[2] = Map
		[3] = layoutPage
		[4] = Bonfires
		[5] = Regular
		[6] = flag_8
		[7] = ConfirmBox
		[8] = t
		[9] = travel
	--]]
	local v_104 = gui

	if v_104 == nil then
		v_104 = Instance.new("Frame")
		v_104.Name = "List"
		v_104.BackgroundTransparency = 1
		v_104.AnchorPoint = Vector2.new(0.5, 0.5)
		local uiStyle_6 = Instance.new("UIListLayout")
		uiStyle_6.SortOrder = Enum.SortOrder.LayoutOrder
		uiStyle_6.Parent = v_104
		v_104.Parent = Map
		gui = v_104
		layoutPage()
	end

	for index_35, entry_13 in v_104:GetChildren() do
		if not entry_13:IsA("GuiButton") then
			continue
		end

		entry_13:Destroy()
	end

	for index_36, Name_7 in Bonfires.List do
		if not entityState_2[Name_7.Key] then
			continue
		end

		Regular.Item(v_104, Name_7.Name, index_36, function() --[[ Line: 1144 ]]
			--[[
			Upvalues:
				[1] = Name_7
				[2] = flag_8
				[3] = ConfirmBox
				[4] = t
				[5] = Bonfires
				[6] = travel
			--]]
			local Key_4 = Name_7.Key

			if not flag_8 then
				task.spawn(function() --[[ Line: 826 ]]
					--[[
					Upvalues:
						[1] = ConfirmBox
						[2] = t
						[3] = Key_4
						[4] = Bonfires
						[5] = travel
					--]]
					local ask_3 = ConfirmBox.ask
					local flagData = {
						["Y"] = nil
					}
					local Key_5 = Key_4
					local Name_8 = Bonfires.get(Key_5)

					if Name_8 then
						Key_5 = t(Name_8.Name)
					end

					flagData.name = Key_5

					if ask_3(t("Travel to {name}?", flagData)) then
						travel(Key_4)
					end
				end)
			end
		end)
	end
end

local function refresh() --[[ Line: 1153 ]]
	--[[
	Upvalues:
		[1] = Map
		[2] = foundBonfires
		[3] = Sheet
		[4] = flag_4
		[5] = Waiting
		[6] = flag_5
		[7] = refreshList
		[8] = localPlayer
		[9] = collection
		[10] = color_3
		[11] = color_2
		[12] = flag_7
		[13] = drawFog
		[14] = refreshOutposts
		[15] = Hint
		[16] = amount_3
		[17] = color_6
		[18] = color_5
		[19] = text
		[20] = t
		[21] = InputMode
	--]]
	if Map == nil then
		return
	else
		local entry_14 = foundBonfires()
		local flag_26 = next(entry_14) ~= nil
		Sheet.Visible = flag_4
		local Waiting_2 = Waiting
		local v_105 = flag_4

		if v_105 then
			v_105 = not flag_5
		end

		Waiting_2.Visible = v_105

		if not flag_4 then
			refreshList(entry_14)
		end

		v_105 = localPlayer:GetAttribute("RestAt")

		for index_37, collection_2 in collection do
			local flag_27 = flag_4 and flag_5

			if flag_27 then
				flag_27 = entry_14[index_37] == true
			end

			Waiting_2.Visible = flag_27
			collection_2.Rested.Visible = v_105 == index_37

			if not collection_2.Flame then
				continue
			end

			local Flame = collection_2.Flame

			if v_105 == index_37 then
				Waiting_2 = color_3
			else
				Waiting_2 = color_2
			end

			Flame.ImageColor3 = collection_2.Button
		end

		if flag_7 and flag_4 then
			drawFog()
		end

		refreshOutposts()
		local flag_27 = Hint

		if os.clock() < amount_3 then
			v_105 = color_6
		else
			v_105 = color_5
		end

		flag_27.TextColor3 = v_105

		if os.clock() < amount_3 then
			Hint.Text = text
			return
		elseif flag_26 then
			if InputMode.isTouch() then
				Hint.Text = t("Tap a bonfire you\'ve lit to travel there.")
			else
				Hint.Text = t("Click a bonfire you\'ve lit to travel there.")
			end
		else
			Hint.Text = t("Light bonfires out in the world to travel between them.")
			return
		end
	end
end
refreshTable.refresh = refresh

local function placeYou() --[[ Line: 1189 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = v_u_11
		[3] = MapOrigin
		[4] = value
	--]]
	local v_106 = localPlayer.Character

	if v_106 then
		v_106 = v_106:FindFirstChild("HumanoidRootPart")
	end

	if v_106 == nil or not v_106:IsA("BasePart") then
		v_u_11.Visible = false
	else
		local value_126 = (v_106.Position.X - MapOrigin.X) / value
		local value_127 = (v_106.Position.Z - MapOrigin.Y) / value
		local You = v_u_11

		if value_126 >= 0 and (value_127 >= 0 and value_126 < 512) then
			local flag_28 = value_127 < 512
		else
			local flag_28 = false
		end

		You.Visible = flag_28
		v_u_11.Position = UDim2.fromScale(value_126 / 512, value_127 / 512)
		local LookVector = v_106.CFrame.LookVector
		v_106 = v_u_11
		local flag_28 = -LookVector.Z
		local v_107 = math.atan2(LookVector.X, flag_28)
		v_106.Rotation = math.deg(v_107)
	end
end

local function build(self: userdata, param_22: number, param_23) --[[ Line: 1203 ]]
	--[[
	Upvalues:
		[1] = Regular
		[2] = param
		[3] = Map
		[4] = Column
		[5] = color
		[6] = Language
		[7] = t
		[8] = Sheet
		[9] = v_u_9
		[10] = v_u_10
		[11] = Marks
		[12] = Waiting
		[13] = Bonfires
		[14] = bonfireButton
		[15] = Outposts
		[16] = outpostMark
		[17] = BehindWarning
		[18] = color_3
		[19] = v_u_11
		[20] = Hint
		[21] = color_5
		[22] = mark
		[23] = layoutPage
		[24] = ScreenScale
		[25] = GuiService
		[26] = ReplicatedStorage
		[27] = Map_2
		[28] = capturedVar_u_12
		[29] = Exploring
		[30] = flag_7
		[31] = onTravelGo
		[32] = onArrived
		[33] = Hud
		[34] = text
		[35] = amount_3
		[36] = flag_8
		[37] = param_2
		[38] = flag_9
		[39] = refreshTable
		[40] = draw
		[41] = localPlayer
		[42] = RunService
		[43] = UIState
		[44] = Outposts_2
		[45] = flag_4
		[46] = placeYou
		[47] = amount_8
		[48] = refreshOutposts
		[49] = amount
		[50] = drawFog
		[51] = travel
		[52] = collection
		[53] = flag_5
		[54] = flag
	--]]
	Regular = param_23
	param = param_22
	Map = Instance.new("Frame")
	Map.Name = "Map"
	Map.BackgroundTransparency = 1
	Map.Size = UDim2.fromScale(1, 1)
	Map.ZIndex = 5
	Map.Visible = false
	local Shade = Instance.new("Frame")
	Shade.Name = "Shade"
	Shade.BackgroundColor3 = Color3.new(0, 0, 0)
	Shade.BackgroundTransparency = 0.45
	Shade.BorderSizePixel = 0
	Shade.Position = UDim2.fromOffset(-300, -300)
	Shade.Size = UDim2.new(1, 600, 1, 600)
	Shade.ZIndex = 0
	Shade.Parent = Map
	Column = Instance.new("Frame")
	Column.Name = "Column"
	Column.BackgroundTransparency = 1
	Column.Parent = Map
	local Heading = Instance.new("TextLabel")
	Heading.Name = "Heading"
	Heading.BackgroundTransparency = 1
	Heading.AutomaticSize = Enum.AutomaticSize.XY
	Heading.FontFace = Regular.Light
	Heading.TextSize = 40
	Heading.TextColor3 = color
	Heading.TextXAlignment = Enum.TextXAlignment.Left
	Heading.Position = UDim2.fromOffset(-2, 0)
	Heading.Text = Language.spaced(t("MAP"))
	Language.changed(function() --[[ Line: 1240 ]]
		--[[
		Upvalues:
			[1] = Heading
			[2] = Language
			[3] = t
		--]]
		Heading.Text = Language.spaced(t("MAP"))
	end)
	Heading.Parent = Column
	Regular.Line(Column, 140, UDim2.fromOffset(0, 54)).BackgroundColor3 = color
	Sheet = Instance.new("Frame")
	Sheet.Name = "Sheet"
	Sheet.BackgroundColor3 = color
	Sheet.BorderSizePixel = 0
	Sheet.AnchorPoint = Vector2.new(0.5, 0.5)
	Sheet.ClipsDescendants = true
	local uiStyle_7 = Instance.new("UIStroke")
	uiStyle_7.Color = Regular.Ink
	uiStyle_7.Thickness = 1
	uiStyle_7.Parent = Sheet
	v_u_9 = Instance.new("ImageLabel")
	v_u_9.Name = "Drawing"
	v_u_9.BackgroundTransparency = 1
	v_u_9.Size = UDim2.fromScale(1, 1)
	v_u_9.ZIndex = 1
	v_u_9.Parent = Sheet
	v_u_10 = Instance.new("ImageLabel")
	v_u_10.Name = "Fog"
	v_u_10.BackgroundTransparency = 1
	v_u_10.Size = UDim2.fromScale(1, 1)
	v_u_10.ZIndex = 2
	v_u_10.Parent = Sheet
	Marks = Instance.new("Frame")
	Marks.Name = "Marks"
	Marks.BackgroundTransparency = 1
	Marks.Size = UDim2.fromScale(1, 1)
	Marks.ZIndex = 3
	Marks.Parent = Sheet
	Waiting = Instance.new("TextLabel")
	Waiting.Name = "Waiting"
	Waiting.BackgroundTransparency = 1
	Waiting.Size = UDim2.fromScale(1, 1)
	Waiting.FontFace = Regular.Regular
	Waiting.TextSize = 16
	Waiting.TextColor3 = Regular.Soft
	Waiting.ZIndex = 6
	Language.bind(Waiting, "Drawing the map...")
	Waiting.Parent = Sheet

	for index_38, entry_15 in Bonfires.List do
		bonfireButton(entry_15)
	end

	for index_39, entry_16 in Outposts.all() do
		outpostMark(entry_16)
	end

	local flag_29 = BehindWarning.arrowContent(color_3)

	if flag_29 then
		local ilabel = Instance.new("ImageLabel")
		ilabel.BackgroundTransparency = 1
		ilabel.ImageContent = flag_29
		v_u_11 = ilabel
	else
		local frame_3 = Instance.new("Frame")
		frame_3.BackgroundColor3 = color_3
		frame_3.BorderSizePixel = 0
		local uiStyle_8 = Instance.new("UICorner")
		uiStyle_8.CornerRadius = UDim.new(1, 0)
		uiStyle_8.Parent = frame_3
		v_u_11 = frame_3
	end

	v_u_11.Name = "You"
	v_u_11.AnchorPoint = Vector2.new(0.5, 0.5)
	v_u_11.Size = UDim2.fromOffset(flag_29 and 26 or 10, flag_29 and 26 or 10)
	v_u_11.ZIndex = 6
	v_u_11.Visible = false
	v_u_11.Parent = Marks
	Sheet.Parent = Map
	Hint = Instance.new("TextLabel")
	Hint.Name = "Hint"
	Hint.BackgroundTransparency = 1
	Hint.Position = UDim2.fromOffset(0, 72)
	Hint.Size = UDim2.fromOffset(190, 0)
	Hint.AutomaticSize = Enum.AutomaticSize.Y
	Hint.TextWrapped = true
	Hint.FontFace = Regular.Regular
	Hint.TextSize = 14
	Hint.TextColor3 = color_5
	Hint.TextXAlignment = Enum.TextXAlignment.Left
	Hint.TextYAlignment = Enum.TextYAlignment.Top
	Hint.Parent = Column
	local Bottom = Instance.new("Frame")
	Bottom.Name = "Bottom"
	Bottom.BackgroundTransparency = 1
	Bottom.AnchorPoint = Vector2.new(0, 1)
	Bottom.Position = UDim2.fromScale(0, 1)
	Bottom.Size = UDim2.fromOffset(190, 40)
	local uiStyle_9 = Instance.new("UIListLayout")
	uiStyle_9.SortOrder = Enum.SortOrder.LayoutOrder
	uiStyle_9.Parent = Bottom
	Bottom.Parent = Column
	local size_3 = Regular.Item(Bottom, mark("BACK"), 1, Regular.Back)
	size_3.Size = UDim2.fromOffset(190, size_3.Size.Y.Offset)

	for index_40, color_7 in size_3:GetChildren() do
		if color_7:IsA("TextLabel") then
			color_7.TextColor3 = color
		elseif color_7:IsA("Frame") then
			color_7.BackgroundColor3 = color
		end
	end

	Map.Parent = self
	layoutPage()
	Map:GetPropertyChangedSignal("AbsoluteSize"):Connect(layoutPage)
	ScreenScale.changed(function() --[[ Line: 1350 ]]
		--[[
		Upvalues:
			[1] = layoutPage
		--]]
		layoutPage()
	end)
	GuiService:GetPropertyChangedSignal("TopbarInset"):Connect(layoutPage)
	task.spawn(function() --[[ Line: 1356 ]]
		--[[
		Upvalues:
			[1] = ReplicatedStorage
			[2] = Map_2
			[3] = capturedVar_u_12
			[4] = Exploring
			[5] = flag_7
			[6] = onTravelGo
			[7] = onArrived
			[8] = Hud
			[9] = text
			[10] = amount_3
			[11] = flag_8
			[12] = param_2
			[13] = flag_9
			[14] = refreshTable
		--]]
		local Map_3 = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Map")
		Map_2 = Map_3
		Map_3.OnClientEvent:Connect(function(arguments: string, collection_3) --[[ Line: 1359 ]]
			--[[
			Upvalues:
				[1] = capturedVar_u_12
				[2] = Exploring
				[3] = flag_7
				[4] = onTravelGo
				[5] = onArrived
				[6] = Hud
				[7] = text
				[8] = amount_3
				[9] = flag_8
				[10] = param_2
				[11] = flag_9
				[12] = refreshTable
			--]]
			if arguments == "Explored" then
				capturedVar_u_12 = Exploring.decode(collection_3)
				flag_7 = true
				return
			elseif arguments == "Seen" and type(collection_3) == "table" then
				for index_41, collection_4 in collection_3 do
					if type(collection_4) ~= "number" then
						continue
					end

					Exploring.mark(capturedVar_u_12, collection_4)
				end

				flag_7 = true
				return
			elseif arguments == "Travel" and type(collection_3) == "string" then
				onTravelGo(collection_3)
				return
			elseif arguments == "Arrived" and type(collection_3) == "string" then
				task.spawn(onArrived, collection_3)
			elseif arguments == "TravelRefused" then
				Hud.notice(tostring(collection_3), 4)
				local v_108 = tostring(collection_3)
				local flag_30 = os.clock() + 4
				text = v_108
				amount_3 = flag_30
				flag_8 = false
				param_2 = nil
				flag_30 = flag_9
				flag_9 = nil

				if flag_30 then
					flag_30()
				end

				refreshTable.refresh()
				task.delay(4.05, refreshTable.refresh)
			end
		end)
		Map_3:FireServer("Sync")
	end)
	Map:GetPropertyChangedSignal("Visible"):Connect(function() --[[ Line: 1385 ]]
		--[[
		Upvalues:
			[1] = Map
			[2] = Map_2
			[3] = draw
			[4] = layoutPage
			[5] = refreshTable
		--]]
		if Map.Visible then
			if Map_2 then
				Map_2:FireServer("Sync")
			end

			task.spawn(draw)
			layoutPage()
			refreshTable.refresh()
		end
	end)

	for index_42, entry_17 in { "Bonfires", "RestAt", "GhostBeaten" } do
		localPlayer:GetAttributeChangedSignal(entry_17):Connect(function() --[[ Line: 1396 ]]
			--[[
			Upvalues:
				[1] = Map
				[2] = refreshTable
			--]]
			if Map.Visible then
				refreshTable.refresh()
			end
		end)
	end

	Language.changed(function() --[[ Line: 1402 ]]
		--[[
		Upvalues:
			[1] = Map
			[2] = refreshTable
		--]]
		if Map.Visible then
			refreshTable.refresh()
		end
	end)
	RunService.Heartbeat:Connect(function() --[[ Line: 1407 ]]
		--[[
		Upvalues:
			[1] = Map
			[2] = UIState
			[3] = Outposts_2
			[4] = flag_4
			[5] = placeYou
			[6] = amount_8
			[7] = refreshOutposts
			[8] = flag_7
			[9] = amount
			[10] = drawFog
		--]]
		if Map.Visible and UIState.MenuOpen then
			if flag_4 then
				placeYou()
			end

			if os.clock() - amount_8 >= 0.5 then
				refreshOutposts()
			end

			if flag_7 and os.clock() - amount >= 0.4 then
				drawFog()
			end
		else
			Outposts_2.burnForMap(false)
		end
	end)
	task.delay(12, draw)

	if RunService:IsStudio() then
		local StudioMapInput = Instance.new("BindableFunction")
		StudioMapInput.Name = "StudioMapInput"

		local function getStateTable(self_2: string?, flag_31: string?) --[[ Line: 1427 ]]
			--[[
			Upvalues:
				[1] = draw
				[2] = travel
				[3] = collection
				[4] = color_3
				[5] = flag_5
				[6] = flag_4
				[7] = Exploring
				[8] = capturedVar_u_12
				[9] = flag_8
				[10] = flag
				[11] = Sheet
				[12] = Hint
				[13] = v_u_11
			--]]
			if self_2 == "Draw" then
				draw()
			elseif self_2 == "Travel" and type(flag_31) == "string" then
				travel(flag_31)
			end

			local v_109 = {}
			local v_110 = {}

			for index_43, collection_5 in collection do
				if collection_5.Button.Visible then
					table.insert(v_109, index_43)
				end

				if not collection_5.Flame then
					continue
				end

				local flag_32 = true

				if collection_5.Flame.ImageColor3 == color_3 then
					table.insert(v_110, index_43)
				end
			end

			table.sort(v_109)
			local stateTableData = {
				["sqrt"] = nil,
				["capsule"] = nil,
				["disc"] = nil,
				["abs"] = nil,
				["ring"] = nil,
				["cos"] = nil,
				["sin"] = nil,
				["Magnitude"] = nil,
				["box"] = nil,
				["polyline"] = nil,
				["radius"] = nil,
				["Drawn"] = flag_5,
				["CanDraw"] = flag_4,
				["Explored"] = Exploring.count(capturedVar_u_12),
				["Shown"] = v_109,
				["Marks"] = false and "Flame" or "Round",
				["Red"] = v_110,
				["Travelling"] = flag_8,
				["Picture"] = flag_5 and (flag and "Ink" or "Aerial") or nil
			}
			stateTableData.Side = math.floor(Sheet.AbsoluteSize.X)
			stateTableData.Hint = Hint.Text
			stateTableData.You = v_u_11.Visible and { v_u_11.Position.X.Scale, v_u_11.Position.Y.Scale, v_u_11.Rotation } or nil
			return stateTableData
		end
		StudioMapInput.OnInvoke = getStateTable

		StudioMapInput.Parent = ReplicatedStorage
	end

	return Map
end
refreshTable.build = build

return refreshTable
