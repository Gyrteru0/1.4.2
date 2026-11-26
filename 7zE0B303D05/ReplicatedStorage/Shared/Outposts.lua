-- [[ game.ReplicatedStorage.Shared.Outposts ]]
-- Decompiled with x2125.xyz
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local mark = require(script.Parent.Lang).mark
local config = {
	["Live"] = false,
	["InStudio"] = false,
	["Bands"] = {
		{
			["From"] = "I",
			["bandOf"] = 30,
			["LV {from}–{to}"] = 49,
			["to"] = 3,
			["rangeText"] = 4,
			["At"] = 40,
			["Y"] = 1000,
			["Radius"] = 10000
		},
		{
			["From"] = "II",
			["bandOf"] = 50,
			["LV {from}–{to}"] = 69,
			["to"] = 3,
			["rangeText"] = 6,
			["At"] = 120,
			["Y"] = 1500,
			["Radius"] = 30000
		},
		{
			["From"] = "III",
			["bandOf"] = 70,
			["to"] = 3,
			["rangeText"] = 8,
			["At"] = 320,
			["Y"] = 2000,
			["Radius"] = 80000
		}
	},
	["List"] = {},
	["StudioList"] = {
		{
			["From"] = "TestI",
			["Peaceful"] = "I",
			["Position"] = nil,
			["At"] = Vector2.new(-170, -382)
		},
		{
			["From"] = "TestII",
			["Peaceful"] = "II",
			["Position"] = nil,
			["At"] = Vector2.new(-170, 642)
		},
		{
			["From"] = "TestIII",
			["Peaceful"] = "III",
			["Position"] = nil,
			["At"] = Vector2.new(-698, -254)
		}
	},
	["Area"] = {
		["I"] = 40,
		["Need"] = 16
	},
	["Activate"] = {
		["XPCap"] = 10,
		["III"] = 60
	},
	["Capture"] = {
		["TestII"] = 10,
		["TestIII"] = 10
	},
	["Hold"] = {
		["OffAfter"] = 5
	},
	["Pay"] = {
		["Capture"] = 10,
		["Leave"] = 60,
		["Hold"] = 0.5
	},
	["Kit"] = {
		["Pay"] = 1000,
		["Blood"] = true,
		["HitLoss"] = nil,
		["PoiseTough"] = 0.3,
		["Recovery"] = 0.1,
		["Shallow"] = 0.25,
		["Deep"] = 1,
		["HitLoss"] = {
			["Kill"] = 20,
			["OutpostHeld"] = 40,
			["OutpostLevel"] = 80,
			["IsStudio"] = 100,
			[105] = 150,
			[107] = 250
		}
	},
	["HELD"] = "OutpostHeld",
	["STUDIO_LEVEL"] = "OutpostLevel",
	["FOLDER"] = "Outposts"
}
local flag = RunService:IsStudio()

local function on() --[[ Line: 157 ]]
	--[[
	Upvalues:
		[1] = config
		[2] = flag
	--]]
	local flag_2 = not config.Live and config.InStudio

	if flag_2 then
		flag_2 = flag
	end

	return flag_2
end
config.on = on

local function all() --[[ Line: 163 ]]
	--[[
	Upvalues:
		[1] = config
		[2] = flag
	--]]
	if config.on() then
		if #config.List == 0 and flag then
			return config.StudioList
		else
			return config.List
		end
	else
		return {}
	end
end
config.all = all

local entry = nil

local function get(self) --[[ Line: 174 ]]
	--[[
	Upvalues:
		[1] = entry
		[2] = config
	--]]
	if entry == nil then
		local v_1 = {}

		for index, Key in config.all() do
			v_1[Key.Key] = Key
		end

		entry = v_1
	end

	if type(self) == "string" then
		return entry[self]
	else
		return nil
	end
end
config.get = get

local function band(self_2) --[[ Line: 185 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	for index_2, Key_2 in config.Bands do
		if Key_2.Key ~= self_2 then
			continue
		end

		return Key_2
	end

	return nil
end
config.band = band

local function bandOf(self_3) --[[ Line: 195 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	if type(self_3) ~= "number" or self_3 ~= self_3 then
		return nil
	end

	for index_3, From in config.Bands do
		if From.From > self_3 or From.To ~= nil and self_3 > From.To then
			continue
		end

		return From
	end

	return nil
end
config.bandOf = bandOf

local function unlockLevel() --[[ Line: 208 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	return config.Bands[1].From
end
config.unlockLevel = unlockLevel

local function rangeText(self_4) --[[ Line: 214 ]]
	--[[
	Upvalues:
		[1] = mark
	--]]
	if self_4.To then
		return mark("LV {from}–{to}"), {
			["InStudio"] = nil,
			["on"] = nil,
			["from"] = self_4.From,
			["to"] = self_4.To
		}
	else
		return mark("LV {from}+"), {
			["InStudio"] = nil,
			["from"] = self_4.From
		}
	end
end
config.rangeText = rangeText

local function inArea(self_5, X: vector) --[[ Line: 223 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local value = X.X - self_5.At.X
	local value_2 = X.Z - self_5.At.Y
	local Radius = config.Area.Radius
	return value * value + value_2 * value_2 <= Radius * Radius
end
config.inArea = inArea

local gui = nil

local function stateOf(self_6: string) --[[ Line: 231 ]]
	--[[
	Upvalues:
		[1] = gui
		[2] = ReplicatedStorage
		[3] = config
	--]]
	local gui_2 = gui

	if gui_2 == nil or gui_2.Parent == nil then
		gui_2 = ReplicatedStorage:FindFirstChild(config.FOLDER)
		gui = gui_2
	end

	if gui_2 then
		return gui_2:FindFirstChild(self_6)
	else
		return nil
	end
end
config.stateOf = stateOf

local function active(self_7: string) --[[ Line: 240 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local flag_3 = config.stateOf(self_7)
	local flag_4

	if flag_3 == nil then
		flag_4 = false
	else
		flag_4 = flag_3:GetAttribute("Active") == true
	end

	return flag_4
end
config.active = active

local value_3 = (-1 / 0)
local entryTable = {}
local flag_5 = false

local function activeNow() --[[ Line: 251 ]]
	--[[
	Upvalues:
		[1] = value_3
		[2] = entryTable
		[3] = flag_5
		[4] = config
	--]]
	local value_4 = os.clock()

	if value_4 - value_3 >= 0.2 then
		value_3 = value_4
		table.clear(entryTable)
		flag_5 = false

		for index_4, Band in config.all() do
			if not config.active(Band.Key) then
				continue
			end

			value_4 = entryTable[Band.Band]

			if value_4 == nil then
				local v_2 = {}
				entryTable[Band.Band] = v_2
			end

			table.insert(value_4, Band)
			flag_5 = true
		end
	end

	return entryTable
end

local function activeAt(self_8: vector, param) --[[ Line: 273 ]]
	--[[
	Upvalues:
		[1] = activeNow
		[2] = flag_5
		[3] = config
	--]]
	local entryState = activeNow()

	if not flag_5 then
		return nil
	end

	local Key_3 = config.bandOf(param)
	local collection

	if Key_3 then
		collection = entryState[Key_3.Key]
	else
		collection = nil
	end

	if collection then
		for index_5, collection_2 in collection do
			if not config.inArea(collection_2, self_8) then
				continue
			end

			return collection_2
		end
	end

	return nil
end
config.activeAt = activeAt

local function levelOf(self_9: userdata, flag_6: userdata?) --[[ Line: 292 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = config
	--]]
	local Level

	if flag_6 then
		Level = flag_6:GetAttribute("Level")
	elseif flag then
		Level = self_9:GetAttribute(config.STUDIO_LEVEL)
	else
		Level = nil
	end

	if type(Level) == "number" then
		return Level
	else
		return nil
	end
end
config.levelOf = levelOf

local function fightOf(self_10: userdata, flag_7: userdata?, position: userdata?, flag_8: string?) --[[ Line: 301 ]]
	--[[
	Upvalues:
		[1] = config
		[2] = activeNow
		[3] = flag_5
	--]]
	if config.on() then
		local Key_4 = self_10:GetAttribute(config.HELD)

		if type(Key_4) == "string" then
			return Key_4
		elseif position == nil or flag_8 ~= nil then
			return nil
		else
			activeNow()

			if flag_5 then
				if flag_7 and flag_7:GetAttribute("Peaceful") == true then
					return nil
				else
					Key_4 = config.activeAt(position.Position, config.levelOf(self_10, flag_7))

					if Key_4 then
						return Key_4.Key
					else
						return nil
					end
				end
			else
				return nil
			end
		end
	else
		return nil
	end
end
config.fightOf = fightOf

return config
