--!strict
local wepType = require(game.ServerStorage.ROWA.Weps.WepBase.types)
local dmgConfig = require(script.Parent.Parent.dmgConfig)

local M1: wepType.m1Cfg = {
	anims = script, n = 3, dmg = dmgConfig.m1,
	windup = 0.82, fade = 0.1, speed = 0.6, endlag = 0.1, kb = 12,
	cf = CFrame.new(0, 0, -6), sz = Vector3.new(10, 8, 10),
}
return table.freeze(M1)
