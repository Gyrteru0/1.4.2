-- [[ game.StarterPlayer.StarterPlayerScripts.Client.Targets ]]
-- Decompiled with x2125.xyz
local CollectionService = game:GetService("CollectionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local SwordConfig = require(Shared.SwordConfig)
local Blood = require(script.Parent.Blood)
local Sounds = require(script.Parent.Sounds)
local v_1 = {}
local color = Color3.fromRGB(204, 182, 126)
local value = CFrame.Angles(0, 0, (math.pi / 2))
local entry = setmetatable({}, {
	["Roll"] = "k"
})

local function now() --[[ Line: 40 ]]
	return workspace:GetServerTimeNow()
end

local function vector(param: userdata, param_2: string, param_3: vector) --[[ Line: 44 ]]
	local position = param:GetAttribute(param_2)

	if typeof(position) == "Vector3" and position.Magnitude > 0.001 then
		return position
	else
		return param_3
	end
end

local function cut(param_4: userdata) --[[ Line: 49 ]]
	--[[
	Upvalues:
		[1] = value
		[2] = color
		[3] = Blood
		[4] = Sounds
		[5] = SwordConfig
		[6] = TweenService
	--]]
	local CutAt = param_4:GetAttribute("CutAt")
	local CutHeight = param_4:GetAttribute("CutHeight")
	local CutTop = param_4:GetAttribute("CutTop")

	if type(CutAt) == "number" and (type(CutHeight) == "number" and (type(CutTop) == "number" and (workspace:GetServerTimeNow() - CutAt <= 1.5 and CutTop - CutHeight >= 0.05))) then
		local Roll = param_4:FindFirstChild("Roll")
		local Y = not (Roll and Roll:IsA("BasePart")) and 0.95 or Roll.Size.Y
		local value_2 = param_4:GetPivot()
		local CutDirection = param_4:GetAttribute("CutDirection")
		local CutDirection_2 = (typeof(CutDirection) ~= "Vector3" or CutDirection.Magnitude <= 0.001) and Vector3.new(1, 0, 0) or CutDirection
		local CutNormal = param_4:GetAttribute("CutNormal")
		local CutNormal_2 = (typeof(CutNormal) ~= "Vector3" or CutNormal.Magnitude <= 0.001) and Vector3.new(0, 0, 1) or CutNormal
		local CutSpeed = param_4:GetAttribute("CutSpeed")
		local CutSpeed_2 = type(CutSpeed) ~= "number" and 20 or CutSpeed
		local value_3 = CutTop - CutHeight
		local StrawPiece = Instance.new("Part")
		StrawPiece.Name = "StrawPiece"
		StrawPiece.Shape = Enum.PartType.Cylinder
		StrawPiece.Size = Vector3.new(value_3, Y, Y)
		StrawPiece.CFrame = value_2 * CFrame.new(0, CutHeight + value_3 / 2 + 0.02, 0) * value
		StrawPiece.Color = color
		StrawPiece.Material = Enum.Material.Fabric
		StrawPiece.TopSurface = Enum.SurfaceType.Smooth
		StrawPiece.BottomSurface = Enum.SurfaceType.Smooth
		StrawPiece.CanQuery = false
		StrawPiece.CanTouch = false
		StrawPiece.CollisionGroup = "KatanaDebris"
		StrawPiece.Parent = Blood.folder()
		local value_4 = CutSpeed_2 * 0.18
		StrawPiece.AssemblyLinearVelocity = CutDirection_2 * math.min(value_4, 9) + Vector3.new(0, 4, 0)
		local Unit = (Vector3.new(0, 1, 0)):Cross(CutDirection_2)
		local v_2

		if Unit.Magnitude > 0.001 then
			v_2 = Unit.Unit
		else
			v_2 = CutNormal_2
		end

		StrawPiece.AssemblyAngularVelocity = v_2 * 5
		local position_2 = (value_2 * CFrame.new(0, CutHeight, 0)).Position
		local state_table = {
			["Smooth"] = nil,
			["wait"] = 0.18,
			["StrawTarget"] = 1.2,
			["GetTagged"] = false,
			["Color"] = color
		}
		Blood.spray(position_2, CutDirection_2, 14, 7, state_table)
		local stateTableState = {
			["Smooth"] = nil,
			["wait"] = 0.15,
			["StrawTarget"] = 1,
			["GetTagged"] = false,
			["Color"] = color
		}
		Blood.spray(position_2, CutNormal_2, 5, 4, stateTableState)
		Sounds.play(SwordConfig.Sounds.MelonSlice, position_2, 0.75)
		task.delay(5, function() --[[ Line: 85 ]]
			--[[
			Upvalues:
				[1] = StrawPiece
				[2] = TweenService
			--]]
			if StrawPiece.Parent then
				TweenService:Create(StrawPiece, TweenInfo.new(0.6), {
					["typeof"] = 1
				}):Play()
				task.wait(0.6)
				StrawPiece:Destroy()
			end
		end)
	end
end

local function grew(param_5: userdata) --[[ Line: 94 ]]
	--[[
	Upvalues:
		[1] = Blood
		[2] = color
	--]]
	local v_3 = param_5:GetAttribute("GrewAt")

	if type(v_3) == "number" and workspace:GetServerTimeNow() - v_3 <= 1.5 then
		v_3 = param_5:FindFirstChild("Roll")

		if v_3 and v_3:IsA("BasePart") then
			local stateTableData = {
				["wait"] = nil,
				["Destroy"] = 0.14,
				["CutHeight"] = 0.9,
				["type"] = false,
				["Color"] = color
			}
			Blood.spray(v_3.Position, Vector3.new(0, 1, 0), 10, 3, stateTableData)
		end
	end
end

local function watch(flag: userdata) --[[ Line: 105 ]]
	--[[
	Upvalues:
		[1] = entry
		[2] = cut
		[3] = grew
	--]]
	if flag:IsA("Model") and not entry[flag] then
		entry[flag] = true
		flag:GetAttributeChangedSignal("CutAt"):Connect(function() --[[ Line: 110 ]]
			--[[
			Upvalues:
				[1] = cut
				[2] = flag
			--]]
			cut(flag)
		end)
		flag:GetAttributeChangedSignal("GrewAt"):Connect(function() --[[ Line: 113 ]]
			--[[
			Upvalues:
				[1] = grew
				[2] = flag
			--]]
			grew(flag)
		end)
	end
end

local function start() --[[ Line: 118 ]]
	--[[
	Upvalues:
		[1] = CollectionService
		[2] = watch
	--]]
	CollectionService:GetInstanceAddedSignal("StrawTarget"):Connect(watch)

	for index, entry_2 in CollectionService:GetTagged("StrawTarget") do
		watch(entry_2)
	end
end
v_1.start = start

return v_1
