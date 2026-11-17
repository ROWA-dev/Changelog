--!strict
local wepType = require(game.ServerStorage.ROWA.Weps.WepBase.types)
local dmgConfig = require(script.Parent.Parent.dmgConfig)

local SPRINT: wepType.lungeCfg = {
	anim = script.sprintAtk, dmg = dmgConfig.m1,
	windup = 0.44, force = 12, forceT = 0.4,
	cf = CFrame.new(0, 0, -4.5), sz = Vector3.new(5, 5, 6),
	indicator = (require(script.Parent.arial) :: any).indicator,
}
return table.freeze(SPRINT)
