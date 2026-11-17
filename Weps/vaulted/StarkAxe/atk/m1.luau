--!strict
local wepType = require(game.ServerStorage.ROWA.Weps.WepBase.types)
local dmgConfig = require(script.Parent.Parent.dmgConfig)

local M1: wepType.m1Cfg = {
	anims = script, n = 3, dmg = dmgConfig.m1,
	windup = 0.5, fade = 0.1, speed = 1.02, endlag = 0.08,
	cf = CFrame.new(0, 0, -3.5), sz = Vector3.new(6.5, 6, 6.5),
	flourish = table.freeze({
		anim = script.swing3, speed = 1.1, windup = 0.46,
		cf = CFrame.new(0, 0, -2), sz = Vector3.new(5.5, 6, 5.5),
		dmg = dmgConfig.kick, leftLeg = true,
	}),
}
return table.freeze(M1)
