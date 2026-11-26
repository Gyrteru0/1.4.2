-- [[ game.StarterPlayer.StarterPlayerScripts.Client.XPFeed ]]
-- Decompiled with x2125.xyz
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Lang = require(Shared.Lang)
local Names = require(Shared.Names)
local SwordConfig = require(Shared.SwordConfig)
local InputMode = require(script.Parent.InputMode)
local Language = require(script.Parent.Language)
local NameStyle = require(script.Parent.NameStyle)
local Sounds = require(script.Parent.Sounds)
local ScreenScale = require(script.Parent.ScreenScale)
local UIState = require(script.Parent.UIState)
local color = Color3.fromRGB(24, 22, 20)
local color_2 = Color3.fromRGB(240, 236, 226)
local color_3 = Color3.fromRGB(200, 196, 188)
local font = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold)
local mark = Lang.mark
local t = Language.t
local state_table = {
	["Outpost holder defeated"] = nil,
	["assist"] = nil,
	["Assist on {who}"] = nil,
	["tutorial"] = nil,
	["Finished the dojo"] = nil,
	["duel"] = nil,
	["RightArm"] = mark("Severed {who}\'s right arm"),
	["LeftArm"] = mark("Severed {who}\'s left arm"),
	["RightLeg"] = mark("Severed {who}\'s right leg"),
	["LeftLeg"] = mark("Severed {who}\'s left leg"),
	["Torso"] = mark("Severed {who}\'s body"),
	["Head"] = mark("Severed {who}\'s head")
}
local stateTableState = {
	["Outpost holder defeated"] = nil,
	["assist"] = nil,
	["Assist on {who}"] = nil,
	["tutorial"] = nil,
	["Finished the dojo"] = nil,
	["duel"] = nil,
	["RightArm"] = mark("Wounded {who}\'s right arm"),
	["LeftArm"] = mark("Wounded {who}\'s left arm"),
	["RightLeg"] = mark("Wounded {who}\'s right leg"),
	["LeftLeg"] = mark("Wounded {who}\'s left leg"),
	["Torso"] = mark("Wounded {who}\'s body"),
	["Head"] = mark("Wounded {who}\'s head")
}
local capturedVar_u_1 = mark("Dummy")
local localPlayer = Players.LocalPlayer
local v_2 = {}
local XPFeed = nil
local entry = {}

local function escape(param: string) --[[ Line: 113 ]]
	return param:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")
end

local function named(flag: string) --[[ Line: 120 ]]
	--[[
	Upvalues:
		[1] = Names
	--]]
	if Names.get(flag) == nil then
		return flag:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")
	else
		return string.format("<font color=\"#%s\">%s</font>", Names.colourOf(flag):ToHex(), (flag:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")))
	end
end

local function describe(flag_2: string, flag_3: string?, flag_4: string?) --[[ Line: 130 ]]
	--[[
	Upvalues:
		[1] = named
		[2] = t
		[3] = state_table
		[4] = stateTableState
	--]]
	local flag_5

	if flag_3 then
		flag_5 = named(flag_3)
	else
		flag_5 = nil
	end

	if flag_2 == "kill" and flag_5 then
		return t("Killed {who}", {
			["&amp;"] = nil,
			["who"] = flag_5
		})
	else
		local flag_6

		if flag_2 == "limb" and flag_5 then
			if flag_4 then
				flag_6 = state_table[flag_4]
			else
				flag_6 = nil
			end

			if flag_6 then
				return t(flag_6, {
					["&amp;"] = nil,
					["who"] = flag_5
				})
			else
				return t("Severed {who}", {
					["&amp;"] = nil,
					["who"] = flag_5
				})
			end
		elseif flag_2 == "wound" and flag_5 then
			if flag_4 then
				flag_6 = stateTableState[flag_4]
			else
				flag_6 = nil
			end

			if flag_6 then
				return t(flag_6, {
					["&amp;"] = nil,
					["who"] = flag_5
				})
			else
				return t("Wounded {who}", {
					["&amp;"] = nil,
					["who"] = flag_5
				})
			end
		elseif flag_2 == "bounty" and flag_5 then
			return t("You ended {victim}\'s {red}{count} streak{stop}", {
				["string"] = nil,
				["format"] = "<font color=\"#E0464E\">",
				["colourOf"] = "</font>",
				["named"] = nil,
				["victim"] = flag_5,
				["count"] = tonumber(flag_4) or 0
			})
		elseif flag_2 == "outpost" then
			return t("Outpost held")
		elseif flag_2 == "outpostkill" then
			return t("Outpost holder defeated")
		elseif flag_2 == "assist" and flag_5 then
			return t("Assist on {who}", {
				["&amp;"] = nil,
				["who"] = flag_5
			})
		elseif flag_2 == "tutorial" then
			return t("Finished the dojo")
		elseif flag_2 == "duel" and flag_5 then
			return t("Won the 1v1 against {name}", {
				["count"] = nil,
				["name"] = flag_5
			})
		elseif flag_2 == "boss" and flag_5 then
			return t("Defeated {name}", {
				["count"] = nil,
				["name"] = flag_5
			})
		elseif flag_2 == "community" then
			return t("Joined the community")
		elseif flag_2 == "christmas" then
			return t("Merry Christmas")
		elseif flag_2 == "dailybonus" then
			return t("Daily bonus")
		elseif flag_2 == "code" and flag_3 then
			return t("Code {code}", {
				["duel"] = nil,
				["code"] = flag_3:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")
			})
		elseif flag_2 == "advent" and flag_3 then
			return t("Advent calendar, day {day}", {
				["Code {code}"] = nil,
				["day"] = flag_3:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")
			})
		elseif flag_2 == "quest" and flag_3 then
			return t("Quest done: {who}", {
				["&amp;"] = nil,
				["who"] = flag_3
			})
		else
			return (flag_2 ~= "path" or not flag_3) and "" or t("Path: {who}", {
				["&amp;"] = nil,
				["who"] = flag_3
			})
		end
	end
end

local function fighterName(Name: userdata) --[[ Line: 178 ]]
	--[[
	Upvalues:
		[1] = Names
		[2] = t
		[3] = Players
		[4] = NameStyle
		[5] = capturedVar_u_1
	--]]
	local Family = Names.shown(Name)

	if Family then
		return t(Family)
	else
		Family = Name:GetAttribute("Family")

		if type(Family) == "string" and Family ~= "" then
			return Family
		else
			Family = Players:GetPlayerFromCharacter(Name)

			if Family then
				return NameStyle.of(Family)
			elseif string.match(Name.Name, "^Dummy") then
				return t(capturedVar_u_1)
			else
				return Name.Name
			end
		end
	end
end

local function push(text: string, textColor: userdata) --[[ Line: 195 ]]
	--[[
	Upvalues:
		[1] = XPFeed
		[2] = UIState
		[3] = font
		[4] = color
		[5] = entry
	--]]
	if XPFeed ~= nil and UIState.Playing then
		local Line = Instance.new("TextLabel")
		Line.Name = "Line"
		Line.BackgroundTransparency = 1
		Line.AnchorPoint = Vector2.new(1, 0.5)
		Line.Position = UDim2.new(1, -48, 0.5, 0)
		Line.Size = UDim2.fromOffset(520, 28)
		Line.TextXAlignment = Enum.TextXAlignment.Right
		Line.RichText = true
		Line.FontFace = font
		Line.TextSize = 20
		Line.Text = text
		Line.TextColor3 = textColor
		Line.TextStrokeColor3 = color
		Line.TextTransparency = 1
		Line.TextStrokeTransparency = 1
		Line.Parent = v_1
		local stateTableData = {
			["tonumber"] = nil,
			["outpost"] = nil,
			["Outpost held"] = 0,
			["Label"] = Line,
			["Born"] = os.clock()
		}
		table.insert(entry, stateTableData)
	end
end

local function addXP(flag_7: number, flag_8: string, param_2: string?, param_3: string?) --[[ Line: 220 ]]
	--[[
	Upvalues:
		[1] = describe
		[2] = t
		[3] = XPFeed
		[4] = UIState
		[5] = push
		[6] = color_2
		[7] = Sounds
		[8] = SwordConfig
	--]]
	local flag_9 = describe(flag_8, param_2, param_3)

	if flag_7 > 0 then
		flag_9 = flag_9 .. string.format("%s<font color=\"%s\">%s</font>", flag_9 == "" and "" or "  ", "#E8BA6E", t("+{amount}XP", {
			["escape"] = nil,
			["amount"] = flag_7
		}))
	end

	if flag_9 == "" or (XPFeed == nil or not UIState.Playing) then
		return
	else
		push(flag_9, color_2)

		if flag_8 == "kill" then
			Sounds.play(SwordConfig.Sounds.KillMark, workspace.CurrentCamera.CFrame.Position, 0.9, 0.05)
		elseif (flag_8 == "quest" or flag_8 == "path") and SwordConfig.Sounds.TutorialStep ~= 0 then
			Sounds.flat(SwordConfig.Sounds.TutorialStep, 0.6)
		end
	end
end

local function addSpins(flag_10: number, param_4: string, param_5: string?) --[[ Line: 238 ]]
	--[[
	Upvalues:
		[1] = describe
		[2] = t
		[3] = XPFeed
		[4] = UIState
		[5] = push
		[6] = color_2
	--]]
	local v_3 = describe(param_4, param_5, nil)
	local v_4

	if flag_10 == 1 then
		v_4 = t("+{count} free rename spin", {
			["&amp;"] = nil,
			["count"] = flag_10
		})
	else
		v_4 = t("+{count} free rename spins", {
			["&amp;"] = nil,
			["count"] = flag_10
		})
	end

	local v_5 = v_3 .. string.format("%s<font color=\"%s\">%s</font>", v_3 == "" and "" or "  ", "#E8BA6E", v_4)

	if XPFeed ~= nil and UIState.Playing then
		push(v_5, color_2)
	end
end

local function addKill(Killer) --[[ Line: 249 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = push
		[3] = t
		[4] = named
		[5] = fighterName
		[6] = color_3
	--]]
	if type(Killer) == "table" then
		local v_6 = Killer.Victim

		if typeof(v_6) == "Instance" then
			v_6 = Killer.Killer
			local flag_11 = Killer.Victim == localPlayer.Character
			local v_7

			if typeof(v_6) == "Instance" then
				if v_6 ~= localPlayer.Character then
					local stateTableTable = {
						["wound"] = nil,
						["Wounded {who}"] = nil,
						["killer"] = named(fighterName(v_6)),
						["victim"] = named(fighterName(v_13))
					}

					if flag_11 then
						v_7 = t("{killer} killed you", stateTableTable)
					else
						v_7 = t("{killer} killed {victim}", stateTableTable)
					end

					push(v_7, color_3)
				end

				return
			elseif Killer.Cause == "Paranormal" then
				return
			elseif Killer.Cause == "River" then
				if flag_11 then
					v_6 = t("you fell in the river")
				else
					v_6 = t("{who} fell in the river", {
						["ToHex"] = nil,
						["who"] = named(fighterName(v_13))
					})
				end

				push(v_6, color_3)
				return
			elseif Killer.Cause == "Tornado" then
				if flag_11 then
					v_6 = t("you were thrown by the tornado")
				else
					v_6 = t("{who} was thrown by the tornado", {
						["ToHex"] = nil,
						["who"] = named(fighterName(v_13))
					})
				end

				push(v_6, color_3)
			else
				if flag_11 then
					flag_11 = t("you bled out")
				else
					flag_11 = t("{who} bled out", {
						["ToHex"] = nil,
						["who"] = named(fighterName(v_13))
					})
				end

				push(flag_11, color_3)
			end
		end
	end
end

local function addStreak(Streak) --[[ Line: 272 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = named
		[3] = fighterName
		[4] = push
		[5] = t
		[6] = color_2
		[7] = color_3
	--]]
	if type(Streak) == "table" then
		local model = Streak.Model

		if typeof(model) == "Instance" then
			local Streak_2 = Streak.Streak

			if type(Streak_2) == "number" then
				local color_4 = Streak.Model == localPlayer.Character
				local state_table_2 = {
					["string"] = "<font color=\"#E0464E\">",
					["<font color=\"#%s\">%s</font>"] = "</font>",
					["ToHex"] = nil,
					["named"] = nil,
					["count"] = Streak.Streak,
					["who"] = named(fighterName(Streak.Model))
				}
				local v_8

				if color_4 then
					v_8 = t("You\'re on a {red}{count} streak{stop}", state_table_2)
				else
					v_8 = t("{who} is on a {red}{count} streak{stop}", state_table_2)
				end

				if color_4 then
					color_4 = color_2
				else
					color_4 = color_3
				end

				push(v_8, color_4)
				return
			end
		end
	end
end

local function addStreakEnded(Killer_2) --[[ Line: 282 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = Players
		[3] = named
		[4] = fighterName
		[5] = t
		[6] = push
		[7] = color_2
		[8] = color_3
	--]]
	if type(Killer_2) == "table" then
		local v_9 = Killer_2.Victim

		if typeof(v_9) == "Instance" then
			v_9 = Killer_2.Killer

			if typeof(v_9) == "Instance" then
				v_9 = Killer_2.Streak

				if type(v_9) == "number" then
					v_9 = Killer_2.Victim
					local v_10 = Killer_2.Killer

					if v_10 ~= localPlayer.Character or Players:GetPlayerFromCharacter(v_9) == nil then
						local state_table_3 = {
							["<font color=\"#%s\">%s</font>"] = "<font color=\"#E0464E\">",
							["ToHex"] = "</font>",
							["kill"] = nil,
							["Killed {who}"] = nil,
							["who"] = nil,
							["count"] = Killer_2.Streak,
							["killer"] = named(fighterName(v_10)),
							["victim"] = named(fighterName(v_9))
						}
						local v_11

						if v_9 == localPlayer.Character then
							v_11 = t("{killer} ended your {red}{count} streak{stop}", state_table_3)
						elseif v_10 == localPlayer.Character then
							v_11 = t("You ended {victim}\'s {red}{count} streak{stop}", state_table_3)
						else
							v_11 = t("{killer} ended {victim}\'s {red}{count} streak{stop}", state_table_3)
						end

						if v_9 == localPlayer.Character and true or v_10 == localPlayer.Character then
							v_10 = color_2
						else
							v_10 = color_3
						end

						push(v_11, v_10)
					end
				end
			end
		end
	end
end

local function update(value: number) --[[ Line: 304 ]]
	--[[
	Upvalues:
		[1] = localPlayer
		[2] = XPFeed
		[3] = UIState
		[4] = InputMode
		[5] = entry
	--]]
	local v_12 = localPlayer.Character

	if v_12 then
		v_12 = localPlayer.Character:FindFirstChildOfClass("Humanoid")
	end

	if XPFeed then
		local XPFeed_3 = XPFeed
		local value_2 = (v_12 ~= nil and v_12.Health > 0 or UIState.Spectating ~= nil) and not (UIState.InDojo or UIState.ImpactFrame)

		if value_2 then
			value_2 = not UIState.HideUI
		end

		XPFeed_3.Enabled = value_2
	end

	local value_2 = os.clock()
	local XPFeed_3 = InputMode.isTouch() and 0.7 or 0.5

	for index = #entry, 1, -1 do
		local value_3 = value_2 - entry[index].Born

		if value_3 >= 2.8 then
			v_14.Label:Destroy()
			table.remove(entry, index)
		else
			local value_4 = #entry - index
			local value_5 = value_4 * 28 - v_14.Lift
			value_4 = -value * 14
			v_14.Lift = v_14.Lift + value_5 * (1 - math.exp(value_4))
			v_14.Label.Position = UDim2.new(1, -48, XPFeed_3, -44 * value_3 / 2.8 - v_14.Lift)
			value_5 = value_3 / 0.15
			local value_6 = math.clamp(value_5, 0, 1)
			value_5 = (2.8 - value_3) / 0.9
			value_3 = value_6 * math.clamp(value_5, 0, 1)
			v_14.Label.TextTransparency = 1 - value_3
			v_14.Label.TextStrokeTransparency = 1 - value_3 * 0.5
		end
	end
end

local function start() --[[ Line: 330 ]]
	--[[
	Upvalues:
		[1] = ScreenScale
		[2] = localPlayer
		[3] = XPFeed
		[4] = RunService
		[5] = update
		[6] = ReplicatedStorage
		[7] = addXP
		[8] = addSpins
		[9] = addKill
		[10] = addStreak
		[11] = addStreakEnded
	--]]
	local XPFeed_2 = Instance.new("ScreenGui")
	XPFeed_2.Name = "XPFeed"
	XPFeed_2.ResetOnSpawn = false
	XPFeed_2.IgnoreGuiInset = true
	XPFeed_2.DisplayOrder = 4
	ScreenScale.apply(XPFeed_2)
	XPFeed_2.Parent = localPlayer:WaitForChild("PlayerGui")
	XPFeed = XPFeed_2
	RunService.RenderStepped:Connect(update)
	task.spawn(function() --[[ Line: 340 ]]
		--[[
		Upvalues:
			[1] = ReplicatedStorage
			[2] = addXP
			[3] = addSpins
		--]]
		ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Progress").OnClientEvent:Connect(function(arguments, flag_12, param_6, flag_13, flag_14) --[[ Line: 342 ]]
			--[[
			Upvalues:
				[1] = addXP
				[2] = addSpins
			--]]
			local param_8, param_7

			if arguments == "XP" and type(flag_12) == "number" then
				param_7 = type(param_6) ~= "string" and "" or param_6

				if type(flag_13) ~= "string" then
					flag_13 = nil
				end

				if type(flag_14) ~= "string" then
					flag_14 = nil
				end

				addXP(flag_12, param_7, flag_13, flag_14)
			elseif arguments == "Spins" and type(flag_12) == "number" then
				param_8 = type(param_6) ~= "string" and "" or param_6

				if type(flag_13) ~= "string" then
					flag_13 = nil
				end

				addSpins(flag_12, param_8, flag_13)
			end
		end)
	end)
	task.spawn(function() --[[ Line: 350 ]]
		--[[
		Upvalues:
			[1] = ReplicatedStorage
			[2] = addKill
			[3] = addStreak
			[4] = addStreakEnded
		--]]
		ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Combat").OnClientEvent:Connect(function(arguments_2, param_9) --[[ Line: 352 ]]
			--[[
			Upvalues:
				[1] = addKill
				[2] = addStreak
				[3] = addStreakEnded
			--]]
			if arguments_2 == "Kill" or arguments_2 == "BledOut" then
				addKill(param_9)
				return
			elseif arguments_2 == "Streak" then
				addStreak(param_9)
			elseif arguments_2 == "StreakEnded" then
				addStreakEnded(param_9)
			end
		end)
	end)
end
v_2.start = start

return v_2
