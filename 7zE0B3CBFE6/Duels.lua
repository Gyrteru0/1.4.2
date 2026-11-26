-- [[ game.StarterPlayer.StarterPlayerScripts.Client.Duels ]]
-- Decompiled with x2125.xyz
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local DuelLayout = require(Shared.DuelLayout)
local DuelRules = require(Shared.DuelRules)
local Fighting = require(Shared.Fighting)
local Lang = require(Shared.Lang)
local Names = require(Shared.Names)
local SwordConfig = require(Shared.SwordConfig)
local CameraLock = require(script.Parent.CameraLock)
local Forge = require(script.Parent.Forge)
local Hud = require(script.Parent.Hud)
local InputMode = require(script.Parent.InputMode)
local Keybinds = require(script.Parent.Keybinds)
local Kick = require(script.Parent.Kick)
local Language = require(script.Parent.Language)
local Loading = require(script.Parent.Loading)
local Menu = require(script.Parent.Menu)
local ScreenScale = require(script.Parent.ScreenScale)
local Sounds = require(script.Parent.Sounds)
local SwordController = require(script.Parent.SwordController)
local UIState = require(script.Parent.UIState)
local color = Color3.fromRGB(26, 24, 22)
local color_2 = Color3.fromRGB(96, 92, 86)
local color_3 = Color3.fromRGB(245, 242, 235)
local color_4 = Color3.fromRGB(188, 34, 40)
local font = Font.new("rbxasset://fonts/families/JosefinSans.json", Enum.FontWeight.Light)
local font_2 = Font.new("rbxasset://fonts/families/JosefinSans.json", Enum.FontWeight.Regular)
local font_3 = Font.new("rbxasset://fonts/families/JosefinSans.json", Enum.FontWeight.SemiBold)
local t = Language.t
local localPlayer = Players.LocalPlayer
local canBowButtonTable = {}
local Duel = nil
local Duels = nil
local Challenge = nil
local Who = nil
local frame = nil
local Visible = nil
local capturedVar_u_1 = nil
local gui = nil
local UIScale = nil
local gui_2 = nil
local flag_24 = nil
local RematchTable = nil
local text = nil
local Heading = nil
local ScoresTable = nil
local amount = 0

local function label_2(param: userdata, text_2: string, value: number, param_2: userdata, textColor: userdata, param_3: number, param_4: number?) --[[ Line: 149 ]]
	local label = Instance.new("TextLabel")
	label.BackgroundTransparency = 1
	label.AnchorPoint = Vector2.new(0.5, 0)
	label.Position = UDim2.new(0.5, 0, 0, param_3)
	label.Size = UDim2.new(0, param_4 or 400, 0, value + 8)
	label.FontFace = param_2
	label.TextSize = value
	label.TextColor3 = textColor
	label.Text = text_2
	label.RichText = true
	label.TextWrapped = true
	label.Parent = param
	return label
end

local function outline(param_5: userdata) --[[ Line: 165 ]]
	--[[
	Upvalues:
		[1] = color
	--]]
	param_5.TextStrokeColor3 = color
	param_5.TextStrokeTransparency = 0.55
end

local function coloured(param_6: string, flag, flag_2: boolean?) --[[ Line: 175 ]]
	--[[
	Upvalues:
		[1] = Names
		[2] = color
	--]]
	local color_5

	if type(flag) == "string" and Names.get(flag) then
		color_5 = Names.colourOf(flag)
	elseif flag_2 then
		color_5 = color
	else
		color_5 = Color3.new(1, 1, 1)
	end

	if flag_2 then
		color_5 = color_5:Lerp(color, 0.4)
	end

	return string.format("<font color=\"#%s\">%s</font>", color_5:ToHex(), param_6)
end

local function showBig(text_3: string, param_7: number, param_8: string?) --[[ Line: 184 ]]
	--[[
	Upvalues:
		[1] = amount
		[2] = gui
		[3] = gui_2
		[4] = UIScale
		[5] = TweenService
	--]]
	amount = amount + 1
	local amount_2 = amount
	gui.Text = text_3
	gui.TextTransparency = 0
	gui.TextStrokeTransparency = 0.5
	gui_2.Text = param_8 or ""
	gui_2.TextTransparency = 0
	gui_2.TextStrokeTransparency = 0.6
	UIScale.Scale = 1.25
	TweenService:Create(UIScale, TweenInfo.new(0.35, Enum.EasingStyle.Back), {
		["Position"] = 1
	}):Play()
	task.delay(param_7, function() --[[ Line: 195 ]]
		--[[
		Upvalues:
			[1] = amount_2
			[2] = amount
			[3] = TweenService
			[4] = gui
			[5] = gui_2
		--]]
		if amount_2 == amount then
			local tweenInfo = TweenInfo.new(0.4)
			TweenService:Create(gui, tweenInfo, {
				["BackgroundTransparency"] = 1,
				["AnchorPoint"] = 1
			}):Play()
			TweenService:Create(gui_2, tweenInfo, {
				["BackgroundTransparency"] = 1,
				["AnchorPoint"] = 1
			}):Play()
		end
	end)
end

local function drawScore() --[[ Line: 204 ]]
	--[[
	Upvalues:
		[1] = ScoresTable
		[2] = Visible
		[3] = capturedVar_u_1
		[4] = localPlayer
		[5] = t
		[6] = coloured
		[7] = Language
		[8] = DuelRules
	--]]
	local OpponentName = ScoresTable
	Visible.Visible = OpponentName ~= nil
	capturedVar_u_1.Visible = OpponentName ~= nil

	if OpponentName ~= nil then
		local Scores = OpponentName.Scores
		local v_2 = Scores[tostring(localPlayer.UserId)] or 0
		local Opponent = OpponentName.Opponent
		local Family

		if Opponent then
			local amount_3 = OpponentName.Scores[tostring(Opponent.UserId)] or 0
		else
			local amount_3 = 0
		end

		if Opponent then
			Family = Opponent:GetAttribute("Family")
		else
			Family = nil
		end

		Visible.Text = t("YOU  {mine}  :  {theirs}  {name}", {
			["FontFace"] = nil,
			["TextSize"] = nil,
			["TextColor3"] = nil,
			["mine"] = v_2,
			["theirs"] = amount_3,
			["name"] = coloured(string.upper(OpponentName.OpponentName), Family)
		})
		local amount_3 = capturedVar_u_1

		if OpponentName.Kind == "Ring" then
			v_2 = t("1V1 · ROUND {round} · FIRST TO {wins}")
			local state_table = {
				["get"] = nil,
				["colourOf"] = nil
			}
			state_table.round = math.max(OpponentName.Round, 1)
			state_table.wins = DuelRules.Wins
			Scores = Language.spaced(v_2, state_table)
		else
			Scores = Language.spaced(t("1V1 · FIRST TO {wins} KILLS"), {
				["colourOf"] = nil,
				["wins"] = DuelRules.Wins
			})
		end

		amount_3.Text = Scores
	end
end

local function hideCard() --[[ Line: 220 ]]
	--[[
	Upvalues:
		[1] = RematchTable
		[2] = UIState
		[3] = Challenge
	--]]
	RematchTable = nil
	UIState.DuelInvite = false
	Challenge.Visible = false
end

local AssemblyLinearVelocity = nil
local flag_3 = nil

local function flatSpeed(AssemblyLinearVelocity_2: userdata) --[[ Line: 231 ]]
	local AssemblyLinearVelocity_3 = AssemblyLinearVelocity_2.AssemblyLinearVelocity
	return Vector2.new(AssemblyLinearVelocity_3.X, AssemblyLinearVelocity_3.Z).Magnitude
end

local amount_4 = (-1 / 0)
local value_2 = nil

local function canPlainBow() --[[ Line: 248 ]]
	--[[
	Upvalues:
		[1] = Duel
		[2] = UIState
		[3] = localPlayer
		[4] = DuelRules
		[5] = amount_4
		[6] = SwordController
		[7] = Kick
	--]]
	if Duel == nil or (not UIState.Playing or (UIState.inputBlocked() or localPlayer:GetAttribute("InDojo") == true)) then
		return false
	else
		local character = localPlayer.Character
		local v_3

		if character then
			v_3 = character:FindFirstChildOfClass("Humanoid")
		else
			v_3 = character
		end

		if character == nil or (v_3 == nil or v_3.Health <= 0) then
			return false
		else
			v_3 = DuelRules.PlainBow.Gap
			local value_3 = workspace:GetServerTimeNow()
			local BowAt = character:GetAttribute("BowAt")
			local DuelHoldUntil = character:GetAttribute("DuelHoldUntil")

			if os.clock() - amount_4 < v_3 or type(BowAt) == "number" and value_3 - BowAt < v_3 or type(DuelHoldUntil) == "number" and value_3 < DuelHoldUntil then
				return false
			elseif SwordController.isStaggered() or (SwordController.swapping() or Kick.legPose(character) ~= nil) then
				return false
			else
				return DuelRules.bowPose(SwordController.getPose())
			end
		end
	end
end
canBowButtonTable.canPlainBow = canPlainBow

local function plainBow() --[[ Line: 269 ]]
	--[[
	Upvalues:
		[1] = canBowButtonTable
		[2] = amount_4
		[3] = Duel
	--]]
	if canBowButtonTable.canPlainBow() then
		amount_4 = os.clock()
		Duel:FireServer("PlainBow")
	end
end

local function bow() --[[ Line: 281 ]]
	--[[
	Upvalues:
		[1] = Duel
		[2] = RematchTable
		[3] = canBowButtonTable
		[4] = amount_4
		[5] = ScoresTable
		[6] = CameraLock
		[7] = Players
		[8] = Hud
		[9] = t
	--]]
	if Duel == nil then
		return
	elseif RematchTable == nil and not canBowButtonTable.canBow() then
		if canBowButtonTable.canPlainBow() then
			amount_4 = os.clock()
			Duel:FireServer("PlainBow")
		end

		return
	elseif ScoresTable == nil then
		local flag_4 = CameraLock.getTarget()

		if flag_4 then
			flag_4 = Players:GetPlayerFromCharacter(flag_4)
		end

		if flag_4 == nil then
			if RematchTable and RematchTable.Bow then
				Hud.notice(t("Lock on to {name} to bow back.", {
					["TextColor3"] = nil,
					["name"] = RematchTable.Name
				}), 3)
			end
		else
			Duel:FireServer("Bow", flag_4)
		end
	else
		return
	end
end
canBowButtonTable.bow = bow

local entry = setmetatable({}, {
	["1V1 · ROUND {round} · FIRST TO {wins}"] = "k"
})

local function takesRequests(param_9: userdata) --[[ Line: 310 ]]
	--[[
	Upvalues:
		[1] = entry
		[2] = HttpService
	--]]
	local Settings = param_9:GetAttribute("Settings")
	local Takes = entry[param_9]

	if Takes == nil or Takes.Text ~= Settings then
		local DuelRequests

		if type(Settings) == "string" then
			local JSONDecode
			JSONDecode, DuelRequests = pcall(HttpService.JSONDecode, HttpService, Settings)

			if JSONDecode then
				if type(DuelRequests) == "table" then
					JSONDecode = DuelRequests.DuelRequests == false
				else
					JSONDecode = false
				end
			end

			DuelRequests = not JSONDecode
		else
			DuelRequests = true
		end

		local stateTableState = {
			["new"] = nil,
			["TextSize"] = nil,
			["Text"] = Settings,
			["Takes"] = DuelRequests
		}
		entry[param_9] = stateTableState
	end

	return Takes.Takes
end

local function canBow() --[[ Line: 329 ]]
	--[[
	Upvalues:
		[1] = CameraLock
		[2] = Players
		[3] = ScoresTable
		[4] = localPlayer
		[5] = takesRequests
	--]]
	local flag_5 = CameraLock.getTarget()
	local flag_6

	if flag_5 then
		flag_6 = Players:GetPlayerFromCharacter(flag_5)
	else
		flag_6 = flag_5
	end

	if flag_6 == nil or (ScoresTable ~= nil or (localPlayer:GetAttribute("Duel") ~= nil or (flag_5:GetAttribute("Duel") ~= nil or flag_5:GetAttribute("LockedOnto") ~= localPlayer.UserId))) then
		flag_5 = false
	else
		flag_5 = takesRequests(flag_6)
	end

	return flag_5
end
canBowButtonTable.canBow = canBow

local function canBowButton() --[[ Line: 344 ]]
	--[[
	Upvalues:
		[1] = RematchTable
		[2] = canBowButtonTable
		[3] = AssemblyLinearVelocity
		[4] = value_2
	--]]
	if RematchTable and RematchTable.Bow then
		return true
	else
		local flag_7

		if canBowButtonTable.canBow() then
			if AssemblyLinearVelocity == nil then
				flag_7 = false
			else
				flag_7 = os.clock() - AssemblyLinearVelocity >= 1
			end
		elseif RematchTable == nil and (value_2 ~= nil and os.clock() - value_2 >= 1) then
			flag_7 = canBowButtonTable.canPlainBow()
		else
			flag_7 = false
		end

		return flag_7
	end
end
canBowButtonTable.canBowButton = canBowButton

local function answer(flag_8: boolean) --[[ Line: 354 ]]
	--[[
	Upvalues:
		[1] = RematchTable
		[2] = Duel
		[3] = canBowButtonTable
		[4] = UIState
		[5] = Challenge
	--]]
	if RematchTable == nil or Duel == nil then
		return
	elseif v_1.Bow then
		if flag_8 then
			canBowButtonTable.bow()
		else
			RematchTable = nil
			UIState.DuelInvite = false
			Challenge.Visible = false
			Duel:FireServer("DeclineBow", v_1.From)
		end
	else
		RematchTable = nil
		UIState.DuelInvite = false
		Challenge.Visible = false
		Duel:FireServer("Answer", v_1.From, flag_8)
		return
	end
end

local function menuPressed() --[[ Line: 373 ]]
	--[[
	Upvalues:
		[1] = Duel
		[2] = localPlayer
	--]]
	if Duel == nil then
		return
	elseif localPlayer:GetAttribute("Duel") == nil then
		Duel:FireServer("Queue", localPlayer:GetAttribute("DuelQueued") ~= true)
	else
		Duel:FireServer("Forfeit")
	end
end

local function coverJump(flag_9: boolean) --[[ Line: 385 ]]
	--[[
	Upvalues:
		[1] = Loading
		[2] = localPlayer
		[3] = DuelLayout
		[4] = CameraLock
	--]]
	local callback = Loading.cover()
	task.spawn(function() --[[ Line: 387 ]]
		--[[
		Upvalues:
			[1] = localPlayer
			[2] = DuelLayout
			[3] = flag_9
			[4] = CameraLock
			[5] = callback
		--]]
		local value_4 = os.clock()

		while os.clock() - value_4 < 8 do
			local v_4 = localPlayer.Character

			if v_4 then
				v_4 = v_4:FindFirstChild("HumanoidRootPart")
			end

			if v_4 and (v_4:IsA("BasePart") and DuelLayout.inRing(v_4.Position) == flag_9) then
				break
			end

			task.wait(0.1)
		end

		CameraLock.resetLook()
		callback()
	end)
end

local flag_10 = nil
local amount_5 = 0

local function endMove() --[[ Line: 409 ]]
	--[[
	Upvalues:
		[1] = flag_10
		[2] = amount_5
		[3] = CameraLock
	--]]
	local flag_11 = flag_10
	flag_10 = nil
	amount_5 = amount_5 + 1

	if flag_11 then
		CameraLock.resetLook()
		task.spawn(flag_11)
	end
end

local function startMove() --[[ Line: 419 ]]
	--[[
	Upvalues:
		[1] = flag_10
		[2] = amount_5
		[3] = Loading
		[4] = CameraLock
	--]]
	if not flag_10 then
		amount_5 = amount_5 + 1
		local amount_6 = amount_5
		flag_10 = Loading.cover()
		task.delay(10, function() --[[ Line: 426 ]]
			--[[
			Upvalues:
				[1] = amount_5
				[2] = amount_6
				[3] = flag_10
				[4] = CameraLock
			--]]
			if amount_5 == amount_6 then
				local flag_12 = flag_10
				flag_10 = nil
				amount_5 = amount_5 + 1

				if flag_12 then
					CameraLock.resetLook()
					task.spawn(flag_12)
				end
			end
		end)
	end
end

local function acceptText() --[[ Line: 436 ]]
	--[[
	Upvalues:
		[1] = RematchTable
		[2] = InputMode
		[3] = t
		[4] = Keybinds
		[5] = Lang
	--]]
	local Bow

	if RematchTable == nil then
		Bow = false
	else
		Bow = RematchTable.Bow
	end

	if InputMode.isTouch() then
		if Bow then
			return t("BOW BACK")
		else
			return t("ACCEPT")
		end
	else
		local v_5

		if InputMode.isGamepad() then
			v_5 = Keybinds.padLabel("DPadLeft")

			if Bow then
				return t("{key}   BOW BACK", {
					["Position"] = nil,
					["key"] = v_5
				})
			else
				return t("{key}   ACCEPT", {
					["Position"] = nil,
					["key"] = v_5
				})
			end
		else
			v_5 = not (RematchTable and (RematchTable.Rematch or RematchTable.Bow)) and "Y" or Lang.upper(Keybinds.label("Challenge"))

			if Bow then
				return t("{key}   BOW BACK", {
					["Position"] = nil,
					["key"] = v_5
				})
			else
				return t("{key}   ACCEPT", {
					["Position"] = nil,
					["key"] = v_5
				})
			end
		end
	end
end

local function declineText() --[[ Line: 451 ]]
	--[[
	Upvalues:
		[1] = InputMode
		[2] = t
		[3] = Keybinds
	--]]
	if InputMode.isGamepad() then
		return t("{key}   DECLINE", {
			["new"] = nil,
			["key"] = Keybinds.padLabel("DPadRight")
		})
	elseif InputMode.isTouch() then
		return t("DECLINE")
	else
		return t("{key}   DECLINE", {
			["new"] = "N"
		})
	end
end

local function drawCard() --[[ Line: 460 ]]
	--[[
	Upvalues:
		[1] = RematchTable
		[2] = coloured
		[3] = Heading
		[4] = Language
		[5] = t
		[6] = Who
		[7] = text
		[8] = acceptText
	--]]
	if RematchTable ~= nil then
		local v_6 = coloured(v_21.Name, v_21.From:GetAttribute("Family"), true)
		local Heading_2 = Heading
		local spaced = Language.spaced

		if v_21.Bow then
			local Who_2 = t("1V1 BOW")
		elseif v_21.Rematch then
			local Who_2 = t("1V1 REMATCH")
		else
			local Who_2 = t("1V1 CHALLENGE")
		end

		Heading_2.Text = spaced(Who_2)
		local Who_2 = Who

		if v_21.Bow then
			spaced = t("{name} bows to you", {
				["TextColor3"] = nil,
				["name"] = v_6
			})
		elseif v_21.Rematch then
			spaced = t("{name} wants a rematch", {
				["TextColor3"] = nil,
				["name"] = v_6
			})
		else
			spaced = t("{name} challenges you", {
				["TextColor3"] = nil,
				["name"] = v_6
			})
		end

		Who_2.Text = spaced
		text.Text = acceptText()
	end
end

local function onEvent(flag_13: string, OpponentName_2, DisplayName, ChallengeTime, param_10) --[[ Line: 473 ]]
	--[[
	Upvalues:
		[1] = Hud
		[2] = DuelRules
		[3] = UIState
		[4] = RematchTable
		[5] = drawCard
		[6] = Challenge
		[7] = Sounds
		[8] = SwordConfig
		[9] = t
		[10] = flag_10
		[11] = amount_5
		[12] = Loading
		[13] = CameraLock
		[14] = ScoresTable
		[15] = Forge
		[16] = localPlayer
		[17] = DuelLayout
		[18] = drawScore
		[19] = showBig
	--]]
	if flag_13 == "Notice" and type(OpponentName_2) == "string" then
		Hud.notice(OpponentName_2, 4)
		return
	elseif (flag_13 == "Challenged" or flag_13 == "Bowed") and (typeof(OpponentName_2) == "Instance" and OpponentName_2:IsA("Player")) then
		local v_7 = flag_13 == "Bowed"

		if type(ChallengeTime) ~= "number" then
			ChallengeTime = DuelRules.ChallengeTime
		end

		local v_8 = param_10 == true
		UIState.DuelInvite = true
		local stateTableData = {
			["TextWrapped"] = nil,
			["Parent"] = nil,
			["label"] = nil,
			["TextStrokeColor3"] = nil,
			["TextStrokeTransparency"] = nil,
			["outline"] = nil,
			["From"] = OpponentName_2
		}

		if type(DisplayName) ~= "string" then
			DisplayName = OpponentName_2.DisplayName
		end

		stateTableData.Name = DisplayName
		stateTableData.Expires = os.clock() + ChallengeTime
		stateTableData.Seconds = ChallengeTime
		stateTableData.Rematch = v_8
		stateTableData.Bow = v_7
		RematchTable = stateTableData
		drawCard()
		Challenge.Visible = true
		Sounds.flat(SwordConfig.Sounds.UIClick, SwordConfig.Sounds.UIVolume, 0.04)
		return
	elseif flag_13 == "BowedBack" and typeof(OpponentName_2) == "Instance" then
		if RematchTable and RematchTable.From == OpponentName_2 then
			RematchTable = nil
			UIState.DuelInvite = false
			Challenge.Visible = false
		end

		local v_9

		if type(DisplayName) == "string" then
			v_9 = t("{name} bowed back: the 1v1 begins.", {
				["Play"] = nil,
				["name"] = DisplayName
			})
		else
			v_9 = t("They bowed back: the 1v1 begins.")
		end

		Hud.notice(v_9, 3)
		return
	elseif flag_13 == "Moving" then
		if not flag_10 then
			amount_5 = amount_5 + 1
			local amount_7 = amount_5
			flag_10 = Loading.cover()
			task.delay(10, function() --[[ Line: 426 ]]
				--[[
				Upvalues:
					[1] = amount_5
					[2] = amount_7
					[3] = flag_10
					[4] = CameraLock
				--]]
				if amount_5 == amount_7 then
					local flag_14 = flag_10
					flag_10 = nil
					amount_5 = amount_5 + 1

					if flag_14 then
						CameraLock.resetLook()
						task.spawn(flag_14)
					end
				end
			end)
		end
	else
		if flag_13 == "Moved" then
			local flag_15 = flag_10
			flag_10 = nil
			amount_5 = amount_5 + 1

			if flag_15 then
				CameraLock.resetLook()
				task.spawn(flag_15)
				return
			end
		else
			if type(OpponentName_2) ~= "table" then
				return
			end

			if flag_13 == "Start" then
				RematchTable = nil
				UIState.DuelInvite = false
				Challenge.Visible = false
				local Opponent_2 = OpponentName_2.Opponent
				local Opponent_3

				if typeof(Opponent_2) == "Instance" and OpponentName_2.Opponent:IsA("Player") then
					Opponent_3 = OpponentName_2.Opponent
				else
					Opponent_3 = nil
				end

				local stateTableTable = {
					["YOU  {mine}  :  {theirs}  {name}"] = nil,
					["mine"] = nil,
					["theirs"] = nil,
					["GetAttribute"] = nil,
					["name"] = nil,
					["upper"] = nil,
					["OpponentName"] = 0
				}
				stateTableTable.Id = tostring(OpponentName_2.Id)
				stateTableTable.Kind = tostring(OpponentName_2.Kind)
				local Place = OpponentName_2.Place
				local Place_2

				if type(Place) == "string" then
					Place_2 = OpponentName_2.Place
				else
					Place_2 = nil
				end

				stateTableTable.Place = Place_2
				stateTableTable.Opponent = Opponent_3
				stateTableTable.OpponentName = type(OpponentName_2.OpponentName) ~= "string" and "?" or OpponentName_2.OpponentName
				stateTableTable.Scores = {}
				ScoresTable = stateTableTable

				if UIState.Forging then
					Forge.leave()
				end

				if OpponentName_2.Kind == "Ring" then
					local callback_2 = Loading.cover()
					local flag_16 = true
					task.spawn(function() --[[ Line: 387 ]]
						--[[
						Upvalues:
							[1] = localPlayer
							[2] = DuelLayout
							[3] = flag_16
							[4] = CameraLock
							[5] = callback_2
						--]]
						local value_5 = os.clock()

						while os.clock() - value_5 < 8 do
							local v_10 = localPlayer.Character

							if v_10 then
								v_10 = v_10:FindFirstChild("HumanoidRootPart")
							end

							if v_10 and (v_10:IsA("BasePart") and DuelLayout.inRing(v_10.Position) == flag_16) then
								break
							end

							task.wait(0.1)
						end

						CameraLock.resetLook()
						callback_2()
					end)
				end

				drawScore()
				return
			end

			if flag_13 == "Round" and ScoresTable then
				local state_table_2 = ScoresTable
				state_table_2.Round = tonumber(OpponentName_2.Round) or ScoresTable.Round
				local ScoresState = ScoresTable
				local Scores_2 = OpponentName_2.Scores
				local Scores_3

				if type(Scores_2) == "table" then
					Scores_3 = OpponentName_2.Scores
				else
					Scores_3 = ScoresTable.Scores
				end

				ScoresState.Scores = Scores_3
				drawScore()
				local value_6 = tonumber(OpponentName_2.HoldUntil) or workspace:GetServerTimeNow() + DuelRules.Countdown
				task.spawn(function() --[[ Line: 521 ]]
					--[[
					Upvalues:
						[1] = ScoresTable
						[2] = value_6
						[3] = Sounds
						[4] = SwordConfig
						[5] = showBig
						[6] = t
					--]]
					local amount_8 = -1

					while ScoresTable and workspace:GetServerTimeNow() < value_6 do
						local v_11 = value_6 - workspace:GetServerTimeNow()
						local amount_9 = math.ceil(v_11)

						if amount_9 == amount_8 or amount_9 <= 0 then
							amount_9 = amount_8
						else
							Sounds.flat(SwordConfig.Sounds.UIClick, SwordConfig.Sounds.UIVolume, 0)
						end

						task.wait(0.03)
						amount_8 = amount_9
					end

					if ScoresTable then
						showBig(t("FIGHT"), 0.8)
					end
				end)
				return
			end

			if flag_13 == "RoundOver" and ScoresTable then
				local ScoresData = ScoresTable
				local Scores_4 = OpponentName_2.Scores
				local Scores_5

				if type(Scores_4) == "table" then
					Scores_5 = OpponentName_2.Scores
				else
					Scores_5 = ScoresTable.Scores
				end

				ScoresData.Scores = Scores_5
				drawScore()

				if OpponentName_2.Winner == nil then
					showBig(t("DRAW"), 2.2, t("No winner in {seconds} seconds: the round again.", {
						["inputBlocked"] = nil,
						["seconds"] = DuelRules.RoundTime
					}))
					return
				end

				local flag_17 = OpponentName_2.Winner == localPlayer.UserId

				if OpponentName_2.Reason == "Outside" then
					local v_12

					if flag_17 then
						v_12 = t("They stayed out of the ring: a point to you.")
					else
						v_12 = t("You stayed out of the ring: a point to them.")
					end

					Hud.notice(v_12, 3)
					return
				end
			elseif flag_13 == "End" and ScoresTable then
				local ScoresTable_2 = ScoresTable
				local Scores_6 = OpponentName_2.Scores
				local Scores_7

				if type(Scores_6) == "table" then
					Scores_7 = OpponentName_2.Scores
				else
					Scores_7 = ScoresTable.Scores
				end

				ScoresTable_2.Scores = Scores_7
				local flag_18 = OpponentName_2.Winner == localPlayer.UserId
				local text_4

				if OpponentName_2.Reason == "Left" then
					text_4 = not flag_18 and "" or t("They left the 1v1.")
				elseif OpponentName_2.Reason == "Forfeit" then
					if flag_18 then
						text_4 = t("They forfeited.")
					else
						text_4 = t("You forfeited.")
					end
				else
					text_4 = ""
				end

				local flag_19 = tonumber(OpponentName_2.XP) or 0

				if flag_18 and flag_19 > 0 then
					text_4 = t("+{xp} XP   {why}", {
						["legPose"] = nil,
						["bowPose"] = nil,
						["xp"] = flag_19,
						["why"] = text_4
					})
				end

				if OpponentName_2.Winner == nil then
					showBig(t("NO RESULT"), 3, t("The 1v1 couldn\'t go on."))
				else
					local v_13

					if flag_18 then
						v_13 = t("VICTORY")
					else
						v_13 = t("DEFEAT")
					end

					showBig(v_13, 3.5, text_4)
				end

				local flag_20 = ScoresTable.Kind == "Ring"
				ScoresTable = nil
				drawScore()

				if flag_20 then
					local v_14 = DuelRules.AfterTime - 0.5
					task.delay(math.max(v_14, 0), function() --[[ Line: 566 ]]
						--[[
						Upvalues:
							[1] = localPlayer
							[2] = ScoresTable
							[3] = DuelLayout
							[4] = Loading
							[5] = CameraLock
						--]]
						local v_15 = localPlayer.Character
						local v_16

						if v_15 then
							v_16 = v_15:FindFirstChildOfClass("Humanoid")
						else
							v_16 = v_15
						end

						if v_15 then
							v_15 = v_15:FindFirstChild("HumanoidRootPart")
						end

						if ScoresTable == nil and (v_16 and (v_16.Health > 0 and (v_15 and (v_15:IsA("BasePart") and DuelLayout.inRing(v_15.Position))))) then
							local callback_3 = Loading.cover()
							local flag_21 = false
							task.spawn(function() --[[ Line: 387 ]]
								--[[
								Upvalues:
									[1] = localPlayer
									[2] = DuelLayout
									[3] = flag_21
									[4] = CameraLock
									[5] = callback_3
								--]]
								local value_7 = os.clock()

								while os.clock() - value_7 < 8 do
									local v_17 = localPlayer.Character

									if v_17 then
										v_17 = v_17:FindFirstChild("HumanoidRootPart")
									end

									if v_17 and (v_17:IsA("BasePart") and DuelLayout.inRing(v_17.Position) == flag_21) then
										break
									end

									task.wait(0.1)
								end

								CameraLock.resetLook()
								callback_3()
							end)
						end
					end)
				end
			end
		end

		return
	end
end

local function update() --[[ Line: 580 ]]
	--[[
	Upvalues:
		[1] = RematchTable
		[2] = UIState
		[3] = Challenge
		[4] = frame
		[5] = localPlayer
		[6] = ScoresTable
		[7] = Fighting
		[8] = DuelRules
		[9] = color_4
		[10] = t
		[11] = InputMode
		[12] = Keybinds
		[13] = flag_24
		[14] = Hud
		[15] = CameraLock
		[16] = canBowButtonTable
		[17] = flag_3
		[18] = AssemblyLinearVelocity
		[19] = value_2
		[20] = Duels
	--]]
	local v_18 = RematchTable

	if v_18 then
		local Playing = v_18.Expires - os.clock()

		if Playing <= 0 then
			RematchTable = nil
			UIState.DuelInvite = false
			Challenge.Visible = false
		else
			frame.Size = UDim2.new(Playing / v_18.Seconds, 0, 0, 3)
		end
	end

	local Playing = UIState.Playing
	v_18 = localPlayer.Character

	if v_18 then
		v_18 = v_18:FindFirstChild("HumanoidRootPart")
	end

	local PlaceTable = ScoresTable
	local flag_22 = nil
	local v_19, AssemblyLinearVelocity_4

	if Playing and (PlaceTable and (PlaceTable.Place and (v_18 and (v_18:IsA("BasePart") and not Fighting.samePlace(Fighting.placeOf(v_18.Position), PlaceTable.Place))))) then
		local state_table_3 = {
			["type"] = nil,
			["seconds"] = DuelRules.OutsideTime
		}
		local flag_23 = color_4:ToHex()

		if PlaceTable.Kind == "Ring" then
			PlaceTable = t("Back into the ring: {seconds} seconds out loses the round", state_table_3)
		else
			PlaceTable = t("Back into the ring: {seconds} seconds out gives them a point", state_table_3)
		end

		flag_22 = string.format("<font color=\"#%s\">%s</font>", flag_23, PlaceTable)
	elseif Playing and (ScoresTable == nil and localPlayer:GetAttribute("DuelQueued") == true) then
		v_19 = {
			["Scale"] = nil
		}

		if InputMode.isTouch() then
			PlaceTable = t("MENU")
		else
			PlaceTable = Keybinds.label("Menu")
		end

		v_19.key = PlaceTable
		flag_22 = t("1v1 queue: waiting for an opponent ({key} to leave it)", v_19)
	end

	flag_24 = flag_22
	Hud.keepLine("Duel", flag_22)
	flag_22 = CameraLock.getTarget()
	local flag_23 = Playing and canBowButtonTable.canBow() and (v_18 ~= nil and v_18:IsA("BasePart"))

	if flag_23 then
		AssemblyLinearVelocity_4 = v_18.AssemblyLinearVelocity
		local v_20 = Vector2.new(AssemblyLinearVelocity_4.X, AssemblyLinearVelocity_4.Z).Magnitude < 1.5
	end

	if not flag_23 or flag_22 ~= flag_3 then
		if flag_23 then
			AssemblyLinearVelocity_4 = os.clock()
		else
			AssemblyLinearVelocity_4 = nil
		end

		AssemblyLinearVelocity = AssemblyLinearVelocity_4

		if not flag_23 then
			flag_22 = nil
		end

		flag_3 = flag_22
	end

	if Playing and (v_18 ~= nil and v_18:IsA("BasePart")) then
		local AssemblyLinearVelocity_5 = v_18.AssemblyLinearVelocity

		if Vector2.new(AssemblyLinearVelocity_5.X, AssemblyLinearVelocity_5.Z).Magnitude < 1.5 then
			if value_2 == nil then
				value_2 = os.clock()
			end

			AssemblyLinearVelocity_5 = Duels
			local Playing_2 = UIState.Playing

			if Playing_2 then
				local v_22 = not UIState.HideUI
			end

			AssemblyLinearVelocity_5.Enabled = Playing_2
			return
		end
	end

	value_2 = nil
	Playing = Duels
	local Playing_3 = UIState.Playing

	if Playing_3 then
		local v_22 = not UIState.HideUI
	end

	Playing.Enabled = Playing_3
end

local function start() --[[ Line: 628 ]]
	--[[
	Upvalues:
		[1] = Duels
		[2] = ScreenScale
		[3] = Visible
		[4] = label_2
		[5] = font_2
		[6] = color
		[7] = capturedVar_u_1
		[8] = font_3
		[9] = gui
		[10] = font
		[11] = UIScale
		[12] = gui_2
		[13] = Challenge
		[14] = color_3
		[15] = frame
		[16] = color_4
		[17] = Heading
		[18] = color_2
		[19] = Who
		[20] = Language
		[21] = DuelRules
		[22] = RematchTable
		[23] = Duel
		[24] = canBowButtonTable
		[25] = UIState
		[26] = text
		[27] = InputMode
		[28] = acceptText
		[29] = declineText
		[30] = drawCard
		[31] = drawScore
		[32] = localPlayer
		[33] = UserInputService
		[34] = Keybinds
		[35] = Menu
		[36] = menuPressed
		[37] = RunService
		[38] = update
		[39] = ReplicatedStorage
		[40] = onEvent
		[41] = ScoresTable
		[42] = flag_24
	--]]
	Duels = Instance.new("ScreenGui")
	Duels.Name = "Duels"
	Duels.ResetOnSpawn = false
	Duels.IgnoreGuiInset = true
	Duels.DisplayOrder = 45
	ScreenScale.apply(Duels)
	Visible = label_2(Duels, "", 22, font_2, Color3.new(1, 1, 1), 142, 520)
	local Visible_2 = Visible
	Visible_2.TextStrokeColor3 = color
	Visible_2.TextStrokeTransparency = 0.55
	Visible.Visible = false
	capturedVar_u_1 = label_2(Duels, "", 11, font_3, Color3.new(1, 1, 1), 174, 520)
	local v_23 = capturedVar_u_1
	v_23.TextStrokeColor3 = color
	v_23.TextStrokeTransparency = 0.55
	capturedVar_u_1.Visible = false
	gui = label_2(Duels, "", 96, font, Color3.new(1, 1, 1), 0, 900)
	gui.AnchorPoint = Vector2.new(0.5, 0.5)
	gui.Position = UDim2.fromScale(0.5, 0.36)
	gui.TextTransparency = 1
	gui.TextStrokeColor3 = color
	gui.TextStrokeTransparency = 1
	UIScale = Instance.new("UIScale")
	UIScale.Parent = gui
	gui_2 = label_2(Duels, "", 20, font_2, Color3.new(1, 1, 1), 0, 700)
	gui_2.AnchorPoint = Vector2.new(0.5, 0.5)
	gui_2.Position = UDim2.new(0.5, 0, 0.36, 70)
	gui_2.TextTransparency = 1
	gui_2.TextStrokeColor3 = color
	gui_2.TextStrokeTransparency = 1
	Challenge = Instance.new("Frame")
	Challenge.Name = "Challenge"
	Challenge.AnchorPoint = Vector2.new(0.5, 0)
	Challenge.Position = UDim2.new(0.5, 0, 0, 198)
	Challenge.Size = UDim2.fromOffset(380, 150)
	Challenge.BackgroundColor3 = color_3
	Challenge.BackgroundTransparency = 0.04
	Challenge.BorderSizePixel = 0
	Challenge.Visible = false
	Challenge.Parent = Duels
	frame = Instance.new("Frame")
	frame.BackgroundColor3 = color_4
	frame.BorderSizePixel = 0
	frame.Size = UDim2.new(1, 0, 0, 3)
	frame.Parent = Challenge
	Heading = label_2(Challenge, "", 13, font_3, color_2, 12, 356)
	Heading.Name = "Heading"
	Who = label_2(Challenge, "", 22, font, color, 32, 356)
	Who.Name = "Who"
	local Rules = label_2(Challenge, "", 14, font_2, color_2, 64, 356)
	Rules.Name = "Rules"
	Language.bind(Rules, "First to {wins} kills.", {
		["Scores"] = nil,
		["wins"] = DuelRules.Wins
	})

	local function button_2(param_11: string, text_5: string, flag_25: boolean, param_12: number, ActivatedCallback: (...any) -> ...any) --[[ Line: 682 ]]
		--[[
		Upvalues:
			[1] = color_4
			[2] = color_3
			[3] = font_3
			[4] = color
			[5] = Challenge
		--]]
		local button = Instance.new("TextButton")
		button.Name = param_11
		button.AutoButtonColor = false
		button.Position = UDim2.fromOffset(param_12, 98)
		button.Size = UDim2.fromOffset(160, 36)

		if flag_25 then
			local v_28 = color_4
		else
			local v_28 = color_3
		end

		button.BackgroundColor3 = v_28
		button.BackgroundTransparency = 0
		button.BorderSizePixel = 0
		button.FontFace = font_3
		button.TextSize = 15

		if flag_25 then
			local v_28 = color_3
		else
			local v_28 = color
		end

		button.TextColor3 = v_28
		button.Text = text_5
		local v_28 = Instance.new("UIStroke")
		v_28.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		local color_6

		if flag_25 then
			color_6 = color_4
		else
			color_6 = color
		end

		v_28.Color = color_6
		v_28.Thickness = 1
		v_28.Parent = button
		button.Activated:Connect(ActivatedCallback)
		button.Parent = Challenge
		return button
	end

	local capturedVar_u_29 = button_2("Accept", "", true, 22, function() --[[ Line: 704 ]]
		--[[
		Upvalues:
			[1] = RematchTable
			[2] = Duel
			[3] = canBowButtonTable
			[4] = UIState
			[5] = Challenge
		--]]
		if RematchTable ~= nil then
			if Duel == nil then
				return
			end

			if v_24.Bow then
				canBowButtonTable.bow()
				return
			end

			RematchTable = nil
			UIState.DuelInvite = false
			Challenge.Visible = false
			Duel:FireServer("Answer", v_24.From, true)
		end
	end)
	text = capturedVar_u_29
	local capturedVar_u_30 = button_2("Decline", "", false, 198, function() --[[ Line: 708 ]]
		--[[
		Upvalues:
			[1] = RematchTable
			[2] = Duel
			[3] = UIState
			[4] = Challenge
		--]]
		if RematchTable ~= nil then
			if Duel == nil then
				return
			end

			if v_25.Bow then
				RematchTable = nil
				UIState.DuelInvite = false
				Challenge.Visible = false
				Duel:FireServer("DeclineBow", v_25.From)
				return
			end

			RematchTable = nil
			UIState.DuelInvite = false
			Challenge.Visible = false
			Duel:FireServer("Answer", v_25.From, false)
		end
	end)
	InputMode.changed(function() --[[ Line: 713 ]]
		--[[
		Upvalues:
			[1] = capturedVar_u_29
			[2] = acceptText
			[3] = capturedVar_u_30
			[4] = declineText
		--]]
		capturedVar_u_29.Text = acceptText()
		capturedVar_u_30.Text = declineText()
	end)
	InputMode.padChanged(function() --[[ Line: 717 ]]
		--[[
		Upvalues:
			[1] = capturedVar_u_29
			[2] = acceptText
			[3] = capturedVar_u_30
			[4] = declineText
		--]]
		capturedVar_u_29.Text = acceptText()
		capturedVar_u_30.Text = declineText()
	end)
	Language.changed(function() --[[ Line: 721 ]]
		--[[
		Upvalues:
			[1] = capturedVar_u_29
			[2] = acceptText
			[3] = capturedVar_u_30
			[4] = declineText
			[5] = drawCard
			[6] = drawScore
		--]]
		capturedVar_u_29.Text = acceptText()
		capturedVar_u_30.Text = declineText()
		drawCard()
		drawScore()
	end)
	Duels.Parent = localPlayer:WaitForChild("PlayerGui")
	UserInputService.InputBegan:Connect(function(input, flag_26) --[[ Line: 729 ]]
		--[[
		Upvalues:
			[1] = Keybinds
			[2] = UIState
			[3] = RematchTable
			[4] = Duel
			[5] = canBowButtonTable
			[6] = Challenge
		--]]
		if not (Keybinds.handled(input, flag_26) or UIState.MenuOpen) then
			local flag_27 = Keybinds.isPad(input)
			local v_31

			if RematchTable and (flag_27 and input.KeyCode == Enum.KeyCode.DPadLeft) then
				if RematchTable ~= nil then
					if Duel == nil then
						return
					elseif v_31.Bow then
						canBowButtonTable.bow()
					else
						RematchTable = nil
						UIState.DuelInvite = false
						Challenge.Visible = false
						Duel:FireServer("Answer", v_31.From, true)
					end
				end
			elseif RematchTable and (flag_27 and input.KeyCode == Enum.KeyCode.DPadRight) then
				if RematchTable ~= nil then
					if Duel == nil then
						return
					elseif v_31.Bow then
						RematchTable = nil
						UIState.DuelInvite = false
						Challenge.Visible = false
						Duel:FireServer("DeclineBow", v_31.From)
					else
						RematchTable = nil
						UIState.DuelInvite = false
						Challenge.Visible = false
						Duel:FireServer("Answer", v_31.From, false)
					end
				end
			elseif RematchTable and (input.KeyCode == Enum.KeyCode.Y and not RematchTable.Bow or (RematchTable.Rematch or RematchTable.Bow) and Keybinds.is(input, "Challenge")) then
				if RematchTable ~= nil then
					if Duel == nil then
						return
					elseif v_31.Bow then
						canBowButtonTable.bow()
					else
						RematchTable = nil
						UIState.DuelInvite = false
						Challenge.Visible = false
						Duel:FireServer("Answer", v_31.From, true)
					end
				end
			elseif RematchTable and input.KeyCode == Enum.KeyCode.N then
				if RematchTable ~= nil then
					if Duel == nil then
						return
					elseif v_31.Bow then
						RematchTable = nil
						UIState.DuelInvite = false
						Challenge.Visible = false
						Duel:FireServer("DeclineBow", v_31.From)
					else
						RematchTable = nil
						UIState.DuelInvite = false
						Challenge.Visible = false
						Duel:FireServer("Answer", v_31.From, false)
					end
				end
			elseif Keybinds.is(input, "Challenge") and (not UIState.inputBlocked() and (not flag_27 or (UIState.BoardShown ~= true or input.KeyCode ~= Enum.KeyCode.DPadLeft and input.KeyCode ~= Enum.KeyCode.DPadRight))) then
				canBowButtonTable.bow()
			end
		end
	end)
	Menu.onDuel(menuPressed)
	UIState.changed(function(flag_28: string, flag_29) --[[ Line: 751 ]]
		--[[
		Upvalues:
			[1] = RematchTable
			[2] = Duel
			[3] = UIState
			[4] = Challenge
		--]]
		if flag_28 == "DuelRequests" and (flag_29 == false and RematchTable) then
			if RematchTable ~= nil then
				if Duel == nil then
					return
				end

				if v_26.Bow then
					RematchTable = nil
					UIState.DuelInvite = false
					Challenge.Visible = false
					Duel:FireServer("DeclineBow", v_26.From)
					return
				end

				RematchTable = nil
				UIState.DuelInvite = false
				Challenge.Visible = false
				Duel:FireServer("Answer", v_26.From, false)
			end
		end
	end)
	RunService.RenderStepped:Connect(update)
	task.spawn(function() --[[ Line: 757 ]]
		--[[
		Upvalues:
			[1] = ReplicatedStorage
			[2] = onEvent
			[3] = Duel
		--]]
		local Duel_2 = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Duel")
		Duel_2.OnClientEvent:Connect(onEvent)
		Duel = Duel_2
	end)

	if RunService:IsStudio() then
		local StudioDuelInput = Instance.new("BindableFunction")
		StudioDuelInput.Name = "StudioDuelInput"

		local function getStateTable(self: string, flag_30) --[[ Line: 766 ]]
			--[[
			Upvalues:
				[1] = canBowButtonTable
				[2] = RematchTable
				[3] = Duel
				[4] = UIState
				[5] = Challenge
				[6] = ScoresTable
				[7] = text
				[8] = localPlayer
				[9] = Visible
				[10] = gui
				[11] = flag_24
			--]]
			if self == "Bow" then
				canBowButtonTable.bow()
			elseif self == "Accept" then
				if RematchTable ~= nil and Duel ~= nil then
					if v_32.Bow then
						canBowButtonTable.bow()
					else
						RematchTable = nil
						UIState.DuelInvite = false
						Challenge.Visible = false
						Duel:FireServer("Answer", v_32.From, true)
					end
				end
			elseif self == "Decline" then
				if RematchTable ~= nil and Duel ~= nil then
					if v_32.Bow then
						RematchTable = nil
						UIState.DuelInvite = false
						Challenge.Visible = false
						Duel:FireServer("DeclineBow", v_32.From)
					else
						RematchTable = nil
						UIState.DuelInvite = false
						Challenge.Visible = false
						Duel:FireServer("Answer", v_32.From, false)
					end
				end
			elseif self == "Queue" and Duel then
				Duel:FireServer("Queue", flag_30 ~= false)
			elseif self == "Forfeit" and Duel then
				Duel:FireServer("Forfeit")
			elseif self == "Rematch" and (flag_30 == "Duel" and Duel) then
				Duel:FireServer("Rematch", "Duel")
			elseif self == "Rematch" and Duel then
				Duel:FireServer("Rematch")
			end

			local v_32 = ScoresTable
			local state_table_4 = {
				["RichText"] = nil,
				["TextColor3"] = nil,
				["TextWrapped"] = nil,
				["new"] = nil,
				["Text"] = nil,
				["Parent"] = nil,
				["label"] = nil,
				["TextStrokeColor3"] = nil,
				["TextStrokeTransparency"] = nil,
				["outline"] = nil,
				["type"] = nil,
				["string"] = nil
			}
			local v_33

			if RematchTable then
				v_33 = RematchTable.Name
			else
				v_33 = nil
			end

			state_table_4.Invite = v_33

			if RematchTable then
				v_33 = RematchTable.Rematch
			else
				v_33 = nil
			end

			state_table_4.Rematch = v_33

			if RematchTable then
				v_33 = RematchTable.Bow
			else
				v_33 = nil
			end

			state_table_4.Bowed = v_33
			state_table_4.Accept = text.Text
			state_table_4.Duel = v_32 and {
				["Lerp"] = nil,
				["format"] = nil,
				["<font color=\"#%s\">%s</font>"] = nil,
				["ToHex"] = nil,
				["Kind"] = v_32.Kind,
				["Round"] = v_32.Round,
				["Scores"] = v_32.Scores,
				["Opponent"] = v_32.OpponentName
			} or nil
			state_table_4.Queued = localPlayer:GetAttribute("DuelQueued") == true

			if Visible.Visible then
				v_32 = Visible.Text
			else
				v_32 = nil
			end

			state_table_4.Score = v_32
			state_table_4.Big = gui.Text
			state_table_4.Hint = flag_24
			state_table_4.CanBow = canBowButtonTable.canBow()
			state_table_4.CanPlainBow = canBowButtonTable.canPlainBow()
			state_table_4.BowButton = canBowButtonTable.canBowButton()
			return state_table_4
		end
		StudioDuelInput.OnInvoke = getStateTable

		StudioDuelInput.Parent = ReplicatedStorage
	end
end
canBowButtonTable.start = start

return canBowButtonTable
