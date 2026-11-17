--!strict
local wepType = require(game.ServerStorage.ROWA.Weps.WepBase.types)
local dmgConfig = require(script.Parent.Parent.dmgConfig)

local SPRINT: wepType.lungeCfg = {
	anim = script.sprintAtk, dmg = dmgConfig.m1,
	windup = 0.52, -- never faster than the m1 (BALANCING.md)
	force = 12, forceT = 0.4, speed = 0.9,
	cf = CFrame.new(0, 0, -4.5), sz = Vector3.new(5.5, 6.5, 6),
	limb = "Left Arm",
}
return table.freeze(SPRINT)
