-- [[ game.StarterPlayer.StarterPlayerScripts.Client.InputMode ]]
-- Decompiled with x2125.xyz
local GuiService = game:GetService("GuiService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local padPointerNowTable = {}
local flag = nil
local v_u_1 = UserInputService.TouchEnabled

if v_u_1 then
	local v_2 = not UserInputService.KeyboardEnabled
end

local TouchEnabled = v_u_1
local collection = {}
local flag_2 = nil
local collectionTable = {}
local amount = (-1 / 0)
local flag_3 = nil
local flag_4 = UserInputService.GamepadEnabled and not UserInputService.KeyboardEnabled

if flag_4 then
	flag_4 = not UserInputService.TouchEnabled
end

local flag_5 = flag_4
local collectionState = {}
local flag_6 = RunService:IsStudio() or game.PlaceId ~= 137434708718714
local collectionData = {}
local collection_2 = {}
local Name = nil
local entry = {}
local entryTable = {
	[Enum.UserInputType.MouseMovement] = false,
	[Enum.UserInputType.MouseButton1] = false,
	[Enum.UserInputType.MouseButton2] = false,
	[Enum.UserInputType.MouseWheel] = false,
	[Enum.UserInputType.Keyboard] = false,
	[Enum.UserInputType.Touch] = true
}

local function refreshMode() --[[ Line: 142 ]]
	--[[
	Upvalues:
		[1] = flag_3
		[2] = flag_4
		[3] = flag_5
		[4] = collectionState
		[5] = flag
		[6] = v_u_1
		[7] = TouchEnabled
		[8] = collection
	--]]
	local flag_7

	if flag_3 == nil then
		flag_7 = flag_4
	else
		flag_7 = flag_3
	end

	if flag_7 ~= flag_5 then
		flag_5 = flag_7

		for index, collection_3 in collectionState do
			task.spawn(collection_3, flag_7)
		end
	end

	local v_3

	if flag == nil then
		v_3 = v_u_1
	else
		v_3 = flag
	end

	if v_3 then
		v_3 = not flag_7
	end

	if v_3 ~= TouchEnabled then
		TouchEnabled = v_3

		for index_2, collection_4 in collection do
			task.spawn(collection_4, v_3)
		end
	end
end

local function isTouch() --[[ Line: 161 ]]
	--[[
	Upvalues:
		[1] = TouchEnabled
	--]]
	return TouchEnabled
end
padPointerNowTable.isTouch = isTouch

local function padUsed(UserInputState: userdata, flag_8: boolean, param: number) --[[ Line: 179 ]]
	--[[
	Upvalues:
		[1] = flag_4
		[2] = UserInputService
		[3] = flag_6
		[4] = refreshMode
	--]]
	if flag_4 then
		return
	elseif flag_8 or not UserInputService.KeyboardEnabled then
		flag_4 = true

		if flag_6 then
			print(string.format("[pad mode] ON: %s %s on %s (%.2f)", UserInputState.KeyCode.Name, UserInputState.UserInputState.Name, UserInputState.UserInputType.Name, param))
		end

		refreshMode()
	end
end

local function padDown(param_2: string) --[[ Line: 194 ]]
	--[[
	Upvalues:
		[1] = flag_4
		[2] = flag_6
		[3] = refreshMode
	--]]
	if flag_4 then
		flag_4 = false

		if flag_6 then
			print("[pad mode] off: " .. param_2)
		end

		refreshMode()
	end
end

local function stickPushed() --[[ Line: 206 ]]
	--[[
	Upvalues:
		[1] = Name
		[2] = entry
	--]]
	local Thumbstick1 = Name

	if Thumbstick1 then
		Thumbstick1 = entry[Name]
	end

	local flag_9

	if Thumbstick1 == nil then
		flag_9 = false
	else
		flag_9 = (Thumbstick1.Thumbstick1 or 0) >= 0.3 and true or (Thumbstick1.Thumbstick2 or 0) >= 0.3
	end

	return flag_9
end

local function pointerUsed(Name_2, Name_3, flag_10: number) --[[ Line: 212 ]]
	--[[
	Upvalues:
		[1] = flag_4
		[2] = flag_6
		[3] = refreshMode
		[4] = Name
		[5] = entry
	--]]
	if flag_4 then
		local Thumbstick1_2

		if Name_2 == Enum.UserInputType.Keyboard then
			Thumbstick1_2 = "Keyboard " .. Name_3.Name

			if flag_4 then
				flag_4 = false

				if flag_6 then
					print("[pad mode] off: " .. Thumbstick1_2)
				end

				refreshMode()
			end
		else
			local Name_4

			if Name_2 == Enum.UserInputType.MouseMovement then
				if flag_10 >= 2 then
					Thumbstick1_2 = Name

					if Thumbstick1_2 then
						Thumbstick1_2 = entry[Name]
					end

					if Thumbstick1_2 == nil then
						Name_4 = false
					else
						Name_4 = (Thumbstick1_2.Thumbstick1 or 0) >= 0.3 and true or (Thumbstick1_2.Thumbstick2 or 0) >= 0.3
					end

					if not Name_4 then
						Name_4 = string.format("MouseMovement %.0f px", flag_10)

						if flag_4 then
							flag_4 = false

							if flag_6 then
								print("[pad mode] off: " .. Name_4)
							end

							refreshMode()
						end
					end
				end
			else
				Name_4 = Name_2.Name

				if string.sub(Name_4, 1, 5) == "Mouse" then
					Name_4 = Name_2.Name

					if not flag_4 then
						return
					end

					flag_4 = false

					if flag_6 then
						print("[pad mode] off: " .. Name_4)
					end

					refreshMode()
				end
			end

			return
		end
	else
		return
	end
end

local function isPadInput(self: userdata) --[[ Line: 226 ]]
	--[[
	Upvalues:
		[1] = entry
		[2] = Name
		[3] = flag_4
		[4] = UserInputService
		[5] = flag_6
		[6] = refreshMode
		[7] = collectionData
		[8] = collection_2
	--]]
	local v_4 = self.UserInputType
	local v_5 = v_4.Name

	if string.sub(v_5, 1, 7) ~= "Gamepad" then
		return false
	end

	v_5 = self.KeyCode
	local Name_5 = v_5.Name
	local UserInputState_2 = self.UserInputState
	local Thumbstick1_3

	if v_5 == Enum.KeyCode.Thumbstick1 or v_5 == Enum.KeyCode.Thumbstick2 then
		local Magnitude = UserInputState_2 == Enum.UserInputState.End and 0 or Vector2.new(self.Position.X, self.Position.Y).Magnitude
		Thumbstick1_3 = entry[v_4]

		if Thumbstick1_3 == nil then
			local v_6 = {}
			entry[v_4] = v_6
		end

		Thumbstick1_3[Name_5] = Magnitude

		if Name == nil then
			Name = v_4
		elseif Name ~= v_4 and Magnitude >= 0.3 then
			Thumbstick1_3 = entry[Name]

			if Thumbstick1_3 == nil or (Thumbstick1_3.Thumbstick1 or 0) < 0.3 and (Thumbstick1_3.Thumbstick2 or 0) < 0.3 then
				Name = v_4
			end
		end

		if Name ~= v_4 then
			return false
		end

		if Magnitude >= 0.3 and not (flag_4 or UserInputService.KeyboardEnabled) then
			flag_4 = true

			if flag_6 then
				print(string.format("[pad mode] ON: %s %s on %s (%.2f)", self.KeyCode.Name, self.UserInputState.Name, self.UserInputType.Name, Magnitude))
			end

			refreshMode()
		end

		return true
	end

	v_5 = collectionData[Name_5]

	if UserInputState_2 == Enum.UserInputState.Begin then
		if v_5 ~= nil and v_5 ~= v_4 then
			local GetGamepadConnected, v_7 = pcall(UserInputService.GetGamepadConnected, UserInputService, v_5)

			if GetGamepadConnected and v_7 then
				return false
			end
		end

		collectionData[Name_5] = v_4
		collection_2[Name_5] = nil
		Name = v_4

		if not flag_4 then
			flag_4 = true

			if flag_6 then
				print(string.format("[pad mode] ON: %s %s on %s (%.2f)", self.KeyCode.Name, self.UserInputState.Name, self.UserInputType.Name, 1))
			end

			refreshMode()
		end

		return true
	end

	if UserInputState_2 == Enum.UserInputState.End then
		if v_5 ~= v_4 then
			return false
		end

		collection_2[Name_5] = v_4
		return true
	end

	if v_5 ~= nil then
		return v_5 == v_4
	end

	if Name == nil then
		Name = v_4
	end

	if Name ~= v_4 then
		return false
	end

	v_4 = self.Position.Z

	if math.abs(v_4) >= 0.3 then
		local v_8 = math.abs(self.Position.Z)

		if not (flag_4 or UserInputService.KeyboardEnabled) then
			flag_4 = true

			if flag_6 then
				print(string.format("[pad mode] ON: %s %s on %s (%.2f)", self.KeyCode.Name, self.UserInputState.Name, self.UserInputType.Name, v_8))
			end

			refreshMode()
		end
	end

	return true
end
padPointerNowTable.isPadInput = isPadInput

RunService.Heartbeat:Connect(function() --[[ Line: 295 ]]
	--[[
	Upvalues:
		[1] = collection_2
		[2] = collectionData
	--]]
	for index_3, collection_5 in collection_2 do
		if collectionData[index_3] == collection_5 then
			collectionData[index_3] = nil
		end

		collection_2[index_3] = nil
	end
end)
UserInputService.GamepadDisconnected:Connect(function(gamepadNum) --[[ Line: 304 ]]
	--[[
	Upvalues:
		[1] = collectionData
		[2] = entry
		[3] = Name
	--]]
	for index_4, collection_6 in collectionData do
		if collection_6 ~= gamepadNum then
			continue
		end

		collectionData[index_4] = nil
	end

	entry[gamepadNum] = nil

	if Name == gamepadNum then
		Name = nil
	end
end)

local function activePad() --[[ Line: 318 ]]
	--[[
	Upvalues:
		[1] = Name
	--]]
	return Name
end
padPointerNowTable.activePad = activePad

local function padPointerActive() --[[ Line: 323 ]]
	--[[
	Upvalues:
		[1] = padPointerNowTable
	--]]
	return padPointerNowTable.padPointerNow() ~= nil
end
padPointerNowTable.padPointerActive = padPointerActive

local function isGamepad() --[[ Line: 328 ]]
	--[[
	Upvalues:
		[1] = flag_5
	--]]
	return flag_5 == true
end
padPointerNowTable.isGamepad = isGamepad

local function padChanged(self_2: (...any) -> ...any) --[[ Line: 333 ]]
	--[[
	Upvalues:
		[1] = collectionState
		[2] = flag_5
	--]]
	table.insert(collectionState, self_2)
	task.spawn(self_2, flag_5 == true)
end
padPointerNowTable.padChanged = padChanged

local function forcePad(self_3: boolean?) --[[ Line: 339 ]]
	--[[
	Upvalues:
		[1] = flag_3
		[2] = refreshMode
	--]]
	if type(self_3) ~= "boolean" then
		self_3 = nil
	end

	flag_3 = self_3
	refreshMode()
end
padPointerNowTable.forcePad = forcePad

local function changed(self_4: (...any) -> ...any) --[[ Line: 345 ]]
	--[[
	Upvalues:
		[1] = collection
		[2] = TouchEnabled
	--]]
	table.insert(collection, self_4)
	task.spawn(self_4, TouchEnabled)
end
padPointerNowTable.changed = changed

local param_3 = nil
local flag_11 = false

local function setPadPointer(self_5: userdata?, flag_12: boolean) --[[ Line: 355 ]]
	--[[
	Upvalues:
		[1] = param_3
		[2] = flag_11
	--]]
	param_3 = self_5

	if self_5 == nil then
		flag_12 = false
	end

	flag_11 = flag_12
end
padPointerNowTable.setPadPointer = setPadPointer

local function padPointerNow() --[[ Line: 359 ]]
	--[[
	Upvalues:
		[1] = param_3
	--]]
	return param_3
end
padPointerNowTable.padPointerNow = padPointerNow

local function pointer() --[[ Line: 365 ]]
	--[[
	Upvalues:
		[1] = param_3
		[2] = TouchEnabled
		[3] = flag_2
		[4] = UserInputService
	--]]
	if param_3 then
		return param_3
	elseif TouchEnabled and flag_2 then
		return flag_2
	else
		return UserInputService:GetMouseLocation()
	end
end
padPointerNowTable.pointer = pointer

local function fingersDown() --[[ Line: 377 ]]
	--[[
	Upvalues:
		[1] = collectionTable
	--]]
	for UserInputState_3 in collectionTable do
		local UserInputState_4 = UserInputState_3.UserInputState

		if UserInputState_4 == Enum.UserInputState.End or UserInputState_4 == Enum.UserInputState.Cancel then
			collectionTable[UserInputState_3] = nil
		else
			local value = value + 1
		end
	end

	return 0
end

local function pointerDown() --[[ Line: 391 ]]
	--[[
	Upvalues:
		[1] = param_3
		[2] = flag_11
		[3] = TouchEnabled
		[4] = fingersDown
		[5] = UserInputService
	--]]
	if param_3 then
		return flag_11
	elseif TouchEnabled then
		return fingersDown() > 0
	else
		return UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
	end
end
padPointerNowTable.pointerDown = pointerDown

local function mouseSteers() --[[ Line: 403 ]]
	--[[
	Upvalues:
		[1] = TouchEnabled
		[2] = fingersDown
		[3] = amount
	--]]
	if TouchEnabled then
		return false
	elseif fingersDown() > 0 then
		return false
	else
		return os.clock() - amount >= 0.5
	end
end
padPointerNowTable.mouseSteers = mouseSteers

local function screenPoint(delta: userdata) --[[ Line: 414 ]]
	--[[
	Upvalues:
		[1] = GuiService
	--]]
	local value_2 = GuiService:GetGuiInset()
	return Vector2.new(delta.Position.X, delta.Position.Y) + value_2
end

UserInputService.LastInputTypeChanged:Connect(function(lastInputType) --[[ Line: 419 ]]
	--[[
	Upvalues:
		[1] = entryTable
		[2] = v_u_1
		[3] = flag_4
		[4] = flag_6
		[5] = refreshMode
	--]]
	local flag_13 = entryTable[lastInputType]

	if flag_13 ~= nil then
		v_u_1 = flag_13

		if flag_13 and flag_4 then
			flag_4 = false

			if flag_6 then
				print("[pad mode] off: Touch")
			end

			refreshMode()
		end

		refreshMode()
	end
end)
UserInputService.InputBegan:Connect(function(input) --[[ Line: 429 ]]
	--[[
	Upvalues:
		[1] = flag_4
		[2] = flag_6
		[3] = refreshMode
	--]]
	local UserInputType = input.UserInputType
	local KeyCode = input.KeyCode

	if flag_4 then
		local Name_6

		if UserInputType == Enum.UserInputType.Keyboard then
			Name_6 = "Keyboard " .. KeyCode.Name

			if flag_4 then
				flag_4 = false

				if flag_6 then
					print("[pad mode] off: " .. Name_6)
				end

				refreshMode()
			end
		elseif UserInputType ~= Enum.UserInputType.MouseMovement then
			Name_6 = UserInputType.Name

			if string.sub(Name_6, 1, 5) == "Mouse" then
				Name_6 = UserInputType.Name

				if not flag_4 then
					return
				end

				flag_4 = false

				if flag_6 then
					print("[pad mode] off: " .. Name_6)
				end

				refreshMode()
			end
		end
	else
		return
	end
end)
UserInputService.InputChanged:Connect(function(input_2) --[[ Line: 432 ]]
	--[[
	Upvalues:
		[1] = pointerUsed
		[2] = flag_4
		[3] = flag_6
		[4] = refreshMode
	--]]
	local UserInputType_2 = input_2.UserInputType

	if UserInputType_2 == Enum.UserInputType.MouseMovement then
		pointerUsed(UserInputType_2, input_2.KeyCode, Vector2.new(input_2.Delta.X, input_2.Delta.Y).Magnitude)
	elseif UserInputType_2 == Enum.UserInputType.MouseWheel then
		local KeyCode_2 = input_2.KeyCode

		if not flag_4 then
			return
		end

		if UserInputType_2 == Enum.UserInputType.Keyboard then
			local Name_7 = "Keyboard " .. KeyCode_2.Name

			if flag_4 then
				flag_4 = false

				if flag_6 then
					print("[pad mode] off: " .. Name_7)
				end

				refreshMode()
			end
		end

		if UserInputType_2 == Enum.UserInputType.MouseMovement then
			return
		end

		local Name_7 = UserInputType_2.Name

		if string.sub(Name_7, 1, 5) == "Mouse" then
			Name_7 = UserInputType_2.Name

			if not flag_4 then
				return
			end

			flag_4 = false

			if flag_6 then
				print("[pad mode] off: " .. Name_7)
			end

			refreshMode()
		end
	end
end)
UserInputService.InputBegan:Connect(padPointerNowTable.isPadInput)
UserInputService.InputChanged:Connect(padPointerNowTable.isPadInput)
UserInputService.InputEnded:Connect(padPointerNowTable.isPadInput)
UserInputService.TouchStarted:Connect(function(delta_2) --[[ Line: 447 ]]
	--[[
	Upvalues:
		[1] = collectionTable
		[2] = amount
		[3] = flag_2
		[4] = GuiService
	--]]
	collectionTable[delta_2] = true
	amount = os.clock()
	local value_3 = GuiService:GetGuiInset()
	flag_2 = Vector2.new(delta_2.Position.X, delta_2.Position.Y) + value_3
end)
UserInputService.TouchMoved:Connect(function(delta_3) --[[ Line: 452 ]]
	--[[
	Upvalues:
		[1] = collectionTable
		[2] = amount
		[3] = flag_2
		[4] = GuiService
	--]]
	collectionTable[delta_3] = true
	amount = os.clock()
	local value_4 = GuiService:GetGuiInset()
	flag_2 = Vector2.new(delta_3.Position.X, delta_3.Position.Y) + value_4
end)
UserInputService.TouchEnded:Connect(function(delta_4) --[[ Line: 457 ]]
	--[[
	Upvalues:
		[1] = collectionTable
		[2] = amount
		[3] = flag_2
		[4] = GuiService
	--]]
	collectionTable[delta_4] = nil
	amount = os.clock()
	local value_5 = GuiService:GetGuiInset()
	flag_2 = Vector2.new(delta_4.Position.X, delta_4.Position.Y) + value_5
end)

if RunService:IsStudio() then
	local StudioTouchInput = Instance.new("BindableFunction")
	StudioTouchInput.Name = "StudioTouchInput"

	local function getTouchEnabled(self_6, param_4, param_5, param_6, param_7) --[[ Line: 466 ]]
		--[[
		Upvalues:
			[1] = pointerUsed
			[2] = flag_5
			[3] = padPointerNowTable
			[4] = collection_2
			[5] = collectionData
			[6] = entry
			[7] = Name
			[8] = TouchEnabled
			[9] = flag
			[10] = v_u_1
			[11] = fingersDown
			[12] = amount
			[13] = UserInputService
			[14] = flag_3
			[15] = flag_4
			[16] = refreshMode
		--]]
		if self_6 == "Pointer" then
			pointerUsed(Enum.UserInputType[param_4], Enum.KeyCode.W, param_5 or 0)
			return flag_5 == true
		end

		if self_6 == "PadInput" then
			local v_10 = param_7 or 0
			return padPointerNowTable.isPadInput({
				["spawn"] = nil,
				["isTouch"] = nil,
				["KeyCode"] = nil,
				["Name"] = nil,
				["UserInputType"] = Enum.UserInputType[param_4],
				["KeyCode"] = Enum.KeyCode[param_5],
				["UserInputState"] = Enum.UserInputState[param_6 or "Begin"],
				["Position"] = Vector3.new(v_10, 0, v_10)
			})
		end

		if self_6 == "PadFrame" then
			for index_5, collection_7 in collection_2 do
				if collectionData[index_5] == collection_7 then
					collectionData[index_5] = nil
				end

				collection_2[index_5] = nil
			end

			return true
		end

		if self_6 == "PadForget" then
			table.clear(collectionData)
			table.clear(collection_2)
			table.clear(entry)
			Name = nil
			return true
		end

		if self_6 ~= "State" then
			flag = self_6
			refreshMode()
			return TouchEnabled
		end

		local v_10 = {
			["sub"] = nil,
			["Mouse"] = nil,
			["pointerUsed"] = nil,
			["Gamepad"] = nil,
			["End"] = nil,
			["Vector2"] = nil,
			["new"] = nil,
			["Position"] = nil,
			["X"] = nil,
			["Y"] = nil,
			["Magnitude"] = nil,
			["Begin"] = nil,
			["GetGamepadConnected"] = nil,
			["pcall"] = nil,
			["Touch"] = TouchEnabled,
			["Forced"] = flag,
			["Device"] = v_u_1,
			["Fingers"] = fingersDown(),
			["MouseSteers"] = padPointerNowTable.mouseSteers(),
			["SinceTouch"] = os.clock() - amount
		}
		local v_11 = UserInputService
		v_10.LastInputType = tostring(v_11:GetLastInputType())
		v_10.TouchEnabled = UserInputService.TouchEnabled
		v_10.KeyboardEnabled = UserInputService.KeyboardEnabled
		v_10.Pad = flag_5 == true
		v_10.PadForced = flag_3
		v_10.PadDevice = flag_4

		if Name then
			v_11 = Name.Name
		else
			v_11 = false
		end

		v_10.ActivePad = v_11
		v_11 = {}

		for index_6, collection_8 in collectionData do
			local v_12 = index_6 .. " " .. collection_8.Name
			table.insert(v_11, v_12)
		end

		table.sort(v_11)
		v_10.Held = v_11
		return v_10
	end
	StudioTouchInput.OnInvoke = getTouchEnabled

	StudioTouchInput.Parent = ReplicatedStorage
end

return padPointerNowTable
