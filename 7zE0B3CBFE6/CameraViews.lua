-- [[ game.StarterPlayer.StarterPlayerScripts.Client.CameraViews ]]
-- Decompiled with x2125.xyz
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local CameraSeats = require(Shared.CameraSeats)
local SwordConfig = require(Shared.SwordConfig)
local UIState = require(script.Parent.UIState)
local camera = SwordConfig.Camera
local localPlayer = Players.LocalPlayer
local pickTable = {}
local entry = {}
local capturedVar_u_1 = CameraSeats.start()
local CameraView = ""
local flag = false
local flag_2 = false
local View = nil
local amount = 0

local function packed() --[[ Line: 61 ]]
	--[[
	Upvalues:
		[1] = flag_2
		[2] = View
		[3] = UIState
		[4] = HttpService
		[5] = CameraSeats
		[6] = entry
	--]]
	local CameraView_2

	if flag_2 or View then
		CameraView_2 = UIState.Settings.CameraView
	else
		CameraView_2 = nil
	end

	local state_table = {
		["clean"] = nil,
		["View"] = nil,
		["View"] = CameraView_2,
		["Seats"] = entry
	}
	return HttpService:JSONEncode(CameraSeats.clean(state_table))
end

local function seat(self: string) --[[ Line: 66 ]]
	--[[
	Upvalues:
		[1] = camera
		[2] = CameraSeats
		[3] = entry
		[4] = capturedVar_u_1
	--]]
	local flag_3 = camera.Views[self]

	if flag_3 then
		return flag_3
	elseif CameraSeats.isCustom(self) then
		return entry[self] or capturedVar_u_1
	else
		return camera.Views[camera.Custom.Start]
	end
end
pickTable.seat = seat

local function custom(self_2: string) --[[ Line: 77 ]]
	--[[
	Upvalues:
		[1] = pickTable
	--]]
	return table.clone(pickTable.seat(self_2))
end
pickTable.custom = custom

local function setCustom(self_3: string, param) --[[ Line: 81 ]]
	--[[
	Upvalues:
		[1] = CameraSeats
		[2] = entry
	--]]
	local flag_4 = CameraSeats.cleanSeat(param)

	if flag_4 and CameraSeats.isCustom(self_3) then
		entry[self_3] = flag_4
	end
end
pickTable.setCustom = setCustom

local function isCustom(self_4: string) --[[ Line: 88 ]]
	--[[
	Upvalues:
		[1] = CameraSeats
	--]]
	return CameraSeats.isCustom(self_4)
end
pickTable.isCustom = isCustom

local function options() --[[ Line: 92 ]]
	--[[
	Upvalues:
		[1] = camera
	--]]
	local v_2 = table.clone(camera.ViewOrder)

	for index, entry_2 in camera.CustomViews do
		table.insert(v_2, entry_2)
	end

	return v_2
end
pickTable.options = options

local function pick(self_5: string) --[[ Line: 101 ]]
	--[[
	Upvalues:
		[1] = CameraSeats
		[2] = flag_2
		[3] = UIState
	--]]
	if CameraSeats.isView(self_5) then
		flag_2 = true
		UIState.set("CameraView", self_5)
	end
end
pickTable.pick = pick

local function save() --[[ Line: 108 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = flag_2
		[3] = View
		[4] = UIState
		[5] = HttpService
		[6] = CameraSeats
		[7] = entry
		[8] = CameraView
		[9] = ReplicatedStorage
	--]]
	if flag then
		if flag_2 or View then
			local CameraView_3 = UIState.Settings.CameraView
		else
			local CameraView_3 = nil
		end

		local v_3 = {
			["clean"] = nil,
			["View"] = nil,
			["View"] = CameraView_3,
			["Seats"] = entry
		}
		local CameraView_3 = HttpService:JSONEncode(CameraSeats.clean(v_3))

		if CameraView_3 ~= CameraView then
			CameraView = CameraView_3
			v_3 = ReplicatedStorage:FindFirstChild("Remotes")

			if v_3 then
				v_3 = ReplicatedStorage.Remotes:FindFirstChild("Camera")
			end

			if v_3 and v_3:IsA("RemoteEvent") then
				v_3:FireServer(HttpService:JSONDecode(CameraView_3))
			end
		end
	else
		return
	end
end
pickTable.save = save

local function cycle() --[[ Line: 126 ]]
	--[[
	Upvalues:
		[1] = camera
		[2] = UIState
		[3] = entry
		[4] = pickTable
		[5] = amount
	--]]
	local CustomViews = camera.CustomViews
	local value = table.find(CustomViews, UIState.Settings.CameraView) or 0

	for index_2 = 1, #CustomViews do
		local flag_5 = CustomViews[(value + index_2 - 1) % #CustomViews + 1]

		if not entry[flag_5] then
			continue
		end

		pickTable.pick(flag_5)
		amount = amount + 1
		local amount_2 = amount
		task.delay(2, function() --[[ Line: 135 ]]
			--[[
			Upvalues:
				[1] = amount_2
				[2] = amount
				[3] = pickTable
			--]]
			if amount_2 == amount then
				pickTable.save()
			end
		end)
		return flag_5
	end

	return nil
end
pickTable.cycle = cycle

local function load() --[[ Line: 146 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = flag
		[3] = HttpService
		[4] = CameraSeats
		[5] = entry
		[6] = View
		[7] = flag_2
		[8] = UIState
		[9] = CameraView
	--]]
	local Camera = localPlayer:GetAttribute("Camera")

	if not flag and type(Camera) == "string" then
		local HttpService_2 = HttpService
		local JSONDecode, v_4 = pcall(HttpService.JSONDecode, HttpService_2, Camera)

		if not JSONDecode then
			v_4 = nil
		end

		JSONDecode = CameraSeats.clean(v_4)

		for index_3, entry_3 in JSONDecode.Seats do
			if entry[index_3] ~= nil then
				continue
			end

			entry[index_3] = entry_3
		end

		View = JSONDecode.View

		if JSONDecode.View and not flag_2 then
			UIState.set("CameraView", JSONDecode.View)
		end

		flag = true
		CameraView = HttpService:JSONEncode(JSONDecode)
	end
end

local function start() --[[ Line: 166 ]]
	--[[
	Upvalues:
		[1] = load
		[2] = localPlayer
	--]]
	load()
	localPlayer:GetAttributeChangedSignal("Camera"):Connect(load)
end
pickTable.start = start

return pickTable
