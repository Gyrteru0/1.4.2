-- [[ game.StarterPlayer.StarterPlayerScripts.Client.ScreenScale ]]
-- Decompiled with x2125.xyz
local size_data = {
	["HEIGHT"] = 720,
	["WIDTH"] = 960,
	["MIN"] = 0.5,
	["MAX"] = 3
}
local collection = {}
local collectionTable = {}
local amount = 1
local flag = nil
local flag_2 = 1
local amount_2 = 1

local function measure() --[[ Line: 79 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = amount
		[3] = amount_2
		[4] = size_data
		[5] = flag_2
	--]]
	if flag then
		return flag
	end

	local camera = workspace.CurrentCamera

	if camera then
		local v_8 = camera.ViewportSize
	else
		local v_8 = Vector2.zero
	end

	if v_8.X < 2 or v_8.Y < 2 then
		return amount
	end

	local v_3 = v_8.Y / size_data.HEIGHT
	local v_4 = v_8.X / size_data.WIDTH
	local v_5 = math.min(v_3, v_4)
	amount_2 = math.clamp(v_5, size_data.MIN, size_data.MAX)
	local v_6 = amount_2 * flag_2
	local v_7 = v_8.X / size_data.WIDTH
	local v_8 = math.min(v_6, v_7)
	return math.max(amount_2, v_8)
end

local function prune() --[[ Line: 97 ]]
	--[[
	Upvalues:
		[1] = collection
	--]]
	for index = #collection, 1, -1 do
		if collection[index].Parent ~= nil then
			continue
		end

		table.remove(collection, index)
	end
end

local entry = setmetatable({}, {
	["X"] = "k"
})

local function scaleFor(value: number?) --[[ Line: 110 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = amount
		[3] = amount_2
	--]]
	if value == nil or flag then
		return amount
	end

	local camera_2 = workspace.CurrentCamera
	local Y = not camera_2 and 0 or camera_2.ViewportSize.Y

	if Y < 2 then
		return amount
	end

	local v_9 = Y / value
	local v_10 = math.min(amount, v_9)
	return math.max(amount_2, v_10)
end

local function refresh() --[[ Line: 122 ]]
	--[[
	Upvalues:
		[1] = measure
		[2] = amount
		[3] = prune
		[4] = collection
		[5] = entry
		[6] = flag
		[7] = amount_2
		[8] = collectionTable
	--]]
	local v_11 = measure()
	local flag_3 = v_11 ~= amount
	amount = v_11
	prune()

	for index_2, collection_2 in collection do
		local value_2 = entry[collection_2]
		local amount_3

		if value_2 == nil or flag then
			amount_3 = amount
		else
			local camera_3 = workspace.CurrentCamera
			local Y_2 = not camera_3 and 0 or camera_3.ViewportSize.Y

			if Y_2 < 2 then
				amount_3 = amount
			else
				local v_12 = Y_2 / value_2
				local v_13 = math.min(amount, v_12)
				amount_3 = math.max(amount_2, v_13)
			end
		end

		if collection_2.Scale == amount_3 then
			continue
		end

		collection_2.Scale = amount_3
	end

	if flag_3 then
		for index_3, collection_3 in collectionTable do
			task.spawn(collection_3, v_11)
		end
	end
end

local function watch() --[[ Line: 141 ]]
	--[[
	Upvalues:
		[1] = flag_4
		[2] = refresh
	--]]
	if flag_4 then
		flag_4:Disconnect()
		flag_4 = nil
	end

	local camera_4 = workspace.CurrentCamera

	if camera_4 then
		flag_4 = camera_4:GetPropertyChangedSignal("ViewportSize"):Connect(refresh)
	end

	refresh()
end

workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(watch)

if nil then
	flag_4:Disconnect()
	local flag_4 = nil
end

local camera_5 = workspace.CurrentCamera

if camera_5 then
	local flag_4 = camera_5:GetPropertyChangedSignal("ViewportSize"):Connect(refresh)
end

refresh()
local RunService = game:GetService("RunService")

if RunService:IsStudio() and (RunService:IsClient() and RunService:IsRunning()) then
	local ReplicatedStorage = game:GetService("ReplicatedStorage")

	for index_4, Name in ReplicatedStorage:GetChildren() do
		if Name.Name ~= "StudioScreenScaleInput" then
			continue
		end

		if Name:GetAttribute("Answers") == true and not flag_5 then
			local flag_5 = true
		else
			Name:Destroy()
		end
	end

	if not false then
		local StudioScreenScaleInput = Instance.new("BindableFunction")
		StudioScreenScaleInput.Name = "StudioScreenScaleInput"
		StudioScreenScaleInput:SetAttribute("Answers", true)

		local function getAmount(self: number?) --[[ Line: 191 ]]
			--[[
			Upvalues:
				[1] = flag
				[2] = refresh
				[3] = amount
			--]]
			if type(self) == "number" then
				local camera_6 = math.max(self, 0.1)
			else
				local camera_6 = nil
			end

			flag = camera_6
			refresh()
			local camera_6 = workspace.CurrentCamera
			local amount_4 = amount

			if camera_6 then
				return amount_4, camera_6.ViewportSize
			else
				return amount_4, nil
			end
		end
		StudioScreenScaleInput.OnInvoke = getAmount

		StudioScreenScaleInput.Parent = ReplicatedStorage
	end
end

local function get() --[[ Line: 203 ]]
	--[[
	Upvalues:
		[1] = amount
	--]]
	return amount
end
size_data.get = get

local function device() --[[ Line: 208 ]]
	--[[
	Upvalues:
		[1] = amount_2
	--]]
	return amount_2
end
size_data.device = device

local function setUser(self_2: number) --[[ Line: 215 ]]
	--[[
	Upvalues:
		[1] = flag_2
		[2] = refresh
	--]]
	if type(self_2) == "number" and self_2 == self_2 then
		local flag_6 = math.clamp(self_2, 0.5, 2)

		if flag_6 ~= flag_2 then
			flag_2 = flag_6
			refresh()
		end
	end
end
size_data.setUser = setUser

local function apply(self_3: userdata, value_3: number?) --[[ Line: 239 ]]
	--[[
	Upvalues:
		[1] = prune
		[2] = entry
		[3] = flag
		[4] = amount
		[5] = amount_2
		[6] = collection
	--]]
	prune()
	local ScreenScale = Instance.new("UIScale")
	ScreenScale.Name = "ScreenScale"

	if value_3 then
		entry[ScreenScale] = value_3
	end

	if value_3 == nil or flag then
		local amount_5 = amount
	else
		local camera_7 = workspace.CurrentCamera
		local Y_3 = not camera_7 and 0 or camera_7.ViewportSize.Y

		if Y_3 < 2 then
			local amount_5 = amount
		else
			local v_14 = Y_3 / value_3
			local v_15 = math.min(amount, v_14)
			local amount_5 = math.max(amount_2, v_15)
		end
	end

	ScreenScale.Scale = amount_5
	ScreenScale.Parent = self_3
	table.insert(collection, ScreenScale)
	return ScreenScale
end
size_data.apply = apply

local function changed(self_4: (...any) -> ...any) --[[ Line: 253 ]]
	--[[
	Upvalues:
		[1] = collectionTable
		[2] = amount
	--]]
	table.insert(collectionTable, self_4)
	task.spawn(self_4, amount)
end
size_data.changed = changed

local entryTable = setmetatable({}, {
	["X"] = "k"
})
local entryState = setmetatable({}, {
	["X"] = "k"
})
local entryData = setmetatable({}, {
	["X"] = "k"
})

local function isText(param: userdata) --[[ Line: 288 ]]
	return param:IsA("TextLabel") or (param:IsA("TextButton") or param:IsA("TextBox"))
end

local function ownCap(param_2: userdata) --[[ Line: 292 ]]
	for index_5, Name_2 in param_2:GetChildren() do
		if not Name_2:IsA("UITextSizeConstraint") or Name_2.Name == "HoldTextSize" then
			continue
		end

		return true
	end

	return false
end

local function scaleOf(Parent: userdata, flag_7: userdata) --[[ Line: 303 ]]
	while Parent do
		for index_6, Scale in Parent:GetChildren() do
			if not Scale:IsA("UIScale") then
				continue
			end

			local value_4 = value_4 * Scale.Scale
		end

		if Parent == flag_7 then
			break
		end

		Parent = Parent.Parent
	end

	return 1
end

local function release(param_3: userdata) --[[ Line: 320 ]]
	--[[
	Upvalues:
		[1] = entryTable
	--]]
	local flag_8 = entryTable[param_3]
	entryTable[param_3] = nil

	if flag_8 then
		flag_8:Destroy()
	end
end

local function holdOne(gui: userdata, value_5: userdata) --[[ Line: 328 ]]
	--[[
	Upvalues:
		[1] = ownCap
		[2] = entryTable
		[3] = scaleOf
		[4] = entryState
		[5] = holdOne
	--]]
	if gui.TextScaled or (ownCap(gui) or gui.RichText and string.find(gui.Text, "size=", 1, true)) then
		local flag_9 = entryTable[gui]
		entryTable[gui] = nil

		if flag_9 then
			flag_9:Destroy()
		end
	else
		local MaxTextSize = entryTable[gui]

		if MaxTextSize == nil or MaxTextSize.Parent ~= gui then
			local HoldTextSize = Instance.new("UITextSizeConstraint")
			HoldTextSize.Name = "HoldTextSize"
			HoldTextSize.MinTextSize = 1
			entryTable[gui] = HoldTextSize
		end

		local v_16 = gui.TextSize * scaleOf(gui, value_5) - 0.001
		local v_17 = math.ceil(v_16)
		local flag_10 = math.clamp(v_17, 1, 100)

		if MaxTextSize.MaxTextSize ~= flag_10 then
			MaxTextSize.MaxTextSize = flag_10
		end

		if MaxTextSize.Parent ~= gui then
			MaxTextSize.Parent = gui
		end

		if not entryState[gui] then
			entryState[gui] = true

			local function again() --[[ Line: 351 ]]
				--[[
				Upvalues:
					[1] = gui
					[2] = value_5
					[3] = holdOne
				--]]
				if gui:IsDescendantOf(value_5) then
					holdOne(gui, value_5)
				end
			end

			for index_7, entry_2 in {
				"TextSize",
				"TextScaled",
				"RichText",
				"Text"
			} do
				gui:GetPropertyChangedSignal(entry_2):Connect(again)
			end
		end
	end
end

local function rehold(flag_11: userdata, param_4: userdata) --[[ Line: 363 ]]
	--[[
	Upvalues:
		[1] = holdOne
	--]]
	if flag_11:IsA("TextLabel") or (flag_11:IsA("TextButton") or flag_11:IsA("TextBox")) then
		holdOne(flag_11, param_4)
	end

	for index_8, entry_3 in flag_11:GetDescendants() do
		if not (entry_3:IsA("TextLabel") or (entry_3:IsA("TextButton") or entry_3:IsA("TextBox"))) then
			continue
		end

		holdOne(entry_3, param_4)
	end
end

local function watchScale(Parent_2: userdata, flag_12: userdata) --[[ Line: 374 ]]
	--[[
	Upvalues:
		[1] = entryState
		[2] = rehold
	--]]
	if not entryState[Parent_2] then
		entryState[Parent_2] = true
		Parent_2:GetPropertyChangedSignal("Scale"):Connect(function() --[[ Line: 379 ]]
			--[[
			Upvalues:
				[1] = Parent_2
				[2] = flag_12
				[3] = rehold
			--]]
			local Parent_3 = Parent_2.Parent

			if Parent_3 and (Parent_3 == flag_12 or Parent_3:IsDescendantOf(flag_12)) then
				rehold(Parent_3, flag_12)
			end
		end)
	end
end

local function holdText(self_5: userdata) --[[ Line: 390 ]]
	--[[
	Upvalues:
		[1] = entryData
		[2] = entryState
		[3] = rehold
		[4] = holdOne
		[5] = entryTable
	--]]
	if not entryData[self_5] then
		entryData[self_5] = true

		for index_9, Parent_4 in self_5:GetDescendants() do
			if not Parent_4:IsA("UIScale") or entryState[Parent_4] then
				continue
			end

			entryState[Parent_4] = true
			Parent_4:GetPropertyChangedSignal("Scale"):Connect(function() --[[ Line: 379 ]]
				--[[
				Upvalues:
					[1] = Parent_4
					[2] = self_5
					[3] = rehold
				--]]
				local Parent_5 = Parent_4.Parent

				if Parent_5 and (Parent_5 == self_5 or Parent_5:IsDescendantOf(self_5)) then
					rehold(Parent_5, self_5)
				end
			end)
		end

		rehold(self_5, self_5)
		self_5.DescendantAdded:Connect(function(descendant: userdata) --[[ Line: 401 ]]
			--[[
			Upvalues:
				[1] = holdOne
				[2] = self_5
				[3] = entryState
				[4] = rehold
				[5] = entryTable
			--]]
			if descendant:IsA("TextLabel") or (descendant:IsA("TextButton") or descendant:IsA("TextBox")) then
				holdOne(descendant, self_5)
			elseif descendant:IsA("UIScale") then
				local DescendantAdded = self_5

				if not entryState[descendant] then
					entryState[descendant] = true
					descendant:GetPropertyChangedSignal("Scale"):Connect(function() --[[ Line: 379 ]]
						--[[
						Upvalues:
							[1] = descendant
							[2] = DescendantAdded
							[3] = rehold
						--]]
						local Parent_6 = descendant.Parent

						if Parent_6 and (Parent_6 == DescendantAdded or Parent_6:IsDescendantOf(DescendantAdded)) then
							rehold(Parent_6, DescendantAdded)
						end
					end)
				end

				local Parent_7 = descendant.Parent

				if Parent_7 then
					rehold(Parent_7, self_5)
					return
				end
			else
				local flag_13 = descendant:IsA("UITextSizeConstraint") and (descendant.Name ~= "HoldTextSize" and descendant.Parent)

				if flag_13 and (flag_13:IsA("TextLabel") or (flag_13:IsA("TextButton") or flag_13:IsA("TextBox"))) then
					local flag_14 = entryTable[flag_13]
					entryTable[flag_13] = nil

					if flag_14 then
						flag_14:Destroy()
					end
				end
			end
		end)
		self_5.DescendantRemoving:Connect(function(descendant_2: userdata) --[[ Line: 417 ]]
			--[[
			Upvalues:
				[1] = self_5
				[2] = rehold
			--]]
			if descendant_2:IsA("UIScale") then
				local Parent_8 = descendant_2.Parent
				task.defer(function() --[[ Line: 420 ]]
					--[[
					Upvalues:
						[1] = Parent_8
						[2] = self_5
						[3] = rehold
					--]]
					if Parent_8 and (Parent_8 == self_5 or Parent_8:IsDescendantOf(self_5)) then
						rehold(Parent_8, self_5)
					end
				end)
			end
		end)
	end
end
size_data.holdText = holdText

local function follow(self_6: userdata, gui_2: userdata, value_6: number, flag_15: boolean?) --[[ Line: 434 ]]
	--[[
	Upvalues:
		[1] = amount
	--]]
	local function place() --[[ Line: 435 ]]
		--[[
		Upvalues:
			[1] = self_6
			[2] = amount
			[3] = value_6
			[4] = gui_2
			[5] = flag_15
		--]]
		local Offset = self_6.Size.X.Offset

		if Offset > 0 and self_6.AbsoluteSize.X > 0 then
			local amount_6 = self_6.AbsoluteSize.X / Offset
		else
			local amount_6 = amount
		end

		local value_7 = self_6.TextBounds.X / amount_6
		local amount_6 = math.ceil(value_7) + value_6
		local uDim2 = UDim2.new(0, amount_6, gui_2.Position.Y.Scale, gui_2.Position.Y.Offset)

		if gui_2.Position ~= uDim2 then
			gui_2.Position = uDim2
		end

		if flag_15 then
			local v_18 = Offset - amount_6
			local uDim2_2 = UDim2.new(0, math.max(v_18, 0), gui_2.Size.Y.Scale, gui_2.Size.Y.Offset)

			if gui_2.Size ~= uDim2_2 then
				gui_2.Size = uDim2_2
			end
		end
	end

	for index_10, entry_4 in { "TextBounds", "AbsoluteSize", "Size" } do
		self_6:GetPropertyChangedSignal(entry_4):Connect(place)
	end

	place()
end
size_data.follow = follow

local function holdAll() --[[ Line: 460 ]]
	--[[
	Upvalues:
		[1] = size_data
	--]]
	local localPlayer = game:GetService("Players").LocalPlayer

	if localPlayer ~= nil then
		local PlayerGui = localPlayer:WaitForChild("PlayerGui")

		local function consider(gui_3: userdata) --[[ Line: 466 ]]
			--[[
			Upvalues:
				[1] = size_data
			--]]
			if gui_3:IsA("ScreenGui") then
				size_data.holdText(gui_3)
			elseif gui_3:IsA("BillboardGui") and (gui_3.Size.X.Scale == 0 and gui_3.Size.Y.Scale == 0) then
				size_data.holdText(gui_3)
			end
		end

		for index_11, entry_5 in PlayerGui:GetChildren() do
			consider(entry_5)
		end

		PlayerGui.ChildAdded:Connect(consider)
	end
end
size_data.holdAll = holdAll

return size_data
