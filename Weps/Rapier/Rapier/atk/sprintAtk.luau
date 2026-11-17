--!strict
local wepType = require(game.ServerStorage.ROWA.Weps.WepBase.types)
local dmgConfig = require(script.Parent.Parent.dmgConfig)

local SPRINT: wepType.lungeCfg = {
	anim = script.sprintAtk, dmg = dmgConfig.m1,
	windup = 0.42, force = 12, forceT = 0.4,
	cf = CFrame.new(0, 0, -4), sz = Vector3.new(5, 5, 5),
	limb = "Left Arm",
}
return table.freeze(SPRINT)
