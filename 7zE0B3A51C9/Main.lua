-- [[ game.StarterPlayer.StarterPlayerScripts.Client.Main ]]
-- Decompiled with x2125.xyz
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
task.spawn(function() --[[ Line: 81 ]]
	--[[
	Upvalues:
		[1] = Players
	--]]
	local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui")

	local function landscape() --[[ Line: 83 ]]
		--[[
		Upvalues:
			[1] = PlayerGui
		--]]
		if PlayerGui.ScreenOrientation ~= Enum.ScreenOrientation.LandscapeSensor then
			PlayerGui.ScreenOrientation = Enum.ScreenOrientation.LandscapeSensor
		end
	end

	if PlayerGui.ScreenOrientation ~= Enum.ScreenOrientation.LandscapeSensor then
		PlayerGui.ScreenOrientation = Enum.ScreenOrientation.LandscapeSensor
	end

	PlayerGui:GetPropertyChangedSignal("ScreenOrientation"):Connect(landscape)
end)
task.spawn(function() --[[ Line: 104 ]]
	local StarterGui = game:GetService("StarterGui")
	local entry = { Enum.CoreGuiType.Backpack, Enum.CoreGuiType.Chat }

	for index = 1, 20 do
		for index_2 = #entry, 1, -1 do
			local SetCoreGuiEnabled = StarterGui.SetCoreGuiEnabled
			local flag = entry[index_2]

			if not pcall(SetCoreGuiEnabled, StarterGui, flag, false) then
				continue
			end

			table.remove(entry, index_2)
		end

		if #entry == 0 then
			break
		end

		task.wait(0.5)
	end
end)
local require, stateTableState = pcall(require, script.Parent.Startup)

if not require then
	task.spawn(error, "[startup] Startup failed to load: " .. tostring(stateTableState), 0)

	local function nothing() --[[ Line: 128 ]] end

	stateTableState = {
		["script"] = nil,
		["Parent"] = nil,
		["setmetatable"] = nil,
		["need"] = nil,
		["need"] = function(param: string) --[[ Line: 130 ]]
			--[[
			Upvalues:
				[1] = nothing
			--]]
			local require_2, v_1 = pcall(require, script.Parent:WaitForChild(param))

			if require_2 then
				return v_1
			end

			local state_table = {
				["GetPropertyChangedSignal"] = nil,
				["__index"] = function() --[[ Line: 132 ]]
					--[[
					Upvalues:
						[1] = nothing
					--]]
					return nothing
				end
			}
			return setmetatable({}, state_table)
		end,
		["run"] = function(param_2: string, param_3, ...) --[[ Line: 134 ]]
			return pcall(param_3, ...)
		end,
		["step"] = function(param_4: string, param_5, ...) --[[ Line: 137 ]]
			local param_6, v_2 = pcall(param_5, ...)

			if param_6 then
				return v_2
			else
				return nil
			end
		end,
		["report"] = nothing
	}
end

stateTableState.run("TextSize", stateTableState.need("ScreenScale").holdAll)
stateTableState.run("FontGuard", stateTableState.need("FontGuard").start)
local finish = stateTableState.need("Loading")
stateTableState.run("Loading", finish.start)
local start = stateTableState.need("Ambience")
local start_2 = stateTableState.need("BattleMusic")
local start_3 = stateTableState.need("Blood")
local start_4 = stateTableState.need("BladeLightning")
local start_5 = stateTableState.need("BladeEffects")
local followTarget = stateTableState.need("BodyAnimator")
local start_6 = stateTableState.need("Breath")
local start_7 = stateTableState.need("ButtonSounds")
local toggle = stateTableState.need("Chat")
local update = stateTableState.need("Cursor")
local setBack = stateTableState.need("PadCursor")
local start_8 = stateTableState.need("DailyReward")
local start_9 = stateTableState.need("DayNight")
local updateTarget = stateTableState.need("CameraLock")
local update_2 = stateTableState.need("SeeThrough")
local start_10 = stateTableState.need("Dash")
local start_11 = stateTableState.need("Effects")
local start_12 = stateTableState.need("Footsteps")
local update_3 = stateTableState.need("Forge")
local update_4 = stateTableState.need("HideUI")
local setMenuClose = stateTableState.need("FreeCam")
local update_5 = stateTableState.need("Hud")
local start_13 = stateTableState.need("ImpactFrame")
local ownsCamera = stateTableState.need("Intro")
local start_14 = stateTableState.need("Kick")
local start_15 = stateTableState.need("LevelUp")
local start_16 = stateTableState.need("KillStreak")
local start_17 = stateTableState.need("Melons")
local onMoveButtons = stateTableState.need("Menu")
local start_18 = stateTableState.need("RemotePoses")
local toggle_2 = stateTableState.need("Scoreboard")
local ownsCamera_2 = stateTableState.need("Shamisen")
local ownsCamera_3 = stateTableState.need("Shop")
local start_19 = stateTableState.need("Sounds")
local start_20 = stateTableState.need("SwingTuner")
local ownsCamera_4 = stateTableState.need("Spectate")
local start_21 = stateTableState.need("SpawnShield")
local setEngaged = stateTableState.need("SwordController")
local start_22 = stateTableState.need("WaxApply")
local setBoardToggle = stateTableState.need("TouchControls")
local setChatToggle = stateTableState.need("Gamepad")
local mouseSteers = stateTableState.need("InputMode")
local start_23 = stateTableState.need("Tutorial")
local inputBlocked = stateTableState.need("UIState")
local start_24 = stateTableState.need("Vision")
local start_25 = stateTableState.need("Weather")
local start_26 = stateTableState.need("XPFeed")
stateTableState.run("Keybinds", stateTableState.need("Keybinds").start)
stateTableState.run("PadGlyph", stateTableState.need("PadGlyph").start)
stateTableState.run("TextSizeSetting", function() --[[ Line: 212 ]]
	--[[
	Upvalues:
		[1] = stateTableState
		[2] = inputBlocked
	--]]
	local setUser = stateTableState.need("ScreenScale")
	setUser.setUser(inputBlocked.Settings.TextSize)
	inputBlocked.changed(function(flag_2: string, param_7) --[[ Line: 215 ]]
		--[[
		Upvalues:
			[1] = setUser
		--]]
		if flag_2 == "TextSize" then
			setUser.setUser(param_7)
		end
	end)
end)
stateTableState.run("SettingsSave", stateTableState.need("SettingsSave").start)
stateTableState.run("Graphics", stateTableState.need("Graphics").start)
stateTableState.run("Language", stateTableState.need("Language").start)
stateTableState.run("CameraViews", stateTableState.need("CameraViews").start)
stateTableState.run("NewDots", stateTableState.need("NewDots").start)
stateTableState.run("Menu", onMoveButtons.start)
stateTableState.run("BodyLooks", stateTableState.need("BodyLooks").start)
local deviceKind = stateTableState.need("PerfReadout")
stateTableState.run("PerfReadout", deviceKind.start)
stateTableState.run("Intro", ownsCamera.start)
stateTableState.run("RemotePoses", start_18.start)
stateTableState.run("RemoteBodies", stateTableState.need("RemoteBodies").start)
stateTableState.run("SwordController", setEngaged.start)
stateTableState.run("WaxApply", start_22.start)
stateTableState.run("CameraLock", updateTarget.start)
stateTableState.run("BodyAnimator.followTarget", followTarget.followTarget, updateTarget.getTarget)
stateTableState.run("Dash", start_10.start)
stateTableState.run("WalkEase", stateTableState.need("WalkEase").start)
stateTableState.run("Kick", start_14.start)
stateTableState.run("Blood", start_3.start)
stateTableState.run("Ambience", start.start)
stateTableState.run("BladeLightning", start_4.start)
stateTableState.run("BladeEffects", start_5.start)
stateTableState.run("IaiTrail", stateTableState.need("IaiTrail").start)
stateTableState.run("Weather", start_25.start)
stateTableState.run("Rain", stateTableState.need("Rain").start)
stateTableState.run("Thunder", stateTableState.need("Thunder").start)
stateTableState.run("Tornado", stateTableState.need("Tornado").start)
stateTableState.run("DayNight", start_9.start)
stateTableState.run("Sounds", start_19.start)
stateTableState.run("Nature", stateTableState.need("Nature").start)
stateTableState.run("WaterSounds", stateTableState.need("WaterSounds").start)
stateTableState.run("Effects", start_11.start)
stateTableState.run("Footsteps", start_12.start)
stateTableState.run("Forge", update_3.start)
stateTableState.run("ForgeWall", stateTableState.need("ForgeWall").start)
stateTableState.run("BonfireFire", stateTableState.need("BonfireFire").start)
task.spawn(function() --[[ Line: 258 ]]
	--[[
	Upvalues:
		[1] = stateTableState
	--]]
	stateTableState.run("Dialogue", stateTableState.need("Dialogue").start)
	stateTableState.run("PersonLook", stateTableState.need("PersonLook").start)
	stateTableState.run("Sensei", stateTableState.need("Sensei").start)
	stateTableState.run("TrainingSchool", stateTableState.need("TrainingSchool").start)
end)
task.spawn(function() --[[ Line: 264 ]]
	--[[
	Upvalues:
		[1] = stateTableState
	--]]
	stateTableState.run("Ghost", stateTableState.need("Ghost").start)
	stateTableState.run("Haunting", stateTableState.need("Haunting").start)
	stateTableState.run("BladeFire", stateTableState.need("BladeFire").start)
end)
stateTableState.run("TempleGate", stateTableState.need("TempleGate").start)
stateTableState.run("TempleExit", stateTableState.need("TempleExit").start)
stateTableState.run("TempleNote", stateTableState.need("TempleNote").start)
task.spawn(function() --[[ Line: 272 ]]
	--[[
	Upvalues:
		[1] = stateTableState
	--]]
	stateTableState.run("TachiFind", stateTableState.need("TachiFind").start)
end)
stateTableState.run("SceneryLOD", stateTableState.need("SceneryLOD").start)
stateTableState.run("Sway", stateTableState.need("Sway").start)
stateTableState.run("MountainCloud", stateTableState.need("MountainCloud").start)
stateTableState.run("Hud", update_5.start)
stateTableState.run("Vision", start_24.start)
stateTableState.run("ImpactFrame", start_13.start)
stateTableState.run("XPFeed", start_26.start)
stateTableState.run("KillStreak", start_16.start)
stateTableState.run("QuestTracker", stateTableState.need("QuestTracker").start)
stateTableState.run("Objectives", stateTableState.need("Objectives").start)
stateTableState.run("BossBar", stateTableState.need("BossBar").start)
stateTableState.run("Outposts", stateTableState.need("Outposts").start)
stateTableState.run("BossSeal", stateTableState.need("BossSeal").start)
stateTableState.run("LevelUp", start_15.start)
stateTableState.run("Guide", stateTableState.need("Guide").start)
stateTableState.run("Scoreboard", toggle_2.start)
stateTableState.run("Spectate", ownsCamera_4.start)
stateTableState.run("NameTags", stateTableState.need("NameTags").start)
stateTableState.run("WorldWords", stateTableState.need("WorldWords").start)
stateTableState.run("NameStyle", stateTableState.need("NameStyle").start)
stateTableState.run("Chat", toggle.start)
stateTableState.run("SpawnShield", start_21.start)
stateTableState.run("FallRescue", stateTableState.need("FallRescue").start)
stateTableState.run("ResetCooldown", stateTableState.need("ResetCooldown").start)
stateTableState.run("Noclip", stateTableState.need("Noclip").start)
stateTableState.run("Fly", stateTableState.need("Fly").start)
stateTableState.run("Invisible", stateTableState.need("Invisible").start)
stateTableState.run("SeeThrough", stateTableState.need("SeeThrough").start)
stateTableState.run("Falls", stateTableState.need("Falls").start)
stateTableState.run("Duels", stateTableState.need("Duels").start)
stateTableState.run("BehindWarning", stateTableState.need("BehindWarning").start)
stateTableState.run("Melons", start_17.start)
stateTableState.run("Breath", start_6.start)
stateTableState.run("Tutorial", start_23.start)
stateTableState.run("DojoWriting", stateTableState.need("DojoWriting").start)
stateTableState.run("PlaqueWriting", stateTableState.need("PlaqueWriting").start)
stateTableState.run("Targets", stateTableState.need("Targets").start)
stateTableState.run("ShamisenLook", stateTableState.need("ShamisenLook").start)
stateTableState.run("Shamisen", ownsCamera_2.start)
stateTableState.run("BattleMusic", start_2.start)
stateTableState.run("DailyReward", start_8.start)
stateTableState.run("UnlockCard", stateTableState.need("UnlockCard").start)
stateTableState.run("ConfirmBox", stateTableState.need("ConfirmBox").start)
stateTableState.run("Moderation", stateTableState.need("Moderation").start)
stateTableState.run("TouchControls", setBoardToggle.start)
stateTableState.run("TouchControls.setMenuToggle", setBoardToggle.setMenuToggle, function() --[[ Line: 320 ]]
	--[[
	Upvalues:
		[1] = inputBlocked
		[2] = onMoveButtons
	--]]
	if inputBlocked.Playing then
		onMoveButtons.setOpen(not inputBlocked.MenuOpen)
	end
end)
stateTableState.run("TouchControls.setBoardToggle", setBoardToggle.setBoardToggle, toggle_2.toggle)
stateTableState.run("FreeCam.setMenuClose", setMenuClose.setMenuClose, function() --[[ Line: 326 ]]
	--[[
	Upvalues:
		[1] = onMoveButtons
	--]]
	onMoveButtons.setOpen(false)
end)
stateTableState.run("TouchControls.setChatToggle", setBoardToggle.setChatToggle, toggle.toggle)
stateTableState.run("Gamepad", setChatToggle.start)
stateTableState.run("Gamepad.setChatToggle", setChatToggle.setChatToggle, toggle.toggle)
stateTableState.run("Menu.onMoveButtons", onMoveButtons.onMoveButtons, setBoardToggle.editLayout)
stateTableState.run("Cursor", update.start)
stateTableState.run("PadCursor", setBack.start)
stateTableState.run("PadCursor.setBack", setBack.setBack, function() --[[ Line: 335 ]]
	--[[
	Upvalues:
		[1] = stateTableState
		[2] = onMoveButtons
	--]]
	local isUp = stateTableState.need("ConfirmBox")

	if isUp.isUp() then
		isUp.no()
	else
		onMoveButtons.back()
	end
end)
stateTableState.run("HideUI", update_4.start)
stateTableState.run("FreeCam", setMenuClose.start)
stateTableState.run("ButtonSounds", start_7.start)
stateTableState.run("SwingTuner", start_20.start)
stateTableState.run("DevMenu", stateTableState.need("DevMenu").start)
stateTableState.run("Loading.finish", finish.finish, { ownsCamera.preload })
stateTableState.report(deviceKind.deviceKind, finish.isUp)
local step = stateTableState.step
RunService:BindToRenderStep("KatanaFrame", Enum.RenderPriority.Camera.Value + 1, function(value) --[[ Line: 354 ]]
	--[[
	Upvalues:
		[1] = UserInputService
		[2] = mouseSteers
		[3] = step
		[4] = setBoardToggle
		[5] = updateTarget
		[6] = setEngaged
		[7] = setMenuClose
		[8] = inputBlocked
		[9] = setChatToggle
		[10] = ownsCamera_2
		[11] = followTarget
		[12] = ownsCamera
		[13] = ownsCamera_3
		[14] = update_3
		[15] = ownsCamera_4
		[16] = onMoveButtons
		[17] = update_2
		[18] = update_5
		[19] = toggle
		[20] = update_4
		[21] = setBack
		[22] = update
	--]]
	local zero = UserInputService:GetMouseDelta()

	if not mouseSteers.mouseSteers() then
		zero = Vector2.zero
	end

	local value_2 = zero + (step("TouchControls.takeDelta", setBoardToggle.takeDelta) or Vector2.zero)
	local flag_3 = step("CameraLock.updateTarget", updateTarget.updateTarget)
	step("SwordController.setEngaged", setEngaged.setEngaged, flag_3)

	if step("FreeCam.isOn", setMenuClose.isOn) then
		if not step("UIState.uiBlocked", inputBlocked.uiBlocked) then
			step("FreeCam.look", setMenuClose.look, value_2 + (step("Gamepad.look", setChatToggle.look, value) or Vector2.zero))
		end
	elseif inputBlocked.Shamisen then
		step("Shamisen.mouse", ownsCamera_2.mouse, zero, value)
	elseif not step("UIState.inputBlocked", inputBlocked.inputBlocked) then
		if flag_3 then
			step("SwordController.aim", setEngaged.aim, value_2)
		else
			step("CameraLock.look", updateTarget.look, value_2 + (step("Gamepad.look", setChatToggle.look, value) or Vector2.zero))
		end
	end

	local flag_4 = inputBlocked.Frozen and 0 or value * (inputBlocked.TimeScale or 1)
	step("UIState.advance", inputBlocked.advance, flag_4)
	step("SwordController.update", setEngaged.update, flag_4, value)
	step("BodyAnimator.update", followTarget.update, flag_4)
	flag_4 = step("Intro.ownsCamera", ownsCamera.ownsCamera)
	flag_3 = step("Shop.ownsCamera", ownsCamera_3.ownsCamera)

	if flag_4 then
		step("Intro.update", ownsCamera.update, value)
	elseif flag_3 then
		step("Shop.update", ownsCamera_3.update, value)
	elseif inputBlocked.Forging then
		step("Forge.update", update_3.update, value)
	elseif step("Spectate.ownsCamera", ownsCamera_4.ownsCamera) then
		step("Spectate.update", ownsCamera_4.update, value)
	elseif step("Shamisen.ownsCamera", ownsCamera_2.ownsCamera) then
		step("Shamisen.update", ownsCamera_2.update, value)
	elseif not step("Menu.ownsCamera", onMoveButtons.ownsCamera) then
		if step("FreeCam.ownsCamera", setMenuClose.ownsCamera) then
			step("FreeCam.update", setMenuClose.update, value)
		else
			step("CameraLock.update", updateTarget.update, value)
		end
	end

	step("SeeThrough.update", update_2.update, value)
	step("Menu.update", onMoveButtons.update, value)
	step("Hud.update", update_5.update, value)
	step("Chat.update", toggle.update, value, flag_4 or flag_3)
	step("HideUI.update", update_4.update)
	step("PadCursor.update", setBack.update, value)
	step("Cursor.update", update.update, value)
end)
