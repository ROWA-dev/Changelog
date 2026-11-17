--!strict
local wepType = require(game.ServerStorage.ROWA.Weps.WepBase.types)
local dmgConfig = require(script.Parent.Parent.dmgConfig)

local M1: wepType.m1Cfg = {
	anims = script, n = 4, dmg = dmgConfig.m1,
	windup = 0.42, fade = 0.1, speed = 1,
	cf = CFrame.new(0, 0, -3), sz = Vector3.new(5.5, 5.5, 5.5),
}
return table.freeze(M1)
