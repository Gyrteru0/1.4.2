-- [[ game.StarterPlayer.StarterPlayerScripts.Client.DojoWriting ]]
-- Decompiled with x2125.xyz
local CollectionService = game:GetService("CollectionService")
local Shared = game:GetService("ReplicatedStorage"):WaitForChild("Shared")
local DojoLayout = require(Shared.DojoLayout)
local JapaneseText = require(script.Parent.JapaneseText)
local color = Color3.fromRGB(26, 22, 20)
local v_1 = {}

local function layoutOf(flag: string) --[[ Line: 43 ]]
	--[[
	Upvalues:
		[1] = DojoLayout
	--]]
	if flag == "Kamiza" then
		return DojoLayout.KamizaWriting.Columns, DojoLayout.KamizaWriting.Area
	end

	for index, Writing_2 in DojoLayout.Readables do
		if Writing_2.Topic ~= flag then
			continue
		end

		return Writing_2.Writing, DojoLayout.WritingArea
	end

	return nil, DojoLayout.WritingArea
end

local function write(flag_2: userdata) --[[ Line: 55 ]]
	--[[
	Upvalues:
		[1] = DojoLayout
		[2] = JapaneseText
		[3] = color
	--]]
	if not flag_2:IsA("BasePart") or flag_2:FindFirstChild("Writing") then
		return
	end

	local v_2 = flag_2:GetAttribute("Writing")
	local Columns = type(v_2) ~= "string" and "" or v_2
	local v_3, WritingFace, Name_2, Writing, entry, amount, _, _, sizeOf, Y_2, Y, _, value, frame, flag_3, ilabel, v_5, _, label

	if Columns == "Kamiza" then
		v_2 = DojoLayout.KamizaWriting.Columns
		v_3 = DojoLayout.KamizaWriting.Area

		if v_2 ~= nil and #v_2 ~= 0 then
			WritingFace = flag_2:GetAttribute("WritingFace")

			for index_2, Name in Enum.NormalId:GetEnumItems() do
				if Name.Name ~= WritingFace then
					continue
				end

				Name_2 = Name
			end

			Writing = Instance.new("SurfaceGui")
			Writing.Name = "Writing"
			Writing.Face = Enum.NormalId.Front
			Writing.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
			Writing.PixelsPerStud = 80
			Writing.LightInfluence = 1
			entry = {}
			amount = 0

			for index_3, Column in v_2 do
				sizeOf, Y_2 = pcall(JapaneseText.sizeOf, Column.Image)

				if sizeOf then
					Y = Y_2.Y
				else
					Y = utf8.len(Column.Text) or 1
				end

				entry[index_3] = Y
				amount = math.max(amount, entry[index_3])
			end

			value = v_3.Width / #v_2

			for index_4, Column_2 in v_2 do
				frame = Instance.new("Frame")
				frame.Name = "Column" .. index_4
				frame.BackgroundTransparency = 1
				frame.AnchorPoint = Vector2.new(1, 0)
				frame.Position = UDim2.fromScale(1 - v_3.Right - (index_4 - 1) * value, v_3.Top)
				frame.Size = UDim2.fromScale(value, v_3.Height * entry[index_4] / amount)
				flag_3 = JapaneseText.build(Column_2.Image, color)

				if flag_3 then
					ilabel = Instance.new("ImageLabel")
					ilabel.BackgroundTransparency = 1
					ilabel.AnchorPoint = Vector2.new(0.5, 0)
					ilabel.Position = UDim2.fromScale(0.5, 0)
					ilabel.Size = UDim2.fromScale(0.85, 1)
					ilabel.ScaleType = Enum.ScaleType.Fit
					ilabel.ImageContent = Content.fromObject(flag_3)
					ilabel.Parent = frame
				else
					v_5 = {}

					for index_5, entry_2 in utf8.codes(Column_2.Text) do
						table.insert(v_5, utf8.char(entry_2))
					end

					label = Instance.new("TextLabel")
					label.BackgroundTransparency = 1
					label.Size = UDim2.fromScale(0.85, 1)
					label.Position = UDim2.fromScale(0.075, 0)
					label.Text = table.concat(v_5, "\n")
					label.TextScaled = true
					label.TextColor3 = color
					label.TextYAlignment = Enum.TextYAlignment.Top
					label.Parent = frame
				end

				frame.Parent = Writing
			end

			Writing.Parent = flag_2
		end
	else
		for index_6, Writing_3 in DojoLayout.Readables do
			if Writing_3.Topic ~= Columns then
				continue
			end

			v_2 = Writing_3.Writing
			v_3 = DojoLayout.WritingArea

			if v_2 ~= nil and #v_2 ~= 0 then
				WritingFace = flag_2:GetAttribute("WritingFace")

				for index_2, Name in Enum.NormalId:GetEnumItems() do
					if Name.Name ~= WritingFace then
						continue
					end

					Name_2 = Name
				end

				Writing = Instance.new("SurfaceGui")
				Writing.Name = "Writing"
				Writing.Face = Enum.NormalId.Front
				Writing.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
				Writing.PixelsPerStud = 80
				Writing.LightInfluence = 1
				entry = {}
				amount = 0

				for index_3, Column in v_2 do
					sizeOf, Y_2 = pcall(JapaneseText.sizeOf, Column.Image)

					if sizeOf then
						Y = Y_2.Y
					else
						Y = utf8.len(Column.Text) or 1
					end

					entry[index_3] = Y
					amount = math.max(amount, entry[index_3])
				end

				value = v_3.Width / #v_2

				for index_4, Column_2 in v_2 do
					frame = Instance.new("Frame")
					frame.Name = "Column" .. index_4
					frame.BackgroundTransparency = 1
					frame.AnchorPoint = Vector2.new(1, 0)
					frame.Position = UDim2.fromScale(1 - v_3.Right - (index_4 - 1) * value, v_3.Top)
					frame.Size = UDim2.fromScale(value, v_3.Height * entry[index_4] / amount)
					flag_3 = JapaneseText.build(Column_2.Image, color)

					if flag_3 then
						ilabel = Instance.new("ImageLabel")
						ilabel.BackgroundTransparency = 1
						ilabel.AnchorPoint = Vector2.new(0.5, 0)
						ilabel.Position = UDim2.fromScale(0.5, 0)
						ilabel.Size = UDim2.fromScale(0.85, 1)
						ilabel.ScaleType = Enum.ScaleType.Fit
						ilabel.ImageContent = Content.fromObject(flag_3)
						ilabel.Parent = frame
					else
						v_5 = {}

						for index_5, entry_2 in utf8.codes(Column_2.Text) do
							table.insert(v_5, utf8.char(entry_2))
						end

						label = Instance.new("TextLabel")
						label.BackgroundTransparency = 1
						label.Size = UDim2.fromScale(0.85, 1)
						label.Position = UDim2.fromScale(0.075, 0)
						label.Text = table.concat(v_5, "\n")
						label.TextScaled = true
						label.TextColor3 = color
						label.TextYAlignment = Enum.TextYAlignment.Top
						label.Parent = frame
					end

					frame.Parent = Writing
				end

				Writing.Parent = flag_2
			end
		end

		v_3 = DojoLayout.WritingArea
		v_2 = nil

		if v_2 ~= nil and #v_2 ~= 0 then
			WritingFace = flag_2:GetAttribute("WritingFace")

			for index_2, Name in Enum.NormalId:GetEnumItems() do
				if Name.Name ~= WritingFace then
					continue
				end

				Name_2 = Name
			end

			Writing = Instance.new("SurfaceGui")
			Writing.Name = "Writing"
			Writing.Face = Enum.NormalId.Front
			Writing.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
			Writing.PixelsPerStud = 80
			Writing.LightInfluence = 1
			entry = {}
			amount = 0

			for index_3, Column in v_2 do
				sizeOf, Y_2 = pcall(JapaneseText.sizeOf, Column.Image)

				if sizeOf then
					Y = Y_2.Y
				else
					Y = utf8.len(Column.Text) or 1
				end

				entry[index_3] = Y
				amount = math.max(amount, entry[index_3])
			end

			value = v_3.Width / #v_2

			for index_4, Column_2 in v_2 do
				frame = Instance.new("Frame")
				frame.Name = "Column" .. index_4
				frame.BackgroundTransparency = 1
				frame.AnchorPoint = Vector2.new(1, 0)
				frame.Position = UDim2.fromScale(1 - v_3.Right - (index_4 - 1) * value, v_3.Top)
				frame.Size = UDim2.fromScale(value, v_3.Height * entry[index_4] / amount)
				flag_3 = JapaneseText.build(Column_2.Image, color)

				if flag_3 then
					ilabel = Instance.new("ImageLabel")
					ilabel.BackgroundTransparency = 1
					ilabel.AnchorPoint = Vector2.new(0.5, 0)
					ilabel.Position = UDim2.fromScale(0.5, 0)
					ilabel.Size = UDim2.fromScale(0.85, 1)
					ilabel.ScaleType = Enum.ScaleType.Fit
					ilabel.ImageContent = Content.fromObject(flag_3)
					ilabel.Parent = frame
				else
					v_5 = {}

					for index_5, entry_2 in utf8.codes(Column_2.Text) do
						table.insert(v_5, utf8.char(entry_2))
					end

					label = Instance.new("TextLabel")
					label.BackgroundTransparency = 1
					label.Size = UDim2.fromScale(0.85, 1)
					label.Position = UDim2.fromScale(0.075, 0)
					label.Text = table.concat(v_5, "\n")
					label.TextScaled = true
					label.TextColor3 = color
					label.TextYAlignment = Enum.TextYAlignment.Top
					label.Parent = frame
				end

				frame.Parent = Writing
			end

			Writing.Parent = flag_2
		end
	end
end

local function start() --[[ Line: 124 ]]
	--[[
	Upvalues:
		[1] = CollectionService
		[2] = write
	--]]
	CollectionService:GetInstanceAddedSignal("DojoWriting"):Connect(write)

	for index_7, entry_3 in CollectionService:GetTagged("DojoWriting") do
		task.spawn(write, entry_3)
	end
end
v_1.start = start

return v_1
