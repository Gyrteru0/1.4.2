-- [[ game.StarterPlayer.StarterPlayerScripts.Client.SpawnShield ]]
-- Decompiled with x2125.xyz
local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Language = require(script.Parent.Language)
local ScreenScale = require(script.Parent.ScreenScale)
local UIState = require(script.Parent.UIState)
local t = Language.t
local localPlayer = Players.LocalPlayer
local color = Color3.fromRGB(235, 240, 255)
local color_2 = Color3.fromRGB(245, 240, 230)
local color_3 = Color3.fromRGB(20, 18, 16)
local v_1 = {}
local collection = {}
local entry = setmetatable({}, {
	["IsA"] = "k"
})
local label = nil

local function protectedFor(param: userdata) --[[ Line: 53 ]]
	local value = workspace:GetServerTimeNow()

	for index, entry_2 in { "SpawnProtectedUntil", "DuelGuardUntil" } do
		local value_2 = param:GetAttribute(entry_2)

		if type(value_2) ~= "number" then
			continue
		end

		local v_2 = value_2 - value
		local v_3 = math.max(v_3, v_2)
	end

	return 0
end

local function alive(param_2: userdata) --[[ Line: 65 ]]
	local humanoid = param_2:FindFirstChildOfClass("Humanoid")
	local flag

	if humanoid == nil then
		flag = false
	else
		flag = humanoid.Health > 0
	end

	return flag
end

local function setGlow(flag_2: userdata, flag_3: boolean) --[[ Line: 70 ]]
	--[[
	Upvalues:
		[1] = collection
		[2] = color
	--]]
	local SpawnShield_3 = collection[flag_2]

	if SpawnShield_3 == nil or SpawnShield_3.Parent ~= flag_2 then
		SpawnShield_3 = flag_2:FindFirstChild("SpawnShield")

		if not (SpawnShield_3 and SpawnShield_3:IsA("Highlight")) then
			SpawnShield_3 = nil
		end

		collection[flag_2] = SpawnShield_3
	end

	if flag_3 and SpawnShield_3 == nil then
		local SpawnShield = Instance.new("Highlight")
		SpawnShield.Name = "SpawnShield"
		SpawnShield.FillColor = color
		SpawnShield.OutlineColor = color
		SpawnShield.FillTransparency = 0.8
		SpawnShield.OutlineTransparency = 0.35
		SpawnShield.DepthMode = Enum.HighlightDepthMode.Occluded
		SpawnShield.Adornee = flag_2
		SpawnShield.Parent = flag_2
		collection[flag_2] = SpawnShield
	elseif not flag_3 and SpawnShield_3 then
		SpawnShield_3:Destroy()
		collection[flag_2] = nil
	end
end

local function check() --[[ Line: 98 ]]
	--[[
	Upvalues:
		[1] = collection
		[2] = CollectionService
		[3] = setGlow
		[4] = protectedFor
		[5] = localPlayer
		[6] = UIState
		[7] = label
		[8] = t
	--]]
	local v_4

	for Parent in collection do
		if Parent.Parent == nil then
			collection[Parent] = nil
		elseif not CollectionService:HasTag(Parent, "Fighter") then
			v_4 = collection[Parent]

			if v_4 == nil or v_4.Parent ~= Parent then
				v_4 = Parent:FindFirstChild("SpawnShield")

				if not (v_4 and v_4:IsA("Highlight")) then
					v_4 = nil
				end

				collection[Parent] = v_4
			end

			if v_4 then
				v_4:Destroy()
				collection[Parent] = nil
			end
		end
	end

	local humanoid_2

	for index_2, entry_3 in CollectionService:GetTagged("Fighter") do
		if not entry_3:IsA("Model") then
			continue
		end

		if protectedFor(entry_3) > 0 then
			humanoid_2 = entry_3:FindFirstChildOfClass("Humanoid")

			if humanoid_2 == nil then
				local character = false
			else
				local character = humanoid_2.Health > 0
			end
		else
			local character = false
		end

		setGlow(entry_3, character)
	end

	local character = localPlayer.Character

	if character then
		v_4 = character:FindFirstChildOfClass("Humanoid")

		if v_4 == nil then
			humanoid_2 = false
		else
			humanoid_2 = v_4.Health > 0
		end

		v_4 = (not humanoid_2 or (not UIState.Playing or UIState.InDojo)) and 0 or protectedFor(character)
	else
		v_4 = 0
	end

	label.Visible = v_4 > 0

	if v_4 > 0 then
		label.Text = t("Protected from combat: <b>{seconds}s</b>", {
			["Highlight"] = nil,
			["seconds"] = math.ceil(v_4)
		})
	end
end

local function watch(flag_4: userdata) --[[ Line: 122 ]]
	--[[
	Upvalues:
		[1] = entry
		[2] = check
	--]]
	if flag_4:IsA("Model") and not entry[flag_4] then
		entry[flag_4] = true
		flag_4:GetAttributeChangedSignal("SpawnProtectedUntil"):Connect(check)
		flag_4:GetAttributeChangedSignal("DuelGuardUntil"):Connect(check)
	end
end

local function start() --[[ Line: 130 ]]
	--[[
	Upvalues:
		[1] = ScreenScale
		[2] = label
		[3] = color_2
		[4] = color_3
		[5] = localPlayer
		[6] = CollectionService
		[7] = watch
		[8] = RunService
		[9] = check
	--]]
	local SpawnShield_2 = Instance.new("ScreenGui")
	SpawnShield_2.Name = "SpawnShield"
	SpawnShield_2.ResetOnSpawn = false
	SpawnShield_2.IgnoreGuiInset = true
	ScreenScale.apply(SpawnShield_2)
	label = Instance.new("TextLabel")
	label.BackgroundTransparency = 1
	label.Font = Enum.Font.GothamMedium
	label.RichText = true
	label.TextSize = 18
	label.TextColor3 = color_2
	label.TextStrokeColor3 = color_3
	label.TextStrokeTransparency = 0.5
	label.AnchorPoint = Vector2.new(0.5, 1)
	label.Position = UDim2.new(0.5, 0, 1, -104)
	label.Size = UDim2.fromOffset(420, 24)
	label.Visible = false
	label.Parent = SpawnShield_2
	SpawnShield_2.Parent = localPlayer:WaitForChild("PlayerGui")

	for index_3, entry_4 in CollectionService:GetTagged("Fighter") do
		watch(entry_4)
	end

	CollectionService:GetInstanceAddedSignal("Fighter"):Connect(watch)
	local amount = 0
	RunService.Heartbeat:Connect(function(deltaTime) --[[ Line: 155 ]]
		--[[
		Upvalues:
			[1] = amount
			[2] = check
		--]]
		amount = amount + deltaTime

		if amount >= 0.1 then
			amount = 0
			check()
		end
	end)
end
v_1.start = start

return v_1
