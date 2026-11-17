--!strict
--- Slayer arial: rowa1's DOWNSLAM. The knockback is the move: it drives the victim into the floor.
local wepType = require(game.ServerStorage.ROWA.Weps.WepBase.types)
local dmgConfig = require(script.Parent.Parent.dmgConfig)

local function indicator(this:any)
	this:indicateAtk()
	local hold = this._model and this._model:FindFirstChild("Hold")
	local s = hold and hold:FindFirstChild("heavySwung")
	if s and s:IsA("Sound") then s:Play() end
	task.delay(this:scaledTime(0.35), function()
		if this._humObj == nil or this._humObj:inStun() then return end
		local sw = hold and hold:FindFirstChild("Swing1")
		if sw and sw:IsA("Sound") then
			sw.Pitch = 1.2
			sw:Play()
		end
	end)
end

local ARIAL: wepType.lungeCfg = {
	anim = script.arial, dmg = dmgConfig.downSlam,
	windup = 0.68, -- rowa1's real waits 0.3 + 0.3, NOT its declared 0.5
	force = 12, forceT = 0.6, speed = 0.85, -- rowa1 MiniDash 30 flat; bodyForce decays
	cf = CFrame.new(0, -2, -5),
	sz = Vector3.new(9, 9, 9.5), -- +2 per axis over rowa1, see m1
	indicator = indicator,
	-- rowa1 (0,-20,0) + look*2, x0.6
	atkCB = function(this, atk)
		atk.knockback = this:knockback(Vector3.new(0, -12, 0) + this._humObj.HurtBox.CFrame.LookVector*1.2, 0.3)
	end,
}
return table.freeze(ARIAL)
