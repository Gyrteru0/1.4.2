-- [[ game.StarterPlayer.PlayerModule.ControlModule.AbilityButton ]]
-- Decompiled with x2125.xyz
local Players = game:GetService("Players")
local flag = require(script.Parent.Parent:WaitForChild("CommonUtils")).get("FlagUtil").getUserFlag("UserAbilitiesUserInterfaceD")
local capturedVar_u_1 = require(script.Parent:WaitForChild("AvatarAbilitiesInterface")).get(Players.LocalPlayer)
return {
	["create"] = function(enabledChangedEvent, param, ButtonInvalidAssetId, Enabled, large, flag_2, param_2) --[[ Line: 30 ]]
		--[[
		Upvalues:
			[1] = flag
			[2] = capturedVar_u_1
		--]]
		local text = "rbxassetid://76895455502876"
		local ButtonInvalidAssetId_2 = nil
		local flag_3 = false
		local flag_4 = false

		if ButtonInvalidAssetId.ButtonAssetId then
			local ButtonAssetId = ButtonInvalidAssetId.ButtonAssetId
		end

		if ButtonInvalidAssetId.ButtonPressedAssetId then
			local ButtonPressedAssetId = ButtonInvalidAssetId.ButtonPressedAssetId
		end

		if ButtonInvalidAssetId.ButtonInvalidAssetId then
			ButtonInvalidAssetId_2 = ButtonInvalidAssetId.ButtonInvalidAssetId
		end

		local button = Instance.new("ImageButton")
		button.Name = param .. "Button"
		button.Visible = false
		button.BackgroundTransparency = 1
		button.Image = "rbxassetid://136780077406114"
		button.Parent = enabledChangedEvent.parentUIFrame

		for index, Name in Enabled:GetChildren() do
			if not (string.find(Name.Name, "Touch") and Name:IsA("InputBinding")) then
				continue
			end

			Name.UIButton = button
			break
		end

		local function ResizeButton() --[[ Line: 60 ]]
			--[[
			Upvalues:
				[1] = enabledChangedEvent
				[2] = large
				[3] = button
				[4] = flag_2
			--]]
			local largeTable = math.min(enabledChangedEvent.parentUIFrame.AbsoluteSize.x, enabledChangedEvent.parentUIFrame.AbsoluteSize.y) <= 500 and large.small or large.large
			local value = largeTable[1]
			local value_2 = largeTable[3]
			local v_2 = -largeTable[2] - value
			button.Size = UDim2.new(0, value, 0, value)

			if flag_2 then
				button.Position = UDim2.new(1, v_2, 0, value_2)
			else
				local v_3 = -value_2 - value
				button.Position = UDim2.new(1, v_2, 1, v_3)
			end
		end

		ResizeButton()
		local collection = {}
		local AbsoluteSize = enabledChangedEvent.parentUIFrame:GetPropertyChangedSignal("AbsoluteSize")
		table.insert(collection, AbsoluteSize:Connect(ResizeButton))

		local function UpdateButtonState() --[[ Line: 87 ]]
			--[[
			Upvalues:
				[1] = button
				[2] = flag
				[3] = capturedVar_u_1
				[4] = param
				[5] = flag_3
				[6] = flag_4
				[7] = enabledChangedEvent
				[8] = Enabled
				[9] = param_2
				[10] = ButtonInvalidAssetId_2
				[11] = capturedVar_u_11
				[12] = text
			--]]
			if button.Parent ~= nil then
				local flag_5, flag_6, flag_7, v_4, v_5

				if flag then
					flag_5 = capturedVar_u_1:GetAbilityUIState(param)
					flag_6 = flag_3 or flag_4
					flag_7 = flag_5 == 0
					v_4 = button
					v_5 = enabledChangedEvent.enabled

					if v_5 then
						local param_3 = not Enabled.Enabled or param_2 or not flag_7
					end

					v_4.Visible = v_5

					if button.Visible then
						if flag_5 == 1 or flag_7 then
							if ButtonInvalidAssetId_2 then
								button.Image = ButtonInvalidAssetId_2
								button.ImageTransparency = 0
							else
								button.Image = capturedVar_u_11
								button.ImageTransparency = 0.6
							end
						else
							if flag_5 == 3 or flag_6 then
								button.Image = text
							else
								button.Image = capturedVar_u_11
							end

							button.ImageTransparency = 0
						end
					end
				else
					flag_6 = capturedVar_u_1:GetAbilityValid(param)
					flag_5 = capturedVar_u_1:GetAbilityActive(param)
					flag_7 = flag_3 or flag_4
					v_5 = button
					v_4 = enabledChangedEvent.enabled

					if v_4 then
						v_4 = Enabled.Enabled
					end

					v_5.Visible = v_4

					if button.Visible then
						if flag_5 or flag_7 and flag_6 then
							button.Image = text
							button.ImageTransparency = 0
							return
						end

						if flag_6 then
							button.Image = capturedVar_u_11
							button.ImageTransparency = 0
							return
						end

						if ButtonInvalidAssetId_2 then
							button.Image = ButtonInvalidAssetId_2
							button.ImageTransparency = 0
							return
						end

						button.Image = capturedVar_u_11
						button.ImageTransparency = 0.6
					end
				end
			end
		end

		UpdateButtonState()

		local function FireSelectionActivation(param_4) --[[ Line: 141 ]]
			--[[
			Upvalues:
				[1] = Enabled
			--]]
			local v_6 = Enabled:FindFirstChild("SelectionActivateBinding")

			if not v_6 then
				v_6 = Instance.new("InputBinding")
				v_6.Name = "SelectionActivateBinding"
				v_6.Type = Enum.InputBindingType.Scriptable
				v_6.Parent = Enabled
			end

			v_6:Fire(param_4)
		end

		button.MouseButton1Down:Connect(function() --[[ Line: 152 ]]
			--[[
			Upvalues:
				[1] = flag_3
				[2] = UpdateButtonState
			--]]
			flag_3 = true
			UpdateButtonState()
		end)
		button.MouseButton1Up:Connect(function() --[[ Line: 157 ]]
			--[[
			Upvalues:
				[1] = flag_3
				[2] = UpdateButtonState
			--]]
			flag_3 = false
			UpdateButtonState()
		end)
		button.MouseLeave:Connect(function() --[[ Line: 162 ]]
			--[[
			Upvalues:
				[1] = flag_3
				[2] = UpdateButtonState
			--]]
			flag_3 = false
			UpdateButtonState()
		end)

		if flag then
			local v_7 = capturedVar_u_1:GetAbilityUIStateChangedSignal(param)
			table.insert(collection, v_7:Connect(UpdateButtonState))
		else
			local v_8 = capturedVar_u_1:GetAbilityActiveChangedSignal(param)
			table.insert(collection, v_8:Connect(UpdateButtonState))
			local v_9 = capturedVar_u_1:GetAbilityValidChangedSignal(param)
			table.insert(collection, v_9:Connect(UpdateButtonState))
		end

		table.insert(collection, enabledChangedEvent.enabledChangedEvent.Event:Connect(UpdateButtonState))
		local Enabled_2 = Enabled:GetPropertyChangedSignal("Enabled")
		table.insert(collection, Enabled_2:Connect(UpdateButtonState))
		button.Destroying:Connect(function() --[[ Line: 185 ]]
			--[[
			Upvalues:
				[1] = collection
			--]]
			for index_2, collection_2 in collection do
				collection_2:Disconnect()
			end

			table.clear(collection)
		end)
		return {
			["rbxassetid://136780077406114"] = nil,
			["instance"] = button,
			["Destroy"] = function(param_5) --[[ Line: 196 ]]
				--[[
				Upvalues:
					[1] = button
				--]]
				button:Destroy()
			end,
			["SetSelectionPressed"] = function(param_6, flag_8) --[[ Line: 200 ]]
				--[[
				Upvalues:
					[1] = flag_4
					[2] = Enabled
					[3] = UpdateButtonState
				--]]
				if flag_4 ~= flag_8 then
					flag_4 = flag_8
					local v_10 = Enabled:FindFirstChild("SelectionActivateBinding")

					if not v_10 then
						v_10 = Instance.new("InputBinding")
						v_10.Name = "SelectionActivateBinding"
						v_10.Type = Enum.InputBindingType.Scriptable
						v_10.Parent = Enabled
					end

					v_10:Fire(flag_8)
					UpdateButtonState()
				end
			end
		}
	end
}
