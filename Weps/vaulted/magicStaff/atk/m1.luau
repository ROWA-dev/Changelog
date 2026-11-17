--!strict
local wepType = require(game.ServerStorage.ROWA.Weps.WepBase.types)
local dmgConfig = require(script.Parent.Parent.dmgConfig)

local M1: wepType.m1Cfg = {
	anims = script, n = 4, dmg = dmgConfig.m1,
	windup = 0.46, fade = 0.1, endlag = 0.08,
	cf = CFrame.new(0, 0, -3), sz = Vector3.new(6, 6, 6),
	flourish = table.freeze({
		anim = script.swing4, speed = 0.9, windup = 0.42,
		cf = CFrame.new(0, 0, -3), sz = Vector3.new(6.5, 6.5, 6.5),
		dmg = dmgConfig.punch,
	}),
}
return table.freeze(M1)
