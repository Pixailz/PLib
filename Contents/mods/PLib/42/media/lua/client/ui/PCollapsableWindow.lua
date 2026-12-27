PCollapsableWindow = PCollapsableWindow or ISCollapsableWindow:derive("PCollapsableWindow")

function PCollapsableWindow:new(x, y, w, h)
	local o = ISCollapsableWindow.new(self, x, y, w, h)
	o:setVisible(false)
	o:addToUIManager()
	return o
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