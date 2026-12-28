PCollapsableWindow = PCollapsableWindow or ISCollapsableWindow:derive("PCollapsableWindow")

function PCollapsableWindow:new(x, y, w, h)
	local o = ISCollapsableWindow.new(self, x, y, w, h)
	o.defaultLayout = { x = x, y = y, w = w, h = h }
	o:setVisible(false)
	o:addToUIManager()
	return o
end

function PCollapsableWindow:resetLayout()
	local layout = self.defaultLayout
	local maxX = getCore():getScreenWidth() - layout.w
	local maxY = getCore():getScreenHeight() - layout.h

	self:setWidth(layout.w)
	self:setHeight(layout.h)
	self:setX(math.max(0, math.min(layout.x, maxX)))
	self:setY(math.max(0, math.min(layout.y, maxY)))
end

function PCollapsableWindow:RestoreLayout(name, layout)
	layout.visible = nil
	ISCollapsableWindow.RestoreLayout(self, name, layout)
end

function PCollapsableWindow:_close()
	if self:getIsVisible() then
		self:setVisible(false)
	end
end

function PCollapsableWindow:_open()
	if not self:getIsVisible() then
		self:setVisible(true)
	end
	self:bringToTop()
end

function PCollapsableWindow:toggle(macro)
    if self:getIsVisible() then
        self:_close()
    else
        self:_open()
    end
end