-- [[ game.StarterPlayer.StarterPlayerScripts.Client.LevelUp ]]
-- Decompiled with x2125.xyz
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local ArenaLayout = require(Shared.ArenaLayout)
local Forging = require(Shared.Forging)
local Lang = require(Shared.Lang)
local SwordConfig = require(Shared.SwordConfig)
local HideUI = require(script.Parent.HideUI)
local Hud = require(script.Parent.Hud)
local Language = require(script.Parent.Language)
local Sounds = require(script.Parent.Sounds)
local ScreenScale = require(script.Parent.ScreenScale)
local UIState = require(script.Parent.UIState)
local color = Color3.fromRGB(240, 236, 226)
local color_2 = Color3.fromRGB(176, 170, 162)
local color_3 = Color3.new(1, 1, 1)
local color_4 = Color3.fromRGB(24, 22, 20)
local color_5 = Color3.fromRGB(206, 30, 40)
local font = Font.new("rbxasset://fonts/families/JosefinSans.json", Enum.FontWeight.Light)
local font_2 = Font.new("rbxasset://fonts/families/JosefinSans.json", Enum.FontWeight.Regular)
local font_3 = Font.new("rbxasset://fonts/families/JosefinSans.json", Enum.FontWeight.SemiBold)
local mark = Lang.mark
local t = Language.t
local localPlayer = Players.LocalPlayer
local playTable = {}
local LevelUp = nil
local capturedVar_u_1 = nil
local label = nil
local UIScale = nil
local uiStyle = nil
local frame = nil
local collection = {}
local amount = 0

local function label_3(param: userdata, value: number, param_2: userdata, param_3: number) --[[ Line: 75 ]]
	--[[
	Upvalues:
		[1] = color
		[2] = color_4
	--]]
	local label_2 = Instance.new("TextLabel")
	label_2.BackgroundTransparency = 1
	label_2.AnchorPoint = Vector2.new(0.5, 0)
	label_2.Position = UDim2.new(0.5, 0, 0, param_3)
	label_2.Size = UDim2.fromOffset(640, value + 8)
	label_2.FontFace = param_2
	label_2.TextSize = value
	label_2.TextColor3 = color
	label_2.TextStrokeColor3 = color_4
	label_2.TextStrokeTransparency = 0.6
	label_2.TextTransparency = 1
	label_2.Text = ""
	label_2.Parent = param
	return label_2
end

local function tween(param_4: userdata, param_5: number, param_6, param_7, param_8) --[[ Line: 92 ]]
	--[[
	Upvalues:
		[1] = TweenService
	--]]
	TweenService:Create(param_4, TweenInfo.new(param_5, param_7 or Enum.EasingStyle.Quad, param_8 or Enum.EasingDirection.Out), param_6):Play()
end

local function spacedLine(param_9: string, param_10) --[[ Line: 99 ]]
	--[[
	Upvalues:
		[1] = t
		[2] = Lang
		[3] = Language
	--]]
	local collectionTable = {}
	local flag

	for index in string.gmatch(t(param_9), "%S+") do
		flag = string.find(index, "{", 1, true) ~= nil
		local state_table = {
			["UDim2"] = nil,
			["Position"] = nil
		}
		local v_2

		if flag then
			v_2 = Lang.fill(index, param_10)
		else
			v_2 = Language.spaced(index)
		end

		state_table.Text = v_2
		state_table.Whole = flag
		table.insert(collectionTable, state_table)
	end

	local state_table = {}

	for index_2, collection_2 in collectionTable do
		if index_2 > 1 then
			flag = (collection_2.Whole or collectionTable[index_2 - 1].Whole) and "  " or "   "
			table.insert(state_table, flag)
		end

		table.insert(state_table, collection_2.Text)
	end

	return table.concat(state_table)
end

local function unlockedAt(flag_2: number, flag_3: number) --[[ Line: 116 ]]
	--[[
	Upvalues:
		[1] = Forging
	--]]
	for index_3 = 1, Forging.MaxRank do
		local flag_4 = Forging.levelFor(index_3)

		if flag_3 >= flag_4 or flag_4 > flag_2 then
			continue
		end

		return index_3, Forging.reward(index_3)
	end

	return nil, nil
end

local function play(self: number, param_11: number?, flag_5: number?) --[[ Line: 126 ]]
	--[[
	Upvalues:
		[1] = amount
		[2] = unlockedAt
		[3] = LevelUp
		[4] = UIState
		[5] = Sounds
		[6] = SwordConfig
		[7] = capturedVar_u_1
		[8] = Language
		[9] = t
		[10] = label
		[11] = color_3
		[12] = uiStyle
		[13] = UIScale
		[14] = TweenService
		[15] = collection
		[16] = frame
		[17] = color
		[18] = spacedLine
		[19] = mark
		[20] = Lang
		[21] = color_5
		[22] = ArenaLayout
		[23] = Hud
	--]]
	amount = amount + 1
	local amount_2 = amount
	local param_12 = param_11 or self - 1
	local value_2 = unlockedAt(self, param_12) and 5.4 or 2.4

	local function still() --[[ Line: 131 ]]
		--[[
		Upvalues:
			[1] = amount
			[2] = amount_2
		--]]
		return amount == amount_2
	end

	LevelUp.Enabled = not UIState.HideUI
	Sounds.flat(SwordConfig.Sounds.LevelUp, 0.8, 0.02)
	capturedVar_u_1.Text = Language.spaced(t("LEVEL"))
	label.Text = tostring(param_12)
	label.TextColor3 = color_3
	uiStyle.Enabled = true
	uiStyle.Offset = Vector2.new(-1.2, 0)
	UIScale.Scale = 0.85
	TweenService:Create(capturedVar_u_1, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
		["EasingStyle"] = 0.15,
		["EasingDirection"] = 0.7
	}):Play()
	TweenService:Create(label, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
		["EasingStyle"] = 0,
		["EasingDirection"] = 0.5
	}):Play()
	TweenService:Create(UIScale, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
		["Enum"] = 1
	}):Play()

	for index_4, collection_3 in collection do
		collection_3.TextTransparency = 1
		collection_3.TextStrokeTransparency = 1
	end

	task.delay(0.28, function() --[[ Line: 151 ]]
		--[[
		Upvalues:
			[1] = amount
			[2] = amount_2
			[3] = uiStyle
			[4] = TweenService
		--]]
		if amount == amount_2 then
			local v_3 = {
				nil,
				["Offset"] = Vector2.new(1.2, 0)
			}
			local easingStyle = Enum.EasingStyle.Sine
			local easingDirection = Enum.EasingDirection.InOut
			TweenService:Create(uiStyle, TweenInfo.new(0.5, easingStyle or Enum.EasingStyle.Quad, easingDirection or Enum.EasingDirection.Out), v_3):Play()
		end
	end)
	task.delay(0.8300000000000001, function() --[[ Line: 157 ]]
		--[[
		Upvalues:
			[1] = amount
			[2] = amount_2
			[3] = uiStyle
			[4] = label
			[5] = color_3
			[6] = UIScale
			[7] = TweenService
			[8] = frame
			[9] = self
			[10] = color
			[11] = flag_5
			[12] = spacedLine
			[13] = mark
			[14] = unlockedAt
			[15] = param_12
			[16] = t
			[17] = Lang
			[18] = color_5
			[19] = ArenaLayout
			[20] = Hud
			[21] = collection
		--]]
		if amount == amount_2 then
			uiStyle.Enabled = false
			label.TextColor3 = color_3
			local easingStyle_2 = Enum.EasingStyle.Quad
			local easingDirection_2 = Enum.EasingDirection.Out
			TweenService:Create(UIScale, TweenInfo.new(0.12, easingStyle_2 or Enum.EasingStyle.Quad, easingDirection_2 or Enum.EasingDirection.Out), {
				["new"] = 1.35
			}):Play()
			frame.BackgroundTransparency = 0.1
			frame.Size = UDim2.fromOffset(40, 6)
			local stateTableState = {
				["Parent"] = 1,
				["EasingStyle"] = nil,
				["Size"] = UDim2.fromOffset(520, 2)
			}
			TweenService:Create(frame, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), stateTableState):Play()
			task.delay(0.12, function() --[[ Line: 167 ]]
				--[[
				Upvalues:
					[1] = amount
					[2] = amount_2
					[3] = label
					[4] = self
					[5] = UIScale
					[6] = TweenService
					[7] = color
					[8] = flag_5
					[9] = spacedLine
					[10] = mark
					[11] = unlockedAt
					[12] = param_12
					[13] = t
					[14] = Lang
					[15] = color_5
					[16] = ArenaLayout
					[17] = Hud
					[18] = collection
				--]]
				if amount == amount_2 then
					label.Text = tostring(self)
					local easingStyle_3 = Enum.EasingStyle.Back
					local easingDirection_3 = Enum.EasingDirection.Out
					TweenService:Create(UIScale, TweenInfo.new(0.55, easingStyle_3 or Enum.EasingStyle.Quad, easingDirection_3 or Enum.EasingDirection.Out), {
						["TextLabel"] = 1
					}):Play()
					local stateTableData = {
						["TweenInfo"] = nil,
						["TextColor3"] = color
					}
					TweenService:Create(label, TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), stateTableData):Play()
					local entry = {}

					if flag_5 and flag_5 > 0 then
						local v_4 = {}
						local stateTableTable = {
							["EasingDirection"] = nil,
							["count"] = flag_5
						}
						__set_list(v_4, 1, {spacedLine(mark("+{count} RENAME SPINS"), stateTableTable), color})
						table.insert(entry, v_4)
					end

					local flag_6, v_5 = unlockedAt(self, param_12)

					if flag_6 and v_5 then
						local v_6 = { t("FORGE RANK {rank} UNLOCKED: {name}  ·  GO TO THE FORGE", {
								["gmatch"] = nil,
								["%S+"] = nil,
								["rank"] = flag_6,
								["name"] = Lang.upper(v_5.Name)
							}), color_5 }
						table.insert(entry, v_6)
					end

					local UnderLevel = ArenaLayout.Beginners.UnderLevel

					if param_12 < UnderLevel and UnderLevel <= self then
						local v_7 = { t("PROMOTED  ·  FIGHT IN THE MAIN ARENA"), color_5 }
						table.insert(entry, v_7)
						Hud.notice(t("Promoted! The beginners\' ring is for under level {level}: fight in the main arena now.", {
							["   "] = nil,
							["level"] = ArenaLayout.Beginners.UnderLevel
						}), 10)
					end

					for index_5, collection_4 in collection do
						local entryTable = entry[index_5]
						collection_4.Text = not entryTable and "" or entryTable[1]
						local color_6

						if entryTable then
							color_6 = entryTable[2]
						else
							color_6 = color
						end

						collection_4.TextColor3 = color_6

						if not entryTable then
							continue
						end

						task.delay(index_5 * 0.15, function() --[[ Line: 194 ]]
							--[[
							Upvalues:
								[1] = amount
								[2] = amount_2
								[3] = collection_4
								[4] = TweenService
							--]]
							if amount == amount_2 then
								TweenService:Create(collection_4, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
									0,
									["new"] = 0.55
								}):Play()
							end
						end)
					end
				end
			end)
		end
	end)
	task.delay(value_2 + 0.98, function() --[[ Line: 204 ]]
		--[[
		Upvalues:
			[1] = amount
			[2] = amount_2
			[3] = capturedVar_u_1
			[4] = label
			[5] = collection
			[6] = TweenService
			[7] = LevelUp
		--]]
		if amount == amount_2 then
			for index_6, entry_2 in {
				capturedVar_u_1,
				label,
				collection[1],
				collection[2],
				collection[3]
			} do
				TweenService:Create(entry_2, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					1,
					["new"] = 1
				}):Play()
			end

			task.delay(0.7, function() --[[ Line: 211 ]]
				--[[
				Upvalues:
					[1] = amount
					[2] = amount_2
					[3] = LevelUp
				--]]
				if amount == amount_2 then
					LevelUp.Enabled = false
				end
			end)
		end
	end)
end
playTable.play = play

local function isShowing() --[[ Line: 220 ]]
	--[[
	Upvalues:
		[1] = LevelUp
	--]]
	local Enabled

	if LevelUp == nil then
		Enabled = false
	else
		Enabled = LevelUp.Enabled
	end

	return Enabled
end
playTable.isShowing = isShowing

local function start() --[[ Line: 224 ]]
	--[[
	Upvalues:
		[1] = LevelUp
		[2] = ScreenScale
		[3] = capturedVar_u_1
		[4] = label_3
		[5] = font_2
		[6] = frame
		[7] = color_3
		[8] = label
		[9] = font
		[10] = UIScale
		[11] = uiStyle
		[12] = color_2
		[13] = collection
		[14] = font_3
		[15] = localPlayer
		[16] = HideUI
		[17] = ReplicatedStorage
		[18] = UIState
		[19] = playTable
		[20] = RunService
	--]]
	LevelUp = Instance.new("ScreenGui")
	LevelUp.Name = "LevelUp"
	LevelUp.ResetOnSpawn = false
	LevelUp.IgnoreGuiInset = true
	LevelUp.DisplayOrder = 4
	LevelUp.Enabled = false
	ScreenScale.apply(LevelUp)
	local frame_2 = Instance.new("Frame")
	frame_2.BackgroundTransparency = 1
	frame_2.AnchorPoint = Vector2.new(0.5, 0)
	frame_2.Position = UDim2.new(0.5, 0, 0.2, 0)
	frame_2.Size = UDim2.fromOffset(640, 220)
	frame_2.Parent = LevelUp
	capturedVar_u_1 = label_3(frame_2, 14, font_2, 0)
	frame = Instance.new("Frame")
	frame.AnchorPoint = Vector2.new(0.5, 0.5)
	frame.Position = UDim2.new(0.5, 0, 0, 70)
	frame.BackgroundColor3 = color_3
	frame.BackgroundTransparency = 1
	frame.BorderSizePixel = 0
	frame.Parent = frame_2
	label = label_3(frame_2, 96, font, 22)
	label.ZIndex = 2
	UIScale = Instance.new("UIScale")
	UIScale.Parent = label
	uiStyle = Instance.new("UIGradient")
	uiStyle.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, color_2),
		ColorSequenceKeypoint.new(0.42, color_2),
		ColorSequenceKeypoint.new(0.5, color_3),
		ColorSequenceKeypoint.new(0.58, color_2),
		ColorSequenceKeypoint.new(1, color_2)
	})
	uiStyle.Rotation = 20
	uiStyle.Enabled = false
	uiStyle.Parent = label
	collection[1] = label_3(frame_2, 15, font_3, 132)
	collection[2] = label_3(frame_2, 15, font_3, 158)
	collection[3] = label_3(frame_2, 15, font_3, 184)
	LevelUp.Parent = localPlayer:WaitForChild("PlayerGui")
	HideUI.changed(function(flag_7) --[[ Line: 266 ]]
		--[[
		Upvalues:
			[1] = LevelUp
		--]]
		if flag_7 then
			LevelUp.Enabled = false
		end
	end)
	task.spawn(function() --[[ Line: 272 ]]
		--[[
		Upvalues:
			[1] = ReplicatedStorage
			[2] = UIState
			[3] = playTable
		--]]
		ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Progress").OnClientEvent:Connect(function(arguments, flag_8, flag_9, flag_10) --[[ Line: 274 ]]
			--[[
			Upvalues:
				[1] = UIState
				[2] = playTable
			--]]
			if arguments == "Level" and (type(flag_8) == "number" and UIState.Playing) then
				if type(flag_10) ~= "number" then
					flag_10 = nil
				end

				if type(flag_9) ~= "number" then
					flag_9 = nil
				end

				playTable.play(flag_8, flag_10, flag_9)
			end
		end)
	end)

	if RunService:IsStudio() then
		local StudioLevelUpInput = Instance.new("BindableFunction")
		StudioLevelUpInput.Name = "StudioLevelUpInput"

		local function OnInvoke(self_2: number, param_13: number?, param_14: number?) --[[ Line: 283 ]]
			--[[
			Upvalues:
				[1] = playTable
			--]]
			playTable.play(self_2, param_13, param_14 or 10)
			return true
		end
		StudioLevelUpInput.OnInvoke = OnInvoke

		StudioLevelUpInput.Parent = ReplicatedStorage
	end
end
playTable.start = start

return playTable
