--!strict
local wepType = require(game.ServerStorage.ROWA.Weps.WepBase.types)
local dmgConfig = require(script.Parent.Parent.dmgConfig)

local ARIAL: wepType.lungeCfg = {
	anim = script.arial, dmg = dmgConfig.punch,
	windup = 0.42, force = 10, forceT = 0.4,
	cf = CFrame.new(0, -2, -4), sz = Vector3.new(6, 6, 6),
	limb = "Right Leg",
}
return table.freeze(ARIAL)
