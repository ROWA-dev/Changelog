--!strict
-- a settings page's scrolling list: clones the page's header/row templates in layout order. Slot and Rating share it
local pageList = {}
pageList.__index = pageList

export type pageList = typeof(setmetatable({} :: { list: Instance, rowT: any, headT: any, order: number }, pageList))

function pageList.new(list: Instance, rowT: any, headT: any): pageList
	return setmetatable({ list = list, rowT = rowT, headT = headT, order = 0 }, pageList)
end

-- the next layout slot, for anything a page builds itself
function pageList.place(self: pageList, g: any)
	g.LayoutOrder = self.order
	self.order += 1
	g.Visible = true
	g.Parent = self.list
end

function pageList.header(self: pageList, text: string): any
	local h = self.headT:Clone()
	h.title.Text = text
	self:place(h)
	return h
end

function pageList.row(self: pageList, key: string, val: string): any
	local r = self.rowT:Clone()
	r.key.Text = key
	r.val.Text = val
	self:place(r)
	return r
end

-- every GuiObject but keep goes; UIListLayout / UIPadding aren't GuiObjects, so they stay
function pageList.clear(self: pageList, keep: Instance?)
	self.order = 0
	for _, v in self.list:GetChildren() do
		if v:IsA("GuiObject") and v ~= keep then game.Debris:AddItem(v, 0) end
	end
end

function pageList.comma(v: any): string
	local n = math.floor(tonumber(v) or 0)
	local s = tostring(math.abs(n))
	local k
	repeat
		s, k = s:gsub("^(%d+)(%d%d%d)", "%1,%2")
	until k == 0
	return (if n < 0 then "-" else "") .. s
end

return pageList
