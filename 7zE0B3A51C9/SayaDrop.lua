-- [[ game.StarterPlayer.StarterPlayerScripts.Client.SayaDrop ]]
-- Decompiled with x2125.xyz
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Body = require(Shared.Body)
local SwordConfig = require(Shared.SwordConfig)
local Blood = require(script.Parent.Blood)
local OneHand = SwordConfig.OneHand
local v_1 = {}
local random = Random.new()

local function drop(self: userdata, delta: userdata, value: number, value_2: vector, param: number?) --[[ Line: 45 ]]
	--[[
	Upvalues:
		[1] = Body
		[2] = Blood
		[3] = OneHand
		[4] = random
		[5] = TweenService
	--]]
	local DroppedSaya = Instance.new("Model")
	DroppedSaya.Name = "DroppedSaya"
	local value_3 = Body.alongSaya(delta, value, param)
	local value_4 = Body.alongSaya(delta, value / 2, param)
	local SayaBox = Instance.new("Part")
	SayaBox.Name = "SayaBox"
	SayaBox.Size = Vector3.new(0.3, 0.3, value)
	SayaBox.CFrame = CFrame.lookAt(value_4, value_4 + (value_3 - delta.Position))
	SayaBox.Transparency = 1
	SayaBox.CanQuery = false
	SayaBox.CanTouch = false
	SayaBox.CollisionGroup = "KatanaDebris"
	SayaBox.Parent = DroppedSaya

	for index, Transparency in self:GetDescendants() do
		if not Transparency:IsA("BasePart") or Transparency.Transparency >= 1 then
			continue
		end

		local clonedTransparency = Transparency:Clone()

		for index_2, entry in clonedTransparency:GetChildren() do
			if not (entry:IsA("JointInstance") or entry:IsA("WeldConstraint")) then
				continue
			end

			entry:Destroy()
		end

		for index_3, Attachment0 in clonedTransparency:GetDescendants() do
			if not Attachment0:IsA("Beam") then
				continue
			end

			local Attachment0_2 = Attachment0.Attachment0
			local Attachment1 = Attachment0.Attachment1

			if Attachment0_2 == nil or (Attachment1 == nil or not (Attachment0_2:IsDescendantOf(clonedTransparency) and Attachment1:IsDescendantOf(clonedTransparency))) then
				Attachment0:Destroy()
			end
		end

		clonedTransparency.CFrame = Transparency.CFrame
		clonedTransparency.Anchored = false
		clonedTransparency.Massless = true
		clonedTransparency.CanCollide = false
		clonedTransparency.CanQuery = false
		clonedTransparency.CanTouch = false
		clonedTransparency.CollisionGroup = "KatanaDebris"
		clonedTransparency.LocalTransparencyModifier = 0
		clonedTransparency.Parent = DroppedSaya
		local WeldConstraint = Instance.new("WeldConstraint")
		WeldConstraint.Part0 = SayaBox
		WeldConstraint.Part1 = clonedTransparency
		WeldConstraint.Parent = clonedTransparency
	end

	DroppedSaya.PrimaryPart = SayaBox
	DroppedSaya.Parent = Blood.folder()
	SayaBox.AssemblyLinearVelocity = value_2 * OneHand.Keep
	local value_5 = random:NextNumber(-1, 1)
	local value_6 = random:NextNumber(-1, 1)
	SayaBox.AssemblyAngularVelocity = Vector3.new(value_5, value_6, random:NextNumber(-1, 1)) * 3
	task.delay(OneHand.SayaLife, function() --[[ Line: 102 ]]
		--[[
		Upvalues:
			[1] = DroppedSaya
			[2] = SayaBox
			[3] = TweenService
		--]]
		if DroppedSaya.Parent ~= nil then
			for index_4, entry_2 in DroppedSaya:GetDescendants() do
				if not entry_2:IsA("BasePart") or entry_2 == SayaBox then
					continue
				end

				TweenService:Create(entry_2, TweenInfo.new(1), {
					["Transparency"] = 1
				}):Play()
			end

			task.delay(1, DroppedSaya.Destroy, DroppedSaya)
		end
	end)
end
v_1.drop = drop

return v_1
