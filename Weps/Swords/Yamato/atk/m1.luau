--!strict
local wepType = require(game.ServerStorage.ROWA.Weps.WepBase.types)
local dmgConfig = require(script.Parent.Parent.dmgConfig)

local FORK = 0.08 -- pause before the 3rd swing that takes the branch
local UP = Vector3.yAxis
local HB_OFF, HB_SZ = CFrame.new(0,0,-3), Vector3.new(5.5,5.5,5.5)

-- ground swings 1-2 strike sheathed
local function indicator(this:any, swing:number)
	this:indicateAtk()
	this:sheathed(not this._air and swing <= 2)
end

local GROUND: wepType.m1Cfg = table.freeze({
	anims = script, n = 4, dmg = dmgConfig.m1,
	windup = 0.4, fade = 0.1, speed = 0.8,
	cf = HB_OFF, sz = HB_SZ, indicator = indicator,
})
local AIR: wepType.m1Cfg = table.freeze({
	anims = script.air, n = 3, dmg = dmgConfig.airM1,
	windup = 0.4, fade = 0.1, speed = 0.8,
	cf = HB_OFF, sz = HB_SZ, indicator = indicator,
})
local UPPER: wepType.m1Cfg = table.freeze({
	anims = table.freeze({swing3 = script.upperSlash}), n = 4, dmg = dmgConfig.upperSlash,
	windup = 0.56, fade = 0.1, speed = 0.8, endlag = 0.2,
	cf = HB_OFF, sz = HB_SZ, indicator = indicator,
	atkCB = function(this, atk)
		atk.knockback = this:knockback(this._humObj.HurtBox.CFrame.LookVector*14.4 + UP*6.4, 0.3)
	end,
})

local function upperSlash(this:any): wepType.atkResult
	this.lastAttacked = tick() -- stops the helper resetting the string
	local hit = this.basicAtks.m1(this, UPPER)
	if this.m1cycle == 3 then this.m1cycle = 0 end
	return hit
end

local function spin(this:any): wepType.atkResult
	local hurtbox = this._humObj.HurtBox
	this.m1cycle = 0
	this:PlayAnim(script.spin, 0.08, 1, 1)
	this:indicateAtk()
	this:sheathed(false)
	local hitLanded = false
	for i = 1, 5 do
		if not this:windup(0.2) then
			this:stopLastAnim()
			return hitLanded
		end
		local look = hurtbox.CFrame.LookVector
		local hitbox, hits = this:hitbox(HB_OFF, HB_SZ)
		for _, enemy in hits do
			local atk = this:makeAtk(if i < 5 then dmgConfig.spin else dmgConfig.slam, enemy, look)
			atk.hitbox = hitbox
			if i == 5 then atk.knockback = this:knockback(look*5.3 - UP*16, 0.1, false, -1) end
			this:executeAttack(atk)
			if atk:isHit() then hitLanded = true end
		end
	end
	this:endLag(0.2)
	return hitLanded
end

return function(this:any): wepType.atkResult
	local humObj = this._humObj
	local air = humObj.floating.Value > 0
	if air ~= this._air then
		this._air = air
		this.m1cycle = 0
	end

	local gap = tick() - humObj.attackAt
	if this.m1cycle == 2 and gap > FORK and gap < 1 then
		return if air then spin(this) else upperSlash(this)
	end

	return this.basicAtks.m1(this, if air then AIR else GROUND)
end
