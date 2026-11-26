-- [[ game.StarterPlayer.StarterPlayerScripts.Client.ImpactFrame ]]
-- Decompiled with x2125.xyz
local CollectionService = game:GetService("CollectionService")
local GuiService = game:GetService("GuiService")
local Lighting = game:GetService("Lighting")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Await = require(script.Parent.Await)
local DayNight = require(script.Parent.DayNight)
local UIState = require(script.Parent.UIState)
local localPlayer = Players.LocalPlayer
local playTable = {}
local frameImpact = nil
local Spread = nil
local viewport = nil
local camera = nil
local v_u_1 = nil
local frameImpact_2 = nil
local collection = {}
local value = (-1 / 0)
local flag = false
local flag_2 = false
local zero = Vector2.zero
local amount = 1
local capturedVar_u_2 = nil

local function reducedMotion() --[[ Line: 91 ]]
	--[[
	Upvalues:
		[1] = GuiService
	--]]
	local function v_3() --[[ Line: 92 ]]
		--[[
		Upvalues:
			[1] = GuiService
		--]]
		return GuiService.ReducedMotionEnabled
	end

	local flag_3, v_4 = pcall(v_3)

	if flag_3 then
		flag_3 = v_4 == true
	end

	return flag_3
end

local function copyOf(Transparency: userdata) --[[ Line: 100 ]]
	if Transparency.Transparency >= 0.95 then
		return nil
	end

	local v_5, part = pcall(Transparency.Clone, Transparency)

	if not v_5 or part == nil then
		return nil
	end

	for index, entry in part:GetChildren() do
		if entry:IsA("DataModelMesh") then
			continue
		end

		entry:Destroy()
	end

	v_5 = Transparency.Color

	if v_5.R * 0.3 + v_5.G * 0.59 + v_5.B * 0.11 > 0.5 then
		local color = Color3.new(0, 0, 0)
	else
		local color_2 = Color3.new(1, 1, 1)
	end

	part.Color = v_5
	part.Material = Enum.Material.SmoothPlastic
	part.Reflectance = 0
	part.CastShadow = false
	part.Anchored = true
	part.CanCollide = false
	part.CanQuery = false
	part.CanTouch = false
	return part
end

local function copyScenery() --[[ Line: 127 ]]
	--[[
	Upvalues:
		[1] = Await
		[2] = viewport
		[3] = copyOf
		[4] = RunService
	--]]
	local v_7 = Await.arena()
	local Scenery = Instance.new("Folder")
	Scenery.Name = "Scenery"
	Scenery.Parent = viewport
	local amount_2 = 0

	for index_2, entry_2 in v_7:GetDescendants() do
		if not entry_2:IsA("BasePart") then
			continue
		end

		local flag_4 = copyOf(entry_2)

		if flag_4 then
			flag_4.Parent = Scenery
		end

		amount_2 = amount_2 + 1

		if amount_2 % 150 == 0 then
			RunService.Heartbeat:Wait()
		end
	end
end

local function copyNearby() --[[ Line: 148 ]]
	--[[
	Upvalues:
		[1] = v_u_1
		[2] = viewport
		[3] = copyOf
		[4] = CollectionService
	--]]
	v_u_1:ClearAllChildren()
	local v_8 = workspace.CurrentCamera
	local v_9 = v_8.CFrame.Position + v_8.CFrame.LookVector * 22.5
	v_8 = OverlapParams.new()
	v_8.FilterType = Enum.RaycastFilterType.Exclude
	local flagTable = { viewport }
	local Arena = workspace:FindFirstChild("Arena")

	if Arena then
		table.insert(flagTable, Arena)
	end

	v_8.FilterDescendantsInstances = flagTable
	v_8.MaxParts = 500

	for index_3, entry_3 in workspace:GetPartBoundsInRadius(v_9, 45, v_8) do
		flagTable = copyOf(entry_3)

		if not flagTable then
			continue
		end

		flagTable.Parent = v_u_1
	end

	for index_4, entry_4 in CollectionService:GetTagged("Fighter") do
		for index_5, CanQuery in entry_4:GetDescendants() do
			local flag_5 = CanQuery:IsA("BasePart") and (not CanQuery.CanQuery and copyOf(CanQuery))

			if not flag_5 then
				continue
			end

			flag_5.Parent = v_u_1
		end
	end
end

local param = 0
local flag_6 = false

local function pauseOthers() --[[ Line: 190 ]]
	--[[
	Upvalues:
		[1] = Lighting
		[2] = frameImpact
		[3] = collection
		[4] = localPlayer
		[5] = frameImpact_2
	--]]
	for index_6, entry_5 in { Lighting, workspace.CurrentCamera } do
		for index_7, Enabled in entry_5:GetChildren() do
			if not Enabled:IsA("PostEffect") or (Enabled == frameImpact or not Enabled.Enabled) then
				continue
			end

			Enabled.Enabled = false
			collection[Enabled] = true
		end
	end

	for index_8, Enabled_2 in localPlayer.PlayerGui:GetChildren() do
		if not Enabled_2:IsA("LayerCollector") or (Enabled_2 == frameImpact_2 or not Enabled_2.Enabled) then
			continue
		end

		Enabled_2.Enabled = false
		collection[Enabled_2] = true
	end
end

local function resumeOthers() --[[ Line: 207 ]]
	--[[
	Upvalues:
		[1] = collection
	--]]
	for Parent in collection do
		if not Parent.Parent then
			continue
		end

		Parent.Enabled = true
	end

	table.clear(collection)
end

local function fullScreen(flag_7: boolean) --[[ Line: 216 ]]
	--[[
	Upvalues:
		[1] = frameImpact
		[2] = capturedVar_u_2
		[3] = DayNight
		[4] = Lighting
		[5] = param
		[6] = UIState
		[7] = pauseOthers
		[8] = flag_6
		[9] = collection
	--]]
	local frameImpact_5 = frameImpact

	if flag_7 then
		local value_2 = capturedVar_u_2 or DayNight.impactStops()
		DayNight.setExposureOffset(value_2)
		Lighting.ExposureCompensation = Lighting.ExposureCompensation + (value_2 - param)
		param = value_2
		UIState.ImpactFrame = true
		pauseOthers()
		frameImpact_5.Enabled = true
		flag_6 = true
	else
		frameImpact_5.Enabled = false
		flag_6 = false
		UIState.ImpactFrame = false
		DayNight.setExposureOffset(0)
		Lighting.ExposureCompensation = Lighting.ExposureCompensation - param
		param = 0

		for Parent_2 in collection do
			if not Parent_2.Parent then
				continue
			end

			Parent_2.Enabled = true
		end

		table.clear(collection)
	end
end

local function placeWindow(value_3: number) --[[ Line: 240 ]]
	--[[
	Upvalues:
		[1] = zero
		[2] = Spread
		[3] = viewport
		[4] = camera
	--]]
	local ViewportSize = workspace.CurrentCamera.ViewportSize
	local value_4 = zero.X * (1 - value_3)
	local value_5 = zero.Y * (1 - value_3)
	local value_6 = zero.X + (ViewportSize.X - zero.X) * value_3
	local value_7 = zero.Y + (ViewportSize.Y - zero.Y) * value_3
	Spread.Position = UDim2.fromOffset(value_4, value_5)
	local Spread_2 = Spread
	local v_10 = value_6 - value_4
	value_6 = math.max(v_10, 1)
	v_10 = value_7 - value_5
	Spread_2.Size = UDim2.fromOffset(value_6, (math.max(v_10, 1)))
	viewport.Size = UDim2.fromOffset(ViewportSize.X, ViewportSize.Y)
	viewport.Position = UDim2.fromOffset(-value_4, -value_5)
	camera.CFrame = workspace.CurrentCamera.CFrame
	camera.FieldOfView = workspace.CurrentCamera.FieldOfView
end

local function play(self: vector?, param_2: number?, param_3: number?, flag_8: boolean?) --[[ Line: 258 ]]
	--[[
	Upvalues:
		[1] = frameImpact
		[2] = value
		[3] = GuiService
		[4] = UIState
		[5] = flag
		[6] = flag_6
		[7] = DayNight
		[8] = Lighting
		[9] = param
		[10] = collection
		[11] = amount
		[12] = capturedVar_u_2
		[13] = zero
		[14] = pauseOthers
	--]]
	local value_8 = os.clock()

	if frameImpact ~= nil and value_8 - value >= 0.35 then
		local function v_11() --[[ Line: 92 ]]
			--[[
			Upvalues:
				[1] = GuiService
			--]]
			return GuiService.ReducedMotionEnabled
		end

		local flag_9, v_12 = pcall(v_11)

		if flag_9 then
			flag_9 = v_12 == true
		end

		if not flag_9 and (UIState.Settings.ImpactFrames or flag_8) then
			if flag then
				frameImpact.Enabled = false
				flag_6 = false
				UIState.ImpactFrame = false
				DayNight.setExposureOffset(0)
				Lighting.ExposureCompensation = Lighting.ExposureCompensation - param
				param = 0

				for Parent_3 in collection do
					if not Parent_3.Parent then
						continue
					end

					Parent_3.Enabled = true
				end

				table.clear(collection)
			end

			value = value_8
			local param_4 = param_2 or 1
			flag = true
			local v_13 = workspace.CurrentCamera.ViewportSize / 2

			if self then
				local X, v_14 = v_1:WorldToViewportPoint(self)

				if v_14 then
					local vector2 = Vector2.new(X.X, X.Y)
				end
			end

			local frameImpact_6 = frameImpact
			local param_5 = param_3 or DayNight.impactStops()
			DayNight.setExposureOffset(param_5)
			Lighting.ExposureCompensation = Lighting.ExposureCompensation + (param_5 - param)
			param = param_5
			UIState.ImpactFrame = true
			pauseOthers()
			frameImpact_6.Enabled = true
			flag_6 = true
			return
		end
	end
end
playTable.play = play

local function update(value_9: number) --[[ Line: 291 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = value
		[3] = amount
		[4] = flag_2
		[5] = Spread
		[6] = v_u_1
		[7] = frameImpact
		[8] = flag_6
		[9] = UIState
		[10] = DayNight
		[11] = Lighting
		[12] = param
		[13] = collection
		[14] = capturedVar_u_2
		[15] = pauseOthers
		[16] = placeWindow
	--]]
	if flag then
		local flag_10 = os.clock() - value + value_9 / 2
		local value_10

		if amount * 0.125 <= flag_10 then
			flag = false
			flag_2 = false
			Spread.Visible = false
			v_u_1:ClearAllChildren()
			frameImpact.Enabled = false
			flag_6 = false
			UIState.ImpactFrame = false
			DayNight.setExposureOffset(0)
			Lighting.ExposureCompensation = Lighting.ExposureCompensation - param
			param = 0

			for Parent_4 in collection do
				if not Parent_4.Parent then
					continue
				end

				Parent_4.Enabled = true
			end

			table.clear(collection)
			return
		elseif flag_2 and amount * 0 <= flag_10 then
			flag_2 = false
			Spread.Visible = false
			flag_10 = frameImpact
			value_10 = capturedVar_u_2 or DayNight.impactStops()
			DayNight.setExposureOffset(value_10)
			Lighting.ExposureCompensation = Lighting.ExposureCompensation + (value_10 - param)
			param = value_10
			UIState.ImpactFrame = true
			pauseOthers()
			flag_10.Enabled = true
			flag_6 = true
			return
		elseif flag_2 then
			flag_10 = (os.clock() - value) / (amount * 0)
			placeWindow(1 - (1 - math.clamp(flag_10, 0, 1)) ^ 2)
		elseif flag_6 then
			pauseOthers()
		end
	else
		return
	end
end

local function start() --[[ Line: 313 ]]
	--[[
	Upvalues:
		[1] = Lighting
		[2] = frameImpact
		[3] = Spread
		[4] = viewport
		[5] = camera
		[6] = v_u_1
		[7] = localPlayer
		[8] = frameImpact_2
		[9] = RunService
		[10] = update
		[11] = value
		[12] = playTable
		[13] = DayNight
	--]]
	local frameImpact_3 = Instance.new("ColorCorrectionEffect")
	frameImpact_3.Name = "ImpactFrame"
	frameImpact_3.Saturation = -1
	frameImpact_3.Contrast = -1000
	frameImpact_3.Enabled = false
	frameImpact_3.Parent = Lighting
	frameImpact = frameImpact_3
	local frameImpact_4 = Instance.new("ScreenGui")
	frameImpact_4.Name = "ImpactFrame"
	frameImpact_4.IgnoreGuiInset = true
	frameImpact_4.ScreenInsets = Enum.ScreenInsets.None
	frameImpact_4.ClipToDeviceSafeArea = false
	frameImpact_4.ResetOnSpawn = false
	frameImpact_4.DisplayOrder = -2
	Spread = Instance.new("Frame")
	Spread.Name = "Spread"
	Spread.BackgroundTransparency = 1
	Spread.ClipsDescendants = true
	Spread.Visible = false
	viewport = Instance.new("ViewportFrame")
	viewport.BorderSizePixel = 0
	viewport.Ambient = Color3.new(1, 1, 1)
	viewport.LightColor = Color3.new(0, 0, 0)
	camera = Instance.new("Camera")
	camera.Parent = viewport
	viewport.CurrentCamera = camera
	v_u_1 = Instance.new("Folder")
	v_u_1.Name = "Near"
	v_u_1.Parent = viewport
	viewport.Parent = Spread
	Spread.Parent = frameImpact_4
	frameImpact_4.Parent = localPlayer:WaitForChild("PlayerGui")
	frameImpact_2 = frameImpact_4
	RunService:BindToRenderStep("ImpactFrame", Enum.RenderPriority.Last.Value, update)

	if RunService:IsStudio() then
		local StudioImpactInput = Instance.new("BindableFunction")
		StudioImpactInput.Name = "StudioImpactInput"

		local function OnInvoke(self_2: vector?, param_6: number?, param_7: number?) --[[ Line: 362 ]]
			--[[
			Upvalues:
				[1] = value
				[2] = playTable
				[3] = DayNight
			--]]
			value = (-1 / 0)
			playTable.play(self_2, param_6, param_7, true)
			return DayNight.impactStops()
		end
		StudioImpactInput.OnInvoke = OnInvoke

		StudioImpactInput.Parent = game:GetService("ReplicatedStorage")
	end
end
playTable.start = start

return playTable
