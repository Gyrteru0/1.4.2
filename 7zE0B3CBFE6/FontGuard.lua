-- [[ game.StarterPlayer.StarterPlayerScripts.Client.FontGuard ]]
-- Decompiled with x2125.xyz
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TextService = game:GetService("TextService")
local Startup = require(script.Parent.Startup)
local collection = {
	{
		["Enum"] = "rbxasset://fonts/families/JosefinSans.json",
		["Regular"] = nil,
		["Weight"] = Enum.FontWeight.Light
	},
	{
		["Enum"] = "rbxasset://fonts/families/JosefinSans.json",
		["Regular"] = nil,
		["Weight"] = Enum.FontWeight.SemiBold
	},
	{
		["Enum"] = "rbxasset://fonts/families/JosefinSans.json",
		["Regular"] = nil,
		["Weight"] = Enum.FontWeight.Bold
	}
}
local entry = {
	5,
	15,
	30,
	60,
	120
}
local stateTable = {}
local collectionTable = {}
local entryTable = {}
local collectionState = setmetatable({}, {
	["PlayerGui"] = "k"
})
local entryState = setmetatable({}, {
	["PlayerGui"] = "k"
})
local flag = false

local function keyOf(Family: userdata) --[[ Line: 61 ]]
	return Family.Family .. "|" .. Family.Weight.Name
end

local function isText(param: userdata) --[[ Line: 65 ]]
	return param:IsA("TextLabel") or (param:IsA("TextButton") or param:IsA("TextBox"))
end

local function fallbackOf(Family_2: userdata) --[[ Line: 69 ]]
	return Font.new(Family_2.Family, Enum.FontWeight.Regular, Family_2.Style)
end

local function sameFont(Family_3: userdata, Family_4: userdata) --[[ Line: 73 ]]
	local flag_2

	if Family_3.Family == Family_4.Family and Family_3.Weight == Family_4.Weight then
		flag_2 = Family_3.Style == Family_4.Style
	else
		flag_2 = false
	end

	return flag_2
end

local function apply(FontFace: userdata) --[[ Line: 77 ]]
	--[[
	Upvalues:
		[1] = entryTable
		[2] = collectionState
	--]]
	local FontFace_2 = FontFace.FontFace

	if entryTable[FontFace_2.Family .. "|" .. FontFace_2.Weight.Name] then
		collectionState[FontFace] = FontFace_2
		FontFace.FontFace = Font.new(FontFace_2.Family, Enum.FontWeight.Regular, FontFace_2.Style)
	end
end

local function watch(FontFace_3: userdata) --[[ Line: 86 ]]
	--[[
	Upvalues:
		[1] = entryState
		[2] = collectionState
		[3] = entryTable
	--]]
	if not entryState[FontFace_3] then
		entryState[FontFace_3] = true
		FontFace_3:GetPropertyChangedSignal("FontFace"):Connect(function() --[[ Line: 91 ]]
			--[[
			Upvalues:
				[1] = collectionState
				[2] = FontFace_3
				[3] = entryTable
			--]]
			local Family_5 = collectionState[FontFace_3]
			local FontFace_4 = FontFace_3.FontFace

			if Family_5 then
				local v_3 = Font.new(Family_5.Family, Enum.FontWeight.Regular, Family_5.Style)

				if FontFace_4.Family == v_3.Family and FontFace_4.Weight == v_3.Weight then
					local v_2 = FontFace_4.Style == v_3.Style
				else
					local flag_3 = false
				end

				if Family_5 then
					return
				end
			end

			collectionState[FontFace_3] = nil
			local v_3 = FontFace_3.FontFace

			if entryTable[v_3.Family .. "|" .. v_3.Weight.Name] then
				collectionState[Family_5] = v_3
				Family_5.FontFace = Font.new(v_3.Family, Enum.FontWeight.Regular, v_3.Style)
			end
		end)
	end
end

local function startSweeping() --[[ Line: 102 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = Players
		[3] = entryState
		[4] = collectionState
		[5] = entryTable
	--]]
	if not flag then
		flag = true
		local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
		PlayerGui.DescendantAdded:Connect(function(descendant) --[[ Line: 108 ]]
			--[[
			Upvalues:
				[1] = entryState
				[2] = collectionState
				[3] = entryTable
			--]]
			if descendant:IsA("TextLabel") or (descendant:IsA("TextButton") or descendant:IsA("TextBox")) then
				if not entryState[descendant] then
					entryState[descendant] = true
					descendant:GetPropertyChangedSignal("FontFace"):Connect(function() --[[ Line: 91 ]]
						--[[
						Upvalues:
							[1] = collectionState
							[2] = descendant
							[3] = entryTable
						--]]
						local Family_6 = collectionState[descendant]
						local FontFace_5 = descendant.FontFace

						if Family_6 then
							local v_6 = Font.new(Family_6.Family, Enum.FontWeight.Regular, Family_6.Style)

							if FontFace_5.Family == v_6.Family and FontFace_5.Weight == v_6.Weight then
								local v_5 = FontFace_5.Style == v_6.Style
							else
								local flag_4 = false
							end

							if Family_6 then
								return
							end
						end

						collectionState[descendant] = nil
						local v_6 = descendant.FontFace

						if entryTable[v_6.Family .. "|" .. v_6.Weight.Name] then
							collectionState[Family_6] = v_6
							Family_6.FontFace = Font.new(v_6.Family, Enum.FontWeight.Regular, v_6.Style)
						end
					end)
				end

				local FontFace_6 = descendant.FontFace

				if entryTable[FontFace_6.Family .. "|" .. FontFace_6.Weight.Name] then
					collectionState[descendant] = FontFace_6
					descendant.FontFace = Font.new(FontFace_6.Family, Enum.FontWeight.Regular, FontFace_6.Style)
				end
			end
		end)

		for index, FontFace_7 in PlayerGui:GetDescendants() do
			if not (FontFace_7:IsA("TextLabel") or (FontFace_7:IsA("TextButton") or FontFace_7:IsA("TextBox"))) or entryState[FontFace_7] then
				continue
			end

			entryState[FontFace_7] = true
			FontFace_7:GetPropertyChangedSignal("FontFace"):Connect(function() --[[ Line: 91 ]]
				--[[
				Upvalues:
					[1] = collectionState
					[2] = FontFace_7
					[3] = entryTable
				--]]
				local Family_7 = collectionState[FontFace_7]
				local FontFace_8 = FontFace_7.FontFace

				if Family_7 then
					local v_9 = Font.new(Family_7.Family, Enum.FontWeight.Regular, Family_7.Style)

					if FontFace_8.Family == v_9.Family and FontFace_8.Weight == v_9.Weight then
						local v_8 = FontFace_8.Style == v_9.Style
					else
						local flag_5 = false
					end

					if Family_7 then
						return
					end
				end

				collectionState[FontFace_7] = nil
				local v_9 = FontFace_7.FontFace

				if entryTable[v_9.Family .. "|" .. v_9.Weight.Name] then
					collectionState[Family_7] = v_9
					Family_7.FontFace = Font.new(v_9.Family, Enum.FontWeight.Regular, v_9.Style)
				end
			end)
		end
	end
end

local function useFallback(flag_6: string) --[[ Line: 121 ]]
	--[[
	Upvalues:
		[1] = entryTable
		[2] = startSweeping
		[3] = Players
		[4] = collectionState
	--]]
	if not entryTable[flag_6] then
		entryTable[flag_6] = true
		startSweeping()
		local PlayerGui_2 = Players.LocalPlayer:FindFirstChild("PlayerGui")

		if PlayerGui_2 then
			for index_2, FontFace_9 in PlayerGui_2:GetDescendants() do
				if not (FontFace_9:IsA("TextLabel") or (FontFace_9:IsA("TextButton") or FontFace_9:IsA("TextBox"))) then
					continue
				end

				local FontFace_10 = FontFace_9.FontFace

				if entryTable[FontFace_10.Family .. "|" .. FontFace_10.Weight.Name] then
					collectionState[FontFace_9] = FontFace_10
					FontFace_9.FontFace = Font.new(FontFace_10.Family, Enum.FontWeight.Regular, FontFace_10.Style)
				end
			end
		end
	end
end

local function putBack(flag_7: string) --[[ Line: 137 ]]
	--[[
	Upvalues:
		[1] = entryTable
		[2] = collectionState
	--]]
	if entryTable[flag_7] then
		entryTable[flag_7] = false

		for Parent, collection_2 in collectionState do
			if collection_2.Family .. "|" .. collection_2.Weight.Name ~= flag_7 then
				continue
			end

			collectionState[Parent] = nil

			if Parent.Parent then
				Parent.FontFace = collection_2
			end
		end
	end
end

local function fetch(Family_8) --[[ Line: 153 ]]
	--[[
	Upvalues:
		[1] = RunService
		[2] = ReplicatedStorage
		[3] = TextService
	--]]
	if RunService:IsStudio() then
		local v_11 = ReplicatedStorage:GetAttribute("StudioFontSlow")

		if type(v_11) == "number" then
			task.wait(v_11)
		end

		if ReplicatedStorage:GetAttribute("StudioFontFail") == true then
			return false
		end
	end

	local v_11 = Instance.new("GetTextBoundsParams")
	v_11.Text = "AKAYUKI"
	v_11.Font = Font.new(Family_8.Family, Family_8.Weight)
	v_11.Size = 20
	v_11.Width = 1000
	return pcall(TextService.GetTextBoundsAsync, TextService, v_11)
end

local function check(Family_9) --[[ Line: 171 ]]
	--[[
	Upvalues:
		[1] = Startup
		[2] = useFallback
		[3] = entry
		[4] = fetch
		[5] = entryTable
		[6] = putBack
	--]]
	local flag_8 = Family_9.Family .. "|" .. Family_9.Weight.Name
	local capturedVar_u_12 = "FontGuard." .. Family_9.Weight.Name
	local callback = Startup.pending(capturedVar_u_12)
	local value = os.clock()
	local flag_9 = false
	local flag_10 = nil

	local function settle() --[[ Line: 178 ]]
		--[[
		Upvalues:
			[1] = flag_9
			[2] = callback
		--]]
		if not flag_9 then
			flag_9 = true
			callback()
		end
	end

	task.delay(4, function() --[[ Line: 184 ]]
		--[[
		Upvalues:
			[1] = Family_9
			[2] = useFallback
			[3] = flag_8
			[4] = flag_10
			[5] = Startup
			[6] = capturedVar_u_12
			[7] = value
			[8] = flag_9
			[9] = callback
		--]]
		if Family_9.State == "Loading" then
			Family_9.State = "Slow"
			useFallback(flag_8)
			flag_10 = Startup.problem(capturedVar_u_12, "Slow", os.clock() - value)
			print(string.format("[fonts] Josefin Sans %s not here after %d s: drawn in Regular until it is", Family_9.Weight.Name, 4))

			if not flag_9 then
				flag_9 = true
				callback()
			end
		end
	end)

	for index_3 = 1, #entry + 1 do
		if fetch(Family_9) then
			Family_9.State = "Loaded"
			Family_9.Since = os.clock() - value

			if entryTable[flag_8] then
				putBack(flag_8)
				print(string.format("[fonts] Josefin Sans %s arrived after %.1f s: back in it", Family_9.Weight.Name, Family_9.Since))
			end

			if not flag_9 then
				flag_9 = true
				callback()
			end

			return
		end

		Family_9.State = "Failed"
		useFallback(flag_8)

		if flag_10 then
			flag_10.Problem = "Error"
		else
			flag_10 = Startup.problem(capturedVar_u_12, "Error", os.clock() - value)
		end

		if index_3 == 1 then
			warn(string.format("[fonts] Josefin Sans %s couldn\'t be fetched: drawn in Regular, trying again", Family_9.Weight.Name))
		end

		if not flag_9 then
			flag_9 = true
			callback()
		end

		if index_3 > #entry then
			continue
		end

		task.wait(entry[index_3])
	end

	warn(string.format("[fonts] Josefin Sans %s never arrived: staying in Regular", Family_9.Weight.Name))
end

local function state() --[[ Line: 222 ]]
	--[[
	Upvalues:
		[1] = collectionTable
		[2] = entryTable
		[3] = collectionState
	--]]
	local v_13 = {}

	for index_4, collection_3 in collectionTable do
		v_13[index_4] = {
			nil,
			["Family"] = nil,
			["|"] = nil,
			["State"] = collection_3.State,
			["Fallback"] = entryTable[index_4] == true,
			["Seconds"] = collection_3.Since
		}
	end

	for index_5 in collectionState do
		local value_2 = value_2 + 1
	end

	return {
		["TextLabel"] = nil,
		["IsA"] = nil,
		["Faces"] = v_13,
		["Swapped"] = 0
	}
end
stateTable.state = state

local function start() --[[ Line: 234 ]]
	--[[
	Upvalues:
		[1] = collection
		[2] = collectionTable
		[3] = check
		[4] = RunService
		[5] = stateTable
		[6] = ReplicatedStorage
	--]]
	for index_6, collection_4 in collection do
		local state_table = {
			nil,
			["Family"] = nil,
			["|"] = "Loading",
			["Name"] = 0,
			["Family"] = collection_4.Family,
			["Weight"] = collection_4.Weight
		}
		collectionTable[collection_4.Family .. "|" .. collection_4.Weight.Name] = state_table
		task.spawn(check, state_table)
	end

	if RunService:IsStudio() then
		local StudioFontGuardInput = Instance.new("BindableFunction")
		StudioFontGuardInput.Name = "StudioFontGuardInput"

		local function OnInvoke() --[[ Line: 243 ]]
			--[[
			Upvalues:
				[1] = stateTable
			--]]
			return stateTable.state()
		end
		StudioFontGuardInput.OnInvoke = OnInvoke

		StudioFontGuardInput.Parent = ReplicatedStorage
	end
end
stateTable.start = start

return stateTable
