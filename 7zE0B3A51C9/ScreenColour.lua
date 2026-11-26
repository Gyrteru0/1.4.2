-- [[ game.StarterPlayer.StarterPlayerScripts.Client.ScreenColour ]]
-- Decompiled with x2125.xyz
local Lighting = game:GetService("Lighting")
local color = Color3.fromRGB(64, 135, 215)
local color_2 = Color3.fromRGB(128, 128, 128)
local v_1 = {}
local raycastParams = RaycastParams.new()
raycastParams.FilterType = Enum.RaycastFilterType.Exclude
local capturedVar_u_2 = {}

local function behind(self: number, param: number, flag) --[[ Line: 30 ]]
	--[[
	Upvalues:
		[1] = capturedVar_u_2
		[2] = raycastParams
		[3] = color_2
		[4] = Lighting
		[5] = color
	--]]
	local Direction = workspace.CurrentCamera:ViewportPointToRay(self, param)
	table.clear(capturedVar_u_2)

	if flag then
		table.move(flag, 1, #flag, 1, capturedVar_u_2)
	end

	local color_3 = nil
	local v_3

	for index = 1, 4 do
		raycastParams.FilterDescendantsInstances = capturedVar_u_2
		v_3 = workspace:Raycast(Direction.Origin, Direction.Direction * 1000, raycastParams)

		if v_3 == nil then
			break
		end

		local v_6 = v_3.Instance

		if v_6:IsA("Terrain") then
			local Material = v_3.Material
			v_3, color_3 = pcall(v_6.GetMaterialColor, v_6, Material)

			if not v_3 then
				color_3 = color_2
			end

			break
		end

		if v_6:IsA("BasePart") and v_6.Transparency < 0.7 then
			color_3 = v_6.Color
			break
		end

		table.insert(capturedVar_u_2, v_6)
	end

	if color_3 == nil then
		local v_6 = Lighting:FindFirstChildOfClass("Atmosphere")

		if v_6 then
			v_3 = v_6.Color
		else
			v_3 = Color3.fromRGB(190, 210, 230)
		end

		local Material = Direction.Direction.Unit.Y * 3
		color_3 = v_3:Lerp(color, (math.clamp(Material, 0, 1)))
	end

	local Material = Lighting:GetSunDirection().Y * 3 + 0.3
	local v_6 = math.clamp(Material, 0, 1) * 0.55 + 0.45
	return Color3.new(color_3.R * v_6, color_3.G * v_6, color_3.B * v_6)
end
v_1.behind = behind

local function inverse(self_2: userdata) --[[ Line: 67 ]]
	local color_4 = Color3.new(1 - self_2.R, 1 - self_2.G, 1 - self_2.B)
	local value = self_2.R * 0.3 + self_2.G * 0.59 + self_2.B * 0.11
	local flag_2 = value - 0.5

	if math.abs(flag_2) < 0.18 then
		if value < 0.5 then
			local color_5 = Color3.new(1, 1, 1)
		else
			local color_6 = Color3.new(0, 0, 0)
		end

		color_4 = color_4:Lerp(value, 0.55)
	end

	return color_4
end
v_1.inverse = inverse

return v_1
