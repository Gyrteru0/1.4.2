-- [[ game.StarterPlayer.StarterPlayerScripts.Client.Sensei ]]
-- Decompiled with x2125.xyz
local CollectionService = game:GetService("CollectionService")
local v_1 = {}
local localPlayer = game:GetService("Players").LocalPlayer
local collection = {}

local function shownHere(param: userdata) --[[ Line: 23 ]]
	--[[
	Upvalues:
		[1] = localPlayer
	--]]
	return param:GetAttribute("SenseiSpot") == localPlayer:GetAttribute("Sensei")
end

local function canTalk(param_2: userdata) --[[ Line: 27 ]]
	--[[
	Upvalues:
		[1] = localPlayer
	--]]
	local flag = param_2:GetAttribute("SenseiSpot") == localPlayer:GetAttribute("Sensei")

	if flag then
		flag = localPlayer:GetAttribute("SenseiCanTalk") == true
	end

	return flag
end

local function apply(param_3: userdata) --[[ Line: 31 ]]
	--[[
	Upvalues:
		[1] = localPlayer
	--]]
	local v_2 = param_3:GetAttribute("SenseiSpot") == localPlayer:GetAttribute("Sensei")

	for index, entry in param_3:GetDescendants() do
		if entry:IsA("BasePart") or entry:IsA("Decal") then
			entry.LocalTransparencyModifier = v_2 and 0 or 1
		elseif entry:IsA("ProximityPrompt") then
			local SenseiCollision_2 = param_3:GetAttribute("SenseiSpot") == localPlayer:GetAttribute("Sensei")

			if SenseiCollision_2 then
				SenseiCollision_2 = localPlayer:GetAttribute("SenseiCanTalk") == true
			end

			entry.Enabled = SenseiCollision_2
		end
	end

	local SenseiCollision_2 = param_3:FindFirstChild("SenseiCollision")

	if SenseiCollision_2 and SenseiCollision_2:IsA("BasePart") then
		SenseiCollision_2.CanCollide = v_2
	end
end

local function watch(AncestryChanged: userdata) --[[ Line: 46 ]]
	--[[
	Upvalues:
		[1] = collection
		[2] = localPlayer
		[3] = apply
	--]]
	if AncestryChanged:IsA("Model") and (AncestryChanged:GetAttribute("SenseiSpot") ~= nil and not collection[AncestryChanged]) then
		collection[AncestryChanged] = true
		local Torso = AncestryChanged:FindFirstChild("Torso")

		if Torso and (Torso:IsA("BasePart") and AncestryChanged:FindFirstChild("SenseiCollision") == nil) then
			local SenseiCollision = Instance.new("Part")
			SenseiCollision.Name = "SenseiCollision"
			SenseiCollision.Size = AncestryChanged:GetAttribute("SenseiSpot") == "Temple" and Vector3.new(2.8, 3, 2.8) or Vector3.new(2, 5, 2)
			SenseiCollision.CFrame = Torso.CFrame
			SenseiCollision.Anchored = true
			SenseiCollision.Transparency = 1
			SenseiCollision.CanCollide = AncestryChanged:GetAttribute("SenseiSpot") == localPlayer:GetAttribute("Sensei")
			SenseiCollision.CanTouch = false
			SenseiCollision.CanQuery = false
			SenseiCollision.Parent = AncestryChanged
		end

		apply(AncestryChanged)

		local function watchItem(Enabled: userdata) --[[ Line: 66 ]]
			--[[
			Upvalues:
				[1] = AncestryChanged
				[2] = localPlayer
				[3] = apply
			--]]
			if Enabled:IsA("ProximityPrompt") then
				Enabled:GetPropertyChangedSignal("Enabled"):Connect(function() --[[ Line: 68 ]]
					--[[
					Upvalues:
						[1] = Enabled
						[2] = AncestryChanged
						[3] = localPlayer
					--]]
					if Enabled.Enabled then
						local flag_2 = AncestryChanged:GetAttribute("SenseiSpot") == localPlayer:GetAttribute("Sensei")

						if flag_2 then
							flag_2 = localPlayer:GetAttribute("SenseiCanTalk") == true
						end

						if not flag_2 then
							Enabled.Enabled = false
						end
					end
				end)
			end

			if Enabled:IsA("BasePart") or (Enabled:IsA("Decal") or Enabled:IsA("ProximityPrompt")) then
				task.defer(apply, AncestryChanged)
			end
		end

		for index_2, entry_2 in AncestryChanged:GetDescendants() do
			watchItem(entry_2)
		end

		AncestryChanged.DescendantAdded:Connect(watchItem)
		AncestryChanged:GetAttributeChangedSignal("SenseiSpot"):Connect(function() --[[ Line: 82 ]]
			--[[
			Upvalues:
				[1] = apply
				[2] = AncestryChanged
			--]]
			apply(AncestryChanged)
		end)
		AncestryChanged.AncestryChanged:Connect(function() --[[ Line: 85 ]]
			--[[
			Upvalues:
				[1] = AncestryChanged
				[2] = collection
			--]]
			if AncestryChanged.Parent == nil then
				collection[AncestryChanged] = nil
			end
		end)
	end
end

local function start() --[[ Line: 92 ]]
	--[[
	Upvalues:
		[1] = CollectionService
		[2] = watch
		[3] = collection
		[4] = apply
		[5] = localPlayer
	--]]
	CollectionService:GetInstanceAddedSignal("Person"):Connect(watch)

	for index_3, entry_3 in CollectionService:GetTagged("Person") do
		watch(entry_3)
	end

	local function refresh() --[[ Line: 97 ]]
		--[[
		Upvalues:
			[1] = collection
			[2] = apply
		--]]
		for index_4 in collection do
			apply(index_4)
		end
	end

	localPlayer:GetAttributeChangedSignal("Sensei"):Connect(refresh)
	localPlayer:GetAttributeChangedSignal("SenseiCanTalk"):Connect(refresh)
end
v_1.start = start

return v_1
