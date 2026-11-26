-- [[ game.StarterPlayer.StarterPlayerScripts.Client.Outposts ]]
-- Decompiled with x2125.xyz
local Players = game:GetService("Players")
local Shared = game:GetService("ReplicatedStorage"):WaitForChild("Shared")
local ArenaLayout = require(Shared.ArenaLayout)
local Outposts = require(Shared.Outposts)
local JapaneseText = require(script.Parent.JapaneseText)
local Language = require(script.Parent.Language)
local LiveFire = require(script.Parent.LiveFire)
local t = Language.t
local localPlayer = Players.LocalPlayer
local PICTURETable = {}
local color = Color3.fromRGB(246, 242, 232)
local color_2 = Color3.fromRGB(26, 24, 24)
local color_3 = Color3.fromRGB(196, 30, 34)
local color_4 = Color3.fromRGB(120, 116, 112)
local color_5 = Color3.fromRGB(8, 6, 6)
local config = {
	["Parent"] = nil,
	["HELD"] = nil,
	["workspace"] = nil,
	["Inactive"] = {
		["Model"] = nil,
		["IsA"] = nil,
		["bodyHolding"] = nil,
		["Kanji"] = color_4,
		["Cloth"] = color_4,
		["Fires"] = {}
	}
}
local configTable = {
	["Model"] = nil,
	["IsA"] = nil,
	["bodyHolding"] = nil,
	["Kanji"] = color_2,
	["Cloth"] = color_3,
	["Fires"] = {
		{
			["HumanoidRootPart"] = nil,
			["FindFirstChild"] = 1,
			["Colour"] = color_3
		}
	}
}
config.Active = configTable
local configState = {
	["Model"] = nil,
	["IsA"] = nil,
	["bodyHolding"] = nil,
	["Kanji"] = color_3,
	["Cloth"] = color_5,
	["Fires"] = {
		{
			["HumanoidRootPart"] = nil,
			["FindFirstChild"] = 1.1,
			["Colour"] = color_3
		},
		{
			["HumanoidRootPart"] = nil,
			["FindFirstChild"] = 1,
			["Colour"] = color_5
		}
	}
}
config.Held = configState
PICTURETable.LOOKS = config
PICTURETable.PAPER = color
PICTURETable.PICTURE = "MapOutpost"
PICTURETable.TEXT = "砦"

local function stateOf(self) --[[ Line: 72 ]]
	--[[
	Upvalues:
		[1] = Outposts
	--]]
	local flag = Outposts.stateOf(self.Key)

	if flag == nil or flag:GetAttribute("Active") ~= true then
		return "Inactive"
	end

	local Holder = flag:GetAttribute("Holder")
	return type(Holder) == "number" and Holder ~= 0 and "Held" or "Active"
end
PICTURETable.stateOf = stateOf

local liveFire = nil
local flag_2 = false

local function fire() --[[ Line: 84 ]]
	--[[
	Upvalues:
		[1] = flag_2
		[2] = liveFire
		[3] = LiveFire
	--]]
	if not flag_2 then
		flag_2 = true
		liveFire = LiveFire.new({ 0 })
	end

	return liveFire
end
PICTURETable.fire = fire

local function rangeOf(param) --[[ Line: 92 ]]
	--[[
	Upvalues:
		[1] = Outposts
		[2] = t
	--]]
	local v_1, v_2 = Outposts.rangeText(param)
	return t(v_1, v_2)
end

local function nameOf(Name: userdata) --[[ Line: 98 ]]
	local humanoid = Name:FindFirstChildOfClass("Humanoid")

	if humanoid and humanoid.DisplayName ~= "" then
		return humanoid.DisplayName
	else
		return Name.Name
	end
end

local entry = {}

local function bodyHolding(flag_3: string) --[[ Line: 106 ]]
	--[[
	Upvalues:
		[1] = Outposts
		[2] = Players
		[3] = entry
	--]]
	local Character = Outposts.stateOf(flag_3)
	local Holder_2

	if Character then
		Holder_2 = Character:GetAttribute("Holder")
	else
		Holder_2 = nil
	end

	if type(Holder_2) == "number" and Holder_2 ~= 0 then
		if Holder_2 > 0 then
			Character = Players:GetPlayerByUserId(Holder_2)

			if Character then
				return Character.Character
			else
				return nil
			end
		else
			Character = entry[flag_3]

			if Character and (Character.Parent and Character:GetAttribute(Outposts.HELD) == flag_3) then
				return Character
			end

			for index, entry_2 in workspace:GetChildren() do
				if not entry_2:IsA("Model") or entry_2:GetAttribute(Outposts.HELD) ~= flag_3 then
					continue
				end

				entry[flag_3] = entry_2
				return entry_2
			end

			return nil
		end
	else
		return nil
	end
end

local function holderBody(self_2: userdata?) --[[ Line: 129 ]]
	--[[
	Upvalues:
		[1] = Outposts
		[2] = Players
		[3] = bodyHolding
	--]]
	if self_2 == nil or not Outposts.on() then
		return nil
	else
		local HumanoidRootPart = self_2:FindFirstChild("HumanoidRootPart")
		local v_3 = Players:GetPlayerFromCharacter(self_2)
		local fightOf = Outposts.fightOf

		if not (HumanoidRootPart and HumanoidRootPart:IsA("BasePart")) then
			HumanoidRootPart = nil
		end

		local humanoid_2 = fightOf(self_2, v_3, HumanoidRootPart, (self_2:GetAttribute("Duel")))

		if humanoid_2 then
			fightOf = bodyHolding(humanoid_2)
		else
			fightOf = nil
		end

		if fightOf == nil or fightOf == self_2 then
			return nil
		else
			humanoid_2 = fightOf:FindFirstChildOfClass("Humanoid")

			if humanoid_2 and humanoid_2.Health > 0 then
				return fightOf
			else
				return nil
			end
		end
	end
end
PICTURETable.holderBody = holderBody

local function line(self_3: userdata?) --[[ Line: 145 ]]
	--[[
	Upvalues:
		[1] = Outposts
		[2] = localPlayer
		[3] = t
		[4] = bodyHolding
	--]]
	if self_3 == nil or not Outposts.on() then
		return nil
	else
		local value = workspace:GetServerTimeNow()
		local Name_2 = self_3:GetAttribute(Outposts.HELD)
		local OutpostLeaveAt, Time, HumanoidRootPartTable, state_table

		if type(Name_2) == "string" then
			OutpostLeaveAt = localPlayer:GetAttribute("OutpostLeaveAt")

			if type(OutpostLeaveAt) == "number" then
				HumanoidRootPartTable = {
					["rangeText"] = nil
				}
				state_table = OutpostLeaveAt - value
				OutpostLeaveAt = math.ceil(state_table)
				HumanoidRootPartTable.seconds = math.max(1, OutpostLeaveAt)
				return t("Outpost lost in {seconds}s", HumanoidRootPartTable)
			else
				HumanoidRootPartTable = Outposts.stateOf(Name_2)

				if HumanoidRootPartTable and HumanoidRootPartTable:GetAttribute("Paying") == true then
					return t("Outpost held")
				else
					return t("Outpost held: no challengers, no rewards")
				end
			end
		else
			HumanoidRootPartTable = self_3:FindFirstChild("HumanoidRootPart")

			if HumanoidRootPartTable == nil or not HumanoidRootPartTable:IsA("BasePart") then
				return nil
			end

			for index_2, Band in Outposts.all() do
				if not Outposts.inArea(Band, HumanoidRootPartTable.Position) then
					continue
				end

				Name_2 = Outposts.band(Band.Band)
				Time = Outposts.stateOf(Band.Key)

				if Name_2 == nil or Time == nil then
					return nil
				end

				state_table, OutpostLeaveAt = Outposts.rangeText(Name_2)
				local v_4 = t(state_table, OutpostLeaveAt)

				if Outposts.bandOf(localPlayer:GetAttribute("Level")) ~= Name_2 then
					return t("Outpost: {range} only", {
						["holderBody"] = nil,
						["range"] = v_4
					})
				end

				if Time:GetAttribute("Active") ~= true then
					return t("Outpost inactive: {count} players of {range} needed", {
						["Outpost lost in {seconds}s"] = nil,
						["holderBody"] = nil,
						["count"] = Name_2.Need,
						["range"] = v_4
					})
				end

				if localPlayer:GetAttribute("Peaceful") == true then
					return t("Outpost: PvP off")
				end

				Name_2 = bodyHolding(Band.Key)

				if Name_2 then
					local v_7 = {
						["holderBody"] = nil,
						["Outpost held"] = nil,
						["range"] = v_4
					}
					local humanoid_3 = Name_2:FindFirstChildOfClass("Humanoid")
					local v_6

					if humanoid_3 and humanoid_3.DisplayName ~= "" then
						v_6 = humanoid_3.DisplayName
					else
						v_6 = Name_2.Name
					end

					v_7.name = v_6
					return t("Outpost {range}: held by {name}", v_7)
				end

				if Time:GetAttribute("Contested") == true then
					return t("Outpost {range}: contested", {
						["holderBody"] = nil,
						["range"] = v_4
					})
				end

				local v_7 = Time:GetAttribute("CaptureFrom")

				if Time:GetAttribute("CaptureBy") == localPlayer.UserId then
					Time = type(v_7) == "number"
				else
					Time = false
				end

				if Time then
					Time = Outposts.Capture.Time - (value - v_7)
				else
					Time = Outposts.Capture.Time
				end

				state_table = {
					["holderBody"] = nil,
					["rangeText"] = nil,
					["range"] = v_4
				}
				v_4 = math.ceil(Time)
				state_table.seconds = math.clamp(v_4, 0, Outposts.Capture.Time)
				return t("Outpost {range}: capturing {seconds}s", state_table)
			end

			return nil
		end
	end
end
PICTURETable.line = line

local entryTable = {}
local raycastParams = RaycastParams.new()
raycastParams.FilterType = Enum.RaycastFilterType.Exclude

local function groundAt(param_2: number, param_3: number) --[[ Line: 201 ]]
	--[[
	Upvalues:
		[1] = ArenaLayout
		[2] = Players
		[3] = raycastParams
	--]]
	local value_2 = ArenaLayout.groundAt(param_2, param_3)
	local Arena = workspace:FindFirstChild("Arena")
	local v_8 = workspace:FindFirstChild("OutpostMarks")
	local v_9 = {}

	if v_8 then
		table.insert(v_9, v_8)
	end

	for index_3, entry_3 in { "Trees", "Bushes" } do
		if Arena then
			v_8 = Arena:FindFirstChild(entry_3)
		else
			v_8 = Arena
		end

		if not v_8 then
			continue
		end

		table.insert(v_9, v_8)
	end

	for index_4, Character_2 in Players:GetPlayers() do
		if not Character_2.Character then
			continue
		end

		table.insert(v_9, Character_2.Character)
	end

	raycastParams.FilterDescendantsInstances = v_9
	v_8 = value_2 + 60
	Arena = workspace:Raycast(Vector3.new(param_2, v_8, param_3), Vector3.new(0, -140, 0), raycastParams)

	if Arena then
		return Arena.Position.Y
	else
		return value_2
	end
end

local function part_2(size: vector, cframe: userdata, color_6: userdata, param_4: userdata, param_5) --[[ Line: 225 ]]
	local part = Instance.new("Part")
	part.Anchored = true
	part.CanCollide = false
	part.CanQuery = false
	part.CanTouch = false
	part.CastShadow = false
	part.Material = param_5 or Enum.Material.SmoothPlastic
	part.Size = size
	part.CFrame = cframe
	part.Color = color_6
	part.Parent = param_4
	return part
end

local function kanjiIn(param_6: userdata, param_7: string, param_8: number) --[[ Line: 242 ]]
	--[[
	Upvalues:
		[1] = JapaneseText
		[2] = PICTURETable
	--]]
	local flag_4 = JapaneseText.build(param_7, Color3.new(1, 1, 1))

	if flag_4 then
		local v_11 = Instance.new("ImageLabel")
		v_11.BackgroundTransparency = 1
		v_11.Size = UDim2.fromScale(1, 1)
		v_11.ScaleType = Enum.ScaleType.Fit
		v_11.ImageContent = Content.fromObject(flag_4)
		v_11.ZIndex = param_8
		v_11.Parent = param_6
		return v_11
	end

	local v_11 = Instance.new("TextLabel")
	v_11.BackgroundTransparency = 1
	v_11.Size = UDim2.fromScale(1, 1)
	v_11.Text = PICTURETable.TEXT
	v_11.TextScaled = true
	v_11.Font = Enum.Font.SourceSansBold
	v_11.ZIndex = param_8
	v_11.Visible = param_7 == PICTURETable.PICTURE
	v_11.Parent = param_6
	return v_11
end

local function tint(color_7: userdata, imageColor: userdata) --[[ Line: 266 ]]
	if color_7:IsA("ImageLabel") then
		color_7.ImageColor3 = imageColor
	else
		color_7.TextColor3 = imageColor
	end
end

local function build(Key) --[[ Line: 274 ]]
	--[[
	Upvalues:
		[1] = groundAt
		[2] = color_3
		[3] = kanjiIn
		[4] = PICTURETable
		[5] = color
		[6] = Outposts
	--]]
	local v_12 = workspace:FindFirstChild("OutpostMarks")

	if v_12 == nil then
		v_12 = Instance.new("Folder")
		v_12.Name = "OutpostMarks"
		v_12.Parent = workspace
	end

	local folder = Instance.new("Folder")
	folder.Name = Key.Key
	folder.Parent = v_12
	v_12 = Key.At.X
	local Y = Key.At.Y
	local part_3 = groundAt(v_12, Y)
	local v_13 = Color3.fromRGB(46, 36, 30)
	local v_14 = {}
	local v_15 = {}
	local cFrame = CFrame.new(v_12, part_3 + 9, Y)
	local v_16 = Instance.new("Part")
	v_16.Anchored = true
	v_16.CanCollide = false
	v_16.CanQuery = false
	v_16.CanTouch = false
	v_16.CastShadow = false
	v_16.Material = Enum.Material.Wood or Enum.Material.SmoothPlastic
	v_16.Size = Vector3.new(0.7, 18, 0.7)
	v_16.CFrame = cFrame
	v_16.Color = v_13
	v_16.Parent = folder
	v_16 = CFrame.new(v_12 + 1.8, part_3 + 18 - 0.8, Y)
	local v_17 = Instance.new("Part")
	v_17.Anchored = true
	v_17.CanCollide = false
	v_17.CanQuery = false
	v_17.CanTouch = false
	v_17.CastShadow = false
	v_17.Material = Enum.Material.Wood or Enum.Material.SmoothPlastic
	v_17.Size = Vector3.new(4.4, 0.4, 0.4)
	v_17.CFrame = v_16
	v_17.Color = v_13
	v_17.Parent = folder
	v_17 = CFrame.new(v_12 + 2.2, part_3 + 18 - 6.6, Y)
	local part_4 = Instance.new("Part")
	part_4.Anchored = true
	part_4.CanCollide = false
	part_4.CanQuery = false
	part_4.CanTouch = false
	part_4.CastShadow = false
	part_4.Material = Enum.Material.Fabric or Enum.Material.SmoothPlastic
	part_4.Size = Vector3.new(3.4, 11, 0.15)
	part_4.CFrame = v_17
	part_4.Color = color_3
	part_4.Parent = folder
	table.insert(v_14, part_4)

	for index_5, entry_4 in { Enum.NormalId.Front, Enum.NormalId.Back } do
		v_16 = Instance.new("SurfaceGui")
		v_16.Face = entry_4
		v_16.CanvasSize = Vector2.new(170, 550)
		v_16.LightInfluence = 1
		v_16.Parent = part_4
		v_17 = Instance.new("Frame")
		v_17.BackgroundTransparency = 1
		v_17.AnchorPoint = Vector2.new(0.5, 0)
		v_17.Position = UDim2.fromScale(0.5, 0.08)
		v_17.Size = UDim2.fromOffset(150, 150)
		v_17.Parent = v_16
		v_16 = kanjiIn(v_17, PICTURETable.PICTURE, 1)
		v_17 = color

		if v_16:IsA("ImageLabel") then
			v_16.ImageColor3 = v_17
		else
			v_16.TextColor3 = v_17
		end
	end

	local Radius = Outposts.Area.Radius

	for index_6 = 1, 24 do
		local value_3 = (index_6 - 1) / 24 * math.pi * 2
		local value_4 = v_12 + math.cos(value_3) * Radius
		local value_5 = Y + math.sin(value_3) * Radius
		local value_6 = groundAt(value_4, value_5)
		local value_7 = CFrame.new(value_4, value_6, value_5) * CFrame.Angles(0, -value_3, 0)
		value_6 = value_7 * CFrame.new(0, 2.1, 0)
		local part_5 = Instance.new("Part")
		part_5.Anchored = true
		part_5.CanCollide = false
		part_5.CanQuery = false
		part_5.CanTouch = false
		part_5.CastShadow = false
		part_5.Material = Enum.Material.Wood or Enum.Material.SmoothPlastic
		part_5.Size = Vector3.new(0.3, 4.2, 0.3)
		part_5.CFrame = value_6
		part_5.Color = v_13
		part_5.Parent = folder
		part_5 = value_7 * CFrame.new(0, 3.5, 1.05)
		local part_6 = Instance.new("Part")
		part_6.Anchored = true
		part_6.CanCollide = false
		part_6.CanQuery = false
		part_6.CanTouch = false
		part_6.CastShadow = false
		part_6.Material = Enum.Material.Fabric or Enum.Material.SmoothPlastic
		part_6.Size = Vector3.new(0.1, 1.1, 1.8)
		part_6.CFrame = part_5
		part_6.Color = color_3
		part_6.Parent = folder
		table.insert(v_14, part_6)
	end

	local v_18 = CFrame.new(v_12, part_3 + 18 + 8.1, Y)
	part_3 = Instance.new("Part")
	part_3.Anchored = true
	part_3.CanCollide = false
	part_3.CanQuery = false
	part_3.CanTouch = false
	part_3.CastShadow = false
	part_3.Material = Enum.Material.SmoothPlastic
	part_3.Size = Vector3.new(0.2, 0.2, 0.2)
	part_3.CFrame = v_18
	part_3.Color = v_13
	part_3.Parent = folder
	part_3.Transparency = 1
	v_13 = Instance.new("BillboardGui")
	v_13.Name = "Mark"
	v_13.Size = UDim2.fromScale(18, 21.599999999999998)
	v_13.MaxDistance = 700
	v_13.LightInfluence = 0
	v_13.Adornee = part_3
	v_13.Parent = part_3
	local v_19 = {}

	for index_7 = 1, 2 do
		v_18 = Instance.new("ImageLabel")
		v_18.Name = "Flame"
		v_18.BackgroundTransparency = 1
		v_18.AnchorPoint = Vector2.new(0.5, 1)
		v_18.Position = UDim2.fromScale(0.5, 0.98)
		v_18.ZIndex = index_7
		v_18.Visible = false
		v_18.Parent = v_13
		v_19[index_7] = v_18
	end

	v_18 = Instance.new("Frame")
	v_18.BackgroundTransparency = 1
	v_18.AnchorPoint = Vector2.new(0.5, 1)
	v_18.Position = UDim2.fromScale(0.5, 0.96)
	v_18.Size = UDim2.fromScale(0.5, 0.4166666666666667)
	v_18.Parent = v_13
	Y = kanjiIn(v_18, PICTURETable.PICTURE .. "Edge", 3)
	v_12 = color

	if Y:IsA("ImageLabel") then
		Y.ImageColor3 = v_12
	else
		Y.TextColor3 = v_12
	end

	Y = kanjiIn(v_18, PICTURETable.PICTURE, 4)
	table.insert(v_15, Y)
	return {
		["type"] = nil,
		["ScaleType"] = nil,
		["Content"] = nil,
		["fromObject"] = nil,
		["ImageContent"] = nil,
		["SmoothPlastic"] = nil,
		["Folder"] = folder,
		["Cloth"] = v_14,
		["Kanji"] = v_15,
		["Fires"] = v_19,
		["Mark"] = v_13
	}
end

local function dress(Cloth, flag_5: string) --[[ Line: 352 ]]
	--[[
	Upvalues:
		[1] = PICTURETable
	--]]
	if Cloth.State ~= flag_5 then
		Cloth.State = flag_5
		local Cloth_2 = PICTURETable.LOOKS[flag_5]

		for index_8, entry_5 in Cloth.Cloth do
			entry_5.Color = Cloth_2.Cloth
		end

		local Kanji

		for index_9, color_8 in Cloth.Kanji do
			Kanji = Cloth_2.Kanji

			if color_8:IsA("ImageLabel") then
				color_8.ImageColor3 = Kanji
			else
				color_8.TextColor3 = Kanji
			end
		end

		if #Cloth_2.Fires > 0 then
			Kanji = PICTURETable.fire()
		else
			Kanji = nil
		end

		for index_10, gui in Cloth.Fires do
			local Colour = Cloth_2.Fires[index_10]
			local flag_6

			if Kanji == nil then
				flag_6 = false
			else
				flag_6 = Colour ~= nil
			end

			gui.Visible = flag_6

			if not (Kanji and Colour) then
				continue
			end

			gui.ImageContent = Kanji.Contents[1]
			gui.ImageColor3 = Colour.Colour
			gui.Size = UDim2.fromScale(0.62 * Colour.Size, 0.92 * Colour.Size)
		end
	end
end

local value_8 = (-1 / 0)
local flag_7 = false

local function look() --[[ Line: 378 ]]
	--[[
	Upvalues:
		[1] = flag_7
		[2] = Outposts
		[3] = entryTable
		[4] = build
		[5] = PICTURETable
		[6] = dress
	--]]
	local v_20 = workspace.CurrentCamera

	if v_20 ~= nil then
		local position = v_20.CFrame.Position
		flag_7 = false

		for index_11, Key_2 in Outposts.all() do
			v_20 = (Vector2.new(position.X, position.Z) - Key_2.At).Magnitude
			local folder_2 = entryTable[Key_2.Key]

			if folder_2 == nil and v_20 <= 450 then
				folder_2 = build(Key_2)
				entryTable[Key_2.Key] = folder_2
			elseif folder_2 and v_20 > 600 then
				folder_2.Folder:Destroy()
				entryTable[Key_2.Key] = nil
				folder_2 = nil
			end

			if not folder_2 then
				continue
			end

			local flag_8 = PICTURETable.stateOf(Key_2)
			dress(folder_2, flag_8)

			if flag_8 ~= "Inactive" and v_20 <= 700 then
				flag_7 = true
			end
		end
	end
end

local param_9 = false

local function burnForMap(self_4: boolean) --[[ Line: 411 ]]
	--[[
	Upvalues:
		[1] = param_9
	--]]
	param_9 = self_4
end
PICTURETable.burnForMap = burnForMap

local function step(self_5: number) --[[ Line: 415 ]]
	--[[
	Upvalues:
		[1] = value_8
		[2] = look
		[3] = flag_7
		[4] = param_9
		[5] = liveFire
	--]]
	local value_9 = os.clock()

	if value_9 - value_8 >= 0.5 then
		value_8 = value_9
		look()
	end

	if (flag_7 or param_9) and liveFire then
		liveFire:step(self_5)
	end
end
PICTURETable.step = step

local function start() --[[ Line: 426 ]]
	--[[
	Upvalues:
		[1] = Outposts
		[2] = PICTURETable
	--]]
	if #Outposts.all() ~= 0 then
		game:GetService("RunService").Heartbeat:Connect(PICTURETable.step)
	end
end
PICTURETable.start = start

return PICTURETable
