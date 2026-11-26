-- [[ game.ReplicatedStorage.Shared.DuelRules ]]
-- Decompiled with x2125.xyz
local config = {
	["Wins"] = 3,
	["Countdown"] = 3,
	["Between"] = 3,
	["ChallengeTime"] = 12,
	["ChallengeGap"] = 3,
	["DeclinedWait"] = 20,
	["AfterTime"] = 3,
	["RoundTime"] = 120,
	["OutsideTime"] = 5,
	["BowWindow"] = 12,
	["RematchShow"] = 15,
	["WinnerGuard"] = 5,
	["GuardAfterFight"] = 10,
	["StartGuardMost"] = 15,
	["QueueOpen"] = false,
	["Bow"] = {
		["Between"] = 1.6,
		["ChallengeGap"] = 0.45,
		["AfterTime"] = 0.6,
		["OutsideTime"] = 0.6632251157578453
	},
	["bowLean"] = function(value: number) --[[ Line: 72 ]]
		--[[
		Upvalues:
			[1] = config
		--]]
		local Bow = config.Bow

		if value < 0 or Bow.Time <= value then
			return 0
		end

		local value_2

		if value < Bow.Down then
			value_2 = value / Bow.Down
		else
			value_2 = Bow.Time - Bow.Up >= value and 1 or (Bow.Time - value) / Bow.Up
		end

		return Bow.Angle * value_2 * value_2 * (3 - 2 * value_2)
	end,
	["PlainBow"] = {
		["QueueOpen"] = 3,
		["Leeway"] = 0.25
	},
	["bowPose"] = function(Sheathed) --[[ Line: 97 ]]
		local flag

		if Sheathed.Sheathed == true and (Sheathed.Draw <= 0 and (Sheathed.Align >= 1 and (Sheathed.Swap or 0) <= 0)) then
			flag = Sheathed.Peek ~= true
		else
			flag = false
		end

		return flag
	end
}
return config
