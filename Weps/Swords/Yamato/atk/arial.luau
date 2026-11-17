--!strict
local wepType = require(game.ServerStorage.ROWA.Weps.WepBase.types)
local dmgConfig = require(script.Parent.Parent.dmgConfig)

local ARIAL: wepType.lungeCfg = {
	anim = script.arial, dmg = dmgConfig.m1,
	windup = 0.42, force = 10, forceT = 0.4, speed = 1.2,
	cf = CFrame.new(0, -2, -5), sz = Vector3.new(6, 6, 7),
	-- strikes unsheathed; sprintAtk reuses this
	indicator = function(this)
		this:indicateAtk()
		this:sheathed(false)
	end,
}
return table.freeze(ARIAL)
