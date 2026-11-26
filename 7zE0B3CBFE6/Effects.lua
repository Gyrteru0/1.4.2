-- [[ game.StarterPlayer.StarterPlayerScripts.Client.Effects ]]
-- Decompiled with x2125.xyz
local CollectionService = game:GetService("CollectionService")
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local TempleExit = require(script.Parent.TempleExit)
local Body = require(Shared.Body)
local Outfits = require(Shared.Outfits)
local Slicer = require(Shared.Slicer)
local SwordConfig = require(Shared.SwordConfig)
local BladeBlood = require(script.Parent.BladeBlood)
local Blood = require(script.Parent.Blood)
local BodyAnimator = require(script.Parent.BodyAnimator)
local CameraLock = require(script.Parent.CameraLock)
local Dash = require(script.Parent.Dash)
local HitGuess = require(script.Parent.HitGuess)
local Kick = require(script.Parent.Kick)
local LimbMesh = require(script.Parent.LimbMesh)
local Shockwave = require(script.Parent.Shockwave)
local Sounds = require(script.Parent.Sounds)
local SwordController = require(script.Parent.SwordController)
local ImpactFrame = require(script.Parent.ImpactFrame)
local UIState = require(script.Parent.UIState)
local WalkEase = require(script.Parent.WalkEase)
local Effects = SwordConfig.Effects
local Sounds_2 = SwordConfig.Sounds
local Clash = SwordConfig.Clash
local color = SwordConfig.Blood.Color
local PoolColor = SwordConfig.Blood.PoolColor

local function struckMe() --[[ Line: 112 ]]
	--[[
	Upvalues:
		[1] = SwordController
		[2] = WalkEase
	--]]
	SwordController.struck()
	WalkEase.lose()
end

local entry = {}

local function pieceColour(Name: userdata) --[[ Line: 125 ]]
	--[[
	Upvalues:
		[1] = entry
		[2] = HttpService
		[3] = Outfits
	--]]
	local model = Name:FindFirstAncestorOfClass("Model")
	local OutfitLook

	if model and model:GetAttribute("Bot") ~= nil then
		OutfitLook = model:GetAttribute("OutfitLook")
	else
		OutfitLook = nil
	end

	if type(OutfitLook) == "string" then
		local flag = entry[OutfitLook]

		if flag == nil then
			local JSONDecode
			JSONDecode, flag = pcall(HttpService.JSONDecode, HttpService, OutfitLook)

			if not JSONDecode or type(flag) ~= "table" then
				local flag_2 = false
			end

			entry[OutfitLook] = flag
		end

		if flag then
			OutfitLook = Outfits.cutColour(flag, Name.Name)
		else
			OutfitLook = nil
		end

		if OutfitLook then
			return OutfitLook
		end
	end

	return Name.Color
end

local function faceColour(param: userdata) --[[ Line: 149 ]]
	--[[
	Upvalues:
		[1] = UIState
		[2] = pieceColour
		[3] = color
	--]]
	if UIState.Settings.Blood then
		local model_2 = param:FindFirstAncestorOfClass("Model")
		local BloodColour

		if model_2 then
			BloodColour = model_2:GetAttribute("BloodColour")
		else
			BloodColour = nil
		end

		if typeof(BloodColour) == "Color3" then
			return BloodColour
		else
			return color
		end
	else
		return pieceColour(param)
	end
end

local color_2 = Color3.fromRGB(255, 236, 190)
local localPlayer = Players.LocalPlayer
local v_1 = {}
local entryTable = {}
local entryState = {}
local entryData = {}
local collection = {}

local function flash(param_2: vector, param_3: number) --[[ Line: 198 ]]
	--[[
	Upvalues:
		[1] = color_2
		[2] = TweenService
	--]]
	local attachment = Instance.new("Attachment")
	attachment.WorldPosition = param_2
	attachment.Parent = workspace.Terrain
	local PointLight = Instance.new("PointLight")
	PointLight.Color = color_2
	PointLight.Range = 10
	PointLight.Brightness = param_3
	PointLight.Parent = attachment
	TweenService:Create(PointLight, TweenInfo.new(0.18), {
		["pcall"] = 0
	}):Play()
	task.delay(0.25, attachment.Destroy, attachment)
end

local function sparks(param_4: vector, value: number, param_5: userdata?) --[[ Line: 211 ]]
	--[[
	Upvalues:
		[1] = Blood
		[2] = color_2
		[3] = flash
		[4] = Sounds_2
		[5] = Sounds
	--]]
	local v_2 = value + 6
	local v_3 = math.floor(v_2)
	v_2 = math.clamp(v_3, 6, 18)
	Blood.spray(param_4, Vector3.new(0, 1, 0), v_2, value + 10, {
		["type"] = nil,
		["string"] = 0.1,
		["pcall"] = 0.3,
		["cutColour"] = 0.4,
		["Color"] = nil,
		["pieceColour"] = false,
		["Color"] = color_2,
		["Material"] = Enum.Material.Neon
	})
	flash(param_4, 3)
	local flag_3 = Sounds_2.HeavyClashSpeed <= value

	if flag_3 then
		local ClashHeavy = Sounds_2.ClashHeavy
	else
		local ClashLight = Sounds_2.ClashLight
	end

	local value_2 = value / 26
	Sounds.play(flag_3, param_4, math.clamp(value_2, 0, 0.35) + 0.55, nil, nil, param_5)
end

local function weldTo(param_6: userdata, param_7: userdata) --[[ Line: 226 ]]
	local WeldConstraint = Instance.new("WeldConstraint")
	WeldConstraint.Part0 = param_7
	WeldConstraint.Part1 = param_6
	WeldConstraint.Parent = param_6
end

local function quiet(param_8: userdata) --[[ Line: 233 ]]
	param_8.CanCollide = false
	param_8.CanQuery = false
	param_8.CanTouch = false
	param_8.Massless = true
	param_8.CastShadow = true
end

local function flatSquare(size: vector, cframe: userdata, param_9: userdata, color_3: CFrame) --[[ Line: 241 ]]
	local CutFace_5 = Instance.new("Part")
	CutFace_5.Name = "CutFace"
	CutFace_5.Size = size
	CutFace_5.Color = color_3
	CutFace_5.Material = Enum.Material.SmoothPlastic
	CutFace_5.CanCollide = false
	CutFace_5.CanQuery = false
	CutFace_5.CanTouch = false
	CutFace_5.Massless = true
	CutFace_5.CastShadow = true
	CutFace_5.CastShadow = false
	CutFace_5.CFrame = cframe
	local WeldConstraint_2 = Instance.new("WeldConstraint")
	WeldConstraint_2.Part0 = param_9
	WeldConstraint_2.Part1 = CutFace_5
	WeldConstraint_2.Parent = CutFace_5
	CutFace_5.Parent = param_9
	return CutFace_5
end

local function planeOf(param_10: userdata, param_11: string) --[[ Line: 257 ]]
	local flag_4 = param_10:GetAttribute("CutAt_" .. param_11)
	local position = param_10:GetAttribute("CutNormal_" .. param_11)

	if typeof(flag_4) == "Vector3" and (typeof(position) == "Vector3" and position.Magnitude > 0.1) then
		return flag_4, position
	else
		return nil, nil
	end
end

local function facing(value_3: vector, Y: vector) --[[ Line: 266 ]]
	local value_4 = math.abs(Y.Y) > 0.9 and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0)
	return CFrame.lookAt(value_3, value_3 + Y, value_4) * CFrame.Angles(-(math.pi / 2), 0, 0)
end

local function pourFromCaps(param_12: userdata, collection_2, value_5: vector, param_13: number, param_14: userdata?) --[[ Line: 273 ]]
	--[[
	Upvalues:
		[1] = Blood
	--]]
	for index, collection_3 in collection_2 do
		if not collection_3.Cap then
			continue
		end

		local position_2 = Vector3.new(0, 0, 0)

		for index_2, entry_2 in collection_3.Points do
			position_2 = position_2 + entry_2
		end

		local value_6 = position_2 / #collection_3.Points
		local value_7 = value_6 - value_5
		local Normal = collection_3.Normal
		local value_8 = math.abs(Normal.Y) > 0.9 and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0)
		Blood.pour(param_12, CFrame.lookAt(value_7, value_7 + Normal, value_8) * CFrame.Angles(-(math.pi / 2), 0, 0), param_13, param_14)
	end
end

local function boxStump(gui: userdata, value_9: number) --[[ Line: 287 ]]
	--[[
	Upvalues:
		[1] = pieceColour
		[2] = UIState
		[3] = color
	--]]
	local v_4 = {}

	if value_9 > 0.04 then
		local Stump = Instance.new("Part")
		Stump.Name = "Stump"
		local color_4 = gui.Size.Y * value_9
		Stump.Size = Vector3.new(gui.Size.X, color_4, gui.Size.Z)
		Stump.Color = pieceColour(gui)
		Stump.Material = gui.Material
		Stump.CanCollide = false
		Stump.CanQuery = false
		Stump.CanTouch = false
		Stump.Massless = true
		Stump.CastShadow = true
		Stump.CFrame = gui.CFrame * CFrame.new(0, gui.Size.Y / 2 * (1 - value_9), 0)
		local WeldConstraint_3 = Instance.new("WeldConstraint")
		WeldConstraint_3.Part0 = gui
		WeldConstraint_3.Part1 = Stump
		WeldConstraint_3.Parent = Stump
		Stump.Parent = gui
		table.insert(v_4, Stump)
	end

	local Stump = gui.Size.Y / 2 * (1 - value_9 * 2)
	local v_5 = gui.Size.X + 0.02
	local color_4 = gui.Size.Z + 0.02
	local vector3 = Vector3.new(v_5, 0.06, color_4)
	local WeldConstraint_4 = gui.CFrame * CFrame.new(0, Stump, 0)

	if UIState.Settings.Blood then
		local model_3 = gui:FindFirstAncestorOfClass("Model")

		if model_3 then
			local BloodColour_2 = model_3:GetAttribute("BloodColour")
		else
			color_4 = nil
		end

		if typeof(color_4) ~= "Color3" then
			color_4 = color
		end
	else
		color_4 = pieceColour(gui)
	end

	local CutFace_2 = Instance.new("Part")
	CutFace_2.Name = "CutFace"
	CutFace_2.Size = vector3
	CutFace_2.Color = color_4
	CutFace_2.Material = Enum.Material.SmoothPlastic
	CutFace_2.CanCollide = false
	CutFace_2.CanQuery = false
	CutFace_2.CanTouch = false
	CutFace_2.Massless = true
	CutFace_2.CastShadow = true
	CutFace_2.CastShadow = false
	CutFace_2.CFrame = WeldConstraint_4
	WeldConstraint_4 = Instance.new("WeldConstraint")
	WeldConstraint_4.Part0 = gui
	WeldConstraint_4.Part1 = CutFace_2
	WeldConstraint_4.Parent = CutFace_2
	CutFace_2.Parent = gui
	table.insert(v_4, CutFace_2)
	return v_4
end

local function updateStump(param_15: userdata, value_10: string) --[[ Line: 307 ]]
	--[[
	Upvalues:
		[1] = entryTable
		[2] = entryState
		[3] = Body
		[4] = boxStump
		[5] = Slicer
		[6] = LimbMesh
		[7] = pieceColour
		[8] = UIState
		[9] = color
	--]]
	local entry_3 = entryTable[param_15] or {}
	entryTable[param_15] = entry_3
	local entry_4 = entryState[param_15] or {}
	entryState[param_15] = entry_4
	local flag_5 = (entry_4[value_10] or 0) + 1
	entry_4[value_10] = flag_5

	for index_3, entry_5 in entry_3[value_10] or {} do
		entry_5:Destroy()
	end

	entry_3[value_10] = nil
	local gui_2 = param_15:FindFirstChild(Body.PART_NAMES[value_10])
	local flag_6 = param_15:GetAttribute("Cut_" .. value_10)

	if gui_2 == nil or type(flag_6) ~= "number" then
		return
	else
		local flag_7 = param_15:GetAttribute("CutAt_" .. value_10)
		local position_3 = param_15:GetAttribute("CutNormal_" .. value_10)

		if typeof(flag_7) ~= "Vector3" or (typeof(position_3) ~= "Vector3" or position_3.Magnitude <= 0.1) then
			flag_7 = nil
			position_3 = nil
		end

		if flag_7 == nil or position_3 == nil then
			entry_3[value_10] = boxStump(gui_2, flag_6)
		else
			task.spawn(function() --[[ Line: 328 ]]
				--[[
				Upvalues:
					[1] = Slicer
					[2] = gui_2
					[3] = flag_7
					[4] = position_3
					[5] = LimbMesh
					[6] = pieceColour
					[7] = UIState
					[8] = color
					[9] = entry_4
					[10] = value_10
					[11] = flag_5
					[12] = entry_3
					[13] = boxStump
					[14] = flag_6
				--]]
				local v_6 = Slicer.sliceBox(gui_2.Size, flag_7, position_3)
				local v_7 = pieceColour(gui_2)
				local size_2 = gui_2
				local v_8

				if UIState.Settings.Blood then
					local Stump_2 = size_2:FindFirstAncestorOfClass("Model")

					if Stump_2 then
						v_8 = Stump_2:GetAttribute("BloodColour")
					else
						v_8 = nil
					end

					if typeof(v_8) ~= "Color3" then
						v_8 = color
					end
				else
					v_8 = pieceColour(size_2)
				end

				local Stump_2
				Stump_2, size_2 = LimbMesh.build(v_6, v_7, v_8)

				if entry_4[value_10] == flag_5 and gui_2.Parent ~= nil then
					if Stump_2 == nil then
						entry_3[value_10] = boxStump(gui_2, flag_6)
					else
						Stump_2.Name = "Stump"
						Stump_2.CanCollide = false
						Stump_2.CanQuery = false
						Stump_2.CanTouch = false
						Stump_2.Massless = true
						Stump_2.CastShadow = true
						Stump_2.CFrame = gui_2.CFrame * CFrame.new(size_2)
						v_8 = Instance.new("WeldConstraint")
						v_8.Part0 = gui_2
						v_8.Part1 = Stump_2
						v_8.Parent = Stump_2
						Stump_2.Parent = gui_2
						entry_3[value_10] = { Stump_2 }
					end
				else
					if Stump_2 then
						Stump_2:Destroy()
					end

					return
				end
			end)
		end
	end
end

local config = {
	["ClashLight"] = nil,
	["sparks"] = nil,
	["Torso"] = {
		["Part0"] = "LowerTorso",
		["weldTo"] = true,
		["CanQuery"] = "TorsoHalf"
	},
	["Head"] = {
		["Part0"] = "HeadTop",
		["weldTo"] = false,
		["CanQuery"] = "HeadPiece",
		["CutFace"] = nil,
		["BoxSize"] = Body.HEAD_HALF * 2
	}
}

local function splitPart(param_16: userdata, flag_8: string, gui_3: userdata, param_17) --[[ Line: 365 ]]
	--[[
	Upvalues:
		[1] = config
		[2] = Slicer
		[3] = LimbMesh
		[4] = pieceColour
		[5] = UIState
		[6] = color
		[7] = pourFromCaps
		[8] = Blood
	--]]
	local KeptAbove = config[flag_8]
	local v_9 = param_16:GetAttribute("Cut_" .. flag_8)
	local value_11 = type(v_9) ~= "number" and 0.5 or v_9
	local X = KeptAbove.BoxSize or gui_3.Size
	local flag_9 = param_16:GetAttribute("CutAt_" .. flag_8)
	local position_4 = param_16:GetAttribute("CutNormal_" .. flag_8)

	if typeof(flag_9) ~= "Vector3" or (typeof(position_4) ~= "Vector3" or position_4.Magnitude <= 0.1) then
		flag_9 = nil
		position_4 = nil
	end

	local v_10, v_11

	if flag_9 and position_4 then
		if flag_8 == "Head" then
			v_10, v_11 = Slicer.sliceHead(flag_9, position_4)
		else
			v_10, v_11 = Slicer.sliceBox(gui_3.Size, flag_9, position_4)
		end
	else
		v_11 = nil
		v_10 = nil
	end

	local value_12

	if KeptAbove.KeptAbove then
		value_12 = X.Y / 2 - X.Y * value_11
	else
		value_12 = -X.Y / 2 + X.Y * value_11
	end

	local function draw(flag_10, delta: userdata, flag_11: boolean) --[[ Line: 380 ]]
		--[[
		Upvalues:
			[1] = LimbMesh
			[2] = pieceColour
			[3] = gui_3
			[4] = UIState
			[5] = color
			[6] = KeptAbove
			[7] = param_17
			[8] = pourFromCaps
			[9] = param_16
			[10] = X
			[11] = value_11
			[12] = value_12
			[13] = Blood
		--]]
		if not flag_10 or #flag_10 ~= 0 then
			local v_12

			if flag_10 then
				local v_13 = pieceColour(gui_3)
				v_12 = gui_3

				if UIState.Settings.Blood then
					local model_4 = v_12:FindFirstAncestorOfClass("Model")

					if model_4 then
						local v_19 = model_4:GetAttribute("BloodColour")
					else
						local v_19 = nil
					end

					if typeof(v_19) ~= "Color3" then
						local v_19 = color
					end
				else
					local v_19 = pieceColour(v_12)
				end

				local model_4
				v_12, model_4 = LimbMesh.build(flag_10, v_13, v_19)

				if v_12 then
					v_12.Name = KeptAbove.Name
					v_12.CanCollide = false
					v_12.CanQuery = false
					v_12.CanTouch = false
					v_12.Massless = true
					v_12.CastShadow = true
					v_12.CFrame = delta.CFrame * CFrame.new(model_4)
					local v_19 = Instance.new("WeldConstraint")
					v_19.Part0 = delta
					v_19.Part1 = v_12
					v_19.Parent = v_12
					v_12.Parent = delta
					table.insert(param_17, v_12)
					pourFromCaps(v_12, flag_10, model_4, 2.4, param_16)
					return
				end
			end

			local model_4 = flag_11 == KeptAbove.KeptAbove

			if flag_11 then
				v_12 = X.Y * value_11
			else
				v_12 = X.Y * (1 - value_11)
			end

			local v_19 = Instance.new("Part")
			v_19.Name = KeptAbove.Name
			local v_20 = math.max(v_12, 0.05)
			v_19.Size = Vector3.new(X.X, v_20, X.Z)
			v_19.Color = pieceColour(gui_3)
			v_19.Material = gui_3.Material
			v_19.CanCollide = false
			v_19.CanQuery = false
			v_19.CanTouch = false
			v_19.Massless = true
			v_19.CastShadow = true

			if model_4 then
				local WeldConstraint_5 = value_12 + v_12 / 2
			else
				local WeldConstraint_5 = value_12 - v_12 / 2
			end

			v_19.CFrame = delta.CFrame * CFrame.new(0, WeldConstraint_5, 0)
			local WeldConstraint_5 = Instance.new("WeldConstraint")
			WeldConstraint_5.Part0 = delta
			WeldConstraint_5.Part1 = v_19
			WeldConstraint_5.Parent = v_19
			v_19.Parent = delta
			table.insert(param_17, v_19)
			local Material = X.X + 0.02
			local v_21 = X.Z + 0.02
			local vector3_2 = Vector3.new(Material, 0.06, v_21)
			local WeldConstraint_6 = delta.CFrame * CFrame.new(0, value_12, 0)
			Material = gui_3

			if UIState.Settings.Blood then
				local model_5 = Material:FindFirstAncestorOfClass("Model")

				if model_5 then
					v_12 = model_5:GetAttribute("BloodColour")
				else
					v_12 = nil
				end

				if typeof(v_12) ~= "Color3" then
					v_12 = color
				end
			else
				v_12 = pieceColour(Material)
			end

			local v_22 = Instance.new("Part")
			v_22.Name = "CutFace"
			v_22.Size = vector3_2
			v_22.Color = v_12
			v_22.Material = Enum.Material.SmoothPlastic
			v_22.CanCollide = false
			v_22.CanQuery = false
			v_22.CanTouch = false
			v_22.Massless = true
			v_22.CastShadow = true
			v_22.CastShadow = false
			v_22.CFrame = WeldConstraint_6
			WeldConstraint_6 = Instance.new("WeldConstraint")
			WeldConstraint_6.Part0 = delta
			WeldConstraint_6.Part1 = v_22
			WeldConstraint_6.Parent = v_22
			v_22.Parent = delta
			table.insert(param_17, v_22)
			v_22 = CFrame.new(0, value_12, 0)

			if model_4 then
				local v_23 = CFrame.Angles(math.pi, 0, 0)
			else
				local cFrame = CFrame.new()
			end

			Blood.pour(delta, v_22 * model_4, 2.4, param_16)
		end
	end

	draw(v_10, gui_3, true)
	local v_24 = param_16:WaitForChild(KeptAbove.Loose, 3)

	if gui_3.Parent then
		draw(v_11, v_24 or gui_3, false)
	end
end

local function splitVital(flag_12: userdata, flag_13: string) --[[ Line: 421 ]]
	--[[
	Upvalues:
		[1] = Body
		[2] = entryTable
		[3] = splitPart
		[4] = UIState
		[5] = pieceColour
		[6] = color
		[7] = Blood
	--]]
	local v_25 = flag_12:FindFirstChild("Torso")
	local flag_14 = flag_12:FindFirstChild(Body.PART_NAMES[flag_13])

	if v_25 == nil or (flag_14 == nil or flag_12:GetAttribute("Cut_" .. flag_13) == nil) then
		return
	else
		local entry_6 = entryTable[flag_12] or {}
		entryTable[flag_12] = entry_6

		if not entry_6[flag_13] then
			local v_26 = {}
			entry_6[flag_13] = v_26

			if flag_13 ~= "Torso" then
				entry_6 = flag_12:GetAttribute("CutAt_" .. flag_13)
				local v_27 = flag_12:GetAttribute("CutNormal_" .. flag_13)

				if typeof(entry_6) ~= "Vector3" or (typeof(v_27) ~= "Vector3" or v_27.Magnitude <= 0.1) then
					entry_6 = nil
				end

				if not entry_6 then
					local Head = v_25.Size.Y / 2
					v_27 = v_25.CFrame * CFrame.new(0, Head + 0.02, 0)
					local v_28

					if UIState.Settings.Blood then
						local v_30 = v_25:FindFirstAncestorOfClass("Model")

						if v_30 then
							v_28 = v_30:GetAttribute("BloodColour")
						else
							v_28 = nil
						end

						if typeof(v_28) ~= "Color3" then
							v_28 = color
						end
					else
						v_28 = pieceColour(v_25)
					end

					local v_30 = Instance.new("Part")
					v_30.Name = "CutFace"
					v_30.Size = Vector3.new(0.9, 0.06, 0.9)
					v_30.Color = v_28
					v_30.Material = Enum.Material.SmoothPlastic
					v_30.CanCollide = false
					v_30.CanQuery = false
					v_30.CanTouch = false
					v_30.Massless = true
					v_30.CastShadow = true
					v_30.CastShadow = false
					v_30.CFrame = v_27
					v_27 = Instance.new("WeldConstraint")
					v_27.Part0 = v_25
					v_27.Part1 = v_30
					v_27.Parent = v_30
					v_30.Parent = v_25
					table.insert(v_26, v_30)
					Blood.pour(v_25, CFrame.new(0, Head, 0), 2.4)
					Head = flag_12:FindFirstChild("Head")

					if Head then
						v_25 = Head.CFrame * CFrame.new(0, -0.56, 0)

						if UIState.Settings.Blood then
							local model_6 = Head:FindFirstAncestorOfClass("Model")

							if model_6 then
								local BloodColour_3 = model_6:GetAttribute("BloodColour")
							else
								v_27 = nil
							end

							if typeof(v_27) ~= "Color3" then
								v_27 = color
							end
						else
							v_27 = pieceColour(Head)
						end

						v_30 = Instance.new("Part")
						v_30.Name = "CutFace"
						v_30.Size = Vector3.new(0.8, 0.06, 0.8)
						v_30.Color = v_27
						v_30.Material = Enum.Material.SmoothPlastic
						v_30.CanCollide = false
						v_30.CanQuery = false
						v_30.CanTouch = false
						v_30.Massless = true
						v_30.CastShadow = true
						v_30.CastShadow = false
						v_30.CFrame = v_25
						v_25 = Instance.new("WeldConstraint")
						v_25.Part0 = Head
						v_25.Part1 = v_30
						v_25.Parent = v_30
						v_30.Parent = Head
						table.insert(v_26, v_30)
						Blood.pour(Head, CFrame.new(0, -0.56, 0) * CFrame.Angles(math.pi, 0, 0), 1.6)
					end

					return
				end
			end

			task.spawn(splitPart, flag_12, flag_13, flag_14, v_26)
		end
	end
end

local entry_7 = {}

local function unwatch(param_18: userdata) --[[ Line: 455 ]]
	--[[
	Upvalues:
		[1] = entry_7
	--]]
	local collection_4 = entry_7[param_18]

	if collection_4 ~= nil then
		entry_7[param_18] = nil

		for index_4, collection_5 in collection_4 do
			collection_5:Disconnect()
		end
	end
end

local function watch(Destroying: userdata) --[[ Line: 466 ]]
	--[[
	Upvalues:
		[1] = entry_7
		[2] = Body
		[3] = updateStump
		[4] = splitVital
		[5] = TweenService
	--]]
	if not entry_7[Destroying] then
		local v_31 = {}
		entry_7[Destroying] = v_31

		for index_5, entry_8 in Body.CUTTABLE do
			updateStump(Destroying, entry_8)
			local v_32 = Destroying:GetAttributeChangedSignal("Cut_" .. entry_8)

			local function v_33() --[[ Line: 474 ]]
				--[[
				Upvalues:
					[1] = updateStump
					[2] = Destroying
					[3] = entry_8
				--]]
				updateStump(Destroying, entry_8)
			end

			table.insert(v_31, v_32:Connect(v_33))
		end

		for index_6, entry_9 in { "Torso", "Head" } do
			splitVital(Destroying, entry_9)
			local v_34 = Destroying:GetAttributeChangedSignal("Cut_" .. entry_9)

			local function v_35() --[[ Line: 480 ]]
				--[[
				Upvalues:
					[1] = splitVital
					[2] = Destroying
					[3] = entry_9
				--]]
				splitVital(Destroying, entry_9)
			end

			table.insert(v_31, v_34:Connect(v_35))
		end

		local Fading = Destroying:GetAttributeChangedSignal("Fading")

		local function FadingCallback() --[[ Line: 485 ]]
			--[[
			Upvalues:
				[1] = Destroying
				[2] = TweenService
			--]]
			if Destroying:GetAttribute("Fading") then
				for index_7, entry_10 in Destroying:GetDescendants() do
					if not entry_10:IsA("BasePart") then
						continue
					end

					TweenService:Create(entry_10, TweenInfo.new(0.9), {
						["type"] = 1
					}):Play()
				end
			end
		end

		table.insert(v_31, Fading:Connect(FadingCallback))

		local function DestroyingCallback() --[[ Line: 494 ]]
			--[[
			Upvalues:
				[1] = Destroying
				[2] = entry_7
			--]]
			local collection_6 = entry_7[Destroying]

			if collection_6 ~= nil then
				entry_7[v_14] = nil

				for index_8, collection_7 in collection_6 do
					collection_7:Disconnect()
				end
			end
		end

		table.insert(v_31, Destroying.Destroying:Connect(DestroyingCallback))
	end
end

local function fadeLater(Destroy: userdata) --[[ Line: 499 ]]
	--[[
	Upvalues:
		[1] = Effects
		[2] = TweenService
	--]]
	task.delay(Effects.LimbLife, function() --[[ Line: 500 ]]
		--[[
		Upvalues:
			[1] = Destroy
			[2] = TweenService
		--]]
		if Destroy.Parent then
			TweenService:Create(Destroy, TweenInfo.new(1), {
				["Model"] = 1
			}):Play()
			task.delay(1, Destroy.Destroy, Destroy)
		end
	end)
end

local function throw(param_19: userdata, delta_2: vector) --[[ Line: 508 ]]
	param_19.AssemblyLinearVelocity = (delta_2.Magnitude <= 0.01 and Vector3.new(0, 0, 0) or delta_2.Unit) * 9 + Vector3.new(0, 7, 0)
	local value_13 = math.random() - 0.5
	local value_14 = math.random() - 0.5
	local value_15 = math.random() - 0.5
	param_19.AssemblyAngularVelocity = Vector3.new(value_13, value_14, value_15) * 14
end

local boxPiece = nil

local function dropLimb(param_20: userdata, param_21: string, Direction) --[[ Line: 517 ]]
	--[[
	Upvalues:
		[1] = Body
		[2] = Slicer
		[3] = LimbMesh
		[4] = pieceColour
		[5] = UIState
		[6] = color
		[7] = boxPiece
		[8] = Blood
		[9] = throw
		[10] = pourFromCaps
		[11] = Effects
		[12] = TweenService
	--]]
	local gui_4 = param_20:FindFirstChild(Body.PART_NAMES[param_21])

	if gui_4 == nil then
		return
	else
		local cframe_2 = gui_4.CFrame
		local Direction_2 = typeof(Direction.Direction) ~= "Vector3" and Vector3.new(0, 0, 0) or Direction.Direction
		local At = Direction.At
		local Normal_2 = Direction.Normal
		local Left = type(Direction.Left) ~= "number" and 0 or Direction.Left

		if typeof(At) == "Vector3" and typeof(Normal_2) == "Vector3" then
			task.spawn(function() --[[ Line: 527 ]]
				--[[
				Upvalues:
					[1] = Slicer
					[2] = gui_4
					[3] = At
					[4] = Normal_2
					[5] = LimbMesh
					[6] = pieceColour
					[7] = UIState
					[8] = color
					[9] = boxPiece
					[10] = cframe_2
					[11] = Left
					[12] = Direction_2
					[13] = Blood
					[14] = throw
					[15] = pourFromCaps
					[16] = param_20
					[17] = Effects
					[18] = TweenService
				--]]
				local v_36, v_37 = Slicer.sliceBox(gui_4.Size, At, Normal_2)
				local v_38 = pieceColour(gui_4)
				local position_5 = gui_4
				local v_39

				if UIState.Settings.Blood then
					local model_7 = position_5:FindFirstAncestorOfClass("Model")

					if model_7 then
						v_39 = model_7:GetAttribute("BloodColour")
					else
						v_39 = nil
					end

					if typeof(v_39) ~= "Color3" then
						v_39 = color
					end
				else
					v_39 = pieceColour(position_5)
				end

				local CutLimb, v_40 = LimbMesh.build(v_37, v_38, v_39)

				if CutLimb == nil then
					boxPiece(gui_4, cframe_2, Left, Direction_2)
				else
					CutLimb.Name = "CutLimb"
					CutLimb.CFrame = cframe_2 * CFrame.new(v_40)
					CutLimb.CanQuery = false
					CutLimb.CanTouch = false
					CutLimb.CollisionGroup = "KatanaDebris"
					CutLimb.Parent = Blood.folder()
					throw(CutLimb, Direction_2)
					pourFromCaps(CutLimb, v_37, v_40, 1.6, param_20)
					task.delay(Effects.LimbLife, function() --[[ Line: 500 ]]
						--[[
						Upvalues:
							[1] = CutLimb
							[2] = TweenService
						--]]
						if CutLimb.Parent then
							TweenService:Create(CutLimb, TweenInfo.new(1), {
								["Model"] = 1
							}):Play()
							task.delay(1, CutLimb.Destroy, CutLimb)
						end
					end)
				end
			end)
		else
			boxPiece(gui_4, cframe_2, Left, Direction_2)
		end
	end
end

boxPiece = function(gui_5: userdata, value_16: userdata, value_17: number, param_22: vector) --[[ Line: 550 ]]
	--[[
	Upvalues:
		[1] = pieceColour
		[2] = Blood
		[3] = UIState
		[4] = color
		[5] = throw
		[6] = Effects
		[7] = TweenService
	--]]
	local value_18 = gui_5.Size.Y * (1 - value_17)
	local CutLimb_2 = Instance.new("Part")
	CutLimb_2.Name = "CutLimb"
	CutLimb_2.Size = Vector3.new(gui_5.Size.X, value_18, gui_5.Size.Z)
	CutLimb_2.Color = pieceColour(gui_5)
	CutLimb_2.Material = gui_5.Material
	CutLimb_2.CFrame = value_16 * CFrame.new(0, -gui_5.Size.Y / 2 * value_17, 0)
	CutLimb_2.CanQuery = false
	CutLimb_2.CanTouch = false
	CutLimb_2.CollisionGroup = "KatanaDebris"
	CutLimb_2.Parent = Blood.folder()
	local v_41 = gui_5.Size.X + 0.02
	local v_42 = gui_5.Size.Z + 0.02
	local vector3_3 = Vector3.new(v_41, 0.06, v_42)
	local v_43 = CutLimb_2.CFrame * CFrame.new(0, value_18 / 2 + 0.02, 0)
	local v_44

	if UIState.Settings.Blood then
		local model_8 = gui_5:FindFirstAncestorOfClass("Model")

		if model_8 then
			v_44 = model_8:GetAttribute("BloodColour")
		else
			v_44 = nil
		end

		if typeof(v_44) ~= "Color3" then
			v_44 = color
		end
	else
		v_44 = pieceColour(gui_5)
	end

	local CutFace_4 = Instance.new("Part")
	CutFace_4.Name = "CutFace"
	CutFace_4.Size = vector3_3
	CutFace_4.Color = v_44
	CutFace_4.Material = Enum.Material.SmoothPlastic
	CutFace_4.CanCollide = false
	CutFace_4.CanQuery = false
	CutFace_4.CanTouch = false
	CutFace_4.Massless = true
	CutFace_4.CastShadow = true
	CutFace_4.CastShadow = false
	CutFace_4.CFrame = v_43
	local WeldConstraint_7 = Instance.new("WeldConstraint")
	WeldConstraint_7.Part0 = CutLimb_2
	WeldConstraint_7.Part1 = CutFace_4
	WeldConstraint_7.Parent = CutFace_4
	CutFace_4.Parent = CutLimb_2
	CutFace_4.Massless = true
	throw(CutLimb_2, param_22)
	Blood.pour(CutLimb_2, CFrame.new(0, value_18 / 2, 0), 1.6, gui_5.Parent)
	task.delay(Effects.LimbLife, function() --[[ Line: 500 ]]
		--[[
		Upvalues:
			[1] = CutLimb_2
			[2] = TweenService
		--]]
		if CutLimb_2.Parent then
			TweenService:Create(CutLimb_2, TweenInfo.new(1), {
				["Model"] = 1
			}):Play()
			task.delay(1, CutLimb_2.Destroy, CutLimb_2)
		end
	end)
end

local state_table = {
	["lookAt"] = nil,
	["Angles"] = nil,
	["facing"] = nil,
	["Shallow"] = Vector2.new(0.06, 0.45),
	["Medium"] = Vector2.new(0.1, 0.75),
	["Deep"] = Vector2.new(0.16, 0.95)
}

local function stain(param_23: userdata, flag_15: string, param_24: vector, value_19: vector, flag_16: boolean, param_25: string?) --[[ Line: 582 ]]
	--[[
	Upvalues:
		[1] = Blood
		[2] = UIState
		[3] = Body
		[4] = entryData
		[5] = state_table
		[6] = PoolColor
		[7] = color
	--]]
	local PoolColor_2 = Blood.of(param_23)

	if flag_15 == "Head" or not UIState.Settings.Blood then
		return
	else
		local part = param_23:FindFirstChild(Body.PART_NAMES[flag_15])

		if part == nil or part.Transparency >= 1 then
			return
		else
			local value_20 = entryData[param_23] or 0

			if value_20 < 14 then
				entryData[param_23] = value_20 + 1
				local XTable = part.CFrame:PointToObjectSpace(param_24)
				local XState = part.Size / 2
				local flag_17 = -1
				local entry_11 = "X"

				for index_9, entry_12 in { "X", "Y", "Z" } do
					local flag_18 = math.abs(XTable[entry_12]) / XState[entry_12]

					if flag_17 >= flag_18 then
						continue
					end

					entry_11 = entry_12
					flag_17 = flag_18
				end

				local value_21 = XTable[entry_11] >= 0 and 1 or -1
				local v_45 = (entry_11 == "X" and Vector3.new(1, 0, 0) or (entry_11 == "Y" and Vector3.new(0, 1, 0) or Vector3.new(0, 0, 1))) * value_21
				local value_22 = part.CFrame:VectorToWorldSpace(v_45)
				local Unit = value_19 - value_22 * value_19:Dot(value_22)
				local v_46

				if Unit.Magnitude > 0.05 then
					v_46 = Unit.Unit
				else
					v_46 = part.CFrame.UpVector
				end

				local value_23 = CFrame.lookAt(Vector3.new(0, 0, 0), value_22, v_46)
				local X_2 = state_table[param_25 or "Medium"] or state_table.Medium

				if flag_16 then
					local vector2 = Vector2.new(0.46, 0.46)
				end

				local RightVector = part.CFrame.Rotation:Inverse() * value_23
				local RightVectorTable = RightVector.RightVector
				local UpVector = RightVector.UpVector

				for index_10, entry_13 in { "X", "Y", "Z" } do
					if entry_13 == entry_11 then
						continue
					end

					local value_24 = XState[entry_13] - 0.04
					local value_25 = math.abs(RightVectorTable[entry_13]) * X_2.X / 2
					local value_26 = math.abs(UpVector[entry_13])

					if value_26 > 0.001 and value_24 < value_25 + value_26 * X_2.Y / 2 then
						local X_3 = X_2.X
						local v_47 = 2 * (value_24 - value_25) / value_26
						local X_4 = X_2.X
						local vector2_2 = Vector2.new(X_3, (math.max(v_47, X_4)))
					end
				end

				local function onFaceAt(value_27: string) --[[ Line: 632 ]]
					--[[
					Upvalues:
						[1] = entry_11
						[2] = value_21
						[3] = XState
						[4] = RightVectorTable
						[5] = X_2
						[6] = UpVector
						[7] = XTable
					--]]
					if value_27 == entry_11 then
						return value_21 * (XState[value_27] + 0.012)
					end

					local value_28 = math.abs(RightVectorTable[value_27]) * X_2.X / 2
					local value_29 = value_28 + math.abs(UpVector[value_27]) * X_2.Y / 2
					value_28 = XState[value_27] - 0.04 - value_29
					value_29 = math.max(value_28, 0)
					local v_48 = -value_29
					return math.clamp(XTable[value_27], v_48, value_29)
				end

				local value_30

				if entry_11 == "X" then
					value_30 = value_21 * (XState.X + 0.012)
				else
					local value_31 = math.abs(RightVectorTable.X) * X_2.X / 2
					local value_32 = value_31 + math.abs(UpVector.X) * X_2.Y / 2
					local v_49 = XState.X - 0.04 - value_32
					local v_50 = math.max(v_49, 0)
					local v_51 = -v_50
					value_30 = math.clamp(XTable.X, v_51, v_50)
				end

				local value_33

				if entry_11 == "Y" then
					value_33 = value_21 * (XState.Y + 0.012)
				else
					local value_34 = math.abs(RightVectorTable.Y) * X_2.X / 2
					local value_35 = value_34 + math.abs(UpVector.Y) * X_2.Y / 2
					local v_52 = XState.Y - 0.04 - value_35
					local v_53 = math.max(v_52, 0)
					local v_54 = -v_53
					value_33 = math.clamp(XTable.Y, v_54, v_53)
				end

				local value_36

				if entry_11 == "Z" then
					value_36 = value_21 * (XState.Z + 0.012)
				else
					local value_37 = math.abs(RightVectorTable.Z) * X_2.X / 2
					local value_38 = value_37 + math.abs(UpVector.Z) * X_2.Y / 2
					local v_55 = XState.Z - 0.04 - value_38
					local v_56 = math.max(v_55, 0)
					local v_57 = -v_56
					value_36 = math.clamp(XTable.Z, v_57, v_56)
				end

				local value_39 = part.CFrame * Vector3.new(value_30, value_33, value_36)
				local v_58 = CFrame.new(value_39) * value_23
				local collectionTable = {}

				if flag_16 then
					local PoolColor_3

					if PoolColor_2 then
						PoolColor_3 = PoolColor_2.PoolColor
					else
						PoolColor_3 = PoolColor
					end

					local CutFace_6 = Instance.new("Part")
					CutFace_6.Name = "CutFace"
					CutFace_6.Size = Vector3.new(0.46, 0.46, 0.02)
					CutFace_6.Color = PoolColor_3
					CutFace_6.Material = Enum.Material.SmoothPlastic
					CutFace_6.CanCollide = false
					CutFace_6.CanQuery = false
					CutFace_6.CanTouch = false
					CutFace_6.Massless = true
					CutFace_6.CastShadow = true
					CutFace_6.CastShadow = false
					CutFace_6.CFrame = v_58
					local WeldConstraint_8 = Instance.new("WeldConstraint")
					WeldConstraint_8.Part0 = part
					WeldConstraint_8.Part1 = CutFace_6
					WeldConstraint_8.Parent = CutFace_6
					CutFace_6.Parent = part
					table.insert(collectionTable, CutFace_6)
					local color_5

					if PoolColor_2 then
						color_5 = PoolColor_2.Color
					else
						color_5 = color
					end

					local v_59 = color_5:Lerp(Color3.new(0, 0, 0), 0.35)
					local CutFace_3 = Instance.new("Part")
					CutFace_3.Name = "CutFace"
					CutFace_3.Size = Vector3.new(0.2, 0.2, 0.03)
					CutFace_3.Color = v_59
					CutFace_3.Material = Enum.Material.SmoothPlastic
					CutFace_3.CanCollide = false
					CutFace_3.CanQuery = false
					CutFace_3.CanTouch = false
					CutFace_3.Massless = true
					CutFace_3.CastShadow = true
					CutFace_3.CastShadow = false
					CutFace_3.CFrame = v_58
					local WeldConstraint_9 = Instance.new("WeldConstraint")
					WeldConstraint_9.Part0 = part
					WeldConstraint_9.Part1 = CutFace_3
					WeldConstraint_9.Parent = CutFace_3
					CutFace_3.Parent = part
					table.insert(collectionTable, CutFace_3)
				else
					local vector3_4 = Vector3.new(X_2.X, X_2.Y, 0.02)
					local color_6

					if PoolColor_2 then
						color_6 = PoolColor_2.Color
					else
						color_6 = color
					end

					local CutFace = Instance.new("Part")
					CutFace.Name = "CutFace"
					CutFace.Size = vector3_4
					CutFace.Color = color_6
					CutFace.Material = Enum.Material.SmoothPlastic
					CutFace.CanCollide = false
					CutFace.CanQuery = false
					CutFace.CanTouch = false
					CutFace.Massless = true
					CutFace.CastShadow = true
					CutFace.CastShadow = false
					CutFace.CFrame = v_58
					local WeldConstraint_10 = Instance.new("WeldConstraint")
					WeldConstraint_10.Part0 = part
					WeldConstraint_10.Part1 = CutFace
					WeldConstraint_10.Parent = CutFace
					CutFace.Parent = part
					table.insert(collectionTable, CutFace)
				end

				if PoolColor_2 then
					for index_11, collection_8 in collectionTable do
						collection_8.Material = Enum.Material.Neon
					end
				end
			end
		end
	end
end

local function bloodyBlade(Attacker, param_26: number) --[[ Line: 658 ]]
	--[[
	Upvalues:
		[1] = Blood
		[2] = UIState
		[3] = BladeBlood
	--]]
	local Attacker_2 = Attacker.Attacker

	if typeof(Attacker_2) == "Instance" then
		local Victim = Attacker.Victim

		if typeof(Victim) == "Instance" then
			Victim = Attacker.Victim
		else
			Victim = nil
		end

		local Material_2 = Blood.of(Victim)

		if Material_2 and not UIState.Settings.Blood then
			return
		end

		local color_7

		if Material_2 then
			color_7 = Material_2.Color
		else
			color_7 = nil
		end

		local flag_19

		if Material_2 == nil then
			flag_19 = false
		else
			flag_19 = Material_2.Material == Enum.Material.Neon
		end

		BladeBlood.add(Attacker.Attacker, param_26, color_7, flag_19)
	end
end

local function involvesMe(Attacker_3) --[[ Line: 668 ]]
	--[[
	Upvalues:
		[1] = localPlayer
	--]]
	local character = localPlayer.Character
	local flag_20

	if character == nil then
		flag_20 = false
	else
		flag_20 = Attacker_3.Attacker == character
	end

	local flag_21

	if character == nil then
		flag_21 = false
	else
		flag_21 = Attacker_3.Victim == character
	end

	return flag_20, flag_21
end

local function feel(flag_22: boolean, flag_23: boolean, param_27: number, value_40: number) --[[ Line: 673 ]]
	--[[
	Upvalues:
		[1] = SwordController
		[2] = CameraLock
		[3] = SwordConfig
		[4] = Effects
	--]]
	if flag_22 or flag_23 then
		SwordController.hitStop(param_27)
		CameraLock.shake(value_40)
		local value_41 = -SwordConfig.Camera.Punch
		local value_42 = value_40 / Effects.ShakeOnCut
		CameraLock.punch(value_41 * math.clamp(value_42, 0.4, 1.4))
	end
end

local function spray(param_28: vector, param_29: vector, flag_24: number, param_30: number, param_31: userdata?) --[[ Line: 683 ]]
	--[[
	Upvalues:
		[1] = Blood
	--]]
	if flag_24 > 0 then
		Blood.spray(param_28, param_29, flag_24, param_30, Blood.of(param_31))
	end
end

local function felt(Felt) --[[ Line: 690 ]]
	local Felt_2

	if Felt == nil then
		Felt_2 = false
	else
		Felt_2 = Felt.Felt
	end

	return Felt_2
end

local function guessedHit(Direction_3) --[[ Line: 699 ]]
	--[[
	Upvalues:
		[1] = Sounds
		[2] = Sounds_2
		[3] = Blood
	--]]
	if Direction_3.Kind == "Flat" then
		Sounds.play(Sounds_2.Flat, Direction_3.Position, 0.5)
	else
		local position_6 = Direction_3.Position
		local Spray = Direction_3.Spray
		local model_9 = Direction_3.Model

		if Spray > 0 then
			Blood.spray(position_6, v_62, Spray, 7, Blood.of(model_9))
		end

		local flag_25 = Direction_3.Limb == "Torso" and true or Direction_3.Limb == "Head"

		if Direction_3.Stab then
			local v_62 = Sounds_2.Stab
		elseif flag_25 then
			local v_62 = Sounds_2.WoundHeavy
		else
			local v_62 = Sounds_2.Wound
		end

		Sounds.play(Direction_3.Direction, Direction_3.Position, 0.6)
	end
end

local entry_14 = setmetatable({}, {
	["updateStump"] = "k"
})

local function flareGlow(flag_26) --[[ Line: 713 ]]
	--[[
	Upvalues:
		[1] = TweenService
		[2] = entry_14
	--]]
	if typeof(flag_26) == "Instance" then
		for index_12, entry_15 in { "Katana", "Katana2" } do
			local flag_27 = flag_26:FindFirstChild(entry_15)

			if flag_27 == nil then
				continue
			end

			local Handle = flag_27:FindFirstChild("Handle")
			local BladeGlow = flag_27:FindFirstChild("BladeGlow")
			local Look = flag_27:GetAttribute("Look")
			local v_63

			if type(Look) == "string" then
				v_63 = string.find(Look, "BlueMuramasa", 1, true) ~= nil
			else
				v_63 = false
			end

			if (flag_26:GetAttribute("Boss") == true or v_63) and (Handle and (Handle:IsA("BasePart") and (BladeGlow and BladeGlow:IsA("BasePart")))) then
				v_63 = Instance.new("PointLight")
				v_63.Name = "DrinkFlash"
				v_63.Color = BladeGlow.Color
				v_63.Brightness = 4
				v_63.Range = 10
				v_63.Shadows = false
				v_63.Parent = Handle
				TweenService:Create(v_63, TweenInfo.new(0.7, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					["new"] = 0
				}):Play()
				task.delay(0.75, v_63.Destroy, v_63)
			end

			for index_13, Transparency in flag_27:GetChildren() do
				if Transparency.Name ~= "BladeGlow" or not Transparency:IsA("BasePart") then
					continue
				end

				v_63 = entry_14[Transparency] or Transparency.Transparency
				entry_14[Transparency] = v_63
				Transparency.Transparency = 0
				TweenService:Create(Transparency, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					["Pool"] = nil,
					["Transparency"] = v_63
				}):Play()
			end
		end
	end
end

local function roundTrip() --[[ Line: 752 ]]
	--[[
	Upvalues:
		[1] = localPlayer
	--]]
	local GetNetworkPing, v_64 = pcall(localPlayer.GetNetworkPing, localPlayer)
	return (not GetNetworkPing or (type(v_64) ~= "number" or v_64 ~= v_64)) and 0.3 or math.clamp(v_64, 0, 2)
end

local function kickSound(flag_28, flag_29: string, param_32: vector, value_43: number) --[[ Line: 758 ]]
	--[[
	Upvalues:
		[1] = Sounds
		[2] = Sounds_2
		[3] = SwordConfig
	--]]
	if flag_28 then
		flag_28.Played = flag_29
	end

	local v_65

	if flag_29 == "Thud" then
		v_65 = Sounds_2.Kick
	else
		v_65 = Sounds_2.KickMiss
	end

	Sounds.play(v_65, param_32, value_43 * SwordConfig.Kick.SoundVolume)
end

local function kickStarted(param_33: userdata, value_44: number) --[[ Line: 766 ]]
	--[[
	Upvalues:
		[1] = collection
		[2] = localPlayer
	--]]
	for index_14 = #collection, 1, -1 do
		if value_44 - collection[index_14].StartedAt <= 5 then
			continue
		end

		table.remove(collection, index_14)
	end

	local stateTableState = {
		["Model"] = nil,
		["FindFirstAncestorOfClass"] = nil,
		nil,
		["Bot"] = false,
		["OutfitLook"] = nil,
		["string"] = false,
		["JSONDecode"] = nil,
		["pcall"] = nil,
		["Kicker"] = param_33,
		["Mine"] = param_33 == localPlayer.Character,
		["StartedAt"] = value_44
	}
	table.insert(collection, stateTableState)
	return stateTableState
end

local function kickLanded(flag_30: userdata, Launched) --[[ Line: 778 ]]
	--[[
	Upvalues:
		[1] = collection
		[2] = kickStarted
		[3] = SwordConfig
		[4] = Sounds
		[5] = Sounds_2
	--]]
	local v_66 = nil

	for index_15, collection_9 in collection do
		if collection_9.Kicker ~= flag_30 or collection_9.Landed then
			continue
		end

		v_66 = collection_9
		break
	end

	local WordAt = v_66 or kickStarted(flag_30, os.clock() - SwordConfig.Kick.HitAt)
	WordAt.Landed = true
	v_66 = Launched.Guess
	local _

	if v_66 then
		if v_66.Lands then
			if v_66.Hit then
				if WordAt then
					WordAt.Played = "Thud"
				end

				Sounds.play(Sounds_2.Kick, v_66.At, 1 * SwordConfig.Kick.SoundVolume)
				return
			elseif Launched.Launched then
				if WordAt then
					WordAt.Played = "Thud"
				end

				Sounds.play(Sounds_2.Kick, Launched.Launched, 0.6 * SwordConfig.Kick.SoundVolume)
			else
				if WordAt then
					WordAt.Played = "Miss"
				end

				Sounds.play(Sounds_2.KickMiss, v_66.At, 0.6 * SwordConfig.Kick.SoundVolume)
			end
		else
			return
		end
	elseif WordAt.Word == "Thud" and WordAt.WordAt then
		if WordAt then
			WordAt.Played = "Thud"
		end

		Sounds.play(Sounds_2.Kick, WordAt.WordAt, 1 * SwordConfig.Kick.SoundVolume)
		return
	elseif Launched.Launched then
		if WordAt then
			WordAt.Played = "Thud"
		end

		Sounds.play(Sounds_2.Kick, Launched.Launched, 0.6 * SwordConfig.Kick.SoundVolume)
	elseif WordAt.Word == "Miss" and WordAt.WordAt then
		if WordAt then
			WordAt.Played = "Miss"
		end

		Sounds.play(Sounds_2.KickMiss, WordAt.WordAt, 0.6 * SwordConfig.Kick.SoundVolume)
	end
end

local function kickHeard(flag_31, flag_32: string, param_34: vector) --[[ Line: 811 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = collection
		[3] = SwordConfig
		[4] = Sounds
		[5] = Sounds_2
	--]]
	local value_45 = flag_32 == "Thud" and 1 or 0.6
	local value_46 = os.clock()
	local localPlayer_2 = localPlayer
	local v_67, flag_33 = pcall(localPlayer.GetNetworkPing, localPlayer_2)
	localPlayer_2 = (not v_67 or (type(flag_33) ~= "number" or flag_33 ~= flag_33)) and 0.3 or math.clamp(flag_33, 0, 2)
	flag_33 = (1 / 0)
	local flag_34

	for index_16, collection_10 in collection do
		if collection_10.Kicker ~= flag_31 or collection_10.Heard then
			continue
		end

		local v_68 = value_46 - (collection_10.StartedAt + SwordConfig.Kick.HitAt + (not collection_10.Mine and 0 or localPlayer_2))
		flag_34 = math.abs(v_68)

		if flag_34 < flag_33 and flag_34 <= (not collection_10.Mine and 0 or localPlayer_2) + 0.35 then
			v_67 = collection_10
			flag_33 = flag_34
		end
	end

	if nil == nil then
		if flag_32 == "Thud" then
			local Kick_2 = Sounds_2.Kick
		else
			local KickMiss = Sounds_2.KickMiss
		end

		Sounds.play(flag_33, param_34, value_45 * SwordConfig.Kick.SoundVolume)
		return
	else
		v_67.Heard = true

		if v_67.Played == "Thud" or v_67.Played == "Miss" and flag_32 == "Miss" then
			return
		elseif v_67.Played == "Miss" then
			if v_67 then
				v_67.Played = "Thud"
			end

			Sounds.play(Sounds_2.Kick, param_34, 1 * SwordConfig.Kick.SoundVolume)
			return
		elseif v_67.Landed then
			if v_67 then
				v_67.Played = flag_32
			end

			if flag_32 == "Thud" then
				local Kick_3 = Sounds_2.Kick
			else
				local KickMiss_2 = Sounds_2.KickMiss
			end

			Sounds.play(flag_33, param_34, value_45 * SwordConfig.Kick.SoundVolume)
		else
			v_67.Word = flag_32
			v_67.WordAt = param_34
		end
	end
end

local function onCombat(flag_35: string, entityState) --[[ Line: 842 ]]
	--[[
	Upvalues:
		[1] = TempleExit
		[2] = Sounds
		[3] = localPlayer
		[4] = SwordController
		[5] = sparks
		[6] = Clash
		[7] = CameraLock
		[8] = HitGuess
		[9] = bloodyBlade
		[10] = SwordConfig
		[11] = Blood
		[12] = dropLimb
		[13] = Sounds_2
		[14] = Effects
		[15] = WalkEase
		[16] = ImpactFrame
		[17] = stain
		[18] = flareGlow
		[19] = Dash
		[20] = Kick
		[21] = kickHeard
		[22] = Shockwave
	--]]
	if type(entityState) ~= "table" then
		return
	end

	if TempleExit.effectHidden(entityState) then
		return
	end

	local position_7 = entityState.Position

	if typeof(position_7) ~= "Vector3" then
		return
	end

	local flag_36 = nil

	for index_17, entry_16 in {
		"Model",
		"Attacker",
		"Victim",
		"A",
		"B"
	} do
		local flag_37 = entityState[entry_16]

		if typeof(flag_37) ~= "Instance" or not flag_37:IsA("Model") then
			continue
		end

		flag_36 = flag_37
		break
	end

	local function playSound(param_35, param_36: vector, param_37: number, param_38: number?, param_39: number?) --[[ Line: 861 ]]
		--[[
		Upvalues:
			[1] = Sounds
			[2] = flag_36
		--]]
		return Sounds.play(param_35, param_36, param_37, param_38, param_39, flag_36)
	end

	local Direction_4 = typeof(entityState.Direction) ~= "Vector3" and Vector3.new(0, 1, 0) or entityState.Direction
	local Victim_2 = entityState.Victim
	local v_69

	if typeof(Victim_2) == "Instance" then
		v_69 = entityState.Victim
	else
		v_69 = nil
	end

	local Limb = entityState.Limb
	local Limb_2

	if type(Limb) == "string" then
		Limb_2 = entityState.Limb
	else
		Limb_2 = nil
	end

	if flag_35 == "Clash" then
		local character_2 = localPlayer.Character
		local flag_38

		if character_2 == nil then
			flag_38 = false
		else
			flag_38 = entityState.A == character_2 and true or entityState.B == character_2
		end

		local v_70

		if entityState.A == character_2 then
			v_70 = entityState.B
		else
			v_70 = entityState.A
		end

		local flag_39

		if flag_38 then
			local value_47 = os.clock()

			if typeof(v_70) ~= "Instance" then
				v_70 = nil
			end

			flag_39 = value_47 - SwordController.guessedWith(v_70) < 0.35
		else
			flag_39 = flag_38
		end

		if not flag_39 then
			sparks(position_7, entityState.Strength or 5, flag_36)

			if flag_38 then
				local flag_40 = entityState.A == character_2
				local v_71

				if flag_40 then
					v_71 = entityState.KnockA
				else
					v_71 = entityState.KnockB
				end

				local v_72

				if flag_40 then
					v_72 = entityState.RadiusA
				else
					v_72 = entityState.RadiusB
				end

				local v_73

				if flag_40 then
					v_73 = entityState.RecoverA
				else
					v_73 = entityState.RecoverB
				end

				local v_74

				if flag_40 then
					v_74 = entityState.MostA
				else
					v_74 = entityState.MostB
				end

				if typeof(v_71) == "Vector3" then
					local RadiusA = type(v_72) ~= "number" and 1.5 or v_72

					if type(v_73) ~= "number" then
						v_73 = Clash.Recover
					end

					local v_75

					if flag_40 then
						v_75 = entityState.SettleA
					else
						v_75 = entityState.SettleB
					end

					local v_76 = v_75 == true
					local v_77

					if flag_40 then
						v_77 = entityState.WhichA
					else
						v_77 = entityState.WhichB
					end

					if type(v_74) ~= "number" then
						v_74 = nil
					end

					SwordController.knock(v_71, RadiusA, v_73, v_76, v_77, v_74)
				end
			end
		end

		if flag_38 then
			CameraLock.shake(0.12)
		end
	elseif flag_35 == "Cut" then
		local character_3 = localPlayer.Character
		local flag_41

		if character_3 == nil then
			flag_41 = false
		else
			flag_41 = entityState.Attacker == character_3
		end

		local flag_42

		if character_3 == nil then
			flag_42 = false
		else
			flag_42 = entityState.Victim == character_3
		end

		local Felt_3

		if flag_41 and not flag_42 then
			Felt_3 = HitGuess.claim(v_69, Limb_2, flag_35)
		else
			Felt_3 = nil
		end

		bloodyBlade(entityState, SwordConfig.BladeBlood.Cut)
		local flag_43 = HitGuess.sprayLeft(Felt_3, 24)

		if flag_43 > 0 then
			Blood.spray(position_7, Direction_4, flag_43, 12, Blood.of(v_69))
		end

		if v_69 and (Limb_2 and (Limb_2 ~= "Torso" and Limb_2 ~= "Head")) then
			dropLimb(v_69, Limb_2, entityState)
		end

		Sounds.play(Sounds_2.Cut, position_7, 0.9, nil, nil, flag_36)
		local flag_44

		if flag_41 then
			local Felt_4

			if Felt_3 == nil then
				Felt_4 = false
			else
				Felt_4 = Felt_3.Felt
			end

			flag_44 = not Felt_4
		else
			flag_44 = flag_41
		end

		local HitStopCut = Effects.HitStopCut
		local ShakeOnCut = Effects.ShakeOnCut

		if flag_44 or flag_42 then
			SwordController.hitStop(HitStopCut)
			CameraLock.shake(ShakeOnCut)
			local value_48 = -SwordConfig.Camera.Punch
			local value_49 = ShakeOnCut / Effects.ShakeOnCut
			CameraLock.punch(value_48 * math.clamp(value_49, 0.4, 1.4))
		end

		if flag_42 and not flag_41 then
			SwordController.struck()
			WalkEase.lose()
		end

		if flag_41 then
			ImpactFrame.play(position_7)
		end
	elseif flag_35 == "Wound" then
		local character_4 = localPlayer.Character
		local flag_45

		if character_4 == nil then
			flag_45 = false
		else
			flag_45 = entityState.Attacker == character_4
		end

		local flag_46

		if character_4 == nil then
			flag_46 = false
		else
			flag_46 = entityState.Victim == character_4
		end

		local Felt_5

		if flag_45 and not flag_46 then
			Felt_5 = HitGuess.claim(v_69, Limb_2, flag_35)
		else
			Felt_5 = nil
		end

		bloodyBlade(entityState, SwordConfig.BladeBlood.Wound)
		local Depth = entityState.Depth
		local Depth_2

		if type(Depth) == "string" then
			Depth_2 = entityState.Depth
		else
			Depth_2 = nil
		end

		local v_78 = Depth_2 == "Deep" and 16 or (Depth_2 == "Shallow" and 5 or 9)
		local flag_47 = HitGuess.sprayLeft(Felt_5, v_78)

		if flag_47 > 0 then
			Blood.spray(position_7, Direction_4, flag_47, 7, Blood.of(v_69))
		end

		if v_69 and Limb_2 then
			stain(v_69, Limb_2, position_7, Direction_4, entityState.Stab == true, Depth_2)
		end

		local flag_48 = Limb_2 == "Torso" and true or Limb_2 == "Head"

		if not Felt_5 or Felt_5.Kind ~= "Wound" then
			local v_79

			if entityState.Stab then
				v_79 = Sounds_2.Stab
			elseif flag_48 then
				v_79 = Sounds_2.WoundHeavy
			else
				v_79 = Sounds_2.Wound
			end

			Sounds.play(v_79, position_7, 0.6, nil, nil, flag_36)
		end

		local flag_49

		if flag_45 then
			local Felt_6

			if Felt_5 == nil then
				Felt_6 = false
			else
				Felt_6 = Felt_5.Felt
			end

			flag_49 = not Felt_6
		else
			flag_49 = flag_45
		end

		local v_80 = Effects.HitStopCut * 0.6
		local value_50 = Effects.ShakeOnCut * 0.5

		if flag_49 or flag_46 then
			SwordController.hitStop(v_80)
			CameraLock.shake(value_50)
			local value_51 = -SwordConfig.Camera.Punch
			local value_52 = value_50 / Effects.ShakeOnCut
			CameraLock.punch(value_51 * math.clamp(value_52, 0.4, 1.4))
		end

		if flag_46 and not flag_45 then
			SwordController.struck()
			WalkEase.lose()
		end
	elseif flag_35 == "Kill" then
		local character_5 = localPlayer.Character
		local flag_50

		if character_5 == nil then
			flag_50 = false
		else
			flag_50 = entityState.Attacker == character_5
		end

		local flag_51

		if character_5 == nil then
			flag_51 = false
		else
			flag_51 = entityState.Victim == character_5
		end

		local Felt_7

		if flag_50 and not flag_51 then
			Felt_7 = HitGuess.claim(v_69, Limb_2, flag_35)
		else
			Felt_7 = nil
		end

		bloodyBlade(entityState, SwordConfig.BladeBlood.Kill)
		local flag_52 = HitGuess.sprayLeft(Felt_7, 46)

		if flag_52 > 0 then
			Blood.spray(position_7, Direction_4, flag_52, 14, Blood.of(v_69))
		end

		if v_69 and Limb_2 then
			stain(v_69, Limb_2, position_7, Direction_4, entityState.Stab == true)
		end

		local v_81

		if entityState.Stab then
			v_81 = Sounds_2.StabHeavy
		else
			v_81 = Sounds_2.Kill
		end

		Sounds.play(v_81, position_7, 1, 0.05, nil, flag_36)
		local flag_53

		if flag_50 then
			local Felt_8

			if Felt_7 == nil then
				Felt_8 = false
			else
				Felt_8 = Felt_7.Felt
			end

			flag_53 = not Felt_8
		else
			flag_53 = flag_50
		end

		local HitStopKill = Effects.HitStopKill
		local value_53 = Effects.ShakeOnCut * 1.6

		if flag_53 or flag_51 then
			SwordController.hitStop(HitStopKill)
			CameraLock.shake(value_53)
			local value_54 = -SwordConfig.Camera.Punch
			local value_55 = value_53 / Effects.ShakeOnCut
			CameraLock.punch(value_54 * math.clamp(value_55, 0.4, 1.4))
		end

		if flag_50 and not flag_51 then
			SwordController.killed()
		end
	elseif flag_35 == "Flat" then
		local character_6 = localPlayer.Character
		local flag_54

		if character_6 == nil then
			flag_54 = false
		else
			flag_54 = entityState.Attacker == character_6
		end

		if character_6 ~= nil then
			local v_82 = entityState.Victim == character_6
		end

		if not (flag_54 and HitGuess.claim(v_69, nil, flag_35)) then
			Sounds.play(Sounds_2.Flat, position_7, 0.5, nil, nil, flag_36)
		end
	elseif flag_35 == "Drink" then
		flareGlow(entityState.Model)
	elseif flag_35 == "BledOut" then
		Blood.spray(position_7, Vector3.new(0, 1, 0), 12, 3, Blood.of(v_69))
	elseif flag_35 == "PoiseBreak" then
		Sounds.play(Sounds_2.PoiseBreak, position_7, 1, 0.05, nil, flag_36)

		if v_69 == localPlayer.Character then
			CameraLock.shake(0.3)
			CameraLock.punch(-SwordConfig.Camera.Punch)
		end
	elseif flag_35 == "Dash" then
		Dash.puff(position_7, Direction_4)
		Sounds.play(Sounds_2.Dash, position_7, 0.5, nil, nil, flag_36)
	elseif flag_35 == "Kick" then
		local model_10 = entityState.Model

		if typeof(model_10) == "Instance" and model_10 ~= localPlayer.Character then
			local Leg = entityState.Leg

			if type(Leg) == "string" then
				Kick.started(model_10, entityState.Leg)
			end
		end
	elseif flag_35 == "Kicked" then
		local character_7 = localPlayer.Character
		local flag_55

		if character_7 == nil then
			flag_55 = false
		else
			flag_55 = entityState.Attacker == character_7
		end

		local flag_56

		if character_7 == nil then
			flag_56 = false
		else
			flag_56 = entityState.Victim == character_7
		end

		kickHeard(entityState.Attacker, "Thud", position_7)

		if v_69 then
			v_69 = v_69:FindFirstChild("HumanoidRootPart")
		end

		if v_69 then
			Dash.puff(v_69.Position, -Direction_4)
		end

		local Body_2 = entityState.Body

		if typeof(Body_2) == "Instance" then
			Blood.spray(position_7, Direction_4 + Vector3.new(0, 0.6, 0), 14, 12)
		end

		if flag_56 then
			local Push = entityState.Push
			local Push_2

			if type(Push) == "number" then
				Push_2 = entityState.Push
			else
				Push_2 = nil
			end

			Kick.shoved(Direction_4, Push_2)
			SwordController.struck()
			WalkEase.lose()
		end

		local HitStop = SwordConfig.Kick.HitStop
		local Shake = SwordConfig.Kick.Shake

		if flag_55 or flag_56 then
			SwordController.hitStop(HitStop)
			CameraLock.shake(Shake)
			local value_56 = -SwordConfig.Camera.Punch
			local value_57 = Shake / Effects.ShakeOnCut
			CameraLock.punch(value_56 * math.clamp(value_57, 0.4, 1.4))
		end
	elseif flag_35 == "Breaker" then
		local Radius = type(entityState.Radius) ~= "number" and 30 or entityState.Radius
		Shockwave.burst(position_7, Radius)
		Sounds.play(Sounds_2.BossBreaker, position_7, 1.5, 0.05, 0.6, flag_36)
		local character_8 = localPlayer.Character
		local v_83

		if character_8 then
			v_83 = character_8:FindFirstChild("HumanoidRootPart")
		else
			v_83 = character_8
		end

		local Victims = entityState.Victims
		local Speeds = entityState.Speeds

		if v_83 and (type(Victims) == "table" and type(Speeds) == "table") then
			for index_18, Victim_3 in Victims do
				if Victim_3 ~= character_8 then
					continue
				end

				local v_84 = v_83.Position - position_7
				local v_85 = tonumber(Speeds[index_18]) or 60
				local v_86 = tonumber(entityState.PushTime) or 0.5
				Kick.thrown(v_84, v_85, v_86, tonumber(entityState.Hop) or 20)
				Dash.puff(v_83.Position, -v_84)
				SwordController.struck()
				WalkEase.lose()
			end
		end

		if v_83 and (v_83.Position - position_7).Magnitude <= Radius * 1.5 then
			CameraLock.shake(0.6)
			CameraLock.punch(-SwordConfig.Camera.Punch * 1.4)
		end
	elseif flag_35 == "BossWave" then
		local Start = entityState.Start
		local Speed = entityState.Speed
		local Range = entityState.Range

		if type(Start) == "number" and (type(Speed) == "number" and type(Range) == "number") then
			Shockwave.wave(position_7, Start, Speed, Range)
		end

		Sounds.play(Sounds_2.BossSlam, position_7, 2, 0.05, 0.5, flag_36)
		local v_87 = localPlayer.Character

		if v_87 then
			v_87 = v_87:FindFirstChild("HumanoidRootPart")
		end

		if v_87 then
			local value_58 = (v_87.Position - position_7).Magnitude / 70
			local value_59 = 1 - math.clamp(value_58, 0, 1)

			if value_59 > 0 then
				CameraLock.shake(value_59 * 0.45 + 0.15)
			end
		end
	elseif flag_35 == "WaveHit" then
		Blood.spray(position_7, Direction_4 + Vector3.new(0, 1, 0), 26, 12, Blood.of(v_69))
		Sounds.play(Sounds_2.WoundHeavy, position_7, 1, 0.05, nil, flag_36)

		if v_69 and v_69 == localPlayer.Character then
			Kick.thrown(Direction_4, 35, 0.3, 22)
			SwordController.struck()
			WalkEase.lose()
			local value_60 = Effects.ShakeOnCut * 1.6
			SwordController.hitStop(Effects.HitStopKill)
			CameraLock.shake(value_60)
			local value_61 = -SwordConfig.Camera.Punch
			local value_62 = value_60 / Effects.ShakeOnCut
			CameraLock.punch(value_61 * math.clamp(value_62, 0.4, 1.4))
		end
	elseif flag_35 == "PulledBack" then
		local v_88 = localPlayer.Character

		if v_88 then
			v_88 = v_88:FindFirstChild("HumanoidRootPart")
		end

		if v_88 then
			for index_19, Name_2 in v_88:GetChildren() do
				if not Name_2:IsA("LinearVelocity") or Name_2.Name ~= "DashPush" and Name_2.Name ~= "KickShove" then
					continue
				end

				Name_2:Destroy()
			end

			v_88.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
		end
	elseif flag_35 == "KickMissed" then
		kickHeard(entityState.Attacker, "Miss", position_7)
	end
end

local function start() --[[ Line: 1046 ]]
	--[[
	Upvalues:
		[1] = SwordController
		[2] = sparks
		[3] = CameraLock
		[4] = HitGuess
		[5] = guessedHit
		[6] = SwordConfig
		[7] = Effects
		[8] = Kick
		[9] = TempleExit
		[10] = kickStarted
		[11] = Sounds
		[12] = Sounds_2
		[13] = BodyAnimator
		[14] = localPlayer
		[15] = kickLanded
		[16] = CollectionService
		[17] = watch
		[18] = entry_7
		[19] = entryTable
		[20] = entryState
		[21] = entryData
		[22] = ReplicatedStorage
		[23] = onCombat
	--]]
	SwordController.onPredictedClash(function(param_40, param_41) --[[ Line: 1047 ]]
		--[[
		Upvalues:
			[1] = sparks
			[2] = SwordController
			[3] = CameraLock
		--]]
		sparks(param_40, SwordController.speed())
		CameraLock.shake(0.12)
	end)
	HitGuess.start()
	HitGuess.onContact(guessedHit)
	HitGuess.onFeel(function(param_42, value_63) --[[ Line: 1054 ]]
		--[[
		Upvalues:
			[1] = SwordController
			[2] = CameraLock
			[3] = SwordConfig
			[4] = Effects
		--]]
		SwordController.hitStop(param_42)
		CameraLock.shake(value_63)
		local value_64 = -SwordConfig.Camera.Punch
		local value_65 = value_63 / Effects.ShakeOnCut
		CameraLock.punch(value_64 * math.clamp(value_65, 0.4, 1.4))
	end)
	Kick.onStarted(function(flag_57, param_43) --[[ Line: 1057 ]]
		--[[
		Upvalues:
			[1] = TempleExit
			[2] = kickStarted
			[3] = Sounds
			[4] = Sounds_2
		--]]
		if not TempleExit.hides(flag_57) then
			kickStarted(flag_57, os.clock())
			Sounds.play(Sounds_2.KickSwing, param_43, 0.4, nil, nil, flag_57)
		end
	end)
	BodyAnimator.onSwing(function(flag_58, param_44, flag_59) --[[ Line: 1065 ]]
		--[[
		Upvalues:
			[1] = localPlayer
			[2] = Sounds_2
			[3] = CameraLock
			[4] = SwordConfig
		--]]
		if flag_58 == localPlayer.Character and Sounds_2.HeavySwingSpeed <= flag_59 then
			CameraLock.punch(SwordConfig.Camera.SwingFov)
		end
	end)
	Kick.onLanded(kickLanded)

	for index_20, entry_17 in CollectionService:GetTagged("Fighter") do
		watch(entry_17)
	end

	CollectionService:GetInstanceAddedSignal("Fighter"):Connect(watch)
	CollectionService:GetInstanceRemovedSignal("Fighter"):Connect(function(param_45) --[[ Line: 1075 ]]
		--[[
		Upvalues:
			[1] = entry_7
			[2] = entryTable
			[3] = entryState
			[4] = entryData
		--]]
		local collection_11 = entry_7[param_45]

		if collection_11 ~= nil then
			entry_7[param_45] = nil

			for index_21, collection_12 in collection_11 do
				collection_12:Disconnect()
			end
		end

		entryTable[param_45] = nil
		entryState[param_45] = nil
		entryData[param_45] = nil
	end)
	task.spawn(function() --[[ Line: 1081 ]]
		--[[
		Upvalues:
			[1] = ReplicatedStorage
			[2] = onCombat
		--]]
		ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Combat").OnClientEvent:Connect(onCombat)
	end)
end
v_1.start = start

return v_1
