-- [[ game.StarterPlayer.StarterPlayerScripts.RbxCharacterSounds.AtomicBinding ]]
-- Decompiled with x2125.xyz
local function parsePath(param) --[[ Line: 4 ]]
	local entry = string.split(param, "/")

	for index = #entry, 1, -1 do
		if entry[index] ~= "" then
			continue
		end

		table.remove(entry, index)
	end

	return entry
end

local function isManifestResolved(param_2, param_3) --[[ Line: 14 ]]
	local amount = 0

	for index_2 in pairs(param_2) do
		amount = amount + 1
	end

	local v_1 = amount <= param_3
	assert(v_1, amount)
	return amount == param_3
end

local function unbindNodeDescend(connections, flag) --[[ Line: 24 ]]
	--[[
	Upvalues:
		[1] = unbindNodeDescend
	--]]
	if connections.instance ~= nil then
		connections.instance = nil
		local v_2 = connections.connections

		if v_2 then
			for index_3, entry_2 in ipairs(v_2) do
				entry_2:Disconnect()
			end

			table.clear(v_2)
		end

		if flag and connections.alias then
			flag[connections.alias] = nil
		end

		v_2 = connections.children

		if v_2 then
			for index_4, entry_3 in pairs(v_2) do
				unbindNodeDescend(entry_3, flag)
			end
		end
	end
end

local capturedVar_u_3 = {}
capturedVar_u_3.__index = capturedVar_u_3

local function new(self, param_4) --[[ Line: 54 ]]
	--[[
	Upvalues:
		[1] = parsePath
		[2] = capturedVar_u_3
	--]]
	local v_4 = {}
	local v_5 = {}
	local v_6 = {}
	local v_7 = {}
	local v_8 = {}

	for index_5, entry_4 in pairs(self) do
		v_8[index_5] = parsePath(entry_4)
		local value = value + 1
	end

	return setmetatable({
		["/"] = nil,
		[""] = nil,
		["table"] = nil,
		["remove"] = nil,
		["parsePath"] = nil,
		["pairs"] = nil,
		["assert"] = nil,
		["_boundFn"] = param_4,
		["_parsedManifest"] = v_8,
		["_manifestSizeTarget"] = 1,
		["_dtorMap"] = v_4,
		["_connections"] = v_5,
		["_rootInstToRootNode"] = v_6,
		["_rootInstToManifest"] = v_7
	}, capturedVar_u_3)
end
capturedVar_u_3.new = new

local function _startBoundFn(self_2, param_5, param_6) --[[ Line: 80 ]]
	local flag_2 = self_2._dtorMap[param_5]

	if flag_2 then
		flag_2()
		v_3[param_5] = nil
	end

	flag_2 = self_2._boundFn(param_6)

	if flag_2 then
		v_3[param_5] = flag_2
	end
end
capturedVar_u_3._startBoundFn = _startBoundFn

local function _stopBoundFn(self_3, param_7) --[[ Line: 96 ]]
	local flag_3 = self_3._dtorMap[param_7]

	if flag_3 then
		flag_3()
		v_10[param_7] = nil
	end
end
capturedVar_u_3._stopBoundFn = _stopBoundFn

local function bindRoot(self_4, param_8) --[[ Line: 106 ]]
	--[[
	Upvalues:
		[1] = unbindNodeDescend
	--]]
	debug.profilebegin("AtomicBinding:BindRoot")
	local _parsedManifest = self_4._parsedManifest
	local _rootInstToRootNode = self_4._rootInstToRootNode
	local _manifestSizeTarget = self_4._manifestSizeTarget
	local v_9 = self_4._rootInstToManifest[param_8] == nil
	assert(v_9)
	local capturedVar_u_10 = {}
	v_13[param_8] = capturedVar_u_10
	debug.profilebegin("BuildTree")
	local state_table = {
		["alias"] = "root",
		["instance"] = param_8
	}

	if next(_parsedManifest) then
		state_table.children = {}
		state_table.connections = {}
	end

	_rootInstToRootNode[param_8] = state_table

	for index_6, entry_5 in pairs(_parsedManifest) do
		local v_11 = state_table

		for index_7, entry_6 in ipairs(entry_5) do
			local flag_4 = index_7 == #entry_5
			local connections_2 = v_11.children[entry_6] or {}

			if flag_4 then
				if connections_2.alias ~= nil then
					error("Multiple aliases assigned to one instance")
				end

				connections_2.alias = index_6
			else
				connections_2.children = connections_2.children or {}
				connections_2.connections = connections_2.connections or {}
			end

			v_11.children[entry_6] = connections_2
			v_11 = connections_2
		end
	end

	debug.profileend()

	local function processNode(connections_3) --[[ Line: 160 ]]
		--[[
		Upvalues:
			[1] = capturedVar_u_10
			[2] = processNode
			[3] = self_4
			[4] = param_8
			[5] = unbindNodeDescend
			[6] = _manifestSizeTarget
		--]]
		local ChildRemoved = assert(connections_3.instance)
		local alias = connections_3.alias
		local flag_5 = not connections_3.children

		if alias then
			capturedVar_u_10[alias] = ChildRemoved
		end

		if not flag_5 then
			local function processAddChild(Name) --[[ Line: 172 ]]
				--[[
				Upvalues:
					[1] = v_14
					[2] = processNode
				--]]
				local instance = v_14[Name.Name]

				if instance and instance.instance == nil then
					instance.instance = Name
					processNode(instance)
				end
			end

			local function processDeleteChild(Name_2) --[[ Line: 183 ]]
				--[[
				Upvalues:
					[1] = v_14
					[2] = self_4
					[3] = param_8
					[4] = unbindNodeDescend
					[5] = capturedVar_u_10
					[6] = ChildRemoved
					[7] = processNode
				--]]
				local instance_2 = v_14[Name_2.Name]

				if instance_2 then
					if instance_2.instance == Name_2 then
						self_4:_stopBoundFn(param_8)
						unbindNodeDescend(instance_2, capturedVar_u_10)
						local Name_3 = instance_2.instance == nil
						assert(Name_3)
						Name_3 = ChildRemoved:FindFirstChild(v_15)
						local instance_3 = Name_3 and v_14[Name_3.Name]

						if instance_3 then
							if instance_3.instance ~= nil then
								return
							end

							instance_3.instance = Name_3
							processNode(instance_3)
						end
					end
				else
					return
				end
			end

			for index_8, Name_4 in ipairs(ChildRemoved:GetChildren()) do
				local instance_4 = v_14[Name_4.Name]

				if not instance_4 or instance_4.instance ~= nil then
					continue
				end

				instance_4.instance = Name_4
				processNode(instance_4)
			end

			table.insert(connections_3.connections, ChildRemoved.ChildAdded:Connect(processAddChild))
			table.insert(connections_3.connections, ChildRemoved.ChildRemoved:Connect(processDeleteChild))
		end

		if flag_5 then
			local _manifestSizeTarget_2 = _manifestSizeTarget
			local amount_2 = 0

			for index_9 in pairs(capturedVar_u_10) do
				amount_2 = amount_2 + 1
			end

			local v_12 = amount_2 <= _manifestSizeTarget_2
			assert(v_12, amount_2)

			if amount_2 == _manifestSizeTarget_2 then
				self_4:_startBoundFn(param_8, capturedVar_u_10)
			end
		end
	end

	debug.profilebegin("ResolveTree")
	processNode(state_table)
	debug.profileend()
	debug.profileend()
end
capturedVar_u_3.bindRoot = bindRoot

local function unbindRoot(self_5, param_9) --[[ Line: 236 ]]
	--[[
	Upvalues:
		[1] = unbindNodeDescend
	--]]
	local _rootInstToManifest = self_5._rootInstToManifest
	self_5:_stopBoundFn(param_9)
	local flag_6 = self_5._rootInstToRootNode[param_9]

	if flag_6 then
		unbindNodeDescend(flag_6, (assert(_rootInstToManifest[param_9])))
		v_16[param_9] = nil
	end

	_rootInstToManifest[param_9] = nil
end
capturedVar_u_3.unbindRoot = unbindRoot

local function destroy(self_6) --[[ Line: 252 ]]
	--[[
	Upvalues:
		[1] = unbindNodeDescend
	--]]
	debug.profilebegin("AtomicBinding:destroy")

	for index_10, entry_7 in pairs(self_6._dtorMap) do
		entry_7:destroy()
	end

	table.clear(self_6._dtorMap)

	for index_11, entry_8 in ipairs(self_6._connections) do
		entry_8:Disconnect()
	end

	table.clear(self_6._connections)
	local rootInstToManifestTable = self_6._rootInstToManifest

	for index_12, entry_9 in pairs(self_6._rootInstToRootNode) do
		unbindNodeDescend(entry_9, (assert(rootInstToManifestTable[index_12])))
	end

	table.clear(self_6._rootInstToManifest)
	table.clear(self_6._rootInstToRootNode)
	debug.profileend()
end
capturedVar_u_3.destroy = destroy

return capturedVar_u_3
