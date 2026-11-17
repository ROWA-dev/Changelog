--!strict
local wepType = require(game.ServerStorage.ROWA.Weps.WepBase.types)
local dmgConfig = require(script.Parent.Parent.dmgConfig)

local SPRINT: wepType.lungeCfg = {
	anim = script.Thrust, dmg = dmgConfig.m1,
	windup = 0.5, force = 10, forceT = 0.5, speed = 1.08,
	cf = CFrame.new(0, 0, -5), sz = Vector3.new(6, 5, 7),
	limb = "Left Arm",
	atkCB = function(this, atk)
		atk.knockback = this:knockback(atk.myEntity.HRootPart.CFrame.LookVector*12, 0.2)
	end,
}
return table.freeze(SPRINT)
