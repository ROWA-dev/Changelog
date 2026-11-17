--!strict
-- Settings > Rating. The fight history behind the number (novelCombatReview/README.md): each result, what it's worth now, why it counted less.
-- PULL like Slot: asks once per open (plrObj:requestRatingInfo -> S2C.RatingInfo = the raw history); rating.breakdown runs here.
local Players = game:GetService("Players")
local clientData = require(game.ReplicatedFirst:WaitForChild("ClientData"))
local rating = require(game.ReplicatedStorage.Modules.rating)
local plrObj = clientData.plrObj

local frame = script.Parent
local pageList = require(frame.Parent.Parent:WaitForChild("pageList"))
local page = pageList.new(frame:WaitForChild("ScrollingFrame"), script:WaitForChild("row"), script:WaitForChild("header"))

-- the bright green was 1:1 with the gray panel; these sit ~1.9:1, matched brightness
local WIN, LOSS, MUTED = "#0e6e31", "#b02a2a", "#4f4b49"
local FULL = 0.95 -- a factor under this gets a tag
local isOpen = false

-- uid -> name for the session; one lookup per uid however many rows wait on it
local names: { [number]: string } = {}
local waiting: { [number]: { (string) -> () } } = {}
local function withName(uid: number, cb: (string) -> ())
	if uid == 0 then return cb("?") end
	local n = names[uid]
	if n then return cb(n) end
	local w = waiting[uid]
	if w then
		table.insert(w, cb)
		return
	end
	waiting[uid] = { cb }
	task.spawn(function()
		local ok, got = pcall(Players.GetNameFromUserIdAsync, Players, uid)
		names[uid] = if ok and got then got else tostring(uid)
		for _, f in waiting[uid] do f(names[uid]) end
		waiting[uid] = nil
	end)
end

local function color(hex: string, text: string): string
	return `<font color="{hex}">{text}</font>`
end

local function pct(x: number): string
	return `{math.round(x * 100)}%`
end

-- local days: TODAY / YESTERDAY / 3 DAYS AGO / 12 NOV
local function dayOf(t: number, midnight: number): string
	if t <= 0 then return "EARLIER" end
	if t >= midnight then return "TODAY" end
	if t >= midnight - 86400 then return "YESTERDAY" end
	local n = math.ceil((midnight - t) / 86400)
	return if n < 7 then `{n} DAYS AGO` else string.upper(os.date("%d %b", t) :: string)
end

-- click toggles a wrapped note right under r, built on the first click
local function expandable(r: any, details: () -> string)
	page.order += 1 -- reserve the slot under r
	local note: any = nil
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.fromScale(1, 1)
	btn.BackgroundTransparency = 1
	btn.Text = ""
	btn.AutoButtonColor = false
	btn.ZIndex = 2
	r.BackgroundColor3 = Color3.new(1, 1, 1)
	btn.MouseEnter:Connect(function() r.BackgroundTransparency = 0.85 end)
	btn.MouseLeave:Connect(function() r.BackgroundTransparency = 1 end)
	btn.Activated:Connect(function()
		if note then
			note.Visible = not note.Visible
			return
		end
		note = page.rowT:Clone()
		note.val:Destroy()
		note.AutomaticSize = Enum.AutomaticSize.Y
		local k = note.key
		k.Text = details()
		k.Position = UDim2.fromOffset(14, 0)
		k.Size = UDim2.new(1, -14, 0, 0)
		k.AutomaticSize = Enum.AutomaticSize.Y
		k.TextWrapped = true
		k.TextTruncate = Enum.TextTruncate.None
		k.TextColor3 = Color3.fromHex(MUTED)
		note.LayoutOrder = r.LayoutOrder + 1
		note.Visible = true
		note.Parent = page.list
	end)
	btn.Parent = r
end

-- why = the row's {label, factor} pairs under FULL
local function fightDetails(e: any, R: number, why: { any }): string
	local lines = { `{os.date("%d %b %H:%M", e.t)} · their fights {e.oppN}{if e.oppN >= 255 then "+" else ""} · win chance {pct(rating.E(R + e.d, e.opp))}` }
	if e.d ~= 0 then table.insert(lines, if e.d < 0 then `outnumbered: them +{-e.d}` else `had numbers: them -{e.d}`) end
	if #why > 0 then
		local parts = table.create(#why)
		for i, f in why do parts[i] = `{f[1]} {pct(f[2])}` end
		table.insert(lines, `counts {pct(e.w)}: {table.concat(parts, " × ")}`)
	end
	return table.concat(lines, "\n")
end

local function render(info: any)
	page:clear()
	if info == nil then
		page:header("loading...")
		return
	end
	local bd, shown = rating.breakdown(info.b), rating.shown(info.b)
	page:header("RATING")
	expandable(page:row("Rating", if shown then `{pageList.comma(shown)}  ± {math.round(bd.sd)}` else "unranked"), function()
		return `± = how sure, shrinks as you fight · your last {rating.cfg.window} fights count`
	end)
	local more = math.ceil(info.need - bd.weight)
	expandable(page:row("Leaderboard", if info.listed then "you qualify" elseif more <= 0 then "fight this month to get listed"
		else `{more} more fight{if more == 1 then "" else "s"} to get listed`), function()
		return `{string.format("%.1f", bd.weight)} / {info.need} full fights + 1 this month`
	end)

	page:header(if #bd.rows > 0 then "HISTORY  -  click a row for details" else "HISTORY  -  no fights yet")
	local now = os.time()
	local d = os.date("*t", now)
	local midnight = now - (d.hour * 3600 + d.min * 60 + d.sec)
	local day: string? = nil
	for _, e in bd.rows do
		local label = dayOf(e.t, midnight)
		if label ~= day then
			local r = page:row(`<b>{label}</b>`, if day == nil then "worth now" else "")
			r.key.RichText = true
			r.key.TextColor3, r.val.TextColor3 = Color3.fromHex(MUTED), Color3.fromHex(MUTED)
			day = label
		end
		local why = {}
		for _, f in { { "new player", e.conf }, { "shared", e.share }, { "fading", e.rec } } do
			if f[2] < FULL then table.insert(why, f) end
		end
		local tags = { if e.d < 0 then "outnumbered" elseif e.d > 0 then "had numbers" else nil }
		for _, f in why do table.insert(tags, f[1]) end
		local worth = math.round(e.worth)
		local pts = color(if worth > 0 then WIN elseif worth < 0 then LOSS else MUTED, `<b>{if worth > 0 then "+" else ""}{worth}</b>`)
		local r = page:row("", (if #tags > 0 then color(MUTED, table.concat(tags, " · ")) .. "    " else "") .. pts)
		r.key.RichText, r.val.RichText = true, true
		withName(e.uid, function(name)
			r.key.Text = `{color(if e.win then WIN else LOSS, if e.win then "W" else "L")}  {name}  {color(MUTED, tostring(e.opp))}`
		end)
		expandable(r, function() return fightDetails(e, bd.rating, why) end)
	end
end

-- ONE persistent connection, made at require time (Slot's rule)
plrObj.ratingInfoRecieved:Connect(function(info)
	if isOpen then render(info) end
end)

return {
	order = 1, -- right of Slot

	open = function()
		isOpen = true
		render(plrObj.ratingInfo)
		plrObj:requestRatingInfo()
	end,

	close = function()
		isOpen = false
		page:clear() -- don't hold up to 64 rows alive while shut
	end,
}
