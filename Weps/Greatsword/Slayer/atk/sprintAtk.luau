--!strict
--- Slayer sprint: rowa1's THRUST on the m1 row, a repositioning poke. Its knockback is what makes it a disengage.
local wepType = require(game.ServerStorage.ROWA.Weps.WepBase.types)
local dmgConfig = require(script.Parent.Parent.dmgConfig)

local function indicator(this:any)
	this._humObj.limbTrails:indicate("Left Arm")
	local hold = this._model and this._model:FindFirstChild("Hold")
	task.delay(this:scaledTime(0.42), function()
		if this._humObj == nil or this._humObj:inStun() then return end
		local s = hold and hold:FindFirstChild("Swing1")
		if s and s:IsA("Sound") then
			s.Pitch = 1.1
			s:Play()
		end
	end)
end

local SPRINT: wepType.lungeCfg = {
	anim = script.sprintAtk, dmg = dmgConfig.m1,
	windup = 0.58, -- never faster than the m1 (BALANCING.md)
	force = 10, forceT = 0.5, speed = 0.78, -- 10, not rowa1's 26/5: its MiniDash holds flat, bodyForce decays
	cf = CFrame.new(0, 0, -4.5),
	sz = Vector3.new(7.5, 9, 8.5), -- +2 per axis over rowa1, see m1
	indicator = indicator,
	-- rowa1 look*30, x0.6
	atkCB = function(this, atk)
		atk.knockback = this:knockback(this._humObj.HurtBox.CFrame.LookVector*18, 0.3)
	end,
}
return table.freeze(SPRINT)
