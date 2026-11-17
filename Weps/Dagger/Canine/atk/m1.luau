--!strict
local wepType = require(game.ServerStorage.ROWA.Weps.WepBase.types)
local dmgConfig = require(script.Parent.Parent.dmgConfig)

local M1: wepType.m1Cfg = {
	anims = script, n = 5, dmg = dmgConfig.m1,
	windup = 0.4, fade = 0.05, speed = 0.95,
	cf = CFrame.new(0, 0, -2), sz = Vector3.new(6, 6, 6),
	flourish = table.freeze({
		anim = script.swing5, speed = 0.95, windup = 0.38,
		cf = CFrame.new(0, 0, -2), sz = Vector3.new(5.5, 6, 5.5),
		dmg = dmgConfig.punch,
	}),
}
return table.freeze(M1)
