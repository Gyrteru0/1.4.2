-- [[ game.ReplicatedStorage.Shared.SwordConfig ]]
-- Decompiled with x2125.xyz
local mark = require(script.Parent.Lang).mark
local config = {
	["StudioTest"] = {
		["Dashes"] = nil,
		["Poise"] = true,
		["game"] = true,
		["RunService"] = nil,
		["On"] = game:GetService("RunService"):IsStudio()
	},
	["Blade"] = {
		["Radius"] = 2.8,
		["HandlePoints"] = 0.22,
		["MouseSensitivity"] = 0.95,
		["SideSpeed"] = 0.65,
		["EdgeCentre"] = 0.12,
		["GamepadSpeed"] = 0.13,
		["MaxSpeed"] = 7,
		["GuardMaxSpeed"] = nil,
		["HandlePoints"] = { 0.25, 0.55, 0.85 }
	},
	["Steer"] = {
		["MouseSensitivity"] = 0.0042,
		["GuardSensitivity"] = 0.55,
		["SideSpeed"] = 1.4,
		["UpSpeed"] = 0.75,
		["EdgeCentre"] = 0,
		["EdgeLock"] = 1,
		["GamepadSpeed"] = 4.5,
		["Follow"] = 16,
		["MaxSpeed"] = 26,
		["Accel"] = 240,
		["GuardMaxSpeed"] = 0.6,
		["EdgeTurnRate"] = 20,
		["EdgeTurnStill"] = 60,
		["EdgeTurnFullAt"] = 12,
		["EdgeMinSpeed"] = 0.6,
		["EdgeRestSpeed"] = 0.3,
		["EdgeReach"] = 2.2,
		["EdgeFollow"] = 12,
		["EdgeSettle"] = 5,
		["EdgeTurnSlow"] = 3,
		["EdgeTurnGrow"] = 3,
		["YawLimit"] = 3.0543261909900767,
		["YawLimitRight"] = 2.8797932657906435,
		["PitchMin"] = -1.2217304763960306,
		["PitchMax"] = 1.4311699866353502,
		["RestYaw"] = 0.06981317007977318,
		["RestPitch"] = 0.20943951023931956,
		["RelaxedYaw"] = 0.4886921905584123,
		["RelaxedPitch"] = -0.8726646259971648,
		["ThrustDistance"] = 1.1,
		["ThrustLunge"] = 0.5,
		["ThrustOutTime"] = 0.14,
		["ThrustBackTime"] = 0.24,
		["StuckBelow"] = 7,
		["StuckSpeed"] = 0.18,
		["StuckAccel"] = 0.35,
		["StuckBite"] = 0.3
	},
	["TouchAssist"] = {
		["SeverSpeed"] = 10,
		["LethalSpeed"] = 0.5,
		["LethalEdge"] = 0.6108652381980153,
		["WoundEdge"] = 14,
		["StaggeredEdge"] = 1.0471975511965976,
		["StabTipFrom"] = Vector3.new(1, 0.5, -0.5)
	},
	["Body"] = {
		["StabBlood"] = 13,
		["PassThroughLoss"] = 6.5,
		["SeverDepth"] = nil,
		["WoundDepth"] = 1.75,
		["Shallow"] = 4.5,
		["Medium"] = 0.85,
		["Deep"] = 0.6,
		["Cuts"] = 1.4,
		["ParrySpeedLimit"] = 0.8,
		["ClashStagger"] = 0.9,
		["NoCutAfterClash"] = 0.6,
		["PairCooldown"] = 0.75,
		["Deflect"] = 4.5,
		["Firm"] = 12,
		["DrawCutFirm"] = nil,
		["WipeFirm"] = nil,
		["BrokenFirm"] = nil,
		["Leverage"] = nil,
		["RunBoost"] = {
			["LeverTie"] = 0.3,
			["Restitution"] = 0.1,
			["MinPush"] = 0,
			["KnockDrag"] = 5,
			["RecoverPull"] = 0.9,
			["RecoverCurve"] = 0.5,
			["SteerRecover"] = 0.25,
			["SteerFull"] = 0.5235987755982988
		},
		["GiColors"] = {
			Color3.fromRGB(38, 48, 82),
			Color3.fromRGB(30, 30, 34),
			Color3.fromRGB(88, 96, 108),
			Color3.fromRGB(70, 52, 40),
			Color3.fromRGB(46, 72, 60)
		},
		["DummyGiColor"] = Color3.fromRGB(232, 228, 218),
		["HakamaColor"] = Color3.fromRGB(44, 44, 50),
		["SkinColor"] = Color3.fromRGB(234, 200, 160)
	},
	["Cuts"] = {
		["Push"] = true,
		["Most"] = 22,
		["Reach"] = 0.55,
		["Window"] = 25,
		["Max"] = 0.6,
		["PlayerToughness"] = 9,
		["ParriedTaken"] = 0.25,
		["Swing"] = 9,
		["Draw"] = 0.25,
		["DrawCutBlock"] = 0.75,
		["DrawCutHit"] = 0.8,
		["Dash"] = 3,
		["Kick"] = 14,
		["JumpLetGo"] = 5,
		["Jump"] = 70,
		["Sever"] = 100,
		["RegenDelay"] = 0.3,
		["Regen"] = 0.45,
		["LowBloodRegen"] = 1,
		["SlowBelow"] = nil,
		["SlowestBlade"] = 0.35,
		["WoundDepth"] = {
			["BreakStagger"] = 0.5,
			["Weakened"] = 1,
			["WeakenedWalk"] = 2
		}
	},
	["Clash"] = {
		["Start"] = 4,
		["Lean"] = 0.45,
		["ReadyLean"] = 0.18,
		["Cross"] = 0.35,
		["CutTilt"] = 0.3,
		["CutDrop"] = 0.2,
		["CutIn"] = nil,
		["CutLean"] = 1,
		["DrawPush"] = 4,
		["Mouth"] = 2.5,
		["Belt"] = 0.35,
		["LetGoForward"] = 0.5,
		["Pull"] = 1.6,
		["PitchLowest"] = 0.35,
		["PitchHighest"] = 0.25,
		["Out"] = 0.55,
		["Down"] = 0.9,
		["Arm"] = 6,
		["ThrustLowest"] = 16,
		["ThrustLean"] = 7.5,
		["Pass"] = 1.2,
		["CrossTime"] = 0.05,
		["RestTime"] = 3,
		["SettleTime"] = 0.8,
		["RecoverTime"] = 2,
		["Yaw"] = 40,
		["Flick"] = 0.6,
		["Legendary"] = 1.6,
		["Mythic"] = 1,
		["Deflect"] = {
			["BotRarities"] = 12,
			["BotChance"] = 4,
			["DrawFrom"] = 30,
			["FlickClear"] = 1.5,
			["FlickEvery"] = 0.5,
			["LevelChance"] = 0.3,
			["FollowChance"] = 0.35
		}
	},
	["Poise"] = {
		["RestDistance"] = 100,
		["Bot"] = 0.1,
		["RestUntil"] = 22,
		["BotBounty"] = 0.4,
		["Ease"] = 1.4,
		["Carry"] = 5,
		["Drift"] = 25,
		["SideKnock"] = 40,
		["SideFrom"] = 2,
		["SideTo"] = 8,
		["HitPoise"] = nil,
		["DrawCost"] = 6,
		["SwingCost"] = 10,
		["DashCost"] = 30,
		["Dual"] = 15,
		["KillSheathe"] = 30,
		["KillFlick"] = 0.2,
		["KillPoise"] = 1.2,
		["ClashTaken"] = 7,
		["ClashDealt"] = 1.6,
		["FlickCuts"] = 0.4,
		["HoldTime"] = 1.5,
		["HoldBlocks"] = 0.5,
		["Buffer"] = 0.9,
		["HalfDraw"] = 0.8,
		["DashLonger"] = 1.1,
		["DrawSpeed"] = 3,
		["Further"] = 0.5,
		["Lunge"] = 0.5,
		["BackPoints"] = 0.5,
		["ThrustHold"] = {
			["Share"] = 0.5,
			["Show"] = 3,
			["Degrees"] = 1
		}
	}
}
local configTable = {
	["Lean"] = 0.5,
	["ReadyLean"] = 0,
	["Cross"] = Vector3.new(0, 0.28, -0.2),
	["CutTilt"] = 22.5,
	["CutDrop"] = 5,
	["Sweep"] = 200,
	["CutIn"] = 25,
	["CutLean"] = 0.15,
	["DrawCutFirm"] = 3,
	["DrawPush"] = 1.5,
	["Mouth"] = Vector3.new(-0.22, -0.25, -1),
	["Hilt"] = Vector3.new(0.71, 0, -0.71),
	["Belt"] = 0.3,
	["LetGoForward"] = 0.4,
	["Pull"] = 0.4,
	["Apart"] = 2.8797932657906435,
	["PitchLowest"] = -45,
	["PitchHighest"] = 36,
	["Reach"] = 2.050761871093337,
	["Arm"] = {
		["DrawnSwap"] = 0.15,
		["Gap"] = 0.35,
		["LeverTie"] = 0.25
	},
	["ThrustInward"] = 0.3665191429188092,
	["ThrustLowest"] = -10,
	["ThrustAcross"] = (math.pi / 2),
	["ThrustLean"] = 0.2792526803190927,
	["Flick"] = {
		["Width"] = nil,
		["SwordStraight"] = nil,
		["Hold"] = 0.12,
		["Turn"] = 1.03,
		["Legs"] = 0.1,
		["Feet"] = 0.12,
		["Tail"] = 0.35,
		["TachiOne"] = 0.12,
		["Live"] = 0.25,
		["Cross"] = {
			["TopPace"] = -20,
			["Take"] = 50,
			["FreePump"] = Vector3.new(-0.69, 0.4, -0.6)
		},
		["Rest"] = {
			["TopPace"] = 110,
			["Take"] = -40,
			["FreePump"] = Vector3.new(0.7, -0.7, -0.1)
		}
	},
	["BotRarities"] = {
		["PushReach"] = true,
		["PushAfter"] = true,
		["ShoveFor"] = true
	},
	["BotChance"] = 0,
	["Bot"] = {
		["Every"] = 0.95,
		["Steps"] = 0.6,
		["Rarity"] = 12,
		["StreakBuff"] = 7,
		["SeveredArm"] = 6,
		["SeveredLeg"] = 0.75,
		["StumpTime"] = 0.7,
		["TwoLostBleed"] = 0.35,
		["WoundTime"] = 0.65,
		["TorsoWound"] = 5
	},
	["BotBounty"] = 2,
	["EdgeRest"] = -90,
	["Carry"] = {
		["TopPace"] = 160,
		["Take"] = -35,
		["SwipePixels"] = 3
	},
	["Drift"] = 0.5,
	["Firm"] = 1.25,
	["SideKnock"] = 1.35,
	["SideFrom"] = 0.85,
	["SideTo"] = 0.5,
	["DrawCutPoise"] = 0.75,
	["HitPoise"] = 0.75,
	["DrawCost"] = 1.76,
	["SwingCost"] = 1.5,
	["WeakenedSwing"] = 0.4,
	["DashCost"] = 1.2
}
config.Dual = configTable
configTable = {
	["ShedTime"] = 1.25,
	["HandSensitivity"] = 1.5,
	["SlowMotion"] = 1.2,
	["HandFollow"] = 1.2,
	["CalmLiftTime"] = 1.6,
	["ArcWindow"] = 2.3,
	["ClashTaken"] = 1.25,
	["OneHandTime"] = 0.4,
	["BringTime"] = 0.95,
	["AlignTime"] = 10,
	["SlideInTime"] = true,
	["MinSheathed"] = 0.28,
	["EquipLeeway"] = 0.08,
	["FetchTime"] = 0.2,
	["PassTime"] = nil,
	["TurnTime"] = 1.35,
	["StowTime"] = 1.6,
	["Wipe"] = nil,
	["Front"] = nil,
	["Swipe"] = nil,
	["Vector2"] = nil,
	["Covered"] = nil,
	["HalfDraw"] = {
		["Draws"] = 0.5,
		["Lowest"] = 1
	},
	["Further"] = {
		["ArmFront"] = 10,
		["ArmLow"] = 115,
		["Cut"] = 125
	},
	["Lunge"] = {
		["LeverTie"] = 0.2,
		["SendRate"] = 0.3,
		["NoneFrom"] = 20,
		["LevelChance"] = 0.1,
		["InterpLeast"] = 90
	},
	["BackPoints"] = {
		1.25,
		1.6,
		1.95,
		2.3,
		2.65,
		3,
		3.3,
		3.65,
		3.95
	},
	["Trail"] = {
		["MaxLagAllowance"] = 0.34,
		["MovingBoxes"] = 0.2,
		["After"] = 0.5,
		["Beside"] = 0.5,
		["SeverSpeed"] = 140
	},
	["Flick"] = {
		["Correct"] = nil,
		["SwordStraight"] = nil,
		["Turn"] = 0.3,
		["LagTime"] = 0.12,
		["Feet"] = 0.12,
		["Tail"] = 0.3,
		["Top"] = {
			["TopPace"] = 100,
			["Take"] = 70,
			["FreePump"] = Vector3.new(0.2, 0.75, -0.65)
		},
		["Rest"] = {
			["TopPace"] = 90,
			["Take"] = -35,
			["FreePump"] = Vector3.new(0.55, -0.65, -0.3)
		}
	}
}
config.Iai = configTable
config.OneHand = {
	["RiseSpare"] = 0.3,
	["GroundReach"] = 0.7,
	["ClimbReach"] = 0.55,
	["CreditLife"] = 0.35,
	["Covered"] = 20,
	["Margin"] = nil,
	["Live"] = 0.4,
	["RecoverPull"] = 0.45,
	["ShoveReach"] = 20,
	["LateWait"] = 0.3333333333333333,
	["TornadoReach"] = 0,
	["TornadoAfter"] = 0.95,
	["CutLean"] = 0.9,
	["End"] = {
		["TopPace"] = 15,
		["Take"] = -15,
		["MoveSettle"] = 0
	}
}
configTable = {
	["TornadoAfter"] = 1.12,
	["SideTo"] = 1.2,
	["CutLean"] = 0.55,
	["RecoverSpeed"] = 1.25,
	["BringTime"] = 1.25,
	["HoldWindow"] = 1.3,
	["FellBelow"] = 1,
	["RescueReach"] = nil,
	["Over"] = 0.5,
	["Silent"] = 1,
	["BankLife"] = 0.4,
	["DashShare"] = nil,
	["SwipeAngle"] = nil,
	["DrawnSwap"] = {
		["Shove"] = Vector3.new(0, 0.1, -1.7),
		["Roll"] = 0.45,
		["Movement"] = Vector3.new(2.2, -0.5, -0.9),
		["Carry"] = 0.17,
		["LockNear"] = 0.34,
		["LockNearer"] = 0.66,
		["LockTargets"] = 0.83,
		["Views"] = 1,
		["ViewOrder"] = true,
		["ViewNames"] = 0.3,
		["Hold"] = 0.2
	},
	["Stance"] = {
		["Custom"] = 1.0471975511965976,
		["Share"] = 0.3490658503988659,
		["Smooth"] = 1.7453292519943295,
		["TurnRate"] = 0.8726646259971648,
		["TurnResponsiveness"] = 0.24434609527920614,
		["SwipePixels"] = 6,
		["FreePump"] = nil,
		["Arm"] = {
			["DrawnSwap"] = 0,
			["Gap"] = 0.3,
			["LeverTie"] = 0
		}
	},
	["Carry"] = {
		["Draws"] = 0.5,
		["Anyone"] = 0.4
	}
}
config.TachiOne = configTable
config.HipSwap = {
	["PLAYERS"] = true,
	["LeftShoulder"] = 2,
	["Correct"] = 0.5,
	["Above"] = 0.45,
	["Behind"] = 0.28,
	["WideShoulder"] = 0.46,
	["FarBehind"] = 0.56,
	["ViewNames"] = 0.74,
	["Side"] = 0.9,
	["LookAt"] = 0.06
}
config.MainMenu = {
	["FollowChance"] = 60,
	["WIDE RIGHT SHOULDER"] = 60
}
config.SpawnProtection = {
	["LeftShoulder"] = 5,
	["ABOVE HEAD"] = 1,
	["BEHIND"] = 0,
	["TornadoAfter"] = 2,
	["FAR BEHIND"] = 5,
	["CUSTOM 1"] = 0.5,
	["CUSTOM 2"] = 1.5,
	["CUSTOM 3"] = nil,
	["DrawGrace"] = {
		["Step"] = 0.5
	}
}
config.StreakBuff = {
	["MaxPerSide"] = 10,
	["BladeBlood"] = 5,
	["Draws"] = 0.01,
	["MaxPools"] = nil,
	["Rarity"] = {
		["PushAfter"] = 0.014,
		["ShoveFor"] = 0.02
	}
}
config.Blood = {
	["RestDistance"] = 200,
	["ShowAimDot"] = 2,
	["InjuryDrain"] = 2.5,
	["Effects"] = 5,
	["Charges"] = 1,
	["UpgradedCharges"] = 3,
	["Dual"] = 0.7,
	["Recharge"] = 6,
	["Duration"] = 1.4,
	["SheathedLonger"] = 8,
	["MinGap"] = 2,
	["HoldFacing"] = 6,
	["Defaults"] = nil,
	["DefaultNames"] = nil,
	["Color"] = Color3.fromRGB(176, 12, 20),
	["PoolColor"] = Color3.fromRGB(128, 8, 14)
}
configTable = {
	["SwipePixels"] = 80,
	["SwipeWindow"] = 0.08,
	["SwipeAngle"] = 50,
	["SlowSwipe"] = 1000,
	["FastSwipe"] = 5000,
	["DrawSpeedSlow"] = 0.8,
	["DrawSpeedFast"] = 1.2,
	["SlideSlow"] = 0.09,
	["SlideFast"] = 0.05,
	["QuietSlide"] = 0.4,
	["CalmTurnTime"] = 0.4,
	["TakeHoldTime"] = 0.6,
	["CalmLiftTime"] = 0.4,
	["HoldTime"] = 0.3,
	["RecoverTime"] = 0.6,
	["RecoverSpeed"] = 0.35,
	["ArcWindow"] = 1,
	["HandRange"] = 0.6,
	["HandSensitivity"] = 0.0042,
	["SlowMotion"] = 0.2,
	["HandFollow"] = 14,
	["BoostTime"] = 0.35,
	["OneHandTime"] = 0.55,
	["BringTime"] = 0.4,
	["AlignTime"] = 0.35,
	["SlideInTime"] = 0.5,
	["MinSheathed"] = 0.3,
	["EquipDelay"] = 0.6,
	["EquipLeeway"] = 0.05,
	["Wipe"] = {
		["Stab"] = nil,
		["Turn"] = 0.45,
		["StabHeavy"] = 0.5,
		["Flat"] = 0.7,
		["Ready"] = 0.35,
		["DrawQuiet"] = 0.6,
		["Live"] = 0.7,
		["Pose"] = { -110, -25 }
	}
}
local configState = {
	["KickMiss"] = nil,
	["Front"] = {
		["BossBreaker"] = nil,
		["Share"] = nil,
		["Swipe"] = Vector2.new(1, 0),
		["From"] = { 4, 12 }
	}
}
configTable.Draws = configState
configTable.Cut = {
	["UIHover"] = 50,
	["UIClick"] = 190,
	["UIVolume"] = 10,
	["Death"] = 55,
	["Wind"] = 110
}
configTable.Cuts = {
	{
		["MoveSettle"] = 40,
		["Top"] = 175,
		["WindUnder"] = 45
	},
	{
		["MoveSettle"] = 90,
		["Top"] = 280,
		["WindUnder"] = 130
	},
	{
		["MoveSettle"] = 135,
		["Top"] = 245,
		["WindUnder"] = 135
	},
	{
		["MoveSettle"] = 180,
		["Top"] = 280,
		["WindUnder"] = 140
	},
	{
		["MoveSettle"] = 190,
		["Top"] = 285,
		["WindUnder"] = 140
	}
}
config.Sheath = configTable
config.Net = {
	["NoiseVolume"] = 30,
	["NoiseFade"] = 0.05,
	["Night"] = 0.01,
	["NightVolume"] = 1.5,
	["NightFade"] = nil,
	["River"] = true,
	["RiverVolume"] = true,
	["RiverFade"] = 0.5,
	["RiverNear"] = 4,
	["RiverHear"] = false,
	["RiverCloseVolume"] = 0.25,
	["RiverCloseFade"] = 0.12,
	["RiverCloseNear"] = nil,
	["Stall"] = {
		["Falls"] = 0.4,
		["FlickEvery"] = 0.5,
		["DashCost"] = 6,
		["FallsVolume"] = 15,
		["FallsFade"] = 4
	},
	["MovingBoxes"] = {
		["PLAYERS"] = true
	}
}
config.Movement = {
	["Dashes"] = true,
	["FallsClose"] = true,
	["FallsCloseVolume"] = 0.3,
	["FallsCloseFade"] = 1,
	["FallsCloseNear"] = 2,
	["Stream"] = 1.1,
	["StreamVolume"] = 1,
	["StreamFade"] = 0.75,
	["StreamNear"] = 1.5,
	["StreamHear"] = 3,
	["Nearest"] = 5,
	["Rays"] = 3,
	["BlockedHigh"] = 2,
	["BlockedMid"] = 1.2,
	["PartBlock"] = 5,
	["BankIgnore"] = 0.25,
	["TempleNear"] = 3,
	["TempleFar"] = 60,
	["Indoors"] = 12,
	["IndoorWalls"] = 0.5,
	["IndoorsHigh"] = 3,
	["IndoorsMid"] = 0.15,
	["Water"] = true,
	["Ids"] = 0.5,
	["Volume"] = 3,
	["Hear"] = 10,
	["MinSheathed"] = 3,
	["Calls"] = nil,
	["Kites"] = -15,
	["Crows"] = 12,
	["Burst"] = {
		["Dashes"] = true,
		["Walk"] = true,
		["DuskFrom"] = 3.5,
		["DuskVolume"] = 0.25,
		["DuskDistance"] = 0.35,
		["LockTargets"] = 0.35,
		["DuskHeight"] = 0.9,
		["DuskHear"] = 0.25,
		["Nature"] = 5,
		["MenuMusic"] = 1
	}
}
configTable = {
	["TutorialMusicVolume"] = 100,
	["CharacterMusic"] = 120,
	["BattleMusic"] = 15,
	["BattleMusicVolume"] = 4,
	["BattleMusicOn"] = 4,
	["BattleMusicFade"] = nil,
	["BossMusicKeep"] = nil,
	["BossMusicEndFade"] = nil,
	["MelonSlice"] = nil,
	["MelonStab"] = nil,
	["MelonBonk"] = nil,
	["MelonSmash"] = nil,
	["TutorialStep"] = 70,
	["Anvil"] = 14,
	["AnvilGreat"] = 0.004,
	["FurnaceFlame"] = 7,
	["LevelUp"] = 0.82,
	["Quench"] = 30,
	["Furnace"] = 7,
	["Snow"] = 2,
	["NoneFrom"] = 2.5,
	["Stone"] = 4,
	["LockTargets"] = { "Anyone", "Players" },
	["LockTargetNames"] = {
		["Grass"] = nil,
		["StepPitch"] = nil,
		["Anyone"] = mark("ANYONE"),
		["Players"] = mark("PLAYERS")
	},
	["Views"] = {
		["StabTipFrom"] = nil,
		["PrintHits"] = nil,
		["Debug"] = nil,
		["Count"] = nil,
		["StayTime"] = nil,
		["LeaveAfterDeaths"] = nil,
		["RefillGap"] = nil,
		["Shoulder"] = {
			["Settle"] = 9,
			["ServerPlayers"] = 3.2,
			["Crowd"] = 2.2,
			["Fight"] = 0.6
		},
		["LeftShoulder"] = {
			["Settle"] = 9,
			["ServerPlayers"] = 3.2,
			["Crowd"] = -2.2,
			["Fight"] = 0.6
		},
		["Above"] = {
			["Settle"] = 9,
			["ServerPlayers"] = 9.5,
			["Crowd"] = 0,
			["Fight"] = 0.55
		},
		["Behind"] = {
			["Settle"] = 10,
			["ServerPlayers"] = 7,
			["Crowd"] = 0,
			["Fight"] = 0.6
		},
		["WideShoulder"] = {
			["Settle"] = 10.5,
			["ServerPlayers"] = 4.2,
			["Crowd"] = 4.4,
			["Fight"] = 0.6
		},
		["WideLeftShoulder"] = {
			["Settle"] = 9,
			["ServerPlayers"] = 4.2,
			["Crowd"] = -3.4,
			["Fight"] = 0.6
		},
		["FarBehind"] = {
			["Settle"] = 13,
			["ServerPlayers"] = 5.5,
			["Crowd"] = 0,
			["Fight"] = 0.6
		}
	},
	["ViewOrder"] = {
		"Shoulder",
		"WideShoulder",
		"LeftShoulder",
		"WideLeftShoulder",
		"Above",
		"Behind",
		"FarBehind"
	},
	["ViewNames"] = {
		["StabTipFrom"] = nil,
		["StayTime"] = nil,
		["PrintHits"] = nil,
		["LeaveAfterDeaths"] = nil,
		["Debug"] = nil,
		["Count"] = nil,
		["RefillGap"] = nil,
		["TwoOnOne"] = nil,
		["SpawnRadius"] = nil,
		["SpawnTries"] = nil,
		["Shoulder"] = mark("OVER RIGHT SHOULDER"),
		["WideShoulder"] = mark("WIDE RIGHT SHOULDER"),
		["LeftShoulder"] = mark("OVER LEFT SHOULDER"),
		["WideLeftShoulder"] = mark("WIDE LEFT SHOULDER"),
		["Above"] = mark("ABOVE HEAD"),
		["Behind"] = mark("BEHIND"),
		["FarBehind"] = mark("FAR BEHIND"),
		["Custom1"] = mark("CUSTOM 1"),
		["Custom2"] = mark("CUSTOM 2"),
		["Custom3"] = mark("CUSTOM 3")
	},
	["CustomViews"] = { "Custom1", "Custom2", "Custom3" },
	["Custom"] = {
		["Show"] = "WideShoulder",
		["Settle"] = nil,
		["ServerPlayers"] = nil,
		["Crowd"] = nil,
		["Fight"] = nil,
		["Distance"] = {
			["AttackPace"] = 6,
			["RestDistance"] = 20,
			["FirstAttackPace"] = 0.1
		},
		["Height"] = {
			["AttackPace"] = 0,
			["RestDistance"] = 14,
			["FirstAttackPace"] = 0.1
		},
		["Side"] = {
			["AttackPace"] = -8,
			["RestDistance"] = 8,
			["FirstAttackPace"] = 0.1
		},
		["LookAt"] = {
			["AttackPace"] = 0,
			["RestDistance"] = 1,
			["FirstAttackPace"] = 0.05
		}
	}
}
config.Camera = configTable
config.BladeBlood = {
	["Dual"] = 2,
	["WindChange"] = 3,
	["Uncommon"] = 4,
	["Rare"] = 14
}
config.Effects = {
	["ExoticEvery"] = 260,
	["WanderSpeed"] = 90,
	["WanderEvery"] = 25,
	["WanderStep"] = 2.6,
	["WanderSpread"] = 12,
	["CircleRange"] = 0.35,
	["CircleSpeed"] = 0.07,
	["ApproachFrom"] = 0.12,
	["StrafeSwitch"] = true,
	["WatchChance"] = 0.85
}
configTable = {
	["AttackRange"] = 1,
	["CloseSpeed"] = 2,
	["FeintChance"] = 3,
	["BotRarities"] = 58,
	["FirstAttack"] = 0.17,
	["AttackEvery"] = 1.5,
	["DrawRange"] = 0.25,
	["DrawQuickness"] = 0.3,
	["DashInRange"] = nil,
	["ReadExtra"] = nil,
	["Defaults"] = { "Back", "Forward" },
	["DefaultNames"] = {
		["LockTargets"] = nil,
		["LeverTie"] = nil,
		["Back"] = mark("BACKWARDS"),
		["Forward"] = mark("FORWARDS")
	}
}
config.Dash = configTable
config.Kick = {
	["SheatheDashWithin"] = 0.35,
	["WIDE RIGHT SHOULDER"] = 0.7,
	["FirstAttack"] = 0.62,
	["Lead"] = 0.12,
	["ReadDash"] = 0.22,
	["ViewNames"] = 0.08,
	["Drift"] = 0.45,
	["ClimbReach"] = 1.5,
	["NoneFrom"] = 0.22,
	["Front"] = 20,
	["ReadDashWithin"] = 70,
	["SeverSpeed"] = 5.65,
	["TurnByRarity"] = 0.6,
	["Smart"] = nil,
	["SkillByRarity"] = 0.6,
	["DrawFrom"] = 85,
	["SpeedByRarity"] = 0.3,
	["ForgeRankByRarity"] = 30,
	["Outfit"] = 18,
	["Hair"] = 4.5,
	["Short"] = 60,
	["HairColour"] = 24,
	["Face"] = 12,
	["Stern"] = 0.07,
	["Topknot"] = 0.45,
	["LookBack"] = { 0, 0.15, 0.3 }
}
configTable = {
	["StereoWidth"] = 0.4,
	["SwingLight"] = { 134671877618939 },
	["SwingHeavy"] = { 7118966167 },
	["SwingSpeed"] = 11,
	["HeavySwingSpeed"] = 18,
	["SwingPitch"] = { 0.9, 1.25 },
	["SwingPitchTop"] = 32,
	["SwingPitchFollow"] = 12,
	["ClashLight"] = { 5763723309 },
	["ClashHeavy"] = { 137378511942614, 126580336013404 },
	["HeavyClashSpeed"] = 9,
	["Cut"] = { 98606114873430 },
	["Wound"] = { 121642440688650, 138293953015099 },
	["WoundHeavy"] = { 127083126906441, 96944301354568 },
	["Stab"] = { 133125472113214 },
	["StabHeavy"] = { 137418191870543 },
	["Kill"] = { 127083126906441, 96944301354568 },
	["Flat"] = { 9125413914 },
	["Wipe"] = { 9116198981 },
	["Ready"] = { 133331985238497 },
	["Draw"] = { 13064510850, 5276810640 },
	["DrawQuiet"] = { 74330945942327 },
	["SkipStart"] = {
		[74330945942327] = 2.05,
		[94517489682649] = 0.95,
		[136018091472555] = 0.09,
		[4933208353] = 0.18,
		[134455519890791] = 0.28,
		[135708425496510] = 0.28
	},
	["Sheathe"] = { 5276811184 },
	["Dash"] = { 136880713327520 },
	["Kick"] = { 134414781254337 },
	["KickMiss"] = { 135708425496510 },
	["KickSwing"] = {},
	["BossBreaker"] = { 131647385205320 },
	["BossSlam"] = { 134414781254337 },
	["PoiseBreak"] = { 131647385205320 },
	["OutOfBreath"] = { 94952921557556, 6814463121 },
	["OutOfBreathVolume"] = 0.15,
	["KillMark"] = { 129219346843137 },
	["UIHover"] = { 119354387183704 },
	["UIClick"] = { 113397864512278 },
	["UIClickOnPress"] = true,
	["UIVolume"] = 0.4,
	["Death"] = { 138867344936809 },
	["Respawn"] = { 140695149439373 },
	["Wind"] = {},
	["WindVolume"] = 4,
	["WindChange"] = 60,
	["WindFade"] = 2,
	["WindUnder"] = 0,
	["WindUnderVolume"] = 2,
	["WindUnderFade"] = 4,
	["WindSpeed"] = 0.7
}
local configData = {
	["DayFrom"] = 6,
	["DayUntil"] = 17.5,
	["Fade"] = 0.75,
	["Pitch"] = 0.06,
	["Bed"] = 134323508966239,
	["BedVolume"] = 0.1,
	["BedFade"] = 4,
	["Temple"] = {
		[876] = 0.4,
		[877] = 0.4,
		["BlockedMid"] = 60,
		["SwipePixels"] = 3
	},
	["Noise"] = 138914140650297,
	["NoiseVolume"] = 0.02,
	["NoiseFade"] = 12,
	["Night"] = 0,
	["NightVolume"] = 0.2,
	["NightFade"] = 2,
	["River"] = 70369036862564,
	["RiverVolume"] = 0.3,
	["RiverFade"] = 0.5,
	["RiverNear"] = 16,
	["RiverHear"] = 84,
	["RiverClose"] = 98815853545041,
	["RiverCloseVolume"] = 0.5,
	["RiverCloseFade"] = 1,
	["RiverCloseNear"] = 16,
	["RiverCloseHear"] = 56,
	["Falls"] = 116554408241975,
	["FallsVolume"] = 0.4,
	["FallsFade"] = 0.6,
	["FallsNear"] = 56,
	["FallsFarFrom"] = 120,
	["FallsHear"] = 190,
	["FallsClose"] = 6767150871,
	["FallsCloseVolume"] = 0.5,
	["FallsCloseFade"] = 1,
	["FallsCloseNear"] = 30,
	["Stream"] = 95093076508975,
	["StreamVolume"] = 0.4,
	["StreamFade"] = 0.6,
	["StreamNear"] = 16,
	["StreamHear"] = 120,
	["Water"] = {
		["MaxLagAllowance"] = 0.6,
		["FirstAttackPace"] = 8,
		["LevelChance"] = 200,
		[917] = 6,
		[918] = 12,
		["RecoverCurve"] = 0.35,
		[919] = -24,
		[921] = -8,
		[922] = 0.6,
		[923] = 10,
		[879] = 0.35,
		[924] = 6,
		[925] = 18,
		[926] = 0.5,
		[927] = 5,
		[928] = -12,
		[930] = -4,
		["SwipePixels"] = 0.4
	},
	["Calls"] = {
		[934] = nil,
		["MaxPerSide"] = nil,
		[935] = 0.3,
		["Settle"] = nil,
		["ServerPlayers"] = nil,
		[936] = 40,
		["Ids"] = {
			106841760803639,
			100461110921096,
			101631871161544,
			88540426896918,
			126910293453986,
			119242116193095
		},
		["Every"] = { 60, 130 },
		["Distance"] = { 70, 170 },
		["Height"] = { 6, 22 }
	},
	["Kites"] = {
		[934] = nil,
		["MaxPerSide"] = nil,
		[935] = 0.3,
		["Settle"] = nil,
		["ServerPlayers"] = nil,
		[936] = 120,
		["Ids"] = { 79197510117382, 98485224468096 },
		["Every"] = { 200, 400 },
		["Distance"] = { 40, 140 },
		["Height"] = { 70, 120 }
	},
	["Crows"] = {
		[934] = nil,
		["MaxPerSide"] = nil,
		[935] = 0.25,
		["Settle"] = nil,
		["ServerPlayers"] = nil,
		[936] = 90,
		["Ids"] = { 96616698702355, 114399816885220 },
		["Every"] = { 200, 400 },
		["Distance"] = { 90, 180 },
		["Height"] = { 10, 40 }
	},
	["Dusk"] = 135885779568968,
	["DuskFrom"] = 16.6,
	["DuskUntil"] = 18,
	["DuskVolume"] = 0.25,
	["DuskDistance"] = { 110, 200 },
	["DuskHeight"] = { 15, 40 },
	["DuskHear"] = 110
}
configTable.Nature = configData
configTable.MenuMusic = 82061470648013
configTable.MenuMusicVolume = 0.4
configTable.TutorialMusic = 114993170766267
configTable.TutorialMusicVolume = 0.07
configTable.CharacterMusic = 132721006946058
configTable.CharacterMusicVolume = 0.1
configTable.BattleMusic = {}
configTable.BattleMusicVolume = 0.15
configTable.BattleMusicOn = false
configTable.BattleMusicFade = 3
configTable.BossMusicKeep = 120
configTable.BossMusicEndFade = 5
configTable.MelonSlice = { 98606114873430 }
configTable.MelonStab = { 133125472113214 }
configTable.MelonBonk = { 9125413914 }
configTable.MelonSmash = { 134414781254337 }
configTable.TutorialStep = { 15675059323 }
configTable.Anvil = { 136018091472555 }
configTable.AnvilGreat = { 94517489682649 }
configTable.Bellows = { 137090878363775 }
configTable.FurnaceFlame = { 134455519890791 }
configTable.LevelUp = { 341542294 }
configTable.StreakTitle = { 4933208353 }
configTable.Quench = { 6695868929, 73011299829742 }
configTable.Furnace = 9112780561
configTable.Steps = {
	[997] = nil,
	[998] = nil,
	[999] = nil,
	[1000] = nil,
	["Snow"] = { 128551000876862 },
	["Stone"] = { 106377506795859 },
	["Planks"] = { 86757586209661 },
	["Grass"] = { 73076319380473 }
}
configTable.StepPitch = 0.14
configTable.StepVolume = 0.22
configTable.StepLoudness = {
	[997] = 0.3,
	[998] = 1,
	[999] = 1,
	[1000] = 1
}
config.Sounds = configTable
config.Debug = {
	[1011] = true
}
configTable = {
	["Count"] = 4,
	["StayTime"] = 1200,
	["LeaveAfterDeaths"] = 20,
	["RefillGap"] = 2,
	["PoseRate"] = 12,
	["Crowd"] = {
		["StepPitch"] = 5,
		[1014] = 3,
		[1019] = 20,
		[1020] = 8,
		[1021] = 2
	},
	["Mode"] = "Fight",
	["CrowdPenalty"] = 8,
	["ChallengeBonus"] = 6,
	["SwitchMargin"] = 4,
	["KeepOnStreak"] = 1,
	["EquipPounce"] = true,
	["OneAtATime"] = true,
	["ChallengeRange"] = 30,
	["Provoked"] = 20,
	["WaitAway"] = 18,
	["WaitBack"] = 0.6,
	["WaitMost"] = 45,
	["TwoOnOne"] = {
		[1037] = true,
		[1038] = false
	},
	["SpawnRadius"] = { 20, 80 },
	["SpawnTries"] = 40,
	["SpawnNear"] = 18,
	["SpawnTogether"] = 3,
	["Beginners"] = {
		[1014] = 2,
		[1041] = nil,
		[1044] = 2,
		[1045] = 0,
		[1046] = 20,
		[1047] = 0,
		[1048] = 0.8,
		[1049] = "Common",
		[1051] = nil,
		["SpawnRadius"] = { 10, 70 },
		["Knobs"] = {
			[1053] = 1.8,
			[1055] = 0.3,
			[1056] = 0.55,
			["Lead"] = 1,
			[1057] = 2,
			[1058] = 2,
			[1059] = 0.05,
			[1060] = 0,
			[1061] = 0,
			[1062] = 0.05,
			[1063] = 0.05
		}
	},
	["NameOdds"] = {
		[1037] = nil,
		[1038] = nil,
		[1065] = nil,
		["ShoveFor"] = nil,
		["Main"] = {
			[1050] = 0.274,
			[1068] = 0.3,
			[1069] = 0.22,
			[1070] = 0.14,
			["PushReach"] = 0.045,
			["PushAfter"] = 0.02,
			["ShoveFor"] = 0.001
		},
		["Beginners"] = {
			[1050] = 0.7,
			[1068] = 0.25,
			[1069] = 0.05
		},
		["Boss"] = {
			["ShoveFor"] = 1
		},
		["Exotic"] = {
			["ShoveFor"] = 1
		}
	},
	["ExoticEvery"] = 200,
	["ExoticStay"] = 300,
	["WanderSpeed"] = 0.4,
	["WanderEvery"] = { 2, 6 },
	["WanderStep"] = { 6, 18 },
	["WanderMiddle"] = 0.4,
	["WanderSpread"] = 50,
	["CircleRange"] = 10,
	["CircleSpeed"] = 0.55,
	["ApproachSpeed"] = 1,
	["ApproachFrom"] = 6,
	["StrafeSwitch"] = { 1.5, 3.5 },
	["WatchChance"] = 0.35,
	["Watch"] = { 0.6, 1.6 },
	["FightRange"] = 5.4,
	["Lunge"] = 1.2,
	["AttackRange"] = 6.2,
	["CloseSpeed"] = 0.85,
	["FeintChance"] = 0.35,
	["BackOff"] = 0.9,
	["FirstAttack"] = { 3, 5 },
	["AttackEvery"] = { 4, 7 },
	["WindUp"] = 0.5,
	["CutTime"] = 0.55,
	["DrawChance"] = 0.12,
	["DrawRange"] = 6,
	["DrawQuickness"] = { 0.4, 1 },
	["DashInChance"] = 0.4,
	["DashInRange"] = { 8, 12 },
	["DodgeChance"] = 0.25,
	["DashBackChance"] = 0.35,
	["ReadDelay"] = 1,
	["ReadExtra"] = 0.3,
	["GuardLead"] = 0.25,
	["GuardRange"] = 9,
	["GuardChance"] = 0.75,
	["GuardEvery"] = 1.5,
	["PunishWipe"] = 0.75,
	["ExoticMind"] = {
		[1051] = nil,
		["TwoLostBleed"] = 0.35,
		["WoundTime"] = 0.65,
		["TorsoWound"] = 5,
		["Knobs"] = {
			[1053] = 0.25,
			[1055] = 1
		}
	},
	["Smart"] = {
		["Share"] = 0.5,
		[1110] = 14,
		[1111] = 1.5,
		[1112] = 0.25,
		[1113] = nil,
		[1114] = 16,
		[1115] = 1.5,
		["Custom"] = nil,
		[1116] = nil,
		["ReadDash"] = { 0.55, 0.9 },
		["Turn"] = { 26, 45 },
		["TurnByRarity"] = {
			["PushReach"] = 35,
			["PushAfter"] = 37
		}
	},
	["BladeSpeed"] = 0.8,
	["SkillByRarity"] = {
		[1050] = 0,
		[1068] = 0.18,
		[1069] = 0.34,
		[1070] = 0.5,
		["PushReach"] = 0.8,
		["PushAfter"] = 0.93,
		["ShoveFor"] = 1
	},
	["SkillRange"] = {
		[1053] = nil,
		[1055] = nil,
		[1056] = nil,
		["Lead"] = nil,
		[1057] = nil,
		[1059] = nil,
		[1060] = nil,
		[1061] = nil,
		[1062] = nil,
		["ReadDelay"] = { 1.4, 0.45 },
		["GuardChance"] = { 0.5, 0.95 },
		["BladeSpeed"] = { 0.68, 1 },
		["WindUp"] = { 0.66, 0.3 },
		["AttackPace"] = { 1.3, 0.65 },
		["DodgeChance"] = { 0.1, 0.55 },
		["PunishWipe"] = { 0.4, 1 },
		["DashInChance"] = { 0.12, 0.55 },
		["DashBackChance"] = { 0.1, 0.45 }
	},
	["SpeedByRarity"] = {
		[1050] = 0,
		[1068] = 0,
		[1069] = 0.05,
		[1070] = 0.1,
		["PushReach"] = 0.15,
		["PushAfter"] = 0.2,
		["ShoveFor"] = 0.4
	},
	["WalkSpeed"] = 11,
	["ForgeRankByRarity"] = {
		[1050] = nil,
		[1068] = nil,
		[1069] = nil,
		[1070] = nil,
		["PushReach"] = nil,
		["PushAfter"] = nil,
		["ShoveFor"] = nil,
		["Common"] = { 1, 2 },
		["Uncommon"] = { 2, 3 },
		["Rare"] = { 3, 4 },
		["Epic"] = { 4, 5 },
		["Legendary"] = { 6, 7 },
		["Mythic"] = { 8, 9 },
		["Exotic"] = { 10, 10 }
	},
	["LookByRarity"] = {
		[1050] = nil,
		[1068] = nil,
		[1069] = nil,
		[1070] = nil,
		["PushReach"] = nil,
		["PushAfter"] = nil,
		["ShoveFor"] = nil,
		["Common"] = {
			{
				[1132] = "Gi"
			},
			{
				[1135] = "Short",
				[1137] = "Black",
				[1132] = "Gi",
				[1139] = "Stern"
			},
			{
				[1135] = "Topknot",
				[1137] = "Dark brown",
				[1132] = "Kimono"
			},
			{
				[1135] = "Messy",
				[1137] = "Brown",
				[1132] = "Gi",
				[1139] = "Stern"
			},
			{
				[1135] = "Short",
				[1137] = "Chestnut",
				[1132] = "Kimono"
			}
		},
		["Uncommon"] = {
			{
				[1135] = "Ponytail",
				[1137] = "Black",
				[1132] = "Hakama",
				[1139] = "Stern"
			},
			{
				[1135] = "Fringe",
				[1137] = "Dark brown",
				[1132] = "Kimono",
				[1155] = "Scarf",
				[1157] = "Crimson",
				[1139] = "Smirk"
			},
			{
				[1135] = "Topknot",
				[1137] = "Ash",
				[1132] = "Hakama",
				[1139] = "Smirk"
			},
			{
				[1135] = "Messy",
				[1137] = "Blue black",
				[1132] = "Gi",
				[1155] = "Scarf",
				[1157] = "Indigo",
				[1139] = "Stern"
			},
			{
				[1135] = "Long",
				[1137] = "Brown",
				[1132] = "Hakama"
			}
		},
		["Rare"] = {
			{
				[1135] = "Wild",
				[1137] = "Black",
				[1132] = "Shinobi",
				[1155] = "NinjaMask",
				[1157] = "Black",
				[1139] = "Stern"
			},
			{
				[1135] = "Long",
				[1137] = "Dark brown",
				[1132] = "Hakama",
				[1155] = "StrawHat",
				[1139] = "Scarred"
			},
			{
				[1135] = "Ponytail",
				[1137] = "Navy",
				[1132] = "Shinobi",
				[1155] = "Scarf",
				[1157] = "Charcoal",
				[1139] = "Smirk"
			},
			{
				[1135] = "Topknot",
				[1137] = "Grey",
				[1132] = "Kimono",
				[1155] = "StrawHat",
				[1139] = "Scarred"
			},
			{
				[1135] = "Slicked",
				[1137] = "Ash",
				[1132] = "Hakama",
				[1155] = "NinjaMask",
				[1157] = "Crimson",
				[1139] = "Stern"
			}
		},
		["Epic"] = {
			{
				[1135] = "Ronin",
				[1137] = "Black",
				[1132] = "Hakama",
				[1155] = "Menpo",
				[1139] = "Sly"
			},
			{
				[1135] = "Spiky",
				[1137] = "Silver",
				[1132] = "Shinobi",
				[1155] = "HalfOni",
				[1139] = "Wrath"
			},
			{
				[1135] = "Slicked",
				[1137] = "Blue black",
				[1132] = "Hakama",
				[1155] = "Kabuto",
				[1157] = "Crimson",
				[1139] = "Stern"
			},
			{
				[1135] = "Topknot",
				[1137] = "White",
				[1132] = "Shinobi",
				[1155] = "KuroMenpo",
				[1139] = "Scarred"
			},
			{
				[1135] = "Mane",
				[1137] = "Black",
				[1132] = "Kimono",
				[1155] = "Noh"
			}
		},
		["Legendary"] = {
			{
				[1132] = "Yoroi",
				[1155] = "RisingSun",
				[1139] = "Stern"
			},
			{
				[1132] = "OniYoroi",
				[1155] = "Crimson",
				[1139] = "Wrath"
			},
			{
				[1132] = "GreenSamurai",
				[1155] = "Tokugawa",
				[1139] = "Stern"
			},
			{
				[1135] = "Ronin",
				[1137] = "Black",
				[1132] = "Yoroi",
				[1155] = "Menpo",
				[1139] = "Wrath"
			},
			{
				[1132] = "KuroYoroi",
				[1155] = "Pearl",
				[1139] = "Stern"
			}
		},
		["Mythic"] = {
			{
				[1132] = "AkaYoroi",
				[1155] = "RoyalKabuto",
				[1139] = "Wrath"
			},
			{
				[1132] = "KuroYoroi",
				[1155] = "KuroKabuto",
				[1139] = "Stern"
			},
			{
				[1132] = "OniYoroi",
				[1155] = "OniKabuto",
				[1139] = "Wrath"
			},
			{
				[1135] = "Mane",
				[1137] = "White",
				[1132] = "KageYoroi",
				[1155] = "ShiroOni",
				[1139] = "Sly"
			}
		},
		["Exotic"] = {
			{
				[1132] = "KageYoroi",
				[1155] = "Warlord",
				[1139] = "Wrath"
			},
			{
				[1132] = "AkaYoroi",
				[1155] = "DragonHelm",
				[1139] = "Wrath"
			},
			{
				[1135] = "Beard",
				[1132] = "KageYoroi",
				[1139] = "Stern"
			}
		}
	},
	["SwingEvery"] = 2.6,
	["RespawnTime"] = 5,
	["ReactRange"] = 30,
	["PlayerNotice"] = 1.5,
	["StreakNotice"] = {
		[1231] = 1.5,
		["FlickClear"] = 30
	}
}
config.Dummy = configTable
config.Single = {
	["TornadoAfter"] = 1.1025,
	["CutLean"] = 1.1,
	[1236] = 0.9
}
return config
