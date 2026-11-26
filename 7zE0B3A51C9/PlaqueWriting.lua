-- [[ game.StarterPlayer.StarterPlayerScripts.Client.PlaqueWriting ]]
-- Decompiled with x2125.xyz
local CollectionService = game:GetService("CollectionService")
local JapaneseText = require(script.Parent.JapaneseText)
local color = Color3.fromRGB(222, 186, 104)
local v_1 = {}

local function write(flag: userdata) --[[ Line: 29 ]]
	--[[
	Upvalues:
		[1] = JapaneseText
		[2] = color
	--]]
	if flag:IsA("BasePart") and not flag:FindFirstChild("Writing") then
		local Writing = flag:GetAttribute("Writing")
		local v_2 = flag:GetAttribute("WritingColour")
		local Name_2, flag_2

		if type(Writing) == "string" then
			if typeof(v_2) ~= "Color3" then
				v_2 = color
			end

			flag_2 = JapaneseText.build(Writing, v_2)
		else
			flag_2 = nil
		end

		if flag_2 ~= nil then
			for index, Name in Enum.NormalId:GetEnumItems() do
				if Name.Name ~= flag:GetAttribute("WritingFace") then
					continue
				end

				Name_2 = Name
			end

			v_2 = Instance.new("SurfaceGui")
			v_2.Name = "Writing"
			v_2.Face = Enum.NormalId.Front
			v_2.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
			v_2.PixelsPerStud = 50
			v_2.LightInfluence = 1
			local ilabel = Instance.new("ImageLabel")
			ilabel.BackgroundTransparency = 1
			ilabel.AnchorPoint = Vector2.new(0.5, 0.5)
			ilabel.Position = UDim2.fromScale(0.5, 0.5)
			ilabel.Size = UDim2.fromScale(0.72, 0.72)
			ilabel.ScaleType = Enum.ScaleType.Fit
			ilabel.ImageContent = Content.fromObject(flag_2)
			ilabel.Parent = v_2
			v_2.Parent = flag
		end
	else
		return
	end
end

local function start() --[[ Line: 62 ]]
	--[[
	Upvalues:
		[1] = CollectionService
		[2] = write
	--]]
	CollectionService:GetInstanceAddedSignal("Plaque"):Connect(write)

	for index_2, entry in CollectionService:GetTagged("Plaque") do
		task.spawn(write, entry)
	end
end
v_1.start = start

return v_1
