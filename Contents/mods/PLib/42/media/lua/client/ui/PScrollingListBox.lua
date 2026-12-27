PScrollingListBox = PScrollingListBox or ISScrollingListBox:derive("PScrollingListBox")

local PSLB = PScrollingListBox

function PSLB:new()
	local o = ISScrollingListBox.new(self, 0, 0, 0, 0)
	return o
end

-- rewrite of the ISScrollingListBox:insertItem, adding the tooltip
function PSLB:insertItem(index, name, data, tooltip)
	local i = {}
	i.text = name
	i.item = data
	i.tooltip = tooltip
	i.height = self.itemheight
	if #self.items == 0 or index > #self.items then
		i.itemindex = 1
		table.insert(self.items, i)
	elseif index < 1 then
		i.itemindex = 1
		table.insert(self.items, 1, i)
	else
		i.itemindex = index
		table.insert(self.items, index, i)
	end
	self.count = self.count + 1
	self:setScrollHeight(self:getScrollHeight() + i.height)
	return i
end

function PSLB:setWidth(width)
	ISScrollingListBox.setWidth(self, width)
	self.vscroll:setX(width - self.vscroll:getWidth())
end

function PSLB:setHeight(height)
	ISScrollingListBox.setHeight(self, height)
	self.vscroll:setHeight(height)
end
