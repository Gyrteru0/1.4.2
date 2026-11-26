-- [[ game.StarterPlayer.StarterPlayerScripts.Client.FurnaceFire ]]
-- Decompiled with x2125.xyz
local LiveFire = require(script.Parent.LiveFire)
local Weather = require(script.Parent.Weather)
local entry = { Color3.fromRGB(140, 16, 5), Color3.fromRGB(225, 34, 8), Color3.fromRGB(255, 52, 14) }
local entryTable = { 0.3, 0.12, 0.05 }
local color = Color3.fromRGB(255, 76, 18)
local capturedVar_u_1 = { 0, 0.43, 0.81 }
local color_2 = Color3.fromRGB(220, 48, 12)
local color_3 = Color3.fromRGB(100, 12, 4)
local color_4 = Color3.fromRGB(30, 14, 11)
local colorSequence = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 118, 46)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(215, 44, 12)), ColorSequenceKeypoint.new(1, Color3.fromRGB(90, 12, 6)) })
local noise = math.noise
local capturedVar_u_2 = {}
capturedVar_u_2.__index = capturedVar_u_2

local function invisiblePart(param: string, size: vector, cframe: userdata, param_2: userdata) --[[ Line: 159 ]]
	local part = Instance.new("Part")
	part.Name = param
	part.Size = size
	part.CFrame = cframe
	part.Transparency = 1
	part.Anchored = true
	part.CanCollide = false
	part.CanQuery = false
	part.CanTouch = false
	part.CastShadow = false
	part.Parent = param_2
	return part
end

local function panel(Contents, X: vector, cframe_2: userdata, param_3: userdata, value: number, value_2: number, value_3: number, param_4: userdata) --[[ Line: 176 ]]
	--[[
	Upvalues:
		[1] = color
	--]]
	local v_3 = Vector3.new(X.X, X.Y, 0.02)
	local FlamePanel = Instance.new("Part")
	FlamePanel.Name = "FlamePanel"
	FlamePanel.Size = v_3
	FlamePanel.CFrame = cframe_2
	FlamePanel.Transparency = 1
	FlamePanel.Anchored = true
	FlamePanel.CanCollide = false
	FlamePanel.CanQuery = false
	FlamePanel.CanTouch = false
	FlamePanel.CastShadow = false
	FlamePanel.Parent = param_4
	v_3 = Instance.new("SurfaceGui")
	v_3.Face = Enum.NormalId.Front
	v_3.LightInfluence = 0
	v_3.Brightness = 1.5
	v_3.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
	v_3.PixelsPerStud = 40
	v_3.ClipsDescendants = true
	v_3.Parent = FlamePanel
	local v_4 = {}

	if Contents == nil then
		return v_4
	end

	local v_5 = X.Y * Contents.Size.X / Contents.Size.Y / X.X
	local v_6 = math.min(1, v_5)

	for index = 1, value_2 do
		local entryState = {}

		for index_2, entry_2 in { param_3, color } do
			local v_9 = Instance.new("ImageLabel")
			v_9.BackgroundTransparency = 1
			v_9.AnchorPoint = Vector2.new(0.5, 1)
			v_9.Position = UDim2.fromScale((index - 0.5) / value_2, 1)
			v_9.Size = UDim2.fromScale(v_6, 1)
			v_9.ImageContent = Contents.Contents[(value_3 + index) % #Contents.Contents + 1]
			v_9.ImageColor3 = entry_2
			local param_5

			if index_2 == 1 then
				param_5 = value
			else
				local v_8 = value + 0.15
				param_5 = math.min(1, v_8)
			end

			v_9.ImageTransparency = param_5
			v_9.ZIndex = index_2

			if (value_3 + index) % 2 == 0 then
				v_9.ImageRectOffset = Vector2.new(Contents.Size.X, 0)
				v_9.ImageRectSize = Vector2.new(-Contents.Size.X, Contents.Size.Y)
			end

			v_9.Parent = v_3
			entryState[index_2] = v_9
		end

		local v_9 = {
			["rbxasset://textures/particles/fire_main.dds"] = nil,
			["Texture"] = nil,
			["EmissionDirection"] = nil,
			["ColorSequence"] = nil,
			["Label"] = entryState[1],
			["Core"] = entryState[2],
			["Width"] = v_6,
			["Seed"] = index * 3.7 + value_3 * 1.3
		}
		table.insert(v_4, v_9)
	end

	return v_4
end

local function particleFlame(delta: userdata, param_6: userdata) --[[ Line: 222 ]]
	local v_10 = delta.CFrame * CFrame.lookAt(Vector3.new(0, 0.25, -0.45), Vector3.new(0, 1.25, -2.15))
	local v_11 = Instance.new("Part")
	v_11.Name = "Flame"
	v_11.Size = Vector3.new(0.1, 0.1, 0.1)
	v_11.CFrame = v_10
	v_11.Transparency = 1
	v_11.Anchored = true
	v_11.CanCollide = false
	v_11.CanQuery = false
	v_11.CanTouch = false
	v_11.CastShadow = false
	v_11.Parent = param_6
	v_10 = Instance.new("Attachment")
	v_10.Name = "FlameAt"
	v_10.Parent = v_11
	v_11 = Instance.new("ParticleEmitter")
	v_11.Texture = "rbxasset://textures/particles/fire_main.dds"
	v_11.EmissionDirection = Enum.NormalId.Front
	v_11.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 236, 180)), ColorSequenceKeypoint.new(0.4, Color3.fromRGB(255, 130, 40)), ColorSequenceKeypoint.new(1, Color3.fromRGB(150, 24, 12)) })
	v_11.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.6), NumberSequenceKeypoint.new(0.5, 1.5), NumberSequenceKeypoint.new(1, 0.3) })
	v_11.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.1), NumberSequenceKeypoint.new(0.7, 0.5), NumberSequenceKeypoint.new(1, 1) })
	v_11.LightEmission = 1
	v_11.LightInfluence = 0
	v_11.Lifetime = NumberRange.new(0.35, 0.8)
	v_11.Speed = NumberRange.new(2, 5)
	v_11.SpreadAngle = Vector2.new(28, 28)
	v_11.Acceleration = Vector3.new(0, 7, 0)
	v_11.RotSpeed = NumberRange.new(-90, 90)
	v_11.Rotation = NumberRange.new(0, 360)
	v_11.Rate = 0
	v_11.Parent = v_10
	return v_11, v_10
end

local function new(self: userdata, Glow: userdata, param_7) --[[ Line: 258 ]]
	--[[
	Upvalues:
		[1] = LiveFire
		[2] = capturedVar_u_1
		[3] = entry
		[4] = panel
		[5] = entryTable
		[6] = colorSequence
		[7] = particleFlame
		[8] = capturedVar_u_2
	--]]
	local ParticleFlame = param_7 or {}
	local Flames = self:FindFirstChild("Flames")

	if not (Flames and Flames:IsA("BasePart")) then
		return nil
	end

	local FurnaceFire = Instance.new("Folder")
	FurnaceFire.Name = "FurnaceFire"
	local amount

	if ParticleFlame.FlamePanels then
		local v_12 = math.floor(ParticleFlame.FlamePanels)
		amount = math.clamp(v_12, 0, 3)
	else
		amount = 3
	end

	local liveFire

	if ParticleFlame.Flames == false or amount <= 0 then
		liveFire = nil
	else
		liveFire = LiveFire.new(capturedVar_u_1)
	end

	local v_13 = {}
	local size_2 = Flames.Size

	for index_3 = 1, not liveFire and 0 or amount do
		local value_4 = size_2.Z / 2 - (index_3 - 0.5) / 3 * size_2.Z
		local v_14 = #entry
		local v_15 = entry[math.min(index_3, v_14)]
		local v_16 = Flames.CFrame * CFrame.new(0, 0, value_4)
		local v_17 = #entryTable
		v_13[index_3] = panel(liveFire, size_2, v_16, v_15, entryTable[math.min(index_3, v_17)], 3, index_3, FurnaceFire)
	end

	local Lick = self:FindFirstChild("Lick")
	local v_18 = size_2.Magnitude / 2
	local v_19

	if liveFire and (ParticleFlame.FlamePanels == nil and (Lick and Lick:IsA("BasePart"))) then
		v_19 = panel(liveFire, Lick.Size, Lick.CFrame, entry[#entry], 0, 2, 7, FurnaceFire)
		local v_20 = (Lick.Position - Flames.Position).Magnitude + Lick.Size.Magnitude / 2
		v_18 = math.max(v_18, v_20)
	else
		v_19 = {}
	end

	local capturedVar_u_21 = {}
	local amount_2 = 0

	local function add(param_8: userdata, param_9: number) --[[ Line: 291 ]]
		--[[
		Upvalues:
			[1] = amount_2
			[2] = capturedVar_u_21
		--]]
		amount_2 = amount_2 + 1
		local state_table = {
			["Instance"] = nil,
			["new"] = nil,
			["Part"] = nil,
			["Part"] = param_8,
			["Glow"] = param_9,
			["Seed"] = amount_2 * 7.31
		}
		table.insert(capturedVar_u_21, state_table)
	end

	local v_22 = tonumber(Glow:GetAttribute("Glow")) or 0.9
	amount_2 = amount_2 + 1
	local stateTableState = {
		["UDim2"] = nil,
		["min"] = nil,
		["fromScale"] = nil,
		["Part"] = Glow,
		["Glow"] = v_22,
		["Seed"] = amount_2 * 7.31
	}
	table.insert(capturedVar_u_21, stateTableState)

	for index_4, entry_3 in self:GetDescendants() do
		local Glow_2 = entry_3:GetAttribute("Glow")

		if not entry_3:IsA("BasePart") or type(Glow_2) ~= "number" then
			continue
		end

		amount_2 = amount_2 + 1
		local stateTableData = {
			["UDim2"] = nil,
			["min"] = nil,
			["fromScale"] = nil,
			["Part"] = entry_3,
			["Glow"] = Glow_2,
			["Seed"] = amount_2 * 7.31
		}
		table.insert(capturedVar_u_21, stateTableData)
	end

	local v_23 = {}
	local LightScale = ParticleFlame.LightScale or 1
	local PointLight = Glow:FindFirstChildOfClass("PointLight")

	if PointLight then
		local stateTableTable = {
			["table"] = nil,
			["insert"] = nil,
			["Light"] = PointLight,
			["Base"] = PointLight.Brightness * LightScale
		}
		table.insert(v_23, stateTableTable)
	end

	local v_24 = self:FindFirstChild("MouthGlow")

	if v_24 then
		v_24 = v_24:FindFirstChildOfClass("PointLight")
	end

	if v_24 then
		local state_table_2 = {
			["table"] = nil,
			["insert"] = nil,
			["Light"] = v_24,
			["Base"] = v_24.Brightness * LightScale
		}
		table.insert(v_23, state_table_2)
	end

	local v_25 = size_2.X * 0.8
	local vector3 = Vector3.new(v_25, 0.1, 0.4)
	local v_26 = Flames.CFrame * CFrame.new(0, -size_2.Y / 2 + 0.15, -size_2.Z / 2 + 0.25)
	local Embers = Instance.new("Part")
	Embers.Name = "Embers"
	Embers.Size = vector3
	Embers.CFrame = v_26
	Embers.Transparency = 1
	Embers.Anchored = true
	Embers.CanCollide = false
	Embers.CanQuery = false
	Embers.CanTouch = false
	Embers.CastShadow = false
	Embers.Parent = FurnaceFire
	local ParticleEmitter = Instance.new("ParticleEmitter")
	ParticleEmitter.Texture = "rbxasset://textures/particles/fire_sparks_main.dds"
	ParticleEmitter.EmissionDirection = Enum.NormalId.Top
	ParticleEmitter.Color = colorSequence
	ParticleEmitter.LightEmission = 1
	ParticleEmitter.LightInfluence = 0
	ParticleEmitter.Brightness = 3
	ParticleEmitter.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.07), NumberSequenceKeypoint.new(0.6, 0.05), NumberSequenceKeypoint.new(1, 0) })
	ParticleEmitter.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.7, 0.25), NumberSequenceKeypoint.new(1, 1) })
	ParticleEmitter.Lifetime = NumberRange.new(1.1, 2.3)
	ParticleEmitter.Speed = NumberRange.new(0.6, 1.7)
	ParticleEmitter.SpreadAngle = Vector2.new(30, 30)
	ParticleEmitter.Acceleration = Flames.CFrame.LookVector * 1.3 + Vector3.new(0, 0.9, 0)
	ParticleEmitter.Drag = 0.6
	ParticleEmitter.Rotation = NumberRange.new(0, 360)
	ParticleEmitter.RotSpeed = NumberRange.new(-120, 120)
	ParticleEmitter.Rate = 0
	ParticleEmitter.Enabled = ParticleFlame.Embers ~= false
	ParticleEmitter.Parent = Embers
	local v_27, v_28

	if ParticleFlame.ParticleFlame then
		v_27, v_28 = particleFlame(Glow, FurnaceFire)
	else
		v_27 = nil
		v_28 = nil
	end

	local SmokeVent = self:FindFirstChild("SmokeVent")
	local ParticleEmitter_2

	if ParticleFlame.Smoke == false or not (SmokeVent and SmokeVent:IsA("BasePart")) then
		ParticleEmitter_2 = nil
	else
		local Smoke = Instance.new("Part")
		Smoke.Name = "Smoke"
		Smoke.Size = SmokeVent.Size
		Smoke.CFrame = SmokeVent.CFrame
		Smoke.Transparency = 1
		Smoke.Anchored = true
		Smoke.CanCollide = false
		Smoke.CanQuery = false
		Smoke.CanTouch = false
		Smoke.CastShadow = false
		Smoke.Parent = FurnaceFire
		ParticleEmitter_2 = Instance.new("ParticleEmitter")
		ParticleEmitter_2.Texture = "rbxasset://textures/particles/smoke_main.dds"
		ParticleEmitter_2.EmissionDirection = Enum.NormalId.Top
		ParticleEmitter_2.Color = ColorSequence.new(Color3.fromRGB(160, 158, 160), Color3.fromRGB(130, 128, 132))
		ParticleEmitter_2.Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 1),
			NumberSequenceKeypoint.new(0.1, 0.6),
			NumberSequenceKeypoint.new(0.6, 0.78),
			NumberSequenceKeypoint.new(1, 1)
		})
		ParticleEmitter_2.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.8), NumberSequenceKeypoint.new(1, 5) })
		ParticleEmitter_2.Lifetime = NumberRange.new(6, 9)
		ParticleEmitter_2.Speed = NumberRange.new(0.8, 1.4)
		ParticleEmitter_2.SpreadAngle = Vector2.new(10, 10)
		ParticleEmitter_2.Drag = 0.3
		ParticleEmitter_2.Rotation = NumberRange.new(0, 360)
		ParticleEmitter_2.RotSpeed = NumberRange.new(-15, 15)
		ParticleEmitter_2.Rate = 0
		ParticleEmitter_2.Parent = Smoke
	end

	FurnaceFire.Parent = ParticleFlame.Parent or workspace
	local Level = ParticleFlame.Level or 1
	local v_29 = math.clamp(Level, 0, 1)
	local state_table_3 = {
		["Transparency"] = nil,
		["Heat"] = nil,
		nil,
		["CoalClock"] = nil,
		["Awake"] = nil,
		["HasEmbers"] = nil,
		["setmetatable"] = nil,
		["update"] = nil,
		["Color"] = nil,
		["Smoke"] = nil,
		["ParticleFlame"] = nil,
		["abs"] = nil,
		["Puff"] = nil,
		["setLevel"] = nil,
		["LightScale"] = 0,
		["ignite"] = 0,
		["round"] = 0,
		["puff"] = 0,
		["PointToObjectSpace"] = (1 / 0),
		["FieldOfView"] = true,
		["tan"] = nil,
		["Folder"] = FurnaceFire,
		["Fire"] = liveFire,
		["Flames"] = Flames,
		["Reach"] = v_18,
		["Panels"] = v_13,
		["Licks"] = v_19,
		["Coals"] = capturedVar_u_21,
		["Lights"] = v_23,
		["Embers"] = ParticleEmitter,
		["Smoke"] = ParticleEmitter_2,
		["ParticleFlame"] = v_27,
		["FlameAt"] = v_28,
		["Level"] = v_29,
		["Target"] = v_29,
		["HasEmbers"] = ParticleFlame.Embers ~= false
	}
	local v_30 = setmetatable(state_table_3, capturedVar_u_2)
	v_30:update(0)
	return v_30
end
capturedVar_u_2.new = new

local function setLevel(self_2, param_10: number, value_5: number?) --[[ Line: 412 ]]
	self_2.Target = math.clamp(param_10, 0, 1)

	if value_5 and value_5 > 0 then
		local value_6 = self_2.Target - self_2.Level
		self_2.Speed = math.abs(value_6) / value_5
	else
		self_2.Level = self_2.Target
		self_2.Speed = 0
	end
end
capturedVar_u_2.setLevel = setLevel

local function ignite(self_3) --[[ Line: 423 ]]
	self_3:setLevel(1, 0.3)
	self_3.Flare = 1

	if self_3.HasEmbers then
		self_3.Embers:Emit(26)
	end

	local ParticleFlame_2 = self_3.ParticleFlame

	if ParticleFlame_2 then
		ParticleFlame_2:Emit(60)
		ParticleFlame_2.Rate = 45
	end
end
capturedVar_u_2.ignite = ignite

local function puff(self_4, param_11: number?) --[[ Line: 438 ]]
	local param_12 = param_11 or 1
	local v_31 = self_4.Flare + 0.45 * param_12
	self_4.Flare = math.min(1, v_31)
	v_31 = self_4.Puff + 0.6 * param_12
	self_4.Puff = math.min(1, v_31)
	local ParticleFlame_3

	if self_4.HasEmbers then
		local Embers_2 = self_4.Embers
		ParticleFlame_3 = 5 * param_12
		Embers_2:Emit((math.round(ParticleFlame_3)))
	end

	if self_4.ParticleFlame then
		ParticleFlame_3 = self_4.ParticleFlame
		v_31 = 22 * param_12
		ParticleFlame_3:Emit((math.round(v_31)))
	end
end
capturedVar_u_2.puff = puff

local function inView(camera: userdata, param_13: vector, flag: number) --[[ Line: 453 ]]
	local X_2 = camera.CFrame:PointToObjectSpace(param_13)

	if X_2.Magnitude <= flag then
		return true
	end

	local value_7 = -X_2.Z

	if value_7 < -flag then
		return false
	end

	local ViewportSize = camera.ViewportSize
	local value_8 = math.rad(camera.FieldOfView) / 2
	local value_9 = math.tan(value_8)
	value_8 = value_9 * ViewportSize.X
	local value_10 = value_8 / math.max(ViewportSize.Y, 1)
	value_8 = math.abs(X_2.X) - value_10 * value_7
	local value_11 = 1 + value_10 * value_10

	if flag < value_8 / math.sqrt(value_11) then
		return false
	end

	local Y = X_2.Y
	X_2 = math.abs(Y) - value_9 * value_7
	local value_12 = value_9 * value_9 + 1
	return X_2 / math.sqrt(value_12) <= flag
end

local function update(self_5, value_13: number, param_14: number?) --[[ Line: 472 ]]
	--[[
	Upvalues:
		[1] = inView
		[2] = noise
		[3] = color_4
		[4] = color_3
		[5] = color_2
		[6] = Weather
	--]]
	self_5.Heat = math.clamp(param_14 or 0, 0, 1)
	local v_32, flag_2

	if self_5.Level ~= self_5.Target then
		v_32 = self_5.Speed <= 0 and 1 or self_5.Speed * value_13

		if self_5.Level < self_5.Target then
			local Unit = self_5.Level + v_32
			local v_35 = math.min(self_5.Target, Unit)
		else
			flag_2 = self_5.Level - v_32
			local v_35 = math.max(self_5.Target, flag_2)
		end

		self_5.Level = v_35
	end

	local v_35 = self_5.Flare - value_13 * 0.9
	self_5.Flare = math.max(0, v_35)
	v_35 = self_5.Puff - value_13 * 0.9
	self_5.Puff = math.max(0, v_35)
	local Unit = self_5.Flames.Position - workspace.CurrentCamera.CFrame.Position

	if Unit.Magnitude < 90 then
		flag_2 = v_1.CFrame.LookVector:Dot(Unit.Unit) > -0.3
	else
		flag_2 = false
	end

	if flag_2 ~= self_5.Awake then
		self_5.Awake = flag_2
		local Embers_3 = self_5.Embers

		if flag_2 then
			v_32 = self_5.HasEmbers
		else
			v_32 = flag_2
		end

		Embers_3.Enabled = v_32

		if self_5.ParticleFlame then
			self_5.ParticleFlame.Enabled = flag_2
		end

		if self_5.Smoke then
			self_5.Smoke.Enabled = flag_2
		end
	end

	if flag_2 then
		flag_2 = os.clock()
		local Level_2 = self_5.Level
		v_32 = self_5.Flare
		local Fire = self_5.Fire
		local value_16

		if Fire and inView(v_1, self_5.Flames.Position, self_5.Reach) then
			Fire:step(value_13, 1 + 0.6 * v_2 + 0.8 * v_32)
			local value_14 = Level_2 * (1 + 0.25 * v_2 + 0.35 * v_32)
			local value_15 = math.clamp(value_14, 0, 1.25)

			for index_5, collection in self_5.Panels do
				for index_6, collection_2 in collection do
					value_14 = value_15 * (0.8 + 0.2 * noise(flag_2 * 0.7, collection_2.Seed, index_5))
					collection_2.Label.Size = UDim2.fromScale(collection_2.Width, value_14)
					collection_2.Core.Size = UDim2.fromScale(collection_2.Width * 0.62, value_14 * 0.62)
					collection_2.Label.Visible = value_14 > 0.03
					collection_2.Core.Visible = value_14 > 0.03
				end
			end

			for index_7, Label in self_5.Licks do
				value_14 = v_32 * 1.15 + 0.15 * v_2 * Level_2
				value_15 = math.clamp(value_14, 0, 1) ^ 0.8
				value_14 = value_15 * (0.85 + 0.15 * noise(flag_2 * 1.1, Label.Seed))
				Label.Label.Size = UDim2.fromScale(Label.Width, value_14)
				Label.Core.Size = UDim2.fromScale(Label.Width * 0.62, value_14 * 0.62)
				local Label_2 = Label.Label
				value_16 = value_15 * 1.6
				Label_2.ImageTransparency = 1 - math.clamp(value_16, 0, 1)
				local Core = Label.Core
				local value_17 = value_15 * 1.4
				Core.ImageTransparency = 1 - math.clamp(value_17, 0, 1)
				Label.Label.Visible = value_15 > 0.03
				Label.Core.Visible = value_15 > 0.03
			end
		end

		local v_36 = self_5.ParticleFlame

		if v_36 then
			local value_18 = (math.max(Level_2, self_5.Target) - 0.3) / 0.7
			v_36.Rate = math.clamp(value_18, 0, 1) * 45 * (1 + 0.6 * v_2 + 1.5 * self_5.Puff)
		end

		local value_19 = 0.84 + 0.2 * noise(flag_2 * 2.3, 0.5) + 0.08 * noise(flag_2 * 11, 4.1)

		for index_8, Light in self_5.Lights do
			Light.Light.Brightness = Light.Base * (Level_2 ^ 0.8 * value_19 + 0.6 * v_2 + 1.2 * v_32)
		end

		self_5.CoalClock = self_5.CoalClock + value_13

		if self_5.CoalClock >= 0.06666666666666667 then
			self_5.CoalClock = 0

			for index_9, Glow_3 in self_5.Coals do
				value_19 = Glow_3.Glow * (Level_2 * (0.72 + 0.4 * noise(flag_2 * 0.45, Glow_3.Seed)) + 0.25 * v_2 + 0.3 * v_32)
				v_36 = Glow_3.Part

				if value_19 < 0.5 then
					value_16 = color_4:Lerp(color_3, math.max(value_19, 0) / 0.5)
				else
					local value_20 = value_19 - 0.5
					value_16 = color_3:Lerp(color_2, math.min(value_20, 0.5) / 0.5)
				end

				v_36.Color = value_16
			end
		end

		self_5.Embers.Rate = (not self_5.HasEmbers or Level_2 <= 0.3) and 0 or 2.5 * Level_2 * (1 + self_5.Heat)

		if self_5.Smoke then
			self_5.Smoke.Rate = 1.2 * Level_2
			local Unit_2 = Weather.wind() * 0.25

			if Unit_2.Magnitude > 3 then
				Unit_2 = Unit_2.Unit * 3
			end

			self_5.Smoke.Acceleration = Unit_2 + Vector3.new(0, 0.15, 0)
		end
	end
end
capturedVar_u_2.update = update

local function destroy(self_6) --[[ Line: 565 ]]
	if self_6.Fire then
		self_6.Fire:destroy()
		self_6.Fire = nil
	end

	self_6.Folder:Destroy()
end
capturedVar_u_2.destroy = destroy

return capturedVar_u_2
