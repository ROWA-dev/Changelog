--!strict
local wepType = require(game.ServerStorage.ROWA.Weps.WepBase.types)
local dmgConfig = require(script.Parent.Parent.dmgConfig)

local SPRINT: wepType.lungeCfg = {
	anim = script.sprintAtk, dmg = dmgConfig.m1,
	windup = 0.54, force = 10, forceT = 0.5, speed = 0.8,
	cf = CFrame.new(0, 0, -4), sz = Vector3.new(5, 5, 6),
	limb = "Left Arm",
}
return table.freeze(SPRINT)
