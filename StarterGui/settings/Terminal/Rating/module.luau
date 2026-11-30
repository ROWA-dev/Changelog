--!strict
-- Settings > Rating. The number, its graph, and the fight history behind it (novelCombatReview/README.md): each result, what it's worth now, why it counted less.
-- Below it the global board: click a player for the same view of their history.
-- PULL like Slot: asks once per open (plrObj:requestRatingInfo -> S2C.RatingInfo = the raw history + the board); rating.breakdown runs here.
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
local GRAPH_H, AXIS_W, PAD, DATES = 134, 40, 8, 14 -- px
local STEPS = { 5, 10, 25, 50, 100, 250, 500, 1000 } -- grid spacing: the first giving ~4 gaps
local isOpen, showHistory = false, false
local viewing: number?, theirs: any = nil, nil -- a board player's uid (nil = me), their history: nil loading, false unavailable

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

-- an invisible, hover-lit button over g
local function clickable(g: any, onClick: () -> ())
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.fromScale(1, 1)
	btn.BackgroundTransparency = 1
	btn.Text = ""
	btn.AutoButtonColor = false
	btn.ZIndex = 2
	g.BackgroundColor3 = Color3.new(1, 1, 1)
	btn.MouseEnter:Connect(function() g.BackgroundTransparency = 0.85 end)
	btn.MouseLeave:Connect(function() g.BackgroundTransparency = 1 end)
	btn.Activated:Connect(onClick)
	btn.Parent = g
end

-- click toggles a wrapped note right under r, built on the first click
local function expandable(r: any, details: () -> string)
	page.order += 1 -- reserve the slot under r
	local note: any = nil
	clickable(r, function()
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
end

-- a borderless plot element
local function bar(parent: Instance, hex: string, alpha: number, z: number): Frame
	local f = Instance.new("Frame")
	f.BorderSizePixel = 0
	f.BackgroundColor3 = Color3.fromHex(hex)
	f.BackgroundTransparency = alpha
	f.ZIndex = z
	f.Parent = parent
	return f
end

-- rating before each fight, then now: a segment per fight, green up / red down, fit to the width.
-- Faint grid: round ratings across, day changes down. Hover a fight for its detail
local function graph(bd: any)
	local n = #bd.rows
	local ys = table.create(n + 1)
	for i = n, 1, -1 do table.insert(ys, bd.rows[i].me) end
	table.insert(ys, bd.rating)
	local lo, hi = math.min(table.unpack(ys)), math.max(table.unpack(ys))
	local step = STEPS[#STEPS]
	for _, s in STEPS do
		if hi - lo <= 4 * s then
			step = s
			break
		end
	end
	local gLo = math.floor(lo / step) * step
	local gHi = math.max(math.ceil(hi / step) * step, gLo + step)
	local function X(k: number): number return (k - 1) / n end
	local function Y(v: number): number return 1 - (v - gLo) / (gHi - gLo) end

	local g = Instance.new("Frame")
	g.Size = UDim2.new(1, 0, 0, GRAPH_H)
	g.BackgroundTransparency = 1
	local plot = Instance.new("Frame")
	plot.BackgroundTransparency = 1
	plot.Position = UDim2.fromOffset(AXIS_W, PAD)
	plot.Size = UDim2.new(1, -AXIS_W, 1, -2 * PAD - DATES)
	plot.Parent = g
	local function tag(text: string, size: number): TextLabel
		local t = page.rowT.key:Clone()
		t.Text, t.TextSize, t.TextColor3 = text, size, Color3.fromHex(MUTED)
		t.Parent = plot
		return t
	end
	for v = gLo, gHi, step do
		local l = bar(plot, MUTED, 0.85, 1)
		l.Position, l.Size = UDim2.fromScale(0, Y(v)), UDim2.new(1, 0, 0, 1)
		local t = tag(pageList.comma(v), 11)
		t.AnchorPoint, t.Position, t.Size = Vector2.new(0, 0.5), UDim2.new(0, -AXIS_W, Y(v), 0), UDim2.fromOffset(AXIS_W - 6, 14)
	end
	-- each day starts with a faint line and its date under the plot; a day too short for its date merges into the one before
	local prev: TextLabel?, prevLine: Frame? = nil, nil
	for j = 1, n do
		local t = bd.rows[n - j + 1].t
		if j > 1 and os.date("%x", t) == os.date("%x", bd.rows[n - j + 2].t) then continue end
		local x = X(j)
		local l: Frame? = nil
		if j > 1 then
			l = bar(plot, MUTED, 0.85, 1)
			l.Position, l.Size = UDim2.fromScale(x, 0), UDim2.new(0, 1, 1, 0)
		end
		if prev and x - prev.Position.X.Scale < 0.12 then
			prev:Destroy()
			if prevLine then prevLine:Destroy() end
		end
		local right = x > 0.88
		local d = tag(os.date("%d %b", t) :: string, 10)
		d.AnchorPoint, d.Position, d.Size = Vector2.new(if right then 1 else 0, 0), UDim2.new(x, if right then -3 else 3, 1, 2), UDim2.fromOffset(40, 12)
		d.TextXAlignment = if right then Enum.TextXAlignment.Right else Enum.TextXAlignment.Left
		prev, prevLine = d, l
	end

	local segs = table.create(n)
	for k = 1, n do
		local s = bar(plot, if ys[k + 1] > ys[k] then WIN elseif ys[k + 1] < ys[k] then LOSS else MUTED, 0, 2)
		s.AnchorPoint = Vector2.new(0.5, 0.5)
		s.Position = UDim2.fromScale((X(k) + X(k + 1)) / 2, (Y(ys[k]) + Y(ys[k + 1])) / 2)
		segs[k] = s
	end
	-- length and angle depend on the aspect ratio: redone on resize
	local function fit()
		local W, H = plot.AbsoluteSize.X, plot.AbsoluteSize.Y
		if W <= 0 then return end
		for k, s in segs do
			local dx, dy = (X(k + 1) - X(k)) * W, (Y(ys[k + 1]) - Y(ys[k])) * H
			s.Size = UDim2.new(math.sqrt(dx * dx + dy * dy) / W, 1, 0, 2)
			s.Rotation = math.deg(math.atan2(dy, dx))
		end
	end
	plot:GetPropertyChangedSignal("AbsoluteSize"):Connect(fit)

	-- the dot rests on "now" and follows the hovered fight
	local now = UDim2.fromScale(1, Y(ys[n + 1]))
	local dot = bar(plot, "#33302f", 0, 3)
	dot.AnchorPoint, dot.Size, dot.Position = Vector2.new(0.5, 0.5), UDim2.fromOffset(6, 6), now
	Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)
	local cursor = bar(plot, MUTED, 0.6, 1)
	cursor.AnchorPoint, cursor.Size, cursor.Visible = Vector2.new(0.5, 0), UDim2.new(0, 1, 1, 0), false
	local tip = page.rowT.key:Clone()
	tip.AutomaticSize, tip.Size = Enum.AutomaticSize.XY, UDim2.new()
	tip.BackgroundColor3, tip.BackgroundTransparency = Color3.new(1, 1, 1), 0.25
	tip.RichText, tip.TextSize, tip.ZIndex, tip.Visible = true, 12, 4, false
	Instance.new("UICorner", tip).CornerRadius = UDim.new(0, 4)
	local p = Instance.new("UIPadding", tip)
	p.PaddingLeft, p.PaddingRight, p.PaddingTop, p.PaddingBottom = UDim.new(0, 6), UDim.new(0, 6), UDim.new(0, 3), UDim.new(0, 3)
	tip.Parent = plot

	local hovered = 0
	plot.MouseMoved:Connect(function(mx: number)
		local j = math.clamp(math.floor((mx - plot.AbsolutePosition.X) / math.max(plot.AbsoluteSize.X, 1) * n) + 1, 1, n)
		if j == hovered then return end
		hovered = j
		local e, x = bd.rows[n - j + 1], X(j + 1)
		cursor.Position, dot.Position = UDim2.fromScale(x, 0), UDim2.fromScale(x, Y(ys[j + 1]))
		tip.AnchorPoint = Vector2.new(if x < 0.5 then 0 else 1, 0)
		tip.Position = UDim2.new(x, if x < 0.5 then 8 else -8, 0, 0)
		cursor.Visible, tip.Visible = true, true
		local function text(name: string): string
			return `{color(if e.win then WIN else LOSS, if e.win then "W" else "L")}  {name}  {color(MUTED, tostring(e.opp))}\n`
				.. `{pageList.comma(math.round(ys[j]))} → {pageList.comma(math.round(ys[j + 1]))}   {color(MUTED, os.date("%d %b %H:%M", e.t) :: string)}`
		end
		tip.Text = text("...")
		withName(e.uid, function(name)
			if hovered == j then tip.Text = text(name) end
		end)
	end)
	plot.MouseLeave:Connect(function()
		hovered = 0
		cursor.Visible, tip.Visible, dot.Position = false, false, now
	end)
	page:place(g)
	fit()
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

local render: () -> ()

-- nil or my own uid = me
local function view(uid: number?)
	if uid == Players.LocalPlayer.UserId then uid = nil end
	viewing, theirs = uid, nil
	(page.list :: any).CanvasPosition = Vector2.zero
	render()
	if uid then plrObj:requestRatingInfo(uid) end
end

local function history(info: any)
	local h = page:header(if viewing then "...  -  back" else "RATING")
	if viewing then
		withName(viewing, function(name) h.title.Text = `{string.upper(name)}  -  back` end)
		clickable(h, function() view(nil) end)
	end
	if not info then
		page:row(if info == nil then "loading..." else "not on the board anymore", "")
		return
	end
	local bd, shown = rating.breakdown(info), rating.shown(info)
	expandable(page:row("Rating", if shown then `{pageList.comma(shown)}  ± {math.round(bd.sd)}` else "unranked"), function()
		return `± = how sure, shrinks with more fights · the last {rating.cfg.window} fights count`
	end)
	if not viewing then
		local more = math.ceil(rating.cfg.listAt - bd.weight)
		expandable(page:row("Leaderboard", if more <= 0 then "you qualify" else `{more} more fight{if more == 1 then "" else "s"} to get listed`), function()
			return `{string.format("%.1f", bd.weight)} / {rating.cfg.listAt} full fights`
		end)
	end

	if #bd.rows == 0 then
		page:header("HISTORY  -  no fights yet")
		return
	end
	graph(bd)
	clickable(page:header(if showHistory then "HISTORY  -  hide  ·  click a row for details" else "HISTORY  -  show"), function()
		showHistory = not showHistory
		render()
	end)
	if not showHistory then return end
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

-- the global board's top page (layout: ReplicateEnums.S2C.RatingInfo)
local function leaderboard()
	local b = plrObj.ratingBoard
	if b == nil or buffer.len(b) == 0 then return end
	page:header("LEADERBOARD  -  click a player")
	for i = 0, buffer.len(b) // 10 - 1 do
		local uid, rank = buffer.readf64(b, i * 10), color(MUTED, `#{i + 1}`)
		local r = page:row(rank, pageList.comma(buffer.readi16(b, i * 10 + 8)))
		r.key.RichText = true
		withName(uid, function(name) r.key.Text = `{rank}  {name}` end)
		clickable(r, function() view(uid) end)
	end
end

render = function()
	page:clear()
	history(if viewing then theirs else plrObj.ratingInfo)
	leaderboard()
end

-- ONE persistent connection, made at require time (Slot's rule). uid = a board player's history
plrObj.ratingInfoRecieved:Connect(function(info, uid)
	if uid ~= nil then
		if uid ~= viewing then return end
		theirs = info or false
	end
	if isOpen then render() end
end)

return {
	order = 1, -- right of Slot

	open = function()
		isOpen = true
		render()
		plrObj:requestRatingInfo()
	end,

	close = function()
		isOpen, viewing, theirs = false, nil, nil
		page:clear() -- don't hold up to 64 rows alive while shut
	end,
}
