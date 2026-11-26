-- [[ game.ReplicatedStorage.Shared.Lang ]]
-- Decompiled with x2125.xyz
local Languages = script.Parent:WaitForChild("Languages")
local config = {
	["ENGLISH"] = "English",
	["LANGUAGES"] = {}
}
local entry = {}
local collection = Languages:GetChildren()
table.sort(collection, function(Name, Name_2) --[[ Line: 62 ]]
	return Name.Name < Name_2.Name
end)
local collectionTable = { Languages:WaitForChild(config.ENGLISH) }
local flag = collectionTable[1]

for index, collection_2 in collection do
	if collection_2 == flag then
		continue
	end

	table.insert(collectionTable, collection_2)
end

for index_2, collection_3 in collectionTable do
	if not collection_3:IsA("ModuleScript") then
		continue
	end

	local collection_4 = require(collection_3)
	local state_table = {
		["of"] = nil,
		["forPlayer"] = nil,
		["lower"] = nil,
		["Key"] = collection_3.Name,
		["Name"] = collection_4.Name or collection_3.Name,
		["Locales"] = collection_4.Locales or {}
	}
	table.insert(config.LANGUAGES, state_table)

	if collection_3 ~= flag then
		local Lines = collection_4.Lines

		if type(Lines) == "table" then
			local v_1 = {}

			for index_3, entry_2 in collection_4.Lines do
				if type(index_3) ~= "string" or (type(entry_2) ~= "string" or entry_2 == "") then
					continue
				end

				v_1[index_3] = entry_2
			end

			entry[collection_3.Name] = v_1
		end
	end
end

config.SCREEN = 1

local function mark(self: string) --[[ Line: 97 ]]
	return self
end
config.mark = mark

local function fill(self_2: string, stateMap) --[[ Line: 102 ]]
	if stateMap == nil then
		return self_2
	else
		return string.gsub(self_2, "{([%w_]+)}", function(param) --[[ Line: 106 ]]
			--[[
			Upvalues:
				[1] = stateMap
			--]]
			local flag_2 = stateMap[param]

			if flag_2 == nil then
				return nil
			else
				return tostring(flag_2)
			end
		end)
	end
end
config.fill = fill

local function valid(self_3) --[[ Line: 113 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	if type(self_3) ~= "string" then
		return false
	end

	for index_4, Key in config.LANGUAGES do
		if Key.Key ~= self_3 then
			continue
		end

		return true
	end

	return false
end
config.valid = valid

local function text(self_4: string?, param_2: string, param_3) --[[ Line: 127 ]]
	--[[
	Upvalues:
		[1] = entry
		[2] = config
	--]]
	local entryTable

	if self_4 then
		entryTable = entry[self_4]
	else
		entryTable = nil
	end

	local v_2

	if entryTable then
		v_2 = entryTable[param_2]
	else
		v_2 = nil
	end

	return config.fill(v_2 or param_2, param_3)
end
config.text = text

local function of(self_5: userdata?) --[[ Line: 136 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	if self_5 == nil then
		return nil
	else
		local Language = self_5:GetAttribute("Language")

		if type(Language) == "string" and config.valid(Language) then
			return Language
		elseif self_5:IsA("Player") then
			return config.guess(self_5.LocaleId)
		else
			return nil
		end
	end
end
config.of = of

local function forPlayer(self_6: userdata?, param_4: string, param_5) --[[ Line: 148 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	return config.text(config.of(self_6), param_4, param_5)
end
config.forPlayer = forPlayer

local function guess(self_7: string?) --[[ Line: 155 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local flag_3 = string.lower(self_7 or "")
	local amount = 0

	for index_5, Locales in config.LANGUAGES do
		for index_6, entry_3 in Locales.Locales do
			if amount >= #entry_3 then
				continue
			end

			local flag_4 = #entry_3

			if string.sub(flag_3, 1, flag_4) == string.lower(entry_3) then
				local Key_2 = Locales.Key
				amount = #entry_3
			end
		end
	end

	return config.ENGLISH
end
config.guess = guess

local function upper(self_8: string) --[[ Line: 171 ]]
	local v_3 = {}

	for index_7, entry_4 in utf8.codes(self_8) do
		local entry_4

		if entry_4 >= 97 and entry_4 <= 122 then
			entry_4 = entry_4 - 32
		elseif entry_4 >= 224 and (entry_4 <= 254 and entry_4 ~= 247) then
			entry_4 = entry_4 - 32
		elseif entry_4 == 255 then
			entry_4 = 376
		elseif entry_4 == 305 then
			entry_4 = 73
		elseif entry_4 >= 256 and (entry_4 <= 311 and entry_4 % 2 == 1) or entry_4 >= 330 and (entry_4 <= 375 and entry_4 % 2 == 1) then
			entry_4 = entry_4 - 1
		elseif entry_4 >= 313 and (entry_4 <= 328 and entry_4 % 2 == 0) or entry_4 >= 377 and (entry_4 <= 382 and entry_4 % 2 == 0) then
			entry_4 = entry_4 - 1
		elseif entry_4 >= 945 and (entry_4 <= 969 and entry_4 ~= 962) then
			entry_4 = entry_4 - 32
		elseif entry_4 >= 1072 and entry_4 <= 1103 then
			entry_4 = entry_4 - 32
		elseif entry_4 >= 1104 and entry_4 <= 1119 then
			entry_4 = entry_4 - 80
		elseif entry_4 == 417 or entry_4 == 432 then
			entry_4 = entry_4 - 1
		elseif (entry_4 >= 7680 and entry_4 <= 7829 or entry_4 >= 7840 and entry_4 <= 7935) and entry_4 % 2 == 1 then
			entry_4 = entry_4 - 1
		end

		table.insert(v_3, utf8.char(entry_4))
	end

	return table.concat(v_3)
end
config.upper = upper

local function joinsLetterBefore(flag_5: number) --[[ Line: 205 ]]
	local flag_6

	if flag_5 >= 768 and flag_5 <= 879 or (flag_5 == 3633 or flag_5 >= 3636 and flag_5 <= 3642 or (flag_5 >= 3655 and flag_5 <= 3662 or (flag_5 >= 6832 and flag_5 <= 6911 or flag_5 >= 8400 and flag_5 <= 8447))) then
		flag_6 = true
	elseif flag_5 >= 65056 then
		flag_6 = flag_5 <= 65071
	else
		flag_6 = false
	end

	return flag_6
end

local function isThai(param_6: string) --[[ Line: 213 ]]
	for index_8, entry_5 in utf8.codes(param_6) do
		if entry_5 < 3584 or entry_5 > 3711 then
			continue
		end

		return true
	end

	return false
end

local stateTableState = {
	["dayMonth"] = true,
	["script"] = true
}

local function isChinese(param_7: string) --[[ Line: 228 ]]
	for index_9, entry_6 in utf8.codes(param_7) do
		if entry_6 >= 19968 and entry_6 <= 40959 or (entry_6 >= 13312 and entry_6 <= 19903 or entry_6 >= 63744 and entry_6 <= 64255) then
			local flag_7 = true
		elseif entry_6 >= 12352 and entry_6 <= 12543 or (entry_6 >= 12784 and entry_6 <= 12799 or (entry_6 >= 4352 and entry_6 <= 4607 or (entry_6 >= 12592 and entry_6 <= 12687 or entry_6 >= 44032 and entry_6 <= 55215))) then
			return false
		end
	end

	return false
end

local function spacedLetters(param_8: string) --[[ Line: 241 ]]
	local v_4, flag_8, v_5

	for index_10, entry_7 in utf8.codes(param_8) do
		if entry_7 < 3584 or entry_7 > 3711 then
			continue
		end

		if true then
			return param_8
		end

		local entryState = {}

		for index_11, entry_8 in utf8.codes(param_8) do
			v_4 = utf8.char(entry_8)

			if entry_8 >= 768 and entry_8 <= 879 or (entry_8 == 3633 or entry_8 >= 3636 and entry_8 <= 3642 or (entry_8 >= 3655 and entry_8 <= 3662 or (entry_8 >= 6832 and entry_8 <= 6911 or entry_8 >= 8400 and entry_8 <= 8447))) then
				flag_8 = true
			elseif entry_8 >= 65056 then
				flag_8 = entry_8 <= 65071
			else
				flag_8 = false
			end

			if flag_8 and #entryState > 0 then
				v_5 = #entryState
				entryState[v_5] = entryState[v_5] .. v_4
			else
				table.insert(entryState, v_4)
			end
		end

		return table.concat(entryState, " ")
	end

	if false then
		return param_8
	end

	local entryState = {}

	for index_11, entry_8 in utf8.codes(param_8) do
		v_4 = utf8.char(entry_8)

		if entry_8 >= 768 and entry_8 <= 879 or (entry_8 == 3633 or entry_8 >= 3636 and entry_8 <= 3642 or (entry_8 >= 3655 and entry_8 <= 3662 or (entry_8 >= 6832 and entry_8 <= 6911 or entry_8 >= 8400 and entry_8 <= 8447))) then
			flag_8 = true
		elseif entry_8 >= 65056 then
			flag_8 = entry_8 <= 65071
		else
			flag_8 = false
		end

		if flag_8 and #entryState > 0 then
			v_5 = #entryState
			entryState[v_5] = entryState[v_5] .. v_4
		else
			table.insert(entryState, v_4)
		end
	end

	return table.concat(entryState, " ")
end

local function spaced(self_9: string, flag_9, flag_10: string?) --[[ Line: 265 ]]
	--[[
	Upvalues:
		[1] = stateTableState
		[2] = isChinese
		[3] = config
		[4] = spacedLetters
	--]]
	if flag_10 then
		local flagTable = stateTableState[flag_10] == true
	else
		local flagTable = isChinese(self_9)
	end

	if flagTable then
		if flag_9 then
			return config.fill(self_9, flag_9)
		else
			return self_9
		end
	end

	local flagTable = {}

	for index_12 in string.gmatch(self_9, "%S+") do
		local v_6 = {}

		while 1 <= #index_12 do
			local value
			local value_2
			value, value_2 = string.find(index_12, "{[%w_]+}", v_8)
			local v_7 = (value or #index_12 + 1) - 1
			local flag_11 = string.sub(index_12, v_8, v_7)

			if flag_11 ~= "" then
				table.insert(v_6, spacedLetters(flag_11))
			end

			if value == nil then
				break
			end

			flag_11 = string.sub(index_12, value, value_2)
			table.insert(v_6, flag_11)
			local v_8 = value_2 + 1
		end

		table.insert(flagTable, table.concat(v_6, " "))
	end

	local value_2 = table.concat(flagTable, "   ")

	if flag_9 then
		return config.fill(value_2, flag_9)
	else
		return value_2
	end
end
config.spaced = spaced

local function localeOf(self_10: string?) --[[ Line: 293 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	for index_13, Locales_2 in config.LANGUAGES do
		if Locales_2.Key ~= self_10 or (Locales_2.Key == config.ENGLISH or not Locales_2.Locales[1]) then
			continue
		end

		return Locales_2.Locales[1]
	end

	return "en-gb"
end
config.localeOf = localeOf

local stateTableData = {
	["dayMonth"] = "M[月]D[日]",
	["script"] = "M[月]D[日]"
}

local function dayMonth(self_11: string?) --[[ Line: 308 ]]
	--[[
	Upvalues:
		[1] = stateTableData
	--]]
	return not (self_11 and stateTableData[self_11]) and "D MMMM" or stateTableData[self_11]
end
config.dayMonth = dayMonth

local function nameOf(self_12: string) --[[ Line: 313 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	for index_14, Name_3 in config.LANGUAGES do
		if Name_3.Key ~= self_12 then
			continue
		end

		return Name_3.Name
	end

	return self_12
end
config.nameOf = nameOf

return config
