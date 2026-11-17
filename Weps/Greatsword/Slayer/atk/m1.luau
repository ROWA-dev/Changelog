--!strict
--- Slayer m1: three links on the `slM1` row; link 3 is the flourish (same row + knockback).
local wepType = require(game.ServerStorage.ROWA.Weps.WepBase.types)
local dmgConfig = require(script.Parent.Parent.dmgConfig)

-- rowa1 detunes Hold.Swing1 per link (0.9, 1.0, 0.8) partway through the windup: the chain's audio identity.
local PITCH = { 0.9, 1.0, 0.8 }

local function indicator(this:any, swing:number)
	this:indicateAtk()
	local hold = this._model and this._model:FindFirstChild("Hold")
	if hold == nil then return end
	task.delay(this:scaledTime(0.2), function()
		if this._humObj == nil or this._humObj:inStun() then return end
		local s = hold:FindFirstChild("Swing1")
		if s and s:IsA("Sound") then
			s.Pitch = PITCH[swing] or 1
			s:Play()
		end
	end)
end

local M1: wepType.m1Cfg = {
	anims = script, n = 3, dmg = dmgConfig.m1,
	windup = 0.58, fade = 0.1, speed = 0.86,
	-- kb on every link, not just the flourish: a literal rowa1 read gives links 1-2 none and the chain hit air. 6 nudges, the flourish sends.
	kb = 6,
	cf = CFrame.new(0, 0, -3.5),
	-- +2 per axis over rowa1 (6.5,7,6.5): rowa2's 4x7x4 hurtbox is smaller than rowa1's arms-out R6 limbs. Every box in this weapon does this.
	sz = Vector3.new(8.5, 9, 8.5),
	indicator = indicator,
}
return table.freeze(M1)
