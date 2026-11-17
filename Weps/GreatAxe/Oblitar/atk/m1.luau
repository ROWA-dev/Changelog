--!strict
local wepType = require(game.ServerStorage.ROWA.Weps.WepBase.types)
local dmgConfig = require(script.Parent.Parent.dmgConfig)

local function indicator(this:any)
	this:indicateAtk()
	local hold = this._model and this._model:FindFirstChild("Hold")
	if hold == nil then return end

	local sharp = this._model:FindFirstChild("sharp", true)
	if sharp and sharp:IsA("ParticleEmitter") then sharp:Emit(1) end

	task.delay(this:scaledTime(0.3), function()
		if this._humObj == nil or this._humObj:inStun() then return end
		local swing = hold:FindFirstChild("Swing1")
		if swing and swing:IsA("Sound") then
			swing.Pitch = 0.7
			swing.TimePosition = 0.2
			swing:Play()
		end
		local after = hold:FindFirstChild("afterswing")
		if after and after:IsA("Sound") then after:Play() end
	end)
end

local function flourishFx(this:any)
	local hold = this._model and this._model:FindFirstChild("Hold")
	local woosh = hold and hold:FindFirstChild("arrowwoosh")
	if woosh and woosh:IsA("Sound") then
		woosh.TimePosition = 0.2
		woosh:Play()
	end
	local sharp = this._model and this._model:FindFirstChild("sharp", true)
	if sharp and sharp:IsA("ParticleEmitter") then sharp:Emit(1) end
end

local M1: wepType.m1Cfg = {
	anims = script, n = 4, dmg = dmgConfig.m1,
	windup = 0.52, fade = 0.1, endlag = 0.08,
	cf = CFrame.new(0, 0, -3), sz = Vector3.new(6, 6.5, 6),
	indicator = indicator,
	flourish = table.freeze({
		anim = script.swing4, speed = 1, windup = 0.42,
		cf = CFrame.new(0, 0, -3), sz = Vector3.new(5, 5, 5.5),
		dmg = dmgConfig.punch, leftLeg = true, fx = flourishFx,
	}),
}
return table.freeze(M1)
