--!strict
local wepType = require(game.ServerStorage.ROWA.Weps.WepBase.types)
local dmgConfig = require(script.Parent.Parent.dmgConfig)

local ARIAL: wepType.lungeCfg = {
	anim = script.arial, dmg = dmgConfig.m1,
	windup = 0.52, -- never faster than the m1 (BALANCING.md)
	force = 10, forceT = 0.4, speed = 0.81,
	cf = CFrame.new(0, -2, -5), sz = Vector3.new(6.5, 6.5, 7),
}
return table.freeze(ARIAL)
