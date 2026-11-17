--!strict
local wepType = require(game.ServerStorage.ROWA.Weps.WepBase.types)
local dmgConfig = require(script.Parent.Parent.dmgConfig)
local fists = require(script.Parent.Parent.Parent)

local M1: wepType.m1Cfg = {
	anims = script, n = 5, dmg = dmgConfig.m1,
	windup = 0.4, speed = 0.95,
	cf = CFrame.new(0, 0, -2), sz = Vector3.new(5, 6, 5),
	indicator = fists.punchIndicator({ "Right Arm", "Left Arm", "Right Arm", "Right Arm", "Right Leg" }),
}
return table.freeze(M1)
