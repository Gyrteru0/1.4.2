-- [[ game.StarterPlayer.StarterPlayerScripts.Client.ForgePreview ]]
-- Decompiled with x2125.xyz
local Lighting = game:GetService("Lighting")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TextService = game:GetService("TextService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Body = require(Shared.Body)
local BodyLooks = require(script.Parent.BodyLooks)
local InputMode = require(script.Parent.InputMode)
local Language = require(script.Parent.Language)
local ScreenScale = require(script.Parent.ScreenScale)
local mark = require(Shared.Lang).mark
local t = Language.t
local color = Color3.fromRGB(10, 10, 12)
local color_2 = Color3.fromRGB(245, 242, 235)
local color_3 = Color3.fromRGB(222, 186, 108)
local font = Font.new("rbxasset://fonts/families/JosefinSans.json", Enum.FontWeight.Light)
local font_2 = Font.new("rbxasset://fonts/families/JosefinSans.json", Enum.FontWeight.Regular)
local entry = { 4.2, 9.5 }
local tweenInfo = TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local localPlayer = Players.LocalPlayer
local hideTable = {}
local ForgePreview = nil
local ForgePreviewBlur = nil
local flag = nil
local camera = nil
local collection = {}
local amount = -0.5
local amount_2 = 0.2
local amount_3 = 6.4
local value_5 = nil
local zero = Vector2.zero
local zero_2 = Vector2.zero
local flag_2 = nil
local flag_3 = nil
local flag_4 = nil
local flag_5 = nil
local flag_6 = nil
local param = 0
local param_2 = ""
local param_3 = ""
local param_4 = mark("FORGE RANK {rank}")

local function hintText() --[[ Line: 84 ]]
	--[[
	Upvalues:
		[1] = InputMode
		[2] = t
	--]]
	if InputMode.isTouch() then
		return t("Drag to turn")
	else
		return t("Drag to turn      Scroll to zoom      Q   leave the forge")
	end
end

local function fitUpgrade() --[[ Line: 98 ]]
	--[[
	Upvalues:
		[1] = flag_5
		[2] = TextService
		[3] = flag_4
		[4] = flag_3
	--]]
	if flag_5 == nil then
		return
	else
		local function v_1() --[[ Line: 104 ]]
			--[[
			Upvalues:
				[1] = v_12
				[2] = TextService
			--]]
			local GetTextBoundsParams = Instance.new("GetTextBoundsParams")
			GetTextBoundsParams.Text = v_12.Text
			GetTextBoundsParams.Font = v_12.FontFace
			GetTextBoundsParams.Size = v_12.TextSize
			GetTextBoundsParams.Width = v_12.Size.X.Offset
			return TextService:GetTextBoundsAsync(GetTextBoundsParams)
		end

		local flag_7, v_2 = pcall(v_1)
		local amount_4

		if flag_7 and typeof(v_2) == "Vector2" then
			local v_3 = math.ceil(v_2.Y) + 10
			amount_4 = math.max(29, v_3)
		else
			amount_4 = 29
		end

		if flag_5 == v_12 then
			local value = amount_4 - 29
			v_12.Size = UDim2.fromOffset(v_12.Size.X.Offset, amount_4)

			if flag_4 then
				flag_4.Position = UDim2.new(0, 52, 1, -110 - value)
			end

			if flag_3 then
				flag_3.Position = UDim2.new(0, 56, 1, -166 - value)
			end
		end
	end
end

local function words() --[[ Line: 130 ]]
	--[[
	Upvalues:
		[1] = flag_3
		[2] = Language
		[3] = t
		[4] = param_4
		[5] = param
		[6] = flag_5
		[7] = param_2
		[8] = fitUpgrade
		[9] = flag_6
		[10] = param_3
		[11] = flag_2
		[12] = InputMode
	--]]
	local v_4

	if flag_3 then
		v_4 = {
			["isTouch"] = nil,
			["Drag to turn"] = nil,
			["rank"] = param,
			["stage"] = param
		}
		flag_3.Text = Language.spaced(t(param_4), v_4)
	end

	if flag_5 then
		flag_5.Text = t(param_2)
		task.spawn(fitUpgrade)
	end

	if flag_6 then
		flag_6.Text = t(param_3)
	end

	if flag_2 then
		v_4 = flag_2
		local v_5

		if InputMode.isTouch() then
			v_5 = t("Drag to turn")
		else
			v_5 = t("Drag to turn      Scroll to zoom      Q   leave the forge")
		end

		v_4.Text = v_5
	end
end

InputMode.changed(words)
Language.changed(words)

local function displayCopy(param_5: userdata) --[[ Line: 150 ]]
	--[[
	Upvalues:
		[1] = BodyLooks
	--]]
	local clonedParam = param_5:Clone()
	BodyLooks.untag(clonedParam)

	for index, part in clonedParam:GetDescendants() do
		if part.Name == "BladeBlood" then
			part:Destroy()
		elseif part:IsA("BasePart") then
			part.Anchored = true
			part.CanCollide = false
			part.CanQuery = false
			part.CanTouch = false
			part.Transparency = part.Transparency >= 0.99 and 1 or part.Transparency
			part.LocalTransparencyModifier = 0

			if part.Reflectance < 0.1 then
				part.Reflectance = 0
			end
		elseif part:IsA("JointInstance") or (part:IsA("WeldConstraint") or part:IsA("Constraint")) then
			part:Destroy()
		end
	end

	return clonedParam
end

local function lay(param_6: userdata, flag_8: userdata?) --[[ Line: 177 ]]
	--[[
	Upvalues:
		[1] = Body
	--]]
	local ForgePreview_2 = Instance.new("Model")
	ForgePreview_2.Name = "ForgePreview"
	param_6:PivotTo(CFrame.fromMatrix(Vector3.new(-1.1, 0.42, 0), Vector3.new(0, 1, 0), Vector3.new(1, 0, 0)) * Body.HANDLE_OFFSET)
	param_6.Parent = ForgePreview_2

	if flag_8 then
		flag_8:PivotTo(CFrame.fromMatrix(Vector3.new(-0.75, -0.42, 0), Vector3.new(0, 1, 0), Vector3.new(-1, -0, -0)))
		flag_8.Parent = ForgePreview_2
	end

	local position = ForgePreview_2:GetBoundingBox()
	ForgePreview_2.WorldPivot = CFrame.new(position.Position)
	return ForgePreview_2
end

local function text_2(param_7: userdata, text: string, value_2: number, param_8: userdata, textColor: UDim2, position_2: userdata, param_9: userdata, flag_9: boolean?, value_3: number?) --[[ Line: 194 ]]
	--[[
	Upvalues:
		[1] = color
		[2] = TweenService
		[3] = tweenInfo
	--]]
	local label = Instance.new("TextLabel")
	label.BackgroundTransparency = 1
	label.AnchorPoint = param_9
	label.Position = position_2
	label.Size = UDim2.fromOffset(560, value_2 * (value_3 or 1) + 10)
	label.TextYAlignment = Enum.TextYAlignment.Top
	label.FontFace = param_8
	label.TextSize = value_2
	label.TextColor3 = textColor
	label.TextStrokeColor3 = color
	label.TextStrokeTransparency = 0.7
	local textXalignment

	if flag_9 then
		textXalignment = Enum.TextXAlignment.Right
	else
		textXalignment = Enum.TextXAlignment.Left
	end

	label.TextXAlignment = textXalignment
	label.TextWrapped = true
	label.Text = text
	label.TextTransparency = 1
	label.Parent = param_7
	TweenService:Create(label, tweenInfo, {
		["stage"] = 0
	}):Play()
	return label
end

local function dragDelta() --[[ Line: 219 ]]
	--[[
	Upvalues:
		[1] = UserInputService
		[2] = value_5
	--]]
	if UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
		if UserInputService.MouseBehavior == Enum.MouseBehavior.LockCenter then
			value_5 = nil
			return UserInputService:GetMouseDelta()
		else
			local value_4 = UserInputService:GetMouseLocation()
			value_4, value_5 = value_5, value_4 -- parallel

			if value_4 then
				return value_4 - v_13
			else
				return Vector2.zero
			end
		end
	else
		value_5 = nil
		return Vector2.zero
	end
end

local function update(value_6: number) --[[ Line: 234 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = camera
		[3] = dragDelta
		[4] = zero
		[5] = amount
		[6] = amount_2
		[7] = zero_2
		[8] = amount_3
	--]]
	if flag ~= nil and camera ~= nil then
		local X = dragDelta() + zero
		zero = Vector2.zero
		amount = amount + X.X * 0.009
		local v_6 = amount_2 + X.Y * 0.009
		amount_2 = math.clamp(v_6, -1.3, 1.3)

		if zero_2.Magnitude > 0.15 then
			amount = amount + zero_2.X * 2.2 * value_6
			v_6 = amount_2 - zero_2.Y * 1.6 * value_6
			amount_2 = math.clamp(v_6, -1.3, 1.3)
		end

		v_14:PivotTo(CFrame.Angles(amount_2, 0, 0) * CFrame.Angles(0, amount, 0))
		v_15.CFrame = CFrame.lookAt(Vector3.new(0, 0.35, amount_3), Vector3.new(0, 0, 0))
	end
end

local function isOpen() --[[ Line: 252 ]]
	--[[
	Upvalues:
		[1] = ForgePreview
	--]]
	return ForgePreview ~= nil
end
hideTable.isOpen = isOpen

local function hide() --[[ Line: 257 ]]
	--[[
	Upvalues:
		[1] = collection
		[2] = ForgePreview
		[3] = ForgePreviewBlur
		[4] = flag
		[5] = camera
		[6] = flag_2
		[7] = flag_3
		[8] = flag_4
		[9] = flag_5
		[10] = flag_6
		[11] = value_5
		[12] = zero
		[13] = zero_2
	--]]
	for index_2, collection_2 in collection do
		collection_2:Disconnect()
	end

	table.clear(collection)

	if ForgePreview then
		ForgePreview:Destroy()
		ForgePreview = nil
	end

	if ForgePreviewBlur then
		ForgePreviewBlur:Destroy()
		ForgePreviewBlur = nil
	end

	flag = nil
	camera = nil
	flag_2 = nil
	flag_3 = nil
	flag_4 = nil
	flag_5 = nil
	flag_6 = nil
	value_5 = nil
	zero = Vector2.zero
	zero_2 = Vector2.zero
end
hideTable.hide = hide

local function show(self: userdata, param_10: number, param_11: string, param_12: string, param_13: string, param_14: string?) --[[ Line: 284 ]]
	--[[
	Upvalues:
		[1] = hideTable
		[2] = param_4
		[3] = mark
		[4] = Lighting
		[5] = TweenService
		[6] = tweenInfo
		[7] = ForgePreviewBlur
		[8] = ScreenScale
		[9] = color
		[10] = lay
		[11] = displayCopy
		[12] = param
		[13] = param_2
		[14] = param_3
		[15] = flag_3
		[16] = text_2
		[17] = font_2
		[18] = color_3
		[19] = flag_4
		[20] = font
		[21] = color_2
		[22] = flag_5
		[23] = flag_6
		[24] = flag_2
		[25] = words
		[26] = localPlayer
		[27] = ForgePreview
		[28] = flag
		[29] = camera
		[30] = amount
		[31] = amount_2
		[32] = amount_3
		[33] = value_5
		[34] = update
		[35] = collection
		[36] = RunService
		[37] = UserInputService
		[38] = zero
		[39] = entry
		[40] = zero_2
	--]]
	hideTable.hide()
	param_4 = param_14 or mark("FORGE RANK {rank}")
	local Katana = self:FindFirstChild("Katana")

	if Katana ~= nil then
		local Saya = self:FindFirstChild("Saya")
		local ForgePreviewBlur_2 = Instance.new("BlurEffect")
		ForgePreviewBlur_2.Name = "ForgePreviewBlur"
		ForgePreviewBlur_2.Size = 0
		ForgePreviewBlur_2.Parent = Lighting
		TweenService:Create(ForgePreviewBlur_2, tweenInfo, {
			["TextSize"] = 22
		}):Play()
		ForgePreviewBlur = ForgePreviewBlur_2
		local ForgePreview_3 = Instance.new("ScreenGui")
		ForgePreview_3.Name = "ForgePreview"
		ForgePreview_3.IgnoreGuiInset = true
		ForgePreview_3.ResetOnSpawn = false
		ForgePreview_3.DisplayOrder = 8
		ScreenScale.apply(ForgePreview_3)
		local frame = Instance.new("Frame")
		frame.Size = UDim2.fromScale(1, 1)
		frame.BackgroundColor3 = color
		frame.BackgroundTransparency = 1
		frame.BorderSizePixel = 0
		local uiStyle = Instance.new("UIGradient")
		uiStyle.Rotation = 90
		uiStyle.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.45, 0.35), NumberSequenceKeypoint.new(1, 0) })
		uiStyle.Parent = frame
		frame.Parent = ForgePreview_3
		TweenService:Create(frame, tweenInfo, {
			["spaced"] = 0.4
		}):Play()
		local viewport = Instance.new("ViewportFrame")
		viewport.Size = UDim2.fromScale(1, 1)
		viewport.BackgroundTransparency = 1
		viewport.Ambient = Color3.fromRGB(118, 118, 126)
		viewport.LightColor = Color3.fromRGB(255, 244, 228)
		viewport.LightDirection = Vector3.new(-0.5, -1, -0.8)
		viewport.ImageTransparency = 1
		local camera_2 = Instance.new("Camera")
		camera_2.FieldOfView = 35
		camera_2.Parent = viewport
		viewport.CurrentCamera = camera_2
		local v_7 = displayCopy(Katana)
		local v_8

		if Saya then
			v_8 = displayCopy(Saya)
		else
			v_8 = nil
		end

		local v_9 = lay(v_7, v_8)
		v_9.Parent = viewport
		viewport.Parent = ForgePreview_3
		TweenService:Create(viewport, tweenInfo, {
			["JointInstance"] = 0
		}):Play()
		param = param_10
		param_2 = param_12
		param_3 = param_13
		flag_3 = text_2(ForgePreview_3, "", 14, font_2, color_3, UDim2.new(0, 56, 1, -166), Vector2.new(0, 1))
		flag_4 = text_2(ForgePreview_3, string.upper(param_11), 44, font, color_2, UDim2.new(0, 52, 1, -110), Vector2.new(0, 1))
		flag_5 = text_2(ForgePreview_3, "", 19, font_2, color_3, UDim2.new(0, 56, 1, -76), Vector2.new(0, 1))
		flag_6 = text_2(ForgePreview_3, "", 16, font_2, color_2, UDim2.new(0, 56, 1, -30), Vector2.new(0, 1), false, 2)
		flag_2 = text_2(ForgePreview_3, "", 14, font_2, color_2, UDim2.new(1, -40, 1, -30), Vector2.new(1, 1), true)
		words()
		ForgePreview_3.Parent = localPlayer:WaitForChild("PlayerGui")
		ForgePreview = ForgePreview_3
		flag = v_9
		camera = camera_2
		amount = -0.5
		amount_2 = 0.2
		amount_3 = 6.4
		value_5 = nil
		update(0)
		table.insert(collection, RunService.RenderStepped:Connect(update))

		local function InputChangedCallback(delta) --[[ Line: 356 ]]
			--[[
			Upvalues:
				[1] = zero
				[2] = amount_3
				[3] = entry
				[4] = zero_2
			--]]
			local UserInputType = delta.UserInputType

			if UserInputType == Enum.UserInputType.Touch then
				local v_10 = zero + Vector2.new(delta.Delta.X, delta.Delta.Y)
				return
			elseif UserInputType == Enum.UserInputType.MouseWheel then
				local v_11 = amount_3 - delta.Position.Z * 0.6
				amount_3 = math.clamp(v_11, entry[1], entry[2])
			elseif delta.KeyCode == Enum.KeyCode.Thumbstick2 then
				local vector2 = Vector2.new(delta.Position.X, delta.Position.Y)
			end
		end

		table.insert(collection, UserInputService.InputChanged:Connect(InputChangedCallback))
	end
end
hideTable.show = show

return hideTable
