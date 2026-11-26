-- [[ game.StarterPlayer.PlayerModule.CameraModule.CameraToggleStateController ]]
-- Decompiled with x2125.xyz
local CameraInput = require(script.Parent:WaitForChild("CameraInput"))
local CameraUI = require(script.Parent:WaitForChild("CameraUI"))
local CameraUtils = require(script.Parent:WaitForChild("CameraUtils"))
local flag = false
local value = tick()
local flag_2 = false
local flag_3 = false
local flag_4 = false
CameraUI.setCameraModeToastEnabled(false)
return function(flag_5: boolean) --[[ Line: 16 ]]
	--[[
	Upvalues:
		[1] = CameraInput
		[2] = flag
		[3] = flag_2
		[4] = value
		[5] = CameraUI
		[6] = flag_4
		[7] = flag_3
		[8] = CameraUtils
	--]]
	local flag_6 = CameraInput.getTogglePan()

	if flag_5 and flag_6 ~= flag then
		flag_2 = true
	end

	if flag ~= flag_6 or tick() - value > 3 then
		local flag_7

		if flag_6 then
			flag_7 = tick() - value < 3
		else
			flag_7 = flag_6
		end

		CameraUI.setCameraModeToastOpen(flag_7)

		if flag_6 then
			flag_2 = false
		end

		value = tick()
		flag = flag_6
	end

	if flag_5 ~= flag_4 then
		if flag_5 then
			flag_3 = CameraInput.getTogglePan()
			CameraInput.setTogglePan(true)
		elseif not flag_2 then
			CameraInput.setTogglePan(flag_3)
		end
	end

	if flag_5 then
		if CameraInput.getTogglePan() then
			CameraUtils.setMouseIconOverride("rbxasset://textures/Cursors/CrossMouseIcon.png")
			CameraUtils.setMouseBehaviorOverride(Enum.MouseBehavior.LockCenter)
		else
			CameraUtils.restoreMouseIcon()
			CameraUtils.restoreMouseBehavior()
		end

		CameraUtils.setRotationTypeOverride(Enum.RotationType.CameraRelative)
	elseif CameraInput.getTogglePan() then
		CameraUtils.setMouseIconOverride("rbxasset://textures/Cursors/CrossMouseIcon.png")
		CameraUtils.setMouseBehaviorOverride(Enum.MouseBehavior.LockCenter)
		CameraUtils.setRotationTypeOverride(Enum.RotationType.MovementRelative)
	elseif CameraInput.getHoldPan() then
		CameraUtils.restoreMouseIcon()
		CameraUtils.setMouseBehaviorOverride(Enum.MouseBehavior.LockCurrentPosition)
		CameraUtils.setRotationTypeOverride(Enum.RotationType.MovementRelative)
	else
		CameraUtils.restoreMouseIcon()
		CameraUtils.restoreMouseBehavior()
		CameraUtils.restoreRotationType()
	end

	flag_4 = flag_5
end
