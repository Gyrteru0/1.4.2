-- [[ game.StarterPlayer.PlayerModule.ControlModule.AbilitiesOverflowMenu ]]
-- Decompiled with x2125.xyz
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local new_2 = require(script.Parent.Parent:WaitForChild("CommonUtils")).get("ConnectionUtil")
local flag = require(script.Parent:WaitForChild("AvatarAbilitiesInterface")).get(Players.LocalPlayer)
local InputSlots = require(script.Parent:WaitForChild("InputSlots"))
local AbilityButton = require(script.Parent:WaitForChild("AbilityButton"))
local entry = { 28, 44 }
local entryTable = { 36, 56 }
local entryState = { 16, 12 }
local entryData = { 16, 12 }

local function IsPortrait() --[[ Line: 32 ]]
	--[[
	Upvalues:
		[1] = Players
	--]]
	local gui = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")

	if gui then
		return gui.CurrentScreenOrientation == Enum.ScreenOrientation.Portrait
	else
		return false
	end
end

local SupportsSelectionTable = {}
SupportsSelectionTable.__index = SupportsSelectionTable

local function new(self) --[[ Line: 49 ]]
	--[[
	Upvalues:
		[1] = SupportsSelectionTable
		[2] = new_2
	--]]
	local v_1 = setmetatable({}, SupportsSelectionTable)
	v_1.parentUIFrame = self
	v_1.managedButtons = {}
	v_1.created = false
	v_1.enabled = false
	v_1.enabledChangedEvent = Instance.new("BindableEvent")
	v_1.selectionMode = false
	v_1.selectedVisibleSlot = 1
	v_1.numVisibleSlots = 0
	v_1.abilityButtonsByVisibleSlot = {}
	v_1.selectionRing = nil
	v_1.activeActionSlot = nil
	v_1.activeButton = nil
	v_1.scrollHighlightDirection = "none"
	v_1.connections = new_2.new()
	v_1.inputFolder = nil
	v_1.navContext = nil
	return v_1
end
SupportsSelectionTable.new = new

local function Enable(self_2, flag_2) --[[ Line: 74 ]]
	if self_2.enabled ~= flag_2 then
		self_2.enabled = flag_2

		if flag_2 and not self_2.created then
			self_2:Create()
			self_2.created = true
		end

		if not flag_2 then
			self_2:ExitSelectionMode()
		end

		if self_2.created then
			self_2:UpdateInputMode()
		end

		self_2.enabledChangedEvent:Fire()
	end
end
SupportsSelectionTable.Enable = Enable

local function CreateOverflowScrollButton(self_3, flag_3: string) --[[ Line: 96 ]]
	--[[
	Upvalues:
		[1] = Players
		[2] = entry
		[3] = entryTable
		[4] = entryState
		[5] = entryData
		[6] = InputSlots
		[7] = new_2
		[8] = SupportsSelectionTable
	--]]
	local ScrollButton = Instance.new("ImageButton")
	ScrollButton.Name = "ScrollButton"
	ScrollButton.BackgroundTransparency = 1
	ScrollButton.Image = "rbxassetid://120193229129639"
	ScrollButton.PressedImage = "rbxassetid://122643389561468"
	ScrollButton.Parent = self_3.parentUIFrame

	local function ResizeButton() --[[ Line: 104 ]]
		--[[
		Upvalues:
			[1] = self_3
			[2] = Players
			[3] = entry
			[4] = entryTable
			[5] = entryState
			[6] = entryData
			[7] = InputSlots
			[8] = ScrollButton
			[9] = flag_3
		--]]
		local v_2 = math.min(self_3.parentUIFrame.AbsoluteSize.x, self_3.parentUIFrame.AbsoluteSize.y)
		local gui_2 = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")

		if gui_2 then
			local v_3 = gui_2.CurrentScreenOrientation == Enum.ScreenOrientation.Portrait
		else
			local flag_4 = false
		end

		local value = v_2 <= 500
		local entry_2 = value and entry or entryTable
		local entry_3 = value and entryState or entryData
		local value_2 = entry_2[1]
		local value_3 = entry_2[2]
		local value_4 = entry_3[1]
		local value_5 = entry_3[2]
		local value_6 = 0.5 * (value_3 - value_2)
		local value_7 = InputSlots.GetNumOverflowSlots()
		local value_8 = value_7 * (value and 44 or 56) + (value_7 + 1) * (value and 8 or 10)
		ScrollButton.Size = UDim2.new(0, value_2, 0, value_3)

		if flag_3 == "previous" then
			if v_9 then
				ScrollButton.Position = UDim2.new(1, -value_4 - value_3 + value_6, 0, value_5 + value_2 + value_8 - value_6)
				ScrollButton.Rotation = 270
			else
				ScrollButton.Position = UDim2.new(1, -value_4 - 2 * value_2 - value_8, 0, value_5)
				ScrollButton.Rotation = 0
			end
		elseif v_9 then
			ScrollButton.Position = UDim2.new(1, -value_4 - value_3 + value_6, 0, value_5 - value_6)
			ScrollButton.Rotation = 90
		else
			ScrollButton.Position = UDim2.new(1, -value_4 - value_2, 0, value_5)
			ScrollButton.Rotation = 180
		end
	end

	ResizeButton()
	local new_2_2 = new_2.new()
	new_2_2:trackConnection("ParentResize", self_3.parentUIFrame:GetPropertyChangedSignal("AbsoluteSize"):Connect(ResizeButton))
	ScrollButton.Activated:Connect(function() --[[ Line: 161 ]]
		--[[
		Upvalues:
			[1] = flag_3
			[2] = InputSlots
		--]]
		if flag_3 == "previous" then
			InputSlots.setOverflowScrollIndex(InputSlots.getOverflowScrollIndex() + 1)
		else
			InputSlots.setOverflowScrollIndex(InputSlots.getOverflowScrollIndex() - 1)
		end
	end)
	ScrollButton.Destroying:Connect(function() --[[ Line: 169 ]]
		--[[
		Upvalues:
			[1] = new_2_2
		--]]
		new_2_2:disconnectAll()
	end)
	return ScrollButton
end
SupportsSelectionTable.CreateOverflowScrollButton = CreateOverflowScrollButton

local function SetScrollHighlight(self_4, flag_5: string) --[[ Line: 183 ]]
	if self_4.scrollHighlightDirection ~= flag_5 then
		self_4.scrollHighlightDirection = flag_5

		if self_4.created then
			self_4:CreateButtons()
		end
	end
end
SupportsSelectionTable.SetScrollHighlight = SetScrollHighlight

local function GetScrollDirectionForMove(self_5, flag_6: string) --[[ Line: 193 ]]
	--[[
	Upvalues:
		[1] = InputSlots
	--]]
	if not self_5.selectionMode or (self_5.activeActionSlot or flag_6 == "none") then
		return "none"
	end

	local value_9 = flag_6 == "previous" and 1 or -1
	local v_4 = #InputSlots.GetAbilitiesInOverflow() - InputSlots.GetNumOverflowSlots()
	local v_5 = math.max(0, v_4)
	v_4 = InputSlots.getOverflowScrollIndex()
	local v_6 = self_5.selectedVisibleSlot + value_9
	return v_6 < 1 and v_4 > 0 and "next" or (self_5.numVisibleSlots < v_6 and v_4 < v_5 and "previous" or "none")
end
SupportsSelectionTable.GetScrollDirectionForMove = GetScrollDirectionForMove

local function IsGamepad() --[[ Line: 212 ]]
	--[[
	Upvalues:
		[1] = UserInputService
	--]]
	return UserInputService.PreferredInput == Enum.PreferredInput.Gamepad
end
SupportsSelectionTable.IsGamepad = IsGamepad

local function IsKeyboardMouse() --[[ Line: 216 ]]
	--[[
	Upvalues:
		[1] = UserInputService
	--]]
	return UserInputService.PreferredInput == Enum.PreferredInput.KeyboardAndMouse
end
SupportsSelectionTable.IsKeyboardMouse = IsKeyboardMouse

local function SupportsSelection() --[[ Line: 220 ]]
	--[[
	Upvalues:
		[1] = SupportsSelectionTable
	--]]
	return SupportsSelectionTable.IsGamepad() or SupportsSelectionTable.IsKeyboardMouse()
end
SupportsSelectionTable.SupportsSelection = SupportsSelection

local function EnsureSelectionRing(self_6) --[[ Line: 224 ]]
	if not self_6.selectionRing then
		local SelectionRing = Instance.new("Frame")
		SelectionRing.Name = "SelectionRing"
		SelectionRing.BackgroundTransparency = 1
		SelectionRing.Size = UDim2.new(1, 8, 1, 8)
		SelectionRing.Position = UDim2.new(0, -4, 0, -4)
		local uiStyle = Instance.new("UICorner")
		uiStyle.CornerRadius = UDim.new(1, 0)
		uiStyle.Parent = SelectionRing
		uiStyle = Instance.new("UIStroke")
		uiStyle.Thickness = 3
		uiStyle.Color = Color3.new(1, 1, 1)
		uiStyle.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		uiStyle.Parent = SelectionRing
		self_6.selectionRing = SelectionRing
	end
end
SupportsSelectionTable.EnsureSelectionRing = EnsureSelectionRing

local function EnsureInputObjects(self_7) --[[ Line: 248 ]]
	if not self_7.inputFolder then
		local AbilitiesOverflowInput_2 = script:FindFirstChild("AbilitiesOverflowInput")

		if AbilitiesOverflowInput_2 then
			AbilitiesOverflowInput_2:Destroy()
		end

		local AbilitiesOverflowInput = Instance.new("Folder")
		AbilitiesOverflowInput.Name = "AbilitiesOverflowInput"
		local AbilitiesOverflowNavContext = Instance.new("InputContext")
		AbilitiesOverflowNavContext.Name = "AbilitiesOverflowNavContext"
		AbilitiesOverflowNavContext.Priority = 500
		AbilitiesOverflowNavContext.Sink = true
		AbilitiesOverflowNavContext.Enabled = false
		AbilitiesOverflowNavContext.Parent = AbilitiesOverflowInput

		local function createNavAction(param, collection) --[[ Line: 268 ]]
			--[[
			Upvalues:
				[1] = AbilitiesOverflowNavContext
			--]]
			local InputAction = Instance.new("InputAction")
			InputAction.Name = param
			InputAction.Type = Enum.InputActionType.Bool
			InputAction.Parent = AbilitiesOverflowNavContext

			for index, collection_2 in collection do
				local InputBinding = Instance.new("InputBinding")
				InputBinding.Name = "Binding" .. index
				InputBinding.KeyCode = collection_2
				InputBinding.Parent = InputAction
			end

			return InputAction
		end

		local StateChanged = createNavAction("NavPreviousAction", { Enum.KeyCode.ButtonL1, Enum.KeyCode.DPadLeft, Enum.KeyCode.Left })
		self_7.connections:trackConnection("NavPrevious", StateChanged.StateChanged:Connect(function(old) --[[ Line: 288 ]]
			--[[
			Upvalues:
				[1] = self_7
			--]]
			if old then
				self_7:SetScrollHighlight(self_7:GetScrollDirectionForMove("previous"))
			else
				self_7:SetScrollHighlight("none")
				self_7:MoveSelection("previous")
			end
		end))
		local StateChanged_2 = createNavAction("NavNextAction", { Enum.KeyCode.ButtonR1, Enum.KeyCode.DPadRight, Enum.KeyCode.Right })
		self_7.connections:trackConnection("NavNext", StateChanged_2.StateChanged:Connect(function(old_2) --[[ Line: 302 ]]
			--[[
			Upvalues:
				[1] = self_7
			--]]
			if old_2 then
				self_7:SetScrollHighlight(self_7:GetScrollDirectionForMove("next"))
			else
				self_7:SetScrollHighlight("none")
				self_7:MoveSelection("next")
			end
		end))
		local Pressed = createNavAction("ExitAction", { Enum.KeyCode.ButtonB })
		self_7.connections:trackConnection("Exit", Pressed.Pressed:Connect(function() --[[ Line: 315 ]]
			--[[
			Upvalues:
				[1] = self_7
			--]]
			self_7:ExitSelectionMode()
		end))
		local StateChanged_3 = createNavAction("ActivateAction", { Enum.KeyCode.ButtonA, Enum.KeyCode.Return, Enum.KeyCode.KeypadEnter })
		self_7.connections:trackConnection("Activate", StateChanged_3.StateChanged:Connect(function(old_3) --[[ Line: 324 ]]
			--[[
			Upvalues:
				[1] = self_7
			--]]
			if old_3 then
				self_7.activeActionSlot = self_7.selectedVisibleSlot
				self_7.activeButton = self_7.abilityButtonsByVisibleSlot[self_7.activeActionSlot]

				if self_7.activeButton then
					self_7.activeButton:SetSelectionPressed(true)
					return
				end
			elseif self_7.activeActionSlot then
				self_7:ExitSelectionMode()
			end
		end))
		createNavAction("AbilitySinkAction", {
			Enum.KeyCode.ButtonX,
			Enum.KeyCode.ButtonY,
			Enum.KeyCode.ButtonL2,
			Enum.KeyCode.ButtonR2,
			Enum.KeyCode.DPadDown
		})
		AbilitiesOverflowInput.Parent = script
		self_7.inputFolder = AbilitiesOverflowInput
		self_7.navContext = AbilitiesOverflowNavContext
	end
end
SupportsSelectionTable.EnsureInputObjects = EnsureInputObjects

local function UpdateInputMode(self_8) --[[ Line: 351 ]]
	--[[
	Upvalues:
		[1] = SupportsSelectionTable
	--]]
	if self_8.parentUIFrame then
		if SupportsSelectionTable.SupportsSelection() then
			self_8:EnsureInputObjects()

			if not self_8.enabled and self_8.selectionMode then
				self_8:ExitSelectionMode()
			end
		elseif self_8.selectionMode then
			self_8:ExitSelectionMode()
		end

		self_8.parentUIFrame.Visible = true
	end
end
SupportsSelectionTable.UpdateInputMode = UpdateInputMode

local function EnterSelectionMode(self_9) --[[ Line: 370 ]]
	--[[
	Upvalues:
		[1] = SupportsSelectionTable
	--]]
	if self_9.selectionMode then
		return
	elseif SupportsSelectionTable.SupportsSelection() and self_9.enabled then
		if self_9.numVisibleSlots > 0 then
			self_9.selectionMode = true

			if self_9.navContext then
				self_9.navContext.Enabled = true
			end

			self_9.parentUIFrame.Visible = true
			self_9.selectedVisibleSlot = math.clamp(self_9.selectedVisibleSlot, 1, self_9.numVisibleSlots)
			self_9:RefreshSelection()
		end
	else
		return
	end
end
SupportsSelectionTable.EnterSelectionMode = EnterSelectionMode

local function ExitSelectionMode(self_10) --[[ Line: 390 ]]
	self_10.selectionMode = false

	if self_10.navContext then
		self_10.navContext.Enabled = false
	end

	if self_10.scrollHighlightDirection ~= "none" then
		self_10.scrollHighlightDirection = "none"

		if self_10.created then
			self_10:CreateButtons()
		end
	end

	if self_10.activeButton then
		self_10.activeButton:SetSelectionPressed(false)
		self_10.activeButton = nil
	end

	self_10.activeActionSlot = nil

	if self_10.selectionRing then
		self_10.selectionRing.Parent = nil
	end
end
SupportsSelectionTable.ExitSelectionMode = ExitSelectionMode

local function MoveSelection(self_11, flag_7: string) --[[ Line: 414 ]]
	--[[
	Upvalues:
		[1] = InputSlots
	--]]
	if self_11.selectionMode then
		if self_11.activeActionSlot then
			return
		elseif flag_7 ~= "none" then
			local value_10 = flag_7 == "previous" and 1 or -1
			local value_11 = #InputSlots.GetAbilitiesInOverflow() - InputSlots.GetNumOverflowSlots()
			local flag_8 = math.max(0, value_11)
			value_11 = InputSlots.getOverflowScrollIndex()
			local flag_9 = self_11.selectedVisibleSlot + value_10

			if flag_9 < 1 then
				if value_11 > 0 then
					self_11.selectedVisibleSlot = 1
					InputSlots.setOverflowScrollIndex(value_11 - 1)
				end
			elseif self_11.numVisibleSlots < flag_9 then
				if value_11 < flag_8 then
					self_11.selectedVisibleSlot = self_11.numVisibleSlots
					InputSlots.setOverflowScrollIndex(value_11 + 1)
				end
			else
				self_11.selectedVisibleSlot = flag_9
			end

			self_11:RefreshSelection()
		end
	else
		return
	end
end
SupportsSelectionTable.MoveSelection = MoveSelection

local function RefreshSelection(self_12) --[[ Line: 449 ]]
	--[[
	Upvalues:
		[1] = SupportsSelectionTable
	--]]
	if SupportsSelectionTable.SupportsSelection() and self_12.selectionMode then
		if self_12.numVisibleSlots > 0 then
			self_12.selectedVisibleSlot = math.clamp(self_12.selectedVisibleSlot, 1, self_12.numVisibleSlots)
			local instance = self_12.abilityButtonsByVisibleSlot[self_12.selectedVisibleSlot]

			if instance then
				self_12:EnsureSelectionRing()
				self_12.selectionRing.Parent = instance.instance
				self_12.selectionRing.Visible = true
			end
		end
	else
		return
	end
end
SupportsSelectionTable.RefreshSelection = RefreshSelection

local function Teardown(self_13) --[[ Line: 466 ]]
	self_13.connections:disconnectAll()
	self_13.created = false
	self_13:ExitSelectionMode()

	if self_13.inputFolder then
		self_13.inputFolder:Destroy()
		self_13.inputFolder = nil
		self_13.navContext = nil
	end

	if self_13.selectionRing then
		self_13.selectionRing:Destroy()
		self_13.selectionRing = nil
	end
end
SupportsSelectionTable.Teardown = Teardown

local function CreateButtons(self_14) --[[ Line: 484 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = InputSlots
		[3] = entry
		[4] = entryTable
		[5] = Players
		[6] = entryState
		[7] = entryData
		[8] = AbilityButton
		[9] = SupportsSelectionTable
	--]]
	if self_14.selectionRing then
		self_14.selectionRing.Parent = nil
	end

	for index_2, entry_4 in self_14.managedButtons do
		entry_4:Destroy()
	end

	self_14.managedButtons = {}
	self_14.abilityButtonsByVisibleSlot = {}
	self_14.numVisibleSlots = 0

	if flag:isEnabled() then
		local entry_5 = InputSlots.GetAbilitiesInOverflow()
		local next = #entry_5
		local v_7 = math.min(next, InputSlots.GetNumOverflowSlots())
		next = nil
		local amount, amount_2, v_8

		if #entry_5 > InputSlots.GetNumOverflowSlots() then
			amount = InputSlots.getOverflowScrollIndex()
			amount_2 = #entry_5 - InputSlots.GetNumOverflowSlots()

			if amount > 0 then
				next = self_14:CreateOverflowScrollButton("next")
				table.insert(self_14.managedButtons, next)
			end

			if amount < amount_2 then
				local v_10 = self_14:CreateOverflowScrollButton("previous")
				table.insert(self_14.managedButtons, v_10)
			end

			amount_2 = entry[1] + 8
			amount = entryTable[1] + 10
		else
			amount_2 = 0
			amount = 0
		end

		if self_14.scrollHighlightDirection == "previous" and nil then
			v_10.Image = "rbxassetid://122643389561468"
		elseif self_14.scrollHighlightDirection == "next" and next then
			next.Image = "rbxassetid://122643389561468"
		end

		for index_3 = 1, v_7 do
			next = entry_5[index_3 + InputSlots.getOverflowScrollIndex()]
			local v_10 = InputSlots.GetOverflowAction(index_3)

			if not (next and v_10) then
				continue
			end

			v_8 = flag:GetAbilityConfig(next)
			local gui_3 = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")

			if gui_3 then
				local config = gui_3.CurrentScreenOrientation == Enum.ScreenOrientation.Portrait
			else
				local config = false
			end

			if config then
				local config = {
					["Enable"] = nil,
					["AbsoluteSize"] = nil,
					["small"] = { 44, entryState[1], entryState[2] + amount_2 + (index_3 - 1) * 52 },
					["large"] = { 56, entryData[1], entryData[2] + amount + (index_3 - 1) * 66 }
				}
			else
				local config = {
					["Enable"] = nil,
					["AbsoluteSize"] = nil,
					["small"] = { 44, entryState[1] + amount_2 + (index_3 - 1) * 52, entryState[2] },
					["large"] = { 56, entryData[1] + amount + (index_3 - 1) * 66, entryData[2] }
				}
			end

			gui_3 = AbilityButton.create(self_14, next, v_8, v_10, config, true, true)
			table.insert(self_14.managedButtons, gui_3)
			self_14.abilityButtonsByVisibleSlot[index_3] = gui_3
			self_14.numVisibleSlots = index_3

			if index_3 == self_14.activeActionSlot then
				self_14.activeButton = gui_3
				gui_3:SetSelectionPressed(true)
			end
		end

		self_14.parentUIFrame.Visible = true

		if self_14.selectionMode then
			if self_14.numVisibleSlots <= 0 then
				self_14:ExitSelectionMode()
				return
			end

			if SupportsSelectionTable.SupportsSelection() then
				self_14:RefreshSelection()
			end
		end
	end
end
SupportsSelectionTable.CreateButtons = CreateButtons

local function Create(self_15) --[[ Line: 586 ]]
	--[[
	Upvalues:
		[1] = InputSlots
		[2] = flag
		[3] = UserInputService
		[4] = SupportsSelectionTable
		[5] = GuiService
		[6] = Players
	--]]
	if self_15.parentUIFrame then
		self_15:CreateButtons()
		self_15.connections:trackConnection("SlotMapChanged", InputSlots.GetSlotMapChangedSignal():Connect(function() --[[ Line: 595 ]]
			--[[
			Upvalues:
				[1] = self_15
			--]]
			self_15:CreateButtons()
			self_15.selectedVisibleSlot = self_15.numVisibleSlots
			self_15:RefreshSelection()
		end))
		self_15.connections:trackConnection("AbilitiesEnabledChanged", flag:GetEnabledChangedSignal():Connect(function() --[[ Line: 603 ]]
			--[[
			Upvalues:
				[1] = self_15
			--]]
			self_15:CreateButtons()
		end))
		self_15.connections:trackConnection("ScrollIndexChanged", InputSlots.getScrollIndexChangedEvent():Connect(function() --[[ Line: 609 ]]
			--[[
			Upvalues:
				[1] = self_15
			--]]
			self_15:CreateButtons()
		end))
		self_15.connections:trackConnection("PreferredInput", UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(function() --[[ Line: 615 ]]
			--[[
			Upvalues:
				[1] = self_15
			--]]
			self_15:UpdateInputMode()
			self_15:CreateButtons()
		end))
		self_15.connections:trackConnection("InputBegan", UserInputService.InputBegan:Connect(function(input, flag_10) --[[ Line: 623 ]]
			--[[
			Upvalues:
				[1] = self_15
				[2] = SupportsSelectionTable
			--]]
			if flag_10 then
				return
			elseif self_15.enabled then
				local flag_11 = ((not SupportsSelectionTable.IsGamepad() or input.KeyCode ~= Enum.KeyCode.DPadUp) and true or false) and SupportsSelectionTable.IsKeyboardMouse()

				if flag_11 then
					flag_11 = input.KeyCode == Enum.KeyCode.M
				end

				if flag_11 then
					if self_15.selectionMode then
						self_15:ExitSelectionMode()
					else
						self_15:EnterSelectionMode()
					end
				else
					return
				end
			else
				return
			end
		end))
		self_15.connections:trackConnection("MenuOpened", GuiService.MenuOpened:Connect(function() --[[ Line: 645 ]]
			--[[
			Upvalues:
				[1] = self_15
			--]]
			if self_15.selectionMode then
				self_15:ExitSelectionMode()
			end
		end))
		local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

		if PlayerGui then
			self_15.connections:trackConnection("ScreenOrientation", PlayerGui:GetPropertyChangedSignal("CurrentScreenOrientation"):Connect(function() --[[ Line: 656 ]]
				--[[
				Upvalues:
					[1] = self_15
				--]]
				self_15:CreateButtons()
			end))
		end

		self_15.parentUIFrame.Destroying:Connect(function() --[[ Line: 662 ]]
			--[[
			Upvalues:
				[1] = self_15
			--]]
			self_15:Teardown()
		end)
		self_15:UpdateInputMode()
	end
end
SupportsSelectionTable.Create = Create

return SupportsSelectionTable
