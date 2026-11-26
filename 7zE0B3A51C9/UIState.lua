-- [[ game.StarterPlayer.StarterPlayerScripts.Client.UIState ]]
-- Decompiled with x2125.xyz
local SoundService = game:GetService("SoundService")
local config = {
	["MenuOpen"] = true,
	["Playing"] = false,
	["Forging"] = false,
	["TimeScale"] = 1,
	["Frozen"] = false,
	["ShowCursor"] = true,
	["Spectating"] = nil,
	["InDojo"] = false,
	["Reading"] = false,
	["Talking"] = false,
	["Choosing"] = false,
	["DevMenu"] = false,
	["EditingButtons"] = false,
	["QuestTrackerHidden"] = false,
	["Tracking"] = nil,
	["StoryHidden"] = nil,
	["TrackerHidden"] = nil,
	["ImpactFrame"] = false,
	["HideUI"] = false,
	["Shamisen"] = false,
	["Waxing"] = false,
	["FreeCam"] = false,
	["Chatting"] = false,
	["ChatOpen"] = false,
	["ChatUnread"] = false,
	["ChatAllowed"] = false,
	["ChatPreview"] = false,
	["HauntHide"] = false,
	["SteadyFires"] = false,
	["Haunted"] = nil,
	["SkyDive"] = nil,
	["GhostDark"] = 0,
	["Settings"] = {
		["Sensitivity"] = 1,
		["SensitivitySide"] = 1,
		["SensitivityUp"] = 1,
		["TouchSensitivity"] = 1,
		["PadLookSensitivity"] = 1,
		["PadBladeSensitivity"] = 1,
		["Brightness"] = 1,
		["DrawSensitivity"] = 1,
		["AimDot"] = true,
		["AimDotColour"] = "Default",
		["AimDotOutline"] = "Off",
		["Shake"] = true,
		["SeeThroughBody"] = false,
		["Volume"] = 0.8,
		["MusicVolume"] = 1,
		["BossMusic"] = true,
		["CameraView"] = "WideShoulder",
		["LockTarget"] = "Anyone",
		["ImpactFrames"] = false,
		["Blood"] = true,
		["SkipNameRoll"] = false,
		["PlayerNames"] = "Nickname",
		["DefaultDash"] = "Back",
		["PlayerPing"] = true,
		["SpinWarnRarer"] = true,
		["SpinWarnLegendary"] = true,
		["SpinWarnExotic"] = true,
		["ShamisenTuning"] = "Honchoshi",
		["ShamisenScale"] = "Semitones",
		["ShamisenPluckKeys"] = false,
		["ShamisenToggleKeys"] = false,
		["ChatHidden"] = false,
		["ChatNameColours"] = "Rarity",
		["ChatSize"] = 1,
		["ChatTextSize"] = 1,
		["TextSize"] = 1,
		["OthersShamisen"] = true,
		["DuelRequests"] = true,
		["Graphics"] = "High",
		["Shadows"] = "Soft",
		["RenderDistance"] = 1300,
		["SceneryShadows"] = 600,
		["Weather"] = 1
	}
}
config.Defaults = table.freeze(table.clone(config.Settings))
local KatanaSounds = nil
local KatanaWorld = nil
local flag = 0
local KatanaMusic = nil
local flag_2 = 1
local amount = 0

local function now() --[[ Line: 221 ]]
	--[[
	Upvalues:
		[1] = amount
	--]]
	return amount
end
config.now = now

local function advance(self: number) --[[ Line: 226 ]]
	--[[
	Upvalues:
		[1] = amount
	--]]
	amount = amount + self
end
config.advance = advance

local function uiBlocked() --[[ Line: 232 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	return config.MenuOpen or (config.Forging or config.Frozen) or (config.Reading or config.Talking or (config.DevMenu or config.EditingButtons))
end
config.uiBlocked = uiBlocked

local function inputBlocked() --[[ Line: 239 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	return config.uiBlocked() or (config.Shamisen or config.Chatting or (config.Waxing or config.FreeCam))
end
config.inputBlocked = inputBlocked

local function soundGroup() --[[ Line: 243 ]]
	--[[
	Upvalues:
		[1] = KatanaSounds
		[2] = config
		[3] = SoundService
	--]]
	local v_1 = KatanaSounds

	if v_1 == nil then
		v_1 = Instance.new("SoundGroup")
		v_1.Name = "KatanaSounds"
		v_1.Volume = config.Settings.Volume
		v_1.Parent = SoundService
		KatanaSounds = v_1
	end

	return v_1
end
config.soundGroup = soundGroup

local function worldGroup() --[[ Line: 255 ]]
	--[[
	Upvalues:
		[1] = KatanaWorld
		[2] = config
		[3] = flag
		[4] = flag_2
		[5] = SoundService
	--]]
	local v_2 = KatanaWorld

	if v_2 == nil then
		v_2 = Instance.new("SoundGroup")
		v_2.Name = "KatanaWorld"
		v_2.Volume = config.Settings.Volume * flag * flag_2
		v_2.Parent = SoundService
		KatanaWorld = v_2
	end

	return v_2
end
config.worldGroup = worldGroup

local function setWorldShare(self_2: number) --[[ Line: 268 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = config
		[3] = flag_2
	--]]
	if self_2 ~= flag then
		flag = self_2
		config.worldGroup().Volume = config.Settings.Volume * self_2 * flag_2
	end
end
config.setWorldShare = setWorldShare

local function setHush(self_3: number) --[[ Line: 278 ]]
	--[[
	Upvalues:
		[1] = flag_2
		[2] = config
		[3] = flag
	--]]
	local flag_3 = math.clamp(self_3, 0, 1)

	if flag_3 ~= flag_2 then
		flag_2 = flag_3
		config.worldGroup().Volume = config.Settings.Volume * flag * flag_2
		config.musicGroup().Volume = config.Settings.Volume * config.Settings.MusicVolume * flag_2
	end
end
config.setHush = setHush

local function musicGroup() --[[ Line: 287 ]]
	--[[
	Upvalues:
		[1] = KatanaMusic
		[2] = config
		[3] = flag_2
		[4] = SoundService
	--]]
	local v_3 = KatanaMusic

	if v_3 == nil then
		v_3 = Instance.new("SoundGroup")
		v_3.Name = "KatanaMusic"
		v_3.Volume = config.Settings.Volume * config.Settings.MusicVolume * flag_2
		v_3.Parent = SoundService
		KatanaMusic = v_3
	end

	return v_3
end
config.musicGroup = musicGroup

local function mouseScale() --[[ Line: 303 ]]
	--[[
	Upvalues:
		[1] = config
	--]]
	local Settings = config.Settings
	return Vector2.new(Settings.Sensitivity * Settings.SensitivitySide, Settings.Sensitivity * Settings.SensitivityUp)
end
config.mouseScale = mouseScale

local collection = {}

local function changed(self_4: (...any) -> ...any) --[[ Line: 312 ]]
	--[[
	Upvalues:
		[1] = collection
	--]]
	table.insert(collection, self_4)
end
config.changed = changed

local function set(self_5: string, value) --[[ Line: 316 ]]
	--[[
	Upvalues:
		[1] = config
		[2] = flag
		[3] = flag_2
		[4] = collection
	--]]
	config.Settings[self_5] = value

	if self_5 == "Volume" then
		config.soundGroup().Volume = value
		config.worldGroup().Volume = value * flag * flag_2
	end

	if self_5 == "Volume" or self_5 == "MusicVolume" then
		config.musicGroup().Volume = config.Settings.Volume * config.Settings.MusicVolume * flag_2
	end

	for index, collection_2 in collection do
		task.spawn(collection_2, self_5, value)
	end
end
config.set = set

return config
