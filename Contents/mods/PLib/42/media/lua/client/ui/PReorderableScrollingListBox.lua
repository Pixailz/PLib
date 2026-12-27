require "ui/PScrollingListBox"

PReorderableScrollingListBox = PReorderableScrollingListBox
	or PScrollingListBox:derive("PReorderableScrollingListBox")

local function canMoveItem(list, sourceIndex, targetIndex)
	if not sourceIndex or sourceIndex < 1
	or not targetIndex or targetIndex < 1
	or sourceIndex == targetIndex
	or not list.items[sourceIndex]
	or not list.items[targetIndex] then
		return false
	end

	return not list.canReorder
		or list.canReorder(sourceIndex, targetIndex)
end

function PReorderableScrollingListBox:new(x, y, width, height)
	local list = PScrollingListBox.new(self, x, y, width, height)
	list.dragIndex = nil
	list.onReorder = nil
	list.canReorder = nil
	return list
end

function PReorderableScrollingListBox:onMouseDown(x, y)
	ISScrollingListBox.onMouseDown(self, x, y)
	if self.selected and self.selected > 0 then
		self.dragIndex = self.selected
	end
end

function PReorderableScrollingListBox:onMouseUp(x, y)
	ISScrollingListBox.onMouseUp(self, x, y)

	local sourceIndex = self.dragIndex
	self.dragIndex = nil
	if not sourceIndex then return end

	local targetIndex = self:rowAt(x, y)
	if not canMoveItem(self, sourceIndex, targetIndex) then return end

	if self.onReorder then
		self.onReorder(sourceIndex, targetIndex)
	end

	local movedItem = table.remove(self.items, sourceIndex)
	table.insert(self.items, targetIndex, movedItem)
	for index, item in ipairs(self.items) do
		item.index = index
		item.itemindex = index
	end
	self.selected = targetIndex

	if self.onScrolled then
		self:onScrolled()
	end
end

function PReorderableScrollingListBox:onMouseUpOutside(x, y)
	ISScrollingListBox.onMouseUpOutside(self, x, y)
	self.dragIndex = nil
end

function PReorderableScrollingListBox:render()
	PScrollingListBox.render(self)
	if not self.dragIndex then return end

	local targetIndex = self:rowAt(self:getMouseX(), self:getMouseY())
	if not canMoveItem(self, self.dragIndex, targetIndex) then return end

	local item = self.items[targetIndex]
	local markerY = self:topOfItem(targetIndex)
	if targetIndex > self.dragIndex then
		markerY = markerY + (item.height or self.itemheight)
	end

	self:clearStencilRect()
	self:drawRect(0, markerY - 1, self.width, 2, 1, 1, 1, 1)
end

function PReorderableScrollingListBox:setOnReorder(callback)
	self.onReorder = callback
end

function PReorderableScrollingListBox:setCanReorder(callback)
	self.canReorder = callback
end
