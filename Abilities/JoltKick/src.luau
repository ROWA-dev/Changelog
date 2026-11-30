--!strict
--- JoltKick - a charged lightning roundhouse. If the first kick connects it
--- chains into a second animation and a second jolt on the SAME victim, with
--- the caster dragged along behind them.
local baseClass = require(script.Parent.AbilityBase)
export type myself = baseClass.myself
type humObj = baseClass.humObj

local module = {
	Name = "JoltKick"
}
module.__tostring = baseClass.__tostring
module.__index = module
setmetatable(module, { __index = baseClass })

function module.new(humObj:humObj):myself
	return setmetatable(baseClass.new(humObj), module) :: any
end

local dmgUtils = require(game.ServerScriptService.Utils.DmgUtils)
local dmgFlag  = dmgUtils.dmgFlags
local fireVFX  = require(game.ServerStorage.ROWA.Modules.fireVFX)
local hitSfx   = require(game.ServerStorage.ROWA.Modules.hitSfx)
local pinTo    = require(game.ServerStorage.ROWA.Modules.pinTo)

local JOLT = {
	weight   = dmgUtils.weighEnum.Heavy,
	type     = bit32.bor(dmgFlag.blunt, dmgFlag.magic, dmgFlag.static),
	dmg      = 16,
	stun     = 0.9,
	posMult  = 2,
	parryH   = -0.04,
	onHit    = function(attack)
		hitSfx(attack.enemyEntity.HRootPart, "HitSound", "JoltH")
	end,
}

-- resp 40 drifted, 120+ too hard; no `axes`, its 10M force yanks.
local HOME = table.freeze({ responsiveness = 80, maxTime = 1.2 })

--- the JoltFx burst, fired twice (once per kick).
local function joltBurst(root: BasePart)
	local stpos = root.Position + Vector3.new(0, -1, 0)
	fireVFX("joltfx",
		CFrame.new(stpos + root.CFrame.LookVector * 6.5,
		           stpos + root.CFrame.LookVector * 10))
end

--[[ the caster is pinned to the victim for the whole 0.6s follow-up so the
	second kick cannot whiff. Modules/pinTo has a guaranteed destructor -- a
	stranded AlignPosition drags the player around permanently and there is no
	error to notice. ]]

local function useFunc(this:myself)
	local cooldownID = "joltKick"
	if this:canTriggerCD(cooldownID) ~= true then return end

	local humObj  = this._humObj
	local hurtbox = humObj.HurtBox
	local char: any = hurtbox.Parent
	local anim = this:PlayAnim(script.Anim, 0, 1, 1)

	local rightLeg = char:FindFirstChild("Right Leg")
	if rightLeg then fireVFX("joltCharge", rightLeg) end

	if this:feintWait(0.62) then
		if anim then anim:Stop() end
		return
	end

	this:useMana()
	this:triggerCD(cooldownID, 8, true)

	joltBurst(hurtbox)

	local _, hits = this:hitbox(CFrame.new(0, 0, -4), Vector3.new(6,6, 7))

	local connected = nil
	for _, enemy in pairs(hits) do
		local attack = this:makeAtk(JOLT, enemy, hurtbox.CFrame.LookVector)
		attack.knockback = this:knockback(attack.atkDir * 14, 0.2, false, -1)
		this:executeAttack(attack)
		if attack:isHit() or attack:isBlocked() then
			connected = enemy
		end
		-- a blocked first kick locks their m1 and dash through the 0.6 beat, so they can't escape the follow-up.
		if attack:isBlocked() then
			local lock = this:scaledTime(0.6)
			enemy.canAtkThreshold = math.max(enemy.canAtkThreshold, tick() + lock)
			enemy.cooldowns:trigger("dash", lock)
		end
	end

	if connected == nil then
		this:endLag(0.2)
		return
	end

	--[[ CHECK isActive BEFORE THE SECOND BEAT. 0.6s is long enough for the
		victim to die or be destroyed, and a destroyed entity is a bare empty
		table rather than nil (GOTCHAS) -- so `connected ~= nil` is not
		enough on its own. ]]
	local eroot = connected.HRootPart
	if connected.isActive ~= true or eroot == nil then
		this:endLag(0.2)
		return
	end

	if anim then anim:Stop() end
	this:PlayAnim(script.Anim2, 0.1, 1, 1)

	-- fired on the land so the bolts read as the hit's discharge; only a connect reaches here.
	local leftLeg = char:FindFirstChild("Left Leg")
	if leftLeg then fireVFX("joltCharge", leftLeg, true) end

	--[[ !! HRootPart, NOT HurtBox. The pin is an AlignPosition and the
		HurtBox is a massless query volume -- constraining it moves nothing,
		so the caster never actually homed onto the victim and the second
		kick whiffed at range. Exact same slip as StormUp's shockspin.
		Hitboxes are HurtBox-relative; PHYSICS IS HRootPart. ]]
	local myRoot = humObj.HRootPart
	local unpin = pinTo(myRoot, function()
		if eroot.Parent == nil or myRoot.Parent == nil then return nil end
		return eroot.Position - myRoot.CFrame.LookVector * 4
	end, HOME)

	--- a plain 0.6s beat between the two kicks.
	if this:feintWait(0.6) then
		unpin()
		return
	end

	joltBurst(hurtbox)

	local parried = false
	if connected.isActive == true then
		local attack = this:makeAtk(JOLT, connected, hurtbox.CFrame.LookVector)
		attack.knockback = this:knockback(attack.atkDir * 14, 0.2, false, -1)
		this:executeAttack(attack)
		parried = attack:isParried()
	end

	unpin()

	-- bodyForce scales by 5 internally, so this is a power-40 lunge. skipped on a parry, or it launches them out of the punish.
	if not parried then this:bodyForce(Vector3.new(0, 0, -8), 0.2, true) end
	this:endLag(0.2)
end

function module.use(self:myself)
	return baseClass.use(self, useFunc)
end

return table.freeze(module)
