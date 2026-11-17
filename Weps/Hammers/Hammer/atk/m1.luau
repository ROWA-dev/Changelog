--!strict
local wepType = require(game.ServerStorage.ROWA.Weps.WepBase.types)
local dmgConfig = require(script.Parent.Parent.dmgConfig)

local M1: wepType.m1Cfg = {
	anims = script, n = 3, dmg = dmgConfig.m1,
	windup = 0.54, fade = 0.1, speed = 0.9, endlag = 0.1, kb = 6,
	cf = CFrame.new(0, 0, -3.5), sz = Vector3.new(7, 6, 7),
}
return table.freeze(M1)
