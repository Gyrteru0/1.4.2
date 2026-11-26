-- [[ game.StarterPlayer.StarterPlayerScripts.Client.Gamepad ]]
-- Decompiled with x2125.xyz
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local SwordConfig = require(ReplicatedStorage:WaitForChild("Shared").SwordConfig)
local InputMode = require(script.Parent.InputMode)
local Keybinds = require(script.Parent.Keybinds)
local UIState = require(script.Parent.UIState)
local Controls = require(ReplicatedStorage:WaitForChild("Shared").Controls)
local camera = SwordConfig.Camera
local flag = RunService:IsStudio() or game.PlaceId ~= 137434708718714
local lookTable = {}
local zero = Vector2.zero
local vector2 = nil
local param = nil
local state_table = {
	["PadLookSensitivity"] = 0,
	["setChatToggle"] = 0
}
local flag_2 = false

local function trigger(self: string) --[[ Line: 102 ]]
	--[[
	Upvalues:
		[1] = state_table
	--]]
	return state_table[self] or 0
end
lookTable.trigger = trigger

local function polled() --[[ Line: 108 ]]
	--[[
	Upvalues:
		[1] = InputMode
		[2] = UserInputService
	--]]
	local flag_3 = InputMode.activePad()

	if flag_3 == nil then
		return nil
	end

	local function v_1() --[[ Line: 113 ]]
		--[[
		Upvalues:
			[1] = UserInputService
			[2] = flag_3
		--]]
		return UserInputService:GetGamepadState(flag_3)
	end

	local flag_4, collection_3 = pcall(v_1)

	if not flag_4 or type(collection_3) ~= "table" then
		return nil
	end

	for index, collection in collection_3 do
		if collection.KeyCode ~= Enum.KeyCode.Thumbstick2 then
			continue
		end

		return Vector2.new(collection.Position.X, collection.Position.Y).Magnitude
	end

	return nil
end

local function atRest() --[[ Line: 129 ]]
	--[[
	Upvalues:
		[1] = flag_2
		[2] = InputMode
		[3] = UserInputService
	--]]
	if not flag_2 then
		return nil
	end

	local flag_5 = InputMode.activePad()

	if flag_5 == nil then
		return nil
	end

	local function v_3() --[[ Line: 137 ]]
		--[[
		Upvalues:
			[1] = UserInputService
			[2] = flag_5
		--]]
		return UserInputService:GetGamepadState(flag_5)
	end

	local flag_6, collection_4 = pcall(v_3)

	if not flag_6 or type(collection_4) ~= "table" then
		return nil
	end

	for index_2, collection_2 in collection_4 do
		if collection_2.KeyCode ~= Enum.KeyCode.Thumbstick2 then
			continue
		end

		return Vector2.new(collection_2.Position.X, collection_2.Position.Y).Magnitude < 0.15
	end

	return nil
end

local function push() --[[ Line: 153 ]]
	--[[
	Upvalues:
		[1] = vector2
		[2] = zero
		[3] = atRest
	--]]
	if vector2 == nil and (zero ~= Vector2.zero and atRest() == true) then
		zero = Vector2.zero
	end

	local position = vector2 or zero
	local Magnitude = position.Magnitude

	if Magnitude < 0.15 then
		return Vector2.zero
	end

	local v_5 = (Magnitude - 0.15) / 0.85
	local value = math.min(v_5, 1)
	return position / Magnitude * value ^ 1.6
end
lookTable.push = push

local function look(self_2: number) --[[ Line: 168 ]]
	--[[
	Upvalues:
		[1] = lookTable
		[2] = camera
		[3] = UIState
	--]]
	local X = lookTable.push()

	if X == Vector2.zero then
		return Vector2.zero
	end

	local X_2 = camera.LookSensitivity * UIState.mouseScale()
	local value_2 = UIState.Settings.PadLookSensitivity * self_2
	return Vector2.new(X.X * 3.4 * value_2 / X_2.X, -X.Y * 2 * value_2 / X_2.Y)
end
lookTable.look = look

local function setChatToggle(self_3: (...any) -> ...any) --[[ Line: 179 ]]
	--[[
	Upvalues:
		[1] = param
	--]]
	param = self_3
end
lookTable.setChatToggle = setChatToggle

local function start() --[[ Line: 183 ]]
	--[[
	Upvalues:
		[1] = UserInputService
		[2] = InputMode
		[3] = zero
		[4] = flag_2
		[5] = polled
		[6] = state_table
		[7] = flag
		[8] = Controls
		[9] = Keybinds
		[10] = UIState
		[11] = param
		[12] = RunService
		[13] = vector2
		[14] = lookTable
		[15] = atRest
		[16] = ReplicatedStorage
	--]]
	UserInputService.InputChanged:Connect(function(input) --[[ Line: 184 ]]
		--[[
		Upvalues:
			[1] = InputMode
			[2] = zero
			[3] = flag_2
			[4] = polled
			[5] = state_table
		--]]
		if InputMode.isPadInput(input) then
			local Name, state_table_2

			if input.KeyCode == Enum.KeyCode.Thumbstick2 then
				local vector2_2 = Vector2.new(input.Position.X, input.Position.Y)

				if not flag_2 and vector2_2.Magnitude >= 0.5 then
					Name = polled()

					if Name == nil then
						state_table_2 = false
					else
						state_table_2 = Name >= 0.15
					end

					flag_2 = state_table_2
					return
				end
			elseif state_table[input.KeyCode.Name] then
				state_table_2 = state_table
				Name = input.KeyCode.Name
				state_table_2[Name] = math.clamp(input.Position.Z, 0, 1)
			end
		end
	end)
	UserInputService.GamepadDisconnected:Connect(function() --[[ Line: 198 ]]
		--[[
		Upvalues:
			[1] = zero
			[2] = state_table
			[3] = flag_2
		--]]
		zero = Vector2.zero
		local stateTableTable = state_table
		state_table.ButtonL2 = 0
		stateTableTable.ButtonR2 = 0
		flag_2 = false
	end)
	UserInputService.GamepadConnected:Connect(function() --[[ Line: 203 ]]
		--[[
		Upvalues:
			[1] = flag_2
		--]]
		flag_2 = false
	end)

	local function onBegan(UserInputType: userdata, param_2: boolean) --[[ Line: 206 ]]
		--[[
		Upvalues:
			[1] = InputMode
			[2] = zero
			[3] = state_table
			[4] = flag
			[5] = Controls
			[6] = Keybinds
			[7] = UIState
			[8] = param
		--]]
		if InputMode.isPadInput(UserInputType) and UserInputType.KeyCode == Enum.KeyCode.Thumbstick2 then
			local vector2_3 = Vector2.new(UserInputType.Position.X, UserInputType.Position.Y)
		end

		local _, v_6

		if InputMode.isPadInput(UserInputType) and state_table[UserInputType.KeyCode.Name] then
			v_6 = math.clamp(UserInputType.Position.Z, 0, 1)
			state_table[UserInputType.KeyCode.Name] = v_6 <= 0 and 1 or v_6
		end

		local flag_7, flag_8

		if flag and (InputMode.isPadInput(UserInputType) and (UserInputType.KeyCode ~= Enum.KeyCode.Thumbstick1 and UserInputType.KeyCode ~= Enum.KeyCode.Thumbstick2)) then
			v_6 = {}

			for index_3, entry in Controls.PadActions do
				if Keybinds.input(Controls.padKey(entry)) ~= UserInputType.KeyCode.Name then
					continue
				end

				table.insert(v_6, entry)
			end

			local v_7 = tostring(param_2)
			local v_8 = not Keybinds.handled(UserInputType, param_2)
			flag_7 = tostring(v_8)
			v_8 = #v_6 <= 0 and "nothing" or table.concat(v_6, "+")
			flag_8 = tostring(InputMode.isGamepad())
			print(string.format("[pad] %s on %s: Roblox handled %s, game takes it %s, bound to %s, pad mode %s, blocked %s", UserInputType.KeyCode.Name, UserInputType.UserInputType.Name, v_7, flag_7, v_8, flag_8, (tostring(UIState.inputBlocked()))))
		end

		if param and (UIState.ChatOpen and (InputMode.isPadInput(UserInputType) and (Keybinds.is(UserInputType, "Chat") or UserInputType.KeyCode == Enum.KeyCode.ButtonB))) then
			param()
		else
			flag_8 = Keybinds.handled(UserInputType, param_2)

			if UIState.BoardShown == true then
				flag_7 = UserInputType.KeyCode == Enum.KeyCode.DPadLeft and true or UserInputType.KeyCode == Enum.KeyCode.DPadRight
			else
				flag_7 = false
			end

			if not flag_8 and (param and (Keybinds.is(UserInputType, "Chat") and not (UIState.inputBlocked() or (UIState.DuelInvite or flag_7)))) then
				param()
			end
		end
	end

	UserInputService.InputBegan:Connect(onBegan)
	UserInputService.InputEnded:Connect(function(input_2) --[[ Line: 245 ]]
		--[[
		Upvalues:
			[1] = zero
			[2] = InputMode
			[3] = state_table
		--]]
		if input_2.KeyCode == Enum.KeyCode.Thumbstick2 then
			local Name_2 = input_2.UserInputType.Name

			if string.sub(Name_2, 1, 7) == "Gamepad" then
				zero = Vector2.zero
			end
		end

		if InputMode.isPadInput(input_2) and state_table[input_2.KeyCode.Name] then
			state_table[input_2.KeyCode.Name] = 0
		end
	end)

	if RunService:IsStudio() then
		local StudioPadInput = Instance.new("BindableFunction")
		StudioPadInput.Name = "StudioPadInput"

		local function getStateTable(self_4, flag_9, flag_10) --[[ Line: 256 ]]
			--[[
			Upvalues:
				[1] = vector2
				[2] = state_table
				[3] = onBegan
				[4] = InputMode
				[5] = UIState
				[6] = zero
				[7] = lookTable
				[8] = atRest
				[9] = flag_2
			--]]
			if self_4 == "Stick" then
				if (flag_9 or 0) == 0 and (flag_10 or 0) == 0 then
					local v_12 = nil
				else
					local v_12 = Vector2.new(flag_9 or 0, flag_10 or 0)
				end

				vector2 = v_12
			elseif self_4 == "Trigger" then
				state_table[flag_9] = math.clamp(flag_10 or 0, 0, 1)
			elseif self_4 == "Press" then
				local v_12 = {
					["Vector2"] = nil,
					["new"] = nil,
					["Position"] = nil,
					["X"] = Vector3.new(0, 0, 0),
					["UserInputType"] = Enum.UserInputType.Gamepad3,
					["KeyCode"] = Enum.KeyCode[flag_9],
					["UserInputState"] = Enum.UserInputState.Begin
				}
				onBegan(v_12, flag_10 == true)
				v_12.UserInputState = Enum.UserInputState.End
				InputMode.isPadInput(v_12)
			elseif self_4 == "Direct" then
				UIState.PadDirect = flag_9 == true
			elseif self_4 ~= "State" then
				InputMode.forcePad(self_4)
			end

			local v_12 = {
				["Name"] = nil,
				nil,
				["Z"] = nil,
				["PadLookSensitivity"] = nil,
				["clamp"] = nil,
				["ButtonL2"] = nil,
				["Pad"] = InputMode.isGamepad(),
				["Stick"] = vector2 or zero,
				["Look"] = lookTable.look(0.016666666666666666),
				["Direct"] = UIState.PadDirect == true
			}
			local flag_11

			if atRest() == nil then
				flag_11 = false
			else
				local v_13 = atRest()
				flag_11 = tostring(v_13)
			end

			v_12.Rest = flag_11
			v_12.PollLive = flag_2
			return v_12
		end
		StudioPadInput.OnInvoke = getStateTable

		StudioPadInput.Parent = ReplicatedStorage
	end
end
lookTable.start = start

return lookTable
