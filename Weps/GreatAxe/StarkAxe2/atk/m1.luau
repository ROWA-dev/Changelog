--!strict
local wepType = require(game.ServerStorage.ROWA.Weps.WepBase.types)
local dmgConfig = require(script.Parent.Parent.dmgConfig)
-- same telegraph and flourish fx as Oblitar; own anims, own rows, own box offset
local oblitar: any = require(script.Parent.Parent.Parent.Oblitar.attack.m1)

local M1: wepType.m1Cfg = {
	anims = script, n = 4, dmg = dmgConfig.m1,
	windup = 0.52, fade = 0.1, endlag = 0.08,
	cf = CFrame.new(0, 0, -3.5), sz = Vector3.new(6, 6.5, 6),
	indicator = oblitar.indicator,
	flourish = table.freeze({
		anim = script.swing4, speed = 1, windup = 0.42,
		cf = CFrame.new(0, 0, -3), sz = Vector3.new(5, 5, 5.5),
		dmg = dmgConfig.punch, leftLeg = true, fx = oblitar.flourish.fx,
	}),
}
return table.freeze(M1)
