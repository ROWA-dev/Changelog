--!strict
-- lightning and static hits you land ignite the victim, a flat burn that lasts longer the harder the hit
local baseClass = require(script.Parent:WaitForChild("cardBase"))
local DmgUtils = require(game.ServerScriptService.Utils.DmgUtils)

export type myself = baseClass.myself

local SHOCK = DmgUtils.dmgFlags.lightning + DmgUtils.dmgFlags.static
local BURN_DMG, SECS_PER_DMG, MIN_SECS = 3, 0.25, 3 -- 16 dmg, the lightest lightning move, burns 4s

local module = {}
module.__index = module
setmetatable(module, { __index = baseClass })

function module.new(humObj):myself
	local self:myself = setmetatable(baseClass.new(humObj), module) :: any

	self:addConnection(humObj.onAttack:Connect(function(attack: any)
		if not (attack:isHit() and attack:hasDmgFlag(SHOCK)) then return end
		local effects, burn = attack.enemyEntity.statusEffects, humObj.statusEffects.Burn
		if effects:get(burn) then return end -- no stacking, so multi-hits can't snowball it
		effects:apply(burn, math.max(attack.dmgTbl.dmg * SECS_PER_DMG, MIN_SECS), BURN_DMG, humObj)
	end))

	return self
end

return table.freeze(module)
