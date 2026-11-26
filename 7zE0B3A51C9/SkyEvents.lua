-- [[ game.StarterPlayer.StarterPlayerScripts.Client.SkyEvents ]]
-- Decompiled with x2125.xyz
local AssetService = game:GetService("AssetService")
local Lighting = game:GetService("Lighting")
local Shared = game:GetService("ReplicatedStorage"):WaitForChild("Shared")
local ArenaLayout = require(Shared.ArenaLayout)
local WeatherPlan = require(Shared.WeatherPlan)
local Blood = require(script.Parent.Blood)
local Weather = require(script.Parent.Weather)
local BloodMoon = ArenaLayout.BloodMoon
local Eclipse = ArenaLayout.Eclipse
local value = ArenaLayout.DayNight.Sky.MoonAngularSize * 0.99
local SunAngularSize = ArenaLayout.DayNight.Sky.SunAngularSize
local collection = {
	"SkyboxBk",
	"SkyboxDn",
	"SkyboxFt",
	"SkyboxLf",
	"SkyboxRt",
	"SkyboxUp"
}
local v_1 = {}
local BloodMoonTint = nil
local EclipseMoon = nil
local capturedVar_u_2 = nil
local capturedVar_u_3 = nil
local capturedVar_u_4 = nil
local capturedVar_u_5 = nil
local EclipseShadow = nil
local WritePixelsBuffer = nil
local flag = nil
local value_2 = nil
local flag_2 = false
local entry = nil
local collectionTable = nil
local flag_3 = false
local flag_4 = false

local function smooth(param: number) --[[ Line: 113 ]]
	local value_3 = math.clamp(param, 0, 1)
	return value_3 * value_3 * (3 - value_3 * 2)
end

local function ball(param_2: string, color: userdata, param_3) --[[ Line: 118 ]]
	--[[
	Upvalues:
		[1] = Blood
	--]]
	local part = Instance.new("Part")
	part.Name = param_2
	part.Shape = Enum.PartType.Ball
	part.Anchored = true
	part.CanCollide = false
	part.CanQuery = false
	part.CanTouch = false
	part.CastShadow = false
	part.Material = param_3
	part.Color = color
	part.Transparency = 1
	part.Size = Vector3.new(1, 1, 1)
	part.Parent = Blood.folder()
	return part
end

local function across(value_4: number, value_5: number) --[[ Line: 136 ]]
	local value_6 = value_5 * 2
	local value_7 = math.rad(value_4) / 2
	return Vector3.new(1, 1, 1) * (value_6 * math.tan(value_7))
end

local function aboveHills(Y: vector) --[[ Line: 141 ]]
	local v_6 = math.clamp(Y.Y, -1, 1)
	local value_8 = math.asin(v_6)
	v_6 = (math.deg(value_8) - 22) / 6
	value_8 = math.clamp(v_6, 0, 1)
	return value_8 * value_8 * (3 - value_8 * 2)
end

local function nightShare(value_9: number) --[[ Line: 147 ]]
	--[[
	Upvalues:
		[1] = BloodMoon
	--]]
	local value_10, value_11

	if value_9 >= 12 then
		value_10 = (value_9 - BloodMoon.From[1]) / (BloodMoon.From[2] - BloodMoon.From[1])
		value_11 = math.clamp(value_10, 0, 1)
		return value_11 * value_11 * (3 - value_11 * 2)
	else
		value_11 = (value_9 - BloodMoon.Until[1]) / (BloodMoon.Until[2] - BloodMoon.Until[1])
		value_10 = math.clamp(value_11, 0, 1)
		return 1 - value_10 * value_10 * (3 - value_10 * 2)
	end
end

local function shares(self: number) --[[ Line: 157 ]]
	--[[
	Upvalues:
		[1] = Weather
		[2] = WeatherPlan
		[3] = BloodMoon
	--]]
	if Weather.isCalm() then
		return 0, 0, nil
	end

	local value_12 = workspace:GetServerTimeNow()
	local Finish = WeatherPlan.bloodMoonAt(value_12)
	local amount

	if Finish then
		local value_13

		if self >= 12 then
			amount = (self - BloodMoon.From[1]) / (BloodMoon.From[2] - BloodMoon.From[1])
			value_13 = math.clamp(amount, 0, 1)
			amount = value_13 * value_13 * (3 - value_13 * 2)
		else
			value_13 = (self - BloodMoon.Until[1]) / (BloodMoon.Until[2] - BloodMoon.Until[1])
			local value_14 = math.clamp(value_13, 0, 1)
			amount = 1 - value_14 * value_14 * (3 - value_14 * 2)
		end

		if Finish.Forced then
			local value_14 = value_12 - Finish.Start
			value_13 = Finish.Finish - value_12
			Finish = math.min(value_14, value_13) / 8
			value_14 = math.clamp(Finish, 0, 1)
			amount = amount * (value_14 * value_14 * (3 - value_14 * 2))
		end
	else
		amount = 0
	end

	local value_14 = WeatherPlan.eclipseAt(value_12)

	if value_14 == nil then
		return amount, 0, nil
	end

	Finish = WeatherPlan.eclipseOffset(value_14, value_12)
	return amount, (1 - math.abs(Finish)) ^ 3, Finish
end
v_1.shares = shares

local function v_u_7(param_4: userdata, param_5: userdata, param_6: number, param_7: number) --[[ Line: 179 ]]
	local HaloAt = Instance.new("Attachment")
	HaloAt.Name = "HaloAt"
	HaloAt.Parent = param_4
	local Halo = Instance.new("ParticleEmitter")
	Halo.Name = "Halo"
	Halo.Texture = "rbxasset://textures/particles/smoke_main.dds"
	Halo.LockedToPart = true
	Halo.Speed = NumberRange.new(0)
	Halo.Lifetime = NumberRange.new(3, 4)
	Halo.Rotation = NumberRange.new(0, 360)
	Halo.RotSpeed = NumberRange.new(-6, 6)
	Halo.Size = NumberSequence.new(param_6)
	Halo.Color = ColorSequence.new(param_5)
	Halo.LightEmission = 1
	Halo.LightInfluence = 0
	Halo.Rate = 0
	Halo.Parent = HaloAt
	return {
		["Y"] = nil,
		["asin"] = nil,
		["deg"] = -1,
		["Emitter"] = Halo,
		["Clear"] = param_7
	}
end

local function showHalo(Emitter, value_15: number) --[[ Line: 202 ]]
	if Emitter == nil then
		return
	else
		local value_16 = value_15 * 20 + 0.5
		local value_17 = math.floor(value_16) / 20

		if value_17 ~= Emitter.Shown then
			Emitter.Shown = value_17
			value_16 = 1 - (1 - Emitter.Clear) * value_17
			Emitter.Emitter.Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 1),
				NumberSequenceKeypoint.new(0.3, value_16),
				NumberSequenceKeypoint.new(0.7, value_16),
				NumberSequenceKeypoint.new(1, 1)
			})
			Emitter.Emitter.Rate = value_17 > 0 and 3 or 0

			if value_17 <= 0 then
				Emitter.Emitter:Clear()
			end
		end
	end
end

local function makeShadow() --[[ Line: 225 ]]
	--[[
	Upvalues:
		[1] = EclipseShadow
		[2] = flag_2
		[3] = AssetService
		[4] = Blood
		[5] = WritePixelsBuffer
		[6] = flag
	--]]
	if EclipseShadow or flag_2 then
		return EclipseShadow
	end

	local function v_8() --[[ Line: 229 ]]
		--[[
		Upvalues:
			[1] = AssetService
		--]]
		return AssetService:CreateEditableImage({
			nil,
			["Size"] = Vector2.new(128, 128)
		})
	end

	local flag_5, WritePixelsBuffer_3 = pcall(v_8)

	if not flag_5 or WritePixelsBuffer_3 == nil then
		flag_2 = true
		return nil
	end

	local flag_6 = buffer.create(65536)
	local WritePixelsBuffer_2 = WritePixelsBuffer_3.WritePixelsBuffer
	local zero = Vector2.zero
	local vector2 = Vector2.new(128, 128)

	if not pcall(WritePixelsBuffer_2, WritePixelsBuffer_3, zero, vector2, flag_6) then
		WritePixelsBuffer_3:Destroy()
		flag_2 = true
		return nil
	end

	local EclipseShadow_2 = Instance.new("Part")
	EclipseShadow_2.Name = "EclipseShadow"
	EclipseShadow_2.Anchored = true
	EclipseShadow_2.CanCollide = false
	EclipseShadow_2.CanQuery = false
	EclipseShadow_2.CanTouch = false
	EclipseShadow_2.CastShadow = false
	EclipseShadow_2.Transparency = 1
	EclipseShadow_2.Size = Vector3.new(1, 1, 0.05)
	EclipseShadow_2.CFrame = CFrame.new(0, -500, 0)
	local gui = Instance.new("SurfaceGui")
	gui.Face = Enum.NormalId.Front
	gui.LightInfluence = 0
	gui.CanvasSize = Vector2.new(128, 128)
	gui.Parent = EclipseShadow_2
	local ilabel = Instance.new("ImageLabel")
	ilabel.BackgroundTransparency = 1
	ilabel.Size = UDim2.fromScale(1, 1)
	ilabel.ScaleType = Enum.ScaleType.Stretch
	ilabel.ImageContent = Content.fromObject(WritePixelsBuffer_3)
	ilabel.Parent = gui
	EclipseShadow_2.Parent = Blood.folder()
	WritePixelsBuffer = WritePixelsBuffer_3
	flag = flag_6
	EclipseShadow = EclipseShadow_2
	return EclipseShadow_2
end

local function drawShadow(X: userdata, value_18: number) --[[ Line: 274 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = WritePixelsBuffer
	--]]
	for index = 0, 127 do
		local value_19 = (64 - (index + 0.5)) / 64

		for index_2 = 0, 127 do
			local value_20 = (index_2 + 0.5 - 64) / 64
			local value_21 = value_20 * value_20 + value_19 * value_19
			local value_22 = (1 - math.sqrt(value_21)) / 0.015625 + 0.5
			value_21 = math.clamp(value_22, 0, 1)

			if value_21 > 0 then
				value_22 = value_20 - X.X
				value_20 = value_19 - X.Y
				local amount_2 = value_22 * value_22 + value_20 * value_20
				value_22 = (value_18 - math.sqrt(amount_2)) / 0.015625 + 0.5
				amount_2 = value_21 * math.clamp(value_22, 0, 1)
			else
				local amount_2 = 0
			end

			value_22 = (index * 128 + index_2) * 4 + 3
			value_21 = amount_2 * 255 + 0.5
			local amount_2 = math.floor(value_21)
			buffer.writeu8(v_2, value_22, amount_2)
		end
	end

	WritePixelsBuffer:WritePixelsBuffer(Vector2.zero, Vector2.new(128, 128), flag)
end

local function blackSky(flag_7: boolean) --[[ Line: 295 ]]
	--[[
	Upvalues:
		[1] = Lighting
		[2] = entry
		[3] = collection
	--]]
	local Sky = Lighting:FindFirstChildOfClass("Sky")

	if Sky == nil or flag_7 == (entry ~= nil) then
		return
	elseif flag_7 then
		local v_10 = {}

		for index_3, collection_2 in collection do
			v_10[index_3] = Sky[collection_2]
			Sky[collection_2] = "rbxasset://textures/blackBkg_square.png"
		end

		entry = v_10
	else
		for index_4, collection_3 in collection do
			Sky[collection_3] = entry[index_4]
		end

		entry = nil
	end
end

local function horizonRing(value_23: number, X_2: vector) --[[ Line: 318 ]]
	--[[
	Upvalues:
		[1] = flag_3
		[2] = collectionTable
		[3] = Eclipse
		[4] = Blood
	--]]
	if value_23 <= 0 then
		if flag_3 and collectionTable then
			flag_3 = false

			for index_5, collection_4 in collectionTable do
				collection_4.Part.CFrame = CFrame.new(0, -500, 0)
			end
		end
	else
		local value_24 = math.rad(Eclipse.HorizonRise)
		local value_25 = Eclipse.HorizonDistance * math.tan(value_24) + 60
		local v_11, EclipseHorizon, v_12, frame

		if collectionTable == nil then
			local v_13 = {}
			v_11 = 2 * v_3 * 0.13165249758739583 * 1.005

			for index_6 = 1, 24 do
				EclipseHorizon = Instance.new("Part")
				EclipseHorizon.Name = "EclipseHorizon"
				EclipseHorizon.Anchored = true
				EclipseHorizon.CanCollide = false
				EclipseHorizon.CanQuery = false
				EclipseHorizon.CanTouch = false
				EclipseHorizon.CastShadow = false
				EclipseHorizon.Transparency = 1
				EclipseHorizon.Size = Vector3.new(v_11, value_25, 1)
				EclipseHorizon.CFrame = CFrame.new(0, -500, 0)
				v_12 = Instance.new("SurfaceGui")
				v_12.Face = Enum.NormalId.Front
				v_12.LightInfluence = 0
				v_12.Brightness = 6
				v_12.CanvasSize = Vector2.new(64, 256)
				v_12.Parent = EclipseHorizon
				frame = Instance.new("Frame")
				frame.Size = UDim2.fromScale(1, 1)
				frame.BorderSizePixel = 0
				frame.BackgroundColor3 = Eclipse.HorizonGlow
				frame.Parent = v_12
				v_12 = Instance.new("UIGradient")
				v_12.Rotation = 90
				v_12.Transparency = NumberSequence.new({
					NumberSequenceKeypoint.new(0, 1),
					NumberSequenceKeypoint.new(0.4, 0.9),
					NumberSequenceKeypoint.new(0.75, 0.35),
					NumberSequenceKeypoint.new(1, 0.05)
				})
				v_12.Parent = frame
				EclipseHorizon.Parent = Blood.folder()
				local state_table = {
					nil,
					["NumberSequence"] = nil,
					["ColorSequence"] = nil,
					["Part"] = EclipseHorizon,
					["Glow"] = frame,
					["Angle"] = (index_6 - 0.5) / 24 * math.pi * 2
				}
				table.insert(v_13, state_table)
			end

			collectionTable = v_13
		end

		flag_3 = true

		for index_7, collection_5 in collectionTable do
			v_12 = math.cos(collection_5.Angle)
			v_11 = math.sin(collection_5.Angle)
			local vector3 = Vector3.new(v_12, 0, v_11)
			frame = Vector3.new(X_2.X, 0, X_2.Z) + vector3 * v_3
			local value_26 = value_25 / 2 - 60
			local Y_2 = frame + Vector3.new(0, value_26, 0)
			local part_2 = collection_5.Part
			part_2.CFrame = CFrame.lookAt(Y_2, (Vector3.new(X_2.X, Y_2.Y, X_2.Z)))
			collection_5.Glow.BackgroundTransparency = 1 - value_23
		end
	end
end

local function draw(self_2: number, value_27: number?, param_8: number?) --[[ Line: 380 ]]
	--[[
	Upvalues:
		[1] = BloodMoonTint
		[2] = BloodMoon
		[3] = Blood
		[4] = EclipseMoon
		[5] = capturedVar_u_2
		[6] = Eclipse
		[7] = capturedVar_u_3
		[8] = v_u_7
		[9] = value
		[10] = capturedVar_u_4
		[11] = capturedVar_u_5
		[12] = Lighting
		[13] = showHalo
		[14] = makeShadow
		[15] = SunAngularSize
		[16] = value_2
		[17] = drawShadow
		[18] = EclipseShadow
		[19] = blackSky
		[20] = horizonRing
		[21] = flag_4
	--]]
	local X_4, v_14, v_15, _

	if BloodMoonTint == nil then
		v_15 = Instance.new("Part")
		v_15.Name = "BloodMoonTint"
		v_15.Shape = Enum.PartType.Ball
		v_15.Anchored = true
		v_15.CanCollide = false
		v_15.CanQuery = false
		v_15.CanTouch = false
		v_15.CastShadow = false
		v_15.Material = Enum.Material.Neon
		v_15.Color = BloodMoon.Tint
		v_15.Transparency = 1
		v_15.Size = Vector3.new(1, 1, 1)
		v_15.Parent = Blood.folder()
		BloodMoonTint = v_15
		v_15 = Color3.new(0, 0, 0)
		local EclipseMoon_2 = Instance.new("Part")
		EclipseMoon_2.Name = "EclipseMoon"
		EclipseMoon_2.Shape = Enum.PartType.Ball
		EclipseMoon_2.Anchored = true
		EclipseMoon_2.CanCollide = false
		EclipseMoon_2.CanQuery = false
		EclipseMoon_2.CanTouch = false
		EclipseMoon_2.CastShadow = false
		EclipseMoon_2.Material = Enum.Material.Neon
		EclipseMoon_2.Color = v_15
		EclipseMoon_2.Transparency = 1
		EclipseMoon_2.Size = Vector3.new(1, 1, 1)
		EclipseMoon_2.Parent = Blood.folder()
		EclipseMoon = EclipseMoon_2
		local v_16 = Instance.new("Part")
		v_16.Name = "EclipseCorona"
		v_16.Shape = Enum.PartType.Ball
		v_16.Anchored = true
		v_16.CanCollide = false
		v_16.CanQuery = false
		v_16.CanTouch = false
		v_16.CastShadow = false
		v_16.Material = Enum.Material.Neon
		v_16.Color = Eclipse.CoronaColor
		v_16.Transparency = 1
		v_16.Size = Vector3.new(1, 1, 1)
		v_16.Parent = Blood.folder()
		v_u_7, v_16 = v_16, v_u_7 -- parallel
		local camera = math.rad(value) / 2
		capturedVar_u_3 = v_16(BloodMoonTint, BloodMoon.HaloColor, (Vector3.new(1, 1, 1) * (math.tan(camera) * 300)).X * BloodMoon.Halo, BloodMoon.HaloClear)
		local value_28 = math.rad(Eclipse.Size) / 2
		local X_3 = (Vector3.new(1, 1, 1) * (math.tan(value_28) * 312)).X
		capturedVar_u_4 = v_u_7(v_u_7, Eclipse.CoronaColor, X_3 * Eclipse.Corona, Eclipse.CoronaClear)
		capturedVar_u_5 = v_u_7(v_u_7, Eclipse.CoronaColor, X_3 * Eclipse.Halo, Eclipse.HaloClear)
	end

	local camera = workspace.CurrentCamera

	if camera ~= nil then
		local v_17 = { BloodMoonTint, EclipseMoon, capturedVar_u_2 }
		v_14 = { CFrame.new(0, -500, 0), CFrame.new(0, -500, 0), CFrame.new(0, -500, 0) }
		X_4 = Lighting:GetMoonDirection()
		local value_29 = math.clamp(X_4.Y, -1, 1)
		local Unit = math.asin(value_29)
		value_29 = (math.deg(Unit) - 22) / 6
		Unit = math.clamp(value_29, 0, 1)
		value_29 = self_2 * (Unit * Unit * (3 - Unit * 2))

		if value_29 > 0 then
			v_14[1] = CFrame.new(v_15 + X_4 * 150)
			X_4 = BloodMoonTint
			local flag_8 = math.rad(value) / 2
			X_4.Size = Vector3.new(1, 1, 1) * (math.tan(flag_8) * 300)
		end

		BloodMoonTint.Transparency = 1 - (1 - BloodMoon.TintClear) * value_29
		showHalo(capturedVar_u_3, value_29)
		local flag_8 = false
		local amount_3

		if value_27 then
			X_4 = Lighting:GetSunDirection()
			Unit = (Vector3.new(0, 1, 0)):Cross(X_4)
			local Unit_2 = Unit.Magnitude <= 0.001 and Vector3.new(1, 0, 0) or Unit.Unit
			local Unit_3 = (Unit_2 + Unit_2:Cross(X_4).Unit * 0.35).Unit
			amount_3 = math.rad(Eclipse.Size) * 1.05
			local v_18 = (X_4 + Unit_3 * (math.tan(amount_3) * value_27)).Unit
			local value_30 = math.clamp(X_4.Y, -1, 1)
			local value_31 = math.asin(value_30)
			value_30 = (math.deg(value_31) - 22) / 6
			value_31 = math.clamp(value_30, 0, 1)
			value_30 = value_31 * value_31 * (3 - value_31 * 2)
			value_31 = 1 - math.abs(value_27) / 0.04
			local value_32 = math.clamp(value_31, 0, 1)
			value_31 = value_30 * (value_32 * value_32 * (3 - value_32 * 2))

			if value_30 > 0 then
				v_14[3] = CFrame.new(v_15 + X_4 * 156)

				if value_27 == 0 then
					value_32 = nil
				else
					value_32 = makeShadow()
				end

				flag_8 = value_32 == nil
				local value_33

				if value_32 then
					local v_19 = SunAngularSize
					value_33 = math.rad(v_19) / 2
					v_19 = (Vector3.new(1, 1, 1) * (math.tan(value_33) * 300)).X
					local v_20 = CFrame.lookAt(v_15 + X_4 * 150, v_15)
					X_4 = v_20:PointToObjectSpace(v_15 + v_18 * 150)
					local value_34 = Vector2.new(-X_4.X, X_4.Y) / (v_19 / 2)

					if value_2 == nil or (value_34 - value_2).Magnitude > 0.008 then
						value_2 = value_34
						drawShadow(value_34, Eclipse.Size / SunAngularSize)
					end

					value_32.Size = Vector3.new(v_19, v_19, 0.05)
					value_32.CFrame = v_20
				else
					v_14[2] = CFrame.new(v_15 + v_18 * 150)
					v_18 = EclipseMoon
					value_32 = math.rad(Eclipse.Size) / 2
					v_18.Size = Vector3.new(1, 1, 1) * (math.tan(value_32) * 300)
				end
			end
		else
			Unit = 0
			amount_3 = 0
		end

		if EclipseShadow and (Unit <= 0 or flag_8) then
			EclipseShadow.CFrame = CFrame.new(0, -500, 0)
			value_2 = nil
		end

		EclipseMoon.Transparency = not flag_8 and 1 or 1 - Unit
		flag_8 = value_27 and Unit > 0 and (param_8 or 0) or 0
		blackSky(Eclipse.SkyBlackFrom <= flag_8)
		local Unit_2 = (flag_8 - Eclipse.HorizonFrom) / (1 - Eclipse.HorizonFrom)
		local value_35 = math.clamp(Unit_2, 0, 1)
		horizonRing(value_35 * value_35 * (3 - value_35 * 2), camera.CFrame.Position)
		showHalo(capturedVar_u_4, amount_3)
		showHalo(capturedVar_u_5, amount_3)
		workspace:BulkMoveTo(v_17, v_14, Enum.BulkMoveMode.FireCFrameChanged)
		flag_4 = value_29 > 0 and true or Unit > 0
	end
end
v_1.draw = draw

local function hide() --[[ Line: 466 ]]
	--[[
	Upvalues:
		[1] = flag_4
		[2] = BloodMoonTint
		[3] = EclipseMoon
		[4] = capturedVar_u_2
		[5] = EclipseShadow
		[6] = value_2
		[7] = Lighting
		[8] = entry
		[9] = collection
		[10] = flag_3
		[11] = collectionTable
		[12] = showHalo
		[13] = capturedVar_u_3
		[14] = capturedVar_u_4
		[15] = capturedVar_u_5
	--]]
	if flag_4 then
		flag_4 = false

		for index_8, entry_2 in { BloodMoonTint, EclipseMoon, capturedVar_u_2 } do
			if not entry_2 then
				continue
			end

			entry_2.Transparency = 1
		end

		if EclipseShadow then
			EclipseShadow.CFrame = CFrame.new(0, -500, 0)
			value_2 = nil
		end

		local Sky_2 = Lighting:FindFirstChildOfClass("Sky")

		if Sky_2 ~= nil and entry ~= nil ~= false then
			for index_9, collection_6 in collection do
				Sky_2[collection_6] = entry[index_9]
			end

			entry = nil
		end

		if flag_3 and collectionTable then
			flag_3 = false

			for index_10, collection_7 in collectionTable do
				collection_7.Part.CFrame = CFrame.new(0, -500, 0)
			end
		end

		showHalo(capturedVar_u_3, 0)
		showHalo(capturedVar_u_4, 0)
		showHalo(capturedVar_u_5, 0)
	end
end
v_1.hide = hide

return v_1
