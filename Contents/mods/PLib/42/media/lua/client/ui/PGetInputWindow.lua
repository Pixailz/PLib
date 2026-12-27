PGetInputWindow = PGetInputWindow or ISPanel:derive("PGetInputWindow")

local PGIW = PGetInputWindow
local PD = PDefine

function PGIW:new(txt, callback, default)
	local o = ISPanel.new(self,
		PD.ScreenCenterX - (PD.PGIW_Width / 2),
		PD.ScreenCenterY - (PD.PGIW_Height / 2),
		PD.PGIW_Width, PD.PGIW_Height
	)
    o.borderColor = PD.PrimaryColor1
    o.backgroundColor = PD.BackgroundColor
    o.moveWithMouse = true

	o.title = txt
	o.callback = callback
	o.default = default
	return o
end

function PGIW:initialise()
	self.titleText = ISLabel:new(
		PD.Margin, PD.Margin, PD.ItemHeight,
		self.title,
		1, 1, 1, 1,
		UIFont.Small, true
	)
	self:addChild(self.titleText)

	self.inputBox = ISTextEntryBox:new(
		"",
		PD.Margin, PD.Margin + PD.ItemHeight + PD.Padding,
		PD.PGIW_Width - PD.Margin * 2, PD.ItemHeight
	)
	if self.default then
		self.inputBox:setText(self.default)
	end
	self:addChild(self.inputBox)
	local buttonW = (self.width - (PD.Padding + (PD.Margin * 2))) / 2
	self.cancelButton = ISButton:new(
		PD.Margin, PD.Margin + ((PD.ItemHeight + PD.Padding) * 2),
		buttonW, PD.ItemHeight, getText("UI_Cancel")
	)
	self.cancelButton:enableCancelColor()
	self.cancelButton:setOnClick(PGIW.cancelInputWindow)
	self:addChild(self.cancelButton)

	self.acceptButton = ISButton:new(
		PD.Margin + buttonW + PD.Padding,
		PD.Margin + ((PD.ItemHeight + PD.Padding) * 2),
		buttonW, PD.ItemHeight, getText("UI_Ok")
	)
	self.acceptButton:enableAcceptColor()
	self.acceptButton:setOnClick(PGIW.acceptInputWindow)
	self:addChild(self.acceptButton)

	ISPanel.initialise(self)
end

PGIW.instance = nil

function PGIW.closeInputWindow()
	PGIW.instance:setVisible(false)
	PGIW.instance:removeFromUIManager()
	PGIW.instance = nil
end

function PGIW.openInputWindow(title, callback)
	if PGIW.instance then PGIW.closeInputWindow() end
	PGIW.instance = PGIW:new(title, callback)
	PGIW.instance:initialise()
	PGIW.instance:setVisible(true)
	PGIW.instance:addToUIManager()
end

function PGIW.cancelInputWindow()
	PGIW.closeInputWindow()
end

function PGIW.acceptInputWindow()
	local retv = PGIW.instance.inputBox:getInternalText()
	PGIW.instance.callback(retv)
	PGIW.closeInputWindow()
end
