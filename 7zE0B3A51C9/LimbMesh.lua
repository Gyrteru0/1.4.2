-- [[ game.StarterPlayer.StarterPlayerScripts.Client.LimbMesh ]]
-- Decompiled with x2125.xyz
local AssetService = game:GetService("AssetService")
local Shared = game:GetService("ReplicatedStorage"):WaitForChild("Shared")
local Slicer = require(Shared.Slicer)
local v_1 = {}
local flag = false
local flag_2 = false
local amount = 0

local function fallBack(param: string) --[[ Line: 44 ]]
	--[[
	Upvalues:
		[1] = flag_2
	--]]
	if not flag_2 then
		flag_2 = true
		warn("LimbMesh: " .. param .. ", so that cut is drawn straight across")
	end
end

local function make(param_2: userdata, collection, param_3: userdata, param_4: userdata, value: vector) --[[ Line: 52 ]]
	--[[
	Upvalues:
		[1] = AssetService
	--]]
	local v_2 = param_2:AddColor(param_3, 1)
	local v_3 = param_2:AddColor(param_4, 1)
	local entry = {}

	for index, collection_2 in collection do
		local v_4 = param_2:AddNormal(collection_2.Normal)
		local v_5

		if collection_2.Cap then
			v_5 = v_3
		else
			v_5 = v_2
		end

		local color = collection_2.Color

		if color then
			v_5 = entry[color] or param_2:AddColor(color, 1)
			entry[color] = v_5
		end

		local entryTable = {}

		for index_2, entry_2 in collection_2.Points do
			local flag_3 = entry_2 - value
			table.insert(entryTable, param_2:AddVertex(flag_3))
		end

		for index_3 = 2, #entryTable - 1 do
			local flag_3 = param_2:AddTriangle(entryTable[1], entryTable[index_3], entryTable[index_3 + 1])
			param_2:SetFaceColors(flag_3, { v_5, v_5, v_5 })
			param_2:SetFaceNormals(flag_3, { v_4, v_4, v_4 })
		end
	end

	local flag_3, color = AssetService:CreateDataModelContentAsync(Content.fromObject(param_2))

	if flag_3 ~= Enum.CreateContentResult.Success then
		error("baking failed: " .. tostring(flag_3))
	end

	flag_3 = AssetService:CreateMeshPartAsync(color)
	flag_3.Color = Color3.new(1, 1, 1)
	flag_3.Material = Enum.Material.SmoothPlastic
	return flag_3
end

local function build(self, param_5: userdata, param_6: userdata) --[[ Line: 88 ]]
	--[[
	Upvalues:
		[1] = Slicer
		[2] = flag
		[3] = amount
		[4] = AssetService
		[5] = flag_2
		[6] = make
	--]]
	local v_6 = Slicer.bounds(self)

	if flag then
		return nil, v_6
	end

	while amount >= 4 do
		task.wait()
	end

	local v_7 = AssetService
	local CreateEditableMesh, flag_4 = pcall(AssetService.CreateEditableMesh, v_7)

	if not CreateEditableMesh then
		flag = true
		warn("LimbMesh: this device can\'t make meshes, so cuts are drawn straight across (" .. tostring(flag_4) .. ")")
		return nil, v_6
	end

	if flag_4 == nil then
		if not flag_2 then
			flag_2 = true
			warn("LimbMesh: the mesh memory budget is full, so that cut is drawn straight across")
		end

		return nil, v_6
	end

	amount = amount + 1
	local v_9
	v_7, v_9 = pcall(make, flag_4, self, param_5, param_6, v_6)
	amount = amount - 1
	flag_4:Destroy()

	if v_7 then
		return v_9, v_6
	end

	v_7 = "couldn\'t make a mesh (" .. tostring(v_9) .. ")"

	if not flag_2 then
		flag_2 = true
		warn("LimbMesh: " .. v_7 .. ", so that cut is drawn straight across")
	end

	return nil, v_6
end
v_1.build = build

return v_1
