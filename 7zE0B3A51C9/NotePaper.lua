-- [[ game.StarterPlayer.StarterPlayerScripts.Client.NotePaper ]]
-- Decompiled with x2125.xyz
local state_table = {
	["Paper"] = Color3.fromRGB(232, 220, 192),
	["Ink"] = Color3.fromRGB(45, 35, 27),
	["TitleSize"] = 28,
	["TextSize"] = 21,
	["ReaderSize"] = Vector2.new(460, 430)
}
local capturedVar_u_1 = Font.fromEnum(Enum.Font.Kalam)
local capturedVar_u_2 = Font.fromEnum(Enum.Font.SourceSans)
local color = Color3.fromRGB(133, 106, 72)

local function font(self: string) --[[ Line: 22 ]]
	--[[
	Upvalues:
		[1] = capturedVar_u_2
		[2] = capturedVar_u_1
	--]]
	for index, entry in utf8.codes(self) do
		if entry <= 591 or entry >= 7680 and entry <= 7935 or entry >= 8192 and entry <= 8303 then
			continue
		end

		return capturedVar_u_2
	end

	return capturedVar_u_1
end
state_table.font = font

local function decorate(self_2: userdata) --[[ Line: 33 ]]
	--[[
	Upvalues:
		[1] = color
	--]]
	local NotePaper = Instance.new("Frame")
	NotePaper.Name = "NotePaper"
	NotePaper.Size = UDim2.fromScale(1, 1)
	NotePaper.BackgroundColor3 = Color3.new(1, 1, 1)
	NotePaper.BorderSizePixel = 0
	NotePaper.ClipsDescendants = true
	NotePaper.ZIndex = 0
	local uiStyle = Instance.new("UIGradient")
	uiStyle.Rotation = 24
	uiStyle.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(229, 213, 179)), ColorSequenceKeypoint.new(0.45, Color3.fromRGB(250, 242, 221)), ColorSequenceKeypoint.new(1, Color3.fromRGB(214, 194, 158)) })
	uiStyle.Parent = NotePaper

	local function mark(param: string, param_2: number, param_3: number, param_4: number, param_5: number, param_6: number, backgroundColor: userdata) --[[ Line: 49 ]]
		--[[
		Upvalues:
			[1] = NotePaper
		--]]
		local frame = Instance.new("Frame")
		frame.Name = param
		frame.BorderSizePixel = 0
		frame.BackgroundColor3 = backgroundColor
		frame.BackgroundTransparency = param_6
		frame.Position = UDim2.fromScale(param_2, param_3)
		frame.Size = UDim2.fromScale(param_4, param_5)
		frame.ZIndex = 0
		frame.Parent = NotePaper
		return frame
	end

	local random = Random.new(1110)

	for index_2 = 0, 15 do
		local value = random:NextNumber(0.002, 0.007)
		mark("WornEdge", 0, index_2 / 16, value, 0.0625, 0.74, color)
		mark("WornEdge", 1 - value, index_2 / 16, value, 0.0625, 0.74, color)
	end

	for index_3 = 1, 48 do
		mark("Fibre", random:NextNumber(0.01, 0.97), random:NextNumber(0.01, 0.97), random:NextNumber(0.008, 0.035), 0.001, 0.91, color).Rotation = random:NextNumber(-30, 30)
	end

	mark("FoldShadow", 0, 0.57, 1, 0.003, 0.88, color)
	mark("FoldLight", 0, 0.573, 1, 0.002, 0.55, Color3.fromRGB(255, 248, 228))
	NotePaper.Parent = self_2
	return NotePaper
end
state_table.decorate = decorate

return state_table
