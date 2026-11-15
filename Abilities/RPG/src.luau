--!strict
-- RPG - shoulder a launcher, fire one homing rocket. Joke ultimate.
-- the parry REDIRECT is the point: a rocket parried on time re-acquires someone else instead of exploding.
local baseClass = require(script.Parent.AbilityBase)
export type myself = baseClass.myself
type humObj = baseClass.humObj

local module = {
	Name = "RPG"
}
module.__tostring = baseClass.__tostring
module.__index = module
setmetatable(module, { __index = baseClass })

function module.new(humObj:humObj):myself
	return setmetatable(baseClass.new(humObj), module) :: any
end

local dmgUtils   = require(game.ServerScriptService.Utils.DmgUtils)
local Projectile = require(game.ServerStorage.ROWA.Class.Projectile)
local Targeting  = require(game.ServerStorage.ROWA.Modules.Targeting)
local Destruction = require(game.ServerStorage.ROWA.Destruction_Stable.Destruction)
local fireVFX    = require(game.ServerStorage.ROWA.Modules.fireVFX)
local hitSfx     = require(game.ServerStorage.ROWA.Modules.hitSfx)

-- the payload.
local ROCKET = {
	weight   = dmgUtils.weighEnum.Heavy,
	type     = dmgUtils.dmgFlags.magic,
	dmg      = 26,
	stun     = 1.6,
	posMult  = 1,
	-- a homing rocket with no travel counterplay is not a fun ranged option; the parry redirect is one out, dodgeH is a second.
	dodgeH   = 0.15,
	parryH   = 0.1,
	onHit    = function(attack)
		hitSfx(attack.enemyEntity.HRootPart, "HardPunchHit", "grab")
	end,
}

-- the stick-in: PROXIMITY's easy parry (the redirect window), plus a bite and a thud so landing it reads
local CONTACT = table.clone(Projectile.PROXIMITY) :: any
CONTACT.dmg = 5
-- 200 posture: a guard it sticks in breaks (max 80), even halved by a feint. Vise's throw does the same.
CONTACT.posMult = 40
CONTACT.onHit = function(attack)
	hitSfx(attack.enemyEntity.HRootPart, "HeavyHit")
end
table.freeze(CONTACT)

local BLAST_RADIUS = 12
-- !! == rocketProj's FUSE: how long a stuck rocket rides its victim before it goes off.
local FUSE = 1
-- !! tied to maxDistance so the two cannot drift: never acquire what it cannot reach.
local TARGET_RANGE = 1200
-- 0.4 rad (~23 deg), much tighter than the soft cone: score = angle * (dist/10), so a far target must be almost perfectly centred to beat a near one.
local ROCKET_CONE = table.freeze({ distWeight = 10, maxAngle = 0.4 })

-- the AoE the rocket leaves behind. Runs on the projectile's owner.
local function detonate(proj: any, pos: Vector3, _hitWorld: boolean)
	local action = proj.action
	if action == nil or action._humObj == nil then return end

	-- stuck: it rides the limb through the shove; a limb gone mid-fuse blows where it stuck
	local at = proj.stuckIn
	if at then
		local rel = at.CFrame:PointToObjectSpace(pos)
		task.wait(FUSE)
		if action._humObj == nil then return end
		if at.Parent then pos = at.CFrame:PointToWorldSpace(rel) end
	end

	fireVFX("rocketBoom", pos)
	-- r8 is the inscribed sphere of the 16^3 cut; velo is studs/SECOND, since proj.dir is only a unit heading
	Destruction.Sphere(nil, pos + Vector3.new(0,4,0), 8, 4, proj.dir * 90)

	local _, hits = action:hitbox(
		CFrame.new(pos), Vector3.one * (BLAST_RADIUS * 2), nil, true)

	table.insert(hits, action._humObj) -- so you can hit yourself

	for _, enemy in pairs(hits) do
		local eroot = enemy.HRootPart
		if eroot == nil then continue end
		-- the query is an OBB, the blast is a SPHERE. Reject the corners.
		local offset = eroot.Position - pos
		if offset.Magnitude > BLAST_RADIUS then continue end

		-- the one it is stuck on is thrown on along the flight, not out from a limb
		local dir = if offset.Magnitude > 0 and not (at and at.Parent == eroot.Parent) then offset.Unit else proj.dir
		local attack = action:makeAtk(ROCKET, enemy, dir)
		attack.knockback = action:knockback(dir * 18 + Vector3.new(0, 8, 0), 0.1, false, -1)
		action:executeAttack(attack)

		if attack:isHit() then
			enemy.ragdoll:ragdoll(60, true, dir * 10)
		end
	end
end

local ROCKET_CFG = table.freeze({
	speed       = 200,
	-- == TARGET_RANGE on purpose: never acquire what it cannot reach, and never fly past what it was allowed to acquire.
	maxDistance = TARGET_RANGE,
	-- cut hard: a rocket still circling half a minute later is a bug report waiting to happen.
	lifetime    = 10,
	size        = Vector3.new(4, 4, 12),
	-- a RATE, not a per-frame nudge, so it flies the same at 30 and 144fps.
	steer       = 3.75,
	dmgTbl      = CONTACT,
	-- the stuck shove: ~18 studs eased to a stop, clear of the blast. force*5 stays under knockBreakStuff's 60, so it never smashes walls.
	knockbackForce = 16,
	knockbackTime  = 0.7,
	knockbackDecay = 0.7,
	fxId        = "rocketProj",

	onHit = function(proj, attack)
		local eroot = attack.enemyEntity.HRootPart
		-- THE PARRY REDIRECT: the rocket bounces off the parrier's facing and hunts whoever THEY were looking at.
		if attack:isParried() then
			if eroot == nil then return end
			-- parryDir blends the heading with the parrier's facing and handles the head-on case, where a raw blend would collapse and fire it at the sky.
			local look = eroot.CFrame.LookVector
			local newDir = proj:parryDir(look)
			-- !! the SEARCH uses the raw facing, not the blended heading: the blend carries a lift, so searching along it aims the cone at the sky.
			local newTarget = Targeting.nearestInDirection(
				eroot.Position, look, attack.enemyEntity, TARGET_RANGE, ROCKET_CONE)
			fireVFX("rocketDeflect", proj.pos, newDir)
			-- !! the fourth argument is not cosmetic: HitboxQuery ignores the projectile's owner, so a rocket that re-acquires the original caster flies home and passes through them.
			proj:deflect(newDir, newTarget, 0.15, attack.enemyEntity)
			return
		end

		-- a body or a guard takes it: it sticks and goes off FUSE later, so point-blank no longer blows up its caster
		if (attack:isHit() or attack:isBlocked()) and eroot then
			proj:stickIn(attack.enemyEntity, eroot)
			return
		end

		-- anything else it touches sets it off
		proj:kill()
	end,

	onExpire = detonate,
})

local function useFunc(this:myself)
	local cooldownID = "rpg"
	if this:canTriggerCD(cooldownID) ~= true then return end

	local humObj  = this._humObj
	local hurtbox = humObj.HurtBox
	local char: any = hurtbox.Parent
	local anim = this:PlayAnim(script.Punch, 0, 1, 1)

	local rightArm = char:FindFirstChild("Right Arm")
	fireVFX("rpgLauncher", rightArm, 4.8) -- held ~4s after the shot

	if this:feintWait(0.72) then
		if anim then anim:Stop() end
		fireVFX("rpgLauncher", rightArm, 0) -- bin this caster's launcher early
		return
	end

	this:useMana()
	this:triggerCD(cooldownID, 14, true)

	local target = Targeting.nearestInDirection(
		hurtbox.Position, hurtbox.CFrame.LookVector, humObj, TARGET_RANGE,
		ROCKET_CONE)

	-- the config is frozen and shared, so the per-cast target goes on a clone.
	local cfg = table.clone(ROCKET_CFG)
	cfg.target = target

	this:projectile(table.freeze(cfg), hurtbox.CFrame * CFrame.new(1, 1, -3))

	this:endLag(0.2)
end

function module.use(self:myself)
	return baseClass.use(self, useFunc)
end

return table.freeze(module)
