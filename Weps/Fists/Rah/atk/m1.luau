--!strict
local wepType = require(game.ServerStorage.ROWA.Weps.WepBase.types)
local dmgConfig = require(script.Parent.Parent.dmgConfig)
local fists = require(script.Parent.Parent.Parent)

local M1: wepType.m1Cfg = {
	anims = script, n = 6, dmg = dmgConfig.m1,
	windup = 0.42, fade = 0.1, speed = 0.69,
	cf = CFrame.new(0, 0, -2), sz = Vector3.new(5, 6, 5),
	indicator = fists.punchIndicator({ "Right Arm", "Left Arm", "Right Arm", "Left Arm", "Right Arm", "Right Leg" }),
}
return table.freeze(M1)
