--!strict
local wepType = require(game.ServerStorage.ROWA.Weps.WepBase.types)
local dmgConfig = require(script.Parent.Parent.dmgConfig)

local function flourish(this:any): wepType.atkResult
	this:stopLastAnim()

	local humObj   = this._humObj
	local hurtbox  = humObj.HurtBox

	local anim = script.flourish
	local track = this:PlayAnim(anim, 0, 1, 1.4)
	track.Priority = Enum.AnimationPriority.Action2

	this.m1cycle = (this.m1cycle+1)%4
	if this:flourishHook() == true then return end

	this:indicateAtk()
	if this:feintWait(0.57) then return end

	local hitboxOffset = CFrame.new(0,0,-3.5)
	local hitboxSize   = Vector3.new(5,5,5)
	local hitbox, hits = this:hitbox(hitboxOffset, hitboxSize)

	local breakOut = false
	for i = 1,10 do
		if humObj and humObj:inStun() == true then
			breakOut = true
			break
		end
		hitbox, hits = this:hitbox(hitboxOffset, hitboxSize)
		for _,enemy in pairs(hits) do
			local attack = this:makeAtk(
				dmgConfig.multiple,
				enemy,
				hurtbox.CFrame.LookVector
			)
			attack.hitbox = hitbox
			task.spawn(function()
				this:executeAttack(attack)

				if attack:isParried() then
					breakOut = true
					this:stopLastAnim()
				end
			end)
		end
		--task.wait(0.1)
		if this:feintWait(0.1) then
			track:Stop()
			return
		end
		
		if breakOut then
			break
		end
	end

	task.wait(0.1)

	local hitLanded = false

	if breakOut == false and humObj:inStun() == false then
		hitbox, hits = this:hitbox(hitboxOffset, hitboxSize)
		for _,enemy in pairs(hits) do
			local attack = this:makeAtk(
				dmgConfig.flourish,
				enemy,
				hurtbox.CFrame.LookVector
			)
			attack.hitbox = hitbox
			attack.knockback = this:flourishKb(enemy)

			this:executeAttack(attack)

			if attack:isParried() then
				this:stopLastAnim()
			elseif attack:isHit() then
				hitLanded = true
			end
		end
	elseif track then
		track:Stop()
	end

	this.m1last = tick() + 0.6
	if hitLanded == false then
		task.wait(0.2)
	end
	return hitLanded
end

local M1: wepType.m1Cfg = {
	anims = script, n = 4, dmg = dmgConfig.m1,
	windup = 0.44, fade = 0.1, speed = 1.15,
	cf = CFrame.new(0, 0, -2.5), sz = Vector3.new(6, 6, 6),
	flourish = flourish,
}
return table.freeze(M1)
