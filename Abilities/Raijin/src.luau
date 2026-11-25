--!strict
-- Raijin: hold to pour blue lightning into whoever you face, boring through any wall in the way. A tap still streams MIN_HOLD; the drain grows the longer you hold, so only free mana holds forever.
local baseClass = require(script.Parent.AbilityBase)
export type myself = baseClass.myself
type humObj = baseClass.humObj

local module = {
	Name = "Raijin",
	manaUse = 15,
}
module.__tostring = baseClass.__tostring
module.__index = module
setmetatable(module, { __index = baseClass })

function module.new(humObj: humObj): myself
	return setmetatable(baseClass.new(humObj), module) :: any
end

local dmgUtils  = require(game.ServerScriptService.Utils.DmgUtils)
local Targeting = require(game.ServerStorage.ROWA.Modules.Targeting)
local fireVFX   = require(game.ServerStorage.ROWA.Modules.fireVFX)
local Destruction = require(game.ServerStorage.ROWA.Destruction_Stable.Destruction)

local WALLS = require(game.ReplicatedStorage.Modules.aimPoint).params -- what stops the beam is what it digs: the world, never bodies or fx

-- IceBeam's tick: a 0.1 stun refreshed every tick, and a parried zap doesn't stop the stream. Posture leaks ~19/s, so a held block breaks in ~4s.
local ZAP = {
	weight   = dmgUtils.weighEnum.Light,
	type     = dmgUtils.dmgFlags.lightning,
	dmg      = 4,
	stun     = 0.1,
	posMult  = 0.5,
	parryH   = 0.1,
	stunMeOnParried = 0,
}

local CD_ID = "raijin"
local WINDUP, TICK, MIN_HOLD, CD = 0.5, 0.1, 0.6, 20
local RANGE, KB, SHOCK_T = 120, 4, 1.5 -- RANGE = the client's REACH (VFXQuiver/raijin)
local DRAIN_MIN, DRAIN_MAX, RAMP = 0.5, 2.5, 4 -- mana a tick, eased up over RAMP seconds held: ~5s from full
local DIG, DIG_T = 5, 0.3 -- radius bored out where a wall stops the beam (minSz 4 keeps it cheap), at most once per DIG_T s
local SLOW = -9 -- not a root: a rooted R6 can't turn, and turning is the aim (Cero)
local LEASE, RENEW = 3, 2 -- client fx ceiling, re-sent before it lapses
local BEAM_AT, HOLD_AT = 0.83, 1.1 -- IceBeam's anim: arm up at 0.83, held out from 1.07 to its 3s end

local function zap(this: myself, target: any, dir: Vector3)
	local humObj = this._humObj
	local attack = this:makeAtk(ZAP, target, dir)
	attack.knockback = this:knockback(dir * KB, 0.1, false, -1)
	this:executeAttack(attack)
	if attack:isHit() then
		attack.enemyEntity.statusEffects:apply(humObj.statusEffects.Shock, SHOCK_T, 1, humObj)
	end
end

local function useFunc(this: myself)
	if this:canTriggerCD(CD_ID) ~= true then return end

	local humObj = this._humObj
	local hurtbox = humObj.HurtBox
	local char = humObj.Model
	local anim = this:PlayAnim(script.Anim, 0, 1, BEAM_AT / WINDUP)
	humObj.walkSpeed:SetMod(CD_ID, SLOW)
	fireVFX("raijin", char, LEASE, nil, this:scaledTime(WINDUP))
	local sent: BasePart?, sentAt = nil, tick()

	if this:feintWait(WINDUP) then
		if anim then anim:Stop(0.1) end
		humObj.walkSpeed:RemoveMod(CD_ID)
		fireVFX("raijin", char, 0)
		return
	end

	this:useMana()
	this:triggerCD(CD_ID, CD)

	local target: any = nil
	local start, digAt = tick(), 0
	repeat
		local held = tick() - start
		local cost = this:manaCost(math.lerp(DRAIN_MIN, DRAIN_MAX, math.min(held / RAMP, 1)))
		local mana = humObj:manaNow()
		if mana < cost or humObj.isDead or humObj:isKnocked() then break end
		humObj:setMana(mana - cost)

		if anim and anim.TimePosition >= HOLD_AT then anim:AdjustSpeed(0) end

		-- the lock holds while they stay in the cone, so two targets don't flicker
		local pos, look = hurtbox.Position, hurtbox.CFrame.LookVector
		if target == nil or not Targeting.holds(pos, look, humObj, target, RANGE, Targeting.TIGHT.maxAngle :: number) then
			target = Targeting.nearestInDirection(pos, look, humObj, RANGE, Targeting.TIGHT)
		end
		local aim = target and target.HRootPart
		if aim ~= sent or tick() - sentAt > RENEW then
			sent, sentAt = aim, tick()
			fireVFX("raijin", char, LEASE, aim)
		end
		local wall = workspace:Raycast(pos, if aim then aim.Position - pos else look * RANGE, WALLS)
		if wall then -- no zap through it; the hole opens the line
			if tick() >= digAt then
				digAt = tick() + DIG_T
				Destruction.Sphere(nil, wall.Position, DIG, 4, wall.Normal * 50)
			end
		elseif aim then
			task.spawn(zap, this, target, (aim.Position - pos).Unit)
		end

		task.wait(TICK)
	until (held >= MIN_HOLD and (humObj :: any)._abilityHeld == false) or this:channelBreak()

	fireVFX("raijin", char, 0)
	humObj.walkSpeed:RemoveMod(CD_ID)
	this:triggerCD(CD_ID, CD) -- again from the release, so a long hold doesn't spend the cooldown
	if anim then anim:Stop(0.2) end
	--this:endLag(0.3)
end

function module.use(self: myself)
	return baseClass.use(self, useFunc)
end

return table.freeze(module)
