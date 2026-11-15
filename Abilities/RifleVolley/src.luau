--!strict
-- RifleVolley - a wall of rifles rises around you, lock on and fire one after another. They are the rifleVolley fx, timed by its volley.
local baseClass = require(script.Parent.AbilityBase)
export type myself = baseClass.myself
type humObj = baseClass.humObj

local module = {
	Name = "RifleVolley"
}
module.__tostring = baseClass.__tostring
module.__index = module
setmetatable(module, { __index = baseClass })

function module.new(humObj:humObj):myself
	return setmetatable(baseClass.new(humObj), module) :: any
end

local dmgUtils  = require(game.ServerScriptService.Utils.DmgUtils)
local Targeting = require(game.ServerStorage.ROWA.Modules.Targeting)
local fireVFX   = require(game.ServerStorage.ROWA.Modules.fireVFX)
local VOLLEY    = require(game.ServerStorage.ROWA.VFXQuiver.rifleVolley.volley)
local GUNS      = VOLLEY.guns

local CD = 16
--- a lock only drops to nil once they leave your front half (or range); a new target still has to be in the tight cone
local HOLD_ANGLE = math.pi / 2
local BULLET = table.freeze({
	speed       = 350,
	lifetime    = 1,
	maxDistance = 300,
	size        = Vector3.new(1.5, 1.5, 3),
	fxId        = "sgunProj",
	dmgTbl      = table.freeze({
		weight  = dmgUtils.weighEnum.Light,
		type    = dmgUtils.dmgFlags.blunt,
		dmg     = 8,
		stun    = 0.35,
		posMult = 0.5,
		stunMeOnParried = 0, -- parrying one shot at range must not stun the caster out of the rest
	}),
})

local function useFunc(this:myself)
	local cooldownID = "rifleVolley"
	if this:canTriggerCD(cooldownID) ~= true then return end

	local humObj  = this._humObj
	local root    = humObj.HRootPart
	local hurtbox = humObj.HurtBox
	local function look()
		return Targeting.nearestInDirection(
			hurtbox.Position, hurtbox.CFrame.LookVector, humObj, BULLET.maxDistance, Targeting.TIGHT)
	end
	local target  = look()
	local anim    = this:PlayAnim(script.Anim, 0.1, 1, VOLLEY.speed)
	fireVFX("rifleVolley", root, math.random(1, 2^20), target and target.HRootPart)

	-- whoever you face now; clients only hear about a change
	local function retarget()
		local t = look()
		if t == nil and Targeting.holds(
			hurtbox.Position, hurtbox.CFrame.LookVector, humObj, target, BULLET.maxDistance, HOLD_ANGLE) then return end
		if t == target then return end
		target = t
		fireVFX("rifleVolley", root, nil, t and t.HRootPart)
	end

	local function stop()
		humObj.walkSpeed:RemoveMod(cooldownID)
		if anim then anim:Stop() end
		fireVFX("rifleVolley", root, 0)
	end

	local since = 0
	humObj.walkSpeed:SetMod(cooldownID, -100)
	local cancelled = this:feintWait(GUNS[1].fire, function(dt)
		since += dt
		if since < 0.1 then return end
		since = 0
		retarget()
	end)
	if cancelled then
		stop()
		return
	end

	this:useMana()
	this:triggerCD(cooldownID, CD)

	for i, s in GUNS do
		if i > 1 then this:atkWait(s.fire - GUNS[i - 1].fire) end
		if this:channelBreak() then stop() break end
		retarget()
		local origin = root.CFrame * s.at
		local troot = target and target.HRootPart
		local aim = if troot
			then Targeting.lead(troot, origin, BULLET.speed)
			else origin + root.CFrame.LookVector
		this:projectile(BULLET, CFrame.lookAt(origin, aim))
	end

	humObj.walkSpeed:RemoveMod(cooldownID)
	this:endLag(0.1)
end

function module.use(self:myself)
	return baseClass.use(self, useFunc)
end

return table.freeze(module)
