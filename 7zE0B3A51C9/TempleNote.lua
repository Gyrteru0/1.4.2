-- [[ game.StarterPlayer.StarterPlayerScripts.Client.TempleNote ]]
-- Decompiled with x2125.xyz
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Await = require(script.Parent.Await)
local DojoBooks = require(script.Parent.DojoBooks)
local Language = require(script.Parent.Language)
local NotePaper = require(script.Parent.NotePaper)
local t = Language.t
local v_1 = {}
local color = Color3.fromRGB(52, 52, 56)
local localPlayer = Players.LocalPlayer
local flag = nil
local gui = nil
local value = nil
local TempleNote = nil
local position = nil
local capturedVar_u_2 = nil
local flag_2 = nil
local flag_3 = false
local value_2 = CFrame.new(0, 0.6900000238418579, -0.034999999776482583) * CFrame.Angles(0, (math.pi / 2), 0)

local function piece(param: userdata, param_2: string, size: vector, color_2: userdata, param_3, cframe: userdata, param_4: userdata) --[[ Line: 83 ]]
	local part = Instance.new("Part")
	part.Name = param_2
	part.Size = size
	part.Color = color_2
	part.Material = param_3
	part.TopSurface = Enum.SurfaceType.Smooth
	part.BottomSurface = Enum.SurfaceType.Smooth
	part.Anchored = false
	part.Massless = true
	part.CanCollide = false
	part.CanQuery = false
	part.CanTouch = false
	part.CastShadow = false
	part.CFrame = cframe
	local WeldConstraint = Instance.new("WeldConstraint")
	WeldConstraint.Part0 = param_4
	WeldConstraint.Part1 = part
	WeldConstraint.Parent = part
	part.Parent = param
	return part
end

local function findBoard(param_5: userdata) --[[ Line: 112 ]]
	local SeamStrip = param_5:FindFirstChild("SeamStrip")

	if SeamStrip == nil or not SeamStrip:IsA("BasePart") then
		return nil, nil
	end

	for index, gui_2 in param_5:GetChildren() do
		if not gui_2:IsA("BasePart") or gui_2.Name ~= "Leaf" then
			continue
		end

		local size_2 = gui_2.Size
		local cFrame = gui_2.CFrame:PointToObjectSpace(SeamStrip.Position)
		local flag_4 = math.abs(cFrame.X) - size_2.X / 2
		local value_3 = math.abs(flag_4) < 0.5
		flag_4 = cFrame.Y - SeamStrip.Size.Y / 2 - -size_2.Y / 2

		if value_3 and (math.abs(flag_4) < 0.5 and size_2.X > 3.75) then
			local value_4 = cFrame.X < 0 and -1 or 1
			value_3 = cFrame.Z < 0 and -1 or 1
			cFrame = CFrame.new(value_4 * (size_2.X / 2 - 2.5), -size_2.Y / 2 + 4.9, value_3 * (size_2.Z / 2 + 0.01 + 0.009999999776482582))

			if value_3 < 0 then
				local identity = CFrame.identity
			else
				local v_3 = CFrame.Angles(0, math.pi, 0)
			end

			return gui_2, cFrame * value_3 * CFrame.Angles(0, 0, -0.05235987755982989)
		end
	end

	return nil, nil
end

local function write(param_6: userdata) --[[ Line: 137 ]]
	--[[
	Upvalues:
		[1] = NotePaper
		[2] = t
		[3] = DojoBooks
	--]]
	local Writing_2 = param_6:FindFirstChild("Writing")

	if Writing_2 then
		Writing_2:Destroy()
	end

	local Writing = Instance.new("SurfaceGui")
	Writing.Name = "Writing"
	Writing.Face = Enum.NormalId.Front
	Writing.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize
	Writing.CanvasSize = Vector2.new(500, 680)
	Writing.LightInfluence = 1
	Writing.ClipsDescendants = true
	Writing.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	local frame = Instance.new("Frame")
	frame.Size = UDim2.fromScale(1, 1)
	frame.BackgroundTransparency = 1
	frame.Parent = Writing
	NotePaper.decorate(frame)

	local function line(param_7: string, text: string, param_8: number, param_9: number, param_10: number) --[[ Line: 155 ]]
		--[[
		Upvalues:
			[1] = NotePaper
			[2] = frame
		--]]
		local label = Instance.new("TextLabel")
		label.Name = param_7
		label.BackgroundTransparency = 1
		label.Position = UDim2.fromScale(0.12, param_8)
		label.Size = UDim2.fromScale(0.76, param_9)
		label.FontFace = NotePaper.font(text)
		label.Text = text
		label.TextColor3 = NotePaper.Ink
		label.TextTransparency = 0.05
		label.TextWrapped = true
		label.TextScaled = true
		label.TextXAlignment = Enum.TextXAlignment.Left
		label.TextYAlignment = Enum.TextYAlignment.Top
		local UITextSizeConstraint = Instance.new("UITextSizeConstraint")
		UITextSizeConstraint.MinTextSize = 10
		UITextSizeConstraint.MaxTextSize = param_10
		UITextSizeConstraint.Parent = label
		label.Parent = frame
	end

	line("Title", t(DojoBooks.Topics.TempleNote.Title), 0.17, 0.24, 42)
	line("Hint", DojoBooks.pages("TempleNote")[1], 0.44, 0.45, 38)
	Writing.Parent = param_6
end

local function words() --[[ Line: 180 ]]
	--[[
	Upvalues:
		[1] = position
		[2] = write
		[3] = flag_2
		[4] = t
	--]]
	if position then
		write(position)
	end

	if flag_2 then
		flag_2.ActionText = t("Read")
		flag_2.ObjectText = t("NOTE")
	end
end

local function clear() --[[ Line: 190 ]]
	--[[
	Upvalues:
		[1] = TempleNote
		[2] = position
		[3] = capturedVar_u_2
		[4] = flag_2
		[5] = flag_3
	--]]
	if TempleNote then
		TempleNote:Destroy()
	end

	TempleNote = nil
	position = nil
	capturedVar_u_2 = nil
	flag_2 = nil
	flag_3 = false
end

local function build() --[[ Line: 197 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = gui
		[3] = value
		[4] = piece
		[5] = NotePaper
		[6] = color
		[7] = value_2
		[8] = position
		[9] = capturedVar_u_2
		[10] = flag_3
		[11] = flag_2
		[12] = write
		[13] = t
		[14] = TempleNote
	--]]
	if flag ~= nil and (gui ~= nil and (gui.Parent ~= nil and value ~= nil)) then
		local position_2 = gui
		local TempleNote_2 = Instance.new("Model")
		TempleNote_2.Name = "TempleNote"
		local value_5 = position_2.CFrame * value
		local flag_5 = piece(TempleNote_2, "Note", Vector3.new(1.25, 1.7, 0.02), NotePaper.Paper, Enum.Material.SmoothPlastic, value_5, position_2)
		local v_4 = piece(TempleNote_2, "Pin", Vector3.new(0.05, 0.13, 0.13), color, Enum.Material.Metal, value_5 * value_2, flag_5)
		v_4.Shape = Enum.PartType.Cylinder
		capturedVar_u_2 = v_4
		flag_5:SetAttribute("Topic", "TempleNote")
		flag_5:SetAttribute("Kind", "Note")
		local Read = Instance.new("ProximityPrompt")
		Read.Name = "Read"
		Read.HoldDuration = 0
		Read.MaxActivationDistance = 8
		Read.RequiresLineOfSight = true
		Read.PromptShown:Connect(function() --[[ Line: 216 ]]
			--[[
			Upvalues:
				[1] = flag_3
			--]]
			flag_3 = true
		end)
		Read.PromptHidden:Connect(function() --[[ Line: 219 ]]
			--[[
			Upvalues:
				[1] = flag_3
			--]]
			flag_3 = false
		end)
		Read.Parent = flag_5

		if flag_5 then
			write(position)
		end

		if Read then
			flag_2.ActionText = t("Read")
			flag_2.ObjectText = t("NOTE")
		end

		TempleNote = TempleNote_2
		TempleNote_2.Parent = workspace
	end
end

local function refresh() --[[ Line: 229 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = TempleNote
		[3] = build
		[4] = position
		[5] = capturedVar_u_2
		[6] = flag_2
		[7] = flag_3
	--]]
	local flag_6 = localPlayer:GetAttribute("GhostBeaten") == true

	if flag_6 and TempleNote == nil then
		build()
	elseif not flag_6 and TempleNote then
		if TempleNote then
			TempleNote:Destroy()
		end

		TempleNote = nil
		position = nil
		capturedVar_u_2 = nil
		flag_2 = nil
		flag_3 = false
	end
end

local function studioHook() --[[ Line: 238 ]]
	--[[
	Upvalues:
		[1] = flag_2
		[2] = flag_3
		[3] = localPlayer
		[4] = TempleNote
		[5] = position
		[6] = ReplicatedStorage
	--]]
	local StudioTempleNoteInput_2 = Instance.new("BindableFunction")
	StudioTempleNoteInput_2.Name = "StudioTempleNoteInput"

	local function getStateTable(self: string) --[[ Line: 241 ]]
		--[[
		Upvalues:
			[1] = flag_2
			[2] = flag_3
			[3] = localPlayer
			[4] = TempleNote
			[5] = position
		--]]
		if self == "Read" then
			if flag_2 == nil or not flag_3 then
				return { "the prompt isn\'t showing (too far, out of sight, or no note)" }
			end

			flag_2:InputHoldBegin()
			task.wait(0.05)

			if flag_2 then
				flag_2:InputHoldEnd()
			end

			task.wait(0.1)
		end

		local v_5 = localPlayer.Character

		if v_5 then
			v_5 = v_5:FindFirstChild("HumanoidRootPart")
		end

		local v_6 = localPlayer:FindFirstChildOfClass("PlayerGui")

		if v_6 then
			v_6 = v_6:FindFirstChild("DojoBook")
		end

		local state_table = {
			["CanTouch"] = nil,
			["CastShadow"] = nil,
			["CFrame"] = nil,
			["WeldConstraint"] = nil,
			["Part0"] = nil,
			["Shown"] = TempleNote ~= nil
		}
		local cframe_2

		if position then
			cframe_2 = position.CFrame
		else
			cframe_2 = nil
		end

		state_table.Frame = cframe_2
		state_table.PromptShown = flag_3

		if v_5 and (v_5:IsA("BasePart") and position) then
			cframe_2 = (v_5.Position - position.Position).Magnitude * 10
			local v_7 = math.round(cframe_2) / 10
		else
			v_5 = nil
		end

		state_table.Distance = v_5
		local flag_7 = v_6 ~= nil and v_6:IsA("ScreenGui")

		if flag_7 then
			local Enabled = v_6.Enabled
		end

		state_table.Reading = flag_7
		return state_table
	end
	StudioTempleNoteInput_2.OnInvoke = getStateTable

	StudioTempleNoteInput_2.Parent = ReplicatedStorage
end

local function start() --[[ Line: 268 ]]
	--[[
	Upvalues:
		[1] = RunService
		[2] = flag_2
		[3] = flag_3
		[4] = localPlayer
		[5] = TempleNote
		[6] = position
		[7] = ReplicatedStorage
		[8] = Language
		[9] = words
		[10] = Await
		[11] = findBoard
		[12] = flag
		[13] = gui
		[14] = value
		[15] = refresh
		[16] = build
		[17] = capturedVar_u_2
	--]]
	if RunService:IsStudio() then
		local StudioTempleNoteInput = Instance.new("BindableFunction")
		StudioTempleNoteInput.Name = "StudioTempleNoteInput"

		local function getStateTable_2(self_2: string) --[[ Line: 241 ]]
			--[[
			Upvalues:
				[1] = flag_2
				[2] = flag_3
				[3] = localPlayer
				[4] = TempleNote
				[5] = position
			--]]
			if self_2 == "Read" then
				if flag_2 == nil or not flag_3 then
					return { "the prompt isn\'t showing (too far, out of sight, or no note)" }
				end

				flag_2:InputHoldBegin()
				task.wait(0.05)

				if flag_2 then
					flag_2:InputHoldEnd()
				end

				task.wait(0.1)
			end

			local v_8 = localPlayer.Character

			if v_8 then
				v_8 = v_8:FindFirstChild("HumanoidRootPart")
			end

			local v_9 = localPlayer:FindFirstChildOfClass("PlayerGui")

			if v_9 then
				v_9 = v_9:FindFirstChild("DojoBook")
			end

			local stateTableState = {
				["CanTouch"] = nil,
				["CastShadow"] = nil,
				["CFrame"] = nil,
				["WeldConstraint"] = nil,
				["Part0"] = nil,
				["Shown"] = TempleNote ~= nil
			}
			local cframe_3

			if position then
				cframe_3 = position.CFrame
			else
				cframe_3 = nil
			end

			stateTableState.Frame = cframe_3
			stateTableState.PromptShown = flag_3

			if v_8 and (v_8:IsA("BasePart") and position) then
				cframe_3 = (v_8.Position - position.Position).Magnitude * 10
				local v_10 = math.round(cframe_3) / 10
			else
				v_8 = nil
			end

			stateTableState.Distance = v_8
			local flag_8 = v_9 ~= nil and v_9:IsA("ScreenGui")

			if flag_8 then
				local Enabled_2 = v_9.Enabled
			end

			stateTableState.Reading = flag_8
			return stateTableState
		end
		StudioTempleNoteInput.OnInvoke = getStateTable_2

		StudioTempleNoteInput.Parent = ReplicatedStorage
	end

	Language.changed(words)
	task.spawn(function() --[[ Line: 273 ]]
		--[[
		Upvalues:
			[1] = Await
			[2] = findBoard
			[3] = RunService
			[4] = flag
			[5] = gui
			[6] = value
			[7] = localPlayer
			[8] = refresh
			[9] = TempleNote
			[10] = build
			[11] = position
			[12] = capturedVar_u_2
			[13] = flag_2
			[14] = flag_3
		--]]
		local flag_9 = Await.path(Await.arena(), "Temple", "Gate", "NightDoors", "RightLeaf")

		if not flag_9:IsA("Model") then
			return
		end

		local flag_10 = nil

		for index_2 = 1, 120 do
			local flag_11
			flag_11, flag_10 = findBoard(flag_9)

			if flag_11 then
				break
			end

			task.wait(0.5)
		end

		if nil == nil then
			if RunService:IsStudio() then
				warn("TempleNote: no board on the gate\'s right leaf to pin the note to")
			end

			return
		else
			flag = flag_9
			gui = flag_11
			value = flag_10
			localPlayer:GetAttributeChangedSignal("GhostBeaten"):Connect(refresh)
			flag_10 = localPlayer:GetAttribute("GhostBeaten") == true

			if flag_10 and TempleNote == nil then
				build()
			elseif not flag_10 and TempleNote then
				if TempleNote then
					TempleNote:Destroy()
				end

				TempleNote = nil
				position = nil
				capturedVar_u_2 = nil
				flag_2 = nil
				flag_3 = false
			end
		end
	end)
end
v_1.start = start

return v_1
