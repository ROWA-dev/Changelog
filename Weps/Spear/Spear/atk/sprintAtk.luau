--!strict
local wepType = require(game.ServerStorage.ROWA.Weps.WepBase.types)
local dmgConfig = require(script.Parent.Parent.dmgConfig)

local SPRINT: wepType.lungeCfg = {
	anim = script.sprintAtk, dmg = dmgConfig.m1,
	windup = 0.48, force = 12, forceT = 0.4, speed = 1.05,
	cf = CFrame.new(0, 0, -5), sz = Vector3.new(5, 5, 6),
}
return table.freeze(SPRINT)
